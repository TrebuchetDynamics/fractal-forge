import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_favorites_store.dart';
import 'package:flutter_fractals/features/renderer/diagnostics/render_audit_metrics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/render_test_shader.dart';

Future<img.Image> _render(
  FractalModule module,
  int w,
  int h, {
  FractalViewState? view,
  Map<String, Object>? params,
}) async {
  final preset = module.defaultPreset;
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  final size = ui.Size(w.toDouble(), h.toDouble());
  module.setUniforms(
    shader,
    FractalRenderState(
      params: params ?? preset.params,
      view: view ?? preset.view,
      transparentBackground: false,
    ),
    size,
    0,
  );
  final recorder = ui.PictureRecorder();
  ui.Canvas(
    recorder,
  ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
  final picture = recorder.endRecording();
  final image = await picture.toImage(w, h);
  final data = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
  image.dispose();
  picture.dispose();
  shader.dispose();
  return img.Image.fromBytes(
    width: w,
    height: h,
    bytes: data.buffer,
    bytesOffset: data.offsetInBytes,
    numChannels: 4,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const id = 'f0166_chebyshev_julia';
  final registry = ModuleRegistry();
  final module = registry.byId(id);
  final preset = module.defaultPreset;
  test('Chebyshev Julia clears the default thumbnail thresholds', () async {
    expect(preset.params['juliaCReal'], -2);
    expect(preset.params['juliaCImag'], 0);
    final m = RenderAuditMetrics.fromImage(await _render(module, 96, 96));
    debugPrint(
      'Chebyshev SD ${m.luminanceStdDev}, black ${m.blackPixelRatio}, dominant ${m.dominantColorRatio}',
    );
    expect(m.luminanceStdDev, greaterThanOrEqualTo(15));
    expect(m.blackPixelRatio, lessThanOrEqualTo(.85));
    expect(m.dominantColorRatio, lessThanOrEqualTo(.85));
  });
  for (final moved in [false, true]) {
    test('escape bands track the finite segment (moved=$moved)', () async {
      const w = 1280, h = 720;
      final view = moved
          ? preset.view.copyWith(
              pan: Vector2(.25, -.25),
              zoom: preset.view.zoom * 1.25,
            )
          : preset.view;
      final frame = await _render(module, w, h, view: view);
      final scale = h * view.zoom;
      int column(double x) => (w / 2 + (x - view.pan.x) * scale).round();
      final y = (h / 2 - view.pan.y * scale).round();
      expect(column(-2), greaterThan(0));
      expect(column(2), lessThan(w));
      // Count adjacent changes along a perpendicular through the segment.
      // A smooth, low-contrast field or a single painted line fails this check.
      double variation(double x) {
        double total = 0;
        final col = column(x);
        for (var row = y - 24; row < y + 24; row++) {
          final a = frame.getPixel(col, row), b = frame.getPixel(col, row + 1);
          total += (a.r - b.r).abs() + (a.g - b.g).abs() + (a.b - b.b).abs();
        }
        return total;
      }

      for (final x in [-1.9, 0.0, 1.9]) {
        expect(variation(x), greaterThan(1500));
      }
      for (final x in [-2.3, 2.3]) {
        expect(variation(x), lessThan(200));
      }
    });
  }
  test(
    'reset restores the new view, saved presets and links keep Classic',
    () async {
      SharedPreferences.setMockInitialValues({
        'catalog_favorite_ids': ['core.$id'],
      });
      final favorites = CatalogFavoritesStore();
      addTearDown(favorites.dispose);
      await favorites.loaded;
      expect(favorites.contains('core.$id'), isTrue);
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(module, animate: false);
      final classic = module.builtInPresets.singleWhere(
        (p) => p.name == 'Classic',
      );
      expect(classic.view.zoom, 1.25);
      expect(classic.params['colorScheme'], 0);
      final store = await PresetStore.create();
      await store.saveUserPreset(
        classic.copyWith(id: 'mine', isBuiltIn: false),
      );
      final saved = (await (await PresetStore.create()).loadUserPresets(
        id,
      )).single;
      await controller.applyPreset(saved);
      expect(controller.view.zoom, 1.25);
      expect(controller.params['colorScheme'], 0);
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=$id&x=0.2&y=-0.1&z=3&p.colorScheme=2',
      )!;
      expect(
        await controller.loadState(
          moduleId: link.type,
          params: link.toParams(),
          view: link.toViewState(),
        ),
        isTrue,
      );
      expect(controller.view.pan, Vector2(.2, -.1));
      expect(controller.view.zoom, 3);
      expect(controller.params['colorScheme'], 2);
      controller.resetView(viewport: const ui.Size(1280, 720));
      expect(controller.view.zoom, preset.view.zoom);
      expect(controller.view.pan, preset.view.pan);
      expect(controller.params['colorScheme'], 2);
      expect((await store.loadUserPresets(id)).single.toJson(), saved.toJson());
    },
  );
  test('only Chebyshev changes the selected exterior cycle', () async {
    final dendrite = registry.byId('f0143_dendrite_julia');
    expect(dendrite.shaderAsset, module.shaderAsset);
    final program = await ui.FragmentProgram.fromAsset(dendrite.shaderAsset);
    for (final entry in [dendrite, module]) {
      final params = {...entry.defaultPreset.params, 'colorScheme': 1};
      final view = entry.defaultPreset.view;
      final pixels = await _render(entry, 96, 96, params: params);
      final original = await renderTestShaderFrame(
        program: program,
        shaderAsset: entry.shaderAsset,
        width: 96,
        height: 96,
        uniforms: [
          0,
          96,
          96,
          0,
          0,
          view.zoom,
          280,
          4,
          1,
          (params['juliaCReal'] as num).toDouble(),
          (params['juliaCImag'] as num).toDouble(),
          0,
        ],
      );
      expect(
        pixels.getBytes(),
        entry == dendrite
            ? orderedEquals(original)
            : isNot(orderedEquals(original)),
      );
    }
  });
}
