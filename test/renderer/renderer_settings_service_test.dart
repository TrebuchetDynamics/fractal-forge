import 'dart:async';

import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _PreferencesStore extends InMemorySharedPreferencesStore {
  _PreferencesStore([Map<String, Object> data = const {}])
      : super.withData(data);

  Future<bool> Function(String key) accept = (_) async => true;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (!await accept(key)) return false;
    return super.setValue(valueType, key, value);
  }
}

void main() {
  group('RendererSettingsService', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    void expectControlDefaults(RendererSettingsService service) {
      expect(service.dragSensitivity, 1.0);
      expect(service.doubleTapZoomEnabled, isTrue);
      expect(service.viewerToolOrder, ViewerToolLayout.rail);
      expect(service.hiddenViewerTools, isEmpty);
    }

    test(
      'fullscreen visibility and first-use hint persist independently',
      () async {
        final settings = await RendererSettingsService.create();
        addTearDown(settings.dispose);
        expect(settings.fullscreenAutoHide, isTrue);
        expect(await settings.setFullscreenAutoHide(false), isTrue);
        expect(settings.fullscreenHintSeen, isFalse);
        await settings.markFullscreenHintSeen();
        final restored = await RendererSettingsService.create();
        addTearDown(restored.dispose);
        expect(restored.fullscreenHintSeen, isTrue);
        expect(restored.fullscreenAutoHide, isFalse);
      },
    );

    test(
      'legacy order keeps hidden choices and appends direct tools once',
      () async {
        const legacy = [
          'saveShare',
          'play',
          'palette',
          'controls',
          'randomFractal',
          'previous',
        ];
        SharedPreferences.setMockInitialValues({
          'viewer_tool_order': legacy,
          'viewer_hidden_tools': ['saveShare'],
        });
        final settings = await RendererSettingsService.create();
        addTearDown(settings.dispose);
        expect(settings.viewerToolOrder.map((t) => t.name), [
          ...legacy.skip(1),
          'fullscreen',
          'kaleidoscope',
          'fourier',
          'textOverlay',
        ]);
        expect(settings.hiddenViewerTools, {ViewerTool.saveShare});
        final custom = settings.viewerToolOrder.reversed.toList();
        expect(await settings.setViewerToolOrder(custom), isTrue);
        expect(
          await settings.setViewerToolVisible(ViewerTool.fourier, false),
          isTrue,
        );
        final restored = await RendererSettingsService.create();
        addTearDown(restored.dispose);
        expect(restored.viewerToolOrder, custom);
        expect(restored.hiddenViewerTools, {
          ViewerTool.saveShare,
          ViewerTool.fourier,
        });
        await restored.restoreViewerToolbar();
        expectControlDefaults(restored);
      },
    );

    test('direct-tool order loses only the Share slot across restart', () async {
      const old = [
        'textOverlay', 'fourier', 'play', 'controls', 'saveShare',
        'fullscreen', 'previous', 'palette', 'kaleidoscope', 'randomFractal',
      ];
      SharedPreferences.setMockInitialValues({
        'viewer_tool_order': old,
        'viewer_hidden_tools': ['palette', 'saveShare'],
      });
      final settings = await RendererSettingsService.create();
      addTearDown(settings.dispose);
      expect(settings.viewerToolOrder.map((tool) => tool.name),
          old.where((name) => name != 'saveShare'));
      expect(settings.hiddenViewerTools, {ViewerTool.palette, ViewerTool.saveShare});
      expect(await settings.setViewerToolVisible(ViewerTool.saveShare, true), isTrue);
      final restored = await RendererSettingsService.create();
      addTearDown(restored.dispose);
      expect(restored.viewerToolOrder, settings.viewerToolOrder);
      expect(restored.hiddenViewerTools, {ViewerTool.palette});
    });

    test('Debug and Controls reject failed writes and retain the latest choice',
        () async {
      final store = _PreferencesStore({'flutter.debug_mode_enabled': 'true'});
      SharedPreferencesStorePlatform.instance = store;
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      addTearDown(service.dispose);
      final reversed = ViewerToolLayout.rail.reversed.toList();

      void check(RendererSettingsService settings, bool changed) {
        expect(settings.debugModeEnabled, changed);
        if (!changed) return expectControlDefaults(settings);
        expect(settings.dragSensitivity, 1.5);
        expect(settings.doubleTapZoomEnabled, isFalse);
        expect(settings.viewerToolOrder, reversed);
        expect(settings.hiddenViewerTools, {ViewerTool.palette});
      }

      check(service, false);
      for (final failure in ['reject', 'throw', 'retry']) {
        store.accept = (_) async {
          if (failure == 'throw') throw StateError('Storage unavailable');
          return failure == 'retry';
        };
        final saved = failure == 'retry';
        expect(await service.setDebugModeEnabled(true), saved);
        expect(await service.setDragSensitivity(1.5), saved);
        expect(await service.setDoubleTapZoomEnabled(false), saved);
        expect(await service.setViewerToolOrder(reversed), saved);
        expect(await service.setViewerToolVisible(ViewerTool.palette, false),
            saved);
        check(service, saved);
        final cached = RendererSettingsService(prefs);
        addTearDown(cached.dispose);
        check(cached, saved);
        await prefs.reload();
        final restored = await RendererSettingsService.create();
        addTearDown(restored.dispose);
        check(restored, saved);
      }
    });

    test('restore snapshots visibility after rollback and stops on order failure',
        () async {
      final store = _PreferencesStore({
        'flutter.viewer_tool_order':
            ViewerToolLayout.rail.reversed.map((tool) => tool.name).toList(),
        'flutter.viewer_hidden_tools': ['palette'],
      });
      SharedPreferencesStorePlatform.instance = store;
      final service = await RendererSettingsService.create();
      addTearDown(service.dispose);
      store.accept = (key) async => key != 'flutter.viewer_tool_order';
      expect(await service.restoreViewerToolbar(), isFalse);
      expect(service.viewerToolOrder, ViewerToolLayout.rail.reversed);
      expect(service.hiddenViewerTools, {ViewerTool.palette});
      expect(service.restoringToolbar, isFalse);

      final pending = Completer<bool>();
      store.accept = (_) {
        store.accept = (_) async => true;
        return pending.future;
      };
      final show = service.setViewerToolVisible(ViewerTool.palette, true);
      final restore = service.restoreViewerToolbar();
      expect(service.restoringToolbar, isTrue);
      expect(service.hiddenViewerTools, isEmpty);
      pending.complete(false);
      expect(await show, isFalse);
      expect(await restore, isTrue);
      expectControlDefaults(service);
    });

    test('rapid edits serialize per key and silence superseded failures',
        () async {
      final store = _PreferencesStore();
      SharedPreferencesStorePlatform.instance = store;
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      addTearDown(service.dispose);
      final first = <String, Completer<bool>>{};
      final writes = <String>[];
      store.accept = (key) async {
        writes.add(key);
        if (first.containsKey(key)) return true;
        return (first[key] = Completer<bool>()).future;
      };
      final order = ViewerToolLayout.rail.toList();
      order.insert(1, order.removeAt(0));
      final older = [
        service.setDragSensitivity(1.2),
        service.setViewerToolOrder(order),
        service.setDebugModeEnabled(true),
      ];
      order.insert(2, order.removeAt(1));
      expect(service.viewerToolOrder, isNot(order));
      final newer = [
        service.setDragSensitivity(1.8),
        service.setViewerToolOrder(order),
        service.setDebugModeEnabled(false),
        service.setViewerToolVisible(ViewerTool.play, false),
      ];
      var settled = false;
      final toolbar =
          service.waitForToolbarWrites().then((_) => settled = true);
      await Future<void>.delayed(Duration.zero);
      expect(
          writes,
          unorderedEquals([
            'flutter.drag_sensitivity',
            'flutter.viewer_tool_order',
            'flutter.debug_mode_enabled',
            'flutter.viewer_hidden_tools',
          ]));
      expect(service.dragSensitivity, 1.8);
      expect(service.debugModeEnabled, isFalse);
      expect(service.viewerToolOrder, order);
      expect(service.viewerToolOrder.clear, throwsUnsupportedError);
      expect(service.hiddenViewerTools.clear, throwsUnsupportedError);
      first['flutter.drag_sensitivity']!.complete(false);
      first['flutter.viewer_tool_order']!
          .completeError(StateError('unavailable'));
      first['flutter.debug_mode_enabled']!.complete(false);
      expect(await Future.wait(older), everyElement(isTrue));
      expect(service.hiddenViewerTools, {ViewerTool.play});
      expect(prefs.getStringList('viewer_hidden_tools'), ['play']);
      expect(settled, isFalse);
      first['flutter.viewer_hidden_tools']!.complete(true);
      await toolbar;
      expect(await Future.wait(newer), everyElement(isTrue));
      await prefs.reload();
      final restored = RendererSettingsService(prefs);
      addTearDown(restored.dispose);
      for (final settings in [service, restored]) {
        expect(settings.dragSensitivity, 1.8);
        expect(settings.debugModeEnabled, isFalse);
        expect(settings.viewerToolOrder, order);
        expect(settings.hiddenViewerTools, {ViewerTool.play});
      }
    });

    test(
        'current failure restores an earlier success; disposal silences rollback',
        () async {
      final store = _PreferencesStore();
      SharedPreferencesStorePlatform.instance = store;
      final settings = await RendererSettingsService.create();
      final changes = <double>[];
      settings.addListener(() => changes.add(settings.dragSensitivity));
      final first = Completer<bool>();
      store.accept = (_) => first.future;
      final saved = settings.setDragSensitivity(1.3);
      final failed = settings.setDragSensitivity(1.6);
      await Future<void>.delayed(Duration.zero);
      store.accept = (_) async => false;
      first.complete(true);
      expect(await saved, isTrue);
      expect(await failed, isFalse);
      expect(changes, [1.3, 1.6, 1.3]);
      expect(await settings.setDragSensitivity(1.3), isTrue);
      expect(await settings.setViewerToolOrder([]), isFalse);
      expect(await settings.setViewerToolVisible(ViewerTool.report, false),
          isFalse);
      final last = Completer<bool>();
      store.accept = (_) => last.future;
      final pending = settings.setDragSensitivity(2);
      settings.dispose();
      last.complete(false);
      expect(await pending, isTrue);
      expect(changes, [1.3, 1.6, 1.3, 2]);
    });

    test('fresh controls keep default gestures and rail', () async {
      final service = await RendererSettingsService.create();
      addTearDown(service.dispose);
      expectControlDefaults(service);
    });

    test(
      'Edit hint stays seen in memory when preferences cannot be written',
      () async {
        SharedPreferencesStorePlatform.instance = _PreferencesStore()
          ..accept = (_) async => throw StateError('Storage unavailable');
        final service = await RendererSettingsService.create();
        addTearDown(service.dispose);
        expect(service.editHintSeen, isFalse);
        await service.markEditHintSeen();
        expect(service.editHintSeen, isTrue);
      },
    );

    test('every controls change persists and notifies', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      addTearDown(service.dispose);
      RendererSettingsService restored() {
        final instance = RendererSettingsService(prefs);
        addTearDown(instance.dispose);
        return instance;
      }

      var changes = 0;
      service.addListener(() => changes++);
      await service.setDragSensitivity(2.0);
      expect(restored().dragSensitivity, 2.0);
      await service.setDoubleTapZoomEnabled(false);
      expect(restored().doubleTapZoomEnabled, isFalse);
      final order = ViewerToolLayout.rail.reversed.toList();
      await service.setViewerToolOrder(order);
      expect(restored().viewerToolOrder, order);
      await service.setViewerToolVisible(ViewerTool.palette, false);
      expect(restored().hiddenViewerTools, {ViewerTool.palette});
      await service.setViewerToolVisible(ViewerTool.palette, true);
      expect(restored().hiddenViewerTools, isEmpty);
      expect(changes, 5);
    });

    for (final (scenario, drag, order, hidden)
        in <(String, Object, Object, Object)>[
      ('wrong types', '2.0', false, 'palette'),
      ('out of range, missing and unknown tools', 3.0, ['play'], ['wallpaper']),
      (
        'non-finite and duplicate tools',
        double.nan,
        ['previous', 'play', 'play', 'palette', 'randomFractal', 'saveShare'],
        ['palette', 'palette']
      ),
    ]) {
      test('invalid controls ($scenario) use defaults', () async {
        SharedPreferences.setMockInitialValues({
          'drag_sensitivity': drag,
          'double_tap_zoom_enabled': 'false',
          'viewer_tool_order': order,
          'viewer_hidden_tools': hidden,
        });
        final service = await RendererSettingsService.create();
        addTearDown(service.dispose);
        expectControlDefaults(service);
      });
    }

    test('defaults to auto backend mode when no value stored', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      expect(service.backendMode, equals(RendererBackendMode.auto));
    });

    for (final entry in <String, Object>{
      'int': 42,
      'bool': true,
      'string-list': <String>['cpuOnly'],
    }.entries) {
      test('constructor defaults to auto and preserves stored ${entry.key}',
          () async {
        SharedPreferences.setMockInitialValues({
          'renderer_backend_mode': entry.value,
        });
        final prefs = await SharedPreferences.getInstance();

        final service = RendererSettingsService(prefs);
        addTearDown(service.dispose);

        expect(service.backendMode, equals(RendererBackendMode.auto));
        expect(prefs.get('renderer_backend_mode'), equals(entry.value));
      });

      test('create defaults to auto and preserves stored ${entry.key}',
          () async {
        SharedPreferences.setMockInitialValues({
          'renderer_backend_mode': entry.value,
        });

        final service = await RendererSettingsService.create();
        addTearDown(service.dispose);
        final prefs = await SharedPreferences.getInstance();

        expect(service.backendMode, equals(RendererBackendMode.auto));
        expect(prefs.get('renderer_backend_mode'), equals(entry.value));
      });
    }

    test('setBackendMode persists to SharedPreferences', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);

      await service.setBackendMode(RendererBackendMode.cpuOnly);

      // Re-create service from same prefs to verify persistence.
      final service2 = RendererSettingsService(prefs);
      expect(service2.backendMode, equals(RendererBackendMode.cpuOnly));
    });

    test('setBackendMode notifies listeners', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);

      var notified = false;
      service.addListener(() => notified = true);

      await service.setBackendMode(RendererBackendMode.gpuOnly);

      expect(notified, isTrue);
    });

    test('setBackendMode does not notify if mode is unchanged', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);

      var callCount = 0;
      service.addListener(() => callCount++);

      await service.setBackendMode(RendererBackendMode.auto);

      expect(callCount, equals(0));
    });

    test('decodes cpuOnly from stored string', () async {
      SharedPreferences.setMockInitialValues({
        'renderer_backend_mode': 'cpuOnly',
      });
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      expect(service.backendMode, equals(RendererBackendMode.cpuOnly));
    });

    test('decodes gpuOnly from stored string', () async {
      SharedPreferences.setMockInitialValues({
        'renderer_backend_mode': 'gpuOnly',
      });
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      expect(service.backendMode, equals(RendererBackendMode.gpuOnly));
    });

    test('decodes unknown string as auto', () async {
      SharedPreferences.setMockInitialValues({
        'renderer_backend_mode': 'notAValidMode',
      });
      final prefs = await SharedPreferences.getInstance();
      final service = RendererSettingsService(prefs);
      expect(service.backendMode, equals(RendererBackendMode.auto));
    });
  });
}
