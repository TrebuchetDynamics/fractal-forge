import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_chrome_layout.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_tool_button.dart';

class FractalViewControls extends StatelessWidget {
  final AnimationController fabController;
  final bool isExporting;
  final bool kaleidoscopeEnabled;
  final int kaleidoscopeSectors;
  final bool kaleidoscopeMirror;
  final bool looperPlaying;
  final bool looperHasLoop;
  final bool looperAvailable;
  final bool canGoPreviousFractal;
  final bool canGoNextFractal;
  final bool fourierEnabled;
  final bool textOverlayEnabled;
  final bool showFractalReport;

  /// Debug preference, independent of platform report availability.
  final bool showDebugReportShortcut;

  /// The header owns the shortcut when three targets cannot fit on the rail.
  final bool reportInHeader;
  final bool supportsAuxiliaryTools;
  final ViewerCommands commands;

  /// Single panel slot shared with the canvas, keyboard and header.
  final ViewerPanelHost panels;

  /// Whether the viewer is showing the discovery save chip.
  final bool saveOffered;

  /// An optional row below the toolbar that shares its entrance transition.
  final Widget? bottomRow;

  /// The short-screen shared scroll surface owns spacing, not OS safe insets.
  final bool compactViewport;

  const FractalViewControls({
    super.key,
    required this.fabController,
    required this.isExporting,
    required this.kaleidoscopeEnabled,
    required this.kaleidoscopeSectors,
    required this.kaleidoscopeMirror,
    required this.looperPlaying,
    this.looperHasLoop = false,
    this.looperAvailable = true,
    this.canGoPreviousFractal = false,
    this.canGoNextFractal = false,
    required this.fourierEnabled,
    required this.textOverlayEnabled,
    this.showFractalReport = false,
    this.showDebugReportShortcut = false,
    this.reportInHeader = false,
    this.compactViewport = false,
    this.supportsAuxiliaryTools = true,
    required this.commands,
    required this.panels,
    this.saveOffered = false,
    this.bottomRow,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    final settings = context.watch<RendererSettingsService?>();
    final rail = settings?.viewerToolOrder ?? ViewerToolLayout.rail;
    final hidden = settings?.hiddenViewerTools ?? const <ViewerTool>{};
    final service = context.watch<AutoExploreService?>();
    final autoExploreStatus = service == null
        ? null
        : AutoExploreControlStatus.fromPlayback(
            isExploring: service.isExploring,
            isPaused: service.isPaused,
            pausedByUserCorrection: service.pausedByUserCorrection,
          );
    final sideRail = isShortLandscape(mq.size);
    final debug = showDebugReportShortcut && showFractalReport;
    final pinReport = debug && !reportInHeader;
    final horizontalMargin =
        compactViewport ? 0.0 : (mq.size.width < 480 ? 8.0 : 16.0);
    final insets = EdgeInsets.fromLTRB(
      math.max(math.max(mq.padding.left, mq.viewPadding.left),
              mq.systemGestureInsets.left) +
          horizontalMargin,
      compactViewport ? 0 : 8,
      math.max(math.max(mq.padding.right, mq.viewPadding.right),
              mq.systemGestureInsets.right) +
          horizontalMargin,
      math.max(math.max(mq.padding.bottom, mq.viewPadding.bottom),
              mq.systemGestureInsets.bottom) +
          (compactViewport
              ? 0
              : sideRail && debug
                  ? 8
                  : 16),
    );
    final toolbar = Padding(
      padding: insets,
      child: Align(
        alignment: sideRail ? AlignmentDirectional.topStart : Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SizedBox(
            width: sideRail ? null : double.infinity,
            child: Material(
              key: const ValueKey('viewerFabColumn'),
              color: Theme.of(context).colorScheme.surface,
              elevation: 6,
              shadowColor: Colors.black.withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                // The themes define no quiet outline role, so the fallback
                // is pure white. The divider colour is the defined hairline.
                side: BorderSide(
                    color: Theme.of(context).dividerTheme.color ??
                        Theme.of(context).colorScheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: LayoutBuilder(builder: (context, constraints) {
                final target = AccessibleSizing.touchTargetSize(
                    largeTargets: context
                            .watch<AccessibilityService?>()
                            ?.largeTargetsEnabled ??
                        false);
                final toolContext = _toolContext(
                  context,
                  l10n,
                  autoExploreStatus: autoExploreStatus,
                );
                final primary = [
                  for (final (index, tool) in rail.indexed)
                    if (!hidden.contains(tool) &&
                        viewerToolVisible(tool, toolContext))
                      _railTool(tool, toolContext, index, showLabel: !sideRail),
                ];
                final availableWidth = constraints.maxWidth - 4;
                final primaryWidths = [
                  if (!sideRail)
                    for (final button in primary)
                      _captionWidth(context, button.label, target),
                ];
                final reportWidth = pinReport ? target : 0.0;
                final buttons = [
                  ...primary,
                  if (pinReport)
                    _ViewerTool(
                      toolKey: ViewerToolLayout.debugReportKey,
                      icon: ViewerToolLayout.debugReportIcon,
                      label: l10n.tooltipReportFractal,
                      showLabel: false,
                      sortOrder: ViewerToolLayout.rail.length.toDouble(),
                      onPressed: isExporting
                          ? null
                          : _action(commands.share.reportFractal),
                    ),
                ];
                if (buttons.isEmpty) return const SizedBox.shrink();
                Key? exportKey(_ViewerTool button) =>
                    button.toolKey == const ValueKey('viewerSaveShareButton')
                        ? const ValueKey('viewerExportButton')
                        : null;
                final split = primary.length;
                if (sideRail) {
                  final strip = SingleChildScrollView(
                    key: const ValueKey('viewerToolbarScroll'),
                    primary: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final button in buttons.take(split))
                          SizedBox(key: exportKey(button), child: button),
                      ],
                    ),
                  );
                  return SizedBox(
                    width: target + 4,
                    // The outer shared scroll has unbounded height.
                    height: compactViewport && debug
                        ? (pinReport ? 2 : 1) * target + 8
                        : null,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 2, vertical: 4),
                      child: FocusTraversalGroup(
                        policy: OrderedTraversalPolicy(),
                        child: pinReport
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Flexible(child: strip),
                                  ...buttons.skip(split)
                                ],
                              )
                            : strip,
                      ),
                    ),
                  );
                }
                final primaryWidth = math.max(
                  target,
                  availableWidth - reportWidth,
                );
                final widths = [
                  for (final width in primaryWidths)
                    math.min(primaryWidth, width),
                  if (pinReport) target,
                ];
                final totalWidth =
                    widths.fold(0.0, (sum, width) => sum + width);
                final extra =
                    math.max(0.0, availableWidth - totalWidth) / buttons.length;
                final cells = [
                  for (final (index, button) in buttons.indexed)
                    SizedBox(
                      key: exportKey(button),
                      width: widths[index] + extra,
                      child: button,
                    ),
                ];
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 2, vertical: 4),
                    child: FocusTraversalGroup(
                      policy: OrderedTraversalPolicy(),
                      child: IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                key: const ValueKey('viewerToolbarScroll'),
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: cells.take(split).toList(),
                                ),
                              ),
                            ),
                            ...cells.skip(split),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
    final row = bottomRow;
    return FadeTransition(
      opacity: fabController,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
            .animate(CurvedAnimation(
                parent: fabController, curve: AppAnimations.defaultCurve)),
        child: row == null
            ? toolbar
            : sideRail && debug && !compactViewport
                ? Stack(
                    alignment: Alignment.bottomRight, children: [toolbar, row])
                : compactViewport && (sideRail || debug)
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [toolbar, row])
                    : Column(children: [Expanded(child: toolbar), row]),
      ),
    );
  }

  double _captionWidth(BuildContext context, String caption, double target) {
    final painter = TextPainter(
      text: TextSpan(
          text: caption, style: Theme.of(context).textTheme.labelMedium),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final width = math.max(target, painter.width.ceilToDouble() + 8);
    painter.dispose();
    return width;
  }

  ViewerToolContext _toolContext(
    BuildContext context,
    AppLocalizations l10n, {
    AutoExploreControlStatus? autoExploreStatus,
  }) {
    return ViewerToolContext(
      l10n: l10n,
      commands: commands,
      onShowFullscreen: () => _showFullscreen(context),
      onShowRandomOptions: () => _showRandomOptions(context),
      onShowKaleidoscope: () => _showKaleidoscope(context),
      isExporting: isExporting,
      saveOffered: saveOffered,
      canGoPreviousFractal: canGoPreviousFractal,
      canGoNextFractal: canGoNextFractal,
      looperPlaying: looperPlaying,
      looperHasLoop: looperHasLoop,
      looperAvailable: looperAvailable,
      kaleidoscopeEnabled: kaleidoscopeEnabled,
      fourierEnabled: fourierEnabled,
      textOverlayEnabled: textOverlayEnabled,
      supportsAuxiliaryTools: supportsAuxiliaryTools,
      autoExploreStatus: autoExploreStatus,
    );
  }

  VoidCallback? _action(VoidCallback? action) {
    if (action == null) return null;
    final panel = panels.active;
    return panels.bind(() {
      panel?.close(ViewerPanelClose.action);
      action();
    });
  }

  _ViewerTool _railTool(ViewerTool tool, ViewerToolContext context, int order,
      {required bool showLabel}) {
    final presentation = resolveViewerTool(tool, context);
    return _ViewerTool(
      toolKey: ValueKey(ViewerToolLayout.keyOf(tool)),
      icon: presentation.icon,
      label: presentation.caption ?? presentation.semanticLabel,
      semanticLabel: presentation.semanticLabel,
      selected: presentation.selected,
      primary: presentation.primary,
      showLabel: showLabel,
      sortOrder: order.toDouble(),
      open: panels.active?.tool == tool,
      toggled: tool == ViewerTool.play ? null : presentation.selected,
      semanticHint: presentation.hint,
      focusNode: panels.trigger(tool),
      onPressed: _action(presentation.onPressed),
      onLongPress: _action(presentation.onLongPress),
    );
  }

  void _showFullscreen(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    panels.show(
      tool: ViewerTool.fullscreen,
      trigger: panels.trigger(ViewerTool.fullscreen),
      title: l10n.tooltipFullscreen,
      preferredSize: const Size(320, 144),
      builder: (context, panel) {
        final settings = context.watch<RendererSettingsService>();
        return SwitchListTile.adaptive(
          title: Text(l10n.fullscreenAutoHideExit),
          value: settings.fullscreenAutoHide,
          onChanged: (value) {
            if (panel.isCurrent) settings.setFullscreenAutoHide(value);
          },
        );
      },
    );
  }

  void _showRandomOptions(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final presentation = commands.presentation;
    final openCategories = presentation.openRandomCategories;
    commands.motion.pauseMotion?.call();
    panels.show(
      tool: ViewerTool.randomFractal,
      trigger: panels.trigger(ViewerTool.randomFractal),
      preferredSize: const Size(400, 420),
      title: l10n.randomOptionsTitle,
      builder: (context, panel) {
        Widget option(String id, IconData icon, String label,
                String description, VoidCallback command) =>
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _ViewerTool(
                toolKey: ValueKey('randomOption_$id'),
                icon: icon,
                label: label,
                description: description,
                trailingIcon: Icons.chevron_right_rounded,
                row: true,
                onPressed: () {
                  if (!panel.isCurrent) return;
                  panel.close(ViewerPanelClose.action);
                  command();
                },
              ),
            );
        return Column(children: [
          Text(l10n.randomOptionsSubtitle),
          option(
              'fractal',
              Icons.shuffle_rounded,
              l10n.tooltipRandomFractal,
              l10n.randomOptionsCatalogDescription,
              presentation.openRandomFractal),
          option(
              'params',
              Icons.casino_outlined,
              l10n.hudRandomizeTooltip,
              l10n.randomOptionsParamsDescription,
              presentation.randomizeParams),
          option(
              'colors',
              Icons.palette_outlined,
              l10n.randomOptionsColors,
              l10n.randomOptionsColorsDescription,
              presentation.randomizePalette ?? presentation.cycleColorScheme),
          if (openCategories != null)
            option(
                'categories',
                Icons.category_outlined,
                l10n.randomCategoriesTitle,
                l10n.randomCategoriesSubtitle,
                openCategories),
        ]);
      },
    );
  }

  void _showKaleidoscope(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    var selectedSectors = kaleidoscopeSectors;
    var mirrorEnabled = kaleidoscopeMirror;
    commands.motion.pauseMotion?.call();
    panels.show(
      tool: ViewerTool.kaleidoscope,
      trigger: panels.trigger(ViewerTool.kaleidoscope),
      title: l10n.kaleidoscopeOptionsTitle,
      preferredSize: const Size(400, 420),
      builder: (context, panel) => StatefulBuilder(
        builder: (context, setSheetState) {
          final colors = Theme.of(context).colorScheme;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.kaleidoscopeOptionsSubtitle),
                Text(
                  l10n.kaleidoscopeWedgeCount,
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final scale =
                        MediaQuery.textScalerOf(context).scale(12) / 12;
                    final columns = scale > 1.5 ? 2 : 4;
                    // gridDelegate form instead of GridView.count:
                    // mainAxisExtent is not a GridView.count parameter on all
                    // supported SDK versions.
                    return GridView(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: AppSpacing.sm,
                        mainAxisSpacing: AppSpacing.sm,
                        mainAxisExtent: math.max(
                          24 * scale,
                          AccessibleSizing.touchTargetSize(
                            largeTargets: context
                                    .watch<AccessibilityService?>()
                                    ?.largeTargetsEnabled ??
                                false,
                          ),
                        ),
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        // Every value FractalController.setKaleidoscopeSectors can
                        // hold: it clamps to 4..16 and snaps odd inputs down to even,
                        // so a gap here means an unselectable, unreachable-by-chip
                        // state rather than a missing shortcut.
                        for (final sectors in const [4, 6, 8, 10, 12, 14, 16])
                          ChoiceChip(
                            // Fill the grid cell so every chip has one width.
                            label: SizedBox(
                                width: double.infinity,
                                child: Text('$sectors',
                                    textAlign: TextAlign.center)),
                            selected: selectedSectors == sectors,
                            showCheckmark: false,
                            selectedColor:
                                colors.primary.withValues(alpha: 0.28),
                            backgroundColor:
                                AppColors.surfaceVariant.withValues(alpha: 0.9),
                            side: BorderSide(
                              color: selectedSectors == sectors
                                  ? colors.primary
                                  : AppColors.glassBorder,
                            ),
                            labelStyle: AppTypography.labelMedium.copyWith(
                              color: selectedSectors == sectors
                                  ? colors.onSurface
                                  : AppColors.textSecondary,
                              fontWeight: selectedSectors == sectors
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                            onSelected: (_) {
                              if (!panel.isCurrent) return;
                              selectedSectors = sectors;
                              commands.presentation
                                  .setKaleidoscopeSectors(sectors);
                              setSheetState(() {});
                            },
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                SwitchListTile.adaptive(
                  secondary: const Icon(Icons.flip_rounded),
                  title: Text(l10n.kaleidoscopeMirrorWedges),
                  subtitle: Text(l10n.kaleidoscopeMirrorWedgesDescription),
                  value: mirrorEnabled,
                  onChanged: (value) {
                    if (!panel.isCurrent) return;
                    mirrorEnabled = value;
                    commands.presentation.setKaleidoscopeMirror(value);
                    setSheetState(() {});
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Keep all input, haptics and semantics on AppToolButton. The caption is a
/// paint-only layer over the same hit region, never a second tap handler.
class _ViewerTool extends StatefulWidget {
  final Key toolKey;
  final IconData icon;
  final String label;
  final String? semanticLabel;
  final String? semanticHint;
  final String? description;
  final IconData? trailingIcon;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool open;
  final FocusNode? focusNode;
  final bool row;
  final bool primary;
  final bool showLabel;
  final bool? selected;
  final bool? toggled;
  final double? sortOrder;

  const _ViewerTool(
      {required this.toolKey,
      required this.icon,
      required this.label,
      this.semanticLabel,
      this.semanticHint,
      this.description,
      this.trailingIcon,
      this.onPressed,
      this.onLongPress,
      this.open = false,
      this.focusNode,
      this.row = false,
      this.primary = false,
      this.showLabel = true,
      this.selected,
      this.toggled,
      this.sortOrder});

  @override
  State<_ViewerTool> createState() => _ViewerToolState();
}

class _ViewerToolState extends State<_ViewerTool> {
  bool _focused = false;
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final target = AccessibleSizing.touchTargetSize(
        largeTargets:
            context.watch<AccessibilityService?>()?.largeTargetsEnabled ??
                false);
    final lavender = AppColors.primaryLight.computeLuminance();
    final background = colors.surface.computeLuminance();
    final accent = colors.primary != HighContrastColors.primary &&
            (lavender + .05) / (background + .05) >= 3
        ? AppColors.primaryLight
        : colors.primary;
    final disabled = widget.onPressed == null && widget.onLongPress == null;
    final foreground = widget.primary
        ? colors.onPrimary
        : widget.selected == true
            ? colors.onSecondaryContainer
            : colors.onSurface;
    final trailingIcon = widget.trailingIcon;
    final caption = Text(
      widget.label,
      textAlign: widget.row ? TextAlign.start : TextAlign.center,
      style: Theme.of(
        context,
      ).textTheme.labelMedium!.copyWith(color: foreground),
    );
    // Row icons belong to the label, not a second floating-button surface.
    // Keep the shared input/semantics layer without painting its circle.
    final visual = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.row ? 12 : 0,
        vertical: 8,
      ),
      child: !widget.showLabel
          ? Icon(widget.icon, size: 22, color: foreground)
          : widget.row
              ? Row(children: [
                  Icon(widget.icon, size: 22, color: foreground),
                  const SizedBox(width: 12),
                  Expanded(
                    child: widget.description == null
                        ? caption
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              caption,
                              const SizedBox(height: 2),
                              Text(widget.description!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                          color: widget.primary ||
                                                  widget.selected == true
                                              ? foreground
                                              : AppColors.textSecondary)),
                            ],
                          ),
                  ),
                  if (trailingIcon != null)
                    Icon(trailingIcon,
                        size: 20,
                        color: disabled && widget.description != null
                            ? foreground.withValues(alpha: 0.38)
                            : foreground),
                ])
              : Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(widget.icon, size: 22, color: foreground),
                  const SizedBox(height: 4),
                  caption
                ]),
    );
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) => setState(() => _focused = focused),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) {
          if (mounted) setState(() => _hovered = false);
        },
        child: Listener(
          onPointerDown: (_) => setState(() => _pressed = true),
          onPointerUp: (_) {
            if (mounted) setState(() => _pressed = false);
          },
          onPointerCancel: (_) {
            if (mounted) setState(() => _pressed = false);
          },
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: 0,
                  alwaysIncludeSemantics: true,
                  child: FloatingActionButtonWidget(
                    key: widget.toolKey,
                    focusNode: widget.focusNode,
                    icon: widget.icon,
                    tooltip: widget.semanticLabel ?? widget.label,
                    semanticHint: widget.semanticHint,
                    onPressed: widget.onPressed,
                    onLongPress: widget.onLongPress,
                    selected: widget.selected,
                    toggled: widget.toggled,
                    sortOrder: widget.sortOrder,
                    surfaceAlignment: widget.row
                        ? AlignmentDirectional.centerStart
                        : Alignment.center,
                  ),
                ),
              ),
              IgnorePointer(
                  child: ExcludeSemantics(
                      child: Container(
                margin: null,
                constraints:
                    BoxConstraints(minWidth: target, minHeight: target),
                // Rows and rail tools share one state layer. A row paints its
                // focus ring in the foreground, so focus does not shift or
                // shrink the label.
                foregroundDecoration: widget.row && _focused
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: HighContrastColors.focusIndicator,
                            width: AccessibleSizing.focusIndicatorWidth),
                      )
                    : null,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: widget.primary
                      ? colors.primary.withValues(
                          alpha: disabled
                              ? 0.38
                              : _pressed
                                  ? 0.8
                                  : _hovered
                                      ? 0.9
                                      : 1)
                      : widget.selected == true
                          ? colors.secondaryContainer
                          : !disabled && (_hovered || _pressed)
                              ? colors.onSurface
                                  .withValues(alpha: _pressed ? 0.12 : 0.08)
                              : Colors.transparent,
                  border: widget.row
                      ? null
                      : Border.all(
                          color: _focused
                              ? HighContrastColors.focusIndicator
                              : widget.open
                                  ? accent
                                  : Colors.transparent,
                          width: AccessibleSizing.focusIndicatorWidth),
                ),
                // Keep the reason for a disabled action readable.
                child: Opacity(
                  opacity: disabled && widget.description == null ? 0.38 : 1,
                  child: visual,
                ),
              ))),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compatibility name for viewer callers; input and painting are shared.
class FloatingActionButtonWidget extends AppToolButton {
  final bool isCompact;

  const FloatingActionButtonWidget({
    super.key,
    required super.icon,
    required super.tooltip,
    super.focusNode,
    super.semanticHint,
    super.onPressed,
    super.onLongPress,
    super.isPrimary,
    this.isCompact = false,
    super.selected,
    super.toggled,
    super.delay,
    super.sortOrder,
    super.surfaceAlignment,
  });
}
