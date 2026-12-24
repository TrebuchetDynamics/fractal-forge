import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore_service.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_test_app.dart';

final _title = find.byKey(const Key('viewerTitleChip'));
final _mix = find.byKey(const Key('viewerRandomFractalFab'));
final _pause = find.byKey(const Key('viewerAutoExploreStopButton'));
final _play = find.byKey(const Key('viewerPlayButton'));
const _idle = Duration(seconds: 4);
const _fade = Duration(milliseconds: 200);

Future<AutoExploreService> _start(
  WidgetTester tester, {
  bool continuous = true,
  bool accessibleNavigation = false,
  bool reducedMotion = false,
}) async {
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final settings = RendererSettingsService(prefs);
  final accessibility = AccessibilityService(prefs);
  addTearDown(settings.dispose);
  addTearDown(accessibility.dispose);
  await settings.setAutoExploreContinueToNext(continuous);
  await accessibility.setReducedMotion(reducedMotion);

  await tester.pumpWidget(await viewerTestApp(
    home: Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(accessibleNavigation: accessibleNavigation),
        child: const FractalViewerScreen(),
      ),
    ),
    accessibility: accessibility,
    rendererSettings: settings,
  ));
  await tester.pumpAndSettle();
  await tester.ensureVisible(_play);
  final service = tester.element(_play).read<AutoExploreService>();
  await tester.tap(_play);
  await tester.pumpAndSettle();
  expect(service.isExploring && !service.isPaused, isTrue);
  return service;
}

double _opacity(WidgetTester tester, Finder chrome) {
  final layer = find.ancestor(
      of: chrome, matching: find.byKey(const Key('viewerAmbientChrome')));
  if (layer.evaluate().isEmpty) return chrome.evaluate().isEmpty ? 0 : 1;
  final widget = tester.widget(layer);
  if (widget is Opacity) return widget.opacity;
  final fade =
      find.descendant(of: layer, matching: find.byType(FadeTransition)).first;
  return tester.widget<FadeTransition>(fade).opacity.value;
}

void _expectChrome(WidgetTester tester, double opacity) {
  for (final chrome in [_title, _play, _pause]) {
    expect(_opacity(tester, chrome), opacity, reason: '$chrome');
  }
}

