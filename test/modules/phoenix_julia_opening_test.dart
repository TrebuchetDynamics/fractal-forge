import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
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

const _id = 'phoenix_julia';

Future<({double darkFraction, int darkEdges})> _measure(
  FractalController controller,
  Size size,
) async {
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
    return (darkFraction: share, darkEdges: clipped);
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  for (final size in [const Size.square(480), const Size(560, 480)]) {
    testWidgets('Phoenix Julia fits when opened from Explore at $size', (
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
        'Phoenix Julia',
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

      expect(controller.params, containsPair('iterations', 180));
      expect(controller.params, containsPair('bailout', 4));
      expect(controller.params, containsPair('colorScheme', 0));
      expect(controller.params, containsPair('juliaCReal', -.8));
      expect(controller.params, containsPair('juliaCImag', .156));
      final camera = controller.view;
      final opening = (await tester.runAsync(
        () => _measure(controller, size),
      ))!;
      controller.updateView(camera.copyWith(zoom: camera.zoom * 2));
      final zoomed = (await tester.runAsync(() => _measure(controller, size)))!;
      controller.resetView(viewport: size);
      expect(encodeSavedView(controller.view), encodeSavedView(camera));
      expect(camera.pan, Vector2(.08, 0));
      expect(camera.zoom, .29);
      expect(camera.rotation.length, 0);
      // At the corrected scale the interior covers 14–17% of the frame.
      expect(opening.darkFraction, inInclusiveRange(.12, .2));
      expect(opening.darkEdges, 0, reason: 'the outline fits inside the frame');
      expect(zoomed.darkFraction, inInclusiveRange(.25, .85));
    });
  }
  test(
    'Phoenix Julia resets to its default and preserves custom views',
    () async {
      final registry = ModuleRegistry();
      final module = registry.byId(_id);
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(module, animate: false);
      final preset = module.defaultPreset;
      final saved = preset.copyWith(
        params: {
          ...preset.params,
          'iterations': 231,
          'colorScheme': 3,
          'juliaCReal': -.67,
        },
        view: preset.view.copyWith(
          pan: Vector2(-.4, .25),
          zoom: 2.7,
          rotation: Vector3(.1, .2, .3),
        ),
      );
      final restored = FractalPreset.fromJson(saved.toJson());
      await controller.applyPreset(restored);
      expect(controller.params, saved.params);
      expect(encodeSavedView(controller.view), encodeSavedView(saved.view));
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=phoenix_julia&p.colorScheme=0',
      )!;
      expect(link.type, _id);
      final old = link.toViewState();
      expect(old.pan, Vector2.zero());
      expect(old.zoom, 1);
      for (final id in ['phoenix-julia-classic', 'phoenix_julia-classic']) {
        final classic = module.builtInPresets.singleWhere((p) => p.id == id);
        expect(encodeSavedView(classic.view), encodeSavedView(old));
        expect(classic.params, preset.params);
      }
      controller.updateView(old);
      expect(encodeSavedView(controller.view), encodeSavedView(old));
      controller.resetView();
      expect(encodeSavedView(controller.view), encodeSavedView(preset.view));
      expect(preset.view.pan, Vector2(.08, 0));
      expect(preset.view.zoom, .29);
      expect(controller.params, saved.params);
    },
  );
}
