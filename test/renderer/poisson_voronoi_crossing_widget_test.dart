import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets(
    'Explore distinguishes finite absence, capped search and crossing',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final module = CatalogRepository.fromRegistry(h.registry).exploreEntries
          .singleWhere((e) => e.module.id == 'poisson_voronoi_crossing')
          .module;
      h.controller.selectModule(module);
      final seed = h.controller.params['seed'];
      h.controller.updateParam('probability', 0.0);
      await tester.pumpWidget(h.wrapScaffold(const FractalRenderer()));
      expect(find.text('No crossing in this finite window'), findsOneWidget);
      h.controller.updateParam('probability', 1.0);
      h.controller.updateParam('budget', 1);
      await tester.pump();
      expect(find.text('Search stopped at the work cap'), findsOneWidget);
      expect(find.text('No crossing in this finite window'), findsNothing);
      h.controller.updateParam('budget', 180);
      await tester.pump();
      expect(find.text('Crossing found'), findsOneWidget);
      expect(h.controller.params['seed'], seed);
    },
  );
}
