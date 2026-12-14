import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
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
      await tester.pumpWidget(
        h.wrapScaffold(
          const Stack(
            fit: StackFit.expand,
            children: [
              FractalRenderer(indicatorOffset: Offset(12, 80)),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 450,
                child: FractalControlsHud(),
              ),
            ],
          ),
        ),
      );

      Future<void> setEndpoint(int index, {required bool maximum}) async {
        final rect = tester.getRect(find.byType(Slider).at(index));
        await tester.tapAt(
          maximum
              ? rect.centerRight - const Offset(1, 0)
              : rect.centerLeft + const Offset(1, 0),
        );
        await tester.pumpAndSettle();
      }

      void expectVisible(String message) {
        final status = tester.getRect(find.text(message));
        final hud = find.byKey(const ValueKey('controlsHudSurface'));
        expect(status.top, greaterThanOrEqualTo(80));
        expect(status.bottom, lessThan(tester.getTopLeft(hud).dy));
      }

      await setEndpoint(0, maximum: false);
      expectVisible('No crossing in this finite window');
      await setEndpoint(2, maximum: false);
      await setEndpoint(0, maximum: true);
      expectVisible('Search stopped at the work cap');
      expect(find.text('No crossing in this finite window'), findsNothing);
      await setEndpoint(2, maximum: true);
      expectVisible('Crossing found');
      expect(h.controller.params['seed'], seed);
    },
  );
}
