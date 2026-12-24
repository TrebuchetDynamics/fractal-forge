import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore_control_status.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

export 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart'
    show ViewerTool;

/// Placement: the single declaration of which tool appears where, in what order.
abstract final class ViewerToolLayout {
  /// Fixed shortcut, separate from the saved order.
  static const debugReportKey = ValueKey('viewerDebugReportButton');
  static const debugReportIcon = Icons.bug_report_outlined;

  static const rail = RendererSettingsService.defaultViewerToolOrder;

  /// Stable widget keys. Tests and semantics bind to these, not to placement.
  static String keyOf(ViewerTool tool) => switch (tool) {
        ViewerTool.previous => 'viewerPreviousFractalButton',
        ViewerTool.play => 'viewerPlayButton',
        ViewerTool.controls => 'viewerControlsButton',
        ViewerTool.palette => 'viewerPaletteButton',
        ViewerTool.randomFractal => 'viewerRandomFractalFab',
        ViewerTool.saveShare => 'viewerSaveShareButton',
        ViewerTool.kaleidoscope => 'viewerKaleidoscopeFab',
        ViewerTool.fourier => 'viewerFourierFab',
        ViewerTool.textOverlay => 'viewerTextOverlayFab',
        ViewerTool.fullscreen => 'viewerFullscreenButton',
        ViewerTool.report => 'viewerReportFractalFab',
      };
}

/// Motion commands: anything that starts, stops or configures a time-driven
/// behaviour, including the Fourier capture loop.
class ViewerMotionCommands {
  const ViewerMotionCommands({
    required this.toggleLooper,
    required this.openLooper,
    this.pauseMotion,
    required this.toggleFourier,
    this.fourierAvailable = true,
    required this.openFourierSettings,
  });

  final VoidCallback toggleLooper;
  final VoidCallback openLooper;
  final VoidCallback? pauseMotion;
  final VoidCallback toggleFourier;
  final bool fourierAvailable;
  final VoidCallback openFourierSettings;
}

/// Presentation commands: the look and the navigation of the current view.
class ViewerPresentationCommands {
  const ViewerPresentationCommands({
    required this.openControls,
    required this.randomizeParams,
    this.primaryEdit,
    required this.openRandomFractal,
    required this.toggleFullscreen,
    required this.cycleColorScheme,
    required this.openPalettePicker,
    required this.toggleKaleidoscope,
    required this.openKaleidoscopeSettings,
    required this.toggleTextOverlay,
    required this.editTextOverlay,
    this.randomizePalette,
    this.previousFractal,
    this.nextFractal,
    this.openRandomCategories,
  });

  final VoidCallback openControls;
  final VoidCallback randomizeParams;

  /// Quick Edit only. Random options always uses [randomizeParams].
  final VoidCallback? primaryEdit;
  final VoidCallback openRandomFractal;
  final VoidCallback toggleFullscreen;
  final VoidCallback cycleColorScheme;
  final VoidCallback openPalettePicker;

  /// Null for dedicated modules that force the effect on.
  final VoidCallback? toggleKaleidoscope;

  /// Edit the current effect independently of its activation.
  final VoidCallback openKaleidoscopeSettings;
  final VoidCallback toggleTextOverlay;
  final VoidCallback editTextOverlay;
  final VoidCallback? randomizePalette;
  final VoidCallback? previousFractal;
  final VoidCallback? nextFractal;
  final VoidCallback? openRandomCategories;
}

/// Viewer Share and report commands.
class ViewerShareCommands {
  const ViewerShareCommands({
    required this.openExport,
    required this.reportFractal,
    this.quickSave,
  });

  final VoidCallback openExport;
  final VoidCallback reportFractal;
  final VoidCallback? quickSave;
}

/// The viewer's command seam. Callers supply three groups; the HUD resolves a
/// tool to its handler in one place instead of receiving 25 flat callbacks.
class ViewerCommands {
  const ViewerCommands({
    required this.motion,
    required this.presentation,
    required this.share,
  });

  final ViewerMotionCommands motion;
  final ViewerPresentationCommands presentation;
  final ViewerShareCommands share;
}

/// Everything a tool needs to render on the toolbar.
class ViewerToolPresentation {
  const ViewerToolPresentation({
    required this.icon,
    required this.semanticLabel,
    this.hint,
    this.selected,
    this.primary = false,
    this.onPressed,
    this.onLongPress,
  });

