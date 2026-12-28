import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/modules/fractals/elementary_ca.dart';
import 'package:flutter_fractals/core/models/attractor_trajectory_settings.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/number_wall_model.dart';
import 'package:flutter_fractals/core/modules/fractals/number_wall_frame.dart';
import 'package:flutter_fractals/core/modules/fractals/langton_ant_frame.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/burning_ship_degrees.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/diagnostics/test_logger.dart';
import 'package:flutter_fractals/core/controllers/state/fractal_controller_snapshots.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_effect_input_bounds.dart';
import 'package:flutter_fractals/core/controllers/state/fractal_kaleidoscope_state.dart';
import 'package:flutter_fractals/core/controllers/params/fractal_param_randomizer.dart';
import 'package:flutter_fractals/core/controllers/params/fractal_param_value_normalizer.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/controllers/input/looper_camera_sampler.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:vector_math/vector_math_64.dart';

/// Manages the state of fractal rendering and user interactions.
///
/// [FractalController] is the central state manager for the fractal viewer.
/// It handles:
/// - **Module selection**: Switching between fractal types
/// - **Parameter updates**: Modifying fractal settings with validation
/// - **View transformations**: Pan, zoom, and rotation
/// - **Preset management**: Applying and randomizing configurations
///
/// This controller uses [ChangeNotifier] for reactive updates and is
/// typically provided via the Provider package.
///
/// {@category State Management}
///
/// Example usage:
/// ```dart
/// final controller = FractalController(registry);
///
/// // Switch fractal type
/// controller.selectModule(registry.byId('julia'));
///
/// // Update a parameter
/// controller.updateParam('iterations', 150);
///
/// // Apply a preset
/// controller.applyPreset(myPreset);
///
/// // Reset to defaults
/// controller.resetSession();
/// ```
class FractalController extends ChangeNotifier {
  static const _curated2DIds = {
    'mandelbrot', 'burning_ship', 'newton_z3', 'threeply',
  };

  // Whole-shape framing, independent of the curated opening presets.
  static const _wholeShapeBounds = {
    'druid': Rect.fromLTRB(-1, -1.45, 1, 1.45),
    'multijulia5': Rect.fromLTRB(-1.8, -1.8, 1.8, 1.8),
    'multijulia11': Rect.fromLTRB(-1.8, -1.8, 1.8, 1.8),
    'f0146_basilica_julia': Rect.fromLTRB(-1.62, -1.62, 1.62, 1.62),
    'buffalo_power6': Rect.fromLTRB(-1.63, -1.62, 1.17, 1.18),
    'mandelbrot': Rect.fromLTRB(-2.5, -1.25, 1, 1.25),
    'celtic_power5': Rect.fromLTRB(-1.2, -1.1, 0.64, 1.1),
    'celtic_power7': Rect.fromLTRB(-1.15, -1.13, 0.71, 1.13),
    'heart_julia': Rect.fromLTRB(-1.33, -0.92, 1.1, 0.92),
    // Folding preserves magnitude. For the default c, 1.1^6 - |c| > 1.1.
    'celtic_power6_julia': Rect.fromLTRB(-1.1, -1.1, 1.1, 1.1),
    // Conjugation preserves magnitude. For the default c, 1.1^6 - |c| > 1.1.
    'tricorn_power6_julia': Rect.fromLTRB(-1.1, -1.1, 1.1, 1.1),
    'magnet1_julia': Rect.fromLTRB(-4.5, -4.4, 2.2, 4.4),
    'magnet2_julia': Rect.fromLTRB(-9.8, -9.4, 5.1, 9.7),
    // sec(0²) + c = 1 + c. With bailout 4 the set lies in |1 + c| ≤ 4.
    'f0513_sec_z_c': Rect.fromLTRB(-5, -4, 3, 4),
  };

  /// Plane bounds for framing a whole set, when defined for [moduleId].
  static Rect? wholeShapeBoundsFor(String moduleId) =>
      _wholeShapeBounds[moduleId];

  bool _notificationsSuppressed = false;

  void runWithoutNotifications(VoidCallback mutation) {
    final wasSuppressed = _notificationsSuppressed;
    _notificationsSuppressed = true;
    try {
      mutation();
    } finally {
      _notificationsSuppressed = wasSuppressed;
    }
  }

  @override
  void notifyListeners() {
    // A power edit (including a randomization frame) can end deep eligibility.
    if (_view.zoom > maxZoom) {
      _view = _normalizeView(_view);
      _lastAdaptiveZoom = _view.zoom;
    }
    if (!_notificationsSuppressed) super.notifyListeners();
  }

  static const bool _adaptiveIterationsEnabled = bool.fromEnvironment(
    'ADAPTIVE_ITERATIONS',
    defaultValue: true,
  );
  static const int _adaptiveIterationsMinStep = 8;
  static const double _adaptiveZoomEpsilon = 1.01;

  // Test mode detection - skip timer-based animations in automated tests.
  bool get _isTest => RuntimeModeService.isAutomatedTest;

  /// The module registry containing all available fractal types.
  final ModuleRegistry registry;

  final TestLogger? _logger;
  late FractalModule _module;
  Map<String, Object> _params = {};
  FractalViewState _view = FractalViewState.initial();
  int _viewJumpRevision = 0;
  bool _transparentBackground = false;
  bool _rotationLocked = false;
  bool _glowEnabled = false;
  double _glowSigma = 1.0; // blur radius multiplier: 1.0 = standard
  double _glowIntensity = 0.35; // opacity of glow layer
  bool _fluidModeEnabled = false;
  double _fluidStrength = 1.0;

  // Animation state
  bool _isMorphing = false;
  double _morphProgress = 1.0;
  String? _previousModuleId;
  Timer? _morphTimer;
  Timer? _paramLerpTimer;
  // Mutable target of the running parameter animation; null when idle.
  Map<String, Object>? _paramLerpTarget;
  FractalViewState? _viewLerpTarget;
  double _lastAdaptiveZoom = 1.0;
  Object? _batchRestoreOwner;
  int _numberWallIngressGeneration = 0;
  NumberWallFrame? _numberWallFrame;
  NumberWallFrame? _numberWallRandomizeUndo;
  bool get canUndoNumberWallRandomization =>
      _module.id == 'number_wall' && _numberWallRandomizeUndo != null;
  Map<String, Object>? _numberWallCandidateParams;
  NumberWallGrid? get numberWallGrid => _numberWallFrame?.grid;
  bool _numberWallPending = false;
  bool get numberWallPending => _numberWallPending;
  NumberWallPrimeStatus? _numberWallStatus;
  NumberWallPrimeStatus? get numberWallStatus => _numberWallStatus;

  /// Invalidate work when the view is reset, hidden, navigated away or frozen.
  void cancelNumberWallRequest() {
    _numberWallIngressGeneration++;
    _numberWallCandidateParams = null;
    if (!_numberWallPending) return;
    _numberWallPending = false;
    _numberWallStatus = NumberWallPrimeStatus.cancelled;
    notifyListeners();
  }

