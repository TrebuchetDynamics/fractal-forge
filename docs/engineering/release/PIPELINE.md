# Release pipeline

This is the release procedure. See the [standing release defaults](../../planning/PRODUCT_REQUIREMENTS.md#standing-release-defaults)
for publication authority and [platform policy](MULTIPLATFORM.md#independent-platform-release-campaign)
for the proof each lane requires.

Owner update (2026-12-02): GitLab is neither a release destination nor a CI
executor. The only GitLab contact is F-Droid's [fdroiddata merge request](FDROID.md#one-time-official-catalog-submission).

## Release from the provisioned Linux host

For an explicit release request, run **`./release.sh`** from the root of a
clean checkout on the [provisioned host](#prerequisites). This publishes the
next patch to all qualified production destinations, not just Google Play.
For a Play and website release only, use `./release.sh --play-and-web`.
Keep this flag for dry runs and retries. It skips other builds, GitHub
distribution and F-Droid submission while retaining the shared checks.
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

Before uploading the F-Droid files, the launcher rebuilds all three APKs in
[the pinned build image](FDROID_CONTAINER.md#check-all-three-apks-in-the-f-droid-build-image)
and compares them with the local signed references. The [1.2.1 check](FDROID_CONTAINER.md#121-build-and-signed-reference-comparison--2026-12-21)
took **42 minutes 18 seconds** including setup and cleanup. Allow up to
**90 minutes** for this step, including margin for slower downloads and builds.
A failure withholds the APKs and recipe bundle and skips the fdroiddata update;
other verified files still go to GitHub.

### Read the result table

The header shows the version, build, commit, elapsed time and overall result.
Read each destination row for its state and reason. Report every omitted
platform and why. `Not built on this host` lists unavailable native targets
separately; they do not count toward the result.

| Result | Meaning |
| --- | --- |
| `complete` | All counted rows succeeded: Google Play, GitHub, Linux and the website are published and F-Droid is `handed over`. |
| `partial` | Some rows succeeded. Check the remaining rows even if the command exited successfully. |
| `failed` | No counted destination succeeded. |
| `stopped` | A shared gate blocked publication or no lane qualified. Inspect the campaign and stage logs. |

`handed over` requires verified F-Droid source and signed references confirmed
on GitHub. The report distinguishes a submitted recipe from tag discovery only
when the initial MR is already merged. Neither proves catalog acceptance.
Run `./release.sh --fdroid-status N` with the **base** build number to
[check the catalog and update pipeline](FDROID.md#check-an-update) separately.
A pending catalog update is not a reason to rerun publication or block the
[next patch](FDROID.md#releasing-while-an-update-is-pending). The
`Records:` line points to this attempt's [evidence](#evidence): `summary.json`
for the final result, or `campaign.json` if publication stopped. The campaign
can say `partial` even when the final result is `complete`.

### Finish a partial release

1. Read the affected row and its logs. For `not confirmed`, reconcile remote
   state before retrying. An unconfirmed publication exits nonzero.
2. For Play, **do not upload again**. Compare the build and AAB hash with
   `scripts/ci/play-status.sh --pretty`. If only storefront visibility is
   pending, check `scripts/ci/play-live-check.sh --expected-version X.Y.Z`.
   For website mismatches, check the reported URLs and headers.
3. Preview the original version with `./release.sh --dry-run --version X.Y.Z`.
   Check the build and commit against the original `summary.json`. If `vX.Y.Z`
   exists, the launcher uses the tagged commit and store notes even after later
   merges. The tag must be in `origin/main`'s history and both commits must
   carry the same version and build number in `fdroid/version.properties`.
   Without a tag, the launcher uses `origin/main` itself. Stop if the source
   or build differs from the original attempt. A newer version prepared on
   `main` rules out this retry.
4. After resolving the cause, run `./release.sh --version X.Y.Z` with the
   original version, not the next patch. The launcher checks the destination
   before writing.

Without verified F-Droid references, the launcher publishes checksums for
the available archives as `SHA256SUMS-partial`. A retry that adds the signed
APKs publishes `SHA256SUMS` for the verified set. It does not replace the
earlier file. Check the full file for the APK hashes.

## Entry points

| Goal | Command |
| --- | --- |
| Release the next patch to all qualified destinations, including Google Play | `./release.sh` |
| Inspect Play track and bundle inventory | `scripts/ci/play-status.sh --pretty` |
| Run only the shared offline gate | [Provisioned common offline command](../../../CONTRIBUTING.md#common-offline-integration-gate), ending in `scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json` |
| Run only the Android device gate | `scripts/pre-release-gate.sh --device <id> --disposable-device <id>` |
| Prepare every independent lane | `./release.sh --best-effort --prepare=X.Y.Z --build-number=N` |
| Publish those prepared lanes | `./release.sh --best-effort --publish=X.Y.Z --build-number=N` using the same frozen campaign/artifact paths |

The `--best-effort` commands run individual campaign phases, not the whole
release. Replace `X.Y.Z` and `N` with the frozen version and build number.
On Linux the one-command release and each `--best-effort` invocation hold
`<git-common-dir>/release.lock` across linked checkouts. The lock is released
between separate phases. Only isolated tests should set `RELEASE_LOCK_FILE`
to a temporary path. Use the same version, build, `--artifact-dir` and
`--campaign-file` for both phases.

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
  `versionCode`). The preparation PR commits it before qualification.
- The public version uses the major and minor from `pubspec.yaml`. The
  [version resolver](../../../scripts/release_version.py) maps each patch to
  a Play build number. Releases through 1.1 used the patch directly. The 1.2
  series starts at build 139, so 1.2.0 uses 139 and 1.2.1 uses 140. Keep the
  base fixed for retries and tag lookups. A gap in codes also skips patches.
- For a new patch the launcher picks one above the highest build in the marker,
  remote tags and Play inventory. If the marker is already ahead of both tags
  and Play, it finishes that prepared version instead.
- For a partial release, follow the [tagged retry rules](#finish-a-partial-release).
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
distinct file system holding the checkout, `TMPDIR` or `/tmp`. The Play bundle,
split APKs, F-Droid references and Linux bundle share the fixed build path
`/tmp/fractal-forge-reproducible` to keep the checkout path out of artifacts.
The 8 GB threshold is a planning estimate, not a measured build size. Set
`RELEASE_MIN_FREE_GB` to a positive number to override it.
If space is low, the launcher reports each affected mount once and stops.
Free space there before retrying. [Staged cleanup](#staged-cleanup) runs only
after this check passes. `--dry-run` reports the same shortages but continues
to the plan without cleaning up.

Use the [owner-designated Waydroid instance](../testing/waydroid-headless.md#standing-owner-designation-use-this-waydroid-target)
for Android release tests, not another device. If neither device variable is
set, the launcher uses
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
| `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEY_PROPERTIES_FILE` | keystore and properties pair | campaign Android lane; the shared device gate receives only the properties path, never the encoded keystore |
| `FDROID_BIN` | Absolute path to a working F-Droid CLI or adapter with `rustup` in the scanner environment | F-Droid source scan |
| Rootless `podman`, `apksigcopier` | Cache the [build image](FDROID_CONTAINER.md#check-all-three-apks-in-the-f-droid-build-image) separately from the scanner. The launcher never pulls. | F-Droid references |
| Rust WebAssembly target, `rust-src`, `rustup` and `wasm-bindgen` (from `wasm-bindgen-cli`) on `PATH` | [Pinned web bridge tools and locked caches](../../../CONTRIBUTING.md#building-the-web-bridge) | web build |
| `CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_PAGES_PROJECT` | `./.env` or CI secret store | web lane |
| `GH_TOKEN` or authenticated `gh` | `gh auth status` | GitHub release lane |
| Node 24 + `wrangler`, `java`, `curl`, `openssl`, `/usr/bin/python3` | Wrangler must support `pages deployment list --json` for production readback | publishers, gates |

For both full and `--play-and-web` releases, put Node 24 and npm (including
`npx`) on the release `PATH`. During setup, run `npm ci` with dev dependencies
enabled **in the release checkout**, not in another worktree. A global
Playwright CLI or an npm cache is not a substitute.

Before preparation, preflight looks for `npx` on the selected `PATH`, compares
`node_modules/playwright/package.json` against the exact Playwright pin in
[`package.json`](../../../package.json), and checks that
`node_modules/.bin/playwright` is executable with a valid target. These checks
only inspect files and `PATH`; they do not run npm, npx or Playwright. The
later `browser_journey` and `saved_data` checks still have to launch Chromium
and verify image creation and saved sessions against the served release bundle.

Before preparation, the launcher checks `wrangler pages deployment list --help`
on the selected `PATH`, including any Node 24 preference. Help must exit successfully
and list `--json`. If the shim is stale or the option is absent, put a working
Wrangler with that option first on the release `PATH`. The probe does not list
live deployments. `--play-and-web` runs this check but neither F-Droid check.

For a full release, check the two **different** F-Droid images from the checkout
as the release user, without release credentials:

- **Scanner** (lint and source scan): preflight runs `timeout 40 "$FDROID_BIN" --version`
  with the selected executable. Without an explicit or provisioned adapter the
  launcher tries `fdroid` on `PATH`, then `scripts/ci/fdroid-container.sh`. For
  that [repository adapter](FDROID_CONTAINER.md#preconditions-and-safe-probe), run
  `timeout 40 scripts/ci/fdroid-container.sh --version` and
  `timeout 40 scripts/ci/fdroid-container.sh --check-rustup`. Both require the
  cached scanner image and run without networking or host mounts. For an external
  adapter, use its documented offline check to confirm `rustup --version` works
  **inside its scanner environment**, not just on the host. The launcher only
  sends `--version` to external tools. If either prerequisite is missing, select
  a cached Rust-enabled scanner via `FDROID_BIN`.
- **Builder** (independent reproduction of signed APKs): run
  `timeout 75 bash scripts/ci/fdroid-build-check.sh --check-image=podman` to check
  the separate pinned build image in local storage. This does not start a build
  or prove scanner readiness.

`PLAY_TRACK` and `PLAY_RELEASE_STATUS` change only the Play lane; other qualified
lanes in the same run still publish to production.

A lane marked `skipped-unavailable` reports its first missing prerequisite.
If preflight prints `would be skipped:`, correct the missing input. For an
unavailable lane-specific input, append `--allow-skipped-lanes` to the same
command to proceed with the qualified subset. Keep `--version X.Y.Z` on a
retry or the launcher may select the next patch. Shared requirements such
as a private `TMPDIR` still block the entire run.

Use the [common offline setup](../../../CONTRIBUTING.md#common-offline-integration-gate) and its version/Python-import probes before release commands. Its cache defaults to the absolute Git common directory, not a guessed home SDK path. The following environment is process-local; run it in the same subshell as the selected authorized command. Missing provisioned tools/cache is a refusal: install nothing, change no pin and do not fall back to ambient tools.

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
```

For manual Android phases, follow the [Waydroid connection and verification steps](../testing/waydroid-headless.md#working-android-test-sequence)
and set both device variables to the verified current serial.

The offline gate is local host evidence only; omitted later stages after a failure are NOT_RUN. Android's device-changing gate is not an offline substitute. For reserved-port Linux integration use [the native wrapper recipe](../runbook.md#owned-linux-runtime-with-reserved-ports) and its real allocation/protocol/cleanup receipts; local `flutter test integration_test/` does not supply them.

For manual phases in a fresh worktree, run `flutter pub get --offline --enforce-lockfile`
there so `.dart_tool/package_config.json` belongs to that checkout. Ensure the
authorized `android/key.properties` is available to the Android builder.

For the shared single-ABI device test in a clean checkout, point
`ANDROID_KEY_PROPERTIES_FILE` at the existing authorized properties file.
Use an absolute `storeFile` or a path relative to the `app/` directory beside
that file. The device build falls back to checkout-local `android/key.properties`
only when the variable is unset or blank. This does not configure Play bundle
signing. Unsigned F-Droid splits do not load signing properties.

## Failure handling

| Signature | Meaning | Action |
| --- | --- | --- |
| `Another release is running in this repository.` | A linked checkout holds the release lock | Wait for it to finish; do not bypass the lock |
| `working tree is dirty; release from a clean checkout` | Uncommitted changes | Release from a clean checkout |
| `Flutter X does not match pinned Y` | Wrong SDK on `PATH` | Select the SDK named by `fdroid/flutter.version` |
| `pubspec.lock or rust/Cargo.lock changed during …` | Dependency metadata drift | Stop and investigate; preserve the committed locks, do not publish |
| `Terminal soak evidence collection failed` | The Android device gate failed | Inspect `android_play-device-gate.json` and `final-device-gate/`, fix the collector and repeat qualification |
| `host-path-scan` failed | A Play, Linux, web or signed F-Droid reference file contains the release host's home or checkout path | Inspect `<lane>-host-path-scan.json` for affected files. Remove the embedded paths from the build, rebuild and repeat qualification. |
| `prepared campaign has no verified artifact subset` | No lane qualified for publication | Inspect `campaign.json` and the failed stage logs; fix and prepare again |
| `publication-unknown` | Exact publication could not be confirmed | Reconcile the remote release against the verified AAB before retrying |
| `did not complete` in the combined device suite | the runner lost a test, no crash/ANR in logcat | rerun the same invocation once; keep both results and record the flake |
| `Android signing credentials unavailable` | campaign Android env incomplete | export the keystore pair |
| `F-Droid CLI unavailable` | Scanner executable missing | Set `FDROID_BIN` to a working Rust-enabled scanner as described in [Prerequisites](#prerequisites). |
| `fdroid-image-build` failed or timed out | The image could not reproduce all three signed references | Check the version code and log tail in `summary.json`, then `fdroid-image-build.json` in the campaign's `stage_log_directory`. Correct the image, recipe or reference problem before [retrying](#finish-a-partial-release). |
| `required native host unavailable: darwin\|windows` | no such host exists here | record skipped-unavailable; do not substitute |

Waydroid transport: use `waydroid adb connect`; a raw `adb connect` can fail with
*No route to host* while the helper succeeds. See the
[Waydroid contract](../testing/waydroid-headless.md#working-android-test-sequence).

## Evidence

Keep the directory printed by `./release.sh`: `release-artifacts/release-<version>/`.
If it already exists, the launcher adds a suffix for the new attempt rather
than overwriting earlier evidence. Paths below are relative to that directory;
only stages reached by the run can have records.

| Path | Evidence |
| --- | --- |
| `campaign.json` | Lane checks, artifact paths and hashes, publication and readback (for Play, see `lanes.android_play`) |
| `offline-gate.json` | Host check results and log location |
| `stage-logs/` | Per-stage reports, including `android_play-device-gate.json` under the campaign's `stage_log_directory` |
| `final-device-gate/` | Device logs, screenshots and soak samples |
| `evidence/release-manifest.json` | Verified subset of campaign artifacts |
| `play-publication-receipt.json` | Edit ID, track, status and AAB hash when the uploader completes |
| `summary.json` | Lane outcomes and storefront check for a published Play release |

Keep artifacts and receipts out of Git. Preserve browser reports referenced
under `TMPDIR` before cleaning up. A matching readback can confirm an
existing release without creating a new upload receipt.

### Staged cleanup

On Linux, `./release.sh` runs cleanup under the release lock after preflight
and checkout, before creating the new attempt. It keeps **all attempts of the
two newest published versions** and of the active version. It considers only
older versions confirmed by the full paginated GitHub Releases list for
`TrebuchetDynamics/fractal-forge`. Versions are distinct `vMAJOR.MINOR.PATCH`
tags compared numerically. Drafts, prereleases, unpublished versions and Git
tags alone never qualify. Neither `--dry-run` nor `--best-effort` runs cleanup.
If the launcher lock cannot be confirmed, cleanup is skipped. Start releases
with `./release.sh`, not by invoking the Python script directly.

Within this checkout's recognized attempt directories, only staged Play AABs
and ABI APKs, unsigned F-Droid APKs in `fdroid/`, and Linux and web delivery
tarballs qualify. The campaign must have passed the shared checks and finished
all lane decisions. Its verified records and `evidence/release-manifest.json`
must agree with local names, paths, provenance, sizes and SHA-256 hashes.
Missing proof, links or a mismatch leave the attempt alone. Cleanup never
removes directories, evidence, signed references, F-Droid metadata, build
trees, branches, tags, caches, toolchains or published assets.

`Staged cleanup:` reports the files and bytes removed or why cleanup was
skipped. An incomplete lookup leaves all files in place and the release
continues. Check GitHub CLI access before the next release. To recover a
removed binary, retrieve a matching published copy or rebuild it; reverting
the cleanup code only stops future removals.

## Publication record contract

The record of a release is its [GitHub release](https://github.com/TrebuchetDynamics/fractal-forge/releases)
and the run's [summary.json](#evidence). `PLAY_1.1.*.md` and
`ALL_PLATFORMS_1.1.*.md` are historical records through 1.1.127.

Report observed facts, not intentions:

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

A confirmed Play upload does not prove review, propagation or availability.
Use [OBSERVABILITY.md](OBSERVABILITY.md) for `scripts/ci/play-observe.sh` and
`scripts/ci/play-live-check.sh`, including review options and exit codes.
Use the actual release's version and date, not a historical example.

## Limits

Automated gates prove what they exercise: host tests, container/emulator
journeys, artifact identity and API readback. They do not prove store review,
storefront propagation, installed-user availability, physical-device behaviour,
hardware-GPU performance, or the other lanes' qualification. A green pipeline is
a prerequisite for publication, not a substitute for the record.
