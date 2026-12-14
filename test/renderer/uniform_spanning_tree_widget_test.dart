import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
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