  // Publish cancellation with the edit's final notification, not an
  // intermediate old-state notification. Commit callbacks run after pending
  // clears, so replayed visual flags cannot cancel their own certified frame.
  void _cancelPendingNumberWallRequestForEdit() {
    if (_numberWallPending) {
      runWithoutNotifications(cancelNumberWallRequest);
    }
  }

  /// Creates a new [FractalController] with the given [registry].
  ///
  /// Optionally accepts a [logger] for test instrumentation.
  /// Initializes with the first module in the registry.
  FractalController(this.registry, {TestLogger? logger}) : _logger = logger {
    deepZoomBackend.addListener(_backendChanged);
    _module = registry.modules.first;
    _applyPreset(_module.defaultPreset);
    _applyKaleidoscopeModulePolicy(_module.id);
    _lastAdaptiveZoom = _view.zoom;
  }

  /// Set by the viewer while the active GPU backend is healthy.
  final deepZoomBackend = ValueNotifier<bool>(false);

  /// The viewer may need to leave automatic CPU precision mode when a saved
  /// camera also changes the module or its recurrence.
  VoidCallback? prepareDeepZoomRestore;

  /// Current input ceiling, shared by gestures and programmatic moves.
  double get maxZoom => _maxZoomForBackend(deepZoomBackend.value);

  double _maxZoomForBackend(bool healthyGpu) =>
      FractalViewInputBounds.maxZoomFor(
        moduleId: _module.id,
        params: _params,
        deepZoomBackend: healthyGpu,
      );

  void _backendChanged() {
    if (_view.zoom > maxZoom) updateZoom(maxZoom);
  }

  /// Whether a module morph transition is in progress.
  bool get isMorphing => _isMorphing;

  /// Progress of the current morph transition (0.0 to 1.0).
  double get morphProgress => _morphProgress;

  /// The previous module ID during a morph transition.
  String? get previousModuleId => _previousModuleId;

  /// The currently selected fractal module.
  ///
  /// Determines which fractal type is being rendered and
  /// what parameters are available.
  FractalModule get module => _module;

  /// Current parameter values keyed by parameter ID.
  ///
  /// These are passed to the shader each frame via [FractalRenderState].
  /// Public reads receive a read-only snapshot; use [updateParam] to mutate.
  Map<String, Object> get params => snapshotFractalControllerParams(_params);

  /// Increases when the view jumps to a new target that is not a gesture
  /// step: reset, preset view or loaded state. Renderers stop leftover
  /// gesture motion when it changes, so the target is not overwritten.
  int get viewJumpRevision => _viewJumpRevision;

  /// Current view state (pan, zoom, rotation).
  ///
  /// Updated by gesture handlers and preset application.
  /// Public reads receive cloned vectors; use view update methods to mutate.
  FractalViewState get view => snapshotFractalControllerView(_view);

  /// Whether the fractal should render with a transparent background.
  ///
  /// Used for transparent PNG export.
  bool get transparentBackground => _transparentBackground;

  /// Whether gesture-based rotation is locked.
  bool get rotationLocked => _rotationLocked;

  bool get glowEnabled => _glowEnabled;
  double get glowSigma => _glowSigma;
  double get glowIntensity => _glowIntensity;
  bool get fluidModeEnabled => _fluidModeEnabled;
  double get fluidStrength => _fluidStrength;

  // Kaleidoscope state
  bool _kaleidoscopeEnabled = false;
  int _kaleidoscopeSectors = 8;
  bool _kaleidoscopeMirror = true;
  double _kaleidoscopeRotation = 0.0;
  int _kaleidoscopeMirrorMode =
      0; // 0=alternado, 1=doble, 2=triple, 3=sin espejo
  FractalKaleidoscopeState? _kaleidoscopeRestoreAfterForcedModule;

  /// Dedicated modules allow configuration but never disable the effect.
  bool get kaleidoscopeForced =>
      FractalKaleidoscopeModulePolicy.isForcedModuleId(_module.id);

  bool get kaleidoscopeEnabled => _kaleidoscopeEnabled;
  int get kaleidoscopeSectors => _kaleidoscopeSectors;
  bool get kaleidoscopeMirror => _kaleidoscopeMirror;
  double get kaleidoscopeRotation => _kaleidoscopeRotation;
  int get kaleidoscopeMirrorMode => _kaleidoscopeMirrorMode;

  void setKaleidoscopeEnabled(bool enabled) {
    // Force enabled for kaleidoscope modules.
    if (kaleidoscopeForced) {
      enabled = true;
    }
    if (_kaleidoscopeEnabled != enabled) {
      _cancelPendingNumberWallRequestForEdit();
      _kaleidoscopeEnabled = enabled;
      notifyListeners();
      _logChange('stateChange', 'kaleidoscopeEnabled',
          enabled ? 'Kaleidoscope enabled' : 'Kaleidoscope disabled',
          metadata: {'enabled': enabled});
    }
  }

  void setKaleidoscopeSectors(int sectors) {
    // Preserve the controls' even-sector contract. Reflections affect artwork
    // inside each sector; the renderer keeps destination wedges fixed.
    final clamped = sectors.clamp(4, 16);
    final even = clamped - (clamped % 2);
    if (_kaleidoscopeSectors != even) {
      _cancelPendingNumberWallRequestForEdit();
      _kaleidoscopeSectors = even;
      notifyListeners();
      _logChange(
          'stateChange', 'kaleidoscopeSectors', 'Kaleidoscope sectors updated',
          metadata: {'sectors': even});
    }
  }

  void setKaleidoscopeMirror(bool mirror) {
    if (_kaleidoscopeMirror != mirror) {
      _cancelPendingNumberWallRequestForEdit();
      _kaleidoscopeMirror = mirror;
      notifyListeners();
      _logChange(
          'stateChange', 'kaleidoscopeMirror', 'Kaleidoscope mirror updated',
          metadata: {'mirror': mirror});
    }
  }

  void setKaleidoscopeMirrorMode(int mode) {
    final clamped = mode.clamp(0, 3);
    if (_kaleidoscopeMirrorMode != clamped) {
      _cancelPendingNumberWallRequestForEdit();
      _kaleidoscopeMirrorMode = clamped;
      notifyListeners();
      _logChange('stateChange', 'kaleidoscopeMirrorMode',
          'Kaleidoscope mirror mode updated',
          metadata: {'mode': clamped});
    }
  }

  void setKaleidoscopeRotation(double rotation) {
    final normalized = FractalEffectInputBounds.normalizeKaleidoscopeRotation(
      candidate: rotation,
      current: _kaleidoscopeRotation,
    );
    if (_kaleidoscopeRotation != normalized) {
      _cancelPendingNumberWallRequestForEdit();
      _kaleidoscopeRotation = normalized;
      notifyListeners();
      _logChange('stateChange', 'kaleidoscopeRotation',
          'Kaleidoscope rotation updated',
          metadata: {'rotation': normalized});
    }
  }

