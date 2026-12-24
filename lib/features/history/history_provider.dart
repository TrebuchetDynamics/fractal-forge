import 'dart:async' show Timer, unawaited;
import 'package:flutter/foundation.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/models/history/history_entry.dart';
import 'package:flutter_fractals/features/history/history_favorites.dart';
import 'package:flutter_fractals/core/models/history/history_location.dart';
import 'package:flutter_fractals/features/history/history_replay.dart';
import 'package:flutter_fractals/features/history/history_window.dart';

/// Manages exploration history with back/forward navigation and favorites.
///
/// [HistoryProvider] tracks the user's journey through fractal space,
/// allowing them to:
/// - Navigate back to previously visited locations
/// - Navigate forward after going back
/// - Save favorite spots with custom names
/// - View and jump to any point in history
///
/// History is automatically persisted to local storage.
///
/// {@category State Management}
///
/// Example usage:
/// ```dart
/// final history = HistoryProvider(store: historyStore);
///
/// // Record current location
/// history.recordLocation(
///   moduleId: 'mandelbrot',
///   view: controller.view,
///   params: controller.params,
/// );
///
/// // Navigate back
/// if (history.canGoBack) {
///   await history.replayBack(controller);
/// }
/// ```
class HistoryProvider extends ChangeNotifier {
  final HistoryStore _store;

  /// All recorded history entries (oldest first).
  List<HistoryEntry> _history = [];

  /// Current position in history (index into _history).
  /// -1 means no history, 0+ is the index.
  int _currentIndex = -1;

  /// User's saved favorite locations.
  List<HistoryEntry> _favorites = [];

  /// Debounce timer to avoid recording too many entries during quick navigation.
  Timer? _debounceTimer;
  void Function()? _pendingRecord;
  static const Duration _debounceDelay = Duration(milliseconds: 500);

  /// Last recorded state to detect meaningful changes.
  HistoryEntry? _lastRecorded;

  bool _disposed = false;
  int _replayGeneration = 0;
  HistoryEntry? _pendingTarget;
  HistoryEntry? _pendingStart;
  ({FractalController controller, Object animation, bool movesView})? _edit;

  void _invalidateReplay() {
    ++_replayGeneration;
    _pendingTarget = null;
    _pendingStart = null;
  }

  HistoryEntry _controllerSnapshot(FractalController controller) =>
      HistoryEntry.fromState(
        moduleId: controller.module.id,
        view: controller.view,
        params: controller.params,
      );

  /// Commit the toolbar Edit baseline now, even if viewer entry is still pending.
  void startEdit(FractalController controller) {
    if (_disposed) return;
    _invalidateReplay();
    cancelEdit();
    recordLocation(
      moduleId: controller.module.id,
      view: controller.view,
      params: controller.params,
      immediate: true,
    );
    controller.randomizeEditParams();
    // Cancelling a pending Number Wall replay can repeat the baseline;
    // flush that notification before taking ownership of the animation.
    _flushPendingRecord();
    final animation = controller.paramAnimation;
    if (animation != null && controller.isAnimatingParams) {
      _edit = (
        controller: controller,
        animation: animation,
        movesView: controller.paramAnimationOwnsView,
      );
    }
  }

  /// Discard only the interpolation started by this Edit, never its replacement.
  void cancelEdit() {
    final edit = _edit;
    _edit = null;
    if (edit != null &&
        identical(edit.controller.paramAnimation, edit.animation)) {
      edit.controller.cancelParamAnimation();
    }
  }

  bool _ownsEdit(FractalController controller) =>
      identical(_edit?.controller, controller) &&
      identical(_edit?.animation, controller.paramAnimation);

  bool _atEditStart(FractalController controller) {
    final start = _lastRecorded!;
    return isSameHistoryLocation(
      moduleId: controller.module.id,
      view: controller.view,
      params: controller.params,
      otherModuleId: start.moduleId,
      otherView: start.view,
      otherParams: start.params,
    );
  }

  /// The viewer can undo a live Edit without a previous committed entry.
  bool canReplayBack(FractalController controller) =>
      canGoBack || (_ownsEdit(controller) && !_atEditStart(controller));

