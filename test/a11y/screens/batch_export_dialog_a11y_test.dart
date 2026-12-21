import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/number_wall_model.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/batch_export_service.dart';
import 'package:flutter_fractals/core/services/export/export_coordinator.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/export/batch_export_dialog.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

import '../../helpers/overflow_guard.dart';
import '../semantics/interactive_name_audit.dart';
import '../shared/a11y_test_helpers.dart';

/// Answers the directory prompt without opening a picker.
///
/// The real one blocks on a platform picker whose future never resolves under
/// test, which is why every state of this dialog past its first frame had gone
/// unmeasured.
class _FakeExportService extends ExportService {
  const _FakeExportService();

  @override
  Future<bool> chooseLinuxExportDirectory() async => true;
}

class _WallExportService extends ExportService {
  _WallExportService(this.directory, this.controller, {this.onCapture});

  final Directory directory;
  final FractalController controller;
  final VoidCallback? onCapture;
  final captures = <(String?, String?, double)>[];

  @override
  Future<Directory> getExportDirectory() async => directory;

  @override
  Future<Uint8List> captureWithOptions(
    GlobalKey boundaryKey, {
    required ExportOptions options,
    required double screenWidth,
    required double screenHeight,
    double? physicalScreenWidth,
    double? physicalScreenHeight,
    void Function(double)? onProgress,
    ExportCancellationToken? cancellationToken,
  }) async {
    captures.add((
      options.metadata?.title,
      controller.numberWallGrid?.prime.toString(),
      controller.view.zoom,
    ));
    onCapture?.call();
    return Uint8List.fromList(_onePixelPng);
  }
}

class _ThrowingDirectoryExportService extends ExportService {
  @override
  Future<bool> chooseLinuxExportDirectory() async {
    throw FileSystemException('Directory access denied');
  }
}

/// Models asynchronous preset certification/restoration (as used by Number
/// Walls), without relying on grid computation timing in a widget test.
class _DeferredBatchController extends FractalController {
  _DeferredBatchController(super.registry);

  bool rejectRestore = false;
  final releasePreset = Completer<void>();
  final releaseRestore = Completer<void>();
  bool restoring = false;
  VoidCallback? afterLoad;

  @override
  Future<void> applyPreset(FractalPreset preset) async {
    await releasePreset.future;
    await super.applyPreset(preset);
  }

  @override
  Future<bool> loadState({
    FractalModule? module,
    String? moduleId,
    required Map<String, Object> params,
    required FractalViewState view,
    bool transparentBackground = false,
    bool animateModule = false,
    VoidCallback? onCommitted,
    bool Function()? shouldCommit,
  }) async {
    restoring = true;
    if (rejectRestore) return false;
    await releaseRestore.future;
    final committed = await super.loadState(
      module: module,
      moduleId: moduleId,
      params: params,
      view: view,
      transparentBackground: transparentBackground,
      animateModule: animateModule,
      onCommitted: onCommitted,
      shouldCommit: shouldCommit,
    );
    afterLoad?.call();
    return committed;
  }
}

/// A 1x1 transparent PNG, so the tiles' Image.file has something to decode.
const _onePixelPng = <int>[
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, //
  0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52,
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
  0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41,
  0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00,
  0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE,
  0x42, 0x60, 0x82,
];

class _FakeBatchExportService implements BatchExportService {
  _FakeBatchExportService({
    required this.directory,
    this.itemCount = 0,
    this.failedItems = 0,
    this.throwError = false,
    this.contactSheet,
    this.onAppliedPreset,
    this.galleryCopyFailures = 0,
  });

  final void Function(FractalPreset)? onAppliedPreset;
  final Directory directory;
  final int itemCount;
  final int failedItems;
  final bool throwError;
  final File? contactSheet;
  final int galleryCopyFailures;
  int cancelCalls = 0;

  @override
  void cancelActiveExport() {
    cancelCalls++;
  }

