import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/elementary_ca.dart';
import 'package:flutter_fractals/core/services/export/batch_export_service.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/cpu/cpu_fractal_renderer.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_coloring.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_fractals/features/renderer/cpu/pipeline/cpu_render_isolate.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/viewer/diagnostics/gpu_health_probe.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/fractal_controller_widget_harness.dart';

const id = 'wolfram_rule30';

void main() {
  test('Rule 30 evolves from a single cell at the origin', () {
    final grid = ElementaryCaGrid.forParams(const {
      'rule': 30,
      'iterations': 8,
    });
    expect(
      [
        for (var n = 0; n < 5; n++)
          [for (var x = -n; x <= n; x++) grid.at(n, x)].join(),
      ],
      ['1', '111', '11001', '1101111', '110010001'],
    );
    expect(
      [for (var n = 0; n < 8; n++) grid.at(n, 0)],
      [1, 1, 0, 1, 1, 1, 0, 0],
    );
  });

  test('Rule 1 alternates the uniform background beyond both cone edges', () {
    final grid = ElementaryCaGrid.forParams(const {'rule': 1, 'iterations': 3});
    for (final x in [-999, 999]) {
      expect(grid.at(1, x), 1);
      expect(grid.at(2, x), 0);
    }
  });

  test('the cache keys on the rounded rule and bounded row count only', () {
    final grid = ElementaryCaGrid.forParams(const {
      'rule': 29.6,
      'iterations': 600,
    });
    expect(grid.rows, 500);
    expect(
      ElementaryCaGrid.forParams(const {'rule': 1, 'iterations': 0}).rows,
      1,
    );
    expect(
      ElementaryCaFrame(
        const {'rule': 30, 'colorScheme': 4},
        .2,
        .3,
        2,
        iterations: 500,
      ).grid,
      same(grid),
    );
    expect(
      ElementaryCaGrid.forParams(const {'rule': 31, 'iterations': 500}),
      isNot(same(grid)),
    );
    expect(
      ElementaryCaGrid.forParams(const {'rule': 30, 'iterations': 499}),
      isNot(same(grid)),
    );
  });

  test(
    'only 90 and 150 stay on the shader across all three catalog entries',
    () {
      for (final (module, defaultRule) in [
        (id, 30),
        ('rule90_linear_ca', 90),
        ('rule150_linear_ca', 150),
      ]) {
        expect(usesElementaryCaGrid(module, const {}), defaultRule == 30);
        for (var rule = 0; rule < 256; rule++) {
          expect(
            usesElementaryCaGrid(module, {'rule': rule - .5}),
            rule != 90 && rule != 150,
          );
        }
      }
      expect(usesElementaryCaGrid('mandelbrot', const {'rule': 30}), isFalse);
    },
  );

  test('linear CPU fallbacks retain their single-seed rows and palette', () {
    for (final rule in [90, 150]) {
      final formula = cpuFormulaForModuleId('rule${rule}_linear_ca');
      const rows = 16;
      for (var n = 0; n < rows; n++) {
        final row = elementaryCaSingleSeedRow(rule: rule, generation: n);
        for (var x = -n - 1; x <= n + 1; x++) {
          final live = x.abs() <= n && row[x + n] == 1;
          expect(
            formula(
              (x + .5) / rows - .5,
              (n + .5) / rows - .5,
              rows,
              4,
              Vector2.zero(),
            ),
            live ? palette(n / rows) : (5.0, 5.0, 10.0),
          );
        }
      }
    }
  });

  test(
    'pixel centres wrap vertically, shade cell edges and clear dead cells',
    () {
      // Five rows, one pixel per cell. The seed is at column 4.
      final frame = ElementaryCaFrame(
        const {'iterations': 5},
        -.4,
        -1,
        1,
        transparent: true,
      );
      final rgba = frame.rgba(9, 5);
      expect(
        [for (var i = 3; i < rgba.length; i += 4) rgba[i] == 0 ? 0 : 1].join(),
        '000010000'
        '000111000'
        '001100100'
        '011011110'
        '110010001',
      );
      final edge = ElementaryCaFrame(
        const {'iterations': 1},
        -.5,
        -.5,
        1,
      ).rgba(1, 1);
      final centre = ElementaryCaFrame(
        const {'iterations': 1},
        0,
        0,
        1,
      ).rgba(1, 1);
      expect(edge, [221, 121, 123, 255]);
      expect(centre[0], 255);
      expect(centre[3], 255);
    },
  );

  testWidgets(
    'painted grid, frozen PNG, offscreen, full CPU and tiles agree after camera edits',
    (tester) async {
      final harness = FractalControllerWidgetHarness();
      addTearDown(harness.dispose);
      final controller = harness.controller;
      final module = harness.registry.byId(id);
      controller.selectModule(module, animate: false);
      final boundary = GlobalKey();
      final sink = FractalRenderSnapshotSink();
      const width = 96, height = 64;
      await tester.pumpWidget(
        harness.wrapScaffold(
          Center(
            child: SizedBox(
              width: width.toDouble(),
              height: height.toDouble(),
              child: FractalRenderer(
                boundaryKey: boundary,
                renderSnapshotSink: sink,
              ),
            ),
          ),
        ),
      );
      final grid = ElementaryCaGrid.forParams(controller.params);
      Uint8List? previous;
      for (final moved in [false, true]) {
        if (moved) {
          controller.updateView(
            controller.view.copyWith(pan: Vector2(-.45, -.83), zoom: 3),
            adaptIterationsForZoom: true,
          );
          controller.updateParam('colorScheme', 12);
          controller.setTransparentBackground(true);
          await tester.pump();
        }
        final live =
            tester.widget<LatticeView>(find.byType(LatticeView)).frame
                as ElementaryCaFrame;
        expect(live.grid, same(grid));
        final state = sink.snapshot!.state;
        final frozen = latticeRasterFor(module, state)!;
        final view = controller.view;
        final cpu = await renderCpuFrame(
          moduleId: id,
          params: controller.params,
          viewPan: view.pan,
          viewZoom: view.zoom,
          iterations: 240,
          bailout: 4,
          juliaC: Vector2.zero(),
          width: width,
          height: height,
          transparentBackground: moved,
        );
        expect(cpu.rgba, isNot(previous));
        previous = cpu.rgba;
        for (final x in [0, 48]) {
          final tile = renderCpuTileInIsolate(
            CpuTileRenderRequest(
              moduleId: id,
              params: controller.params,
              panX: view.pan.x,
              panY: view.pan.y,
              zoom: view.zoom,
              iterations: 240,
              bailout: 4,
              juliaCX: 0,
              juliaCY: 0,
              fullWidth: width,
              fullHeight: height,
              x0: x,
              y0: 0,
              w: 48,
              h: height,
              sampleCount: 4,
              transparentBackground: moved,
            ),
          );
          for (var y = 0; y < height; y++) {
            final offset = 4 * (width * y + x);
            expect(
              tile.rgba.sublist(y * 192, (y + 1) * 192),
              cpu.rgba.sublist(offset, offset + 192),
            );
          }
        }
        for (var i = 0; i < 30 && boundary.currentContext == null; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
          await tester.pump();
        }
        final painted =
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        await tester.runAsync(() async {
          for (final image in [
            await painted.toImage(),
            await FourierOffscreenRenderer().render(
              snapshot: sink.snapshot!,
              width: width,
              height: height,
            ),
          ]) {
            expect(
              Uint8List.sublistView(
                (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!,
              ),
              cpu.rgba,
            );
            image.dispose();
          }
          final png = await const ExportService()
              .withRasterizer((w, h, _) => frozen.png(w, h))
              .captureWithOptions(
                boundary,
                options: ExportOptions(
                  resolution: ExportResolution.custom,
                  customWidth: width,
                  customHeight: height,
                  transparentBackground: moved,
                ),
                screenWidth: 96,
                screenHeight: 64,
              );
          expect(
            img.decodePng(png)!.getBytes(order: img.ChannelOrder.rgba),
            cpu.rgba,
          );
        });
      }
      controller.updateParam('rule', 90.0);
      await tester.pump();
      expect(find.byType(LatticeView), findsNothing);
      controller.updateParam('rule', 110.0);
      await tester.pump();
      expect(find.byType(LatticeView), findsOneWidget);
    },
  );

  test('switching between grid and shader is immediate, not a GPU failure', () {
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final controller = h.controller
      ..selectModule(h.registry.byId(id), animate: false);
    final probe = GpuHealthProbe();
    for (final rule in [30, 90, 110, 150]) {
      controller.updateParam('rule', rule.toDouble());
      final update = probe.decide(
        mode: RendererBackendMode.auto,
        moduleId: id,
        isAndroid: false,
        isWeb: false,
        controller: controller,
      );
      expect(update.captureSnapshot, isFalse);
      expect(update.retryAfter, isNull);
      expect(
        probe.rendererPlan(controller).usesCpuRenderer,
        rule == 30 || rule == 110,
      );
    }
  });

  test('batch writes the selected camera for each frozen preset', () async {
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final module = h.registry.byId(id);
    final controller = h.controller..selectModule(module, animate: false);
    final dir = await Directory.systemTemp.createTemp('elementary-ca');
    addTearDown(() => dir.delete(recursive: true));
    final first = module.defaultPreset;
    final moved = first.copyWith(
      id: 'moved',
      name: 'Moved',
      view: first.view.copyWith(pan: Vector2(-.45, -.83), zoom: 3),
    );
    late Future<Uint8List> Function(int, int) frozen;
    final service = BatchExportService(
      exportService: _BatchFiles(dir, rasterize: (w, h, _) => frozen(w, h)),
      framePump: _FrozenFramePump(),
    );
    final result = await service.exportPresets(
      boundaryKey: GlobalKey(),
      applyPreset: (preset) async {
        await controller.applyPreset(preset);
        frozen = latticeRasterFor(
          module,
          FractalRenderState(
            params: controller.params,
            view: controller.view,
            transparentBackground: false,
          ),
        )!.png;
      },
      presets: [first, moved],
      options: const ExportOptions(
        resolution: ExportResolution.custom,
        customWidth: 96,
        customHeight: 64,
      ),
      screenWidth: 96,
      screenHeight: 64,
      moduleId: id,
      moduleDisplayName: 'Wolfram Rule 30',
      currentParameters: () => controller.params,
      onProgress: null,
      onItemDone: null,
      isCancelled: () => false,
    );
    expect(result.items, hasLength(2));
    for (final item in result.items) {
      final view = item.preset.view;
      final expected = ElementaryCaFrame(
        item.preset.params,
        view.pan.x,
        view.pan.y,
        view.zoom,
      );
      final decoded = img.decodePng(await item.file.readAsBytes())!;
      expect(
        decoded.getBytes(order: img.ChannelOrder.rgba),
        expected.rgba(96, 64),
      );
    }
  });

  testWidgets('failed image shows a repair and a rule edit retries', (
    tester,
  ) async {
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final boundary = GlobalKey();
    Future<void> show(int rule) => tester.pumpWidget(
      h.wrapScaffold(
        LatticeView(
          frame: ElementaryCaFrame({'rule': rule}, 0, 0, 1),
          boundaryKey: boundary,
          render: rule == 30
              ? (_, _) => Future.error(StateError('decode failed'))
              : null,
        ),
      ),
    );
    await show(30);
    await tester.pump();
    expect(
      find.text('CPU rendering failed. Try another fractal.'),
      findsOneWidget,
    );
    expect(boundary.currentContext, isNull);
    await show(110);
    expect(
      find.text('CPU rendering failed. Try another fractal.'),
      findsNothing,
    );
  });
}

class _BatchFiles extends ExportService {
  _BatchFiles(this.dir, {super.rasterize});
  final Directory dir;
  @override
  Future<Directory> getExportDirectory() async => dir;
}

// The grid is already frozen; no screen repaint is needed in this test.
class _FrozenFramePump implements BatchExportFramePump {
  @override
  Future<void> waitForPresetRender() async {}
}
