import 'dart:collection';
import 'dart:math' as math;
import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter/services.dart';
import 'package:flutter/gestures.dart';
import 'package:provider/provider.dart';
import 'package:vector_math/vector_math_64.dart' hide Colors;
import 'package:flutter_fractals/core/modules/fractals/elementary_ca.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/epicycles_module.dart';
import 'package:flutter_fractals/core/modules/fractals/feedback_loop_module.dart';
import 'package:flutter_fractals/core/shaders/shader_load_epoch.dart';
import 'package:flutter_fractals/core/shaders/shader_resource_cache.dart';
import 'package:flutter_fractals/core/services/diagnostics/crash_reporter.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/core/widgets/animation_effects.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import '../../cpu/cpu_fractal_renderer.dart';
import '../../models/fractal_render_snapshot.dart';
import 'input/gesture_view_bounds.dart';
import 'input/gesture_tap_classification.dart';
import 'input/pan_momentum.dart';
import 'input/zoom_momentum.dart';
import '../../palette_transition.dart';
import '../../renderer_ticker_policy.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import '../../policy/render_plan.dart';
import '../canvas/attractor_trajectory_canvas.dart';
import '../canvas/fractal_canvas.dart';
import 'sle_trace_view.dart';
import 'fk_random_cluster_view.dart';
import 'self_similar_measure_view.dart';
import 'poisson_voronoi_crossing_view.dart';
import 'uniform_spanning_tree_view.dart';
import 'coupled_logistic_lattice_view.dart';
import 'double_dimer_view.dart';
import 'dla_3d_view.dart';
import 'henon_recurrence_view.dart';
import 'feedback_loop_view.dart';
import 'number_wall_exact_renderer.dart';
import 'package:flutter_fractals/features/viewer/epicycles_view.dart';
import 'package:flutter_fractals/features/viewer/langton_ant_view.dart';
import 'package:flutter_fractals/features/viewer/tesseract_view.dart';
import '../effects/fluid_warp_effect.dart';
import 'shaders/shader_error_policy.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/l10n/messages.dart';

export 'shaders/shader_error_policy.dart' show ShaderErrorType;

part 'input/gesture_handler.dart';
part 'shaders/shader_loader.dart';
part 'errors/shader_error_display.dart';

final ShaderResourceCache<ui.FragmentShader> _rendererShaderCache =
    ShaderResourceCache<ui.FragmentShader>(
  maximumSize: 24,
  disposeResource: (shader) => shader.dispose(),
);

class GpuIterationPolicy {
  static const int webMaxGpuIterations = 160;
  static const int mobileMaxGpuIterations = 160;

  const GpuIterationPolicy._();

  static int effectiveGpuIterations({
    required int scaledIterations,
    required bool isWeb,
    required bool isMobile,
    required bool playwrightSmoke,
    required int playwrightSmokeMaxGpuIterations,
  }) {
    if (playwrightSmoke) {
      return math.min(
        scaledIterations,
        math.max(4, playwrightSmokeMaxGpuIterations),
      );
    }
    if (isWeb) {
      return math.min(scaledIterations, webMaxGpuIterations);
    }
    if (isMobile) {
      return math.min(scaledIterations, mobileMaxGpuIterations);
    }
    return scaledIterations;
  }
}

/// A widget that renders fractals using GPU-accelerated shaders.
///
/// [FractalRenderer] is the core rendering component of the app. It:
/// - Loads and compiles GLSL fragment shaders dynamically
/// - Renders fractals at 60 FPS using [CustomPainter]
/// - Handles gesture input (pan, zoom, rotate)
/// - Adapts to the current [FractalController] state
///
/// The renderer requires a [FractalController] to be available via Provider.
/// It automatically loads the appropriate shader when the module changes.
///
/// ## Gesture Support
///
/// - **Single-finger drag**: Pan (2D) or rotate (3D)
/// - **Pinch-to-zoom**: Smooth zoom with momentum/inertia
/// - **Two-finger rotation**: Rotate around Z-axis (3D fractals)
/// - **Double-tap**: Reset view to default
/// - **Long-press**: Show context menu
///
/// {@category Rendering}
///
/// Example:
/// ```dart
/// ChangeNotifierProvider.value(
///   value: myController,
///   child: FractalRenderer(
///     boundaryKey: _captureKey,
///     gesturesEnabled: true,
///   ),
/// )
/// ```
class FractalRenderer extends StatefulWidget {
  /// Freeze the current camera before capture, including a still-held drag.
  static void stopCameraMotion(GlobalKey boundary) {
    final renderer = boundary.currentContext
        ?.findAncestorStateOfType<_FractalRendererState>();
    if (renderer == null) return;
    renderer._stopGestureAnimationsForViewJump();
    // AbsorbPointer only prevents new gestures. End existing canvas pointers
    // without letting the scale recognizer launch another fling on cancel.
    renderer._velHistory.clear();
    for (final pointer in renderer._activePointers.keys) {
      GestureBinding.instance.cancelPointer(pointer);
    }
  }

  /// Current reusable shader cache health, exposed for diagnostics and tests.
  static ShaderCacheMetrics get shaderCacheMetrics =>
      _rendererShaderCache.metrics;

