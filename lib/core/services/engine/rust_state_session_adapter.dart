import 'package:flutter/foundation.dart';
import 'rust_state_session_backend.dart';
export 'rust_state_session_backend.dart';

import 'rust_state_session_backend_stub.dart'
    if (dart.library.io) 'rust_state_session_backend_native.dart' as platform;

enum SessionAdmission {
  accepted,
  busy,
  closed,
  rejected,

  /// Physical input may have committed. Do not replay or overtake it.
  unresolved
}

bool _isU64(BigInt value) => !value.isNegative && value.bitLength <= 64;

class SessionResult {
  const SessionResult(this.admission, {this.reply, this.error, this.work});
  final SessionAdmission admission;
  final SessionReply? reply;
  final Object? error;
  final SessionWorkRead? work;
}

/// Inert diagnostic owner. Busy means the caller still owns ALL unaccepted input.
class RustStateSessionAdapter {
  RustStateSessionAdapter._(this._backend, this._checkpoint);
  final RustStateSessionBackend _backend;
  SessionCheckpoint? _checkpoint;
  SessionCheckpoint? get checkpoint => _checkpoint;
  SessionToken? _paramToken, _morphToken;
  SessionToken? get paramToken => _paramToken;
  SessionToken? get morphToken => _morphToken;
  SessionTicket? _ticket;
  bool _busy = false, _closed = false;
  ({SessionAction action, BigInt sessionId, BigInt revision})? _pending;
  PhysicalConflict? _conflict;
  BigInt _physicalGeneration = BigInt.zero;
  bool _inputDisposed = false;

  int _workGeneration = 0;
  Future<void>? _closing;
  final _released = Expando<bool>();

  /// Original nonempty input in flight or awaiting resolution, even on conflict.
  SessionAction? get pendingPhysical => _pending?.action;

  void _release(SessionOwnedHandle? handle) {
    if (handle == null || _released[handle] == true) return;
    _released[handle] = true;
    handle.close();
  }

  static Future<RustStateSessionAdapter?> create(
      {bool enabled = false,
      bool isWeb = kIsWeb,
      Future<RustStateSessionBackend> Function()? loader}) async {
    if (!enabled || isWeb || kIsWeb) return null;
    final backend = await (loader ?? platform.loadRustStateSession)();
    try {
      final initial = await backend.read();
      final adapter = RustStateSessionAdapter._(backend, initial.checkpoint);
      if (!adapter._publish(initial))
        throw StateError('Invalid initial session read');
      return adapter;
    } catch (_) {
      await backend.close();
      rethrow;
    }
  }

  bool _publish(SessionReply reply) {
    final next = reply.checkpoint;
    final previous = _checkpoint!;
    final frame = next.data['trajectoryFrame'];
    final staleFrame = frame is Map<String, Object?> &&
        (frame['sessionId'] != next.sessionId ||
            frame['settingsGeneration'] != next.trajectoryGeneration);
    if (_closed ||
        staleFrame ||
        next.sessionId != previous.sessionId ||
        next.revision < previous.revision ||
        next.trajectoryGeneration < previous.trajectoryGeneration) {
      _releaseReply(reply);
      return false;
    }
    // Older backends expose the physical generation only on the reply.
    final generation =
        next.data['physicalGeneration'] ?? reply.physicalGeneration;
    if (generation is BigInt && generation > _physicalGeneration) {
      _physicalGeneration = generation;
      _inputDisposed = false;
    }
    // Deferred wall work can change modules without resetting input. Only
    // fall back to module identity when a legacy reply omits the generation.
    if (generation == null &&
        next.data['moduleId'] != previous.data['moduleId']) {
      _inputDisposed = false;
    }
    _checkpoint = next.withHiddenOwners({
      ...next.hiddenOwners,
      if (_paramToken != null || reply.paramToken != null)
        'parameter timeline token',
      if (_ticket != null) 'scheduled service ticket',
    });
    if (reply.paramToken != null) {
      if (!identical(_paramToken, reply.paramToken)) _release(_paramToken);
      _paramToken = reply.paramToken;
    }
    if (!identical(_morphToken, reply.morphToken)) _release(_morphToken);
    _morphToken = reply.morphToken;
    return true;
  }