  /// Replays from the committed cursor; pending clicks never speculate a cursor.
  Future<bool> replayBack(FractalController controller,
      {bool Function()? shouldCommit}) {
    if (_ownsEdit(controller)) {
      // Undo can already be enabled by earlier history before frame one.
      // Cancel the Edit without stepping past its start or adding a duplicate.
      if (_atEditStart(controller)) {
        cancelEdit();
        return Future.value(false);
      }
      return _replay(currentEntry!, controller,
          favorite: false, shouldCommit: shouldCommit, interruptEdit: true);
    }
    return canGoBack
        ? replayEntry(_history[_currentIndex - 1], controller,
            shouldCommit: shouldCommit)
        : Future.value(false);
  }

  Future<bool> replayForward(FractalController controller,
          {bool Function()? shouldCommit}) =>
      canGoForward
          ? replayEntry(_history[_currentIndex + 1], controller,
              shouldCommit: shouldCommit)
          : Future.value(false);

  Future<bool> replayEntry(HistoryEntry entry, FractalController controller,
          {bool Function()? shouldCommit}) =>
      _replay(entry, controller, favorite: false, shouldCommit: shouldCommit);

  Future<bool> replayFavorite(HistoryEntry entry, FractalController controller,
          {bool Function()? shouldCommit}) =>
      _replay(entry, controller, favorite: true, shouldCommit: shouldCommit);

  Future<bool> _replay(HistoryEntry entry, FractalController controller,
      {required bool favorite,
      bool Function()? shouldCommit,
      bool interruptEdit = false}) async {
    if (_disposed) return false;
    _invalidateReplay();
    cancelPendingRecord();
    final generation = _replayGeneration;
    bool targetPresent() =>
        (favorite ? _favorites : _history).any((e) => e.id == entry.id);
    if (!targetPresent()) return false;
    _pendingTarget = entry;
    _pendingStart = _controllerSnapshot(controller);
    bool ownsReplay() =>
        !_disposed &&
        generation == _replayGeneration &&
        identical(_pendingTarget, entry) &&
        targetPresent() &&
        (shouldCommit?.call() ?? true);
    try {
      return await applyHistoryEntryToController(entry, controller,
          shouldCommit: ownsReplay, onCommitted: () {
        // This is the authoritative event, before controller observers run.
        // Never roll it back based on the Future result after a reentrant replay.
        final committed = _controllerSnapshot(controller);
        // Branch only on acceptance. The frozen frame becomes Redo without
        // ever publishing it as a speculative cursor position.
        if (interruptEdit) {
          _append(_withUniqueId(_pendingStart!));
          unawaited(_store.saveHistory(_history));
        }
        _pendingTarget = null;
        _pendingStart = null;
        if (favorite) {
          _doRecordLocation(
              committed.moduleId, committed.view, committed.params);
        } else {
          _currentIndex = _history.indexWhere((e) => e.id == entry.id);
          _lastRecorded = committed;
          _notifyIfAlive();
        }
      });
    } finally {
      if (generation == _replayGeneration) _invalidateReplay();
    }
  }

  void _notifyIfAlive() {
    if (!_disposed) notifyListeners();
  }

  /// Creates a new [HistoryProvider].
  HistoryProvider({required HistoryStore store}) : _store = store {
    _loadFromStorage();
  }

  /// Whether navigation to a previous location is possible.
  bool get canGoBack => _currentIndex > 0;

  /// Whether navigation to a later location is possible.
  ///
  /// Only available after going back.
  bool get canGoForward => _currentIndex < _history.length - 1;

  /// The current history entry, if any.
  HistoryEntry? get currentEntry =>
      _currentIndex >= 0 && _currentIndex < _history.length
          ? _history[_currentIndex]
          : null;

  /// All history entries (oldest first).
  List<HistoryEntry> get history => List.unmodifiable(_history);

  /// Number of entries in history.
  int get historyCount => _history.length;

  /// Current position in history (1-indexed for display).
  int get currentPosition => _currentIndex + 1;

  /// All saved favorites.
  List<HistoryEntry> get favorites => List.unmodifiable(_favorites);

  /// Number of saved favorites.
  int get favoritesCount => _favorites.length;

  void _loadFromStorage() {
    final restored = HistoryRestorePolicy.restore(
      history: _store.loadHistory(),
      favorites: _store.loadFavorites(),
      maxHistoryEntries: HistoryStore.maxHistoryEntries,
      maxFavoriteEntries: HistoryStore.maxFavoriteEntries,
    );
    _history = restored.history;
    _favorites = restored.favorites;
    _currentIndex = restored.currentIndex;
    _lastRecorded = restored.currentEntry;
  }

