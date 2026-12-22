import 'dart:math';

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('randomization keeps the chosen Mandelbulb variant and palette',
      (tester) async {
    final registry = ModuleRegistry();
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    controller.selectModule(registry.byId('mandelbulb'), animate: false);
    controller.updateParam('fractalType', 1);
    controller.updateParam('colorScheme', 2);

    // Seed 0 would pick Mandelbulb instead of the manually selected Mandelbox.
    controller.randomizeParams(random: Random(0));
    await tester.pump(const Duration(milliseconds: 700));

    expect(controller.params['fractalType'], 1);
    expect(controller.params['colorScheme'], 2);

    // The same parameter ID is still randomized without the declaration.
    controller.selectModule(registry.byId('mandelbox_shape_inversion'),
        animate: false);
    final originalVariant = controller.params['fractalType'];
    controller.randomizeParams(animate: false, random: Random(0));
    expect(controller.params['fractalType'], isNot(originalVariant));
  });

  // testWidgets runs Timer.periodic on the fake clock driven by pump.
  testWidgets(
    'zooming during the randomize animation keeps the iteration increase',
    (tester) async {
      final registry = ModuleRegistry();
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(registry.byId('julia'), animate: false);

      // The running seed animation must not overwrite the new quality budget.
      controller.randomizeParams(random: Random(4));
      await tester.pump(const Duration(milliseconds: 100));

      final before = controller.params['iterations']! as num;
      controller.updateView(
        controller.view.copyWith(zoom: controller.view.zoom * 1e6),
        adaptIterationsForZoom: true,
      );
      final increased = controller.params['iterations']! as num;
      expect(
        increased,
        greaterThan(before),
        reason: 'the deep zoom must trigger an adaptive increase',
      );

      await tester.pump(const Duration(milliseconds: 16));
      expect(controller.params['iterations'], increased);

      await tester.pump(const Duration(milliseconds: 700));
      expect(controller.params['iterations'], increased);
    },
  );

  testWidgets('choice parameters switch on the first animation tick',
      (tester) async {
    final registry = ModuleRegistry();
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    final module = registry.byId('mandelbox_shape_inversion');
    controller.selectModule(module, animate: false);
    final start = controller.params;
    // Seed 0 changes the variant and increases the scale.
    final reference = FractalController(registry);
    addTearDown(reference.dispose);
    reference.selectModule(module, animate: false);
    reference.randomizeParams(animate: false, random: Random(0));
    final target = reference.params;

    controller.randomizeParams(random: Random(0));
    expect(controller.params, start);
    await tester.pump(const Duration(milliseconds: 16));
    final first = controller.params;
    await tester.pump(const Duration(milliseconds: 16 * 35));
    expect(controller.params, target);
    expect(target['fractalType'], isNot(start['fractalType']));
    expect(first['fractalType'], target['fractalType']);
    expect(first['power'],
        inExclusiveRange(start['power']! as num, target['power']! as num));
  });

  testWidgets('the last animation tick changes no choice parameter',
      (tester) async {
    final registry = ModuleRegistry();
    final wall = registry.byId('number_wall');
    final ant = registry.byId('langton_ant');
    // Combine all four types, then remove the drawable choices to exercise
    // Edit's built-in preset fallback with the same edited values.
    for (final drawChoices in [true, false]) {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      final preset = wall.defaultPreset.copyWith(moduleId: 'choice_glide');
      final module = FractalModule(
        id: preset.moduleId,
        displayName: (_) => 'Choice glide',
        dimension: wall.dimension,
        shaderAsset: wall.shaderAsset,
        parameters: [
          if (drawChoices) ...[
            wall.parameters.firstWhere((p) => p.id == 'source'),
            wall.parameters.firstWhere((p) => p.id == 'showGrid'),
          ],
          wall.parameters.firstWhere((p) => p.id == 'prime'),
          ant.parameters.firstWhere((p) => p.id == 'rule'),
        ],
        defaultPreset: preset,
        builtInPresets: [
          preset,
          preset.copyWith(id: 'other', view: preset.view.copyWith(zoom: 2)),
        ],
        setUniforms: wall.setUniforms,
      );
      controller.selectModule(module, animate: false);
      controller.updateParam('prime', '9007199254740993');
      controller.updateParam('rule', 'RLLR');
      if (drawChoices) controller.updateParam('showGrid', true);
      final start = controller.params;
      controller.randomizeParams(random: Random(0));
      await tester.pump(const Duration(milliseconds: 16));
      final first = controller.params;
      if (drawChoices) {
        expect(first['source'], isNot(start['source']));
        expect(first['showGrid'], isNot(start['showGrid']));
      }
      expect(first['prime'], '9007199254740993');
      expect(first['rule'], 'RLLR');
      await tester.pump(const Duration(milliseconds: 16 * 34));
      expect(controller.isAnimatingParams, isTrue);
      final before = controller.params;
      expect(before, first);
      await tester.pump(const Duration(milliseconds: 16));
      expect(controller.isAnimatingParams, isFalse);
      expect(controller.params, before);
      if (!drawChoices) expect(controller.view.zoom, 2);
    }
  });

  test('Edit keeps a parameter type that has no random draw', () {
    final registry = ModuleRegistry();
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    final module = registry.byId('langton_ant');
    controller.selectModule(module, animate: false);
    final rule = module.parameters
        .firstWhere((p) => p.type == FractalParamType.turnRule);
    controller.updateParam(rule.id, 'RLLR');
    final edited = controller.params[rule.id];
    expect(edited, isNot(rule.defaultValue));

    controller.randomizeParams(animate: false, random: Random(1));

    expect(controller.params[rule.id], edited);
  });
}
