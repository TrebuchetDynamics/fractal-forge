import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_test_app.dart';

const _id = 'f0105_inverse_multibrot_d_5';

typedef _Detail = ({double contrast, int pixels, Rect bounds});
Future<_Detail> _measure(
  FractalController controller,
  Size size,
  FractalViewState view,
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
        view: view,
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
    var sum = 0.0, squares = 0.0;
    var count = 0, minX = width, minY = height, maxX = 0, maxY = 0;
    // The outer palette ring steps by at most 39 luma levels in the
    // reviewed captures. The six detailed tips persist at 48 through 80.
    double luma(int i) =>
        .2126 * data.getUint8(i) +
        .7152 * data.getUint8(i + 1) +
        .0722 * data.getUint8(i + 2);
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        final j = 4 * (y * width + x);
        final value = luma(j);
        sum += value;
        squares += value * value;
        if ((x > 0 && (value - luma(j - 4)).abs() > 48) ||
            (y > 0 && (value - luma(j - 4 * width)).abs() > 48)) {
          count++;
          minX = math.min(minX, x);
          minY = math.min(minY, y);
          maxX = math.max(maxX, x);
          maxY = math.max(maxY, y);
        }
      }
    }
    final n = width * height, mean = sum / (width * height);
    final contrast = math.sqrt(squares / n - mean * mean);
    final bounds = Rect.fromLTRB(
      minX.toDouble(),
      minY.toDouble(),
      maxX + 1.0,
      maxY + 1.0,
    );
    return (contrast: contrast, pixels: count, bounds: bounds);
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  for (final size in [const Size.square(480), const Size(1024, 720)]) {
    testWidgets('Rational map z^-5 + c fits when opened from Explore at $size', (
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
        'Rational map z^-5 + c',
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
      expect(controller.params, {
        'power': -5.0,
        'colorScheme': 0,
        'bailout': 4.0,
        'iterations': 180,
      });
      final preset = controller.module.defaultPreset;
      expect(preset.view.zoom, 1);
      expect(preset.view.pan.length, 0);
      expect(preset.view.rotation.length, 0);
      Future<_Detail> measure(FractalViewState view) async =>
          (await tester.runAsync(() => _measure(controller, size, view)))!;
      final fresh = await measure(preset.view);
      expect(await measure(controller.view), fresh);
      final openingZoom = controller.view.zoom;
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=f0105_inverse_multibrot_d_5&p.colorScheme=0',
      )!;
      expect(link.type, _id);
      expect(
        await controller.loadState(
          moduleId: link.type,
          params: link.toParams(),
          view: link.toViewState(),
        ),
        isTrue,
      );
      expect(controller.view.zoom, openingZoom);
      expect(controller.view.pan.length, 0);
      expect(controller.view.rotation.length, 0);
      expect(controller.params, preset.params);

      // Old saves at the same coordinates encode an absolute unit camera.
      const unitCamera = {
        'panX': 0.0,
        'panY': 0.0,
        'zoom': 1.0,
        'rotX': 0.0,
        'rotY': 0.0,
        'rotZ': 0.0,
      };
      final saved = FractalPreset.fromJson({
        ...preset.toJson(),
        'isBuiltIn': false,
        'view': unitCamera,
      });
      expect(saved.toJson()['view'], unitCamera);
      await controller.applyPreset(saved);
      expect(controller.view.zoom, 1);
      expect(controller.view.pan.length, 0);
      expect(controller.view.rotation.length, 0);
      final original = await measure(controller.view);
      final uri = DeepLinkService.buildWebUri(
        moduleId: _id,
        params: controller.params,
        view: controller.view,
      );
      expect(DeepLinkService.parseUri(uri)!.toViewState().zoom, 1);
      controller.updateZoom(.75);
      final reference = await measure(controller.view);
      expect(original.contrast, lessThan(reference.contrast));
      expect(fresh.contrast, greaterThan(reference.contrast));
      expect(fresh.pixels, greaterThan(original.pixels));
      final margin = size.shortestSide * .04;
      expect(fresh.bounds.left, greaterThan(margin));
      expect(fresh.bounds.top, greaterThan(margin));
      expect(fresh.bounds.right, lessThan(size.width - margin));
      expect(fresh.bounds.bottom, lessThan(size.height - margin));
    });
  }
}