  FractalKaleidoscopeState get _kaleidoscopeState => FractalKaleidoscopeState(
        enabled: _kaleidoscopeEnabled,
        sectors: _kaleidoscopeSectors,
        mirror: _kaleidoscopeMirror,
        rotation: _kaleidoscopeRotation,
        mirrorMode: _kaleidoscopeMirrorMode,
      );

  void _setKaleidoscopeState(FractalKaleidoscopeState state) {
    _kaleidoscopeEnabled = state.enabled;
    _kaleidoscopeSectors = state.sectors;
    _kaleidoscopeMirror = state.mirror;
    _kaleidoscopeRotation = state.rotation;
    _kaleidoscopeMirrorMode = state.mirrorMode;
  }

  void _applyKaleidoscopeModulePolicy(String moduleId) {
    final transition = FractalKaleidoscopeModulePolicy.transitionForModule(
      moduleId: moduleId,
      current: _kaleidoscopeState,
      restoreAfterForcedModule: _kaleidoscopeRestoreAfterForcedModule,
    );
    _setKaleidoscopeState(transition.effective);
    _kaleidoscopeRestoreAfterForcedModule = transition.restoreAfterForcedModule;
  }

  // Validate external controls before normalizing or committing anything.
  // The renderer may subsequently scale its own iteration budget for zoom.
  static void _validateEllipticParams(
      FractalModule module, Map<String, Object> params) {
    if (module.id != 'f0534_weierstrass_elliptic') return;
    for (final p in module.parameters) {
      final value = params[p.id];
      if (value != null && normalizeFractalParamValue(p, value) != value) {
        final range = p.type == FractalParamType.float
            ? '[${p.min}, ${p.max}]'
            : '{${p.min.toInt()}, …, ${p.max.toInt()}}';
        throw FormatException('${module.id}: ${p.id} ∈ $range');
      }
    }
  }

  /// Switches to a different fractal module.
  ///
  /// The [module] must be a valid module from the registry.
  /// Applies the module's default preset after switching. Values in
  /// [initialParams] replace preset values before listeners are notified, so a
  /// renderer never observes a partially configured module.
  /// Triggers a smooth morph transition animation.
  ///
  /// No-op if [module] is already the current module, unless [resetView] is true.
  void selectModule(
    FractalModule module, {
    bool animate = true,
    bool resetView = false,
    Map<String, Object> initialParams = const {},
  }) {
    _validateEllipticParams(module, initialParams);
    if (burningShipDegrees[module.id] case final power?) {
      cancelParamAnimation();
      cancelNumberWallRequest();
      final previousId = _module.id;
      _numberWallStatus = null;
      runWithoutNotifications(() => _commitLoadedState(
            module: registry.byId('burning_ship'),
            params: {
              ...module.defaultPreset.params,
              'power': power,
              ...initialParams
            },
            view: burningShipDegreeView(module.id, module.defaultPreset.view),
            transparentBackground: _transparentBackground,
            animateModule: false,
          ));
      if (animate && previousId != _module.id) {
        _startMorphTransition(previousId);
      }
      notifyListeners();
      return;
    }
    cancelNumberWallRequest();
    cancelParamAnimation();
    if (module.id == 'number_wall') {
      if (_module.id != module.id && initialParams.isEmpty) {
        _module = module;
        _numberWallFrame = null;
        _applyPreset(module.defaultPreset);
      }
      unawaited(loadState(
        module: module,
        params: {...module.defaultPreset.params, ...initialParams},
        view: resetView ? module.defaultPreset.view : _view,
        transparentBackground: _transparentBackground,
        animateModule: false,
      ));
      return;
    }
    _numberWallStatus = null;
    _numberWallRandomizeUndo = null;
    if (_module.id == module.id) {
      if (resetView) {
        this.resetView();
      }
      return;
    }

    _numberWallIngressGeneration++;
    final previousId = _module.id;
    _module = module;
    _applyPreset(module.defaultPreset, paramOverrides: initialParams);
    if (resetView) {
      _resetViewState();
    }

    if (animate) {
      _startMorphTransition(previousId);
    }

    _applyKaleidoscopeModulePolicy(module.id);

    notifyListeners();
    _logChange('stateChange', 'moduleSwitch', 'Switched to ${module.id}');
  }

  /// Starts a morph transition animation between fractal types.
  void _startMorphTransition(String fromModuleId) {
    // Skip timer-based animations in test mode
    if (_isTest) {
      _morphProgress = 1.0;
      _isMorphing = false;
      return;
    }

    _previousModuleId = fromModuleId;
    _isMorphing = true;
    _morphProgress = 0.0;

    HapticFeedback.lightImpact();

    _morphTimer?.cancel();

    const duration = Duration(milliseconds: 600);
    const fps = 60;
    final steps = (duration.inMilliseconds / (1000 / fps)).round();
    var step = 0;

    _morphTimer = Timer.periodic(
      Duration(milliseconds: 1000 ~/ fps),
      (timer) {
        step++;
        // Use ease-out cubic curve
        final t = step / steps;
        _morphProgress = 1.0 - pow(1.0 - t, 3);
        notifyListeners();

        if (step >= steps) {
          timer.cancel();
          _morphProgress = 1.0;
          _isMorphing = false;
          _previousModuleId = null;
          notifyListeners();
        }
      },
    );
  }

  /// Updates a single fractal parameter.
  ///
  /// The [id] must match a parameter defined in the current module.
  /// The [value] is automatically clamped to the parameter's valid range.
  ///
  /// Example:
  /// ```dart
  /// controller.updateParam('iterations', 200);
  /// controller.updateParam('colorScheme', 2);
  /// ```
  void updateParam(String id, Object value) {
    if (_module.id == 'f0534_weierstrass_elliptic') {
      _validateEllipticParams(_module, {id: value});
    }
    if (_module.id == 'number_wall') {
      if (id == 'prime') return;
      final schema = _findParam(id);
      if (schema == null) return;
      if (_numberWallFrame != null &&
          const {
            'colorMode',
            'colorScheme',
            'foregroundColor',
            'zeroColor',
            'backgroundColor',
            'showGrid',
            'randomizeModulus',
            'randomSeed'
          }.contains(id)) {
        cancelNumberWallRequest();
        _params = {..._params, id: normalizeFractalParamValue(schema, value)};
        _numberWallFrame =
            NumberWallFrame(Map.unmodifiable(_params), _numberWallFrame!.grid);
        notifyListeners();
        return;
      }
      final next = {
        ...(_numberWallCandidateParams ?? _params),
        // A non-prime edit cancels certification of any uncommitted modulus.
        'prime': _params['prime']!,
        id: normalizeFractalParamValue(schema, value),
      };
      if (id == 'rows') {
        next['columnStart'] = max((next['rows'] as num).toInt() - 1,
            (next['columnStart'] as num).toInt());
      }
      unawaited(loadState(
          module: _module,
          params: next,
          view: _view,
          transparentBackground: _transparentBackground));
      return;
    }
    final schema = _findParam(id);
    if (schema == null ||
        (schema.type == FractalParamType.turnRule &&
            normalizeLangtonAntRule(value) == null)) {
      return;
    }
    _cancelPendingNumberWallRequestForEdit();
    cancelParamAnimation();
    _params = Map<String, Object>.from(_params);
    _params[id] = normalizeFractalParamValue(schema, value);
    notifyListeners();
    _logChange('stateChange', 'paramUpdate', 'Updated $id',
        metadata: {'value': value.toString()});
  }

