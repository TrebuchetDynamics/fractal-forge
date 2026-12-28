import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

// Reuse the locked hashing dependency, as in the interpolation oracle.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/morph_trace.dart';

const _retained = 'docs/qa/rust-m2-session-stage-d/morph/trace.json';
const _output = String.fromEnvironment('MORPH_TRACE_OUT');

void main() {
  // A widget or integration binding makes the controller skip the timer even
  // with FLUTTER_TEST=false. This file must run in its own normal binding.
  final binding = WidgetsFlutterBinding.ensureInitialized();
  test(
    'non-skipped controller callbacks match the retained and native traces',
    () {
      expect(
        RuntimeModeService.isAutomatedTest,
        isFalse,
        reason:
            'Morph timer skipped: use the plain entry with FLUTTER_TEST=false',
      );
      expect(binding.runtimeType, WidgetsFlutterBinding);
      final timers = <_Periodic>[];
      final trace = runZoned(
        () => _capture(timers),
        zoneSpecification: ZoneSpecification(
          createPeriodicTimer: (self, parent, zone, duration, callback) {
            final timer = _Periodic(duration, callback);
            timers.add(timer);
            return timer;
          },
        ),
      );
      final text = '${jsonEncode(trace)}\n';
      final retained = File(_retained).readAsStringSync();
      // Keep the original trace byte-bound. Only the controller and this
      // verifier moved; all callbacks, lifecycle rows and SDK pins stay exact.
      expect(
        sha256.convert(utf8.encode(retained)).toString(),
        '7d25d28417a972ec81db50b4f6ee7abf56fae7080648ec7dccb029e0c30b74e0',
      );
      final expected = jsonDecode(retained) as Map;
      final transition =
          jsonDecode(
                File(
                  'migration/oracles/morph-source-transition-1146.json',
                ).readAsStringSync(),
              )
              as Map;
      expect(
        transition.keys,
        unorderedEquals([
          'lib/core/controllers/fractal_controller.dart',
          'test/migration/morph_differential_test.dart',
        ]),
      );
      final hashes = expected['sha256'] as Map;
      for (final path in transition.keys) {
        expect(transition[path]['before'], hashes[path], reason: path);
        hashes[path] = transition[path]['after'] as String;
      }
      expect(expected['samples'], [
        for (final row in morphSamples) row.toJson(),
      ]);
      expect(trace['flutter'], '3.47.9');
      expect(trace['dart'], '3.13.7');
      expect(
        text,
        '${jsonEncode(expected)}\n',
        reason: 'Controller trace or source hashes changed',
      );
      if (_output.isNotEmpty) {
        final output = File(_output);
        expect(output.isAbsolute, isTrue);
        output.writeAsStringSync(text);
        expect(output.readAsStringSync(), text);
      }
    },
  );
}

class _Periodic implements Timer {
  _Periodic(this.period, this.callback);
  final Duration period;
  final void Function(Timer) callback;
  @override
  bool isActive = true;
  @override
  int tick = 0;
  @override
  void cancel() => isActive = false;

  void fire() {
    if (!isActive) return;
    tick++;
    callback(this);
  }
}