  /// Releases idle GPU shader instances after an OS low-memory notification.
  ///
  /// Instances leased by an actively painting renderer are retired when that
  /// renderer next releases them, never while they may still be on a canvas.
  static void clearShaderCacheForMemoryPressure() {
    _ShaderLoaderMixin.clearProgramCache();
    _rendererShaderCache.clear(ShaderCacheClearReason.memoryPressure);
  }

  /// Optional key for a [RepaintBoundary] that wraps the renderer.
  ///
  /// When provided, can be used to capture the rendered fractal
  /// as an image for export or thumbnail generation.
  final GlobalKey? boundaryKey;

  /// The viewer panel owns discrete taps; continuous input stays enabled.
  final VoidCallback? onPanelTap;

  /// Dismiss a keyframe editor on a single tap, but allow camera double taps.
  final VoidCallback? onCameraTap;

  /// Reserve an ordinary tap for revealing hidden chrome. Unlike an editor,
  /// this still allows the first tap of a deliberate camera double tap.
  final bool revealOnly;

  /// Whether a panel owns all discrete taps instead of canvas actions.
  bool get suppressCanvasTaps => onPanelTap != null;

  /// Whether gesture input (pan, zoom, rotate) is enabled.
  ///
  /// Set to false to display a non-interactive fractal view.
  /// Defaults to true.
  final bool gesturesEnabled;

  /// Callback for when controls should be opened.
  final VoidCallback? onOpenControls;

  /// Callback for when presets should be opened.
  final VoidCallback? onOpenPresets;

  /// Callback for when export should be opened.
  final VoidCallback? onOpenExport;

  /// Optional viewer reset action for the renderer's context menu.
  final VoidCallback? onResetView;

  /// One-shot callback for user corrections (mouse wheel, keyboard-triggered
  /// zoom, double-tap, etc).
  final VoidCallback? onUserInteraction;

  /// Called when the user starts a continuous gesture (drag/pinch).
  final VoidCallback? onUserInteractionStart;

  /// Called when the user ends a continuous gesture (drag/pinch).
  final VoidCallback? onUserInteractionEnd;

  /// Whether animation should advance. When false, the frame is frozen.
  final bool animationEnabled;

  /// Optional child override that keeps full gesture handling while
  /// replacing the visual renderer content.
  final Widget? overrideChild;
  final GestureTapUpCallback? onPlotTap;

  /// Optional render plan supplied by the viewer.
  ///
  /// When absent, the renderer computes the pure immediate decision itself.
  final RendererPlan? renderPlan;

  /// Whether to show renderer badges, readouts and module controls over the art.
  final bool showRendererIndicator;

  /// Top-start position of the status indicator, outside the capture boundary.
  final Offset? indicatorOffset;

  /// Screen-relative top of module action bars, including the safe inset.
  final double? overlayTop;

  /// Extra inset for an exact renderer's cell readout, outside the plot.
  ///
  /// The viewer supplies its safe area and tool geometry so the readout clears
  /// zoom buttons and the toolbar without moving the capture boundary.
  final EdgeInsets readoutClearance;

  /// Stable sink for the effective base-field state used by visible GPU frames.
  final FractalRenderSnapshotSink? renderSnapshotSink;

  /// Wall clock for gesture classification and missing source timestamps.
  /// Animation elapsed time and pointer source timestamps remain independent.
  /// Defaults to [DateTime.now]; injectable for deterministic input tests.
  final DateTime Function() gestureClock;

  /// Called each time a frame that draws the loaded shader is built. The
  /// viewer uses it to confirm the GPU finished such a frame.
  final VoidCallback? onShaderFrame;

  /// Creates a [FractalRenderer] widget.
  const FractalRenderer({
    Key? key,
    this.boundaryKey,
    this.gesturesEnabled = true,
    this.onPanelTap,
    this.revealOnly = false,
    this.onCameraTap,
    this.onOpenControls,
    this.onOpenPresets,
    this.onOpenExport,
    this.onResetView,
    this.onUserInteraction,
    this.onUserInteractionStart,
    this.onUserInteractionEnd,
    this.animationEnabled = true,
    this.overrideChild,
    this.onPlotTap,
    this.renderPlan,
    this.showRendererIndicator = true,
    this.indicatorOffset,
    this.overlayTop,
    this.readoutClearance = EdgeInsets.zero,
    this.renderSnapshotSink,
    this.gestureClock = DateTime.now,
    this.onShaderFrame,
  }) : super(key: key);

  @override
  State<FractalRenderer> createState() => _FractalRendererState();
}

