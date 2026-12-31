import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_favorites_store.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:fractal_engine_bridge/fractal_engine_bridge.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_module_bar.dart';
import '../helpers/viewer_test_app.dart';

const _plot = Key('epicyclesPlot');
const _manualTime = Key('epicyclesTime');

void main() {
  late _Bridge bridge;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    bridge = _Bridge();
    RustLib.initMock(api: bridge);
  });
  tearDown(RustLib.dispose);

  Future<void> openEpicycles(
    WidgetTester tester, {
    Size? size,
    bool large = false,
  }) async {
    tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
      tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue,
    );
    await tester.binding.setSurfaceSize(size ?? const Size(1200, 840));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final store = await PresetStore.create();
    await tester.pumpWidget(
      await viewerTestApp(
        extraProviders: [
          Provider.value(value: store),
          if (size != null)
            ChangeNotifierProvider(create: (_) => CatalogFavoritesStore()),
        ],
        home: const Scaffold(body: FractalCatalogScreen()),
      ),
    );
    await tester.pumpAndSettle();
    if (large) {
      final context = tester.element(find.byType(FractalCatalogScreen));
      await context.read<AccessibilityService>().setLargeTargets(true);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byKey(const Key('catalogSearchToggleButton')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('catalogSearchField')),
      'Epicycles',
    );
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('catalogModuleCard_core.epicycles')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fractalViewerRoot')), findsOneWidget);
  }

  final wave = find.text('Circle and wave');
  final bar = find.ancestor(of: wave, matching: find.byType(Wrap)).first;
  for (final (size, large) in moduleBarSizes) {
    testWidgets('Epicycles bar clears header $size large=$large', (
      tester,
    ) async {
      tester.view.padding = const FakeViewPadding(top: 24);
      addTearDown(tester.view.resetPadding);
      await openEpicycles(tester, size: size, large: large);
      expectBarBelowHeader(tester, bar, size);
      await tester.tap(wave);
      await tester.pumpAndSettle();
      expect(find.text('Drawing with circles'), findsOneWidget);
      expect(find.byKey(const Key('viewerPanel')), findsNothing);
    });
  }

  testWidgets('standalone Epicycles bar keeps its safe top plus 62', (
    tester,
  ) async {
    final registry = ModuleRegistry();
    final controller = FractalController(registry)
      ..selectModule(registry.byId('epicycles'), animate: false);
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      await viewerTestApp(
        controller: controller,
        home: const MediaQuery(
          data: MediaQueryData(padding: EdgeInsets.only(top: 24)),
          child: Scaffold(body: FractalRenderer(animationEnabled: false)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(bar).dy, 24 + 62);
  });

  testWidgets('catalog → Terms slider changes plot count and error', (
    tester,
  ) async {
    await openEpicycles(tester);
    String value() => tester.getSemantics(find.byKey(_plot)).value;
    expect(value(), 'Epicycles: Star, 32 circles, error 1.80% of path size.');
    await tester.longPress(find.byKey(const Key('viewerControlsButton')));
    await tester.pumpAndSettle();
    final slider = find.byWidgetPredicate((w) => w is Slider && w.max == 256);
    await tester.ensureVisible(slider);
    final rect = tester.getRect(slider);
    await tester.tapAt(Offset(rect.right - 2, rect.center.dy));
    await tester.pumpAndSettle();
    expect(value(), 'Epicycles: Star, 256 circles, error 0.00% of path size.');
  });

  testWidgets('reduced motion shows finished plot and a manual time slider', (
    tester,
  ) async {
    await openEpicycles(tester);
    expect(tester.binding.transientCallbackCount, 0);
    expect(tester.widget<Slider>(find.byKey(_manualTime)).value, 1);
    final frames = bridge.initial.phases.length;
    await tester.pump(const Duration(seconds: 2));
    expect(bridge.initial.phases, hasLength(frames));
    await tester.tap(find.byKey(_manualTime));
    await tester.pumpAndSettle();
    expect(bridge.initial.phases.last, closeTo(0.5, 0.05));
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('an outside tap dismisses Color without starting a stroke', (
    tester,
  ) async {
    await openEpicycles(tester);
    await tester.tap(find.text('Draw'));
    await tester.pumpAndSettle();
    final color = find.byKey(const Key('viewerPaletteButton'));
    final panel = find.byKey(const Key('viewerPanel'));
    final start = tester.getCenter(find.byKey(_plot));
    await tester.longPress(color);
    await tester.pumpAndSettle();
    expect(panel, findsOneWidget);
    await tester.tapAt(start);
    await tester.pumpAndSettle();
    expect(panel, findsNothing);
    expect(find.textContaining('Draw one stroke'), findsOneWidget);
    expect(bridge.lastStroke, isNull);

    await tester.longPress(color);
    await tester.pumpAndSettle();
    final stroke = await tester.startGesture(start);
    for (var i = 0; i < 12; i++) {
      await stroke.moveBy(Offset(10, i.isOdd ? 3 : -5));
    }
    await stroke.up();
    await tester.pumpAndSettle();
    expect(bridge.lastStroke, isNotNull);
    expect(panel, findsOneWidget);
  });

  testWidgets('a short stroke keeps the path; a longer retry replaces it', (
    tester,
  ) async {
    await openEpicycles(tester);
    final plot = find.byKey(_plot);
    final start = tester.getCenter(plot);
    await tester.tap(find.text('Draw'));
    await tester.pumpAndSettle();
    await tester.dragFrom(start, const Offset(40, 30));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Draw a longer stroke (at least 8 points). The previous path was kept.',
      ),
      findsOneWidget,
    );
    expect(tester.getSemantics(plot).value, contains('Star, 32 circles'));
    expect(bridge.lastStroke, isNull);
    final stroke = await tester.startGesture(start);
    for (var i = 1; i <= 9; i++) {
      await stroke.moveBy(Offset(5, i.isOdd ? 3 : -5));
    }
    await stroke.up();
    await tester.pumpAndSettle();
    expect(bridge.lastStroke!.length, greaterThanOrEqualTo(16));
    expect(
      tester.getSemantics(plot).value,
      contains('Custom path, 32 circles'),
    );
    await tester.tap(find.text('Circle and wave'));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(plot).value,
      contains('height traces a sine wave'),
    );
    expect(tester.takeException(), isNull);
  });
}

class _Bridge implements RustLibApi {
  final initial = _Series();
  Float64List? lastStroke;

  @override
  Future<EpicycleSeries?> crateApiEpicyclePrepare({
    required int path,
    Float64List? stroke,
  }) async {
    lastStroke = stroke;
    return stroke == null ? initial : _Series();
  }

  @override
  Float64List crateApiEpicycleWave({
    required double time,
    required bool showTrace,
  }) => Float64List.fromList([1, 0, 0, 1, 0, -1, 0]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Series implements EpicycleSeries {
  final phases = <double>[];

  @override
  EpicycleTrace trace({required int terms}) => EpicycleTrace(
    reference: Float64List.fromList([-1, -1, 1, -1, 1, 1, -1, 1]),
    points: Float64List.fromList([-1, -1, 1, -1, 1, 1, -1, 1, -1, -1]),
    errorPercent: terms == 32 ? 1.8 : 0,
  );

  @override
  Float64List chain({required int terms, required double time}) {
    phases.add(time);
    return Float64List.fromList([1, 0, 1]);
  }

  @override
  void dispose() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
