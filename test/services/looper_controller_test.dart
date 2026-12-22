import 'dart:math' as math;

import 'package:flutter_fractals/core/models/attractor_trajectory_settings.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/looper/looper_controller.dart';
import 'package:flutter_fractals/core/controllers/input/looper_camera_sampler.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('looper detects when all saved keyframes are the same', () {
    final fractal = FractalController(ModuleRegistry());
    final looper = LooperController(controller: fractal);
    addTearDown(() {
      looper.dispose();
      fractal.dispose();
    });

    final initialView = _view(x: 0, y: 0, zoom: 1);
    fractal
      ..updateView(initialView)
      ..updateParam('bailout', 4.0);
    expect(looper.hasIdenticalKeyframes, isFalse);
    looper.setAFromCurrent();
    expect(looper.hasIdenticalKeyframes, isFalse);
    looper.setBFromCurrent();
    expect(looper.hasIdenticalKeyframes, isTrue);
    expect(looper.canLoop, isTrue);

    fractal.updateView(initialView.copyWith(zoom: 1.5));
    looper.setBFromCurrent();
    expect(looper.hasIdenticalKeyframes, isFalse);

    fractal
      ..updateView(initialView)
      ..updateParam('bailout', 5.0);
    looper.setBFromCurrent();
    expect(looper.hasIdenticalKeyframes, isFalse);

    fractal
      ..updateView(initialView.copyWith(zoom: 1.0 + 5e-10))
      ..updateParam('bailout', 4.0 + 2e-9);
    looper.setBFromCurrent();
    looper.addPointFromCurrent();
    expect(looper.hasIdenticalKeyframes, isTrue);

    for (final view in [
      initialView.copyWith(pan: Vector2(0.5, 0)),
      initialView.copyWith(pan: Vector2(0, -0.5)),
      initialView.copyWith(rotation: Vector3(0.5, 0, 0)),
      initialView.copyWith(rotation: Vector3(0, -0.5, 0)),
      initialView.copyWith(rotation: Vector3(0, 0, 0.5)),
    ]) {
      fractal.updateView(view);
      looper.setPointFromCurrent(2);
      expect(looper.hasIdenticalKeyframes, isFalse);
    }
    looper.removePoint(2);
    expect(looper.hasIdenticalKeyframes, isTrue);
  });

  test('looper lerps camera and numeric parameters', () {
    final fractal = FractalController(ModuleRegistry());
    final looper = LooperController(controller: fractal);

    fractal
      ..updateView(_view(x: 0, y: 0, zoom: 1))
      ..updateParam('bailout', 2.0)
      ..updateParam('iterations', 100)
      ..updateParam('colorScheme', 0);
    looper.setAFromCurrent();

    fractal
      ..updateView(_view(x: 2, y: 0, zoom: 100))
      ..updateParam('bailout', 6.0)
      ..updateParam('iterations', 200)
      ..updateParam('colorScheme', 10);
    looper.setBFromCurrent();

    final halfway = looper.plan!.stateAtPhase(0.25);

    expect(halfway.view.pan.x, closeTo(1, 1e-9));
    expect(halfway.view.zoom, closeTo(10, 1e-9));
    expect(halfway.params['bailout'], closeTo(4, 1e-9));
    expect(halfway.params['iterations'], 150);
    expect(halfway.params['colorScheme'], 5);

    looper.dispose();
    fractal.dispose();
  });

  test('looper hits B exactly on the middle frame at deep zoom', () {
    final registry = ModuleRegistry();
    final fractal = FractalController(registry);
    fractal.selectModule(registry.byId('mandelbrot_tia'), animate: false);
    final looper = LooperController(controller: fractal);

    fractal.updateView(_view(
      x: -0.9548019170761108,
      y: 0.28065797686576843,
      zoom: 30252.334908611236,
    ));
    looper.setAFromCurrent();

    final bView = _view(
      x: -0.9548019170761108 + 1 / 30252.334908611236,
      y: 0.28065797686576843 - 1 / 30252.334908611236,
      zoom: 60504.66981722247,
    );
    fractal.updateView(bView);
    looper.setBFromCurrent();

    final middle = looper.plan!.stateAtFrame(looper.plan!.frameCount ~/ 2);

    expect(middle.view.pan.x, bView.pan.x);
    expect(middle.view.pan.y, bView.pan.y);
    expect(middle.view.zoom, closeTo(bView.zoom, 1e-9));

    looper.dispose();
    fractal.dispose();
  });

  for (final id in ['julia', 'mandelbulb']) {
    test('seeded $id randomization moves the camera and matches Edit', () {
      final registry = ModuleRegistry();
      final fractal = FractalController(registry)
        ..selectModule(registry.byId(id), animate: false);
      final looper = LooperController(controller: fractal);
      addTearDown(() {
        looper.dispose();
        fractal.dispose();
      });
      final is3D = id == 'mandelbulb';
      final view = FractalViewState(
        pan: Vector2(0.4, -0.3),
        zoom: is3D ? 3 : 1,
        rotation: Vector3(0.2, -0.4, 0.6),
      );
      fractal.updateView(view);
      if (!is3D) {
        fractal
          ..updateParam('iterations', 197)
          ..updateParam('bailout', 7.5)
          ..updateParam('colorScheme', 3);
      }
      looper.setAFromCurrent();
      final anchor = looper.points.single;
      final seed = is3D ? 19 : 42;
      expect(looper.randomizePoint(0, random: math.Random(seed)), isTrue);
      final point = looper.points.single;
      final camera = point.view;
      void changed(double delta, double max) {
        expect(delta.abs(), greaterThan(0));
        expect(delta.abs(), lessThanOrEqualTo(max));
      }

      changed(camera.pan.x - view.pan.x, 0.5 / view.zoom);
      changed(camera.pan.y - view.pan.y, 0.5 / view.zoom);
      expect(camera.zoom, isNot(view.zoom));
      expect(camera.zoom / view.zoom, inInclusiveRange(0.5, 2.0));
      if (is3D) {
        changed(camera.rotation.x - view.rotation.x, math.pi / 6);
        changed(camera.rotation.y - view.rotation.y, math.pi / 6);
        expect(camera.rotation.z, view.rotation.z);
      } else {
        expect(camera.rotation, view.rotation);
      }
      expect(point.params, isNot(anchor.params));
      expect(fractal.params, anchor.params);
      expect(fractal.view.pan, anchor.view.pan);
      expect(fractal.view.zoom, anchor.view.zoom);
      for (final key in [
        'colorScheme',
        'colorCycleSpeed',
        'iterations',
        'bailout',
      ]) {
        expect(point.params[key], anchor.params[key], reason: key);
      }
      final editRandom = math.Random(seed);
      for (var i = 0; i < (is3D ? 5 : 3); i++) {
        editRandom.nextDouble();
      }
      fractal.randomizeParams(animate: false, random: editRandom);
      expect(point.params, fractal.params);
    });
  }

  test('seeded randomization replaces only the chosen point', () {
    final registry = ModuleRegistry();
    final fractal = FractalController(registry)
      ..selectModule(registry.byId('epicycles'), animate: false)
      ..updateParam('path', 2);
    final looper = LooperController(controller: fractal);
    fractal.updateView(_view(x: 0, y: 0, zoom: 1));
    looper.setAFromCurrent();
    fractal.updateParam('path', 1);
    fractal.updateView(_view(x: 1, y: 1, zoom: 2));
    looper.setBFromCurrent();
    fractal.updateView(_view(x: 2, y: 2, zoom: 3));
    looper.addPointFromCurrent();

    final priorB = looper.points[1];
    final priorC = looper.points[2];
    final originalParams = looper.points[0].params;
    final duration = looper.duration;
    final frozen = looper.plan!;
    looper.play();
    expect(looper.randomizePoint(0, random: math.Random(42)), isTrue);

    expect(looper.points[1], same(priorB));
    expect(looper.points[2], same(priorC));
    expect(fractal.view.pan.x, 2);
    expect(looper.randomizePoint(1, random: math.Random(42)), isTrue);
    expect(looper.points[0].view.zoom, isNot(1));
    expect(looper.isPlaying, isFalse);
    expect(looper.duration, duration);
    expect(looper.points[0].params, isNot(originalParams));
    expect(looper.points[0].params['path'], 2);
    expect(fractal.params['path'], 1);
    expect(frozen.points[0].params, originalParams);
    expect(frozen.points[0].view.zoom, 1);

    looper.dispose();
    fractal.dispose();
  });

  test('a parameter-only change counts when the camera is unchanged', () {
    final registry = ModuleRegistry();
    final fractal = FractalController(registry)
      ..selectModule(registry.byId('julia'), animate: false);
    final looper = LooperController(controller: fractal)..setAFromCurrent();
    final before = looper.points.single;
    expect(looper.randomizePoint(0, random: _ConstantRandom(0.5)), isTrue);
    final after = looper.points.single;
    expect(after.view.pan, before.view.pan);
    expect(after.view.zoom, before.view.zoom);
    expect(after.params, isNot(before.params));
    looper.dispose();
    fractal.dispose();
  });

  test('trajectory settings disable randomization without changing snapshots',
      () {
    final registry = ModuleRegistry();
    final fractal = FractalController(registry);
    fractal.selectModule(registry.byId('thomas_attractor'), animate: false);
    final trajectory = OrbitTrajectorySettings.defaultsFor('thomas_attractor');
    fractal.updateView(fractal.view.copyWith(trajectory: trajectory));
    final looper = LooperController(controller: fractal);
    looper.setAFromCurrent();
    final stored = looper.points.single;

    expect(looper.canRandomizePoints, isFalse);
    expect(looper.randomizePoint(0, random: math.Random(42)), isFalse);
    expect(looper.addRandomPoint(random: math.Random(42)), isFalse);
    expect(looper.points.single, same(stored));
    expect(looper.points.single.view.trajectory, same(trajectory));
    expect(fractal.view.trajectory, same(trajectory));

    looper.dispose();
    fractal.dispose();
  });

  test('random optional points require A and B', () {
    final fractal = FractalController(ModuleRegistry());
    final looper = LooperController(controller: fractal);
    expect(looper.randomizePoint(1, random: math.Random(7)), isFalse);
    expect(looper.addRandomPoint(random: math.Random(7)), isFalse);
    expect(looper.randomizePoint(0, random: math.Random(7)), isTrue);
    expect(looper.addRandomPoint(random: math.Random(7)), isFalse);
    expect(looper.randomizePoint(1, random: math.Random(7)), isTrue);
    expect(looper.addRandomPoint(random: math.Random(7)), isTrue);
    expect(looper.points, hasLength(3));
    looper.dispose();
    fractal.dispose();
  });

  test('sampler rejects invalid anchors without consuming random numbers', () {
    final module = ModuleRegistry().byId('mandelbrot');
    final rng = _ConstantRandom(0.5);
    for (final zoom in [double.nan, double.infinity, 0.0, -1.0, 1e13]) {
      expect(
          sampleLooperCamera(
              module: module,
              anchor: _view(x: 0, y: 0, zoom: zoom),
              random: rng),
          isNull);
    }
    for (final pan in [double.nan, double.infinity, 3.1]) {
      expect(
          sampleLooperCamera(
              module: module,
              anchor: _view(x: pan, y: 0, zoom: 1),
              random: rng),
          isNull);
    }
    expect(rng.calls, 0);
  });

  test('sampler clips at module and deep zoom bounds with repeatable draws',
      () {
    final registry = ModuleRegistry();
    final cantor = registry.byId('cantor_set');
    final wide = sampleLooperCamera(
        module: cantor,
        anchor: _view(x: 0, y: 0, zoom: 0.5),
        random: _ConstantRandom(0))!;
    expect(wide.zoom, 0.25);
    expect(wide.pan, Vector2(-0.75, -0.75));
    final clipped = sampleLooperCamera(
        module: cantor,
        anchor: _view(x: -3, y: -3, zoom: 0.2),
        random: _ConstantRandom(0))!;
    expect(clipped.zoom, 0.2);
    expect(clipped.pan.x, -3);
    expect(clipped.pan.y, -3);
    final deep = sampleLooperCamera(
        module: registry.byId('mandelbrot'),
        anchor: _view(x: 0, y: 0, zoom: 1e12),
        random: _ConstantRandom(0.999999))!;
    expect(deep.zoom, 1e12);
    expect(deep.pan.x.abs(), lessThanOrEqualTo(looperMaxPanJitter / 1e12));
    final seedA = sampleLooperCamera(
        module: cantor, anchor: clipped, random: math.Random(42))!;
    final seedB = sampleLooperCamera(
        module: cantor, anchor: clipped, random: math.Random(42))!;
    expect(seedA.zoom, seedB.zoom);
    expect(seedA.pan, seedB.pan);
  });

  test('busy and clipped no-change commands preserve preview and frozen plan',
      () {
    final registry = ModuleRegistry();
    final fractal = FractalController(registry);
    fractal.selectModule(registry.byId('cantor_set'), animate: false);
    fractal.updateView(_view(x: -3, y: -3, zoom: 0.2));
    var busy = false;
    final looper =
        LooperController(controller: fractal, exportIsBusy: () => busy);
    looper.setAFromCurrent();
    looper.setBFromCurrent();
    final points = looper.points;
    final plan = looper.plan!;
    looper.play();
    expect(looper.randomizePoint(0, random: _ConstantRandom(0)), isFalse);
    expect(looper.addRandomPoint(random: _ConstantRandom(0)), isFalse);
    expect(looper.isPlaying, isTrue);
    busy = true;
    expect(looper.canRandomizePoints, isFalse);
    final rng = _ConstantRandom(0.5);
    expect(looper.randomizePoint(0, random: rng), isFalse);
    expect(looper.addRandomPoint(random: rng), isFalse);
    expect(rng.calls, 0);
    expect(looper.points, orderedEquals(points));
    expect(plan.points, orderedEquals(points));
    expect(looper.isPlaying, isTrue);
    busy = false;
    expect(looper.randomizePoint(-1), isFalse);
    expect(looper.randomizePoint(2), isFalse);
    looper.dispose();
    fractal.dispose();
  });

  test('looper supports more than A and B keyframes', () {
    final fractal = FractalController(ModuleRegistry());
    final looper = LooperController(controller: fractal);

    for (final x in [0.0, 1.0, 2.0]) {
      fractal.updateView(_view(x: x, y: 0, zoom: 1));
      looper.addPointFromCurrent();
    }

    final plan = looper.plan!;

    expect(looper.points.length, 3);
    expect(plan.stateAtPhase(0).view.pan.x, closeTo(0, 1e-9));
    expect(plan.stateAtPhase(1 / 3).view.pan.x, closeTo(1, 1e-9));
    expect(plan.stateAtPhase(2 / 3).view.pan.x, closeTo(2, 1e-9));
    expect(plan.stateAtPhase(5 / 6).view.pan.x, closeTo(1, 1e-9));

    looper.dispose();
    fractal.dispose();
  });
}

class _ConstantRandom implements math.Random {
  _ConstantRandom(this.value);
  final double value;
  int calls = 0;
  @override
  double nextDouble() {
    calls++;
    return value;
  }

  @override
  bool nextBool() => nextDouble() >= 0.5;
  @override
  int nextInt(int max) => (nextDouble() * max).floor();
}

FractalViewState _view({
  required double x,
  required double y,
  required double zoom,
}) =>
    FractalViewState(
      pan: Vector2(x, y),
      zoom: zoom,
      rotation: Vector3.zero(),
    );
