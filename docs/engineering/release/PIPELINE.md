# Release pipeline

Status: current. This is the canonical description of how a release is prepared,
qualified, published and recorded in this repository. Platform policy lives in
[MULTIPLATFORM.md](MULTIPLATFORM.md); product-level constraints live in the
[PRD standing release defaults](../../../PRD.md#standing-release-defaults).
Where those documents and this one disagree about a command name, this one wins
because it describes the scripts as they exist.

Owner update (2026-12-02): GitLab is no longer a release destination or a CI executor. `./release.sh` does not push the GitLab mirror and does not create a GitLab release; `.gitlab-ci.yml`, `scripts/gitlab_release.py` and the `--gitlab-ci` option are removed. The only GitLab contact that remains is F-Droid's own `fdroiddata` merge request (!46920), which F-Droid hosts on GitLab. This supersedes the GitLab part of the 2026-11-29 update.

## Release from the provisioned Linux host

Run **`./release.sh`** from a clean checkout to publish the next patch.
Use `./release.sh --dry-run` to preview the identity, readiness and store
notes without starting Waydroid or publishing. Planning fetches Git refs
and checks live Play inventory. No version arithmetic or shell exports are
needed on the configured host.

The launcher selects the pinned tools, checks the designated Waydroid
session, prepares the release PR and qualifies its merged commit. It runs
locked dependency preparation, Cargo, Python and Bats through the offline
gate. The campaign runs Flutter analysis and host tests once and records
their separate results. Progress goes to the terminal as stages finish.
Only verified lanes proceed to publication.

The final table shows the version, build, commit, elapsed time and result.
`complete` means Google Play, GitHub, Linux and the website are published
and F-Droid is handed over (verified source, signed references and a
published or skipped fdroiddata update). F-Droid builds from the tag.
`partial` means some destinations are done; `failed` means none are.
Missing native hosts are listed together and do not count. The `Records:`
line points to this attempt's `summary.json` under `release-artifacts/`,
with the same result and Play storefront visibility. If publication
`stopped`, it points to `campaign.json` instead. That file records lane
evidence, not the final verdict, so it can say `partial` even for a
`complete` release. `offline-gate.json` links to the host logs.

Follow the affected row before retrying. An unconfirmed publication exits
nonzero. For Play, do not upload again: compare the build and hash with
`scripts/ci/play-status.sh --pretty`. If only storefront visibility is
pending, check `scripts/ci/play-live-check.sh --expected-version X.Y.Z`.
For GitHub or the website, correct the reported cause, then run
`./release.sh --version X.Y.Z` to check the destination before writing.
Web mismatches include the affected URLs and headers. If `vX.Y.Z` exists,
the run uses the tagged commit and its English and Spanish store notes,
even after later merges to `main`. The tag must be in the history of
`origin/main`, and both commits must carry the same version and build
number in `fdroid/version.properties`. You can finish the release this
way until a newer version is prepared on `main`.

## Entry points

| Goal | Command |
| --- | --- |
| Release the next patch to all qualified destinations, including Google Play | `./release.sh` |
| Inspect Play track and bundle inventory | `scripts/ci/play-status.sh --pretty` |
| Run only the shared offline gate | [Provisioned common offline command](../../../AGENTS.md#common-offline-integration-gate), ending in `scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json` |
| Run only the Android device gate | `scripts/pre-release-gate.sh --device <id> --disposable-device <id>` |
| Prepare every independent lane | `./release.sh --best-effort --prepare=X.Y.Z --build-number=N` |
| Publish those prepared lanes | `./release.sh --best-effort --publish=X.Y.Z --build-number=N` using the same frozen campaign/artifact paths |

Google Play publication goes through the `android_play` lane of `./release.sh`.
On Linux the one-command release and each `--best-effort` invocation hold
`<git-common-dir>/release.lock` across linked checkouts. The lock is released
between separate phases. Only isolated tests should set `RELEASE_LOCK_FILE`
to a temporary path. Use the same version, build, `--artifact-dir` and
`--campaign-file` for both phases. The formerly deferred GitLab dispatcher
has been removed.

## Play lane stages

Play defaults to production/completed. Internal testing or draft publication
requires an explicit nonproduction request and override.

| Stage | What happens |
| --- | --- |
| Plan | The launcher checks the release marker, remote tags and Play inventory, then prepares or resumes the release commit. |
| Shared gates | `scripts/ci/offline-gate.sh` runs locked dependency preparation, Cargo fmt, clippy and offline tests, Python and Bats. The campaign checks source integrity and privacy policy and runs Flutter analysis and host tests once for all lanes. |
| Build and verify | The Android builder produces a signed AAB and ABI APKs. The lane checks artifact provenance, sizes, hashes and the pinned upload certificate. |
| Device gate | `scripts/pre-release-gate.sh --skip-host` runs the Android journeys, restoration, offline checks and soak. Play and F-Droid reuse the same result for the same commit and device command during preparation. The gate installs its own test build, not the AAB. |
| Admit verified lanes | Preparation records the qualified subset and its evidence manifest. Publication rechecks the frozen identity, receipts, artifacts and manifest. A failed device gate excludes Play without blocking independent qualified lanes. |
| Publish and confirm | `scripts/ci/play-readback.sh` checks for the exact release first. Only confirmed absence allows `scripts/build-upload-playstore.sh --prebuilt-aab` to upload the verified AAB without rebuilding. The lane checks Play again after the attempt, even if the uploader reports an error. |

### Publication states and retry boundaries

Qualification, publication, review and storefront propagation are separate states.

| From | Event and guard | Result | Recovery |
| --- | --- | --- | --- |
| Verified | Initial readback matches track, status, version code and AAB SHA-256 | `published` without another write | Retain the readback |
| Verified | Initial readback confirms the code is absent from the track and bundle inventory | Attempt one upload and commit | Check the fresh readback before retrying |
| Any readback | Conflicting identity, malformed response or unavailable remote state | `publication-unknown`; no further write | Reconcile the remote code, track, status and hash against the campaign |
| Awaiting readback | Fresh response matches the exact release | `published` | Review and storefront availability remain separate |
| Awaiting readback | No exact match after a possible write | `publication-unknown`; no automatic reupload | Check the receipt and Play inventory before any retry |
| Publication confirmed | Run the separate observer/checker | Report observed review and propagation states | Pending propagation never triggers another upload |

## Identity rules

- `fdroid/version.properties` is the committed release identity (`versionName`,
  `versionCode`). Commit it before releasing; the pipeline refuses a mismatch.
- The public version uses the major and minor from `pubspec.yaml`. The
  [version resolver](../../../scripts/release_version.py) maps each patch to
  a Play build number. Releases through 1.1 used the patch directly. The 1.2
  series starts at build 139, so 1.2.0 uses 139 and 1.2.1 uses 140. Keep the
  base fixed for retries and tag lookups. A gap in codes also skips patches.
- For a new patch the launcher picks one above the highest build in the marker,
  remote tags and Play inventory. If the marker is already ahead of both tags
  and Play, it finishes that prepared version instead.
- For a partial release, follow the [tagged retry rules](#release-from-the-provisioned-linux-host).
  Never move a published tag or reuse a consumed code for a different bundle.

## Prerequisites

Locations only; never commit or echo secret contents.

The launcher defaults to `autowork-execution/cache` under the Git common
directory. Set `AUTOWORK_CACHE` to override it. A host with a separate
WebAssembly toolchain can provide `release/rustup-1.95.0` and
`release/cargo-1.95.0` under that cache, plus the Rust-capable F-Droid
adapter at `release/fdroid`. Existing environment settings take precedence.
The launcher installs nothing. The manual setup below is for individual
phase commands and troubleshooting.

Before planning, the one-command launcher requires **8 GB free** on each
distinct file system holding the checkout, `TMPDIR` or `/tmp` (for the fixed
Android reference path `/tmp/fractal-forge-reproducible`). This is a planning
estimate, not a measured build size. Set `RELEASE_MIN_FREE_GB` to a positive
number to override it.
If space is low, the launcher reports each affected mount once and stops.
Free space there before retrying. `--dry-run` reports the same shortages
but continues to the plan.

If neither device variable is set, the launcher uses
[`scripts/waydroid-ready.sh`](../../../scripts/waydroid-ready.sh) to verify
the designated serial, model and boot state before setting both variables.
The gate can reinstall the app and erase its test data. A partial explicit
device selection is never completed automatically. If the Android process
ID exceeds 65535, coordinate with other device users before restarting
the existing session with `systemctl --user restart kit-waydroid.service`.

| Variable / tool | Value or location | Needed by |
| --- | --- | --- |
| `FLUTTER_ROOT`, `PUB_CACHE` | `$AUTOWORK_CACHE/flutter-3.47.9`, `$AUTOWORK_CACHE/pub-cache`; SDK must match [`fdroid/flutter.version`](../../../fdroid/flutter.version) | offline gate, builders |
| `CARGO_HOME`, `RUSTUP_HOME` | `$AUTOWORK_CACHE/cargo-1.95.0`, `$AUTOWORK_CACHE/rustup-1.95.0`; existing Rust 1.95.0 toolchain on `PATH` | Cargo stages of the offline gate |
| `TMPDIR` | existing private directory outside the checkout, mode `0700` | offline gate, campaign builder |
| `PLAY_SERVICE_ACCOUNT_JSON` | `play-console-upload/play-service-account.json` (gitignored) | status, upload, readback |
| `PLAY_TRACK` / `PLAY_RELEASE_STATUS` | `production` / `completed` | upload defaults; override only for an explicitly requested nonproduction release |
| `ANDROID_DEVICE` / `ANDROID_DISPOSABLE_DEVICE` | current serial, e.g. `192.168.240.112:5555` | device gate (both must match) |
| `android/key.properties` + upload keystore | `storeFile` is resolved by the builder | AAB signing |
| `AUTOWORK_PORT_BASE` | current 100-port block with a base in `1024..65436`; see the [runbook's port allocation](../runbook.md#owned-linux-runtime-with-reserved-ports) | native/browser lanes of the campaign (not Play) |
| `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEY_PROPERTIES_FILE` | keystore and properties pair | campaign Android lane |
| `FDROID_BIN` | `$PWD/scripts/ci/fdroid-container.sh` | F-Droid lane |
| Rust WebAssembly target, `rust-src`, `rustup` and `wasm-bindgen` (from `wasm-bindgen-cli`) on `PATH` | [Pinned web bridge tools and locked caches](../../../CONTRIBUTING.md#building-the-web-bridge) | web build |
| `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_PAGES_PROJECT` | `./.env` or CI secret store | web lane |
| `GH_TOKEN` or authenticated `gh` | `gh auth status` | GitHub release lane |
| Node 24 + `wrangler`, `java`, `curl`, `openssl`, `/usr/bin/python3` | host tools | publishers, gates |

`PLAY_TRACK` and `PLAY_RELEASE_STATUS` change only the Play lane; other qualified
lanes in the same run still publish to production.

A lane marked `skipped-unavailable` lacks a prerequisite for that invocation.
Check its recorded reason before retrying.

Use the [common offline setup](../../../AGENTS.md#common-offline-integration-gate) and its version/Python-import probes before release commands. Its cache defaults to the absolute Git common directory, not a guessed home SDK path. The following environment is process-local; run it in the same subshell as the selected authorized command. Missing provisioned tools/cache is a refusal: install nothing, change no pin and do not fall back to ambient tools.

```bash
export AUTOWORK_CACHE="${AUTOWORK_CACHE:-$(git rev-parse --path-format=absolute --git-common-dir)/autowork-execution/cache}"
export FLUTTER_ROOT="$AUTOWORK_CACHE/flutter-3.47.9"
export PUB_CACHE="$AUTOWORK_CACHE/pub-cache"
export CARGO_HOME="$AUTOWORK_CACHE/cargo-1.95.0"
export RUSTUP_HOME="$AUTOWORK_CACHE/rustup-1.95.0"
test -x "$FLUTTER_ROOT/bin/flutter" && test -d "$PUB_CACHE" &&
  test -x "$RUSTUP_HOME/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin/cargo" &&
  test -d "$CARGO_HOME/registry" || exit 2
export PATH="$FLUTTER_ROOT/bin:$RUSTUP_HOME/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin:/usr/bin:$PATH"
export TMPDIR=/path/outside/checkout
export PLAY_SERVICE_ACCOUNT_JSON="$PWD/play-console-upload/play-service-account.json"
export ANDROID_DEVICE=192.168.240.112:5555
export ANDROID_DISPOSABLE_DEVICE="$ANDROID_DEVICE"
waydroid adb connect
adb devices -l
```

The offline gate is local host evidence only; omitted later stages after a failure are NOT_RUN. Android's device-changing gate is not an offline substitute. For reserved-port Linux integration use [the native wrapper recipe](../runbook.md#owned-linux-runtime-with-reserved-ports) and its real allocation/protocol/cleanup receipts; local `flutter test integration_test/` does not supply them.

Full multi-lane environment (ports, keystore pair, F-Droid adapter, Cloudflare,
Node/wrangler) is in the campaign section of [MULTIPLATFORM.md](MULTIPLATFORM.md#local-campaign-execution-environment).

## Failure handling

| Signature | Meaning | Action |
| --- | --- | --- |
| `Another release is running in this repository.` | A linked checkout holds the release lock | Wait for it to finish; do not bypass the lock |
| `working tree is dirty` | Uncommitted changes | Release from a clean checkout |
| `Flutter X does not match pinned Y` | Wrong SDK on `PATH` | Select the SDK named by `fdroid/flutter.version` |
| `pubspec.lock or rust/Cargo.lock changed during …` | Dependency metadata drift | Stop and investigate; preserve the committed locks, do not publish |
| `Terminal soak evidence collection failed` | The Android device gate failed | Inspect `android_play-device-gate.json` and `final-device-gate/`, fix the collector and repeat qualification |
| `prepared campaign has no verified artifact subset` | No lane qualified for publication | Inspect `campaign.json` and the failed stage logs; fix and prepare again |
| `publication-unknown` | Exact publication could not be confirmed | Reconcile the remote release against the verified AAB before retrying |
| `did not complete` in the combined device suite | the runner lost a test, no crash/ANR in logcat | rerun the same invocation once; keep both results and record the flake |
| `Android signing credentials unavailable` | campaign Android env incomplete | export the keystore pair |
| `F-Droid CLI unavailable` | `FDROID_BIN` unset | point it at the cached container adapter |
| `required native host unavailable: darwin\|windows` | no such host exists here | record skipped-unavailable; do not substitute |

Waydroid transport: use `waydroid adb connect`; a raw `adb connect` can fail with
*No route to host* while the helper succeeds. See the
[Waydroid contract](../testing/waydroid-headless.md#working-android-test-sequence).

## Evidence

Keep the attempt directory printed by `./release.sh` under `release-artifacts/`.
Use `campaign.json` → `lanes.android_play` for the qualification checks,
artifact paths and hashes, publication result and readback. The available
files depend on how far the run got:

| Path | Evidence |
| --- | --- |
| `offline-gate.json` | Host check results and log location |
| `stage-logs/` | Per-stage reports, including `android_play-device-gate.json` under the campaign's `stage_log_directory` |
| `final-device-gate/` | Device logs, screenshots and soak samples |
| `evidence/release-manifest.json` | Verified subset of campaign artifacts |
| `play-publication-receipt.json` | Edit ID, track, status and AAB hash when the uploader completes |
| `summary.json` | Lane outcomes and storefront check for a published Play release |

Keep artifacts and receipts out of Git. A matching readback can confirm an
existing release without creating a new upload receipt.

## Publication record contract

A record must state the observed facts, not the intention:

- package, version/build, track and release status, Play edit id, receipt
  timestamp, release source commit, AAB bytes and SHA-256, upload certificate
  SHA-1, and the independent readback output;
- the changelog delta relative to the *previously published* build, not the
  last prepared one;
- qualification numbers per gate (analyzer, test counts, device suite counts,
  soak PSS/jank/thermal, crash evidence) with skipped/unknown items named;
- any flake or aborted attempt that preceded the passing run;
- limits: review status, storefront propagation, end-user availability, and
  which other lanes were untouched.

## Multi-lane campaign

`scripts/release_platform_lanes.py` owns per-lane preparation, qualification,
publication and readback for `android_play`, `fdroid`, `web`, `linux`,
`windows`, `macos` and `ios`. It reads the same environment documented above and
keeps the shared barrier (privacy policy, source identity, analyzer, host tests,
lockfile) before any lane proceeds.

The campaign's `scripts/generate_release_evidence.py` collects hosted dependency
licenses from `PUB_CACHE` (default: `~/.pub-cache`). It resolves path-package
licenses through the checkout's `.dart_tool/package_config.json`, generated by
locked `flutter pub get`. Each resolved package must contain its license text;
missing metadata or licenses fail evidence generation. Keep the same package
cache and checkout-local resolution used by the offline gate. Do not copy
licenses into the ambient cache or omit dependencies to bypass this check.

## Release ritual

1. The root launcher selects the next build from the marker, remote tags and
   `scripts/ci/play-status.sh`.
2. The prep PR from `./release.sh` updates `fdroid/version.properties` and writes
   `fastlane/metadata/android/<locale>/changelogs/<build>.txt` for `en-US` and `es-ES`.
   Each locale gets identical copies for F-Droid codes `<build>1`, `<build>2` and `<build>3`.
   Preview the notes with `./release.sh --dry-run`. The offline Spanish summary names
   topics found in the English notes and falls back to a maintenance message.
   Use `--notes-file-es PATH` for a full Spanish translation (up to 498 characters
   plus a newline). The English override remains `--notes-file PATH`.
   Finishing an already prepared version keeps its committed changelogs.
3. After qualification and publication, inspect `campaign.json` and `summary.json`
   in the printed attempt directory. Record any omitted lanes and their reasons.
4. For Play, compare the verified AAB hash with the readback. Follow
   [OBSERVABILITY.md](OBSERVABILITY.md) for separate review and storefront checks.

## Observing the live release

Publication is not the end state. The latest cited receipt is [Play 1.1.125](PLAY_1.1.125.md), production/completed code 125 from `6f63c28b`. At 2026-11-20T05:05:45Z propagation was still pending (12/12 storefronts showed 1.1.124); this is a dated observation, not a live status claim or instruction to reupload. Other lanes were not requalified. Two scripts cover the post-release checks. The following **historical 1.1.121 / 2026-11-06 example** is not the current release identity; use the actual receipt's version/date and private output path for a new authorized observation:

```bash
# Record track state, review (Console page or inference), propagation and availability.
scripts/ci/play-observe.sh --expected-version 1.1.121 \
  --expected-date "Nov 6, 2026" --output release-artifacts/play-1.1.121/play-observe.json

# Apply pass/fail policy to a saved observation (or run the observer first).
scripts/ci/play-live-check.sh --input release-artifacts/play-1.1.121/play-observe.json \
  --expected-version 1.1.121 --require-review approved
```

`play-live-check.sh` exits 0 only when the track is completed, the version is on
the track, enough storefronts list the app, no probe failed, propagation matches
and, when requested, the Console review state is `approved` or `published`.

Read [OBSERVABILITY.md](OBSERVABILITY.md) for the observable signals, JSON shape,
review-session options, exit codes, evidence paths and limits.

## Limits

Automated gates prove what they exercise: host tests, container/emulator
journeys, artifact identity and API readback. They do not prove store review,
storefront propagation, installed-user availability, physical-device behaviour,
hardware-GPU performance, or the other lanes' qualification. A green pipeline is
a prerequisite for publication, not a substitute for the record.