  void _releaseReply(SessionReply reply) {
    if (!identical(reply.paramToken, _paramToken)) _release(reply.paramToken);
    if (!identical(reply.morphToken, _morphToken)) _release(reply.morphToken);
  }

  Future<SessionResult> _admit(Future<SessionResult> Function() operation,
      {bool recovery = false}) async {
    if (_closed) return const SessionResult(SessionAdmission.closed);
    if (_busy) return const SessionResult(SessionAdmission.busy);
    if (_pending != null && (!recovery || _conflict != null)) {
      return SessionResult(SessionAdmission.unresolved, error: _conflict);
    }
    _busy = true;
    try {
      return await operation();
    } catch (error) {
      if (_closed) return SessionResult(SessionAdmission.closed, error: error);
      if (_pending != null) {
        if (error is PhysicalConflict) _conflict = error;
        if (error is! PhysicalRejected) {
          return SessionResult(SessionAdmission.unresolved, error: error);
        }
        _pending = null;
      }
      return SessionResult(SessionAdmission.rejected, error: error);
    } finally {
      _busy = false;
    }
  }

  Future<SessionResult> apply(SessionAction action) => _admit(() async {
        final before = _checkpoint!;
        if (action.kind == SessionActionKind.physical) {
          if (action.events.length > 64) {
            throw const PhysicalRejected('PhysicalBatchTooLarge');
          }
          // Validate before caching: the native codec can truncate wide BigInts.
          if (!_isU64(before.sessionId) ||
              !_isU64(before.revision) ||
              action.events.any((event) =>
                  !_isU64(event.sequence) ||
                  !event.data.values.whereType<BigInt>().every(_isU64))) {
            throw const PhysicalRejected('Physical value outside u64 range');
          }
          if (action.events.isNotEmpty) {
            _pending = (
              action: action,
              sessionId: before.sessionId,
              revision: before.revision
            );
            return _submitPhysical();
          }
        }
        final reply =
            await _backend.execute(action, before.sessionId, before.revision);
        if (!_publish(reply))
          return SessionResult(
              _closed ? SessionAdmission.closed : SessionAdmission.rejected);
        if (action.kind == SessionActionKind.cancelParams) {
          _release(_paramToken);
          _paramToken = null;
        }
        return SessionResult(SessionAdmission.accepted, reply: reply);
      });

  /// Resubmit only the original tuple under Rust's receipt guard. A known
  /// conflict stays unresolved without another call to the backend.
  Future<SessionResult> recoverPhysical() => _admit(() async {
        if (_pending == null)
          return const SessionResult(SessionAdmission.rejected);
        return _submitPhysical();
      }, recovery: true);

  Future<SessionResult> _submitPhysical() async {
    final pending = _pending!;
    final reply = await _backend.execute(
        pending.action, pending.sessionId, pending.revision);
    final next = reply.checkpoint;
    final generation = reply.physicalGeneration;
    if (_closed) {
      _releaseReply(reply);
      return const SessionResult(SessionAdmission.closed);
    }
    final frame = next.data['trajectoryFrame'];
    if (next.sessionId != pending.sessionId ||
        next.revision != pending.revision + BigInt.one ||
        !_isU64(next.revision) ||
        !_isU64(next.trajectoryGeneration) ||
        (frame != null && frame is! Map<String, Object?>) ||
        generation == null ||
        !_isU64(generation) ||
        generation < _physicalGeneration ||
        !_effectsFit(pending.action, reply) ||
        (next.data.containsKey('physicalGeneration') &&
            next.data['physicalGeneration'] != generation)) {
      _releaseReply(reply);
      return const SessionResult(SessionAdmission.unresolved);
    }
    if (!_publish(reply))
      return const SessionResult(SessionAdmission.unresolved);
    if (pending.action.events.any((event) =>
        !event.consumed && event.kind == SessionInputKind.disposeInput)) {
      _inputDisposed = true;
    }
    _pending = null;
    return SessionResult(SessionAdmission.accepted, reply: reply);
  }

