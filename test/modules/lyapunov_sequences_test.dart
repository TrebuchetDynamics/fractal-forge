// Third-party: lyapunov-slices, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/cpu/cpu_fractal_renderer.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/diagnostics/gpu_health_probe.dart';
import 'package:flutter_fractals/features/viewer/rendering/cpu_fallback_pane.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/fractal_controller_widget_harness.dart';

const words = ['AB', 'AAB', 'ABB', 'ABC', 'ABAC'];

// One continuous scalar orbit, including the discarded prefix. Measure at x′.
List<double> trace(String word, double a, double b, double c) {
  final rates = {'A': a, 'B': b, 'C': c};
  var x = .5, sum = 0.0;
  final result = <double>[];
  for (var n = 0; n < 550; n++) {
    final rate = rates[word[n % word.length]]!;
    x = (rate * x * (1 - x)).clamp(1e-10, 1 - 1e-10);
    if (n < 50) continue;
    final derivative = (rate * (1 - 2 * x)).abs();
    if (derivative > 1e-10) sum += math.log(derivative);
    result.add(sum / (n - 49));
  }
  return result;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FractalControllerWidgetHarness h;
  late FractalModule module;
  setUp(() {
    h = FractalControllerWidgetHarness();
    module = h.registry.byId('lyapunov');
    h.controller.selectModule(module, animate: false);
  });
  tearDown(() => h.dispose());
  final renderer = FourierOffscreenRenderer();
  FractalRenderSnapshot freeze({Map<String, Object>? params, Vector2? pan}) =>
      FractalRenderSnapshot(
        module: module,
        state: FractalRenderState(
          params: params ?? {...h.controller.params},
          view: h.controller.view.copyWith(pan: pan),
          transparentBackground: false,
        ),
        time: 0,
        glowEnabled: false,
        glowSigma: 1,
        glowIntensity: 0,
        kaleidoscopeEnabled: false,
        kaleidoscopeSectors: 8,
        kaleidoscopeMirror: false,
        kaleidoscopeRotation: 0,
        kaleidoscopeMirrorMode: 0,
      );
  Future<List<int>> pixels(
    FractalRenderSnapshot snapshot, {
    int side = 40,
  }) async {
    final image = await renderer.render(
      snapshot: snapshot,
      width: side,
      height: side,
    );
    try {
      return (await image.toByteData())!.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  test('omitted fields and any C keep the original AB frame', () async {
    final old = await pixels(
      freeze(params: {'iterations': 200, 'colorScheme': 0, 'bailout': 4}),
    );
    // 40×40 RGBA captured with the pre-#770 shader on the pinned host.
    expect(
      sha256.convert(old).toString(),
      '21a61596ef4245231fd0d3a8e5d0dde531ca5e6c7734a637bb47eed167866871',
    );
    expect(await pixels(freeze()), old);
    h.controller.updateParam('sequence', 4);
    await h.controller.applyPreset(
      module.defaultPreset.copyWith(
        params: {'iterations': 200, 'colorScheme': 0, 'bailout': 4},
      ),
    );
    expect(h.controller.params['sequence'], 0);
    expect(h.controller.params['rateC'], 3.5);
    h.controller.updateParam('rateC', 0.0);
    expect(await pixels(freeze()), old);
    expect(trace('AB', 2.4, 3.35, 0), trace('ABAB', 2.4, 3.35, 4));
    expect(trace('AAB', 2.4, 3.35, 0), isNot(trace('ABB', 2.4, 3.35, 0)));
    h.controller.updateParam('sequence', 1);
    final aab = await pixels(freeze());
    h.controller.updateParam('sequence', 2);
    expect(await pixels(freeze()), isNot(aab));
  });

  test(
    'shader continues at index 50 and matches scalar sign and magnitude',
    () async {
      for (final (id, word) in words.indexed) {
        final exponents = trace(word, 2.4, 3.35, 3.81);
        for (final count in [1, 200, 501]) {
          final lambda = exponents[math.min(count, 500) - 1];
          expect(lambda.abs(), greaterThan(.04));
          final rgba = await pixels(
            freeze(
              params: {
                'sequence': id,
                'rateC': 3.81,
                'iterations': count,
                'colorScheme': 0,
              },
              pan: Vector2(2.4, 3.35),
            ),
            side: 1,
          );
          // Palette 0 has blue > green in the lower half, reversed in the upper.
          expect(
            rgba[2] > rgba[1],
            lambda < 0,
            reason: '$word n=$count λ=$lambda',
          );
          final t = lambda < 0 ? -lambda / 6 : .5 + lambda / 4;
          final red = .5 + .5 * math.cos(2 * math.pi * t);
          final srgb = red <= .0031308
              ? 12.92 * red
              : 1.055 * math.pow(red, 1 / 2.4) - .055;
          expect(
            rgba[0],
            closeTo(255 * srgb, 3),
            reason: '$word n=$count λ=$lambda',
          );
        }
      }
    },
  );

  test(
    'ABC and ABAC sweep C without moving the viewport; restore frozen pixels',
    () async {
      SharedPreferences.setMockInitialValues({});
      final controller = h.controller;
      await controller.applyPreset(
        module.defaultPreset.copyWith(
          view: controller.view.copyWith(pan: Vector2(2.87, 2.91), zoom: 2.5),
        ),
      );
      for (final id in [3, 4]) {
        controller.updateParam('sequence', id);
        controller.updateParam('rateC', 3.71);
        final frozen = freeze();
        final original = await pixels(frozen);
        await (await PresetStore.create()).saveUserPreset(
          module.defaultPreset.copyWith(
            id: 'saved',
            isBuiltIn: false,
            params: controller.params,
            view: controller.view,
          ),
        );
        controller.updateParam('rateC', 2.4);
        expect(await pixels(freeze()), isNot(original));
        controller.resetSession();
        expect(await pixels(frozen), original);
        await controller.applyPreset(
          (await (await PresetStore.create()).loadUserPresets(
            module.id,
          )).single,
        );
        expect(controller.params['sequence'], id);
        expect(controller.params['rateC'], 3.71);
        expect(controller.view.pan, Vector2(2.87, 2.91));
        expect(controller.view.zoom, 2.5);
        expect(
          FractalMathematics.forModule(module).formula(controller.params),
          contains('${words[id]}, C = 3.71'),
        );
        expect(await pixels(freeze()), original);
      }
    },
  );

  testWidgets(
    'C appears only for three rates; CPU shows recovery, not a capture',
    (tester) async {
      await tester.pumpWidget(h.wrapScaffold(const FractalControlsHud()));
      await tester.pumpAndSettle();
      expect(find.text('3.50'), findsNothing);
      for (final word in ['ABC', 'AAB', 'ABAC']) {
        final chip = find.text(word);
        await tester.ensureVisible(chip);
        await tester.tap(chip);
        await tester.pumpAndSettle();
        expect(
          find.text('3.50'),
          word.contains('C') ? findsOneWidget : findsNothing,
        );
      }
      final boundary = GlobalKey();
      await tester.pumpWidget(
        h.wrapScaffold(CpuFallbackPane(boundaryKey: boundary)),
      );
      expect(
        find.text('This Lyapunov sequence is unavailable on CPU. Switch to GPU.'),
        findsOneWidget,
      );
      expect(boundary.currentContext, isNull);
    },
  );
  test('no synthetic CPU frame or precision claim for longer words', () async {
    final controller = h.controller;
    await controller.applyPreset(
      module.defaultPreset.copyWith(view: controller.view.copyWith(zoom: 1e10)),
    );
    expect(hasNativeCpuFormula(module.id), isFalse);
    expect(hasCuratedCpuFormula(module.id), isTrue);
    for (final id in [1, 2, 3, 4]) {
      expect(hasCuratedCpuFormula(module.id, sequence: id), isFalse);
      controller.updateParam('sequence', id);
      await expectLater(
        renderCpuFrame(
          moduleId: module.id,
          params: controller.params,
          viewPan: controller.view.pan,
          viewZoom: 1,
          iterations: 200,
          bailout: 4,
          juliaC: Vector2.zero(),
          width: 2,
          height: 2,
        ),
        throwsUnsupportedError,
      );
      expect(
        GpuHealthProbe().currentPrecisionDecision(controller).usesCpuRenderer,
        isFalse,
      );
    }
  });
}
