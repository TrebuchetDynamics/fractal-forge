# Stage D: controller morph differential (#891)

A widget or integration test would miss this transition. In
[`RuntimeModeService`](../../../../lib/core/services/platform/runtime_mode_service.dart#L43-L57),
`isAutomatedTest` is true for the `FLUTTER_TEST` compile-time define **or** a
recognized test binding. Setting the define to false cannot undo a test binding.
[`FractalController._isTest`](../../../../lib/core/controllers/fractal_controller.dart#L117)
then makes [`_startMorphTransition`](../../../../lib/core/controllers/fractal_controller.dart#L444-L486)
return settled without scheduling anything.

The [plain test](../../../../test/migration/morph_differential_test.dart) initializes
`WidgetsFlutterBinding` first. It requires that exact binding, a false predicate
and a real periodic request from `selectModule`. Its zone controls only periodic
delivery. It invokes the callback supplied by the controller, not a second easing
implementation. No runtime override or test binding change is shared with other
tests.

## Observations

[trace.json](trace.json) stores `[module ID, previous ID, active, progress]` rows.
`samples[0]` is selection, `samples[1..36]` are reads **after** callback return.
`notifications` groups raw synchronous listener reads by the same indices.
The [compiled helper](../../../../test/migration/support/morph_trace.dart) exposes
`morphPeriod` and `morphSamples` without filesystem reads. The host checks those
rows against the retained file and compares the entire fresh capture byte for
byte, including source and SDK hashes.

- Mandelbrot → Julia started active at 0 with previous `mandelbrot`. The timer
  requested exactly 16 ms. There were 36 delivered callbacks and 38 listener
  reads including selection. Callback 36 notified first at 1 with previous
  `mandelbrot` and active true, then at 1 with previous null and active false.
  Only the latter is a detached Rust result. The 576 logical ms (36 × 16) are
  not elapsed time or a measured 600 ms transition.
- `lifecycle` records same-ID and nonanimated selections at rest and in flight.
  Neither starts a timer at rest. Reselecting Julia kept the running generation.
  A seed-42 parameter tick left morph progress alone; a morph tick left the
  parameter values and timer alone. Animated replacement with Mandelbrot reset
  progress to 0 with previous `julia` and cancelled both old timers. Cancelled
  Dart timers no longer deliver; Rust also received the obsolete tokens directly
  and published no change. With animation off, selecting Julia changed the
  current ID but left previous `julia` and the running timer intact. Session
  reset also left it running. Disposal cancelled delivery, not a new controller
  notification. Rust's explicit cancellation is tested for inert subsequent
  ticks, not equated to a post-disposal Dart snapshot.
- [Rust replay](../../../../rust/crates/fractal-core/tests/session_morph_timeline.rs)
  reads this JSON directly. Each accepted morph callback advances one revision.
  IDs, flags, counts and endpoints are exact. Only intermediate progress uses
  absolute error ≤ 1e-12, a comparison-specific engineering choice following
  [RUST-PLAN-07](../../../tasks/RUST-PLAN-07.md). The separate exact Rust cubic
  test is unchanged. No external clock, native bridge, haptic, display, hardware
  or app routing claim follows.

## Reproduction and results

Tested on Linux from `f76e14e97dc37e38d8f0231153757119bc9f4e57` plus this test
change. The trace binds both Dart files, the controller, runtime mode, SDK pin
and binding/timer/zone/VM math sources by SHA-256 and records framework and
engine revisions. Rust test SHA-256:
`be7afa5c13f894ddfffa3fe32ff4b4fd8dfe9f7d6ea98d47db11ea2b28852f2c`.

Use the [common offline environment](../../../../AGENTS.md#common-offline-integration-gate)
from the checkout root. Verified Flutter 3.47.9 against `fdroid/flutter.version`,
Dart 3.13.7, Rust 1.95.0 and `/usr/bin/python3` imports (pytest 9.0.2, Jinja2
3.1.6, callable `markupsafe.soft_str`). With a private mode-0700 `TMPDIR` outside the checkout:

```sh
set -e
timeout 90 flutter pub get --offline --enforce-lockfile
for n in 1 2; do
  timeout 650 flutter test --no-pub --dart-define=FLUTTER_TEST=false \
    --dart-define=MORPH_TRACE_OUT="$TMPDIR/trace.json" \
    test/migration/morph_differential_test.dart
  cmp "$TMPDIR/trace.json" docs/qa/rust-m2-session-stage-d/morph/trace.json
  mv "$TMPDIR/trace.json" "$TMPDIR/trace$n.json"
done
cmp "$TMPDIR/trace1.json" "$TMPDIR/trace2.json"
timeout 650 flutter test --no-pub test/migration/morph_differential_test.dart \
  test/renderer/runtime_mode_service_test.dart
timeout 180 cargo test --manifest-path rust/Cargo.toml --locked --offline \
  -p fractal-core --test session_morph_timeline --test session_param_timeline
timeout 5400 scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json
git diff --check
git diff --exit-code -- pubspec.lock rust/Cargo.lock
```

Both emissions passed (one test each), identical at 5,540 bytes, SHA-256
`f38763e4f58fb6963b132c1834dd739a45a6762175956a509d66fbc54c1e3d0d`.
Both reported `binding=WidgetsFlutterBinding automated=false callbacks=36 period=16ms`.
The fresh no-output run passed 6 tests, including the unchanged automated binding
checks. Cargo passed 6 morph and 3 parameter tests. All focused positive runs
exited 0 with zero skips. The negative Rust comparison rejected altered progress
on all 37 rows, including endpoint changes of only 1e-13.

Negative binding check: `timeout 120 flutter test --no-test-assets --no-pub --dart-define=FLUTTER_TEST=true test/migration/morph_differential_test.dart`
exited 1 with `Morph timer skipped: use the plain entry with FLUTTER_TEST=false`.
Use the plain invocation above, not `testWidgets`. On a trace mismatch, inspect
source hashes, cadence and samples before changing any evidence. The first cold
build timed out at 150 s during asset preparation (exit 124); a longer verbose
run reached the expected missing-file failure before the trace was retained.

### Common gate limits

Locked dependency preparation, Cargo fmt, Clippy with warnings denied, 157
workspace tests and Flutter analysis passed. The full Flutter run included the
non-skipped morph test. Two unrelated Mix failures matched the
[base SHA's shard 1 log](https://github.com/TrebuchetDynamics/fractal-forge/actions/runs/50238276631/job/154944422690)
exactly: `magnet_type_1` had dominant and dark ratios both 0.7760009765625;
`slice_multirot_planes` had 0.2979736328125 and 0.1888427734375. Neither the
Mix list nor its test was changed.

For the gate, use a **private mode-0700 TMPDIR outside the checkout**. The gate
rejects in-tree log directories. I unset `TMPDIR` for that run, so the physical
events export test also failed with `Select a private TMPDIR (mode 0700)`.
With external private scratch, `timeout 330 flutter test --no-pub --no-test-assets test/migration/physical_events_oracle_test.dart`
passed both tests, exit 0, without changing the oracle or test.

Overall gate: **failed**, exit 1 at `flutter-tests` (5,576 passed, 11 skipped,
3 failed). Both lock hashes were unchanged. `python-tests` and `bats-tests`
were **NOT_RUN** by the gate. Separate runs with private scratch exited 0:
`timeout 850 /usr/bin/python3 -m pytest test/research test/scripts -q` (832 passed,
1 skipped, 248 subtests passed) and `timeout 490 bats test/scripts/*.bats`
(49 passed). These do not turn the gate green. Both Git checks passed separately.
