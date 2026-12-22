import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/services/export/export_coordinator.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/settings/settings_screen.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../helpers/viewer_test_app.dart';

class _DebugStore extends InMemorySharedPreferencesStore {
  _DebugStore() : super.empty();

  var result = Completer<bool>();

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (key == 'flutter.debug_mode_enabled' && !await result.future)
      return false;
    return super.setValue(valueType, key, value);
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> openTools(WidgetTester tester) async {
    final more = find.byKey(const ValueKey('viewerToolsButton'));
    await tester.ensureVisible(more);
    await tester.tap(more);
    await tester.pumpAndSettle();
  }

  Future<void> pumpScreen(WidgetTester tester, Widget screen,
      RendererSettingsService settings) async {
    final presets = await PresetStore.create();
    await tester.pumpWidget(await viewerTestApp(
      rendererSettings: settings,
      extraProviders: [Provider.value(value: presets)],
      home: screen,
    ));
    await tester.pumpAndSettle();
  }

  final shortcut = find.byKey(const ValueKey('viewerDebugReportButton'));

  testWidgets(
      'failed Debug save restores the switch and viewer and allows retry',
      (tester) async {
    final store = _DebugStore();
    SharedPreferencesStorePlatform.instance = store;
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    await pumpScreen(tester,
        const FractalViewerScreen(restoreViewerSession: false), settings);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    final toggle = find.byKey(const Key('settingsDebugModeSwitch'));
    final error = find.text('Could not save this change. Try again.');
    Future<void> edit() async {
      navigator.push(
          MaterialPageRoute<void>(builder: (_) => const SettingsScreen()));
      await tester.pumpAndSettle();
      await tester.ensureVisible(toggle);
      await tester.tap(toggle);
      await tester.pumpAndSettle();
    }

    await edit();
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    store.result.complete(false);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    expect(error, findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(error, findsNothing);
    expect(shortcut, findsNothing);

    store.result = Completer<bool>();
    await edit();
    navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
    await tester.pumpAndSettle();
    store.result.complete(false);
    await tester.pumpAndSettle();
    expect(error, findsNothing);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(error, findsNothing);
    store.result = Completer<bool>()..complete(true);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(shortcut.hitTestable(), findsOneWidget);
    expect(error, findsNothing);
  });

  testWidgets('Debug on exposes Report before opening Tools', (tester) async {
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    const viewer = FractalViewerScreen(restoreViewerSession: false);
    await pumpScreen(tester, viewer, settings);
    expect(shortcut, findsNothing);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    Future<void> toggleDebug() async {
      navigator.push(
        MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
      );
      await tester.pumpAndSettle();
      final toggle = find.byKey(const Key('settingsDebugModeSwitch'));
      await tester.ensureVisible(toggle);
      await tester.tap(toggle);
      await tester.pumpAndSettle();
      navigator.pop();
      await tester.pumpAndSettle();
    }

    await toggleDebug();
    expect(shortcut.hitTestable(), findsOneWidget);
    expect(find.byTooltip('Report fractal'), findsOneWidget);
    expect(find.byKey(const ValueKey('viewerReportFractalFab')), findsNothing);
    final controller = tester.element(shortcut).read<FractalController>();
    final view = controller.view;
    await tester.tap(shortcut);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(controller.view.zoom, view.zoom);
    expect(controller.view.pan, view.pan);
    expect(controller.view.rotation, view.rotation);
    final restored = await RendererSettingsService.create();
    addTearDown(restored.dispose);
    await pumpScreen(tester, viewer, restored);
    expect(shortcut.hitTestable(), findsOneWidget);
    await toggleDebug();
    expect(shortcut, findsNothing);
  });

  testWidgets('Settings debug switch is off by default and persists changes',
      (tester) async {
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    await pumpScreen(tester, const SettingsScreen(), settings);
    final toggle = find.byKey(const Key('settingsDebugModeSwitch'));
    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    final restored = await RendererSettingsService.create();
    addTearDown(restored.dispose);
    expect(restored.debugModeEnabled, isTrue);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    final disabled = await RendererSettingsService.create();
    addTearDown(disabled.dispose);
    expect(disabled.debugModeEnabled, isFalse);
  });

  for (final platform in [
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.linux
  ]) {
    testWidgets('$platform direct report cancels without changing the view',
        (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final settings = await RendererSettingsService.create();
      addTearDown(settings.dispose);
      await settings.setDebugModeEnabled(true);
      await pumpScreen(tester,
          const FractalViewerScreen(restoreViewerSession: false), settings);
      final controller = tester.element(shortcut).read<FractalController>();
      final view = controller.view;
      await tester.tap(shortcut);
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsOneWidget);
      expect(shortcut.hitTestable(), findsNothing);
      expect(find.byKey(const Key('fractalReportPreview')),
          platform == TargetPlatform.android ? findsOneWidget : findsNothing);
      if (platform == TargetPlatform.linux) {
        expect(
            find.widgetWithText(FilledButton, 'Save report'), findsOneWidget);
      }
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(controller.view.zoom, view.zoom);
      expect(controller.view.pan, view.pan);
      expect(controller.view.rotation, view.rotation);
      expect(shortcut.hitTestable(), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets('Report respects export lock, HUD and fullscreen',
      (tester) async {
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    await settings.setDebugModeEnabled(true);
    await pumpScreen(tester,
        const FractalViewerScreen(restoreViewerSession: false), settings);
    final release = Completer<void>();
    final export =
        ExportCoordinator.shared.run(ExportKind.image, (_) => release.future);
    try {
      await tester.tap(shortcut);
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsNothing);
    } finally {
      release.complete();
      await export;
    }
    await tester.longPress(find.byKey(const ValueKey('viewerControlsButton')));
    await tester.pumpAndSettle();
    expect(shortcut.hitTestable(), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await openTools(tester);
    final fullscreen = find.byKey(const ValueKey('viewerFullscreenButton'));
    await tester.ensureVisible(fullscreen);
    await tester.tap(fullscreen);
    await tester.pumpAndSettle();
    expect(shortcut.hitTestable(), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    final gesture =
        find.descendant(of: shortcut, matching: find.byType(GestureDetector));
    Focus.of(tester.element(gesture)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsOneWidget);
  });

  testWidgets(
      'first tap on a faded Report only reveals continuous exploration chrome',
      (tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    await settings.setDebugModeEnabled(true);
    await settings.setAutoExploreContinueToNext(true);
    await pumpScreen(tester,
        const FractalViewerScreen(restoreViewerSession: false), settings);
    await openTools(tester);
    final play = find.byKey(const ValueKey('viewerAutoExploreButton'));
    await tester.ensureVisible(play);
    await tester.tap(play);
    await tester.pumpAndSettle();
    final position = tester.getCenter(shortcut);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 200));
    expect(shortcut.hitTestable(), findsNothing);
    await tester.tapAt(position);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNothing);
    await tester.tap(shortcut);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform report action follows debug mode and opens form',
        (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final settings = await RendererSettingsService.create();
      addTearDown(settings.dispose);
      await pumpScreen(tester,
          const FractalViewerScreen(restoreViewerSession: false), settings);
      final report = find.byKey(const ValueKey('viewerReportFractalFab'));
      await openTools(tester);
      expect(report, findsNothing);
      Navigator.of(tester
              .element(find.byKey(const ValueKey('viewerControlsButton'))))
          .pop();
      await tester.pumpAndSettle();
      await settings.setDebugModeEnabled(true);
      await tester.pumpAndSettle();
      await openTools(tester);
      expect(report, findsOneWidget);
      await tester.ensureVisible(report);
      await tester.pumpAndSettle();
      await tester.tap(report);
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);
      Navigator.of(tester.element(find.byType(TextField))).pop();
      await tester.pumpAndSettle();
      await settings.setDebugModeEnabled(false);
      await tester.pumpAndSettle();
      await openTools(tester);
      expect(report, findsNothing);
      Navigator.of(tester
              .element(find.byKey(const ValueKey('viewerControlsButton'))))
          .pop();
      await tester.pumpAndSettle();
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets(
    'Web Debug opens a selectable report and retains it on clipboard denial',
    (tester) async {
      final writes = <String>[];
      var pending = Completer<void>();
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          writes.add((call.arguments as Map)['text'] as String);
          await pending.future;
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      final settings = await RendererSettingsService.create();
      addTearDown(settings.dispose);
      await pumpScreen(
        tester,
        const FractalViewerScreen(
          restoreViewerSession: false,
          reportWebPlatform: true,
        ),
        settings,
      );
      final toolsReport = find.byKey(const ValueKey('viewerReportFractalFab'));
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      expect(shortcut, findsNothing);
      await openTools(tester);
      expect(toolsReport, findsNothing);
      navigator.pop();
      await tester.pumpAndSettle();
      await settings.setDebugModeEnabled(true);
      await tester.pumpAndSettle();
      await openTools(tester);
      expect(toolsReport, findsOneWidget);
      navigator.pop();
      await tester.pumpAndSettle();

      final controller = tester.element(shortcut).read<FractalController>();
      final original = controller.view;
      final preview = find.byKey(const Key('fractalReportPreview'));
      final copy = find.widgetWithText(FilledButton, 'Copy');
      final tag = find.text('Deep zoom is unavailable');
      Future<void> openAndTag() async {
        await tester.tap(shortcut);
        await tester.pumpAndSettle();
        expect(preview, findsOneWidget);
        expect(tester.widget<FilledButton>(copy).onPressed, isNull);
        expect(find.text('Save report'), findsNothing);
        await tester.enterText(
          find.byType(TextFormField),
          'Synthetic browser notes',
        );
        await tester.pumpAndSettle();
        await tester.ensureVisible(tag);
        await tester.pumpAndSettle();
        await tester.tap(tag.hitTestable());
        await tester.pumpAndSettle();
      }

      await openAndTag();
      for (final label in [
        'Rotation goes the wrong way',
        'Buttons overlap',
        'Export looks different from preview',
      ]) {
        final symptom = find.text(label);
        await tester.ensureVisible(symptom);
        await tester.pumpAndSettle();
        await tester.tap(symptom);
        await tester.pumpAndSettle();
      }
      controller.updateZoom(original.zoom * 2);
      await tester.pump();
      final text = tester.widget<SelectableText>(preview).data!;
      expect(text, contains('"platform": "web"'));
      expect(text, contains('"zoom": ${original.zoom}'));
      expect(text, contains('"x": ${original.centerAsDouble.x}'));
      expect(text, contains('Synthetic browser notes'));
      expect(text, contains('NEEDS DEEP ZOOM IMPLEMENTATION'));
      expect(text, contains('"Rotation reversed"'));
      expect(text, contains('"Controls overlap"'));
      expect(text, contains('"Export differs from preview"'));
      expect(writes, isEmpty);
      final send = tester.widget<FilledButton>(copy).onPressed!;
      send();
      send();
      await tester.pump();
      expect(writes, [text]);
      expect(tester.widget<FilledButton>(copy).onPressed, isNull);
      pending.completeError(PlatformException(code: 'denied'));
      await tester.pumpAndSettle();
      expect(tester.widget<SelectableText>(preview).data, text);
      expect(find.text('Synthetic browser notes'), findsOneWidget);
      final failure = find.textContaining('Report failed');
      expect(failure, findsOneWidget);
      expect(
        tester
            .getSemantics(failure)
            .getSemanticsData()
            .flagsCollection
            .isLiveRegion,
        isTrue,
      );
      pending = Completer<void>()..complete();
      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(writes, [text, text]);
      expect(preview, findsNothing);
      expect(shortcut, findsOneWidget);

      pending = Completer<void>();
      await openAndTag();
      await tester.tap(copy);
      await tester.pump();
      expect(writes, hasLength(3));
      navigator.pop();
      await tester.pumpAndSettle();
      await openAndTag();
      final stale = tester.widget<FilledButton>(copy).onPressed!;
      pending.complete();
      await tester.pumpAndSettle();
      expect(preview, findsOneWidget);
      navigator.pop();
      await tester.pumpAndSettle();
      stale();
      expect(writes, hasLength(3));
      await tester.pumpAndSettle();
      expect(shortcut, findsOneWidget);
      expect(tester.takeException(), isNull);
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.linux,
      TargetPlatform.android,
    }),
  );

  testWidgets('Android copies the labelled AI report directly from its preview',
      (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    String? clipboard;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          clipboard = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    await settings.setDebugModeEnabled(true);
    await pumpScreen(tester,
        const FractalViewerScreen(restoreViewerSession: false), settings);
    final report = shortcut;
    final controller = tester.element(report).read<FractalController>();
    final originalZoom = controller.view.zoom;
    await tester.tap(report);
    await tester.pumpAndSettle();
    final copy = find.widgetWithText(FilledButton, 'Copy');
    expect(copy, findsOneWidget);
    expect(find.text('Save report'), findsNothing);
    expect(tester.widget<FilledButton>(copy).onPressed, isNull);
    controller.updateZoom(originalZoom * 2);
    await tester.enterText(find.byType(TextField), 'Improve deep zoom detail');
    await tester.pumpAndSettle();
    final tag = find.text('Details break up at high zoom');
    Future<void> toggleTag() async {
      await tester.ensureVisible(tag);
      await tester.pumpAndSettle();
      await tester.tap(tag.hitTestable());
      await tester.pumpAndSettle();
    }

    await toggleTag();
    final preview = find.byKey(const Key('fractalReportPreview'));
    final text = tester.widget<SelectableText>(preview).data!;
    expect(text, contains('fix or improve'));
    expect(text, contains('mandelbrot'));
    expect(text, contains('Weak deep zoom'));
    expect(text, contains('Improve deep zoom detail'));
    expect(text, contains('rendererStatus'));
    expect(text, contains('"zoom": $originalZoom'));
    expect(controller.view.zoom, originalZoom * 2);
    await toggleTag();
    expect(tester.widget<FilledButton>(copy).onPressed, isNull);
    await toggleTag();
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(clipboard, text);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Copy report JSON'), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Linux keeps its report action with debug mode off',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final settings = await RendererSettingsService.create();
    addTearDown(settings.dispose);
    await pumpScreen(tester,
        const FractalViewerScreen(restoreViewerSession: false), settings);
    expect(shortcut, findsNothing);
    await openTools(tester);
    final report = find.byKey(const ValueKey('viewerReportFractalFab'));
    expect(report, findsOneWidget);
    await tester.ensureVisible(report);
    await tester.pumpAndSettle();
    await tester.tap(report);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, 'Save report'), findsOneWidget);
    expect(find.byKey(const Key('fractalReportPreview')), findsNothing);
    final symptom = find.text('Deep zoom is unavailable');
    expect(symptom, findsOneWidget);
    expect(find.text('Details break up at high zoom'), findsOneWidget);
    await tester.ensureVisible(symptom);
    await tester.tap(symptom);
    await tester.pumpAndSettle();
    expect(tester.renderObject<RenderParagraph>(symptom).didExceedMaxLines,
        isFalse);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Save report'))
          .onPressed,
      isNotNull,
    );
    Navigator.of(tester.element(find.byType(TextField))).pop();
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
  });
}
