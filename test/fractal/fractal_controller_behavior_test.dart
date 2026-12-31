import 'dart:math';

import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('FractalController', () {
    test('resetView without a viewport retains the neutral camera', () {
      final controller = FractalController(ModuleRegistry());
      addTearDown(controller.dispose);
      controller.updateZoom(5);

      controller.resetView();

      expect(controller.view.zoom, 1.0);
      expect(controller.view.pan.x, 0.0);
      expect(controller.view.pan.y, 0.0);
      expect(controller.view.rotation.length, 0.0);
    });

    test('updateZoom clamps to [1e-9, 1e12]', () {
      final controller = FractalController(ModuleRegistry());

      controller.updateZoom(-1.0);
      expect(controller.view.zoom, 1e-9);

      controller.updateZoom(1e20);
      expect(controller.view.zoom, 1e12);

      controller.updateZoom(1.25);
      expect(controller.view.zoom, 1.25);
    });

    test(
      'deep input is gated by backend, registration and supported degree',
      () {
        final registry = ModuleRegistry();
        final c = FractalController(registry);
        addTearDown(c.dispose);
        expect(c.deepZoomBackend.value, isFalse);
        for (final id in [
          ...kPerturbableEscapeTimeIds,
          ...kJuliaVariantSpecs.keys,
          'newton_z3',
        ]) {
          c.selectModule(registry.byId(id), animate: false);
          c.updateZoom(1e31);
          expect(c.view.zoom, 1e12);
          c.deepZoomBackend.value = true;
          c.updateZoom(1e31);
          expect(c.view.zoom, id == 'newton_z3' ? 1e12 : 1e31);
          c.updateZoom(double.infinity);
          expect(c.view.zoom, id == 'newton_z3' ? 1e12 : 1e60);
          if (id != 'newton_z3') {
            final center = c.view.effectiveCenter(0);
            final pixel = Vector2(1 / (1024 * c.view.zoom), 0);
            c.updatePan(c.view.pan + pixel);
            expect(c.view.effectiveCenter(0), center.translate(pixel.x, 0));
            c.updatePan(c.view.pan - pixel);
            expect(c.view.effectiveCenter(0), center);
          }
          if (c.params.containsKey('power') && id != 'newton_z3') {
            final control = c.module.parameters.singleWhere(
              (p) => p.id == 'power',
            );
            if (control.min == control.max) {
              final locked = c.params['power'];
              c.updateParam('power', 7.05);
              expect(c.params['power'], locked);
              expect(c.view.zoom, 1e60);
            } else {
              if (id == 'multibrot6') {
                c.updateParam('power', 7.0);
                expect(c.params['power'], 7);
                expect(c.view.zoom, 1e60);
              }
              c.updateParam(
                'power',
                multibrotOpeningDegrees.containsKey(id) ? 7.05 : 6.0,
              );
              expect(c.view.zoom, 1e12);
              expect(c.view.deepAnchor, isNull);
              c.updateZoom(1e25);
              expect(c.view.zoom, 1e12);
            }
          }
          c.deepZoomBackend.value = false;
        }
      },
    );

    test(
      'partial Multibrot presets use the builder degree until GPU failure',
      () async {
        final registry = ModuleRegistry();
        final c = FractalController(registry);
        addTearDown(c.dispose);
        for (final degree in [8, 10]) {
          final module = registry.byId('multibrot$degree');
          c.selectModule(module, animate: false);
          final wide = module.builtInPresets.singleWhere(
            (p) => p.id == '${module.id}-wide',
          );
          c.deepZoomBackend.value = true;
          await c.applyPreset(wide);
          expect(c.params['power'], degree);
          c.updateZoom(1e60);
          expect(c.view.zoom, 1e60);
          c.deepZoomBackend.value = false;
          expect(c.view.zoom, 1e12);
          expect(c.view.deepAnchor, isNull);
        }
      },
    );

    test(
      'deep pan retains subpixel steps, folds and clamps the effective centre',
      () {
        final c = FractalController(ModuleRegistry());
        addTearDown(c.dispose);
        c.deepZoomBackend.value = true;
        c.updatePan(Vector2(-0.75, 0.25));
        c.updateZoom(1e29);
        expect(c.view.zoom, 1e29);
        final start = DeepPoint.fromDouble(
          -0.75,
          0.25,
          DeepPoint.bitsForZoom(1e29),
        );
        expect(c.view.deepAnchor, start);
        expect(c.view.pan, Vector2.zero());
        for (var i = 0; i < 1000; i++) {
          c.updatePan(c.view.pan + Vector2(1e-32, 0));
        }
        final delta = c.view
            .effectiveCenter(0)
            .translate(0.75, -0.25)
            .toDouble();
        expect(delta.$1 * 1e29 * 1000, closeTo(1000, 1e-3));
        expect(delta.$2, 0);
        c.updatePan(Vector2(2e-26, 0));
        expect(c.view.pan, Vector2.zero());
        expect(c.view.deepAnchor, start.translate(2e-26, 0));
        c.updateZoom(1e30);
        expect(
          c.view.deepAnchor!.bits,
          greaterThanOrEqualTo(DeepPoint.bitsForZoom(1e30)),
        );
        c.updatePan(Vector2(-3, 3));
        expect(c.view.effectiveCenter(0).toDouble(), (-3.0, 3.0));
      },
    );

    test('incoming anchor survives snapshots, reset replay and backend loss', () {
      final c = FractalController(ModuleRegistry());
      addTearDown(c.dispose);
      c.deepZoomBackend.value = true;
      final anchor = DeepPoint.parse('-1.750000000000000000000001', '0.5', bits: 200);
      c.updateView(c.view.copyWith(zoom: 1e25, pan: Vector2(1e-26, 0), deepAnchor: anchor));
      final saved = c.view;
      expect(saved.deepAnchor, anchor);
      c.resetView();
      expect(c.view.deepAnchor, isNull);
      c.updateView(saved);
      c.updateZoom(1e12);
      expect(c.view.pan, Vector2(-1.75, 0.5));
      expect(c.view.deepAnchor, isNull);
      c.updateView(saved);
      c.deepZoomBackend.value = false;
      expect(c.view.zoom, 1e12);
      expect(c.view.pan, Vector2(-1.75, 0.5));
      expect(c.view.deepAnchor, isNull);
    });

    test('randomizeParams keeps values within schema bounds/options', () {
      final controller = FractalController(ModuleRegistry());
      // default module is registry.modules.first == mandelbrot.
      controller.updateParam('colorScheme', 1);
      controller.randomizeParams(animate: false);

      final iterations = controller.params['iterations'];
      final bailout = controller.params['bailout'];
      final colorScheme = controller.params['colorScheme'];
      final iterationsParam =
          controller.module.parameters.firstWhere((p) => p.id == 'iterations');

      expect(iterations, isA<int>());
      expect(
        iterations as int,
        inInclusiveRange(
          iterationsParam.min.round(),
          iterationsParam.max.round(),
        ),
      );

      expect(bailout, isA<double>());
      expect(bailout as double, inInclusiveRange(2.0, 50.0));
      // Mandelbrot bailout step is 0.1; randomize snaps to step.
      final snapped = ((bailout * 10).round() / 10);
      expect(bailout, closeTo(snapped, 1e-9));

      expect(colorScheme, 1);
    });

    test('randomizeParams randomizes color count', () {
      final registry = ModuleRegistry();
      final controller = FractalController(registry);
      controller.selectModule(registry.byId('mandelbrot_tex'), animate: false);
      controller.updateParam('colorCount', 64);

      controller.randomizeParams(animate: false, random: Random(1));

      expect(controller.params['colorCount'], isA<int>());
      expect(controller.params['colorCount'], inInclusiveRange(2, 64));
      expect(controller.params['colorCount'], isNot(64));
    });

    test('randomizeParams lerps numeric params before final target', () async {
      final registry = ModuleRegistry();
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(registry.byId('julia'), animate: false);
      final start = controller.params['juliaCReal'];

      controller.randomizeParams(random: Random(1));
      await Future<void>.delayed(const Duration(milliseconds: 180));
      final mid = controller.params['juliaCReal'];
      await Future<void>.delayed(const Duration(milliseconds: 650));
      final end = controller.params['juliaCReal'];

      expect(mid, isNot(start));
      expect(end, isNot(start));
      expect(mid, isNot(end));
    });

    test('selectModule can reset view atomically without zoom-out flash', () {
      final registry = ModuleRegistry();
      final controller = FractalController(registry);
      final target = registry.modules.firstWhere(
        (module) =>
            module.id != controller.module.id &&
            (module.defaultPreset.view.zoom - 1.0).abs() > 0.001,
      );
      final notifiedZooms = <double>[];
      controller
        ..updateZoom(2.0)
        ..addListener(() => notifiedZooms.add(controller.view.zoom));

      controller.selectModule(target, animate: false, resetView: true);

      expect(controller.module.id, target.id);
      expect(controller.view.zoom, 1.0);
      expect(notifiedZooms, [1.0]);
    });

    test('updateZoom adaptively increases iterations when zooming in', () {
      final controller = FractalController(ModuleRegistry());
      final startZoom = controller.view.zoom;
      final startIterations = controller.params['iterations'] as int;
      final iterationsParam =
          controller.module.parameters.firstWhere((p) => p.id == 'iterations');

      controller.updateZoom(startZoom * 2.0);
      final afterZoom2 = controller.params['iterations'] as int;

      controller.updateZoom(startZoom * 32.0);
      final afterZoom32 = controller.params['iterations'] as int;

      controller.updateZoom(startZoom);
      final afterZoomOut = controller.params['iterations'] as int;

      expect(afterZoom2, greaterThan(startIterations));
      expect(afterZoom32, greaterThan(afterZoom2));
      expect(
        afterZoom32,
        inInclusiveRange(
          iterationsParam.min.round(),
          iterationsParam.max.round(),
        ),
      );
      // Adaptive policy only raises while zooming in; zooming out keeps budget.
      expect(afterZoomOut, afterZoom32);
    });
  });
}
