import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/dla_3d_model.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/dla_3d_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;
import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'walks attach once to an earlier face and use nonplanar lattice sites',
    () async {
      const settings = (seed: 19, sites: 256, budget: 1000000);
      final a = (await growDla(settings))!;
      final b = (await growDla(settings))!;
      expect(a.cells, b.cells);
      expect(a.cells, hasLength(256));
      expect(a.moves, lessThanOrEqualTo(1000000));
      expect(a.cells.first, (0, 0, 0));
      final seen = <(int, int, int)>{};
      for (final cell in a.cells) {
        final (x, y, z) = cell;
        expect([x, y, z], everyElement(inInclusiveRange(-20, 20)));
        if (seen.isNotEmpty) {
          expect(
            seen.any(
              (v) =>
                  (v.$1 - x).abs() + (v.$2 - y).abs() + (v.$3 - z).abs() == 1,
            ),
            isTrue,
          );
        }
        expect(seen.add(cell), isTrue);
      }
      expect(seen.any((v) => v.$3 != 0), isTrue);
      final short = (await growDla((seed: 19, sites: 256, budget: 1)))!;
      expect(short.cells, [(0, 0, 0)]);
      expect(short.moves, 1);
      expect(short.truncated, isTrue);
      var cancel = false;
      final pending = growDla(settings, cancelled: () => cancel);
      cancel = true;
      expect(await pending, isNull);
      final first = await dlaCluster(settings);
      expect(await dlaCluster(settings), same(first));
      expect(first!.cells, a.cells);
      expect(
        (await dlaCluster((seed: 20, sites: 256, budget: 1000000)))!.cells,
        isNot(equals(a.cells)),
      );
    },
  );
  final registry = ModuleRegistry();
  test(
    'growth is bounded, ordered and reproducible, independent of planar DLA',
    () {
      expect(registry.byId('dla').shaderAsset, endsWith('/dla_gpu.frag'));
      final m = registry.byId('dla_3d');
      expect(m.dimension, FractalDimension.threeD);
      expect(m.parameters.map((p) => p.id), ['seed', 'sites', 'budget']);
    },
  );
  testWidgets(
    'live thumbnail matches its frozen snapshot without viewer text',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      h.controller.selectModule(h.registry.byId('dla_3d'), animate: false);
      final key = GlobalKey();
      final sink = FractalRenderSnapshotSink();
      await tester.pumpWidget(
        h.wrapScaffold(
          SizedBox.square(
            dimension: 128,
            child: FractalRenderer(
              boundaryKey: key,
              gesturesEnabled: false,
              animationEnabled: false,
              renderSnapshotSink: sink,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('256 / 256'), findsNothing);
      final snapshot = sink.snapshot!;
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final pixels = await tester.runAsync(() async {
        final image = await boundary.toImage();
        try {
          return Uint8List.sublistView(
            (await image.toByteData(format: ui.ImageByteFormat.png))!,
          );
        } finally {
          image.dispose();
        }
      });
      h.controller.updateParam('seed', 123);
      expect(
        pixels,
        await tester.runAsync(() => DlaFrame(snapshot.state).png(128, 128)),
      );
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
  test(
    '3D camera pan uses a six-unit world height with positive Y up',
    () async {
      final m = registry.byId('dla_3d');
      final image = await DlaFrame(
        FractalRenderState(
          params: {'sites': 1},
          view: m.defaultPreset.view.copyWith(pan: Vector2(0, 1.5)),
          transparentBackground: true,
        ),
      ).image(120, 120);
      addTearDown(image.dispose);
      final bytes = (await image.toByteData())!;
      int alpha(int y) => bytes.getUint8((y * 120 + 60) * 4 + 3);
      // A positive camera target moves the origin down 30 pixels.
      expect(alpha(60), 0);
      expect(alpha(90), 255);
    },
  );
  testWidgets('cancelled growth never publishes an old cluster or thumbnail', (
    tester,
  ) async {
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final c = h.controller
      ..selectModule(h.registry.byId('dla_3d'), animate: false);
    c.updateParam('seed', 608);
    final boundary = GlobalKey();
    await tester.pumpWidget(
      h.wrapScaffold(
        SizedBox.square(
          dimension: 128,
          child: FractalRenderer(boundaryKey: boundary),
        ),
      ),
    );
    c.updateParam('seed', 79);
    c.updateParam('budget', 1);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(boundary.currentContext, isNotNull);
    expect(find.textContaining('1 / 256'), findsOneWidget);
    expect(find.textContaining('Move limit reached'), findsOneWidget);
    c.updateParam('budget', 1000000);
    await tester.pumpAndSettle();
    DlaCluster visible() => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((w) => w.painter)
        .whereType<DlaPainter>()
        .single
        .cluster;
    final cluster = visible();
    expect(cluster.cells.length, 256);
    final initial = c.view.rotation;
    c.setRotationLocked(true);
    await tester.drag(find.byType(FractalRenderer), const Offset(45, 0));
    await tester.pumpAndSettle();
    expect(c.view.rotation, initial);
    c.setRotationLocked(false);
    await tester.drag(find.byType(FractalRenderer), const Offset(45, 0));
    await tester.pumpAndSettle();
    expect(c.view.rotation.y, isNot(initial.y));
    expect(visible(), same(cluster));
    final saved = FractalPreset.fromJson(
      c.module.defaultPreset.copyWith(params: c.params, view: c.view).toJson(),
    );
    c.resetView(viewport: const Size(300, 600));
    await tester.pumpAndSettle();
    expect(c.view.rotation, initial);
    expect(c.view.zoom, c.module.defaultPreset.view.zoom);
    expect(c.params['seed'], 79);
    expect(visible(), same(cluster));
    await c.applyPreset(saved);
    await tester.pumpAndSettle();
    expect(c.view.rotation, saved.view.rotation);
    expect(visible(), same(cluster));
    await c.applyPreset(c.module.defaultPreset);
    await tester.pumpAndSettle();
    expect(c.params['seed'], 19);
    expect(c.view.rotation, initial);
    expect(visible().cells, isNot(equals(cluster.cells)));
    await tester.pumpWidget(const SizedBox.shrink());
  });
  test(
    'a saved quarter turn changes pixels, reset and replay reproduce frozen export',
    () async {
      final m = registry.byId('dla_3d');
      final p = m.defaultPreset;
      final renderer = FourierOffscreenRenderer();
      Future<Uint8List> capture(FractalPreset frame) async {
        final image = await renderer.render(
          snapshot: FractalRenderSnapshot(
            module: m,
            state: FractalRenderState(
              params: frame.params,
              view: frame.view,
              transparentBackground: true,
            ),
            time: 0,
            glowEnabled: false,
            glowSigma: 0,
            glowIntensity: 0,
            kaleidoscopeEnabled: false,
            kaleidoscopeSectors: 1,
            kaleidoscopeMirror: false,
            kaleidoscopeRotation: 0,
            kaleidoscopeMirrorMode: 0,
          ),
          width: 128,
          height: 128,
        );
        addTearDown(image.dispose);
        return (await image.toByteData(
          format: ui.ImageByteFormat.png,
        ))!.buffer.asUint8List();
      }

      final front = p.copyWith(
        params: {...p.params, 'seed': 27, 'sites': 115},
        view: p.view.copyWith(rotation: Vector3.zero()),
      );
      final turned = front.copyWith(
        view: p.view.copyWith(rotation: Vector3(0, 1.5707963267948966, 0)),
      );
      final saved = FractalPreset.fromJson(turned.toJson());
      final mutable = Map.of(turned.params);
      final frozen = DlaFrame(
        FractalRenderState(
          params: mutable,
          view: turned.view,
          transparentBackground: true,
        ),
      );
      mutable['seed'] = 77;
      final start = await capture(front);
      final end = await capture(turned);
      expect(end, isNot(equals(start)));
      expect(await frozen.png(128, 128), end);
      expect(await capture(front), start);
      expect(saved.params, turned.params);
      expect(saved.view.rotation, turned.view.rotation);
      expect(await capture(saved), end);
    },
  );
}
