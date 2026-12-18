import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/render_test_shader.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const size = ui.Size.square(480);
  for (final id in ['multijulia5', 'multijulia11']) {
    test('$id frames the outline and keeps detail at twice the zoom', () async {
      final registry = ModuleRegistry();
      final module = registry.byId(id);
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(module, animate: false);
      final preset = module.defaultPreset;
      await controller.applyPreset(preset);
      final bounds = FractalController.wholeShapeBoundsFor(id);
      if (bounds != null) controller.updateView(fitPlaneBounds(bounds, size));
      final opening = controller.view;
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      Future<({double black, int edge, int centerLit})> measure(
        FractalViewState view,
      ) async {
        final pixels = await renderTestShaderFrame(
          program: program,
          shaderAsset: module.shaderAsset,
          width: 480,
          height: 480,
          uniforms: [
            0,
            480,
            480,
            view.pan.x,
            view.pan.y,
            view.zoom,
            200,
            4,
            0,
            0,
          ],
        );
        var black = 0, edge = 0, centerLit = 0;
        for (var y = 0; y < 480; y++) {
          for (var x = 0; x < 480; x++) {
            final i = (y * 480 + x) * 4;
            if (pixels[i] <= 8 && pixels[i + 1] <= 8 && pixels[i + 2] <= 8) {
              black++;
              if (x == 0 || x == 479 || y == 0 || y == 479) edge++;
            } else if (x >= 72 && x < 408 && y >= 72 && y < 408) {
              centerLit++;
            }
          }
        }
        return (black: black / (480 * 480), edge: edge, centerLit: centerLit);
      }

      final frame = await measure(opening);
      final zoomed = await measure(opening.copyWith(zoom: opening.zoom * 2));
      // Keep the original camera available for preset and share-link replay.
      await controller.applyPreset(preset);
      expect(controller.view.pan, preset.view.pan);
      expect(controller.view.zoom, preset.view.zoom);
      if (id == 'multijulia5') {
        final link = DeepLinkService.parseIncomingLink(
          'https://fractal.trebuchetdynamics.com/view?t=multijulia5&z=1.01&x=-0.372549&y=0.065098&p.colorScheme=0',
        )!;
        controller.updateView(link.toViewState());
        expect(
          [controller.view.pan.x, controller.view.pan.y, controller.view.zoom],
          [-.372549, .065098, 1.01],
        );
      }
      controller.resetView(viewport: size);
      final reset = await measure(controller.view);
      debugPrint('$id open $frame, reset $reset, 2x $zoomed');
      expect(frame.black, inExclusiveRange(.1, .65));
      expect(frame.edge, 0);
      expect(frame.centerLit, greaterThan(0));
      expect(zoomed.black, lessThan(.85));
      expect(zoomed.centerLit, greaterThan(0));
      expect(controller.view.pan, opening.pan);
      expect(controller.view.zoom, opening.zoom);
      expect(reset, frame);
    });
  }
}
