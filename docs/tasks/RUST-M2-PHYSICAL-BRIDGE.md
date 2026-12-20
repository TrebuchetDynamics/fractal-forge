# RUST-M2-PHYSICAL-BRIDGE — Typed raw physical transport

## Boundary and API

This implements the inert transport from
[the physical transport design](RUST-PLAN-10.md#physical-transport), using the
existing [physical clocks](RUST-M2-PHYSICAL-TIME.md#api-and-clocks) and
[planned engine boundary](../engineering/spec.md#planned-rust-engine-boundary).
The [domain ownership ADR](../adr/0005-rust-owns-all-mathematical-domain-logic.md)
and [target-specific qualification limits](../adr/0006-native-demonstration-performance-is-target-specific.md)
remain unchanged. Flutter retains arena, focus, nested-control, HUD and keyboard
routing. This does not enable a flag or replace the production camera owner.

[`api.rs`](../../rust/crates/fractal-bridge/src/api.rs) adds:

- Opaque `StatePhysicalInput` constructors for pointer, wheel, key, focus, wall,
  pump and `dispose_input` (Dart `disposeInput`, avoiding opaque-handle `dispose`).
  Pointer phases/kinds, keys/phases and focus are typed enums, not string commands.
- Opaque `StatePhysicalEvent::new(sequence, source_us, consumed, input)`.
  Source time is optional; source, wall and pump clocks remain separate.
- `StateViewport { width, height }`, optionally supplied per batch in logical pixels.
  No camera deltas, resolved scale geometry or Flutter camera math cross this seam.
- `StateSession::physical_generation()`, a locked read of the actual owner, including
  before the first event. Callers must not fabricate an initial zero.
- `StateSession::apply_physical_async`, generated as `Future<StatePhysicalResult>`.
  It uses the existing FRB pool and the same Session mutex as snapshots, commands,
  work and shutdown. It calls core `Session::apply_physical` once per batch and
  captures generation before releasing that lock.
- Detached result getters `snapshot`, `generation`, `interactions` and `keys`.
  Ordered logical vectors are copied on read; the snapshot is retained independently
  of later mutation or shutdown. Raw candidate camera updates are deliberately not
  exported: the normalized snapshot is the only camera result.

All identity, revision, pointer, button, sequence and generation fields retain Rust
`u64` and generated Dart `BigInt`. Source/wall/delta times retain Rust `i64` and
FRB `PlatformInt64` (native Dart integer, Web BigInt); no float conversion is added.
Validation stays in core, including consumed routing, sequence monotonicity, invalid
geometry, negative pump deltas and checked time arithmetic. Rejected batches do not
publish visible state or hidden pointer/time/generation changes. Empty batches do
not increment revision; each accepted nonempty batch publishes once. Abandoned
pump generations still consume sequence and publish the original no-op revision.

## Recovering one missing reply (#921)

Use `StateSession::submit_physical_async(session_id, expected_revision, viewport,
viewer_keys_enabled, events)` **from the first attempt**. Dart receives a
`Future<StatePhysicalAttempt>` from `submitPhysicalAsync`. Keep the original
base and raw inputs until the reply arrives. A missing reply is not a rejection:
resubmit the same values, even if the original may still be running. The existing
Session mutex serializes both attempts. Strict `apply_physical_async` still rejects
stale revisions and does not create a receipt.

Read `status()` before using `result()` or `rejectionReason()`:

- `Applied`: at the current base, core calls `apply_physical_routed` once. Pass
  `viewerKeysEnabled: false` for Walk. Empty input only reads the current state;
  it neither publishes nor replaces the receipt.
- `Recovered`: the original base and the last nonempty submission match, and the
  session is still at that commit. Both successes return the same detached result
  format. Session keeps only the raw request, base and committed revisions,
  generation and ordered interactions/keys, not a second camera or snapshot.
- `Conflict`: wrong session, or a noncurrent base without an exact current receipt.
  Reconcile with the live snapshot; do not rebase and replay gesture deltas. Any
  intervening publication prevents recovery. Matching includes event order, sequence,
  optional source time, consumption, variant and all payload fields, viewport and
  viewer-key routing. Floats match by bits, including signed zero and consumed NaNs.
- `Rejected`: at the current base only, `rejectionReason()` gives the core error.
  For example, correct `Physical(InvalidInput)` on event 42 and resubmit 41–42 at
  the same base. More than 64 raw events gives `PhysicalBatchTooLarge`; no prefix
  is applied. Neither failure status returns a result or changes the prior receipt.

Transport, poisoned-lock and closed-session errors remain errors, not statuses.
Retained results are usable after shutdown.

## Verification and limits

The `lost_reply`, `receipt_conflicts` and `atomic_rejection` tests in
[`state_physical.rs`](../../rust/crates/fractal-bridge/tests/state_physical.rs)
exercise the public submission path, including concurrent duplicates, Walk,
consumed-only events, overflow, size limits and shutdown. The
[core tests](../../rust/crates/fractal-core/tests/session_physical_events.rs)
check bitwise identity even for ignored inputs. A Linux Dart VM smoke through the
generated bindings and debug library observed `Physical(InvalidInput)` at revision
0, then `Applied`, a routing `Conflict` and `Recovered` at revision 1, with
`Correction` and `Handled` still readable after shutdown. This is not a production
route switch or browser execution.

### Original strict transport checks

The strict public-seam tests map bounded supported raw inputs from
[the frozen oracle](../../migration/oracles/physical-events.json): wheel focal zoom
and double-interruption drag/pump camera checkpoints, with `1e-8` tolerance. They
check exact ordered interaction/key results, every key/phase, focus, consumed
routing and one revision per batch. They also check active-animation rollback
for mixed invalid/sequence/overflow batches, foreign/stale owners, abandoned pumps,
empty publication, optional viewport/source time, full-width pointer/buttons/
sequence and signed-time inputs, disposal and retained getters after shutdown.
The bridge has no JSON dependency; selected oracle inputs/checkpoints are mapped
directly into constructors, not a refreshed oracle or a new camera policy.

| Check | Result |
| --- | --- |
| Pinned setup and offline lock-enforced pub get | Passed: Flutter 3.47.9/Dart 3.13.7, Rust 1.95.0, provisioned Python imports; locks unchanged. |
| Bridge `state_physical`, `state_session`, `state_work_executor` | Passed: 9 tests. |
| Core `session_physical_events`, `session_physical_time`, `session_replay` | Passed: 8 tests; unchanged 67-scenario/382-checkpoint timed oracle and original replay. |
| `scripts/ci/rust-check.sh` | Passed: fmt, denied-warning clippy, 125 workspace tests/doc tests. |
| Two `scripts/ci/rust-bridge-codegen.sh` runs and five-file SHA-256 comparison | Passed: identical Rust/API/common/IO/Web outputs, FRB 2.13.0 and cargo-expand 1.0.127. |
| Bridge Flutter analyzer and `rust_engine_adapter_test.dart` | Passed: no analyzer issues; 3 tests. |
| `scripts/migration/tests/test_state_session_smoke.py` | Passed: 12 tests. |
| Existing trajectory and extended-u64 targets | Passed: Linux debug and Android x64 debug APK builds through `run_state_session_smoke.py`; compilation only. |
| Web debug, RUST_CORE false and true | Passed: both builds; this does not execute a browser or load native Rust on Web. |
| Protected-path diff and whitespace check | Passed: production Dart, fixtures, scripts, integration tests, core, locks and bridge configuration unchanged. |
| Scoped Docs Sync Maintain | Passed: component source/API/test readback, local links/anchors, task validation and repeat byte-stability check. `docs.py check .` reports no role manifest; scoped readback supplies the coverage. |

The runner owns the merged-tree full check. Generated signatures, Rust execution
and target compilation are separate evidence; none establishes installed generated
physical-event assertions. Full module/app/device/browser/hardware and performance
qualification remain pending. Unsupported Mandelbulb/quaternion and Gaussian
walk-key cases remain pure-only under the unchanged core oracle; this adds no
module admission. Native rendering, haptics, capture handlers, new scheduling
runtimes and production ownership switches are omitted.

Scoped Maintain updates only this designated component note. Existing spec/ADRs
remain valid; shared planning/task status and release history remain coordinator
owned. The read-only pruning plan changes no task records. Reuse is limited to the
existing core transaction/reducer, session mutex, opaque transport conventions,
FRB generator and original fixtures. No manifest, dependency, lock, schema, build
rule or CI change is needed.