  /// Applies a preset, setting all parameters and view state.
  ///
  /// The [preset] should match the current module (by moduleId).
  /// Missing parameters use module defaults, except that the reframed 2D
  /// pilots retain the original palette fallback for partial saves.
  Future<void> applyPreset(FractalPreset preset) async {
    cancelParamAnimation();
    if (preset.moduleId == 'number_wall') {
      await loadState(
          module: registry.byId(preset.moduleId),
          params: preset.params,
          view: preset.view,
          transparentBackground: _transparentBackground);
      return;
    }
    cancelNumberWallRequest();
    if (burningShipDegrees[preset.moduleId] case final power?) {
      _module = registry.byId('burning_ship');
      _applyPreset(preset.copyWith(
        moduleId: 'burning_ship',
        // Retired degree modules keep their own missing-palette fallback.
        params: {'power': power, 'colorScheme': 0, ...preset.params},
        view: burningShipDegreeView(preset.moduleId, preset.view),
      ));
      _applyKaleidoscopeModulePolicy(_module.id);
    } else {
      _applyPreset(preset);
    }
    notifyListeners();
    _logChange('stateChange', 'presetApply', 'Applied preset ${preset.name}');
  }

  Future<NumberWallPrimeStatus> applyNumberWallPrime(String value,
      {int maxTrialDivisions =
          NumberWallPrimeValidator.defaultMaxTrialDivisions}) async {
    if (_module.id != 'number_wall') return NumberWallPrimeStatus.cancelled;
    return _loadNumberWallState(
      generation: ++_numberWallIngressGeneration,
      module: _module,
      params: {...(_numberWallCandidateParams ?? _params), 'prime': value},
      view: _view,
      transparentBackground: _transparentBackground,
      animateModule: false,
      maxTrialDivisions: maxTrialDivisions,
    );
  }

  /// Resets all parameters to the module's default values.
  ///
  /// Does not affect the view state (pan, zoom, rotation).
  void resetParams() {
    cancelNumberWallRequest();
    if (_module.id == 'number_wall') {
      unawaited(loadState(
          module: _module,
          params: _module.defaultPreset.params,
          view: _view,
          transparentBackground: _transparentBackground));
      return;
    }
    cancelParamAnimation();
    _params = _normalizedParamsForPreset(_module.defaultPreset);
    notifyListeners();
    _logChange('stateChange', 'reset', 'Reset params to default');
  }

  /// Resets the camera without changing fractal parameters.
  ///
  /// With a [viewport], fits known 2D bounds or the 3D default camera.
  /// Otherwise, resets to centered pan, 1.0 zoom, and zero rotation.
  void resetView({Size? viewport}) {
    _viewLerpTarget = null;
    cancelNumberWallRequest();
    _resetViewState(viewForReset(viewport: viewport));
    notifyListeners();
    _logChange('stateChange', 'reset', 'Reset view');
  }

  /// Computes the camera [resetView] would use without changing it.
  FractalViewState viewForReset({Size? viewport}) {
    if (_module.id == 'phoenix_julia' || _module.id == 'tricorn_power8_julia') {
      return _module.defaultPreset.view;
    }
    // The three Multirot cuts share one camera calibrated to the short side.
    if (_module.id == 'slice_multirot_planes') return _module.defaultPreset.view;
    // The Chebyshev segment spans [-2, 2] in short-side coordinates.
    if (_module.id == 'f0166_chebyshev_julia') return _module.defaultPreset.view;
    // Mix and Tour reset the camera immediately after applying the preset.
    if (_module.id == 'f0534_weierstrass_elliptic' || _module.id == 'tangent') {
      return _module.defaultPreset.view;
    }
    if (_module.defaultPreset.view.trajectory?.hasClassicMap == true) {
      return _module.defaultPreset.view;
    }
    // These Canvas projections already fit the shortest viewport side.
    if (_module.dimension == FractalDimension.threeD &&
        (_module.id == 'dla_3d' || _module.defaultPreset.view.trajectory != null)) {
      return _module.defaultPreset.view;
    }
    if (viewport != null && !viewport.isEmpty && viewport.isFinite) {
      final preset = _module.defaultPreset.view;
      if (preset.openingZoom != null) return preset.resolveOpening();
      final bounds = _wholeShapeBounds[_module.id];
      if (bounds != null) return fitPlaneBounds(bounds, viewport);
      if (_module.dimension == FractalDimension.threeD) {
        return _module.defaultPreset.view.fitRayMarchedPortrait(viewport);
      }
    }
    return FractalViewState.initial();
  }

  void _resetViewState([FractalViewState? view]) {
    _view = view ?? viewForReset();
    _viewJumpRevision++;
    _lastAdaptiveZoom = _view.zoom;
  }

  /// Resets the entire session state.
  ///
  /// Restores parameters to defaults, resets view state,
  /// and disables transparent background. The selected module
  /// remains unchanged.
  void resetSession() {
    cancelNumberWallRequest();
    if (_module.id == 'number_wall') {
      unawaited(loadState(
          module: _module,
          params: _module.defaultPreset.params,
          view: _module.defaultPreset.view));
      return;
    }
    cancelParamAnimation();
    _applyPreset(_module.defaultPreset);
    // These sessions keep their curated framing; other modules retain the
    // neutral session reset (distinct from applying a preset).
    if (_module.id != 'mandelbulb' &&
        _module.id != 'mandelbox' &&
        !_curated2DIds.contains(_module.id)) {
      _resetViewState();
    }
    _transparentBackground = false;
    _rotationLocked = false;
    notifyListeners();
    _logChange('stateChange', 'reset', 'Reset session');
  }

  // Julia DE Glow fixes its seed in the shader. Its only controls are the
  // escape settings and the palette (which also sets the relief lighting).
  bool _keepOnRandomize(FractalParameter param) => _module.id == 'julia_de'
      ? param.preserveOnRandomize
      : preserveOnRandomize(param);

  /// Edit changes the current fractal in place. Never choose a new camera.
  void randomizeEditParams({bool animate = true, Random? random}) =>
      _randomizeParams(animate, random, parametersOnly: true);

  /// General randomization, including the preset and camera fallback.
  ///
  /// With no shape parameter, glide to another preset or sample a camera
  /// near the default. Set [animate] to false to apply the target immediately.
  void randomizeParams({bool animate = true, Random? random}) =>
      _randomizeParams(animate, random, parametersOnly: false);

