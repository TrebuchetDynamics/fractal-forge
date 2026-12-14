import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets(
    'inspect both matchings and loops without resampling, then report a cap',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final module = CatalogRepository.fromRegistry(
        h.registry,
      ).exploreEntries.singleWhere((e) => e.module.id == 'double_dimer').module;
      h.controller.selectModule(module);
      await tester.pumpWidget(h.wrapScaffold(const FractalRenderer()));
      final seed = h.controller.params['seed'];
      for (final (index, label) in [
        'Superposition',
        'Matching A',
        'Matching B',
        'Loops only',
      ].indexed) {
        h.controller.updateParam('layer', index);
        await tester.pump();
        expect(find.text(label), findsOneWidget);
        expect(h.controller.params['seed'], seed);
      }
      h.controller.updateParam('budget', 1);
      await tester.pump();
      expect(find.text('Counting incomplete · no sample'), findsOneWidget);
      expect(find.text('Loops only'), findsNothing);
    },
  );
}
