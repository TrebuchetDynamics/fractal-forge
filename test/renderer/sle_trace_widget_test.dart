import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets(
    'Explore opens one SLE family and labels theory separately from the finite trace',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final module = CatalogRepository.fromRegistry(
        h.registry,
      ).exploreEntries.singleWhere((e) => e.module.id == 'sle_trace').module;
      expect(module.builtInPresets.map((p) => p.params['kappa']), [2, 3, 4, 6]);
      h.controller.selectModule(module);
      await tester.pumpWidget(h.wrapScaffold(const FractalRenderer()));
      expect(find.textContaining('Seed 73'), findsOneWidget);
      expect(find.textContaining('256 steps'), findsOneWidget);
      await h.controller.applyPreset(module.builtInPresets.last);
      await tester.pump();
      expect(find.textContaining('κ = 6'), findsOneWidget);
      expect(find.textContaining('Theoretical dimension'), findsOneWidget);
      expect(find.textContaining('1.750'), findsOneWidget);
      await tester.tap(find.byTooltip('Reseed'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(h.controller.params['seed'], isNot(73));
      expect(find.textContaining('Seed 73 '), findsNothing);
    },
  );
}