  // Match the two ordered vectors without predicting gesture recognition.
  bool _effectsFit(SessionAction action, SessionReply reply) {
    // A module switch also advances generation, but leaves input live.
    if (_inputDisposed && reply.physicalGeneration == _physicalGeneration) {
      return reply.keys.isEmpty && reply.interactions.isEmpty;
    }

    var key = 0, interaction = 0;
    bool take(StateInteraction value) {
      if (interaction == reply.interactions.length ||
          reply.interactions[interaction] != value) return false;
      interaction++;
      return true;
    }

    StateFocus? focus;
    for (final event in action.events) {
      if (event.consumed) continue;
      if (event.kind == SessionInputKind.disposeInput) break;
      switch (event.kind) {
        case SessionInputKind.focus:
          focus = event.data['focus'] as StateFocus;
        case SessionInputKind.key:
          if (key == reply.keys.length) return false;
          final disposition = reply.keys[key++];
          final shortcut = action.viewerKeysEnabled &&
              event.data['phase'] == StateKeyPhase.down &&
              event.data['key'] != StateKey.unknown;
          // Focus is unknown until an unconsumed focus event in this batch.
          final valid = switch (focus) {
            null => shortcut || disposition != StateKeyDisposition.handled,
            StateFocus.control =>
              disposition == StateKeyDisposition.controlHandled,
            StateFocus.canvas when shortcut =>
              disposition == StateKeyDisposition.handled,
            _ => disposition == StateKeyDisposition.ignored,
          };
          if (!valid) return false;
        case SessionInputKind.wheel:
          if (!take(StateInteraction.correction)) return false;
        case SessionInputKind.pump:
          take(StateInteraction.end);
        case SessionInputKind.pointer:
          // An up may start both a tap and a gesture on remaining pointers.
          final phase = event.data['phase'];
          if (phase != StatePointerPhase.down && take(StateInteraction.start)) {
            if (phase == StatePointerPhase.up) take(StateInteraction.start);
          } else if (phase != StatePointerPhase.move) {
            take(StateInteraction.end);
          }
        case SessionInputKind.wall:
        case SessionInputKind.disposeInput:
          break;
      }
    }
    return key == reply.keys.length && interaction == reply.interactions.length;
  }

  Future<SessionResult> refresh() => _admit(() async {
        final reply = await _backend.read();
        if (!_publish(reply))
          return SessionResult(
              _closed ? SessionAdmission.closed : SessionAdmission.rejected);
        return SessionResult(SessionAdmission.accepted, reply: reply);
      });

  Future<SessionResult> schedule(SessionWork work) => _admit(() async {
        final generation = ++_workGeneration;
        final previous = _ticket;
        final state = _checkpoint!;
        final next = await _backend
            .schedule(work, state.sessionId, state.revision, replace: previous);
        if (_closed || generation != _workGeneration) {
          _release(next);
          return SessionResult(
              _closed ? SessionAdmission.closed : SessionAdmission.rejected);
        }
        _release(previous);
        _ticket = next;
        _checkpoint = _checkpoint!.withHiddenOwners({
          ..._checkpoint!.hiddenOwners,
          'scheduled service ticket',
        });
        return const SessionResult(SessionAdmission.accepted);
      });

  Future<SessionResult> poll() => _admit(() async {
        final ticket = _ticket;
        if (ticket == null)
          return const SessionResult(SessionAdmission.rejected);
        final generation = _workGeneration;
        final value = await ticket.read();
        if (_closed ||
            generation != _workGeneration ||
            !identical(ticket, _ticket)) {
          if (value.reply != null) _releaseReply(value.reply!);
          return SessionResult(
              _closed ? SessionAdmission.closed : SessionAdmission.rejected);
        }
        if (value.error != null || value.phase == StateWorkPhase.failed) {
          if (value.reply != null) _releaseReply(value.reply!);
          return SessionResult(SessionAdmission.rejected, error: value.error);
        }
        if (value.reply != null && !_publish(value.reply!)) {
          return const SessionResult(SessionAdmission.rejected);
        }
        return SessionResult(SessionAdmission.accepted, work: value);
      });

  /// Can invalidate an awaited poll without accepting another mutation.
  void cancelWork() {
    ++_workGeneration;
    _release(_ticket);
    _ticket = null;
  }

  Future<void> dispose() {
    if (_closing != null) return _closing!;
    _closed = true;
    _pending = null;
    _conflict = null;
    cancelWork();
    _release(_paramToken);
    _paramToken = null;
    _release(_morphToken);
    _morphToken = null;
    return _closing = _backend.close();
  }
}
