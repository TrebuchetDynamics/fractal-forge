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

void _checkOpening({
  required String id,
  required String name,
  required Map<String, num> expectedParams,
  required String historicalUrl,
  required List<double> historicalCamera,
}) {
  for (final size in [
    const Size.square(480),
    const Size.square(600),
    const Size(800, 480),
  ]) {
    testWidgets('$name fits when opened from Explore at $size', (tester) async {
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
      await tester.enterText(find.byKey(const Key('catalogSearchField')), name);
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final tile = find.byKey(Key('catalogModuleCard_core.$id'));
      await tester.ensureVisible(tile);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(opened, isTrue);
      expect(controller.module.id, id);
      expect(controller.params['colorScheme'], 0);
      for (final entry in expectedParams.entries) {
        expect(controller.params[entry.key], entry.value, reason: entry.key);
      }
      final link = DeepLinkService.parseIncomingLink(historicalUrl)!;
      expect(link.type, id);
      final saved = link.toViewState();
      expect([saved.pan.x, saved.pan.y, saved.zoom], historicalCamera);
      await tester.runAsync(() => _checkFrame(controller, size));
      expect(controller.view.zoom, lessThan(saved.zoom));
      final restored = await controller.loadState(
        module: controller.registry.byId(link.type),
        params: link.toParams(),
        view: saved,
      );
      expect(restored, isTrue);
      expect(controller.view.zoom, saved.zoom);
      expect(controller.view.pan, saved.pan);
    });
  }
}

void main() {
  _checkOpening(
    id: 'celtic_power6_julia',
    name: 'Celtic⁶ Julia',
    expectedParams: const {'iterations': 200, 'power': 6.0},
    historicalUrl:
        'https://fractal.trebuchetdynamics.com/view?t=celtic_power6_julia&z=1.320588&x=-0.523529&y=0.152941&p.colorScheme=0',
    historicalCamera: [-0.523529, 0.152941, 1.320588],
  );
  _checkOpening(
    id: 'magnet2_julia',
    name: 'Magnet II Julia',
    expectedParams: const {'iterations': 200, 'bailout': 10.0},
    historicalUrl:
        'https://fractal.trebuchetdynamics.com/view?t=magnet2_julia&z=0.6958824&x=-0.468627&y=0.011765&p.colorScheme=0',
    historicalCamera: [-0.468627, 0.011765, 0.6958824],
  );
  _checkOpening(
    id: 'f0513_sec_z_c',
    name: 'sec(z²)+c',
    expectedParams: const {'iterations': 140, 'bailout': 4.0},
    historicalUrl:
        'https://fractal.trebuchetdynamics.com/view?t=f0513_sec_z_c&z=1.384118&x=-0.762745&y=0.181176&p.colorScheme=0',
    historicalCamera: [-0.762745, 0.181176, 1.384118],
  );
}
