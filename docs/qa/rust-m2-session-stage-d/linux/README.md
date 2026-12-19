# Stage D whole-session fixture — Linux

[Issue #892](https://github.com/TrebuchetDynamics/fractal-forge/issues/892) ·
`run_id=5da1b200` · tested commit `6de33e5f193a96f557407cf633bce618e0e0d038`.

The [official wrapper](run.json) exited **0**. The driver recorded one body,
`+1: (tearDownAll)`, `+2: All tests passed!`, zero skips, and the independent
[terminal response](protocol-success.json) was `{"allTestsPassed":true}`.
All 23 Stage C steps and the earlier manual timeline, stale-read, trajectory,
retention and exact counter checks ran in that body.

## Native observations and Android handoff

Use the same [fixture](../../../../integration_test/migration/rust_state_whole_session_smoke_test.dart),
[wall inputs](../../../../integration_test/migration/stage_d_inputs.dart),
[morph helper](../../../../test/migration/support/morph_trace.dart) and
[non-skipped trace](../morph/trace.json). Check [source hashes](sources.sha256)
and the four [projection hashes](defines.json) before launch. The Linux
[step readback](results.txt) has SHA-256
`8aa3ce46a64f8acb781cf5def64d405dde903a890e227309fa6b0de1fd39fca0`.
Compare states and revision **deltas**, not absolute revisions, timing or which
side of cancellation won. Grid hashes cover compact JSON arrays of decimal
strings in row order; the fixture compares every cell directly.

- Mandelbrot → Julia: **36 callbacks, 36 accepted ticks**, one Busy admission
  retried without losing the first callback. The external periodic source used
  16 ms. Selection was active at 0, revision 46. Each tick advanced exactly
  one revision. At 82, Julia was settled at 1 with no previous ID. All 37
  detached reads matched the trace's `samples` (maximum absolute progress
  error 0; intermediate limit 1e-12, exact endpoints, IDs and flags).
- [numberWalls](../../../../migration/oracles/randomization.json): both seed-42
  loads certified `signedPagoda` prime 97. Randomization certified `rook`,
  prime **97** with `randomizeModulus=false` and **5** with it true. Both
  had scheme 46, background 1331076, foreground 16750685 and zero 10850229.
  Each undo restored the original 4 × 16 grid, support and typed parameters,
  keeping zoom 3, pan (0.25, −0.5), rotation (0.1, 0.2, 0.3) and transparency
  on. Second undo left the same state at revisions 126 and 132 respectively.
- Cancelling another seeded request discarded the in-flight poll and rejected
  the next poll. Authoritative refresh observed revision 132 (delta 0),
  verified prime 97, no pending request or undo. The fixture also permits
  begin-only, terminal cancellation or a verified commit with its undo.

These are diagnostic native adapter results, **not** live app presentation,
raster, haptics, compositor, parameter-clock, duration, performance, GPU or
Android evidence. Rust reported `rendering=false`. [Backend readback](backend.json)
binds the debug executable and kernel, and matches the mapped bridge library to
both bundle and Rust build output. Same-display `glxinfo -B` reported Mesa
25.2.8 llvmpipe, `Accelerated: no` under Xvfb with `LIBGL_ALWAYS_SOFTWARE=1`.

## Reproduction

