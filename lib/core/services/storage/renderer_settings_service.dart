import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// User-facing renderer backend preference.
///
/// This setting lets users prefer CPU (stable) or GPU (fast) rendering.
///
/// - [RendererBackendMode.auto]: Use policy + health checks (recommended).
/// - [RendererBackendMode.cpuOnly]: Always use CPU renderer.
/// - [RendererBackendMode.gpuOnly]: Always try GPU renderer (debug).
///
/// Stored in SharedPreferences.
enum RendererBackendMode { auto, cpuOnly, gpuOnly }

/// Stable identities for viewer commands, including the configurable rail.
enum ViewerTool {
  previous,
  play,
  controls,
  palette,
  randomFractal,
  saveShare,
  kaleidoscope,
  fourier,
  textOverlay,
  fullscreen,
  report,
}

class _Preference<T> {
  _Preference(this.value) : saved = value;

  T value;
  T saved;
  late Future<bool> pending = Future.value(true);
}

class RendererSettingsService extends ChangeNotifier {
  static const String _keyBackendMode = 'renderer_backend_mode';
  static const String _keyDebugMode = 'debug_mode_enabled';
  static const _keyExplorationReminder = 'exploration_reminder_enabled';
  static const _keyExplorationReminderMinutes = 'exploration_reminder_minutes';
  static const _keyAmbientSound = 'ambient_sound_enabled';
  static const _keyAmbientVolume = 'ambient_sound_volume';

  /// Available exploration reminder intervals, in minutes.
  static const explorationReminderIntervals = [30, 45, 60];

  static const _keyImageOptions = 'viewer_image_options';
  static const _keyIncludeLink = 'viewer_include_interactive_link';
  late final _imageOptions = _Preference(
    _readImageOptions(_prefs.get(_keyImageOptions)),
  );
  late final _includeLink = _Preference(_prefs.get(_keyIncludeLink) != false);

  /// Reusable image settings only. The viewer supplies its current quote and view.
  ExportOptions get imageOptions => _imageOptions.value;

  /// Whether image captions should contain a link back to the interactive view.
  bool get includeInteractiveLink => _includeLink.value;

  /// Store caption policy independently of image submission or dismissal.
  Future<bool> setIncludeInteractiveLink(bool value) => _save(
        _includeLink,
        value,
        (enabled) => _prefs.setBool(_keyIncludeLink, enabled),
      );

  static ExportOptions _readImageOptions(Object? raw) {
    if (raw is String) {
      try {
        final data = jsonDecode(raw);
        if (data
            case {
              'format': String format,
              'resolution': String resolution,
              'quality': int quality,
              'transparent': bool transparent,
              'metadata': bool metadata,
              'watermark': bool watermark,
              'width': int? width,
              'height': int? height,
            }) {
          final options = ExportOptions(
            format: ExportFormat.values.byName(format),
            resolution: ExportResolution.values.byName(resolution),
            customWidth: width,
            customHeight: height,
            quality: quality,
            transparentBackground: transparent,
            embedMetadata: metadata,
            addWatermark: watermark,
            watermarkText: watermark ? '@FractalForge' : null,
          );
          if (options.validImageSettings) return options;
        }
      } on FormatException {
        // Corrupt JSON.
      } on ArgumentError {
        // Unknown format or resolution.
      }
    }
    return const ExportOptions();
  }

  /// Remember successful output without retaining metadata or any user text.
  Future<bool> rememberImageOptions(ExportOptions options) {
    if (!options.validImageSettings) return Future.value(false);
    final custom = options.resolution == ExportResolution.custom;
    final reusable = options.copyWith(
      customWidth: custom ? options.customWidth : null,
      customHeight: custom ? options.customHeight : null,
      quoteText: null,
      quoteSize: QuoteSize.standard,
      metadata: null,
      watermarkText: options.addWatermark ? '@FractalForge' : null,
    );
    return _save(
      _imageOptions,
      reusable,
      (value) => _prefs.setString(
        _keyImageOptions,
        jsonEncode({
          'format': value.format.name,
          'resolution': value.resolution.name,
          'width': value.customWidth,
          'height': value.customHeight,
          'quality': value.quality,
          'transparent': value.transparentBackground,
          'metadata': value.embedMetadata,
          'watermark': value.addWatermark,
        }),
      ),
    );
  }

