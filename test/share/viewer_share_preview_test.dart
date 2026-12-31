import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/viewer_test_app.dart';

Future<FractalController> _pumpViewer(
  WidgetTester tester,
  Future<Uint8List> Function(double) capture, {
  Size size = const Size(390, 844),
  double textScale = 1,
}) async {
  SharedPreferences.setMockInitialValues({});
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
  final registry = ModuleRegistry();
  final controller = FractalController(registry);
  final presets = await PresetStore.create();
  final renderer = await RendererSettingsService.create();
  final history = HistoryProvider(store: await HistoryStore.create());
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    history.dispose();
    controller.dispose();
    renderer.dispose();
  });
  await tester.pumpWidget(
    await viewerTestApp(
      controller: controller,
      textScale: textScale,
      rendererSettings: renderer,
      extraProviders: [
        Provider.value(value: presets),
        ChangeNotifierProvider.value(value: history),
      ],
      home: FractalViewerScreen(
        restoreViewerSession: false,
        exportService: ExportService(capture: capture),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

Future<void> _openShare(WidgetTester tester) async {
  await tester.ensureVisible(
    find.byKey(const ValueKey('viewerSaveShareButton')),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const ValueKey('viewerSaveShareButton')));
  await tester.pumpAndSettle();
  expect(find.byKey(const ValueKey('exportSaveButton')), findsOneWidget);
  expect(find.byKey(const ValueKey('exportShareButton')), findsOneWidget);
  expect(find.text('Copy link'), findsOneWidget);
  expect(find.text('Image settings'), findsOneWidget);
  expect(find.text('Include interactive link'), findsOneWidget);
  expect(find.byType(ExportOptionsSheet), findsOneWidget);
}

Uint8List _previewPng() {
  final image = img.Image(width: 12, height: 16);
  img.fill(image, color: img.ColorRgb8(24, 180, 210));
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  const landscape = Size(844, 390);
  final save = find.byKey(const Key('exportSaveButton'));
  final panel = find.byKey(const Key('viewerPanel'));

  for (final fails in [false, true]) {
    testWidgets(
      'short landscape keeps Save fully visible when the preview ${fails ? 'fails' : 'loads'}',
      (tester) async {
        final preview = Completer<Uint8List>();
        final controller = await _pumpViewer(
          tester,
          (_) => preview.future,
          size: landscape,
        );
        expect(controller.module.id, 'mandelbrot');
        await _openShare(tester);
        final loading = tester.getRect(save);
        if (fails) {
          preview.completeError(StateError('render boundary not available'));
        } else {
          preview.complete(_previewPng());
        }
        await tester.pumpAndSettle();
        if (fails) {
          expect(find.text('Preview unavailable'), findsOneWidget);
        } else {
          expect(tester.getSize(find.byType(Image)).height, 56);
        }
        final button = tester.getRect(save);
        expect(button, loading);
        expect(tester.getRect(panel).intersect(button), button);
        expect(save.hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('short landscape can scroll to Save at double text size', (
    tester,
  ) async {
    await _pumpViewer(
      tester,
      (_) async => _previewPng(),
      size: landscape,
      textScale: 2,
    );
    await _openShare(tester);
    await tester.ensureVisible(save);
    await tester.pumpAndSettle();
    final button = tester.getRect(save);
    expect(tester.getRect(panel).intersect(button), button);
    expect(save.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('viewer captures artwork preview without changing shared state', (
    tester,
  ) async {
    var captures = 0;
    final preview = Completer<Uint8List>();
    final controller = await _pumpViewer(tester, (ratio) {
      captures++;
      expect(ratio, greaterThan(0));
      expect(ratio, lessThanOrEqualTo(1));
      return preview.future;
    });
    final params = Map<String, dynamic>.from(controller.params);
    final view = controller.view;
    await _openShare(tester);
    expect(captures, 1);
    final initialLink =
        tester.widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet)).uri!;
    expect(initialLink.queryParameters['t'], controller.module.id);
    final bytes = _previewPng();
    preview.complete(bytes);
    await tester.pumpAndSettle();
    final image = find.descendant(
      of: find.byType(ExportOptionsSheet),
      matching: find.byType(Image),
    );
    expect(image, findsOneWidget);
    expect(tester.getSize(image).height, 128);
    expect((tester.widget<Image>(image).image as MemoryImage).bytes, bytes);
    expect(controller.params, params);
    expect(controller.view.pan, view.pan);
    expect(controller.view.zoom, view.zoom);
    expect(controller.view.rotation, view.rotation);
    expect(controller.view.trajectory, view.trajectory);
    expect(
      tester.widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet)).uri,
      initialLink,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('stale preview cannot replace a newer view or its link', (
    tester,
  ) async {
    final preview = Completer<Uint8List>();
    final newer = Completer<Uint8List>();
    var captures = 0;
    final controller = await _pumpViewer(
      tester,
      (_) => ++captures == 1 ? preview.future : newer.future,
    );
    await _openShare(tester);
    final link =
        tester.widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet)).uri!;
    final iterations = (controller.params['iterations'] as num).toInt() - 1;
    controller.updateParam('iterations', iterations);
    // Complete the real history debounce triggered by this intentional edit.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    final freshBytes = _previewPng();
    newer.complete(freshBytes);
    await tester.pumpAndSettle();
    preview.complete(_previewPng());
    await tester.pumpAndSettle();
    expect(
      tester.widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet)).uri,
      isNot(link),
    );
    final image = find.descendant(
      of: find.byType(ExportOptionsSheet),
      matching: find.byType(Image),
    );
    expect(
      (tester.widget<Image>(image).image as MemoryImage).bytes,
      same(freshBytes),
    );
    expect(controller.params['iterations'], iterations);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'preview deadline keeps link sharing usable and ignores late bytes',
    (tester) async {
      final preview = Completer<Uint8List>();
      await _pumpViewer(tester, (_) => preview.future);
      await _openShare(tester);
      final link = tester
          .widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet))
          .uri!;
      await tester.pump(const Duration(seconds: 3));
      expect(find.byType(ExportOptionsSheet), findsOneWidget);
      preview.complete(_previewPng());
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(ExportOptionsSheet),
          matching: find.byType(Image),
        ),
        findsNothing,
      );
      expect(
        tester.widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet)).uri,
        link,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('after a pan Copy link uses the new view even if previews fail',
      (tester) async {
    final writes = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          writes.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    var captures = 0;
    final controller = await _pumpViewer(tester, (_) async {
      captures++;
      throw StateError('render boundary not available');
    });
    await _openShare(tester);
    Uri link() => tester.widget<ExportOptionsSheet>(find.byType(ExportOptionsSheet)).uri!;
    final original = link();
    controller.updatePan(Vector2(-0.7, 0.11));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    final moved = link();
    expect(moved, isNot(original));
    expect(find.text('Preview unavailable'), findsOneWidget);
    await tester.tap(find.text('Copy link'));
    await tester.pumpAndSettle();
    expect(writes, [moved.toString()]);
    expect(captures, 2, reason: 'one preview per view, no image export');
    expect(find.byType(ExportOptionsSheet), findsNothing);
    expect(find.text('Link copied to clipboard'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a burst of camera edits clears the preview and takes one new frame',
      (tester) async {
    var captures = 0;
    final controller = await _pumpViewer(tester, (_) async {
      captures++;
      return _previewPng();
    });
    await _openShare(tester);
    final image = find.descendant(
      of: find.byType(ExportOptionsSheet),
      matching: find.byType(Image),
    );
    expect(image, findsOneWidget);
    for (var i = 1; i <= 5; i++) {
      controller.updatePan(Vector2(i / 10, 0));
      await tester.pump(const Duration(milliseconds: 50));
      expect(image, findsNothing);
      expect(captures, 1);
    }
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(captures, 2);
    expect(image, findsOneWidget);
    controller.selectModule(controller.registry.byId('julia'), animate: false);
    await tester.pumpAndSettle();
    expect(find.byType(ExportOptionsSheet), findsNothing);
    expect(captures, 2);
  });

  testWidgets('late preview completion after dismissal does not reopen sheet', (
    tester,
  ) async {
    var captures = 0;
    final preview = Completer<Uint8List>();
    await _pumpViewer(tester, (_) {
      captures++;
      return preview.future;
    });
    await _openShare(tester);
    expect(captures, 1);
    final close = find.byKey(const Key('viewerPanelClose'));
    await tester.tap(close);
    await tester.pumpAndSettle();
    expect(find.byType(ExportOptionsSheet), findsNothing);
    preview.complete(_previewPng());
    await tester.pumpAndSettle();
    expect(find.byType(ExportOptionsSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
