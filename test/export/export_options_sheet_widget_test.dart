import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/export/export_actions.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

class _SheetHarness {
  ExportSheetSubmission? submission;
}

void main() {
  test('ExportActionAvailability matches platform capabilities', () {
    expect(ExportActionAvailability.canSaveAndShare(isWeb: false), isTrue);
    expect(ExportActionAvailability.canSaveAndShare(isWeb: true), isFalse);
    expect(
      ExportActionAvailability.canSetWallpaper(
        isWeb: false,
        platform: TargetPlatform.android,
      ),
      isTrue,
    );
    expect(
      ExportActionAvailability.canSetWallpaper(
        isWeb: false,
        platform: TargetPlatform.iOS,
      ),
      isTrue,
    );
    for (final platform in [
      TargetPlatform.linux,
      TargetPlatform.macOS,
      TargetPlatform.windows,
    ]) {
      expect(
        ExportActionAvailability.canSetWallpaper(
          isWeb: false,
          platform: platform,
        ),
        isFalse,
      );
    }
    expect(
      ExportActionAvailability.canSetWallpaper(
        isWeb: true,
        platform: TargetPlatform.android,
      ),
      isFalse,
    );
  });

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<_SheetHarness> pumpSheet(
    WidgetTester tester, {
    ExportOptions initialOptions = const ExportOptions(),
    ThemeData? theme,
    String fractalType = 'mandelbrot',
    double textScale = 1,
    Locale locale = const Locale('en'),
    Future<String?> Function()? getPreferredExportDirectoryPath,
  }) async {
    final harness = _SheetHarness();
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () async {
                  harness.submission = await ExportOptionsSheet.show(
                    context,
                    initialOptions: initialOptions,
                    fractalType: fractalType,
                    getPreferredExportDirectoryPath:
                        getPreferredExportDirectoryPath,
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tap(tester, find.text('Open'));
    await tester.pumpAndSettle();
    return harness;
  }

  Future<ExportSheetSubmission?> pumpSheetAndSubmit(
    WidgetTester tester, {
    required Finder submitButton,
    ExportOptions initialOptions = const ExportOptions(),
  }) async {
    final harness = await pumpSheet(tester, initialOptions: initialOptions);
    await tap(tester, submitButton);
    await tester.pumpAndSettle();
    return harness.submission;
  }

  void expectDestination(WidgetTester tester, String hint) {
    expect(find.text(hint), findsOneWidget);
    for (final key in ['exportSaveButton', 'exportShareButton']) {
      final button = tester.getSemantics(find.byKey(ValueKey(key)));
      expect(button.getSemanticsData().hint, hint);
    }
  }

  testWidgets(
    'Linux reads the exact folder once per opening for both actions',
    (tester) async {
      var folder =
          '/home/artist/Fractal projects/High resolution images/'
          'December collection/Selected images for the winter exhibition';
      var reads = 0;
      final harness = await pumpSheet(
        tester,
        getPreferredExportDirectoryPath: () async {
          reads++;
          return folder;
        },
      );
      expectDestination(tester, 'Saves to $folder');
      await tap(tester, find.text('Image settings'));
      await tester.pumpAndSettle();
      expect(reads, 1);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(harness.submission, isNull);

      folder = '/home/artist/New exports';
      await tap(tester, find.text('Open'));
      await tester.pumpAndSettle();
      expectDestination(tester, 'Saves to $folder');
      expect(reads, 2);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
  );

  testWidgets(
    'Linux keeps save available without a folder or after a read error',
    (tester) async {
      for (final failRead in [false, true]) {
        final harness = await pumpSheet(
          tester,
          getPreferredExportDirectoryPath: () async {
            if (failRead) throw StateError('Preference unavailable');
            return null;
          },
        );
        expectDestination(tester, 'Choose or confirm a folder when saving.');
        expect(find.textContaining('Pictures/FractalForge'), findsNothing);
        await tap(tester, find.byKey(const ValueKey('exportSaveButton')));
        await tester.pumpAndSettle();
        expect(harness.submission?.action, ExportAction.saveOnly);
      }
    },
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
  );

  testWidgets('Linux ignores a read while the dismissed sheet animates out', (
    tester,
  ) async {
    final pending = Completer<String?>();
    final harness = await pumpSheet(
      tester,
      getPreferredExportDirectoryPath: () => pending.future,
    );
    await tester.tapAt(const Offset(20, 20));
    await tester.pump();
    pending.complete('/previous folder');
    await tester.pump(const Duration(milliseconds: 16));
    expect(find.byType(ExportOptionsSheet), findsOneWidget);
    expect(find.text('Saves to /previous folder'), findsNothing);
    await tester.pumpAndSettle();
    expect(harness.submission, isNull);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('Linux ignores a late read after dismissal and reopening', (
    tester,
  ) async {
    final pending = Completer<String?>();
    var reads = 0;
    final harness = await pumpSheet(
      tester,
      locale: const Locale('es'),
      getPreferredExportDirectoryPath: () async =>
          ++reads == 1 ? pending.future : '/nueva carpeta',
    );
    expectDestination(tester, 'Elige o confirma una carpeta al guardar.');
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(harness.submission, isNull);
    await tap(tester, find.text('Open'));
    await tester.pumpAndSettle();
    pending.complete('/anterior');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expectDestination(tester, 'Se guarda en /nueva carpeta');
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('shows explicit save actions and wallpaper action', (
    tester,
  ) async {
    var reads = 0;
    await pumpSheet(
      tester,
      getPreferredExportDirectoryPath: () async {
        reads++;
        return null;
      },
    );
    expect(reads, 0);

    expect(find.text('Save'), findsOneWidget);
    expect(find.byKey(const ValueKey('exportShareButton')), findsOneWidget);
    expect(find.text('Copy link'), findsOneWidget);
    expect(find.text('Image settings'), findsOneWidget);
    expect(find.text('Include interactive link'), findsOneWidget);
    expect(find.text('Set as Wallpaper'), findsOneWidget);
    expectDestination(
      tester,
      'Saves to Pictures/FractalForge. No storage permission prompt.',
    );
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('simple phone sheet hugs actions above its safe area', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(411, 731));
    tester.view.padding = const FakeViewPadding(bottom: 24);
    tester.binding.handleMetricsChanged();
    addTearDown(() async {
      tester.view.padding = FakeViewPadding.zero;
      tester.binding.handleMetricsChanged();
      await tester.binding.setSurfaceSize(null);
    });
    await pumpSheet(tester);

    await tester.ensureVisible(
      find.byKey(const ValueKey('exportWallpaperButton')),
    );
    await tester.pumpAndSettle();
    final wallpaper = tester.getRect(
      find.byKey(const ValueKey('exportWallpaperButton')),
    );
    final screenBottom = tester.getRect(find.byType(Scaffold).first).bottom;

    expect(screenBottom - wallpaper.bottom, inInclusiveRange(24, 64));
  });

  testWidgets('quick presets show export specs before selection', (
    tester,
  ) async {
    await pumpSheet(tester);

    await tap(tester, find.text('Image settings'));
    expect(find.text('JPG • Instagram (1080×1080)'), findsOneWidget);
    expect(find.text('PNG • 4K (3840×2160)'), findsOneWidget);
    expect(find.text('JPG • Full HD (1920×1080)'), findsOneWidget);
    expect(find.text('PNG • Full HD (1920×1080)'), findsOneWidget);
  });

  testWidgets(
    'Image settings expands and collapses presets and manual controls in place',
    (tester) async {
      await pumpSheet(tester);
      for (final expanded in [false, true, false]) {
        expect(
          find.text('Quick Presets'),
          expanded ? findsOneWidget : findsNothing,
        );
        expect(
          find.byKey(const ValueKey('exportQuoteTextField')),
          expanded ? findsOneWidget : findsNothing,
        );
        await tap(tester, find.text('Image settings'));
      }
    },
  );

  testWidgets('phone Share uses primary for format and resolution', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await pumpSheet(
      tester,
      theme: AppTheme.dark,
      initialOptions: const ExportOptions(resolution: ExportResolution.hd),
    );
    await tap(tester, find.text('Image settings'));
    await tap(tester, find.text('JPG'));
    final format = tester.element(find.text('JPG'));
    final fill = AppColors.primary.withValues(alpha: 0.2);
    expect(format.findAncestorWidgetOfExactType<Material>()!.color, fill);
    expect(DefaultTextStyle.of(format).style.color, AppColors.primaryLight);
    final hd = tester.element(find.text('HD (1280×720)'));
    final chip = hd.findAncestorWidgetOfExactType<ChoiceChip>()!;
    expect(chip.selected, isTrue);
    expect(chip.selectedColor ?? ChipTheme.of(hd).selectedColor, fill);
    expect(DefaultTextStyle.of(hd).style.color, AppColors.primaryLight);
  });

  testWidgets('web optimized preset advertises its actual JPG output', (
    tester,
  ) async {
    await pumpSheet(tester, initialOptions: ExportPresets.webOptimized);

    expect(find.textContaining('JPG • '), findsOneWidget);
    expect(find.textContaining('85%'), findsOneWidget);
    expect(find.textContaining('WebP'), findsNothing);
    await tap(tester, find.text('Image settings'));
    final slider = find.byType(Slider);
    await tester.ensureVisible(slider);
    await tester.pumpAndSettle();
    final quality = tester.getSemantics(slider).getSemanticsData();
    expect(quality.label, 'Quality');
    expect(quality.value, '85%');
    expect(quality.increasedValue, '90%');
  });

  testWidgets(
    'resolution choices localize without changing selection or output',
    (tester) async {
      for (final locale in const [Locale('en'), Locale('es')]) {
        final spanish = locale.languageCode == 'es';
        final harness = await pumpSheet(
          tester,
          locale: locale,
          initialOptions: const ExportOptions(resolution: ExportResolution.hd),
        );
        await tap(
          tester,
          find.text(spanish ? 'Ajustes de imagen' : 'Image settings'),
        );
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.widgetWithText(ChoiceChip, 'HD (1280×720)'),
          100,
          scrollable: find.byType(Scrollable).first,
        );
        for (final label in [
          spanish ? 'Pantalla' : 'Screen',
          'HD (1280×720)',
          'Full HD (1920×1080)',
          '2K (2560×1440)',
          '4K (3840×2160)',
          'Instagram (1080×1080)',
          spanish
              ? 'Historia de Instagram (1080×1920)'
              : 'Instagram Story (1080×1920)',
          'Twitter (2400×1350)',
          spanish ? 'Personalizada' : 'Custom',
        ]) {
          expect(find.widgetWithText(ChoiceChip, label), findsOneWidget);
        }
        expect(
          tester
              .widget<ChoiceChip>(
                find.widgetWithText(ChoiceChip, 'HD (1280×720)'),
              )
              .selected,
          isTrue,
        );
        final target = find.widgetWithText(ChoiceChip, '4K (3840×2160)');
        await tester.scrollUntilVisible(
          target,
          100,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
        expect(tester.widget<ChoiceChip>(target).selected, isTrue);
        await tap(tester, find.byKey(const ValueKey('exportSaveButton')));
        await tester.pumpAndSettle();
        expect(harness.submission?.action, ExportAction.saveOnly);
        expect(harness.submission?.options.resolution, ExportResolution.uhd4k);
        expect(harness.submission?.options.resolution.dimensions, (3840, 2160));
      }
    },
  );

  testWidgets('manual format controls do not offer unsupported WebP', (
    tester,
  ) async {
    await pumpSheet(tester);
    await tap(tester, find.text('Image settings'));
    await tester.pumpAndSettle();
    expect(find.text('WebP'), findsNothing);
  });

  testWidgets('save action triggers saveOnly export action', (tester) async {
    final submission = await pumpSheetAndSubmit(
      tester,
      submitButton: find.byKey(const ValueKey('exportSaveButton')),
    );

    expect(submission?.action, ExportAction.saveOnly);
  });

  testWidgets('share action triggers saveAndShare export action', (
    tester,
  ) async {
    final submission = await pumpSheetAndSubmit(
      tester,
      submitButton: find.byKey(const ValueKey('exportShareButton')),
    );

    expect(submission?.action, ExportAction.saveAndShare);
  });

  testWidgets('wallpaper action triggers setWallpaper export action', (
    tester,
  ) async {
    final submission = await pumpSheetAndSubmit(
      tester,
      submitButton: find.byKey(const ValueKey('exportWallpaperButton')),
    );

    expect(submission?.action, ExportAction.setWallpaper);
  });

  testWidgets('export actions fit narrow screens', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpSheet(tester);

    expect(find.byKey(const ValueKey('exportSaveButton')), findsOneWidget);
    expect(find.byKey(const ValueKey('exportShareButton')), findsOneWidget);
    expect(find.byKey(const ValueKey('exportWallpaperButton')), findsOneWidget);
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('exportSaveButton'))).dy,
      lessThan(
        tester.getTopLeft(find.byKey(const ValueKey('exportShareButton'))).dy,
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Customize layout works on constrained screens', (tester) async {
    addTearDown(tester.view.reset);

    for (final layout in [
      (size: const Size(320, 568), textScale: 2.0),
      (size: const Size(640, 360), textScale: 1.0),
    ]) {
      tester.view.physicalSize = layout.size;
      tester.view.devicePixelRatio = 1;
      await pumpSheet(
        tester,
        initialOptions: const ExportOptions(
          resolution: ExportResolution.custom,
        ),
        textScale: layout.textScale,
      );

      await tester.scrollUntilVisible(
        find.text('Image settings'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tap(tester, find.text('Image settings'));
      await tester.pumpAndSettle();

      expect(find.text('Image settings'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Format'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Format'));
      await tester.pump();
      expect(
        find.text('Format').hitTestable(),
        findsOneWidget,
        reason:
            'Format must be operable at '
            '${layout.size} and ${layout.textScale}x text',
      );
      final formatControl = tester.widget<SegmentedButton<ExportFormat>>(
        find.byType(SegmentedButton<ExportFormat>),
      );
      expect(
        formatControl.direction,
        layout.size.width < 420 ? Axis.vertical : Axis.horizontal,
      );

      await tester.scrollUntilVisible(
        find.text('Width'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Width'));
      await tester.pump();

      final widthField = find.widgetWithText(TextField, '1920');
      final heightField = find.widgetWithText(TextField, '1080');
      if (layout.size.width < 420) {
        expect(
          tester.getTopLeft(heightField).dy,
          greaterThan(tester.getBottomLeft(widthField).dy),
        );
      } else {
        expect(
          tester.getTopLeft(heightField).dy,
          tester.getTopLeft(widthField).dy,
        );
      }

      expect(
        tester.takeException(),
        isNull,
        reason:
            'Customize must not overflow at '
            '${layout.size} and ${layout.textScale}x text',
      );

      await tap(tester, find.byTooltip('Close'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('desktop sheet is width constrained and hides wallpaper', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpSheet(tester);

    expect(tester.getSize(find.byType(ExportOptionsSheet)).width, 720);
    expect(find.byKey(const ValueKey('exportWallpaperButton')), findsNothing);
    expect(tester.takeException(), isNull);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Number Wall offers no caption in image settings', (tester) async {
    final harness = await pumpSheet(tester, fractalType: 'number_wall');
    await tap(tester, find.text('Image settings'));
    expect(find.text('Quick Presets'), findsOneWidget);
    expect(find.byKey(const ValueKey('exportQuoteTextField')), findsNothing);
    await tap(tester, find.byKey(const ValueKey('exportSaveButton')));
    expect(harness.submission!.options.quoteText, isNull);
  });

  testWidgets('image presets keep the committed caption and its size', (
    tester,
  ) async {
    final harness = await pumpSheet(
      tester,
      initialOptions: const ExportOptions(
        quoteText: 'Night sky',
        quoteSize: QuoteSize.large,
      ),
    );
    await tap(tester, find.text('Image settings'));
    await tap(tester, find.text('Web'));
    await tap(tester, find.byKey(const ValueKey('exportSaveButton')));
    expect(harness.submission?.options.format, ExportFormat.jpg);
    expect(harness.submission?.options.quoteText, 'Night sky');
    expect(harness.submission?.options.quoteSize, QuoteSize.large);
  });

  testWidgets('quote overlay text is included in submitted options', (
    tester,
  ) async {
    final harness = await pumpSheet(tester);

    await tap(tester, find.text('Image settings').last);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('exportQuoteTextField')),
      'Dream in gradients',
    );
    await tester.pump();
    await tap(tester, find.byKey(const ValueKey('exportSaveButton')));
    await tester.pumpAndSettle();

    expect(harness.submission?.options.quoteText, 'Dream in gradients');
  });

  testWidgets('custom resolution export includes default dimensions', (
    tester,
  ) async {
    final submission = await pumpSheetAndSubmit(
      tester,
      submitButton: find.byKey(const ValueKey('exportSaveButton')),
      initialOptions: const ExportOptions(resolution: ExportResolution.custom),
    );

    expect(submission, isNotNull);
    expect(submission!.options.resolution, ExportResolution.custom);
    expect(submission.options.customWidth, 1920);
    expect(submission.options.customHeight, 1080);
  });

  testWidgets('preset summary uses actual oriented target dimensions', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpSheet(
      tester,
      initialOptions: const ExportOptions(resolution: ExportResolution.fullHd),
    );

    expect(find.textContaining('1080×1920'), findsOneWidget);
    expect(find.text('1920×1080'), findsNothing);
  });

  for (final locale in const [Locale('en'), Locale('es')]) {
    testWidgets(
      'custom fields survive preset round-trip and invalid input ($locale)',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1200);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final harness = await pumpSheet(
          tester,
          locale: locale,
          initialOptions: const ExportOptions(
            resolution: ExportResolution.custom,
            customWidth: 333,
            customHeight: 444,
          ),
        );

        await tap(
          tester,
          find.text(
            locale.languageCode == 'es'
                ? 'Ajustes de imagen'
                : 'Image settings',
          ),
        );
        await tap(tester, find.text('Web'));
        await tap(
          tester,
          find.text(locale.languageCode == 'es' ? 'Personalizada' : 'Custom'),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(TextField, '333'), findsOneWidget);
        expect(find.widgetWithText(TextField, '444'), findsOneWidget);

        // Reject invalid text rather than silently submitting stale dimensions.
        await tester.enterText(find.widgetWithText(TextField, '333'), '0');
        await tester.enterText(
          find.widgetWithText(TextField, '444'),
          'invalid',
        );
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<FilledButton>(
                find.byKey(const ValueKey('exportSaveButton')),
              )
              .onPressed,
          isNull,
        );
        expect(
          tester
              .widget<OutlinedButton>(
                find.byKey(const ValueKey('exportShareButton')),
              )
              .onPressed,
          isNull,
        );
        expect(harness.submission, isNull);
        await tester.enterText(find.widgetWithText(TextField, '0'), '333');
        await tester.enterText(
          find.widgetWithText(TextField, 'invalid'),
          '444',
        );
        await tester.pumpAndSettle();
        await tap(tester, find.byKey(const ValueKey('exportSaveButton')));
        await tester.pumpAndSettle();

        expect(harness.submission, isNotNull);
        expect(harness.submission!.options.resolution, ExportResolution.custom);
        expect(harness.submission!.options.customWidth, 333);
        expect(harness.submission!.options.customHeight, 444);
      },
    );
  }

  testWidgets('sheet helper returns null when dismissed', (tester) async {
    ExportSheetSubmission? submission;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () async {
                  submission = await ExportOptionsSheet.show(
                    context,
                    initialOptions: const ExportOptions(),
                    fractalType: 'mandelbrot',
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tap(tester, find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(submission, isNull);
  });
}
