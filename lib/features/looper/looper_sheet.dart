import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/looper/looper_controller.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart'
    show AppSheetScaffold;
import 'package:flutter_fractals/shared/widgets/app_sheet_actions.dart';

class LooperSheet extends StatelessWidget {
  final LooperController controller;
  final bool isExporting;

  /// Opens Explore playback and settings even with a saved loop.
  final VoidCallback? onExploreSettings;
  final VoidCallback onClose;
  final VoidCallback onExportGif;

  /// Measures the two unblended endpoint rasters without moving the viewer.
  final Future<double> Function(LooperPlan)? measureSimilarity;
  final VoidCallback? onSuggestMiniCopy;

  /// Keeps looper feedback on the app messenger when embedded in the viewer.
  final ScaffoldMessengerState? feedbackMessenger;

  const LooperSheet({
    super.key,
    required this.controller,
    required this.isExporting,
    required this.onClose,
    this.onExploreSettings,
    required this.onExportGif,
    this.feedbackMessenger,
    this.measureSimilarity,
    this.onSuggestMiniCopy,
  });

  void _randomize(BuildContext context, int index, {bool append = false}) {
    final l10n = AppLocalizations.of(context)!;
    final label = LooperController.labelForIndex(index);
    final changed = !isExporting &&
        (append
            ? controller.addRandomPoint()
            : controller.randomizePoint(index));
    (feedbackMessenger ?? ScaffoldMessenger.of(context)).showSnackBar(SnackBar(
      // Leave the pinned actions usable immediately after a roll.
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md,
          MediaQuery.sizeOf(context).height / 2),
      content: Text(changed
          ? l10n.looperPointRandomized(label)
          : l10n.looperPointUnchanged(label)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AnimatedBuilder(
      animation: Listenable.merge([controller, controller.controller]),
      builder: (context, _) {
        final points = controller.points;
        final canRandomize = !isExporting && controller.canRandomizePoints;
        final largeText = MediaQuery.textScalerOf(context).scale(14) > 18;
        final seconds = controller.duration.inSeconds;
        final secondsLabel = l10n.looperSeconds(seconds);
        final seamless = controller.kind == LooperKind.seamlessZoom;
        final crossfadeLabel =
            l10n.looperCrossfadeValue(controller.crossfadePercent);
        final identicalKeyframes = controller.hasIdenticalKeyframes;
        final loopReady = controller.canLoop && !identicalKeyframes;
        final (statusText, statusIcon) = switch (points.length) {
          0 => (l10n.looperSetStartHint, Icons.looks_one_outlined),
          1 => (l10n.looperSetEndHint, Icons.looks_two_outlined),
          _ when seamless && !controller.supportsSeamlessZoom => (
              l10n.looperSeamlessUnsupported,
              Icons.info_outline
            ),
          _ when seamless && controller.seamlessKeyframesNeedCpu => (
              l10n.looperSeamlessCpuPrecision,
              Icons.info_outline
            ),
          _ when seamless && !controller.canLoop => (
              l10n.looperSeamlessDeeperB,
              Icons.info_outline
            ),
          _ when identicalKeyframes => (
              l10n.looperIdenticalKeyframes,
              Icons.info_outline
            ),
          final count => (
              l10n.looperReadyStatus(seamless ? 2 : count),
              Icons.check_circle_rounded
            ),
        };
        final sheet = AppSheetScaffold(
          inline: true,
          icon: Icons.loop_rounded,
          title: l10n.looperTitle,
          subtitle: largeText ? null : l10n.looperSubtitle,
          onClose: onClose,
          bodyPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md, vertical: AppSpacing.xs),
          body: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (onExploreSettings != null)
                TextButton.icon(
                  key: const Key('viewerAutoExploreButtonOptions'),
                  onPressed: isExporting ? null : onExploreSettings,
                  icon: const Icon(Icons.explore_outlined),
                  label: Text(l10n.viewerActionSettingsExplore),
                ),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  ChoiceChip(
                    label: Text(l10n.looperKeyframeLoop),
                    labelStyle: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface),
                    selected: !seamless,
                    onSelected: isExporting
                        ? null
                        : (_) => controller.setKind(LooperKind.keyframes),
                  ),
                  ChoiceChip(
                    label: Text(l10n.looperSeamlessZoom),
                    labelStyle: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface),
                    selected: seamless,
                    onSelected: isExporting
                        ? null
                        : (_) => controller.setKind(LooperKind.seamlessZoom),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Semantics(
                key: const ValueKey('looperWorkflowStatus'),
                container: true,
                liveRegion: true,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      statusIcon,
                      size: 20,
                      color: loopReady
                          ? AppColors.success
                          : AppColors.primaryLight,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        statusText,
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (controller.hasTrajectoryPoints)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    l10n.looperRandomUnavailableTrajectory,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.sm),
              for (var i = 0;
                  i < (seamless ? 2 : math.max(2, points.length));
                  i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: _KeyframeRow(
                    index: i,
                    point: i < points.length ? points[i] : null,
                    onCapture: i <= points.length
                        ? () => controller.setPointFromCurrent(i)
                        : null,
                    onRandomize: canRandomize && i <= points.length
                        ? () => _randomize(context, i)
                        : null,
                    onRemove: () => controller.removePoint(i),
                  ),
                ),
              if (!seamless && controller.canLoop)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const ValueKey('looperAddPointButton'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(48, 48),
                        ),
                        icon: const Icon(Icons.add_rounded),
                        label: Text(l10n.looperAddPoint(
                            LooperController.labelForIndex(points.length))),
                        onPressed: controller.addPointFromCurrent,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const ValueKey('looperAddRandomPointButton'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(48, 48),
                        ),
                        icon: const Icon(Icons.casino_outlined),
                        label: Text(l10n.looperAddRandomPoint),
                        onPressed: canRandomize
                            ? () =>
                                _randomize(context, points.length, append: true)
                            : null,
                      ),
                    ),
                  ],
                ),
              if (seamless) ...[
                if (onSuggestMiniCopy != null &&
                    controller.a != null &&
                    controller.supportsSeamlessZoom)
                  OutlinedButton(
                    key: const ValueKey('looperSuggestMiniCopyButton'),
                    onPressed: isExporting ? null : onSuggestMiniCopy,
                    child: Text(l10n.looperSuggestMiniCopy),
                  ),
                ExcludeSemantics(
                    child: Text(l10n.looperCrossfadeLabel(crossfadeLabel))),
                MergeSemantics(
                  child: Semantics(
                    label: l10n.looperCrossfade,
                    value: crossfadeLabel,
                    slider: true,
                    child: Slider(
                      key: const ValueKey('looperCrossfadeSlider'),
                      max: LooperPlan.maxCrossfadePercent.toDouble(),
                      divisions: LooperPlan.maxCrossfadePercent,
                      value: controller.crossfadePercent.toDouble(),
                      label: crossfadeLabel,
                      semanticFormatterCallback: (value) =>
                          l10n.looperCrossfadeValue(value.round()),
                      onChanged: !loopReady || isExporting
                          ? null
                          : (value) =>
                              controller.setCrossfadePercent(value.round()),
                    ),
                  ),
                ),
                if (controller.plan case final plan?
                    when measureSimilarity != null && !isExporting)
                  _SimilarityHint(
                    key: ValueKey((plan.points[0], plan.points[1])),
                    measure: () => measureSimilarity!(plan),
                  ),
              ],
              const SizedBox(height: AppSpacing.lg),
              // Both sides bounded. Unbounded, this row overflowed to the
              // right from a 1.3x text scale upward — 31px at 1.3x on a
              // 360-wide screen and 547px at 3.0x on a 320-wide one.
              // Excluded from semantics because the Semantics below
              // carries the same name and value for the slider.
              ExcludeSemantics(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.looperDuration,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        secondsLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                            fontFeatures: [FontFeature.tabularFigures()]),
                      ),
                    ),
                  ],
                ),
              ),
              // Named, or the slider announces only "6s" and never says
              // what the 6 seconds are.
              MergeSemantics(
                child: Semantics(
                  label: l10n.looperDuration,
                  value: secondsLabel,
                  hint: l10n.semanticSliderAdjust('1', '15'),
                  slider: true,
                  child: Slider(
                    key: const ValueKey('looperDurationSlider'),
                    min: 1,
                    max: 15,
                    divisions: 14,
                    value: seconds.toDouble().clamp(1, 15),
                    label: secondsLabel,
                    onChanged: (value) => controller.setDuration(
                      Duration(seconds: value.round()),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // The fixed header and footer must leave a scrollable row even at
          // 4x. Only the pinned labels are capped; the editor scales normally.
          actions: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 2,
            child: AppSheetActions(
              pinned: true,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md, vertical: AppSpacing.xs),
              stackBelow: MediaQuery.textScalerOf(context).scale(240),
              actions: [
                AppActionButton(
                  key: const ValueKey('looperPreviewButton'),
                  emphasis: AppActionEmphasis.secondary,
                  icon: largeText
                      ? null
                      : controller.isPlaying
                          ? Icons.stop_rounded
                          : Icons.play_arrow_rounded,
                  label: controller.isPlaying
                      ? l10n.looperStop
                      : l10n.looperPreview,
                  onPressed: loopReady ? controller.togglePreview : null,
                ),
                AppActionButton(
                  key: const ValueKey('looperExportGifButton'),
                  icon: largeText ? null : Icons.gif_box_rounded,
                  label: l10n.looperExportGif,
                  onPressed: loopReady && !isExporting ? onExportGif : null,
                ),
              ],
            ),
          ),
        );
        // Scrolling changes the rows' positions relative to the pinned footer.
        // Traverse in source order so Tab reaches each control exactly once.
        return FocusTraversalGroup(
            policy: WidgetOrderTraversalPolicy(), child: sheet);
      },
    );
  }
}

