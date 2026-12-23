import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/widgets/animation_effects.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore_zoom_planner.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

const _id = 'mandelbrot_log_polar_tessellation';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=$_id&z=459548.6&x=-0.344292486228&y=0.621573014881&p.colorScheme=57&p.iterations=300';
const _saved = {
  'panX': -0.34429248622840086,
  'panY': 0.6215730148806392,
  'zoom': 459548.60812338255,
  'rotX': 0.0,
  'rotY': 0.0,
  'rotZ': 0.0,
};
const _params = {
  'iterations': 300,
  'bailout': 8.0,
  'colorScheme': 57,
  'angularRepeats': 5.0,
  'radialRepeats': 7.0,
  'phaseOffset': 0.0,
  'formula': 0.0,
  'motif': 0.0,
  'juliaReal': -0.745,
  'juliaImag': 0.113,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const realRenderer = bool.fromEnvironment('FORCE_GPU_RENDER');
  if (realRenderer) {
    // Keep the limit and repair action legible in the Linux reference image.
    setUpAll(() async {
      final artifacts = File(Platform.resolvedExecutable).parent.parent.parent;
      final font = File('${artifacts.path}/material_fonts/Roboto-Regular.ttf');
      final bytes = ByteData.sublistView(await font.readAsBytes());
      await (FontLoader('Roboto')..addFont(Future.value(bytes))).load();
    });
  }
  final registry = ModuleRegistry();
  final saved = decodeSavedView(_id, _saved);
  final link = DeepLinkService.parseBrowserUri(Uri.parse(_url))!;

  test(
    'full saved camera and compact URL preserve distinct precision and all controls',
    () async {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      expect(
        await controller.loadState(moduleId: _id, params: _params, view: saved),
        isTrue,
      );
      expect(encodeSavedView(controller.view), _saved);
      expect(controller.params, _params);
      expect(
        DeepLinkService.buildWebUri(
          moduleId: _id,
          params: controller.params,
          view: controller.view,
        ).toString(),
        _url,
      );
      expect(
        await controller.loadState(
          moduleId: link.type,
          params: link.toParams(),
          view: link.toViewState(),
        ),
        isTrue,
      );
      expect(controller.module.id, _id);
      expect(controller.params, _params);
      expect(encodeSavedView(controller.view), {
        ..._saved,
        'panX': -0.344292486228,
        'panY': 0.621573014881,
        'zoom': 459548.6,
      });
    },
  );

  test('auto-explore stays within the recovered camera limit', () {
    const planner = AutoExploreZoomPlanner(config: AutoExploreConfig());
    expect(planner.computePeakZoom(baseZoom: 4096, moduleId: _id), 4096 * 0.92);
    expect(planner.hardMaxZoomFor('julia_log_polar_tessellation'), 1e7 * 0.92);
  });

  testWidgets('a CPU override cannot show a synthetic deep view', (
    tester,
  ) async {
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    await controller.loadState(moduleId: _id, params: _params, view: saved);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: controller,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: FractalRenderer(overrideChild: Text('CPU surface')),
          ),
        ),
      ),
    );
    expect(find.text('Deepest zoom for this fractal: 4096×'), findsOneWidget);
    expect(find.text('CPU surface'), findsNothing);
    expect(encodeSavedView(controller.view), _saved);
  });

  testWidgets('over-limit view keeps its camera until Zoom out', (
    tester,
  ) async {
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    expect(
      await controller.loadState(moduleId: _id, params: _params, view: saved),
      isTrue,
    );
    final frame = GlobalKey();
    final capture = GlobalKey();
    var shaderFrames = 0;
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: controller,
        child: MaterialApp(
          theme: ThemeData(brightness: Brightness.dark, fontFamily: 'Roboto'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: RepaintBoundary(
              key: frame,
              child: SizedBox.square(
                dimension: 512,
                child: FractalRenderer(
                  boundaryKey: capture,
                  onShaderFrame: () => shaderFrames++,
                  animationEnabled: false,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (realRenderer) {
      for (
        var i = 0;
        i < 50 && find.byType(FractalLoadingIndicator).evaluate().isNotEmpty;
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump();
      }
      final paint = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is FractalCanvas,
      );
      expect(tester.getSize(paint), const Size.square(256));
      expect(
        shaderFrames,
        greaterThan(0),
        reason: 'Confirm the viewer session',
      );
      final preview =
          tester.widget<CustomPaint>(paint).painter! as FractalCanvas;
      expect(encodeSavedView(preview.state.view), {..._saved, 'zoom': 4096.0});
      final budget = Platform.environment['LOG_POLAR_BENCHMARK_US'];
      if (budget != null) {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byKey(frame),
        );
        final median = await tester.runAsync(() => _benchmark(boundary));
        expect(median, lessThanOrEqualTo(double.parse(budget)));
      }
      await expectLater(
        find.byKey(frame),
        matchesGoldenFile('fixtures/mandelbrot_log_polar_limit.png'),
      );
    }
    expect(find.text('Deepest zoom for this fractal: 4096×'), findsOneWidget);
    expect(find.byKey(capture), findsNothing);
    expect(encodeSavedView(controller.view), _saved);
    await tester.tap(find.text('Zoom out'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.text('Zoom out'), findsNothing);
    expect(find.byKey(capture), findsOneWidget);
    expect(encodeSavedView(controller.view), {..._saved, 'zoom': 4096.0});
    expect(controller.params, _params);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}

// The desktop renderer is expensive on software Skia. Time complete
// rasterizations with readback, not ticker callbacks or PNG encoding.
Future<double> _benchmark(RenderRepaintBoundary frame) async {
  final times = <int>[];
  for (var i = 0; i < 70; i++) {
    final watch = Stopwatch()..start();
    final image = await frame.toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    watch.stop();
    expect(bytes!.lengthInBytes, 512 * 512 * 4);
    if (i >= 10) times.add(watch.elapsedMicroseconds);
    image.dispose();
  }
  times.sort();
  final median = (times[29] + times[30]) / 2;
  debugPrint('512px frame µs: $times median $median');
  return median;
}