  void _randomizeParams(bool animate, Random? random,
      {required bool parametersOnly}) {
    final source = random ?? Random();
    if (_module.id == 'number_wall') {
      unawaited(randomizeNumberWall(seed: source.nextInt(0x7fffffff)));
      return;
    }
    cancelNumberWallRequest();
    // Changing Burning Ship's power above the legacy ceiling would cause
    // notifyListeners to clamp the zoom, even without a camera animation.
    final lockPower = parametersOnly &&
        _module.id == 'burning_ship' &&
        _view.zoom > FractalViewInputBounds.legacyMaxZoom;
    final orbit = _view.trajectory;
    final editModuleId = parametersOnly && orbit == null ? _module.id : null;
    var target = parametersOnly && orbit != null
        ? _randomTrace(orbit.system, source)
        : randomFractalParams(
            _module.parameters,
            _params,
            source,
            editModuleId: editModuleId,
            keep: parametersOnly
                ? (p) =>
                      preserveOnRandomize(p) || (lockPower && p.id == 'power')
                : _keepOnRandomize,
          );
    if (parametersOnly && target == null) {
      // Fixed formulas such as Mandelbrot expose detail and escape settings
      // instead of a shape control. Respect explicit schema exclusions.
      target = randomFractalParams(
        _module.parameters,
        _params,
        source,
        editModuleId: editModuleId,
        editZoom: _view.zoom,
        keep: (p) => p.preserveOnRandomize ||
            (p.id != 'iterations' && p.id != 'bailout'),
      );
      if (target == null) {
        cancelParamAnimation();
        return;
      }
    }
    FractalViewState? view;
    if (target == null) {
      final preset = _randomBuiltInPreset(source);
      if (preset != null) {
        (target, view) = preset;
      } else {
        if (_view.trajectory != null) return;
        view = sampleLooperCamera(
          module: _module,
          anchor: _module.defaultPreset.view,
          random: source,
        );
        if (view == null) return;
        target = _params;
      }
    }
    if (!animate) {
      cancelParamAnimation();
      _params = target;
      if (view != null) _resetViewState(view);
      notifyListeners();
    } else {
      _startParamLerp(target, view);
    }
    _logChange(
      'stateChange',
      'randomize',
      'Randomized params for ${_module.id}',
    );
  }

  Map<String, Object> _randomTrace(AttractorSystem system, Random source) {
    final current = _params['traceBands'] as int;
    // The 192px audit rules out sparse starts and low-contrast pairs. Keep
    // the slider continuous: even an interrupted glide needs a successor.
    final lengths = switch (system) {
      AttractorSystem.rossler3d => const [32, 64],
      AttractorSystem.dadras => const [16, 32, 64],
      AttractorSystem.fourWing => const [8, 16, 48],
      AttractorSystem.lorenz3d ||
      AttractorSystem.thomas => const [16, 32, 48, 64],
      _ => const [8, 16, 32, 48, 64],
    };
    final gap = system == AttractorSystem.thomas ? 24 : 16;
    final choices = lengths.where((n) => (n - current).abs() >= gap).toList();
    return {..._params, 'traceBands': choices[source.nextInt(choices.length)]};
  }

  (Map<String, Object>, FractalViewState)? _randomBuiltInPreset(Random random) {
    final presets = _module.builtInPresets;
    if (presets.length < 2) return null;

    final preserved = {
      for (final param in _module.parameters)
        if (_keepOnRandomize(param))
          param.id: _params[param.id] ?? param.defaultValue,
    };
    final candidates = <(Map<String, Object>, FractalViewState)>[];
    for (final preset in presets) {
      final params = _normalizedParamsForPreset(
        preset,
        paramOverrides: preserved,
      );
      final view = _normalizedViewForSnapshot(preset.view);
      // Compare the state that would actually be applied, not the preset ID,
      // raw camera, or the palette and quality values that we override.
      if (view.pan != _view.pan ||
          view.zoom != _view.zoom ||
          view.rotation != _view.rotation ||
          view.deepAnchor != _view.deepAnchor ||
          view.trajectory != _view.trajectory ||
          !mapEquals(params, _params)) {
        candidates.add((params, view));
      }
    }
    // Palette-only presets can all collapse to the current state. In that
    // case use the same bounded fallback as a single-preset module.
    if (candidates.isEmpty) return null;
    return candidates[random.nextInt(candidates.length)];
  }

  /// One manual, reproducible action. A custom modulus is never replaced unless
  /// the user explicitly opts into the six certified quick-pick primes.
  Future<bool> randomizeNumberWall({int? seed}) async {
    if (_module.id != 'number_wall' || _numberWallFrame == null) return false;
    final previous =
        NumberWallFrame(Map.unmodifiable(_params), _numberWallFrame!.grid);
    final materializedSeed =
        (seed ?? Random().nextInt(0x7fffffff)) & 0x7fffffff;
    final random = Random(materializedSeed);
    final sources =
        _module.parameters.firstWhere((p) => p.id == 'source').options;
    const primes = ['2', '3', '5', '7', '11', '13'];
    final next = <String, Object>{
      ..._params,
      'randomSeed': materializedSeed,
      'source': sources[random.nextInt(sources.length)].value,
      'colorScheme': random.nextInt(64),
      'backgroundColor': random.nextInt(0x404040),
      'foregroundColor': random.nextInt(0x1000000),
      'zeroColor': 0x808080 | random.nextInt(0x1000000),
      if (_params['randomizeModulus'] == true)
        'prime': primes[random.nextInt(primes.length)],
    };
    final committed = await loadState(
        module: _module,
        params: next,
        view: _view,
        transparentBackground: _transparentBackground);
    if (committed) {
      _numberWallRandomizeUndo = previous;
      notifyListeners();
    }
    return committed;
  }

  bool undoNumberWallRandomization() {
    final previous = _numberWallRandomizeUndo;
    if (_module.id != 'number_wall' || previous == null) return false;
    _numberWallRandomizeUndo = null;
    return _restoreNumberWallFrame(previous, _view, _transparentBackground);
  }

  bool _restoreNumberWallFrame(
      NumberWallFrame frame, FractalViewState view, bool transparentBackground) {
    cancelParamAnimation();
    runWithoutNotifications(cancelNumberWallRequest);
    final generation = _numberWallIngressGeneration;
    _numberWallFrame = frame;
    _numberWallStatus = NumberWallPrimeStatus.verifiedPrime;
    _commitLoadedState(
        module: _module,
        params: frame.params,
        view: view,
        transparentBackground: transparentBackground,
        animateModule: false);
    return generation == _numberWallIngressGeneration;
  }

  /// Captures a one-shot restore for this batch only. A later batch or
  /// disposal revokes it. Only a committed frame carries prime certification.
  Future<bool> Function() captureBatchRestore() {
    final owner = _batchRestoreOwner = Object();
    final originalModule = _module;
    final frame = _module.id == 'number_wall' ? _numberWallFrame : null;
    final originalParams = frame?.params ?? params;
    final originalView = view;
    final transparent = _transparentBackground;
    var consumed = false;
    bool ownsBatch() => _batchRestoreOwner == owner && _module == originalModule;

    return () async {
      if (consumed) return false;
      consumed = true;
      if (!ownsBatch()) return false;
      if (frame != null) {
        return _restoreNumberWallFrame(frame, originalView, transparent);
      }
      return loadState(
        module: originalModule,
        params: originalParams,
        view: originalView,
        transparentBackground: transparent,
        shouldCommit: ownsBatch,
      );
    };
  }