  /// Records the current location in history.
  ///
  /// If the user has gone back and then makes a change,
  /// forward history is discarded (like a browser).
  ///
  /// Debounces rapid changes to avoid cluttering history unless [immediate]
  /// is set. An immediate record first commits any pending manual edit and
  /// returns the new entry, or null if there is nothing new to record.
  /// [replace] lets an immediate record update the given entry in place, but
  /// only if it is still the current tip for the same module.
  HistoryEntry? recordLocation({
    required String moduleId,
    required FractalViewState view,
    required Map<String, Object> params,
    bool immediate = false,
    HistoryEntry? replace,
  }) {
    if (_disposed) return null;
    final edit = _edit;
    if (edit != null) {
      // A camera Edit owns the whole glide, even if a gesture takes over
      // the camera and only its numeric parameters finish interpolating.
      final start = _lastRecorded!;
      if (!immediate &&
          identical(edit.controller.paramAnimation, edit.animation) &&
          moduleId == start.moduleId &&
          (edit.movesView ||
              view.pan == start.view.pan &&
                  view.zoom == start.view.zoom &&
                  view.rotation == start.view.rotation &&
                  view.deepAnchor == start.view.deepAnchor &&
                  view.trajectory == start.view.trajectory)) {
        if (edit.controller.isAnimatingParams) return null;
        // The last frame is the endpoint, not the start of another debounce.
        immediate = true;
      }
      cancelEdit();
    }
    final pendingStart = _pendingStart;
    if (pendingStart != null) {
      if (isSameHistoryLocation(
        moduleId: moduleId,
        view: view,
        params: params,
        otherModuleId: pendingStart.moduleId,
        otherView: pendingStart.view,
        otherParams: pendingStart.params,
      )) return null;
      // A genuinely changed committed view is an edit, not replay status noise.
      _invalidateReplay();
    }
    if (immediate) {
      _flushPendingRecord();
      return _doRecordLocation(moduleId, view, params, replace: replace);
    }
    final viewSnapshot = snapshotHistoryView(view);
    final paramsSnapshot = snapshotHistoryParams(params);

    _debounceTimer?.cancel();
    _pendingRecord =
        () => _doRecordLocation(moduleId, viewSnapshot, paramsSnapshot);
    _debounceTimer = Timer(_debounceDelay, _flushPendingRecord);
    return null;
  }

  void _flushPendingRecord() {
    final record = _pendingRecord;
    cancelPendingRecord();
    record?.call();
  }

  HistoryEntry? _doRecordLocation(
    String moduleId,
    FractalViewState view,
    Map<String, Object> params, {
    HistoryEntry? replace,
  }) {
    var entry = HistoryEntry.fromState(
      moduleId: moduleId,
      view: view,
      params: params,
    );

    // Skip if essentially the same location as the last entry
    if (_lastRecorded != null && _lastRecorded!.isSameLocation(entry)) {
      return null;
    }

    entry = _withUniqueId(entry);
    if (replace != null &&
        replace.moduleId == moduleId &&
        identical(currentEntry, replace) &&
        !canGoForward) {
      _history = List.of(_history)..[_currentIndex] = entry;
    } else {
      _append(entry);
    }
    _lastRecorded = entry;
    unawaited(_store.saveHistory(_history));
    _notifyIfAlive();
    return entry;
  }

  // A coarse browser clock can give the baseline and endpoint (including
  // an interrupted frame) the same ID. Replay selects the cursor by ID.
  HistoryEntry _withUniqueId(HistoryEntry entry) {
    var id = entry.visitedAt.microsecondsSinceEpoch;
    while (_history.any((other) => other.id == entry.id)) {
      entry = entry.copyWith(id: (++id).toString());
    }
    return entry;
  }

  void _append(HistoryEntry entry) {
    final window = HistoryWindowPolicy.append(
      entries: _history,
      currentIndex: _currentIndex,
      entry: entry,
      maxEntries: HistoryStore.maxHistoryEntries,
    );
    _history = window.entries;
    _currentIndex = window.currentIndex;
  }

