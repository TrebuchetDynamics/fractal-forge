import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_view_controls.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_favorites_store.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/fractal_math_summary.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_module_bar.dart';

const _requiredTools = [
  Key('viewerFullscreenButton'),
  Key('viewerKaleidoscopeFab'),
  Key('viewerFourierFab'),
  Key('viewerTextOverlayFab'),
];

void main() {
  late ModuleRegistry registry;
  late FractalController controller;
  late PresetStore presets;
  late RendererSettingsService settings;
  late HistoryProvider history;
  late AccessibilityService accessibility;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    registry = ModuleRegistry();
    controller = FractalController(registry);
    presets = await PresetStore.create();
    final prefs = await SharedPreferences.getInstance();
    settings = RendererSettingsService(prefs);
    history = HistoryProvider(store: await HistoryStore.create());
    addTearDown(history.cancelPendingRecord);
    accessibility = AccessibilityService(prefs);
  });
  tearDown(() {
    controller.dispose();
    settings.dispose();
    history.dispose();
    accessibility.dispose();
  });

  Future<FractalViewControls> open(
    WidgetTester tester, {
    Size size = const Size(320, 200),
    double scale = 1,
    bool toolbarOnly = false,
    bool favorites = false,
    bool large = false,
    Locale locale = const Locale('en'),
    EdgeInsets gestures = EdgeInsets.zero,
    EdgeInsets padding = const EdgeInsets.only(top: 24, bottom: 48),
    EdgeInsets viewPadding = const EdgeInsets.only(top: 24, bottom: 48),
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await accessibility.setLargeTargets(large);
    await tester.pumpWidget(MultiProvider(
      providers: [
        Provider.value(value: registry),
        if (favorites)
          ChangeNotifierProvider(create: (_) => CatalogFavoritesStore()),
        ChangeNotifierProvider.value(value: controller),
        Provider.value(value: presets),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: history),
        ChangeNotifierProvider.value(value: accessibility),
      ],
      child: MaterialApp(
        theme: AppTheme.dark,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(scale),
            padding: padding,
            viewPadding: viewPadding,
            systemGestureInsets: gestures,
          ),
          child: child!,
        ),
        home: const Scaffold(body: Text('Catalog route')),
      ),
    ));
    tester.state<NavigatorState>(find.byType(Navigator)).push(
          MaterialPageRoute<void>(
              builder: (_) => const FractalViewerScreen(
                    restoreViewerSession: false,
                  )),
        );
    await tester.pumpAndSettle();
    if (toolbarOnly) {
      return tester
          .widget<FractalViewControls>(find.byType(FractalViewControls));
    }
    final controls = find.byKey(const ValueKey('viewerControlsButton'));
    await tester.ensureVisible(controls);
    await tester.pumpAndSettle();
    expect(controls.hitTestable(), findsOneWidget);
    expect(tester.getRect(controls).top, greaterThanOrEqualTo(24));
    expect(
        tester.getRect(controls).bottom, lessThanOrEqualTo(size.height - 48));
    final toolbar =
        tester.widget<FractalViewControls>(find.byType(FractalViewControls));
    await tester.longPress(controls);
    await tester.pumpAndSettle();
    return toolbar;
  }

  const headerButtons = [
    'viewerBackToCatalogButton',
    'viewerFavoriteButton',
    'viewerEditParametersAction',
    'viewerSaveShareButton',
  ];
  final linux = TargetPlatformVariant.only(TargetPlatform.linux);

  testWidgets('header keeps Mandelbrot on one line with desktop Report', (
    tester,
  ) async {
    // Below 1x there is no zoom readout to force the actions onto a new row.
    controller.updateZoom(0.5);
    await open(
      tester,
      size: const Size(390, 844),
      toolbarOnly: true,
      favorites: true,
    );
    expect(find.byKey(const Key('viewerReportFractalFab')), findsOneWidget);
    expect(find.byKey(const Key('viewerZoomScale')), findsNothing);
    final title = tester.renderObject<RenderParagraph>(
      find.byKey(const Key('viewerTitleChipText')),
    );
    expect(title.text.toPlainText(), 'Mandelbrot');
    final painter = TextPainter(
      text: title.text,
      textDirection: title.textDirection,
      textScaler: title.textScaler,
    )..layout(maxWidth: title.size.width);
    addTearDown(painter.dispose);
    expect(painter.computeLineMetrics(), hasLength(1));
    expect(title.didExceedMaxLines, isFalse);
  }, variant: linux);

  for (final large in [false, true]) {
    testWidgets(
      'header circles match the toolbar large=$large',
      (tester) async {
        // On Android, Report is only available in debug mode, on the toolbar.
        final android = defaultTargetPlatform == TargetPlatform.android;
        await settings.setDebugModeEnabled(android);
        await open(
          tester,
          size: const Size(390, 844),
          toolbarOnly: true,
          favorites: true,
          large: large,
        );
        BoxDecoration? menu;
        for (final key in [
          ...headerButtons,
          android ? 'viewerDebugReportButton' : 'viewerReportFractalFab',
        ]) {
          final button = find.byKey(Key(key));
          expect(button.hitTestable(), findsOneWidget);
          expect(
            tester.getSize(button),
            Size.square(large ? 56 : 48),
            reason: key,
          );
          final circle = find.descendant(
            of: button,
            matching: find.byWidgetPredicate(
              (widget) => switch (widget) {
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: != null,
                  ),
                ) =>
                  true,
                _ => false,
              },
            ),
          );
          expect(circle, findsOneWidget, reason: key);
          expect(
            tester.getSize(circle),
            Size.square(large ? 44 : 36),
            reason: key,
          );
          final paint =
              tester.widget<DecoratedBox>(circle).decoration as BoxDecoration;
          // Share keeps its own accent; the other four use the menu surface.
          if (key != 'viewerSaveShareButton') {
            menu ??= paint;
            expect(paint.color, menu.color, reason: key);
            expect(paint.border, menu.border, reason: key);
          }
        }
      },
      variant: const TargetPlatformVariant({
        TargetPlatform.android,
        TargetPlatform.linux,
      }),
    );
  }

  for (final (size, scale, locale) in const [
    (Size(320, 640), 1.0, 'en'),
    (Size(360, 800), 1.0, 'en'),
    (Size(390, 844), 1.0, 'en'),
    (Size(390, 844), 2.0, 'en'),
    (Size(844, 390), 1.0, 'en'),
    (Size(1280, 800), 1.0, 'en'),
    (Size(360, 800), 1.0, 'de'),
    (Size(390, 844), 1.0, 'ja'),
  ]) {
    testWidgets('header rows and zoom at $size ${scale}x $locale', (
      tester,
    ) async {
      if (locale != 'en') {
        controller.selectModule(
          registry.byId('sierpinski_curve_julia'),
          animate: false,
        );
      }
      controller.updateZoom(10);
      await open(
        tester,
        size: size,
        scale: scale,
        locale: Locale(locale),
        toolbarOnly: true,
        favorites: true,
      );
      final rects = {
        for (final key in [
          ...headerButtons,
          'viewerReportFractalFab',
          'viewerTitleChip',
          'viewerZoomScale',
        ])
          key: tester.getRect(find.byKey(Key(key))),
      };
      for (final entry in rects.entries) {
        final rect = entry.value;
        expect(rect.intersect(Offset.zero & size), rect, reason: entry.key);
        for (final other in rects.entries) {
          if (other.key == entry.key) break;
          expect(
            rect.overlaps(other.value),
            isFalse,
            reason: '${entry.key} vs ${other.key}',
          );
        }
      }
      final controls = rects['viewerEditParametersAction']!;
      expect(
        rects['viewerZoomScale']!.center.dy,
        closeTo(controls.center.dy, 1),
      );
      expect(rects['viewerFavoriteButton']!.top, controls.top);
      expect(rects['viewerReportFractalFab']!.top, controls.top);
      expect(
        controls.top == rects['viewerSaveShareButton']!.top,
        size.width >= 844,
      );
      expect(tester.takeException(), isNull);
    }, variant: linux);
  }

  for (final (size, large) in moduleBarSizes) {
    testWidgets('Langton Ant bar clears header $size large=$large', (
      tester,
    ) async {
      controller.selectModule(registry.byId('langton_ant'), animate: false);
      await open(
        tester,
        size: size,
        large: large,
        toolbarOnly: true,
        favorites: true,
      );
      final step = find.textContaining('Current step:');
      // The ant prepares its frame in a real isolate.
      for (var i = 0; i < 300 && step.evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump();
      }
      final bar = find
          .ancestor(of: step, matching: find.byType(Material))
          .first;
      expectBarBelowHeader(tester, bar, size);
      expect(
        find.descendant(of: bar, matching: find.text('Play')).hitTestable(),
        findsOneWidget,
      );
    });
  }

  testWidgets('Feedback Loop bar clears header in debug mode', (tester) async {
    const size = Size(360, 800);
    await settings.setDebugModeEnabled(true);
    controller.selectModule(registry.byId('feedback_loop'), animate: false);
    await open(tester, size: size, toolbarOnly: true, favorites: true);
    final bar = find
        .ancestor(of: find.text('Reset feedback'), matching: find.byType(Wrap))
        .first;
    expectBarBelowHeader(
      tester,
      find.ancestor(of: bar, matching: find.byType(Material)).first,
      size,
      feedback: true,
    );
  });

  testWidgets('stacked landscape header leaves zoom beside the rail', (
    tester,
  ) async {
    await accessibility.setZoomButtons(true);
    await open(
      tester,
      size: const Size(320, 240),
      padding: EdgeInsets.zero,
      viewPadding: EdgeInsets.zero,
      scale: 2,
      favorites: true,
      large: true,
      toolbarOnly: true,
    );

    await settings.setBackendMode(RendererBackendMode.cpuOnly);
    await tester.pump();
    final rail = tester.getRect(find.byKey(const Key('viewerFabColumn')));
    final zoomIn = find.byKey(const Key('viewerZoomInButton'));
    final zoomOut = find.byKey(const Key('viewerZoomOutButton'));
    expect(zoomIn.hitTestable(), findsOneWidget);
    expect(zoomOut.hitTestable(), findsOneWidget);
    expect(tester.getRect(zoomIn).left, greaterThanOrEqualTo(rail.right));
    final zoom = controller.view.zoom;
    await tester.tap(zoomOut);
    await tester.pump();
    expect(controller.view.zoom, closeTo(zoom / 1.2, 1e-9));

    final retry = find.text('Try GPU');
    await tester.ensureVisible(retry);
    await tester.pump();
    expect(retry.hitTestable(), findsOneWidget);
    expect(zoomOut.hitTestable(), findsOneWidget);
  });

  for (final size in const [Size(375, 667), Size(320, 568), Size(667, 320)]) {
    for (final zoom in [false, true]) {
      for (final large in [false, true]) {
        testWidgets('Debug first paint $size zoom=$zoom large=$large',
            (tester) async {
          await settings.setDebugModeEnabled(true);
          await settings
              .setViewerToolOrder(settings.viewerToolOrder.reversed.toList());
          await settings.setViewerToolVisible(ViewerTool.palette, false);
          await accessibility.setZoomButtons(zoom);
          await open(tester,
              size: size,
              large: large,
              scale: large ? 2 : 1,
              gestures: const EdgeInsets.only(left: 16, right: 20),
              toolbarOnly: true);
          final report = find.byKey(const ValueKey('viewerDebugReportButton'));
          final tools = find.byKey(
            const ValueKey('viewerEditParametersAction'),
          );
          final safe = Rect.fromLTRB(16, 24, size.width - 20, size.height - 48);
          final target = large ? 56.0 : 48.0;
          final toolbar = tester.getRect(find.byKey(const Key('viewerFabColumn')));
          if (size.width > size.height) {
            expect(toolbar.width, target);
            expect(toolbar.left, safe.left + 8);
          } else {
            expect(toolbar.height, target);
            expect(toolbar.bottom, safe.bottom - 8 - (zoom ? target + 8 : 0));
          }
          if (zoom) {
            final zoomIn = tester.getRect(find.byKey(const Key('viewerZoomInButton')));
            expect(zoomIn.bottom, safe.bottom - 8);
            expect(zoomIn.overlaps(toolbar), isFalse);
          }
          for (final action in [report, tools]) {
            expect(action, findsOneWidget);
            expect(action.hitTestable(), findsOneWidget);
            final rect = tester.getRect(action);
            expect(safe.intersect(rect), rect);
            expect(rect.shortestSide, greaterThanOrEqualTo(target));
          }
          final shortcut = tester.getRect(report);
          expect(shortcut.overlaps(tester.getRect(tools)), isFalse);
          expect(find.bySemanticsLabel('Report fractal'), findsOneWidget);
          expect(find.bySemanticsLabel('Controls'), findsOneWidget);
          final strip =
              tester.getRect(find.byKey(const ValueKey('viewerToolbarScroll')));
          expect(strip.shortestSide, greaterThanOrEqualTo(target));
          expect(strip.overlaps(shortcut), isFalse);
          expect(strip.overlaps(tester.getRect(tools)), isFalse);
          if (size.width > size.height && large) {
            expect(shortcut.bottom, lessThanOrEqualTo(strip.top));
            for (final key in [
              'viewerZoomScale',
              'viewerTitleChip',
              'viewerBackToCatalogButton'
            ]) {
              expect(shortcut.overlaps(tester.getRect(find.byKey(Key(key)))),
                  isFalse);
            }
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  testWidgets(
      'zoom comparison leaves Report and header Controls visible before scrolling',
      (tester) async {
    await settings.setDebugModeEnabled(true);
    await accessibility.setZoomButtons(true);
    await accessibility.setZoomSizeComparison(true);
    controller.updateZoom(10);
    await open(tester,
        size: const Size(320, 568), large: true, scale: 2, toolbarOnly: true);
    final readout = tester.getRect(find.byKey(const Key('viewerZoomScale')));
    for (final key in [
      'viewerDebugReportButton',
      'viewerEditParametersAction',
    ]) {
      final action = find.byKey(Key(key));
      final rect = tester.getRect(action);
      expect(rect.overlaps(readout), isFalse);
      if (key == 'viewerDebugReportButton')
        expect(rect.top, greaterThanOrEqualTo(readout.bottom));
      expect(rect.bottom, lessThanOrEqualTo(568 - 48), reason: key);
      expect(action.hitTestable(), findsOneWidget);
    }
  });

  testWidgets('header fallback keeps Measure and zoom beside Report',
      (tester) async {
    await settings.setDebugModeEnabled(true);
    controller.selectModule(registry.byId('koch_snowflake'), animate: false);
    controller.updateZoom(10);
    await open(tester,
        size: const Size(667, 320), large: true, scale: 2, toolbarOnly: true);
    final report = find.byKey(const ValueKey('viewerDebugReportButton'));
    final measure = find.byKey(const Key('viewerMeasureButton'));
    expect(report.hitTestable(), findsOneWidget);
    expect(measure.hitTestable(), findsOneWidget);
    expect(tester.getRect(measure).overlaps(tester.getRect(report)), isFalse);
    expect(find.byKey(const Key('viewerZoomScale')), findsOneWidget);
    expect(
        find.byKey(const ValueKey('viewerEditParametersAction')).hitTestable(),
        findsOneWidget);
    await tester.tap(report);
    tester.view.physicalSize = const Size(1024, 1200);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsOneWidget);
  });

  testWidgets('narrow safe width keeps Report clear of Back, title and zoom',
      (tester) async {
    await settings.setDebugModeEnabled(true);
    await open(tester,
        size: const Size(320, 568),
        large: true,
        scale: 2,
        gestures: const EdgeInsets.symmetric(horizontal: 72),
        toolbarOnly: true);
    final report = find.byKey(const ValueKey('viewerDebugReportButton'));
    expect(report.hitTestable(), findsOneWidget);
    final bounds = tester.getRect(report);
    expect(bounds.left, greaterThanOrEqualTo(72));
    expect(bounds.right, lessThanOrEqualTo(248));
    for (final key in [
      'viewerZoomScale',
      'viewerTitleChip',
      'viewerBackToCatalogButton',
      'viewerEditParametersAction',
    ]) {
      expect(bounds.overlaps(tester.getRect(find.byKey(Key(key)))), isFalse);
    }
    expect(tester.takeException(), isNull);
  });

  for (final size in [const Size(360, 780), const Size(1200, 800)]) {
    for (final locale in const [Locale('en'), Locale('es')]) {
      testWidgets('Edit hold preserves parameters and stays open $size $locale',
          (tester) async {
        final before = Map<String, dynamic>.of(controller.params);
        final controls = await open(tester, size: size, locale: locale);
        expect(controller.params, before);
        expect(find.byType(BottomSheet), findsNothing);
        expect(find.byType(FractalControlsHud), findsOneWidget);
        expect(find.byKey(const Key('viewerControlsButton')).hitTestable(),
            findsOneWidget);
        // Repeat the public command to
        // prove opening does not toggle the already-visible HUD closed.
        controls.commands.presentation.openControls();
        controls.commands.presentation.openControls();
        await tester.pumpAndSettle();
        expect(find.byType(FractalControlsHud), findsOneWidget);
        expect(controller.params, before);
        expect(find.byType(BottomSheet), findsNothing);
        expect(tester.takeException(), isNull);
      });
    }
  }

  Future<void> reveal(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    expect(target.hitTestable(), findsOneWidget);
  }

  for (final (width, large) in [
    (320.0, false),
    (320.0, true),
    (1024.0, false),
  ]) {
    testWidgets(
      'catalog hold replaces short Controls once at $width large=$large',
      (tester) async {
        await open(
          tester,
          size: Size(width, 180),
          large: large,
          toolbarOnly: true,
          padding: EdgeInsets.zero,
          viewPadding: EdgeInsets.zero,
        );
        if (large) {
          await tester.tap(find.byKey(const Key('viewerEditParametersAction')));
        } else {
          final edit = find.byKey(const Key('viewerControlsButton'));
          await reveal(tester, edit);
          await tester.longPress(edit);
        }
        await tester.pumpAndSettle();
        expect(find.byType(FractalControlsHud), findsOneWidget);
        final back = find.byKey(const Key('viewerBackToCatalogButton'));
        expect(back, findsOneWidget);
        await tester.longPress(back);
        await tester.pumpAndSettle();
        expect(find.byType(FractalControlsHud), findsNothing);
        expect(find.text('Favorites'), findsOneWidget);
        final panel = find.byKey(const Key('viewerPanel'));
        for (final action in [
          back,
          find.byKey(const Key('viewerSaveShareButton')),
          find.byKey(const Key('viewerTitleChip')),
          find.byKey(const Key('viewerEditParametersAction')),
        ]) {
          expect(
            tester.getRect(action).bottom,
            lessThanOrEqualTo(tester.getRect(panel).top),
            reason: '$action',
          );
        }
        await tester.ensureVisible(find.text('Favorites'));
        await tester.pumpAndSettle();
        expect(find.text('Favorites').hitTestable(), findsOneWidget);
        await tester.tap(find.text('Favorites'));
        await tester.pumpAndSettle();
        expect(find.text('No favorites yet'), findsOneWidget);
        expect(back.hitTestable(), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(back.hitTestable(), findsOneWidget);
        expect(find.text('Favorites'), findsNothing);
      },
    );
  }

  testWidgets('History clears the extra row for desktop Report', (
    tester,
  ) async {
    await open(tester, size: const Size(320, 640), toolbarOnly: true);
    final back = find.byKey(const Key('viewerBackToCatalogButton'));
    await tester.longPress(back);
    await tester.pumpAndSettle();
    final panel = tester.getRect(find.byKey(const Key('viewerPanel')));
    for (final action in [
      back,
      find.byKey(const Key('viewerEditParametersAction')),
      find.byTooltip('Report fractal'),
      find.byKey(const Key('viewerSaveShareButton')),
    ]) {
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getRect(action).bottom, lessThanOrEqualTo(panel.top));
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('History fits a long current indicator at large text', (
    tester,
  ) async {
    await open(
      tester,
      size: const Size(320, 640),
      toolbarOnly: true,
      large: true,
      scale: 2,
      locale: const Locale('tr'),
    );
    await tester.longPress(find.byKey(const Key('viewerBackToCatalogButton')));
    await tester.pumpAndSettle();
    expect(find.text('BURADASINIZ'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('two long RTL titles keep their full names and clear actions', (
    tester,
  ) async {
    const locale = Locale('ar');
    final l10n = await AppLocalizations.delegate.load(locale);
    final modules = registry.modules.toList()
      ..sort(
        (a, b) =>
            b.displayName(l10n).length.compareTo(a.displayName(l10n).length),
      );
    await open(
      tester,
      size: const Size(320, 640),
      toolbarOnly: true,
      locale: locale,
      large: true,
      scale: 2,
    );
    for (final module in modules.take(2)) {
      controller.selectModule(module, animate: false);
      await tester.pumpAndSettle();
      final title = find.byKey(const Key('viewerTitleChip'));
      expect(
        find.bySemanticsLabel(
          l10n.viewerShowFormulaAndLimits(module.displayName(l10n)),
        ),
        findsOneWidget,
      );
      final back = find.byKey(const Key('viewerBackToCatalogButton'));
      expect(tester.getSize(back), const Size.square(56));
      final share = find.byKey(const Key('viewerSaveShareButton'));
      final controls = tester.getRect(
        find.byKey(const Key('viewerEditParametersAction')),
      );
      final trailing = controls.top == tester.getRect(share).top
          ? controls.right
          : tester.getRect(share).right + 8;
      final center = (trailing + tester.getRect(back).left - 12) / 2;
      expect(tester.getCenter(title).dx, closeTo(center, 0.5));
      expect(tester.getRect(title).overlaps(tester.getRect(back)), isFalse);
      for (final control
          in find.byType(FloatingActionButtonWidget).evaluate()) {
        expect(
          tester
              .getRect(title)
              .overlaps(tester.getRect(find.byWidget(control.widget))),
          isFalse,
        );
      }
      await tester.longPress(back);
      await tester.pumpAndSettle();
      expect(find.text(l10n.historyTabFavorites), findsOneWidget);
      await tester.tap(find.byKey(const Key('viewerPanelClose')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('small phone keeps Mix, categories and catalog reachable',
      (tester) async {
    await open(tester, size: const Size(320, 480), toolbarOnly: true);
    final mix = find.byKey(const Key('viewerRandomFractalFab'));
    final back = find.byKey(const Key('viewerBackToCatalogButton'));
    final panel = find.byKey(const Key('viewerPanel'));
    await reveal(tester, mix);
    await tester.longPress(mix);
    await tester.pumpAndSettle();
    for (final categories in [false, true]) {
      if (categories) {
        final option = find.byKey(const Key('randomOption_categories'));
        await reveal(tester, option);
        await tester.tap(option);
        await tester.pumpAndSettle();
        expect(find.text('Random categories'), findsOneWidget);
      }
      expect(tester.getRect(panel).bottom, lessThan(tester.getRect(mix).top));
      expect(mix.hitTestable(), findsOneWidget);
      await tester.tap(find.byTooltip('Expand'));
      await tester.pumpAndSettle();
      expect(back.hitTestable(), findsOneWidget);
      expect(mix.hitTestable(), findsOneWidget);
    }
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.text('Catalog route'), findsOneWidget);
  });

  for (final size in const [Size(320, 480), Size(400, 320)]) {
    testWidgets('header Edit clears the toolbar and zoom row at $size',
        (tester) async {
      await accessibility.setZoomButtons(true);
      await open(tester, size: size, toolbarOnly: true);
      final header = find.byKey(const Key('viewerEditParametersAction'));
      await tester.tap(header);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Show all controls'));
      await tester.pumpAndSettle();
      final panel = tester.getRect(find.byKey(const Key('viewerPanel')));
      final toolbar = tester.getRect(find.byKey(const Key('viewerFabColumn')));
      expect(panel.overlaps(toolbar), isFalse);
      expect(header.hitTestable(), findsOneWidget);
      if (size.height > size.width) {
        expect(find.byKey(const Key('viewerZoomInButton')).hitTestable(),
            findsOneWidget);
      }
    });
  }

  testWidgets('large text Edit drag releases cleanly after rotation',
      (tester) async {
    await open(tester, size: const Size(375, 667), scale: 2, large: true);
    final choice = find.widgetWithText(TextButton, 'Iterations');
    await tester.ensureVisible(choice);
    await tester.tap(choice);
    await tester.pumpAndSettle();
    final slider = find.byType(Slider);
    final track = tester.getRect(slider);
    final drag = await tester.startGesture(track.center);
    await drag.moveBy(const Offset(35, 0));
    await tester.pumpAndSettle();
    expect(tester.getRect(slider), track);
    final close = find.byKey(const Key('viewerPanelClose'));
    expect(close.hitTestable(), findsNothing);
    final last = controller.params['iterations'];
    tester.view.physicalSize = const Size(667, 375);
    await tester.pumpAndSettle();
    await drag.cancel();
    await tester.pumpAndSettle();
    expect(controller.params['iterations'], last);
    await reveal(tester, close);
    await tester.tap(close);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('viewerPanel')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Mandelbrot slider label and value fit at 390px and 2x text', (
    tester,
  ) async {
    await open(tester, size: const Size(390, 844), scale: 2);
    final hud = find.byType(FractalControlsHud);
    final l10n = AppLocalizations.of(tester.element(hud))!;
    await tester.tap(find.byTooltip(l10n.viewerAllControls));
    await tester.pumpAndSettle();
    final label = find.text(l10n.paramIterations);
    final value = find.text('${controller.params['iterations']}');
    await reveal(tester, label);
    expect(value.hitTestable(), findsOneWidget);
    expect(tester.getTopRight(label).dx, lessThan(tester.getTopLeft(value).dx));
    expect(tester.getRect(label).height, greaterThanOrEqualTo(26));
    expect(tester.getRect(value).height, greaterThanOrEqualTo(28));
    expect(tester.takeException(), isNull);
  });

  const landscape = Size(844, 390);
  final summary = find.byType(FractalMathSummary);
  final details = find.text('Formula details');
  final qualification = find.text(
    'Source-reviewed recurrence; numerical regularization may apply',
  );

  Future<void> openMandelbrotControls(WidgetTester tester, Size size) async {
    await open(
      tester,
      size: size,
      toolbarOnly: true,
      padding: EdgeInsets.zero,
      viewPadding: EdgeInsets.zero,
    );
    await tester.tap(find.byKey(const Key('viewerEditParametersAction')));
    await tester.pumpAndSettle();
  }

  testWidgets('Mandelbrot Controls show the full slider in short landscape', (
    tester,
  ) async {
    await openMandelbrotControls(tester, landscape);
    final body = find.descendant(
      of: find.byType(FractalControlsHud),
      matching: find.byType(SingleChildScrollView),
    );
    final viewport = tester.getRect(body);
    final slider = find.byType(Slider).first;
    expect(tester.getSize(slider).height, 48);
    for (final target in [find.text('Iterations'), slider]) {
      final bounds = tester.getRect(target);
      expect(viewport.intersect(bounds), bounds);
      expect(target.hitTestable(), findsOneWidget);
    }

    await reveal(tester, details);
    await tester.tap(details);
    await tester.pumpAndSettle();
    final formula = find.text('z(n+1) = z(n)^2 + c; z(0) = 0');
    for (final text in [formula, qualification]) {
      await reveal(tester, text);
      expect(tester.widget<Text>(text).maxLines, isNull);
    }
    final presets = find.widgetWithText(TextButton, 'Presets');
    await reveal(tester, presets);
    expect(
      tester.getRect(find.text('Kaleidoscope')).bottom,
      lessThanOrEqualTo(tester.getRect(summary).top),
    );
    expect(tester.getRect(summary).bottom, tester.getRect(presets).top);
  });

  testWidgets('Mandelbrot Controls keep formula details open across rotation', (
    tester,
  ) async {
    await openMandelbrotControls(tester, const Size(390, 844));
    final iterations = find.text('Iterations');
    expect(
      tester.getRect(summary).bottom,
      lessThanOrEqualTo(tester.getRect(iterations).top),
    );
    await tester.tap(details);
    await tester.pumpAndSettle();
    expect(qualification, findsOneWidget);

    tester.view.physicalSize = landscape;
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(qualification, findsOneWidget);
    expect(
      tester.getRect(iterations).bottom,
      lessThanOrEqualTo(tester.getRect(summary).top),
    );
  });

  testWidgets(
    'Mandelbrot Controls tab to the slider first in short landscape',
    (tester) async {
      await openMandelbrotControls(tester, landscape);
      expect(
        Focus.of(tester.element(find.byIcon(Icons.close_rounded))).hasFocus,
        isTrue,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      final focused = FocusManager.instance.primaryFocus!.context!.widget;
      expect(
        find.descendant(
          of: find.byType(Slider).first,
          matching: find.byWidget(focused),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('Mandelbrot preserves a preset bailout through Controls',
      (tester) async {
    final preset = registry.byId('mandelbrot').defaultPreset;
    await controller.applyPreset(
      preset.copyWith(params: {...preset.params, 'bailout': 6.0}),
    );
    expect(controller.params['bailout'], 6.0);

    await open(tester, size: const Size(360, 780));
    expect(find.byType(FractalControlsHud), findsOneWidget);
    expect(controller.params['bailout'], 6.0);
    await tester.tap(find.byTooltip('Close this dialog'));
    await tester.pumpAndSettle();
    expect(find.byType(FractalControlsHud), findsNothing);
    expect(controller.params['bailout'], 6.0);
  });

  for (final locale in const [Locale('en'), Locale('es')]) {
    for (final scale in [1.0, 2.0, 3.0]) {
      for (final large in [false, true]) {
        testWidgets(
            'short real viewer HUD ${locale.languageCode} scale=$scale large=$large',
            (tester) async {
          await open(tester, scale: scale, large: large, locale: locale);
          expect(tester.takeException(), isNull);
          final hud = find.byType(FractalControlsHud);
          final l10n = AppLocalizations.of(tester.element(hud))!;
          final target = large ? 56.0 : 48.0;
          final collapse = find.byTooltip(l10n.tooltipCollapse);
          await reveal(tester, collapse);
          final collapseBox = collapse;
          expect(tester.getSize(collapseBox), Size.square(target));
          expect(tester.getRect(collapseBox).top, greaterThanOrEqualTo(24));
          expect(tester.getRect(collapseBox).bottom, lessThanOrEqualTo(152));
          final choice = find.widgetWithText(TextButton, l10n.paramIterations);
          await reveal(tester, choice);
          await tester.tap(choice);
          await tester.pumpAndSettle();
          final slider =
              find.descendant(of: hud, matching: find.byType(Slider)).first;
          await reveal(tester, slider);
          expect(tester.getSize(slider).height, greaterThanOrEqualTo(target));
          expect(tester.getRect(slider).top, greaterThanOrEqualTo(24));
          expect(tester.getRect(slider).bottom, lessThanOrEqualTo(152));
          final chooser =
              find.byKey(const ValueKey('controlsHudParameterChooser'));
          await reveal(tester, chooser);
          await tester.tap(chooser);
          await tester.pumpAndSettle();
          final randomize = find.widgetWithText(FilledButton, l10n.randomize);
          await reveal(tester, randomize);
          expect(
              tester.getSize(randomize).height, greaterThanOrEqualTo(target));
          expect(tester.getRect(randomize).top, greaterThanOrEqualTo(24));
          expect(tester.getRect(randomize).bottom, lessThanOrEqualTo(152));
          controller.updateZoom(2);
          final reset =
              find.widgetWithText(FilledButton, l10n.hudResetViewLabel);
          await reveal(tester, reset);
          await tester.tap(reset);
          await tester.pumpAndSettle();
          // In this landscape viewport, the 2.5-unit height limits the fit.
          expect(controller.view.zoom, closeTo(1 / 2.5 / 1.1, 1e-9));
          expect(controller.view.pan.x, -0.75);
          expect(controller.view.pan.y, 0);
          await reveal(tester, collapse);
          await tester.tap(collapse);
          await tester.pumpAndSettle();
          expect(find.descendant(of: hud, matching: find.byType(Slider)),
              findsNothing);
          final surface = find.byKey(const ValueKey('controlsHudSurface'));
          expect(tester.getSize(surface).height, lessThan(176));
          expect(tester.getRect(surface).top, greaterThan(24));
          final pan = controller.view.pan.clone();
          // Start beside the rail, clear of both the compact header and HUD.
          await tester.dragFrom(Offset(tester.getTopLeft(surface).dx - 3, 132),
              const Offset(40, 0));
          await tester.pumpAndSettle();
          expect(controller.view.pan, isNot(pan),
              reason:
                  'Collapsed HUD must release the real renderer gesture region');
          final expand = find.byTooltip(l10n.tooltipExpand);
          await reveal(tester, expand);
          await tester.tap(expand);
          await tester.pumpAndSettle();
          final close = find.byTooltip(l10n.semanticCloseButton);
          await reveal(tester, close);
          await tester.tap(close);
          await tester.pumpAndSettle();
          expect(find.byType(FractalControlsHud), findsNothing);
          final controls = find.byKey(const ValueKey('viewerControlsButton'));
          if (controls.evaluate().isEmpty) {
            final overflow = find.byKey(const ValueKey('viewerControlsButton'));
            await reveal(tester, overflow);
            await tester.tap(overflow);
            await tester.pumpAndSettle();
          }
          await reveal(tester, controls);
          await tester.longPress(controls);
          await tester.pumpAndSettle();
          expect(find.byType(FractalControlsHud), findsOneWidget);
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          final back = find.byKey(const Key('viewerBackToCatalogButton'));
          expect(back, findsOneWidget);
          await reveal(tester, back);
          expect(tester.getSize(back), Size.square(target));
          expect(tester.getRect(back).top, greaterThanOrEqualTo(24));
          expect(tester.getRect(back).bottom, lessThanOrEqualTo(152));
          await tester.tap(back);
          await tester.pumpAndSettle();
          expect(find.text('Catalog route'), findsOneWidget);
          expect(find.byType(FractalViewerScreen), findsNothing);
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  testWidgets(
      'normal phone anchors translucent medium Controls above Edit',
      (tester) async {
    await open(tester, size: const Size(360, 780));
    final surface = find.byKey(const ValueKey('controlsHudSurface'));
    final rect = tester.getRect(surface);
    final trigger = tester.getRect(find.byKey(const Key('viewerControlsButton')));
    expect(rect.left, 8);
    expect(rect.width, 344);
    expect(rect.bottom, trigger.top - 10);
    expect(rect.height, lessThanOrEqualTo((780 - 24 - 48 - 16) / 2));
    expect(tester.getCenter(find.byKey(const Key('viewerPanelPointer'))).dx,
        trigger.center.dx);
    expect(tester.widget<Material>(surface).color!.a, lessThan(1.0));
    expect(
      find.ancestor(of: surface, matching: find.byType(BackdropFilter)),
      findsOneWidget,
    );
    expect(find.byKey(const Key('viewerTitleChip')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in const [
    Size(375, 667),
    Size(667, 375),
    Size(320, 200),
    Size(320, 240),
    Size(320, 312),
    Size(320, 360),
    Size(320, 480),
    Size(320, 568),
  ]) {
    for (final scale in [1.0, 2.0, 3.0]) {
      for (final locale in const [Locale('en'), Locale('es'), Locale('ar')]) {
        testWidgets('Direct controls $size scale=$scale ${locale.languageCode}',
            (tester) async {
          await accessibility.setZoomButtons(true);
          await open(
            tester,
            size: size,
            toolbarOnly: true,
            scale: scale,
            large: true,
            locale: locale,
          );
          for (final key in _requiredTools) {
            final action = find.byKey(key);
            await reveal(tester, action);
            final bounds = tester.getRect(action);
            expect(bounds.shortestSide, greaterThanOrEqualTo(56));
            expect(bounds.left, greaterThanOrEqualTo(0));
            expect(bounds.right, lessThanOrEqualTo(size.width));
            expect(bounds.top, greaterThanOrEqualTo(24));
            expect(bounds.bottom, lessThanOrEqualTo(size.height - 48));
            final tool = tester.widget<FloatingActionButtonWidget>(action);
            expect(tool.onLongPress, isNotNull);
            expect(tool.onPressed, isNotNull);
            expect(tool.tooltip, isNotEmpty);
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  for (final size in [const Size(360, 780), const Size(320, 200)]) {
    for (final left in [true, false]) {
      for (final consumed in [false, true]) {
        testWidgets(
            'HUD $size and header reserve ${left ? 'left' : 'right'} ${consumed ? 'consumed padding' : 'gesture only'}',
            (tester) async {
          final sides =
              EdgeInsets.only(left: left ? 24 : 0, right: left ? 0 : 24);
          await open(
            tester,
            size: size,
            scale: size.height == 200 ? 3 : 1,
            large: size.height == 200,
            gestures: consumed ? EdgeInsets.zero : sides,
            viewPadding: consumed
                ? sides.copyWith(top: 24, bottom: 48)
                : const EdgeInsets.only(top: 24, bottom: 48),
          );
          final back = find.byKey(const Key('viewerBackToCatalogButton'));
          final title = find.byKey(const Key('viewerTitleChip'));
          final hud = find.byType(FractalControlsHud);
          final l10n = AppLocalizations.of(tester.element(hud))!;
          for (final control in [
            if (size.height != 200) title,
            find.widgetWithText(TextButton, l10n.paramIterations),
            find.byTooltip(l10n.tooltipCollapse),
            find.widgetWithText(FilledButton, l10n.randomize),
          ]) {
            await reveal(tester, control);
            final rect = tester.getRect(control);
            expect(rect.left, greaterThanOrEqualTo(left ? 24 : 0));
            expect(rect.right, lessThanOrEqualTo(size.width - (left ? 0 : 24)));
          }
          final choice = find.widgetWithText(TextButton, l10n.paramIterations);
          await reveal(tester, choice);
          await tester.tap(choice);
          await tester.pumpAndSettle();
          for (final control in [
            find.descendant(of: hud, matching: find.byType(Slider)).first,
            find.byKey(const ValueKey('controlsHudParameterChooser')),
          ]) {
            await reveal(tester, control);
            final rect = tester.getRect(control);
            expect(rect.left, greaterThanOrEqualTo(left ? 24 : 0));
            expect(rect.right, lessThanOrEqualTo(size.width - (left ? 0 : 24)));
          }
          // Bringing the scrolled header back can detach the Edit anchor.
          await reveal(tester, back);
          final rect = tester.getRect(back);
          expect(rect.left, greaterThanOrEqualTo(left ? 24 : 0));
          expect(rect.right, lessThanOrEqualTo(size.width - (left ? 0 : 24)));
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
