# Multi-platform releases

## Independent platform release campaign

Use `./release.sh` as described in the [release procedure](PIPELINE.md#release-from-the-provisioned-linux-host).

Under the [standing defaults](../../planning/PRODUCT_REQUIREMENTS.md#standing-release-defaults), an
explicit release request authorizes production publication of every qualified
requested platform without another approval. Planning, documentation and
prepare-only requests do not authorize publication. Draft or nonproduction
output requires an explicit override.

### Lane policy

- Freeze one reviewed source, version, build, SDK and lockfile identity. Shared
  source, integrity, privacy or compatibility failures stop every affected lane.
- Attempt each platform independently. A local failure blocks only that lane
  and its dependents. Android device checks gate Android distribution, not web
  or desktop. F-Droid reproducibility and scans gate only F-Droid.
- Record each lane's build, qualification, artifacts and publication separately.
  Bind sizes, hashes, provenance and receipts to the candidate. Generate
  checksums, SBOM and notices for the admitted subset only.
- Report the exact stage and reason for each `skipped-failed` or
  `skipped-unavailable` lane. Missing evidence never counts as a pass. If
  nothing qualifies, publish nothing. A partial result is not platform parity.
- Keep `publication-unknown` distinct from failure. Reconcile uncertain writes
  before any retry; never substitute stale artifacts or force-move a tag.

| Lane | Candidate and destination | Required lane-local proof |
| --- | --- | --- |
| Android/Play | Signed AAB and configured ABI APKs; Play production/completed | Existing device/journey/gallery checks; certificate/version/hash validation; live upload readback |
| F-Droid | Reproducible unsigned APKs plus metadata | Existing reproducibility, official lint/source scans and relevant Android qualification; maintainer acceptance is external, not automatic production publication |
| Web | Verified web bundle; existing Cloudflare Pages production project | Real 2D/3D edited-state PNG journey, browser/saved-data checks, asset validation and deployed-site readback |
| Linux | Verified native tarball; published GitHub release | Native launch/journey/export checks, packaging/provenance/checksums and download readback |
| Windows | Verified native ZIP; published GitHub release | Actual supported Windows host, native journey/export/packaging checks and download readback |
| macOS | Distribution-ready native app/package; configured production distribution | Actual macOS host, native journey/export, required signing/notarization and artifact readback; unsigned archive alone is insufficient |
| iOS | Signed/provisioned production submission | Actual macOS/Xcode host, iOS journey/export and store prerequisites; current unsigned archive path is insufficient |

### Local campaign execution environment

Use the [pipeline prerequisites](PIPELINE.md#prerequisites) for the pinned tools,
credentials, designated Waydroid target and reserved ports, and the
[failure guide](PIPELINE.md#failure-handling) for missing inputs.

The [common offline gate](../../../CONTRIBUTING.md#common-offline-integration-gate)
does not replace platform qualification. A missing native host is not permission to cross-compile on Linux, buy runner
capacity or substitute a simulated receipt. Waydroid evidence does not establish
physical-device or hardware-GPU performance.

## Current release status

- **Play:** publication requires exact readback. Review, storefront propagation
  and end-user availability are separate observations.
- **F-Droid:** [signed references and fdroiddata handoff](FDROID.md#automated-release-contract)
  do not establish maintainer acceptance or catalog publication.
- **Web:** the served archive must match the verified bundle. A real passing
  journey and production saved-session report are required. Empty, all-skipped,
  flaky or errored reports do not qualify. Headless evidence does not establish
  hardware-browser behavior.
- **Linux:** the official native journey and export validation must pass with a
  protocol receipt bound to the frozen revision. A wrapper exit code alone is
  insufficient. The tarball goes to the GitHub release. Report retained-image,
  EN/ES, inspired-entry and human-review evidence separately.
- **Windows, macOS and iOS:** qualification remains unknown without native
  journey and export receipts. The current scripts do not implement Apple
  signing and store submission; an unsigned archive is not a release.

For a particular version, use its [GitHub release and `summary.json`](PIPELINE.md#publication-record-contract).
`PLAY_1.1.*.md` and `ALL_PLATFORMS_1.1.*.md` are historical records through 1.1.127.