  static const _keyDragSensitivity = 'drag_sensitivity';
  static const _keyDoubleTapZoom = 'double_tap_zoom_enabled';
  static const _keyEditHintSeen = 'viewer_edit_hint_seen';
  static const _keyFullscreenHintSeen = 'viewer_fullscreen_hint_seen';
  static const _keyFullscreenAutoHide = 'fullscreen_auto_hide_exit';
  static const _keyViewerToolOrder = 'viewer_tool_order';
  static const _keyAutoExploreMiniCopy = 'auto_explore_mini_copy';
  static const _keyAutoExploreContinue = 'auto_explore_continue_to_next';
  static const _keyAutoExploreTourLength = 'auto_explore_tour_length';

  /// The choice for continuous exploration without a tour stop.
  static const endlessAutoExploreTour = 0;

  /// Available lengths for continuous auto-explore, in fractals.
  static const autoExploreTourLengths = [5, 10, 20, endlessAutoExploreTour];

  static const _keyHiddenViewerTools = 'viewer_hidden_tools';

  static const defaultDragSensitivity = 1.0;
  static const minDragSensitivity = 0.5;
  static const maxDragSensitivity = 2.0;
  static const _originalRail = <ViewerTool>[
    ViewerTool.previous,
    ViewerTool.play,
    ViewerTool.controls,
    ViewerTool.palette,
    ViewerTool.randomFractal,
  ];
  static const defaultViewerToolOrder = <ViewerTool>[
    ..._originalRail,
    ViewerTool.fullscreen,
    ViewerTool.kaleidoscope,
    ViewerTool.fourier,
    ViewerTool.textOverlay,
  ];

  // Share is still a visibility preference, but no longer reorderable.
  static const _configurableTools = [
    ...defaultViewerToolOrder,
    ViewerTool.saveShare,
  ];

  final SharedPreferences _prefs;

  RendererBackendMode _backendMode;
  final _Preference<bool> _debugModeEnabled;
  bool _explorationReminderEnabled;
  int _explorationReminderMinutes;
  bool _ambientSoundEnabled;
  double _ambientSoundVolume;
  final _Preference<double> _dragSensitivity;
  final _Preference<bool> _doubleTapZoomEnabled;
  final _Preference<bool> _fullscreenAutoHide;
  bool _editHintSeen;
  bool _autoExploreMiniCopy;
  bool _autoExploreContinueToNext;
  int _autoExploreTourLength;
  final _Preference<List<ViewerTool>> _viewerToolOrder;
  final _Preference<Set<ViewerTool>> _hiddenViewerTools;
  bool _disposed = false;

  void _notifyIfAlive() {
    if (!_disposed) notifyListeners();
  }

  RendererSettingsService(this._prefs)
      : _backendMode = _decode(_prefs.get(_keyBackendMode)),
        _debugModeEnabled = _Preference(_prefs.get(_keyDebugMode) == true),
        _explorationReminderEnabled =
            _prefs.get(_keyExplorationReminder) == true,
        _explorationReminderMinutes = _decodeExplorationReminderMinutes(
            _prefs.get(_keyExplorationReminderMinutes)),
        _ambientSoundEnabled = _prefs.get(_keyAmbientSound) == true,
        _ambientSoundVolume = _decodeAmbientVolume(_prefs.get(_keyAmbientVolume)),
        _dragSensitivity = _Preference(
          _validSensitivity(_prefs.get(_keyDragSensitivity))
              ? _prefs.get(_keyDragSensitivity) as double
              : defaultDragSensitivity,
        ),
        _fullscreenAutoHide = _Preference(
          _prefs.get(_keyFullscreenAutoHide) != false,
        ),
        _doubleTapZoomEnabled =
            _Preference(_prefs.get(_keyDoubleTapZoom) != false),
        _autoExploreMiniCopy = _prefs.get(_keyAutoExploreMiniCopy) == true,
        _autoExploreContinueToNext =
            _prefs.get(_keyAutoExploreContinue) == true,
        _autoExploreTourLength =
            _decodeAutoExploreTourLength(_prefs.get(_keyAutoExploreTourLength)),
        _editHintSeen = _prefs.get(_keyEditHintSeen) == true,
        _viewerToolOrder =
            _Preference(_decodeOrder(_prefs.get(_keyViewerToolOrder))),
        _hiddenViewerTools = _Preference(Set<ViewerTool>.unmodifiable(
            _decodeTools(_prefs.get(_keyHiddenViewerTools)) ?? const []));

