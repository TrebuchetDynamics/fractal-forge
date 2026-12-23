import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_thumbnail_cache.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _asset =
    'shaders/trigonometric_and_transcendental/elementary_trig/tangent_gpu.frag';
const _catalogId = 'core.tangent';

Future<Uint8List> _render(
  FractalModule module,
  int side, {
  ui.FragmentProgram? program,
}) async {
  final preset = module.defaultPreset;
  final params = {...preset.params};
  if (side == 96) {
    final cap = CatalogThumbnailCache.maxIterationsFor(_catalogId);
    params['iterations'] = (params['iterations'] as num).clamp(0, cap);
    params['colorScheme'] = CatalogThumbnailCache.paletteIndexForModule(
      module,
    )!;
  }
  final shader =
      (program ?? await ui.FragmentProgram.fromAsset(module.shaderAsset))
          .fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    final size = ui.Size.square(side.toDouble());
    module.setUniforms(
      shader,
      FractalRenderState(
        params: params,
        view: preset.view,
        transparentBackground: false,
      ),
      size,
      0,
    );
    final recorder = ui.PictureRecorder();
    ui.Canvas(
      recorder,
    ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
    picture = recorder.endRecording();
    frame = await picture.toImage(side, side);
    return (await frame.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    ))!.buffer.asUint8List();
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  final registry = ModuleRegistry();
  final module = registry.byId('tangent');
  final preset = module.defaultPreset;

  test('Tangent frames both poles on open, reset and catalog preview', () {
    expect(module.shaderAsset, _asset);
    expect(preset.view.pan, Vector2.zero());
    expect(preset.view.zoom, .25);
    expect(preset.view.rotation, Vector3.zero());
    expect(preset.params, {'iterations': 150, 'bailout': 4, 'colorScheme': 0});
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    controller.selectModule(module, animate: false, resetView: true);
    expect(encodeSavedView(controller.view), encodeSavedView(preset.view));
    expect(controller.params, preset.params);
    expect(CatalogThumbnailCache.viewOverrideFor(_catalogId), isNull);
    expect(CatalogThumbnailCache.paletteIndexForModule(module), 0);
    expect(CatalogThumbnailCache.maxIterationsFor(_catalogId), 150);
    // Web/mobile cap GPU work at 160; desktop's shader ceiling and the
    // iteration slider are 500. Neither truncates this opening or thumbnail.
    expect(GpuIterationPolicy.webMaxGpuIterations, greaterThanOrEqualTo(150));
    expect(
      GpuIterationPolicy.mobileMaxGpuIterations,
      greaterThanOrEqualTo(150),
    );
    expect(module.parameters.singleWhere((p) => p.id == 'iterations').max, 500);
    expect(
      File(_asset).readAsStringSync(),
      contains('const int MAX_ITERS = 500;'),
    );
  });

  test('Tangent preserves the reported compact URL and saved camera', () async {
    const url =
        'https://fractal.trebuchetdynamics.com/view?t=tangent&p.colorScheme=16';
    final link = DeepLinkService.parseIncomingLink(url)!;
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    expect(
      await controller.loadState(
        moduleId: link.type,
        params: link.toParams(),
        view: link.toViewState(),
      ),
      isTrue,
    );
    expect(controller.view.zoom, 1);
    expect(controller.view.pan, Vector2.zero());
    expect(controller.view.rotation, Vector3.zero());
    expect(controller.params, {
      'iterations': 150,
      'bailout': 4,
      'colorScheme': 16,
    });
    expect(
      DeepLinkService.buildWebUri(
        moduleId: controller.module.id,
        params: controller.params,
        view: controller.view,
      ).toString(),
      url,
    );
    const saved = {
      'panX': 1.571,
      'panY': -.125,
      'zoom': 8.5,
      'rotX': 0,
      'rotY': 0,
      'rotZ': 0,
    };
    const params = {'iterations': 390, 'bailout': 6.0, 'colorScheme': 53};
    expect(
      await controller.loadState(
        moduleId: 'tangent',
        params: params,
        view: decodeSavedView('tangent', saved),
      ),
      isTrue,
    );
    expect(encodeSavedView(controller.view), saved);
    expect(controller.params, params);
  });

  test('CPU uses tan(z)+c from zero for bounded and escaping orbits', () {
    final formula = cpuFormulaForModuleId('tangent');
    // Independent complex-tan samples: the first stays bounded for 150
    // steps; the second escapes on step two, near the first pole.
    for (final (x, y, expected) in [
      (0.7, .15, (20.059, 119.102, 239.418)),
      (1.5, .1, (6.003, 219.910, 152.154)),
    ]) {
      final rgb = formula(x, y, 150, 4, Vector2.zero());
      expect(rgb, formula(x, -y, 150, 4, Vector2.zero()));
      expect(rgb.$1, closeTo(expected.$1, .001));
      expect(rgb.$2, closeTo(expected.$2, .001));
      expect(rgb.$3, closeTo(expected.$3, .001));
    }
  });

  test('Tangent viewer and thumbnail retain both pole fans', () async {
    // Flutter 3.47.9 Linux flutter_tester, time 0. Compare RGB levels
    // directly at 96px and box-filter the 192px viewer to the same grid.
    final golden = img
        .decodePng(File('test/modules/fixtures/tangent.png').readAsBytesSync())!
        .getBytes(order: img.ChannelOrder.rgb);
    for (final side in [96, 192]) {
      final frame = img.Image.fromBytes(
        width: side,
        height: side,
        numChannels: 4,
        bytes: (await _render(module, side)).buffer,
      );
      final pixels = img
          .copyResize(
            frame,
            width: 96,
            interpolation: img.Interpolation.average,
          )
          .getBytes(order: img.ChannelOrder.rgb);
      var error = 0;
      for (var i = 0; i < pixels.length; i++) {
        error += (pixels[i] - golden[i]).abs();
      }
      final mean = error / pixels.length;
      debugPrint('Tangent ${side}px mean RGB error: $mean');
      // Allow one level of backend variation plus four levels for the
      // viewer's subpixel sampling of the thin pole boundaries.
      expect(mean, lessThan(side == 96 ? 1 : 5));
    }
  });

  test(
    'Tangent opening and thumbnail stay within the orbit work budget',
    () async {
      // Instrument the shipped shader, not a second implementation of its loop.
      // One red-channel byte per pixel counts actual complex tangent evaluations.
      final source = File(_asset)
          .readAsStringSync()
          .replaceFirst('void main() {', 'void main() { float work = 0.0;')
          .replaceFirst(
            'float cx = cos(z.x);',
            'work += 1.0; float cx = cos(z.x);',
          )
          .split('float pole =')
          .first;
      const name = 'tangent_work.frag';
      File('build/$name').writeAsStringSync(
        '$source fragColor = vec4(work / 255.0, 0.0, 0.0, 1.0); }',
      );
      final engine = File(Platform.resolvedExecutable).parent.path;
      final build = await Process.run('timeout', [
        '30',
        '$engine/impellerc',
        '--sksl',
        '--runtime-stage-vulkan',
        '--iplr',
        '--input=build/$name',
        '--include=$engine/shader_lib',
        '--sl=build/unit_test_assets/$name',
        '--spirv=build/$name.spirv',
      ]);
      expect(build.exitCode, 0, reason: '${build.stdout}${build.stderr}');
      final program = await ui.FragmentProgram.fromAsset(name);
      for (final side in [96, 192]) {
        final pixels = await _render(module, side, program: program);
        var total = 0, peak = 0;
        for (var i = 0; i < pixels.length; i += 4) {
          total += pixels[i];
          if (pixels[i] > peak) peak = pixels[i];
        }
        final mean = total / (side * side);
        debugPrint('Tangent ${side}px: $mean steps/pixel, peak $peak');
        // Flutter 3.47.9 Linux: 17.03 (96px), 16.68 (192px). Allow
        // ~17% over the higher mean for float cycle detection, but require
        // slow orbits to actually reach the requested 150 in both frames.
        expect(peak, 150);
        expect(mean, lessThanOrEqualTo(20));
      }
    },
  );
}
