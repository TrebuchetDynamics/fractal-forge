import 'dart:async';
import 'dart:convert';

import 'package:flutter_fractals/core/services/engine/rust_state_session_adapter.dart';
import 'package:flutter_test/flutter_test.dart';

/// Frozen migration/oracles/param-interpolation.json, checked on the host.
const parameterOracleSha256 =
    'd8e28e5a10de0c6e790398334cc058c29dd16f20959cf3a694b102273bc82752';

/// Requested callback interval, not measured elapsed time.
const parameterPeriod = Duration(milliseconds: 16);
const _steps = 36;
const _limit = Duration(seconds: 5);

/// One frozen Mandelbrot parameter map.
class ParameterSample {
  const ParameterSample(this.iterations, this.bailout, this.colorScheme);

  final int iterations, colorScheme;
  final double bailout;

  /// Exact controller keys and numeric kinds.
  Map<String, num> get params => {
    'bailout': bailout,
    'colorScheme': colorScheme,
    'iterations': iterations,
  };

  Map<String, SessionValue> get _values =>
      params.map((key, value) => MapEntry(key, SessionValue.number('$value')));
}

/// Seed 1, indexed by delivered callback count. Native tests need no file I/O.
const parameterSamples = [
  ParameterSample(350, 4.0, 17),
  ParameterSample(357, 3.9918960048010974, 17),
  ParameterSample(364, 3.9842421124828533, 17),
  ParameterSample(370, 3.977025462962963, 17),
  ParameterSample(376, 3.970233196159122, 17),
  ParameterSample(382, 3.963852451989026, 17),
  ParameterSample(387, 3.95787037037037, 17),
  ParameterSample(392, 3.9522740912208505, 17),
  ParameterSample(397, 3.9470507544581617, 17),
  ParameterSample(401, 3.9421874999999997, 17),
  ParameterSample(405, 3.9376714677640603, 17),
  ParameterSample(409, 3.9334897976680385, 17),
  ParameterSample(412, 3.9296296296296296, 17),
  ParameterSample(415, 3.9260781035665295, 17),
  ParameterSample(418, 3.9228223593964335, 17),
  ParameterSample(421, 3.9198495370370368, 17),
  ParameterSample(423, 3.9171467764060357, 17),
  ParameterSample(425, 3.9147012174211246, 17),
  ParameterSample(427, 3.9125, 17),
  ParameterSample(429, 3.9105302640603568, 17),
  ParameterSample(430, 3.9087791495198903, 17),
  ParameterSample(432, 3.907233796296296, 17),
  ParameterSample(433, 3.90588134430727, 17),
  ParameterSample(434, 3.9047089334705074, 17),
  ParameterSample(435, 3.9037037037037035, 17),
  ParameterSample(435, 3.902852794924554, 17),
  ParameterSample(436, 3.9021433470507545, 17),
  ParameterSample(437, 3.9015625, 17),
  ParameterSample(437, 3.901097393689986, 17),
  ParameterSample(437, 3.9007351680384086, 17),
  ParameterSample(438, 3.900462962962963, 17),
  ParameterSample(438, 3.9002679183813442, 17),
  ParameterSample(438, 3.900137174211248, 17),
  ParameterSample(438, 3.9000578703703703, 17),
  ParameterSample(438, 3.9000171467764058, 17),
  ParameterSample(438, 3.900002143347051, 17),
  ParameterSample(438, 3.9, 17),
];

