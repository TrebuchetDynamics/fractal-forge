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

  /// An optional zoom row that shares the toolbar's entrance transition.
  final Widget? bottomRow;

  /// Whether the zoom row fits beside the fixed rail instead of below it.
  final bool zoomBesideRail;

  /// The short-screen shared scroll surface owns spacing, not OS safe insets.
  final bool compactViewport;

  const FractalViewControls({
    super.key,
    required this.fabController,
    required this.isExporting,
    required this.kaleidoscopeEnabled,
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
    this.zoomBesideRail = false,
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
    final accessibility = context.watch<AccessibilityService?>();
    final target = AccessibleSizing.touchTargetSize(
      largeTargets: accessibility?.largeTargetsEnabled ?? false,
    );
    final toolContext = _toolContext(
      context,
      l10n,
      autoExploreStatus: autoExploreStatus,
    );
    final buttons = [
      for (final (index, tool) in rail.indexed)
        if (!hidden.contains(tool) && viewerToolVisible(tool, toolContext))
          _toolButton(tool, toolContext, index),
    ];
    const gap = ViewerChromeLayout.toolbarMargin;
    final axis = sideRail ? Axis.vertical : Axis.horizontal;
    final reducedMotion =
        mq.disableAnimations || (accessibility?.reducedMotionEnabled ?? false);
    final padding = EdgeInsets.fromLTRB(
      math.max(
            math.max(mq.padding.left, mq.viewPadding.left),
            mq.systemGestureInsets.left,
          ) +
          gap,
      sideRail && !compactViewport ? gap : 0,
      math.max(
            math.max(mq.padding.right, mq.viewPadding.right),
            mq.systemGestureInsets.right,
          ) +
          gap,
      gap,
    );
    final paddedToolbar = Padding(
      padding: padding,
      child: Align(
        alignment: sideRail
            ? AlignmentDirectional.centerStart
            : Alignment.bottomCenter,
        child: SizedBox(
          key: const ValueKey('viewerFabColumn'),
          width: sideRail ? target : null,
          // In the shared scroll column, keep one scrolling target in debug mode.
          height: !sideRail || (compactViewport && debug) ? target : null,
          child: FocusTraversalGroup(
            key: const PageStorageKey('viewerToolbar'),
            policy: OrderedTraversalPolicy(),
            child: Flex(
              direction: axis,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: ViewerToolbarStrip(
                    axis: axis,
                    buttons: buttons,
                    reducedMotion: reducedMotion,
                    pinnedEnd: pinReport,
                  ),
                ),
                if (pinReport)
                  FloatingActionButtonWidget(
                    key: ViewerToolLayout.debugReportKey,
                    viewerToolbar: true,
                    icon: ViewerToolLayout.debugReportIcon,
                    tooltip: l10n.tooltipReportFractal,
                    sortOrder: ViewerToolLayout.rail.length.toDouble(),
                    onPressed: isExporting
                        ? null
                        : _action(commands.share.reportFractal),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    // The default above/below tooltip would cover the next rail button.
    final start = Directionality.of(context) == TextDirection.ltr
        ? padding.left
        : padding.right;
    final toolbar = TooltipTheme(
      data: TooltipTheme.of(context).copyWith(
        verticalOffset: target / 2,
        margin: sideRail
            ? EdgeInsetsDirectional.only(start: start + target)
            : null,
      ),
      child: paddedToolbar,
    );
    final row = bottomRow;
    // The shared scroll column already ends above system navigation.
    final controls = Padding(
      padding: EdgeInsets.only(
        bottom: compactViewport
            ? 0
            : math.max(
                math.max(mq.padding.bottom, mq.viewPadding.bottom),
                mq.systemGestureInsets.bottom,
              ),
      ),
      child: row == null
          ? toolbar
          : zoomBesideRail && !compactViewport
          ? Stack(alignment: Alignment.bottomRight, children: [toolbar, row])
          : compactViewport
          ? Column(mainAxisSize: MainAxisSize.min, children: [toolbar, row])
          : Column(
              children: [
                Expanded(child: toolbar),
                row,
              ],
            ),
    );
    if (reducedMotion) {
      return controls;
    }
    return FadeTransition(
      opacity: fabController,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
            .animate(
              CurvedAnimation(
                parent: fabController,
                curve: AppAnimations.defaultCurve,
              ),
            ),
        child: controls,
      ),
    );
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

  /// Build the fixed header action with the same input and panel bindings as
  /// the scrolling tools, but outside their traversal order.
  Widget buildShareButton(BuildContext context) => _toolButton(
    ViewerTool.saveShare,
    _toolContext(context, AppLocalizations.of(context)!),
    null,
  );

  Widget _toolButton(ViewerTool tool, ViewerToolContext context, int? order) {
    final presentation = resolveViewerTool(tool, context);
    final button = FloatingActionButtonWidget(
      key: ValueKey(ViewerToolLayout.keyOf(tool)),
      viewerToolbar: true,
      icon: presentation.icon,
      tooltip: presentation.semanticLabel,
      selected: presentation.selected,
      accented: tool == ViewerTool.saveShare,
      isPrimary: presentation.primary,
      sortOrder: order?.toDouble(),
      panelOpen: panels.active?.tool == tool,
      toggled: tool == ViewerTool.play ? null : presentation.selected,
      semanticHint: presentation.hint,
      focusNode: panels.trigger(tool),
      onPressed: _action(presentation.onPressed),
      onLongPress: _action(presentation.onLongPress),
    );
    return tool == ViewerTool.saveShare
        ? SizedBox(key: const ValueKey('viewerExportButton'), child: button)
        : button;
  }

  void _showFullscreen(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    panels.show(
      tool: ViewerTool.fullscreen,
      trigger: panels.trigger(ViewerTool.fullscreen),
      title: l10n.tooltipFullscreen,
      preferredSize: const Size(320, 168),
      builder: (context, panel) {
        final settings = context.watch<RendererSettingsService>();
        return SwitchListTile.adaptive(
          title: Text(l10n.fullscreenAutoHideExit),
          subtitle: Text(l10n.fullscreenExitHint),
          value: settings.fullscreenAutoHide,
          onChanged: (value) async {
            if (!panel.isCurrent) return;
            final saved = await settings.setFullscreenAutoHide(value);
            if (!saved && context.mounted && panel.isCurrent) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.settingsPreferenceSaveFailed)),
              );
            }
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
      preferredSize: const Size.fromWidth(320),
      title: l10n.randomOptionsTitle,
      builder: (context, panel) {
        Widget option(
          String id,
          IconData icon,
          String label,
          String description,
          VoidCallback command,
        ) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: _ViewerTool(
            toolKey: ValueKey('randomOption_$id'),
            icon: icon,
            label: label,
            description: description,
            trailingIcon: Icons.chevron_right_rounded,
            onPressed: () {
              if (!panel.isCurrent) return;
              panel.close(ViewerPanelClose.action);
              command();
            },
          ),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Text(l10n.randomOptionsSubtitle),
            ),
            option(
              'fractal',
              Icons.shuffle_rounded,
              l10n.tooltipRandomFractal,
              l10n.randomOptionsCatalogDescription,
              presentation.openRandomFractal,
            ),
            option(
              'params',
              Icons.casino_outlined,
              l10n.hudRandomizeTooltip,
              l10n.randomOptionsParamsDescription,
              presentation.randomizeParams,
            ),
            option(
              'colors',
              Icons.palette_outlined,
              l10n.randomOptionsColors,
              l10n.randomOptionsColorsDescription,
              presentation.randomizePalette ?? presentation.cycleColorScheme,
            ),
            if (openCategories != null)
              option(
                'categories',
                Icons.category_outlined,
                l10n.randomCategoriesTitle,
                l10n.randomCategoriesSubtitle,
                openCategories,
              ),
          ],
        );
      },
    );
  }
}

/// A single row or side rail. The cues paint in the existing toolbar margin,
/// outside the clip and hit area of even a partially visible focused button.
class ViewerToolbarStrip extends StatefulWidget {
  const ViewerToolbarStrip({
    super.key,
    required this.axis,
    required this.buttons,
    required this.reducedMotion,
    this.pinnedEnd = false,
  });

  final Axis axis;
  final List<Widget> buttons;
  final bool reducedMotion;
  final bool pinnedEnd;

  @override
  State<ViewerToolbarStrip> createState() => _ViewerToolbarStripState();
}

class _ViewerToolbarStripState extends State<ViewerToolbarStrip> {
  bool _scrolling = false;
  bool _before = false;
  bool _after = false;

  // Tab traversal already reveals a new focus. A layout change can move an
  // existing focus off screen without another focus event (or extent change).
  void _revealFocus() {
    final focus = FocusManager.instance.primaryFocus?.context;
    if (focus != null &&
        focus.findAncestorStateOfType<_ViewerToolbarStripState>() == this) {
      focus.findRenderObject()?.showOnScreen();
    }
  }

  @override
  void didUpdateWidget(ViewerToolbarStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.axis != oldWidget.axis ||
        widget.buttons.length != oldWidget.buttons.length ||
        widget.buttons.indexed.any(
          (entry) => entry.$2.key != oldWidget.buttons[entry.$1].key,
        )) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _revealFocus();
      });
    }
  }

  void _settle(ScrollMetrics metrics) {
    final before = metrics.extentBefore > 0;
    final after = metrics.extentAfter > 0;
    if (!_scrolling && before == _before && after == _after) return;
    setState(() {
      _scrolling = false;
      _before = before;
      _after = after;
    });
  }

  @override
  Widget build(BuildContext context) {
    final horizontal = widget.axis == Axis.horizontal;
    final forward = horizontal
        ? textDirectionToAxisDirection(Directionality.of(context))
        : AxisDirection.down;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (event) {
            if (!_scrolling) {
              _settle(event.metrics);
              _revealFocus();
            }
            return false;
          },
          child: NotificationListener<ScrollNotification>(
            onNotification: (event) {
              if (event is ScrollStartNotification) {
                setState(() => _scrolling = true);
              } else if (event is ScrollEndNotification) {
                _settle(event.metrics);
              }
              return false;
            },
            child: SingleChildScrollView(
              key: const ValueKey('viewerToolbarScroll'),
              primary: false,
              scrollDirection: widget.axis,
              child: Flex(
                direction: widget.axis,
                mainAxisSize: MainAxisSize.min,
                children: widget.buttons,
              ),
            ),
          ),
        ),
        if (_before) _cue(flipAxisDirection(forward)),
        if (_after) _cue(forward, pinned: widget.pinnedEnd),
      ],
    );
  }

  Widget _cue(AxisDirection direction, {bool pinned = false}) {
    // The pinned Report target abuts the viewport. Its outer corner is
    // clear of the circular focus ring, even at the minimum 48px size.
    const size = ViewerChromeLayout.toolbarMargin;
    final horizontal = widget.axis == Axis.horizontal;
    return Positioned(
      left: direction == AxisDirection.left
          ? -size
          : pinned && !horizontal
          ? 0
          : null,
      right: direction == AxisDirection.right ? -size : null,
      top: direction == AxisDirection.up
          ? -size
          : pinned && horizontal
          ? 0
          : null,
      bottom: direction == AxisDirection.down ? -size : null,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: AnimatedOpacity(
            opacity: _scrolling ? 0 : 1,
            duration: widget.reducedMotion ? Duration.zero : AppAnimations.fast,
            child: RotatedBox(
              key: ValueKey(direction),
              quarterTurns: direction.index + 1,
              child: Transform.scale(
                scale: pinned ? 1 : 1.35,
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  textDirection: TextDirection.ltr,
                  size: size,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black, blurRadius: 2)],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Random options remain labeled rows with the shared input layer.
class _ViewerTool extends StatefulWidget {
  final Key toolKey;
  final IconData icon;
  final String label;
  final String description;
  final IconData trailingIcon;
  final VoidCallback onPressed;

  const _ViewerTool({
    required this.toolKey,
    required this.icon,
    required this.label,
    required this.description,
    required this.trailingIcon,
    required this.onPressed,
  });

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
          context.watch<AccessibilityService?>()?.largeTargetsEnabled ?? false,
    );
    final foreground = colors.onSurface;
    final visual = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Icon(widget.icon, size: 22, color: foreground),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.copyWith(color: foreground),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.description,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(widget.trailingIcon, size: 20, color: foreground),
        ],
      ),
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
                    icon: widget.icon,
                    tooltip: widget.label,
                    onPressed: widget.onPressed,
                    surfaceAlignment: AlignmentDirectional.centerStart,
                  ),
                ),
              ),
              IgnorePointer(
                child: ExcludeSemantics(
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: target,
                      minHeight: target,
                    ),
                    foregroundDecoration: _focused
                        ? BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: HighContrastColors.focusIndicator,
                              width: AccessibleSizing.focusIndicatorWidth,
                            ),
                          )
                        : null,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: _hovered || _pressed
                          ? colors.onSurface.withValues(
                              alpha: _pressed ? 0.12 : 0.08,
                            )
                          : Colors.transparent,
                    ),
                    child: visual,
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
    super.accented,
    super.viewerToolbar,
    super.panelOpen,
    this.isCompact = false,
    super.selected,
    super.toggled,
    super.delay,
    super.sortOrder,
    super.surfaceAlignment,
  });
}
