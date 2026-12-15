import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_fractals/l10n/app_localizations_es.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets(
    'Explore shows free and wired cluster counts on the same square',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final module = CatalogRepository.fromRegistry(h.registry).exploreEntries
          .singleWhere((e) => e.module.id == 'fk_random_cluster')
          .module;
      h.controller.selectModule(module);
      h.controller.updateParam('size', 2);
      h.controller.updateParam('p', 0.0);
      await tester.pumpWidget(h.wrapScaffold(const FractalRenderer()));
      expect(find.textContaining('Free · 4'), findsOneWidget);
      h.controller.updateParam('wired', true);
      await tester.pump();
      expect(find.textContaining('Wired · 1'), findsOneWidget);
    },
  );
  test('both descriptions explain finite mixing', () {
    expect(AppLocalizationsEn().fkDescription, contains('equilibrium'));
    expect(AppLocalizationsEs().fkDescription, contains('equilibrio'));
  });
}
