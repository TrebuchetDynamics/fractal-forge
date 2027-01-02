// Third-party: schull-addiction-by-design, see THIRD_PARTY_NOTICES.md.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:fractal_engine_bridge/fractal_engine_bridge.dart' as rust;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:provider/provider.dart';
import 'package:flutter_fractals/features/viewer/actions/text_overlay_controller.dart';
import 'package:flutter_fractals/features/viewer/actions/viewer_session_tracker.dart';
import 'package:flutter_fractals/features/viewer/navigation/mix_flat_default_ids.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_palette.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/history/history_entry.dart';
import 'package:flutter_fractals/core/models/wallpaper/wallpaper_options.dart';
import 'package:flutter_fractals/core/modules/common_params.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/feedback_loop_module.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/services/platform/ambient_sound_service.dart';
import 'package:flutter_fractals/core/services/diagnostics/debug_runner_service.dart';
import 'package:flutter_fractals/core/services/engine/rust_engine_adapter.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/browser_view_url_sync.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/export/download/export_download.dart';
import 'package:flutter_fractals/core/services/export/video_export_service.dart';
import 'package:flutter_fractals/core/services/export/export_coordinator.dart';
import 'package:flutter_fractals/core/services/export/export_worker.dart';
import 'package:flutter_fractals/core/services/export/wallpaper_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:flutter_fractals/core/services/rendering/palette/shader_palette.dart';
import 'package:flutter_fractals/core/services/platform/haptic_service.dart';
import 'package:flutter_fractals/core/services/storage/exploration_stats_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart'
    show requiresGpuForParams;
import 'package:flutter_fractals/features/renderer/policy/render_plan.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore_zoom_planner.dart';
import 'package:flutter_fractals/features/controls/param_control_plan.dart';
import 'package:flutter_fractals/features/debug/shader_lab_screen.dart';
import 'package:flutter_fractals/features/export/batch_export_dialog.dart';
import 'package:flutter_fractals/features/export/export_actions.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/features/export/video_export_sheet.dart';
import 'package:flutter_fractals/features/wallpaper/wallpaper_options_sheet.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/history/history_sheet.dart';
import 'package:flutter_fractals/features/looper/looper_controller.dart';
import 'package:flutter_fractals/features/looper/looper_sheet.dart';
import 'package:flutter_fractals/features/presets/preset_sheet.dart';
import 'package:flutter_fractals/features/renderer/policy/backend_policy.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_fractals/core/services/storage/viewer_session_store.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/dla_3d_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/henon_recurrence_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_entry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_family.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_favorites_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/l10n/catalog_labels.dart';
import 'package:flutter_fractals/shared/utils/bidi.dart';
import 'package:flutter_fractals/features/viewer/calm_quick_palettes.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_chrome_layout.dart';
import 'package:flutter_fractals/features/viewer/chrome/zoom_scale_readout.dart';
import 'package:flutter_fractals/features/viewer/dialogs/coastline_measure_dialog.dart';
import 'package:flutter_fractals/features/viewer/gaussian_moat_map.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_view_controls.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_overlay_flow.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_tools.dart';
import 'package:flutter_fractals/features/viewer/chrome/viewer_panel.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_feedback.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_overlay.dart';
import 'package:flutter_fractals/features/viewer/rendering/compare_renderer.dart';
import 'package:flutter_fractals/features/viewer/rendering/cpu_fallback_pane.dart';
import 'package:flutter_fractals/features/fourier/lab/fractal_uncertainty_lab_screen.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_analysis_backend.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_analysis_controller.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_backend_lease.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_boundary_capture.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/fourier/widgets/fourier_settings_sheet.dart';
import 'package:flutter_fractals/features/fourier/widgets/fourier_spectrum_view.dart';
import 'package:flutter_fractals/features/viewer/actions/report_publication.dart';
import 'package:flutter_fractals/features/viewer/actions/viewer_effects_controller.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_session.dart';
import 'package:flutter_fractals/features/viewer/export/fibonacci_complex_export.dart';
import 'package:flutter_fractals/features/viewer/export/number_wall_export.dart';
import 'package:flutter_fractals/features/viewer/overlays/auto_pilot_alignment_overlay.dart';
import 'package:flutter_fractals/features/viewer/diagnostics/gpu_health_probe.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';
import 'package:flutter_fractals/shared/widgets/app_feedback_snack_bar.dart';
import 'package:flutter_fractals/shared/widgets/app_sheet_actions.dart';
import 'package:flutter_fractals/shared/widgets/fractal_math_summary.dart';

part 'diagnostics/viewer_gpu_health.dart';
part 'diagnostics/viewer_debug_report.dart';
part 'dialogs/viewer_dialogs.dart';
part 'export/viewer_export_actions.dart';
part 'navigation/viewer_interactions.dart';
part 'navigation/viewer_history.dart';
part 'overlays/viewer_hud.dart';

/// Display label for a report tag.
///
/// The tag string itself stays English on purpose: it is written verbatim into
/// the saved report's JSON, which a maintainer reads, so translating it would
/// change the report's data rather than only its presentation. Only what the
/// sheet shows is localized. An unrecognised tag falls back to its own text,
/// so adding one to FractalReportService.defaultTags cannot render blank.
String _reportTagLabel(AppLocalizations l10n, String tag) {
  switch (tag) {
    case 'Low performance':
      return l10n.reportTagLowPerformance;
    case 'App freezes':
      return l10n.reportTagFreezes;
    case 'App crashes':
      return l10n.reportTagCrashes;
    case 'Image flickers':
      return l10n.reportTagFlicker;
    case 'Visual artifacts':
      return l10n.reportTagArtifacts;
    case 'Incorrect colors':
      return l10n.reportTagColors;
    case 'Rotation reversed':
      return l10n.reportTagRotationReversed;
    case 'Pan reversed':
      return l10n.reportTagPanReversed;
    case 'Zoom drifts off target':
      return l10n.reportTagZoomDrift;
    case 'Controls unresponsive':
      return l10n.reportTagUnresponsive;
    case 'Controls overlap':
      return l10n.reportTagOverlap;
    case 'Export differs from preview':
      return l10n.reportTagExportMismatch;
    case 'Shared link opens wrong view':
      return l10n.reportTagLinkMismatch;
    case 'Weak deep zoom':
      return l10n.reportTagWeakDeepZoom;
    case 'NEEDS DEEP ZOOM IMPLEMENTATION':
      return l10n.reportTagNeedsDeepZoomImplementation;
    case 'Low detail':
      return l10n.reportTagLowDetail;
    case 'No image':
      return l10n.reportTagNoImage;
    case 'Bad initial view':
      return l10n.reportTagBadInitialView;
    case 'Bad default params':
      return l10n.reportTagBadDefaultParams;
    case 'Needs more Control Params':
      return l10n.reportTagNeedsMoreControlParams;
    case 'Randomize breaks':
      return l10n.reportTagRandomizeBreaks;
    case 'Remove candidate':
      return l10n.reportTagRemoveCandidate;
    case 'Bad thumbnail':
      return l10n.reportTagBadThumbnail;
    case 'Wrong fractal':
      return l10n.reportTagWrongFractal;
    case 'Missing shader':
      return l10n.reportTagMissingShader;
    case 'Other':
      return l10n.reportTagOther;
    default:
      return tag;
  }
}

typedef FourierAnalysisBackendFactory = Future<FourierAnalysisBackend>
    Function();

class FractalViewerScreen extends StatefulWidget {
  /// Chrome-free capture mode for marketing/launch stills.
  ///
  /// When true the viewer opens in fullscreen-unobtrusive mode (no chips,
  /// banners, or FAB column) AND suppresses the lone fullscreen-exit FAB, so the
  /// rendered canvas fills the frame with zero overlays. Only set this from the
  /// Playwright capture route — never from normal navigation.
  final bool captureMode;

  /// Catalog family that opened this viewer.
  ///
  /// Core fractals keep the existing viewer chrome. Performance Fractals use
  /// this seam to avoid retrofitting instrument controls onto classic modules.
  final CatalogFamily catalogFamily;

  /// Export/share backend, overridable so tests can drive the flows that depend
  /// on it.
  ///
  /// Saving, sharing, wallpaper and the GPU debug report all run through this,
  /// and each begins with a directory picker and real file writes. With the
  /// service constructed inline none of those surfaces could be rendered in a
  /// test, so the debug report sheet in particular was audited by reading it
  /// rather than by measuring it. Defaults to the real service.
  final ExportService? exportService;

  /// Platform wallpaper backend, overridable for the same reason.
  final WallpaperService? wallpaperService;

  /// Whether this route may apply an interrupted viewer snapshot.
  ///
  /// Launch deep links pass false because their explicit state must take
  /// precedence over any stale process-restoration snapshot.
  final bool restoreViewerSession;

  /// Worker seam used by lifecycle tests; production uses one isolate backend.
  final FourierAnalysisBackendFactory fourierBackendFactory;

  /// Override only the platform decision, leaving custom backends available.
  final bool fourierWebPlatform;

  /// Exercise browser reporting in widget tests without enabling native I/O on web.
  @visibleForTesting
  final bool reportWebPlatform;

  bool get fourierAvailable =>
      !fourierWebPlatform ||
      fourierBackendFactory != IsolateFourierAnalysisBackend.spawn;

  /// A loop to install once when the viewer first opens from a link.
  final DeepLinkLoop? initialLoop;

  /// Overrides the painted-frame read in widget tests.
  @visibleForTesting
  final FutureOr<AutoExploreFrameSample?> Function()? autoExploreFrameSampler;

  /// Seedable source for testing the Color quick press.
  @visibleForTesting
  final math.Random? quickPaletteRandom;

  const FractalViewerScreen({
    Key? key,
    this.captureMode = false,
    this.initialLoop,
    this.catalogFamily = CatalogFamily.core,
    this.exportService,
    this.wallpaperService,
    this.restoreViewerSession = true,
    this.fourierBackendFactory = IsolateFourierAnalysisBackend.spawn,
    this.fourierWebPlatform = kIsWeb,
    this.reportWebPlatform = false,
    this.autoExploreFrameSampler,
    this.quickPaletteRandom,
  }) : super(key: key);

  @override
  FractalViewerRouteState createState() => _FractalViewerScreenState();
}

/// Narrow handle for the route owner; viewer implementation stays private.
abstract class FractalViewerRouteState extends State<FractalViewerScreen> {
  bool get isNavigationBlocked;

  /// Stops previous motion after a link commits and loads any new loop paused.
  void applyLinkedPlayback(DeepLinkLoop? loop);

  /// Number of GPU health-probe schedule requests, including ones that widget
  /// tests skip because they render a placeholder surface.
  @visibleForTesting
  int get debugGpuHealthCheckRequests;
}

