import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';

import '../shared/a11y_test_helpers.dart';
import '../shared/main_app_a11y_harness.dart';

void main() {
  group('FractalCatalogScreen accessibility', () {
    late MainAppA11yHarness harness;

    setUp(() async {
      harness = MainAppA11yHarness();
      await harness.setUp();
    });

    testWidgets('High Contrast colors the selected filters and Start here',
        (tester) async {
      await harness.accessibilityService
          .setThemeMode(AppThemeMode.highContrast);
      await tester.pumpWidget(harness.buildApp());
      await pumpAccessibilityTestFrames(tester);
      final primary = AppTheme.highContrast.colorScheme.primary;
      for (final key in [
        'catalogCollectionChip_explore',
        'catalogCategoryChip_all',
      ]) {
        final chip = find.byKey(Key(key));
        final fill = find.descendant(
          of: chip,
          matching: find.byWidgetPredicate(
            (w) => w is AnimatedContainer && w.decoration != null,
          ),
        );
        final container = tester.widget<AnimatedContainer>(fill);
        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.border!.top.color, primary, reason: key);
        expect(decoration.color, primary.withValues(alpha: 0.16), reason: key);
      }

      final header = find.byKey(const Key('catalogSectionHeader_start_here'));
      final fills = tester
          .widgetList<Container>(
            find.descendant(of: header, matching: find.byType(Container)),
          )
          .map((c) => (c.decoration as BoxDecoration?)?.color);
      expect(fills, contains(primary), reason: 'Start here accent bar');
      expect(
        fills,
        contains(primary.withValues(alpha: 0.12)),
        reason: 'Count badge',
      );
      final count = find.descendant(
        of: header,
        matching: find.textContaining(RegExp(r'^\d+$')),
      );
      expect(tester.widget<Text>(count).style!.color, primary);

      final search = find.byKey(const Key('catalogSearchToggleButton'));
      await tester.tap(search);
      await tester.pump();
      final button = tester.widget<IconButton>(search);
      expect(button.style!.foregroundColor!.resolve({}), primary);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('OLED leaves pure black behind the catalog cards',
        (tester) async {
      await harness.accessibilityService.setThemeMode(AppThemeMode.oled);
      await tester.pumpWidget(harness.buildApp());
      await pumpAccessibilityTestFrames(tester);
      final area = find.byKey(const Key('catalogCategorySwipeArea'));
      final backdrop =
          tester.widget<GestureDetector>(area).child! as DecoratedBox;
      final decoration = backdrop.decoration as BoxDecoration;
      expect(decoration.gradient, isNull);
      expect(decoration.color, AppTheme.oled.scaffoldBackgroundColor);
      expect(decoration.color, Colors.black);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('High Contrast catalog meets text contrast at 360x640',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(360, 640);
      addTearDown(tester.view.reset);
      await harness.accessibilityService
          .setThemeMode(AppThemeMode.highContrast);
      await tester.pumpWidget(harness.buildApp());
      await expectMeetsAccessibilityGuideline(tester, textContrastGuideline);
    });

    testWidgets('catalog meets Android tap target guideline', (tester) async {
      await tester.pumpWidget(harness.buildApp());
      // Home screen shows the catalog embedded.
      await expectMeetsAccessibilityGuideline(
          tester, androidTapTargetGuideline);
    });

    testWidgets('catalog meets labeled tap target guideline', (tester) async {
      await tester.pumpWidget(harness.buildApp());
      await expectMeetsAccessibilityGuideline(
          tester, labeledTapTargetGuideline);
    });

    testWidgets('catalog meets text contrast guideline', (tester) async {
      await tester.pumpWidget(harness.buildApp());
      await expectMeetsAccessibilityGuideline(tester, textContrastGuideline);
    });
  });
}
