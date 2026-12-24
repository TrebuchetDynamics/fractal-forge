import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_view_controls.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/toolbar_panel_harness.dart';

void main() {
  Future<void> pumpToolbar(
    WidgetTester tester, {
    VoidCallback? onControls,
    VoidCallback? onPalette,
    VoidCallback? onRandom,
    VoidCallback? onRandomize,
    VoidCallback? onRandomizePalette,
    VoidCallback? onPlay,
    VoidCallback? onPrevious,
    VoidCallback? onFourier,
    Locale locale = const Locale('en'),
    Size size = const Size(360, 780),
    bool debug = false,
    Color artwork = Colors.black,
    VoidCallback? onCanvas,
    bool largeTargets = false,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 48);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetPadding);
    addTearDown(tester.view.resetViewPadding);
    SharedPreferences.setMockInitialValues({
      'accessibility_reduced_motion': true,
      'accessibility_large_targets': largeTargets,
      'accessibility_zoom_buttons': largeTargets,
    });
    final accessibility = await AccessibilityService.create();
    final fractal = FractalController(ModuleRegistry());
    final explore = AutoExploreService(controller: fractal);
    // Reduced motion must show the controls before the entrance advances.
    final animation = AnimationController(vsync: tester);
    addTearDown(() {
      animation.dispose();
      explore.dispose();
      fractal.dispose();
      accessibility.dispose();
    });
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AccessibilityService>.value(
            value: accessibility,
          ),
          ChangeNotifierProvider<AutoExploreService>.value(value: explore),
        ],
        child: MaterialApp(
          locale: locale,
          theme: AppTheme.dark,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: RepaintBoundary(
              key: const Key('art'),
              child: Stack(
                children: [
                  Positioned.fill(child: ColoredBox(color: artwork)),
                  Positioned.fill(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onCanvas,
                      onPanStart: (_) => onCanvas?.call(),
                    ),
                  ),
                  ToolbarPanelHarness(
                    (host) => FractalViewControls(
                      panels: host,
                      fabController: animation,
                      canGoPreviousFractal: true,
                      isExporting: false,
                      showFractalReport: debug,
                      showDebugReportShortcut: debug,
                      kaleidoscopeEnabled: false,
                      looperPlaying: false,
                      fourierEnabled: false,
                      textOverlayEnabled: false,
                      commands: ViewerCommands(
                        motion: ViewerMotionCommands(
                          toggleLooper: onPlay ?? () {},
                          openLooper: () {},
                          toggleFourier: onFourier ?? () {},
                          openFourierSettings: () {},
                        ),
                        presentation: ViewerPresentationCommands(
                          openControls: onControls ?? () {},
                          randomizeParams: onRandomize ?? () {},
                          openRandomFractal: onRandom ?? () {},
                          toggleFullscreen: () {},
                          cycleColorScheme: () {},
                          openPalettePicker: onPalette ?? () {},
                          toggleKaleidoscope: () {},
                          openKaleidoscopeSettings: () {},
                          toggleTextOverlay: () {},
                          editTextOverlay: () {},
                          randomizePalette: onRandomizePalette ?? () {},
                          previousFractal: onPrevious ?? () {},
                        ),
                        share: ViewerShareCommands(
                          openExport: () {},
                          reportFractal: () {},
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder cue(AxisDirection direction) => find.byKey(ValueKey(direction));

  for (final rtl in [false, true]) {
    testWidgets('measured cues follow both swipe directions, RTL=$rtl', (
      tester,
    ) async {
      void unexpected() =>
          fail('swiping Edit must cancel both actions and canvas input');
      await pumpToolbar(
        tester,
        locale: Locale(rtl ? 'ar' : 'en'),
        onRandomize: unexpected,
        onControls: unexpected,
        onCanvas: unexpected,
      );
      final forward = rtl ? AxisDirection.left : AxisDirection.right;
      final back = flipAxisDirection(forward);
      final strip = find.byKey(const Key('viewerToolbarScroll'));
      expect(cue(forward), findsOneWidget);
      expect(cue(back), findsNothing);
      expect(
        tester.getRect(cue(forward)).overlaps(tester.getRect(strip)),
        isFalse,
      );
      final step = Offset(rtl ? 32 : -32, 0);
      final drag = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('viewerControlsButton'))),
      );
      await drag.moveBy(step);
      await drag.moveBy(step);
      await tester.pump(const Duration(milliseconds: 700));
      final fade = tester.widget<AnimatedOpacity>(
        find.ancestor(of: cue(forward), matching: find.byType(AnimatedOpacity)),
      );
      expect(fade.opacity, 0);
      expect(fade.duration, Duration.zero);
      await drag.up();
      await tester.pumpAndSettle();
      expect(cue(forward), findsOneWidget);
      expect(cue(back), findsOneWidget);
      await tester.drag(strip, step * 6);
      await tester.pumpAndSettle();
      expect(cue(back), findsOneWidget);
      expect(cue(forward), findsNothing);
      expect(
        find.byKey(const Key('viewerTextOverlayFab')).hitTestable(),
        findsOneWidget,
      );
      await tester.drag(strip, step * -6);
      await tester.pumpAndSettle();
      expect(cue(forward), findsOneWidget);
      expect(cue(back), findsNothing);
      tester.view.physicalSize = const Size(1024, 768);
      await tester.pumpAndSettle();
      expect(cue(forward), findsNothing);
      expect(cue(back), findsNothing);
    });
  }

  testWidgets('only a live secondary command paints inside its circle', (
    tester,
  ) async {
    await pumpToolbar(tester, debug: true);
    for (final key in [
      'viewerControlsButton',
      'viewerPreviousFractalButton',
      'viewerDebugReportButton',
    ]) {
      final tool = find.byKey(Key(key));
      final mark = find.descendant(
        of: tool,
        matching: find.byKey(const Key('viewerHoldMark')),
      );
      if (key == 'viewerControlsButton') {
        final dot = tester.getRect(mark);
        final icon = tester.getRect(
          find.descendant(of: tool, matching: find.byType(Icon)),
        );
        expect(dot.overlaps(icon), isFalse);
        expect(
          (dot.center - icon.center).distance + dot.width / 2,
          lessThan(18),
        );
      } else {
        expect(mark, findsNothing);
      }
    }
  });

  testWidgets('ten 48px targets respond to trackpad in both directions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: SizedBox(
            width: 360,
            height: 48,
            child: ViewerToolbarStrip(
              axis: Axis.horizontal,
              reducedMotion: false,
              buttons: List.generate(
                10,
                (i) => SizedBox.square(
                  key: ValueKey(i),
                  dimension: 48,
                  child: const ColoredBox(color: Colors.black),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final strip = find.byKey(const Key('viewerToolbarScroll'));
    expect(cue(AxisDirection.right), findsOneWidget);
    expect(cue(AxisDirection.left), findsNothing);
    await tester.trackpadFling(strip, const Offset(-180, 0), 400);
    await tester.pumpAndSettle();
    expect(cue(AxisDirection.left), findsOneWidget);
    expect(cue(AxisDirection.right), findsNothing);
    expect(find.byKey(const ValueKey(9)).hitTestable(), findsOneWidget);
    await tester.trackpadFling(strip, const Offset(180, 0), 400);
    await tester.pumpAndSettle();
    expect(cue(AxisDirection.left), findsNothing);
    expect(cue(AxisDirection.right), findsOneWidget);
    expect(find.byKey(const ValueKey(0)).hitTestable(), findsOneWidget);
  });

  testWidgets('toolbar has one row and no tip at normal phone size', (
    tester,
  ) async {
    await pumpToolbar(tester);
    final first = tester.getRect(
      find.byKey(const ValueKey('viewerPlayButton')),
    );
    expect(find.byKey(const Key('viewerSaveShareButton')), findsNothing);
    final last = tester.getRect(
      find.byKey(const ValueKey('viewerTextOverlayFab')),
    );
    expect(last.top, first.top, reason: 'All tools must share one row');
    expect(
      tester.getSize(find.byKey(const ValueKey('viewerFabColumn'))).height,
      48,
      reason: 'Do not cover the scene with a tip or extra rows',
    );
    expect(find.byKey(const ValueKey('viewerOverflowMenu')), findsNothing);
  });

  testWidgets('primary controls stay in one row above system navigation', (
    tester,
  ) async {
    var randomized = 0;
    var opened = 0;
    await pumpToolbar(
      tester,
      onRandomize: () => randomized++,
      onControls: () => opened++,
    );
    for (final caption in ['Undo', 'Play', 'Edit', 'Color', 'Mix', 'Share']) {
      expect(find.text(caption), findsNothing);
    }
    for (final key in [
      'viewerPreviousFractalButton',
      'viewerPlayButton',
      'viewerControlsButton',
      'viewerPaletteButton',
      'viewerRandomFractalFab',
    ]) {
      expect(find.byKey(ValueKey(key)), findsOneWidget, reason: key);
    }
    final toolbar = tester.getRect(
      find.byKey(const ValueKey('viewerFabColumn')),
    );
    expect(toolbar.top, greaterThanOrEqualTo(24));
    expect(toolbar.bottom, 732 - 8);
    final firstTop = tester
        .getRect(find.byKey(const ValueKey('viewerPreviousFractalButton')))
        .top;
    final rows = <double, int>{};
    for (final key in [
      'viewerPreviousFractalButton',
      'viewerPlayButton',
      'viewerControlsButton',
      'viewerPaletteButton',
      'viewerRandomFractalFab',
    ]) {
      final rect = tester.getRect(find.byKey(ValueKey(key)));
      expect(rect.top, greaterThanOrEqualTo(toolbar.top), reason: key);
      expect(rect.top, greaterThanOrEqualTo(firstTop), reason: key);
      expect(rect.bottom, lessThanOrEqualTo(toolbar.bottom), reason: key);
      rows.update(rect.top, (count) => count + 1, ifAbsent: () => 1);
    }
    expect(rows.values.toList(), [5]);
    expect(toolbar.height, 48);
    expect(find.byKey(const ValueKey('viewerOverflowMenu')), findsNothing);
    expect(find.byKey(const ValueKey('viewerDismissRandomHint')), findsNothing);
    expect(find.byKey(const ValueKey('viewerFourierFab')), findsOneWidget);
    // A quick press randomizes; a long press opens Controls directly.
    await tester.tap(find.byKey(const ValueKey('viewerControlsButton')));
    await tester.pumpAndSettle();
    expect(randomized, 1);
    expect(find.byType(BottomSheet), findsNothing);
    await tester.longPress(find.byKey(const ValueKey('viewerControlsButton')));
    await tester.pumpAndSettle();
    expect(randomized, 1);
    expect(find.byType(BottomSheet), findsNothing);
    expect(opened, 1);
    await tester.longPress(find.byKey(const ValueKey('viewerControlsButton')));
    await tester.pumpAndSettle();
    expect(opened, 2);
    expect(randomized, 1);
    expect(tester.takeException(), isNull);
  });

  for (final locale in const [Locale('en'), Locale('es')]) {
    testWidgets('large targets scroll to both ends on a 375px phone $locale', (
      tester,
    ) async {
      void unexpected() =>
          fail('A swipe must not activate a tool or the canvas');
      await pumpToolbar(
        tester,
        size: const Size(375, 667),
        locale: locale,
        largeTargets: true,
        onRandomizePalette: unexpected,
        onPalette: unexpected,
        onCanvas: unexpected,
      );
      final strip = find.byKey(const Key('viewerToolbarScroll'));
      for (final (distance, key) in [
        (-1100.0, 'viewerTextOverlayFab'),
        (1100.0, 'viewerPreviousFractalButton'),
      ]) {
        await tester.drag(strip, Offset(distance, 0));
        await tester.pumpAndSettle();
        final action = find.byKey(Key(key));
        expect(action.hitTestable(), findsOneWidget);
        expect(tester.getSize(action).shortestSide, greaterThanOrEqualTo(56));
        expect(
          tester.getRect(strip).intersect(tester.getRect(action)),
          tester.getRect(action),
        );
      }
    });
  }

  for (final size in const [Size(375, 667), Size(320, 568), Size(667, 320)]) {
    testWidgets('Report stays pinned while tabbing at $size', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpToolbar(tester, size: size, largeTargets: true, debug: true);
      final report = find.byKey(const ValueKey('viewerDebugReportButton'));
      final before = tester.getRect(report);
      expect(
        before.overlaps(
          tester.getRect(find.byKey(const Key('viewerToolbarScroll'))),
        ),
        isFalse,
      );
      for (final action in [report]) {
        expect(action.hitTestable(), findsOneWidget);
        final rect = tester.getRect(action);
        expect(rect.shortestSide, greaterThanOrEqualTo(56));
        expect(rect.top, greaterThanOrEqualTo(24));
        expect(rect.bottom, lessThanOrEqualTo(size.height - 48));
        expect(rect.left, greaterThanOrEqualTo(0));
        expect(rect.right, lessThanOrEqualTo(size.width));
      }
      for (final key in [
        ...ViewerToolLayout.rail.map(ViewerToolLayout.keyOf),
        'viewerDebugReportButton',
      ]) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        final action = find.byKey(ValueKey(key));
        final gesture = find.descendant(
          of: action,
          matching: find.byType(GestureDetector),
        );
        expect(Focus.of(tester.element(gesture)).hasFocus, isTrue, reason: key);
        expect(action.hitTestable(), findsOneWidget, reason: key);
        if (key != 'viewerDebugReportButton') {
          final strip = tester.getRect(
            find.byKey(const Key('viewerToolbarScroll')),
          );
          final focused = tester.getRect(action);
          expect(strip.intersect(focused), focused, reason: key);
        }
        expect(tester.getRect(report), before);
      }
    });
  }

  testWidgets('returning focus reveals the whole trigger at either end', (
    tester,
  ) async {
    await pumpToolbar(tester, debug: true, largeTargets: true);
    final strip = tester.getRect(find.byKey(const Key('viewerToolbarScroll')));
    for (final key in ['viewerTextOverlayFab', 'viewerPreviousFractalButton']) {
      final tool = find.byKey(Key(key));
      tester.widget<FloatingActionButtonWidget>(tool).focusNode!.requestFocus();
      await tester.pumpAndSettle();
      expect(strip.intersect(tester.getRect(tool)), tester.getRect(tool));
    }
  });

  testWidgets('Tab reveals each overflowing action', (tester) async {
    await pumpToolbar(
      tester,
      size: const Size(375, 667),
      locale: const Locale('es'),
      largeTargets: true,
    );
    for (final key in const [
      'viewerPreviousFractalButton',
      'viewerPlayButton',
      'viewerControlsButton',
      'viewerPaletteButton',
      'viewerRandomFractalFab',
      'viewerFullscreenButton',
      'viewerKaleidoscopeFab',
      'viewerFourierFab',
      'viewerTextOverlayFab',
    ]) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      final action = find.byKey(ValueKey(key));
      final gesture = find.descendant(
        of: action,
        matching: find.byType(GestureDetector),
      );
      expect(Focus.of(tester.element(gesture)).hasFocus, isTrue, reason: key);
      expect(action.hitTestable(), findsOneWidget, reason: key);
    }
  });

  for (final large in [false, true]) {
    testWidgets('independent discs and clear artwork gaps, large=$large', (
      tester,
    ) async {
      final artwork = large ? Colors.white : Colors.black;
      var canvas = 0;
      var taps = 0;
      await pumpToolbar(
        tester,
        largeTargets: large,
        size: const Size(1024, 780),
        artwork: artwork,
        onCanvas: () => canvas++,
        onRandomize: () => taps++,
      );
      final target = large ? 56.0 : 48.0;
      final group = tester.getRect(find.byKey(const Key('viewerFabColumn')));
      expect(group.size, Size(ViewerToolLayout.rail.length * target, target));
      expect(group.center.dx, 512);
      expect(group.bottom, 780 - 48 - 8);
      final capture = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(const Key('art')),
      );
      final pixels = await tester.runAsync(() async {
        final image = await capture.toImage();
        final data = await image.toByteData();
        image.dispose();
        return data!;
      });
      double? lastRight;
      for (final key in ViewerToolLayout.rail.map(ViewerToolLayout.keyOf)) {
        final button = find.byKey(ValueKey(key));
        final hit = tester.getRect(button);
        expect(hit.size, Size.square(target));
        final surface = find.descendant(
          of: button,
          matching: find.byType(AnimatedContainer),
        );
        final disc = tester.getRect(surface);
        expect(disc, hit.deflate(6));
        final container = tester.widget<AnimatedContainer>(surface);
        expect(container.duration, Duration.zero);
        expect((container.decoration! as BoxDecoration).shape, BoxShape.circle);
        expect(
          tester.getSize(
            find.descendant(of: button, matching: find.byType(Icon)),
          ),
          const Size.square(20),
        );
        if (lastRight != null) {
          expect(disc.left - lastRight, 12);
          for (var x = lastRight.toInt(); x < disc.left; x++) {
            expect(
              pixels!.getUint32(4 * (hit.center.dy.toInt() * 1024 + x)),
              large ? 0xffffffff : 0x000000ff,
            );
          }
        }
        lastRight = disc.right;
      }
      await tester.tapAt(
        tester.getTopLeft(find.byKey(const Key('viewerControlsButton'))) +
            const Offset(1, 1),
      );
      expect(taps, 1);
      await tester.tapAt(group.centerLeft - const Offset(1, 0));
      await tester.tapAt(group.centerRight + const Offset(1, 0));
      expect(canvas, 2);
    });
  }

  testWidgets('hover, press and keyboard focus paint on the tool', (
    tester,
  ) async {
    var taps = 0;
    await pumpToolbar(tester, onPrevious: () => taps++);
    final button = find.byKey(const Key('viewerPreviousFractalButton'));
    Color fill() =>
        (tester
                    .widget<AnimatedContainer>(
                      find.descendant(
                        of: button,
                        matching: find.byType(AnimatedContainer),
                      ),
                    )
                    .decoration!
                as BoxDecoration)
            .color!;
    final idle = fill();
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer();
    await mouse.moveTo(tester.getCenter(button));
    await tester.pumpAndSettle();
    final hover = fill();
    expect(hover, isNot(idle));
    await mouse.down(tester.getCenter(button));
    await tester.pump(const Duration(milliseconds: 150));
    expect(fill(), isNot(hover));
    await mouse.up();
    await mouse.removePointer();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    final borders = tester
        .widgetList<DecoratedBox>(
          find.descendant(of: button, matching: find.byType(DecoratedBox)),
        )
        .map((box) => box.decoration)
        .whereType<BoxDecoration>()
        .map((d) => d.border)
        .whereType<Border>();
    expect(
      borders.any(
        (b) =>
            b.top.width == 3 &&
            b.top.color == HighContrastColors.focusIndicator,
      ),
      isTrue,
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(taps, 2);
  });

  testWidgets(
    'primary icons activate tap and long-press callbacks exactly once',
    (tester) async {
      final calls = <String>[];
      await pumpToolbar(
        tester,
        onRandomize: () => calls.add('randomize'),
        onRandomizePalette: () => calls.add('palette-random'),
        onRandom: () => calls.add('random'),
        onPlay: () => calls.add('play'),
        onPrevious: () => calls.add('previous'),
        onControls: () => calls.add('controls-sheet'),
        onPalette: () => calls.add('palette-sheet'),
      );
      for (final entry in const {
        'viewerPreviousFractalButton': 'previous',
        'viewerPlayButton': 'play',
        'viewerControlsButton': 'randomize',
        'viewerPaletteButton': 'palette-random',
        'viewerRandomFractalFab': 'random',
      }.entries) {
        await tester.ensureVisible(find.byKey(ValueKey(entry.key)));
        await tester.tap(find.byKey(ValueKey(entry.key)));
        await tester.pumpAndSettle();
        expect(calls, [entry.value], reason: entry.key);
        calls.clear();
      }
      await tester.ensureVisible(find.byKey(const Key('viewerPaletteButton')));
      await tester.longPress(find.byKey(const ValueKey('viewerPaletteButton')));
      await tester.pumpAndSettle();
      expect(calls, ['palette-sheet']);
      calls.clear();
      await tester.ensureVisible(find.byKey(const Key('viewerControlsButton')));
      await tester.longPress(
        find.byKey(const ValueKey('viewerControlsButton')),
      );
      await tester.pumpAndSettle();
      expect(calls, ['controls-sheet']);
      expect(find.byType(BottomSheet), findsNothing);
    },
  );

  testWidgets('Toolbar preserves named effects and their callbacks', (
    tester,
  ) async {
    var toggled = 0;
    await pumpToolbar(tester, onFourier: () => toggled++);
    expect(
      find.byTooltip(
        'Fourier view\nView the current fractal in spatial and frequency domains. Hold: Fourier settings',
      ),
      findsOneWidget,
    );
    expect(
      find.byTooltip('Kaleidoscope\nHold: Kaleidoscope settings'),
      findsOneWidget,
    );
    final fourier = find.byKey(const ValueKey('viewerFourierFab'));
    await tester.ensureVisible(fourier);
    await tester.pumpAndSettle();
    await tester.tap(fourier);
    await tester.pumpAndSettle();
    expect(toggled, 1);
    expect(find.byKey(const ValueKey('viewerShortMoreViewport')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
