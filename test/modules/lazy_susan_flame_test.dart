// Third-party: lazy-susan, see THIRD_PARTY_NOTICES.md
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/features/renderer/cpu/cpu_fractal_renderer.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/diagnostics/gpu_health_probe.dart';
import 'package:flutter_fractals/features/viewer/rendering/cpu_fallback_pane.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FractalControllerWidgetHarness h;
  late FractalModule module;
  setUp(() {
    h = FractalControllerWidgetHarness();
    module = h.registry.byId('fractal_flame');
    h.controller.selectModule(module, animate: false);
  });
  tearDown(() => h.dispose());

  Future<Uint8List> render(Map<String, Object> params, {Vector2? pan}) async {
    final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
    final shader = program.fragmentShader();
    final size = Size.square(pan == null ? 64 : 1);
    module.setUniforms(
      shader,
      FractalRenderState(
        params: params,
        view: h.controller.view.copyWith(pan: pan),
        transparentBackground: false,
      ),
      size,
      9,
    );
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(Offset.zero & size, Paint()..shader = shader);
    final picture = recorder.endRecording();
    final image = await picture.toImage(
      size.width.toInt(),
      size.height.toInt(),
    );
    try {
      return (await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!.buffer.asUint8List();
    } finally {
      image.dispose();
      picture.dispose();
      shader.dispose();
    }
  }

  test('one shader step matches the unit-disk twist at fixed time', () async {
    // Invert affine0 at time 9. The four first-step hashes are 0.106,
    // 0.330, 0.130 and 0.084, so all four probes use that transform.
    final a = .6 + .1 * math.sin(.027);
    for (final x in [0.0, .5, 1.0, 1.5]) {
      final p =
          Vector2(a * (x - .2) + .04, -.4 * (x - .2) + .1 * a) / (a * a + .16);
      final expected = x == .5 ? Vector2.all(math.sqrt(2) / 4) : Vector2(x, 0);
      final density = math.exp(-8 * p.distanceToSquared(expected));
      final level = math.log(1 + 5 * density) / math.log(6);
      final u = (level / .3).clamp(0, 1);
      final gray = (.5 + .5 * math.cos(2 * math.pi * (level * 1.5 + .0009)));
      final linear = (gray * u * u * (3 - 2 * u) * 1.2).clamp(0, 1);
      final srgb = linear < .0031308
          ? 12.92 * linear
          : 1.055 * math.pow(linear, 1 / 2.4) - .055;
      final pixel = await render({
        'iterations': 1,
        'variation': 41,
        'symmetry': 0,
        'colorScheme': 3,
      }, pan: p);
      expect(
        pixel.take(3),
        everyElement(closeTo(255 * srgb, 2)),
        reason: 'x=$x',
      );
      expect(pixel.last, 255);
    }
  });

  test(
    'preset round-trip restores 41 and identical pixels, not option 5',
    () async {
      final controller = h.controller;
      expect(controller.params['variation'], 3);
      final variation = module.parameters.singleWhere(
        (p) => p.id == 'variation',
      );
      expect(variation.options.map((o) => o.value), [0, 1, 2, 3, 4, 41]);
      for (var id = 5; id <= 40; id++) {
        controller.updateParam('variation', id);
        expect(controller.params['variation'], 3);
      }
      controller.updateParam('variation', 0);
      final linear = await render(controller.params);
      controller.updateParam('variation', 41);
      final saved = module.defaultPreset.copyWith(
        params: controller.params,
        isBuiltIn: false,
      );
      final restored = FractalPreset.fromJson(jsonDecode(jsonEncode(saved)));
      expect(restored.params['variation'], 41);
      expect(
        FractalMathematics.forModule(module).formula(controller.params),
        contains('π/2'),
      );
      final lazy = await render(controller.params);
      expect(lazy, isNot(orderedEquals(linear)));
      controller.updateParam('variation', 0);
      expect(await render(controller.params), orderedEquals(linear));
      await controller.applyPreset(restored);
      expect(controller.params['variation'], 41);
      expect(await render(controller.params), orderedEquals(lazy));
    },
  );

  testWidgets(
    'chip stores 41 and CPU fallback offers recovery, not a capture',
    (tester) async {
      await tester.pumpWidget(h.wrapScaffold(const FractalControlsHud()));
      await tester.pumpAndSettle();
      final chip = find.text('Lazy Susan');
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pump();
      expect(h.controller.params['variation'], 41);
      final boundary = GlobalKey();
      await tester.pumpWidget(
        h.wrapScaffold(CpuFallbackPane(boundaryKey: boundary)),
      );
      expect(find.textContaining('Switch to GPU'), findsOneWidget);
      expect(find.byType(CpuFractalRenderer), findsNothing);
      expect(boundary.currentContext, isNull);
    },
  );

  test(
    'no sinusoidal CPU frame or CPU precision for 41; Linear still works',
    () async {
      Future<CpuRenderFrame> cpu(int id) => renderCpuFrame(
        moduleId: module.id,
        params: {'variation': id},
        viewPan: Vector2.zero(),
        viewZoom: 1,
        iterations: 20,
        bailout: 8,
        juliaC: Vector2.zero(),
        width: 2,
        height: 2,
      );
      await expectLater(cpu(41), throwsUnsupportedError);
      expect((await cpu(0)).rgba, hasLength(16));
      final probe = GpuHealthProbe();
      final controller = h.controller;
      await controller.applyPreset(
        module.defaultPreset.copyWith(
          view: controller.view.copyWith(zoom: 1e10),
        ),
      );
      probe.refreshPrecision(controller);
      controller.updateParam('variation', 41);
      expect(
        probe.currentPrecisionDecision(controller).usesCpuRenderer,
        isFalse,
      );
      probe.refreshPrecision(controller);
      expect(
        probe.currentPrecisionDecision(controller).cpuFallbackPending,
        isFalse,
      );
      controller.updateParam('variation', 0);
      expect(
        probe.currentPrecisionDecision(controller).usesCpuRenderer,
        isTrue,
      );
    },
  );
}
