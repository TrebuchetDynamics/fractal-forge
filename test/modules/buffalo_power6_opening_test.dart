import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/viewer_session_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

import '../helpers/render_test_shader.dart';

const _id = 'buffalo_power6';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=buffalo_power6&z=1.384118&x=-0.356863&y=0.138824&p.colorScheme=0';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId(_id);
  final preset = module.defaultPreset;
  for (final (w, h) in [(560, 480), (1024, 720)]) {
    test('Buffalo⁶ fits on open and reset at ${w}x$h', () async {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(module, animate: false);
      await controller.applyPreset(preset);
      final size = ui.Size(w.toDouble(), h.toDouble());
      final bounds = FractalController.wholeShapeBoundsFor(_id);
      if (bounds != null) controller.updateView(fitPlaneBounds(bounds, size));
      final opened = controller.view;
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      Future<({double dark, ui.Rect box, List<int> quarters})> measure(
        FractalViewState view,
      ) async {
        final data = await renderTestShaderFrame(
          program: program,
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
            200,
            4,
            0,
            0,
            6,
          ],
        );
        var minX = w, minY = h, maxX = -1, maxY = -1, count = 0;
        final quarters = List.filled(4, 0);
        for (var i = 0; i < w * h; i++) {
          if (data[4 * i] > 8 || data[4 * i + 1] > 8 || data[4 * i + 2] > 8)
            continue;
          count++;
          final x = i % w, y = i ~/ w;
          quarters[(x < w / 2 ? 0 : 1) + (y < h / 2 ? 0 : 2)]++;
          minX = math.min(x, minX);
          maxX = math.max(x, maxX);
          minY = math.min(y, minY);
          maxY = math.max(y, maxY);
        }
        return (
          dark: count / (w * h),
          box: ui.Rect.fromLTRB(
            minX.toDouble(),
            minY.toDouble(),
            maxX + 1.0,
            maxY + 1.0,
          ),
          quarters: quarters,
        );
      }

      final frame = await measure(opened);
      controller.updateView(opened.copyWith(zoom: 3));
      controller.resetView(viewport: size);
      final reset = controller.view;
      final wide = await measure(reset.copyWith(zoom: reset.zoom * .75));
      final detail = await measure(reset.copyWith(zoom: reset.zoom * 2));
      debugPrint(
        'Buffalo $w open $frame, .75x ${wide.dark}, 2x ${detail.dark}',
      );
      expect(reset.zoom, opened.zoom);
      expect(reset.pan, opened.pan);
      // The bounded set is black. A colored margin on every side keeps
      // its outline away from the crop.
      expect(frame.dark, inExclusiveRange(.1, .55));
      expect(frame.quarters, everyElement(greaterThan(w * h * .015)));
      expect(frame.box.left, greaterThan(5));
      expect(frame.box.top, greaterThan(5));
      expect(frame.box.right, lessThan(w - 5));
      expect(frame.box.bottom, lessThan(h - 5));
      expect(
        (frame.box.center - size.center(ui.Offset.zero)).distance,
        lessThan(h * .04),
      );
      for (final scaled in [wide, detail]) {
        expect(scaled.dark, inExclusiveRange(.03, .95));
      }
    });
  }
  test(
    'Buffalo⁶ reset preserves saved state and explicit share coordinates',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = await ViewerSessionStore.create();
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      final snapshot = ViewerSessionSnapshot(
        moduleId: _id,
        params: preset.params,
        view: preset.view.copyWith(
          pan: Vector2(.625, -.25),
          rotation: Vector3(.1, .2, .3),
          zoom: 2.25,
        ),
        transparentBackground: true,
        rotationLocked: true,
        glowEnabled: true,
        glowSigma: 2,
        glowIntensity: .45,
        fluidModeEnabled: true,
        fluidStrength: .5,
        kaleidoscopeEnabled: true,
        kaleidoscopeSectors: 6,
        kaleidoscopeMirror: false,
        kaleidoscopeRotation: .25,
        kaleidoscopeMirrorMode: 1,
        controlsVisible: false,
        fullscreenUnobtrusive: true,
        viewerActive: true,
      );
      await store.save(snapshot);
      final saved = store.load()!;
      expect(saved.toJson(), snapshot.toJson());
      expect(await saved.applyToController(controller), isTrue);
      expect(controller.view.pan, snapshot.view.pan);
      expect(controller.view.zoom, snapshot.view.zoom);
      expect(controller.view.rotation, snapshot.view.rotation);
      expect(controller.params, snapshot.params);
      expect(controller.transparentBackground, snapshot.transparentBackground);
      expect(controller.rotationLocked, snapshot.rotationLocked);
      expect(controller.glowEnabled, snapshot.glowEnabled);
      expect(controller.glowSigma, snapshot.glowSigma);
      expect(controller.glowIntensity, snapshot.glowIntensity);
      expect(controller.fluidModeEnabled, snapshot.fluidModeEnabled);
      expect(controller.fluidStrength, snapshot.fluidStrength);
      expect(controller.kaleidoscopeEnabled, snapshot.kaleidoscopeEnabled);
      expect(controller.kaleidoscopeSectors, snapshot.kaleidoscopeSectors);
      expect(controller.kaleidoscopeMirror, snapshot.kaleidoscopeMirror);
      expect(controller.kaleidoscopeRotation, snapshot.kaleidoscopeRotation);
      expect(
        controller.kaleidoscopeMirrorMode,
        snapshot.kaleidoscopeMirrorMode,
      );
      const size = ui.Size(560, 480);
      controller.resetView(viewport: size);
      expect(store.load()!.toJson(), snapshot.toJson());
      final fitted = controller.view;
      expect(fitted.rotation, Vector3.zero());
      final link = DeepLinkService.parseIncomingLink(_url)!;
      await controller.loadState(
        moduleId: link.type,
        params: preset.params,
        view: link.toViewState(),
      );
      expect(controller.module.id, _id);
      expect(
        [controller.view.pan.x, controller.view.pan.y, controller.view.zoom],
        [-.356863, .138824, 1.384118],
      );
      controller.resetView(viewport: size);
      expect(controller.view.zoom, fitted.zoom);
      expect(controller.view.pan, fitted.pan);
      expect(fitted.zoom, lessThan(1));
      expect(store.load()!.toJson(), snapshot.toJson());
    },
  );
}
