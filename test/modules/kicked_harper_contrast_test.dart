import 'dart:ui' as ui;

import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/renderer/diagnostics/render_audit_metrics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final module = ModuleRegistry().byId('kicked_harper_map');
  final preset = module.defaultPreset;
  late ui.FragmentProgram program;

  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });

  Future<img.Image> render(ui.Size size) async {
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          transparentBackground: false,
          params: preset.params,
          view: preset.view,
        ),
        size,
        0,
      );
      final recorder = ui.PictureRecorder();
      ui.Canvas(
        recorder,
      ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
      picture = recorder.endRecording();
      frame = await picture.toImage(size.width.toInt(), size.height.toInt());
      final bytes = (await frame.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!;
      return img.Image.fromBytes(
        width: frame.width,
        height: frame.height,
        bytes: bytes.buffer,
        numChannels: 4,
      );
    } finally {
      frame?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  for (final size in const [
    ui.Size.square(480),
    ui.Size.square(600),
    ui.Size(800, 480),
  ]) {
    test(
      'Kicked Harper opens with visible resonance contrast at $size',
      () async {
        expect(preset.view.zoom, closeTo(.7, 1e-6));
        expect(preset.params['colorScheme'], 0);
        expect(preset.params['mode'], 0);
        final metrics = RenderAuditMetrics.fromImage(await render(size));
        expect(metrics.nonTransparentRatio, 1);
        // The Linux catalog audit flags standard deviations below 10 on 0–255.
        expect(metrics.luminanceStdDev, greaterThanOrEqualTo(10));
      },
    );
  }
}
