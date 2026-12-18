import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/burning_ship_degrees.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/render_test_shader.dart';

Future<Uint8List> _render(
  FractalModule module,
  int w,
  int h,
  double factor,
) async {
  final preset = module.defaultPreset;
  final view = preset.view;
  final params = preset.params;
  return renderTestShaderFrame(
    program: await ui.FragmentProgram.fromAsset(module.shaderAsset),
    shaderAsset: module.shaderAsset,
    width: w,
    height: h,
    uniforms: [
      0,
      w.toDouble(),
      h.toDouble(),
      view.pan.x,
      view.pan.y,
      view.zoom * factor,
      for (final key in ['iterations', 'bailout', 'colorScheme'])
        (params[key] as num).toDouble(),
      0,
    ],
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const id = 'burning_ship_power6_julia';

  for (final (w, h, factor) in [
    (480, 480, 1.0),
    (480, 480, .75),
    (480, 480, 2.0),
    (1024, 720, 1.0),
  ]) {
    test('Burning Ship⁶ Julia boundary at ${w}x$h and $factor×', () async {
      final rgba = await _render(ModuleRegistry().byId(id), w, h, factor);
      double luma(int i) =>
          .2126 * rgba[i] + .7152 * rgba[i + 1] + .0722 * rgba[i + 2];
      var sum = 0.0, squares = 0.0;
      final edges = List.filled(4, 0);
      for (var y = 0; y < h; y++) {
        for (var x = 0; x < w; x++) {
          final i = 4 * (w * y + x);
          final value = luma(i);
          sum += value;
          squares += value * value;
          // A broad gradient can have high variance but no sharp contours.
          if ((x > 0 && (value - luma(i - 4)).abs() > 32) ||
              (y > 0 && (value - luma(i - 4 * w)).abs() > 32)) {
            edges[(x < w ~/ 2 ? 0 : 1) + (y < h ~/ 2 ? 0 : 2)]++;
          }
        }
      }
      final mean = sum / (w * h);
      final sd = math.sqrt(squares / (w * h) - mean * mean);
      debugPrint('Julia $w $factor× luma SD $sd, edges $edges');
      expect(sd, greaterThanOrEqualTo(8.0));
      expect(edges, everyElement(greaterThan(50)));
    });
  }

  test(
    'the degree aliases leave the Julia defaults and pixels intact',
    () async {
      final registry = ModuleRegistry();
      final julia = registry.byId(id);
      expect(burningShipDegrees, isNot(contains(id)));
      expect(
        julia.shaderAsset,
        endsWith('/burning_ship_power6_julia_gpu.frag'),
      );
      final before = await _render(julia, 480, 480, 1);
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(registry.byId('burning_ship_power6'));
      expect(controller.module.id, 'burning_ship');
      expect(controller.params['power'], 6);
      controller.selectModule(registry.byId(id));
      expect(controller.module.id, id);
      expect(controller.params, {
        'bailout': 4,
        'iterations': 200,
        'colorScheme': 52,
      });
      expect(controller.view.pan.length, 0);
      expect(controller.view.zoom, .2);
      expect(await _render(controller.module, 480, 480, 1), before);
    },
  );

  test('a persisted Classic view keeps its own camera and palette', () async {
    SharedPreferences.setMockInitialValues({});
    final registry = ModuleRegistry();
    final module = registry.byId(id);
    final saved = module.builtInPresets.single.copyWith(
      id: 'saved',
      isBuiltIn: false,
    );
    final store = await PresetStore.create();
    await store.saveUserPreset(saved);
    final reopened = await PresetStore.create();
    final loaded = (await reopened.loadUserPresets(id)).single;
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    controller.selectModule(module);
    await controller.applyPreset(loaded);
    expect(controller.module.id, id);
    expect(controller.view.pan.x, -0.707843137254902);
    expect(controller.view.pan.y, 0.0792156862745098);
    expect(controller.view.zoom, 1.2747058823529414);
    expect(controller.params['colorScheme'], 0);
    expect(
      (await reopened.loadUserPresets(id)).single.toJson(),
      saved.toJson(),
    );
    expect(module.defaultPreset.params['colorScheme'], isNot(0));
  });
}
