import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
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
      expect(find.text('Walk stopped at the work cap'), findsOneWidget);
    },
  );
}