  /// Identity of the latest parameter animation, cleared on cancellation.
  Object? get paramAnimation => _paramLerpTimer;

  /// False on the final notification, while [paramAnimation] still identifies it.
  bool get isAnimatingParams => _paramLerpTimer?.isActive ?? false;

  /// Whether [paramAnimation] still owns the camera, including its final frame.
  bool get paramAnimationOwnsView => _viewLerpTarget != null;

  /// Stops interpolation at the current values without publishing another frame.
  void cancelParamAnimation() {
    _paramLerpTimer?.cancel();
    _paramLerpTimer = null;
    _paramLerpTarget = null;
    _viewLerpTarget = null;
  }

  void _startParamLerp(Map<String, Object> target, FractalViewState? view) {
    final from = Map<String, Object>.from(_params);
    final start = _view;
    cancelParamAnimation();
    _viewLerpTarget = view;
    final lerpTarget = _paramLerpTarget = Map<String, Object>.from(target);

    const duration = Duration(milliseconds: 600);
    const fps = 60;
    final steps = (duration.inMilliseconds / (1000 / fps)).round();
    var step = 0;

    _paramLerpTimer = Timer.periodic(
      Duration(milliseconds: 1000 ~/ fps),
      (timer) {
        step++;
        final t = (step / steps).clamp(0.0, 1.0);
        final end = _viewLerpTarget;
        if (t >= 1.0) {
          timer.cancel();
          _paramLerpTarget = null;
          _params = lerpTarget;
          if (end != null) _resetViewState(end);
        } else {
          final eased = 1.0 - pow(1.0 - t, 3);
          _params = _lerpParams(from, lerpTarget, eased);
          if (end != null) {
            // Non-interpolated camera metadata belongs to the target from
            // the first frame, including when leaving an anchored view.
            _view = FractalViewState(
              pan: start.pan + (end.pan - start.pan) * eased,
              rotation: start.rotation + (end.rotation - start.rotation) * eased,
              zoom: exp(log(start.zoom) * (1 - eased) + log(end.zoom) * eased),
              deepAnchor: end.deepAnchor,
              openingZoom: end.openingZoom,
              trajectory: end.trajectory,
            );
            _lastAdaptiveZoom = _view.zoom;
          }
        }
        notifyListeners();
        if (!timer.isActive && identical(timer, _paramLerpTimer)) {
          _viewLerpTarget = null;
        }
      },
    );
  }

  Map<String, Object> _lerpParams(
    Map<String, Object> from,
    Map<String, Object> target,
    double t,
  ) {
    return {
      for (final param in _module.parameters)
        param.id: _lerpParamValue(
          param,
          from[param.id] ?? param.defaultValue,
          target[param.id] ?? param.defaultValue,
          t,
        ),
    };
  }

  Object _lerpParamValue(
    FractalParameter param,
    Object from,
    Object target,
    double t,
  ) {
    // Keep adaptive iteration increases already applied by a user zoom.
    // A detail-only Edit can instead have a new target to interpolate.
    if (_keepOnRandomize(param) && _params[param.id] == target) return target;
    // Choices cannot glide. Switch them on the first tick, while the picture
    // starts to move, so that the last tick changes numbers only.
    if (param.type == FractalParamType.boolean ||
        param.type == FractalParamType.enumeration) {
      return target;
    }
    if (from is num && target is num) {
      final value = from + (target - from) * t;
      return normalizeFractalParamValue(
        param,
        param.type == FractalParamType.integer ? value.round() : value,
      );
    }
    return from;
  }

  /// Updates pan, zoom, and rotation as one camera move.
  ///
  /// Used by animation/export paths so camera interpolation does not fire three
  /// notifications per frame. Gesture callers can opt into adaptive iteration
  /// tuning for zoom-in moves.
  void updateView(
    FractalViewState view, {
    bool adaptIterationsForZoom = false,
  }) {
    _viewLerpTarget = null;
    cancelNumberWallRequest();
    final normalized = _normalizeView(view);
    final zoomingIn =
        normalized.zoom > (_lastAdaptiveZoom * _adaptiveZoomEpsilon);
    _view = normalized;
    _lastAdaptiveZoom = _view.zoom;
    if (adaptIterationsForZoom) {
      _applyAdaptiveIterationsForZoom(
        zoom: _view.zoom,
        zoomingIn: zoomingIn,
      );
    }
    notifyListeners();
  }

  /// Updates the zoom level.
  ///
  /// Clamps to the current module and backend's supported range.
  void updateZoom(double zoom) {
    _viewLerpTarget = null;
    cancelNumberWallRequest();
    _view = _normalizeView(_view.copyWith(zoom: zoom));
    final clampedZoom = _view.zoom;
    final zoomingIn = clampedZoom > (_lastAdaptiveZoom * _adaptiveZoomEpsilon);
    _lastAdaptiveZoom = clampedZoom;

    final autoIterations = _applyAdaptiveIterationsForZoom(
      zoom: clampedZoom,
      zoomingIn: zoomingIn,
    );

    notifyListeners();
    _logChange('userAction', 'zoom', 'Zoom updated', metadata: {
      'zoom': clampedZoom,
      if (autoIterations != null) 'autoIterations': autoIterations,
    });
  }

  /// Updates the 2D pan offset.
  ///
  /// Each component of [pan] is clamped to range [-3.0, 3.0].
  /// Used for 2D fractals to navigate the complex plane.
  void updatePan(Vector2 pan) {
    _viewLerpTarget = null;
    cancelNumberWallRequest();
    _view = _normalizeView(_view.copyWith(pan: pan));
    notifyListeners();
    _logChange('userAction', 'pan', 'Pan updated',
        metadata: {'x': pan.x, 'y': pan.y});
  }

  /// Updates the 3D rotation angles.
  ///
  /// Used for 3D fractals like Mandelbulb to control camera orientation.
  void updateRotation(Vector3 rotation) {
    _viewLerpTarget = null;
    _cancelPendingNumberWallRequestForEdit();
    _view = _view.copyWith(
      rotation: FractalViewInputBounds.normalizeRotation(
        candidate: rotation,
        current: _view.rotation,
      ),
    );
    notifyListeners();
  }

  /// Locks or unlocks gesture-based rotation.
  void setRotationLocked(bool value) {
    if (_rotationLocked == value) return;
    _cancelPendingNumberWallRequestForEdit();
    _rotationLocked = value;
    notifyListeners();
    _logChange(
      'stateChange',
      'rotationLock',
      value ? 'Rotation locked' : 'Rotation unlocked',
    );
  }