/// Drive a fresh diagnostic Mandelbrot owner. The caller retains ownership.
Future<void> runParameterClock(RustStateSessionAdapter adapter) async {
  expect(parameterSamples, hasLength(_steps + 1));
  final initial = adapter.checkpoint!;
  expect(initial.revision, BigInt.zero);
  SessionToken? token;
  var busy = 0;

  void guard() {
    if (!identical(adapter.paramToken, token)) {
      throw StateError('Stage E: parameter token changed or owner disposed');
    }
    expect(adapter.checkpoint!.sessionId, initial.sessionId);
    expect(adapter.checkpoint!.data['moduleId'], 'mandelbrot');
  }

  // One deadline includes all Busy replies. A timed-out commit is unknown:
  // even if the backend replies later, never submit this input again.
  Future<void> admit(SessionAction action, String label) {
    var expired = false;
    Future<void> attempt() async {
      while (!expired) {
        guard();
        final result = await adapter.apply(action);
        if (expired) return;
        if (action.kind == SessionActionKind.startParams &&
            result.admission == SessionAdmission.accepted) {
          token = adapter.paramToken;
          if (token == null || !identical(token, result.reply!.paramToken)) {
            throw StateError('$label: missing or replaced parameter token');
          }
        }
        guard();
        if (result.admission == SessionAdmission.accepted) return;
        if (result.admission != SessionAdmission.busy) {
          throw StateError('$label: ${result.admission}: ${result.error}');
        }
        busy++;
        await Future<void>.delayed(const Duration(milliseconds: 1));
      }
    }

    return attempt().timeout(
      _limit,
      onTimeout: () {
        expired = true;
        throw TimeoutException(
          '$label: admission stalled, not retrying',
          _limit,
        );
      },
    );
  }

  await admit(
    SessionAction.commands([
      SessionCommand.load(
        moduleId: 'mandelbrot',
        params: parameterSamples.first._values,
        view: const StateView(
          zoom: 1,
          panX: 0,
          panY: 0,
          rotX: 0,
          rotY: 0,
          rotZ: 0,
        ),
        transparent: false,
      ),
    ]),
    'Stage E load',
  );
  guard();
  await admit(
    SessionAction.startParams(parameterSamples.last._values),
    'Stage E start',
  );
  guard();
  final tick = SessionAction.tickParams(token!);
  final base = adapter.checkpoint!.revision;

  void check(int step) {
    guard();
    final state = adapter.checkpoint!;
    final label = 'Stage E params step=$step';
    final relative = state.revision - base;
    expect(relative, BigInt.from(step), reason: label);
    final values = state.data['params'] as Map;
    final expected = parameterSamples[step];
    expect(values.keys, unorderedEquals(expected.params.keys), reason: label);
    String number(String key) {
      final value = values[key] as SessionValue;
      expect(value.kind, SessionValueKind.number, reason: '$label $key');
      return value.value as String;
    }

    final actual = {
      'bailout': double.parse(number('bailout')),
      'colorScheme': int.parse(number('colorScheme')),
      'iterations': int.parse(number('iterations')),
    };
    expect(actual, {
      ...expected.params,
      if (step != 0 && step != _steps)
        'bailout': closeTo(expected.bailout, 1e-12),
    }, reason: label);
    // ignore: avoid_print
    print('$label relativeRevision=$relative params=${jsonEncode(actual)}');
  }

  check(0);
  var callbacks = 0, accepted = 0;
  final queue = StreamController<int>();
  // At most 36 entries even if the first reply stalls. Timer.tick can jump.
  final timer = Timer.periodic(parameterPeriod, (timer) {
    queue.add(++callbacks);
    if (callbacks == _steps) timer.cancel();
  });
  try {
    await for (final step in queue.stream.timeout(_limit)) {
      guard();
      expect(step, accepted + 1);
      await admit(tick, 'Stage E tick $step');
      check(++accepted);
      if (accepted == _steps) break;
    }
  } finally {
    timer.cancel();
    await queue.close();
  }
  guard();
  expect(callbacks, _steps);
  expect(accepted, _steps);

  // Native reads detach fresh SessionValue objects; compare their contents.
  Map<String, Object?> data(SessionCheckpoint state) => {
    ...state.data,
    'params': (state.data['params'] as Map).map(
      (key, value) => MapEntry(key, (value.kind, value.value)),
    ),
  };
  final finished = adapter.checkpoint!;
  await admit(tick, 'Stage E completed token');
  guard();
  final after = adapter.checkpoint!;
  expect(after.revision, finished.revision);
  expect(after.trajectoryGeneration, finished.trajectoryGeneration);
  expect(after.hiddenOwners, finished.hiddenOwners);
  expect(data(after), data(finished));
  // ignore: avoid_print
  print(
    'Stage E params callbacks=$callbacks accepted=$accepted busy=$busy completed=unchanged',
  );
}
