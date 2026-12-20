# Stage E whole session on Waydroid

Issue #925 · `run_id=609eb062` · tested `dc165262af23a159177cd91e7dde52cb01ac2efc`

**All 40 Stage E lines matched Linux byte for byte.** The same [whole-session
fixture](../../../../integration_test/migration/rust_state_whole_session_smoke_test.dart)
passed on Android 13 x86_64: one test, zero skips, Flutter and supervisor exit 0.
The [terminal excerpt](flutter-terminal.txt) includes all 37 parameter states.
The only behavioral difference observed was an allowed outcome in the earlier
cancellation check.

## Comparison with Linux

- **Physical input 41/42.** With the read held, `busy` produced no execute or
  reply. Dropping the committed reply left the batch `unresolved` and the prior
  checkpoint visible. Recovery with the same session, base revision and batch
  matched the fault-free wheel and Left control: **one commit** (delta +1),
  generation 0, zoom 0.3946238980527815, pan (−0.58, 0), one `correction` and
  one `handled` key disposition. A second recovery was rejected without another
  execute. Refresh confirmed the same state with no repeated effects.
- **Rollback and consumption.** The NaN wheel returned `Physical(InvalidInput)`
  with delta 0. Replacing it with Left and resubmitting both events matched the
  control at +1. Consuming both advanced only the revision (+1), with no effects.
- **Parameter clock.** The start and 36 delivered callbacks matched the
  [seed-1 oracle](../../../../migration/oracles/param-interpolation.json) and
  [Linux readings](../linux/results.txt) at relative revisions 0–36. All 36
  ticks were accepted, with zero Busy retries. Iterations went from 350 to 438,
  color scheme stayed 17 and bailout went from 4.0 to 3.9. Maximum absolute
  bailout difference was 0 (exact endpoints, intermediate limit 1e-12).
  The completed-token tick changed neither token, state nor revision.
- **Earlier checks.** Against the [Stage D Linux readings](../../rust-m2-session-stage-d/linux/results.txt),
  all 23 Stage C steps matched ignoring parameter map order. All 37 morph states
  matched (36 callbacks and accepted ticks, one Busy retry). Both seed-42 wall
  cases began one revision higher here, but the five relative revisions were
  `0, 2, 3, 4, 4` in each. Randomized primes were 97 and 5 respectively; undo
  restored 97 with the edited view retained. The trajectory, retention,
  disposal and exact u64 checks also ran in this body.
- **Cancellation race.** Both polls were rejected. Android refresh observed
  terminal cancellation at +2, versus no admission at +0 on Linux. Both kept
  the edited view and original prime-97 grid, not pending and without undo.
  The fixture also permits begin only (+1, pending) or terminal commit (+2).
  Absolute revision numbers and race timing are not parity requirements.

This is diagnostic container evidence. Rust reported `rendering=false`. The
16 ms period was requested, not measured. This does not qualify production
routes, accessible controls, haptics, raster, hardware GPU, timing or release.

## Source and build identity

Before launch, all 46 [Linux key hashes](../linux/sources.sha256) matched the
checkout and the tested Linux Git blobs, including the launcher, recovery and
clock helpers, inputs and locks. The full 2,641-path [Linux inventory](../linux/run.json)
was reproducible at `d5a3dd239f6fe47bc464d937bde2a9dd164e86a7`. In that same
scope this checkout differed in four screen/widget files, four tests and two
goldens, listed in the [Android receipt](run.json). No fixture or input differed.

The fresh Android inventory adds Android build files and the Linux receipts.
All 2,680 path/hash pairs matched before and after execution and against Git
blobs resolved from HEAD and local `origin/main`. The generated registrant and
pinned SDK Gradle wrapper files were hashed separately and matched the build
inputs on disk. Recheck from the repository root; rerun on execution-source drift:

```bash
set -eo pipefail
d=docs/qa/rust-m2-session-stage-e
timeout 30 sha256sum --check --quiet "$d/linux/sources.sha256"
grep '^Stage E ' "$d/waydroid/flutter-terminal.txt" | cmp - "$d/linux/results.txt"
git ls-files -z --cached --others --exclude-standard -- lib rust packages \
  integration_test migration linux test_driver assets shaders test scripts tool \
  pubspec.yaml pubspec.lock flutter_rust_bridge.yaml l10n.yaml fdroid/flutter.version \
  THIRD_PARTY_NOTICES.md .metadata analysis_options.yaml dart_test.yaml \
  docs/qa/rust-m2-session-stage-d/morph/trace.json android "$d/linux" | \
  LC_ALL=C sort -zu | timeout 60 xargs -0 sha256sum | sha256sum
```

