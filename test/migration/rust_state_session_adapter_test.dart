import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/services/engine/rust_state_session_adapter.dart';

SessionCheckpoint snapshot(int revision,
        {int session = 1,
        int generation = 0,
        String moduleId = 'number_wall',
        int? physicalGeneration}) =>
    SessionCheckpoint(
        sessionId: BigInt.from(session),
        revision: BigInt.from(revision),
        trajectoryGeneration: BigInt.from(generation),
        data: {
          'moduleId': moduleId,
          if (physicalGeneration != null)
            'physicalGeneration': BigInt.from(physicalGeneration),
          'params': {'prime': const SessionValue.number('9007199254740993')},
          'transparentBackground': true,
          'effects': {'glowEnabled': true},
          'view': {'zoom': 2.0},
          'trajectory': {'integrator': 'rk4'},
          'morphProgress': 0.5,
          'numberWallFrame': {
            'values': [
              ['9007199254740993']
            ]
          },
          'numberWallStatus': StateNumberWallStatus.composite,
        });

class FakeBackend implements RustStateSessionBackend {
  Completer<SessionReply>? pending;
  final calls = <SessionAction>[];
  final owners = <(BigInt, BigInt)>[];
  final scheduled = <(SessionWork, BigInt, BigInt)>[];
  int closes = 0, reads = 0;
  Object? error;
  SessionReply? response;
  SessionTicket? replaced;
  Completer<SessionTicket>? pendingSchedule;
  FakeTicket ticket = FakeTicket();
  @override
  Future<SessionReply> execute(
      SessionAction action, BigInt id, BigInt revision) async {
    calls.add(action);
    owners.add((id, revision));
    if (pending != null) return await pending!.future;
    if (error != null) throw error!;
    return response ?? SessionReply(snapshot(1));
  }

  @override
  Future<SessionReply> read() async {
    reads++;
    return response ?? SessionReply(snapshot(0));
  }

  @override
  Future<SessionTicket> schedule(SessionWork work, BigInt id, BigInt revision,
      {SessionTicket? replace}) async {
    scheduled.add((work, id, revision));
    replaced = replace;
    return pendingSchedule == null ? ticket : await pendingSchedule!.future;
  }

  @override
  Future<void> close() async {
    closes++;
  }
}

// Models the native begin commit independently of Dart polling. Revocation
// prevents a later begin, but cannot roll back a revision already published.
class CancellationBackend extends FakeBackend {
  int authoritativeRevision = 0;
  final admitted = <SessionAction>[];

  void beginWallWork() {
    if (ticket.closes == 0) authoritativeRevision++;
  }

  @override
  Future<SessionReply> read() async =>
      SessionReply(snapshot(authoritativeRevision));

  @override
  Future<SessionReply> execute(
      SessionAction action, BigInt id, BigInt revision) async {
    calls.add(action);
    owners.add((id, revision));
    if (id != BigInt.one) throw StateError('WrongSession');
    if (revision != BigInt.from(authoritativeRevision)) {
      throw StateError('StaleRevision');
    }
    admitted.add(action);
    return SessionReply(snapshot(++authoritativeRevision));
  }
}

class FakeTicket implements SessionTicket {
  int closes = 0, reads = 0;
  Completer<SessionWorkRead>? pending;
  SessionWorkRead value = const SessionWorkRead(StateWorkPhase.finished,
      wallStatus: StateNumberWallStatus.composite);
  @override
  Future<SessionWorkRead> read() async {
    reads++;
    return pending == null ? value : await pending!.future;
  }

  @override
  void close() {
    closes++;
  }
}

class FakeToken implements SessionToken {
  int closes = 0;
  @override
  void close() {
    closes++;
  }
}

SessionAction wheelAndKey({bool invalidSecond = false}) =>
    SessionAction.physical([
      SessionEvent(
          sequence: BigInt.from(41),
          sourceUs: -9223372036854775808,
          consumed: false,
          input: SessionInput.wheel(localX: 200, localY: 90, dy: -200)),
      SessionEvent(
          sequence: BigInt.from(42),
          consumed: false,
          input: invalidSecond
              ? SessionInput.wheel(localX: double.nan, localY: 0, dy: 1)
              : SessionInput.key(StateKey.right, StateKeyPhase.down))
    ], viewport: const StateViewport(width: 300, height: 240));