  @override
  Future<BatchExportResult> exportPresets({
    required GlobalKey boundaryKey,
    required Future<void> Function(FractalPreset preset) applyPreset,
    required List<FractalPreset> presets,
    required ExportOptions options,
    required double screenWidth,
    required double screenHeight,
    required String moduleId,
    required String moduleDisplayName,
    required Map<String, Object> Function() currentParameters,
    required void Function(double overallProgress, BatchExportStatus status)?
        onProgress,
    required void Function(BatchExportItemResult item)? onItemDone,
    required bool Function() isCancelled,
  }) async {
    if (throwError) throw StateError('capture failed on preset 2 of 12');
    if (onAppliedPreset != null) {
      for (final preset in presets) {
        await applyPreset(preset);
        onAppliedPreset!(preset);
      }
    }
    final items = <BatchExportItemResult>[];
    for (var i = 0; i < itemCount; i++) {
      final file = File('${directory.path}/item$i.png');
      file.writeAsBytesSync(Uint8List.fromList(_onePixelPng));
      final item = BatchExportItemResult(
        preset: presets[i % presets.length],
        file: file,
        index: i,
      );
      items.add(item);
      onProgress?.call((i + 1) / itemCount,
          BatchExportingItem(i + 1, itemCount, item.preset));
      onItemDone?.call(item);
    }
    return BatchExportResult(
      directory: directory,
      items: items,
      failedItems: failedItems,
      contactSheet: contactSheet,
      galleryCopyFailures: galleryCopyFailures,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _BlockingCancelledBatchExportService implements BatchExportService {
  final Completer<void> started = Completer<void>();
  final Completer<void> cancelled = Completer<void>();
  int cancelCalls = 0;

  @override
  Future<BatchExportResult> exportPresets({
    required GlobalKey boundaryKey,
    required Future<void> Function(FractalPreset preset) applyPreset,
    required List<FractalPreset> presets,
    required ExportOptions options,
    required double screenWidth,
    required double screenHeight,
    required String moduleId,
    required String moduleDisplayName,
    required Map<String, Object> Function() currentParameters,
    required void Function(double overallProgress, BatchExportStatus status)?
        onProgress,
    required void Function(BatchExportItemResult item)? onItemDone,
    required bool Function() isCancelled,
  }) async {
    onProgress?.call(0.95, const BatchBuildingSheet());
    started.complete();
    await cancelled.future;
    throw const ExportCancelledException();
  }

  @override
  void cancelActiveExport() {
    cancelCalls++;
    if (!cancelled.isCompleted) cancelled.complete();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('BatchExportDialog accessibility', () {
    late Directory dir;
    late ModuleRegistry registry;
    late FractalController fractal;
    late PresetStore store;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      dir = Directory.systemTemp.createTempSync('batch_export_a11y_');
      registry = ModuleRegistry();
      fractal = FractalController(registry);
      store = await PresetStore.create();
    });

    tearDown(() {
      fractal.dispose();
      dir.deleteSync(recursive: true);
    });

    Future<void> pumpDialog(
      WidgetTester tester, {
      double textScale = 1.0,
      TextDirection direction = TextDirection.ltr,
      Size? size,
      int itemCount = 9,
      bool throwError = false,
      bool withContactSheet = true,
      Locale? locale = const Locale('en'),
      BatchExportService? batchExportService,
    }) async {
      if (size != null) {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
      }
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<FractalController>.value(value: fractal),
          Provider<ModuleRegistry>.value(value: registry),
          Provider<PresetStore>.value(value: store),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.dark,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: Directionality(textDirection: direction, child: child!),
          ),
          home: BatchExportDialog(
            boundaryKey: GlobalKey(),
            exportService: const _FakeExportService(),
            batchExportService: batchExportService ??
                _FakeBatchExportService(
                  directory: dir,
                  itemCount: itemCount,
                  throwError: throwError,
                  contactSheet:
                      withContactSheet ? File('${dir.path}/contact.png') : null,
                ),
          ),
        ),
      ));
      await pumpAccessibilityTestFrames(tester);
    }