The launcher encoded 21,404 bytes. Gradle `-Pdart-defines` and Flutter assemble
`--DartDefines` captured from the build processes were identical: **21,829 of
32,768 bytes**, including driver and SDK flags. Decoding each comma-separated
Base64 entry yielded ten matching scalar flags and exactly four `STATE_SESSION_`
values. Base64 and zlib decoding each value reproduced the launcher's
`fixture_inputs(session=True)` bytes and Linux hashes (27 records each). Moving
`INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false` from last to first
reproduces the Linux CMake aggregate hash without changing any values.

## Device procedure and cleanup

Used the [common offline setup](../../../../AGENTS.md#common-offline-integration-gate)
with private mode-0700 `TMPDIR`. Flutter 3.47.9 matched `fdroid/flutter.version`;
Dart 3.13.7, Rust and Cargo 1.95.0, `/usr/bin/python3` 3.12.3, pytest 9.0.2,
Jinja2 3.1.6 and callable `markupsafe.soft_str` were verified. Locked offline
Pub resolution passed. The launcher suite passed 15 tests. Supplying a forged
`STATE_SESSION_MODULES` returned `state-session fixture: fixture define override refused`
(exit 2); let the launcher supply all four projections.

No competing worker appeared in open issues, processes or forwards. Following
[designated target checks](../../../engineering/testing/waydroid-headless.md#working-android-test-sequence),
`kit-waydroid.service` was active; session and container were `RUNNING` on
`wayland-kit`. `waydroid status`, `waydroid adb connect` and `adb devices -l`
identified `192.168.240.112:5555`. Both device variables matched. Before and
after, serial-specific `get-state`, `ro.product.model` and `sys.boot_completed`
returned `device`, `WayDroid x86_64 Device` and `1`.

For a new run, rediscover the serial and coordinate exclusive use. Follow the
[private SDK procedure](../../rust-m2-session-stage-c/waydroid/README.md#run-and-cleanup).
Verify the Git-common-dir helper path and SHA-256 in `run.json` before use.
Set `ANDROID_HOME` and `ANDROID_SDK_ROOT` to the private SDK view, linking the
installed SDK except `platform-tools/adb`, which invokes that helper in place
with `/usr/bin/python3`. Set `EVIDENCE` to private scratch. Bind all 100 ports
of a fresh block together on IPv4 loopback, release for launch and export the
first port. Do not reuse this run's allocation.

```sh
set -e
timeout 120 flutter pub get --offline --enforce-lockfile
timeout 90 /usr/bin/python3 -m pytest -q scripts/migration/tests/test_state_session_smoke.py
: "${ANDROID_DEVICE:?verified serial}" "${AUTOWORK_PORT_BASE:?fresh allocation}" "${TMPDIR:?private scratch}"
export ANDROID_DISPOSABLE_DEVICE="$ANDROID_DEVICE"
timeout --kill-after=10s 1260 env \
  RUSTC="$AUTOWORK_CACHE/rustup-1.95.0/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin/rustc" \
  /usr/bin/python3 scripts/migration/run_state_session_smoke.py --session -- \
  timeout --kill-after=10s 1200 flutter test --no-pub --no-uninstall \
  integration_test/migration/rust_state_whole_session_smoke_test.dart \
  -d "$ANDROID_DEVICE" --dart-define=RUST_CORE=true --reporter expanded --dds-port="$AUTOWORK_PORT_BASE"
```

The old 1.2.0+139 app was running. The first install reported
`INSTALL_FAILED_UPDATE_INCOMPATIBLE` (signatures differed). Flutter uninstalled
the old test package and installed the debug APK in the same invocation. Its
SHA-256 matched `adb shell sha256sum` on the serial-specific `pm path` base APK.
The packaged x86_64 Rust SO matched the file the test hashed from `/proc/self/maps`.

Cleanup ran outside the timeouts. DDS was configured for 25900; the only sampled
listener in 25900–25999 was `127.0.0.1:25901`. After artifact readback the
verified app was stopped and left installed. Only the helper-recorded forward
`tcp:25901` → `tcp:45903` was removed. Both forward inventories were empty;
no owned app, test process or block listener remained. No service or key changes.

## Offline verification

```sh
set -e
git diff --check
git diff --exit-code -- pubspec.lock rust/Cargo.lock
# Common pinned environment, private mode-0700 TMPDIR outside the checkout.
timeout --kill-after=20s 5400 scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json
```

All eight stages exited 0: locked Pub, Cargo fmt, Clippy with warnings denied,
165 Rust tests, clean Flutter analysis, 5,625 Flutter tests (11 skipped),
849 Python tests (1 skipped, 252 subtests passed) and 51 Bats tests. The suite
skips are outside the Android body. Both locks and the execution inventory
were unchanged after the gate. `git diff --check` passed. [Private log
hashes](private-logs.sha256) are relative to the excluded `.orbi/` directory.
