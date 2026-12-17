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
import 'package:vector_math/vector_math_64.dart' show Vector3;

import '../helpers/viewer_test_app.dart';

const _id = 'magnet1_julia';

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
    var spiral = 0, top = 0, right = 0;
    var clipped = 0, centralDark = 0;
    final insetX = (width * .15).round(), insetY = (height * .15).round();
    for (var i = 0; i < width * height; i++) {
      final j = 4 * i;
      // Palette zero has blue/cyan scrolls against pink and black.
      if (data.getUint8(j + 2) > data.getUint8(j) + 10) {
        spiral++;
        if (i < width) {
          top++;
        }
        if (i % width == width - 1) {
          right++;
        }
      }
      if (data.getUint8(j) > 8 ||
          data.getUint8(j + 1) > 8 ||
          data.getUint8(j + 2) > 8) {
        continue;
      }
      dark++;
      final x = i % width, y = i ~/ width;
      if (x >= insetX &&
          x < width - insetX &&
          y >= insetY &&
          y < height - insetY) {
        centralDark++;
      }

      if (i % width == 0 ||
          i % width == width - 1 ||
          i < width ||
          i >= width * (height - 1)) {
        clipped++;
      }
    }
    final share = dark / (width * height);
    final centerArea = (width - insetX * 2) * (height - insetY * 2);
    debugPrint(
      '$_id $size near-black $share, central $centralDark/$centerArea, '
      'spiral pixels $spiral, top $top, right $right',
    );
    if (width > height) {
      expect([top, right], [0, 0], reason: 'cropped spirals');
    }
    expect(spiral, greaterThan(0));
    expect(centralDark, lessThan(centerArea), reason: 'solid black center');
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
  for (final size in [const Size.square(480), const Size(1024, 720)]) {
    testWidgets('Magnet I Julia fits when opened from Explore at $size', (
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
        'Magnet I Julia',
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
      expect(controller.params['bailout'], 10);
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=magnet1_julia&z=0.9605882&x=-0.478431&y=-0.170196&p.colorScheme=0',
      )!;
      expect(link.type, _id);
      final saved = link.toViewState();
      expect(
        [saved.pan.x, saved.pan.y, saved.zoom],
        [-0.478431, -0.170196, 0.9605882],
      );
      await tester.runAsync(() => _checkFrame(controller, size));
      expect(controller.view.zoom, lessThan(saved.zoom));
      final original = controller.module.defaultPreset;
      final stored = FractalPreset.fromJson(
        original
            .copyWith(
              view: original.view.copyWith(rotation: Vector3(.25, .5, .75)),
            )
            .toJson(),
      );
      await controller.applyPreset(stored);
      expect(controller.view.pan, original.view.pan);
      expect(controller.view.zoom, original.view.zoom);
      expect(controller.view.rotation, Vector3(.25, .5, .75));
      controller.updateView(saved);
      expect(controller.view.zoom, saved.zoom);
      expect(controller.view.pan, saved.pan);
    });
  }
}
