import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../a11y/shared/main_app_a11y_harness.dart';
import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets(
    'Explore opens a walk with controls clear of the viewer toolbar',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(800, 500);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      final harness = MainAppA11yHarness();
      await harness.setUp();
      await harness.accessibilityService.setReducedMotion(true);
      await tester.pumpWidget(harness.buildApp());
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('catalogSearchToggleButton')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('catalogSearchField')),
        'Uniform spanning tree',
      );
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      final card = find.byKey(
        const Key('catalogModuleCard_core.uniform_spanning_tree'),
      );
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tap(card);
      await tester.pumpAndSettle();
      final toolbar = tester.getRect(
        find.byKey(const ValueKey('viewerFabColumn')),
      );
      final reset = find.byTooltip('Reset walk');
      expect(tester.getRect(reset).bottom, lessThanOrEqualTo(toolbar.top));
      await tester.tap(reset);
      await tester.pumpAndSettle();
      expect(find.text('Walk step 0'), findsOneWidget);
      await tester.tap(find.byTooltip('Step'));
      await tester.pumpAndSettle();
      expect(find.text('Walk step 1'), findsOneWidget);
    },
  );

  testWidgets('walk controls leave the bottom row tappable in landscape', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 360));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    h.controller.selectModule(h.registry.byId('uniform_spanning_tree'));
    h.controller.updateParam('side', 3);
    h.controller.updateParam('root', 1);
    h.controller.updateParam('seed', 17);
    final canvas = GlobalKey();
    await tester.pumpWidget(
      h.wrapScaffold(FractalRenderer(boundaryKey: canvas)),
    );
    expect(find.text('Vertex 8 · Root 2'), findsOneWidget);
    await tester.tapAt(const Offset(400, 259));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Vertex 7 · Root 2'), findsOneWidget);
    // Selecting the root leaves only the eight tree edges, no path overlay.
    await tester.tapAt(const Offset(501, 58));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Vertex 2 · Root 2'), findsOneWidget);
    expect(find.byKey(canvas), paintsExactlyCountTimes(#drawLine, 8));
  });

  testWidgets(
    'select a tree vertex, replay one move, reset and report cutoff',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final module = CatalogRepository.fromRegistry(h.registry).exploreEntries
          .singleWhere((e) => e.module.id == 'uniform_spanning_tree')
          .module;
      h.controller.selectModule(module);
      await tester.pumpWidget(h.wrapScaffold(const FractalRenderer()));
      expect(find.textContaining('Root 0'), findsOneWidget);
      await tester.tapAt(const Offset(410, 274));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.textContaining('Vertex 78'), findsOneWidget);
      await tester.tap(find.byTooltip('Reset walk'));
      await tester.pump();
      expect(find.text('Walk step 0'), findsOneWidget);
      await tester.tap(find.byTooltip('Step'));
      await tester.pump();
      expect(find.text('Walk step 1'), findsOneWidget);
      await tester.tap(find.byTooltip('Finish walk'));
      await tester.pump();
      expect(find.textContaining('Root 0'), findsOneWidget);
      h.controller.updateParam('budget', 1);
      await tester.pump();
      expect(
        find.text(
          'Step limit reached. Raise the walk limit or change the seed.',
        ),
        findsOneWidget,
      );
      h.controller.updateParam('budget', 50000);
      await tester.pump();
      expect(find.textContaining('Root 0'), findsOneWidget);
    },
  );
}
