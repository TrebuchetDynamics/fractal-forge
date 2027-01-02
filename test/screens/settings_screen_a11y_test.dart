import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_fractals/core/app_version.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/settings/settings_screen.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../a11y/shared/painted_contrast.dart';
import '../helpers/overflow_guard.dart';
import '../helpers/viewer_test_app.dart';

Future<AccessibilityService> _pumpScreen(
  WidgetTester tester, {
  double textScale = 1.0,
  Locale locale = const Locale('en'),
  ThemeData? theme,
  Map<String, Object>? initialPreferences = const {},
}) async {
  if (initialPreferences != null) {
    SharedPreferences.setMockInitialValues(initialPreferences);
  }
  final accessibility = await AccessibilityService.create();
  addTearDown(accessibility.dispose);
  final language = LocalePreference(await SharedPreferences.getInstance());
  addTearDown(language.dispose);
  final settings = await RendererSettingsService.create();
  addTearDown(settings.dispose);

  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<LocalePreference>.value(value: language),
        ChangeNotifierProvider<AccessibilityService>.value(
            value: accessibility),
        ChangeNotifierProvider<RendererSettingsService>.value(value: settings),
      ],
      builder: (context, _) => MaterialApp(
        theme: context.watch<AccessibilityService>().largeTargetsEnabled
            ? AppTheme.withLargeTargets(theme ?? AppTheme.dark)
            : theme ?? AppTheme.dark,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: const SettingsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return accessibility;
}

final _themeTile = find.byKey(const Key('settingsThemeTile'));

Finder _sheetText(String text) =>
    find.descendant(of: find.byType(BottomSheet), matching: find.text(text));

Future<void> _openSettingsPage(
  WidgetTester tester,
  String title, {
  double delta = 200,
}) async {
  final tile = find.text(title);
  await tester.scrollUntilVisible(tile, delta);
  await tester.pumpAndSettle();
  await tester.tap(tile.hitTestable());
  await tester.pumpAndSettle();
  expect(find.widgetWithText(AppBar, title), findsOneWidget);
}

Future<void> _revealAbout(WidgetTester tester, {String label = 'About'}) async {
  await tester.scrollUntilVisible(find.text(label), 150);
  await tester.pumpAndSettle();
}

class _ToolbarStore extends InMemorySharedPreferencesStore {
  _ToolbarStore([Map<String, Object> data = const {}]) : super.withData(data);

  Future<bool> Function(String key, Object value)? accept;

  var result = Completer<bool>();

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (accept != null && !await accept!(key, value)) return false;
    if (key == 'flutter.viewer_hidden_tools' && !await result.future)
      return false;
    return super.setValue(valueType, key, value);
  }
}