  /// Toggles gesture-based rotation lock.
  void toggleRotationLock() {
    setRotationLocked(!_rotationLocked);
  }

  void setGlowEnabled(bool value) {
    if (_glowEnabled == value) return;
    _cancelPendingNumberWallRequestForEdit();
    _glowEnabled = value;
    notifyListeners();
  }

  void setGlowSigma(double value) {
    final normalized = FractalEffectInputBounds.normalizeGlowSigma(
      candidate: value,
      current: _glowSigma,
    );
    if (_glowSigma == normalized) return;
    _cancelPendingNumberWallRequestForEdit();
    _glowSigma = normalized;
    notifyListeners();
  }

  void setGlowIntensity(double value) {
    final normalized = FractalEffectInputBounds.normalizeGlowIntensity(
      candidate: value,
      current: _glowIntensity,
    );
    if (_glowIntensity == normalized) return;
    _cancelPendingNumberWallRequestForEdit();
    _glowIntensity = normalized;
    notifyListeners();
  }

  void setFluidModeEnabled(bool value) {
    if (_fluidModeEnabled == value) return;
    _cancelPendingNumberWallRequestForEdit();
    _fluidModeEnabled = value;
    notifyListeners();
  }

  void setFluidStrength(double value) {
    final normalized = FractalEffectInputBounds.normalizeFluidStrength(
      candidate: value,
      current: _fluidStrength,
    );
    if (_fluidStrength == normalized) return;
    _cancelPendingNumberWallRequestForEdit();
    _fluidStrength = normalized;
    notifyListeners();
  }

  /// Sets whether the background should be transparent.
  ///
  /// When [value] is true, the shader renders background pixels
  /// with alpha=0, suitable for transparent PNG export.
  void setTransparentBackground(bool value) {
    if (_transparentBackground == value) return;
    _cancelPendingNumberWallRequestForEdit();
    _transparentBackground = value;
    notifyListeners();
  }

