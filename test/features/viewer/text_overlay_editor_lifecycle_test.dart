import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/main.dart';

import '../../helpers/viewer_test_app.dart';

Future<void> _openPhoneEditor(
  WidgetTester tester, {
  String language = 'en',
  double scale = 1,
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  await tester.pumpWidget(
    await viewerTestApp(
      locale: Locale(language),
      textScale: scale,
      theme: await viewerPhoneTheme(tester),
      home: const FractalViewerScreen(),
    ),
  );
  await tester.pumpAndSettle();
  final trigger = find.byKey(const Key('viewerTextOverlayFab'));
  await tester.ensureVisible(trigger);
  await tester.pumpAndSettle();
  await tester.longPress(trigger);
  await tester.pumpAndSettle();
}

void main() {
  for (final language in ['en', 'ar']) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('phone Text insets and chip gap ($language, ${scale}x)', (
        tester,
      ) async {
        await _openPhoneEditor(tester, language: language, scale: scale);
        final panel = find.byKey(const Key('viewerPanel'));
        final bounds = tester.getRect(panel);
        final l10n = AppLocalizations.of(tester.element(panel))!;
        final field = find.byKey(const Key('viewerTextOverlayField'));
        final chips = find.byType(ChoiceChip);
        expect(chips, findsNWidgets(3));
        for (final control in [
          for (var i = 0; i < 3; i++) chips.at(i),
          field,
          find.widgetWithText(OutlinedButton, l10n.actionCancel),
          find.widgetWithText(FilledButton, l10n.buttonSave),
          find.text(l10n.textOverlaySubtitle),
        ]) {
          final rect = tester.getRect(control);
          expect(
            rect.left - bounds.left,
            greaterThanOrEqualTo(11),
            reason: '$control',
          );
          expect(
            bounds.right - rect.right,
            greaterThanOrEqualTo(11),
            reason: '$control',
          );
        }
        expect(
          tester.getRect(field).top - tester.getRect(chips.last).bottom,
          greaterThanOrEqualTo(8),
        );
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets(
    'phone Text fits the caption and keeps the draft above the keyboard',
    (tester) async {
      await _openPhoneEditor(tester);
      final panel = find.byKey(const Key('viewerPanel'));
      final subtitle = find.text(
        'Add a short caption over the rendered image.',
      );
      expect(
        tester.getRect(panel).bottom - tester.getRect(subtitle).bottom,
        inInclusiveRange(0, 24),
      );
      final field = find.byKey(const Key('viewerTextOverlayField'));
      await tester.enterText(field, 'Draft');
      await tester.pumpAndSettle();
      final focus = FocusManager.instance.primaryFocus;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus, same(focus));
      expect(tester.testTextInput.isVisible, isTrue);
      expect(tester.widget<TextField>(field).controller!.text, 'Draft');
      for (final control in [field, find.text('Cancel'), find.text('Save')]) {
        expect(control.hitTestable(), findsOneWidget);
        expect(tester.getRect(control).bottom, lessThanOrEqualTo(544));
      }
    },
  );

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

      expect(tester.testTextInput.isVisible, isTrue,
          reason: 'Holding Text focuses the editor, not the close button');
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

      // The phone toolbar switches axes on rotation. Opening the keyboard
      // then shortens the rail, which can push Text outside its scroll view.
      tester.view.physicalSize = const Size(375, 667);
      await tester.pumpAndSettle();
      await edit('Keep editing');
      final input = tester.widget<TextField>(field).controller;
      tester.view.physicalSize = const Size(667, 375);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(overlay).data, 'Keep editing');
      tester.view.viewInsets = const FakeViewPadding(bottom: 180);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(overlay).data, 'Keep editing');
      expect(tester.getRect(panel).bottom, lessThanOrEqualTo(195));
      // A taller keyboard leaves too little room to pin a header and
      // still expose a full action target. Scroll to the actions instead.
      tester.view.viewInsets = const FakeViewPadding(bottom: 280);
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(field).controller, same(input));
      expect(tester.testTextInput.isVisible, isTrue);
      final cancel = find.widgetWithText(OutlinedButton, 'Cancel');
      await tester.ensureVisible(cancel);
      await tester.pumpAndSettle();
      expect(tester.getRect(cancel).bottom, lessThanOrEqualTo(95));
      expect(cancel.hitTestable(at: const Alignment(0, .9)), findsOneWidget);
      await tester.tap(cancel);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(overlay).data, 'Mandelbrot');
      expect(tester.takeException(), isNull);
    },
  );
}