class _FractalRendererState extends State<FractalRenderer>
    with
        TickerProviderStateMixin<FractalRenderer>,
        _GestureHandlerMixin,
        _ShaderLoaderMixin {
  static const PrecisionLadderPolicy _precisionLadderPolicy =
      PrecisionLadderPolicy();

  bool get _isAutomatedTest => RuntimeModeService.isAutomatedTest;

  bool get _usePlaceholderSurface =>
      RuntimeModeService.useRendererPlaceholderSurface;

  late AnimationController _animationController;
  final RendererPlanModuleResolver _moduleResolver =
      RendererPlanModuleResolver();

  // Frame metrics for sampled performance logging.
  int _gpuFrameCount = 0;
  DateTime? _gpuLastFrameAt;
  FractalController? _gestureController;
  String? _lastGestureModuleId;
  int _lastGestureViewJump = 0;
  final PaletteTransition _paletteTransition = PaletteTransition();
  bool _tickerSyncScheduled = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(days: 1),
      vsync: this,
    );
  }

  Future<void> _warmJuliaProgram(String asset) async {
    if (_ShaderLoaderMixin._programCache.containsKey(asset)) return;
    final epoch = _ShaderLoaderMixin._programLoadEpoch;
    final generation = epoch.capture();
    try {
      final program = await _loadProgramFromAsset(asset);
      if (epoch.isCurrent(generation)) {
        _storeProgramInCache(asset, program);
      }
    } catch (error) {
      // The normal loader owns retry and error UI if this asset is needed.
      AppLogger.instance.debug('gpu', 'Shader warmup failed', data: {
        'asset': asset,
        'error': error.toString(),
      });
    }
  }

  void _syncAnimationTicker({
    required FractalModule module,
    required FractalController controller,
    required bool paletteTransitionActive,
  }) {
    final shouldTick = !_isAutomatedTest &&
        RendererTickerPolicy.shouldTick(
          animationEnabled: widget.animationEnabled,
          moduleUsesTime: module.animationCapability ==
              FractalAnimationCapability.timeDriven,
          fluidEffectActive: controller.fluidModeEnabled,
          paletteTransitionActive: paletteTransitionActive,
          morphTransitionActive: controller.isMorphing,
        );
    if (shouldTick) {
      if (!_animationController.isAnimating) {
        _animationController.repeat();
      }
      return;
    }
    _stopAnimationTicker(reset: !widget.animationEnabled);
  }

  void _stopAnimationTicker({bool reset = false}) {
    if (_animationController.isAnimating) {
      _animationController.stop();
    }
    if (reset && _animationController.value != 0.0) {
      _animationController.value = 0.0;
    }
  }

  void _scheduleTickerSync({
    required FractalModule module,
    required FractalController controller,
  }) {
    if (_tickerSyncScheduled) return;
    _tickerSyncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tickerSyncScheduled = false;
      if (!mounted) return;
      _syncAnimationTicker(
        module: module,
        controller: controller,
        paletteTransitionActive: _paletteTransition.isActiveAt(DateTime.now()),
      );
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.read<FractalController>();
    if (_gestureController == controller) return;
    _gestureController?.removeListener(_handleControllerModuleChange);
    _gestureController = controller;
    _lastGestureModuleId = controller.module.id;
    _lastGestureViewJump = controller.viewJumpRevision;
    controller.addListener(_handleControllerModuleChange);
  }

  void _handleControllerModuleChange() {
    final controller = _gestureController;
    if (controller == null) return;
    final moduleId = controller.module.id;
    final viewJump = controller.viewJumpRevision;
    if (_lastGestureModuleId != null && _lastGestureModuleId != moduleId) {
      _stopGestureAnimations();
    } else if (viewJump != _lastGestureViewJump) {
      _stopGestureAnimationsForViewJump();
    }
    _lastGestureModuleId = moduleId;
    _lastGestureViewJump = viewJump;
  }

  @override
  void dispose() {
    _gestureController?.removeListener(_handleControllerModuleChange);
    _animationController.dispose();
    super.dispose();
  }

  /// Wraps [content] with gesture detection when [widget.gesturesEnabled] is
  /// true. The optional [onTapUp] callback is forwarded to [GestureDetector]
  /// for module-specific tap handling (e.g. julia_dual).
  Widget _wrapWithGestures(Widget content, {GestureTapUpCallback? onTapUp}) {
    if (!widget.gesturesEnabled) return content;
    final l10n = messagesOf(context);
    return Semantics(
      label: l10n.semanticFractalCanvas,
      image: true,
      child: Listener(
        onPointerDown: _onPointerDown,
        onPointerMove: _onPointerMove,
        onPointerHover: _onPointerHover,
        onPointerUp: _onPointerUp,
        onPointerCancel: _onPointerUp,
        onPointerSignal: _onPointerSignal,
        child: GestureDetector(
          onScaleStart: _onScaleStart,
          onScaleUpdate: _onScaleUpdate,
          onScaleEnd: _onScaleEnd,
          onDoubleTapDown: widget.suppressCanvasTaps ? null : _onDoubleTapDown,
          onDoubleTap: widget.suppressCanvasTaps ? null : _onDoubleTapGesture,
          onLongPressStart: widget.suppressCanvasTaps ? null : _onLongPress,
          onSecondaryTapUp: widget.suppressCanvasTaps ? null : _onSecondaryTap,
          // Also handle semantic activation (no raw pointer events on web).
          onTap: widget.onPanelTap ?? widget.onCameraTap,
          // Don't register a tap recognizer on the revealing down. The viewer
          // can rebuild with visible chrome before this pointer is released.
          onTapUp: widget.revealOnly ||
                  widget.suppressCanvasTaps ||
                  widget.onCameraTap != null
              ? null
              : onTapUp,
          child: content,
        ),
      ),
    );
  }

  Widget _withRendererIndicator({
    required Widget child,
    required String mode,
    required bool highPrecisionActive,
  }) {
    if (!widget.showRendererIndicator || !highPrecisionActive) return child;

    return Stack(
      children: [
        Positioned.fill(child: child),
        PositionedDirectional(
          start: widget.indicatorOffset?.dx ?? 12,
          top: widget.indicatorOffset?.dy ?? 12,
          end: widget.indicatorOffset == null ? null : 12,
          child: IgnorePointer(
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.white24),
                ),
                child: Text(
                  mode,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = messagesOf(context);
    final controller = context.watch<FractalController>();
    final module = controller.module;
    final showControls =
        widget.gesturesEnabled &&
        widget.showRendererIndicator &&
        !widget.revealOnly;

    const logPolarLimit = PrecisionLadderPolicy.mandelbrotLogPolarMaxZoom;
    final beyondLogPolarLimit =
        module.id == 'mandelbrot_log_polar_tessellation' &&
        controller.view.zoom > logPolarLimit;
    Widget logPolarFallback({Widget? preview}) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      // Never export the smaller, zoomed-out preview as the saved camera.
      widget.renderSnapshotSink?.snapshot = null;
      return _wrapWithGestures(
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (preview != null)
                Flexible(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 256,
                      maxHeight: 256,
                    ),
                    child: AspectRatio(aspectRatio: 1, child: preview),
                  ),
                ),
              Text(
                '${l10n.deepestZoom}: ${logPolarLimit.toInt()}×',
                textAlign: TextAlign.center,
              ),
              TextButton(
                onPressed: widget.gesturesEnabled && !widget.revealOnly
                    ? () {
                        _stopGestureAnimationsForViewJump();
                        widget.onUserInteraction?.call();
                        controller.updateView(
                          controller.view.copyWith(zoom: logPolarLimit),
                        );
                      }
                    : null,
                child: Text(l10n.navDockZoomOutTooltip),
              ),
            ],
          ),
        ),
      );
    }

    // The CPU override has no matching recurrence for this module. Show
    // the limit without substituting a synthetic image or loading a shader.
    if (beyondLogPolarLimit &&
        (widget.overrideChild != null ||
            widget.renderPlan?.precision.usesCpuRenderer == true ||
            _usePlaceholderSurface)) {
      return logPolarFallback();
    }

    if (module.id == 'julia_de' &&
        controller.view.zoom > FractalViewInputBounds.juliaDeMaxZoom) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      const limit = FractalViewInputBounds.juliaDeMaxZoom;
      return _wrapWithGestures(
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${l10n.deepestZoom}: ${limit.toInt()}×'),
              TextButton(
                onPressed: widget.revealOnly
                    ? null
                    : () => controller.updateZoom(limit),
                child: Text(l10n.navDockZoomOutTooltip),
              ),
            ],
          ),
        ),
      );
    }

    if (module.id == 'sle_trace') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return _wrapWithGestures(SleTraceView(
        params: controller.params,
        view: controller.view,
        boundaryKey: widget.boundaryKey,
        transparent: controller.transparentBackground,
        onReseed: showControls
            ? (seed) => controller.updateParam('seed', seed)
            : null,
      ));
    }

    if (module.id == 'fk_random_cluster') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return _wrapWithGestures(FkRandomClusterView(
        params: controller.params,
        view: controller.view,
        boundaryKey: widget.boundaryKey,
        transparent: controller.transparentBackground,
        interactive: showControls,
      ));
    }

    if (module.id == 'self_similar_measure') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return _wrapWithGestures(SelfSimilarMeasureView(
        params: controller.params,
        view: controller.view,
        boundaryKey: widget.boundaryKey,
        transparent: controller.transparentBackground,
        onRebuild: showControls ? controller.resetView : null,
      ));
    }

    if (module.id == 'poisson_voronoi_crossing') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return _wrapWithGestures(PoissonVoronoiCrossingView(
        indicatorOffset: widget.indicatorOffset,
        params: controller.params,
        view: controller.view,
        boundaryKey: widget.boundaryKey,
        transparent: controller.transparentBackground,
        interactive: showControls,
      ));
    }

    if (module.id == 'uniform_spanning_tree') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return UniformSpanningTreeView(
        showControls: showControls,
        clearance: widget.readoutClearance.copyWith(top: widget.indicatorOffset?.dy),
        params: controller.params,
        view: controller.view,
        boundaryKey: widget.boundaryKey,
        transparent: controller.transparentBackground,
        wrapCanvas: widget.gesturesEnabled
            ? (child, select) => _wrapWithGestures(child, onTapUp: select)
            : null,
      );
    }

    if (module.id == 'coupled_logistic_map_lattice' ||
        (module.shaderAsset == elementaryCaShader &&
            usesElementaryCaGrid(module.id, controller.params)) ||
        module.id == 'dla_3d' ||
        module.id == 'henon_recurrence') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      final state = FractalRenderState(
        params: controller.params,
        view: controller.view,
        transparentBackground: controller.transparentBackground,
      );
      widget.renderSnapshotSink?.snapshot = FractalRenderSnapshot(
        module: module,
        state: state,
        time: 0,
        glowEnabled: false,
        glowSigma: 0,
        glowIntensity: 0,
        kaleidoscopeEnabled: false,
        kaleidoscopeSectors: 1,
        kaleidoscopeMirror: false,
        kaleidoscopeRotation: 0,
        kaleidoscopeMirrorMode: 0,
      );
      if (module.id == 'dla_3d') {
        return _wrapWithGestures(Dla3DView(
          frame: DlaFrame(state),
          boundaryKey: widget.boundaryKey,
          readoutClearance: showControls
              ? widget.readoutClearance.copyWith(top: widget.indicatorOffset?.dy)
              : null,
        ));
      }
      if (module.id == 'henon_recurrence') {
        return _wrapWithGestures(HenonRecurrenceView(
          frame: HenonRecurrenceFrame(state),
          boundaryKey: widget.boundaryKey,
          readoutClearance: showControls
              ? widget.readoutClearance.copyWith(top: widget.indicatorOffset?.dy)
              : null,
        ));
      }
      return _wrapWithGestures(LatticeView(
        frame: latticeRasterFor(module, state)!,
        boundaryKey: widget.boundaryKey,
      ));
    }

    if (module.id == 'double_dimer') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return _wrapWithGestures(DoubleDimerView(
        params: controller.params,
        view: controller.view,
        boundaryKey: widget.boundaryKey,
        transparent: controller.transparentBackground,
        interactive: showControls,
      ));
    }

    if (module.id == feedbackLoopId) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      widget.renderSnapshotSink?.snapshot = null;
      return FeedbackLoopView(
        key: ValueKey((controller, controller.viewJumpRevision)),
        settings: feedbackLoopSettings(controller.params),
        boundaryKey: widget.boundaryKey,
        animationEnabled: widget.animationEnabled,
        interactive: widget.gesturesEnabled,
        showControls: showControls,
        overlayTop: widget.overlayTop,
        wrapCanvas: (child) => !widget.gesturesEnabled
            ? child
            : GestureDetector(
                onLongPressStart:
                    widget.suppressCanvasTaps ? null : _onLongPress,
                onSecondaryTapUp:
                    widget.suppressCanvasTaps ? null : _onSecondaryTap,
                child: child,
              ),
      );
    }

    // Exact fields must win over generic CPU/precision overrides as well.
    if (module.id == 'tesseract') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      return TesseractView(
        key: ObjectKey(controller),
        params: controller.params,
        boundaryKey: widget.boundaryKey,
      );
    }
    if (module.id == 'epicycles') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      return EpicyclesView(
        suppressCanvasTaps: widget.suppressCanvasTaps || widget.revealOnly,
        key: ObjectKey(controller),
        boundaryKey: widget.boundaryKey,
        params: controller.params,
        pathOptions: module.parameters.first.options,
        onCustomPath: () => controller.updateParam('path', epicyclesCustomPath),
        animationEnabled: widget.animationEnabled,
        interactive: widget.gesturesEnabled,
        showControls: showControls,
        overlayTop: widget.overlayTop,
        transparent: controller.transparentBackground,
      );
    }
    if (module.id == 'langton_ant') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      return LangtonAntView(
        key: ObjectKey(controller),
        boundaryKey: widget.boundaryKey,
        controller: controller,
        animationEnabled: widget.animationEnabled,
        controlsEnabled: widget.gesturesEnabled,
        showControls: showControls,
        overlayTop: widget.overlayTop,
        wrapCanvas: _wrapWithGestures,
      );
    }
    if (module.id == 'number_wall') {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      final mode = context.watch<RendererSettingsService?>()?.backendMode ??
          RendererBackendMode.auto;
      return _wrapWithGestures(
          NumberWallExactRenderer(
            suppressCanvasTaps: widget.suppressCanvasTaps || widget.revealOnly,
            boundaryKey: widget.boundaryKey,
            showIndicator: widget.showRendererIndicator,
            indicatorOffset: widget.indicatorOffset,
            readoutClearance: widget.readoutClearance,
            backendMode: mode == RendererBackendMode.auto &&
                    widget.renderPlan?.usesCpuRenderer == true
                ? RendererBackendMode.cpuOnly
                : mode,
          ),
          onTapUp: widget.onPlotTap);
    }

    if (widget.overrideChild != null) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      return _wrapWithGestures(widget.overrideChild!,
          onTapUp: widget.onPlotTap);
    }

    // Keep panel hit testing identical on the shader and test surfaces.
    final GestureTapUpCallback? panelTap = module.id == 'julia_dual'
        ? (details) => _onJuliaDualTap(details.localPosition, controller)
        : null;
    final trajectory = controller.view.trajectory;
    // Let shader-free trajectories and explicit CPU precision plans render in
    // widget tests; use a lightweight surface in place of GPU shaders.
    if (_usePlaceholderSurface &&
        trajectory == null &&
        widget.renderPlan?.precision.usesCpuRenderer != true) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      final content = RepaintBoundary(
        key: widget.boundaryKey,
        child: const SizedBox.expand(
          child: ColoredBox(
            key: Key('fractalTestSurface'),
            color: Colors.black,
          ),
        ),
      );
      return _wrapWithGestures(content, onTapUp: panelTap);
    }

    if (trajectory != null) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      final snapshotSink = widget.renderSnapshotSink;
      if (snapshotSink != null &&
          snapshotSink.trajectorySettingsKey != trajectory.cacheKey) {
        snapshotSink.trajectorySettingsKey = trajectory.cacheKey;
        snapshotSink.trajectoryGenerationDuration = null;
        snapshotSink.trajectoryCacheHit = null;
      }
      final state = FractalRenderState(
        params: controller.params,
        view: controller.view,
        transparentBackground: controller.transparentBackground,
      );
      widget.renderSnapshotSink?.snapshot = FractalRenderSnapshot.trajectory(controller, state);
      final orbit = AttractorTrajectoryCanvas(
        captureKey: widget.gesturesEnabled ? null : widget.boundaryKey,
        settings: trajectory,
        traceBands: state.params['traceBands'] as int? ?? 64,
        view: controller.view,
        colorScheme: (controller.params['colorScheme'] as num?)?.round() ?? 0,
        transparentBackground: controller.transparentBackground,
        glowEnabled: controller.glowEnabled,
        glowSigma: controller.glowSigma,
        glowIntensity: controller.glowIntensity,
        kaleidoscopeEnabled: controller.kaleidoscopeEnabled,
        kaleidoscopeSectors: controller.kaleidoscopeSectors,
        kaleidoscopeMirror: controller.kaleidoscopeMirror,
        kaleidoscopeRotation: controller.kaleidoscopeRotation,
        kaleidoscopeMirrorMode: controller.kaleidoscopeMirrorMode,
        onGenerationComplete: (elapsed, cacheHit) {
          if (snapshotSink == null) return;
          snapshotSink.trajectoryGenerationDuration = elapsed;
          snapshotSink.trajectoryCacheHit = cacheHit;
        },
      );
      final content = RepaintBoundary(
        key: widget.gesturesEnabled ? widget.boundaryKey : null,
        child: FluidWarpEffect(
          enabled: controller.fluidModeEnabled,
          strength: controller.fluidStrength,
          time: _animationController.value * 1000,
          touchPosition: _fluidPointerLocal,
          touchVelocity: _fluidPointerVelocity,
          secondaryTouchPosition: _fluidSecondaryPointer,
          secondaryTouchActive: _fluidSecondaryActive,
          touchActive: _fluidPointerActive,
          child: orbit,
        ),
      );
      return _wrapWithGestures(
        _withRendererIndicator(
          child: content,
          mode: l10n.rendererFiniteTrajectory,
          highPrecisionActive: true,
        ),
        onTapUp: widget.onPlotTap,
      );
    }

    final renderPlan = widget.renderPlan ??
        RendererPlan.gpu(
          _precisionLadderPolicy.decide(
            moduleId: module.id,
            dimension: module.dimension,
            zoom: controller.view.zoom,
            anchored: controller.view.deepAnchor != null,
            shortSidePixels: MediaQuery.sizeOf(context).shortestSide *
                MediaQuery.devicePixelRatioOf(context),
            power: (controller.params['power'] as num?)?.toDouble(),
            variation: controller.params['variation'],
          ),
        );
    final precisionDecision = renderPlan.precision;

    if (precisionDecision.usesCpuRenderer &&
        module.dimension == FractalDimension.twoD) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      final cpuContent = _withRendererIndicator(
        mode: l10n.rendererHighPrecision,
        highPrecisionActive: true,
        child: RepaintBoundary(
          key: widget.boundaryKey,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final dpr = kIsWeb
                  ? 1.0
                  : MediaQuery.of(context).devicePixelRatio.clamp(1.0, 2.0);
              // CPU renderer internal resolution:
              // - Preview/refine logic will further downscale while interacting.
              // - Web browsers already pay CanvasKit/compositor overhead; avoid
              //   high-DPI CPU fallbacks there.
              // - Keep a cap to avoid blowing up render cost on high-DPI screens.
              final scale =
                  math.min(dpr, 900 / constraints.biggest.longestSide);
              final w = (constraints.maxWidth * scale).round().clamp(1, 900);
              final h = (constraints.maxHeight * scale).round().clamp(1, 900);
              return CpuFractalRenderer(
                module: module,
                state: FractalRenderState(
                  params: controller.params,
                  view: controller.view,
                  transparentBackground: controller.transparentBackground,
                ),
                width: w,
                height: h,
              );
            },
          ),
        ),
      );
      return _wrapWithGestures(cpuContent);
    }

    final effectiveModule = _moduleResolver.resolve(
      plan: renderPlan,
      module: module,
    );

    // Check if we need to load a new shader. The previous module's snapshot
    // must not be replayed while this asset is loading; retaining the displayed
    // spectrum is truthful, but resubmitting stale pixels as current is not.
    if (_shaderAsset != effectiveModule.shaderAsset) {
      widget.renderSnapshotSink?.snapshot = null;
      _firstFrameLogged = false;
      if (!_loading) {
        _loadShader(effectiveModule.shaderAsset);
        // A cold precision switch otherwise replaces Ocean with a loading
        // screen for a frame. Warm the other program, not a second renderer.
        if (module.id == 'julia' && controller.params['colorScheme'] == 1) {
          unawaited(_warmJuliaProgram(effectiveModule is EscapeTimePerturbModule
              ? module.shaderAsset
              : EscapeTimePerturbModule.shaderPath));
        }
      }
    }

    // Show error if shader failed to load
    if (_shaderError != null) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      // The first recovery tap must not activate Retry or Go back.
      return IgnorePointer(
        ignoring: widget.revealOnly,
        child: _ShaderErrorDisplay(
          errorDetails: _shaderErrorDetails,
          errorType: _shaderError!,
          retryCount: _shaderRetryCount,
          maxRetries: _ShaderLoaderMixin._maxShaderRetries,
          onRetry: _retryShaderLoad,
          onGoBack: () => Navigator.of(context).maybePop(),
        ),
      );
    }

    // Wait for shader to load before rendering
    // This prevents race condition where shader is used before it's ready
    if (_program == null || _loading) {
      _stopAnimationTicker(reset: !widget.animationEnabled);
      final loading = widget.showRendererIndicator
          ? Center(
              child: FractalLoadingIndicator(
                size: 80,
                message: l10n.loadingShaders,
              ),
            )
          : const SizedBox.expand();
      // A pinch can switch precision shaders between the two fingers' moves.
      // Keep its recognizer mounted until the new program is ready.
      return _activePointers.isEmpty
          ? loading
          : _wrapWithGestures(loading, onTapUp: panelTap);
    }

    final controllerParams = controller.params;
    final controllerView = controller.view;
    final baseIterations =
        (controllerParams['iterations'] as num?)?.toInt() ?? 160;
    final deepJuliaDe =
        module.id == 'julia_de' &&
        controllerView.zoom >= FractalViewInputBounds.juliaDePrecisionZoom;
    final scaledIterations = deepJuliaDe
        ? baseIterations
        : _precisionLadderPolicy.scaledGpuIterations(
            baseIterations: baseIterations,
            zoom: beyondLogPolarLimit ? logPolarLimit : controllerView.zoom,
            renderPath: renderPlan.precision.renderPath,
          );
    final effectiveIterations = module.id == 'fibonacci_complex_julia'
        ? baseIterations.clamp(1, 45)
        : GpuIterationPolicy.effectiveGpuIterations(
            scaledIterations: scaledIterations,
            isWeb: kIsWeb,
            isMobile: !kIsWeb &&
                (defaultTargetPlatform == TargetPlatform.android ||
                    defaultTargetPlatform == TargetPlatform.iOS),
            playwrightSmoke: RuntimeModeService.playwrightCatalogSmoke,
            playwrightSmokeMaxGpuIterations:
                RuntimeModeService.playwrightCatalogSmokeMaxGpuIterations,
          );
    // At 1e60 a shared Julia two-cycle can take >160 steps just to
    // amplify a pixel. Retain the preset budget on the anchored path.
    final anchoredJulia = controllerView.isDeepZoom &&
        kJuliaVariantSpecs[module.id]?.binary64Opening == true;
    final gpuParams = Map<String, Object>.from(controllerParams)
      ..['iterations'] = anchoredJulia
          ? math.max(baseIterations, effectiveIterations)
          : effectiveIterations;
    if (beyondLogPolarLimit) {
      widget.onShaderFrame?.call();
      return logPolarFallback(
        preview: CustomPaint(
          painter: FractalCanvas(
            module: module,
            state: FractalRenderState(
              params: gpuParams,
              view: controllerView.copyWith(zoom: logPolarLimit),
              transparentBackground: controller.transparentBackground,
            ),
            time: 0,
            shader: _currentFragmentShader(_program!),
          ),
        ),
      );
    }
    final truncatedJuliaDe = deepJuliaDe && effectiveIterations < baseIterations;
    if (truncatedJuliaDe) {
      gpuParams['juliaDePreview'] = true;
    }
    var hasColorParam = false;
    var colorMin = 0.0;
    var colorMax = 0.0;
    for (final param in module.parameters) {
      if (param.id == 'colorScheme') {
        hasColorParam = true;
        colorMin = param.min;
        colorMax = param.max;
        break;
      }
    }

    final paletteTransitionActive = hasColorParam &&
        widget.animationEnabled &&
        (_paletteTransition.wouldAnimateTo(controllerParams['colorScheme']) ||
            _paletteTransition.isActiveAt(DateTime.now()));
    _syncAnimationTicker(
      module: module,
      controller: controller,
      paletteTransitionActive: paletteTransitionActive,
    );

    final staticRenderState = hasColorParam
        ? null
        : FractalRenderState(
            params: gpuParams,
            view: controllerView,
            transparentBackground: controller.transparentBackground,
          );

    // Create the base fractal content. Keep stable controller-derived values
    // outside the animation tick closure; render-only palette lerp is per frame.
    FractalRenderState? captureState;
    // Camera gestures rebuild the static tree directly. Only install the
    // animation and warp widgets when an effect actually needs them.
    final staticTree = module.id == 'sculpture_branching_tree' &&
        !_animationController.isAnimating &&
        !controller.fluidModeEnabled;
    Widget buildFrame(BuildContext context, Widget? child) {
      final now = DateTime.now();
      widget.onShaderFrame?.call();
      if (!_firstFrameLogged) {
        _firstFrameLogged = true;
        final dt =
            now.difference(_shaderLoadStartedAt ?? now).inMilliseconds;
        if (kDebugMode) {
          AppLogger.instance.debug('perf', 'gpu_first_frame', data: {
            'first_frame_ms': dt,
            'module': controller.module.id,
            'backend': 'gpu',
          });
        }
        if (RuntimeModeService.playwrightCatalogSmoke) {
          print(
              'PLAYWRIGHT_CATALOG_SMOKE_FIRST_FRAME:${controller.module.id}');
        }
      }

      // Sampled frame-time logging: measure and log every 10th GPU frame.
      _gpuFrameCount++;
      final prev = _gpuLastFrameAt;
      _gpuLastFrameAt = now;
      if (kDebugMode && _gpuFrameCount % 60 == 0 && prev != null) {
        final frameMs = now.difference(prev).inMicroseconds / 1000.0;
        AppLogger.instance.debug('perf', 'gpu_frame', data: {
          'frame_ms': frameMs.toStringAsFixed(2),
          'frame': _gpuFrameCount,
          'module': controller.module.id,
        });
      }

      final renderState = staticRenderState ??
          FractalRenderState(
            params: Map<String, Object>.from(gpuParams)
              ..['colorScheme'] = _paletteTransition.valueFor(
                target: controllerParams['colorScheme'],
                now: now,
                min: colorMin,
                max: colorMax,
                animate: widget.animationEnabled && !_isAutomatedTest,
              ),
            view: controllerView,
            transparentBackground: controller.transparentBackground,
          );

      if (paletteTransitionActive &&
          !_paletteTransition.isActiveAt(now) &&
          !_paletteTransition.wouldAnimateTo(
            controllerParams['colorScheme'],
          )) {
        _scheduleTickerSync(module: module, controller: controller);
      }

      captureState = renderState;
      final frameTime = _animationController.value * 1000.0;
      final snapshotSink = widget.renderSnapshotSink;
      if (snapshotSink != null) {
        snapshotSink.snapshot = FractalRenderSnapshot(
          module: effectiveModule,
          state: renderState,
          time: frameTime,
          glowEnabled: controller.glowEnabled,
          glowSigma: controller.glowSigma,
          glowIntensity: controller.glowIntensity,
          kaleidoscopeEnabled: controller.kaleidoscopeEnabled,
          kaleidoscopeSectors: controller.kaleidoscopeSectors,
          kaleidoscopeMirror: controller.kaleidoscopeMirror,
          kaleidoscopeRotation: controller.kaleidoscopeRotation,
          kaleidoscopeMirrorMode: controller.kaleidoscopeMirrorMode,
        );
      }
      final paint = CustomPaint(
        painter: FractalCanvas(
          module: effectiveModule,
          state: renderState,
          time: frameTime,
          shader: _currentFragmentShader(_program!),
          glowEnabled: controller.glowEnabled,
          glowSigma: controller.glowSigma,
          glowIntensity: controller.glowIntensity,
          kaleidoscopeEnabled: controller.kaleidoscopeEnabled,
          kaleidoscopeSectors: controller.kaleidoscopeSectors,
          kaleidoscopeMirror: controller.kaleidoscopeMirror,
          kaleidoscopeRotation: controller.kaleidoscopeRotation,
          kaleidoscopeMirrorMode: controller.kaleidoscopeMirrorMode,
        ),
        size: staticTree ? Size.infinite : Size.zero,
        child: staticTree ? null : const SizedBox.shrink(),
      );

      if (staticTree) return paint;
      return FluidWarpEffect(
        enabled: controller.fluidModeEnabled,
        strength: controller.fluidStrength,
        time: frameTime,
        touchPosition: _fluidPointerLocal,
        touchVelocity: _fluidPointerVelocity,
        secondaryTouchPosition: _fluidSecondaryPointer,
        secondaryTouchActive: _fluidSecondaryActive,
        touchActive: _fluidPointerActive,
        child: paint,
      );
    }

    Widget fractalContent = staticTree
        ? buildFrame(context, null)
        : SizedBox.expand(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: buildFrame,
            ),
          );

    // Wrap with morph transition effect
    if (controller.isMorphing) {
      fractalContent = FractalMorphTransition(
        currentFractalType: controller.module.id,
        child: fractalContent,
      );
    }

    final content = _withRendererIndicator(
      // A budget-limited Julia preview cannot refine on the CPU. Show
      // how much of the saved orbit was actually computed.
      mode: truncatedJuliaDe
          ? '${l10n.rendererDeepPreview} · ${l10n.paramIterations}: '
              '$effectiveIterations/$baseIterations'
          : deepJuliaDe
              ? l10n.rendererDeepPreview
              : precisionDecision.localizedStatus(l10n),
      highPrecisionActive: deepJuliaDe || precisionDecision.usesExtendedGpu,
      child: effectiveModule is EscapeTimePerturbModule
          ? _ExactOrbitBoundary(
              key: widget.boundaryKey,
              module: effectiveModule,
              readState: () => captureState!,
              child: fractalContent,
            )
          : RepaintBoundary(key: widget.boundaryKey, child: fractalContent),
    );

    return _wrapWithGestures(content, onTapUp: panelTap);
  }
}

// The normal image and video exporters capture this boundary, not the
// offscreen shader backend. Wait for the exact reference *and* its paint.
class _ExactOrbitBoundary extends RepaintBoundary {
  const _ExactOrbitBoundary({
    super.key,
    required super.child,
    required this.module,
    required this.readState,
  });

  final EscapeTimePerturbModule module;
  final FractalRenderState Function() readState;

  @override
  _RenderExactOrbitBoundary createRenderObject(BuildContext context) =>
      _RenderExactOrbitBoundary(module, readState);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderExactOrbitBoundary renderObject,
  ) {
    renderObject
      ..module = module
      ..readState = readState;
  }
}

class _RenderExactOrbitBoundary extends RenderRepaintBoundary {
  _RenderExactOrbitBoundary(this.module, this.readState);

  EscapeTimePerturbModule module;
  FractalRenderState Function() readState;

  @override
  Future<ui.Image> toImage({double pixelRatio = 1}) async {
    await module.exactOrbitReady(readState());
    await WidgetsBinding.instance.endOfFrame;
    if (!attached || !module.hasExactOrbit(readState())) {
      throw StateError(
        'Perturbation view changed before capture; retry export',
      );
    }
    return super.toImage(pixelRatio: pixelRatio);
  }
}
