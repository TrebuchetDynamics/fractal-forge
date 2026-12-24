import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_chrome_layout.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_overlay_flow.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';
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

  /// Current opening; actions dismiss only the editor they were built with.
  final ViewerPanel? panel;

  /// Anchor and focus target for the Color tool.
  final FocusNode? paletteFocus;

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
    this.panel,
    this.paletteFocus,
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
    final accessibility = context.watch<AccessibilityService?>();
    final target = AccessibleSizing.touchTargetSize(
      largeTargets: accessibility?.largeTargetsEnabled ?? false,
    );
    final toolContext = _toolContext(
      context,
      l10n,
      tiny: false,
      short: false,
      surface: ViewerToolSurface.rail,
      autoExploreStatus: autoExploreStatus,
    );
    final buttons = [
      for (final (index, tool) in rail.indexed)
        if (!hidden.contains(tool) && viewerToolVisible(tool, toolContext))
          _railTool(tool, toolContext, index),
      if (pinReport)
        FloatingActionButtonWidget(
          key: ViewerToolLayout.debugReportKey,
          viewerToolbar: true,
          icon: ViewerToolLayout.debugReportIcon,
          tooltip: l10n.tooltipReportFractal,
          sortOrder: ViewerToolLayout.rail.length.toDouble(),
          onPressed: isExporting ? null : _action(commands.share.reportFractal),
        ),
      FloatingActionButtonWidget(
        key: const ValueKey('viewerToolsButton'),
        viewerToolbar: true,
        icon: Icons.more_horiz_rounded,
        tooltip: l10n.viewerMoreTools,
        sortOrder: ViewerToolLayout.rail.length + 1.0,
        onPressed: isExporting ? null : _action(toolContext.onShowMore),
      ),
    ];
    const gap = ViewerChromeLayout.toolbarMargin;
    final axis = sideRail ? Axis.vertical : Axis.horizontal;
    final toolbar = Padding(
      padding: EdgeInsets.fromLTRB(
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
      ),
      child: Align(
        alignment: sideRail
            ? AlignmentDirectional.centerStart
            : Alignment.bottomCenter,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // In the shared scrolling column keep a target above pinned Tools.
            final available = sideRail
                ? constraints.maxHeight
                : constraints.maxWidth;
            final pinTools =
                debug ||
                (!sideRail &&
                    buttons.length * target > available &&
                    available >= 2 * target);
            final split =
                buttons.length - (pinTools ? 1 : 0) - (pinReport ? 1 : 0);
            return SizedBox(
              key: const ValueKey('viewerFabColumn'),
              width: sideRail ? target : null,
              height: !sideRail
                  ? target
                  : compactViewport && debug
                  ? 2 * target
                  : null,
              child: FocusTraversalGroup(
                policy: OrderedTraversalPolicy(),
                child: Flex(
                  direction: axis,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: SingleChildScrollView(
                        key: const ValueKey('viewerToolbarScroll'),
                        primary: false,
                        scrollDirection: axis,
                        child: Flex(
                          direction: axis,
                          mainAxisSize: MainAxisSize.min,
                          children: buttons.take(split).toList(),
                        ),
                      ),
                    ),
                    ...buttons.skip(split),
                  ],
                ),
              ),
            );
          },
        ),
      ),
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
          : sideRail && debug && !compactViewport
              ? Stack(alignment: Alignment.bottomRight, children: [toolbar, row])
              : compactViewport
                  ? Column(mainAxisSize: MainAxisSize.min, children: [toolbar, row])
                  : Column(children: [Expanded(child: toolbar), row]),
    );
    if (mq.disableAnimations || (accessibility?.reducedMotionEnabled ?? false)) {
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

  ViewerOverlayFlow _overlayFlow(BuildContext context) => ViewerOverlayFlow(
        context: context,
        pauseMotion: commands.motion.pauseMotion,
      );

  ViewerToolContext _toolContext(
    BuildContext context,
    AppLocalizations l10n, {
    required bool tiny,
    required bool short,
    AutoExploreHandler? autoExplore,
    AutoExploreControlStatus? autoExploreStatus,
    ViewerToolSurface surface = ViewerToolSurface.more,
    BuildContext? optionsContext,
  }) {
    return ViewerToolContext(
      l10n: l10n,
      commands: commands,
      onShowMore: () => _showMore(context),
      onShowRandomOptions: () =>
          _showRandomOptionsModal(optionsContext ?? context),
      onShowKaleidoscope: () =>
          _showKaleidoscopeModal(optionsContext ?? context),
      isExporting: isExporting,
      saveOffered: saveOffered,
      tiny: tiny,
      short: short,
      canGoPreviousFractal: canGoPreviousFractal,
      canGoNextFractal: canGoNextFractal,
      looperPlaying: looperPlaying,
      looperHasLoop: looperHasLoop,
      looperAvailable: looperAvailable,
      kaleidoscopeEnabled: kaleidoscopeEnabled,
      fourierEnabled: fourierEnabled,
      textOverlayEnabled: textOverlayEnabled,
      showFractalReport: showFractalReport,
      supportsAuxiliaryTools: supportsAuxiliaryTools,
      autoExplore: autoExplore,
      autoExploreStatus: autoExploreStatus,
      surface: surface,
    );
  }

  VoidCallback? _action(VoidCallback? action) {
    if (action == null || panel == null) return action;
    return () {
      if (!panel!.isCurrent) return;
      panel!.close(ViewerPanelClose.action);
      action();
    };
  }

  Widget _railTool(ViewerTool tool, ViewerToolContext context, int order) {
    final presentation = resolveViewerTool(tool, context);
    final button = FloatingActionButtonWidget(
      key: ValueKey(ViewerToolLayout.keyOf(tool)),
      viewerToolbar: true,
      icon: presentation.icon,
      tooltip: presentation.semanticLabel,
      selected: presentation.selected,
      isPrimary: presentation.primary,
      sortOrder: order.toDouble(),
      panelOpen: panel?.tool == tool,
      focusNode: tool == ViewerTool.palette ? paletteFocus : null,
      onPressed: presentation.enabled ? _action(presentation.onPressed) : null,
      onLongPress: !presentation.enabled
          ? null
          : tool == ViewerTool.palette
          ? presentation.onLongPress
          : _action(presentation.onLongPress),
    );
    return tool == ViewerTool.saveShare
        ? SizedBox(key: const ValueKey('viewerExportButton'), child: button)
        : button;
  }

  void _showMore(BuildContext context) {
    // Opening the menu freezes the scene so its rows act on what the user saw.
    final l10n = AppLocalizations.of(context)!;
    final contextForOptions = context;
    Object? fourierAttempt;
    var failedFourier = false;
    // The viewer-scoped service is below the Navigator, not above its route.
    final explore = context.read<AutoExploreService?>();
    _overlayFlow(context).presentCommand(
      builder: (sheetContext) => LayoutBuilder(builder: (context, constraints) {
        final media = MediaQuery.of(context);
        double safe(double padding, double viewPadding, double gesture) =>
            math.max(math.max(padding, viewPadding), gesture);
        final insets = EdgeInsets.fromLTRB(
          safe(media.padding.left, media.viewPadding.left,
              media.systemGestureInsets.left),
          0,
          safe(media.padding.right, media.viewPadding.right,
              media.systemGestureInsets.right),
          safe(media.padding.bottom, media.viewPadding.bottom,
                  media.systemGestureInsets.bottom) +
              media.viewInsets.bottom,
        );
        // Compact only for tiny heights or fewer than 200 logical pixels
        // of sheet width per unit of text scale. Never shrink text.
        final tiny = constraints.maxHeight - insets.bottom < 240;
        final textScale = media.textScaler.scale(14) / 14;
        final short = tiny || constraints.maxWidth < 200 * textScale;
        return ChangeNotifierProvider<AutoExploreService?>.value(
          value: explore,
          child: StatefulBuilder(builder: (context, updateSheet) {
            final service = context.watch<AutoExploreService?>();
            final status = service == null
                ? null
                : AutoExploreControlStatus.fromPlayback(
                    isExploring: service.isExploring,
                    isPaused: service.isPaused,
                    pausedByUserCorrection: service.pausedByUserCorrection,
                  );
            final toolContext = _toolContext(
              context,
              l10n,
              tiny: tiny,
              short: short,
              autoExplore: service == null
                  ? null
                  : AutoExploreHandler(
                      toggle: service.toggle, resume: service.resume),
              autoExploreStatus: status,
              optionsContext: contextForOptions,
            );
            VoidCallback close(VoidCallback callback) =>
                () => Navigator.of(sheetContext).pop(callback);
            final activate = commands.motion.activateFourier;
            // A covered sheet can become current again before spawn completes.
            // Cancel its attempt permanently, without blocking a fresh tap.
            final route = ModalRoute.of(context)!;
            if (!route.isCurrent) fourierAttempt = null;
            Future<void> startFourier() async {
              if (fourierAttempt != null || !contextForOptions.mounted) return;
              final attempt = Object();
              bool current() => identical(fourierAttempt, attempt) &&
                  context.mounted &&
                  contextForOptions.mounted &&
                  route.isCurrent;
              updateSheet(() {
                fourierAttempt = attempt;
                failedFourier = false;
              });
              final result = await activate!(current);
              if (!current()) return;
              if (result == FourierActivation.enabled) {
                Navigator.of(sheetContext).pop();
              } else {
                updateSheet(() {
                  fourierAttempt = null;
                  failedFourier = result == FourierActivation.failed;
                });
              }
            }

            var rowOrder = 0.0;
            Widget section(String label) => Padding(
                  padding: EdgeInsets.fromLTRB(
                      short ? 0 : 12, 20, short ? 0 : 12, 6),
                  child: Semantics(
                      header: true,
                      child: Text(label,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                  letterSpacing: 0.3))),
                );
            final compactLabels = tiny && media.textScaler.scale(12) > 24
                ? Theme.of(context).textTheme
                : null;
            Widget rowFor(ViewerTool tool) {
              final presentation = resolveViewerTool(tool, toolContext);
              final order = rowOrder++;
              final secondary = presentation.onLongPress;
              final effectName = presentation.effectName;
              final startAnalysis = tool == ViewerTool.fourier &&
                  !fourierEnabled && activate != null;
              final toggled = effectName == null ? null : presentation.selected;
              return Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Flex(
                  direction: short ? Axis.vertical : Axis.horizontal,
                  crossAxisAlignment: short
                      ? CrossAxisAlignment.stretch
                      : CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      flex: short ? 0 : 1,
                      child: _ViewerTool(
                        toolKey: ValueKey(ViewerToolLayout.keyOf(tool)),
                        icon: presentation.icon,
                        label: presentation.caption ??
                            effectName ??
                            presentation.semanticLabel,
                        semanticLabel: effectName ?? presentation.semanticLabel,
                        semanticHint: presentation.hint,
                        description: tool == ViewerTool.fourier &&
                                !commands.motion.fourierAvailable
                            ? presentation.hint
                            : null,
                        toggled: toggled,
                        dense: short,
                        sortOrder: order,
                        selected: presentation.selected,
                        onPressed: !presentation.enabled ||
                                presentation.onPressed == null
                            ? null
                            : startAnalysis
                                ? (fourierAttempt == null ? startFourier : null)
                                : close(presentation.onPressed!),
                        onLongPress: !presentation.enabled || secondary == null
                            ? null
                            : close(secondary),
                      ),
                    ),
                    if (secondary != null && presentation.settingsLabel != null)
                      Padding(
                        padding:
                            EdgeInsetsDirectional.only(start: short ? 16 : 4),
                        child: _ViewerTool(
                          toolKey: ValueKey(
                              '${ViewerToolLayout.keyOf(tool)}Options'),
                          sortOrder: order + 0.5,
                          icon: Icons.settings_outlined,
                          label: presentation.settingsCaption ??
                              presentation.settingsLabel!,
                          semanticLabel: presentation.settingsLabel,
                          showLabel: short,
                          dense: short,
                          onPressed: isExporting ? null : close(secondary),
                        ),
                      ),
                  ],
                ),
              );
            }

            Widget sectionBlock(ViewerToolSection sectionId, String label) {
              final tools = [
                for (final tool in ViewerToolLayout.moreSections[sectionId]!)
                  if (viewerToolVisible(tool, toolContext)) tool,
              ];
              final settings = context.watch<RendererSettingsService?>();
              final showAmbient =
                  sectionId == ViewerToolSection.exploreAnimate &&
                      settings != null;
              if (tools.isEmpty && !showAmbient) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  section(label),
                  for (final tool in tools) ...[
                    if (tool == ViewerTool.autoExplore &&
                        (status?.showsYieldBadge ?? false))
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
                        child: Text(l10n.autoExplorePausedUserCorrection,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.textSecondary)),
                      ),
                    rowFor(tool),
                    if (tool == ViewerTool.fourier && failedFourier) ...[
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 8),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(l10n.fourierUnavailable),
                        ),
                      ),
                      TextButton(
                        onPressed: startFourier,
                        child: Text(l10n.actionRetry),
                      ),
                    ],
                  ],
                  if (showAmbient)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: _ViewerTool(
                        toolKey: const ValueKey('viewerAmbientSoundButton'),
                        icon: Icons.volume_up_outlined,
                        label: l10n.ambientSound,
                        // Fit three lines in short viewports at 3x without
                        // shrinking the title relative to the other toggles.
                        labelStyle:
                            compactLabels?.labelMedium?.copyWith(height: 1),
                        dense: short,
                        sortOrder: rowOrder++,
                        selected: settings.ambientSoundEnabled,
                        toggled: settings.ambientSoundEnabled,
                        onPressed: isExporting
                            ? null
                            : () => settings.setAmbientSoundEnabled(
                                !settings.ambientSoundEnabled),
                      ),
                    ),
                ],
              );
            }

            final content = FocusTraversalGroup(
              policy: OrderedTraversalPolicy(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ViewerTool(
                    toolKey: const ValueKey('viewerEditParametersAction'),
                    icon: Icons.tune_rounded,
                    label: l10n.controlsTitle,
                    primary: true,
                    trailingIcon: Icons.chevron_right_rounded,
                    dense: short,
                    sortOrder: -1,
                    onPressed: isExporting
                        ? null
                        : close(commands.presentation.openControls),
                  ),
                  sectionBlock(ViewerToolSection.exploreAnimate,
                      l10n.viewerActionSectionExploreAnimate),
                  sectionBlock(ViewerToolSection.visualEffects,
                      l10n.viewerActionSectionVisualEffects),
                  sectionBlock(ViewerToolSection.viewReport,
                      l10n.viewerActionSectionViewReport),
                ],
              ),
            );
            // Scroll the shared header with content: even a short viewport at
            // 3x text must leave every action and the close target reachable.
            return AppBottomSheet(
              maxHeightFactor: 0.78,
              children: [
                Flexible(
                  child: Padding(
                    padding:
                        EdgeInsets.only(left: insets.left, right: insets.right),
                    child: SingleChildScrollView(
                      key: const ValueKey('viewerShortMoreViewport'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 12, 12),
                            child: Row(children: [
                              Expanded(
                                child: Semantics(
                                  header: true,
                                  child: Text(l10n.viewerMoreTools,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge),
                                ),
                              ),
                              // The shared tool button follows the large
                              // touch target setting, as other sheets do.
                              AppToolButton(
                                tooltip: MaterialLocalizations.of(context)
                                    .closeButtonTooltip,
                                onPressed: () =>
                                    Navigator.of(sheetContext).pop(),
                                icon: Icons.close_rounded,
                              ),
                            ]),
                          ),
                          const Divider(height: 1),
                          Padding(
                              // Keep compact captions wide enough to fit a
                              // short viewport.
                              padding: EdgeInsets.fromLTRB(
                                  short ? 8 : 16, 12, short ? 8 : 16, 16),
                              child: content),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        );
      }),
    );
  }

  void _showRandomOptionsModal(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final presentation = commands.presentation;
    final openCategories = presentation.openRandomCategories;
    _overlayFlow(context).presentOptions<void>(
      icon: Icons.shuffle_rounded,
      title: l10n.randomOptionsTitle,
      subtitle: l10n.randomOptionsSubtitle,
      child: Builder(builder: (sheetContext) {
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
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  command();
                },
              ),
            );
        return Column(children: [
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
      }),
    );
  }

  void _showKaleidoscopeModal(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    var selectedSectors = kaleidoscopeSectors;
    var mirrorEnabled = kaleidoscopeMirror;
    _overlayFlow(context).present<void>(
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) {
          final colors = Theme.of(context).colorScheme;
          return AppOptionsSheet(
            icon: Icons.filter_vintage_rounded,
            title: l10n.kaleidoscopeOptionsTitle,
            subtitle: l10n.kaleidoscopeOptionsSubtitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.kaleidoscopeWedgeCount,
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 560 ? 7 : 4;
                    // gridDelegate form instead of GridView.count:
                    // mainAxisExtent is not a GridView.count parameter on all
                    // supported SDK versions.
                    return GridView(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: AppSpacing.sm,
                        mainAxisSpacing: AppSpacing.sm,
                        mainAxisExtent: AccessibleSizing.touchTargetSize(
                            largeTargets: context
                                    .watch<AccessibilityService?>()
                                    ?.largeTargetsEnabled ??
                                false),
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

/// Sheet rows keep their own label paint over the shared input layer.
class _ViewerTool extends StatefulWidget {
  final Key toolKey;
  final IconData icon;
  final String label;
  final TextStyle? labelStyle;
  final String? semanticLabel;
  final String? semanticHint;
  final String? description;
  final IconData? trailingIcon;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool dense;
  final bool primary;
  final bool showLabel;
  final bool? selected;
  final bool? toggled;
  final double? sortOrder;

  const _ViewerTool({
    required this.toolKey,
    required this.icon,
    required this.label,
    this.labelStyle,
    this.semanticLabel,
    this.semanticHint,
    this.description,
    this.trailingIcon,
    this.onPressed,
    this.onLongPress,
    this.dense = false,
    this.primary = false,
    this.showLabel = true,
    this.selected,
    this.toggled,
    this.sortOrder,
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
    final disabled = widget.onPressed == null && widget.onLongPress == null;
    final foreground = widget.primary
        ? colors.onPrimary
        : widget.selected == true
        ? colors.onSecondaryContainer
        : colors.onSurface;
    final trailingIcon = switch (widget.toggled) {
      true => Icons.toggle_on_outlined,
      false => Icons.toggle_off_outlined,
      null => widget.trailingIcon,
    };
    final labelStyle =
        widget.labelStyle ?? Theme.of(context).textTheme.labelMedium!;
    final caption = Text(
      widget.label,
      textAlign: TextAlign.start,
      style: labelStyle.copyWith(
        color: foreground,
        height: widget.dense && widget.labelStyle == null ? 1.1 : null,
      ),
    );
    // Row icons belong to the label, not a second floating-button surface.
    // Keep the shared input/semantics layer without painting its circle.
    final visual = Padding(
      padding: widget.dense
          ? EdgeInsetsDirectional.only(start: widget.primary ? 8 : 0)
          : const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: !widget.showLabel
          ? Icon(widget.icon, size: 22, color: foreground)
          : Row(
              children: [
                // Compact rows keep only icons that convey state.
                if (!widget.dense) ...[
                  Icon(widget.icon, size: 22, color: foreground),
                  const SizedBox(width: 12),
                ] else if (widget.toggled == null &&
                    widget.selected != null) ...[
                  Icon(widget.icon, size: 20, color: foreground),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: widget.description == null
                      ? caption
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            caption,
                            const SizedBox(height: 2),
                            Text(
                              widget.description!,
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(
                                    color:
                                        widget.primary ||
                                            widget.selected == true
                                        ? foreground
                                        : AppColors.textSecondary,
                                  ),
                            ),
                          ],
                        ),
                ),
                if (trailingIcon != null)
                  Icon(
                    trailingIcon,
                    size: 20,
                    color: disabled && widget.description != null
                        ? foreground.withValues(alpha: 0.38)
                        : foreground,
                  ),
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
                    tooltip: widget.semanticLabel ?? widget.label,
                    semanticHint: widget.semanticHint,
                    onPressed: widget.onPressed,
                    onLongPress: widget.onLongPress,
                    selected: widget.selected,
                    toggled: widget.toggled,
                    sortOrder: widget.sortOrder,
                    surfaceAlignment: AlignmentDirectional.centerStart,
                  ),
                ),
              ),
              IgnorePointer(
                child: ExcludeSemantics(
                  child: Container(
                    margin: null,
                    constraints: BoxConstraints(
                      minWidth: target,
                      minHeight: target,
                    ),
                    // Paint focus in the foreground so the label never shifts.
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
                      color: widget.primary
                          ? colors.primary.withValues(
                              alpha: disabled
                                  ? 0.38
                                  : _pressed
                                  ? 0.8
                                  : _hovered
                                  ? 0.9
                                  : 1,
                            )
                          : widget.selected == true
                          ? colors.secondaryContainer
                          : !disabled && (_hovered || _pressed)
                          ? colors.onSurface.withValues(
                              alpha: _pressed ? 0.12 : 0.08,
                            )
                          : Colors.transparent,
                    ),
                    // Keep the reason for a disabled action readable.
                    child: Opacity(
                      opacity: disabled && widget.description == null
                          ? 0.38
                          : 1,
                      child: visual,
                    ),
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