Map<String, Object> _capture(List<_Periodic> timers) {
  final registry = ModuleRegistry();
  final controller = FractalController(registry);
  final mandelbrot = registry.byId('mandelbrot');
  final julia = registry.byId('julia');
  controller.selectModule(mandelbrot, animate: false);
  expect(timers, isEmpty);
  List<Object?> sample() => [
    controller.module.id,
    controller.previousModuleId,
    controller.isMorphing,
    controller.morphProgress,
  ];
  final notifications = <List<List<Object?>>>[];
  void record() => notifications.last.add(sample());
  controller.addListener(record);
  notifications.add([]);
  controller.selectModule(julia);
  expect(timers, hasLength(1), reason: 'Expected one controller morph timer');
  final timer = timers.single;
  expect(timer.period, const Duration(milliseconds: 16));
  final samples = [sample()];
  expect(samples.single, ['julia', 'mandelbrot', true, 0.0]);
  expect(notifications.single, samples);
  for (var step = 1; step <= 36; step++) {
    notifications.add([]);
    timer.fire();
    expect(timer.tick, step);
    final state = sample();
    samples.add(state);
    if (step == 36) {
      expect(state, ['julia', null, false, 1.0]);
      expect(notifications.last, [
        ['julia', 'mandelbrot', true, 1.0],
        state,
      ]);
    } else {
      expect(notifications.last, [state]);
    }
  }
  expect(timer.isActive, isFalse);
  debugPrint(
    'binding=${WidgetsBinding.instance.runtimeType} '
    'automated=${RuntimeModeService.isAutomatedTest} '
    'callbacks=${timer.tick} period=${timer.period.inMilliseconds}ms '
    'terminal=${notifications.last}',
  );
  controller.removeListener(record);

  final lifecycle = <String, List<Object?>>{};
  void save(String event) => lifecycle[event] = sample();
  controller.selectModule(julia);
  save('sameIdle');
  controller.selectModule(mandelbrot, animate: false);
  save('disabledIdle');
  expect(timers, hasLength(1));
  controller.selectModule(julia);
  final original = timers.last;
  original.fire();
  save('firstTick');
  controller.selectModule(julia);
  save('sameActive');
  expect(original.isActive, isTrue);
  expect(timers, hasLength(2));

  controller.randomizeParams(random: Random(42));
  final params = timers.last;
  expect(controller.paramAnimation, same(params));
  params.fire();
  save('parameterTick');
  final afterParams = controller.params;
  original.fire();
  save('continued');
  expect(controller.params, afterParams);
  expect(controller.isAnimatingParams, isTrue);

  controller.selectModule(mandelbrot);
  final replacement = timers.last;
  save('replaced');
  expect(timers, hasLength(4));
  expect(original.isActive, isFalse);
  expect(params.isActive, isFalse);
  expect(controller.paramAnimation, isNull);
  original.fire();
  params.fire();
  save('obsolete');
  expect(sample(), lifecycle['replaced']);
  replacement.fire();
  save('replacementTick');
  controller.selectModule(julia, animate: false);
  save('disabledActive');
  replacement.fire();
  save('afterDisabled');
  controller.resetSession();
  save('reset');
  replacement.fire();
  save('afterReset');
  expect(replacement.tick, 3);
  expect(replacement.isActive, isTrue);
  controller.dispose();
  expect(replacement.isActive, isFalse);
  replacement.fire();
  expect(replacement.tick, 3);
  expect(timers, hasLength(4));
  expect(timers.map((t) => t.period), everyElement(morphPeriod));

  final root = Platform.environment['FLUTTER_ROOT']!;
  final sdk = jsonDecode(
    File('$root/bin/cache/flutter.version.json').readAsStringSync(),
  );
  return {
    'binding': WidgetsBinding.instance.runtimeType.toString(),
    'automated': RuntimeModeService.isAutomatedTest,
    'period_ms': timer.period.inMilliseconds,
    'callbacks': timer.tick,
    'samples': samples,
    'notifications': notifications,
    'lifecycle': lifecycle,
    'disposed_timer_active': replacement.isActive,
    'flutter': sdk['frameworkVersion'] as String,
    'framework_revision': sdk['frameworkRevision'] as String,
    'engine_revision': sdk['engineRevision'] as String,
    'dart': Platform.version.split(' ').first,
    'sha256': _sourceHashes(root),
  };
}

Map<String, String> _sourceHashes(String root) {
  String hash(String path) =>
      sha256.convert(File(path).readAsBytesSync()).toString();
  return {
    for (final path in [
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/services/platform/runtime_mode_service.dart',
      'test/migration/morph_differential_test.dart',
      'test/migration/support/morph_trace.dart',
      'fdroid/flutter.version',
    ])
      path: hash(path),
    for (final path in [
      'packages/flutter/lib/src/widgets/binding.dart',
      'bin/cache/dart-sdk/lib/async/timer.dart',
      'bin/cache/dart-sdk/lib/async/zone.dart',
      'bin/cache/dart-sdk/lib/_internal/vm/lib/math_patch.dart',
    ])
      'flutter-sdk/$path': hash('$root/$path'),
  };
}
