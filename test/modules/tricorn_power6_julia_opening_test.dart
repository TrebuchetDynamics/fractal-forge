import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_test_app.dart';

const _id = 'tricorn_power6_julia';

Future<void> _checkFrame(FractalController controller, Size size) async {
  final module = controller.module;
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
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
    ui.Canvas(recorder).drawRect(Offset.zero & size, Paint()..shader = shader);
    picture = recorder.endRecording();
    final width = size.width.toInt(), height = size.height.toInt();
    frame = await picture.toImage(width, height);
    final data = (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    var dark = 0;
    var clipped = 0;
    for (var i = 0; i < width * height; i++) {
      final j = 4 * i;
      if (data.getUint8(j) > 8 ||
          data.getUint8(j + 1) > 8 ||
          data.getUint8(j + 2) > 8) {
        continue;
      }
      dark++;
      if (i % width == 0 ||
          i % width == width - 1 ||
          i < width ||
          i >= width * (height - 1)) {
        clipped++;
      }
    }
    final share = dark / (width * height);
    // Both the nonescaping interior and the colored exterior must be visible.
    expect(
      share,
      inInclusiveRange(.12, .65),
      reason: 'near-black share at $size',
    );
    expect(clipped, 0, reason: 'the set must fit inside the frame at $size');
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  for (final size in [
    const Size.square(480),
    const Size.square(600),
    const Size(800, 480),
  ]) {
    testWidgets('Tricorn⁶ Julia fits when opened from Explore at $size', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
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
        'Tricorn⁶ Julia',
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
      expect(controller.params['colorScheme'], 0);
      expect(controller.params['iterations'], 200);
      expect(controller.params['power'], 6.0);
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=tricorn_power6_julia&z=1.260588&x=-0.466667&y=0.168627&p.colorScheme=0',
      )!;
      expect(link.type, _id);
      final saved = link.toViewState();
      expect(
        [saved.pan.x, saved.pan.y, saved.zoom],
        [-0.466667, 0.168627, 1.260588],
      );
      await tester.runAsync(() => _checkFrame(controller, size));
      expect(controller.view.zoom, lessThan(saved.zoom));
      final restored = await controller.loadState(
        module: controller.registry.byId(link.type),
        params: link.toParams(),
        view: saved,
        animateModule: false,
      );
      expect(restored, isTrue);
      expect(controller.view.zoom, saved.zoom);
      expect(controller.view.pan, saved.pan);
    });
  }
}