  final IconData icon;

  /// Full action name for tooltips and semantics.
  final String semanticLabel;

  final String? hint;
  final bool? selected;

  /// Whether the rail paints this tool with the primary fill.
  final bool primary;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
}

/// Inputs that decide a tool's presentation.
class ViewerToolContext {
  const ViewerToolContext({
    required this.l10n,
    required this.commands,
    required this.onShowFullscreen,
    required this.onShowRandomOptions,
    required this.isExporting,
    required this.saveOffered,
    required this.canGoPreviousFractal,
    required this.canGoNextFractal,
    required this.looperPlaying,
    required this.looperHasLoop,
    required this.looperAvailable,
    required this.kaleidoscopeEnabled,
    required this.fourierEnabled,
    required this.textOverlayEnabled,
    required this.supportsAuxiliaryTools,
    required this.autoExploreStatus,
  });

  final AppLocalizations l10n;
  final ViewerCommands commands;
  final VoidCallback onShowFullscreen;
  final VoidCallback onShowRandomOptions;
  final bool isExporting;

  /// Whether the viewer is showing the discovery save chip.
  final bool saveOffered;
  final bool canGoPreviousFractal;
  final bool canGoNextFractal;
  final bool looperPlaying;
  final bool looperHasLoop;
  final bool looperAvailable;
  final bool kaleidoscopeEnabled;
  final bool fourierEnabled;
  final bool textOverlayEnabled;
  final bool supportsAuxiliaryTools;
  final AutoExploreControlStatus? autoExploreStatus;
}

/// True when the environment may render this tool at all.
bool viewerToolVisible(ViewerTool tool, ViewerToolContext context) =>
    switch (tool) {
      ViewerTool.play => context.looperAvailable ||
          context.autoExploreStatus?.isExploring == true,
      ViewerTool.kaleidoscope ||
      ViewerTool.fourier ||
      ViewerTool.textOverlay =>
        context.supportsAuxiliaryTools,
      _ => true,
    };

/// Use touch instructions on phones, including mobile browsers.
bool get viewerUsesTouchHints =>
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS;

