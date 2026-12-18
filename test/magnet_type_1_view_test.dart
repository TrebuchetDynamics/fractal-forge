import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/render_test_shader.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const id = 'magnet_type_1';
  final registry = ModuleRegistry();
  final module = registry.byId(id);
  final relief = module.builtInPresets.singleWhere(
    (preset) => preset.id == 'magnet1-relief',
  );
  for (final (preset, scheme) in [(module.defaultPreset, 0), (relief, 52)]) {
    for (final (w, h) in [(560, 480), (1024, 720)]) {
      test('Magnet I ${preset.name} fits at ${w}x$h', () async {
        expect(preset.params, {
          'iterations': 150,
          'bailout': 4,
          'colorScheme': scheme,
        });
        final view = preset.view;
        final data = await renderTestShaderFrame(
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
            view.zoom,
            150,
            4,
            scheme.toDouble(),
            0,
          ],
        );
        var left = w, top = h, right = -1, bottom = -1, lit = 0;
        for (var i = 0; i < w * h; i++) {
          if (data[4 * i] <= 8 && data[4 * i + 1] <= 8 && data[4 * i + 2] <= 8)
            continue;
          final x = i % w, y = i ~/ w;
          left = math.min(left, x);
          right = math.max(right, x);
          top = math.min(top, y);
          bottom = math.max(bottom, y);
          lit++;
        }
        final box = ui.Rect.fromLTRB(
          left.toDouble(),
          top.toDouble(),
          right + 1.0,
          bottom + 1.0,
        );
        debugPrint('Magnet $scheme $w: $box lit ${lit / (w * h)}');
        expect(lit, greaterThan(w * h * .06));
        expect([
          left,
          top,
          w - 1 - right,
          h - 1 - bottom,
        ], everyElement(greaterThan(0)));
        expect(box.center.dx, closeTo(w * .5, w * .02));
        expect(box.center.dy, closeTo(h * .5, h * .02));
      });
    }
  }
  test('Magnet I keeps the old camera in Classic and stored links', () async {
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    final classic = module.builtInPresets.first;
    expect(classic.id, 'magnet_type_1-classic');
    final saved = FractalPreset.fromJson(classic.toJson());
    final link = DeepLinkService.parseIncomingLink(
      'https://fractal.trebuchetdynamics.com/view?t=magnet_type_1&z=1.2&x=1&p.colorScheme=0',
    )!;
    expect(link.type, id);
    for (final camera in [saved.view, link.toViewState()]) {
      expect(
        await controller.loadState(
          moduleId: id,
          params: saved.params,
          view: camera,
        ),
        isTrue,
      );
      expect(
        [controller.view.pan.x, controller.view.pan.y, controller.view.zoom],
        [1, 0, 1.2],
      );
      expect(controller.view.zoom, isNot(module.defaultPreset.view.zoom));
    }
  });
}
