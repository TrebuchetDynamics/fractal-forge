import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

import '../helpers/viewer_test_app.dart';

const _id = 'druid';

Future<void> _checkFrame(
  FractalController controller,
  int side,
  String step,
) async {
  final module = controller.module;
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    final size = Size.square(side.toDouble());
    module.setUniforms(
      shader,
      FractalRenderState(
        params: controller.params,
        view: controller.view,
        transparentBackground: false,
      ),
      size,
      0,
    );
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(Offset.zero & size, Paint()..shader = shader);
    picture = recorder.endRecording();
    frame = await picture.toImage(side, side);
    final data = (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    var dark = 0, centerLit = 0, edgeDark = 0;
    final inset = side * 15 ~/ 100;
    for (var y = 0; y < side; y++) {
      for (var x = 0; x < side; x++) {
        final i = (y * side + x) * 4;
        if (data.getUint8(i) <= 8 &&
            data.getUint8(i + 1) <= 8 &&
            data.getUint8(i + 2) <= 8) {
          dark++;
          if (x == 0 || y == 0 || x == side - 1 || y == side - 1) edgeDark++;
        } else if (x >= inset &&
            y >= inset &&
            x < side - inset &&
            y < side - inset) {
          centerLit++;
        }
      }
    }
    final fraction = dark / (side * side);
    debugPrint(
      'Druid $step $side near-black $fraction, central lit $centerLit, dark perimeter $edgeDark',
    );
    // Keep the dark interior visible, with colored exterior on all four sides.
    expect(fraction, inExclusiveRange(.05, .5));
    expect(centerLit, greaterThan(0));
    expect(edgeDark, 0);
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  const size = Size.square(480);
  for (final dpr in [1, 2]) {
    testWidgets('Druid opens and resets inside a square at DPR $dpr', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.devicePixelRatio = dpr.toDouble();
      tester.view.physicalSize = size * dpr.toDouble();
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = FractalController(ModuleRegistry());
      addTearDown(controller.dispose);
      var opened = false;
      await tester.pumpWidget(
        await viewerTestApp(
          controller: controller,
          extraProviders: [Provider.value(value: await PresetStore.create())],
          home: Scaffold(
            body: FractalCatalogScreen(onOpenViewer: (_, _) => opened = true),
          ),
        ),
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
      });
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('catalogSearchToggleButton')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('catalogSearchField')),
        'Druid Fractal',
      );
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final tile = find.byKey(const Key('catalogModuleCard_core.$_id'));
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(opened, isTrue);
      expect(controller.module.id, _id);

      final opening = controller.view;
      await tester.runAsync(() => _checkFrame(controller, 480 * dpr, 'open'));
      controller.updateView(opening.copyWith(zoom: 2));
      controller.resetView(viewport: size);
      await tester.runAsync(() => _checkFrame(controller, 480 * dpr, 'reset'));
      expect(controller.view.pan, opening.pan);
      expect(controller.view.zoom, opening.zoom);
    });
  }

  test(
    'Druid fitting leaves saved and explicit link cameras unchanged',
    () async {
      final registry = ModuleRegistry();
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(registry.byId(_id), animate: false);
      final preset = controller.module.defaultPreset;
      final explicit = preset.view.copyWith(
        pan: Vector2(-.25, .125),
        zoom: 1,
        rotation: Vector3(.25, .5, .75),
      );
      final saved = FractalPreset.fromJson(
        preset.copyWith(view: explicit).toJson(),
      );
      await controller.applyPreset(saved);
      expect(
        controller.viewForReset(viewport: size).zoom,
        lessThan(explicit.zoom),
      );
      void checkStoredView() {
        expect(controller.view.pan, explicit.pan);
        expect(controller.view.zoom, explicit.zoom);
        expect(controller.view.rotation, explicit.rotation);
      }

      checkStoredView();
      final uri = DeepLinkService.buildUri(
        moduleId: _id,
        params: controller.params,
        view: controller.view,
        includeDefaults: true,
      );
      controller.resetView(viewport: size);
      final link = DeepLinkService.parseIncomingLink(uri.toString())!;
      expect(link.type, _id);
      controller.updateView(link.toViewState());
      checkStoredView();
    },
  );
}
