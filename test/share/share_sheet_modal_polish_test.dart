import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_test_app.dart';

void main() {
  for (final large in [false, true]) {
    testWidgets('Mandelbrot Share shows Image settings without scrolling '
        '(large targets: $large)', (tester) async {
      const insets = FakeViewPadding(top: 49, bottom: 48);
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(384, 832)
        ..viewPadding = insets
        ..padding = insets;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({
        'accessibility_large_targets': large,
        'accessibility_reduced_motion': true,
      });
      final theme = await viewerPhoneTheme(tester);
      await tester.pumpWidget(
        await viewerTestApp(
          theme: large ? AppTheme.withLargeTargets(theme) : theme,
          textScale: 1,
          home: const FractalViewerScreen(restoreViewerSession: false),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('viewerSaveShareButton')));
      await tester.pumpAndSettle();
      final sheet = tester.widget<ExportOptionsSheet>(
        find.byType(ExportOptionsSheet),
      );
      expect(sheet.fractalType, 'mandelbrot');
      for (final key in [
        'exportSaveButton',
        'exportShareButton',
        'viewerShareLinkAction',
      ]) {
        final action = find.byKey(Key(key));
        final size = tester.getSize(action);
        expect(size.width, greaterThanOrEqualTo(large ? 56 : 48), reason: key);
        expect(
          size.height,
          large ? inInclusiveRange(56, 64) : equals(48),
          reason: key,
        );
        expect(action.hitTestable(), findsOneWidget);
      }
      final panel = tester.getRect(find.byKey(const Key('viewerPanel')));
      final title = tester.getRect(find.text('Image settings'));
      expect(panel.intersect(title), title);
    });
  }

  for (final label in ['Copy link', 'Share']) {
    testWidgets('$label retains medium-impact feedback', (tester) async {
      final calls = <MethodCall>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          calls.add(call);
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => ExportOptionsSheet(
                    initialOptions: const ExportOptions(),
                    fractalType: 'mandelbrot',
                    uri: Uri.parse('https://example.test/fractal'),
                    fractalName: 'Mandelbrot',
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(label).last);
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
      expect(
        calls.where(
          (call) =>
              call.method == 'HapticFeedback.vibrate' &&
              call.arguments == 'HapticFeedbackType.mediumImpact',
        ),
        hasLength(1),
      );
    });
  }
  testWidgets('Share supports keyboard activation of native action', (
    tester,
  ) async {
    var shared = false;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ExportOptionsSheet(
            initialOptions: const ExportOptions(),
            fractalType: 'mandelbrot',
            uri: Uri.parse('https://example.test/fractal'),
            fractalName: 'Mandelbrot',
            onSubmit: (_) {
              shared = true;
            },
          ),
        ),
      ),
    );
    final action = find.widgetWithText(OutlinedButton, 'Share');
    expect(action, findsOneWidget);
    Focus.of(tester.element(find.text('Share').last)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(shared, isTrue);
  });

  testWidgets('Share scrolls all actions at 200 percent on short screen', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 360));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final link = Uri.parse(
      'https://example.test/fractal?configuration=${List.filled(100, 'abcdef').join()}',
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: Scaffold(
          body: ExportOptionsSheet(
            initialOptions: const ExportOptions(),
            fractalType: 'mandelbrot',
            uri: link,
            fractalName: 'Mandelbrot',
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text(link.toString()), findsNothing);
    for (final key in [
      'exportSaveButton',
      'exportShareButton',
      'viewerShareLinkAction',
      'exportWallpaperButton',
    ]) {
      final action = find.byKey(ValueKey(key));
      await tester.ensureVisible(action);
      await tester.pumpAndSettle();
      expect(action.hitTestable(), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });
}
