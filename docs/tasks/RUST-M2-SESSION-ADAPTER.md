# Inert whole-session adapter

## Boundary and use

`RustStateSessionAdapter` is an implemented diagnostic facade, not a production
route or an owner switch. It follows the
[inert adapter plan](RUST-PLAN-10.md#inert-whole-session-adapter),
[planned engine boundary](../engineering/spec.md#planned-rust-engine-boundary),
[ADR 0005](../adr/0005-rust-owns-all-mathematical-domain-logic.md) and
[ADR 0006](../adr/0006-native-demonstration-performance-is-target-specific.md).
The existing neutral probe and production controllers, stores, renderer and startup
remain unchanged. No timer, domain calculation, renderer binding or controller
mirror is added.

Creation defaults to `enabled: false`, independently of `RUST_CORE`. Both real Web
and an injected Web refusal return null before invoking a loader. Native callers
must explicitly supply a loader. There is no implicit catalog or work service.
The native factory lives in
[`rust_state_session_backend_native.dart`](../../lib/core/services/engine/rust_state_session_backend_native.dart).
The composition owner must first initialize the existing bridge, create one shared
`StateWorkService`, and supply that service and the four original catalog envelopes
to `createRustStateSessionBackend`. The factory creates exactly one owned
`StateSession`; Rust validates the envelopes. For example, after composition setup:

```dart
final adapter = await RustStateSessionAdapter.create(
  enabled: true,
  loader: () async => createRustStateSessionBackend(
    service: sharedService,
    modules: modulesEnvelope,
    parameters: parametersEnvelope,
    presets: presetsEnvelope,
    capabilities: capabilitiesEnvelope,
    moduleId: 'julia',
  ),
);
```

The backend borrows the service. Adapter disposal cancels/releases its tickets,
releases timeline token handles, shuts down its Session and disposes that Session.
It never closes or disposes the shared service. The composition owner must keep
the service alive until all borrowing adapters have closed.

## Ordered admission and reads

`apply`, `recoverPhysical`, `refresh`, `schedule` and `poll` share one admission
slot. While a call is running, another returns `SessionAdmission.busy` without
dispatch. The caller still owns **all** unaccepted increments. Keep them in order
and submit them when capacity returns. There is no queue, coalescing or automatic
retry. This diagnostic seam is not production gesture capture.

Use `SessionAction.physical(events, viewport: viewport)` for Explore. Pass
`viewerKeysEnabled: false` for Walk. Before dispatch the adapter rejects more than
64 events or any session ID, revision, sequence, pointer ID, buttons or pump
generation outside 0 through 2⁶⁴−1. Empty input remains a read, not a pending batch.
For nonempty input the adapter retains one immutable action and its original owner
and revision, using [Rust's receipt guard](RUST-M2-PHYSICAL-BRIDGE.md#recovering-one-missing-reply-921)
from the first submission:

- `accepted`: consume the detached keys, interactions and generation once. Both
  Applied and Recovered require the original owner, exactly base + 1, a valid
  physical generation no lower than the last known physical generation (independent
  of trajectory generation) and the frame checks below. The adapter checks the
  order and shape of effects without reconstructing Rust's hidden input state.
  For example, a key-up cannot produce a handled viewer shortcut.
  An accepted, unconsumed `disposeInput` allows later wheel and key events to
  produce no effects at that same generation. A module switch that resets input
  advances the generation and clears this evidence. Deferred Number Wall work
  can change the module without resetting input. An unchanged generation alone
  never excuses missing effects.
- `rejected` with `PhysicalRejected`: nothing committed. For example, correct
  `Physical(InvalidInput)` on event 42 and submit **both** 41 and 42 again.
- `unresolved`: transport, detachment or validation failed, or Rust reported a
  conflict. No effects are returned. `checkpoint` stays last-good and
  `pendingPhysical` exposes the retained action. Further admissions cannot pass
  it, including `refresh`: a snapshot cannot restore the original effect vectors.
  Call `await adapter.recoverPhysical()` to submit only the same tuple. Another
  lost reply leaves it pending. A typed `PhysicalConflict` is permanent: even
  recovery returns unresolved without dispatch. Inspect the action before disposal;
  never rebase it onto a newer snapshot.

Idle recovery with no pending input returns `rejected`. `cancelWork()` remains
available; disposal clears pending input and late replies return `closed`.
Nonphysical errors retain their previous semantics: rejection need not prove that
a mutation never committed. Reconcile before deciding whether to retry.

Typed `SessionCommand` constructors cover editor params, module selection,
preset/load/view, effects, transparency and unsupported-operation rejection.
Decoded history and deep-link-shaped loads use this same entry without live stores.
`SessionEvent` carries an exact BigInt sequence, optional source clock, consumed bit
and typed `SessionInput` (wheel, pointer, key, focus, pump, wall or disposal).
`SessionAction` also forwards seeded randomization, parameter timeline start/tick/
cancel, morph tick/cancel and wall undo. No clock is synthesized. Timeline tokens
are borrowed by callers from the adapter; callers must not close these owned handles.

`SessionValue.number` preserves the original decimal string and is distinct from
`SessionValue.text`, boolean and floating-point values. Revisions, Session identity,
physical generations and trajectory generations remain BigInt. Trajectory settings,
view records and bridge enums remain typed; no conversion through JSON or double
is used for exact values.

Only matching Session identity and nondecreasing revision/trajectory generation can
replace `checkpoint`. Equal-revision reads are valid. Frames must also match their
Session and settings generation. The native backend omits obsolete cached frames;
the facade refuses malformed detached frame identity/generation. Wrong-owner,
older, superseded and post-close replies do not publish. Errors retain last-good
presentation state. Late reply handles are released. Replacement, cancellation and
disposal release each owned handle once, including a ticket returned after close.

## Scheduled work

`SessionWork.wall(command)` and `SessionWork.trajectory()` use only the borrowed
service's submit/replace methods. `poll` reads cached ticket status. `cancelWork`
invalidates an awaited poll and closes its ticket without admitting another
mutation. Replacement uses the existing service ticket as its replacement operand.
There is no begin/advance/drain path in this backend. Ordinary batch/timeline APIs
retain Rust's deferred-operation refusal for expensive wall inputs: use scheduled
wall ingress instead.

With `number_wall` active and a committed frame, submit a caller-supplied signed
seed through the same service:

```dart
final result = await adapter.schedule(
  SessionWork.wall(SessionCommand.randomizeNumberWall(seed)),
);
```

Dart forwards the seed unchanged to `StateCommand.randomizeNumberWall` and passes
`maxTrialDivisions` from `SessionWork.wall` (default 10000). Rust owns seed
handling and wall generation. To replace **active** work, schedule again; the
adapter borrows the preceding ticket. Busy does not submit anything; a rejected
replacement leaves the adapter's previous ticket available to poll.

After reading a terminal result, call `adapter.cancelWork()` to release the ticket
before scheduling another request. The executor removes completed entries, so
trying to replace one returns `Stale ticket`. If completion races replacement,
poll the retained ticket, release it and refresh before submitting new work.

A Finished phase is not prime certification. Inspect `wallStatus` or
`SessionWorkRead.verifiedPrime`; composite, invalid and unverified terminal results
are not prime success. Failed/error ticket replies do not replace last-good state.
After a verified result, inspect the detached `params`, `numberWallFrame` and
`canUndoNumberWallRandomization` in `adapter.checkpoint!.data`. Only successful
randomization installs a new undo. Use `await adapter.apply(SessionAction.undoWall())`
to request restoration from the same Session.

`cancelWork()` prevents late reads from publishing but cannot roll back a begin
that already committed. Let the outstanding call settle, then require an accepted
`await adapter.refresh()` before the next mutation, including undo. Otherwise the
old revision can yield `StaleRevision`. There is no automatic retry.

External diagnostic bypasses remain available: direct `StateSession.applyBatch`,
`beginNumberWall`/`advanceNumberWall`/`cancelNumberWall`, their async variants,
`beginTrajectoryAsync`/`advanceTrajectoryAsync`/`cancelTrajectoryAsync`, and direct
core/replay entry points. Other callers can construct other services. This facade
therefore makes no process-wide execution-limit or full-migration claim.

## Detached compatibility checkpoint

`SessionCheckpoint.data` is a recursively immutable read tree. Native detachment
copies all supported snapshot fields: module ID, exact typed params, view,
trajectory settings, transparency, rotation lock, adaptive zoom, all effects,
morph progress/previous module, wall undo availability, wall/trajectory pending
and terminal status, and available frames. Wall frames retain exact decimal grid
strings, params, modulus, sequence and support bounds. Trajectory frames retain
identity/generation, module, typed settings, points, bounds and cache-hit status.
Physical generation is also available on native replies and in the native read tree.
Opaque snapshot/frame/settings/value handles are released after detachment.

The checkpoint stays usable after adapter close. It is not FractalPreset JSON,
a second mutable engine, a persistence format, a restore API or proof of rollback.
`hiddenOwners` identifies pending service/request ownership, parameter/morph tokens,
Session-owned physical/pump state, parameter target/progress and randomization undo
state. Some markers are conservative because these hidden states are not exposed
by the generated snapshot API. A retained checkpoint records that limitation even
after its original owner closes. Before a future owner switch, quiesce these owners
or retain the original Session. No switch, restore or saved-format migration occurs.

## Verification and remaining proof

The seeded command tests exercise the public adapter against a detached backend,
not native transport. They check signed seeds, trial budget, exact ownership and
revision, replacement, Busy and rejection, terminal status, detached data, undo,
and late reads across cancellation and disposal. The Linux (#892) and designated
Waydroid (#893) fixtures still need to prove generated command forwarding,
service results and undo against actual native Session state on each target.
Web builds check compilation only.

### Original adapter evidence (before seeded work)

This retry reuses the task-scoped adapter, backend and eight detached test cases
from candidate `92493bdc8c38f589b027a66976b847db283dc0be`. Inspection found no
required implementation change against baseline
`d5daea080c3c3bbea7ebc99dc146c0c830a2465c`. It reuses the generated typed bridge
and shared work-service APIs without adding dependencies or production consumers.

All checks below were rerun in this retry with the provisioned
Flutter 3.47.9/Dart 3.13.7 and Rust 1.95.0. In particular, the Rust script and paired
Web builds reached passing results, rather than relying on earlier report claims:

- The three required migration test files: 13 tests passed, including eight detached
  adapter cases. They cover default-off/Web, Busy/retry, ordered typed inputs,
  unsupported errors, stale/equal reads, exact immutable retention, service routes,
  token lifecycle and delayed responses/tickets.
- Focused engine/test analysis: no issues.
- `scripts/ci/rust-check.sh`: formatting, warning-denying clippy and workspace tests.
- Both root debug Web builds (`RUST_CORE=false` and `true`) passed. The existing FRB
  Wasm dry-run warning remains; these are JavaScript debug builds, not Wasm proof.
- Protected production/generated/native paths are unchanged; whitespace and this
  note's local-link/readback checks passed.

These tests inject detached backend values, never fake native opaque objects.
Native forwarding assertions are unexecuted here. The root Web builds do not make
this unused adapter a production consumer. Full check: runner gate.

The [remaining proof](RUST-PLAN-10.md#remaining-proof-and-continuation) stays intact:
full module admission, native proof of scheduled wall randomization, lossless capture/external
ticks, snapshot-only legacy rendering, production consumers, quiesced rollback,
native fixture execution and platform/browser/hardware/performance qualification
remain pending. Original replay, exact-value, last-good and default-off gates are
not weakened. This task does not claim full M2 or native performance acceptance.
