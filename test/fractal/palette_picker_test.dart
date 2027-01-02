import 'dart:math';
import 'dart:ui' show Tristate;

import 'package:flutter/gestures.dart'
    show PointerDeviceKind, PointerScrollEvent;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:flutter_fractals/core/services/rendering/palette/shader_palette.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/viewer/calm_quick_palettes.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/overflow_guard.dart';
import '../helpers/viewer_test_app.dart';
import '../modules/palette_frame.dart';

void main() {
  group('palette picker', () {
    late ModuleRegistry registry;
    late FractalController controller;
    late PresetStore presetStore;
    late RendererSettingsService rendererSettings;
    late HistoryStore historyStore;
    late HistoryProvider historyProvider;
    late PaletteService paletteService;
    bool paletteDisposed = false;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      paletteDisposed = false;
      SharedPreferences.setMockInitialValues({});
      registry = ModuleRegistry();
      controller = FractalController(registry);
      presetStore = await PresetStore.create();
      rendererSettings =
          RendererSettingsService(await SharedPreferences.getInstance());
      historyStore = await HistoryStore.create();
      historyProvider = HistoryProvider(store: historyStore);
      paletteService = await PaletteService.create();
    });

    tearDown(() {
      historyProvider.dispose();
      controller.dispose();
      rendererSettings.dispose();
      if (!paletteDisposed) paletteService.dispose();
    });

    Future<Widget> buildTestWidget({
      double textScale = 1.0,
      ThemeData? theme,
      Locale locale = const Locale('en'),
      Random? quickPaletteRandom,
    }) =>
        viewerTestApp(
          controller: controller,
          rendererSettings: rendererSettings,
          locale: locale,
          theme: theme,
          textScale: textScale,
          extraProviders: [
            Provider.value(value: presetStore),
            ChangeNotifierProvider.value(value: historyProvider),
          ],
          home: FractalViewerScreen(quickPaletteRandom: quickPaletteRandom),
        );

    Future<void> openPicker(
      WidgetTester tester, {
      double textScale = 1.0,
      ThemeData? theme,
      Locale locale = const Locale('en'),
    }) async {
      await tester.pumpWidget(
        await buildTestWidget(
            textScale: textScale, theme: theme, locale: locale),
      );
      await tester.pumpAndSettle();
      final palette = find.byKey(const ValueKey('viewerPaletteButton'));
      // A scrolling rail builds offscreen cells too; existence is not visibility.
      await tester.ensureVisible(palette);
      await tester.pumpAndSettle();
      expect(palette.hitTestable(), findsOneWidget);
      // A long press on Color opens the picker.
      final before = controller.params['colorScheme'];
      await tester.longPress(palette);
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], before);
      expect(find.byType(BottomSheet), findsNothing);
    }

    final panel = find.byKey(const Key('viewerPanel'));
    final trigger = find.byKey(const Key('viewerPaletteButton'));
    final row = find.byKey(const ValueKey('palettePickerScroll'));
    final scrollable =
        find.descendant(of: row, matching: find.byType(Scrollable));
    Finder choice(int value) => find.byKey(ValueKey('paletteChoice$value'));
    Finder swatch(Finder tile) => find.descendant(
          of: tile,
          matching: find.byWidgetPredicate((widget) =>
              widget is DecoratedBox &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).gradient is LinearGradient),
        );

    void expectInside(Rect inner, Rect outer) {
      expect(inner.left, greaterThanOrEqualTo(outer.left - 0.01));
      expect(inner.right, lessThanOrEqualTo(outer.right + 0.01));
      expect(inner.top, greaterThanOrEqualTo(outer.top - 0.01));
      expect(inner.bottom, lessThanOrEqualTo(outer.bottom + 0.01));
    }

    testWidgets('no palette choices explains availability without cycling', (
      tester,
    ) async {
      controller.selectModule(
        registry.byId('zeta_critical_strip'),
        animate: false,
      );
      await openPicker(tester);
      expect(find.text('No palette choices for this fractal.'), findsOneWidget);
      expect(controller.params.containsKey('colorScheme'), isFalse);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
    });

    testWidgets('Color stays live through canvas gestures and restores focus', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1200, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await openPicker(tester);
      final before = controller.view;
      expect(find.byKey(const Key('paletteOffset')), findsNothing);
      await tester.tap(choice(18));
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], 18);
      expect(controller.view.pan, before.pan);
      expect(controller.view.zoom, before.zoom);
      expect(controller.view.rotation, before.rotation);
      await tester.dragFrom(const Offset(180, 340), const Offset(65, 20));
      await tester.pumpAndSettle();
      expect(controller.view.pan, isNot(before.pan));
      expect(panel, findsOneWidget);
      final a = await tester.startGesture(const Offset(450, 300));
      final b = await tester.startGesture(const Offset(550, 300));
      await a.moveBy(const Offset(-60, 0));
      await b.moveBy(const Offset(60, 0));
      await a.up();
      await b.up();
      await tester.pumpAndSettle();
      expect(controller.view.zoom, greaterThan(before.zoom));
      expect(panel, findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      expect(
        FocusManager.instance.primaryFocus!.context!
            .findAncestorWidgetOfExactType<FocusableActionDetector>(),
        isNotNull,
      );
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(panel, findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      expect(trigger.hitTestable(), findsOneWidget);
    });

    testWidgets('wheel during a stationary press owns the canvas release', (
      tester,
    ) async {
      await openPicker(tester);
      const point = Offset(120, 180);
      final zoom = controller.view.zoom;
      final mouse = await tester.startGesture(
        point,
        kind: PointerDeviceKind.mouse,
      );
      await tester.sendEventToBinding(
        const PointerScrollEvent(position: point, scrollDelta: Offset(0, -120)),
      );
      await mouse.up();
      await tester.pumpAndSettle();
      expect(controller.view.zoom, greaterThan(zoom));
      expect(panel, findsOneWidget);
      await tester.tapAt(point, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
    });

    testWidgets('large targets, reduced motion and catalog Back on a phone', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 667);
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({
        'accessibility_large_targets': true,
        'accessibility_reduced_motion': true,
      });
      await tester.pumpWidget(
        await viewerTestApp(
          controller: controller,
          rendererSettings: rendererSettings,
          extraProviders: [
            Provider.value(value: presetStore),
            ChangeNotifierProvider.value(value: historyProvider),
          ],
          home: const SizedBox(key: Key('catalog')),
        ),
      );
      final catalog = find.byKey(const Key('catalog'));
      Navigator.of(tester.element(catalog)).push(
        MaterialPageRoute<void>(builder: (_) => const FractalViewerScreen()),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(trigger);
      await tester.pumpAndSettle();
      await tester.longPress(trigger);
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byKey(const Key('viewerPanelClose'))),
        const Size.square(56),
      );
      expect(tester.getSize(find.byTooltip('Expand')), const Size.square(56));
      final fade = find.ancestor(
        of: panel,
        matching: find.byType(TweenAnimationBuilder<double>),
      );
      expect(
        tester.widget<TweenAnimationBuilder<double>>(fade.first).duration,
        Duration.zero,
      );
      final back = find.byKey(const Key('viewerBackToCatalogButton'));
      await tester.tap(back);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      expect(catalog, findsNothing);
      expect(trigger.hitTestable(), findsOneWidget);
      await tester.tap(back);
      await tester.pumpAndSettle();
      expect(catalog, findsOneWidget);
    });

    testWidgets('outside tap cannot set a Julia seed or prime double tap', (
      tester,
    ) async {
      controller.selectModule(registry.byId('julia_dual'), animate: false);
      await openPicker(tester);
      final before = Map.of(controller.params);
      final zoom = controller.view.zoom;
      const point = Offset(100, 180);
      final press = await tester.startGesture(point);
      await tester.pump(const Duration(milliseconds: 140));
      expect(panel, findsOneWidget);
      await press.up();
      await tester.pump();
      expect(panel, findsNothing);
      await tester.pump(const Duration(milliseconds: 80));
      expect(controller.params, before);
      await tester.tapAt(point);
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      expect(controller.view.zoom, zoom);
      expect(controller.params, isNot(before));
    });

    testWidgets('stale swatch and close cannot mutate a replacement', (
      tester,
    ) async {
      await openPicker(tester);
      final tap = tester
          .widget<InkWell>(
            find.descendant(of: choice(19), matching: find.byType(InkWell)),
          )
          .onTap!;
      final close = tester
          .widget<IconButton>(find.byKey(const Key('viewerPanelClose')))
          .onPressed!;
      controller.selectModule(registry.byId('julia'), animate: false);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      await tester.longPress(trigger);
      await tester.pumpAndSettle();
      controller.updateParam('colorScheme', 3);
      await Future.microtask(() {
        tap();
        close();
      });
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], 3);
      expect(panel, findsOneWidget);
      await tester.tap(trigger);
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], isNot(3));
      expect(panel, findsNothing);
    });

    testWidgets('native paletteShift range updates without camera edits', (
      tester,
    ) async {
      controller.selectModule(
        registry.byId('chromatic_arachnid_lattice'),
        animate: false,
      );
      await openPicker(tester);
      final before = controller.view;
      final shift = controller.module.parameters.singleWhere(
        (p) => p.id == 'paletteShift',
      );
      final offset = find.byKey(const Key('paletteOffset'));
      final slider = tester.widget<Slider>(offset);
      expect(slider.min, shift.min);
      expect(slider.max, shift.max);
      expect(slider.divisions, ((shift.max - shift.min) / shift.step).round());
      await tester.ensureVisible(offset);
      await tester.pumpAndSettle();
      final drag = await tester.startGesture(tester.getCenter(offset));
      await drag.moveBy(const Offset(70, 0));
      await tester.pump();
      expect(row.hitTestable(), findsNothing);
      expect(offset.hitTestable(), findsOneWidget);
      await drag.up();
      await tester.pumpAndSettle();
      expect(row.hitTestable(), findsOneWidget);
      expect(controller.params['paletteShift'], isNot(shift.defaultValue));
      expect(controller.view.pan, before.pan);
      expect(controller.view.zoom, before.zoom);
      expect(controller.view.rotation, before.rotation);
      expect(panel, findsOneWidget);
    });

    testWidgets('swiping the toolbar moves the Color pointer, not the canvas',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      addTearDown(tester.view.reset);
      await openPicker(tester, theme: AppTheme.dark);
      final pointer = find.byKey(const Key('viewerPanelPointer'));
      final disc = tester.widget<AnimatedContainer>(find.descendant(
          of: trigger, matching: find.byType(AnimatedContainer)));
      final decoration = disc.decoration! as BoxDecoration;
      expect((decoration.border! as Border).top.color, AppColors.primaryLight);
      expect(decoration.color, AppTheme.dark.colorScheme.surface);
      final before = controller.view;
      final palette = controller.params['colorScheme'];
      final start = tester.getCenter(trigger).dx;
      // ensureVisible opened Color at the trailing scroll limit.
      for (final dx in [150.0, -150.0]) {
        await tester.drag(trigger, Offset(dx, 0));
        await tester.pumpAndSettle();
        final x = tester.getCenter(trigger).dx;
        expect(x, dx > 0 ? greaterThan(start) : equals(start));
        expect(tester.getCenter(pointer).dx, closeTo(x, 1));
        expect(controller.view.pan, before.pan);
        expect(controller.params['colorScheme'], palette);
        expect(panel, findsOneWidget);
      }
    });

    testWidgets(
      'rail pointer follows the visible trigger and detaches on scroll',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(667, 320);
        addTearDown(tester.view.reset);
        await rendererSettings.setViewerToolOrder([
          ViewerTool.palette,
          ...rendererSettings.viewerToolOrder
              .where((t) => t != ViewerTool.palette),
        ]);
        await openPicker(
          tester,
          locale: const Locale('ar'),
          theme: ThemeData.light(),
        );
        final pointer = find.byKey(const Key('viewerPanelPointer'));
        expect(
          tester.getCenter(pointer).dy,
          closeTo(tester.getCenter(trigger).dy, 1),
        );
        expect(
          tester.getRect(panel).right,
          lessThan(tester.getRect(trigger).left),
        );
        await tester.drag(trigger, const Offset(0, -500));
        await tester.pumpAndSettle();
        expect(trigger.hitTestable(), findsNothing);
        expect(panel, findsNothing);
      },
    );

    for (final size in const [Size(411, 914), Size(360, 640)]) {
      testWidgets('palette strip leaves at least 64% of $size visible',
          (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        await openPicker(tester, theme: AppTheme.dark);

        final top = tester.getTopLeft(panel).dy;
        final pointer = find.byKey(const Key('viewerPanelPointer'));
        expect(tester.getCenter(pointer).dx,
            closeTo(tester.getCenter(trigger).dx, 1));
        expect(tester.getCenter(pointer).dy, tester.getRect(panel).bottom);
        expect(tester.getBottomLeft(pointer).dy,
            lessThan(tester.getTopLeft(trigger).dy));
        expect(top.round(), greaterThanOrEqualTo((size.height * 0.64).round()),
            reason: 'panel top at y=$top on $size');
      });
    }

    final nextPalette = find.byKey(const Key('viewerColorCycleButton'));

    for (final size in const [Size(390, 844), Size(360, 800)]) {
      testWidgets('compact Color shows all of Next palette on $size', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        await openPicker(tester, theme: AppTheme.dark);
        final bounds = tester.getRect(panel);
        expect(bounds.top, greaterThanOrEqualTo(size.height * .64));
        expectInside(tester.getRect(nextPalette), bounds);
        expect(tester.getSize(nextPalette).height, 48);
        expect(nextPalette.hitTestable(), findsOneWidget);
      });
    }

    for (final (size, scale) in const [
      (Size(360, 640), 1.0),
      (Size(390, 844), 2.0),
    ]) {
      testWidgets('compact Color actions scroll on $size at ${scale}x', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        controller.selectModule(
          registry.byId('chromatic_arachnid_lattice'),
          animate: false,
        );
        await openPicker(tester, theme: AppTheme.dark, textScale: scale);
        await tester.drag(row, const Offset(-20000, 0));
        await tester.pumpAndSettle();
        expect(choice(63).hitTestable(), findsOneWidget);
        await tester.ensureVisible(nextPalette);
        await tester.pumpAndSettle();
        expectInside(tester.getRect(nextPalette), tester.getRect(panel));
        final before = controller.params['colorScheme'];
        await tester.tap(nextPalette);
        await tester.pumpAndSettle();
        expect(controller.params['colorScheme'], isNot(before));
        final offset = find.byKey(const Key('paletteOffset'));
        await tester.ensureVisible(offset);
        await tester.pumpAndSettle();
        expect(offset.hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    void setPhone(WidgetTester tester, Size size) {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.view.viewPadding = const FakeViewPadding(top: 49, bottom: 48);
      tester.view.padding = tester.view.viewPadding;
      addTearDown(tester.view.reset);
    }

    for (final keyboard in [false, true]) {
      testWidgets(
        'expanded Color fits Next palette via ${keyboard ? 'keyboard' : 'handle'}',
        (tester) async {
          setPhone(tester, const Size(384, 832));
          if (keyboard) {
            SharedPreferences.setMockInitialValues({
              'accessibility_large_targets': true,
              'accessibility_reduced_motion': true,
            });
          }
          await openPicker(
            tester,
            theme: keyboard
                ? AppTheme.dark.copyWith(visualDensity: VisualDensity.compact)
                : AppTheme.dark,
          );
          expect(find.byKey(const Key('paletteOffset')), findsNothing);
          final compact = tester.getRect(panel);
          if (keyboard) {
            await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
            await tester.sendKeyEvent(LogicalKeyboardKey.tab);
            await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
            await tester.pumpAndSettle();
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          } else {
            await tester.drag(
              find.byKey(const Key('viewerPanelHandle')),
              const Offset(0, -60),
            );
          }
          await tester.pumpAndSettle();
          expect(find.byTooltip('Collapse').hitTestable(), findsOneWidget);
          final expanded = tester.getRect(panel);
          expect(expanded.bottom, compact.bottom);
          expectInside(tester.getRect(nextPalette), expanded);
          expect(
            tester.getSize(nextPalette).height,
            greaterThanOrEqualTo(keyboard ? 56 : 48),
          );
          expect(
            expanded.bottom - tester.getRect(nextPalette).bottom,
            inInclusiveRange(0, 16),
          );
          if (!keyboard) {
            // The area released by the panel must also pass gestures through.
            final pan = controller.view.pan;
            await tester.dragFrom(
              expanded.topCenter - const Offset(0, 80),
              const Offset(60, 20),
            );
            await tester.pumpAndSettle();
            expect(controller.view.pan, isNot(pan));
            expect(panel, findsOneWidget);
          } else {
            await tester.sendKeyEvent(LogicalKeyboardKey.enter);
            await tester.pumpAndSettle();
            expect(tester.getRect(panel), compact);
          }
        },
      );
    }

    for (final (size, scale) in const [
      (Size(384, 832), 1.0),
      (Size(320, 568), 2.0),
      (Size(832, 384), 2.0),
    ]) {
      testWidgets(
        'expanded Color keeps shift and canvas usable at ${scale}x on $size',
        (tester) async {
          setPhone(tester, size);
          controller.selectModule(
            registry.byId('chromatic_arachnid_lattice'),
            animate: false,
          );
          await openPicker(tester, theme: AppTheme.dark, textScale: scale);
          await tester.tap(find.byTooltip('Expand'));
          await tester.pumpAndSettle();
          final bounds = tester.getRect(panel);
          expectInside(
            bounds,
            Rect.fromLTRB(0, 49, size.width, size.height - 48),
          );
          final close = find.byTooltip('Close');
          final closeBounds = tester.getRect(close);
          await tester.drag(row, const Offset(-20000, 0));
          await tester.pumpAndSettle();
          final label = find.descendant(
            of: choice(63),
            matching: find.byType(Text),
          );
          expectInside(tester.getRect(label), tester.getRect(choice(63)));
          expect(label.hitTestable(), findsOneWidget);

          final offset = find.byKey(const Key('paletteOffset'));
          expect(tester.getSize(offset).height, greaterThanOrEqualTo(48));
          if (scale == 1) {
            final shiftRow = find
                .ancestor(of: offset, matching: find.byType(Row))
                .first;
            expect(
              bounds.bottom - tester.getRect(shiftRow).bottom,
              inInclusiveRange(0, 16),
            );
          }
          final before = controller.params['paletteShift'];
          await tester.ensureVisible(offset);
          await tester.pumpAndSettle();
          expect(offset.hitTestable(), findsOneWidget);
          await tester.tap(offset);
          await tester.pumpAndSettle();
          expect(controller.params['paletteShift'], isNot(before));
          final scheme = controller.params['colorScheme'] as int;
          await tester.ensureVisible(nextPalette);
          await tester.pumpAndSettle();
          await tester.tap(nextPalette);
          await tester.pumpAndSettle();
          expect(controller.params['colorScheme'], scheme + 1);
          if (size.width > size.height) {
            final pan = controller.view.pan;
            await tester.dragFrom(
              size.center(Offset.zero),
              const Offset(60, 20),
            );
            await tester.pumpAndSettle();
            expect(controller.view.pan, isNot(pan));
            expect(panel, findsOneWidget);
          }
          expect(tester.getRect(close), closeBounds);
          await tester.tap(close);
          await tester.pumpAndSettle();
          expect(panel, findsNothing);
          final focusable = find.descendant(
            of: trigger,
            matching: find.byType(FocusableActionDetector),
          );
          expect(Focus.of(tester.element(focusable)).hasFocus, isTrue);
          expect(tester.takeException(), isNull);
        },
      );
    }

    testWidgets('Color panel keeps Close and title pinned during a drag', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(411, 914));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(await buildTestWidget());
      await tester.pumpAndSettle();
      await tester.ensureVisible(trigger);
      await tester.longPress(trigger);
      await tester.pumpAndSettle();
      final title = find.text('Color Scheme');
      final close = find.byTooltip('Close');
      final titleBounds = tester.getRect(title);
      final closeBounds = tester.getRect(close);

      await tester.drag(row, const Offset(-20000, 0));
      await tester.pumpAndSettle();
      expect(choice(63).hitTestable(), findsOneWidget);
      expectInside(tester.getRect(choice(63)), tester.getRect(row));
      expect(tester.getRect(title), titleBounds);
      expect(tester.getRect(close), closeBounds);
      expect(title.hitTestable(), findsOneWidget);
      expect(close.hitTestable(), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      expect(row, findsNothing);
    });

    Future<Finder> showSeededColorButton(WidgetTester tester, String id) async {
      await tester.binding.setSurfaceSize(const Size(1200, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      controller.selectModule(registry.byId(id), animate: false);
      await tester.pumpWidget(
        await buildTestWidget(quickPaletteRandom: Random(577)),
      );
      await tester.pumpAndSettle();
      final button = find.byKey(const ValueKey('viewerPaletteButton'));
      expect(button.hitTestable(), findsOneWidget);
      return button;
    }

    for (final id in selectedPaletteModules) {
      testWidgets('picker recolors the opening frame of $id', (tester) async {
        final button = await showSeededColorButton(tester, id);
        expect(controller.params['colorScheme'], 0);
        await tester.longPress(button);
        await tester.pumpAndSettle();
        await tester.tap(choice(1));
        await tester.pumpAndSettle();
        final selected = controller.params['colorScheme'];
        expect(selected, 1);
        final module = controller.module;
        final changed = await tester.runAsync(() async {
          final program = await paletteProgram(module);
          final before = await openingFrame(module, program, 0);
          final after = await openingFrame(module, program, selected as int);
          return changedForeground(before, after);
        });
        expect(changed, greaterThan(100));
      });
    }

    testWidgets('Color enters the calm list and reaches every entry', (
      tester,
    ) async {
      final calmSchemes = calmQuickPaletteIndices.toSet();
      final color = await showSeededColorButton(tester, 'mandelbrot');
      expect(controller.params['colorScheme'], 19);
      await tester.tap(color);
      expect(controller.params['colorScheme'], isIn(calmSchemes));
      expect(controller.params['colorScheme'], isNot(19));
      // A restored scheme outside the calm list can still enter it.
      controller.updateParam('colorScheme', 1);
      expect(1, isNot(isIn(calmSchemes)));
      var current = controller.params['colorScheme'];
      final reached = <Object?>{};
      for (var i = 0; i < 200; i++) {
        await tester.tap(color);
        final next = controller.params['colorScheme'];
        expect(next, isIn(calmSchemes), reason: 'quick press ${i + 1}');
        expect(next, isNot(current));
        reached.add(next);
        current = next;
      }
      expect(reached, calmSchemes);
      await tester.pumpAndSettle();
      expect(row, findsNothing);
    });

    testWidgets('Color still reaches all four module-local palettes', (
      tester,
    ) async {
      final color = await showSeededColorButton(tester, 'ulam_spiral');
      final reached = <Object?>{};
      for (var i = 0; i < 40; i++) {
        final current = controller.params['colorScheme'];
        await tester.tap(color);
        final next = controller.params['colorScheme'];
        expect(next, isNot(current));
        reached.add(next);
      }
      expect(reached, {0, 1, 2, 3});
      await tester.pumpAndSettle();
    });

    for (final id in ['mandelbrot_tex', 'julia']) {
      testWidgets('Color is unrestricted for the $id palette sampler', (
        tester,
      ) async {
        final color = await showSeededColorButton(tester, id);
        if (id == 'julia') {
          // This zoom selects the texture-sampling perturbation shader.
          controller.updateView(controller.view.copyWith(zoom: 1e7));
          await tester.pumpAndSettle();
        }
        final reached = <Object?>{};
        for (var i = 0; i < 40; i++) {
          await tester.tap(color);
          reached.add(controller.params['colorScheme']);
        }
        expect(reached.difference(calmQuickPaletteIndices.toSet()), isNotEmpty);
        await tester.pumpAndSettle();
      });
    }

    testWidgets('Color panel Next palette advances from index 1 to index 2', (
      tester,
    ) async {
      await showSeededColorButton(tester, 'mandelbrot');
      controller.updateParam('colorScheme', 1);
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], 1);
      await tester.ensureVisible(trigger);
      await tester.longPress(trigger);
      await tester.pumpAndSettle();
      final next = find.byKey(const ValueKey('viewerColorCycleButton'));
      await tester.ensureVisible(next);
      await tester.pumpAndSettle();
      await tester.tap(next);
      expect(controller.params['colorScheme'], 2);
      await tester.pumpAndSettle();
    });

    testWidgets('normal initial selection retains visible title and close',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 720));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await openPicker(tester, theme: AppTheme.dark);
      expect(find.text('Color Scheme').hitTestable(), findsOneWidget);
      expect(find.byIcon(Icons.close_rounded).hitTestable(), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded).hitTestable(),
          findsOneWidget);
      final initialScheme = controller.params['colorScheme'] as int;
      final otherScheme = initialScheme == 0 ? 1 : initialScheme - 1;
      final selected = tester.widget<AnimatedContainer>(find.descendant(
          of: choice(initialScheme), matching: find.byType(AnimatedContainer)));
      await tester.scrollUntilVisible(
          choice(otherScheme), initialScheme == 0 ? 100 : -100,
          scrollable: scrollable);
      await tester.pumpAndSettle();
      final unselected = tester.widget<AnimatedContainer>(find.descendant(
          of: choice(otherScheme), matching: find.byType(AnimatedContainer)));
      final selectedDecoration = selected.decoration! as BoxDecoration;
      final unselectedDecoration = unselected.decoration! as BoxDecoration;
      expect(
          selectedDecoration.color, AppTheme.dark.colorScheme.primaryContainer);
      expect((selectedDecoration.border! as Border).top.color,
          AppTheme.dark.colorScheme.primary);
      expect((unselectedDecoration.border! as Border).top.color,
          Colors.transparent,
          reason: 'Unselected outlines must not overwhelm the selected state');
    });

    testWidgets('opens with a deep selected palette visible', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      controller.updateParam('colorScheme', 63);

      await openPicker(tester);

      expect(choice(63).hitTestable(), findsOneWidget);
      expectInside(tester.getRect(choice(63)), tester.getRect(row));
    });

    testWidgets(
        'desktop picker reveals a middle selection inside its capped panel',
        (tester) async {
      const size = Size(1440, 900);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.binding.setSurfaceSize(size);
      addTearDown(() async {
        tester.view.reset();
        await tester.binding.setSurfaceSize(null);
      });
      controller.updateParam('colorScheme', 31);
      await openPicker(tester, theme: AppTheme.dark);
      expect(choice(31).hitTestable(), findsOneWidget);
      expectInside(tester.getRect(choice(31)), tester.getRect(row));
    });
    testWidgets('panel and selection follow the active color system',
        (tester) async {
      await openPicker(tester, theme: AppTheme.highContrast);

      expect(tester.widget<Material>(panel).color, HighContrastColors.surface);

      final selectedIcon = tester.widget<Icon>(
        find.byIcon(Icons.check_circle_rounded),
      );
      expect(selectedIcon.color, HighContrastColors.primary);
    });

    testWidgets('Jarratt previews Palette 21 without a cyclic status', (
      tester,
    ) async {
      setPhone(tester, const Size(384, 832));
      controller.selectModule(registry.byId('jarratt'), animate: false);
      controller.updateParam('colorScheme', 20);
      await openPicker(tester);
      final tile = choice(20);
      expect(
        find.descendant(of: tile, matching: find.text('Palette 21')),
        findsOneWidget,
      );
      final data = tester.getSemantics(tile).getSemanticsData();
      expect(data.value, isEmpty);
      expect(data.flagsCollection.isSelected, Tristate.isTrue);
      final box = tester.widget<DecoratedBox>(swatch(tile));
      final preview =
          (box.decoration as BoxDecoration).gradient! as LinearGradient;
      expect(preview.colors, [
        for (var i = 0; i < 12; i++)
          shaderPaletteColor(ShaderPalette.palette, 20, i / 11),
      ]);
    });

    testWidgets(
      'unknown shader shows an unavailable but selectable Palette 21',
      (tester) async {
        controller.selectModule(registry.byId('buffalo_julia'), animate: false);
        controller.updateParam('colorScheme', 21);
        await openPicker(tester);
        final tile = choice(20);
        expect(swatch(tile), findsNothing);
        expect(
          find.descendant(
            of: tile,
            matching: find.byIcon(Icons.palette_outlined),
          ),
          findsOneWidget,
        );
        final data = tester.getSemantics(tile).getSemanticsData();
        expect(data.label, 'Palette 21');
        expect(data.hint, 'Palette preview unavailable');
        expect(data.value, isEmpty);
        await tester.tap(tile);
        await tester.pumpAndSettle();
        expect(controller.params['colorScheme'], 20);
        expect(
          tester
              .getSemantics(tile)
              .getSemanticsData()
              .flagsCollection
              .isSelected,
          Tristate.isTrue,
        );
      },
    );

    testWidgets('Julia switches to authored stops on its deep sampler path',
        (tester) async {
      controller.selectModule(registry.byId('julia'), animate: false);
      controller.updateParam('colorScheme', 20);
      await openPicker(tester);
      expect(find.text('Palette 21'), findsOneWidget);
      controller.updateView(controller.view.copyWith(zoom: 1e7));
      await tester.pumpAndSettle();
      expect(find.text('Blue / Magenta (21)'), findsOneWidget);
      final box = tester.widget<DecoratedBox>(swatch(choice(20)));
      final gradient = (box.decoration as BoxDecoration).gradient! as LinearGradient;
      expect(gradient.colors, [
        for (final stop in paletteService.paletteAtIndex(20).stops) stop.color,
      ]);
    });

    testWidgets('previews preserve authored palette stop positions',
        (tester) async {
      controller.selectModule(registry.byId('mandelbrot_tex'), animate: false);
      controller.updateParam('colorScheme', 0);
      await openPicker(tester);

      final fireSwatch = tester.widget<DecoratedBox>(swatch(choice(0)));
      final firePreview =
          (fireSwatch.decoration as BoxDecoration).gradient! as LinearGradient;

      expect(firePreview.stops, [0.0, 0.35, 0.7, 1.0]);
    });

    for (final (language, status) in [
      ('en', 'Non-cyclic'),
      ('es', 'No cíclica'),
    ]) {
      testWidgets('announces built-in cyclic status ($language)', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        controller.selectModule(
          registry.byId('mandelbrot_tex'),
          animate: false,
        );
        controller.updateParam('colorScheme', 0);
        await openPicker(tester, locale: Locale(language));
        final fire = tester.getSemantics(choice(0)).getSemanticsData();
        semantics.dispose();
        expect(fire.value, status);
        expect(fire.flagsCollection.isSelected, Tristate.isTrue);
      });
    }

    testWidgets('marks exactly one palette as selected for screen readers',
        (tester) async {
      final handle = tester.ensureSemantics();
      controller.updateParam('colorScheme', 13);
      await openPicker(tester);
      final target = choice(14);
      await tester.scrollUntilVisible(target, 150, scrollable: scrollable);
      await tester.pump();
      await tester.tap(target);
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], 14);
      expect(row, findsOneWidget);

      final selected = <String>[];
      void walk(SemanticsNode node) {
        if (!node.isMergedIntoParent) {
          final data = node.getSemanticsData();
          if (data.flagsCollection.isSelected == Tristate.isTrue) {
            selected.add(data.label);
          }
        }
        node.visitChildren((child) {
          walk(child);
          return true;
        });
      }

      // Semantics live on this pipeline owner; rootPipelineOwner.semanticsOwner
      // is null in a widget test. Matches test/a11y/semantics/.
      // ignore: deprecated_member_use
      walk(tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!);

      // The active palette is otherwise signalled only by a check icon and a
      // border colour, neither of which reaches a screen reader.
      expect(
        selected,
        hasLength(1),
        reason: 'the active palette carries no selected state',
      );
      final label = find.descendant(of: target, matching: find.byType(Text));
      expect(selected.single, tester.widget<Text>(label).data);
      handle.dispose();
    });

    for (final locale in const [
      Locale('en'), Locale('es'), Locale('de'), Locale('ar'),
    ]) {
      for (final size in const [
        Size(320, 480),
        Size(320, 568),
        Size(411, 914),
        Size(568, 320),
        Size(1280, 720)
      ]) {
        for (final scale in [1.0, 2.0, 3.0]) {
          testWidgets(
              'full palette labels fit ${size.width}x${size.height} ${scale}x $locale',
              (tester) async {
            tester.view.devicePixelRatio = 1;
            tester.view.physicalSize = size;
            tester.view.viewPadding = switch (size) {
              const Size(320, 480) =>
                const FakeViewPadding(top: 24, bottom: 48),
              const Size(320, 568) => const FakeViewPadding(bottom: 34),
              const Size(568, 320) =>
                const FakeViewPadding(left: 30, top: 24, right: 30, bottom: 48),
              _ => const FakeViewPadding(),
            };
            tester.view.padding = tester.view.viewPadding;
            addTearDown(tester.view.reset);
            controller.updateParam('colorScheme', 13);
            await openPicker(tester,
                textScale: scale, locale: locale, theme: AppTheme.highContrast);
            if (scale == 1 && size.width < size.height) {
              final top = tester.getTopLeft(panel).dy;
              expect(top, greaterThanOrEqualTo(size.height * 0.64 - 0.01));
            }
            final position = tester.state<ScrollableState>(scrollable).position;
            expect(position.axis, Axis.horizontal);
            expectInside(tester.getRect(choice(13)), tester.getRect(row));
            position.jumpTo(0);
            await tester.pumpAndSettle();
            for (var value = 0; value < 64; value++) {
              final tile = choice(value);
              await tester.scrollUntilVisible(tile, 150,
                  scrollable: scrollable);
              await tester.pump();
              final label =
                  find.descendant(of: tile, matching: find.byType(Text));
              final bounds = tester.getRect(tile);
              expectInside(bounds, tester.getRect(row));
              expectInside(tester.getRect(label), bounds);
              expect(tester.getSize(swatch(tile)).height, greaterThan(0));
              expect(bounds.width, greaterThanOrEqualTo(48));
              expect(bounds.height, greaterThanOrEqualTo(48));
              expect(tester.widget<Text>(label).maxLines, isNull,
                  reason: 'palette names must not be ellipsized');
              final paragraph = tester.renderObject<RenderParagraph>(label);
              final text = tester.widget<Text>(label).data!;
              if (value >= 4) {
                final prefix = switch (locale.languageCode) {
                  'ar' => 'لوحة الألوان',
                  'es' => 'Paleta',
                  _ => 'Palette',
                };
                expect(text, '$prefix ${value + 1}');
              }
              for (final word in RegExp(r'\S+').allMatches(text)) {
                final boxes = paragraph.getBoxesForSelection(TextSelection(
                    baseOffset: word.start, extentOffset: word.end));
                expect(boxes, isNotEmpty, reason: 'Missing word in $text');
                if (value == 13) {
                  expect(boxes, hasLength(1),
                      reason: 'No mid-word breaks in $text');
                }
                for (final box in boxes) {
                  expectInside(box.toRect(), Offset.zero & paragraph.size);
                }
              }
            }
            expect(choice(63).hitTestable(), findsOneWidget);
            expect(
                find.byIcon(Icons.close_rounded).hitTestable(), findsOneWidget);
            expect(tester.takeException(), isNull);
          });
        }
      }
    }

    testWidgets('selecting a palette updates the controller and actual preview',
        (tester) async {
      controller.selectModule(registry.byId('mandelbrot_tex'), animate: false);
      controller.updateParam('colorScheme', 13);
      await openPicker(tester);
      final target = find.byKey(const ValueKey('paletteChoice14'));
      await tester.scrollUntilVisible(target, 150,
          scrollable: find.descendant(
              of: find.byKey(const ValueKey('palettePickerScroll')),
              matching: find.byType(Scrollable)));
      await tester.pump();
      await tester.tap(target);
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], 14);
      expect(find.descendant(of: target, matching: find.text('Magenta / Red (15)')),
          findsOneWidget);
      final palette = paletteService.paletteAtIndex(14);
      final preview = tester
          .widgetList<DecoratedBox>(
              find.descendant(of: target, matching: find.byType(DecoratedBox)))
          .map((box) => box.decoration)
          .whereType<BoxDecoration>()
          .map((d) => d.gradient)
          .whereType<LinearGradient>()
          .single;
      expect(preview.colors,
          [for (final stop in palette.stops) Color(stop.colorArgb)]);
      expect(preview.stops, [for (final stop in palette.stops) stop.position]);
      expect(
          find.descendant(
              of: target, matching: find.byIcon(Icons.check_circle_rounded)),
          findsOneWidget);
    });

    testWidgets(
        'every indexed preview uses actual stops and final palette is selectable',
        (tester) async {
      controller.selectModule(registry.byId('mandelbrot_tex'), animate: false);
      await tester.binding.setSurfaceSize(const Size(320, 720));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await openPicker(tester, textScale: 3, locale: const Locale('es'));
      tester.state<ScrollableState>(scrollable).position.jumpTo(0);
      await tester.pumpAndSettle();
      for (var i = 0; i < 64; i++) {
        final tile = find.byKey(ValueKey('paletteChoice$i'));
        await tester.scrollUntilVisible(tile, 150,
            maxScrolls: 100,
            scrollable: find.descendant(
                of: find.byKey(const ValueKey('palettePickerScroll')),
                matching: find.byType(Scrollable)));
        final preview = tester
            .widgetList<DecoratedBox>(
                find.descendant(of: tile, matching: find.byType(DecoratedBox)))
            .map((box) => box.decoration)
            .whereType<BoxDecoration>()
            .map((d) => d.gradient)
            .whereType<LinearGradient>()
            .single;
        final palette = paletteService.paletteAtIndex(i);
        expect(preview.colors,
            [for (final stop in palette.stops) Color(stop.colorArgb)],
            reason: 'actual preview $i');
        expect(
            preview.stops, [for (final stop in palette.stops) stop.position]);
      }
      final finalTile = find.byKey(const ValueKey('paletteChoice63'));
      await tester.ensureVisible(finalTile);
      await tester.pumpAndSettle();
      expect(finalTile.hitTestable(), findsOneWidget);
      await tester.tap(finalTile);
      await tester.pumpAndSettle();
      expect(controller.params['colorScheme'], 63);
      expect(
          find.descendant(
              of: finalTile, matching: find.byIcon(Icons.check_circle_rounded)),
          findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    for (final language in ['en', 'es']) {
      testWidgets('short landscape retains final palette and close ($language)',
          (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(568, 320);
        tester.view.viewPadding =
            const FakeViewPadding(left: 30, top: 24, bottom: 48, right: 30);
        tester.view.padding = tester.view.viewPadding;
        addTearDown(tester.view.reset);
        controller.updateParam('colorScheme', 63);
        await openPicker(tester,
            textScale: 3,
            locale: Locale(language),
            theme: AppTheme.highContrast);
        final finalTile = choice(63);
        expect(finalTile.hitTestable(), findsOneWidget);
        expectInside(tester.getRect(finalTile), tester.getRect(row));
        final label =
            find.descendant(of: finalTile, matching: find.byType(Text));
        expectInside(tester.getRect(label), tester.getRect(finalTile));
        final check = find.descendant(
            of: finalTile, matching: find.byIcon(Icons.check_circle_rounded));
        expect(check.hitTestable(), findsOneWidget);
        expectInside(tester.getRect(check), tester.getRect(swatch(finalTile)));
        controller.updateParam('colorScheme', 0);
        await tester.pumpAndSettle();
        await tester.tap(finalTile);
        await tester.pumpAndSettle();
        expect(controller.params['colorScheme'], 63);
        final close = find.byIcon(Icons.close_rounded);
        expect(close.hitTestable(), findsOneWidget);
        expect(
            tester
                .getSize(find
                    .ancestor(of: close, matching: find.byType(GestureDetector))
                    .first)
                .height,
            greaterThanOrEqualTo(48));
        await tester.tap(close);
        await tester.pumpAndSettle();
        expect(row, findsNothing);
        expect(tester.takeException(), isNull);
      });
    }

    for (final (id, max, label, locale) in const [
      ('mandelbox', 8, 'Sculptural', Locale('en')),
      ('mandelbulb', 4, 'Escultural', Locale('es')),
    ]) {
      testWidgets('$id picker keeps every legacy choice alongside $label',
          (tester) async {
        await tester.binding.setSurfaceSize(const Size(1200, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        controller.selectModule(registry.byId(id), animate: false);
        controller.updateParam('colorScheme', 2);
        await openPicker(tester, locale: locale);

        tester.state<ScrollableState>(scrollable).position.jumpTo(0);
        await tester.pumpAndSettle();
        for (var value = 0; value <= max; value++) {
          await tester.scrollUntilVisible(choice(value), 150,
              scrollable: scrollable);
          await tester.pump();
          expect(choice(value).hitTestable(), findsOneWidget);
        }
        expect(choice(max + 1), findsNothing);
        final sculpture = choice(max);
        expect(find.descendant(of: sculpture, matching: find.text(label)),
            findsOneWidget);
        expect(
          find.descendant(
              of: sculpture, matching: find.byIcon(Icons.palette_outlined)),
          findsOneWidget,
          reason: 'Sculptural is not a global palette swatch',
        );
        await tester.tap(sculpture);
        await tester.pumpAndSettle();
        expect(controller.params['colorScheme'], max);
        await tester.scrollUntilVisible(choice(2), -150,
            scrollable: scrollable);
        await tester.pump();
        await tester.tap(choice(2));
        await tester.pumpAndSettle();
        expect(controller.params['colorScheme'], 2);
        expect(
            find.descendant(
                of: choice(2),
                matching: find.byIcon(Icons.check_circle_rounded)),
            findsOneWidget);
      });

      testWidgets('$id palette randomization uses the module-local range',
          (tester) async {
        await tester.binding.setSurfaceSize(const Size(1200, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        controller.selectModule(registry.byId(id), animate: false);
        await tester.pumpWidget(await buildTestWidget());
        await tester.pumpAndSettle();
        final palette = find.byKey(const ValueKey('viewerPaletteButton'));
        expect(palette.hitTestable(), findsOneWidget);
        for (final start in [2, max]) {
          final results = <Object?>{};
          // Sample fixed starts: starting from max must not just wrap to 0,
          // and starting from a legacy ID must not always choose Sculptural.
          for (var draw = 0; draw < 24; draw++) {
            controller.updateParam('colorScheme', start);
            await tester.tap(palette);
            final result = controller.params['colorScheme'];
            expect(result, inInclusiveRange(0, max));
            expect(result, isNot(start));
            results.add(result);
          }
          expect(results.length, greaterThan(1));
        }
        await tester.pumpAndSettle();
      });
    }

    testWidgets('missing palette service does not invent a gradient',
        (tester) async {
      controller.selectModule(registry.byId('mandelbrot_tex'), animate: false);
      paletteService.dispose();
      paletteDisposed = true;
      await openPicker(tester);
      final gradients = tester
          .widgetList<DecoratedBox>(find.descendant(
              of: find.byKey(const ValueKey('palettePickerScroll')),
              matching: find.byType(DecoratedBox)))
          .map((box) => box.decoration)
          .whereType<BoxDecoration>()
          .map((d) => d.gradient)
          .whereType<LinearGradient>();
      expect(gradients, isEmpty);
      expect(
        tester
            .widgetList<Semantics>(
              find.descendant(of: row, matching: find.byType(Semantics)),
            )
            .where((node) => node.properties.selected != null)
            .every((node) => node.properties.value == null),
        isTrue,
      );
      expect(find.byIcon(Icons.palette_outlined), findsWidgets);
      expect(
          tester
              .widgetList<Semantics>(find.descendant(
                  of: find.byKey(const ValueKey('palettePickerScroll')),
                  matching: find.byType(Semantics)))
              .any((node) =>
                  node.properties.hint == 'Palette preview unavailable'),
          isTrue);
    });

    for (final scale in const [1.0, 1.5, 2.0, 3.0]) {
      testWidgets('picker strip survives a ${scale}x text scale',
          (tester) async {
        await tester.binding.setSurfaceSize(const Size(360, 640));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await expectNoOverflow(
          () => openPicker(tester, textScale: scale),
          reason: 'at $scale x',
        );
        expectInside(
            tester.getRect(choice(controller.params['colorScheme'] as int)),
            tester.getRect(row));
      });
    }
  });
}