void main() {
  testWidgets('Settings keeps on/off rows together and About last',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(720, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _pumpScreen(tester, initialPreferences: {
      'ambient_sound_enabled': true,
    });

    const entries = [
      'Language',
      'Accessibility',
      'Controls',
      'Color Theme',
      'Formula Lab',
      'Ambient sound',
      'Ambient sound volume',
      'Debug mode',
      'Exploration time reminder',
      'Reminder interval',
      'About',
    ];
    for (var i = 1; i < entries.length; i++) {
      expect(
        tester.getTopLeft(find.text(entries[i])).dy,
        greaterThan(tester.getTopLeft(find.text(entries[i - 1])).dy),
        reason: '${entries[i]} should follow ${entries[i - 1]}',
      );
    }
  });

  testWidgets('Tab reaches Ambient sound before Debug and About after interval',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(720, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await _pumpScreen(tester);
    Focus.of(tester.element(find.text('Formula Lab'))).requestFocus();
    await tester.pumpAndSettle();

    for (final target in [
      find.text('Ambient sound'),
      find.text('Debug mode'),
      find.text('Exploration time reminder'),
      find.descendant(
          of: find.byType(DropdownButton<int>), matching: find.byType(Icon)),
      find.text('About'),
    ]) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(Focus.of(tester.element(target)).hasFocus, isTrue,
          reason: 'Expected Tab to focus $target');
    }
  });

  testWidgets('High Contrast colors the Settings cards and icons',
      (tester) async {
    final theme = AppTheme.highContrast;
    await _pumpScreen(tester, theme: theme);
    final tile = find.descendant(
      of: _themeTile,
      matching: find.byType(Material),
    );
    expect(
      tester.widget<Material>(tile).color,
      theme.colorScheme.surfaceContainerHigh,
    );
    final icon = tester.widget<Icon>(find.byIcon(Icons.palette_outlined));
    expect(icon.color, theme.colorScheme.primary);
  });

  group('Controls settings', () {
    final reversed = ViewerToolLayout.rail.reversed.map((e) => e.name).toList();
    final restore = find.widgetWithText(TextButton, 'Restore toolbar');
    final cancel = find.widgetWithText(TextButton, 'Cancel');

    Future<void> tap(WidgetTester tester, Finder button) async {
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button.hitTestable());
      await tester.pumpAndSettle();
    }

    testWidgets('Show Share recovers a hidden header without moving tools',
        (tester) async {
      await _pumpScreen(tester, initialPreferences: {
        'viewer_tool_order': reversed,
        'viewer_hidden_tools': ['saveShare', 'palette'],
      });
      await _openSettingsPage(tester, 'Controls');
      final toggle = find.widgetWithText(SwitchListTile, 'Show Share');
      expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
      expect(find.byTooltip('Move Share down'), findsNothing);
      await tap(tester, toggle);
      final settings = await RendererSettingsService.create();
      addTearDown(settings.dispose);
      expect(settings.hiddenViewerTools, {ViewerTool.palette});
      expect(settings.viewerToolOrder, ViewerToolLayout.rail.reversed);
    });

    testWidgets(
        'Restore viewer toolbar confirms and preserves unrelated choices',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final initial = <String, Object>{
        'viewer_tool_order': reversed,
        'viewer_hidden_tools': [...reversed, 'saveShare'],
        'drag_sensitivity': 1.5,
        'double_tap_zoom_enabled': false,
        'debug_mode_enabled': true,
        'accessibility_large_targets': true,
      };
      await _pumpScreen(tester, textScale: 2, initialPreferences: initial);
      await _openSettingsPage(tester, 'Controls');
      final prefs = await SharedPreferences.getInstance();
      expect(restore, findsOneWidget);
      for (final back in [true, false]) {
        await tap(tester, restore);
        expect(find.text('Show all tools in their original order?'),
            findsOneWidget);
        for (final button in [cancel, restore.last]) {
          expect(tester.getSize(button).height, greaterThanOrEqualTo(56));
          expect(tester.getSize(button).width, greaterThanOrEqualTo(56));
          await tester.ensureVisible(button);
          await tester.pumpAndSettle();
          expect(button.hitTestable(), findsOneWidget);
        }
        if (back) {
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
        } else {
          await tap(tester, cancel);
        }
        expect(cancel, findsNothing);
        await prefs.reload();
        expect(
            {for (final key in prefs.getKeys()) key: prefs.get(key)}, initial);
      }

      await tap(tester, restore);
      for (final button in [cancel, restore.last]) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        expect(
            Focus.of(tester.element(
                    find.descendant(of: button, matching: find.byType(Text))))
                .hasFocus,
            isTrue);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(tester.widget<TextButton>(restore).enabled, isFalse);
      await prefs.reload();
      final restored = await RendererSettingsService.create();
      addTearDown(restored.dispose);
      expect(restored.viewerToolOrder, ViewerToolLayout.rail);
      expect(restored.hiddenViewerTools, isEmpty);
      expect(restored.dragSensitivity, 1.5);
      expect(restored.doubleTapZoomEnabled, isFalse);
      expect(restored.debugModeEnabled, isTrue);
      expect(prefs.getBool('accessibility_large_targets'), isTrue);
    });

    testWidgets('Restore toolbar keeps desktop targets and dismisses on Escape',
        (tester) async {
      await _pumpScreen(tester, initialPreferences: {
        'viewer_tool_order': reversed,
      });
      await _openSettingsPage(tester, 'Controls');
      expect(tester.getSize(restore).height, greaterThanOrEqualTo(48));
      await tap(tester, restore);
      for (final button in [cancel, restore.last]) {
        expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(cancel, findsNothing);
      expect(tester.widget<TextButton>(restore).enabled, isTrue);
    }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

    testWidgets(
        'Restore viewer toolbar waits for a move and retries only unsaved changes',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = _ToolbarStore({
        'flutter.viewer_tool_order': reversed,
        'flutter.viewer_hidden_tools': reversed,
      })
        ..result.complete(true);
      SharedPreferencesStorePlatform.instance = store;
      final move = Completer<bool>();
      final writes = <String>[];
      store.accept = (key, value) async {
        writes.add(key);
        if (writes.length == 1) return move.future;
        // Reject the second reveal, after order and one reveal were saved.
        return key != 'flutter.viewer_hidden_tools' ||
            (value as List).length != reversed.length - 2;
      };
      await _pumpScreen(tester, initialPreferences: null);
      await _openSettingsPage(tester, 'Controls');
      final down = find.ancestor(
          of: find.byTooltip('Move Mix down'), matching: find.byType(IconButton));
      await tap(tester, down);
      await tap(tester, restore);
      await tap(tester, restore.last);
      expect(writes, ['flutter.viewer_tool_order']);
      expect(tester.widget<TextButton>(restore).enabled, isFalse);
      expect(tester.widget<IconButton>(down).onPressed, isNull);
      expect(
          tester
              .widget<SwitchListTile>(
                  find.widgetWithText(SwitchListTile, 'Show Share'))
              .onChanged,
          isNull);
      move.complete(true);
      await tester.pumpAndSettle();
      final error = find.text('Could not save this change. Try again.');
      expect(error, findsOneWidget);
      expect(tester.widget<TextButton>(restore).enabled, isTrue);
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final partial = RendererSettingsService(prefs);
      addTearDown(partial.dispose);
      expect(partial.viewerToolOrder, ViewerToolLayout.rail);
      expect(partial.hiddenViewerTools,
          ViewerToolLayout.rail.reversed.skip(1).toSet());
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(error, findsNothing);
      writes.clear();
      store.accept = (key, value) async {
        writes.add(key);
        return true;
      };
      await tap(tester, restore);
      await tap(tester, restore.last);
      expect(
        writes,
        List.filled(reversed.length - 1, 'flutter.viewer_hidden_tools'),
      );
      expect(tester.widget<TextButton>(restore).enabled, isFalse);
      expect(error, findsNothing);
      await prefs.reload();
      expect(prefs.getStringList('viewer_hidden_tools'), isEmpty);
    });

    testWidgets(
        'toolbar save failure restores Color and reports once in Spanish',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = _ToolbarStore();
      SharedPreferencesStorePlatform.instance = store;
      final settings = await RendererSettingsService.create();
      addTearDown(settings.dispose);
      await tester.pumpWidget(await viewerTestApp(
        locale: const Locale('es'),
        rendererSettings: settings,
        home: const FractalViewerScreen(restoreViewerSession: false),
      ));
      await tester.pumpAndSettle();
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      final color = find.widgetWithText(SwitchListTile, 'Color');
      final palette = find.byKey(const ValueKey('viewerPaletteButton'));
      final error =
          find.text('No se pudo guardar este cambio. Inténtalo de nuevo.');
      Future<void> edit() async {
        navigator.push(
            MaterialPageRoute<void>(builder: (_) => const SettingsScreen()));
        await tester.pumpAndSettle();
        await _openSettingsPage(tester, 'Controles');
        await tester.ensureVisible(color);
        await tester.tap(color);
        await tester.pumpAndSettle();
        expect(tester.widget<SwitchListTile>(color).value, isFalse);
      }

      await edit();
      store.result.completeError(StateError('Storage unavailable'));
      await tester.pumpAndSettle();
      expect(tester.widget<SwitchListTile>(color).value, isTrue);
      expect(error, findsOneWidget);
      // A second failure must not queue another message behind the first.
      await tester.tap(color);
      await tester.pumpAndSettle();
      expect(error, findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      expect(error, findsNothing);
      navigator.popUntil((route) => route.isFirst);
      await tester.pumpAndSettle();
      expect(palette, findsOneWidget);

      store.result = Completer<bool>();
      await edit();
      navigator.popUntil((route) => route.isFirst);
      await tester.pumpAndSettle();
      store.result.complete(false);
      await tester.pumpAndSettle();
      expect(error, findsNothing);
      expect(palette, findsOneWidget);

      store.result = Completer<bool>()..complete(true);
      await edit();
      navigator.popUntil((route) => route.isFirst);
      await tester.pumpAndSettle();
      expect(error, findsNothing);
      expect(palette, findsNothing);
    });

    Future<void> checkControls(
      WidgetTester tester,
      AppLocalizations l10n, {
      required bool large,
    }) async {
      final minimum = (large ? 56 : 48) - 1e-6;
      final tools = [
        l10n.viewerUndo,
        l10n.viewerPlayCompact,
        l10n.viewerEditCompact,
        l10n.viewerColorCompact,
        l10n.viewerMixCompact,
        l10n.tooltipFullscreen,
        l10n.hudKaleidoscope,
        l10n.viewerActionSettingsFourierCompactTitle,
        l10n.viewerActionSettingsTextCompactTitle,
      ];
      final controls = {
        l10n.semanticBackButton: find.byTooltip(l10n.semanticBackButton),
        l10n.controlsDragSensitivity: find.byType(Slider),
        l10n.controlsDoubleTapZoom: find.widgetWithText(
          SwitchListTile,
          l10n.controlsDoubleTapZoom,
        ),
        l10n.controlsShowShare: find.widgetWithText(
          SwitchListTile, l10n.controlsShowShare,
        ),
        for (final tool in tools) ...{
          tool: find.widgetWithText(SwitchListTile, tool),
          l10n.controlsMoveToolUp(tool): find.byTooltip(
            l10n.controlsMoveToolUp(tool),
          ),
          l10n.controlsMoveToolDown(tool): find.byTooltip(
            l10n.controlsMoveToolDown(tool),
          ),
        },
      };
      final disabled = {
        l10n.controlsMoveToolUp(tools.first),
        l10n.controlsMoveToolDown(tools.last),
      };
      final back = tester.getRect(controls[l10n.semanticBackButton]!);
      for (final MapEntry(key: label, value: control) in controls.entries) {
        await tester.ensureVisible(control);
        await tester.pumpAndSettle();
        if (!disabled.contains(label)) {
          expect(control.hitTestable(), findsOneWidget, reason: label);
        }
        final rect = tester.getRect(control);
        expect(rect.width, greaterThanOrEqualTo(minimum), reason: label);
        expect(rect.height, greaterThanOrEqualTo(minimum), reason: label);
        if (label != l10n.semanticBackButton) {
          expect(
            rect.top,
            greaterThanOrEqualTo(back.bottom - 1e-6),
            reason: label,
          );
          for (final other in controls.entries) {
            if (other.key == label) continue;
            expect(
              rect.overlaps(tester.getRect(other.value)),
              isFalse,
              reason: '$label overlaps ${other.key}',
            );
          }
        }
        final nodes = find.semantics.byPredicate((node) {
          if (node.isMergedIntoParent) return false;
          final data = node.getSemanticsData();
          return data.flagsCollection.isButton
              ? data.tooltip == label
              : data.label == label;
        });
        expect(nodes, findsOne, reason: label);
        final node = nodes.evaluate().single;
        expect(node.rect.width, greaterThanOrEqualTo(minimum), reason: label);
        expect(node.rect.height, greaterThanOrEqualTo(minimum), reason: label);
        final data = node.getSemanticsData();
        if (label == l10n.controlsDragSensitivity) {
          expect(data.flagsCollection.isSlider, isTrue);
          expect(data.value, l10n.controlsDragSensitivityValue(1));
          expect(data.hasAction(SemanticsAction.increase), isTrue);
          expect(data.hasAction(SemanticsAction.decrease), isTrue);
        } else {
          expect(
            data.hasAction(SemanticsAction.tap),
            !disabled.contains(label),
            reason: label,
          );
          if (tools.contains(label) || label == l10n.controlsShowShare ||
              label == l10n.controlsDoubleTapZoom) {
            expect(
              data.flagsCollection.isToggled,
              Tristate.isTrue,
              reason: label,
            );
          }
        }
      }
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    }

    Future<void> checkMove(
      WidgetTester tester,
      AppLocalizations l10n,
      RendererSettingsService settings,
    ) async {
      final color = l10n.viewerColorCompact;
      final toggle = find.widgetWithText(SwitchListTile, color);
      final up = find.byTooltip(l10n.controlsMoveToolUp(color));
      final down = find.byTooltip(l10n.controlsMoveToolDown(color));
      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.pumpAndSettle();
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      await tap(toggle);
      await tester.ensureVisible(up);
      await tester.pumpAndSettle();
      final icon = find.descendant(
        of: up,
        matching: find.byIcon(Icons.arrow_upward_rounded),
      );
      final focus = Focus.of(tester.element(icon));
      focus.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      final moved = ViewerToolLayout.rail.toList();
      moved.insert(2, moved.removeAt(3));
      expect(settings.viewerToolOrder, moved);
      expect(settings.hiddenViewerTools, {ViewerTool.palette});
      expect(Focus.of(tester.element(icon)), same(focus));
      expect(focus.hasFocus, isTrue);
      await tap(down);
      expect(settings.viewerToolOrder, ViewerToolLayout.rail);
      expect(settings.hiddenViewerTools, {ViewerTool.palette});
      expect(Focus.of(tester.element(icon)), same(focus));
      expect(focus.hasFocus, isTrue);
      await tester.ensureVisible(toggle);
      await tester.pumpAndSettle();
      expect(
        tester
            .getSemantics(toggle)
            .getSemanticsData()
            .flagsCollection
            .isToggled,
        Tristate.isFalse,
      );
      await tap(toggle);
    }

    for (final scale in const [1.0, 1.3, 2.0, 3.0]) {
      for (final (size, locale) in const [
        (Size(360, 640), Locale('en')),
        (Size(320, 568), Locale('en')),
        (Size(360, 640), Locale('es')),
        (Size(320, 568), Locale('ar')),
      ]) {
        testWidgets(
          'Controls follows Large Touch Targets without clipping reorder actions at ${scale}x on $size ($locale)',
          (tester) async {
            await tester.binding.setSurfaceSize(size);
            addTearDown(() => tester.binding.setSurfaceSize(null));
            await expectNoOverflow(() async {
              final l10n = lookupAppLocalizations(locale);
              final accessibility = await _pumpScreen(
                tester,
                textScale: scale,
                locale: locale,
              );
              final settings = tester
                  .element(find.byType(SettingsScreen))
                  .read<RendererSettingsService>();
              for (final large in [true, false]) {
                await _openSettingsPage(
                  tester,
                  l10n.accessibilityTitle,
                  delta: large ? 200 : -200,
                );
                final option = find.text(l10n.accessibilityLargeTargets);
                await tester.scrollUntilVisible(option, 160);
                await tester.pumpAndSettle();
                await tester.tap(option);
                await tester.pumpAndSettle();
                expect(accessibility.largeTargetsEnabled, large);
                await tester.tap(find.byTooltip(l10n.semanticBackButton));
                await tester.pumpAndSettle();
                await _openSettingsPage(tester, l10n.controlsTitle);
                await checkControls(tester, l10n, large: large);
                await checkMove(tester, l10n, settings);
                await tester.tap(find.byTooltip(l10n.semanticBackButton));
                await tester.pumpAndSettle();
              }
            }, reason: 'Controls at $scale x on $size');
          },
        );
      }
    }

    testWidgets('desktop high-contrast reorder buttons are 48px targets',
        (tester) async {
      await _pumpScreen(tester, theme: AppTheme.highContrast);
      await _openSettingsPage(tester, 'Controls');
      for (final label in ['Move Play up', 'Move Play down']) {
        final control = find.byTooltip(label);
        await tester.ensureVisible(control);
        final target = tester.getSize(control);
        expect(target.width, greaterThanOrEqualTo(48), reason: label);
        expect(target.height, greaterThanOrEqualTo(48), reason: label);
      }
    }, variant: const TargetPlatformVariant({TargetPlatform.linux}));

    testWidgets(
        'Spanish controls change sensitivity, zoom, visibility and order',
        (tester) async {
      await _pumpScreen(tester, locale: const Locale('es'));
      final settings = tester
          .element(find.byType(SettingsScreen))
          .read<RendererSettingsService>();
      await _openSettingsPage(tester, 'Controles');
      expect(find.text('Sensibilidad de arrastre'), findsOneWidget);
      expect(find.text('Herramientas del visor'), findsOneWidget);
      expect(find.text('Drag sensitivity'), findsNothing);
      await tester
          .tapAt(tester.getCenter(find.byType(Slider)) + const Offset(80, 0));
      await tester.pumpAndSettle();
      expect(settings.dragSensitivity, greaterThan(1.0));

      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.pumpAndSettle();
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      await tap(find.text('Zoom con doble toque'));
      expect(settings.doubleTapZoomEnabled, isFalse);
      await tap(find.widgetWithText(SwitchListTile, 'Color'));
      expect(settings.hiddenViewerTools, {ViewerTool.palette});
      final up = find.byTooltip('Subir Color');
      final down = find.byTooltip('Bajar Color');
      await tap(up);
      expect(settings.viewerToolOrder.indexOf(ViewerTool.palette), 2);
      await tap(down);
      expect(settings.viewerToolOrder, ViewerToolLayout.rail);
    });
  });

  group('SettingsScreen accessibility', () {
    for (final (mode, theme) in [
      (AppThemeMode.dark, AppTheme.dark),
      (AppThemeMode.oled, AppTheme.oled),
      (AppThemeMode.highContrast, AppTheme.highContrast),
    ]) {
      testWidgets(
        'Settings descriptions meet contrast on their own painted surfaces (${mode.name})',
        (tester) async {
          final service = await _pumpScreen(tester, theme: theme);
          await service.setThemeMode(mode);
          await tester.pumpAndSettle();
          final context = tester.element(find.byType(SettingsScreen));
          final strings = AppLocalizations.of(context)!;
          final settings = context.read<RendererSettingsService>();
          for (final description in [
            strings.settingsLanguageSystem,
            strings.settingsAccessibilitySubtitle,
            strings.settingsControlsSubtitle,
            switch (mode) {
              AppThemeMode.dark => strings.settingsThemeDark,
              AppThemeMode.oled => strings.settingsThemeOled,
              AppThemeMode.highContrast => strings.settingsThemeHighContrast,
            },
            strings.settingsFormulaLabSubtitle,
            strings.settingsDebugModeSubtitle,
            strings.settingsExplorationReminderMinutes(
              settings.explorationReminderMinutes,
            ),
            strings.settingsVersion(kAppVersion),
          ]) {
            await tester.scrollUntilVisible(find.text(description), 150);
            await tester.pumpAndSettle();
            expectPaintedContrast(tester, description);
          }
          await tester.scrollUntilVisible(_themeTile, -150);
          await tester.pumpAndSettle();
          await tester.tap(_themeTile);
          await tester.pumpAndSettle();
          expect(find.byIcon(Icons.check_rounded), findsOneWidget);
          for (final description in [
            strings.settingsColorThemeSubtitle,
            strings.settingsThemeDarkDescription,
            strings.settingsThemeOledDescription,
            strings.settingsThemeHighContrastDescription,
          ]) {
            await tester.ensureVisible(find.text(description));
            await tester.pumpAndSettle();
            expectPaintedContrast(tester, description);
          }
        },
      );
    }

    testWidgets('text meets the AA contrast ratio', (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpScreen(tester);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });

    testWidgets('content is constrained and centered on a desktop viewport',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(1440, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await _pumpScreen(tester);
      final tile =
          tester.getRect(find.byKey(const Key('settingsDebugModeSwitch')));
      expect(tile.width, lessThanOrEqualTo(696));
      expect(tile.left, greaterThanOrEqualTo(372));
      expect(tile.right, lessThanOrEqualTo(1068));
      expect(tester.takeException(), isNull);
    });

    testWidgets('every control meets the 48px tap target', (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpScreen(tester);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('every control is named', (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpScreen(tester);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    for (final scale in const [1.0, 1.3, 2.0, 3.0]) {
      for (final size in const [Size(360, 640), Size(320, 568)]) {
        testWidgets('no overflow at ${scale}x on $size', (tester) async {
          await tester.binding.setSurfaceSize(size);
          addTearDown(() => tester.binding.setSurfaceSize(null));
          await expectNoOverflow(
            () => _pumpScreen(tester, textScale: scale),
            reason: '$scale x on $size',
          );
        });
      }
    }

    testWidgets('Settings theme row follows both theme entry points', (
      tester,
    ) async {
      void expectRow(String title, String choice) {
        for (final label in [title, choice]) {
          expect(
            find.descendant(of: _themeTile, matching: find.text(label)),
            findsOneWidget,
          );
        }
      }

      Future<void> tap(Finder target) async {
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      for (final locale in const [Locale('en'), Locale('es')]) {
        for (final mode in AppThemeMode.values) {
          await _pumpScreen(
            tester,
            locale: locale,
            initialPreferences: {'app_theme_mode': mode.index},
          );
          final l10n = AppLocalizations.of(
            tester.element(find.byType(SettingsScreen)),
          )!;
          final choices = {
            AppThemeMode.dark: l10n.settingsThemeDark,
            AppThemeMode.oled: l10n.settingsThemeOled,
            AppThemeMode.highContrast: l10n.settingsThemeHighContrast,
          };
          expectRow(l10n.settingsColorTheme, choices[mode]!);
          expect(find.text(l10n.paramColorScheme), findsNothing);
          expect(find.text(l10n.settingsPaletteSubtitle), findsNothing);
          await tap(_themeTile);
          expect(_sheetText(l10n.settingsColorTheme), findsOneWidget);
          for (final entry in choices.entries) {
            final option = _sheetText(entry.value);
            await tester.ensureVisible(option);
            await tester.pumpAndSettle();
            expect(
              tester.getSemantics(option).flagsCollection.isSelected,
              entry.key == mode ? Tristate.isTrue : Tristate.isFalse,
            );
          }
          await tester.ensureVisible(_sheetText(l10n.actionCancel));
          await tester.pumpAndSettle();
          await tap(_sheetText(l10n.actionCancel));
          expect(find.byType(BottomSheet), findsNothing);
          expectRow(l10n.settingsColorTheme, choices[mode]!);
        }
      }

      await _pumpScreen(tester);
      await tap(_themeTile);
      await tester.ensureVisible(_sheetText('OLED Black'));
      await tester.pumpAndSettle();
      await tap(_sheetText('OLED Black'));
      expectRow('Color Theme', 'OLED Black');
      for (final choice in ['High Contrast', 'OLED Black']) {
        await tap(find.text('Accessibility'));
        await tap(find.text('High Contrast'));
        await tap(find.byTooltip('Go back to previous screen'));
        expectRow('Color Theme', choice);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await _pumpScreen(tester, initialPreferences: null);
      expectRow('Color Theme', 'OLED Black');
    });

    testWidgets('the theme selector sheet is readable', (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpScreen(tester);
      await tester.tap(_themeTile);
      await tester.pumpAndSettle();
      expect(_sheetText('Color Theme'), findsOneWidget);
      for (final label in const [
        'Dark',
        'Cosmic purple theme with dark gray background',
        'OLED Black',
        'Pure black background for OLED displays',
        'High Contrast',
        'Maximum contrast for accessibility',
      ]) {
        expect(_sheetText(label), findsOneWidget);
      }
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });

    for (final about in [false, true]) {
      testWidgets('modal dismiss responds at every input edge (about=$about)',
          (tester) async {
        await _pumpScreen(tester);
        if (about) await _revealAbout(tester);
        for (var edge = 0; edge < 4; edge++) {
          await tester.tap(
            about ? find.text('About').hitTestable().first : _themeTile,
          );
          await tester.pumpAndSettle();
          final button =
              find.widgetWithText(TextButton, about ? 'Close' : 'Cancel');
          await tester.ensureVisible(button);
          await tester.pumpAndSettle();
          final rect = tester.getRect(button);
          final point = [
            Offset(rect.left + 1, rect.center.dy),
            Offset(rect.right - 1, rect.center.dy),
            Offset(rect.center.dx, rect.top + 1),
            Offset(rect.center.dx, rect.bottom - 1),
          ][edge];
          await tester.tapAt(point);
          await tester.pumpAndSettle();
          expect(find.byType(AlertDialog), findsNothing);
          expect(_sheetText('Color Theme'), findsNothing);
          expect(find.byType(SettingsScreen), findsOneWidget);
        }
      });
    }

    testWidgets('the about dialog is readable', (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpScreen(tester);
      await _revealAbout(tester);
      await tester.tap(find.text('About').hitTestable().first);
      await tester.pumpAndSettle();
      // The blurb explicitly overrode to textMuted at 3.70:1, which the
      // typography default fix could not reach.
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });

    testWidgets('opens the Flutter licence page from About after a retry',
        (tester) async {
      await _pumpScreen(tester);
      await _revealAbout(tester);
      await tester.tap(find.text('About').hitTestable().first);
      await tester.pumpAndSettle();

      final button = find.widgetWithText(TextButton, 'Licences and credits');
      expect(button, findsOneWidget);
      final messenger = tester.binding.defaultBinaryMessenger;
      // Keep the widget fixture below loadString's isolate threshold: fake
      // time cannot wait for that isolate. The unit test loads the full asset.
      final registry = File('THIRD_PARTY_NOTICES.md').readAsLinesSync();
      final start = registry.indexOf('<!-- registry:start -->');
      final notices = utf8.encode([
        ...registry.sublist(start, start + 3),
        registry
            .singleWhere((line) => line.startsWith('| flutter-ink-sparkle |')),
        '<!-- registry:end -->',
      ].join('\n'));
      var attempts = 0;
      messenger.setMockMessageHandler('flutter/assets', (message) async {
        expect(String.fromCharCodes(message!.buffer.asUint8List()),
            'THIRD_PARTY_NOTICES.md');
        if (++attempts == 1) return null;
        messenger.setMockMessageHandler('flutter/assets', null);
        return ByteData.sublistView(notices);
      });
      addTearDown(
          () => messenger.setMockMessageHandler('flutter/assets', null));

      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.byType(LicensePage), findsNothing);
      expect(button, findsNothing);
      expect(
        find.text('Unable to load licences and credits. Please try again.'),
        findsOneWidget,
      );

      // The feedback can cover the About tile at the bottom of Settings.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await tester.tap(find.text('About').hitTestable().first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(attempts, 2);
      expect(find.byType(LicensePage), findsOneWidget);
      final page = tester.widget<LicensePage>(find.byType(LicensePage));
      expect(page.applicationName, 'Fractal Forge');
      expect(page.applicationVersion, kAppVersion);

      final credit =
          find.text('Ink sparkle fragment shader from the Flutter framework');
      await tester.tap(credit.hitTestable());
      await tester.pumpAndSettle();
      expect(find.textContaining('The Flutter Authors'), findsOneWidget);
      expect(find.textContaining('BSD-3-Clause'), findsOneWidget);
    });

    testWidgets('Spanish credits button is named and at least 48 by 48',
        (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpScreen(tester, locale: const Locale('es'));
      await _revealAbout(tester, label: 'Acerca de');
      await tester.tap(find.text('Acerca de').hitTestable().first);
      await tester.pumpAndSettle();

      const label = 'Licencias y créditos';
      final button = find.widgetWithText(TextButton, label);
      expect(button, findsOneWidget);
      final node = tester.getSemantics(button);
      expect(node.label, label);
      expect(node.flagsCollection.isButton, isTrue);
      expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      expect(node.rect.width, greaterThanOrEqualTo(48));
      expect(node.rect.height, greaterThanOrEqualTo(48));
      handle.dispose();
    });

    testWidgets('the about dialog fits at large text', (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await expectNoOverflow(
        () async {
          await _pumpScreen(tester, textScale: 3);
          await tester.scrollUntilVisible(find.text('About'), 200);
          await tester.pumpAndSettle();
          await tester.tap(find.text('About').hitTestable().first);
          await tester.pumpAndSettle();
        },
        reason: 'About dialog at 3x text scale',
      );
    });
  });

  testWidgets('theme options have one selected keyboard action and persist',
      (tester) async {
    final handle = tester.ensureSemantics();
    final accessibility = await _pumpScreen(tester);
    var changes = 0;
    accessibility.addListener(() => changes++);

    for (final (index, choice) in [
      (title: 'OLED Black', mode: AppThemeMode.oled, next: 'High Contrast'),
      (title: 'High Contrast', mode: AppThemeMode.highContrast, next: 'Cancel'),
      (title: 'Dark', mode: AppThemeMode.dark, next: 'OLED Black'),
    ].indexed) {
      await tester.tap(_themeTile);
      await tester.pumpAndSettle();
      final option = _sheetText(choice.title);
      await tester.ensureVisible(option);
      await tester.pumpAndSettle();
      final node = tester.getSemantics(option);
      expect(node.flagsCollection.isButton, isTrue);
      expect(node.flagsCollection.isSelected, Tristate.isFalse);
      expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      bool checkDescendant(SemanticsNode child) {
        expect(child.getSemanticsData().hasAction(SemanticsAction.tap), isFalse,
            reason: 'No duplicate action stops');
        expect(child.flagsCollection.isFocused, Tristate.none,
            reason: 'No duplicate focus stops');
        child.visitChildren(checkDescendant);
        return true;
      }

      node.visitChildren(checkDescendant);

      final optionFocus = Focus.of(tester.element(option));
      optionFocus.requestFocus();
      await tester.pumpAndSettle();
      expect(tester.getSemantics(option).flagsCollection.isFocused,
          Tristate.isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(
        FocusManager.instance.primaryFocus,
        Focus.of(tester.element(_sheetText(choice.next))),
      );
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus, optionFocus);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(_sheetText('Color Theme'), findsNothing);
      expect(accessibility.themeMode, choice.mode);
      expect(changes, index + 1);
      final restored = await AccessibilityService.create();
      expect(restored.themeMode, choice.mode);
      restored.dispose();

      await tester.tap(_themeTile);
      await tester.pumpAndSettle();
      await tester.ensureVisible(option);
      await tester.pumpAndSettle();
      expect(tester.getSemantics(option).flagsCollection.isSelected,
          Tristate.isTrue);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
    }
    handle.dispose();
  });

  group('SettingsScreen content', () {
    testWidgets('shows the real app version, not a stale literal',
        (tester) async {
      await _pumpScreen(tester);
      await _revealAbout(tester);
      // Both the tile subtitle and the dialog carried their own copy; the tile
      // was 14 builds behind pubspec.
      expect(find.text('Version $kAppVersion'), findsOneWidget);

      await tester.tap(find.text('About').hitTestable().first);
      await tester.pumpAndSettle();
      expect(find.text('Version $kAppVersion'), findsWidgets);
      // The count omits diagnostics and non-fractal visualizations.
      final production = ModuleRegistry()
          .modules
          .where((m) =>
              !m.shaderAsset.startsWith('shaders/diagnostic/') &&
              !const {
                'hydrogen_orbital',
                'epicycles',
                'tesseract',
                'feedback_loop', 'sle_trace', 'fk_random_cluster', 'self_similar_measure', 'poisson_voronoi_crossing', 'uniform_spanning_tree', 'double_dimer', 'henon_recurrence',
              }.contains(m.id))
          .length;
      expect(find.textContaining('$production production fractals'),
          findsOneWidget);
      expect(find.text('Source code'), findsOneWidget);
      expect(find.text('View Fractal Forge on GitHub'), findsOneWidget);
      final sourceCode = tester.widget<ListTile>(
        find.widgetWithText(ListTile, 'Source code'),
      );
      expect((sourceCode.trailing as Icon).icon, Icons.open_in_new_rounded);
    });

    testWidgets('language selector names the active choice and each option',
        (tester) async {
      await _pumpScreen(tester);

      expect(
        find.bySemanticsLabel(RegExp(r'Language\s+System')),
        findsOneWidget,
      );
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      for (final title in ['System', 'English', 'Español']) {
        expect(find.widgetWithText(ListTile, title), findsOneWidget);
      }
      expect(find.text('English / Español'), findsNothing);
    });

    testWidgets('opens the canonical public source repository', (tester) async {
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      String? launchedUrl;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        (call) async {
          launchedUrl =
              (call.arguments as Map<Object?, Object?>)['url'] as String;
          return true;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );

      await _pumpScreen(tester);
      await _revealAbout(tester);
      await tester.tap(find.text('About').hitTestable().first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Source code'));
      await tester.pumpAndSettle();

      expect(
        launchedUrl,
        'https://github.com/TrebuchetDynamics/fractal-forge',
      );
      expect(find.text('Unable to open source code.'), findsNothing);
    });

    testWidgets('reports when the source code link cannot open',
        (tester) async {
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        (_) async => false,
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );

      await _pumpScreen(tester);
      await _revealAbout(tester);
      await tester.tap(find.text('About').hitTestable().first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Source code'));
      await tester.pumpAndSettle();

      expect(find.text('Unable to open source code.'), findsOneWidget);
    });

    testWidgets('labels localize to Spanish', (tester) async {
      await _pumpScreen(tester, locale: const Locale('es'));

      for (final label in const [
        'Idioma',
        'Sistema',
        'Accesibilidad',
        'Alto contraste, movimiento reducido, objetivos grandes',
        'Tema de color',
        'Oscuro',
        'Laboratorio de fórmulas',
      ]) {
        expect(find.text(label), findsWidgets, reason: label);
      }

      // The English source strings must be gone, not merely accompanied.
      for (final label in const [
        'Formula Lab',
        'Language',
        'About',
        'Color Theme',
        'Dark',
        'Customize color palettes',
        'Personaliza las paletas de color',
      ]) {
        expect(find.text(label), findsNothing, reason: label);
      }

      await tester.tap(_themeTile);
      await tester.pumpAndSettle();
      expect(_sheetText('Tema de color'), findsOneWidget);
      for (final label in const [
        'Oscuro',
        'Tema púrpura cósmico con fondo gris oscuro',
        'Negro OLED',
        'Fondo negro puro para pantallas OLED',
        'Alto contraste',
        'Contraste máximo para accesibilidad',
      ]) {
        expect(_sheetText(label), findsOneWidget);
      }
      expect(find.text('OLED Black'), findsNothing);
      await tester.tap(find.byTooltip('Cerrar'));
      await tester.pumpAndSettle();

      await _revealAbout(tester, label: 'Acerca de');
      expect(find.text('Acerca de'), findsWidgets);
      expect(find.text('Versión $kAppVersion'), findsOneWidget);
      await tester.tap(find.text('Acerca de').hitTestable().first);
      await tester.pumpAndSettle();
      expect(find.text('Código fuente'), findsOneWidget);
      expect(find.text('Ver Fractal Forge en GitHub'), findsOneWidget);
      expect(find.text('Source code'), findsNothing);
    });
  });
}
