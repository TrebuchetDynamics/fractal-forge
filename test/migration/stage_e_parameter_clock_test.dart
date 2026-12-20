import 'dart:async';
import 'dart:convert';
import 'dart:io';

// Same locked hashing dependency as the Stage D projection.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/services/engine/rust_state_session_adapter.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../integration_test/migration/stage_e_parameter_clock.dart';

final _bytes = File(
  'migration/oracles/param-interpolation.json',
).readAsBytesSync();
final _oracle = jsonDecode(utf8.decode(_bytes)) as Map;
final _case = (_oracle['cases'] as List).singleWhere(
  (row) => row['id'] == 'mandelbrot' && row['seed'] == 1,
);
final _rows = _case['expected'] as List;

class _Token implements SessionToken {
  bool closed = false;
  @override
  void close() => closed = true;
}

// Replay the source rows, not the compiled projection or a second interpolator.
class _Backend implements RustStateSessionBackend {
  final token = _Token();
  final ticks = <BigInt>[];
  Completer<void>? pendingTick;
  bool reject = false, replace = false;
  int revision = 0, step = 0;

  SessionReply _reply([SessionToken? issued]) => SessionReply(
    SessionCheckpoint(
      sessionId: BigInt.one,
      revision: BigInt.from(revision),
      trajectoryGeneration: BigInt.zero,
      data: {
        'moduleId': 'mandelbrot',
        'params': _values(_rows[step]['params']),
      },
    ),
    paramToken: issued,
  );

  Map<String, SessionValue> _values(Map params) => {
    for (final key in params.keys)
      key as String: SessionValue.number('${params[key]}'),
  };

  @override
  Future<SessionReply> read() async {
    // A refresh holds the adapter across the first tick until the next event.
    if (revision != 0) await Future<void>.delayed(Duration.zero);
    return _reply();
  }

  @override
  Future<SessionReply> execute(
    SessionAction action,
    BigInt id,
    BigInt before,
  ) async {
    expect(id, BigInt.one);
    expect(before, BigInt.from(revision));
    if (revision < 2) {
      final loading = revision == 0;
      expect(
        action.kind,
        loading ? SessionActionKind.commands : SessionActionKind.startParams,
      );
      if (loading) expect(action.commands.single.kind, SessionCommandKind.load);
      final params = loading
          ? action.commands.single.data['params'] as Map
          : action.target;
      expect(
        params.map((k, v) => MapEntry(k, (v.kind, v.value))),
        _values(
          _case[loading ? 'from' : 'target'],
        ).map((k, v) => MapEntry(k, (v.kind, v.value))),
      );
      revision++;
      return _reply(loading ? null : token);
    }
    expect(action.kind, SessionActionKind.tickParams);
    ticks.add(before);
    expect(action.token, same(token));
    expect(token.closed, isFalse);
    if (pendingTick != null) await pendingTick!.future;
    if (reject) throw StateError('tick rejected');
    if (step < 36) {
      revision++;
      step++;
    }
    return _reply(replace ? _Token() : null);
  }

  @override
  Future<SessionTicket> schedule(
    SessionWork work,
    BigInt id,
    BigInt revision, {
    SessionTicket? replace,
  }) => throw UnsupportedError('unexpected work');

  @override
  Future<void> close() async {}
}

Future<RustStateSessionAdapter> _owner(_Backend backend) async {
  final adapter = (await RustStateSessionAdapter.create(
    enabled: true,
    loader: () async => backend,
  ))!;
  addTearDown(adapter.dispose);
  return adapter;
}

class _Trace {
  late Timer timer;
  int callbacks = 0;
  final lines = <String>[];

  Future<void> run(
    RustStateSessionAdapter adapter, {
    void Function(int)? onDelivery,
  }) => runZoned(
    () => runParameterClock(adapter),
    zoneSpecification: ZoneSpecification(
      print: (_, parent, zone, line) {
        lines.add(line);
        parent.print(zone, line);
      },
      createPeriodicTimer: (_, parent, zone, period, callback) {
        expect(period, const Duration(milliseconds: 16));
        return timer = parent.createPeriodicTimer(zone, period, (t) {
          callbacks++;
          onDelivery?.call(callbacks);
          callback(t);
        });
      },
    ),
  );
}

