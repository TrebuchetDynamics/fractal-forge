# Play Console Upload Checklist

## Current operational route

For listing-only copy and images, use the [store listing guide](README.md).
Listing publication does not release or qualify a binary.

For a binary release, use `./release.sh` as described in the
[release procedure](../engineering/release/PIPELINE.md#release-from-the-provisioned-linux-host);
it publishes all qualified lanes, not just Google Play.
The [common offline gate](../../CONTRIBUTING.md#common-offline-integration-gate)
checks the host build inputs, not store readiness.

The [release record](../engineering/release/PIPELINE.md#publication-record-contract)
is the GitHub release and its `summary.json`. `PLAY_1.1.*.md` and
`ALL_PLATFORMS_1.1.*.md` are historical records through 1.1.127.

## Before the next listing upload

The Turkish copy is a machine-quality translation and still needs review by a
native Turkish speaker before publication.

- [ ] **Owner:** In Play Console, open **Store listing → Manage translations**
  and add **Turkish (tr-TR)** to the main listing. Save the locale with the
  reviewed title and descriptions, and use the [listing audit](README.md#publish)
  to confirm that `tr-TR` appears in `before.json` before running the full upload.
  The local set has 16 locales; Play still has 15 until the owner adds Turkish.
  If the sets do not match exactly, the uploader refuses to stage changes.

## Listing-only assets

| Asset | Owner action |
|---|---|
| [Promo video](ASSET_SPECS.md#promo-video) | Upload the MP4 to YouTube as **Public**, allow embedding, leave it unrestricted by age, and disable ads (turn off monetization and check for claims that could still cause ads). In Play Console, open **Grow users → Store presence → Main store listing → Graphics**. Paste the video's YouTube URL (not a playlist, channel URL, or URL with extra parameters) into **Preview video** for each locale. Save and verify the URL in each locale. [`scripts/play_store_listing.py`](../../scripts/play_store_listing.py) preserves existing video links; it does not set or replace them. |

## Historical checklist — 2026-06-05

The snapshot below retains its original artifact sizes, test counts, identity,
manual steps and observations. DONE/pending boxes and first-upload instructions
are dated history, not current readiness or an instruction to create the app,
reupload an AAB, choose internal testing, or deploy the website again. The current
route above supersedes those operational recommendations.

Updated: 2026-06-05 CST (America/Monterrey)

This checklist is for Google Play Console maintenance releases. The app is published on Google Play; keep all signing material private and outside the public repository.

## A) Artifacts verified on disk

### App bundle
- [DONE] Release AAB
  - Path: `build/app/outputs/bundle/release/app-release.aab`
  - Latest verified size: ~47.7MB

### Store listing text
- [DONE] Short description
  - Path: `store_listing/short_description.txt`
- [DONE] Full description
  - Path: `store_listing/full_description.txt`

### Graphics
- [DONE] Feature graphic (exact 1024x500)
  - Path: `store_listing/feature_graphic.png`
- [DONE] Phone screenshots (seven captioned images, 1080×1988)
  - `docs/store_listing/screenshots/phone/01-mandelbrot.png`
  - `docs/store_listing/screenshots/phone/02-julia.png`
  - `docs/store_listing/screenshots/phone/03-mandelbulb.png`
  - `docs/store_listing/screenshots/phone/04-catalog.png`
  - `docs/store_listing/screenshots/phone/05-palette.png`
  - `docs/store_listing/screenshots/phone/06-export.png`
  - `docs/store_listing/screenshots/phone/07-looper.png`
- [DONE] Tablet screenshots (four captioned images, 1600×2734)
  - `docs/store_listing/screenshots/tablet/*.png`

### Policy and questionnaire docs
- [DONE] Content rating answers
  - Path: `store_listing/content_rating_readiness.md`
- [DONE] Privacy policy text draft
  - Path: `web/privacy-policy.html`
- [DONE] Permissions audit
  - Path: `store_listing/manifest_permissions_audit.md`

## B) Privacy policy URL requirement

Google Play requires a **public HTTPS URL** for the privacy policy.

- Public app/site: `https://fractal.trebuchetdynamics.com`
- Source of truth: `web/privacy-policy.html` (deployed with the site)
- Published policy: `web/privacy-policy.html` -> `/privacy-policy` (live)

Confirm the deployed privacy policy URL actually serves the policy before
pasting it into Play Console — not merely that it loads. The site returns the
app shell with HTTP 200 for unknown paths, so a status-code check passes even
when the policy is not published:

```bash
# -L is required: Cloudflare Pages 308-redirects the .html form to the
# extensionless path, so omitting it reports a false negative.
curl -sL "$URL" | grep -qi "privacy policy" && echo OK || echo "NOT the policy"
```

See `UPLOAD_CHECKLIST.md` for current hosting status.

## C) App signing readiness

- [REQUIRED] Keep the upload keystore and passwords private; do not commit them.
- [REQUIRED] Create local-only `android/key.properties` from `android/key.properties.example`.
- [REQUIRED] Store the private upload keystore outside the repository when possible.
- [DONE] Release build is configured to use signing config from local `android/key.properties`.
- [DONE] `scripts/build-play-console.sh` verifies the upload certificate SHA1 before producing a Play artifact.

### Owner-required Play Console steps
- [OWNER-ACTION-NEEDED] Confirm Play App Signing / upload-key fingerprint before each release.
- [OWNER-ACTION-NEEDED] Keep offline backups of the upload keystore and credentials.

## D) Historical Play Console submission steps (superseded)

1. [JUAN-ACTION-NEEDED] Create app entry in Play Console.
2. [JUAN-ACTION-NEEDED] Upload AAB from:
   - `build/app/outputs/bundle/release/app-release.aab`
3. [JUAN-ACTION-NEEDED] Fill Store Listing:
   - Short description from `store_listing/short_description.txt`
   - Full description from `store_listing/full_description.txt`
4. [JUAN-ACTION-NEEDED] Upload graphics:
   - Feature graphic `store_listing/feature_graphic.png`
   - Screenshots from `docs/store_listing/screenshots/phone/*.png`
5. [JUAN-ACTION-NEEDED] Complete Content Rating using `store_listing/content_rating_readiness.md`.
6. [JUAN-ACTION-NEEDED] Enter Privacy Policy URL (published from `web/privacy-policy.html`).
7. [JUAN-ACTION-NEEDED] Complete Data Safety and other policy declarations.
8. [JUAN-ACTION-NEEDED] Submit to Internal Testing (recommended first), then production rollout.

## E) Validation snapshot at time of checklist

- `flutter analyze`: clean
- `flutter test`: 322 passed, 3 skipped, 0 failed
- Integration (`scripts/headless-emulator-test.sh`): flaky due emulator/ADB offline in this run; prior runs were green (5/5)
- `flutter build appbundle --release`: success
