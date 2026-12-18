import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _id = 'f0146_basilica_julia';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=f0146_basilica_julia&z=1.25&p.colorScheme=0';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId(_id);
  FractalViewState opening(ui.Size size) {
    final bounds = FractalController.wholeShapeBoundsFor(_id);
    return bounds == null
        ? module.defaultPreset.view
        : fitPlaneBounds(bounds, size);
  }

  for (final width in [480, 560]) {
    test('Basilica Julia shows both lobes inside ${width}x480', () async {
      final size = ui.Size(width.toDouble(), 480);
      final view = opening(size);
      expect(view.zoom, closeTo(1 / (3.24 * 1.1), 1e-9));
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final shader = program.fragmentShader();
      addTearDown(shader.dispose);
      Future<Uint32List> render(bool transparent) async {
        final recorder = ui.PictureRecorder();
        FractalCanvas(
          module: module,
          state: FractalRenderState(
            params: module.defaultPreset.params,
            view: view,
            transparentBackground: transparent,
          ),
          shader: shader,
          time: 0,
        ).paint(ui.Canvas(recorder), size);
        final picture = recorder.endRecording();
        final image = await picture.toImage(width, 480);
        try {
          final bytes = (await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          ))!;
          return bytes.buffer.asUint32List(bytes.offsetInBytes, width * 480);
        } finally {
          image.dispose();
          picture.dispose();
        }
      }

      final colors = <int, int>{};
      for (final pixel in await render(false)) {
        colors[pixel] = (colors[pixel] ?? 0) + 1;
      }
      final modal =
          colors.values.reduce((a, b) => a > b ? a : b) / (width * 480);
      // The transparent Julia pass marks the interior with alpha 0.85.
      final mask = Uint8List.view((await render(true)).buffer);
      bool inside(int i) => mask[4 * i + 3] < 255;
      var left = 0, right = 0, perimeter = 0, boundary = 0;
      for (var i = 0; i < width * 480; i++) {
        if (!inside(i)) continue;
        final x = i % width, y = i ~/ width;
        if (x == 0 || x == width - 1 || y == 0 || y == 479) {
          perimeter++;
          continue;
        }
        if (x < width / 2 - 80) left++;
        if (x >= width / 2 + 80) right++;
        if (!inside(i - 1) ||
            !inside(i + 1) ||
            !inside(i - width) ||
            !inside(i + width))
          boundary++;
      }
      debugPrint(
        'Basilica $width modal $modal left $left right $right boundary $boundary edge $perimeter zoom ${view.zoom}',
      );
      // At either width the outline spans 1,900 interior boundary pixels,
      // with 4,834 pixels in each side lobe region. Allow raster variation.
      expect(modal, lessThan(.15));
      expect(perimeter, 0);
      expect(left, greaterThan(3500));
      expect(right, greaterThan(3500));
      expect(boundary, greaterThan(1300));
    });
  }
  test('Basilica saved cameras and the reported link bypass fitting', () async {
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    final link = DeepLinkService.parseIncomingLink(_url)!;
    final original = module.defaultPreset;
    final explicit = original.copyWith(
      view: original.view.copyWith(
        pan: Vector2(.25, -.5),
        rotation: Vector3(.25, .5, .75),
        zoom: 2,
      ),
      params: {...original.params, 'iterations': 192},
    );
    for (final preset in [
      ...module.builtInPresets,
      explicit,
      original.copyWith(view: link.toViewState()),
    ]) {
      final data = preset.toJson();
      final saved = FractalPreset.fromJson(data);
      expect(
        await controller.loadState(
          moduleId: saved.moduleId,
          params: saved.params,
          view: saved.view,
        ),
        isTrue,
      );
      expect(
        saved
            .copyWith(view: controller.view, params: controller.params)
            .toJson(),
        data,
      );
      expect(
        controller.view.zoom,
        isNot(opening(const ui.Size.square(480)).zoom),
      );
    }
    expect(controller.view.zoom, 1.25);
    expect(controller.view.pan, Vector2.zero());
    expect(controller.view.rotation, Vector3.zero());
    expect(controller.params, original.params);
  });
}