void main() {
  test('fixture_matches_oracle', () {
    expect(sha256.convert(_bytes).toString(), parameterOracleSha256);
    expect(_oracle['steps'], 36);
    expect(
      _oracle['scheduledTickMilliseconds'],
      parameterPeriod.inMilliseconds,
    );
    expect(parameterSamples, hasLength(37));
    expect(_rows, [
      for (final (step, sample) in parameterSamples.indexed)
        {'step': step, 'params': sample.params},
    ]);
    expect(parameterSamples.first.params, _case['from']);
    expect(parameterSamples.last.params, _case['target']);
  });

  test('slow_reply_keeps_ticks', () async {
    final backend = _Backend()..pendingTick = Completer<void>();
    final adapter = await _owner(backend);
    final trace = _Trace();
    late Future<SessionResult> contention;
    var queued = 0;
    final done = trace.run(
      adapter,
      onDelivery: (count) {
        if (count == 1) contention = adapter.refresh();
        if (backend.ticks.length == 1 && ++queued == 4) {
          backend.pendingTick!.complete();
        }
      },
    );
    await done.timeout(const Duration(seconds: 8));
    expect((await contention).admission, SessionAdmission.accepted);
    expect(queued, 4);
    expect(trace.callbacks, 36);
    expect(trace.timer.isActive, isFalse);
    expect(backend.ticks, [for (var i = 2; i <= 38; i++) BigInt.from(i)]);
    expect(adapter.checkpoint!.revision, BigInt.from(38));
    expect(adapter.paramToken, same(backend.token));
    expect(trace.lines, [
      for (final row in _rows)
        'Stage E params step=${row['step']} relativeRevision=${row['step']} params=${jsonEncode(row['params'])}',
      'Stage E params callbacks=36 accepted=36 busy=1 completed=unchanged',
    ]);
  });

  for (final replace in [false, true]) {
    test(
      'stopped_clock_is_inert: ${replace ? 'replacement' : 'rejection'}',
      () async {
        final backend = _Backend()
          ..reject = !replace
          ..replace = replace;
        final adapter = await _owner(backend);
        final trace = _Trace();
        await expectLater(
          trace.run(adapter).timeout(const Duration(seconds: 6)),
          throwsA(
            isA<StateError>().having(
              (e) => e.message,
              'reason',
              contains(replace ? 'parameter token changed' : 'tick rejected'),
            ),
          ),
        );
        expect(trace.timer.isActive, isFalse);
        expect(backend.ticks, [BigInt.two]);
        if (replace) {
          expect(backend.token.closed, isTrue);
          expect(adapter.paramToken, isNot(same(backend.token)));
        }
      },
    );
  }

  test(
    'stopped_clock_is_inert: disposal before delivery prevents admission',
    () async {
      final backend = _Backend();
      final adapter = await _owner(backend);
      final trace = _Trace();
      final done = trace.run(
        adapter,
        onDelivery: (_) => unawaited(adapter.dispose()),
      );
      await expectLater(
        done.timeout(const Duration(seconds: 6)),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'reason',
            contains('owner disposed'),
          ),
        ),
      );
      expect(trace.timer.isActive, isFalse);
      expect(backend.ticks, isEmpty);
    },
  );

  test('stopped_clock_is_inert: stalled admission is never retried', () async {
    final backend = _Backend()..pendingTick = Completer<void>();
    final adapter = await _owner(backend);
    final trace = _Trace();
    await expectLater(
      trace.run(adapter).timeout(const Duration(seconds: 8)),
      throwsA(
        isA<TimeoutException>()
            .having((e) => e.duration, 'limit', const Duration(seconds: 5))
            .having((e) => e.message, 'reason', contains('tick 1')),
      ),
    );
    backend.pendingTick!.complete();
    await Future<void>.delayed(Duration.zero);
    expect(trace.timer.isActive, isFalse);
    expect(backend.ticks, [BigInt.two]);
  });
}