void main() {
  for (final mode in ['default', 'always visible', 'accessible']) {
    testWidgets('fullscreen exit during exploration: $mode', (tester) async {
      final service =
          await _start(tester, accessibleNavigation: mode == 'accessible');
      final fullscreen = find.byKey(const Key('viewerFullscreenButton'));
      final exit = find.byTooltip('Exit fullscreen view');
      await tester.ensureVisible(fullscreen);
      await tester.pumpAndSettle();
      if (mode == 'always visible') {
        await tester.longPress(fullscreen);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Auto-hide exit button'));
        await tester.pumpAndSettle();
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getBool('fullscreen_auto_hide_exit'), isFalse);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
      }
      await tester.tap(fullscreen);
      await tester.pumpAndSettle();
      expect(_title, findsNothing);
      expect(exit.hitTestable(), findsOneWidget);
      await tester.pump(_idle);
      await tester.pump(_fade);
      expect(_opacity(tester, exit), mode == 'default' ? 0 : 1);
      if (mode == 'default') {
        await tester.tapAt(tester.getCenter(exit));
        await tester.pumpAndSettle();
        expect(_opacity(tester, exit), 1);
        await tester.tap(exit);
      } else if (mode == 'always visible') {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      } else {
        await tester.binding.handlePopRoute();
      }
      await tester.pumpAndSettle();
      expect(_title, findsOneWidget);
      expect(service.isExploring && !service.isPaused, isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('continuous playback fades out and the first touch only reveals',
      (tester) async {
    final service = await _start(tester);
    final pausePosition = tester.getCenter(_pause);
    await tester.pump(const Duration(seconds: 3));
    _expectChrome(tester, 1);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 50));
    expect(_opacity(tester, _title), allOf(greaterThan(0), lessThan(1)));
    await tester.pump(_fade);
    _expectChrome(tester, 0);
    expect(_pause.hitTestable(), findsNothing);

    final touch = await tester.startGesture(pausePosition);
    await tester.pump();
    await tester.pump(_fade);
    await touch.up();
    await tester.pump();
    _expectChrome(tester, 1);
    expect(service.isPaused, isFalse);
    expect(service.pausedByUserCorrection, isFalse);

    await tester.pump(_idle);
    await tester.pump(_fade);
    _expectChrome(tester, 0);
    await tester.tapAt(pausePosition);
    await tester.pumpAndSettle();
    await tester.tap(_pause);
    await tester.pumpAndSettle();
    expect(service.isPaused, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('pointer hover and keyboard input reveal and reset the deadline',
      (tester) async {
    await _start(tester);
    await tester.pump(_idle);
    await tester.pump(_fade);
    _expectChrome(tester, 0);

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(410, 290));
    await mouse.moveTo(const Offset(400, 300));
    await tester.pumpAndSettle();
    _expectChrome(tester, 1);
    await tester.pump(const Duration(seconds: 3));
    await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump(const Duration(seconds: 3));
    _expectChrome(tester, 1);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(_fade);
    _expectChrome(tester, 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    _expectChrome(tester, 1);
    await mouse.removePointer();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final continuous in [false, true]) {
    testWidgets(
        continuous
            ? 'accessible navigation keeps chrome visible'
            : 'non-continuous playback keeps chrome visible', (tester) async {
      await _start(tester,
          continuous: continuous, accessibleNavigation: continuous);
      await tester.pump(_idle);
      await tester.pump(_fade);
      _expectChrome(tester, 1);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final accessible in [false, true]) {
    testWidgets('Play stays open during correction; accessible=$accessible',
        (tester) async {
      final service = await _start(tester, accessibleNavigation: accessible);
      await tester.longPress(_play);
      await tester.pumpAndSettle();
      final panel = find.byKey(const Key('viewerPanel'));
      final drag = await tester.startGesture(const Offset(420, 140));
      await drag.moveBy(const Offset(60, 0));
      await tester.pump();
      expect(service.pausedByUserCorrection, isTrue);
      expect(find.widgetWithText(ElevatedButton, 'Resume'), findsOneWidget);
      await drag.up();
      await tester.pumpAndSettle();
      expect(service.pausedByUserCorrection, isFalse);
      await tester.pump(_idle + _fade);
      expect(panel, findsOneWidget);
      expect(_play.hitTestable(), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      final gesture = find.descendant(
        of: _play,
        matching: find.byType(GestureDetector),
      );
      expect(Focus.of(tester.element(gesture)).hasPrimaryFocus, isTrue);
      await tester.pump(_idle);
      await tester.pump(_fade);
      _expectChrome(tester, accessible ? 1 : 0);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('floating panel and controls HUD suspend auto-hide', (
    tester,
  ) async {
    final service = await _start(tester);
    await tester.ensureVisible(_mix);
    await tester.longPress(_mix);
    await tester.pumpAndSettle();
    await tester.pump(_idle);
    await tester.pump(_fade);
    expect(service.isPaused, isFalse);
    _expectChrome(tester, 1);

    await tester.tap(find.byKey(const Key('viewerEditParametersAction')));
    await tester.pumpAndSettle();
    expect(find.byType(FractalControlsHud), findsOneWidget);
    await tester.pump(_idle);
    await tester.pump(_fade);
    expect(_opacity(tester, _title), 1);
    expect(_opacity(tester, _pause), 1);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    _expectChrome(tester, 1);
    await tester.pump(_idle);
    await tester.pump(_fade);
    _expectChrome(tester, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a touch released after leaving cannot restart the idle timer',
      (tester) async {
    await _start(tester);
    final touch = await tester.startGesture(const Offset(400, 300));
    await tester.pumpWidget(const SizedBox.shrink());
    await touch.up();
    await tester.pump(_idle);
    expect(tester.takeException(), isNull);
  });

  testWidgets('reduced motion hides and reveals on the first frame',
      (tester) async {
    final service = await _start(tester, reducedMotion: true);
    await tester.pump(_idle);
    _expectChrome(tester, 0);
    await tester.tapAt(const Offset(400, 300));
    await tester.pump();
    _expectChrome(tester, 1);
    // The canvas now sees the down even while faded. Let its double-tap
    // recognizer settle and check that a lone reveal never yields playback.
    await tester.pump(kDoubleTapTimeout);
    expect(service.pausedByUserCorrection, isFalse);
    expect(service.isExploring && !service.isPaused, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
