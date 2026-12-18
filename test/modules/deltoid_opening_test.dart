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

const _id = 'deltoid';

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
    var centralDark = 0;
    final marginX = (width * .15).round();
    final marginY = (height * .15).round();
    for (var i = 0; i < width * height; i++) {
      final j = 4 * i;
      if (data.getUint8(j) > 8 ||
          data.getUint8(j + 1) > 8 ||
          data.getUint8(j + 2) > 8) {
        continue;
      }
      dark++;
      final x = i % width, y = i ~/ width;
      if (x >= marginX &&
          x < width - marginX &&
          y >= marginY &&
          y < height - marginY) {
        centralDark++;
      }
    }
    final share = dark / (width * height);
    // The central 70% must straddle the boundary at both aspect ratios.
    final centralShare =
        centralDark / ((width - 2 * marginX) * (height - 2 * marginY));
    expect(centralShare, inInclusiveRange(.2, .55));
    // Reviewed software shader captures, with tolerance for edge pixels.
    expect(share, closeTo(width == 480 ? .201 : .141, .01));
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  for (final size in [const Size.square(480), const Size(1024, 720)]) {
    testWidgets('Deltoid Fractal fits when opened from Explore at $size', (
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
        'Deltoid Fractal',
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
      expect(controller.params['iterations'], 150);
      expect(controller.params['bailout'], 4);
      await tester.runAsync(() => _checkFrame(controller, size));
      expect(controller.view.pan, Vector2(-.2, 0));
      expect(controller.view.zoom, .3);
    });
  }

  test('Classic and the reported link retain the old Deltoid view', () async {
    final registry = ModuleRegistry();
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    final classic = registry.byId(_id).builtInPresets.single;
    expect(classic.id, 'deltoid-classic');
    final saved = FractalPreset.fromJson(classic.toJson());
    expect(
      await controller.loadState(
        moduleId: _id,
        params: saved.params,
        view: saved.view,
      ),
      isTrue,
    );
    expect(
      controller.view.pan,
      Vector2(-.3568627450980393, .061960784313725495),
    );
    expect(controller.view.zoom, 1.4052941176470588);
    final link = DeepLinkService.parseIncomingLink(
      'https://fractal.trebuchetdynamics.com/view?t=deltoid&z=1.405294&x=-0.356863&y=0.061961&p.colorScheme=0',
    )!;
    expect(
      await controller.loadState(
        moduleId: link.type,
        params: link.toParams(),
        view: link.toViewState(),
      ),
      isTrue,
    );
    expect(controller.view.pan, Vector2(-.356863, .061961));
    expect(controller.view.zoom, 1.405294);
    expect(controller.view.rotation, Vector3.zero());
    expect(controller.params, saved.params);
  });
}
