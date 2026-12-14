import 'dart:ui' show Locale;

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
      expect(
        find.text(
          'No sample: counting limit reached. Raise the limit or use a smaller grid.',
        ),
        findsOneWidget,
      );
      expect(find.text('Loops only'), findsNothing);

      await tester.pumpWidget(
        h.wrapScaffold(const FractalRenderer(), locale: const Locale('es')),
      );
      expect(
        find.text(
          'Sin muestra: se alcanzó el límite de conteo. Aumenta el límite o reduce la cuadrícula.',
        ),
        findsOneWidget,
      );
      h.controller.updateParam('budget', 10000);
      await tester.pump();
      expect(find.text('Solo bucles'), findsOneWidget);
      expect(find.textContaining('Sin muestra'), findsNothing);
    },
  );
}