  /// Cursor-only compatibility API. Production navigation uses [replayBack].
  /// Navigates back to the previous location in history.
  ///
  /// Returns the entry to navigate to, or null if [canGoBack] is false.
  HistoryEntry? goBack() {
    if (!canGoBack) return null;
    return jumpToIndex(_currentIndex - 1);
  }

  /// Cursor-only compatibility API. Production navigation uses [replayForward].
  /// Navigates forward to the next location in history.
  ///
  /// Returns the entry to navigate to, or null if [canGoForward] is false.
  HistoryEntry? goForward() {
    if (!canGoForward) return null;
    return jumpToIndex(_currentIndex + 1);
  }

  /// Cursor-only compatibility API; does not replay the controller.
  /// Jumps to a specific entry in history by index.
  HistoryEntry? jumpToIndex(int index) {
    if (index < 0 || index >= _history.length) return null;
    _invalidateReplay();
    _selectHistoryIndex(index);
    _notifyIfAlive();
    return _history[_currentIndex];
  }

  void _selectHistoryIndex(int index) {
    assert(index >= 0 && index < _history.length);
    // A debounced record captures pre-navigation controller state. If it fires
    // after an explicit history jump, it can silently truncate forward history
    // and move the current entry away from the user's selected replay point.
    cancelPendingRecord();
    _currentIndex = index;
    _lastRecorded = _history[index];
  }

  /// Jumps to a specific entry in history by ID.
  HistoryEntry? jumpToEntry(String entryId) {
    final index = _history.indexWhere((e) => e.id == entryId);
    if (index < 0) return null;
    return jumpToIndex(index);
  }

  /// Saves the current location as a favorite.
  ///
  /// Uses a live [controller] snapshot when supplied; otherwise copies the
  /// current history entry, which can lag while the camera is moving.
  Future<void> saveCurrentAsFavorite(String name,
      {FractalController? controller}) async {
    final entry =
        controller == null ? currentEntry : _controllerSnapshot(controller);
    if (entry != null) await saveAsFavorite(entry, name);
  }

  /// Saves a specific entry as a favorite.
  Future<void> saveAsFavorite(HistoryEntry entry, String name) async {
    final favorite = entry.copyWith(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      visitedAt: DateTime.now(),
    );

    _favorites = HistoryFavoritesPolicy.append(
      favorites: _favorites,
      favorite: favorite,
      maxFavorites: HistoryStore.maxFavoriteEntries,
    );
    await _store.saveFavorites(_favorites);
    _notifyIfAlive();
  }

  /// Removes a favorite by ID.
  Future<void> removeFavorite(String favoriteId) async {
    _favorites.removeWhere((f) => f.id == favoriteId);
    await _store.saveFavorites(_favorites);
    _notifyIfAlive();
  }

  /// Renames a favorite.
  Future<void> renameFavorite(String favoriteId, String newName) async {
    final index = _favorites.indexWhere((f) => f.id == favoriteId);
    if (index < 0) return;

    _favorites[index] = _favorites[index].copyWith(name: newName);
    await _store.saveFavorites(_favorites);
    _notifyIfAlive();
  }

  /// Checks if the current location is saved as a favorite.
  bool isCurrentFavorite() {
    if (currentEntry == null) return false;
    return _favorites.any((f) => f.isSameLocation(currentEntry!));
  }

  void _clearInMemoryHistory() {
    _invalidateReplay();
    cancelPendingRecord();
    _history.clear();
    _currentIndex = -1;
    _lastRecorded = null;
  }

  /// Clears all history.
  Future<void> clearHistory() async {
    _clearInMemoryHistory();
    await _store.clearHistory();
    _notifyIfAlive();
  }

  /// Clears all favorites.
  Future<void> clearFavorites() async {
    _favorites.clear();
    await _store.clearFavorites();
    _notifyIfAlive();
  }

  /// Applies a history entry to a controller-like object.
  ///
  /// Complete-state controllers should expose `loadState` so replay switches to
  /// the recorded module before applying module-specific params. Legacy test
  /// doubles without `loadState` keep the old structural update sequence.
  Future<bool> applyToController(HistoryEntry entry, Object controller) =>
      applyHistoryEntryToController(entry, controller);

  /// Cancels pending recording, including any owned Edit animation.
  void cancelPendingRecord() {
    cancelEdit();
    _debounceTimer?.cancel();
    _debounceTimer = null;
    _pendingRecord = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _invalidateReplay();
    cancelPendingRecord();
    super.dispose();
  }
}
