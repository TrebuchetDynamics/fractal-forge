import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/main.dart';

void main() {
  testWidgets(
    'text overlay editor owns its controller through route dismissal',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({
        'text_overlay_text': 'Original',
        'text_overlay_enabled': false,
        'text_overlay_size': 'small',
      });

      final presetStore = await PresetStore.create();
      final accessibilityService = await AccessibilityService.create();
      final rendererSettingsService = await RendererSettingsService.create();

      await tester.pumpWidget(
        FlutterFractalsApp(
          presetStore: presetStore,
          accessibilityService: accessibilityService,
          rendererSettingsService: rendererSettingsService,
          locale: const Locale('en'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));

      await tester.tap(find.byIcon(Icons.search_rounded).first);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.enterText(
        find.byKey(const Key('catalogSearchField')),
        'core.mandelbrot',
      );
      await tester.pump(const Duration(milliseconds: 700));
      final card =
          find.byKey(const ValueKey('catalogModuleCard_core.mandelbrot'));
      await tester.ensureVisible(card);
      await tester.tap(card);
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));

      await tester.pump(const Duration(milliseconds: 500));
      final options = find.byKey(const ValueKey('viewerTextOverlayFab'));
      await tester.ensureVisible(options);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.longPress(options);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(
          find.byKey(const ValueKey('viewerTextOverlayField')), findsOneWidget);

      tester.view.viewInsets = const FakeViewPadding(bottom: 1100);
      tester.binding.handleMetricsChanged();
      await tester.pump();

      expect(tester.view.viewInsets.bottom, 1100);
      await tester.pumpAndSettle();
      final panel = find.byKey(const Key('viewerPanel'));
      expect(panel, findsOneWidget);
      expect(
        tester.getRect(panel).bottom,
        lessThanOrEqualTo(1920 - 1100),
        reason: 'Panel stays above the keyboard',
      );
      expect(
        tester.getRect(panel).bottom,
        greaterThan(400),
        reason: 'Do not apply the keyboard inset twice',
      );

      final field = find.byKey(const Key('viewerTextOverlayField'));
      final overlay = find.byKey(const Key('viewerQuote'));
      await tester.enterText(field, 'New\nline');
      await tester.pump();
      expect(tester.widget<Text>(overlay).data, 'New\nline');
      expect(
        tester.widget<Text>(overlay).style!.fontSize,
        closeTo(72 * .8, .01),
      );
      await tester.tap(find.text('Large'));
      await tester.pumpAndSettle();
      expect(
        tester.widget<Text>(overlay).style!.fontSize,
        closeTo(72 * 1.2, .01),
      );
      expect(tester.getRect(overlay).overlaps(tester.getRect(panel)), isFalse);
      expect(find.text('Save').hitTestable(), findsOneWidget);
      expect(find.text('Cancel').hitTestable(), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      void unchanged() {
        expect(prefs.getString('text_overlay_text'), 'Original');
        expect(prefs.getBool('text_overlay_enabled'), isFalse);
        expect(prefs.getString('text_overlay_size'), 'small');
      }

      unchanged();
      await tester.showKeyboard(field);
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '編集中',
          selection: TextSelection.collapsed(offset: 3),
          composing: TextRange(start: 0, end: 3),
        ),
      );
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(tester.widget<Text>(overlay).data, '編集中');
      expect(await tester.binding.handlePopRoute(), isTrue);
      await tester.pump();
      expect(panel, findsOneWidget);
      await tester.enterText(field, 'Done');
      await tester.pump();
      expect(await tester.binding.handlePopRoute(), isTrue);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(
        find.byKey(const ValueKey('viewerTextOverlayField')),
        findsNothing,
      );
      expect(overlay, findsNothing);
      unchanged();
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      Future<void> edit(String text) async {
        await tester.ensureVisible(options);
        await tester.longPress(options);
        await tester.pumpAndSettle();
        await tester.enterText(field, text);
        await tester.pumpAndSettle();
      }

      final rtl = 'مرحبا بالعالم ' * 40;
      await edit(rtl);
      tester.view.physicalSize = const Size(1920, 1080);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(overlay).data, rtl.trim());
      expect(tester.getRect(overlay).overlaps(tester.getRect(panel)), isFalse);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(overlay, findsNothing);
      unchanged();
      await edit('Discard');
      await tester.tapAt(const Offset(100, 250));
      await tester.pumpAndSettle();
      expect(field, findsNothing);
      expect(overlay, findsNothing);
      unchanged();
      await edit('  Saved\ntext  ');
      await tester.tap(find.text('Large'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(prefs.getString('text_overlay_text'), 'Saved\ntext');
      expect(prefs.getString('text_overlay_size'), 'large');
      expect(prefs.getBool('text_overlay_enabled'), isTrue);
      expect(tester.widget<Text>(overlay).data, 'Saved\ntext');
      await edit('   ');
      expect(overlay, findsNothing);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(overlay).data, 'Saved\ntext');
      await edit('discard me');
      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle();
      expect(overlay, findsNothing);
      expect(prefs.getString('text_overlay_text'), 'Saved\ntext');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(prefs.getString('text_overlay_text'), isEmpty);
      expect(prefs.getBool('text_overlay_enabled'), isFalse);
      await tester.tap(options);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(overlay).data, 'Mandelbrot');
      expect(field, findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
