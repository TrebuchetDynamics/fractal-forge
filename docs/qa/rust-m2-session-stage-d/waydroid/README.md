# Stage D whole-session fixture — Android on Waydroid

[Issue #893](https://github.com/TrebuchetDynamics/fractal-forge/issues/893) · `run_id=636e4438` · tested commit `83a71b0d069fc682b553a2bd50216468b4b554b7`.

The [native test](flutter-terminal.txt) passed once with **zero skips**. Flutter
and the 1,260-second supervisor both exited 0. The [run receipt](run.json)
records the installed APK, mapped library, backend, port allocation and cleanup.
The separate launcher pytest has one pre-existing failure, detailed below.

## Comparison with the merged Linux run

The [same fixture](../../../../integration_test/migration/rust_state_whole_session_smoke_test.dart)
ran against the real Rust adapter. Compare the terminal lines with the
[Linux observations](../linux/results.txt) in order within each stage. Linux
groups Stage C first; the Android excerpt keeps execution order. All **23 Stage C
steps** matched by module, camera and parameters, ignoring map order. The older
manual timeline, stale-read, trajectory, retention and exact counter assertions
ran in the same test body.

- **Mandelbrot → Julia:** 36 external periodic callbacks at a requested 16 ms,
  36 accepted ticks, one Busy response. The fixture serialized the bounded
  queue, retried only Busy, checked token identity and cancelled the timer.
  Each tick added exactly one revision, from 46 at selection to 82 at rest.
  All 37 detached samples matched the [controller trace](../morph/trace.json)
  and Linux: exact IDs, active flags and endpoints, maximum absolute progress
  error 0 (intermediate limit 1e-12). Julia settled at 1 with no previous ID.
- **Scheduled Number Walls:** both [seed-42 cases](../../../../migration/oracles/randomization.json)
  loaded verified `signedPagoda` prime 97. Randomization certified `rook` prime
  **97** with `randomizeModulus=false` and **5** with it true. Both had scheme
  46, background 1331076, foreground 16750685 and zero 10850229. The fixture
  checked typed parameters, support and each cell. Terminal grid hashes cover
  the 4 × 16 decimal-string rows encoded as compact JSON.
- **Undo:** after the camera and transparency edits, undo restored the starting
  frame and kept zoom 3, pan (0.25, −0.5), rotation (0.1, 0.2, 0.3) and
  transparency on. Second undo changed neither state nor revision. The five
  reads (load, randomize, edit, undo, undo again) were 124/126/127/128/128
  and 130/132/133/134/134. Linux started two revisions lower in each case;
  all ten states and relative revisions matched.
- **Cancellation:** the in-flight and subsequent polls were rejected. The
  authoritative refresh saw begin only on Android (135, delta +1, `pending=true`,
  status `null`), versus no admission on Linux (132, delta 0, verified prime).
  Both retained the edited view, original prime-97 grid and no undo. The fixture
  allows either outcome or a terminal cancellation or commit. This read does
  not establish a terminal cancellation on Android.

These are diagnostic container results. Rust reported `rendering=false`.
The requested timer interval is not measured duration. Parameter-clock timing,
live app presentation, raster, haptics and compositor behavior remain open.
No GPUI, physical-device, GPU, performance or release qualification follows.

## Reproduction and cleanup

Use the [common offline setup](../../../../AGENTS.md#common-offline-integration-gate).
`fdroid/flutter.version` matched Flutter 3.47.9 with Dart 3.13.7. Rust and Cargo
were 1.95.0. `/usr/bin/python3` 3.12.3 imported pytest 9.0.2, Jinja2 3.1.6
and callable `markupsafe.soft_str`. `timeout 120 flutter pub get --offline --enforce-lockfile` exited 0.

Open issues and local processes showed no competing worker. Following the
[designated-target procedure](../../../engineering/testing/waydroid-headless.md#working-android-test-sequence),
`kit-waydroid.service` was active, session and container `RUNNING` on `wayland-kit`.
`waydroid status`, `waydroid adb connect` and `adb devices -l` identified
`192.168.240.112:5555`. Both Android device variables matched. Serial-specific
checks before and after returned `device`, `WayDroid x86_64 Device` and boot
complete `1`. Rediscover the serial and wait for exclusive use on each run.

Before launch all 38 [Linux source hashes](../linux/sources.sha256) matched
both the checkout and Linux tested Git blobs, including the trace, helpers and
oracles. All four projections matched [Linux](../linux/defines.json) before
launch and after decoding Gradle and Flutter assemble arguments. The launcher
encoded 21,404 bytes; both build commands carried identical 21,829-byte values
including driver and SDK flags (limit 32,768). A forged
`--dart-define=STATE_SESSION_MODULES=forged` returned `state-session fixture: fixture define override refused` (2); let the launcher supply the four inputs.

Use a private mode-0700 `TMPDIR` and the [Stage C forwarding procedure](../../rust-m2-session-stage-c/waydroid/README.md#run-and-cleanup).
The private Android SDK view invoked the hash-verified Git-common-dir helper
in place via `/usr/bin/python3`. Bind all 100 IPv4 loopback ports simultaneously,
release them for this launch and export the first. Do not reuse this allocation.

```sh
: "${AUTOWORK_PORT_BASE:?real current allocation required}" "${TMPDIR:?private scratch required}"
RUSTC="$AUTOWORK_CACHE/rustup-1.95.0/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin/rustc" \
  /usr/bin/python3 scripts/migration/run_state_session_smoke.py --session -- \
  timeout --kill-after=10s 1200 flutter test --no-pub --no-uninstall \
  integration_test/migration/rust_state_whole_session_smoke_test.dart \
  -d "$ANDROID_DEVICE" --dart-define=RUST_CORE=true --reporter expanded --dds-port="$AUTOWORK_PORT_BASE"
```

The built debug APK matched the new installed `base.apk` hash. The packaged
x86_64 Rust SO matched the file hashed by the test from `/proc/self/maps`.
The terminal excerpt replaces the installation directory with `<installed-app>`.
DDS was configured for 27400; the only sampled listener in 27400–27499 was
`127.0.0.1:27401`, forwarded to guest port 46445. The app was stopped and
left installed. Only that recorded forward was removed. Both forward inventories
were empty before launch and after cleanup, as were the app/test process and
reserved listener checks. No service restart or key change was needed.

To check the [critical inputs](sources.sha256) and reproduce
`source_inventory.all_sha256` (1,372 paths, identical before and after) from
the repository root with these receipts present and the tested inputs unchanged:

```bash
set -euo pipefail
d=docs/qa/rust-m2-session-stage-d
timeout 20 sha256sum --check "$d/waydroid/sources.sha256"
{
  cut -c67- "$d/linux/sources.sha256"
  git ls-files android lib rust packages integration_test/migration migration/baseline \
    assets shaders test/shaders pubspec.yaml flutter_rust_bridge.yaml l10n.yaml \
    THIRD_PARTY_NOTICES.md "$d/linux"
} | LC_ALL=C sort -u | timeout 25 xargs -d '\n' sha256sum | sha256sum
```

## Other checks

- `timeout 90 /usr/bin/python3 -m pytest -q scripts/migration/tests/test_state_session_smoke.py`:
  **14 passed, 1 failed, exit 1** on the untouched base, as on [Linux](../linux/README.md#other-checks).
  `test_session_stage_c_projection_and_oracle` expects `module-semantics.json`
  SHA-256 `b0af0a5a50194ffa74b0b4ed545756dbc4ee1d1a9f0d8eeb63d2c2b1fd7efa16`;
  the merged input is `36bf31dc986221525c9bef7c380503ecefbc1faec2def803a4181f2b2f52bb8a`.
  Comparing parsed JSON with `0874d6c3d6f58de1e7f6bdb1fe4c593fc4de4ac8`
  found only `source_bindings` changed. Resolve the pin separately after
  provenance review; neither assertion nor oracle was changed.
- [Base Flutter checks](https://github.com/TrebuchetDynamics/fractal-forge/actions/runs/50481198338)
  passed all four test shards, analysis and Python. Windows was skipped.
  The historical Mix default-frame failure was not reported here.
- `timeout --kill-after=20s 5400 scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json`
  in the pinned subshell with external private `TMPDIR`: **exit 0, all eight
  stages passed**. Locked Pub, Cargo fmt, Clippy with warnings denied, 161 Rust
  tests, Flutter analysis, 5,590 Flutter tests (11 skipped), 836 Python tests
  (1 skipped, 248 subtests passed) and 49 Bats tests. The gate's Python stage
  runs `test/research test/scripts`, not the separate launcher suite above.
  Both lockfiles were unchanged and `git diff --check` passed.

[Private log digests](private-logs.sha256) are relative to the excluded `.orbi/`
directory, including copies of the gate's external stage logs.
