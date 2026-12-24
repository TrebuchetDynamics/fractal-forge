import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_view_controls.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _requiredTools = [
  ValueKey('viewerEditParametersAction'),
  ValueKey('viewerRandomOptionsAction'),
  ValueKey('viewerAutoExploreButton'),
  ValueKey('viewerAutoExploreButtonOptions'),
  ValueKey('viewerAmbientSoundButton'),
  ValueKey('viewerColorCycleButton'),
  ValueKey('viewerColorCycleButtonOptions'),
  ValueKey('viewerKaleidoscopeFab'),
  ValueKey('viewerKaleidoscopeFabOptions'),
  ValueKey('viewerFourierFab'),
  ValueKey('viewerFourierFabOptions'),
  ValueKey('viewerTextOverlayFab'),
  ValueKey('viewerTextOverlayFabOptions'),
  ValueKey('viewerFullscreenButton'),
  ValueKey('viewerReportFractalFab'),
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
    bool more = false,
    bool toolbarOnly = false,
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
    if (more) await settings.setDebugModeEnabled(true);
    await tester.pumpWidget(MultiProvider(
      providers: [
        Provider.value(value: registry),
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
    if (!more && controls.evaluate().isEmpty) {
      final overflow = find.byKey(const ValueKey('viewerControlsButton'));
      await tester.ensureVisible(overflow);
      await tester.pumpAndSettle();
      await tester.tap(overflow);
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(controls);
    await tester.pumpAndSettle();
    expect(controls.hitTestable(), findsOneWidget);
    expect(tester.getRect(controls).top, greaterThanOrEqualTo(24));
    expect(
        tester.getRect(controls).bottom, lessThanOrEqualTo(size.height - 48));
    final toolbar =
        tester.widget<FractalViewControls>(find.byType(FractalViewControls));
    if (more) {
      final tools = find.byKey(const ValueKey('viewerToolsButton'));
      await tester.ensureVisible(tools);
      await tester.pumpAndSettle();
      await tester.tap(tools);
    } else {
      await tester.longPress(controls);
    }
    await tester.pumpAndSettle();
    return toolbar;
  }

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
          final tools = find.byKey(const ValueKey('viewerToolsButton'));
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
          expect(find.bySemanticsLabel('Tools'), findsOneWidget);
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

  testWidgets('zoom comparison leaves Report and Tools visible before scrolling',
      (tester) async {
    await settings.setDebugModeEnabled(true);
    await accessibility.setZoomButtons(true);
    await accessibility.setZoomSizeComparison(true);
    controller.updateZoom(10);
    await open(tester,
        size: const Size(320, 568), large: true, scale: 2, toolbarOnly: true);
    final readout = tester.getRect(find.byKey(const Key('viewerZoomScale')));
    for (final key in ['viewerDebugReportButton', 'viewerToolsButton']) {
      final action = find.byKey(Key(key));
      final rect = tester.getRect(action);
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
    expect(find.byKey(const ValueKey('viewerToolsButton')).hitTestable(),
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
      'viewerToolsButton'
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
        // The toolbar is hidden behind the HUD; repeat its public command to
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

  Future<void> reveal(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    expect(target.hitTestable(), findsOneWidget);
  }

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
          await tester.dragFrom(const Offset(100, 45), const Offset(40, 0));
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
      'normal phone keeps the translucent bottom-aligned 55 percent HUD',
      (tester) async {
    await open(tester, size: const Size(360, 780));
    final surface = find.byKey(const ValueKey('controlsHudSurface'));
    final rect = tester.getRect(surface);
    expect(rect.left, 0);
    expect(rect.width, 360);
    expect(rect.bottom, 780);
    expect(rect.height, closeTo(429, 0.001));
    expect(tester.widget<Material>(surface).color!.a, lessThan(1.0));
    expect(
      find.ancestor(of: surface, matching: find.byType(BackdropFilter)),
      findsOneWidget,
    );
    expect(find.byKey(const Key('viewerTitleChip')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  final sheet = find.byType(BottomSheet);
  Iterable<FloatingActionButtonWidget> toolButtons(WidgetTester tester) {
    final buttons = tester.widgetList<FloatingActionButtonWidget>(
        find.descendant(
            of: sheet, matching: find.byType(FloatingActionButtonWidget)));
    expect(buttons.map((button) => button.key), containsAll(_requiredTools));
    return buttons;
  }

  // The transparent input layer also has an icon. Check the painted row.
  Finder toolVisual(Key key) {
    final row =
        find.ancestor(of: find.byKey(key), matching: find.byType(Stack)).first;
    return find.descendant(of: row, matching: find.byType(IgnorePointer)).last;
  }

  Iterable<Finder> sections(WidgetTester tester) {
    final labels = AppLocalizations.of(tester.element(sheet))!;
    return [
      labels.viewerActionSectionExploreAnimate,
      labels.viewerActionSectionVisualEffects,
      labels.viewerActionSectionViewReport,
    ].map((label) => find.descendant(of: sheet, matching: find.text(label)));
  }

  for (final scale in [1.3, 2.0]) {
    testWidgets('Tools keeps icons at 411 px and ${scale}x text',
        (tester) async {
      Future<List<double>> leftEdges(double textScale) async {
        await open(tester,
            size: const Size(411, 891), more: true, scale: textScale);
        final edges = <double>[];
        for (final button in toolButtons(tester)) {
          final icon = find.descendant(
              of: toolVisual(button.key!), matching: find.byIcon(button.icon));
          expect(icon, findsOneWidget, reason: '${button.key} at $textScale');
          edges.add(tester.getTopLeft(icon).dx);
        }
        for (final label in sections(tester)) {
          edges.add(tester.getTopLeft(label).dx);
        }
        return edges;
      }

      final baseline = await leftEdges(1);
      await tester.pumpWidget(const SizedBox.shrink());
      final enlarged = await leftEdges(scale);
      expect(enlarged, orderedEquals(baseline.map((x) => closeTo(x, 1))));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Tools compact layout lines up', (tester) async {
    await open(tester, size: const Size(320, 568), more: true, scale: 3);
    const controls = ValueKey('viewerEditParametersAction');
    const explore = ValueKey('viewerAutoExploreButton');
    final edge = tester.getTopLeft(find.byKey(controls)).dx;
    for (final section in sections(tester)) {
      expect(tester.getTopLeft(section).dx, closeTo(edge, 1));
    }
    for (final button in toolButtons(tester)) {
      final key = button.key!;
      final first = find
          .descendant(
              of: toolVisual(key),
              matching: key == explore
                  ? find.byIcon(Icons.explore_rounded)
                  : find.byType(Text))
          .first;
      final inset = tester.getTopLeft(first).dx - edge;
      if (key == controls) {
        expect(inset, greaterThanOrEqualTo(8));
      } else {
        expect(
            inset, closeTo(button.icon == Icons.settings_outlined ? 16 : 0, 1),
            reason: '$key');
      }
    }
    expect(find.byIcon(Icons.check_box_outline_blank), findsNothing);
    final service =
        tester.element(find.byKey(explore)).read<AutoExploreService>();
    service.start();
    await tester.pump();
    expect(
        find.descendant(
            of: toolVisual(explore),
            matching: find.byIcon(Icons.pause_rounded)),
        findsOneWidget);
    expect(find.byIcon(Icons.check_box_outlined), findsNothing);
    service.stop();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tools actions fit at 667x375 and 2.0x text', (tester) async {
    await open(tester, size: const Size(667, 375), more: true, scale: 2);
    final viewport =
        tester.getRect(find.byKey(const ValueKey('viewerShortMoreViewport')));
    for (final button in toolButtons(tester)) {
      final action = find.byKey(button.key!);
      await reveal(tester, action);
      final bounds = tester.getRect(action);
      expect(bounds.intersect(viewport.inflate(.01)), bounds,
          reason: '${button.key}');
    }
    expect(tester.takeException(), isNull);
  });

  for (final locale in const [Locale('en'), Locale('es')]) {
    for (final scale in [1.0, 2.0, 3.0]) {
      for (final large in [false, true]) {
        testWidgets(
            'short real More ${locale.languageCode} scale=$scale large=$large',
            (tester) async {
          controller.setKaleidoscopeEnabled(large);
          await open(tester,
              more: true, scale: scale, large: large, locale: locale);
          final sheet = find.byType(BottomSheet);
          final buttons = find.descendant(
              of: sheet, matching: find.byType(FloatingActionButtonWidget));
          final actions = buttons.evaluate().map((e) => e.widget.key!).toList();
          expect(actions, containsAll(_requiredTools));
          expect(actions.first, const ValueKey('viewerEditParametersAction'));
          expect(actions.last, const ValueKey('viewerReportFractalFab'));
          for (final key in actions) {
            final action = find.byKey(key);
            await reveal(tester, action);
            final viewport = find
                .ancestor(
                    of: action, matching: find.byType(SingleChildScrollView))
                .first;
            final rect = tester.getRect(action);
            final visible = tester.getRect(viewport);
            expect(rect.height, greaterThanOrEqualTo(large ? 56 : 48));
            expect(rect.left, greaterThanOrEqualTo(visible.left));
            expect(rect.right, lessThanOrEqualTo(visible.right));
            // The shared sheet shell reserves its standard drag-handle and
            // safe-bottom spacing; its scroll body must still fit a full target.
            expect(
                visible.height, inInclusiveRange(large ? 56.0 : 48.0, 128.0));
            expect(rect.top, greaterThanOrEqualTo(visible.top - 0.01),
                reason: '$key $rect viewport=$visible');
            expect(rect.bottom, lessThanOrEqualTo(visible.bottom + 0.01),
                reason: '$key $rect viewport=$visible');
            expect(rect.top, greaterThanOrEqualTo(24));
            expect(rect.bottom, lessThanOrEqualTo(152));
          }
          final kaleidoscope = tester.widget<FloatingActionButtonWidget>(
              find.byKey(const ValueKey('viewerKaleidoscopeFab')));
          final labels = AppLocalizations.of(tester.element(sheet))!;
          TextStyle titleStyle(String label) => tester
              .widget<Text>(find.descendant(of: sheet, matching: find.text(label)))
              .style!;
          final ambientStyle = titleStyle(labels.ambientSound);
          final effectStyle = titleStyle(labels.hudKaleidoscope);
          expect(ambientStyle.fontSize, effectStyle.fontSize);
          expect(ambientStyle.fontWeight, effectStyle.fontWeight);
          expect(kaleidoscope.tooltip, labels.hudKaleidoscope);
          expect(kaleidoscope.toggled, large);
          final effectRow = find
              .ancestor(
                of: find.byKey(const ValueKey('viewerKaleidoscopeFab')),
                matching: find.byType(Stack),
              )
              .first;
          expect(
              find.descendant(
                  of: effectRow,
                  matching: find.byIcon(large
                      ? Icons.toggle_on_outlined
                      : Icons.toggle_off_outlined)),
              findsOneWidget);
          final close = find.byTooltip(
              MaterialLocalizations.of(tester.element(sheet))
                  .closeButtonTooltip);
          await reveal(tester, close);
          expect(tester.getSize(close), Size.square(large ? 56 : 48));
          expect(tester.getRect(close).top, greaterThanOrEqualTo(24));
          expect(tester.getRect(close).bottom, lessThanOrEqualTo(152));
          await tester.tap(close);
          await tester.pumpAndSettle();
          expect(find.byType(BottomSheet), findsNothing);
          final reopen = find.byKey(const ValueKey('viewerSaveShareButton'));
          await reveal(tester, reopen);
          await tester.tap(reopen);
          tester.view.physicalSize = const Size(1024, 1200);
          await tester.pumpAndSettle();
          expect(find.byType(ExportOptionsSheet), findsOneWidget);
          tester.state<NavigatorState>(find.byType(Navigator)).pop();
          await tester.pumpAndSettle();
          tester.view.physicalSize = const Size(320, 200);
          await tester.pumpAndSettle();
          final moreButton = find.byKey(const ValueKey('viewerToolsButton'));
          await reveal(tester, moreButton);
          await tester.tap(moreButton);
          await tester.pumpAndSettle();
          final report = find.byKey(const ValueKey('viewerReportFractalFab'));
          await reveal(tester, report);
          await tester.tap(report);
          tester.view.physicalSize = const Size(1024, 1200);
          await tester.pumpAndSettle();
          expect(find.byType(TextFormField), findsOneWidget);
          final l10n =
              AppLocalizations.of(tester.element(find.byType(TextFormField)))!;
          expect(find.text(l10n.reportDialogTitle), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  for (final height in [240.0, 312.0, 360.0, 480.0, 568.0]) {
    for (final scale in [1.0, 2.0, 3.0]) {
      for (final locale in const [Locale('en'), Locale('es')]) {
        testWidgets(
            'More boundary height=$height scale=$scale ${locale.languageCode}',
            (tester) async {
          await open(tester,
              size: Size(320, height),
              more: true,
              scale: scale,
              large: true,
              locale: locale);
          final sheet = find.byType(BottomSheet);
          final actions = find
              .descendant(
                  of: sheet, matching: find.byType(FloatingActionButtonWidget))
              .evaluate()
              .map((element) => element.widget.key!)
              .toList();
          expect(actions, containsAll(_requiredTools));
          for (final key in actions) {
            final action = find.byKey(key);
            await reveal(tester, action);
            final viewport = find
                .ancestor(
                    of: action, matching: find.byType(SingleChildScrollView))
                .first;
            final bounds = tester.getRect(action);
            final visible = tester.getRect(viewport);
            expect(bounds.height, greaterThanOrEqualTo(56));
            expect(bounds.left, greaterThanOrEqualTo(visible.left));
            expect(bounds.right, lessThanOrEqualTo(visible.right));
            expect(bounds.top, greaterThanOrEqualTo(visible.top - .01),
                reason: '$key $bounds viewport=$visible');
            expect(bounds.bottom, lessThanOrEqualTo(visible.bottom + .01),
                reason: '$key $bounds viewport=$visible');
            expect(bounds.bottom, lessThanOrEqualTo(height - 48));
            expect(action.hitTestable(), findsOneWidget);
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
            back,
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
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
