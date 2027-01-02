import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_tool_button.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fractal_controller_widget_harness.dart';

/// Locates the pinned Flutter SDK's `Roboto-Regular.ttf` without reading the
/// generated, CWD-relative `.dart_tool/package_config.json`.
///
/// That generated file can be absent or replaced while the suite runs, which
/// must not abort this file in `setUpAll` before any case runs.
/// `Isolate.resolvePackageUri` is unsupported under `flutter_tester`, so this
/// uses the `flutter` launcher's `FLUTTER_ROOT` and falls back to the
/// `flutter_tester` executable location
/// (`<sdk>/bin/cache/artifacts/engine/<os>/flutter_tester`).
File _resolveSdkRobotoFont() {
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  final candidates = <File>[
    if (flutterRoot != null)
      File('$flutterRoot/bin/cache/artifacts/material_fonts/'
          'Roboto-Regular.ttf'),
    File('${File(Platform.resolvedExecutable).parent.parent.parent.path}'
        '/material_fonts/Roboto-Regular.ttf'),
  ];
  for (final candidate in candidates) {
    if (candidate.existsSync()) return candidate;
  }
  throw StateError('SDK Roboto-Regular.ttf not found under any of: '
      '${candidates.map((candidate) => candidate.path).join(', ')}');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    // Ahem's square glyphs make a ten-letter word wider than a 320px phone at
    // 3x, independent of layout. Use the SDK's existing Android fallback font
    // for numerical word-break checks; no app font or text scale is changed.
    final font = _resolveSdkRobotoFont();
    final bytes = ByteData.sublistView(await font.readAsBytes());
    await (FontLoader(AppTypography.bodyFont)..addFont(Future.value(bytes)))
        .load();
  });

  Future<FractalControllerWidgetHarness> openControls(
    WidgetTester tester,
    Size size, {
    String language = 'en',
    double scale = 1,
  }) async {
    final harness = FractalControllerWidgetHarness();
    addTearDown(harness.dispose);
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final panels = ViewerPanelHost(
      owner: () => harness.controller,
      changed: () {},
    );
    addTearDown(panels.dispose);
    panels.show(
      tool: 'controls',
      title: 'Controls',
      trigger: null,
      preferredSize: const Size(400, 460),
      ownSurface: true,
      builder: (_, panel) => FractalControlsHud(panel: panel),
    );
    await tester.pumpWidget(
      harness.wrapScaffold(
        MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: TextScaler.linear(scale),
          ),
          child: ViewerPanelSurface(panel: panels.active!),
        ),
        locale: Locale(language),
        theme: AppTheme.dark,
      ),
    );
    await tester.pumpAndSettle();
    return harness;
  }

  void expectChipsInsidePanel(WidgetTester tester, String module) {
    final panel = tester.getRect(find.byKey(const Key('controlsHudSurface')));
    final chips = find.byType(ChoiceChip);
    expect(chips, findsWidgets, reason: module);
    for (final chip in chips.evaluate()) {
      final rect = tester.getRect(find.byWidget(chip.widget));
      expect(rect.left, greaterThanOrEqualTo(panel.left), reason: module);
      expect(rect.right, lessThanOrEqualTo(panel.right), reason: module);
      expect(rect.width, greaterThanOrEqualTo(48), reason: module);
      expect(rect.height, greaterThanOrEqualTo(48), reason: module);
    }
    expect(tester.takeException(), isNull, reason: module);
  }

  for (final (module, selected) in [
    ('epicycles', 'Custom path'),
    ('fractal_flame', 'Swirl'),
    ('lyapunov', 'AB'),
  ]) {
    testWidgets('Controls show every $module choice at 390px', (tester) async {
      final harness = await openControls(tester, const Size(390, 844));
      final controller = harness.controller;
      controller.selectModule(harness.registry.byId(module));
      if (module == 'epicycles') controller.updateParam('path', 4);
      await tester.pumpAndSettle();
      expectChipsInsidePanel(tester, module);
      final active = find.widgetWithText(ChoiceChip, selected);
      expect(active.hitTestable(), findsOneWidget);
      expect(tester.widget<ChoiceChip>(active).selected, isTrue);
      if (module == 'lyapunov') {
        final changes = <Object?>[];
        controller.addListener(
          () => changes.add(controller.params['sequence']),
        );
        final abac = find.widgetWithText(ChoiceChip, 'ABAC');
        await tester.tap(abac);
        await tester.pumpAndSettle();
        expect(changes, [4]);
        expect(tester.widget<ChoiceChip>(abac).selected, isTrue);
        expect(tester.widget<ChoiceChip>(active).selected, isFalse);
        expectChipsInsidePanel(tester, module);
      }
    });
  }

  testWidgets('Controls fit every registered chip option at 360px', (
    tester,
  ) async {
    final harness = await openControls(tester, const Size(360, 800));
    final l10n = AppLocalizations.of(
      tester.element(find.byType(FractalControlsHud)),
    )!;
    for (final module in harness.registry.modules) {
      final options = module.parameters
          .where(
            (p) =>
                p.showInControls &&
                p.id != 'colorScheme' &&
                p.resolvedControl == FractalParamControl.chips,
          )
          .expand((p) => p.options);
      if (options.isEmpty) continue;
      harness.controller.selectModule(module);
      await tester.pumpAndSettle();
      expect(
        tester
            .widgetList<ChoiceChip>(find.byType(ChoiceChip))
            .map((chip) => (chip.label as Text).data),
        options.map((option) => option.label(l10n)),
        reason: module.id,
      );
      expectChipsInsidePanel(tester, module.id);
    }
  });

  for (final language in ['en', 'ar']) {
    testWidgets(
      'Controls start each chip row at the reading edge at 2x ($language)',
      (tester) async {
        final harness = await openControls(
          tester,
          const Size(360, 800),
          language: language,
          scale: 2,
        );
        harness.controller.selectModule(harness.registry.byId('epicycles'));
        await tester.pumpAndSettle();
        expectChipsInsidePanel(tester, 'epicycles');
        final l10n = AppLocalizations.of(
          tester.element(find.byType(FractalControlsHud)),
        )!;
        double start(Rect r) => language == 'ar' ? r.right : r.left;
        final edge = start(tester.getRect(find.text(l10n.epicyclesPath)));
        final rows = <double>{};
        for (final chip in find.byType(ChoiceChip).evaluate()) {
          final rect = tester.getRect(find.byWidget(chip.widget));
          if (rows.add(rect.top)) expect(start(rect), closeTo(edge, 1));
        }
        expect(rows.length, greaterThan(1));
      },
    );
  }

  for (final language in ['en', 'ar']) {
    testWidgets('Controls align values and Presets at 390px ($language)', (
      tester,
    ) async {
      final harness = FractalControllerWidgetHarness();
      addTearDown(harness.dispose);
      const size = Size(390, 844);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final panels = ViewerPanelHost(
        owner: () => harness.controller,
        changed: () {},
      );
      addTearDown(panels.dispose);
      // The unexpanded phone panel shows a chooser rather than slider rows.
      panels.show(
        tool: 'controls',
        title: 'Controls',
        trigger: null,
        preferredSize: size,
        ownSurface: true,
        builder: (_, panel) =>
            FractalControlsHud(panel: panel, onPresets: () {}),
      );
      final panel = panels.active!..setExpanded(true);
      await tester.pumpWidget(
        harness.wrapScaffold(
          ViewerPanelSurface(panel: panel),
          locale: Locale(language),
          theme: AppTheme.dark,
        ),
      );
      await tester.pumpAndSettle();
      final rtl = language == 'ar';
      double start(Rect rect) => rtl ? rect.right : rect.left;
      double end(Rect rect) => rtl ? rect.left : rect.right;
      final sliders = find.byType(Slider);
      expect(sliders, findsWidgets);
      for (var i = 0; i < sliders.evaluate().length; i++) {
        final slider = sliders.at(i);
        final row = find
            .ancestor(of: slider, matching: find.byType(Column))
            .first;
        final value = find
            .descendant(of: row, matching: find.byType(Text))
            .last;
        expect(tester.widget<Text>(value).textDirection, TextDirection.ltr);
        expect(
          end(tester.getRect(value)),
          closeTo(end(tester.getRect(slider)), 1),
        );
      }
      final l10n = AppLocalizations.of(
        tester.element(find.byType(FractalControlsHud)),
      )!;
      final label = find.text(l10n.paramIterations);
      final icon = find.byIcon(Icons.bookmarks_outlined);
      expect(
        start(tester.getRect(icon)),
        closeTo(start(tester.getRect(label)), 1),
      );
      final presets = find.widgetWithText(TextButton, l10n.presetsTitle);
      expect(tester.getSize(presets).height, greaterThanOrEqualTo(48));
    }, variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.linux,
    }));
  }

  testWidgets('Controls rows share one left edge and one label size', (
    tester,
  ) async {
    final harness = FractalControllerWidgetHarness();
    addTearDown(harness.dispose);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 667);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    const maximum = VisualDensity(
      horizontal: VisualDensity.maximumDensity,
      vertical: VisualDensity.maximumDensity,
    );
    final themes = [
      (AppTheme.dark.copyWith(visualDensity: VisualDensity.standard), 48),
      (AppTheme.withLargeTargets(AppTheme.dark), 56),
      // Independently stress the pre-fix vertical padding at maximum density.
      (AppTheme.dark.copyWith(visualDensity: maximum), 76),
    ];
    for (final (id, theme, minimumHeight) in [
      for (final id in [
        'mandelbrot',
        'mandelbulb',
        'f1030_martin_hopalong_tight',
        'f1035_martin_hopalong_spider',
      ])
        for (final (theme, minimum) in themes) (id, theme, minimum),
    ]) {
      harness.controller.selectModule(harness.registry.byId(id));
      await tester.pumpWidget(
        harness.wrapScaffold(
          const FractalControlsHud(),
          theme: theme,
        ),
      );
      await tester.pumpAndSettle();
      final left = tester.getTopLeft(find.text('Current rule / formula')).dx;
      expect(left, closeTo(10, 1));
      for (final formula in [
        find.byKey(const Key('currentMathematicalFormula')),
        find.text('Formula details'),
      ]) {
        expect(tester.getTopLeft(formula).dx, closeTo(left, 1));
      }
      for (final label in [
        'Iterations',
        if (id != 'mandelbrot') 'Bailout',
        if (id == 'mandelbulb') ...['Power', 'Steps', 'Variant'],
        'Kaleidoscope',
      ]) {
        final text = find.text(label);
        expect(
          tester.getTopLeft(text).dx,
          closeTo(left, 1),
          reason: '$id ${theme.visualDensity} $label',
        );
        if (label == 'Iterations' || label == 'Bailout') {
          final row = find.widgetWithText(TextButton, label);
          final size = tester.getSize(row);
          expect(size.width, 355); // Full width minus the two 10 dp insets.
          expect(size.height, greaterThanOrEqualTo(minimumHeight));
        }
        final style = tester
            .widget<RichText>(
              find.descendant(of: text, matching: find.byType(RichText)),
            )
            .text
            .style!;
        expect(style.fontSize, 13, reason: '$id $label');
        expect(style.fontWeight, FontWeight.w500, reason: '$id $label');
      }
      final actions = find.byType(FilledButton);
      expect(actions, findsNWidgets(3));
      expect(
        find.descendant(of: actions.last, matching: find.text('Randomize')),
        findsOneWidget,
      );
      final width = tester.getSize(actions.first).width;
      expect(tester.getTopLeft(actions.at(1)).dy,
          tester.getTopLeft(actions.first).dy);
      expect(tester.getTopLeft(actions.last).dy,
          greaterThan(tester.getTopLeft(actions.first).dy));
      for (final action in [actions.at(1), actions.last]) {
        expect(tester.getSize(action).width, closeTo(width, 1));
      }
    }
  });

  testWidgets('Controls actions share a row when all labels fit',
      (tester) async {
    final harness = FractalControllerWidgetHarness();
    addTearDown(harness.dispose);
    await tester.pumpWidget(harness.wrapScaffold(
      const FractalControlsHud(),
      theme: AppTheme.dark,
    ));
    await tester.pumpAndSettle();
    final actions = find.byType(FilledButton);
    final first = tester.getRect(actions.first);
    for (final action in [actions.at(1), actions.last]) {
      final rect = tester.getRect(action);
      expect(rect.width, closeTo(first.width, 1));
      expect(rect.top, first.top);
    }
  });

  for (final language in ['en', 'es']) {
    for (final width in [320.0, 360.0, 390.0]) {
      for (final scale in [1.0, 2.0, 3.0]) {
        testWidgets(
            'SDK Roboto reset geometry and callbacks $language ${width}px ${scale}x',
            (tester) async {
          final harness = FractalControllerWidgetHarness();
          addTearDown(harness.dispose);
          await tester.binding.setSurfaceSize(Size(width, 720));
          addTearDown(() => tester.binding.setSurfaceSize(null));
          final initialIterations = harness.controller.params['iterations'];
          harness.controller.updateParam('iterations', 420);
          harness.controller.updateZoom(2);
          var closes = 0;
          final semantics = tester.ensureSemantics();
          try {
            await tester.pumpWidget(harness.wrapScaffold(
              MediaQuery(
                data: MediaQueryData(
                    size: Size(width, 720),
                    textScaler: TextScaler.linear(scale)),
                child: FractalControlsHud(onClose: () => closes++),
              ),
              locale: Locale(language),
              theme: AppTheme.highContrast,
            ));
            await tester.pumpAndSettle();
            final l10n = AppLocalizations.of(
                tester.element(find.byType(FractalControlsHud)))!;
            final colors = AppTheme.highContrast.colorScheme;
            for (final label in [
              l10n.hudResetViewLabel,
              l10n.hudResetParamsLabel,
              l10n.randomize
            ]) {
              final textFinder = find.text(label);
              await tester.ensureVisible(textFinder);
              await tester.pumpAndSettle();
              expect(textFinder.hitTestable(), findsOneWidget);
              final text = tester.widget<Text>(textFinder);
              expect(text.maxLines, isNull);
              final paragraph = tester.renderObject<RenderParagraph>(find
                  .descendant(of: textFinder, matching: find.byType(RichText)));
              for (final word in RegExp(r'\S+').allMatches(label)) {
                expect(
                    paragraph
                        .getBoxesForSelection(TextSelection(
                            baseOffset: word.start, extentOffset: word.end))
                        .length,
                    1,
                    reason: 'No mid-word breaks in $label');
              }
              final buttonFinder = find.widgetWithText(FilledButton, label);
              final size = tester.getSize(buttonFinder);
              expect(size.width, greaterThanOrEqualTo(48));
              if (scale == 3) {
                expect(size.width, closeTo(width - 20, 1),
                    reason: 'Large labels need the full body width');
              }
              expect(size.height, greaterThanOrEqualTo(48));
              final rect = tester.getRect(textFinder);
              expect(rect.left, greaterThanOrEqualTo(0));
              expect(rect.right, lessThanOrEqualTo(width));
              final button = tester.widget<FilledButton>(buttonFinder);
              expect(
                  button.style!.backgroundColor!.resolve({}),
                  label == l10n.randomize
                      ? colors.primary
                      : colors.surfaceContainerHigh,
                  reason: 'Only Randomize uses the primary fill');
            }
            expect(find.byIcon(Icons.home_filled), findsNothing);
            final resetView = find.text(l10n.hudResetViewLabel);
            await tester.ensureVisible(resetView);
            await tester.pumpAndSettle();
            expect(
                tester.getSemantics(resetView).label, l10n.hudResetViewLabel);
            await tester.tap(resetView);
            await tester.pumpAndSettle();
            expect(harness.controller.view.zoom, 1);
            expect(harness.controller.params['iterations'], 420);
            final resetParams = find.text(l10n.hudResetParamsLabel);
            await tester.ensureVisible(resetParams);
            await tester.pumpAndSettle();
            expect(tester.getSemantics(resetParams).label,
                l10n.hudResetParamsLabel);
            await tester.tap(resetParams);
            await tester.pumpAndSettle();
            expect(harness.controller.params['iterations'], initialIterations);
            final close =
                find.widgetWithIcon(AppToolButton, Icons.close_rounded);
            await tester.ensureVisible(close);
            await tester.pumpAndSettle();
            expect(tester.getSize(close), const Size(48, 48));
            await tester.tap(close);
            await tester.pumpAndSettle();
            expect(closes, 1);
            expect(tester.takeException(), isNull);
          } finally {
            semantics.dispose();
          }
        });
      }
    }
  }
}