class _FractalViewerScreenState extends FractalViewerRouteState
    with
        WidgetsBindingObserver,
        TickerProviderStateMixin,
        _GpuHealthMixin,
        _DebugReportMixin,
        _ExportActionsMixin,
        _ViewerDialogsMixin {
  @override
  final GlobalKey _fractalKeyA = GlobalKey();
  final GlobalKey _fractalKeyB = GlobalKey();
  final GlobalKey _fractalViewportKey = GlobalKey();
  @override
  ExportService get _exportService =>
      widget.exportService ?? const ExportService();
  @override
  WallpaperService get _wallpaperService =>
      widget.wallpaperService ?? const WallpaperService();
  final ViewerEffectsController _viewerEffects = ViewerEffectsController();

  // Compare mode state
  @override
  final bool _compareMode = false;
  final bool _compareSliderMode =
      false; // false: side-by-side, true: sliding divider
  double _compareDivider = 0.5; // 0..1 (only used for slider mode)
  int _activePane = 0; // 0: A (primary/provider), 1: B (secondary)
  FractalController? _compareController;
  DebugRunnerService? _debugRunner;
  late AnimationController _fabController;

  /// Null means every catalog category is eligible for random navigation.
  Set<String>? _randomCategoryFilter;

  // Visual simplification state
  bool _fullscreenUnobtrusive = false;
  bool _showFullscreenHint = false;
  static const _catalogHeader = Key('viewerBackToCatalogButton');
  static const _controlsHeader = Key('viewerEditParametersAction');
  bool _editingLoop = false;
  static const _chromeIdleDelay = Duration(seconds: 4);
  // Non-null while auto-hide is armed, even after the timer fires.
  Timer? _chromeIdleTimer;
  bool _chromeHidden = false;
  ({
    FractalController controller,
    int jumpRevision,
    double zoom
  })? _zoomReadoutGestureStart;
  bool _gaussianWalk = false;
  @override
  final TextOverlayController _textOverlay = TextOverlayController();
  ({String text, QuoteSize size})? _textDraft;
  bool _fourierEnabled = false;
  bool _fourierApplyHann = true;
  bool _fourierRemoveDc = true;
  FourierDisplayMode _fourierDisplayMode = FourierDisplayMode.split;
  FourierResolution _fourierResolution = FourierResolution.auto;
  FourierAnalysisController? _fourierController;
  int? _pendingFourier;
  int? _failedFourier;
  final FourierBackendLease _fourierBackendLease = FourierBackendLease();
  final FourierOffscreenRenderer _fourierOffscreenRenderer =
      FourierOffscreenRenderer();
  final FractalRenderSnapshotSink _fourierRenderSnapshotSink =
      FractalRenderSnapshotSink();
  Timer? _fourierCaptureTimer;
  ui.Image? _fourierSpectrumImage;
  int _fourierGeneration = 0;
  int _displayedFourierGeneration = -1;
  int _loggedFourierAttemptGeneration = -1;
  bool _fourierCaptureInFlight = false;
  int _fourierCaptureSession = 0;
  DateTime? _lastFourierCaptureAt;
  // History tracking
  FractalController? _lastController;
  HistoryProvider? _historyProvider;
  var _autoExploreHistoryPlayback = (exploring: false, paused: false);
  HistoryEntry? _autoExploreHistoryEndpoint;
  bool _stoppingAutoExploreForRedo = false;

  ViewerSessionTracker? _sessionTracker;

  ({
    Map<String, Object> before,
    bool Function() ownsFrame,
    Timer timer,
  })? _editHint;

  // Match auto-explore's inward-leg floor, including near-black playtest frames
  // with variances of 0.00012 and 0.000007.
  static const _resetHintVarianceFloor = 0.001;
  static const _resetHintSettle = Duration(milliseconds: 500);
  ({FractalViewState view, int jumpRevision})? _resetHintGestureStart;
  Timer? _resetHintTimer;
  ({FractalViewState view, Map<String, Object>? params})? _resetHintTarget;
  bool _showResetHint = false;

  // Auto-explore service
  @override
  AutoExploreService? _autoExploreService;
  Timer? _discoveryChipTimer;
  int _tourFractalsVisited = 1;
  bool _tourFinished = false;
  late final _autoExploreFade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  @override
  LooperController? _looperController;
  bool _looperWasPlaying = false;

  String? _lastBackendDecisionLogged;
  @override
  bool _appVisible = true;
  AmbientSoundService? _ambientSound;
  bool _leavingViewer = false;
  bool _quaternionExportInProgress = false;
  ModalRoute<dynamic>? _explorationRoute;
  Duration? _reminderInterval;
  // Flutter's sampling clock keeps the stopwatch in sync with widget-test timers.
  late final _explorationTime =
      GestureBinding.instance.samplingClock.stopwatch();
  DateTime? _explorationHiddenAt;
  Duration _nextReminderAt = Duration.zero;
  Timer? _reminderTimer;
  int? _shownReminderMinutes;
  ViewerSessionStore? _viewerSessionStore;
  Timer? _viewerSessionSaveTimer;
  ViewerSessionSnapshot? _pendingViewerSession;
  bool _viewerSessionRestored = false;
  bool _viewerSessionRestorePending = false;

  /// Fallback for views that draw no shader (CPU fallback, custom canvases):
  /// how long they must keep rendering before a relaunch may reopen them.
  static const Duration _renderConfirmDelay = Duration(seconds: 10);
  Timer? _renderConfirmTimer;
  int _renderConfirmGeneration = 0;
  int _renderConfirmAwaitingShaderFrame = 0;
  bool _renderUnconfirmedMarked = false;
  String? _renderConfirmSignature;

  /// Route owners must not replace the controller during destination selection,
  /// rendering or publication, including the pre-coordinator native picker.
  @override
  bool get isNavigationBlocked =>
      _exportFlowActive ||
      (_looperController?.isExporting ?? false) ||
      _exportService.coordinator.isBusy;

  bool get _liveRenderingEnabled =>
      _appVisible &&
      !_freezeFrameForExport &&
      !(context.watch<AccessibilityService?>()?.reducedMotionEnabled ??
          false) &&
      !MediaQuery.disableAnimationsOf(context);

  bool get _usesCoreViewerChrome => widget.catalogFamily == CatalogFamily.core;

  bool get _showCoreViewerChrome =>
      _usesCoreViewerChrome && !_fullscreenUnobtrusive;

  @override
  final AppLogger _log = AppLogger.instance;
  @override
  late final ViewerPanelHost _panels = ViewerPanelHost(
    owner: () {
      final controller = _activeController(context);
      return (controller, controller.module.id, _activePane, _gaussianWalk);
    },
    onSliderBoundary: () {
      // Playback pace and timing don't edit the current fractal.
      if (_panels.active?.tool != ViewerTool.play) {
        _recordHistory(context, immediate: true);
      }
    },
    changed: () {
      if (_panels.active != null) {
        // Local panels no longer cover the route to retire the old Share action.
        if (_showingExportNotice) _retireExportNotice();
        _cancelFourierStartup();
      }
      setState(() {});
    },
  );

  bool get _composing {
    final input = FocusManager.instance.primaryFocus?.context
        ?.findAncestorStateOfType<EditableTextState>();
    final range = input?.widget.controller.value.composing;
    return range != null && range.isValid && !range.isCollapsed;
  }

  final FocusNode _keyboardFocusNode =
      FocusNode(debugLabel: 'fractal-viewer-keyboard-focus');

  @override
  void initState() {
    super.initState();
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _appVisible = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    WidgetsBinding.instance.addObserver(this);
    FocusManager.instance.addEarlyKeyEventHandler(_onChromeKeyEvent);
    if (widget.captureMode) {
      // Open chrome-free: hide chips/banners/FAB column for clean stills.
      _fullscreenUnobtrusive = true;
    }
    _fabController = AnimationController(
      duration: AppAnimations.normal,
      vsync: this,
    )..forward();
    _loadTextOverlay();
    _log.info('lifecycle', 'FractalViewerScreen initState');
  }

  @override
  void didUpdateWidget(FractalViewerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fourierAvailable && !widget.fourierAvailable) {
      _disableFourier();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _flushViewerSession();
    }
    final visible = state == AppLifecycleState.resumed;
    if (_appVisible == visible) return;
    _autoExploreService?.setAppVisible(visible);
    if (!visible) _looperController?.stop();
    if (!visible) {
      _closeEffectPanel();
      _cancelFourierStartup();
      _clearEditHint();
      _lastController?.cancelNumberWallRequest();
      _fourierCaptureTimer?.cancel();
      _fourierCaptureTimer = null;
      _resetHintGestureStart = null;
      _clearResetHint();
    }
    setState(() {
      _appVisible = visible;
      if (!visible) {
        _exportSession = _exportSession.withoutAutoExploreResume();
      }
    });
    _syncExplorationReminder();
    if (visible && _fourierEnabled && _fourierController != null) {
      _startFourierCaptureTimer();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(_captureFourierFrame());
      });
    }
  }

  void _syncAmbientSound(FractalController controller) {
    final settings = context.read<RendererSettingsService?>();
    // Opaque pages mute this route, but the non-opaque Tools sheet must
    // leave it eligible for playback so its switch can start the sound.
    final viewerVisible = TickerMode.valuesOf(context).enabled;
    final exporting =
        _panels.active?.tool == ViewerTool.saveShare ||
        isNavigationBlocked ||
        _quaternionExportInProgress;
    if (widget.captureMode ||
        _leavingViewer ||
        !_appVisible ||
        !viewerVisible ||
        exporting ||
        settings?.ambientSoundEnabled != true) {
      _ambientSound?.stop(this, immediately: !_appVisible || exporting);
      return;
    }
    final sound = _ambientSound ??= context.read<AmbientSoundService?>();
    if (sound == null) return;
    final module = controller.module;
    final hasZoom = module.dimension == FractalDimension.twoD &&
        module.id != 'langton_ant' &&
        module.id != 'number_wall' &&
        !_gaussianWalk;
    // Use the same whole-shape framing as catalog entry when it overrides
    // the preset; otherwise initial zoom steps could all sound the same.
    final bounds = FractalController.wholeShapeBoundsFor(module.id);
    final tone = ambientTone(
      zoom: hasZoom ? controller.view.zoom : null,
      openingZoom: bounds == null
          ? module.defaultPreset.view.zoom
          : fitPlaneBounds(bounds, MediaQuery.sizeOf(context)).zoom,
    );
    sound.play(
      this,
      tone,
      settings!.ambientSoundVolume * (context.isScreenReaderActive ? 0.5 : 1),
      onUnavailable: () {
        if (!mounted || _leavingViewer || !settings.ambientSoundEnabled) return;
        unawaited(settings.setAmbientSoundEnabled(false));
        final l10n = AppLocalizations.of(context)!;
        // A snackbar on the viewer would be obscured by the Tools sheet.
        unawaited(showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            content: Text(l10n.ambientSoundUnavailable),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(l10n.actionClose),
              ),
            ],
          ),
        ));
      },
    );
  }

  @override
  void _silenceAmbientForExport() =>
      _ambientSound?.stop(this, immediately: true);

  void _syncExplorationReminder() {
    final interval = _reminderInterval;
    if (interval == null) return;
    final clock = GestureBinding.instance.samplingClock;
    if (!_appVisible || _explorationRoute?.isCurrent == false) {
      _explorationHiddenAt ??= clock.now();
      _explorationTime.stop();
      _reminderTimer?.cancel();
      _shownReminderMinutes = null;
      return;
    }
    if (_explorationTime.isRunning) return;
    final hiddenAt = _explorationHiddenAt;
    // Use wall time for the break so it includes time spent with the device asleep.
    if (hiddenAt != null &&
        clock.now().difference(hiddenAt) >= const Duration(minutes: 5)) {
      _explorationTime.reset();
      _nextReminderAt = interval;
    }
    _explorationHiddenAt = null;
    _explorationTime.start();
    _scheduleExplorationReminder(interval);
  }

  void _scheduleExplorationReminder(Duration interval) {
    _reminderTimer = Timer(_nextReminderAt - _explorationTime.elapsed, () {
      if (!_appVisible || _explorationRoute?.isCurrent == false) {
        // A route can be covered before the dependency change is built.
        setState(_syncExplorationReminder);
        return;
      }
      // If the callback was delayed, show at most one note, not a backlog.
      final elapsedMinutes = math.max(
        _nextReminderAt.inMinutes,
        _explorationTime.elapsed.inMinutes,
      );
      final minutes = elapsedMinutes ~/ interval.inMinutes * interval.inMinutes;
      setState(() => _shownReminderMinutes = minutes);
      _nextReminderAt = Duration(minutes: minutes + interval.inMinutes);
      _scheduleExplorationReminder(interval);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _explorationRoute = ModalRoute.of(context);
    if (_explorationRoute?.isCurrent == false) _retireExportNotice();
    final settings = Provider.of<RendererSettingsService?>(context);
    final interval =
        !widget.captureMode && settings?.explorationReminderEnabled == true
            ? Duration(minutes: settings!.explorationReminderMinutes)
            : null;
    if (_reminderInterval != interval) {
      _reminderInterval = interval;
      _reminderTimer?.cancel();
      _explorationTime
        ..stop()
        ..reset();
      _explorationHiddenAt = null;
      _nextReminderAt = interval ?? Duration.zero;
      _shownReminderMinutes = null;
    }
    _syncExplorationReminder();
    _viewerSessionStore ??= context.read<ViewerSessionStore?>();
    final history = Provider.of<HistoryProvider?>(context);
    final controller = context.read<FractalController>();
    if (!identical(history, _historyProvider) ||
        !identical(controller, _lastController) ||
        _explorationRoute?.isCurrent == false) {
      _cancelFourierStartup();
      _clearEditHint();
      _historyProvider?.cancelEdit();
    }
    if (_explorationRoute?.isCurrent == false ||
        controller != _lastController) {
      _closeEffectPanel();
    }
    if (controller != _lastController ||
        settings?.hiddenViewerTools.contains(ViewerTool.fourier) == true) {
      if (_fourierEnabled) {
        _disableFourier();
      } else {
        _cancelFourierStartup();
      }
    }
    if (!identical(history, _historyProvider) &&
        _panels.active?.tool == _catalogHeader) {
      _panels.active!.close(ViewerPanelClose.detached);
    }
    _historyProvider = history;
    if (kIsWeb && !widget.captureMode) {
      _browserUrlSync ??= BrowserViewUrlSync(
        readUri: () => _shareUriFor(_activeController(context)),
      );
    }
    _gpuProbe.updateViewport(
      controller,
      MediaQuery.sizeOf(context).shortestSide *
          MediaQuery.devicePixelRatioOf(context),
    );
    if (_lastController != controller) {
      _invalidateImage();
      // Restore against the selected backend, not the controller's CPU-safe
      // default. The first session commit may complete synchronously.
      _gpuProbe.resetHealth();
      _refreshPrecisionDecision(controller);
      _refreshBackendDecision();
    } else if (settings?.backendMode != _appliedBackendMode) {
      // A settings change can clamp a deep camera and notify its listeners.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(_refreshBackendDecision);
      });
    }
    if (!_viewerSessionRestored && widget.restoreViewerSession) {
      _viewerSessionRestored = true;
      unawaited(_restoreViewerSession(controller));
    }
    // After the restore decision above, which reads the previous flag.
    if (_renderConfirmGeneration == 0) _armRenderConfirmation(controller);
    if (kDebugMode && _debugRunner == null) {
      _debugRunner = DebugRunnerService(
        controller: context.read<FractalController>(),
        registry: context.read<ModuleRegistry>(),
      );
    }

    _sessionTracker ??= ViewerSessionTracker(
      statsService: context.read<ExplorationStatsService?>(),
    );

    // Set up history + stats tracking
    if (_lastController != controller) {
      _retireExportNotice();
      _resetHintGestureStart = null;
      _clearResetHint();
      _lastController?.removeListener(_onControllerChanged);
      _lastController?.prepareDeepZoomRestore = null;
      _lastController = controller;
      controller.prepareDeepZoomRestore = () {
        if (_backendDecision.reasonCode ==
            FallbackReasonCode.deepZoomPrecision) {
          _refreshBackendDecision();
        }
      };

      _sessionTracker!.attach(controller);

      controller.addListener(_onControllerChanged);
      // Record initial state unless an interrupted session is still being
      // applied after this frame.
      if (!_viewerSessionRestorePending) {
        _recordHistory(context);
      }

      _scheduleGpuHealthCheck();
      _detectEmulatorProfile();

      // Initialize auto-explore service
      _tourFractalsVisited = 1;
      _tourFinished = false;
      _autoExploreService?.dispose();
      _autoExploreHistoryPlayback = (exploring: false, paused: false);
      _autoExploreHistoryEndpoint = null;
      _discoveryChipTimer?.cancel();
      _discoveryChipTimer = null;
      _autoExploreService = AutoExploreService(
        controller: controller,
        frameSampler: widget.autoExploreFrameSampler ?? _sampleAutoExploreFrame,
        onDiveComplete: _onAutoExploreDiveComplete,
        onDiscovery: _onAutoExploreDiscovery,
        miniCopyCandidates: _hasMiniCopyBridge ? _loadMiniCopyCandidates : null,
        miniCopyEnabled: () =>
            context.read<RendererSettingsService?>()?.autoExploreMiniCopy ==
            true,
        onMiniCopyUnavailable: _onMiniCopyUnavailable,
      )
        ..setAppVisible(_appVisible)
        ..addListener(_onAutoExploreChanged);
      _looperController?.removeListener(_onLooperChanged);
      _looperController?.dispose();
      _looperWasPlaying = false;
      _clearLooperPreviewStart();
      _looperController = LooperController(
        controller: controller,
        exportIsBusy: () => _exporting || _exportService.coordinator.isBusy,
        onWillPlay: () => _autoExploreService?.pause(),
      );
      if (widget.initialLoop case final loop?) applyLinkedPlayback(loop);
      _looperController!.addListener(_onLooperChanged);
      if (!_viewerSessionRestorePending) {
        _flushViewerSession();
      }
    }
    final continuous = settings?.autoExploreContinueToNext ?? false;
    _autoExploreService?.diveReportingEnabled = continuous;
    if (!continuous) {
      _tourFractalsVisited = 1;
      _tourFinished = false;
    }
  }

  @override
  void applyLinkedPlayback(DeepLinkLoop? loop) {
    _autoExploreService?.pause();
    final looper = _looperController;
    if (looper == null) return;
    if (loop == null || looper.controller.module.hidesEffectControls) {
      // Preserve same-module points without letting the next tick replace the link.
      if (looper.isPlaying) looper.stop();
      return;
    }
    looper.loadPlan(
      [
        for (final point in loop.points)
          LooperPoint(view: point.view, params: point.params)
      ],
      loop.duration,
    );
  }

  // The running indicator and the chrome need to lay out together.
  void _onAutoExploreChanged() {
    final service = _autoExploreService!;
    if (service.isExploring) {
      _resetHintGestureStart = null;
      _clearResetHint();
    }
    final previous = _autoExploreHistoryPlayback;
    _autoExploreHistoryPlayback = (
      exploring: service.isExploring,
      paused: service.isPaused,
    );
    if (!isNavigationBlocked && !_viewerSessionRestorePending) {
      if (service.isExploring && !previous.exploring) {
        _recordHistory(context, immediate: true);
      } else if (previous.exploring &&
          !previous.paused &&
          (!service.isExploring || service.isPaused) &&
          !_stoppingAutoExploreForRedo) {
        // Resume keeps the same run: move its endpoint, not its start.
        _autoExploreHistoryEndpoint = _recordHistory(context,
                immediate: true, replace: _autoExploreHistoryEndpoint) ??
            _autoExploreHistoryEndpoint;
      }
    }
    if (!service.isExploring) _autoExploreHistoryEndpoint = null;
    if (!service.isExploring ||
        service.isPaused ||
        service.pausedByUserCorrection) {
      _dismissDiscoveryChip();
    }
    setState(() {
      if (!service.isExploring ||
          service.isPaused ||
          service.pausedByUserCorrection) {
        // A restart (including after a gesture yield) begins on this fractal.
        _tourFractalsVisited = 1;
      } else {
        _tourFinished = false;
      }
    });
  }

  void _syncChromeIdle() {
    final explore = _autoExploreService;
    final settings = context.watch<RendererSettingsService?>();
    final hideForTour = settings?.autoExploreContinueToNext == true &&
        explore != null &&
        explore.isExploring &&
        !explore.isPaused &&
        !explore.pausedByUserCorrection;
    final canAutoHide = (_fullscreenUnobtrusive
            ? settings?.fullscreenAutoHide != false
            : hideForTour) &&
        _appVisible &&
        !widget.captureMode &&
        _panels.active == null &&
        !isNavigationBlocked &&
        !MediaQuery.accessibleNavigationOf(context) &&
        ModalRoute.isCurrentOf(context) != false;
    // The first-use hint expires on the same deadline even with a pinned exit.
    if (!canAutoHide) _chromeHidden = false;
    if (canAutoHide || _showFullscreenHint) {
      _chromeIdleTimer ??= Timer(_chromeIdleDelay, _hideChrome);
    } else {
      _chromeIdleTimer?.cancel();
      _chromeIdleTimer = null;
    }
  }

  void _hideChrome() => setState(() {
        _showFullscreenHint = false;
        _chromeHidden = true;
      });

  void _dismissViewerHints() {
    _dismissEditHint();
    // Navigation resets the idle deadline, but should not prolong the tip.
    if (_showFullscreenHint) setState(() => _showFullscreenHint = false);
  }

  void _onChromeInput(PointerEvent event) {
    _panels.active?.pointer(event);
    // In the keyframe editor let the renderer distinguish a single tap from
    // double-tap zoom before dismissing. Drags and pinches keep editing.
    if (_editingLoop && !_compareMode && event is PointerDownEvent) {
      _panels.active?.cancelTap();
    }
    if (event is PointerDownEvent || event is PointerSignalEvent) {
      _dismissViewerHints();
    }
    _revealChrome();
  }

  void _revealChrome() {
    final timer = _chromeIdleTimer;
    if (timer == null) return;
    timer.cancel();
    _chromeIdleTimer = Timer(_chromeIdleDelay, _hideChrome);
    if (_chromeHidden) setState(() => _chromeHidden = false);
  }

  KeyEventResult _onChromeKeyEvent(KeyEvent event) {
    // Observe even keys consumed by a focused toolbar button or shortcut.
    if (_keyboardFocusNode.hasFocus) {
      if (event is KeyDownEvent) _dismissViewerHints();
      _revealChrome();
    }
    return KeyEventResult.ignored;
  }

  bool get _hasMiniCopyBridge => RustEngineAdapter.isAvailable();

  Future<List<rust.MandelbrotCopy>> _loadMiniCopyCandidates() async {
    await rust.initializeRustEngineBridge();
    return rust.mandelbrotDiveCandidates();
  }

  Future<void> _suggestLooperMiniCopy(
      LooperController looper, ViewerPanel panel) async {
    final points = looper.points;
    if (points.isEmpty) return;
    final start = points.first;
    final end = points.elementAtOrNull(1);
    ({double x, double y, double zoom})? target;
    try {
      target = const AutoExploreZoomPlanner(config: AutoExploreConfig())
          .planMiniCopy(await _loadMiniCopyCandidates(),
              currentZoom: start.view.zoom);
    } catch (error) {
      _log.warn('looper', 'Mini copy candidates unavailable',
          data: {'error': '$error'});
    }
    // Don't replace keyframes edited while the finder was running.
    if (!mounted ||
        !panel.isCurrent ||
        !_editingLoop ||
        isNavigationBlocked ||
        looper != _looperController ||
        looper.kind != LooperKind.seamlessZoom ||
        looper.points.firstOrNull != start ||
        looper.points.elementAtOrNull(1) != end) return;
    if (target case (:final x, :final y, :final zoom)) {
      looper.setBFromMiniCopy(x: x, y: y, zoom: zoom);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(appFeedbackSnackBar(
        message: AppLocalizations.of(context)!.looperMiniCopyUnavailable,
        success: false,
      ));
    }
  }

  void _onMiniCopyUnavailable() {
    if (!mounted) return;
    final message =
        AppLocalizations.of(context)!.autoExploreMiniCopyUnavailable;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(appFeedbackSnackBar(message: message, success: false));
  }

  void _onAutoExploreDiscovery() {
    if (!mounted || widget.captureMode || _historyProvider == null) return;
    _discoveryChipTimer?.cancel();
    setState(() {
      _discoveryChipTimer =
          Timer(const Duration(seconds: 6), _dismissDiscoveryChip);
    });
  }

  void _dismissDiscoveryChip() {
    if (_discoveryChipTimer == null) return;
    _discoveryChipTimer!.cancel();
    setState(() => _discoveryChipTimer = null);
  }

  Future<void> _saveDiscovery(FractalController controller) async {
    if (_discoveryChipTimer == null) return;
    _dismissDiscoveryChip();
    final l10n = AppLocalizations.of(context)!;
    var success = true;
    try {
      await _historyProvider!.saveCurrentAsFavorite(
        controller.module.displayName(l10n),
        controller: controller,
      );
    } catch (error) {
      success = false;
      _log.warn('storage', 'Could not save discovery favorite',
          data: {'error': error.toString()});
    }
    if (!mounted) return;
    final message =
        success ? l10n.viewerAddedToFavorites : l10n.catalogFavoriteSaveFailed;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(appFeedbackSnackBar(message: message, success: success));
    AccessibilityService.announce(context, message);
  }

  Future<void>? _onAutoExploreDiveComplete(bool Function() isCurrent) {
    final categories = _randomCategoryFilter;
    final settings = context.read<RendererSettingsService?>();
    bool canContinue() =>
        mounted &&
        isCurrent() &&
        !isNavigationBlocked &&
        categories == _randomCategoryFilter &&
        settings?.autoExploreContinueToNext == true;

    if (!canContinue() || !_autoExploreFade.isDismissed) return null;
    final length = settings!.autoExploreTourLength;
    if (length != RendererSettingsService.endlessAutoExploreTour &&
        _tourFractalsVisited >= length) {
      _tourFinished = true;
      _autoExploreService!.stop();
      return null;
    }
    return _jumpToRandomFractal(context, canContinue: canContinue);
  }

  Future<(ui.FragmentShader?, FractalRenderSnapshot)?>? _looperPreviewStart;

  Future<(ui.FragmentShader?, FractalRenderSnapshot)?> _loadLooperPreviewStart(
    LooperController looper,
    LooperPlan plan,
  ) async {
    try {
      final snapshot = _seamlessSnapshot(
        looper.controller,
        plan.module,
        plan.points.first,
      );
      // The shared elementary shader only knows rules 90 and 150. Replay
      // grid-backed starts through the same raster as the diving layer.
      if (latticeRasterFor(snapshot.module, snapshot.state) != null) {
        return (null, snapshot);
      }
      final program = await ui.FragmentProgram.fromAsset(
        snapshot.module.shaderAsset,
      );
      return (program.fragmentShader(), snapshot);
    } catch (error) {
      _log.warn(
        'looper',
        'Could not render the preview seam',
        data: {'error': '$error'},
      );
      return null;
    }
  }

  void _clearLooperPreviewStart() {
    final pending = _looperPreviewStart;
    _looperPreviewStart = null;
    pending?.then((start) => start?.$1?.dispose());
  }

  void _onLooperChanged() {
    if (!mounted) return;
    final wasPlaying = _looperWasPlaying;
    final looper = _looperController;
    _looperWasPlaying = looper?.isPlaying ?? false;
    if (!_looperWasPlaying) {
      _clearLooperPreviewStart();
    } else if (!wasPlaying && !_compareMode && looper != null) {
      final plan = looper.plan;
      if (plan != null &&
          plan.kind == LooperKind.seamlessZoom &&
          plan.crossfadePercent > 0) {
        _looperPreviewStart = _loadLooperPreviewStart(looper, plan);
      }
    }
    if (_looperWasPlaying) {
      _resetHintGestureStart = null;
      _clearResetHint();
    }
    // Idle notifications (including redundant stops) are not playback stops.
    if (wasPlaying && !_looperWasPlaying) _flushViewerSession();
    setState(() {});
  }

  void _toggleLooper(BuildContext context) {
    final looper = _looperController;
    if (looper == null) return;
    final restricted = _activeController(context).module.hidesEffectControls;
    if (restricted && _autoExploreService?.isExploring != true) return;
    if (looper.isPlaying) {
      looper.stop();
      AccessibilityService.announce(
          context, AppLocalizations.of(context)!.tooltipPauseLooper);
      return;
    }
    if (restricted || !looper.canLoop) {
      final service = _autoExploreService;
      if (service == null) return;
      final status = AutoExploreControlStatus.fromPlayback(
        isExploring: service.isExploring,
        isPaused: service.isPaused,
        pausedByUserCorrection: service.pausedByUserCorrection,
      );
      if (status.resumesFromTemporaryYield) {
        service.resume();
      } else {
        service.toggle();
      }
      final l10n = AppLocalizations.of(context)!;
      AccessibilityService.announce(
          context,
          status.isMotionActive
              ? l10n.tooltipPauseExplore
              : l10n.tooltipStartExplore);
      return;
    }
    looper.play();
    AccessibilityService.announce(
        context, AppLocalizations.of(context)!.tooltipPlayLooper);
  }

  void _onAutoExploreUserCorrection() {
    _autoExploreService?.onUserCorrection();
  }

  void _onCanvasInteractionStart() {
    _panels.active?.cancelTap();
    _autoExploreService?.onUserInteractionStart();
    final active = _activeController(context);
    if (active.module.dimension == FractalDimension.twoD &&
        !_fullscreenUnobtrusive) {
      _zoomReadoutGestureStart ??= (
        controller: active,
        jumpRevision: active.viewJumpRevision,
        zoom: active.view.zoom,
      );
      setState(() {});
    }
    // An interaction that leaves the camera alone need not cancel the hint.
    final controller = _lastController!;
    _resetHintGestureStart = _canSampleResetHint
        ? (view: controller.view, jumpRevision: controller.viewJumpRevision)
        : null;
  }

  void _onCanvasInteractionEnd() {
    _autoExploreService?.onUserInteractionEnd();
    if (_zoomReadoutGestureStart != null) {
      setState(() => _zoomReadoutGestureStart = null);
    }
    final start = _resetHintGestureStart;
    _resetHintGestureStart = null;
    final controller = _lastController!;
    if (start == null ||
        start.jumpRevision != controller.viewJumpRevision ||
        !_canSampleResetHint) {
      return;
    }
    final deferredSample = _resetHintTimer?.isActive == false;
    final viewChanged = !_sameView(controller.view, start.view);
    if (!deferredSample && !viewChanged) return;

    // The renderer has finished any animation or momentum from this gesture.
    _scheduleResetHint(controller,
        params: viewChanged ? null : _resetHintTarget?.params);
  }

  void _scheduleResetHint(FractalController controller,
      {Map<String, Object>? params}) {
    final view = controller.view;
    if (_isResetView(controller, view)) {
      _clearResetHint();
      return;
    }
    _resetHintTimer?.cancel();
    _resetHintTarget = (view: view, params: params);
    _resetHintTimer = Timer(_resetHintSettle, () async {
      // Keep the expired timer as a pending read if a new gesture is held.
      // At its end, rearm the read even if that gesture changed nothing.
      if (_resetHintGestureStart != null) return;
      _resetHintTimer = null;
      if (!_canSampleResetHint || _isResetView(controller, view)) {
        _clearResetHint();
        return;
      }
      AutoExploreFrameSample? sample;
      try {
        sample =
            await (widget.autoExploreFrameSampler ?? _sampleAutoExploreFrame)();
      } catch (error) {
        _log.debug('renderer', 'Reset hint frame sample unavailable',
            data: {'error': error.toString()});
      }
      // A view change or mode transition can invalidate the read.
      if (!mounted || !identical(_resetHintTarget?.view, view)) return;
      if (_canSampleResetHint &&
          !_isResetView(controller, view) &&
          sample != null &&
          sample.brightnessVariance < _resetHintVarianceFloor) {
        setState(() => _showResetHint = true);
      } else {
        _clearResetHint();
      }
    });
  }

  bool get _canSampleResetHint =>
      _appVisible &&
      !widget.captureMode &&
      !isNavigationBlocked &&
      _autoExploreService?.isExploring != true &&
      _looperController?.isPlaying != true;

  bool _isResetView(FractalController controller, FractalViewState view,
          {Size? viewport}) =>
      _sameView(
          view, controller.viewForReset(viewport: viewport ?? _resetViewport));

  static bool _sameView(FractalViewState a, FractalViewState b) =>
      a.zoom == b.zoom &&
      a.deepAnchor == b.deepAnchor &&
      a.pan == b.pan &&
      a.rotation == b.rotation &&
      a.trajectory == b.trajectory;

  // Callers either already rebuild (including controller notifications via
  // Provider) or are only discarding a pending sample.
  void _clearResetHint() {
    _resetHintTimer?.cancel();
    _resetHintTimer = null;
    _resetHintTarget = null;
    _showResetHint = false;
  }

  BrowserViewUrlSync? _browserUrlSync;

  void _primaryEdit(BuildContext context) {
    final controller = _activeController(context);
    final settings = context.read<RendererSettingsService?>();
    final before = settings?.editHintSeen == false ? controller.params : null;
    _dismissEditHint();
    _viewerRandomizeParams(context, controller, primaryEdit: true);
    if (before == null) return;

    final view = controller.view;
    final animation = controller.paramAnimation;
    final waitingForWall = controller.numberWallPending;
    Map<String, Object>? wallResult;
    bool ownsFrame() {
      if (!controller.paramAnimationOwnsView &&
          !_sameView(view, controller.view)) {
        return false;
      }
      if (!waitingForWall) {
        return animation != null &&
            identical(animation, controller.paramAnimation);
      }
      // Number Wall publishes the result, then its Undo availability. Only
      // those matching parameters belong to this asynchronous Edit.
      if (controller.numberWallPending) return false;
      final params = controller.params;
      wallResult ??= params;
      return mapEquals(wallResult, params);
    }

    final timer = Timer(const Duration(seconds: 5), _dismissEditHint);
    setState(() => _editHint = (
          before: before,
          ownsFrame: ownsFrame,
          timer: timer,
        ));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (timer.isActive) unawaited(settings!.markEditHintSeen());
    });
  }

  void _clearEditHint() {
    _editHint?.timer.cancel();
    _editHint = null;
  }

  void _dismissEditHint() {
    if (_editHint != null) setState(_clearEditHint);
  }

  String? _settledEditValue(
      FractalController controller, AppLocalizations l10n) {
    if (controller.isAnimatingParams || controller.numberWallPending) {
      return null;
    }
    final before = _editHint!.before;
    final params = controller.params;
    final param = controller.module.parameters
        .where((p) => before[p.id] != params[p.id])
        .singleOrNull;
    if (param == null) return null;
    final value = params[param.id] ?? param.defaultValue;
    final label = switch (param.resolvedControl) {
      FractalParamControl.slider => isolateLtr(
          context,
          NumericParamControlPlan.fromParam(param: param, value: value)
              .valueLabel,
        ),
      FractalParamControl.chips =>
        param.options.where((o) => o.value == value).firstOrNull?.label(l10n),
      FractalParamControl.toggle =>
        value == true ? l10n.viewerEditHintOn : l10n.viewerEditHintOff,
      FractalParamControl.color =>
        '#${(value as num).toInt().toRadixString(16).padLeft(6, '0').toUpperCase()}',
      FractalParamControl.prime ||
      FractalParamControl.turnRule =>
        value.toString(),
    };
    return label == null
        ? null
        : l10n.viewerEditHintValue(param.label(l10n), label);
  }

  static const _editHintPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 10);

  Widget _buildViewerHint(String message, {String? value}) {
    return IgnorePointer(
      child: Align(
        heightFactor: 1,
        child: Material(
          color: Theme.of(context).colorScheme.inverseSurface,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: _editHintPadding,
            child: DefaultTextStyle(
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onInverseSurface,
                  ),
              textAlign: TextAlign.center,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(message),
                if (value != null) Text(value),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  void _onControllerChanged() {
    if (!mounted) return;
    if (!_settingExportTransparency &&
        (_exportFlowActive || _showingExportNotice)) {
      _retireExportNotice();
    }

    final controller = _lastController!;
    if (_viewerSessionRestorePending) {
      _refreshPrecisionDecision(controller);
      _refreshBackendDecision();
      return;
    }
    final prevModuleId = _sessionTracker?.lastModuleId;
    final moduleChanged =
        prevModuleId != null && prevModuleId != controller.module.id;

    // History releases the animation on its final notification. Check its
    // identity before recording history, so the settled frame still belongs.
    if (_editHint case final hint? when moduleChanged || !hint.ownsFrame()) {
      _clearEditHint();
    }

    if (_zoomReadoutGestureStart case final gesture?
        when identical(gesture.controller, controller) &&
            (moduleChanged ||
                gesture.jumpRevision != controller.viewJumpRevision)) {
      _zoomReadoutGestureStart = null;
    }
    final gestureStart = _resetHintGestureStart;
    if (moduleChanged ||
        (gestureStart != null &&
            gestureStart.jumpRevision != controller.viewJumpRevision)) {
      _resetHintGestureStart = null;
      _clearResetHint();
    } else if (_resetHintTarget case final hint?
        when !_sameView(hint.view, controller.view) ||
            (hint.params != null &&
                !mapEquals(hint.params, controller.params))) {
      _clearResetHint();
    }

    if (moduleChanged) {
      _dismissDiscoveryChip();
      _gpuProbe.resetHealth();
      _scheduleGpuHealthCheck();
      _armRenderConfirmation(controller);
    } else if (_renderConfirmSignature != _renderCostSignature(controller)) {
      // A parameter, glow or kaleidoscope change can make an already
      // confirmed module hang the GPU; it needs a fresh confirmation.
      _armRenderConfirmation(controller);
    }

    // Deep-zoom precision indicator — uses same decision as backend routing
    // so the UI badge and renderer path stay in sync.
    _refreshPrecisionDecision(controller);
    _refreshBackendDecision();

    // Export frames and transient export state are not navigation: they must
    // not enter history or replace the saved session.
    final exportOwnsController = isNavigationBlocked;

    if (!exportOwnsController) {
      final explore = _autoExploreService;
      if (moduleChanged &&
          explore != null &&
          explore.isExploring &&
          !explore.isPaused) {
        // Each tour module is a history step. Its eventual endpoint may
        // replace this entry, but must not cover up the preceding module.
        _autoExploreHistoryEndpoint = _recordHistory(context, immediate: true);
      } else if (explore?.isApplyingMotion != true &&
          _panels.active?.adjustingSlider != true) {
        _recordHistory(context);
      }
    }
    if (controller.module.id == 'number_wall' ||
        controller.module.id == 'langton_ant' ||
        controller.module.id == feedbackLoopId) {
      // A continuous run can visit these entries without enabling ordinary
      // Play, the looper, or unsupported effects on them.
      if (_autoExploreService?.isExploring != true ||
          context.read<RendererSettingsService?>()?.autoExploreContinueToNext !=
              true) {
        _autoExploreService?.stop();
      }
      _looperController?.stop();
    }
    if (_fourierEnabled && controller.module.hidesEffectControls) {
      _disableFourier();
    }
    if (moduleChanged) {
      _invalidateImage();
      _closeEffectPanel();
      _cancelFourierStartup();
      if (_fourierEnabled) {
        _clearFourierFrame();
        _fourierController!.discardFrames();
        _refreshFourierAfterPaint();
      }
      _log.logState('action', 'Module changed', {
        'from': prevModuleId,
        'to': controller.module.id,
      });
    } else if (_fourierEnabled) {
      unawaited(_captureFourierFrame(throttled: true));
    }

    _sessionTracker?.onControllerChanged(controller);
    if (!exportOwnsController) _persistViewerSession();
  }

  /// Inputs that change how much GPU work a frame costs. View changes are
  /// left out: they happen every gesture frame.
  String _renderCostSignature(FractalController controller) {
    final params = controller.params;
    final keys = params.keys.toList()..sort();
    return jsonEncode([
      controller.module.id,
      for (final key in keys) [key, params[key]],
      controller.glowEnabled,
      controller.glowSigma,
      controller.glowIntensity,
      controller.kaleidoscopeEnabled,
      controller.kaleidoscopeSectors,
      controller.kaleidoscopeMirror,
      controller.kaleidoscopeMirrorMode,
    ], toEncodable: (value) => '$value');
  }

  /// Marks the current state as not yet known to render, then confirms it
  /// once the GPU has finished a frame that draws its shader: after such a
  /// frame is built ([_onShaderFrame]), three more frames must end. A GPU hang
  /// stalls the raster thread and the engine then starts no further UI frames,
  /// so those frames never end and the flag survives a driver kill of the
  /// process. Views without a shader confirm after [_renderConfirmDelay].
  void _armRenderConfirmation(FractalController controller) {
    final store = _viewerSessionStore;
    if (store == null || widget.captureMode) return;
    _renderConfirmSignature = _renderCostSignature(controller);
    _renderConfirmTimer?.cancel();
    final generation = ++_renderConfirmGeneration;
    _renderConfirmAwaitingShaderFrame = generation;
    if (!_renderUnconfirmedMarked) {
      _renderUnconfirmedMarked = true;
      unawaited(store.markRenderUnconfirmed());
    }
    _renderConfirmTimer =
        Timer(_renderConfirmDelay, () => _confirmAfterFrames(generation));
  }

  void _onShaderFrame() {
    final generation = _renderConfirmAwaitingShaderFrame;
    if (generation == 0 || generation != _renderConfirmGeneration) return;
    _renderConfirmAwaitingShaderFrame = 0;
    unawaited(_confirmAfterFrames(generation));
  }

  Future<void> _confirmAfterFrames(int generation) async {
    for (var i = 0; i < 3; i++) {
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted || generation != _renderConfirmGeneration) return;
    }
    final store = _viewerSessionStore;
    if (store == null || !_renderUnconfirmedMarked) return;
    _renderConfirmTimer?.cancel();
    _renderUnconfirmedMarked = false;
    unawaited(store.confirmRender());
  }

  Future<void> _restoreViewerSession(FractalController controller) async {
    final store = _viewerSessionStore;
    final snapshot = store?.load();
    if (snapshot == null || !snapshot.viewerActive) return;
    if (store!.renderUnconfirmed) {
      // See HomeScreen: never reopen a viewer that died before rendering.
      unawaited(store.markViewerInactive());
      return;
    }
    final route = ModalRoute.of(context);
    bool shouldCommit() =>
        mounted &&
        (route?.isCurrent ?? true) &&
        _panels.active == null &&
        !isNavigationBlocked &&
        !ExportCoordinator.shared.isBusy;
    _viewerSessionRestorePending = true;
    try {
      await snapshot.applyToController(
        controller,
        notifyListeners: false,
        shouldCommit: shouldCommit,
        onCommitted: () {
          if (!mounted) return;
          setState(() {
            _fullscreenUnobtrusive =
                widget.captureMode || snapshot.fullscreenUnobtrusive;
          });
        },
      );
    } on Object {
      unawaited(_viewerSessionStore?.markViewerInactive());
    } finally {
      _viewerSessionRestorePending = false;
      // Synchronous rejection during dependency setup precedes attachment.
      // Reconcile deferred notifications from the current committed controller,
      // including a newer valid edit that superseded this snapshot.
      if (mounted && identical(_lastController, controller)) {
        _onControllerChanged();
      }
    }
  }

  void _persistViewerSession() {
    final controller = _lastController;
    if (_viewerSessionStore == null ||
        controller == null ||
        isNavigationBlocked ||
        (_looperController?.isPlaying ?? false)) {
      return;
    }
    // Capture before export can temporarily take over the controller. Only
    // the latest eligible snapshot is written, even if export starts first.
    _pendingViewerSession = _captureViewerSession(controller);
    _viewerSessionSaveTimer?.cancel();
    _viewerSessionSaveTimer = Timer(const Duration(milliseconds: 500),
        () => _flushViewerSession(captureLatest: false));
  }

  void _flushViewerSession({bool captureLatest = true}) {
    _viewerSessionSaveTimer?.cancel();
    _viewerSessionSaveTimer = null;
    final pending = _pendingViewerSession;
    _pendingViewerSession = null;
    final store = _viewerSessionStore;
    // A real playback stop saves its frozen frame instead.
    if (store == null || (_looperController?.isPlaying ?? false)) return;
    final controller = _lastController;
    final snapshot = captureLatest && controller != null && !isNavigationBlocked
        ? _captureViewerSession(controller)
        : pending;
    if (snapshot != null) unawaited(store.save(snapshot));
  }

  ViewerSessionSnapshot _captureViewerSession(FractalController controller) {
    return ViewerSessionSnapshot(
      moduleId: controller.module.id,
      params: controller.params,
      view: controller.view,
      transparentBackground: controller.transparentBackground,
      rotationLocked: controller.rotationLocked,
      glowEnabled: controller.glowEnabled,
      glowSigma: controller.glowSigma,
      glowIntensity: controller.glowIntensity,
      fluidModeEnabled: controller.fluidModeEnabled,
      fluidStrength: controller.fluidStrength,
      kaleidoscopeEnabled: controller.kaleidoscopeEnabled,
      kaleidoscopeSectors: controller.kaleidoscopeSectors,
      kaleidoscopeMirror: controller.kaleidoscopeMirror,
      kaleidoscopeRotation: controller.kaleidoscopeRotation,
      kaleidoscopeMirrorMode: controller.kaleidoscopeMirrorMode,
      controlsVisible: false,
      fullscreenUnobtrusive: _fullscreenUnobtrusive,
      viewerActive: true,
    );
  }

  @override
  void dispose() {
    _ambientSound?.stop(this);
    _invalidateImage();
    _panels.dispose();
    FocusManager.instance.removeEarlyKeyEventHandler(_onChromeKeyEvent);
    _chromeIdleTimer?.cancel();
    _chromeIdleTimer = null;
    _reminderTimer?.cancel();
    _renderConfirmTimer?.cancel();
    _renderConfirmGeneration++;
    _browserUrlSync?.dispose();
    _viewerSessionSaveTimer?.cancel();
    unawaited(
        _viewerSessionStore?.markViewerInactive() ?? Future<void>.value());
    WidgetsBinding.instance.removeObserver(this);
    _gpuHealthTimer?.cancel();
    _backendDebounceTimer?.cancel();
    _cancelFourierStartup();
    _fourierCaptureTimer?.cancel();
    _fourierController?.removeListener(_onFourierAnalysisChanged);
    _fourierController?.dispose();

    _fourierSpectrumImage?.dispose();
    _historyProvider?.cancelPendingRecord();
    _lastController?.removeListener(_onControllerChanged);
    _lastController?.prepareDeepZoomRestore = null;
    _lastController?.cancelNumberWallRequest();
    _sessionTracker?.end();

    _lastGpuSnapshot?.dispose();
    _fabController.dispose();
    _autoExploreFade.dispose();
    _discoveryChipTimer?.cancel();
    _clearResetHint();
    _clearEditHint();
    _debugRunner?.dispose();
    _autoExploreService?.dispose();
    // Detach before disposing: LooperController.stop() notifies, and a
    // notification during dispose would rebuild a defunct element.
    _looperController?.removeListener(_onLooperChanged);
    _looperController?.dispose();
    _clearLooperPreviewStart();
    _compareController?.dispose();
    _keyboardFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadTextOverlay() async {
    await _textOverlay.load();
    if (mounted) setState(() {});
  }

  ViewerOverlayFlow get _overlayFlow => ViewerOverlayFlow(
        context: context,
        pauseMotion: () => _looperController?.stop(),
      );

  void _openPlayPanel() {
    final looper = _looperController;
    final service = _autoExploreService;
    final canEdit = !_activeController(context).module.hidesEffectControls;
    if (looper == null ||
        service == null ||
        isNavigationBlocked ||
        (!canEdit && !service.isExploring)) return;
    _clearEditHint();
    looper.stop();
    // A keyboard/semantics command can precede the toolbar entrance animation.
    // Measure the final anchor, not a translated button outside the viewport.
    if (_fabController.isAnimating) _fabController.value = 1;
    _editingLoop = canEdit && looper.canLoop;
    final l10n = AppLocalizations.of(context)!;
    final trigger = _panels.trigger(ViewerTool.play);
    _panels.show(
      tool: ViewerTool.play,
      trigger: trigger,
      title: l10n.actionPlay,
      preferredSize:
          ViewerChromeLayout.playPanelSize(MediaQuery.textScalerOf(context)),
      onClose: (_) => _editingLoop = false,
      builder: (context, panel) {
        final labelStyle =
            TextStyle(color: Theme.of(context).colorScheme.onSurface);
        void select(bool loop) {
          if (panel.isCurrent) setState(() => _editingLoop = loop);
        }

        return Theme(
          data: overlayActionTheme(Theme.of(context)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (canEdit)
                    Wrap(
                        alignment: WrapAlignment.center,
                        spacing: AppSpacing.sm,
                        children: [
                          ChoiceChip(
                            key: const Key('viewerLoopSection'),
                            label: Text(l10n.videoLoop),
                            labelStyle: labelStyle,
                            selected: _editingLoop,
                            onSelected: (_) => select(true),
                          ),
                          ChoiceChip(
                            key: const Key('viewerAutoExploreButtonOptions'),
                            label: Text(l10n.tabExplore),
                            labelStyle: labelStyle,
                            selected: !_editingLoop,
                            onSelected: (_) => select(false),
                          ),
                        ]),
                  const SizedBox(height: AppSpacing.sm),
                  if (_editingLoop)
                    LooperSheet(
                      controller: looper,
                      isolateSlider: panel.isolateSlider,
                      isExporting: isNavigationBlocked,
                      measureSimilarity: (plan) =>
                          _measureLooperSimilarity(context, looper, plan),
                      onSuggestMiniCopy: service.supportsMiniCopy
                          ? () => _suggestLooperMiniCopy(looper, panel)
                          : null,
                      onExportGif: () async {
                        if (!panel.isCurrent) return;
                        await _exportLooperGif(this.context,
                            onAccepted: () =>
                                panel.close(ViewerPanelClose.action));
                        // The export lock disables Play. Restore focus only after
                        // the toolbar has rebuilt, including picker cancellation.
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (mounted &&
                              _panels.active == null &&
                              trigger.context?.mounted == true &&
                              trigger.canRequestFocus) {
                            trigger.requestFocus();
                          }
                        });
                      },
                    )
                  else
                    ChangeNotifierProvider<AutoExploreService>.value(
                      value: service,
                      child: AutoExploreSettingsSheet(
                        onPlay: looper.stop,
                        isolateSlider: panel.isolateSlider,
                      ),
                    ),
                ]),
          ),
        );
      },
    );
  }

  void _openControlsHud({Object? source}) {
    if (_panels.active?.tool == ViewerTool.controls || _exportFlowActive)
      return;
    _clearEditHint();
    _retireExportNotice();
    _looperController?.stop();
    // Context-menu entry has no persistent trigger. Use the header when
    // available, including when Edit is hidden from the toolbar.
    if (_showCoreViewerChrome) source ??= _controlsHeader;
    final controller = _activeController(context);
    _panels.show(
      tool: ViewerTool.controls,
      trigger: source == null ? null : _panels.trigger(source),
      header: source == _controlsHeader,
      title: AppLocalizations.of(context)!.controlsTitle,
      preferredSize: const Size(400, 460),
      ownSurface: true,
      builder: (_, panel) => ChangeNotifierProvider.value(
        value: controller,
        child: FractalControlsHud(
          panel: panel,
          onClose: panel.close,
          onResetView: () => _resetView(controller),
          onPresets: () {
            if (!panel.isCurrent) return;
            panel.close(ViewerPanelClose.action);
            _openPresets(context);
          },
        ),
      ),
    );
    HapticService.medium();
  }

  Future<void> _toggleTextOverlay() async {
    _retireExportNotice();
    setState(() => _textOverlay.toggle());
    await _textOverlay.save();
  }

  void _editTextOverlay() {
    _looperController?.stop();
    // The controller (including original activation) remains the sole export
    // source. Every non-Save close simply drops the preview.
    _textDraft = (text: _textOverlay.text, size: _textOverlay.size);
    _panels.show(
      tool: ViewerTool.textOverlay,
      trigger: _panels.trigger(ViewerTool.textOverlay),
      title: AppLocalizations.of(context)!.textOverlayTitle,
      preferredSize: const Size(400, 272),
      onClose: (_) => _textDraft = null,
      builder: (_, panel) => _TextOverlayEditor(
        initialText: _textDraft!.text,
        size: _textDraft!.size,
        onChanged: (text, size) {
          if (!panel.isCurrent) return;
          setState(() => _textDraft = (text: text, size: size));
        },
        onCancel: panel.close,
        onSave: () {
          if (!panel.isCurrent) return;
          final draft = _textDraft!;
          _textOverlay.applyEdit(draft.text, size: draft.size);
          panel.close();
          unawaited(_textOverlay.save());
        },
      ),
    );
  }

  @override
  String? get _activeQuoteText {
    final module = _activeController(context).module;
    if (!_textOverlay.enabled || module.hidesEffectControls) return null;
    return _textOverlay.activeQuoteText ??
        module.displayName(AppLocalizations.of(context)!);
  }

  Widget _quote(String text, QuoteSize size, double canvasWidth) {
    if (text.isEmpty) return const SizedBox.shrink();
    return IgnorePointer(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(
              _textDraft == null ? AppSpacing.xxl : AppSpacing.xs),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: math.max(1, canvasWidth - AppSpacing.xxl * 2),
              child: Text(
                text,
                key: const Key('viewerQuote'),
                // Artwork size follows the canvas, not the panel's UI scale.
                textScaler: TextScaler.noScaling,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: (canvasWidth / 12).clamp(28.0, 72.0) * size.scale,
                  fontWeight: FontWeight.w800,
                  height: 1.08,
                  foreground: Paint()
                    ..blendMode = BlendMode.difference
                    ..color = Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _closeEffectPanel() {
    final panel = _panels.active;
    if (panel == null) return;
    if (panel.tool == ViewerTool.kaleidoscope ||
        panel.tool == ViewerTool.saveShare ||
        panel.tool == ViewerTool.fourier) {
      panel.close(ViewerPanelClose.detached);
    }
  }

  void _cancelFourierStartup() {
    _pendingFourier = null;
    _fourierBackendLease.invalidate();
    if (_failedFourier != null) {
      _failedFourier = null;
      _exportNoticeMessenger.currentState?.removeCurrentSnackBar();
    }
  }

  Future<void> _toggleFourier() async {
    _retireExportNotice();
    if (_fourierEnabled) {
      _disableFourier();
      return;
    }
    if (_pendingFourier != null) {
      _cancelFourierStartup();
      return;
    }
    if (_failedFourier != null) _cancelFourierStartup();
    final owner = _panels.owner();
    final generation = _fourierBackendLease.begin();
    _pendingFourier = generation;
    bool active() =>
        mounted &&
        _pendingFourier == generation &&
        !_leavingViewer &&
        _appVisible &&
        !isNavigationBlocked &&
        _explorationRoute?.isCurrent != false &&
        widget.fourierAvailable &&
        _panels.owner() == owner &&
        !_activeController(context).module.hidesEffectControls;
    try {
      final backend = await _fourierBackendLease.acquire(
        generation: generation,
        factory: widget.fourierBackendFactory,
        isActive: active,
      );
      if (backend == null) return;
      if (!active()) {
        await backend.close();
        return;
      }
      final controller = FourierAnalysisController(backend: backend)
        ..addListener(_onFourierAnalysisChanged);
      _log.debug('fourier', 'Analysis worker ready');
      setState(() {
        _fourierCaptureSession++;
        _fourierController = controller;
        _fourierEnabled = true;
      });
      _startFourierCaptureTimer();
      _refreshFourierAfterPaint();
      AccessibilityService.announce(
        context,
        AppLocalizations.of(context)!.tooltipFourierOn,
      );
    } catch (error) {
      if (!active()) return;
      _log.debug('fourier', 'Analysis worker activation failed',
          data: {'error': '$error'});
      _disableFourier();
      // Use this viewer's messenger, not the app queue that survives a pop.
      final l10n = AppLocalizations.of(context)!;
      _failedFourier = generation;
      final notice = _exportNoticeMessenger.currentState!.showSnackBar(
        SnackBar(
          content: Text(l10n.fourierUnavailable),
          action: SnackBarAction(
            label: l10n.actionRetry,
            onPressed: () {
              if (mounted &&
                  _failedFourier == generation &&
                  _panels.owner() == owner &&
                  !isNavigationBlocked) {
                unawaited(_toggleFourier());
              }
            },
          ),
        ),
      );
      unawaited(
        notice.closed.then((_) {
          if (_failedFourier == generation) _failedFourier = null;
        }),
      );
    } finally {
      if (_pendingFourier == generation) _pendingFourier = null;
    }
  }

  void _disableFourier() {
    _cancelFourierStartup();
    _fourierCaptureTimer?.cancel();
    _fourierCaptureTimer = null;
    final controller = _fourierController;
    controller?.removeListener(_onFourierAnalysisChanged);
    controller?.dispose();
    _fourierController = null;
    _clearFourierFrame();
    if (mounted) setState(() => _fourierEnabled = false);
  }

  void _clearFourierFrame() {
    _fourierCaptureSession++;
    _fourierCaptureInFlight = false;
    _displayedFourierGeneration = -1;
    final image = _fourierSpectrumImage;
    _fourierSpectrumImage = null;
    image?.dispose();
  }

  void _refreshFourierAfterPaint([ViewerPanel? panel]) {
    final session = _fourierCaptureSession;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          session == _fourierCaptureSession &&
          panel?.isCurrent != false) {
        unawaited(_captureFourierFrame(refresh: true));
      }
    });
  }

  void _startFourierCaptureTimer() {
    _fourierCaptureTimer?.cancel();
    if (!_appVisible || !_fourierEnabled || _fourierController == null) return;
    _fourierCaptureTimer = Timer.periodic(
      const Duration(milliseconds: 450),
      (_) => unawaited(_captureFourierFrame()),
    );
  }

  Future<ui.Image?> _captureBoundaryAfterPaint(
    GlobalKey boundaryKey,
    double pixelRatio,
    int captureSession,
  ) {
    return captureFourierBoundaryAfterPaint(
      boundaryKey: boundaryKey,
      pixelRatio: pixelRatio,
      isCurrentCapture: () =>
          captureSession == _fourierCaptureSession &&
          mounted &&
          _fourierEnabled &&
          _appVisible,
    );
  }

  Future<void> _captureFourierFrame({
    bool throttled = false,
    bool refresh = false,
  }) async {
    // Explicit refreshes can use the controller's latest-wins pending slot;
    // routine ticks should not keep superseding an expensive analysis.
    final captureSession = _fourierCaptureSession;
    final controller = _fourierController;
    if (!_fourierEnabled ||
        !_appVisible ||
        controller == null ||
        (controller.processing && !refresh) ||
        _fourierCaptureInFlight) {
      return;
    }
    final now = DateTime.now();
    if (throttled &&
        _lastFourierCaptureAt != null &&
        now.difference(_lastFourierCaptureAt!) <
            const Duration(milliseconds: 250)) {
      return;
    }
    _fourierCaptureInFlight = true;
    _lastFourierCaptureAt = now;
    bool isCurrentCapture() =>
        captureSession == _fourierCaptureSession &&
        mounted &&
        _fourierEnabled &&
        _appVisible;
    try {
      if (!isCurrentCapture()) return;
      ui.Image? image;
      if (_backendDecision.backend == RendererBackend.gpu) {
        final snapshot = _fourierRenderSnapshotSink.snapshot;
        if (snapshot == null) {
          if (!isCurrentCapture()) return;
          return;
        }
        final targetDimension = _fourierResolution.pixels ?? 128;
        final screen = MediaQuery.sizeOf(context);
        final landscape = screen.width > screen.height;
        final paneWidth =
            _fourierDisplayMode == FourierDisplayMode.split && landscape
                ? screen.width / 2
                : screen.width;
        final paneHeight =
            _fourierDisplayMode == FourierDisplayMode.split && !landscape
                ? screen.height / 2
                : screen.height;
        final width = paneWidth >= paneHeight
            ? targetDimension
            : math.max(8, (targetDimension * paneWidth / paneHeight).round());
        final height = paneHeight > paneWidth
            ? targetDimension
            : math.max(8, (targetDimension * paneHeight / paneWidth).round());
        image = await _fourierOffscreenRenderer.render(
          snapshot: snapshot,
          width: width,
          height: height,
        );
      } else {
        final pixelRatio = switch (_fourierResolution) {
          FourierResolution.pixels256 => 0.5,
          _ => 0.25,
        };
        image = await _captureBoundaryAfterPaint(
          _activeBoundaryKey(),
          pixelRatio,
          captureSession,
        );
      }
      if (image == null) {
        if (!isCurrentCapture()) return;
        return;
      }
      try {
        if (!isCurrentCapture()) return;
        final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
        if (!isCurrentCapture()) return;
        if (data == null) {
          return;
        }
        final generation = ++_fourierGeneration;
        _log.debug('fourier', 'Submitting viewport spectrum', data: {
          'generation': generation,
          'width': image.width,
          'height': image.height,
        });
        controller.submit(
          FourierWorkerRequest(
            generation: generation,
            rgba: Uint8List.fromList(
              data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
            ),
            width: image.width,
            height: image.height,
            maxDimension: _fourierResolution.pixels ?? 128,
            removeDc: _fourierRemoveDc,
            applyHann: _fourierApplyHann,
          ),
        );
      } finally {
        image.dispose();
      }
    } catch (error) {
      if (isCurrentCapture()) {
        _log.debug('fourier', 'Viewport capture failed',
            data: {'error': '$error'});
      }
    } finally {
      if (captureSession == _fourierCaptureSession) {
        _fourierCaptureInFlight = false;
      }
    }
  }

  void _onFourierAnalysisChanged() {
    final analysisController = _fourierController;
    final result = analysisController?.result;
    final attempt = analysisController?.latestAttempt;
    if (attempt != null &&
        attempt.generation > _loggedFourierAttemptGeneration) {
      _loggedFourierAttemptGeneration = attempt.generation;
      _log.debug('fourier', 'Analysis attempt complete', data: {
        'generation': attempt.generation,
        'blank': attempt.blank,
        'elapsedMicroseconds': attempt.elapsedMicroseconds,
        'captureMean': attempt.features.captureMean,
        'captureVariance': attempt.features.captureVariance,
        'alphaCoverage': attempt.features.alphaCoverage,
      });
    }
    if (analysisController?.error case final error?) {
      _log.debug('fourier', 'Analysis failed', data: {'error': '$error'});
    }
    if (!mounted ||
        result == null ||
        result.generation <= _displayedFourierGeneration) {
      if (mounted) setState(() {});
      return;
    }
    _displayedFourierGeneration = result.generation;
    _log.debug('fourier', 'Analysis complete', data: {
      'generation': result.generation,
      'blank': result.blank,
      'elapsedMicroseconds': result.elapsedMicroseconds,
      'width': result.width,
      'height': result.height,
    });
    ui.decodeImageFromPixels(
      result.spectrumRgba,
      result.width,
      result.height,
      ui.PixelFormat.rgba8888,
      (image) {
        if (!mounted ||
            !_fourierEnabled ||
            result.generation != _displayedFourierGeneration) {
          image.dispose();
          return;
        }
        final previous = _fourierSpectrumImage;
        setState(() => _fourierSpectrumImage = image);
        previous?.dispose();
      },
    );
  }

  void _openFourierSettings() {
    _looperController?.stop();
    _panels.show(
      tool: ViewerTool.fourier,
      trigger: _panels.trigger(ViewerTool.fourier),
      title: AppLocalizations.of(context)!.fourierSettingsTitle,
      preferredSize: const Size(400, 440),
      builder: (context, panel) {
        void update(VoidCallback change) {
          if (!panel.isCurrent) return;
          setState(change);
          if (_fourierEnabled) _refreshFourierAfterPaint(panel);
        }

        return FourierSettingsSheet(
          inline: true,
          enabled: _fourierEnabled,
          available: widget.fourierAvailable,
          displayMode: _fourierDisplayMode,
          resolution: _fourierResolution,
          applyHann: _fourierApplyHann,
          removeDc: _fourierRemoveDc,
          onDisplayModeChanged: (value) =>
              update(() => _fourierDisplayMode = value),
          onResolutionChanged: (value) =>
              update(() => _fourierResolution = value),
          onApplyHannChanged: (value) =>
              update(() => _fourierApplyHann = value),
          onRemoveDcChanged: (value) => update(() => _fourierRemoveDc = value),
          onOpenUncertaintyLab: () {
            if (!panel.isCurrent) return;
            panel.close();
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const FractalUncertaintyLabScreen(),
              ),
            );
          },
        );
      },
    );
  }

  void _toggleFullscreenUnobtrusive() {
    _retireExportNotice();
    _panels.active?.close(ViewerPanelClose.action);
    _clearEditHint();
    _revealChrome();
    final settings = context.read<RendererSettingsService?>();
    setState(() {
      _fullscreenUnobtrusive = !_fullscreenUnobtrusive;
      _showFullscreenHint =
          _fullscreenUnobtrusive && settings?.fullscreenHintSeen == false;
    });
    if (_showFullscreenHint) unawaited(settings!.markFullscreenHintSeen());
    final l10n = AppLocalizations.of(context)!;
    AccessibilityService.announce(
      context,
      _fullscreenUnobtrusive
          ? l10n.announceEnteredFullscreen
          : l10n.announceExitedFullscreen,
    );
    HapticService.light();
    _persistViewerSession();
  }

  void _handleViewerBack(bool didPop) {
    if (didPop) {
      _leavingViewer = true;
      _panels.dispose();
      _historyProvider?.cancelEdit();
      _retireExportNotice();
      _ambientSound?.stop(this);
      _browserUrlSync?.dispose();
      return;
    }
    if (_exporting) {
      _exportService.cancelActiveExport();
      return;
    }
    if (_panels.active case final panel?) {
      if (!_composing) panel.close(ViewerPanelClose.back);
      return;
    }
    if (_fullscreenUnobtrusive && !widget.captureMode) {
      _toggleFullscreenUnobtrusive();
    }
  }

  Future<Uint8List?> _exportQuaternion(
      BuildContext context, Future<Uint8List?> Function() capture) async {
    if (isNavigationBlocked || _quaternionExportInProgress) return null;
    final l10n = AppLocalizations.of(context)!;
    _quaternionExportInProgress = true;
    _silenceAmbientForExport();
    Uint8List? bytes;
    try {
      bytes = await capture();
      if (!mounted || _leavingViewer) return null;
      if (bytes == null) throw const FormatException('No PNG data');
      final decoded = img.decodePng(bytes);
      if (decoded == null) throw const FormatException('Invalid PNG data');
      final filename = _exportService.generateFilename(
        format: ExportFormat.png,
        fractalType: 'prime_norm_quaternion_slice',
      );
      final result = await _exportService.saveExportBytes(
        bytes,
        filename: filename,
        format: ExportFormat.png,
        width: decoded.width,
        height: decoded.height,
      );
      await _exportService.saveExportResult(result);
      if (!mounted || _leavingViewer) return null;
      ScaffoldMessenger.of(context).showSnackBar(appFeedbackSnackBar(
        message: result.galleryCopyFailed
            ? l10n.exportSavedAppFolderOnly
            : l10n.exportSaved,
        success: true,
      ));
    } catch (error) {
      if (!mounted || _leavingViewer) return null;
      ScaffoldMessenger.of(context).showSnackBar(appFeedbackSnackBar(
        message: l10n.exportFailed(_exportReason(error, l10n)),
        success: false,
      ));
    } finally {
      _quaternionExportInProgress = false;
      if (mounted && !_leavingViewer) setState(() {});
    }
    return bytes;
  }

  @override
  FractalController _activeController(BuildContext context) {
    if (_compareMode && _activePane == 1 && _compareController != null) {
      return _compareController!;
    }
    return context.read<FractalController>();
  }

  @override
  GlobalKey _activeBoundaryKey() {
    if (_compareMode && _activePane == 1) return _fractalKeyB;
    return _fractalKeyA;
  }

  Future<AutoExploreFrameSample?> _sampleAutoExploreFrame() async {
    if (!mounted || !_appVisible || isNavigationBlocked) return null;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !_appVisible || isNavigationBlocked) return null;

    final boundary = _activeBoundaryKey().currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary ||
        !boundary.hasSize ||
        boundary.size.isEmpty) {
      return null;
    }

    final size = boundary.size;
    final pixelRatio = math.min(1.0, 32 / size.longestSide);
    // OffsetLayer rounds up. Only score fully covered cells so transparent
    // padding along a fractional edge cannot make a flat frame look detailed.
    final width = (size.width * pixelRatio).floor();
    final height = (size.height * pixelRatio).floor();
    if (width == 0 || height == 0) return null;

    final image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      if (!mounted || !_appVisible || isNavigationBlocked) return null;
      final rgba = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (rgba == null || !mounted || !_appVisible || isNavigationBlocked) {
        return null;
      }
      return AutoExploreFrameSample(
        width: width,
        height: height,
        brightness: List.generate(width * height, (i) {
          final offset = ((i ~/ width) * image.width + i % width) * 4;
          return (0.2126 * rgba.getUint8(offset) +
                  0.7152 * rgba.getUint8(offset + 1) +
                  0.0722 * rgba.getUint8(offset + 2)) /
              255;
        }),
      );
    } finally {
      image.dispose();
    }
  }

  // The capture boundary may not exist yet while a shader is loading.
  Size? get _resetViewport =>
      _activeBoundaryKey().currentContext?.size ??
      _fractalViewportKey.currentContext?.size;

  void _resetView(FractalController controller) {
    _clearResetHint();
    controller.resetView(viewport: _resetViewport);
  }

  void _toggleKaleidoscope(BuildContext context) {
    final controller = _activeController(context);
    controller.setKaleidoscopeEnabled(!controller.kaleidoscopeEnabled);
  }

  @override
  Uri _shareUriFor(FractalController controller) {
    return buildViewerShareUri(
      moduleId: controller.module.id,
      params: controller.params,
      view: controller.view,
      controller: controller,
    ).uri;
  }

  bool get _reportOnWeb => kIsWeb || widget.reportWebPlatform;

  Future<void> _reportFractal(BuildContext context) async {
    if (isNavigationBlocked ||
        _chromeHidden ||
        !(ModalRoute.of(context)?.isCurrent ?? true)) return;
    const tags = ViewerEffectsController.reportTags;
    final controller = _activeController(context);
    final l10n = AppLocalizations.of(context)!;
    final groups = [
      (l10n.reportGroupRendering, tags.rendering),
      (l10n.reportGroupNavigation, tags.navigation),
      (l10n.reportGroupControls, tags.controls),
      (l10n.reportGroupCatalog, tags.catalog),
    ];
    final selected = <String>{};
    var notes = '';
    final copyReport =
        _reportOnWeb || defaultTargetPlatform == TargetPlatform.android;
    final publish = copyReport ? null : _viewerEffects.reportPublisher;
    var copying = false;
    var copyFailed = false;
    // Freeze reproduction details before animations can advance the view.
    final snapshot = copyReport
        ? {
            ...jsonDecode(_viewerEffects.buildFractalReportJson(
              controller: controller,
              moduleName: controller.module.displayName(l10n),
              tags: const [],
              shareUrl: _shareUriFor(controller).toString(),
            )) as Map<String, dynamic>,
            'platform': _reportOnWeb ? 'web' : defaultTargetPlatform.name,
            'rendererStatus':
                _backendDecision.toLogLine(moduleId: controller.module.id),
          }
        : null;
    String reportText() => '${l10n.reportDialogAiInstructions}\n\n'
        '```json\n${const JsonEncoder.withIndent('  ').convert({
              ...snapshot!,
              'tags': selected.toList()..sort(),
              'notes': notes.trim(),
            })}\n```';

    Future<void> copy(BuildContext sheet, StateSetter update) async {
      if (copying || selected.isEmpty || !sheet.mounted) return;
      final route = ModalRoute.of(sheet);
      if (route?.isCurrent != true) return;
      update(() {
        copying = true;
        copyFailed = false;
      });
      try {
        await Clipboard.setData(ClipboardData(text: reportText()));
      } catch (_) {
        if (!sheet.mounted || route?.isCurrent != true) return;
        update(() {
          copying = false;
          copyFailed = true;
        });
        return;
      }
      if (sheet.mounted && route?.isCurrent == true) {
        Navigator.of(sheet).pop(true);
      }
    }

    final saved = await _overlayFlow.present<bool>(
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => AppSheetScaffold(
          maxHeightFactor: 0.66,
          icon: Icons.report_problem_rounded,
          iconGradient: const LinearGradient(
            colors: [AppColors.warning, Color(0xFFFF7A45)],
          ),
          title: l10n.reportDialogTitle,
          subtitle: controller.module.displayName(l10n),
          onClose: () => Navigator.of(sheetContext).pop(false),
          bodyPadding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.lg,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.reportDialogNotes,
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                readOnly: copying,
                initialValue: notes,
                onChanged: (value) => setSheetState(() => notes = value),
                minLines: 3,
                maxLines: 4,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: l10n.reportDialogNotesHint,
                  hintStyle: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textMuted,
                  ),
                  filled: true,
                  fillColor: AppColors.surfaceVariant.withValues(alpha: 0.72),
                  contentPadding: const EdgeInsets.all(AppSpacing.md),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide(
                      color: AppColors.border.withValues(alpha: 0.7),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(
                      color: AppColors.primaryLight,
                      width: 1.4,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.reportDialogSymptoms,
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                copyReport
                    ? l10n.reportDialogCopyHint
                    : publish != null
                        ? l10n.reportDialogPublishHint
                        : l10n.reportDialogSymptomsHint,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
              for (final (heading, symptoms) in groups) ...[
                const SizedBox(height: AppSpacing.md),
                Semantics(
                  header: true,
                  child: Text(heading, style: AppTypography.labelMedium),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final tag in symptoms)
                      _ReportTagChip(
                        label: _reportTagLabel(l10n, tag),
                        selected: selected.contains(tag),
                        onTap: () {
                          if (copying) return;
                          FocusScope.of(context).unfocus();
                          setSheetState(() {
                            if (!selected.remove(tag)) selected.add(tag);
                          });
                        },
                      ),
                  ],
                ),
              ],
              if (copyReport) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(l10n.reportDialogPreview, style: AppTypography.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                SelectableText(
                  reportText(),
                  key: const Key('fractalReportPreview'),
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ],
          ),
          actions: AppSheetActions(
            extra: copyFailed
                ? Semantics(
                    liveRegion: true,
                    child: Text(l10n.fractalReportFailed(l10n.failureRetry)),
                  )
                : null,
            actions: [
              AppActionButton(
                emphasis: AppActionEmphasis.secondary,
                label: l10n.buttonCancel,
                onPressed: () => Navigator.of(sheetContext).pop(false),
              ),
              AppActionButton(
                label: copyReport
                    ? l10n.actionCopy
                    : publish != null
                        ? l10n.reportDialogPublish
                        : l10n.reportDialogSave,
                onPressed: selected.isEmpty || copying
                    ? null
                    : copyReport
                        ? () => copy(context, setSheetState)
                        : () => Navigator.of(sheetContext).pop(true),
              ),
            ],
          ),
        ),
      ),
    );

    if (saved != true || !mounted) return;
    if (copyReport) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.reportDialogCopiedText)),
      );
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    try {
      final moduleName = controller.module.displayName(l10n);
      final file = await _viewerEffects.saveFractalReport(
        controller: controller,
        moduleName: moduleName,
        tags: selected.toList(),
        shareUrl: _shareUriFor(controller).toString(),
        notes: notes,
      );
      if (publish == null) {
        if (!mounted) return;
        messenger.showSnackBar(SnackBar(
          content:
              Text(l10n.fractalReportSaved(isolateLtr(context, file.path))),
        ));
        return;
      }

      publishReportInBackground(
        messenger: messenger,
        l10n: l10n,
        moduleName: moduleName,
        file: file,
        publish: publish,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        appFeedbackSnackBar(
          message: l10n.fractalReportFailed(_exportReason(error, l10n)),
          success: false,
        ),
      );
    }
  }

  void _cycleColorScheme(BuildContext context) {
    final controller = _activeController(context);
    final current = controller.params['colorScheme'];
    var max = 63;
    for (final param in controller.module.parameters) {
      if (param.id == 'colorScheme') {
        max = param.max.round();
        break;
      }
    }
    final value = current is num ? current.round() : 0;
    controller.updateParam('colorScheme', value >= max ? 0 : value + 1);
  }

  List<FractalParamOption> _paletteOptions(
      String moduleId, FractalParameter param) {
    if (moduleId != 'mandelbox') return param.options;
    // Mandelbox declares a label only for Sculptural; its legacy selectors
    // are still valid integer choices, not entries in the global palette list.
    final labels = {for (final option in param.options) option.value: option};
    return [
      for (var value = param.min.ceil(); value <= param.max.floor(); value++)
        labels[value] ??
            FractalParamOption(
              value: value,
              label: (l10n) => l10n.viewerColorSchemeNumber(value),
            ),
    ];
  }

  /// Picks a different palette instead of advancing one step.
  void _randomizePalette(BuildContext context) {
    final controller = _activeController(context);
    FractalParameter? colorParam;
    for (final param in controller.module.parameters) {
      if (param.id == 'colorScheme') {
        colorParam = param;
        break;
      }
    }
    if (colorParam == null) {
      _cycleColorScheme(context);
      return;
    }
    final options = _paletteOptions(controller.module.id, colorParam);
    final usesCalmList = colorParam.min == 0 &&
        colorParam.max == CommonFractalParams.paletteCount - 1 &&
        options.length == CommonFractalParams.paletteCount &&
        calmQuickPaletteShaderAssets.contains(controller.module.shaderAsset) &&
        // At deep zoom the perturbation shader samples a palette texture.
        !_currentRendererPlan(controller).precision.usesPerturbationGpu;
    final values = usesCalmList
        ? calmQuickPaletteIndices
        : options.isNotEmpty
            ? [for (final option in options) option.value]
            : [
                for (var value = colorParam.min.ceil();
                    value <= colorParam.max.floor();
                    value++)
                  value,
              ];
    final current = controller.params['colorScheme'];
    final candidates = values.where((value) => value != current).toList();
    if (candidates.isEmpty) {
      _cycleColorScheme(context);
      return;
    }
    final random = widget.quickPaletteRandom ?? math.Random();
    controller.updateParam(
      'colorScheme',
      candidates[random.nextInt(candidates.length)],
    );
    HapticService.light();
  }

  void _openHistoryPanel() {
    final history = _historyProvider;
    if (history == null || isNavigationBlocked || _leavingViewer) return;
    _looperController?.stop();
    _autoExploreService?.stop();
    final controller = _activeController(context);
    // Commit the active pane, including motion still inside the debounce,
    // so Undo after a favorite returns to the view under this panel.
    history.recordLocation(
      moduleId: controller.module.id,
      view: controller.view,
      params: controller.params,
      immediate: true,
    );
    _panels.show(
      tool: _catalogHeader,
      trigger: _panels.trigger(_catalogHeader),
      header: true,
      title: AppLocalizations.of(context)!.historyTitle,
      preferredSize: const Size(460, 480),
      boundedBuilder: (_, panel, header) => ChangeNotifierProvider.value(
        value: controller,
        child: HistorySheet.panel(
          scrollingHeader: header,
          shouldCommit: () =>
              mounted &&
              !_leavingViewer &&
              !isNavigationBlocked &&
              panel.isCurrent,
          onSelected: panel.close,
        ),
      ),
    );
  }

  Future<void> _replayViewerHistory(BuildContext context,
      {required bool forward}) async {
    final history = context.read<HistoryProvider?>();
    if (history == null ||
        !(forward
            ? history.canGoForward
            : history.canReplayBack(_activeController(context)))) {
      return;
    }
    // Check before stopping playback so replay during auto-explore (or looper
    // playback) does not start a hint.
    final canSample = _canSampleResetHint;
    _looperController?.stop();
    // Redo discards uncommitted motion. Saving that frame as a new history
    // entry would truncate the forward branch before it can be replayed.
    _stoppingAutoExploreForRedo = forward;
    try {
      _autoExploreService?.stop();
    } finally {
      _stoppingAutoExploreForRedo = false;
    }
    final controller = _activeController(context);
    final moduleId = controller.module.id;
    final view = controller.view;
    bool ownsController() =>
        mounted &&
        !_leavingViewer &&
        identical(_historyProvider, history) &&
        (ModalRoute.of(this.context)?.isCurrent ?? true) &&
        identical(_activeController(this.context), controller);
    final replay = forward
        ? history.replayForward(controller, shouldCommit: ownsController)
        : history.replayBack(controller, shouldCommit: ownsController);
    HapticService.light();
    if (await replay &&
        canSample &&
        ownsController() &&
        _canSampleResetHint &&
        controller.module.id == moduleId &&
        !_sameView(controller.view, view)) {
      // Only sample the replayed frame, not a subsequent palette or parameter
      // edit that leaves the camera alone.
      _scheduleResetHint(controller, params: controller.params);
    }
  }

  void _openRandomCategories(BuildContext context) {
    _looperController?.stop();
    final l10n = AppLocalizations.of(context)!;
    final categories = viewerRandomCategories(context.read<ModuleRegistry>());
    if (categories.isEmpty) return;
    var selected = _randomCategoryFilter == null
        ? categories.toSet()
        : categories.where(_randomCategoryFilter!.contains).toSet();
    if (selected.isEmpty) selected = categories.toSet();
    _panels.show(
      tool: ViewerTool.randomFractal,
      trigger: _panels.trigger(ViewerTool.randomFractal),
      title: l10n.randomCategoriesTitle,
      preferredSize: const Size.fromWidth(320),
      builder: (context, panel) => StatefulBuilder(
        builder: (context, rebuild) {
          void update(VoidCallback change) {
            if (panel.isCurrent) rebuild(change);
          }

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
                child: Text(l10n.randomCategoriesSubtitle),
              ),
              for (final category in categories)
                CheckboxListTile(
                  key: ValueKey('randomCategory:$category'),
                  value: selected.contains(category),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(catalogCategory(l10n, category)),
                  onChanged: selected.length == 1 && selected.contains(category)
                      ? null
                      : (value) => update(() {
                          if (value ?? false) {
                            selected.add(category);
                          } else {
                            selected.remove(category);
                          }
                          _randomCategoryFilter =
                              selected.length == categories.length
                              ? null
                              : Set.of(selected);
                        }),
                ),
              if (selected.length == 1)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Text(
                    l10n.randomCategoriesRequired,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              if (selected.length < categories.length)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    key: const ValueKey('randomCategoriesAll'),
                    onPressed: () => update(() {
                      selected = categories.toSet();
                      _randomCategoryFilter = null;
                    }),
                    child: Text(l10n.randomCategoriesAll),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _openPalettePicker() {
    if (!mounted || _leavingViewer || isNavigationBlocked) return;
    _looperController?.stop();
    final controller = _activeController(context);
    final parameters = controller.module.parameters;
    final color = parameters.where((p) => p.id == 'colorScheme').firstOrNull;
    final options = color == null
        ? const <FractalParamOption>[]
        : _paletteOptions(controller.module.id, color);
    final shift = parameters
        .where((p) =>
            p.id == 'paletteShift' &&
            p.type == FractalParamType.float &&
            p.max > p.min &&
            controller.params[p.id] is num)
        .firstOrNull;
    _panels.show(
      tool: ViewerTool.palette,
      title: AppLocalizations.of(context)!.paramColorScheme,
      trigger: _panels.trigger(ViewerTool.palette),
      preferredSize: const Size.fromWidth(320),
      builder: (context, panel) => _PaletteStrip(
        controller: controller,
        shaderAsset: _currentRendererPlan(controller).precision.usesPerturbationGpu
            ? EscapeTimePerturbModule.shaderPath
            : controller.module.shaderAsset,
        options: options,
        shift: shift,
        panel: panel,
        onNext: () => _cycleColorScheme(context),
      ),
    );
  }

  KeyEventResult _onKeyEvent(BuildContext context, KeyEvent event) =>
      _viewerOnKeyEvent(this, context, event);

  void _ensureCompareController(BuildContext context) =>
      _viewerEnsureCompareController(this, context);

  Future<void>? _jumpToRandomFractal(BuildContext context,
          {bool Function()? canContinue}) =>
      _viewerJumpToRandomFractal(this, context,
          allowedCategories: _randomCategoryFilter, canContinue: canContinue);

  void _onRandomFractalFab(BuildContext context) =>
      _viewerOnRandomFractalFab(this, context);

  /// Records the current location in history.
  HistoryEntry? _recordHistory(BuildContext context,
          {bool immediate = false, HistoryEntry? replace}) =>
      _viewerRecordHistory(context, immediate: immediate, replace: replace);

  Widget _buildTopFab({
    required IconData icon,
    required String tooltip,
    required VoidCallback? onPressed,
  }) =>
      _viewerBuildTopFab(
        icon: icon,
        tooltip: tooltip,
        onPressed: onPressed,
      );

  Widget _buildViewerNote(
    String message,
    String action,
    VoidCallback? onPressed,
  ) {
    final media = MediaQuery.of(context);
    return SafeArea(
      top: false,
      minimum: EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
        math.max(AppSpacing.sm, media.systemGestureInsets.bottom),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 440,
            // Keep the note from taking over short views at large text scales.
            maxHeight: math.max(48.0, media.size.height / 3),
          ),
          child: Material(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: LayoutBuilder(
                builder: (context, constraints) => Flex(
                  direction: constraints.maxWidth < media.textScaler.scale(170)
                      ? Axis.vertical
                      : Axis.horizontal,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Semantics(
                        container: true,
                        liveRegion: true,
                        label: message,
                        child: SingleChildScrollView(
                          child: ExcludeSemantics(child: Text(message)),
                        ),
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        minimumSize: const Size(48, 48),
                      ),
                      onPressed: onPressed,
                      child: Text(action),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _browserUrlSync?.schedule();
    final controller = context.watch<FractalController>();
    final l10n = AppLocalizations.of(context)!;
    _syncAmbientSound(controller);

    final useCpuFallback = _backendDecision.backend == RendererBackend.cpu &&
        !_backendDecision.isPlannedCpu;
    final decision = _backendDecision.toLogLine(moduleId: controller.module.id);
    if (_lastBackendDecisionLogged != decision) {
      _lastBackendDecisionLogged = decision;
      _log.debug('renderer', 'Backend decision', data: {'decision': decision});
    }

    if (_compareMode) {
      _ensureCompareController(context);
    }

    final looper = _looperController;
    final reminderMinutes = _shownReminderMinutes;
    final viewport = MediaQuery.of(context);
    final systemPadding = viewport.padding;
    final sideRail = isShortLandscape(viewport.size);
    final activeController = _activeController(context);
    final panel = _panels.active;
    if (_pendingFourier != null &&
        (isNavigationBlocked ||
            panel != null ||
            _gaussianWalk ||
            !widget.fourierAvailable)) {
      _cancelFourierStartup();
    }
    final hasFeedbackCanvas = activeController.module.id == feedbackLoopId;
    final showZoomButtons = !hasFeedbackCanvas &&
        (context.watch<AccessibilityService?>()?.zoomButtonsEnabled ?? false);
    final metrics = ControlsHudMetrics.of(context);
    final toolbarExtent = metrics.touchTarget + ViewerChromeLayout.toolbarMargin;
    final hasTools = _autoExploreService != null;
    final showTools = _showCoreViewerChrome && hasTools && !_gaussianWalk;
    final zoomHeight = showZoomButtons ? metrics.touchTarget + 8 : 0.0;
    final compactRowHeight = toolbarExtent + zoomHeight;
    final autoExplore = _autoExploreService;
    // A canvas gesture only yields camera control; the run is still active.
    final explorePill = !widget.captureMode &&
            autoExplore != null &&
            autoExplore.isExploring &&
            !autoExplore.isPaused
        ? _ViewerAutoExplorePill(
            service: autoExplore, touchTarget: metrics.touchTarget)
        : null;
    final statusStyle = Theme.of(context).textTheme.bodyMedium;
    final explorePillHeight = explorePill == null
        ? 0.0
        : math.max(
            metrics.touchTarget,
            (viewport.textScaler.scale(statusStyle?.fontSize ?? 14) *
                    (statusStyle?.height ?? 1.4))
                .ceilToDouble(),
          );
    final saveOffered = !isNavigationBlocked && _discoveryChipTimer != null;
    // Status sits above the row in portrait and lifts the zoom buttons on a rail.
    final noticeStatusHeight =
        explorePillHeight + (saveOffered ? metrics.touchTarget : 0);
    final noticeTheme = SnackBarTheme.of(context);

    // The outer scaffold handles application feedback. Its bottom navigation
    // already clears the reminder. The export scaffold needs that inset too.
    SnackBarThemeData notices(double bottomInset) {
      final tools = showTools
          ? (sideRail ? zoomHeight : compactRowHeight) +
              ViewerOverlaySlots.statusExtent(noticeStatusHeight)
          : _fullscreenUnobtrusive && !widget.captureMode
              ? metrics.touchTarget + AppSpacing.xl
              : 0.0;
      final clearance = EdgeInsetsDirectional.only(
        start: showTools && sideRail ? toolbarExtent : 0,
        bottom: tools + bottomInset - viewport.viewPadding.bottom,
      ).resolve(Directionality.of(context));
      // Floating SnackBars already use SafeArea on the horizontal axis.
      double extra(double padding, double viewPadding, double gesture) =>
          math.max(0.0, math.max(viewPadding, gesture) - padding);
      final insets = EdgeInsets.only(
        left: extra(systemPadding.left, viewport.viewPadding.left,
            viewport.systemGestureInsets.left),
        right: extra(systemPadding.right, viewport.viewPadding.right,
            viewport.systemGestureInsets.right),
      );
      return noticeTheme.copyWith(
        behavior: SnackBarBehavior.floating,
        insetPadding: (noticeTheme.insetPadding ??
                const EdgeInsets.fromLTRB(15, 5, 15, 10)) +
            clearance +
            insets,
      );
    }

    // Export confirmations disappear on pop, independently of the app queue.
    Widget withExportNotices(Widget body, {double? bottomInset}) =>
        ScaffoldMessenger(
          key: _exportNoticeMessenger,
          child: SnackBarTheme(
            data: notices(bottomInset ?? metrics.bottomInset),
            child: Scaffold(
              primary: false,
              resizeToAvoidBottomInset: false,
              backgroundColor: Colors.transparent,
              body: body,
            ),
          ),
        );

    final handlesBack = _exportFlowActive ||
        panel != null ||
        (_fullscreenUnobtrusive && !widget.captureMode);
    _syncChromeIdle();
    final chromeOpacity = _chromeHidden ? 0.0 : 1.0;
    final reducedMotion =
        context.watch<AccessibilityService?>()?.reducedMotionEnabled == true ||
            MediaQuery.disableAnimationsOf(context);
    Widget chrome(Widget child) {
      const key = Key('viewerAmbientChrome');
      return IgnorePointer(
        ignoring: _chromeHidden,
        child: reducedMotion
            ? Opacity(key: key, opacity: chromeOpacity, child: child)
            : AnimatedOpacity(
                key: key,
                opacity: chromeOpacity,
                duration: const Duration(milliseconds: 150),
                child: child,
              ),
      );
    }

    final viewer = PopScope(
      canPop: !handlesBack,
      onPopInvokedWithResult: (didPop, result) => _handleViewerBack(didPop),
      child: Focus(
        autofocus: true,
        focusNode: _keyboardFocusNode,
        onKeyEvent: (node, event) {
          if (handlesBack &&
              event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.escape &&
              !_composing) {
            if (_exporting) {
              _exportService.cancelActiveExport();
            } else if (panel != null) {
              panel.close(ViewerPanelClose.escape);
            } else if (!isNavigationBlocked) {
              _toggleFullscreenUnobtrusive();
            }
            return KeyEventResult.handled;
          }
          if (panel != null) return KeyEventResult.ignored;
          return _gaussianWalk || controller.module.id == feedbackLoopId
              ? KeyEventResult.ignored
              : _onKeyEvent(context, event);
        },
        child: Scaffold(
          key: const Key('fractalViewerRoot'),
          extendBody: true,
          bottomNavigationBar: _fullscreenUnobtrusive
              ? null
              : _tourFinished
                  ? _buildViewerNote(
                      l10n.autoExploreTourFinished,
                      l10n.autoExploreContinueTour,
                      isNavigationBlocked
                          ? null
                          : () {
                              _looperController?.stop();
                              _autoExploreService!.start();
                            },
                    )
                  : reminderMinutes == null
                      ? null
                      : _buildViewerNote(
                          l10n.viewerExplorationReminder(reminderMinutes),
                          l10n.actionDismiss,
                          () => setState(() => _shownReminderMinutes = null),
                        ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              if (_gaussianWalk &&
                  controller.module.id == 'gaussian_prime_lattice') {
                return withExportNotices(Stack(children: [
                  Positioned.fill(
                    child: AbsorbPointer(
                      absorbing: _exportFlowActive,
                      child: GaussianMoatMap(
                        boundaryKey: _fractalKeyA,
                        onExplore: () {
                          if (isNavigationBlocked) return;
                          _retireExportNotice();
                          setState(() => _gaussianWalk = false);
                        },
                        onExport: () => _openExport(context),
                        onQuaternionExport: (capture) =>
                            _exportQuaternion(context, capture),
                        mapGenerator: context.read<GaussianMoatMapGenerator?>(),
                      ),
                    ),
                  ),
                  if (panel != null)
                    Positioned.fill(child: ViewerPanelSurface(panel: panel)),
                  if (_exporting)
                    Positioned.fill(
                        child: ExportOverlay(
                      progress: _exportProgress,
                      l10n: l10n,
                      onCancel: _exportService.cancelActiveExport,
                    )),
                ]));
              }
              final landscape = constraints.maxWidth > constraints.maxHeight;
              final splitFourier = _fourierEnabled &&
                  _fourierDisplayMode == FourierDisplayMode.split;
              final canvasRight =
                  splitFourier && landscape ? constraints.maxWidth / 2 : 0.0;
              final canvasBottom =
                  splitFourier && !landscape ? constraints.maxHeight / 2 : 0.0;
              final media = MediaQuery.of(context);
              // extendBody includes the reminder in padding.bottom for chrome
              // placement. Only the actual system inset needs an opaque surface.
              final systemBottomInset = math.max(
                math.max(systemPadding.bottom, media.viewPadding.bottom),
                media.systemGestureInsets.bottom,
              );
              final safeInsets = EdgeInsets.fromLTRB(
                math.max(math.max(media.padding.left, media.viewPadding.left),
                    media.systemGestureInsets.left),
                math.max(math.max(media.padding.top, media.viewPadding.top),
                    media.systemGestureInsets.top),
                math.max(math.max(media.padding.right, media.viewPadding.right),
                    media.systemGestureInsets.right),
                math.max(media.padding.bottom, systemBottomInset),
              );
              final topInset = safeInsets.top;
              final heldZoom = _zoomReadoutGestureStart;
              final interacting =
                  identical(heldZoom?.controller, activeController);
              final scaleReadout = !_fullscreenUnobtrusive &&
                      !hasFeedbackCanvas &&
                      activeController.module.dimension == FractalDimension.twoD
                  ? zoomScaleReadout(
                      interacting ? heldZoom!.zoom : activeController.view.zoom)
                  : null;
              final showSizeComparison = scaleReadout != null &&
                  context
                          .watch<AccessibilityService?>()
                          ?.zoomSizeComparisonEnabled ==
                      true;
              final headerWidth = math.max(
                  0.0, constraints.maxWidth - safeInsets.horizontal - 24);
              final zoomReadout = scaleReadout == null
                  ? null
                  : _viewerBuildZoomReadout(
                      context,
                      scaleReadout,
                      maxWidth: showSizeComparison
                          ? math.min(360.0, headerWidth)
                          : headerWidth / 4,
                      interacting: interacting,
                      showComparison: showSizeComparison,
                    );
              final compactHeader = constraints.maxHeight < 320;
              final titleHeight = math.max(
                  56.0,
                  media.textScaler.scale(14) * 1.25 * (compactHeader ? 1 : 2) +
                      16);
              final canMeasure =
                  CoastlineMeasureDialog.supports(controller.module.id);
              final headerActionHeight =
                  activeController.module.id == 'gaussian_prime_lattice' ||
                          canMeasure
                      ? math.max(
                            48.0,
                            media.textScaler.scale(14) * 1.25 * 2 + 32,
                          ) +
                          8
                      : 0.0;
              final readoutHeight = zoomReadout?.height ?? 0;
              const readoutGap = 4.0;
              final headerHeight = showSizeComparison
                  ? titleHeight +
                      headerActionHeight +
                      readoutGap +
                      readoutHeight
                  : math.max(titleHeight + headerActionHeight, readoutHeight);
              final showBack =
                  !widget.captureMode && Navigator.of(context).canPop();
              final settings = context.watch<RendererSettingsService?>();
              final debugMode = settings?.debugModeEnabled ?? false;
              final showDebugReportShortcut = debugMode;
              final showFractalReport = debugMode ||
                  (!_reportOnWeb && defaultTargetPlatform == TargetPlatform.linux);
              final showShare = showTools &&
                  settings?.hiddenViewerTools.contains(ViewerTool.saveShare) != true;
              final cornerWidth = (showBack ? metrics.touchTarget + 12 : 0) +
                  (showShare ? metrics.touchTarget + 8 : 0);
              const minimumTitleWidth = 88.0;
              final stackTitle = showShare &&
                  headerWidth < cornerWidth + minimumTitleWidth;
              final hasFavorite = context.watch<CatalogFavoritesStore?>() != null;
              // Keep room for the title, favorite, Controls and zoom readout.
              // Resetting zoom below 1× hides the scale. Keep the short
              // toolbar on the same row so its live panel anchor stays visible.
              final reserveScale = zoomReadout != null ||
                  (compactHeader &&
                      activeController.module.dimension == FractalDimension.twoD);
              // One word per line measures the widest word in a single layout.
              // The chip uses 48 px for padding, borders, gap and info icon.
              final wordWidth = TextPainter.computeWidth(
                text: TextSpan(
                  text: activeController.module.displayName(l10n).replaceAll(' ', '\n'),
                  style: _viewerTitleStyle,
                ),
                textDirection: Directionality.of(context),
                textScaler: media.textScaler,
                locale: Localizations.localeOf(context),
              );
              final stackedActions = showTools &&
                  headerWidth <
                      cornerWidth +
                          (wordWidth + 48).clamp(minimumTitleWidth, 160.0) +
                          metrics.touchTarget +
                          (hasFavorite ? metrics.touchTarget + 8 : 0) +
                          (showFractalReport ? metrics.touchTarget + 8 : 0) +
                          (!reserveScale || showSizeComparison
                              ? 0
                              : headerWidth / 4 + 8);
              final overlayTop = topInset +
                  (stackedActions ? metrics.touchTarget : 0) +
                  (stackTitle ? metrics.touchTarget : 0) +
                  (compactHeader
                      ? headerHeight + 8
                      : math.max(80.0, headerHeight + 20));
              // Overlay layers name a slot; the anchors live in one value type.
              final overlaySlots = ViewerOverlaySlots(
                insets: safeInsets,
                overlayTop: overlayTop,
                bottomPadding: media.padding.bottom,
              );
              final normalHudHeight = math.min(
                constraints.maxHeight * (landscape ? 0.75 : 0.55),
                math.max(0.0, constraints.maxHeight - overlayTop),
              );

              // Height arithmetic belongs to the HUD; the placement arithmetic
              // belongs to [ViewerChromeLayout]. The screen only supplies the
              // inputs and draws the regions the layout names.
              final hudMetrics = ControlsHudMetrics.of(context);
              final ambientPill =
                  explorePill == null ? null : chrome(explorePill);
              // Keep the suggested action outside the chrome fade.
              final colors = Theme.of(context).colorScheme;
              Widget statusButton(String label, VoidCallback onPressed) =>
                  FilledButton.tonal(
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.surfaceContainerHighest,
                      foregroundColor: colors.onSurface,
                      minimumSize: Size(0, hudMetrics.touchTarget),
                      visualDensity: VisualDensity.standard,
                      splashFactory: NoSplash.splashFactory,
                      animationDuration: Duration.zero,
                      enableFeedback: false,
                    ),
                    onPressed: onPressed,
                    child: Text(label),
                  );
              Widget? statusChip;
              if (saveOffered) {
                statusChip = TapRegion(
                  onTapOutside: (_) => _dismissDiscoveryChip(),
                  child: statusButton(l10n.autoExploreSaveView,
                      () => _saveDiscovery(activeController)),
                );
              } else if (_showResetHint &&
                  _canSampleResetHint &&
                  // Use the new layout, not the previous paint boundary size.
                  !_isResetView(activeController, activeController.view,
                      viewport: Size(constraints.maxWidth - canvasRight,
                          constraints.maxHeight - canvasBottom))) {
                statusChip = statusButton(
                    l10n.resetView, () => _resetView(activeController));
              }
              final exploreStatus = _fullscreenUnobtrusive
                  ? null
                  : statusChip == null
                      ? ambientPill
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            statusChip,
                            if (ambientPill != null) ambientPill,
                          ],
                        );
              final exploreStatusHeight = exploreStatus == null
                  ? 0.0
                  : explorePillHeight + (statusChip == null ? 0 : hudMetrics.touchTarget);
              // A second header row can leave room for the rail or zoom, but
              // not both vertically. Share the row only if all three targets fit.
              final zoomBesideRail =
                  sideRail &&
                  headerWidth >= 3 * metrics.touchTarget &&
                  (showDebugReportShortcut ||
                      (compactHeader && stackedActions));
              final viewerChrome = ViewerChromeLayout.compute(
                viewportHeight: constraints.maxHeight,
                bottomInset: safeInsets.bottom,
                overlayTop: overlayTop,
                normalHudHeight: normalHudHeight,
                minimumUsableHudHeight: hudMetrics.minimumUsableHeight,
                compactRowHeight: compactRowHeight,
                debugReportTarget:
                    showDebugReportShortcut ? hudMetrics.touchTarget : 0,
                toolbarWidth: constraints.maxWidth -
                    safeInsets.horizontal -
                    2 * ViewerChromeLayout.toolbarMargin,
                railMinimumHeight: sideRail
                    ? toolbarExtent +
                        ViewerChromeLayout.toolbarMargin +
                        (zoomBesideRail ? 0 : zoomHeight)
                    : null,
                autoExplorePillHeight: exploreStatusHeight,
                usesCoreChrome: _usesCoreViewerChrome,
                showsCoreChrome: _showCoreViewerChrome,
                hasZoomReadout: zoomReadout != null,
                controlsVisible: panel?.tool == ViewerTool.controls,
                hasTools: hasTools,
                canPop:
                    !_fullscreenUnobtrusive && Navigator.of(context).canPop(),
                captureMode: widget.captureMode,
              );
              final fixedBottomTools =
                  !sideRail && viewerChrome.tools == ViewerChromeSlot.fixed;
              final toolsClearance =
                  fixedBottomTools ? compactRowHeight : 0.0;
              final railStatusClearance = sideRail
                  ? ViewerOverlaySlots.statusExtent(exploreStatusHeight)
                  : 0.0;
              // Keep renderer status text beside the rail, not behind it.
              final railClearance =
                  sideRail && viewerChrome.tools != ViewerChromeSlot.hidden
                      ? toolbarExtent
                      : 0.0;
              final direction = Directionality.of(context);
              final railInsets =
                  EdgeInsetsDirectional.only(start: railClearance)
                      .resolve(direction);
              final startInset = direction == TextDirection.rtl
                  ? safeInsets.right
                  : safeInsets.left;
              final indicatorOffset =
                  Offset(startInset + railClearance + 12, overlayTop);
              // The exact cell readout shares the canvas but never the fixed
              // tools' space. Reserve the safe area, the bottom toolbar with
              // its zoom row, or the side rail; the plot and capture boundary
              // keep their geometry.
              final readoutToolsClearance = switch (viewerChrome.tools) {
                ViewerChromeSlot.hidden => 0.0,
                ViewerChromeSlot.fixed => fixedBottomTools
                    ? toolsClearance
                    : railStatusClearance + zoomHeight,
                ViewerChromeSlot.scrolled => 0.0,
              };
              final editHintText = viewerUsesTouchHints
                  ? l10n.viewerEditHint
                  : l10n.viewerEditKeyboardHint;
              final editHintBottom = safeInsets.bottom +
                  (sideRail ? zoomHeight : compactRowHeight) +
                  exploreStatusHeight +
                  (exploreStatus == null ? 12 : 32);
              var readoutBottomClearance =
                  safeInsets.bottom + readoutToolsClearance;
              if (_editHint != null &&
                  activeController.module.id == 'number_wall') {
                // A selected cell survives Edit. Reserve the wrapped hint above
                // the tools so the cell description can sit above both.
                final painter = TextPainter(
                  text: TextSpan(
                    text: editHintText,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  textDirection: Directionality.of(context),
                  textScaler: media.textScaler,
                )..layout(
                    maxWidth: math.max(
                        0,
                        headerWidth -
                            railClearance -
                            _editHintPadding.horizontal),
                  );
                readoutBottomClearance =
                    editHintBottom + painter.height + _editHintPadding.vertical;
                painter.dispose();
              }
              final readoutClearance = EdgeInsets.fromLTRB(
                safeInsets.left + railInsets.left,
                0,
                safeInsets.right + railInsets.right,
                readoutBottomClearance,
              );
              const statusPadding = ViewerOverlaySlots.statusPadding;
              // Keep the scrollable CPU banner above the pill's painted row.
              final statusBannerBottom = constraints.maxHeight -
                  safeInsets.bottom -
                  toolsClearance -
                  statusPadding -
                  exploreStatusHeight;
              // On a fixed rail the optional zoom row still sits at the
              // trailing edge, directly below the CPU banner.
              var bannerBottom = sideRail &&
                      showZoomButtons &&
                      viewerChrome.tools == ViewerChromeSlot.fixed
                  ? math.min(
                      statusBannerBottom,
                      constraints.maxHeight -
                          railStatusClearance -
                          safeInsets.bottom -
                          zoomHeight,
                    )
                  : statusBannerBottom;
              if (stackedActions) {
                // Prefer to clear the canvas center, but leave one scrollable
                // target when the header reaches it, without covering zoom.
                bannerBottom = math.min(
                  bannerBottom,
                  math.max(
                    constraints.maxHeight * .45,
                    overlayTop + metrics.touchTarget,
                  ),
                );
              }
              final share = ViewerShareCommands(
                quickSave: () {
                  _dismissEditHint();
                  _saveCurrentImage(context);
                },
                openExport: () => _openExport(context),
                reportFractal: () => _reportFractal(context),
              );
              final reportInHeader = showTools &&
                  showFractalReport &&
                  (!showDebugReportShortcut || viewerChrome.reportInHeader);
              VoidCallback? headerAction(VoidCallback action) =>
                  isNavigationBlocked
                      ? null
                      : () {
                          panel?.close(ViewerPanelClose.action);
                          action();
                        };
              final keepCatalog = panel?.tool == _catalogHeader ||
                  panel?.tool == ViewerTool.controls ||
                  panel?.tool == ViewerTool.randomFractal;
              Widget buildHeader(Widget? shareButton) => _viewerBuildChromeHeader(
                context, activeController,
                showTitle: _showCoreViewerChrome,
                compact:
                    compactHeader ||
                    (viewerChrome.hudVisible && viewerChrome.compactControls) ||
                    (viewerChrome.reportInHeader && viewerChrome.toolsScrolled),
                stackActions: stackedActions,
                stackTitle: stackTitle,
                share: shareButton,
                showBack: showBack,
                catalogFocus: _panels.trigger(_catalogHeader),
                onHistory: _historyProvider == null ||
                        isNavigationBlocked ||
                        _viewerSessionRestorePending ||
                        _gaussianWalk
                    ? null
                    : _openHistoryPanel,
                // Catalog Back leaves the route; system Back still
                // dismisses the controls before leaving.
                onBack: _exportFlowActive
                    ? null
                    : panel != null && !keepCatalog
                        ? () => _handleViewerBack(false)
                        : () => Navigator.of(context).pop(),
                favoriteCatalogId: widget.captureMode
                    ? null
                    : widget.catalogFamily
                        .catalogIdFor(activeController.module),
                canFavorite: !_exporting,
                trailing: showSizeComparison || zoomReadout == null
                    ? null
                    : SizedBox(
                        height: metrics.touchTarget,
                        child: Center(widthFactor: 1, child: zoomReadout.widget),
                      ),
                controls: showTools
                    ? FloatingActionButtonWidget(
                        key: _controlsHeader,
                        viewerToolbar: true,
                        focusNode: _panels.trigger(_controlsHeader),
                        icon: Icons.tune_rounded,
                        tooltip: l10n.controlsTitle,
                        onPressed: headerAction(
                          () => _openControlsHud(source: _controlsHeader),
                        ),
                      )
                    : null,
                debugReport: reportInHeader
                    ? FloatingActionButtonWidget(
                        viewerToolbar: true,
                        key: debugMode
                            ? ViewerToolLayout.debugReportKey
                            : ValueKey(
                                ViewerToolLayout.keyOf(ViewerTool.report),
                              ),
                        icon: debugMode
                            ? ViewerToolLayout.debugReportIcon
                            : Icons.report_problem_outlined,
                        tooltip: l10n.tooltipReportFractal,
                        onPressed: headerAction(share.reportFractal),
                      )
                    : null,
                below: showSizeComparison
                    ? Padding(
                        padding: const EdgeInsets.only(top: readoutGap),
                        child: zoomReadout!.widget,
                      )
                    : null,
                extra: controller.module.id == 'gaussian_prime_lattice'
                    ? FilledButton(
                        style: FilledButton.styleFrom(
                            minimumSize: const Size(48, 48)),
                        onPressed: isNavigationBlocked ? null : () {
                          _retireExportNotice();
                          // Walk replaces the effect toolbar without changing modules.
                          _disableFourier();
                          _autoExploreService?.stop();
                          panel?.close(ViewerPanelClose.action);
                          setState(() {
                            _gaussianWalk = true;
                          });
                        },
                        child: Text(l10n.gaussianWalk),
                      )
                    : canMeasure
                        ? FilledButton(
                            key: const Key('viewerMeasureButton'),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(48, 48),
                            ),
                            onPressed: isNavigationBlocked
                                ? null
                                : () {
                                    final id = controller.module.id;
                                    showDialog<void>(
                                      context: context,
                                      builder: (_) => CoastlineMeasureDialog(
                                        moduleId: id,
                                      ),
                                    );
                                  },
                            child: Text(l10n.coastlineMeasure),
                          )
                        : null,
              );
              final zoomButtons = showZoomButtons &&
                      viewerChrome.tools != ViewerChromeSlot.hidden
                  ? SizedBox(
                      height: zoomHeight,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: safeInsets.left + 12,
                          right: safeInsets.right + 12,
                          bottom: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            for (final zoomIn in [true, false])
                              FloatingActionButtonWidget(
                                key: ValueKey(zoomIn
                                    ? 'viewerZoomInButton'
                                    : 'viewerZoomOutButton'),
                                icon: zoomIn ? Icons.add : Icons.remove,
                                tooltip: zoomIn
                                    ? l10n.navDockZoomInTooltip
                                    : l10n.navDockZoomOutTooltip,
                                onPressed: () {
                                  if (isNavigationBlocked) return;
                                  final zoom = activeController.view.zoom;
                                  final target =
                                      zoomIn ? zoom * 1.2 : zoom / 1.2;
                                  if (target > activeController.maxZoom) {
                                    showZoomLimit(context);
                                  }
                                  activeController.updateZoom(target);
                                  _onAutoExploreUserCorrection();
                                },
                              ),
                          ],
                        ),
                      ),
                    )
                  : null;
              final tools = FractalViewControls(
                panels: _panels,
                compactViewport: viewerChrome.toolsScrolled,
                fabController: _fabController,
                bottomRow: zoomButtons,
                zoomBesideRail: zoomBesideRail,
                supportsAuxiliaryTools:
                    !activeController.module.hidesEffectControls,
                isExporting: isNavigationBlocked,
                saveOffered: saveOffered,
                kaleidoscopeEnabled:
                    activeController.kaleidoscopeEnabled,
                looperPlaying: _looperController?.isPlaying ?? false,
                looperHasLoop: _looperController?.canLoop ?? false,
                looperAvailable: _looperController != null &&
                    !activeController.module.hidesEffectControls,
                canGoPreviousFractal:
                    _historyProvider?.canReplayBack(activeController) ??
                        false,
                canGoNextFractal:
                    _historyProvider?.canGoForward ?? false,
                fourierEnabled: _fourierEnabled,
                textOverlayEnabled: _textOverlay.enabled,
                showFractalReport: showFractalReport,
                showDebugReportShortcut: showDebugReportShortcut,
                reportInHeader: viewerChrome.reportInHeader,
                commands: ViewerCommands(
                  motion: ViewerMotionCommands(
                    toggleLooper: () => _toggleLooper(context),
                    openLooper: _openPlayPanel,
                    pauseMotion: () {
                      _looperController?.stop();
                    },
                    toggleFourier: _toggleFourier,
                    fourierAvailable: widget.fourierAvailable,
                    openFourierSettings: _openFourierSettings,
                  ),
                  presentation: ViewerPresentationCommands(
                    openControls: () =>
                        _openControlsHud(source: ViewerTool.controls),
                    primaryEdit: () => _primaryEdit(context),
                    randomizeParams: () => _viewerRandomizeParams(
                        context, _activeController(context)),
                    openRandomFractal: () =>
                        _onRandomFractalFab(context),
                    toggleFullscreen: _toggleFullscreenUnobtrusive,
                    cycleColorScheme: () => _cycleColorScheme(context),
                    openPalettePicker: _openPalettePicker,
                    toggleKaleidoscope:
                        activeController.kaleidoscopeForced
                        ? null
                        : () => _toggleKaleidoscope(context),
                    openKaleidoscopeSettings: () {
                      _looperController?.stop();
                      showKaleidoscopePanel(
                        context,
                        _panels,
                        activeController,
                      );
                    },
                    toggleTextOverlay: _toggleTextOverlay,
                    editTextOverlay: _editTextOverlay,
                    randomizePalette: () => _randomizePalette(context),
                    previousFractal: () =>
                        _replayViewerHistory(context, forward: false),
                    nextFractal: () =>
                        _replayViewerHistory(context, forward: true),
                    openRandomCategories: () =>
                        _openRandomCategories(context),
                  ),
                  share: share,
                ),
              );
              final chromeHeader = buildHeader(
                showShare ? tools.buildShareButton(context) : null,
              );
              final viewerControls = _autoExploreService == null
                  ? null
                  : ChangeNotifierProvider<AutoExploreService>.value(
                      value: _autoExploreService!,
                      child: tools,
                    );

              final body = Stack(
                children: [
                  // Fractal renderer (single or compare)
                  Positioned(
                    key: _fractalViewportKey,
                    left: 0,
                    top: 0,
                    right: canvasRight,
                    bottom: canvasBottom,
                    child: AbsorbPointer(
                      absorbing: _exportFlowActive,
                      child: _compareMode
                        ? CompareRenderer(
                            fullscreen: _fullscreenUnobtrusive,
                            revealOnly: _chromeHidden,
                            onPanelTap: panel?.canvasTap,
                            keyA: _fractalKeyA,
                            keyB: _fractalKeyB,
                            controllerB: _compareController!,
                            sliderMode: _compareSliderMode,
                            divider: _compareDivider,
                            activePane: _activePane,
                            onDividerChanged: (v) =>
                                setState(() => _compareDivider = v),
                            onActivePaneChanged: (pane) => setState(() {
                              _cancelFourierStartup();
                              if (_activePane != pane) _invalidateImage();
                              _activePane = pane;
                            }),
                            onOpenControls: _openControlsHud,
                            onOpenPresets: () => _openPresets(context),
                            onOpenExport: () => _openExport(context),
                            onUserInteraction: _onAutoExploreUserCorrection,
                            onUserInteractionStart: _onCanvasInteractionStart,
                            onUserInteractionEnd: _onCanvasInteractionEnd,
                            freezeFrame: !_liveRenderingEnabled,
                            activeSnapshotSink: _fourierRenderSnapshotSink,
                          )
                        : (useCpuFallback &&
                                controller.module.shaderAsset.isNotEmpty
                            ? FractalRenderer(
                                revealOnly: _chromeHidden,
                                showRendererIndicator: !_fullscreenUnobtrusive,
                                onPanelTap:
                                    _editingLoop ? null : panel?.canvasTap,
                                onCameraTap:
                                    _editingLoop ? panel?.canvasTap : null,
                                indicatorOffset: indicatorOffset,
                                overlayTop: overlayTop,
                                readoutClearance: readoutClearance,
                                renderPlan: _currentRendererPlan(controller),
                                animationEnabled: _liveRenderingEnabled,
                                onOpenControls: _usesCoreViewerChrome
                                    ? _openControlsHud
                                    : null,
                                onOpenPresets: _usesCoreViewerChrome
                                    ? () => _openPresets(context)
                                    : null,
                                onOpenExport: _usesCoreViewerChrome
                                    ? () => _openExport(context)
                                    : null,
                                onResetView: () => _resetView(controller),
                                onUserInteraction: _onAutoExploreUserCorrection,
                                onUserInteractionStart:
                                    _onCanvasInteractionStart,
                                onUserInteractionEnd: _onCanvasInteractionEnd,
                                overrideChild: CpuFallbackPane(
                                  boundaryKey: _fractalKeyA,
                                  initialSnapshot: _lastGpuSnapshot,
                                  onSnapshotFadeComplete: () {
                                    final snapshot = _lastGpuSnapshot;
                                    setState(() {
                                      _lastGpuSnapshot = null;
                                    });
                                    snapshot?.dispose();
                                  },
                                ),
                              )
                            : FractalRenderer(
                                revealOnly: _chromeHidden,
                                showRendererIndicator: !_fullscreenUnobtrusive,
                                onPanelTap:
                                    _editingLoop ? null : panel?.canvasTap,
                                onCameraTap:
                                    _editingLoop ? panel?.canvasTap : null,
                                boundaryKey: _fractalKeyA,
                                indicatorOffset: indicatorOffset,
                                overlayTop: overlayTop,
                                readoutClearance: readoutClearance,
                                renderPlan: _currentRendererPlan(controller),
                                animationEnabled: _liveRenderingEnabled,
                                renderSnapshotSink: _fourierRenderSnapshotSink,
                                onOpenControls: _usesCoreViewerChrome
                                    ? _openControlsHud
                                    : null,
                                onOpenPresets: _usesCoreViewerChrome
                                    ? () => _openPresets(context)
                                    : null,
                                onOpenExport: _usesCoreViewerChrome
                                    ? () => _openExport(context)
                                    : null,
                                onResetView: () => _resetView(controller),
                                onUserInteraction: _onAutoExploreUserCorrection,
                                onUserInteractionStart:
                                    _onCanvasInteractionStart,
                                onUserInteractionEnd: _onCanvasInteractionEnd,
                                onShaderFrame: _onShaderFrame,
                              )),
                    ),
                  ),

                  if (_looperPreviewStart != null &&
                      !_compareMode &&
                      looper != null)
                    Positioned(
                      left: 0,
                      top: 0,
                      right: canvasRight,
                      bottom: canvasBottom,
                      child: IgnorePointer(
                        child: ExcludeSemantics(
                          child: FutureBuilder(
                            future: _looperPreviewStart,
                            builder: (context, snapshot) {
                              final plan = looper.plan;
                              final layer = snapshot.data;
                              if (plan == null ||
                                  layer == null ||
                                  snapshot.connectionState !=
                                      ConnectionState.done) {
                                return const SizedBox.shrink();
                              }
                              final (shader, start) = layer;
                              return AnimatedBuilder(
                                animation: looper.controller,
                                builder: (_, _) {
                                  final opacity = looper.previewStartOpacity;
                                  if (opacity == 0)
                                    return const SizedBox.shrink();
                                  final point =
                                      plan.alignedStart(looper.controller.view);
                                  final state = FractalRenderState(
                                    params: point.params,
                                    view: point.view,
                                    transparentBackground:
                                        start.state.transparentBackground,
                                  );
                                  if (shader == null) {
                                    return Opacity(
                                      opacity: opacity,
                                      child: LatticeView(
                                        frame: latticeRasterFor(start.module, state)!,
                                      ),
                                    );
                                  }
                                  return Opacity(
                                    opacity: opacity,
                                    child: CustomPaint(
                                      painter: FractalCanvas(
                                        shader: shader,
                                        module: start.module,
                                        state: state,
                                        time: start.time,
                                        glowEnabled: start.glowEnabled,
                                        glowSigma: start.glowSigma,
                                        glowIntensity: start.glowIntensity,
                                        kaleidoscopeEnabled:
                                            start.kaleidoscopeEnabled,
                                        kaleidoscopeSectors:
                                            start.kaleidoscopeSectors,
                                        kaleidoscopeMirror:
                                            start.kaleidoscopeMirror,
                                        kaleidoscopeRotation:
                                            start.kaleidoscopeRotation,
                                        kaleidoscopeMirrorMode:
                                            start.kaleidoscopeMirrorMode,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                  if (_fourierEnabled && !_fullscreenUnobtrusive)
                    Positioned(
                      left: 12,
                      top: 12,
                      child: _FourierPaneLabel(l10n.fourierSpatialPane),
                    ),

                  if (_fourierEnabled)
                    Positioned(
                      left: _fourierDisplayMode == FourierDisplayMode.split &&
                              landscape
                          ? constraints.maxWidth / 2
                          : 0,
                      top: _fourierDisplayMode == FourierDisplayMode.split &&
                              !landscape
                          ? constraints.maxHeight / 2
                          : 0,
                      right: 0,
                      bottom: 0,
                      child: AbsorbPointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.black,
                            border: Border.all(color: Colors.white24),
                          ),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              FourierSpectrumView(
                                image: _fourierSpectrumImage,
                                features: _fourierController?.result?.features,
                                processing:
                                    _fourierController?.processing ?? true,
                                unavailable:
                                    _fourierController?.unavailable ?? false,
                              ),
                              if (!_fullscreenUnobtrusive)
                                Positioned(
                                  left: 12,
                                  top: 12,
                                  child: _FourierPaneLabel(
                                    l10n.fourierSpectrumPane,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  Positioned.fill(
                    child: IgnorePointer(
                      child: FadeTransition(
                        key: const Key('autoExploreFade'),
                        opacity: _autoExploreFade,
                        child: const ColoredBox(color: Colors.black),
                      ),
                    ),
                  ),

                  if (_textDraft == null && _activeQuoteText != null)
                    Positioned.fill(
                      child: _quote(_activeQuoteText!, _textOverlay.size,
                          constraints.maxWidth),
                    ),

                  if (_fullscreenUnobtrusive && !widget.captureMode)
                    overlaySlots.bottomTrailing(chrome(_buildTopFab(
                      icon: Icons.fullscreen_exit_rounded,
                      tooltip: l10n.tooltipExitFullscreen,
                      onPressed: _toggleFullscreenUnobtrusive,
                    ))),

                  if (viewerChrome.header == ViewerChromeSlot.fixed)
                    overlaySlots.topFullWidth(chrome(chromeHeader)),

                  if (_showCoreViewerChrome &&
                      activeController.module.shaderAsset.isNotEmpty &&
                      useCpuFallback)
                    overlaySlots.topTrailing(
                      // Reserve the tools region too: a button can be inside
                      // the viewport but covered by the bottom toolbar.
                      chrome(ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: math.max(0, bannerBottom - overlayTop),
                        ),
                        child: SingleChildScrollView(
                          child: CpuFallbackBanner(
                            onTryGpu: () {
                              // Switch back to Auto so policy can try GPU again.
                              context
                                  .read<RendererSettingsService>()
                                  .setBackendMode(RendererBackendMode.auto);
                              setState(() {
                                _gpuProbe.resetHealth();
                                _refreshBackendDecision();
                              });
                              // The retry is only safe if a fresh probe can
                              // fall back again when the GPU is still broken.
                              _scheduleGpuHealthCheck();
                            },
                            onReport: () => _shareGpuDebugReport(context),
                          ),
                        ),
                      )),
                      maxWidth: math.min(
                          math.max(
                              0,
                              constraints.maxWidth -
                                  24 -
                                  safeInsets.horizontal -
                                  railClearance),
                          media.textScaler.scale(240)),
                    ),

                  // Deep-zoom precision indicator
                  if (_showCoreViewerChrome &&
                      _deepZoomPrecisionActive &&
                      _backendDecision.backend != RendererBackend.cpu)
                    overlaySlots.topTrailing(
                      maxWidth: null,
                      // A real button: keyboard focus, a 48 px hit area and
                      // the localized caption as its accessible name.
                      chrome(FilledButton.icon(
                        key: const ValueKey('viewerDeepZoomCpuButton'),
                        style: FilledButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.surface,
                          foregroundColor:
                              Theme.of(context).colorScheme.secondary,
                          side: BorderSide(
                              color: Theme.of(context)
                                  .colorScheme
                                  .secondary
                                  .withValues(alpha: 0.7)),
                          minimumSize: const Size(0, 36),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          textStyle: Theme.of(context).textTheme.labelMedium,
                        ),
                        onPressed: () {
                          context
                              .read<RendererSettingsService>()
                              .setBackendMode(RendererBackendMode.cpuOnly);
                          setState(() {
                            _refreshBackendDecision();
                          });
                        },
                        icon: const Icon(Icons.precision_manufacturing_rounded,
                            size: 16),
                        label: Text(l10n.deepZoomCpuFallback),
                      )),
                    ),

                  if (!_fullscreenUnobtrusive)
                    Positioned.fill(
                      child: AutoPilotAlignmentOverlay(
                        service: _autoExploreService,
                      ),
                    ),

                  // Art must not determine system-icon contrast. These
                  // surfaces are outside the renderer's export boundary.
                  if (!_fullscreenUnobtrusive) ...[
                    Positioned.fill(
                      child: IgnorePointer(
                        child: AnnotatedRegion<SystemUiOverlayStyle>(
                          key: const Key('viewerSystemUi'),
                          value: SystemUiOverlayStyle.light.copyWith(
                            statusBarColor:
                                Theme.of(context).colorScheme.surface,
                            systemNavigationBarColor:
                                Theme.of(context).colorScheme.surface,
                            systemNavigationBarDividerColor:
                                Theme.of(context).colorScheme.surface,
                          ),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    if (safeInsets.top > 0)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        height: safeInsets.top,
                        child: IgnorePointer(
                          child: ColoredBox(
                            key: const Key('viewerStatusBarSurface'),
                            color: Theme.of(context).colorScheme.surface,
                          ),
                        ),
                      ),
                    if (systemBottomInset > 0)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: systemBottomInset,
                        child: IgnorePointer(
                          child: ColoredBox(
                            key: const Key('viewerNavigationBarSurface'),
                            color: Theme.of(context).colorScheme.surface,
                          ),
                        ),
                      ),
                  ],

                  if (viewerChrome.tools == ViewerChromeSlot.fixed)
                    Positioned(
                      key: const Key('viewerFixedToolbar'),
                      top: overlayTop,
                      left: 0,
                      right: 0,
                      bottom: railStatusClearance,
                      child: chrome(viewerControls!),
                    ),

                  if (exploreStatus != null && !viewerChrome.toolsScrolled)
                    overlaySlots.bottomLeading(
                      exploreStatus,
                      toolsClearance: toolsClearance,
                      trailingButtonWidth:
                          _fullscreenUnobtrusive ? hudMetrics.touchTarget : 0,
                    ),

                  // Let the header scroll away only when the tools cannot fit
                  // below it. Otherwise bound the toolbar (row or rail) below
                  // the fixed header so the inner scroll view has room to work.
                  if (viewerChrome.tools == ViewerChromeSlot.scrolled)
                    Positioned(
                      key: const Key('viewerScrolledToolbar'),
                      top: topInset,
                      left: 0,
                      right: 0,
                      bottom: safeInsets.bottom,
                      child: Column(children: [
                        Expanded(
                          child: chrome(SingleChildScrollView(
                            // Keep the canvas interactive outside the tools
                            // when the comparison makes the header taller.
                            hitTestBehavior: HitTestBehavior.deferToChild,
                            child: Column(children: [
                              Padding(
                                padding: EdgeInsets.only(
                                    left: safeInsets.left + 12,
                                    right: safeInsets.right + 12),
                                child: chromeHeader,
                              ),
                              viewerControls!,
                            ]),
                          )),
                        ),
                        if (exploreStatus != null)
                          overlaySlots.leadingStatus(exploreStatus),
                      ]),
                    ),

                  if (_showFullscreenHint &&
                      !widget.captureMode &&
                      panel == null &&
                      !isNavigationBlocked)
                    Positioned(
                      left: safeInsets.left + 12,
                      right: safeInsets.right + 12,
                      bottom: safeInsets.bottom +
                          hudMetrics.touchTarget +
                          AppSpacing.xl +
                          8,
                      child: _buildViewerHint(l10n.fullscreenExitHint),
                    ),

                  if (_editHint != null &&
                      !_fullscreenUnobtrusive &&
                      !isNavigationBlocked)
                    Positioned(
                      left: safeInsets.left + railInsets.left + 12,
                      right: safeInsets.right + railInsets.right + 12,
                      bottom: editHintBottom,
                      child: _buildViewerHint(editHintText,
                          value: _settledEditValue(activeController, l10n)),
                    ),

                  if (panel != null)
                    Positioned.fill(
                      child: ViewerPanelSurface(
                        panel: panel,
                        preview: switch (_textDraft) {
                          null => null,
                          (text: final text, size: final size) =>
                            _quote(text.trim(), size, constraints.maxWidth),
                        },
                        chromeClearance: panel.tool == _catalogHeader
                            ? EdgeInsets.only(top: overlayTop - topInset)
                            : _textDraft != null
                                ? EdgeInsets.only(
                                    top: math.min(overlayTop - topInset,
                                        constraints.maxHeight / 4))
                                : (!keepCatalog &&
                                            panel.tool != ViewerTool.saveShare) ||
                                        !showTools
                                    ? EdgeInsets.zero
                                    : sideRail
                                        ? railInsets
                                        : EdgeInsets.only(
                                            top: toolbarExtent,
                                            bottom: toolsClearance,
                                          ),
                      ),
                    ),

                  // Export progress overlay
                  if (_exporting)
                    Positioned.fill(
                      child: ExportOverlay(
                        progress: _exportProgress,
                        l10n: l10n,
                        onCancel: _exportService.cancelActiveExport,
                      ),
                    ),
                ],
              );
              return withExportNotices(body, bottomInset: safeInsets.bottom);
            },
          ),
        ),
      ),
    );
    return Listener(
      onPointerDown: _onChromeInput,
      onPointerUp: _onChromeInput,
      onPointerCancel: panel?.pointer,
      onPointerHover: _onChromeInput,
      onPointerMove: _onChromeInput,
      onPointerSignal: _onChromeInput,
      child: SnackBarTheme(
        data: notices(metrics.bottomInset),
        child: NotificationListener<ScrollNotification>(
          onNotification: (_) {
            panel?.reposition();
            return false;
          },
          child: viewer,
        ),
      ),
    );
  }
}

class _TextOverlayEditor extends StatefulWidget {
  const _TextOverlayEditor({
    required this.initialText,
    required this.size,
    required this.onChanged,
    required this.onCancel,
    required this.onSave,
  });

  final String initialText;
  final QuoteSize size;
  final void Function(String, QuoteSize) onChanged;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  State<_TextOverlayEditor> createState() => _TextOverlayEditorState();
}

class _TextOverlayEditorState extends State<_TextOverlayEditor> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final target = ControlsHudMetrics.of(context).touchTarget;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            alignment: WrapAlignment.center,
            children: [
              for (final size in QuoteSize.values)
                ChoiceChip(
                  label: Text(switch (size) {
                    QuoteSize.small => l10n.textOverlaySmall,
                    QuoteSize.standard => l10n.textOverlayStandard,
                    QuoteSize.large => l10n.textOverlayLarge,
                  }),
                  selected: widget.size == size,
                  onSelected: (_) => widget.onChanged(_controller.text, size),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            key: const ValueKey('viewerTextOverlayField'),
            controller: _controller,
            onChanged: (text) => widget.onChanged(text, widget.size),
            autofocus: true,
            minLines: 1,
            maxLines: MediaQuery.textScalerOf(context).scale(14) >= 28 ? 2 : 3,
            decoration: InputDecoration(
              hintText: l10n.exportQuoteOverlayPlaceholder,
              hintMaxLines: 1,
              isDense: true,
              suffixIcon: IconButton(
                tooltip: l10n.logTooltipClear,
                onPressed: () {
                  _controller.clear();
                  widget.onChanged('', widget.size);
                },
                icon: const Icon(Icons.clear_rounded),
              ),
              filled: true,
              fillColor: AppColors.surfaceVariant,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          Theme(
            data: Theme.of(
              context,
            ).copyWith(visualDensity: VisualDensity.standard),
            child: AppSheetActions(
              stackBelow: 260,
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              actions: [
                AppActionButton(
                  minHeight: target,
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  label: l10n.actionCancel,
                  emphasis: AppActionEmphasis.secondary,
                  onPressed: widget.onCancel,
                ),
                AppActionButton(
                  minHeight: target,
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  label: l10n.buttonSave,
                  onPressed: widget.onSave,
                ),
              ],
            ),
          ),
          // Keep the caption visible when the size chips wrap to two rows.
          DefaultTextStyle.merge(
            style: const TextStyle(height: 1.2),
            child: Text(l10n.textOverlaySubtitle),
          ),
        ],
      ),
    );
  }
}

class _PaletteStrip extends StatefulWidget {
  final String shaderAsset;

  const _PaletteStrip({
    required this.controller,
    required this.shaderAsset,
    required this.options,
    required this.shift,
    required this.onNext,
    required this.panel,
  });

  final VoidCallback onNext;

  final FractalController controller;
  final List<FractalParamOption> options;
  final FractalParameter? shift;
  final ViewerPanel panel;

  @override
  State<_PaletteStrip> createState() => _PaletteStripState();
}

class _PaletteStripState extends State<_PaletteStrip> {
  ScrollController? _scroll;

  @override
  void dispose() {
    _scroll?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final options = widget.options;
    final panel = widget.panel;
    if (options.isEmpty) {
      return Padding(
          padding: const EdgeInsets.all(12),
          child: Text(l10n.paletteChoicesUnavailable));
    }
    final controller = widget.controller;
    final moduleId = controller.module.id;
    final asset = widget.shaderAsset;
    final formula = shaderPaletteFormulas[asset];
    final legacy = moduleId == 'mandelbox' || moduleId == 'mandelbulb';
    // The perturbation program samples the app texture except on its
    // Mandelbrot, integer Multibrot, shared Julia and core Julia Ocean paths.
    final sampler = paletteSamplerAssets.contains(asset) &&
        !(asset == EscapeTimePerturbModule.shaderPath &&
            (moduleId == 'mandelbrot' ||
                multibrotOpeningDegrees.containsKey(moduleId) ||
                kJuliaVariantSpecs[moduleId]?.binary64Opening == true));
    bool readsStops(Object value) =>
        sampler && !(moduleId == 'julia' && value == 1);
    String label(FractalParamOption option) {
      final value = option.value;
      if (legacy || readsStops(value) || value is! num ||
          (formula != null && value < 4)) {
        return option.label(l10n);
      }
      return '${l10n.hudPalette} ${value.round() + 1}';
    }

    final shift = widget.shift;
    final target = ControlsHudMetrics.of(context).touchTarget;
    final scaler = MediaQuery.textScalerOf(context);
    final labelStyle = AppTypography.labelSmall
        .copyWith(fontSize: 12, height: 1.1, fontWeight: FontWeight.w700);
    return LayoutBuilder(builder: (context, box) {
      final tileWidth = math.max(
          1.0,
          math.min(
              140.0 * math.max(1.0, scaler.scale(12) / 12), box.maxWidth - 24));
      var labelHeight = 0.0;
      for (final option in options) {
        final painter = TextPainter(
          text: TextSpan(text: label(option), style: labelStyle),
          textDirection: Directionality.of(context),
          textScaler: scaler,
        )..layout(maxWidth: math.max(1, tileWidth - 16));
        labelHeight = math.max(labelHeight, painter.height);
        painter.dispose();
      }
      final extent = tileWidth + 8;
      final selectedIndex = options
          .indexWhere((o) => o.value == controller.params['colorScheme']);
      _scroll ??= ScrollController(
          initialScrollOffset:
              math.max(0, (selectedIndex + 1) * extent + 16 - box.maxWidth));
      final behavior = ScrollConfiguration.of(context);
      return ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            if (!panel.isCurrent) return const SizedBox.shrink();
            return Column(mainAxisSize: MainAxisSize.min, children: [
              SizedBox(
                height: 56 + labelHeight.ceilToDouble(),
                child: ScrollConfiguration(
                  behavior: behavior.copyWith(dragDevices: {
                    ...behavior.dragDevices,
                    PointerDeviceKind.mouse
                  }),
                  child: ListView.builder(
                    key: const ValueKey('palettePickerScroll'),
                    controller: _scroll,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemExtent: extent,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final option = options[index];
                      return Padding(
                          padding: const EdgeInsetsDirectional.only(end: 8),
                          child: _PaletteChoiceTile(
                            key: ValueKey('paletteChoice${option.value}'),
                            label: label(option),
                            labelStyle: labelStyle,
                            value: option.value,
                            formula: legacy ? null : formula,
                            readsStops: readsStops(option.value),
                            legacyPreview: moduleId == 'mandelbulb' &&
                                option.value != 4,
                            selected: option.value ==
                                controller.params['colorScheme'],
                            onTap: () {
                              if (panel.isCurrent)
                                controller.updateParam(
                                    'colorScheme', option.value);
                            },
                          ));
                    },
                  ),
                ),
              ),
              TextButton.icon(
                key: const Key('viewerColorCycleButton'),
                style: TextButton.styleFrom(
                  minimumSize: Size.square(target),
                  visualDensity: VisualDensity.standard,
                ),
                onPressed: () {
                  if (panel.isCurrent) widget.onNext();
                },
                icon: const Icon(Icons.skip_next_rounded),
                label: Text(l10n.viewerActionSettingsCyclePalette),
              ),
              if (shift != null)
                Builder(
                    builder: (row) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          Expanded(child: Text(l10n.paletteOffset)),
                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: target,
                              child: Semantics(
                                label: l10n.paletteOffset,
                                child: Slider(
                                  key: const Key('paletteOffset'),
                                  min: shift.min,
                                  max: shift.max,
                                  divisions: shift.step > 0
                                      ? math.max(
                                          1,
                                          ((shift.max - shift.min) / shift.step)
                                              .round(),
                                        )
                                      : null,
                                  value: (controller.params[shift.id] as num)
                                      .toDouble()
                                      .clamp(shift.min, shift.max),
                                  onChangeStart: (_) => panel.isolateSlider(row),
                                  onChangeEnd: (_) => panel.isolateSlider(null),
                                  onChanged: (value) {
                                    if (panel.isCurrent)
                                      controller.updateParam(shift.id, value);
                                  },
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                NumericParamControlPlan.fromParam(
                                  param: shift,
                                  value: controller.params[shift.id]!,
                                ).valueLabel,
                                textDirection: TextDirection.ltr,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
              ],
            );
          },
        );
      },
    );
  }
}

class _PaletteChoiceTile extends StatelessWidget {
  final String label;
  final TextStyle labelStyle;
  final Object value;
  final ShaderPalette? formula;
  final bool readsStops;
  final bool legacyPreview;
  final bool selected;
  final VoidCallback onTap;

  const _PaletteChoiceTile({
    super.key,
    required this.label,
    required this.labelStyle,
    required this.value,
    required this.formula,
    required this.readsStops,
    required this.legacyPreview,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final palette = readsStops || legacyPreview ? _findPalette(value) : null;
    final stops = palette?.stops;
    final colors = switch (value) {
      num index when !readsStops && formula != null => [
          for (var i = 0; i < 12; i++)
            shaderPaletteColor(formula!, index.round(), i / 11),
        ],
      _ => stops?.map((stop) => stop.color).toList(),
    };
    final gradient = colors == null || colors.length < 2
        ? null
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
            stops: stops?.map((stop) => stop.position).toList(),
          );
    return MergeSemantics(
      child: Semantics(
        selected: selected,
        button: true,
        value: !readsStops || palette == null
            ? null
            : palette.isCyclic
                ? l10n.paletteCyclic
                : l10n.paletteNonCyclic,
        hint: gradient == null ? l10n.palettePreviewUnavailable : null,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: AnimatedContainer(
              duration: MediaQuery.disableAnimationsOf(context) ||
                      context
                              .watch<AccessibilityService?>()
                              ?.reducedMotionEnabled ==
                          true
                  ? Duration.zero
                  : AppAnimations.fast,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: selected
                    ? colorScheme.primaryContainer
                    : colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.62),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? colorScheme.primary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainerHighest,
                              gradient: gradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        if (gradient == null)
                          Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Icon(Icons.palette_outlined,
                                  color: colorScheme.onSurfaceVariant),
                            ),
                          ),
                        if (selected)
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(end: 4),
                              child: Align(
                                alignment: AlignmentDirectional.topEnd,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: colorScheme.surface,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check_circle_rounded,
                                      size: 24,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: labelStyle.copyWith(
                      color: selected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  FractalPalette? _findPalette(Object value) {
    if (value is! num) return null;
    try {
      final service = PaletteService.instance;
      final index = value.round();
      if (index < 0 || index >= service.allPalettes.length) return null;
      return service.paletteAtIndex(index);
    } on StateError {
      // Don't invent a palette status when the service is unavailable.
      return null;
    }
  }
}

class _FourierPaneLabel extends StatelessWidget {
  const _FourierPaneLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white24),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      );
}

class _ReportTagChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ReportTagChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return _SheetChoicePill(
      label: label,
      selected: selected,
      onTap: onTap,
    );
  }
}

class _SheetChoicePill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SheetChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          // Tags are real buttons; keep the whole pill a 48dp target instead of
          // the ~39dp that padding alone produced.
          constraints: const BoxConstraints(
            minHeight: AccessibleSizing.minTouchTarget,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primary.withValues(alpha: 0.22)
                : AppColors.surfaceVariant.withValues(alpha: 0.62),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected
                  ? AppColors.primaryLight
                  : AppColors.borderLight.withValues(alpha: 0.62),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Keep the chip width stable when a symptom is toggled.
              Icon(
                selected
                    ? Icons.check_box_rounded
                    : Icons.check_box_outline_blank_rounded,
                size: 16,
                color: selected ? AppColors.primaryLight : AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: AppTypography.labelMedium.copyWith(
                    color: selected
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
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
