import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets(
    'Explore offers the six measure presets and a finite formula estimate',
    (tester) async {
      final harness = FractalControllerWidgetHarness();
      addTearDown(harness.dispose);
      final entry = CatalogRepository.fromRegistry(harness.registry)
          .exploreEntries
          .singleWhere((e) => e.module.id == 'self_similar_measure');
      final module = entry.module;
      expect(entry.category, 'IFS and geometric constructions');
      expect(module.builtInPresets, hasLength(6));
      expect(module.builtInPresets.skip(3).map((p) => p.params['rate1']), [
        5,
        6,
        7,
      ]);
      harness.controller.selectModule(module);
      final key = GlobalKey();
      await tester.pumpWidget(
        harness.wrapScaffold(FractalRenderer(boundaryKey: key)),
      );
      expect(find.textContaining('0.631'), findsOneWidget);
      expect(find.textContaining('Approximate'), findsOneWidget);
      expect(find.textContaining('min(1, h/χ)'), findsOneWidget);
      expect(find.byKey(key), findsOneWidget);

      // Both maps now fix zero. Distinct slopes must not make the point
      // mass appear one-dimensional, even for very weak contractions.
      harness.controller
        ..updateParam('shift2', 0)
        ..updateParam('rate1', 10)
        ..updateParam('rate2', 11);
      await tester.pump();
      expect(find.textContaining('min(1, h/χ) ≈ 0.000'), findsOneWidget);
      expect(find.textContaining('Coincident maps'), findsOneWidget);

      await harness.controller.applyPreset(module.builtInPresets[2]);
      await tester.pump();
      expect(find.textContaining('0.865'), findsOneWidget);
      expect(find.textContaining('Coincident maps'), findsOneWidget);
      expect(find.textContaining('Approximate'), findsOneWidget);
      expect(find.textContaining('H(p)'), findsNothing);
      final rebuild = find.byTooltip('Rebuild');
      expect(rebuild.hitTestable(), findsOneWidget);
      harness.controller.updateView(harness.controller.view.copyWith(zoom: 2));
      await tester.pump();
      await tester.tap(rebuild);
      await tester.pump(const Duration(milliseconds: 400));
      expect(harness.controller.view.zoom, 1);
      expect(find.textContaining('Coincident maps'), findsOneWidget);
    },
  );
}
