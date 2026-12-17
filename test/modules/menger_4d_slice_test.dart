import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart' show GlobalKey;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector3;

const _id = 'menger_4d_slice';

// Build occupied children recursively, independently of the shader's digit scan.
typedef Cell = (int, int, int, int);
Set<Cell> _cells(int levels) {
  var parents = {(0, 0, 0, 0)};
  for (var level = 0; level < levels; level++) {
    parents = {
      for (final (x, y, z, w) in parents)
        for (var a = 0; a < 3; a++)
          for (var b = 0; b < 3; b++)
            for (var c = 0; c < 3; c++)
              for (var d = 0; d < 3; d++)
                if ([a, b, c, d].where((digit) => digit == 1).length <= 1)
                  (3 * x + a, 3 * y + b, 3 * z + c, 3 * w + d),
    };
  }
  return parents;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final renderer = FourierOffscreenRenderer();
  FractalModule map() => registry.byId(_id);

  Future<ui.Image> render(FractalPreset preset, int side) async {
    final image = await renderer.render(
      snapshot: FractalRenderSnapshot(
        module: registry.byId(preset.moduleId),
        state: FractalRenderState(
          params: preset.params,
          view: preset.view,
          transparentBackground: true,
        ),
        time: 0,
        glowEnabled: false,
        glowSigma: 1,
        glowIntensity: 0,
        kaleidoscopeEnabled: false,
        kaleidoscopeSectors: 8,
        kaleidoscopeMirror: false,
        kaleidoscopeRotation: 0,
        kaleidoscopeMirrorMode: 0,
      ),
      width: side,
      height: side,
    );
    addTearDown(image.dispose);
    return image;
  }

  Future<Uint8List> rgba(ui.Image image) async => (await image.toByteData(
    format: ui.ImageByteFormat.rawRgba,
  ))!.buffer.asUint8List();

  test(
    '81 slice positions sample cell centers and 48 first-level cells survive',
    () {
      final m = map();
      final slider = m.parameters.singleWhere((p) => p.id == 'sliceIndex');
      expect(
        [slider.min, slider.max, slider.step, slider.defaultValue],
        [0, 80, 1, 0],
      );
      final depth = m.parameters.singleWhere((p) => p.id == 'depth');
      expect([depth.min, depth.max, depth.step], [1, 4, 1]);
      expect(
        m.parameters.map((p) => p.id),
        unorderedEquals(['depth', 'sliceIndex', 'colorScheme']),
      );
      final cells = _cells(1);
      expect(cells.length, 48);
      expect(
        [
          for (final k in [13, 40, 67])
            cells.where((p) => p.$4 == k ~/ 27).length,
        ],
        [20, 8, 20],
      );
      expect(_cells(2).length, 48 * 48);
    },
  );

  Future<Uint8List> at(int depth, int k, int size, {Vector3? rotation}) async {
    final p = map().defaultPreset;
    return rgba(
      await render(
        p.copyWith(
          params: {...p.params, 'depth': depth, 'sliceIndex': k},
          view: p.view.copyWith(
            rotation: rotation ?? Vector3.zero(),
            zoom: size == 27 ? 0.5 : 1,
          ),
        ),
        size,
      ),
    );
  }

  test('parallel rays obey half-open faces, thirds and misses', () async {
    // 9 square pixels span 1.5 units. Pixel i lies at (i-1)/6.
    for (final k in [13, 40, 67]) {
      final bytes = await at(1, k, 9);
      int alpha(int x, int y) => bytes[(9 * y + x) * 4 + 3];
      expect(alpha(0, 2), 0);
      expect(alpha(1, 2), 255);
      expect(alpha(3, 2), k == 40 ? 0 : 255);
      expect(alpha(4, 4), 0);
      expect(alpha(5, 2), 255);
      expect(alpha(7, 2), 0);
      expect(alpha(8, 2), 0);
    }
  });

  test('a quarter turn preserves half-open face and third ownership', () async {
    // Looking along +x swaps the fixed x coordinate for z. The mask is
    // symmetric under that permutation, even on a ternary boundary.
    final front = await at(1, 40, 9);
    final side = await at(1, 40, 9, rotation: Vector3(0, math.pi / 2, 0));
    for (var i = 3; i < front.length; i += 4) {
      expect(side[i], front[i], reason: 'pixel ${i ~/ 4}');
    }
  });

  test('an oblique ray enters through a hole and hits the far layer', () async {
    // At pixel (8,7) the ray has y=0 and x+z/2=sqrt(5)/20 relative to
    // the center. At z=1/2, x is in the middle third. At z=-1/4 both
    // x and z are outer digits. A middle w excludes this entire ray.
    final rotation = Vector3(0, math.atan(0.5), 0);
    const alpha = (7 * 15 + 8) * 4 + 3;
    expect((await at(1, 13, 15, rotation: rotation))[alpha], 255);
    expect((await at(1, 40, 15, rotation: rotation))[alpha], 0);
  });

  test(
    'depth two GPU masks match all nine sections of 2304 occupied cells',
    () async {
      final cells = _cells(2);
      for (var w = 0; w < 9; w++) {
        final bytes = await at(2, 9 * w + 4, 27);
        final projection = {
          for (final cell in cells)
            if (cell.$4 == w) (cell.$1, cell.$2),
        };
        for (var y = 0; y < 27; y++) {
          for (var x = 0; x < 27; x++) {
            final hit = projection.contains((x - 9, y - 9));
            expect(
              bytes[(27 * y + x) * 4 + 3],
              hit ? 255 : 0,
              reason: 'x=$x y=$y w=$w',
            );
          }
        }
      }
      final rotated = await at(4, 40, 64, rotation: Vector3(.5, -.7, .12));
      final hits = [
        for (int i = 3; i < rotated.length; i += 4)
          if (rotated[i] > 0) i,
      ];
      expect(hits.length, inInclusiveRange(1, 4095));
      expect(rotated, isNot(equals(await at(4, 40, 64))));
    },
  );
  test(
    'edited view reopens from the store and exports the same pixels',
    () async {
      SharedPreferences.setMockInitialValues({});
      final controller = FractalController(registry)
        ..selectModule(map(), animate: false);
      addTearDown(controller.dispose);
      controller.updateParam('depth', 3);
      controller.updateParam('sliceIndex', 40);
      final angles = Vector3(.44, -.31, .2);
      controller.updateRotation(angles);
      controller.updateZoom(1.25);
      FractalPreset current() => map().defaultPreset.copyWith(
        id: 'slice',
        isBuiltIn: false,
        params: controller.params,
        view: controller.view,
      );
      const side = 64;
      final before = await rgba(await render(current(), side));
      // FractalRenderer injects a scaled iteration budget into the live frame.
      // It must not change the selected geometry relative to preset/export.
      final liveFrame = current().copyWith(
        params: {...controller.params, 'iterations': 160},
      );
      expect(await rgba(await render(liveFrame, side)), before);
      await (await PresetStore.create()).saveUserPreset(current());
      controller.resetParams();
      expect(controller.params['sliceIndex'], 0);
      expect(controller.params['depth'], 2);
      expect(controller.view.rotation, angles);
      controller.resetView(viewport: const ui.Size.square(64));
      expect(controller.view.rotation, map().defaultPreset.view.rotation);
      expect(controller.view.zoom, map().defaultPreset.view.zoom);
      final saved = (await (await PresetStore.create()).loadUserPresets(
        _id,
      )).single;
      await controller.applyPreset(saved);
      expect(controller.params['sliceIndex'], 40);
      expect(controller.params['depth'], 3);
      expect(controller.view.rotation, angles);
      expect(controller.view.zoom, 1.25);
      final reopened = await render(current(), side);
      expect(await rgba(reopened), before);
      final png = (await reopened.toByteData(
        format: ui.ImageByteFormat.png,
      ))!.buffer.asUint8List();
      final exported = await const ExportService()
          .withCapture((_) async => png)
          .captureWithOptions(
            GlobalKey(),
            options: const ExportOptions(
              format: ExportFormat.png,
              resolution: ExportResolution.custom,
              customWidth: side,
              customHeight: side,
              transparentBackground: true,
            ),
            screenWidth: side.toDouble(),
            screenHeight: side.toDouble(),
          );
      expect(
        img.decodePng(exported)!.getBytes(order: img.ChannelOrder.rgba),
        before,
      );
    },
  );
}