class _KeyframeRow extends StatelessWidget {
  final int index;
  final LooperPoint? point;
  final VoidCallback? onCapture;
  final VoidCallback? onRandomize;
  final VoidCallback onRemove;

  const _KeyframeRow({
    required this.index,
    required this.point,
    required this.onCapture,
    required this.onRandomize,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final label = LooperController.labelForIndex(index);
    final pose = point?.pose;
    final captureKey = ValueKey(switch (index) {
      0 => 'looperSetAButton',
      1 => 'looperSetBButton',
      _ => 'looperUpdatePoint$index',
    });
    const target = BoxConstraints(minWidth: 48, minHeight: 48);
    const captureIcon = Icon(Icons.center_focus_strong_outlined);
    final badge = _KeyframeBadge(label: label, filled: pose != null);
    return Row(
      children: [
        if (pose == null) ...[
          badge,
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: OutlinedButton.icon(
              key: captureKey,
              style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 48),
                  alignment: AlignmentDirectional.centerStart),
              onPressed: onCapture,
              icon: captureIcon,
              label: Text(index == 0 ? l10n.looperSetA : l10n.looperSetB),
            ),
          ),
        ] else ...[
          Expanded(
            child: MergeSemantics(
              child: Row(
                children: [
                  badge,
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      _summary(pose),
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            key: captureKey,
            tooltip: l10n.looperUpdatePoint(label),
            constraints: target,
            onPressed: onCapture,
            icon: captureIcon,
          ),
        ],
        IconButton(
          key: ValueKey(switch (index) {
            0 => 'looperRandomizeAButton',
            1 => 'looperRandomizeBButton',
            _ => 'looperRandomizePoint$index',
          }),
          tooltip: l10n.looperRandomizePoint(label),
          constraints: target,
          onPressed: onRandomize,
          icon: const Icon(Icons.casino_outlined),
        ),
        if (pose != null)
          IconButton(
            tooltip: l10n.looperRemovePoint(label),
            constraints: target,
            onPressed: onRemove,
            icon: const Icon(Icons.close_rounded),
          ),
      ],
    );
  }

  /// Symbols and numbers only, so it needs no translation. Non-breaking
  /// spaces keep each label with its value when the text wraps.
  static String _summary(LooperPose pose) =>
      'x\u00a0${_coordinate(pose.x, pose.z)} · '
      'y\u00a0${_coordinate(pose.y, pose.z)} · '
      '${pose.z.toStringAsPrecision(3)}×';

  /// Enough decimals to tell deep-zoom keyframes apart, even at 1e12×.
  static String _coordinate(double value, double zoom) {
    final decimals =
        zoom > 1 ? ((math.log(zoom) / math.ln10).ceil() + 3).clamp(3, 15) : 3;
    return value.toStringAsFixed(decimals);
  }
}

/// The keyframe letter. An empty slot's letter is decorative: its Set button
/// already names it.
class _KeyframeBadge extends StatelessWidget {
  final String label;
  final bool filled;

