import 'dart:math';

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ModuleRegistry registry;
  late FractalController controller;
  setUp(() {
    registry = ModuleRegistry();
    controller = FractalController(registry);
    addTearDown(controller.dispose);
  });

  testWidgets('Edit never moves the camera, including interrupted edits', (
    tester,
  ) async {
    for (final id in ['mandelbrot', 'julia', 'mandelbulb', 'angrybrot']) {
      controller.selectModule(registry.byId(id), animate: false);
      controller.updateZoom(3);
      final camera = _camera(controller.view);
      final revision = controller.viewJumpRevision;
      final start = controller.params;
      for (final seed in [1, 2]) {
        controller.randomizeEditParams(random: Random(seed));
        expect(controller.paramAnimationOwnsView, isFalse, reason: id);
        for (var tick = 0; tick < (seed == 1 ? 6 : 36); tick++) {
          await tester.pump(const Duration(milliseconds: 16));
          expect(_camera(controller.view), camera, reason: id);
          expect(controller.viewJumpRevision, revision, reason: id);
          expect(controller.params['colorScheme'], start['colorScheme']);
        }
      }
      expect(controller.params, isNot(start), reason: id);
      if (id == 'julia') {
        expect(controller.params['iterations'], start['iterations']);
        expect(controller.params['bailout'], start['bailout']);
      }
    }
  });

  test(
    'Edit avoids the saturated Aizawa iteration range on repeat presses',
    () {
      controller.selectModule(registry.byId('aizawa'), animate: false);
      for (final seed in [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]) {
        final before = controller.params;
        controller.randomizeEditParams(animate: false, random: Random(seed));
        final target = controller.params['iterations'] as int;
        // The shader caps at 48 and does not use bailout.
        expect(target, inInclusiveRange(20, 48));
        expect(target, isNot(min(48, before['iterations'] as int)));
        expect(controller.params, {...before, 'iterations': target});
      }
    },
  );

  test('Edit skips a rounded current choice and keeps detail settings', () {
    controller.selectModule(
      registry.byId('art_mondrian_subdivision'),
      animate: false,
    );
    controller.updateParam('iterations', 43);
    controller.updateParam('artSeed', 24.99);
    for (var seed = 0; seed < 10; seed++) {
      final before = controller.params;
      controller.randomizeEditParams(animate: false, random: Random(seed));
      final target = controller.params['artSeed'];
      expect(target, isIn([0, 25, 50, 74, 99]));
      expect(target, isNot((before['artSeed'] as double).round()));
      expect(controller.params, {...before, 'artSeed': target});
    }
  });

  test('Edit skips both the raw and snapped Fibonacci cone opening', () {
    controller.selectModule(
      registry.byId('fibonacci_cone_bloom'),
      animate: false,
    );
    for (var seed = 0; seed < 10; seed++) {
      controller.updateParam('power', 0.39);
      controller.randomizeEditParams(animate: false, random: Random(seed));
      expect(controller.params['power'], isIn([0.3, 0.48]));
    }
  });

  test('Barnsley Edit changes orbit parity even from a manual value', () {
    controller.selectModule(registry.byId('barnsley_j1'), animate: false);
    controller.updateParam('iterations', 301);
    for (final expected in [20, 21, 20]) {
      controller.randomizeEditParams(animate: false, random: Random(1));
      expect(controller.params['iterations'], expected);
    }
  });

  test('Edit skips equivalent shader levels between reviewed values', () {
    // An interrupted glide can be closer to the next slider value while
    // still rendering exactly the previous depth or capped loop count.
    for (final (id, current, equivalent) in [
      ('levy_c_curve', 74, 64),
      ('levy_c_curve', 79, 80),
      ('moore_curve', 50, 60),
      ('sierpinski_arrowhead', 49, 40),
      ('farey_diagram', 225, 500),
      ('f0209_peter_de_jong_attractor', 220, 500),
    ]) {
      controller.selectModule(registry.byId(id), animate: false);
      for (var seed = 0; seed < 10; seed++) {
        controller.updateParam('iterations', current);
        controller.randomizeEditParams(animate: false, random: Random(seed));
        expect(
          controller.params['iterations'],
          isNot(isIn([current, equivalent])),
          reason: '$id seed $seed',
        );
      }
    }
  });

  test('Edit stays put when zoom maps all reviewed orbits to one parity', () {
    controller.selectModule(registry.byId('barnsley_j1'), animate: false);
    controller.updateView(controller.view.copyWith(zoom: 2.2));
    // At this zoom the renderer scales 20 and 21 to 22 and 24.
    controller.updateParam('iterations', 20);
    final before = controller.params;
    final camera = _camera(controller.view);
    controller.randomizeEditParams(animate: false, random: Random(0));
    expect(controller.params, before);
    expect(_camera(controller.view), camera);
  });

  test('Mandelbrot DE Edit keeps the measured depth and radius together', () {
    controller.selectModule(registry.byId('mandelbrot_de'), animate: false);
    for (final pair in [(20, 8.0), (350, 4.0), (20, 8.0)]) {
      controller.randomizeEditParams(animate: false, random: Random(3));
      expect((
        controller.params['iterations'],
        controller.params['bailout'],
      ), pair);
    }
  });

  test(
    'Julia Edit and general Mondrian sampling retain their seeded streams',
    () {
      controller.selectModule(registry.byId('julia'), animate: false);
      controller.randomizeEditParams(animate: false, random: Random(2));
      expect(controller.params['juliaCReal'], -1.15);
      expect(controller.params['juliaCImag'], -0.19);

      controller.selectModule(
        registry.byId('art_mondrian_subdivision'),
        animate: false,
      );
      controller.randomizeParams(animate: false, random: Random(0));
      expect(controller.params['artSeed'], 88.0);
    },
  );

  test('deep Burning Ship Edit preserves the recurrence and exact anchor', () {
    controller.selectModule(registry.byId('burning_ship'), animate: false);
    controller.deepZoomBackend.value = true;
    controller.updateParam('power', 2);
    controller.updateZoom(1e24);
    final start = controller.view;
    expect(start.zoom, 1e24);
    expect(start.deepAnchor, isNotNull);
    final params = controller.params;
    controller.randomizeEditParams(animate: false, random: Random(1));
    expect(controller.params, isNot(params));
    expect(controller.params['power'], 2);
    expect(_camera(controller.view), _camera(start));
    expect(controller.view.deepAnchor, start.deepAnchor);
  });

  test(
    '50 seeded Julia randomizations vary the seed without changing quality',
    () {
      controller.selectModule(registry.byId('julia'), animate: false);
      controller.updateParam('iterations', 197);
      controller.updateParam('bailout', 7.5);
      final original = controller.params;
      var previousSeed = (original['juliaCReal'], original['juliaCImag']);
      for (var i = 0; i < 50; i++) {
        // Repeat the first seed so a draw matching the preceding view is tested.
        final seed = i == 1 ? 0 : i;
        controller.randomizeParams(animate: false, random: Random(seed));
        final params = controller.params;
        expect(
          params['iterations'],
          original['iterations'],
          reason: 'seed $seed',
        );
        expect(params['bailout'], original['bailout'], reason: 'seed $seed');
        final nextSeed = (params['juliaCReal'], params['juliaCImag']);
        expect(nextSeed, isNot(previousSeed), reason: 'seed $seed');
        previousSeed = nextSeed;
      }
    },
  );

  test(
    'Mandelbrot switches built-in views without repeating or changing quality',
    () {
      final presets = registry.byId('mandelbrot').builtInPresets;
      controller.updateParam('colorScheme', 17);
      controller.updateParam('iterations', 197);
      controller.updateParam('bailout', 7.5);
      final originalParams = controller.params;
      final presetViews = presets.map((preset) => _camera(preset.view)).toSet();
      var previous = _camera(controller.view);
      for (var i = 0; i < 2; i++) {
        // Restart the same RNG so independent draws would choose the same view.
        controller.randomizeParams(animate: false, random: Random(1));
        final next = _camera(controller.view);
        expect(presetViews, contains(next));
        expect(next, isNot(previous));
        expect(controller.params, originalParams);
        previous = next;
      }
    },
  );

  testWidgets(
    'General randomization moves to a new place when a module has no shape parameter',
    (tester) async {
      final triangle = registry.byId('sierpinski_triangle');
      controller.selectModule(triangle, animate: false);
      controller.updateParam('colorScheme', 17);
      controller.updateParam('iterations', 197);
      controller.updateParam('bailout', 7.5);
      final before = controller.params;
      controller.randomizeParams(random: Random(1));
      await tester.pump(const Duration(milliseconds: 600));
      final target = _camera(controller.view);
      expect(target, isNot(_camera(triangle.defaultPreset.view)));
      expect(controller.params, before);

      // The same draw from a distant camera stays near the default, not here.
      controller.updateZoom(100);
      controller.randomizeParams(animate: false, random: Random(1));
      expect(_camera(controller.view), target);
    },
  );

  testWidgets('General randomization animates the view and does not jump', (tester) async {
    for (final id in ['mandelbrot', 'sierpinski_triangle']) {
      controller.selectModule(registry.byId(id), animate: false);
      final start = controller.view;
      final revision = controller.viewJumpRevision;
      controller.randomizeParams(random: Random(1));
      expect(_camera(controller.view), _camera(start), reason: id);
      expect(controller.isAnimatingParams, isTrue);
      await tester.pump(const Duration(milliseconds: 16));
      final first = controller.view;
      expect(controller.viewJumpRevision, revision);
      await tester.pump(const Duration(milliseconds: 600));
      final end = controller.view;
      expect(controller.isAnimatingParams, isFalse);
      expect(controller.viewJumpRevision, revision + 1);
      expect(first.zoom, greaterThan(min(start.zoom, end.zoom)));
      expect(first.zoom, lessThan(max(start.zoom, end.zoom)));
      final eased = 1.0 - pow(35 / 36, 3);
      expect(
        log(first.zoom),
        closeTo(log(start.zoom) * (1 - eased) + log(end.zoom) * eased, 1e-12),
      );
      expect(first.pan, start.pan + (end.pan - start.pan) * eased);
    }
  });

  testWidgets('another general randomization starts on screen and manual input takes over', (
    tester,
  ) async {
    controller.randomizeParams(random: Random(1));
    await tester.pump(const Duration(milliseconds: 96));
    final mid = _camera(controller.view);
    controller.randomizeParams(random: Random(2));
    expect(_camera(controller.view), mid);
    await tester.pump(const Duration(milliseconds: 16));
    expect(_camera(controller.view), isNot(mid));
    controller.updateZoom(3);
    final manual = _camera(controller.view);
    await tester.pump(const Duration(milliseconds: 600));
    expect(_camera(controller.view), manual);
  });

  test(
    'palette-only presets leave no distinct target, so general randomization samples a view',
    () {
      final module = registry.byId('angrybrot');
      expect(module.builtInPresets.length, greaterThanOrEqualTo(2));
      controller.selectModule(module, animate: false);
      final start = _camera(controller.view);
      final params = controller.params;
      controller.randomizeParams(animate: false, random: Random(1));
      expect(_camera(controller.view), isNot(start));
      expect(controller.params, params);
    },
  );

  testWidgets('a second Edit starts at the visible trace mid-glide', (
    tester,
  ) async {
    for (final id in ['lorenz_3d', 'chen']) {
      controller.selectModule(registry.byId(id), animate: false);
      final camera = _camera(controller.view);
      controller.randomizeEditParams(random: Random(1));
      await tester.pump(const Duration(milliseconds: 96));
      final mid = controller.params['traceBands'] as int;
      expect(mid, lessThan(64));
      expect(controller.isAnimatingParams, isTrue);
      controller.randomizeEditParams(random: Random(2));
      expect(controller.params['traceBands'], mid);
      await tester.pump(const Duration(milliseconds: 600));
      final end = controller.params['traceBands'] as int;
      expect((end - mid).abs(), greaterThanOrEqualTo(16));
      expect(_camera(controller.view), camera);
    }
  });

  test(
    'only active trajectories draw trace length, even between stops',
    () async {
      for (final module in registry.modules) {
        final orbit = module.defaultPreset.view.trajectory;
        final schema = module.parameters.where((p) => p.id == 'traceBands');
        if (orbit == null) {
          expect(schema, isEmpty, reason: module.id);
          continue;
        }
        expect(schema.single.preserveOnRandomize, isTrue);
        controller.selectModule(module, animate: false);
        final opening = controller.params;
        expect(opening['traceBands'], 64);
        for (var start = 8; start <= 64; start++) {
          controller.updateParam('traceBands', start);
          controller.randomizeEditParams(animate: false, random: Random(start));
          final n = controller.params['traceBands'] as int;
          expect(n, isIn([8, 16, 32, 48, 64]));
          expect((start - n).abs(), greaterThanOrEqualTo(16));
          expect(controller.params, {...opening, 'traceBands': n});
        }
        controller.updateParam('traceBands', 23);
        controller.randomizeParams(animate: false, random: Random(1));
        expect(controller.params['traceBands'], 23);
        if (orbit.hasClassicMap) {
          await controller.applyPreset(module.builtInPresets.single);
          final before = controller.params;
          controller.randomizeEditParams(animate: false, random: Random(2));
          expect(controller.view.trajectory, isNull);
          expect(controller.params, isNot(before));
          expect(controller.params['traceBands'], 64);
        }
      }
    },
  );

  test('trajectory views are not sampled', () {
    controller.selectModule(registry.byId('lorenz_2d'), animate: false);
    final before = controller.view;
    expect(before.trajectory, isNotNull);
    controller.randomizeParams(random: Random(1));
    expect(controller.isAnimatingParams, isFalse);
    expect(_camera(controller.view), _camera(before));
    expect(controller.view.trajectory, before.trajectory);
  });

  void selectCoarseModule({required bool secondPreset}) {
    final base = controller.module;
    final preset = base.defaultPreset.copyWith(
      moduleId: 'single_preset',
      params: {'rule': 'RL', 'coarse': 0.0},
    );
    controller.selectModule(
      FractalModule(
        id: preset.moduleId,
        displayName: (_) => 'Single preset',
        dimension: base.dimension,
        shaderAsset: base.shaderAsset,
        parameters: [
          FractalParameter(
            id: 'rule',
            label: (_) => 'Rule',
            type: FractalParamType.turnRule,
            min: 0,
            max: 0,
            step: 1,
            defaultValue: 'RL',
          ),
          FractalParameter(
            id: 'coarse',
            label: (_) => 'Coarse',
            type: FractalParamType.float,
            min: 0,
            max: 0.25,
            step: 1,
            defaultValue: 0.0,
          ),
        ],
        defaultPreset: preset,
        builtInPresets: [
          preset,
          if (secondPreset)
            preset.copyWith(
              id: 'other',
              params: {'rule': 'RL', 'coarse': 0.25},
              view: preset.view.copyWith(zoom: 20),
            ),
        ],
        setUniforms: base.setUniforms,
      ),
      animate: false,
    );
  }

  test('Edit stays still when no parameter can vary, even with presets', () {
    selectCoarseModule(secondPreset: true);
    final before = controller.params;
    final start = controller.view;
    controller.randomizeEditParams(random: Random(1));
    expect(controller.params, before);
    expect(controller.isAnimatingParams, isFalse);
    expect(_camera(controller.view), _camera(start));
  });

  testWidgets('reset drops only the camera of a numeric preset glide', (
    tester,
  ) async {
    selectCoarseModule(secondPreset: true);
    controller.randomizeParams(random: Random(1));
    await tester.pump(const Duration(milliseconds: 96));
    expect(controller.params['coarse'], inExclusiveRange(0, 0.25));
    controller.resetView();
    final reset = _camera(controller.view);
    await tester.pump(const Duration(milliseconds: 600));
    expect(controller.params['coarse'], 0.25);
    expect(_camera(controller.view), reset);
  });

  test('a single preset keeps edited non-randomizable values while moving', () {
    selectCoarseModule(secondPreset: false);
    controller.updateParam('rule', 'RLL');
    controller.updateZoom(2);
    final before = controller.params;
    final camera = _camera(controller.view);
    expect(
      () => controller.randomizeParams(animate: false, random: Random(1)),
      returnsNormally,
    );
    expect(controller.params, before);
    expect(_camera(controller.view), isNot(camera));
  });
}

Object _camera(FractalViewState view) => (view.pan, view.zoom, view.rotation);
