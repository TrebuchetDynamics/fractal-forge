import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/history/history_entry.dart';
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
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

import '../helpers/fractal_controller_widget_harness.dart';

const _report =
    'https://fractal.trebuchetdynamics.com/view?t=f0077_bouali_attractor&z=0.65&p.colorScheme=0';
const _exact = 'f0077_bouali_attractor';

void _expectView(FractalViewState actual, FractalViewState expected) {
  expect(actual.trajectory, expected.trajectory);
  expect(actual.pan, expected.pan);
  expect(actual.zoom, expected.zoom);
  expect(actual.rotation, Vector3.zero());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  test('P0 step, convergence, work bound and repeatable xy scrolls', () {
    final settings = OrbitTrajectorySettings.defaultsFor(_exact);
    expect(settings.system, AttractorSystem.bouali);
    expect(settings.projection, OrbitProjection.xy);
    expect(settings.stepSize, .01);
    expect(settings.burnInSteps, 5000);
    expect(settings.retainedSteps, 20000);
    expect(OrbitTrajectorySettings.maximumSteps, 25000);
    expect(() => settings.copyWith(burnInSteps: 5001), throwsArgumentError);
    expect(
      settings
          .copyWith(projection: OrbitProjection.xz)
          .isCompatibleWith('bouali'),
      isFalse,
    );
    final xy = AttractorTrajectoryModel.project(
      const OrbitPoint(1, 2, 3),
      settings.projection,
    );
    expect((xy.x, xy.y), (1, 2));
    OrbitPoint advance(double dt, int steps) =>
        AttractorTrajectoryModel.integrate(
          system: settings.system,
          initial: settings.seed,
          dt: dt,
          steps: steps,
        );
    // Independent high-accuracy t=.01 reference from issue #886.
    final p = advance(.01, 1);
    expect(p.x, closeTo(1.03349038935, 1e-7));
    expect(p.y, closeTo(1.00033703127, 1e-7));
    expect(p.z, closeTo(.99438959007, 1e-7));
    expect((advance(.01, 100) - advance(.005, 200)).length, lessThan(1e-4));
    final a = AttractorTrajectoryModel.generate(settings);
    final b = AttractorTrajectoryModel.generate(
      OrbitTrajectorySettings.defaultsFor('bouali'),
    );
    expect(a.points, hasLength(20000));
    expect(b.points, hasLength(20000));
    expect(a.bounds.minX, lessThan(0));
    expect(a.bounds.maxX, greaterThan(0));
    for (var i = 0; i < a.points.length; i++) {
      final p = a.points[i], q = b.points[i];
      if (!p.isFinite || p.x != q.x || p.y != q.y || p.z != q.z)
        fail('Invalid sample $i');
    }
  });

  for (final id in [_exact, 'bouali']) {
    final module = registry.byId(id);
    final fresh = module.defaultPreset;
    final classic = module.builtInPresets.single;
    test('$id fresh selection shows the orbit', () {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      expect(
        CatalogRepository.fromRegistry(
          registry,
        ).exploreEntries.where((e) => e.module.id == id),
        hasLength(1),
      );
      final c = h.controller..selectModule(module, animate: false);
      expect(c.view.trajectory, OrbitTrajectorySettings.defaultsFor('bouali'));
      expect(c.view.zoom, 1);
      expect(c.view.pan, Vector2.zero());
      expect(c.view.rotation, Vector3.zero());
      expect(c.params, {
        'iterations': id == _exact ? 360 : 260,
        'bailout': id == _exact ? 8 : 16,
        'traceBands': 64,
        'colorScheme': 0,
      });
      expect(classic.params, fresh.params);
      expect(classic.name, 'Classic');
      expect(
        catalogBuiltInName(AppLocalizationsEs(), classic.id, classic.name),
        'Clásico',
      );
      expect(classic.id, id == _exact ? '$id-default' : 'bouali-classic');
      expect(classic.view.trajectory, isNull);
      expect(
        classic.view.pan,
        id == _exact
            ? Vector2.zero()
            : Vector2(-0.4725490196078432, 0.039999999999999994),
      );
      expect(classic.view.zoom, id == _exact ? .65 : 1.1829411764705884);
    });
    test(
      '$id compact and full links, presets and history preserve mode and camera',
      () async {
        final h = FractalControllerWidgetHarness();
        addTearDown(h.dispose);
        final c = h.controller..selectModule(module, animate: false);
        for (final preset in [classic, fresh]) {
          final saved = FractalPreset.fromJson(preset.toJson());
          await c.applyPreset(saved);
          _expectView(c.view, preset.view);
          final history = HistoryEntry(
            id: 'h',
            moduleId: id,
            view: c.view,
            params: c.params,
            visitedAt: DateTime.utc(2026),
          );
          _expectView(
            HistoryEntry.fromJson(history.toJson()).view,
            preset.view,
          );
          for (final full in [false, true]) {
            final uri = DeepLinkCodec.buildWebUri(
              moduleId: id,
              params: saved.params,
              view: saved.view,
              readable: full,
              includeDefaults: full,
            );
            expect(uri.queryParameters.containsKey('tr'), preset == fresh);
            if (!full && id == _exact && preset == classic)
              expect(uri.toString(), _report);
            final link = DeepLinkService.parseIncomingLink(uri.toString())!;
            expect(
              await c.loadState(
                moduleId: link.type,
                view: link.toViewState(),
                params: link.toParams(),
              ),
              isTrue,
            );
            final rounded = !full && id == 'bouali' && preset == classic;
            _expectView(
              c.view,
              rounded
                  ? preset.view.copyWith(
                      zoom: 1.182941,
                      pan: Vector2(-.472549, .04),
                    )
                  : preset.view,
            );
            expect(c.params, preset.params);
            c.resetView(viewport: const Size(390, 844));
            _expectView(c.view, fresh.view);
          }
        }
      },
    );
  }
  test(
    'report replays Classic until Reset; bad tr also falls back to the map',
    () async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final c = h.controller;
      final chen = registry.byId('chen').defaultPreset;
      final incompatible = DeepLinkCodec.buildWebUri(
        moduleId: 'chen',
        params: chen.params,
        view: chen.view,
      ).queryParameters['tr']!;
      for (final suffix in ['', '&tr=bad', '&tr=$incompatible']) {
        final link = DeepLinkService.parseIncomingLink('$_report$suffix')!;
        expect(
          await c.loadState(
            moduleId: link.type,
            view: link.toViewState(),
            params: link.toParams(),
          ),
          isTrue,
        );
        expect(
          c.module.shaderAsset,
          'shaders/strange_attractors/bouali_gpu.frag',
        );
        expect(c.view.trajectory, isNull);
        expect(c.view.zoom, .65);
        _expectView(c.view, registry.byId(_exact).builtInPresets.single.view);
        expect(c.params, {
          'iterations': 360,
          'bailout': 8,
          'colorScheme': 0,
          'traceBands': 64,
        });
        expect(
          (
            c.transparentBackground,
            c.rotationLocked,
            c.glowEnabled,
            c.glowSigma,
            c.glowIntensity,
          ),
          (false, false, false, 1, .35),
        );
        expect(
          (
            c.kaleidoscopeEnabled,
            c.kaleidoscopeSectors,
            c.kaleidoscopeMirror,
            c.kaleidoscopeRotation,
            c.kaleidoscopeMirrorMode,
          ),
          (false, 8, true, 0, 0),
        );
        c.resetView(viewport: const Size(390, 844));
        expect(c.view.trajectory, isNotNull);
        _expectView(c.view, c.module.defaultPreset.view);
      }
    },
  );
  testWidgets('opaque live pixels equal frozen export; both scrolls fit', (
    tester,
  ) async {
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final c = h.controller..selectModule(registry.byId(_exact), animate: false);
    c.resetView(viewport: const Size.square(96));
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
      for (final (w, h) in [(96, 96), (390, 844), (1280, 720)]) {
        final bytes = await frozen.png(w, h);
        final png = img.decodePng(bytes)!;
        if (w == 96) expect(png.getBytes(order: img.ChannelOrder.rgba), live);
        var left = w, top = h, right = -1, bottom = -1;
        final columns = List.filled(w, 0);
        for (final p in png) {
          if (p.r <= 24 && p.g <= 24 && p.b <= 24) continue;
          columns[p.x]++;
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
        debugPrint('Bouali ${w}x$h $bounds');
        expect(bounds.longestSide, greaterThanOrEqualTo((w < h ? w : h) * .5));
        expect(bounds.left, greaterThanOrEqualTo(w * .03));
        expect(bounds.top, greaterThanOrEqualTo(h * .03));
        expect(bounds.right, lessThanOrEqualTo(w * .97));
        expect(bounds.bottom, lessThanOrEqualTo(h * .97));
        if (h == 720) expect(bounds.bottom, lessThan(631));
        if (h == 844) expect(bounds.bottom, lessThan(755));
        // The loop crosses every column. Each lobe has more passes than
        // the narrow bridge; a filled blob or parallel bands cannot pass.
        expect(columns.sublist(left, right + 1), everyElement(isPositive));
        final bridge = columns[w ~/ 2];
        for (final lobe in [columns.take(w ~/ 2), columns.skip(w ~/ 2)]) {
          expect(lobe, contains(greaterThan(bridge * 2)));
        }
      }
    });
  });
}