  void _logChange(String type, String category, String message,
      {Map<String, dynamic>? metadata}) {
    _logger?.log(LogEvent(
      timestamp: DateTime.now(),
      type: type,
      category: category,
      message: message,
      metadata: metadata,
    ));

    if (RuntimeModeService.playwrightCatalogSmoke) {
      print('PLAYWRIGHT_FRACTAL_CONTROLLER:${jsonEncode({
            'type': type,
            'category': category,
            'moduleId': _module.id,
            'message': message,
            if (metadata != null) 'metadata': metadata,
          })}');
    }
  }

  @override
  void dispose() {
    _batchRestoreOwner = null;
    _numberWallIngressGeneration++;
    _morphTimer?.cancel();
    cancelParamAnimation();
    deepZoomBackend.dispose();
    super.dispose();
  }

  void _applyPreset(
    FractalPreset preset, {
    Map<String, Object> paramOverrides = const {},
  }) {
    _params = _normalizedParamsForPreset(
      preset,
      paramOverrides: paramOverrides,
    );
    _applyViewSnapshot(preset.view);
  }

  Map<String, Object> _normalizedParamsForPreset(
    FractalPreset preset, {
    Map<String, Object> paramOverrides = const {},
  }) {
    final merged = {...preset.params, ...paramOverrides};
    _validateEllipticParams(_module, merged);
    final clamped = <String, Object>{};
    for (final param in _module.parameters) {
      clamped[param.id] = normalizeFractalParamValue(
        param,
        merged[param.id] ?? _defaultForMissingParam(param),
      );
    }
    return clamped;
  }

  Object _defaultForMissingParam(FractalParameter param) {
    // New/reset presets are explicit; partial replays keep the legacy palette.
    if (param.id != 'colorScheme') return param.defaultValue;
    return switch (_module.id) {
      'mandelbrot' || 'burning_ship' => 1,
      'newton_z3' => 0,
      _ => param.defaultValue,
    };
  }

  void _applyViewSnapshot(FractalViewState view) {
    // The destination module and parameters are known now. Waiting until the
    // change notification would irreversibly round an incoming deep centre.
    if (view.zoom > FractalViewInputBounds.legacyMaxZoom &&
        !deepZoomBackend.value &&
        _maxZoomForBackend(true) > FractalViewInputBounds.legacyMaxZoom) {
      prepareDeepZoomRestore?.call();
    }
    _resetViewState(_normalizedViewForSnapshot(view));
  }

  FractalViewState _normalizedViewForSnapshot(FractalViewState view) {
    view = view.resolveOpening();
    // Recognize legacy shader-space coordinates within the old intended
    // frame. Those ranges are disjoint from today's bounded local pan.
    double localPan(double saved, double origin) {
      final local = saved - origin;
      return local >= FractalViewInputBounds.minPan &&
              local <= FractalViewInputBounds.maxPan
          ? local
          : saved;
    }

    switch (_module.id) {
      case 'zeta_newton':
        final pan = view.pan;
        pan.y = localPan(pan.y, 16.0);
        view = view.copyWith(pan: pan);
      case 'bessel_zero_field':
        final pan = view.pan;
        pan.x = localPan(pan.x, 10.0);
        view = view.copyWith(pan: pan);
    }
    return _normalizeView(view);
  }

  FractalViewState _normalizeView(FractalViewState view) {
    // Unlike legacy planar portraits, these modules have no shader fallback.
    final fixedOrbit = _module.defaultPreset.view.trajectory;
    if (_module.dimension == FractalDimension.threeD && fixedOrbit != null &&
        view.trajectory != fixedOrbit) {
      view = view.copyWith(trajectory: fixedOrbit);
    }
    return FractalViewInputBounds.normalizeView(
      maxZoom: maxZoom,
      candidate: view,
      current: _view,
      moduleId: _module.id,
    );
  }

  int? _applyAdaptiveIterationsForZoom({
    required double zoom,
    required bool zoomingIn,
  }) {
    if (_module.id == 'fibonacci_complex_julia' ||
        _module.id == 'julia_de' ||
        _module.id == 'coupled_logistic_map_lattice' ||
        usesElementaryCaGrid(_module.id, _params, shaderAsset: _module.shaderAsset) ||
        !_adaptiveIterationsEnabled ||
        !zoomingIn) {
      return null;
    }
    if (_module.dimension != FractalDimension.twoD) {
      return null;
    }

    final iterationsSchema = _findParam('iterations');
    if (iterationsSchema == null ||
        iterationsSchema.type != FractalParamType.integer) {
      return null;
    }

    final minIterations = iterationsSchema.min.round();
    final maxIterations = iterationsSchema.max.round();
    final currentValue = _params['iterations'];
    final currentIterations = currentValue is num
        ? currentValue.round()
        : (iterationsSchema.defaultValue as num).round();
    final baseIterations = (iterationsSchema.defaultValue as num).round();

    final targetIterations = _suggestIterationsForZoom(
      zoom: zoom,
      baseIterations: baseIterations,
      minIterations: minIterations,
      maxIterations: maxIterations,
    );
    if (targetIterations <= currentIterations) {
      return null;
    }

    final delta = targetIterations - currentIterations;
    final step = delta >= 256
        ? 64
        : delta >= 96
            ? 32
            : delta >= 32
                ? 16
                : _adaptiveIterationsMinStep;
    final nextIterations =
        (currentIterations + step).clamp(minIterations, maxIterations);
    if (nextIterations <= currentIterations) {
      return null;
    }

    _params = Map<String, Object>.from(_params);
    _params['iterations'] = nextIterations;
    // A running randomize animation would blend this increase away; raise
    // its target so the animation ends at or above the adapted value.
    final lerpTarget = _paramLerpTarget;
    if (lerpTarget != null && (_paramLerpTimer?.isActive ?? false)) {
      final targetValue = lerpTarget['iterations'];
      if (targetValue is! num || targetValue < nextIterations) {
        lerpTarget['iterations'] = nextIterations;
      }
    }
    _logChange(
      'stateChange',
      'adaptiveIterations',
      'Adaptive iterations increased',
      metadata: {
        'module': _module.id,
        'zoom': zoom,
        'from': currentIterations,
        'to': nextIterations,
        'target': targetIterations,
      },
    );
    return nextIterations;
  }

  int _suggestIterationsForZoom({
    required double zoom,
    required int baseIterations,
    required int minIterations,
    required int maxIterations,
  }) {
    final safeZoom = max(1.0, zoom);
    final zoomOctaves = log(safeZoom) / ln2;
    final extra = max(0, (zoomOctaves * 48.0).round());
    final raw = baseIterations + extra;
    // Snap to a small step to avoid jittery one-by-one jumps.
    final snapped = ((raw + 3) ~/ 4) * 4;
    return snapped.clamp(minIterations, maxIterations);
  }

  FractalParameter? _findParam(String id) {
    for (final param in _module.parameters) {
      if (param.id == id) {
        return param;
      }
    }
    return null;
  }

  /// Alias for [view] for backward compatibility.
  FractalViewState get viewState => view;

  /// The currently selected fractal module (alias for [module]).
  FractalModule get currentModule => _module;

  /// Loads a complete state from another controller or snapshot.
  ///
  /// This initializes the controller from a full state including
  /// module, parameters, view state, and transparency setting.
  /// Parameters are clamped to the target module's schema.
  ///
  /// Can accept either a [module] object directly or a [moduleId] string.
  /// Legacy IDs resolve to their renamed modules; unknown IDs are rejected.
  /// Returns false for rejected, superseded or no-longer-owned requests.
  /// [shouldCommit] is a synchronous ownership guard, rechecked after async
  /// certification. Replay effects belong in [onCommitted], never before it.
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
    if (!(shouldCommit?.call() ?? true)) return false;
    var targetModule = module;
    if (targetModule == null && moduleId != null) {
      final alias = legacyModuleIdAliases.entries
          .where((entry) => entry.value.contains(moduleId))
          .firstOrNull;
      final resolvedId = alias?.key ?? moduleId;
      targetModule = registry.modules
          .where((candidate) => candidate.id == resolvedId)
          .firstOrNull;
      if (targetModule == null) return false;
    }
    targetModule ??= _module;
    _validateEllipticParams(targetModule, params);
    cancelParamAnimation();
    if (burningShipDegrees[targetModule.id] case final power?) {
      params = {'power': power, 'colorScheme': 0, ...params};
      view = burningShipDegreeView(targetModule.id, view);
      targetModule = registry.byId('burning_ship');
    }
    if (targetModule.id == 'number_wall') {
      final generation = ++_numberWallIngressGeneration;
      final status = await _loadNumberWallState(
        generation: generation,
        module: targetModule,
        params: params,
        view: view,
        transparentBackground: transparentBackground,
        animateModule: animateModule,
        onCommitted: onCommitted,
        shouldCommit: shouldCommit,
      );
      return status == NumberWallPrimeStatus.verifiedPrime &&
          generation == _numberWallIngressGeneration;
    }
    cancelNumberWallRequest();
    _numberWallStatus = null;
    _commitLoadedState(
      module: targetModule,
      params: params,
      view: view,
      transparentBackground: transparentBackground,
      animateModule: animateModule,
      onCommitted: onCommitted,
    );
    return true;
  }

  Future<NumberWallPrimeStatus> _loadNumberWallState({
    required int generation,
    required FractalModule module,
    required Map<String, Object> params,
    required FractalViewState view,
    required bool transparentBackground,
    required bool animateModule,
    VoidCallback? onCommitted,
    bool Function()? shouldCommit,
    int maxTrialDivisions = NumberWallPrimeValidator.defaultMaxTrialDivisions,
  }) async {
    _numberWallPending = true;
    _numberWallStatus = null;
    final normalized = <String, Object>{
      for (final param in module.parameters)
        param.id: param.id == 'prime'
            ? (params[param.id] ?? '')
            : normalizeFractalParamValue(
                param, params[param.id] ?? param.defaultValue),
    };
    // Reentrant edits must see the complete latest candidate, not old settings.
    _numberWallCandidateParams = normalized;
    notifyListeners();
    final result = await NumberWallFrame.prepare(
      normalized,
      previous: _numberWallFrame,
      maxTrialDivisions: maxTrialDivisions,
      isCancelled: () =>
          generation != _numberWallIngressGeneration ||
          !(shouldCommit?.call() ?? true),
    );
    if (generation != _numberWallIngressGeneration)
      return NumberWallPrimeStatus.cancelled;
    if (!(shouldCommit?.call() ?? true)) {
      cancelNumberWallRequest();
      return NumberWallPrimeStatus.cancelled;
    }
    _numberWallPending = false;
    _numberWallCandidateParams = null;
    _numberWallStatus = result.status;
    final frame = result.frame;
    if (frame == null) {
      notifyListeners();
      return result.status;
    }
    _numberWallFrame = frame;
    _commitLoadedState(
      module: module,
      params: frame.params,
      view: view,
      transparentBackground: transparentBackground,
      animateModule: false,
      onCommitted: onCommitted,
    );
    return result.status;
  }

  void _commitLoadedState({
    required FractalModule module,
    required Map<String, Object> params,
    required FractalViewState view,
    required bool transparentBackground,
    required bool animateModule,
    VoidCallback? onCommitted,
  }) {
    if (module.id != 'number_wall') _numberWallRandomizeUndo = null;
    if (module.id != _module.id) {
      if (animateModule) {
        selectModule(module, animate: true);
      } else {
        _module = module;
      }
    }
    _applyKaleidoscopeModulePolicy(_module.id);
    final clamped = <String, Object>{};
    for (final param in _module.parameters) {
      clamped[param.id] = normalizeFractalParamValue(
        param,
        params[param.id] ?? _defaultForMissingParam(param),
      );
    }
    _params = clamped;
    _applyViewSnapshot(view);
    _transparentBackground = transparentBackground;
    onCommitted?.call();
    notifyListeners();
    _logChange('stateChange', 'loadState', 'Loaded state for ${_module.id}');
  }
}