/// Resolve one tool for the toolbar. This is the single place that knows
/// a tool's icon, labels, state and handlers.
ViewerToolPresentation resolveViewerTool(
  ViewerTool tool,
  ViewerToolContext context,
) {
  final l10n = context.l10n;
  final commands = context.commands;
  final exporting = context.isExporting;
  String secondary(String action) => viewerUsesTouchHints
      ? l10n.viewerHoldAction(action)
      : l10n.viewerHoldKeyboardAction(action);
  VoidCallback? gated(VoidCallback? action) => exporting ? null : action;

  switch (tool) {
    case ViewerTool.previous:
      final redo = context.canGoNextFractal
          ? gated(commands.presentation.nextFractal)
          : null;
      return ViewerToolPresentation(
        icon: Icons.undo_rounded,
        semanticLabel: l10n.viewerUndo,
        hint: redo == null ? null : secondary(l10n.viewerRedo),
        onPressed: context.canGoPreviousFractal
            ? gated(commands.presentation.previousFractal)
            : null,
        onLongPress: redo,
      );
    case ViewerTool.play:
      final status = context.autoExploreStatus;
      final exploring = status?.isMotionActive == true;
      final hasLoop = context.looperAvailable && context.looperHasLoop;
      final playing = context.looperPlaying || (!hasLoop && exploring);
      final label = switch ((context.looperPlaying, hasLoop)) {
        (true, _) => l10n.tooltipPauseLooper,
        (false, true) => l10n.tooltipPlayLooper,
        (false, false) => status?.primaryActionLabel(
              startLabel: l10n.tooltipStartExplore,
              pauseLabel: l10n.tooltipPauseExplore,
              resumeLabel: l10n.actionResume,
            ) ??
            l10n.tooltipStartExplore,
      };
      return ViewerToolPresentation(
        icon: playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
        semanticLabel: label,
        hint: exporting
            ? null
            : secondary(
                hasLoop || context.looperPlaying
                    ? l10n.tooltipCameraLooper
                    : l10n.viewerActionSettingsExplore,
              ),
        selected: playing,
        primary: !context.saveOffered &&
            context.looperAvailable &&
            !exporting &&
            !context.looperPlaying &&
            !exploring,
        onPressed: gated(commands.motion.toggleLooper),
        onLongPress: gated(commands.motion.openLooper),
      );
    // A quick press on Edit and Color randomizes; hold opens their controls.
    // This is the owner's decision (docs/adr/0007); do not swap the two
    // actions of Edit to make a tap open Controls.
    case ViewerTool.controls:
      return ViewerToolPresentation(
        icon: Icons.tune_rounded,
        semanticLabel: exporting
            ? l10n.hudRandomizeTooltip
            : l10n.tooltipRandomizeParamsWithControls,
        onPressed: gated(
          commands.presentation.primaryEdit ??
              commands.presentation.randomizeParams,
        ),
        onLongPress: gated(commands.presentation.openControls),
      );
    case ViewerTool.palette:
      return ViewerToolPresentation(
        icon: Icons.palette_outlined,
        semanticLabel: exporting
            ? l10n.viewerRandomizeColors
            : l10n.tooltipRandomizePaletteWithSettings,
        onPressed: gated(
          commands.presentation.randomizePalette ??
              commands.presentation.cycleColorScheme,
        ),
        onLongPress: gated(commands.presentation.openPalettePicker),
      );
    case ViewerTool.randomFractal:
      return ViewerToolPresentation(
        icon: Icons.shuffle_rounded,
        semanticLabel: l10n.tooltipRandomFractal,
        hint: exporting ? null : secondary(l10n.randomOptionsTitle),
        onPressed: gated(commands.presentation.openRandomFractal),
        onLongPress: gated(context.onShowRandomOptions),
      );
    case ViewerTool.saveShare:
      final quickSave = gated(commands.share.quickSave);
      return ViewerToolPresentation(
        icon: Icons.ios_share_rounded,
        semanticLabel: quickSave == null
            ? l10n.actionShare
            : l10n.tooltipQuickSaveWithOptions,
        primary: context.saveOffered,
        onPressed: gated(commands.share.openExport),
        onLongPress: quickSave,
      );
    case ViewerTool.kaleidoscope:
      final settings = secondary(l10n.viewerActionSettingsKaleidoscope);
      return ViewerToolPresentation(
        icon: Icons.filter_vintage_rounded,
        semanticLabel: l10n.hudKaleidoscope,
        hint: exporting
            ? null
            : commands.presentation.toggleKaleidoscope == null
            ? '${l10n.kaleidoscopeAlwaysOn} $settings'
            : settings,
        selected: context.kaleidoscopeEnabled,
        onPressed: gated(commands.presentation.toggleKaleidoscope),
        onLongPress: gated(commands.presentation.openKaleidoscopeSettings),
      );
    case ViewerTool.fourier:
      final settings = secondary(l10n.viewerActionSettingsFourier);
      return ViewerToolPresentation(
        icon: Icons.blur_on_rounded,
        semanticLabel: l10n.fourierSettingsTitle,
        hint: exporting
            ? null
            : commands.motion.fourierAvailable
            ? l10n.viewerFourierHint(settings)
            : '${l10n.fourierRequiresApp} $settings',
        selected: context.fourierEnabled,
        onPressed: commands.motion.fourierAvailable
            ? gated(commands.motion.toggleFourier)
            : null,
        onLongPress: gated(commands.motion.openFourierSettings),
      );
    case ViewerTool.textOverlay:
      return ViewerToolPresentation(
        icon: Icons.format_quote_rounded,
        semanticLabel: l10n.textOverlayTitle,
        hint: exporting ? null : secondary(l10n.viewerActionSettingsText),
        selected: context.textOverlayEnabled,
        onPressed: gated(commands.presentation.toggleTextOverlay),
        onLongPress: gated(commands.presentation.editTextOverlay),
      );
    case ViewerTool.fullscreen:
      return ViewerToolPresentation(
        icon: Icons.fullscreen_rounded,
        semanticLabel: l10n.tooltipFullscreen,
        hint: exporting ? null : secondary(l10n.fullscreenAutoHideExit),
        onPressed: gated(commands.presentation.toggleFullscreen),
        onLongPress: gated(context.onShowFullscreen),
      );
    case ViewerTool.report:
      return ViewerToolPresentation(
        icon: Icons.report_problem_outlined,
        semanticLabel: l10n.tooltipReportFractal,
        onPressed: gated(commands.share.reportFractal),
      );
  }
}
