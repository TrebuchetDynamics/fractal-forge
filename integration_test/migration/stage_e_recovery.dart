import 'dart:async';

import 'package:flutter_fractals/core/services/engine/rust_state_session_adapter.dart';
import 'package:flutter_test/flutter_test.dart';

/// Register each new session for disposal before the shared service shuts down.
Future<RustStateSessionAdapter> openDiagnosticSession(
  RustStateSessionBackend backend,
) async {
  final adapter = (await RustStateSessionAdapter.create(
    enabled: true,
    loader: () async => backend,
  ))!;
  addTearDown(adapter.dispose);
  expect(adapter.checkpoint!.revision, BigInt.zero);
  return adapter;
}

// Only the session ID is owner-specific. Preserve exact numeric strings and
// kinds: detached SessionValues do not have value equality.
Map<String, Object?> _snapshot(SessionCheckpoint state) => {
  'revision': state.revision,
  'trajectoryGeneration': state.trajectoryGeneration,
  'hiddenOwners': state.hiddenOwners,
  'data': {
    ...state.data,
    'params': (state.data['params'] as Map).map(
      (key, value) => MapEntry(key, (value.kind, value.value)),
    ),
  },
};

Map<String, Object?> _receipt(SessionReply reply) => {
  ..._snapshot(reply.checkpoint),
  'generation': reply.physicalGeneration,
  'interactions': reply.interactions,
  'keys': reply.keys,
};

class _DropOnce implements RustStateSessionBackend {
  _DropOnce(this.native);
  final RustStateSessionBackend native;
  final loss = StateError('Stage E: dropped committed physical reply');
  final calls = <(SessionAction, BigInt, BigInt)>[];
  final held = Completer<void>();
  final release = Completer<void>();
  bool holdNextRead = false;
  Map<String, Object?>? dropped;

  @override
  Future<SessionReply> read() async {
    final reply = await native.read();
    if (holdNextRead) {
      holdNextRead = false;
      held.complete();
      await release.future;
    }
    return reply;
  }

  @override
  Future<SessionReply> execute(
    SessionAction action,
    BigInt id,
    BigInt revision,
  ) async {
    calls.add((action, id, revision));
    final reply = await native.execute(action, id, revision);
    if (dropped != null) return reply;
    try {
      dropped = _receipt(reply);
    } finally {
      reply.paramToken?.close();
      reply.morphToken?.close();
    }
    throw loss;
  }

  @override
  Future<SessionTicket> schedule(
    SessionWork work,
    BigInt id,
    BigInt revision, {
    SessionTicket? replace,
  }) => native.schedule(work, id, revision, replace: replace);

  @override
  Future<void> close() => native.close();
}

// A fresh Rust physical owner starts with canvas focus.
SessionAction _batch({bool invalid = false, bool consumed = false}) =>
    SessionAction.physical([
      SessionEvent(
        sequence: BigInt.from(41),
        consumed: consumed,
        input: SessionInput.wheel(localX: 200, localY: 150, dy: -120),
      ),
      SessionEvent(
        sequence: BigInt.from(42),
        consumed: consumed,
        input: invalid
            ? SessionInput.wheel(localX: 200, localY: 150, dy: double.nan)
            : SessionInput.key(StateKey.left, StateKeyPhase.down),
      ),
    ], viewport: const StateViewport(width: 400, height: 300));

SessionReply _accepted(SessionResult result) {
  expect(
    result.admission,
    SessionAdmission.accepted,
    reason: '${result.error}',
  );
  return result.reply!;
}

void _silent(SessionResult result, SessionAdmission admission) {
  expect(result.admission, admission, reason: '${result.error}');
  expect(result.reply, isNull);
}