  /// Whether the viewer has already shown the first-tap Edit instruction.
  bool get editHintSeen => _editHintSeen;

  /// Remember the display in this session even if storage is unavailable.
  Future<void> markEditHintSeen() async {
    _editHintSeen = true;
    try {
      await _prefs.setBool(_keyEditHintSeen, true);
    } catch (_) {
      // A failed tip preference must not interrupt editing.
    }
  }

  static Future<RendererSettingsService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return RendererSettingsService(prefs);
  }

  RendererBackendMode get backendMode => _backendMode;

  bool get debugModeEnabled => _debugModeEnabled.value;

  // Each key has its own queue. Only the newest operation can roll back
  // the optimistic value and ask its caller to show a failure.
  Future<bool> _save<T>(
    _Preference<T> preference,
    T value,
    Future<bool> Function(T) write, {
    bool Function(T, T)? equals,
  }) {
    bool matches(T other) => equals?.call(value, other) ?? value == other;
    if (_disposed || matches(preference.value)) return Future.value(true);

    Future<bool> tryWrite(T next) async {
      try {
        return await write(next);
      } catch (_) {
        return false;
      }
    }

    preference.value = value;
    late final Future<bool> operation;
    preference.pending = operation = preference.pending.then((_) async {
      if (matches(preference.saved)) return true;
      if (await tryWrite(value)) {
        preference.saved = value;
        return true;
      }
      // SharedPreferences changes its cache before storage accepts the write.
      // Repair only this key, even if storage is still unavailable.
      await tryWrite(preference.saved);
      if (_disposed || !identical(preference.pending, operation)) return true;
      preference.value = preference.saved;
      _notifyIfAlive();
      return false;
    });
    _notifyIfAlive();
    return operation;
  }

  /// Applies Debug mode immediately; false means the change was rolled back.
  Future<bool> setDebugModeEnabled(bool enabled) => _save(_debugModeEnabled,
      enabled, (value) => _prefs.setBool(_keyDebugMode, value));

  /// Whether to show periodic notes during an exploration session.
  bool get explorationReminderEnabled => _explorationReminderEnabled;

  /// The chosen interval, in minutes, even when reminders are off.
  int get explorationReminderMinutes => _explorationReminderMinutes;

  /// Persists whether exploration reminders are enabled.
  Future<void> setExplorationReminderEnabled(bool enabled) async {
    if (_explorationReminderEnabled == enabled) return;
    _explorationReminderEnabled = enabled;
    await _prefs.setBool(_keyExplorationReminder, enabled);
    _notifyIfAlive();
  }

  /// Persists an interval from [explorationReminderIntervals].
  Future<void> setExplorationReminderMinutes(int minutes) async {
    if (!explorationReminderIntervals.contains(minutes) ||
        _explorationReminderMinutes == minutes) return;
    _explorationReminderMinutes = minutes;
    await _prefs.setInt(_keyExplorationReminderMinutes, minutes);
    _notifyIfAlive();
  }

  static int _decodeExplorationReminderMinutes(Object? raw) =>
      raw is int && explorationReminderIntervals.contains(raw) ? raw : 45;

  /// Whether the user opted in to the viewer drone. Defaults to false.
  bool get ambientSoundEnabled => _ambientSoundEnabled;

  /// The saved listening volume, normalized to 0–1.
  double get ambientSoundVolume => _ambientSoundVolume;

  /// Saves the ambient audio opt-in from Settings.
  Future<void> setAmbientSoundEnabled(bool enabled) async {
    if (_ambientSoundEnabled == enabled) return;
    _ambientSoundEnabled = enabled;
    await _prefs.setBool(_keyAmbientSound, enabled);
    _notifyIfAlive();
  }

  /// Saves the volume independently of whether the drone is enabled.
  Future<void> setAmbientSoundVolume(double volume) async {
    if (!volume.isFinite || volume < 0 || volume > 1 ||
        _ambientSoundVolume == volume) return;
    _ambientSoundVolume = volume;
    await _prefs.setDouble(_keyAmbientVolume, volume);
    _notifyIfAlive();
  }

  static double _decodeAmbientVolume(Object? value) =>
      value is double && value.isFinite && value >= 0 && value <= 1
          ? value
          : 0.6;

  Future<void> setBackendMode(RendererBackendMode mode) async {
    if (_backendMode == mode) return;
    _backendMode = mode;
    await _prefs.setString(_keyBackendMode, mode.name);
    _notifyIfAlive();
  }

  double get dragSensitivity => _dragSensitivity.value;

  /// Whether the viewer has explained how to recover the fullscreen exit.
  bool get fullscreenHintSeen => _prefs.get(_keyFullscreenHintSeen) == true;

  /// Remember first use without making viewing depend on storage availability.
  Future<void> markFullscreenHintSeen() async {
    try {
      await _prefs.setBool(_keyFullscreenHintSeen, true);
    } catch (_) {
      // A failed tip preference must not interrupt viewing.
    }
  }

  /// Whether the exit control fades after the viewer idle delay.
  bool get fullscreenAutoHide => _fullscreenAutoHide.value;

  /// Persist the immersive-mode preference independently of toolbar order.
  Future<bool> setFullscreenAutoHide(bool enabled) => _save(
        _fullscreenAutoHide,
        enabled,
        (value) => _prefs.setBool(_keyFullscreenAutoHide, value),
      );

  bool get doubleTapZoomEnabled => _doubleTapZoomEnabled.value;
  List<ViewerTool> get viewerToolOrder => _viewerToolOrder.value;
  Set<ViewerTool> get hiddenViewerTools => _hiddenViewerTools.value;

  /// Returns false for invalid sensitivity or a current save failure.
  Future<bool> setDragSensitivity(double sensitivity) {
    if (!_validSensitivity(sensitivity)) return Future.value(false);
    return _save(_dragSensitivity, sensitivity,
        (value) => _prefs.setDouble(_keyDragSensitivity, value));
  }

  /// Applies double-tap zoom immediately; false signals a rollback.
  Future<bool> setDoubleTapZoomEnabled(bool enabled) => _save(
      _doubleTapZoomEnabled,
      enabled,
      (value) => _prefs.setBool(_keyDoubleTapZoom, value));

  /// Whether supported Mandelbrot dives should target a mini copy.
  bool get autoExploreMiniCopy => _autoExploreMiniCopy;

  /// Saves the user's opt-in to mini-copy dives.
  Future<void> setAutoExploreMiniCopy(bool enabled) async {
    if (_autoExploreMiniCopy == enabled) return;
    _autoExploreMiniCopy = enabled;
    await _prefs.setBool(_keyAutoExploreMiniCopy, enabled);
    _notifyIfAlive();
  }

  /// Whether auto-explore should pick another fractal after a dive.
  bool get autoExploreContinueToNext => _autoExploreContinueToNext;

  /// Saves the user's opt-in to continuous auto-explore.
  Future<void> setAutoExploreContinueToNext(bool enabled) async {
    if (_autoExploreContinueToNext == enabled) return;
    _autoExploreContinueToNext = enabled;
    await _prefs.setBool(_keyAutoExploreContinue, enabled);
    _notifyIfAlive();
  }

  /// The saved tour length, even when continuous auto-explore is off.
  int get autoExploreTourLength => _autoExploreTourLength;

  /// Saves a length from [autoExploreTourLengths].
  Future<void> setAutoExploreTourLength(int length) async {
    if (!autoExploreTourLengths.contains(length) ||
        _autoExploreTourLength == length) return;
    _autoExploreTourLength = length;
    await _prefs.setInt(_keyAutoExploreTourLength, length);
    _notifyIfAlive();
  }

  static int _decodeAutoExploreTourLength(Object? raw) =>
      raw is int && autoExploreTourLengths.contains(raw) ? raw : 10;

  /// Returns false only for a rejected order or a current save failure.
  Future<bool> setViewerToolOrder(List<ViewerTool> order) {
    if (!_validOrder(order)) return Future.value(false);
    return _save<List<ViewerTool>>(
      _viewerToolOrder,
      List.unmodifiable(order),
      (tools) => _prefs.setStringList(
          _keyViewerToolOrder, tools.map((tool) => tool.name).toList()),
      equals: listEquals,
    );
  }

  /// Returns false only for an unsupported tool or a current save failure.
  Future<bool> setViewerToolVisible(ViewerTool tool, bool visible) {
    if (!_configurableTools.contains(tool)) return Future.value(false);
    final hidden = {...hiddenViewerTools};
    if (visible) {
      hidden.remove(tool);
    } else {
      hidden.add(tool);
    }
    return _save<Set<ViewerTool>>(
      _hiddenViewerTools,
      Set.unmodifiable(hidden),
      (tools) => _prefs.setStringList(
          _keyHiddenViewerTools, tools.map((tool) => tool.name).toList()),
      equals: setEquals,
    );
  }

  bool _restoringToolbar = false;

  /// Whether Controls should disable toolbar edits, including on re-entry.
  bool get restoringToolbar => _restoringToolbar;

  /// Whether the saved layout differs from the default order and visibility.
  bool get toolbarCustomized =>
      hiddenViewerTools.isNotEmpty ||
      !listEquals(viewerToolOrder, defaultViewerToolOrder);

  /// Restores only toolbar preferences. On failure, keep confirmed saves so
  /// the next attempt can resume with the remaining hidden tools.
  Future<bool> restoreViewerToolbar() async {
    if (_restoringToolbar || _disposed) return false;
    _restoringToolbar = true;
    _notifyIfAlive();
    try {
      await waitForToolbarWrites();
      final hidden = hiddenViewerTools;
      if (!await setViewerToolOrder(defaultViewerToolOrder)) return false;
      for (final tool in hidden) {
        if (!await setViewerToolVisible(tool, true)) return false;
      }
      return true;
    } finally {
      _restoringToolbar = false;
      _notifyIfAlive();
    }
  }

  /// Waits for pending toolbar order and visibility saves before restoration.
  Future<void> waitForToolbarWrites() async {
    await Future.wait([_viewerToolOrder.pending, _hiddenViewerTools.pending]);
  }

  static bool _validSensitivity(Object? raw) =>
      raw is double && raw >= minDragSensitivity && raw <= maxDragSensitivity;

  static bool _validOrder(List<ViewerTool> order) =>
      order.length == defaultViewerToolOrder.length &&
      order.toSet().containsAll(defaultViewerToolOrder);

  static List<ViewerTool> _decodeOrder(Object? raw) {
    final tools = _decodeTools(raw);
    if (tools == null) return defaultViewerToolOrder;
    // Both previous formats had a Share slot. Only the six-tool version
    // needs the four direct tools appended after the saved permutation.
    if (tools.remove(ViewerTool.saveShare) &&
        tools.length == _originalRail.length &&
        tools.toSet().containsAll(_originalRail)) {
      return List.unmodifiable([
        ...tools,
        ...defaultViewerToolOrder.skip(_originalRail.length),
      ]);
    }
    return _validOrder(tools)
        ? List.unmodifiable(tools)
        : defaultViewerToolOrder;
  }

  static List<ViewerTool>? _decodeTools(Object? raw) {
    if (raw is! List) return null;
    final byName = {for (final tool in _configurableTools) tool.name: tool};
    final tools = <ViewerTool>[];
    for (final name in raw) {
      final tool = byName[name];
      if (tool == null || tools.contains(tool)) return null;
      tools.add(tool);
    }
    return tools;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  static RendererBackendMode _decode(Object? raw) {
    switch (raw) {
      case 'cpuOnly':
        return RendererBackendMode.cpuOnly;
      case 'gpuOnly':
        return RendererBackendMode.gpuOnly;
      case 'auto':
      default:
        return RendererBackendMode.auto;
    }
  }
}
