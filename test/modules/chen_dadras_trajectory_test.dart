import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/attractor_trajectory.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/l10n/app_localizations_es.dart';
import 'package:flutter_fractals/l10n/catalog_labels.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import '../helpers/fractal_controller_widget_harness.dart';

void _expectView(FractalViewState actual, FractalViewState expected) {
  expect(actual.pan, expected.pan);
  expect(actual.zoom, expected.zoom);
  expect(actual.rotation, expected.rotation);
  expect(actual.trajectory, expected.trajectory);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  // One RK4 step from (1,1,1), independently evaluated in 48-digit decimal.
  for (final (id, step, expected) in [
    (
      'chen',
      .002,
      const OrbitPoint(
        1.001393908632242,
        1.0411376964566412,
        .9960536084545539,
      ),
    ),
    (
      'dadras',
      .01,
      const OrbitPoint(1.00629244768166, 1.017113978148549, .9332873976074785),
    ),
  ]) {
    test('$id one step, convergence and repeatability', () {
      final s = OrbitTrajectorySettings.defaultsFor(id);
      expect(s.stepSize, step);
      expect(s.projection, OrbitProjection.xz);
      OrbitPoint advance(double dt, int steps) =>
          AttractorTrajectoryModel.integrate(
            system: s.system,
            initial: s.seed,
            dt: dt,
            steps: steps,
          );
      expect((advance(step, 1) - expected).length, lessThan(1e-12));
      // Bound relative drift over the same short interval, before chaotic
      // divergence precludes a point-by-point comparison over the whole orbit.
      final fine = advance(step / 2, 200);
      final drift = (advance(step, 100) - fine).length;
      debugPrint('$id 100 steps: drift $drift relative ${drift / fine.length}');
      expect(drift / fine.length, lessThan(1e-6));
      expect(s.burnInSteps + s.retainedSteps, lessThanOrEqualTo(25000));
      final first = AttractorTrajectoryModel.generate(s);
      final second = AttractorTrajectoryModel.generate(s);
      expect(first.bounds.isFinite, isTrue);
      expect(first.points, hasLength(20000));
      for (var i = 0; i < first.points.length; i++) {
        final p = first.points[i], q = second.points[i];
        if (!p.isFinite || p.x != q.x || p.y != q.y || p.z != q.z)
          fail('$id invalid point $i');
      }
    });
  }

  for (final id in [
    'chen',
    'dadras',
    'f0053_chen_attractor',
    'f0061_dadras_attractor',
  ]) {
    final module = registry.byId(id);
    final oldZoom = id.startsWith('f00') ? 0.65 : 10.0;
    test('$id retains the Classic map, saved cameras and old links', () async {
      expect(
        CatalogRepository.fromRegistry(
          registry,
        ).exploreEntries.where((e) => e.module.id == id),
        hasLength(1),
      );
      final fresh = module.defaultPreset;
      final classic = module.builtInPresets.singleWhere(
        (p) => p.name == 'Classic',
      );
      expect(classic.id, id.startsWith('f00') ? '$id-default' : '$id-classic');
      expect(classic.params, fresh.params);
      expect(classic.view.zoom, oldZoom);
      expect(classic.view.trajectory, isNull);
      expect(
        catalogBuiltInName(AppLocalizationsEs(), classic.id, classic.name),
        'Clásico',
      );
      final settings = OrbitTrajectorySettings.defaultsFor(id);
      expect(fresh.view.trajectory, settings);
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final c = h.controller..selectModule(module, animate: false);
      expect(c.view.trajectory, settings);
      for (final preset in [classic, fresh]) {
        final restored = FractalPreset.fromJson(preset.toJson());
        await c.applyPreset(restored);
        _expectView(c.view, preset.view);
        final uri = DeepLinkCodec.buildUri(
          moduleId: id,
          params: c.params,
          view: c.view,
        );
        expect(uri.queryParameters.containsKey('tr'), preset == fresh);
        final link = DeepLinkService.parseIncomingLink(uri.toString())!;
        _expectView(link.toViewState(), preset.view);
      }
      final legacy = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=$id&z=$oldZoom',
      )!;
      expect(legacy.toViewState().trajectory, isNull);
      expect(
        await c.loadState(
          moduleId: id,
          view: legacy.toViewState(),
          params: classic.params,
        ),
        isTrue,
      );
      _expectView(c.view, classic.view);
      c.resetView(viewport: const Size(1280, 720));
      _expectView(c.view, fresh.view);
    });

    testWidgets(
      '$id uses the same bounded path for live thumbnail and frozen export',
      (tester) async {
        final h = FractalControllerWidgetHarness();
        addTearDown(h.dispose);
        final c = h.controller..selectModule(module, animate: false);
        expect(c.view.trajectory, isNotNull);
        final key = GlobalKey();
        final sink = FractalRenderSnapshotSink();
        await tester.pumpWidget(
          h.wrapScaffold(
            Center(
              child: SizedBox.square(
                dimension: 96,
                child: FractalRenderer(
                  boundaryKey: key,
                  renderSnapshotSink: sink,
                  gesturesEnabled: false,
                  animationEnabled: false,
                  showRendererIndicator: false,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final painter =
            tester
                    .widget<CustomPaint>(
                      find.byKey(const Key('attractorTrajectoryRendered')),
                    )
                    .painter!
                as AttractorTrajectoryPainter;
        final frozen = AttractorTrajectoryPainter.frozen(sink.snapshot!);
        expect(frozen.trajectory, same(painter.trajectory));
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final live = Uint8List.sublistView((await image.toByteData())!);
          image.dispose();
          for (final (w, h) in [(96, 96), (1280, 720)]) {
            final png = img.decodePng(await frozen.png(w, h))!;
            if (w == 96)
              expect(png.getBytes(order: img.ChannelOrder.rgba), live);
            var left = w, top = h, right = -1, bottom = -1;
            for (final p in png) {
              if (p.r <= 24 && p.g <= 24 && p.b <= 24) continue;
              if (p.x < left) left = p.x;
              if (p.x > right) right = p.x;
              if (p.y < top) top = p.y;
              if (p.y > bottom) bottom = p.y;
            }
            final bounds = Rect.fromLTRB(
              left.toDouble(),
              top.toDouble(),
              right + 1.0,
              bottom + 1.0,
            );
            debugPrint('Orbit $id ${w}x$h $bounds');
            expect(bounds.longestSide, greaterThanOrEqualTo(h * .5));
            expect(bounds.left, greaterThanOrEqualTo(w * .03));
            expect(bounds.top, greaterThanOrEqualTo(h * .03));
            expect(bounds.right, lessThanOrEqualTo(w * .97));
            expect(bounds.bottom, lessThanOrEqualTo(h * .97));
            // The 1280×720 viewer toolbar starts at row 631.
            if (h == 720) expect(bounds.bottom, lessThan(631));
          }
        });
      },
    );
  }
}
