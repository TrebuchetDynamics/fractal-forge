# Stage E whole-session fixture on Linux

[Issue #924](https://github.com/TrebuchetDynamics/fractal-forge/issues/924) ·
`run_id=e2ca95d0` · tested source `d5a3dd239f6fe47bc464d937bde2a9dd164e86a7`.

**One physical commit and one delivery of effects.** The [Linux driver](run.json)
exited 0 with `{"allTestsPassed":true}`, one test body, teardown, `+2: All tests passed!`
and zero skips. Rust reported `rendering=false`. This checks the diagnostic
adapter and native bridge under Xvfb, not production input routing, accessibility,
haptics, rendering, GPU performance, callback timing or Android.

## Readback for Android comparison

Use the [same fixture](../../../../integration_test/migration/rust_state_whole_session_smoke_test.dart),
[physical cases](../../../../integration_test/migration/stage_e_recovery.dart),
[compiled clock](../../../../integration_test/migration/stage_e_parameter_clock.dart)
and four projections in [run.json](run.json). Compare the [Stage E readings](results.txt)
by callback index, revision delta and ordered outputs, not session identity or elapsed time.
Each case opened a fresh Mandelbrot session on the same service.

- Control: on a 400 × 300 logical canvas, wheel 41 at (200, 150) with dy −120,
  then Left down 42 with the initial canvas focus. Revision advanced by **1**,
  physical generation was **0**, zoom **0.3946238980527815**, pan **(−0.58, 0)**.
  Interactions: `[correction]`. Key dispositions: `[handled]`.
- Fault: holding a native read produced `busy` with no execute or reply. Once
  released, the same batch committed. The test discarded the reply before
  publication. `unresolved` left the prior checkpoint and original batch intact.
  `recoverPhysical()` used the same owner, base revision and input. The discarded
  reply and recovery matched the control, including typed parameters, snapshot,
  generation and both effect lists. A second recovery was `rejected` without
  another execute or reply. A native refresh confirmed no second update.
- Rejection: an unconsumed NaN wheel at 42 returned `Physical(InvalidInput)`.
  Refresh confirmed delta **0**. Replacing it with Left and resubmitting **both**
  sequences succeeded at delta **1**, matching the control. Marking both events
  consumed in a separate session advanced one revision with no other snapshot
  change or effects.
- Parameter clock: **37** readings including the start, **36** delivered callbacks
  and accepted ticks, zero Busy retries. Each tick advanced one revision.
  Iterations went from 350 to 438, bailout from 4.0 to 3.9 and color scheme stayed
  17. Maximum absolute bailout error against the seed-1 oracle was 0 (intermediate
  limit 1e-12, exact endpoints). Another tick on the completed token was accepted
  with unchanged token, state and revision.

All 23 Stage C steps, Stage D morph (36 accepted ticks, one Busy retry), wall
randomization and undo (97 and 5 back to 97), cancellation (refresh delta 0),
trajectory, retention, disposal and exact u64 assertions ran in the same body.

## Build and source identity

The [normalized receipt](run.json) replaces the SDK path and long define values,
omits the process group ID and includes the terminal response and artifact hashes.
The mapped `libfractal_bridge.so` matched the bundled and Cargo-built files:
`3c5021d8f74c932712493222aac84a7bf0518418a6c9d4e5e3055fdf7a282a0a`.
The launcher encoded 21,404 bytes. The actual `DART_DEFINES` in
`linux/flutter/ephemeral/generated_config.cmake` used **21,829 of 32,768 bytes**,
including driver and SDK flags. Splitting on commas and decoding each Base64
entry yielded exactly four `STATE_SESSION_` values. Each Base64 and zlib decoded
payload equaled the launcher's `fixture_inputs(session=True)` bytes (27 records each).

The wrapper recorded base HEAD `7df67694f4b9c7e6ff300fe6d3d1ff24a4a422c3`
with the staged fixture and helper. The tested Git tree was
`8505b4138fdb3101029adaf60d03329862ad91b1`. The complete 2,641-path execution
inventory matched before and after the run and against Git blobs in the candidate.
To check the [key files](sources.sha256) and reproduce the full inventory digest
(`execution_sources` in the receipt) from the repository root:

```bash
set -eo pipefail
sha256sum --check docs/qa/rust-m2-session-stage-e/linux/sources.sha256
git ls-files -z --cached --others --exclude-standard -- lib rust packages \
  integration_test migration linux test_driver assets shaders test scripts tool \
  pubspec.yaml pubspec.lock flutter_rust_bridge.yaml l10n.yaml fdroid/flutter.version \
  THIRD_PARTY_NOTICES.md .metadata analysis_options.yaml dart_test.yaml \
  docs/qa/rust-m2-session-stage-d/morph/trace.json | LC_ALL=C sort -zu | \
  xargs -0 sha256sum | sha256sum
```

## Reproduction and checks

Use the [common offline setup](../../../../AGENTS.md#common-offline-integration-gate)
(Flutter 3.47.9, Dart 3.13.7, Rust 1.95.0; `/usr/bin/python3` 3.12.3,
pytest 9.0.2, Jinja2 3.1.6, callable `soft_str`). Follow the
[reserved-port procedure](../../../engineering/runbook.md#owned-linux-runtime-with-reserved-ports)
with new mode-0700 scratch and a newly coordinated `_free_port_base()` probe.
The successful run probed all 100 ports together, excluding the red run's block.
Only IPv4 loopback on the allocated base was observed. No owned PIDs or TCP/TCP6
listeners in the block remained after exit. Do not copy ports from a receipt.

```sh
set -e
timeout 120 flutter pub get --offline --enforce-lockfile
timeout 90 /usr/bin/python3 -m pytest -q scripts/migration/tests/test_state_session_smoke.py
: "${AUTOWORK_PORT_BASE:?fresh block required}" "${TMPDIR:?private scratch required}"
timeout 700 /usr/bin/python3 scripts/migration/run_state_session_smoke.py --session -- \
  timeout --kill-after=10s 660 bash scripts/run-native-integration.sh \
  integration_test/migration/rust_state_whole_session_smoke_test.dart \
  --timeout 600 --dart-define=RUST_CORE=true
git diff --check
git diff --exit-code -- pubspec.lock rust/Cargo.lock
timeout --kill-after=15s 5400 scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json
```

The initial native assertion without the fault wrapper failed as intended:
expected `unresolved`, got `accepted` (exit 1). Only the test backend drops the
first successful reply. The launcher tests passed (15). All eight offline
stages exited 0: locked Pub, Cargo fmt, Clippy with warnings denied, 165 Rust
tests, clean Flutter analysis, 5,621 Flutter tests (11 skipped), 849 Python tests
(1 skipped, 252 subtests passed) and 51 Bats tests. These suite skips are outside
the native body. Both lockfiles were unchanged and `git diff --check` passed.

[Private log hashes](private-logs.sha256) are relative to the excluded `.orbi/`
directory. No raw driver logs, service URLs or binaries are published.
