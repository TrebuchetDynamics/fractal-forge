import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/widgets/accessibility_widgets.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/formulas/frm_formula_screen.dart';
import 'package:flutter_fractals/features/home/home_screen.dart';
import 'package:flutter_fractals/features/onboarding/splash_screen.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_chrome_layout.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/fractal_math_summary.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  testWidgets('announcements follow live direction, view and politeness', (
    tester,
  ) async {
    final sent = <Map>[];
    tester.binding.defaultBinaryMessenger.setMockDecodedMessageHandler(
      SystemChannels.accessibility,
      (event) async {
        if (event is Map && event['type'] == 'announce') {
          sent.add(event['data'] as Map);
        }
        return null;
      },
    );
    final key = GlobalKey();
    final child = SizedBox(key: key);
    for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
      await tester.pumpWidget(
        Directionality(textDirection: direction, child: child),
      );
      key.currentContext!.announce(
        '−3 + 2i',
        assertive: direction == TextDirection.rtl,
      );
      await tester.pump();
      expect(sent.removeLast(), {
        'message': '−3 + 2i',
        'viewId': tester.view.viewId,
        'textDirection': direction.index,
        if (direction == TextDirection.rtl)
          'assertiveness': Assertiveness.assertive.index,
      });
    }
  });

  testWidgets('a detached view cannot receive announcements', (tester) async {
    final sent = <Object>[];
    tester.binding.defaultBinaryMessenger.setMockDecodedMessageHandler(
      SystemChannels.accessibility,
      (event) async {
        if (event is Map && event['type'] == 'announce') sent.add(event);
        return null;
      },
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: Builder(
          builder: (context) {
            context.announce('no view');
            return const ViewCollection(views: []);
          },
        ),
      ),
      wrapWithView: false,
    );
    expect(sent, isEmpty);
  });

  testWidgets('Home traversal and Explore rail follow the current start edge', (
    tester,
  ) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues({});
    final access = await AccessibilityService.create();
    addTearDown(access.dispose);
    final renderer = await RendererSettingsService.create();
    addTearDown(renderer.dispose);
    final registry = ModuleRegistry();
    final splash = FractalSplashScreen(onFinished: () {});
    for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
      await tester.pumpWidget(_app(direction, splash));
      expect(tester.getCenter(find.text('FRACTAL FORGE')).dx, 180);
      expect(
        Directionality.of(tester.element(find.text('FRACTAL FORGE'))),
        direction,
      );
    }
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpWidget(const SizedBox.shrink());
    final settings = find.byKey(const ValueKey('homeSettingsButton'));
    final search = find.byKey(const Key('catalogSearchToggleButton'));
    final mode = find.byKey(const Key('catalogViewToggleButton'));
    final forward = find.byKey(const Key('catalogCategoryScrollForwardButton'));
    final title = find.text('Fractal Forge');
    for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: registry),
            ChangeNotifierProvider.value(value: access),
            ChangeNotifierProvider.value(value: renderer),
          ],
          child: _app(direction, const HomeScreen()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      final rtl = direction == TextDirection.rtl;
      expect(tester.getCenter(settings).dx < 180, rtl);
      expect(tester.getCenter(title).dx > 180, rtl);
      expect(tester.getRect(title).overlaps(tester.getRect(search)), isFalse);
      expect(tester.getCenter(search).dx > tester.getCenter(mode).dx, rtl);
      expect(tester.getCenter(forward).dx < 180, rtl);
      expect(tester.getSize(forward).shortestSide, greaterThanOrEqualTo(48));
      expect(forward.hitTestable(), findsOneWidget);
      final arrow = find.descendant(of: forward, matching: find.byType(Icon));
      expect(tester.widget<Icon>(arrow).icon!.matchTextDirection, isTrue);
      expect(Directionality.of(tester.element(arrow)), direction);
      expect(
        tester.getSemantics(forward).getSemanticsData().textDirection,
        direction,
      );
      expect(
        tester.semantics.simulatedAccessibilityTraversal().map((n) => n.label),
        containsAllInOrder([
          'Search fractals',
          tester.getSemantics(mode).label,
          'Settings',
        ]),
      );
      final searchFocus = Focus.of(
        tester.element(
          find.descendant(of: search, matching: find.byType(Icon)),
        ),
      );
      searchFocus.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(
        Focus.of(
          tester.element(
            find.descendant(of: mode, matching: find.byType(Icon)),
          ),
        ).hasFocus,
        isTrue,
      );
      await tester.tap(forward);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      final back = find.byKey(const Key('catalogCategoryScrollBackButton'));
      expect(back.hitTestable(), findsOneWidget);
      expect(tester.getCenter(back).dx > 180, rtl);
      await tester.tap(back);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(settings);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      final leading = find.byType(BackButton);
      expect(leading.hitTestable(), findsOneWidget);
      expect(tester.getCenter(leading).dx > 180, rtl);
      expect(
        tester.getCenter(find.byIcon(Icons.accessibility_new_rounded)).dx > 180,
        rtl,
      );
      final about = find.text('About');
      await tester.scrollUntilVisible(
        about,
        180,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(about);
      await tester.pumpAndSettle();
      final close = find.text('Close');
      await tester.ensureVisible(close);
      await tester.pumpAndSettle();
      expect(close.hitTestable(), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      await tester.tap(leading);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('viewer chrome mirrors without moving either linked math panel', (
    tester,
  ) async {
    _phone(tester);
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final c = h.controller;
    c.selectModule(h.registry.byId('julia_dual'), animate: false);
    const slots = ViewerOverlaySlots(
      insets: EdgeInsets.zero,
      overlayTop: 10,
      bottomPadding: 8,
    );
    final page = ChangeNotifierProvider.value(
      value: c,
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(
              child: FractalRenderer(animationEnabled: false),
            ),
            slots.topTrailing(const Text('Status')),
            slots.bottomLeading(
              const Text('Controls'),
              toolsClearance: 12,
              trailingButtonWidth: 48,
            ),
            slots.bottomTrailing(
              const SizedBox.square(
                dimension: 48,
                child: Icon(Icons.fullscreen_exit),
              ),
            ),
          ],
        ),
      ),
    );
    for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
      await tester.pumpWidget(_app(direction, page));
      await tester.pumpAndSettle();
      final rtl = direction == TextDirection.rtl;
      expect(tester.getCenter(find.text('Status')).dx < 180, rtl);
      expect(tester.getCenter(find.text('Controls')).dx > 180, rtl);
      expect(
        tester.getCenter(find.byIcon(Icons.fullscreen_exit)).dx < 180,
        rtl,
      );
      final view = c.view;
      c.updateParam('juliaCReal', 1.6);
      await tester.tapAt(const Offset(270, 400));
      await tester.pump(const Duration(milliseconds: 400));
      expect(c.params['juliaCReal'], 1.6);
      await tester.tapAt(const Offset(135, 400));
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        c.params['juliaCReal'],
        closeTo(view.pan.x + 0.25 / view.zoom, 1e-6),
      );
      final start = c.view.pan.x;
      await tester.dragFrom(const Offset(180, 400), const Offset(50, 0));
      await tester.pumpAndSettle();
      expect(c.view.pan.x, lessThan(start));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets(
    'signed sliders increase to the physical right in both directions',
    (tester) async {
      _phone(tester);
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final c = h.controller;
      c.selectModule(h.registry.byId('julia'), animate: false);
      final page = ChangeNotifierProvider.value(
        value: c,
        child: const Scaffold(body: FractalControlsHud()),
      );
      for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
        c.updateParam('juliaCReal', -0.75);
        await tester.pumpWidget(_app(direction, page));
        await tester.pumpAndSettle();
        if (find.byType(Slider).evaluate().isEmpty) {
          final label = find.text('Julia C (Real)');
          await tester.ensureVisible(label);
          await tester.pumpAndSettle();
          await tester.tap(label);
          await tester.pumpAndSettle();
        }
        final slider = find.byType(Slider);
        expect(tester.getSize(slider).height, greaterThanOrEqualTo(48));
        final data = tester.getSemantics(slider).getSemanticsData();
        expect(data.textDirection, direction);
        expect(
          data.value,
          direction == TextDirection.rtl ? '\u2066-0.75\u2069' : '-0.75',
        );
        expect(
          data.hint,
          contains(direction == TextDirection.rtl ? '\u2066-1.5\u2069' : '-1.5'),
        );
        final minus = find.textContaining('-0.75');
        expect(
          tester.renderObject<RenderParagraph>(minus).textDirection,
          TextDirection.ltr,
        );
        final glyphs = tester
            .renderObject<RenderParagraph>(minus)
            .getBoxesForSelection(
              const TextSelection(baseOffset: 0, extentOffset: 5),
            );
        expect(
          glyphs.map((box) => box.top).toSet(),
          hasLength(1),
          reason: 'The sign, decimal point and digits must stay together',
        );
        expect(tester.getRect(minus).overlaps(tester.getRect(slider)), isFalse);
        await tester.drag(slider, const Offset(45, 0));
        await tester.pumpAndSettle();
        expect(c.params['juliaCReal'], greaterThan(-0.75));
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets('Formula Lab keeps source order without changing the input', (
    tester,
  ) async {
    _phone(tester);
    const source = 'Julia {\n  c = (-0.8, 0.156)\n:\n  z = z*z + c\n}';
    for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
      await tester.pumpWidget(_app(direction, const FrmFormulaScreen()));
      final field = find.byType(TextField);
      await tester.ensureVisible(field);
      if (direction == TextDirection.rtl) await tester.enterText(field, source);
      final editor = tester.widget<EditableText>(find.byType(EditableText));
      expect(editor.textDirection, TextDirection.ltr);
      expect(editor.controller.text, source);
    }
  });

  testWidgets('Linux destination and action hints isolate only the path', (
    tester,
  ) async {
    const path = '/home/فنان/-25';
    final page = Scaffold(
      body: ExportOptionsSheet(
        initialOptions: const ExportOptions(),
        fractalType: 'mandelbrot',
        getPreferredExportDirectoryPath: () async => path,
      ),
    );
    for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
      await tester.pumpWidget(_app(direction, page));
      await tester.pumpAndSettle();
      final display = direction == TextDirection.rtl
          ? '\u2066$path\u2069'
          : path;
      final hint = 'Saves to $display';
      expect(find.text(hint), findsOneWidget);
      for (final key in ['exportSaveButton', 'exportShareButton']) {
        expect(tester.getSemantics(find.byKey(ValueKey(key))).hint, hint);
      }
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets(
    'formula sheet isolates the equation and ID at double text size',
    (tester) async {
      _phone(tester);
      final module = ModuleRegistry().byId('f0166_chebyshev_julia');
      final page = Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showFractalMathDetails(
              context,
              module: module,
              category: 'Complex dynamics',
              catalogId: 'core.f0166_chebyshev_julia',
            ),
            child: const Text('Open'),
          ),
        ),
      );
      for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
        await tester.pumpWidget(_app(direction, page));
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        final equation = find.byKey(const Key('currentMathematicalFormula'));
        await tester.ensureVisible(equation);
        await tester.pumpAndSettle();
        expect(tester.widget<Text>(equation).data, contains('(-2.0, 0.0)'));
        expect(
          tester.renderObject<RenderParagraph>(equation).textDirection,
          TextDirection.ltr,
        );
        expect(
          tester
              .renderObject<RenderParagraph>(
                find.text('core.f0166_chebyshev_julia'),
              )
              .textDirection,
          TextDirection.ltr,
        );
        final close = find.byIcon(Icons.close_rounded);
        await tester.ensureVisible(close);
        await tester.pumpAndSettle();
        expect(close.hitTestable(), findsOneWidget);
        expect(
          tester.getCenter(close).dx < 180,
          direction == TextDirection.rtl,
        );
        await tester.tap(close);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets(
    'export preserves the width and height order and reachable actions',
    (tester) async {
      _phone(tester);
      const page = Scaffold(
        body: ExportOptionsSheet(
          initialOptions: ExportOptions(
            resolution: ExportResolution.custom,
            customWidth: 1280,
            customHeight: 720,
          ),
          fractalType: 'mandelbrot',
        ),
      );
      for (final direction in [TextDirection.rtl, TextDirection.ltr]) {
        await tester.pumpWidget(_app(direction, page));
        await tester.pumpAndSettle();
        final plan = find.textContaining('1280×720').first;
        expect(
          tester.renderObject<RenderParagraph>(plan).textDirection,
          TextDirection.ltr,
        );
        final customize = find.text('Customize');
        await tester.ensureVisible(customize);
        await tester.pumpAndSettle();
        await tester.tap(customize);
        await tester.pumpAndSettle();
        for (final value in ['1280', '720']) {
          final field = find.byWidgetPredicate(
            (widget) => widget is TextField && widget.controller?.text == value,
          );
          await tester.scrollUntilVisible(
            field,
            140,
            scrollable: find.byType(Scrollable).first,
          );
          await tester.pumpAndSettle();
          expect(field.hitTestable(), findsOneWidget);
          expect(
            tester.widget<TextField>(field).textDirection,
            TextDirection.ltr,
          );
        }
        final advanced = find.text('Advanced Options');
        await tester.scrollUntilVisible(
          advanced,
          120,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(advanced.hitTestable(), findsOneWidget);
        expect(
          tester
              .getRect(advanced)
              .overlaps(tester.getRect(find.byIcon(Icons.expand_more).last)),
          isFalse,
        );
        final save = find.text('Save image');
        await tester.ensureVisible(save);
        await tester.pumpAndSettle();
        expect(save.hitTestable(), findsOneWidget);
        expect(
          tester.getRect(advanced).overlaps(tester.getRect(save)),
          isFalse,
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      }
    },
  );
}

Widget _app(TextDirection direction, Widget page) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, child) => Directionality(
    textDirection: direction,
    child: MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: const TextScaler.linear(2)),
      child: child!,
    ),
  ),
  home: page,
);

void _phone(WidgetTester tester) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(360, 800);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}
