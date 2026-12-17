// Third-party: par-threeply, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_filter.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/render_test_shader.dart';

const _asset = 'shaders/strange_attractors/threeply_gpu.frag';
const _width = 128, _height = 96;

// Scalar reference, independent of fragment precision and palette.
(double, double) _step(double x, double y, double a, double b, double c) {
  final d = (math.cos(b) * math.sin(x) + c - math.sin(a + b + c) * x).abs();
  return (x == 0 ? y : (x < 0 ? y + d : y - d), a - x);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  test('ten simultaneous signed steps match high-precision scalar orbits', () {
    final defaults = registry.byId('threeply').defaultPreset.params;
    final [a, b, c] = [
      for (final id in ['a', 'b', 'c']) defaults[id] as double,
    ];
    expect([a, b, c], [-55, -1, -42]);
    // Independently evaluated at 50 decimal digits. The previous reference
    // abscissa fixes the next ordinate, not the newly computed abscissa.
    for (final (x0, y0, xs) in [
      (
        0.1,
        0.0,
        [
          -42.00339796198207,
          -37.67991714260513,
          7.388046230212607,
          -63.07354762678652,
          -56.42395461936684,
          17.653866637882135,
          -51.20118670858667,
          -59.57674633863304,
          4.10216065476109,
          -40.218145247583905,
        ],
      ),
      (
        -0.1,
        0.0,
        [
          41.99660203801793,
          -121.47455179839282,
          -69.81330999319069,
          68.79222295849199,
          -66.8023079038737,
          -120.49374618933622,
          38.406517214052855,
          1.8232684223351763,
          -135.9287727111123,
          -20.48173780912073,
        ],
      ),
      (
        0.0,
        0.25,
        [
          0.25,
          -97.00967253833149,
          -41.82667086777364,
          59.57651040761552,
          -89.2720932555138,
          -105.91119234716287,
          53.42387589477356,
          -21.73016669752584,
          -78.74414572626675,
          -30.00973458356163,
        ],
      ),
    ]) {
      var x = x0, y = y0;
      for (var i = 0; i < xs.length; i++) {
        (x, y) = _step(x, y, a, b, c);
        expect(x, closeTo(xs[i], 1e-8));
        expect(y, closeTo(-55 - (i == 0 ? x0 : xs[i - 1]), 1e-8));
      }
    }
  });

  test('all coefficients have finite limits and reject non-finite input', () {
    final controller = FractalController(registry)
      ..selectModule(registry.byId('threeply'), animate: false);
    addTearDown(controller.dispose);
    for (final id in ['a', 'b', 'c']) {
      final p = controller.module.parameters.singleWhere((p) => p.id == id);
      expect(p.showInControls, isTrue);
      expect(p.min.isFinite && p.max.isFinite && p.min < p.max, isTrue);
      controller.updateParam(id, p.max + 1);
      expect(controller.params[id], p.max);
      controller.updateParam(id, double.nan);
      expect(controller.params[id], p.defaultValue);
    }
  });

  test(
    'asymmetric shader samples measure the orbit after 50 discarded steps, not Hopalong',
    () async {
      final program = await ui.FragmentProgram.fromAsset(_asset);
      final rgba = await renderTestShaderFrame(
        program: program,
        shaderAsset: _asset,
        width: _width,
        height: _height,
        uniforms: [0, 128, 96, -0.23, -0.32, 1.04, 20, 4, 0, 1, -55, -1, -42],
      );
      var x = 0.1, y = 0.0;
      final orbit = <(double, double)>[];
      for (var i = 0; i < 70; i++) {
        (x, y) = _step(x, y, -55, -1, -42);
        if (i >= 50) orbit.add((x, y));
      }
      for (final (col, row) in [
        (95, 64),
        (25, 17),
        (30, 85),
        (103, 80),
        (47, 68), // Close to the last discarded point, not a retained one.
        (64, 48),
      ]) {
        final px = (col + .5 - 64) * 100 / (96 * 1.04) - 23;
        final py = (row + .5 - 48) * 100 / (96 * 1.04) - 32;
        final distance = orbit
            .map(
              (p) => math.sqrt(math.pow(px - p.$1, 2) + math.pow(py - p.$2, 2)),
            )
            .reduce(math.min);
        expect(
          rgba[(row * _width + col) * 4 + 3],
          closeTo(255 * math.exp(-distance * .35), 5),
          reason: '($col,$row)',
        );
      }
    },
  );

  test(
    'Explore, edit, reset, saved replay and frozen PNG use the same fitted viewport',
    () async {
      final query = CatalogSearchQuery.fromText('Threeply');
      final entry = CatalogRepository.fromRegistry(registry).exploreEntries
          .singleWhere((e) => query.matches(e, AppLocalizationsEn()));
      expect(entry.catalogId, 'core.threeply');
      expect(entry.category, 'Maps, flows and attractors');
      final module = entry.module;
      expect(module.shaderAsset, _asset);
      expect(module.shaderAsset, isNot(registry.byId('hopalong').shaderAsset));
      expect(module.defaultPreset.moduleId, module.id);
      final controls = module.parameters.where((p) => p.showInControls);
      expect(controls.map((p) => p.id), isNot(contains('bailout')));
      final controller = FractalController(registry)
        ..selectModule(module, animate: false);
      addTearDown(controller.dispose);
      final formula = entry.mathematics.formula(controller.params);
      expect(formula, contains('sign(x)'));
      expect(formula, contains('sin(a+b+c)'));
      expect(formula, contains('50'));
      final renderer = FourierOffscreenRenderer();
      FractalRenderSnapshot freeze() => FractalRenderSnapshot(
        module: controller.module,
        state: FractalRenderState(
          params: controller.params,
          view: controller.view,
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
      Future<ui.Image> draw(FractalRenderSnapshot snapshot) async {
        final image = await renderer.render(
          snapshot: snapshot,
          width: _width,
          height: _height,
        );
        addTearDown(image.dispose);
        return image;
      }

      Future<List<int>> pixels() async =>
          (await (await draw(freeze())).toByteData())!.buffer.asUint8List();
      final view = controller.view;
      expect((view.pan.x, view.pan.y, view.zoom), (-0.23, -0.32, 0.86));
      final frozen = freeze();
      final original = await pixels();
      expect({for (var i = 3; i < original.length; i += 4) original[i]}, {255});
      expect(
        {for (var i = 0; i < original.length; i += 4) original[i]}.length,
        greaterThan(40),
      );
      SharedPreferences.setMockInitialValues({});
      await (await PresetStore.create()).saveUserPreset(
        module.defaultPreset.copyWith(
          id: 'threeply-saved',
          isBuiltIn: false,
          params: controller.params,
          view: view,
        ),
      );
      controller.updateParam('b', -0.9);
      final edited = await pixels();
      expect(
        [
          for (var i = 0; i < edited.length; i += 4)
            if (edited[i] != original[i]) i,
        ].length,
        greaterThan(100),
      );
      controller.resetSession();
      expect(await pixels(), original);
      controller.updateParam('c', -41.5);
      expect(await pixels(), isNot(original));
      controller.updateZoom(1.5);
      final saved = await (await PresetStore.create()).loadUserPresets(
        module.id,
      );
      await controller.applyPreset(saved.single);
      expect(await pixels(), original);
      controller.updateParam('a', -54.5);
      expect(await pixels(), isNot(original));
      controller.updateZoom(2);
      final export = await const ExportService()
          .withCapture((_) async {
            final image = await draw(frozen);
            return (await image.toByteData(
              format: ui.ImageByteFormat.png,
            ))!.buffer.asUint8List();
          })
          .captureWithOptions(
            GlobalKey(),
            options: const ExportOptions(
              format: ExportFormat.png,
              resolution: ExportResolution.custom,
              customWidth: _width,
              customHeight: _height,
            ),
            screenWidth: 128,
            screenHeight: 96,
          );
      final png = img.decodePng(export)!;
      expect((png.width, png.height), (_width, _height));
      expect(png.getBytes(order: img.ChannelOrder.rgba), original);
    },
  );
}
