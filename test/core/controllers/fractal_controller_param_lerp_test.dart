import 'dart:math';

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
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

  // A module with a choice parameter and a float parameter that Edit both
  // randomizes, and a seed whose draw changes both.
  ({FractalController controller, Map<String, Object> from, Map<String, Object> target, String choice, String number})
      startGlide(ModuleRegistry registry) {
    final module = registry.byId('mandelbox_shape_inversion');
    for (var seed = 0; seed < 50; seed++) {
      final reference = FractalController(registry);
      reference.selectModule(module, animate: false);
      final from = reference.params;
      reference.randomizeParams(animate: false, random: Random(seed));
      final target = reference.params;
      reference.dispose();
      final choice = module.parameters
          .where((p) =>
              p.type == FractalParamType.enumeration &&
              target[p.id] != from[p.id])
          .firstOrNull;
      final number = module.parameters
          .where((p) =>
              p.type == FractalParamType.float &&
              ((target[p.id]! as num) - (from[p.id]! as num)).abs() > 0.2)
          .firstOrNull;
      if (choice == null || number == null) continue;
      final controller = FractalController(registry);
      controller.selectModule(module, animate: false);
      controller.randomizeParams(random: Random(seed));
      return (
        controller: controller,
        from: from,
        target: target,
        choice: choice.id,
        number: number.id,
      );
    }
    fail('no seed changes a choice and a float parameter');
  }

  testWidgets('choice parameters switch on the first animation tick',
      (tester) async {
    final glide = startGlide(ModuleRegistry());
    addTearDown(glide.controller.dispose);

    await tester.pump(const Duration(milliseconds: 16));

    final params = glide.controller.params;
    expect(params[glide.choice], glide.target[glide.choice]);
    final from = glide.from[glide.number]! as num;
    final target = glide.target[glide.number]! as num;
    final value = params[glide.number]! as num;
    expect(value, isNot(from));
    expect(value, isNot(target));
    expect((value - from).sign, (target - from).sign);
    expect((value - from).abs(), lessThan((target - from).abs()));

    await tester.pump(const Duration(milliseconds: 700));
  });

  testWidgets('the last animation tick changes no choice parameter',
      (tester) async {
    final glide = startGlide(ModuleRegistry());
    final controller = glide.controller;
    addTearDown(controller.dispose);

    for (var tick = 0; tick < 35; tick++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(controller.isAnimatingParams, isTrue);
    final before = controller.params;
    await tester.pump(const Duration(milliseconds: 16));
    expect(controller.isAnimatingParams, isFalse);
    final after = controller.params;

    expect(after, glide.target);
    for (final param in controller.module.parameters) {
      if (param.type == FractalParamType.boolean ||
          param.type == FractalParamType.enumeration ||
          param.type == FractalParamType.decimalInteger ||
          param.type == FractalParamType.turnRule) {
        expect(after[param.id], before[param.id], reason: param.id);
      }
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
