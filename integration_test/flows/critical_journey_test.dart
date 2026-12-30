import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/wallpaper/wallpaper_options_sheet.dart';
import 'package:flutter_fractals/main.dart';

import '../helpers/ui_test_helpers.dart';

/// Critical User Journey integration test.
///
/// The device gate repeats this flow with Wi-Fi and data off. For no-GMS
/// evidence, separately qualify the image and observe for system prompts as
/// described in docs/engineering/testing/waydroid-headless.md. The Gradle
/// checkIndependentRuntime task checks release dependencies, not the device.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Critical User Journey', () {
    late PresetStore presetStore;
    late HistoryStore historyStore;
    late AccessibilityService accessibilityService;
    late RendererSettingsService rendererSettingsService;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final results = await Future.wait([
        PresetStore.create(),
        HistoryStore.create(),
        AccessibilityService.create(),
        RendererSettingsService.create(),
        PaletteService.create(),
      ]);
      presetStore = results[0] as PresetStore;
      historyStore = results[1] as HistoryStore;
      accessibilityService = results[2] as AccessibilityService;
      rendererSettingsService = results[3] as RendererSettingsService;
    });

    /// Pumps the full app and waits for initial frames to render.
    ///
    /// Uses bounded pumps instead of pumpAndSettle because shader/animation
    /// frames may never fully settle.
    Future<void> pumpApp(WidgetTester tester) async {
      await tester.pumpWidget(FlutterFractalsApp(
        presetStore: presetStore,
        historyStore: historyStore,
        accessibilityService: accessibilityService,
        rendererSettingsService: rendererSettingsService,
        locale: const Locale('en'),
      ));
      await pumpForAppBoot(tester);
    }

    testWidgets(
      'launch -> catalog -> tap Mandelbrot -> pan -> export controls -> back',
      (WidgetTester tester) async {
        // ------------------------------------------------------------------
        // Step 1: App launches and catalog screen appears
        // ------------------------------------------------------------------
        await pumpApp(tester);

        // The catalog may sort/group entries dynamically, so assert the
        // screen surface first, then narrow to Mandelbrot via search.
        expect(
          catalogModuleCards(),
          findsWidgets,
          reason: 'Catalog screen must show fractal entries after launch',
        );

        // ------------------------------------------------------------------
        // Step 2: Verify catalog has fractal entries
        // ------------------------------------------------------------------
        expect(
          catalogModuleCards().evaluate().length,
          greaterThanOrEqualTo(4),
          reason: 'Catalog should show at least 4 fractal entries',
        );

        await enterCatalogSearch(
          tester,
          'Mandelbrot',
          settle: const Duration(milliseconds: 600),
        );

        final mandelbrotCard = catalogModuleCard('core.mandelbrot');
        // Search keeps catalog order, so with ~1.6k modules the core entry can
        // sit below the fold of the lazy grid; scroll it into existence first.
        await tester.scrollUntilVisible(
          mandelbrotCard,
          400,
          scrollable: find.byType(Scrollable).first,
          maxScrolls: 80,
        );
        expect(
          mandelbrotCard,
          findsOneWidget,
          reason: 'Mandelbrot fractal card must appear after filtering',
        );

        // ------------------------------------------------------------------
        // Step 3: Tap on Mandelbrot card to open viewer
        // ------------------------------------------------------------------
        // scrollUntilVisible can leave the card only partially on screen,
        // which makes tap() miss its center; bring it fully into view first.
        await tester.ensureVisible(mandelbrotCard);
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(mandelbrotCard);
        drainKnownShaderExceptions(tester);

        // ------------------------------------------------------------------
        // Step 4: Verify viewer screen loaded
        // ------------------------------------------------------------------
        // Software-GL emulators compile shaders slowly, so poll for the
        // toolbar and (when rendering) the first frame with bounded pumps.
        final viewerFabColumn = find.byKey(const ValueKey('viewerFabColumn'));
        var viewerLoaded = false;
        LogEntry? firstFrame;
        for (var i = 0; i < 60; i++) {
          await tester.pump(const Duration(milliseconds: 500));
          drainKnownShaderExceptions(tester);
          if (viewerFabColumn.evaluate().isEmpty) continue;
          viewerLoaded = true;
          if (RuntimeModeService.useRendererPlaceholderSurface) break;

          for (final entry in AppLogger.instance.entries.reversed) {
            if (entry.category == 'perf' &&
                entry.message == 'gpu_first_frame' &&
                entry.data?['module'] == 'mandelbrot') {
              firstFrame = entry;
              break;
            }
          }
          if (firstFrame != null) break;
        }
        expect(
          viewerLoaded,
          isTrue,
          reason: 'Viewer must show its toolbar within 30s',
        );
        if (!RuntimeModeService.useRendererPlaceholderSurface) {
          expect(firstFrame, isNotNull,
              reason: 'Mandelbrot GPU first frame was not logged within 30s');
          expect(firstFrame!.data?['backend'], 'gpu');
        }

        // ------------------------------------------------------------------
        // Step 5: Verify viewer controls are present
        // ------------------------------------------------------------------
        // Primary Controls button
        expect(
          find.byKey(const Key('viewerControlsButton')),
          findsOneWidget,
          reason: 'Viewer Controls button must be present',
        );

        // Share opens on tap and saves on hold.
        expect(
          find.byKey(const Key('viewerSaveShareButton')),
          findsOneWidget,
          reason: 'Viewer Share button must be present',
        );

        // Random fractal remains a primary toolbar action.
        final randomFractal =
            find.byKey(const ValueKey('viewerRandomFractalFab'));
        expect(
          randomFractal,
          findsOneWidget,
          reason: 'Viewer random fractal FAB must be present',
        );

        expect(
            find.byKey(const ValueKey('viewerPaletteButton')), findsOneWidget);

        // ------------------------------------------------------------------
        // The catalog hold opens a local panel. System Back closes only that
        // panel; the same viewer must still accept Share and the final Back.
        final catalog = find.byKey(const Key('viewerBackToCatalogButton'));
        for (final id in [
          'viewerControlsButton',
          'viewerSaveShareButton',
          'viewerBackToCatalogButton',
          'viewerEditParametersAction',
        ]) {
          expect(
            find.descendant(
              of: find.byKey(Key(id)),
              matching: find.byKey(const Key('viewerHoldMark')),
            ),
            id == 'viewerEditParametersAction' ? findsNothing : findsOneWidget,
            reason: 'Only Edit, Share and catalog offer a hold here: $id',
          );
        }
        final viewer = tester.element(viewerFabColumn);
        await tester.longPress(catalog);
        await pumpForUiTransition(tester);
        expect(find.text('Favorites'), findsOneWidget);
        expect(catalog.hitTestable(), findsOneWidget);
        await tester.binding.handlePopRoute();
        await pumpForUiTransition(tester);
        expect(find.byKey(const Key('viewerPanel')), findsNothing);
        expect(tester.element(viewerFabColumn), same(viewer));

        // Step 6: Edit the view, then tap Share for image output and Copy link.
        final renderer = find.byType(FractalRenderer);
        final controller = tester.element(renderer).read<FractalController>();
        final initialPan = controller.view.pan;
        await tester.drag(renderer, const Offset(48, 24));
        await pumpForUiTransition(tester);
        expect(
          controller.view.pan,
          isNot(initialPan),
          reason: 'Dragging Mandelbrot must edit the view before export',
        );

        await openSaveShareTools(tester);
        final panel = find.byKey(const Key('viewerPanel'));
        final trigger = find.byKey(const Key('viewerSaveShareButton'));
        expect(tester.getTopLeft(panel).dy, greaterThan(tester.getBottomRight(trigger).dy));
        expect(find.byType(BottomSheet), findsNothing);
        expect(
          find.byType(ExportOptionsSheet),
          findsOneWidget,
          reason: 'Image options must appear after tapping Share',
        );

        expect(find.byKey(const Key('viewerShareLinkAction')), findsOneWidget);
        // Verify the Save and Share action buttons are present inside the panel.
        expect(
          find.byKey(const Key('exportSaveButton')),
          findsOneWidget,
          reason: 'Export save button must be present in Share panel',
        );
        expect(
          find.byKey(const Key('exportShareButton')),
          findsOneWidget,
          reason: 'Export share button must be present in Share panel',
        );

        // On mobile the existing wallpaper sheet replaces Share. Back must
        // return to the viewer without applying a wallpaper or saving a copy.
        final wallpaper = find.byKey(const Key('exportWallpaperButton'));
        if (wallpaper.evaluate().isNotEmpty) {
          await tester.ensureVisible(wallpaper);
          await pumpForUiTransition(tester);
          await tester.tap(wallpaper);
          await pumpForUiTransition(tester);
          expect(find.byType(WallpaperOptionsSheet), findsOneWidget);
          expect(find.byType(ExportOptionsSheet), findsNothing);
        }
        await tester.binding.handlePopRoute();
        await pumpForUiTransition(tester);
        expect(find.byType(WallpaperOptionsSheet), findsNothing);
        expect(find.byType(ExportOptionsSheet), findsNothing);

        // ------------------------------------------------------------------
        // Step 7: Go back to catalog
        // ------------------------------------------------------------------
        // With no panel open the same platform back request leaves the viewer.
        await tester.binding.handlePopRoute();
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        // Confirm we are back on the catalog screen.
        expect(
          catalogModuleCards(),
          findsWidgets,
          reason: 'Must return to the catalog module list after pressing back',
        );
      },
    );
  });
}