void main() {
  test('busy_then_lost_reply', () async {
    final backend = FakeBackend()..pending = Completer<SessionReply>();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    addTearDown(adapter.dispose);
    final first =
        adapter.apply(SessionAction.commands([SessionCommand.resetView()]));
    final action = wheelAndKey();
    expect((await adapter.apply(action)).admission, SessionAdmission.busy);
    expect(backend.calls.single.kind, SessionActionKind.commands);
    backend.pending!.complete(SessionReply(snapshot(7)));
    expect((await first).admission, SessionAdmission.accepted);
    final before = adapter.checkpoint;
    backend.pending = Completer<SessionReply>();
    final submission = adapter.apply(action);
    expect(backend.calls.last, same(action));
    expect(action.events.map((event) => event.sequence),
        [BigInt.from(41), BigInt.from(42)]);
    final committed = SessionReply(snapshot(8),
        physicalGeneration: BigInt.parse('9007199254740993'),
        keys: [StateKeyDisposition.handled],
        interactions: [StateInteraction.correction]);
    backend.response = committed;
    backend.pending!.completeError(StateError('reply lost'));
    final lost = await submission;
    expect(lost.admission, SessionAdmission.unresolved);
    expect(lost.reply, isNull);
    expect(adapter.checkpoint, same(before));
    expect(adapter.pendingPhysical, same(action));
    expect(action.viewerKeysEnabled, isTrue);
    expect(action.events.clear, throwsUnsupportedError);
    backend.pending = null;
    final recovered = await adapter.recoverPhysical();
    expect(recovered.admission, SessionAdmission.accepted);
    expect(adapter.checkpoint!.revision, before!.revision + BigInt.one);
    expect(recovered.reply!.keys, committed.keys);
    expect(recovered.reply!.interactions, committed.interactions);
    expect(recovered.reply!.physicalGeneration, committed.physicalGeneration);
    expect(adapter.pendingPhysical, isNull);
    final again = await adapter.recoverPhysical();
    expect(again.admission, SessionAdmission.rejected);
    expect(again.reply, isNull);
    expect(backend.calls.skip(1), [action, action]);
    expect(backend.owners.skip(1),
        List.filled(2, (before.sessionId, before.revision)));
  });

  test('failure before delivery and failed recovery retain Walk routing',
      () async {
    final backend = FakeBackend()..error = StateError('Physical(InvalidInput)');
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    addTearDown(adapter.dispose);
    final events = wheelAndKey().events.toList();
    final walk = SessionAction.physical(events,
        viewerKeysEnabled: false,
        viewport: const StateViewport(width: 300, height: 240));
    events.clear();
    final before = adapter.checkpoint;
    expect((await adapter.apply(walk)).admission, SessionAdmission.unresolved);
    backend.error = StateError('Conflict');
    expect((await adapter.recoverPhysical()).admission,
        SessionAdmission.unresolved);
    expect(adapter.checkpoint, same(before));
    backend.error = null;
    backend.response = SessionReply(snapshot(1),
        physicalGeneration: BigInt.zero,
        keys: [StateKeyDisposition.ignored],
        interactions: [StateInteraction.correction]);
    final result = await adapter.recoverPhysical();
    expect(result.admission, SessionAdmission.accepted);
    expect(result.reply!.keys, [StateKeyDisposition.ignored]);
    expect(backend.calls, [walk, walk, walk]);
    expect(backend.calls.last.viewerKeysEnabled, isFalse);
    expect(backend.calls.last.events, hasLength(2));
    expect(backend.owners, List.filled(3, (BigInt.one, BigInt.zero)));
  });

  test('rejected_or_conflicting_input', () async {
    final backend = FakeBackend()
      ..error = const PhysicalRejected('Physical(InvalidInput)');
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final before = adapter.checkpoint;
    final bad = wheelAndKey(invalidSecond: true);
    final rejected = await adapter.apply(bad);
    expect(rejected.admission, SessionAdmission.rejected);
    expect(rejected.error, same(backend.error));
    expect(adapter.pendingPhysical, isNull);
    expect(adapter.checkpoint, same(before));
    final corrected = wheelAndKey();
    backend.error = null;
    backend.response = SessionReply(snapshot(1),
        physicalGeneration: BigInt.zero,
        keys: [StateKeyDisposition.handled],
        interactions: [StateInteraction.correction]);
    expect(
        (await adapter.apply(corrected)).admission, SessionAdmission.accepted);
    expect(backend.calls, [bad, corrected]);
    expect(backend.owners, List.filled(2, (BigInt.one, BigInt.zero)));

    final lastGood = adapter.checkpoint;
    final next = SessionAction.physical([
      SessionEvent(
          sequence: BigInt.from(43),
          consumed: false,
          input: SessionInput.wall(1))
    ]);
    backend.error = StateError('lost');
    expect((await adapter.apply(next)).admission, SessionAdmission.unresolved);
    // An unrelated advance invalidated Rust's last receipt.
    backend.error = const PhysicalConflict();
    final conflict = await adapter.recoverPhysical();
    expect(conflict.admission, SessionAdmission.unresolved);
    expect(conflict.error, isA<PhysicalConflict>());
    backend.error = null;
    backend.response = SessionReply(snapshot(3));
    expect((await adapter.recoverPhysical()).admission,
        SessionAdmission.unresolved);
    expect((await adapter.refresh()).admission, SessionAdmission.unresolved);
    expect(adapter.pendingPhysical, same(next));
    expect(adapter.checkpoint, same(lastGood));
    expect(backend.calls.skip(2), [next, next]);
    expect(backend.owners.skip(2), List.filled(2, (BigInt.one, BigInt.one)));
    await adapter.dispose();
    expect(adapter.pendingPhysical, isNull);
  });

  test('invalid physical successes never publish effects or replace owners',
      () async {
    final owned = FakeToken();
    final backend = FakeBackend()
      ..response = SessionReply(snapshot(0), paramToken: owned);
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final before = adapter.checkpoint;
    final action = wheelAndKey();
    SessionCheckpoint malformed(Map<String, Object?> data) => SessionCheckpoint(
        sessionId: BigInt.one,
        revision: BigInt.one,
        trajectoryGeneration: BigInt.zero,
        data: data);
    for (final (checkpoint, generation) in [
      (snapshot(1, session: 2), BigInt.one),
      (snapshot(0), BigInt.one),
      (snapshot(2), BigInt.one),
      (
        malformed({
          'trajectoryFrame': {
            'sessionId': BigInt.one,
            'settingsGeneration': BigInt.one
          }
        }),
        BigInt.one
      ),
      (malformed({'trajectoryFrame': 'not a frame'}), BigInt.one),
      (malformed({'physicalGeneration': BigInt.two}), BigInt.one),
      (snapshot(1), null),
      (snapshot(1), -BigInt.one),
      (snapshot(1), BigInt.one << 64)
    ]) {
      final late = FakeToken();
      backend.response = SessionReply(checkpoint,
          physicalGeneration: generation,
          paramToken: owned,
          morphToken: late,
          keys: [StateKeyDisposition.handled],
          interactions: [StateInteraction.correction]);
      final result = await (backend.calls.isEmpty
          ? adapter.apply(action)
          : adapter.recoverPhysical());
      expect(result.admission, SessionAdmission.unresolved);
      expect(result.reply, isNull);
      expect(adapter.checkpoint, same(before));
      expect(adapter.pendingPhysical, same(action));
      expect([owned.closes, late.closes], [0, 1]);
    }
    for (final reply in [
      SessionReply(snapshot(1),
          physicalGeneration: BigInt.zero,
          keys: [StateKeyDisposition.handled, StateKeyDisposition.handled]),
      SessionReply(snapshot(1), physicalGeneration: BigInt.zero, interactions: [
        StateInteraction.correction,
        StateInteraction.correction
      ]),
    ]) {
      backend.response = reply;
      final invalid = await adapter.recoverPhysical();
      expect(invalid.admission, SessionAdmission.unresolved);
      expect(invalid.reply, isNull);
      expect(adapter.checkpoint, same(before));
    }
    backend.error = const PhysicalRejected('Physical(InvalidInput)');
    expect(
        (await adapter.recoverPhysical()).admission, SessionAdmission.rejected);
    expect(adapter.pendingPhysical, isNull);
    await adapter.dispose();
    expect(owned.closes, 1);
  });

  group('physical receipts after module selection', () {
    late FakeBackend backend;
    late RustStateSessionAdapter adapter;

    setUp(() async {
      backend = FakeBackend()
        ..response = SessionReply(snapshot(0, physicalGeneration: 0));
      adapter = (await RustStateSessionAdapter.create(
          enabled: true, loader: () async => backend))!;
      addTearDown(adapter.dispose);
    });

    Future<void> selectMandelbrot(int revision, int generation) async {
      backend.response = SessionReply(snapshot(revision,
          moduleId: 'mandelbrot', physicalGeneration: generation));
      final result = await adapter.apply(
          SessionAction.commands([SessionCommand.selectModule('mandelbrot')]));
      expect(result.admission, SessionAdmission.accepted);
    }

    SessionReply receipt(int revision, int generation, {bool silent = false}) =>
        SessionReply(
            snapshot(revision,
                moduleId: 'mandelbrot', physicalGeneration: generation),
            physicalGeneration: BigInt.from(generation),
            interactions: [if (!silent) StateInteraction.correction],
            keys: [if (!silent) StateKeyDisposition.handled]);

    for (final (fault, invalid) in [
      ('missing wheel and key effects', receipt(2, 1, silent: true)),
      ('backwards physical generation', receipt(2, 0)),
    ]) {
      test('$fault: keep input pending until a correct receipt arrives',
          () async {
        await selectMandelbrot(1, 1);
        final before = adapter.checkpoint!;
        final action = wheelAndKey();
        backend.response = invalid;
        for (final submit in [
          () => adapter.apply(action),
          adapter.recoverPhysical
        ]) {
          final result = await submit();
          expect(result.admission, SessionAdmission.unresolved);
          expect(result.reply, isNull);
          expect(adapter.checkpoint, same(before));
          expect(adapter.pendingPhysical, same(action));
          expect(
              (await adapter.refresh()).admission, SessionAdmission.unresolved);
          expect(backend.reads, 1);
        }

        backend.response = receipt(2, 1);
        final recovered = await adapter.recoverPhysical();
        expect(recovered.admission, SessionAdmission.accepted);
        expect(recovered.reply!.physicalGeneration, BigInt.one);
        expect(recovered.reply!.interactions, [StateInteraction.correction]);
        expect(recovered.reply!.keys, [StateKeyDisposition.handled]);
        expect(adapter.checkpoint!.revision, BigInt.two);
        expect(adapter.pendingPhysical, isNull);
        expect((await adapter.recoverPhysical()).admission,
            SessionAdmission.rejected);
        expect(backend.calls.skip(1), [action, action, action]);
        expect(backend.owners.skip(1),
            List.filled(3, (before.sessionId, BigInt.one)));
      });
    }

    test('valid first delivery needs no recovery', () async {
      await selectMandelbrot(1, 1);
      backend.response = receipt(2, 1);
      final result = await adapter.apply(wheelAndKey());
      expect(result.admission, SessionAdmission.accepted);
      expect(result.reply, same(backend.response));
      expect(adapter.pendingPhysical, isNull);
    });

    test('reply-only generation survives a legacy checkpoint', () async {
      backend.response = SessionReply(
          snapshot(1, moduleId: 'mandelbrot', generation: 3),
          physicalGeneration: BigInt.one);
      await adapter.apply(
          SessionAction.commands([SessionCommand.selectModule('mandelbrot')]));
      SessionReply legacy(BigInt generation) =>
          SessionReply(snapshot(2, moduleId: 'mandelbrot', generation: 3),
              physicalGeneration: generation,
              interactions: [StateInteraction.correction],
              keys: [StateKeyDisposition.handled]);
      backend.response = legacy(BigInt.zero);
      expect((await adapter.apply(wheelAndKey())).admission,
          SessionAdmission.unresolved);
      backend.response = legacy(BigInt.one);
      expect((await adapter.recoverPhysical()).admission,
          SessionAdmission.accepted);
    });

    test('deferred wall publication without an input reset preserves disposal',
        () async {
      await selectMandelbrot(1, 1);
      backend.response = receipt(2, 2, silent: true);
      final dispose = SessionAction.physical([
        SessionEvent(
            sequence: BigInt.from(40),
            consumed: false,
            input: SessionInput.disposeInput())
      ]);
      expect(
          (await adapter.apply(dispose)).admission, SessionAdmission.accepted);

      final wall = SessionWork.wall(SessionCommand.selectModule('number_wall',
          params: {'prime': const SessionValue.text('101')}));
      expect(
          (await adapter.schedule(wall)).admission, SessionAdmission.accepted);
      backend.ticket.value = SessionWorkRead(StateWorkPhase.finished,
          reply: SessionReply(snapshot(4, physicalGeneration: 2)));
      expect((await adapter.poll()).admission, SessionAdmission.accepted);
      adapter.cancelWork();

      backend.response = SessionReply(snapshot(5, physicalGeneration: 2),
          physicalGeneration: BigInt.two);
      expect((await adapter.apply(wheelAndKey())).admission,
          SessionAdmission.accepted);
      expect(adapter.pendingPhysical, isNull);
    });

    test('only unconsumed disposal allows silence until a module reset',
        () async {
      Future<SessionResult> disposeInput(int sequence,
              {bool consumed = false}) =>
          adapter.apply(SessionAction.physical([
            SessionEvent(
                sequence: BigInt.from(sequence),
                consumed: consumed,
                input: SessionInput.disposeInput())
          ]));
      backend.response = SessionReply(snapshot(1, physicalGeneration: 1),
          physicalGeneration: BigInt.one);
      expect((await disposeInput(38)).admission, SessionAdmission.accepted);
      backend.response = SessionReply(snapshot(2, physicalGeneration: 1),
          physicalGeneration: BigInt.one);
      final ignored = SessionAction.physical([
        SessionEvent(
            sequence: BigInt.from(39),
            consumed: false,
            input: SessionInput.key(StateKey.right, StateKeyPhase.down))
      ]);
      expect(
          (await adapter.apply(ignored)).admission, SessionAdmission.accepted);

      await selectMandelbrot(3, 2);
      backend.response = receipt(4, 2, silent: true);
      expect((await disposeInput(40, consumed: true)).admission,
          SessionAdmission.accepted);
      backend.response = receipt(5, 2, silent: true);
      final action = wheelAndKey();
      expect(
          (await adapter.apply(action)).admission, SessionAdmission.unresolved);
      expect(adapter.pendingPhysical, same(action));
      backend.response = receipt(5, 2);
      expect((await adapter.recoverPhysical()).admission,
          SessionAdmission.accepted);
    });
  });

  test('missing or misordered physical effects keep the receipt recoverable',
      () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    addTearDown(adapter.dispose);
    final before = adapter.checkpoint;
    SessionEvent event(int sequence, SessionInput input) => SessionEvent(
        sequence: BigInt.from(sequence), consumed: false, input: input);
    final action = SessionAction.physical([
      ...wheelAndKey().events,
      event(43, SessionInput.key(StateKey.right, StateKeyPhase.up)),
      event(44, SessionInput.pump(generation: BigInt.zero, deltaUs: 1)),
      event(45, SessionInput.focus(StateFocus.control)),
      event(46, SessionInput.key(StateKey.left, StateKeyPhase.down))
    ]);
    const keys = [
      StateKeyDisposition.handled,
      StateKeyDisposition.ignored,
      StateKeyDisposition.controlHandled
    ];
    const correction = StateInteraction.correction;
    for (final reply in [
      SessionReply(snapshot(1), physicalGeneration: BigInt.zero),
      SessionReply(snapshot(1),
          physicalGeneration: BigInt.zero,
          keys: [keys[1], keys[0], keys[2]],
          interactions: [correction]),
      SessionReply(snapshot(1),
          physicalGeneration: BigInt.zero,
          keys: [keys[0], keys[1], StateKeyDisposition.handled],
          interactions: [correction]),
      SessionReply(snapshot(1),
          physicalGeneration: BigInt.zero,
          keys: keys,
          interactions: [StateInteraction.end, correction]),
      SessionReply(snapshot(1),
          physicalGeneration: BigInt.zero,
          keys: keys,
          interactions: [correction, StateInteraction.start])
    ]) {
      backend.response = reply;
      final result = await (backend.calls.isEmpty
          ? adapter.apply(action)
          : adapter.recoverPhysical());
      expect(result.admission, SessionAdmission.unresolved);
      expect(result.reply, isNull);
      expect(adapter.checkpoint, same(before));
      expect(adapter.pendingPhysical, same(action));
    }
    backend.response = SessionReply(snapshot(1),
        physicalGeneration: BigInt.zero,
        keys: keys,
        interactions: [correction]);
    expect(
        (await adapter.recoverPhysical()).admission, SessionAdmission.accepted);

    // Disposed input still advances revisions but emits no further effects.
    backend.response =
        SessionReply(snapshot(2), physicalGeneration: BigInt.one);
    final dispose =
        SessionAction.physical([event(47, SessionInput.disposeInput())]);
    expect((await adapter.apply(dispose)).admission, SessionAdmission.accepted);
    backend.response =
        SessionReply(snapshot(3), physicalGeneration: BigInt.one);
    final ignored = SessionAction.physical(
        [event(48, SessionInput.key(StateKey.right, StateKeyPhase.down))]);
    expect((await adapter.apply(ignored)).admission, SessionAdmission.accepted);
  });

  test('physical u64 bounds and batch cap are enforced before dispatch',
      () async {
    final max = (BigInt.one << 64) - BigInt.one;
    SessionEvent pointer(BigInt sequence, BigInt id, BigInt buttons) =>
        SessionEvent(
            sequence: sequence,
            consumed: true,
            input: SessionInput.pointer(
                id: id,
                buttons: buttons,
                localX: -0.0,
                localY: 0,
                phase: StatePointerPhase.down,
                kind: StatePointerKind.mouse));
    SessionEvent pump(BigInt generation) => SessionEvent(
        sequence: max,
        consumed: false,
        input: SessionInput.pump(generation: generation, deltaUs: 0));
    Future<void> check(BigInt id, BigInt base, List<SessionEvent> events,
        {bool valid = false}) async {
      final backend = FakeBackend()
        ..response = SessionReply(SessionCheckpoint(
            sessionId: id,
            revision: base,
            trajectoryGeneration: BigInt.zero,
            data: {}));
      final adapter = (await RustStateSessionAdapter.create(
          enabled: true, loader: () async => backend))!;
      // Even u64::MAX is transported; Rust owns checked revision overflow.
      if (base == max) {
        backend.error = const PhysicalRejected('RevisionOverflow');
      } else {
        backend.response = SessionReply(
            SessionCheckpoint(
                sessionId: id,
                revision: base + BigInt.one,
                trajectoryGeneration: BigInt.zero,
                data: {}),
            physicalGeneration: max);
      }
      final action = SessionAction.physical(events);
      final result = await adapter.apply(action);
      if (valid && base != max) {
        expect(result.admission, SessionAdmission.accepted);
        expect(result.reply!.physicalGeneration, max);
      } else {
        expect(result.admission, SessionAdmission.rejected);
        expect(result.error, isA<PhysicalRejected>());
      }
      expect(adapter.pendingPhysical, isNull);
      expect(backend.owners, valid ? [(id, base)] : isEmpty);
      if (valid) expect(backend.calls.single.events, orderedEquals(events));
      await adapter.dispose();
    }

    final zero = BigInt.zero;
    for (final bad in [-BigInt.one, (BigInt.one << 64) + BigInt.from(41)]) {
      await check(bad, zero, [pump(zero)]);
      await check(zero, bad, [pump(zero)]);
      for (final event in [
        pointer(bad, zero, zero),
        pointer(zero, bad, zero),
        pointer(zero, zero, bad),
        pump(bad)
      ]) {
        await check(zero, zero, [event]);
      }
    }
    for (final value in [zero, max]) {
      await check(value, value, [pointer(value, value, value), pump(value)],
          valid: true);
    }
    final events =
        List.generate(65, (i) => pointer(BigInt.from(i), zero, zero));
    await check(zero, zero, events);
    await check(zero, zero, events.sublist(0, 64), valid: true);
  });

  test('empty physical reads do not create recoverable input', () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    addTearDown(adapter.dispose);
    final empty = SessionAction.physical([]);
    backend.response = SessionReply(snapshot(0));
    expect((await adapter.apply(empty)).admission, SessionAdmission.accepted);
    backend.error = StateError('lost');
    expect((await adapter.apply(empty)).admission, SessionAdmission.rejected);
    expect(
        (await adapter.recoverPhysical()).admission, SessionAdmission.rejected);
    expect(backend.calls, [empty, empty]);
  });

  test('dispose_during_recovery', () async {
    final param = FakeToken(), morph = FakeToken(), late = FakeToken();
    final backend = FakeBackend()
      ..response =
          SessionReply(snapshot(0), paramToken: param, morphToken: morph);
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    const work = SessionWork.trajectory();
    expect((await adapter.schedule(work)).admission, SessionAdmission.accepted);
    final before = adapter.checkpoint;
    final action = wheelAndKey();
    backend.error = StateError('lost');
    expect(
        (await adapter.apply(action)).admission, SessionAdmission.unresolved);
    Future<void> blocked(SessionAdmission expected) async {
      expect((await adapter.apply(wheelAndKey())).admission, expected);
      expect((await adapter.apply(SessionAction.commands([]))).admission,
          expected);
      expect((await adapter.schedule(work)).admission, expected);
      expect((await adapter.poll()).admission, expected);
      expect((await adapter.refresh()).admission, expected);
    }

    await blocked(SessionAdmission.unresolved);
    backend.pending = Completer<SessionReply>();
    final recovery = adapter.recoverPhysical();
    await blocked(SessionAdmission.busy);
    expect((await adapter.recoverPhysical()).admission, SessionAdmission.busy);
    expect(backend.calls, [action, action]);
    expect(backend.scheduled, hasLength(1));
    expect(backend.reads, 1);
    expect(backend.ticket.reads, 0);
    expect([param.closes, morph.closes, backend.ticket.closes], [0, 0, 0]);
    adapter.cancelWork();
    expect(backend.ticket.closes, 1);
    await adapter.dispose();
    backend.pending!.complete(SessionReply(snapshot(1),
        paramToken: param,
        morphToken: late,
        physicalGeneration: BigInt.zero,
        keys: [StateKeyDisposition.handled],
        interactions: [StateInteraction.correction]));
    final closed = await recovery;
    expect(closed.admission, SessionAdmission.closed);
    expect(closed.reply, isNull);
    expect(adapter.checkpoint, same(before));
    expect(adapter.pendingPhysical, isNull);
    expect(
        (await adapter.recoverPhysical()).admission, SessionAdmission.closed);
    await adapter.dispose();
    expect([
      param.closes,
      morph.closes,
      late.closes,
      backend.ticket.closes,
      backend.closes
    ], [
      1,
      1,
      1,
      1,
      1
    ]);
  });

  test('default-off and Web refusal do not load a backend', () async {
    var loads = 0;
    Future<RustStateSessionBackend> load() async {
      loads++;
      return FakeBackend();
    }

    expect(await RustStateSessionAdapter.create(loader: load), isNull);
    expect(
        await RustStateSessionAdapter.create(
            enabled: true, isWeb: true, loader: load),
        isNull);
    expect(loads, 0);
  });

  test('Busy admits no input; late disposal releases response owners',
      () async {
    final backend = FakeBackend()..pending = Completer<SessionReply>();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final action = SessionAction.commands([
      SessionCommand.param(
          'prime', const SessionValue.number('9007199254740993'))
    ]);
    final first = adapter.apply(action);
    expect((await adapter.apply(action)).admission, SessionAdmission.busy);
    expect(backend.calls, [action]);
    backend.pending!.complete(SessionReply(snapshot(1)));
    expect((await first).admission, SessionAdmission.accepted);
    backend.pending = Completer<SessionReply>();
    final retry = adapter.apply(action);
    expect(backend.calls, [action, action]);
    await adapter.dispose();
    final owner = FakeToken();
    backend.pending!.complete(SessionReply(snapshot(1), paramToken: owner));
    expect((await retry).admission, SessionAdmission.closed);
    expect(adapter.checkpoint!.revision, BigInt.one);
    expect(owner.closes, 1);
    await adapter.dispose();
    expect(backend.closes, 1);
  });

  test(
      'ordered editor/preset/load/history/deep-link commands and raw events stay exact',
      () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    const view =
        StateView(zoom: 1, panX: 0, panY: 0, rotX: 0, rotY: 0, rotZ: 0);
    final commands = [
      SessionCommand.param(
          'prime', const SessionValue.number('9007199254740993')),
      SessionCommand.selectModule('julia'),
      SessionCommand.applyPreset('julia',
          params: {'label': const SessionValue.text('9007199254740993')},
          view: view),
      // Decoded history and deep-link inputs use the same load seam, not live stores.
      for (final source in ['history', 'deep-link'])
        SessionCommand.load(
            moduleId: 'julia',
            params: {'label': SessionValue.text(source)},
            view: view,
            transparent: true),
    ];
    final action = SessionAction.commands(commands);
    expect((await adapter.apply(action)).admission, SessionAdmission.accepted);
    expect(backend.calls.single, same(action));
    expect(action.commands, orderedEquals(commands));
    final event = SessionEvent(
        sequence: BigInt.parse('18446744073709551614'),
        consumed: false,
        input: SessionInput.pump(
            generation: BigInt.parse('9007199254740993'), deltaUs: 123));
    backend.response = SessionReply(snapshot(2),
        physicalGeneration: BigInt.parse('9007199254740993'));
    expect((await adapter.apply(SessionAction.physical([event]))).admission,
        SessionAdmission.accepted);
    expect(backend.calls.last.events.single, same(event));
    final token = FakeToken();
    await adapter.apply(SessionAction.tickParams(token));
    expect(backend.calls.last.token, same(token));
    backend.error = UnsupportedError('operation not supported');
    final lastGood = adapter.checkpoint;
    expect(
        (await adapter.apply(SessionAction.commands(
                [SessionCommand.unsupported('capture')])))
            .admission,
        SessionAdmission.rejected);
    expect(adapter.checkpoint, same(lastGood));
    await adapter.dispose();
  });

  test(
      'wrong owner/older revision/frame generation cannot publish; equal reads can',
      () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    backend.response = SessionReply(snapshot(4, generation: 2));
    await adapter.refresh();
    for (final bad in [
      snapshot(5, session: 2, generation: 2),
      snapshot(3, generation: 2),
      snapshot(5, generation: 1),
      SessionCheckpoint(
          sessionId: BigInt.one,
          revision: BigInt.from(5),
          trajectoryGeneration: BigInt.two,
          data: {
            'trajectoryFrame': {
              'sessionId': BigInt.one,
              'settingsGeneration': BigInt.one
            }
          })
    ]) {
      final token = FakeToken();
      backend.response = SessionReply(bad, morphToken: token);
      expect((await adapter.refresh()).admission, SessionAdmission.rejected);
      expect(adapter.checkpoint!.revision, BigInt.from(4));
      expect(token.closes, 1);
    }
    backend.response = SessionReply(snapshot(4, generation: 2));
    expect((await adapter.refresh()).admission, SessionAdmission.accepted);
    await adapter.dispose();
  });

  test('checkpoint stays deeply detached and exact after close', () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final data = <String, Object?>{
      'text': const SessionValue.text('01'),
      'enum': StateNumberWallStatus.composite
    };
    final original = snapshot(1);
    backend.response = SessionReply(SessionCheckpoint(
        sessionId: BigInt.one,
        revision: BigInt.parse('18446744073709551614'),
        trajectoryGeneration: BigInt.zero,
        data: {...original.data, 'exact': data},
        hiddenOwners: {'physical input/pump state (Session-owned)'}));
    await adapter.refresh();
    data['text'] = const SessionValue.text('changed');
    final retained = adapter.checkpoint!;
    await adapter.apply(SessionAction.commands([]));
    expect(backend.owners.last, (BigInt.one, retained.revision));
    final afterRead = adapter.checkpoint!;
    await adapter.dispose();
    expect(adapter.checkpoint, same(afterRead));
    expect(retained.revision.toString(), '18446744073709551614');
    expect(
        ((retained.data['exact'] as Map)['text'] as SessionValue).value, '01');
    expect(
        retained.data.keys,
        containsAll([
          'moduleId',
          'params',
          'view',
          'trajectory',
          'effects',
          'transparentBackground',
          'morphProgress',
          'numberWallFrame',
          'numberWallStatus'
        ]));
    expect(retained.hiddenOwners, isNotEmpty);
    expect(() => (retained.data['effects'] as Map)['glowEnabled'] = false,
        throwsUnsupportedError);
    expect(
        () => ((retained.data['numberWallFrame'] as Map)['values'] as List)
            .clear(),
        throwsUnsupportedError);
  });

  test(
      'one borrowed service route replaces/cancels tickets; Finished is not prime',
      () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final first = backend.ticket;
    expect((await adapter.schedule(const SessionWork.trajectory())).admission,
        SessionAdmission.accepted);
    expect((await adapter.poll()).work!.verifiedPrime, isFalse);
    first.value = const SessionWorkRead(StateWorkPhase.finished,
        wallStatus: StateNumberWallStatus.verifiedPrime);
    expect((await adapter.poll()).work!.verifiedPrime, isTrue);
    final lastGood = adapter.checkpoint;
    first.value = SessionWorkRead(StateWorkPhase.failed,
        error: 'failed', reply: SessionReply(snapshot(9)));
    expect((await adapter.poll()).admission, SessionAdmission.rejected);
    expect(adapter.checkpoint, same(lastGood));
    backend.ticket = FakeTicket();
    await adapter
        .schedule(SessionWork.wall(SessionCommand.numberWallPrime('17')));
    expect(backend.replaced, same(first));
    expect(first.closes, 1);
    adapter.cancelWork();
    await adapter.dispose();
    expect(backend.ticket.closes, 1);
    expect(backend.scheduled, hasLength(2));
    expect(backend.calls, isEmpty);
  });

  test(
    'seeded wall replacements borrow the current ticket and exact revision',
    () async {
      const id = 9007199254740993, revision = 9007199254740995;
      final backend = FakeBackend()
        ..response = SessionReply(snapshot(revision, session: id));
      final adapter = (await RustStateSessionAdapter.create(
        enabled: true,
        loader: () async => backend,
      ))!;
      final first = backend.ticket
        ..value = const SessionWorkRead(StateWorkPhase.queued);
      SessionWork wall(int seed) => SessionWork.wall(
            SessionCommand.randomizeNumberWall(seed),
            maxTrialDivisions: 37,
          );
      expect(
        (await adapter.schedule(wall(-1))).admission,
        SessionAdmission.accepted,
      );
      expect(backend.replaced, isNull);
      final lastGood = adapter.checkpoint;
      backend.pendingSchedule = Completer<SessionTicket>();
      final replacing = adapter.schedule(wall(42));
      expect(backend.replaced, same(first));
      expect(
        (await adapter.schedule(wall(2147483648))).admission,
        SessionAdmission.busy,
      );
      expect(backend.scheduled, hasLength(2));
      expect(adapter.checkpoint, same(lastGood));
      backend.pendingSchedule!.completeError(StateError('replacement refused'));
      final rejected = await replacing;
      expect(rejected.admission, SessionAdmission.rejected);
      expect(rejected.error.toString(), contains('replacement refused'));
      expect(adapter.checkpoint, same(lastGood));
      expect(first.closes, 0);
      final retained = await adapter.poll();
      expect(retained.admission, SessionAdmission.accepted);
      expect(retained.work!.phase, StateWorkPhase.queued);

      // Begin advances the revision while the ticket is still replaceable.
      backend.pendingSchedule = null;
      backend.response = SessionReply(snapshot(revision + 1, session: id));
      expect((await adapter.refresh()).admission, SessionAdmission.accepted);
      backend.ticket = FakeTicket();
      expect(
        (await adapter.schedule(wall(2147483648))).admission,
        SessionAdmission.accepted,
      );
      expect(backend.replaced, same(first));
      expect(first.closes, 1);
      expect(backend.scheduled, hasLength(3));
      for (final (index, seed) in [-1, 42, 2147483648].indexed) {
        final (work, owner, expected) = backend.scheduled[index];
        expect(work.command!.kind, SessionCommandKind.randomizeNumberWall);
        expect(work.command!.data['seed'], seed);
        expect(work.maxTrialDivisions, 37);
        expect(owner, BigInt.from(id));
        expect(expected, BigInt.from(index == 2 ? revision + 1 : revision));
      }
      expect(backend.calls, isEmpty);
      await adapter.dispose();
      expect([first.closes, backend.ticket.closes], [1, 1]);
    },
  );

  test('seeded wall reads distinguish certification and retain prior undo',
      () async {
    SessionReply wall(int revision, String prime, List<List<String>> grid,
        {bool canUndo = false}) {
      final params = {'prime': SessionValue.text(prime)};
      return SessionReply(SessionCheckpoint(
          sessionId: BigInt.one,
          revision: BigInt.from(revision),
          trajectoryGeneration: BigInt.zero,
          data: {
            'moduleId': 'number_wall',
            'params': params,
            'numberWallFrame': {'params': params, 'values': grid},
            'numberWallStatus': StateNumberWallStatus.verifiedPrime,
            'canUndoNumberWallRandomization': canUndo,
          }));
    }

    final original = [
      ['1', '6']
    ];
    final backend = FakeBackend()..response = wall(0, '7', original);
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final work = SessionWork.wall(SessionCommand.randomizeNumberWall(42));
    final grid = [
      ['1', '12']
    ];
    final randomized = wall(2, '13', grid, canUndo: true);
    expect((await adapter.schedule(work)).admission, SessionAdmission.accepted);
    backend.ticket.value = SessionWorkRead(StateWorkPhase.finished,
        wallStatus: StateNumberWallStatus.verifiedPrime, reply: randomized);
    expect((await adapter.poll()).work!.verifiedPrime, isTrue);
    // The executor removes terminal entries. Release rather than replace them.
    adapter.cancelWork();
    expect(backend.ticket.closes, 1);
    grid.single.clear();
    final data = adapter.checkpoint!.data;
    final frame = data['numberWallFrame'] as Map;
    for (final source in [data, frame]) {
      final params = source['params'] as Map;
      final prime = params['prime'] as SessionValue;
      expect(prime.kind, SessionValueKind.text);
      expect(prime.value, '13');
      expect(params.clear, throwsUnsupportedError);
    }
    expect(frame['values'], [
      ['1', '12']
    ]);
    expect(data['canUndoNumberWallRandomization'], isTrue);

    for (final status in [StateNumberWallStatus.composite, null]) {
      backend.ticket = FakeTicket()
        ..value = SessionWorkRead(StateWorkPhase.finished, wallStatus: status);
      expect(
          (await adapter.schedule(work)).admission, SessionAdmission.accepted);
      expect(backend.replaced, isNull);
      final read = (await adapter.poll()).work!;
      expect(read.wallStatus, status);
      expect(read.verifiedPrime, isFalse);
      expect(adapter.checkpoint!.data, same(data));
      adapter.cancelWork();
      expect(backend.ticket.closes, 1);
    }
    final token = FakeToken();
    backend.ticket = FakeTicket()
      ..value = SessionWorkRead(StateWorkPhase.finished,
          wallStatus: StateNumberWallStatus.verifiedPrime,
          error: 'work error',
          reply: SessionReply(snapshot(3), morphToken: token));
    expect((await adapter.schedule(work)).admission, SessionAdmission.accepted);
    expect(backend.replaced, isNull);
    final lastGood = adapter.checkpoint;
    expect(backend.ticket.value.verifiedPrime, isFalse);
    final failed = await adapter.poll();
    expect(failed.admission, SessionAdmission.rejected);
    expect(failed.error, 'work error');
    expect(adapter.checkpoint, same(lastGood));
    expect(token.closes, 1);
    adapter.cancelWork();

    backend.response = randomized;
    expect((await adapter.refresh()).admission, SessionAdmission.accepted);
    expect(adapter.checkpoint!.data['canUndoNumberWallRandomization'], isTrue);
    backend.response = wall(3, '7', original);
    expect((await adapter.apply(SessionAction.undoWall())).admission,
        SessionAdmission.accepted);
    expect(backend.calls.single.kind, SessionActionKind.undoWall);
    expect(backend.owners.single, (BigInt.one, BigInt.two));
    expect(adapter.checkpoint!.data['canUndoNumberWallRandomization'], isFalse);
    final restored = adapter.checkpoint!.data['numberWallFrame'] as Map;
    expect(restored['values'], original);
    await adapter.dispose();
    expect(backend.ticket.closes, 1);
    expect(token.closes, 1);
  });

  test('cancel reconciles committed wall revision before the next mutation',
      () async {
    for (final (command, beginBeforeCancel) in [
      (SessionCommand.numberWallPrime('101'), true),
      (SessionCommand.numberWallPrime('101'), false),
      (SessionCommand.randomizeNumberWall(-1), true),
      (SessionCommand.randomizeNumberWall(-1), false),
    ]) {
      final backend = CancellationBackend();
      final adapter = (await RustStateSessionAdapter.create(
          enabled: true, loader: () async => backend))!;
      addTearDown(adapter.dispose);
      expect((await adapter.schedule(SessionWork.wall(command))).admission,
          SessionAdmission.accepted);
      final lastGood = adapter.checkpoint!;
      if (beginBeforeCancel) backend.beginWallWork();
      backend.ticket.pending = Completer<SessionWorkRead>();
      final delayed = adapter.poll();
      adapter.cancelWork();
      if (!beginBeforeCancel) backend.beginWallWork();
      final token = FakeToken();
      backend.ticket.pending!.complete(SessionWorkRead(StateWorkPhase.finished,
          wallStatus: StateNumberWallStatus.verifiedPrime,
          reply: SessionReply(snapshot(2), paramToken: token)));
      expect((await delayed).admission, SessionAdmission.rejected);
      expect(token.closes, 1);
      final authoritative = beginBeforeCancel ? BigInt.one : BigInt.zero;
      expect(BigInt.from(backend.authoritativeRevision), authoritative);
      expect(lastGood.revision, BigInt.zero);
      expect((await adapter.poll()).admission, SessionAdmission.rejected);
      expect(adapter.checkpoint, same(lastGood));
      final action = SessionAction.commands(
          [SessionCommand.selectModule('thomas_attractor', resetView: false)]);
      if (beginBeforeCancel) {
        final stale = await adapter.apply(action);
        expect(stale.admission, SessionAdmission.rejected);
        expect(stale.error.toString(), contains('StaleRevision'));
        expect(adapter.checkpoint, same(lastGood));
        expect(backend.admitted, isEmpty);
        expect(backend.owners, [(BigInt.one, BigInt.zero)]);
      }

      // Explicit reconciliation, not cancellation rollback or automatic retry.
      expect((await adapter.refresh()).admission, SessionAdmission.accepted);
      expect(adapter.checkpoint!.revision, authoritative);
      expect(backend.admitted, isEmpty);
      expect(
          (await adapter.apply(action)).admission, SessionAdmission.accepted);
      expect(backend.owners.last, (BigInt.one, authoritative));
      expect(backend.admitted, [action]);
      expect(backend.calls.length, beginBeforeCancel ? 2 : 1);
      expect(adapter.checkpoint!.revision, authoritative + BigInt.one);
      await adapter.dispose();
      await adapter.dispose();
      expect(backend.ticket.closes, 1);
      expect(token.closes, 1);
      expect(backend.closes, 1);
    }
  });

  test('timeline replace/cancel/dispose releases owned tokens once', () async {
    final backend = FakeBackend();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final params = FakeToken(), morph = FakeToken(), replacement = FakeToken();
    backend.response =
        SessionReply(snapshot(1), paramToken: params, morphToken: morph);
    await adapter.apply(SessionAction.startSeededParams(7));
    backend.response = SessionReply(snapshot(2), paramToken: replacement);
    await adapter
        .apply(SessionAction.startParams({'x': const SessionValue.float(1)}));
    expect(params.closes, 1);
    expect(morph.closes, 1);
    backend.response = SessionReply(snapshot(3));
    await adapter.apply(SessionAction.cancelParams(replacement));
    expect(replacement.closes, 1);
    await adapter.dispose();
    expect([params.closes, morph.closes, replacement.closes], [1, 1, 1]);
  });

  test(
      'cancelled generation and post-close delayed ticket results never publish',
      () async {
    for (final (work, dispose) in [
      (const SessionWork.trajectory(), false),
      (const SessionWork.trajectory(), true),
      (SessionWork.wall(SessionCommand.randomizeNumberWall(42)), true),
    ]) {
      final backend = FakeBackend();
      final adapter = (await RustStateSessionAdapter.create(
          enabled: true, loader: () async => backend))!;
      expect(
          (await adapter.schedule(work)).admission, SessionAdmission.accepted);
      final lastGood = adapter.checkpoint;
      backend.ticket.pending = Completer<SessionWorkRead>();
      final poll = adapter.poll();
      if (dispose) {
        await adapter.dispose();
      } else {
        adapter.cancelWork();
      }
      final token = FakeToken();
      backend.ticket.pending!.complete(SessionWorkRead(StateWorkPhase.finished,
          reply: SessionReply(snapshot(7), morphToken: token)));
      expect((await poll).admission,
          dispose ? SessionAdmission.closed : SessionAdmission.rejected);
      expect(adapter.checkpoint, same(lastGood));
      expect(adapter.checkpoint!.revision, BigInt.zero);
      expect(token.closes, 1);
      await adapter.dispose();
      expect(backend.ticket.closes, 1);
    }
    final backend = FakeBackend()..pendingSchedule = Completer<SessionTicket>();
    final adapter = (await RustStateSessionAdapter.create(
        enabled: true, loader: () async => backend))!;
    final scheduling = adapter.schedule(const SessionWork.trajectory());
    await adapter.dispose();
    backend.pendingSchedule!.complete(backend.ticket);
    expect((await scheduling).admission, SessionAdmission.closed);
    expect(backend.ticket.closes, 1);
  });
}