Use the [common offline setup](../../../../AGENTS.md#common-offline-integration-gate)
(Flutter 3.47.9 per `fdroid/flutter.version`, Dart 3.13.7, Rust 1.95.0;
`/usr/bin/python3` 3.12.3, pytest 9.0.2, Jinja2 3.1.6, callable `soft_str`).
Follow the [reserved-port runbook](../../../engineering/runbook.md#owned-linux-runtime-with-reserved-ports).
`_free_port_base()` bound all 100 IPv4 loopback ports 42000–42099 together
and released them for this invocation only. Use a **fresh** allocation and
mode-0700 `TMPDIR`. The only sampled listener was `127.0.0.1:42000`.
After exit the process group was gone and no TCP or TCP6 listeners remained
in range. The public wrapper receipt normalizes the SDK path and replaces
long define values with references. All four actual CMake projections
decompressed byte-for-byte to launcher inputs. Encoded totals: 21,404 launcher,
21,829 including driver and SDK, limit 32,768 bytes.

```sh
: "${AUTOWORK_PORT_BASE:?real current allocation required}" "${TMPDIR:?private scratch required}"
/usr/bin/python3 scripts/migration/run_state_session_smoke.py --session -- \
  timeout --kill-after=10s 660 bash scripts/run-native-integration.sh \
  integration_test/migration/rust_state_whole_session_smoke_test.dart \
  --timeout 600 --dart-define=RUST_CORE=true
```

Without the allocation (omitting the shell precondition), exit 2:
`AUTOWORK_PORT_BASE must reserve 100 non-privileged ports within 1024..65535`.
Allocate and export a fresh block. Supplying `--dart-define=STATE_SESSION_MODULES=forged`
returned `fixture define override refused` (2); let the launcher supply all four.

The full 1,341-file inventory matched Git blobs before and after execution.
To verify the critical subset and reproduce `execution_sources.inventory_sha256`
in `run.json` from the root at the tested commit:

```bash
set -o pipefail
sha256sum --check docs/qa/rust-m2-session-stage-d/linux/sources.sha256
git ls-files -z lib rust packages integration_test/migration migration/baseline \
  migration/oracles/{randomization,module-semantics,physical-events}.json \
  scripts/migration linux test_driver assets shaders test/shaders pubspec.yaml \
  pubspec.lock flutter_rust_bridge.yaml l10n.yaml scripts/run-native-integration.sh \
  fdroid/flutter.version THIRD_PARTY_NOTICES.md \
  test/migration/{stage_d_inputs_test,support/morph_trace,morph_differential_test}.dart \
  docs/qa/rust-m2-session-stage-d/morph/trace.json | xargs -0 sha256sum | sha256sum
```

## Other checks

- `timeout 120 flutter pub get --offline --enforce-lockfile` and
  `timeout 160 flutter analyze --no-pub integration_test/migration` exited 0.
- `timeout 90 /usr/bin/python3 -m pytest -q scripts/migration/tests/test_state_session_smoke.py`
  **failed on the untouched base** `a407aac4fa0d6d382e7cb9f06ffdfadc2cb8ae23`:
  14 passed, 1 failed, exit 1. `test_session_stage_c_projection_and_oracle`
  pins `module-semantics.json` SHA-256 `b0af0a5a50194ffa74b0b4ed545756dbc4ee1d1a9f0d8eeb63d2c2b1fd7efa16`
  (at `0874d6c3d6f58de1e7f6bdb1fe4c593fc4de4ac8`); the base has
  `36bf31dc986221525c9bef7c380503ecefbc1faec2def803a4181f2b2f52bb8a`.
  Comparing the parsed files showed only `source_bindings` changed, not
  scenarios. The test, launcher and oracles remain unchanged. Resolve the
  stale hash separately after checking provenance; this is not a green suite.
- `timeout --kill-after=15s 3000 flutter test --no-pub test/migration/`:
  **338 passed**, zero skips, exit 0. The initial 900-second run overlapped
  cold native compilation under a 1.5-CPU quota and timed out (124, +41).
  The complete run started after the native build finished, with assets cached.
  The controller test reported `WidgetsFlutterBinding automated=false callbacks=36 period=16ms`.
- The [base Flutter checks](https://github.com/TrebuchetDynamics/fractal-forge/actions/runs/50470022093)
  passed all four shards, including shard 1; the historical Mix failures cited
  in the issue were not reported there. Its Python job was skipped, not passed.
- `timeout 5400 scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json`
  **passed**, exit 0, all eight stages executed: locked Pub, Cargo fmt,
  Clippy with warnings denied, 161 Rust tests, Flutter analysis, 5,586 Flutter
  tests (11 skipped), 836 Python tests (1 skipped, 248 subtests passed),
  49 Bats tests. This gate runs `test/research test/scripts`, not the separate
  launcher pytest above. `git diff --check` passed and `pubspec.lock` and
  `rust/Cargo.lock` were unchanged.

[Private log digests](private-logs.sha256) use paths relative to the excluded
`.orbi/` directory, including a copy of the common gate's external stage logs.
No binary, private log or VM service address is included.