  const _KeyframeBadge({required this.label, required this.filled});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        excluding: !filled,
        child: Container(
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: filled ? AppColors.primary : Colors.transparent,
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            border: Border.all(
              color: filled ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: AppTypography.labelLarge.copyWith(
              color: filled ? Colors.white : AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
}

class _SimilarityHint extends StatefulWidget {
  const _SimilarityHint({required super.key, required this.measure});

  final Future<double> Function() measure;

  @override
  State<_SimilarityHint> createState() => _SimilarityHintState();
}

class _SimilarityHintState extends State<_SimilarityHint> {
  // Bucket boundaries in 8-bit grey levels (0–255 mean absolute difference).
  static const closeMatchMax = 12.0;
  static const partialMatchMax = 32.0;

  late final Future<double> _difference = widget.measure();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final style =
        AppTypography.bodySmall.copyWith(color: AppColors.textSecondary);
    return FutureBuilder<double>(
      future: _difference,
      builder: (context, snapshot) {
        final difference = snapshot.data;
        if (difference == null) {
          return Text(
              snapshot.hasError
                  ? l10n.looperSimilarityUnavailable
                  : l10n.looperSimilarityPending,
              style: style);
        }
        final match = switch (difference) {
          <= closeMatchMax => l10n.looperCloseMatch,
          <= partialMatchMax => l10n.looperPartialMatch,
          _ => l10n.looperPoorMatch,
        };
        return Text(match,
            style: style,
            semanticsLabel: l10n.looperSimilaritySemantics(match, difference));
      },
    );
  }
}
