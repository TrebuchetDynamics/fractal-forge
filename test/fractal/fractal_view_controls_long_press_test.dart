import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_view_controls.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/toolbar_panel_harness.dart';
import '../helpers/viewer_test_app.dart';

void main() {
  for (final (size, padding, scale, language, large) in const [
    (Size(390, 844), FakeViewPadding.zero, 1.0, 'en', false),
    (Size(360, 640), FakeViewPadding.zero, 1.0, 'en', false),
    (Size(390, 844), FakeViewPadding.zero, 2.0, 'en', false),
    (Size(390, 844), FakeViewPadding.zero, 1.0, 'ar', false),
    (Size(390, 844), FakeViewPadding.zero, 2.0, 'ar', false),
    (
      Size(384, 832),
      FakeViewPadding(top: 49, bottom: 48),
      1.0,
      'en',
      false,
    ),
    (
      Size(384, 832),
      FakeViewPadding(top: 49, bottom: 48),
      1.0,
      'en',
      true,
    ),
    (
      Size(360, 640),
      FakeViewPadding(top: 24, bottom: 48),
      1.0,
      'en',
      false,
    ),
    (
      Size(360, 640),
      FakeViewPadding(top: 24, bottom: 48),
      1.0,
      'en',
      true,
    ),
    (
      Size(384, 832),
      FakeViewPadding(top: 49, bottom: 48),
      2.0,
      'ar',
      false,
    ),
  ]) {
    testWidgets(
      'Random actions fit or scroll: $size ${scale}x $language '
      '(top ${padding.top}, large $large)',
      (tester) async {
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = size
          ..viewPadding = padding
          ..padding = padding;
        addTearDown(tester.view.reset);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        SharedPreferences.setMockInitialValues(
          large ? {'accessibility_large_targets': true} : {},
        );
        await tester.pumpWidget(
          await viewerTestApp(
            locale: Locale(language),
            theme: await viewerPhoneTheme(tester),
            home: const FractalViewerScreen(),
          ),
        );
        await tester.pumpAndSettle();
        await _revealTool(tester, 'viewerRandomFractalFab');
        expect(
          find.byKey(const Key('viewerRandomFractalFab')).hitTestable(),
          findsOneWidget,
        );
        await tester.longPress(find.byKey(const Key('viewerRandomFractalFab')));
        await tester.pumpAndSettle();
        final panel = find.byKey(const Key('viewerPanel'));
        final body = find.descendant(
          of: panel,
          matching: find.byType(SingleChildScrollView),
        );
        final l10n = AppLocalizations.of(tester.element(panel))!;
        void checkIntro(String subtitle, Finder firstRow) {
          final bounds = tester.getRect(panel);
          final text = find.text(subtitle);
          final paragraph = tester.renderObject<RenderParagraph>(text);
          expect(paragraph.textAlign, TextAlign.start);
          expect(
            paragraph.textDirection,
            language == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          );
          final intro = tester.getRect(text);
          expect(intro.left - bounds.left, closeTo(12, 1));
          expect(bounds.right - intro.right, closeTo(12, 1));
          expect(
            tester.getRect(firstRow).top - intro.bottom,
            greaterThanOrEqualTo(8),
          );
        }

        final viewportHeight =
            size.height - padding.top - padding.bottom - 16;
        final randomLimit = viewportHeight * .6;
        final fits =
            size.height >= 832 && scale == 1 && language == 'en';
        ScrollableState optionsScroll() => tester.state<ScrollableState>(
              find.descendant(of: body, matching: find.byType(Scrollable)),
            );
        checkIntro(
          l10n.randomOptionsSubtitle,
          find.byKey(const Key('randomOption_fractal')),
        );
        final optionsHeight = tester.getSize(panel).height;
        expect(optionsHeight, lessThanOrEqualTo(randomLimit + 0.01));
        final optionsPosition = optionsScroll().position;
        if (fits) {
          expect(optionsPosition.maxScrollExtent, 0);
          expect(optionsHeight, lessThan(randomLimit));
        } else if (optionsPosition.maxScrollExtent > 0) {
          expect(optionsHeight, closeTo(randomLimit, 0.01));
        }
        for (final name in ['fractal', 'params', 'colors', 'categories']) {
          final action = find.byKey(ValueKey('randomOption_$name'));
          if (!fits) {
            await tester.ensureVisible(action);
            await tester.pumpAndSettle();
          }
          final bounds = tester.getRect(action);
          expect(tester.getRect(body).intersect(bounds), bounds, reason: name);
          expect(action.hitTestable(), findsOneWidget);
        }
        expect(
          find.byKey(const Key('viewerRandomFractalFab')).hitTestable(),
          findsOneWidget,
        );
        final last = find.byKey(const Key('randomOption_categories'));
        if (fits) {
          await tester.tap(find.byTooltip('Expand'));
          await tester.pumpAndSettle();
          expect(
            tester.getRect(panel).bottom - tester.getRect(last).bottom,
            inInclusiveRange(0, 24),
          );
        }
        await tester.ensureVisible(last);
        await tester.pumpAndSettle();
        await tester.tap(last);
        await tester.pumpAndSettle();
        expect(find.text(l10n.randomCategoriesTitle), findsOneWidget);
        checkIntro(
          l10n.randomCategoriesSubtitle,
          find.byType(CheckboxListTile).first,
        );
        final categoriesHeight = tester.getSize(panel).height;
        expect(categoriesHeight, lessThanOrEqualTo(randomLimit + 0.01));
        final categoriesPosition = optionsScroll().position;
        if (categoriesPosition.maxScrollExtent == 0) {
          expect(categoriesHeight, lessThan(randomLimit));
        } else {
          expect(categoriesHeight, closeTo(randomLimit, 0.01));
        }
        if (fits) {
          final category = find.byType(CheckboxListTile).last;
          await tester.ensureVisible(category);
          await tester.pumpAndSettle();
          expect(category.hitTestable(), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('long-pressing Mix offers category selection', (tester) async {
    var categories = 0;
    await _pumpHarness(tester, onRandomCategories: () => categories++);

    await tester.longPress(
      find.byKey(const ValueKey('viewerRandomFractalFab')),
    );
    await tester.pumpAndSettle();

    expect(categories, 0);
    expect(tester.getSize(find.byKey(const Key('viewerPanel'))).width, 320);
    expect(
      find.byKey(const Key('viewerRandomFractalFab')).hitTestable(),
      findsOneWidget,
    );
    expect(find.text('Random options'), findsOneWidget);
    final option = find.byKey(const ValueKey('randomOption_categories'));
    await tester.ensureVisible(option);
    final dispatch =
        tester.widget<FloatingActionButtonWidget>(option).onPressed!;
    await tester.tap(option);
    await tester.pumpAndSettle();
    dispatch(); // A retained action cannot fire again after the panel closes.
    expect(categories, 1);
    expect(find.text('Random options'), findsNothing);
  });

  testWidgets('secondary actions announce and support Shift+Enter on the FAB', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    var editInvoked = false;
    await _pumpHarness(tester, onEditTextOverlay: () => editInvoked = true);
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.byKey(const ValueKey('viewerTextOverlayFab')),
    );
    await tester.pumpAndSettle();
    const hint = 'Hold or Shift+Enter: Edit text overlay';
    const message = 'Text overlay\n$hint';
    final tooltip = find.byTooltip(message);
    final fab = find.byKey(const ValueKey('viewerTextOverlayFab'));
    expect(fab, findsOneWidget);
    final semantics = find.bySemanticsLabel('Text overlay');
    expect(semantics, findsOneWidget);
    expect(tester.getSemantics(semantics).getSemanticsData().hint, hint);

    final gesture = find.descendant(
      of: fab,
      matching: find.byType(GestureDetector),
    );
    Focus.of(tester.element(gesture)).requestFocus();
    await tester.pump();
    expect(Focus.of(tester.element(tooltip)).hasFocus, isTrue);
    await tester.pumpAndSettle();
    expect(find.text(message, findRichText: true), findsOneWidget);
    // The visible tooltip must not be merged into the focused command's name.
    expect(tester.getSemantics(semantics).label, 'Text overlay');

    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    expect(editInvoked, isTrue);
    expect(fab, findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    handle.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('Share opens directly on tap, saves once on hold', (
    tester,
  ) async {
    final invoked = <String>[];
    await _pumpHarness(
      tester,
      onExport: () => invoked.add('sheet'),
      onQuickSave: () => invoked.add('save'),
    );
    final button = find.byKey(const ValueKey('viewerSaveShareButton'));
    expect(find.byTooltip('Share. Long press to save image'), findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(invoked, ['sheet']);
    await tester.longPress(button);
    await tester.pumpAndSettle();
    expect(invoked, ['sheet', 'save']);
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('Share describes the hold gesture in Spanish', (tester) async {
    await _pumpHarness(tester, locale: const Locale('es'));
    expect(
      find.byTooltip('Compartir. Mantén pulsado para guardar la imagen'),
      findsOneWidget,
    );
  });

  testWidgets('long-pressing kaleidoscope FAB opens section picker', (
    tester,
  ) async {
    int? selectedSectors;

    await _pumpHarness(
      tester,
      onSetSectors: (value) => selectedSectors = value,
    );

    await _revealTool(tester, 'viewerKaleidoscopeFab');
    await tester.longPress(find.byKey(const ValueKey('viewerKaleidoscopeFab')));
    await tester.pumpAndSettle();

    expect(find.text('Kaleidoscope wedges'), findsOneWidget);
    expect(find.text('Wedge count'), findsOneWidget);
    expect(
      find.text('Reflect each wedge for sharper radial symmetry.'),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('12'));
    await tester.tap(find.text('12'));
    await tester.pump();

    expect(selectedSectors, 12);
  });

  for (final (locale, title) in const [
    (Locale('en'), 'Kaleidoscope wedges'),
    (Locale('es'), 'Sectores del kaleidoscopio'),
    (Locale('pt', 'BR'), 'Setores do caleidoscópio'),
    (Locale('de'), 'Kaleidoskopsektoren'),
  ]) {
    testWidgets('kaleidoscope title fits at 360×800 in $locale', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(360, 800);
      addTearDown(tester.view.reset);
      await _pumpHarness(
        tester,
        locale: locale,
        theme: await viewerPhoneTheme(tester),
      );
      await _revealTool(tester, 'viewerKaleidoscopeFab');
      await tester.longPress(find.byKey(const Key('viewerKaleidoscopeFab')));
      await tester.pumpAndSettle();

      final header = find.text(title);
      expect(header, findsOneWidget);
      expect(
        tester.renderObject<RenderParagraph>(header).didExceedMaxLines,
        isFalse,
      );
    });
  }

  testWidgets('kaleidoscope panel offers every reachable sector count', (
    tester,
  ) async {
    // FractalController.setKaleidoscopeSectors clamps to 4..16 and snaps odd
    // inputs down, so these are exactly the values the app can hold. A missing
    // chip is a state the panel can neither show as selected nor restore.
    const reachable = [4, 6, 8, 10, 12, 14, 16];

    for (final sectors in reachable) {
      int? selectedSectors;
      await _pumpHarness(
        tester,
        sectors: sectors,
        onSetSectors: (value) => selectedSectors = value,
      );

      await _revealTool(tester, 'viewerKaleidoscopeFab');
      await tester.longPress(
        find.byKey(const ValueKey('viewerKaleidoscopeFab')),
      );
      await tester.pumpAndSettle();

      final chip = find.widgetWithText(ChoiceChip, '$sectors');
      expect(chip, findsOneWidget, reason: 'no chip for $sectors sectors');
      expect(
        tester.widget<ChoiceChip>(chip).selected,
        isTrue,
        reason: '$sectors sectors opened with nothing selected',
      );

      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pump();
      expect(selectedSectors, sectors);

      // Close before the next iteration: pumpWidget reuses the Navigator
      // element, so a left-open panel would survive into the next case.
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Kaleidoscope uses primary and keeps selected wedges bold', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await _pumpHarness(tester, kaleidoscopeEnabled: true, theme: AppTheme.dark);
    await _revealTool(tester, 'viewerKaleidoscopeFab');
    await tester.longPress(find.byKey(const Key('viewerKaleidoscopeFab')));
    await tester.pumpAndSettle();
    final selected = tester
        .widgetList<ChoiceChip>(find.byType(ChoiceChip))
        .where((chip) => chip.selected);
    expect(selected, hasLength(2));
    for (final chip in selected) {
      final context = tester.element(find.byWidget(chip));
      expect(
        chip.selectedColor ?? ChipTheme.of(context).selectedColor,
        AppColors.primary.withValues(alpha: 0.2),
      );
      expect(
        chip.labelStyle?.color ??
            ChipTheme.of(context).secondaryLabelStyle!.color,
        AppColors.primaryLight,
      );
    }
    final wedge = tester.renderObject<RenderParagraph>(find.text('8'));
    expect(wedge.text.style!.fontWeight, FontWeight.bold);
    expect(
      SliderTheme.of(tester.element(find.byType(Slider))).activeTrackColor,
      AppColors.primary,
    );
  });

  const insets = FakeViewPadding(top: 49, bottom: 48);
  for (final (size, padding, large) in [
    (const Size(360, 640), FakeViewPadding.zero, false),
    (const Size(384, 832), insets, false),
    (const Size(384, 832), insets, true),
    (const Size(384, 832), FakeViewPadding.zero, true),
    (const Size(320, 568), FakeViewPadding.zero, true),
    (const Size(320, 568), insets, true),
  ]) {
    testWidgets('phone wedge choices use a balanced four plus three grid '
        '($size, top ${padding.top}, large $large)', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = size
        ..padding = padding
        ..viewPadding = padding;
      addTearDown(tester.view.reset);
      final updates = <int>[];
      await _pumpHarness(
        tester,
        kaleidoscopeEnabled: true,
        theme: AppTheme.dark,
        largeTargets: large,
        onSetSectors: updates.add,
      );

      await _revealTool(tester, 'viewerKaleidoscopeFab');
      await tester.longPress(find.byKey(const Key('viewerKaleidoscopeFab')));
      await tester.pumpAndSettle();

      Finder chip(int count) => find.widgetWithText(ChoiceChip, '$count');
      final rects = <Rect>[
        for (final count in const [4, 6, 8, 10, 12, 14, 16])
          tester.getRect(chip(count)),
      ];
      final rows = <double, int>{};
      for (final rect in rects) {
        rows.update(rect.top, (count) => count + 1, ifAbsent: () => 1);
        expect(rect.height, greaterThanOrEqualTo(large ? 56 : 48));
        expect(rect.width, greaterThanOrEqualTo(large ? 56 : 48));
      }
      expect(rows.values.toList(), [4, 3]);

      final label = find.text('Wedge count');
      final body = tester.getRect(
        find.ancestor(of: label, matching: find.byType(SingleChildScrollView)),
      );
      final panel = tester.getRect(find.byKey(const Key('viewerPanel')));
      expect(panel.top, greaterThanOrEqualTo(padding.top));
      expect(panel.bottom, lessThanOrEqualTo(size.height - padding.bottom));
      expect(Scrollable.of(tester.element(label)).position.pixels, 0);
      expect(tester.widget<ChoiceChip>(chip(8)).selected, isTrue);
      expect(rects.first.top - tester.getBottomLeft(label).dy, 8);
      expect(tester.getBottomLeft(find.byType(GridView)).dy, rects.last.bottom);
      for (final rect in rects.take(4)) {
        expect(body.intersect(rect), rect);
      }

      for (final count in [4, 10]) {
        await tester.tap(chip(count));
        await tester.pumpAndSettle();
        expect(tester.widget<ChoiceChip>(chip(count)).selected, isTrue);
        expect(find.text('Kaleidoscope on'), findsOneWidget);
      }
      expect(updates, [4, 10]);

      for (final control in [
        for (final count in [12, 14, 16]) chip(count),
        find.byType(Slider),
        find.byKey(const Key('viewerMirrorWedges')),
      ]) {
        await tester.ensureVisible(control);
        await tester.pumpAndSettle();
        expect(control.hitTestable(), findsOneWidget);
      }
    });
  }

  testWidgets('mirror toggle exposes its label and state on one node', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _pumpHarness(tester);

    await _revealTool(tester, 'viewerKaleidoscopeFab');
    await tester.longPress(find.byKey(const ValueKey('viewerKaleidoscopeFab')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Mirror wedges'));
    await tester.pumpAndSettle();

    // Only nodes the platform actually surfaces — a node merged into an
    // ancestor is not reported to TalkBack/VoiceOver separately.
    final toggles = <SemanticsNode>[];
    void collect(SemanticsNode node) {
      if (!node.isMergedIntoParent &&
          node.getSemanticsData().label.contains('Mirror wedges') &&
          node.getSemanticsData().flagsCollection.isToggled != Tristate.none) {
        toggles.add(node);
      }
      node.visitChildren((child) {
        collect(child);
        return true;
      });
    }

    // Semantics live on this pipeline owner; rootPipelineOwner.semanticsOwner
    // is null in a widget test. Matches test/a11y/semantics/.
    // ignore: deprecated_member_use
    collect(tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!);

    expect(
      toggles,
      hasLength(1),
      reason: 'switch and row announced separately',
    );
    expect(toggles.single.getSemanticsData().label, contains('Mirror wedges'));
    expect(
      toggles.single.getSemanticsData().flagsCollection.isToggled,
      Tristate.isTrue,
      reason: 'mirror is on but the node does not say so',
    );

    handle.dispose();
  });

  testWidgets('Fullscreen hold opens only visibility settings', (tester) async {
    await _pumpHarness(tester);
    await _revealTool(tester, 'viewerFullscreenButton');
    await tester.longPress(find.byKey(const Key('viewerFullscreenButton')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('viewerPanel')), findsOneWidget);
    expect(find.text('Auto-hide exit button'), findsOneWidget);
    expect(find.byKey(const Key('viewerToolsButton')), findsNothing);
  });

  testWidgets('a header trigger advertises only its current hold action', (
    tester,
  ) async {
    var calls = 0;
    for (final state in ['quick', 'both', 'hold', 'disabled']) {
      final hold = state == 'both' || state == 'hold';
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            appBar: AppBar(
              actions: [
                FloatingActionButtonWidget(
                  viewerToolbar: true,
                  icon: Icons.menu_rounded,
                  tooltip: 'Catalog',
                  onPressed: state == 'quick' || state == 'both' ? _noop : null,
                  onLongPress: hold ? () => calls++ : null,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final button = find.bySemanticsLabel('Catalog');
      final node = tester.getSemantics(button).getSemanticsData();
      expect(node.hasAction(SemanticsAction.longPress), hold);
      expect(node.hint, hold ? isNotEmpty : isEmpty);
      expect(
        find.byKey(const Key('viewerHoldMark')),
        hold ? findsOneWidget : findsNothing,
      );
      await tester.longPress(button);
      await tester.pumpAndSettle();
    }
    expect(calls, 2);
  });

  testWidgets('FAB without a secondary action ignores long press', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: FloatingActionButtonWidget(
            key: ValueKey('bareFab'),
            icon: Icons.fullscreen_exit_rounded,
            tooltip: 'Exit fullscreen',
            onPressed: _noop,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.longPress(find.byKey(const ValueKey('bareFab')));
    await tester.pumpAndSettle();

    // No sheet whose only content restates the tap action the user just held.
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.byTooltip('Close'), findsNothing);
  });

  testWidgets('category chooser and kaleidoscope copy localize to Spanish', (
    tester,
  ) async {
    var categories = 0;
    await _pumpHarness(
      tester,
      locale: const Locale('es'),
      onRandomCategories: () => categories++,
    );

    await tester.longPress(
      find.byKey(const ValueKey('viewerRandomFractalFab')),
    );
    await tester.pumpAndSettle();
    expect(categories, 0);
    expect(tester.getSize(find.byKey(const Key('viewerPanel'))).width, 320);
    expect(
      find.byKey(const Key('viewerRandomFractalFab')).hitTestable(),
      findsOneWidget,
    );
    expect(find.text('Opciones aleatorias'), findsOneWidget);
    final option = find.byKey(const ValueKey('randomOption_categories'));
    await tester.ensureVisible(option);
    await tester.tap(option);
    await tester.pumpAndSettle();
    expect(categories, 1);
    expect(find.text('Opciones aleatorias'), findsNothing);

    await _revealTool(tester, 'viewerKaleidoscopeFab');
    await tester.longPress(find.byKey(const ValueKey('viewerKaleidoscopeFab')));
    await tester.pumpAndSettle();

    expect(find.text('Sectores del kaleidoscopio'), findsOneWidget);
    expect(find.text('Número de sectores'), findsOneWidget);
    expect(find.text('Reflejar sectores'), findsOneWidget);
    expect(find.text('Alternado'), findsOneWidget);
    expect(find.text('Ninguno'), findsOneWidget);
    expect(find.text('Kaleidoscope wedges'), findsNothing);
    expect(find.text('Wedge count'), findsNothing);
  });
}

Future<void> _revealTool(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(ValueKey(key)));
  await tester.pumpAndSettle();
}

void _noop() {}

Future<void> _pumpHarness(
  WidgetTester tester, {
  ValueChanged<int>? onSetSectors,
  VoidCallback? onEditTextOverlay,
  Locale locale = const Locale('en'),
  int sectors = 8,
  bool kaleidoscopeEnabled = false,
  ThemeData? theme,
  bool largeTargets = false,
  VoidCallback? onExport,
  VoidCallback? onQuickSave,
  VoidCallback? onRandomCategories,
}) async {
  SharedPreferences.setMockInitialValues({});
  final settings = await RendererSettingsService.create();
  addTearDown(settings.dispose);
  final accessibility = AccessibilityService(
    await SharedPreferences.getInstance(),
  );
  addTearDown(accessibility.dispose);
  await accessibility.setLargeTargets(largeTargets);
  final controller = _SectorController(sectors, onSetSectors)
    ..setKaleidoscopeEnabled(kaleidoscopeEnabled);
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: accessibility),
      ],
      child: MaterialApp(
        theme: theme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: _Harness(
            controller: controller,
            onEditTextOverlay: onEditTextOverlay ?? () {},
            onExport: onExport ?? () {},
            onQuickSave: onQuickSave ?? () {},
            onRandomCategories: onRandomCategories ?? () {},
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

class _SectorController extends FractalController {
  _SectorController(int sectors, this.onSet) : super(ModuleRegistry()) {
    super.setKaleidoscopeSectors(sectors);
  }
  final ValueChanged<int>? onSet;

  @override
  void setKaleidoscopeSectors(int sectors) {
    super.setKaleidoscopeSectors(sectors);
    onSet?.call(kaleidoscopeSectors);
  }
}

class _Harness extends StatefulWidget {
  final FractalController controller;
  final VoidCallback onEditTextOverlay;
  final VoidCallback onExport;
  final VoidCallback onQuickSave;
  final VoidCallback onRandomCategories;

  const _Harness({
    required this.controller,
    required this.onEditTextOverlay,
    required this.onExport,
    required this.onQuickSave,
    required this.onRandomCategories,
  });

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fabController = AnimationController(
    vsync: this,
    value: 1,
  );

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ToolbarPanelHarness(
      (host) => FractalViewControls(
        panels: host,
        fabController: _fabController,
        isExporting: false,
        kaleidoscopeEnabled: widget.controller.kaleidoscopeEnabled,
        looperPlaying: false,
        fourierEnabled: false,
        textOverlayEnabled: false,
        commands: ViewerCommands(
          motion: ViewerMotionCommands(
            toggleLooper: () {},
            openLooper: () {},
            toggleFourier: () {},
            openFourierSettings: () {},
          ),
          presentation: ViewerPresentationCommands(
            openControls: () {},
            randomizeParams: () {},
            openRandomFractal: () {},
            toggleFullscreen: () {},
            cycleColorScheme: () {},
            openPalettePicker: () {},
            toggleKaleidoscope: () {},
            openKaleidoscopeSettings: () =>
                showKaleidoscopePanel(context, host, widget.controller),
            toggleTextOverlay: () {},
            editTextOverlay: widget.onEditTextOverlay,
            openRandomCategories: widget.onRandomCategories,
          ),
          share: ViewerShareCommands(
            openExport: widget.onExport,
            quickSave: widget.onQuickSave,
            reportFractal: () {},
          ),
        ),
      ),
      withShare: true,
    );
  }
}