/// Compare a lost native commit with one fault-free execution, never a replay
/// computed by the test. A rejected batch, unlike a lost reply, can be edited.
Future<void> runPhysicalRecovery(
  RustStateSessionBackend Function() backend,
) async {
  final batch = _batch();
  final control = await openDiagnosticSession(backend());
  final initial = control.checkpoint!;
  final before = initial.data['view'] as StateView;
  final expected = _accepted(await control.apply(batch));
  final view = expected.checkpoint.data['view'] as StateView;
  expect(view.zoom, greaterThan(before.zoom));
  expect(view.panX, lessThan(before.panX));
  expect(expected.checkpoint.revision, initial.revision + BigInt.one);
  expect(expected.interactions, [StateInteraction.correction]);
  expect(expected.keys, [StateKeyDisposition.handled]);
  final reference = _receipt(expected);

  final transport = _DropOnce(backend());
  final fault = await openDiagnosticSession(transport);
  transport.holdNextRead = true;
  final read = fault.refresh();
  const limit = Duration(seconds: 5);
  try {
    await transport.held.future.timeout(limit);
    _silent(await fault.apply(batch).timeout(limit), SessionAdmission.busy);
    expect(fault.pendingPhysical, isNull);
    expect(transport.calls, isEmpty);
  } finally {
    transport.release.complete();
    _accepted(await read.timeout(limit));
  }
  final base = fault.checkpoint!;
  expect(base.sessionId, isNot(initial.sessionId));
  expect(_snapshot(base), _snapshot(initial));
  final lost = await fault.apply(batch);
  _silent(lost, SessionAdmission.unresolved);
  expect(lost.error, same(transport.loss));
  expect(fault.pendingPhysical, same(batch));
  expect(fault.checkpoint, same(base));
  expect(transport.dropped, reference);
  final call = (batch, base.sessionId, base.revision);
  expect(transport.calls, [call]);

  final recovered = _accepted(await fault.recoverPhysical());
  expect(_receipt(recovered), reference);
  expect(fault.pendingPhysical, isNull);
  final published = fault.checkpoint!;
  expect(published.sessionId, base.sessionId);
  expect(_snapshot(published), _snapshot(expected.checkpoint));
  _silent(await fault.recoverPhysical(), SessionAdmission.rejected);
  expect(fault.checkpoint, same(published));
  expect(transport.calls, [call, call]);
  final refreshed = _accepted(await fault.refresh());
  expect(_snapshot(refreshed.checkpoint), _snapshot(published));
  expect(refreshed.interactions, isEmpty);
  expect(refreshed.keys, isEmpty);
  // ignore: avoid_print
  print(
    'Stage E 41/42 busy -> unresolved -> recovered -> rejected '
    'delta=${published.revision - base.revision} generation=${recovered.physicalGeneration} '
    'zoom=${view.zoom} pan=(${view.panX},${view.panY}) '
    'interactions=${recovered.interactions} keys=${recovered.keys}',
  );

  final rejected = await openDiagnosticSession(backend());
  final original = rejected.checkpoint!;
  final bad = await rejected.apply(_batch(invalid: true));
  _silent(bad, SessionAdmission.rejected);
  expect(bad.error, isA<PhysicalRejected>());
  expect(bad.error.toString(), 'Physical(InvalidInput)');
  expect(rejected.pendingPhysical, isNull);
  expect(rejected.checkpoint, same(original));
  expect(
    _snapshot(_accepted(await rejected.refresh()).checkpoint),
    _snapshot(original),
  );
  expect(_receipt(_accepted(await rejected.apply(batch))), reference);

  final consumed = await openDiagnosticSession(backend());
  final start = consumed.checkpoint!;
  final quiet = _accepted(await consumed.apply(_batch(consumed: true)));
  expect(quiet.interactions, isEmpty);
  expect(quiet.keys, isEmpty);
  expect(_snapshot(quiet.checkpoint), {
    ..._snapshot(start),
    'revision': start.revision + BigInt.one,
  });
  // ignore: avoid_print
  print(
    'Stage E 41/42 ${bad.error} delta=0 corrected delta=1 matches control; '
    'consumed delta=1 unchanged view, no effects',
  );
}
