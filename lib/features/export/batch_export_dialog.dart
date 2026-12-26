import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_fractals/core/modules/fractals/elementary_ca.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/coupled_logistic_lattice.dart';
import 'package:flutter_fractals/core/services/export/batch_export_service.dart';
import 'package:flutter_fractals/core/services/export/export_coordinator.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/dla_3d_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/henon_recurrence_view.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/utils/bidi.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';

/// Describes progress without exposing service diagnostics to the user.
String batchExportStatus(BatchExportStatus status, AppLocalizations l10n) =>
    switch (status) {
      BatchExportingItem() => l10n.batchExportItem(
          status.index, status.total, status.preset.displayName(l10n)),
      BatchBuildingSheet() => l10n.batchBuildingSheet,
      BatchExportCompletion(wasCancelled: false) => l10n.batchExportDone,
      BatchExportCompletion(plannedItems: 0) => l10n.batchExportCancelled,
      BatchExportCompletion() => l10n.batchCancelledAfter(
          status.boundedCompletedItems, status.plannedItems),
    };

enum _BatchPhase { exporting, restoring, finished }

enum _BatchFailure { unsupported, storage, busy, export, restore }

class BatchExportDialog extends StatefulWidget {
  final GlobalKey boundaryKey;

  /// Backends, overridable so the dialog's states can be driven in a test.
  ///
  /// Both were constructed inline, and the first thing the dialog does is ask
  /// [ExportService] for an export directory — which opens a real picker. That
  /// future never resolves under test, so the dialog sat on its first frame
  /// with an empty status and an empty grid: the progress states, the item
  /// grid, the error panel and the saved-path footer had never been rendered.
  /// Both default to the real services.
  final ExportService? exportService;
  final BatchExportService? batchExportService;

  const BatchExportDialog({
    super.key,
    required this.boundaryKey,
    this.exportService,
    this.batchExportService,
  });

  @override
  State<BatchExportDialog> createState() => _BatchExportDialogState();
}

class _BatchExportDialogState extends State<BatchExportDialog> {
  late final BatchExportService _service;
  ExportService get _exportService =>
      widget.exportService ?? const ExportService();