    Future<void> pumpWallBatch(
      WidgetTester tester,
      _WallExportService export,
    ) async {
      await pumpDialog(
        tester,
        batchExportService: BatchExportService(
          exportService: export,
          // One sheet fits the built-ins and one valid user preset.
          contactSheetMaxTiles: fractal.module.builtInPresets.length + 1,
        ),
      );
      // Allow real file commits and the contact-sheet isolate between frames.
      final popScope = find.byWidgetPredicate((widget) => widget is PopScope);
      for (var i = 0; i < 1500; i++) {
        if (tester.widget<PopScope>(popScope).canPop) break;
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(tester.widget<PopScope>(popScope).canPop, isTrue);
      expect(tester.takeException(), isNull);
    }

    testWidgets('Number Walls skips a saved prime that cannot be recertified', (
      tester,
    ) async {
      final module = registry.byId('number_wall');
      final small = module.defaultPreset.copyWith(
        id: 'small',
        name: 'Small prime',
        isBuiltIn: false,
        params: {
          ...module.defaultPreset.params,
          'prime': '97',
          'rows': 4,
          'columns': 16,
        },
        view: fractal.view.copyWith(zoom: 7),
      );
      await tester.runAsync(() async {
        await fractal.loadState(
          module: module,
          params: small.params,
          view: small.view,
        );
        expect(
          await fractal.applyNumberWallPrime(
            '1000000000039',
            maxTrialDivisions: 600000,
          ),
          NumberWallPrimeStatus.verifiedPrime,
        );
        await store.saveUserPreset(
          small.copyWith(
            id: 'large',
            name: 'Large prime',
            params: fractal.params,
          ),
        );
        await store.saveUserPreset(small);
        await fractal.applyPreset(module.defaultPreset);
      });

      final export = _WallExportService(dir, fractal);
      final valid = [...module.builtInPresets, small];
      await pumpWallBatch(tester, export);
      expect(export.captures, [
        for (final preset in valid)
          (preset.name, preset.params['prime'], preset.view.zoom),
      ]);
      expect(
        find.text('${valid.length} of ${valid.length + 1} exported'),
        findsOneWidget,
      );
      expect(find.text('Large prime'), findsNothing);
      expect(find.text('Small prime'), findsOneWidget);
      final batch = dir.listSync().single as Directory;
      final names = batch.listSync().map((file) => file.uri.pathSegments.last);
      expect(names, hasLength(valid.length + 1));
      expect(
        names.where((name) => name.startsWith('contact_sheet_')),
        hasLength(1),
      );
      expect(names, isNot(contains(endsWith('_large_prime.png'))));
      expect(names, contains(endsWith('_small_prime.png')));
      await disposeAccessibilityTestWidget(tester);
    });

    for (final beforeLoad in [true, false]) {
      testWidgets(
        'Number Walls rejects ownership loss ${beforeLoad ? 'before' : 'after'} load',
        (tester) async {
          fractal.dispose();
          final deferred = _DeferredBatchController(registry);
          fractal = deferred;
          deferred.releaseRestore.complete();
          deferred.releasePreset.complete();
          final wall = registry.byId('number_wall');
          fractal.selectModule(wall);
          await pumpAccessibilityTestFrames(tester);
          expect(fractal.numberWallGrid, isNotNull);
          void switchModule() {
            deferred.afterLoad = null;
            fractal.selectModule(registry.byId('mandelbrot'), animate: false);
          }

          if (!beforeLoad) deferred.afterLoad = switchModule;
          final export = _WallExportService(
            dir,
            fractal,
            onCapture: beforeLoad ? switchModule : null,
          );
          await pumpWallBatch(tester, export);
          if (beforeLoad) {
            expect(export.captures.single.$1, wall.builtInPresets.first.name);
            expect(
              find.text('1 of ${wall.builtInPresets.length} exported'),
              findsOneWidget,
            );
          } else {
            expect(export.captures, isEmpty);
            expect(find.textContaining('Export failed'), findsOneWidget);
          }
          await disposeAccessibilityTestWidget(tester);
        },
      );
    }

    testWidgets('Number Walls cancellation during apply is not a failed item', (
      tester,
    ) async {
      fractal.selectModule(registry.byId('number_wall'));
      await pumpAccessibilityTestFrames(tester);
      expect(fractal.numberWallGrid, isNotNull);
      void cancelOnLoad() {
        if (!fractal.numberWallPending) return;
        fractal.removeListener(cancelOnLoad);
        tester
            .widget<AppBottomSheetHeader>(find.byType(AppBottomSheetHeader))
            .onClose!();
        fractal.cancelNumberWallRequest();
      }

      fractal.addListener(cancelOnLoad);
      final captured = <FractalPreset>[];
      await pumpDialog(
        tester,
        batchExportService: _FakeBatchExportService(
          directory: dir,
          onAppliedPreset: captured.add,
        ),
      );
      expect(captured, isEmpty);
      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.textContaining('Export failed'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'batch awaits preset application and restoration before closing',
        (tester) async {
      fractal.dispose();
      final deferred = _DeferredBatchController(registry);
      fractal = deferred;
      final initialView = fractal.view;
      final applied = <FractalPreset>[];
      await pumpDialog(tester,
          batchExportService: _FakeBatchExportService(
            directory: dir,
            onAppliedPreset: applied.add,
          ));
      expect(applied, isEmpty,
          reason: 'Capture must wait for asynchronous preset certification');
      expect(deferred.restoring, isFalse);

      deferred.releasePreset.complete();
      await tester.pump();
      expect(applied.length, fractal.module.builtInPresets.length);
      expect(deferred.restoring, isTrue);
      final popScope = find.byWidgetPredicate((widget) => widget is PopScope);
      expect(tester.widget<PopScope>(popScope).canPop, isFalse,
          reason: 'Export ownership must cover asynchronous restoration');

      deferred.releaseRestore.complete();
      await tester.pump();
      expect(tester.widget<PopScope>(popScope).canPop, isTrue);
      expect(fractal.view.zoom, initialView.zoom);
      expect(fractal.view.pan, initialView.pan);
      expect(fractal.view.rotation, initialView.rotation);
      expect(tester.takeException(), isNull);
    });

    testWidgets('restoration failure is reported and leaves Back enabled',
        (tester) async {
      fractal.dispose();
      final deferred = _DeferredBatchController(registry);
      fractal = deferred;
      final service = _FakeBatchExportService(directory: dir);
      await pumpDialog(tester, batchExportService: service);
      expect(deferred.restoring, isTrue);
      await tester.binding.handlePopRoute();
      expect(service.cancelCalls, 0);
      deferred.releaseRestore.completeError(StateError('Restore failed'));
      await tester.pump();
      await tester.pump();
      expect(find.textContaining('Could not restore the original view.'),
          findsOneWidget);
      expect(find.textContaining('Restore failed'), findsNothing);
      expect(find.text('Done'), findsNothing);
      expect(find.text('Close'), findsOneWidget);
      final popScope = find.byWidgetPredicate((widget) => widget is PopScope);
      expect(tester.widget<PopScope>(popScope).canPop, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'rejected ordinary restore shows localized recovery and Close',
      (tester) async {
        fractal.dispose();
        fractal = _DeferredBatchController(registry)..rejectRestore = true;
        await pumpDialog(
          tester,
          locale: const Locale('es'),
          batchExportService: _FakeBatchExportService(directory: dir),
        );
        final l10n = AppLocalizations.of(
          tester.element(find.byType(BatchExportDialog)),
        )!;
        expect(
          find.text(l10n.exportFailed(l10n.batchRestoreFailed)),
          findsOneWidget,
        );
        expect(find.text(l10n.batchExportDone), findsNothing);
        expect(find.text(l10n.actionClose), findsOneWidget);
        final popScope = find.byWidgetPredicate((widget) => widget is PopScope);
        expect(tester.widget<PopScope>(popScope).canPop, isTrue);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('a superseded restore leaves the new module and partial count',
        (tester) async {
      final wall = registry.byId('number_wall');
      fractal.selectModule(wall);
      await pumpAccessibilityTestFrames(tester);
      final next = registry.byId('mandelbrot');
      await pumpDialog(tester,
          batchExportService: _FakeBatchExportService(
            directory: dir,
            itemCount: 1,
            failedItems: wall.builtInPresets.length - 1,
            onAppliedPreset: (preset) {
              if (preset == wall.builtInPresets.last) {
                fractal.selectModule(next, animate: false);
              }
            },
          ));
      expect(fractal.module, next);
      expect(find.textContaining('Could not restore the original view.'),
          findsOneWidget);
      expect(find.text('1 of ${wall.builtInPresets.length} exported'),
          findsOneWidget);
      expect(find.text('Close'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    for (final outcome in ['finish', 'cancel', 'fail']) {
      testWidgets(
        'Number Walls restores the Continue-certified grid on $outcome',
        (tester) async {
          final wall = registry.byId('number_wall');
          await tester.runAsync(() async {
            await fractal.loadState(
              module: wall,
              params: {
                ...wall.defaultPreset.params,
                'prime': '97',
                'rows': 4,
                'columns': 16,
              },
              view: wall.defaultPreset.view.copyWith(
                zoom: 7,
                pan: Vector2(0.25, -0.5),
                rotation: Vector3(0, 0, 0.3),
              ),
              transparentBackground: true,
            );
            await fractal.applyNumberWallPrime(
              '1000000000039',
              maxTrialDivisions: 600000,
            );
          });
          final grid = fractal.numberWallGrid!;
          expect(grid.prime.toString(), '1000000000039');
          final params = fractal.params;
          final view = fractal.view;
          BigInt? lastPrime;
          await pumpDialog(
            tester,
            batchExportService: _FakeBatchExportService(
              directory: dir,
              onAppliedPreset: (preset) {
                if (preset != wall.builtInPresets.last) return;
                lastPrime = fractal.numberWallGrid!.prime;
                if (outcome == 'cancel') throw const ExportCancelledException();
                if (outcome == 'fail') throw StateError('capture failed');
              },
            ),
          );
          expect(lastPrime, BigInt.two);
          expect(fractal.numberWallGrid, same(grid));
          expect(fractal.params, params);
          expect(fractal.view.zoom, view.zoom);
          expect(fractal.view.pan, view.pan);
          expect(fractal.view.rotation, view.rotation);
          expect(fractal.transparentBackground, isTrue);
          expect(fractal.numberWallPending, isFalse);
          expect(find.text('Close'), findsOneWidget);
          expect(
            find.textContaining(switch (outcome) {
              'cancel' => 'Cancelled',
              'fail' => 'Please try again.',
              _ => 'Done',
            }),
            findsWidgets,
          );
          expect(tester.takeException(), isNull);
        },
      );
    }

    for (final (moduleId, legacyId) in [
      ('burning_ship', 'burning_ship_power4'),
      ('ostrowski_squared_16', 'neta_order16'),
    ]) {
      testWidgets('dialog applies the visible legacy preset $legacyId',
          (tester) async {
        fractal.selectModule(registry.byId(moduleId));
        final legacy = fractal.module.defaultPreset.copyWith(
          id: 'legacy-saved',
          moduleId: legacyId,
          name: 'Legacy saved',
          view: fractal.view.copyWith(zoom: 7),
        );
        await store.saveUserPreset(legacy);
        final initialView = fractal.view;
        var appliedLegacy = false;
        await pumpDialog(tester,
            batchExportService: _FakeBatchExportService(
              directory: dir,
              onAppliedPreset: (preset) {
                if (preset.id != legacy.id) return;
                appliedLegacy = true;
                expect(fractal.module.id, moduleId);
                expect(fractal.view.zoom, 7);
                if (moduleId == 'burning_ship') {
                  expect(fractal.params['power'], 4);
                }
              },
            ));
        expect(appliedLegacy, isTrue);
        expect(fractal.module.id, moduleId);
        expect(fractal.view.zoom, initialView.zoom);
      });
    }

    Future<void> openBatch(
      WidgetTester tester, {
      ExportService exportService = const _FakeExportService(),
      BatchExportService? batchExportService,
    }) async {
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: fractal),
          Provider.value(value: store),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(splashFactory: NoSplash.splashFactory),
          home: Builder(
              builder: (context) => TextButton(
                    onPressed: () => showDialog<void>(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => BatchExportDialog(
                        boundaryKey: GlobalKey(),
                        exportService: exportService,
                        batchExportService: batchExportService,
                      ),
                    ),
                    child: const Text('Open batch'),
                  )),
        ),
      ));
      await tester.tap(find.text('Open batch'));
      await tester.pumpAndSettle();
    }

    testWidgets('directory failure shows the error and Back closes the dialog',
        (tester) async {
      await openBatch(tester, exportService: _ThrowingDirectoryExportService());
      expect(find.textContaining('Export failed'), findsOneWidget);
      expect(find.textContaining('Check free space and write permissions'),
          findsOneWidget);
      expect(find.textContaining('Directory access denied'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(BatchExportDialog), findsNothing);
      expect(find.text('Open batch'), findsOneWidget);
    });

    for (final back in [true, false]) {
      testWidgets(
        '${back ? 'Back' : 'Header'} preserves completion during restore',
        (tester) async {
          fractal.dispose();
          final deferred = _DeferredBatchController(registry);
          fractal = deferred;
          final service = _FakeBatchExportService(
            directory: dir,
            itemCount: 2,
            galleryCopyFailures: back ? 0 : 2,
            onAppliedPreset: (_) {},
          );
          await openBatch(tester, batchExportService: service);
          final header = find.byType(AppBottomSheetHeader);
          final cancel = tester.widget<AppBottomSheetHeader>(header).onClose!;
          deferred.releasePreset.complete();
          await tester.pumpAndSettle();
          expect(deferred.restoring, isTrue);
          final status = find.text(
            back
                ? 'Done'
                : 'Done. 2 images not copied to the gallery (saved in the app folder only).',
          );
          expect(status, findsOneWidget);

          if (back) {
            await tester.binding.handlePopRoute();
          } else {
            // A header callback from the exporting frame can still arrive.
            cancel();
          }
          await tester.pumpAndSettle();
          expect(service.cancelCalls, 0);
          expect(status, findsOneWidget);
          expect(find.text('Cancelling…'), findsNothing);
          expect(tester.widget<AppBottomSheetHeader>(header).onClose, isNull);
          final popScope = find.byWidgetPredicate(
            (widget) => widget is PopScope,
          );
          expect(tester.widget<PopScope>(popScope).canPop, isFalse);

          deferred.releaseRestore.complete();
          await tester.pumpAndSettle();
          expect(status, findsOneWidget);
          expect(find.text('Close'), findsOneWidget);
          await tester.tap(find.byIcon(Icons.close_rounded));
          await tester.pumpAndSettle();
          expect(find.byType(BatchExportDialog), findsNothing);
          expect(service.cancelCalls, 0);
        },
      );
    }

    testWidgets('active Cancel reaches the service only once across restore', (
      tester,
    ) async {
      fractal.dispose();
      final deferred = _DeferredBatchController(registry);
      fractal = deferred;
      final service = _BlockingCancelledBatchExportService();
      await openBatch(tester, batchExportService: service);
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(service.cancelCalls, 1);
      expect(deferred.restoring, isTrue);
      expect(find.text('Cancelled'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(service.cancelCalls, 1);
      expect(find.text('Cancelled'), findsOneWidget);
      deferred.releaseRestore.complete();
      await tester.pumpAndSettle();
      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.text('Close'), findsOneWidget);
    });

    // With the services built inline the dialog never got past awaiting a
    // directory: status stayed empty and only the title, the close button and
    // the placeholder ever rendered. Anything asserted on that frame passes
    // whatever the rest of the dialog does.
    testWidgets('the injected services carry it past the first frame',
        (tester) async {
      await pumpDialog(tester);

      expect(find.text('Done'), findsOneWidget,
          reason: 'the dialog is still awaiting an export directory');
      expect(find.byType(GridView), findsOneWidget);
    });

    testWidgets('completion reports how many gallery copies failed',
        (tester) async {
      await pumpDialog(
        tester,
        textScale: 3,
        size: const Size(320, 568),
        batchExportService: _FakeBatchExportService(
          directory: dir,
          itemCount: 2,
          galleryCopyFailures: 2,
        ),
      );

      final status = find.text(
        'Done. 2 images not copied to the gallery (saved in the app folder only).',
      );
      expect(status, findsOneWidget);
      expect(tester.renderObject<RenderParagraph>(status).didExceedMaxLines,
          isFalse);
      expect(find.text('Done'), findsNothing);
      expect(find.byType(GridView), findsOneWidget);
      expect(tester.takeException(), isNull);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('every control is named exactly once', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpDialog(tester);
      final root = semanticsRoot(tester);

      expect(operableControlNames(root), isNotEmpty,
          reason: 'nothing rendered, so the rest would pass vacuously');
      expect(findUnnamedControls(root).map((c) => '$c').toList(), isEmpty);
      expect(findStackedStops(root), isEmpty);

      handle.dispose();
      await disposeAccessibilityTestWidget(tester);
    });

    // The grid sat in the only Expanded of a column of otherwise fixed chrome.
    // As the text scale grew the status line, error panel and saved-path footer
    // claimed the height and the grid was starved to nothing: every exported
    // image vanished from a dialog whose whole purpose is showing them.
    for (final scale in const [1.0, 1.3, 2.0, 3.0]) {
      for (final size in const [
        Size(360, 640),
        Size(320, 568),
        Size(640, 360),
      ]) {
        testWidgets('the grid keeps its items at ${scale}x on $size',
            (tester) async {
          await pumpDialog(tester, textScale: scale, size: size);

          expect(tester.getSize(find.byType(GridView)).height, greaterThan(0),
              reason: 'the grid collapsed, so the exports are not shown');
          // Height alone is not enough: a grid can measure a few pixels and
          // still show nothing. "Classic" is the first built-in preset, and at
          // 2.0x and above no preset name reached the screen at all.
          expect(find.text('Classic', skipOffstage: false), findsOneWidget,
              reason: 'no exported item is on screen');
          await disposeAccessibilityTestWidget(tester);
        });

        testWidgets('no overflow at ${scale}x on $size', (tester) async {
          await expectNoOverflow(
            () => pumpDialog(tester, textScale: scale, size: size),
            reason: '$scale x on $size',
          );
          await disposeAccessibilityTestWidget(tester);
        });

        testWidgets('no overflow reporting a failure at ${scale}x on $size',
            (tester) async {
          await expectNoOverflow(
            () => pumpDialog(tester,
                textScale: scale, size: size, throwError: true),
            reason: 'error state at ${scale}x on $size',
          );
          await disposeAccessibilityTestWidget(tester);
        });
      }
    }

    // The catch left the status line and the placeholder untouched, so a failed
    // run showed "Preparing…" above "Export failed" and "Done" below it.
    testWidgets('a failure is not reported as progress or success',
        (tester) async {
      await pumpDialog(tester, throwError: true);

      expect(find.textContaining('Export failed'), findsOneWidget);
      expect(find.text('Preparing…'), findsNothing);
      expect(find.text('Done'), findsNothing);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('RTL batch export isolates only the displayed paths',
        (tester) async {
      await pumpDialog(tester, direction: TextDirection.rtl,
          size: const Size(360, 800), textScale: 2);
      expect(find.text('Saved to: \u2066${dir.path}\u2069'), findsOneWidget);
      expect(find.textContaining('\u2066${dir.path}/contact.png\u2069'),
          findsOneWidget);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('partial export reports the count and saved paths',
        (tester) async {
      final sheet = File('${dir.path}/contact.png');
      await pumpDialog(tester,
          batchExportService: _FakeBatchExportService(
            directory: dir,
            itemCount: 3,
            failedItems: 1,
            contactSheet: sheet,
          ));

      expect(find.text('3 of 4 exported'), findsOneWidget);
      expect(find.text('Saved to: ${dir.path}'), findsOneWidget);
      expect(find.textContaining(sheet.path), findsOneWidget);
      expect(find.textContaining('Export failed'), findsNothing);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('batch progress follows a device language change mid-export',
        (tester) async {
      final dispatcher = tester.platformDispatcher;
      dispatcher.localesTestValue = const [Locale('en')];
      addTearDown(dispatcher.clearLocalesTestValue);
      final service = _BlockingCancelledBatchExportService();
      await pumpDialog(tester, batchExportService: service, locale: null);
      expect(find.text('Building contact sheet…'), findsOneWidget);
      dispatcher.localesTestValue = const [Locale('es')];
      await tester.pumpAndSettle();
      expect(find.text('Creando hoja de contactos…'), findsOneWidget);
      expect(find.text('Building contact sheet…'), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.text('Cancelado'), findsOneWidget);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('cancelling before the first item never reports done',
        (tester) async {
      final service = _BlockingCancelledBatchExportService();
      await pumpDialog(tester, batchExportService: service);
      await service.started.future;

      await tester.binding.handlePopRoute();
      await tester.pump();

      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.text('Done'), findsNothing);
      await disposeAccessibilityTestWidget(tester);
    });

    testWidgets('meets contrast and tap target guidelines', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpDialog(tester);

      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      handle.dispose();
      await disposeAccessibilityTestWidget(tester);
    });

    // The saved-path footer and the placeholder both used textMuted, which is
    // 3.92:1 against this dialog's background — below the 4.5:1 floor. The
    // guideline above does not catch it, so the colour is asserted directly.
    testWidgets('the saved-path footer is legible', (tester) async {
      await pumpDialog(tester);

      final footer = tester.widget<Text>(
        find.textContaining('Saved to:'),
      );
      expect(footer.style?.color, isNot(AppColors.textMuted));
      expect(footer.maxLines, 2,
          reason: 'an unbounded path grows without limit and starves the grid');
      await disposeAccessibilityTestWidget(tester);
    });
  });
}
