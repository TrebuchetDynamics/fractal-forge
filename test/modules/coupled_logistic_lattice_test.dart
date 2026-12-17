import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractals/coupled_logistic_lattice.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/cpu/cpu_fractal_renderer.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_fractals/features/renderer/cpu/pipeline/cpu_render_isolate.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/fractal_controller_widget_harness.dart';

const id = 'coupled_logistic_map_lattice';

void main() {
  test('periodic synchronous rows commute with rotation and decouple', () {
    const initial = [0.0, .25, .5, .75];
    for (final shift in [0, 1]) {
      final grid = CoupledLogisticGrid.simulate(
        [...initial.skip(shift), ...initial.take(shift)],
        r: 4,
        coupling: .5,
        steps: 2,
      );
      for (final (n, row) in [
        initial,
        [.375, .625, .875, .625],
        [.9375, .8125, .6875, .8125],
      ].indexed) {
        for (var i = 0; i < 4; i++) {
          expect(grid.at(n, i), closeTo(row[(i + shift) % 4], 1e-12));
        }
      }
    }
    final free = CoupledLogisticGrid.simulate(
      initial,
      r: 4,
      coupling: 0,
      steps: 10,
    );
    for (var i = 0; i < 4; i++) {
      var x = initial[i];
      for (var n = 1; n <= 10; n++) {
        x = 4 * x * (1 - x);
        expect(free.at(n, i), closeTo(x, 1e-12));
      }
    }
  });

  test('compare panes retain both grids across palette and camera changes', () {
    final left = LatticeFrame(const {'r': 3.7}, 0, 0, 1);
    final right = LatticeFrame(const {'r': 3.8}, 0, 0, 1);
    expect(left.grid, isNot(same(right.grid)));
    expect(
      LatticeFrame(const {'r': 3.7, 'colorScheme': 3}, 0, 0, 1).grid,
      same(left.grid),
    );
    expect(LatticeFrame(const {'r': 3.8}, .1, 0, 2).grid, same(right.grid));
  });

  test('site hash, seam and tiled CPU requests use the selected state', () {
    const params = {'r': 3.45, 'coupling': .8, 'colorScheme': 12};
    final frame = LatticeFrame(params, -.63, .03, 1.2, iterations: 38);
    final grid = frame.grid;
    for (var i = 0; i < 256; i++) {
      final hash = math.sin(i * 17.17) * 43758.5453;
      expect(grid.at(0, i), hash - hash.floor());
    }
    expect(
      grid.at(1, 0),
      coupledLogisticStep(
        left: grid.at(0, 255),
        center: 0,
        right: grid.at(0, 1),
        r: 3.45,
        coupling: .8,
      ),
    );
    final tile = renderCpuTileInIsolate(
      const CpuTileRenderRequest(
        moduleId: id,
        params: params,
        panX: -.63,
        panY: .03,
        zoom: 1.2,
        iterations: 38,
        bailout: 4,
        juliaCX: 0,
        juliaCY: 0,
        fullWidth: 97,
        fullHeight: 53,
        x0: 5,
        y0: 7,
        w: 19,
        h: 23,
        sampleCount: 4,
      ),
    );
    final full = frame.rgba(97, 53);
    for (var y = 0; y < 23; y++) {
      final start = 4 * ((y + 7) * 97 + 5);
      expect(
        tile.rgba.sublist(y * 76, (y + 1) * 76),
        full.sublist(start, start + 76),
      );
    }
  });

  testWidgets('late images are disposed after an edit or close', (
    tester,
  ) async {
    final pending = <Completer<ui.Image>>[];
    Future<void> edit(int n) => tester.pumpWidget(
      CoupledLogisticLatticeView(
        frame: LatticeFrame({'iterations': n}, 0, 0, 1),
        render: (_, _) {
          final result = Completer<ui.Image>();
          pending.add(result);
          return result.future;
        },
      ),
    );
    final images = await tester.runAsync(
      () => Future.wait([
        for (final n in [8, 16, 32])
          LatticeFrame({'iterations': n}, 0, 0, 1).image(16, 16),
      ]),
    );
    await edit(8);
    await edit(16);
    pending[1].complete(images![1]);
    await tester.pump();
    pending[0].complete(images[0]);
    await tester.pump();
    expect(
      tester.widget<RawImage>(find.byType(RawImage)).image,
      same(images[1]),
    );
    expect(images[0].debugDisposed, isTrue);
    await edit(32);
    await tester.pumpWidget(const SizedBox.shrink());
    pending[2].complete(images[2]);
    await tester.pump();
    expect(images.every((image) => image.debugDisposed), isTrue);
    expect(tester.takeException(), isNull);
  });

  test('finite grid only, never the synthetic point or precision path', () {
    expect(
      () => cpuFormulaForModuleId(id),
      throwsA(
        isA<UnsupportedError>().having(
          (error) => error.message,
          'repair',
          contains('Use renderCpuFrame'),
        ),
      ),
    );
    expect(hasNativeCpuFormula(id), isFalse);
    expect(hasCuratedCpuFormula(id), isTrue);
  });

  testWidgets(
    'stored controls, live samples and decoded frozen PNG match across edits',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final controller = h.controller;
      final module = h.registry.byId(id);
      final classic = module.builtInPresets.singleWhere(
        (p) => p.id == '$id-classic',
      );
      final saved = FractalPreset.fromJson({
        ...classic.toJson(),
        'params': {
          ...classic.params,
          'iterations': 204,
          'r': 3.75,
          'coupling': .42,
        },
      });
      controller.selectModule(h.registry.byId(saved.moduleId), animate: false);
      await controller.applyPreset(saved);
      expect(controller.params, containsPair('r', 3.75));
      expect(controller.params, containsPair('coupling', .42));
      final boundary = GlobalKey();
      final sink = FractalRenderSnapshotSink();
      await tester.pumpWidget(
        h.wrapScaffold(
          Center(
            child: SizedBox.square(
              dimension: 128,
              child: FractalRenderer(
                boundaryKey: boundary,
                renderSnapshotSink: sink,
              ),
            ),
          ),
        ),
      );
      LatticeFrame frame() => tester
          .widget<CoupledLogisticLatticeView>(
            find.byType(CoupledLogisticLatticeView),
          )
          .frame;
      expect(frame().grid.steps, 160);
      expect(frame().grid.sites, 256);
      Uint8List? prior;
      for (final edit in <String, num>{
        'r': 3.9,
        'coupling': .18,
        'iterations': 64,
        'colorScheme': 3,
      }.entries) {
        final previous = frame();
        controller.updateParam(edit.key, edit.value);
        await tester.pump();
        final live = frame();
        expect(identical(previous.grid, live.grid), edit.key == 'colorScheme');
        final frozen = latticeFrameFor(sink.snapshot!.state);
        final view = controller.view;
        final site =
            (((23.5 - 64) / 128 / view.zoom + view.pan.x + .5) * 256).floor() %
            256;
        final row =
            (((77.5 - 64) / 128 / view.zoom + view.pan.y + .5) *
                    live.grid.steps)
                .floor();
        expect(live.sample(23, 77, 128, 128), live.grid.at(row, site));
        expect(frozen.sample(23, 77, 128, 128), live.sample(23, 77, 128, 128));
        final cpu = await renderCpuFrame(
          moduleId: id,
          params: controller.params,
          viewPan: view.pan,
          viewZoom: view.zoom,
          iterations: live.grid.steps,
          bailout: 4,
          juliaC: Vector2.zero(),
          width: 128,
          height: 128,
        );
        await tester.runAsync(() async {
          final snapshot = await FourierOffscreenRenderer().render(
            snapshot: sink.snapshot!,
            width: 128,
            height: 128,
          );
          expect(
            Uint8List.sublistView((await snapshot.toByteData())!),
            cpu.rgba,
          );
          snapshot.dispose();
          final decoded = img.decodePng(await frozen.png(128, 128))!;
          expect(decoded.getBytes(order: img.ChannelOrder.rgba), cpu.rgba);
        });
        for (var i = 0; i < 20 && boundary.currentContext == null; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
          await tester.pump();
        }
        expect(boundary.currentContext, isNotNull);
        final painted =
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final pixels = await tester.runAsync(() async {
          final image = await painted.toImage();
          final data = await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          image.dispose();
          return Uint8List.sublistView(data!);
        });
        expect(pixels, cpu.rgba);
        expect(pixels, isNot(prior));
        prior = pixels;
      }
      final frozen = frame();
      final service = const ExportService().withRasterizer(
        (w, h, _) => frozen.png(w, h),
      );
      controller.selectModule(h.registry.byId('mandelbrot'), animate: false);
      await tester.pumpWidget(const SizedBox.shrink());
      final png = await tester.runAsync(
        () => service.captureWithOptions(
          boundary,
          options: const ExportOptions(
            resolution: ExportResolution.custom,
            customWidth: 128,
            customHeight: 128,
          ),
          screenWidth: 128,
          screenHeight: 128,
        ),
      );
      expect(
        img.decodePng(png!)!.getBytes(order: img.ChannelOrder.rgba),
        prior,
      );
    },
  );
}
