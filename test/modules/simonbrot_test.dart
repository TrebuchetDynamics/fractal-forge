// Third-party: kf2-simonbrot, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_coloring.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId('simonbrot');
  final preset = module.defaultPreset;

  test(
    'Simonbrot CPU escapes at step 12 for c=0.5 and stays bounded at -1',
    () {
      final formula = cpuFormulaForModuleId('simonbrot');
      final zero = Vector2.zero();
      // escapeTime checks the radius before each update, not after the cap.
      expect(formula(.5, 0, 12, 4, zero), kInsideColor);
      final escaped = formula(.5, 0, 400, 4, zero);
      expect(escaped, isNot(kInsideColor));
      expect(formula(.5, 0, 13, 4, zero), escaped);
      expect(formula(-1, 0, 400, 4, zero), kInsideColor);
    },
  );

  test('Full Set frames the default and Simonbrot Relief', () {
    final overview = module.builtInPresets.singleWhere(
      (p) => p.id == 'simonbrot-overview',
    );
    expect(overview.name, 'Full Set');
    expect(overview.params, {
      'iterations': 150,
      'bailout': 4,
      'colorScheme': 0,
    });
    expect(overview.view.pan, Vector2(-.23, .17));
    expect(overview.view.zoom, .4);
    expect(preset.params, overview.params);
    expect(preset.view.pan, overview.view.pan);
    expect(preset.view.zoom, overview.view.zoom);
    final relief = module.builtInPresets.singleWhere(
      (p) => p.id == 'simonbrot-relief',
    );
    expect(relief.name, 'Simonbrot Relief');
    expect(relief.params, {'iterations': 200, 'bailout': 4, 'colorScheme': 55});
    expect(relief.view.pan, overview.view.pan);
    expect(relief.view.zoom, overview.view.zoom);
  });

  test('saved Relief and shared cameras override the new default', () async {
    final controller = FractalController(registry)
      ..selectModule(module, animate: false);
    addTearDown(controller.dispose);
    final saved = FractalPreset.fromJson({
      'id': 'simonbrot-relief',
      'name': 'Simonbrot Relief',
      'moduleId': 'simonbrot',
      'params': {'iterations': 205, 'bailout': 5.0, 'colorScheme': 55},
      'view': {'panX': -.5, 'panY': .25, 'zoom': 3.0},
    });
    expect(saved.id, 'simonbrot-relief');
    await controller.applyPreset(saved);
    void checkState() {
      expect(controller.module.id, 'simonbrot');
      expect(controller.params, {
        'iterations': 205,
        'bailout': 5,
        'colorScheme': 55,
      });
      expect(controller.view.pan, Vector2(-.5, .25));
      expect(controller.view.zoom, 3);
    }

    checkState();
    final uri = DeepLinkService.buildUri(
      moduleId: controller.module.id,
      params: controller.params,
      view: controller.view,
    );
    final link = DeepLinkService.parseIncomingLink(uri.toString())!;
    controller.selectModule(module, resetView: true, animate: false);
    expect(
      await controller.loadState(
        moduleId: link.type,
        params: link.toParams(),
        view: link.toViewState(),
      ),
      isTrue,
    );
    checkState();
  });

  for (final (width, height) in [(128, 128), (128, 224), (224, 128)]) {
    test('Simonbrot $width x $height frames the fourth-power set', () async {
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final shader = program.fragmentShader();
      addTearDown(shader.dispose);
      final size = ui.Size(width.toDouble(), height.toDouble());
      module.setUniforms(
        shader,
        FractalRenderState(
          params: preset.params,
          view: preset.view,
          transparentBackground: true,
        ),
        size,
        0,
      );
      final recorder = ui.PictureRecorder();
      ui.Canvas(
        recorder,
      ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
      final picture = recorder.endRecording();
      addTearDown(picture.dispose);
      final image = await picture.toImage(width, height);
      addTearDown(image.dispose);
      final rgba = (await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!;
      var interior = 0;
      final side = math.min(width, height);
      var margin = side;
      var mismatch = 0;
      for (var y = 0; y < height; y++) {
        for (var x = 0; x < width; x++) {
          final bounded = rgba.getUint8(4 * (y * width + x) + 3) == 0;
          if (bounded) {
            interior++;
            margin = math.min(margin, math.min(x, width - 1 - x));
            margin = math.min(margin, math.min(y, height - 1 - y));
          }
          final cx = (x + .5 - width / 2) / side / .4 - .23;
          final cy = (y + .5 - height / 2) / side / .4 + .17;
          if (bounded != _boundedAt(cx, cy)) mismatch++;
        }
      }
      print(
        'Simonbrot $width x $height: interior=$interior margin=$margin mismatch=$mismatch',
      );
      expect(interior / (side * side), inInclusiveRange(.25, .45));
      expect(margin, greaterThanOrEqualTo(6));
      expect(mismatch / (width * height), lessThan(.01));
    });
  }
}

// Independently square the product z * (|x| + i|y|), not the two factors.
bool _boundedAt(double cx, double cy) {
  var x = 0.0;
  var y = 0.0;
  for (var i = 0; i < 400; i++) {
    final re = x * x.abs() - y * y.abs();
    final im = x * y.abs() + y * x.abs();
    x = re * re - im * im + cx;
    y = 2 * re * im + cy;
    if (x * x + y * y > 16) return false;
  }
  return true;
}