  _BatchPhase _phase = _BatchPhase.exporting;
  bool _cancelled = false;
  double _progress = 0;
  String Function(AppLocalizations)? _status = (l10n) =>
      l10n.batchExportPreparing;
  Directory? _outDir;
  File? _contactSheet;
  final List<BatchExportItemResult> _items = [];
  _BatchFailure? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _run();
    });
  }

  Future<void> _run() async {
    if (kIsWeb) {
      setState(() {
        _phase = _BatchPhase.finished;
        _error = _BatchFailure.unsupported;
        _status = null;
      });
      return;
    }
    final controller = context.read<FractalController>();
    final presetStore = context.read<PresetStore>();
    final l10n = AppLocalizations.of(context)!;

    final initialModule = controller.module;
    // Freeze each applied preset before the batch pump yields. Resizing the
    // viewport bitmap would lose sites and rows in the Full HD output.
    final discrete = initialModule.id == coupledLogisticId ||
        initialModule.shaderAsset == elementaryCaShader ||
        initialModule.id == 'dla_3d' ||
        initialModule.id == 'henon_recurrence' ||
        initialModule.id == 'lorenz_3d' || initialModule.id == 'rossler_3d';
    late Future<Uint8List> Function(int, int) frozenPng;
    _service = widget.batchExportService ??
        (discrete
            ? BatchExportService(
                exportService: _exportService.withRasterizer(
                  (width, height, _) => frozenPng(width, height),
                ),
              )
            : const BatchExportService());
    final restore = controller.captureBatchRestore();
    var failed = 0;

    try {
      if (!await _exportService.chooseLinuxExportDirectory()) {
        if (!mounted) return;
        setState(() {
          _cancelled = true;
          _status = (l10n) => l10n.batchExportCancelled;
        });
        return;
      }
      if (!mounted) return;

      final builtIn = controller.module.builtInPresets;
      final user = await presetStore.loadUserPresets(controller.module.id);
      if (!mounted) return;
      final presets = <FractalPreset>[...builtIn, ...user];

      if (presets.isEmpty) {
        setState(() {
          _status = (l10n) => l10n.batchExportNoPresets;
        });
        return;
      }

      const options = ExportOptions(
        format: ExportFormat.png,
        resolution: ExportResolution.fullHd,
        embedMetadata: true,
      );

      controller.setTransparentBackground(options.transparentBackground);

      final size = MediaQuery.of(context).size;

      final result = await _service.exportPresets(
        boundaryKey: widget.boundaryKey,
        applyPreset: (preset) async {
          if (initialModule.id == 'number_wall' ||
              preset.moduleId == 'number_wall') {
            if (_cancelled) throw const ExportCancelledException();
            if (controller.module.id != initialModule.id ||
                !presetBelongsToModule(preset, initialModule.id)) {
              throw StateError('Number Walls batch lost its selected module');
            }
            // A rejected replay leaves the previous certified grid visible.
            final committed = await controller.loadState(
              module: initialModule,
              params: preset.params,
              view: preset.view,
              transparentBackground: controller.transparentBackground,
            );
            if (_cancelled) throw const ExportCancelledException();
            if (!committed || controller.module.id != initialModule.id) {
              throw StateError('Number Walls preset did not commit');
            }
            return;
          }
          if (discrete &&
              controller.module.id != initialModule.id) {
            throw StateError('Discrete batch lost its selected module');
          }
          if (!presetBelongsToModule(preset, controller.module.id)) return;
          await controller.applyPreset(preset);
          if (discrete) {
            final state = FractalRenderState(
              params: controller.params,
              view: controller.view,
              transparentBackground: options.transparentBackground,
            );
            // A batch can mix grid rules with 90 and 150. Keep the normal
            // shader boundary capture for those two, selected per preset.
            frozenPng = latticeRasterFor(initialModule, state)?.png ?? switch (initialModule.id) {
              _ when initialModule.shaderAsset == elementaryCaShader =>
                (_, _) => _exportService.capturePng(widget.boundaryKey,
                    pixelRatio: options.calculatePixelRatio(size.width, size.height)),
              'dla_3d' => DlaFrame(state).png,
              'henon_recurrence' => HenonRecurrenceFrame(state).png,
              _ => AttractorTrajectoryPainter.frozen(
                  FractalRenderSnapshot.trajectory(controller, state),
                ).png,
            };
          } else if (controller.module.id == 'langton_ant') {
            // The boundary is available only when the new exact grid has
            // painted. Waiting a fixed number of frames can save the prior
            // preset under this preset's name.
            final elapsed = Stopwatch()..start();
            const budget = Duration(seconds: 5);
            do {
              final remaining = budget - elapsed.elapsed;
              if (remaining <= Duration.zero) {
                throw TimeoutException('Langton ant frame did not render');
              }
              await WidgetsBinding.instance.endOfFrame.timeout(remaining);
            } while (!_cancelled && widget.boundaryKey.currentContext == null);
          }
        },
        presets: presets,
        options: options,
        screenWidth: size.width,
        screenHeight: size.height,
        moduleId: controller.module.id,
        moduleDisplayName: controller.module.displayName(l10n),
        currentParameters: () => controller.params,
        onProgress: (p, status) {
          if (!mounted) return;
          setState(() {
            _progress = p;
            _status = (l10n) => batchExportStatus(status, l10n);
          });
        },
        onItemDone: (item) {
          if (!mounted) return;
          setState(() {
            _items.add(item);
          });
        },
        isCancelled: () => _cancelled,
      );

      if (!mounted) return;
      setState(() {
        _outDir = result.directory;
        _contactSheet = result.contactSheet;
        final exported = result.items.length;
        failed = result.failedItems;
        final failures = result.galleryCopyFailures;
        final cancelled = _cancelled;
        _status = (l10n) {
          final status = cancelled
              ? l10n.batchExportCancelled
              : failed > 0
              ? l10n.batchExportPartial(exported, exported + failed)
              : l10n.batchExportDone;
          return failures > 0
              ? l10n.batchGalleryStatus(
                  status,
                  l10n.batchExportGalleryCopyFailed(failures),
                )
              : status;
        };
        _progress = 1.0;
      });
    } on ExportCancelledException {
      if (!mounted) return;
      setState(() {
        _cancelled = true;
        _status = (l10n) => l10n.batchExportCancelled;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = switch (e) {
          FileSystemException() => _BatchFailure.storage,
          ExportBusyException() => _BatchFailure.busy,
          UnsupportedError() => _BatchFailure.unsupported,
          _ => _BatchFailure.export,
        };
        // Left as-is this still read "Preparing…" under "Export failed".
        _status = null;
      });
    } finally {
      // Keep ownership until the original state commits, even on cancellation.
      if (mounted) setState(() => _phase = _BatchPhase.restoring);
      bool restored;
      try {
        restored = await restore();
      } catch (_) {
        restored = false;
      }
      if (mounted) {
        setState(() {
          if (!restored) {
            _error = _BatchFailure.restore;
            // Keep the partial count, but never report Done on rejection.
            if (failed == 0) _status = null;
          }
          _phase = _BatchPhase.finished;
        });
      }
    }
  }

  void _cancelOrClose() {
    if (_phase == _BatchPhase.restoring) return;
    if (_phase == _BatchPhase.finished) {
      Navigator.of(context).pop();
      return;
    }

    setState(() {
      _cancelled = true;
      _status = (l10n) => l10n.batchExportCancelling;
    });
    _service.cancelActiveExport();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final finished = _phase == _BatchPhase.finished;
    return PopScope(
      canPop: finished,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _cancelOrClose();
      },
      child: Dialog.fullscreen(
        backgroundColor: AppColors.background,
        child: SafeArea(
          child: Column(
            children: [
              AppBottomSheetHeader(
                icon: Icons.collections_rounded,
                title: l10n.batchExportTitle,
                subtitle: switch (_phase) {
                  _BatchPhase.exporting => l10n.batchExportCancel,
                  _BatchPhase.restoring => null,
                  _BatchPhase.finished => l10n.actionClose,
                },
                onClose: _phase == _BatchPhase.restoring
                    ? null
                    : _cancelOrClose,
              ),
              const Divider(height: 1, color: AppColors.divider),
              // Everything below the header scrolls as one body.
              //
              // It used to be fixed chrome around a single Expanded holding the
              // grid, so as the text scale grew the status line, error panel and
              // saved-path footer took the height and the grid was starved: at
              // 2.0x and above it measured 0px on every viewport tried and the
              // exported images simply were not shown, while the column
              // overflowed its bottom by up to 784px.
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.md),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _status?.call(l10n) ?? '',
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            LinearProgressIndicator(
                              value: finished ? 1.0 : _progress.clamp(0.0, 1.0),
                              backgroundColor: AppColors.surfaceVariant,
                              color: AppColors.primary,
                              minHeight: 6,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (_error case final failure?)
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            decoration: BoxDecoration(
                              color: AppColors.error.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color:
                                      AppColors.error.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline_rounded,
                                    color: AppColors.error),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Text(
                                    l10n.exportFailed(switch (failure) {
                                      _BatchFailure.unsupported =>
                                        l10n.failureUnsupported,
                                      _BatchFailure.storage =>
                                        l10n.failureStorage,
                                      _BatchFailure.busy => l10n.failureBusy,
                                      _BatchFailure.export => l10n.failureRetry,
                                      _BatchFailure.restore =>
                                        l10n.batchRestoreFailed,
                                    }),
                                    style: AppTypography.bodySmall
                                        .copyWith(color: AppColors.error),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      _items.isEmpty
                          ? Center(
                              // Silent when failure or cancellation is already
                              // reported by the primary status above.
                              child: _error != null || _cancelled
                                  ? const SizedBox.shrink()
                                  : Text(
                                      finished
                                          ? l10n.batchExportDone
                                          : l10n.batchExportPreparing,
                                      textAlign: TextAlign.center,
                                      style: AppTypography.bodyMedium.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                            )
                          : Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.lg),
                              child: GridView.builder(
                                // Sized by its content now that the body scrolls;
                                // the outer scroll view owns the scrolling.
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                ),
                                itemCount: _items.length,
                                itemBuilder: (context, index) {
                                  final item = _items[index];
                                  return _ExportThumbTile(
                                    name: item.preset.displayName(l10n),
                                    file: item.file,
                                  );
                                },
                              ),
                            ),
                      if (finished && _outDir != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            AppSpacing.md,
                            AppSpacing.lg,
                            AppSpacing.lg,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.batchExportLocation(
                                  isolateLtr(context, _outDir!.path),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.bodySmall
                                    .copyWith(color: AppColors.textSecondary),
                              ),
                              if (_contactSheet != null)
                                Padding(
                                  padding:
                                      const EdgeInsets.only(top: AppSpacing.xs),
                                  child: Text(
                                    l10n.batchSheetLocation(
                                      isolateLtr(context, _contactSheet!.path),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.bodySmall.copyWith(
                                        color: AppColors.textSecondary),
                                  ),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExportThumbTile extends StatelessWidget {
  final String name;
  final File file;

  const _ExportThumbTile({
    required this.name,
    required this.file,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border.withValues(alpha: 0.35)),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.file(
              file,
              fit: BoxFit.cover,
              cacheWidth: 256,
              cacheHeight: 256,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.75),
                    ],
                  ),
                ),
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelSmall.copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
