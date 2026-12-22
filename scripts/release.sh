#!/usr/bin/env bash

die() { echo "[release] ERROR: $*" >&2; exit 1; }

# Resolve the exact Android release identity from immutable published tags, not
# LAST_BUILD_NUMBER.txt (which records the last local script run and advances
# during artifact preparation). Normally this selects the next numeric
# vMAJOR.MINOR.PATCH tag. An explicitly confirmed higher build number may skip a
# consumed but untagged Play version. A retry may reuse the latest tag at HEAD.
resolve_upcoming_android_version() {
  local pubspec_version major minor latest_tag latest_build requested_build
  pubspec_version="$(awk '/^version:[[:space:]]*/ { print $2; exit }' pubspec.yaml)"
  pubspec_version="${pubspec_version%%+*}"
  [[ "$pubspec_version" =~ ^([0-9]+)\.([0-9]+)\.[0-9]+$ ]] ||
    die "Unsupported pubspec version policy: $pubspec_version"
  major="${BASH_REMATCH[1]}"
  minor="${BASH_REMATCH[2]}"
  latest_tag="$(git tag --list "v${major}.${minor}.*" --sort=-version:refname | head -n 1)"
  if [[ -n "$latest_tag" ]]; then
    [[ "$latest_tag" =~ ^v${major}\.${minor}\.([0-9]+)$ ]] ||
      die "Latest release tag does not match numeric version policy: $latest_tag"
    latest_build="$(python3 scripts/release_version.py "${latest_tag#v}")" || die "Invalid tag: $latest_tag"
  else
    # No tag yet. Start at the series base (or 1 for legacy releases).
    first_build="$(python3 scripts/release_version.py --first "$major.$minor")" || die "Invalid series"
    latest_build=$((first_build - 1))
  fi

  requested_build="${PUBLISH_BUILD_NUMBER:-$((latest_build + 1))}"
  [[ "$requested_build" =~ ^[0-9]+$ ]] ||
    die "Confirmed build number must be numeric"
  if ((10#$requested_build <= latest_build)); then
    ((10#$requested_build == latest_build)) && [[ -n "$latest_tag" ]] &&
      [[ "$(git tag --list --points-at HEAD "$latest_tag")" == "$latest_tag" ]] ||
      die "Confirmed build number $requested_build must be newer than ${latest_tag:-build $latest_build}"
  fi

  RESOLVED_ANDROID_BUILD_NUMBER="$((10#$requested_build))"
  RESOLVED_ANDROID_VERSION="$(python3 scripts/release_version.py "$major.$minor" "$RESOLVED_ANDROID_BUILD_NUMBER")" || die "Invalid Android release identity"
}

# Sourcing exposes the resolver without parsing arguments or running a stage.
[[ "${BASH_SOURCE[0]}" == "$0" ]] || return 0
set -euo pipefail

# Build worker for scripts/release_platform_lanes.py. The lanes handle publication.
usage() {
  cat <<'EOF'
Usage: bash scripts/release.sh <stage> --prepare=<version> --build-number=NUMBER
       bash scripts/release.sh --help

Build one release lane without publishing:
  android-build  Build and verify the signed AAB and ABI-specific APKs.
  fdroid         Build reproducible unsigned APKs and package fdroiddata metadata.
  linux          Package the Linux release bundle.
  web-build      Package the web release and its identity manifest.
EOF
}

usage_error() {
  usage >&2
  exit 2
}

if [[ $# -eq 1 && "$1" == --help ]]; then
  usage
  exit 0
fi

[[ $# -eq 3 ]] || usage_error
stage=""
PREPARE_VERSION=""
PUBLISH_BUILD_NUMBER=""
for arg in "$@"; do
  case "$arg" in
    android-build|fdroid|linux|web-build) stage="${arg//-/_}" ;;
    --prepare=*) PREPARE_VERSION="${arg#--prepare=}" ;;
    --build-number=*) PUBLISH_BUILD_NUMBER="${arg#--build-number=}" ;;
    *) usage_error ;;
  esac
done
[[ -n "$stage" && -n "$PREPARE_VERSION" && "$PUBLISH_BUILD_NUMBER" =~ ^[0-9]+$ ]] || usage_error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

# shellcheck source=scripts/ci/bundletool.sh
. "$SCRIPT_DIR/ci/bundletool.sh"

FLUTTER_BIN="${FLUTTER_BIN:-flutter}"
ARTIFACT_DIR="${RELEASE_ARTIFACT_DIR:-release-artifacts}"

log() { echo "[release] $*"; }
need() { command -v "$1" >/dev/null 2>&1 || die "$1 not found"; }

android_build_tool() {
  local tool="$1" root candidate
  local candidates=()
  for root in "${ANDROID_SDK_ROOT:-}" "${ANDROID_HOME:-}" /usr/lib/android-sdk; do
    [[ -n "$root" && -d "$root/build-tools" ]] || continue
    shopt -s nullglob
    for candidate in "$root"/build-tools/*/"$tool"; do
      [[ -x "$candidate" ]] && candidates+=("$candidate")
    done
    shopt -u nullglob
  done
  if [[ ${#candidates[@]} -gt 0 ]]; then
    printf '%s\n' "${candidates[@]}" | sort -V | tail -n1
    return
  fi
  command -v "$tool" || die "Android build tool not found: $tool"
}

normalize_sha1() {
  tr -d ':[:space:]' | tr '[:lower:]' '[:upper:]'
}

expected_upload_sha1() {
  local fingerprint_file="$PROJECT_ROOT/android/play-upload-cert-sha1.txt"
  [[ -f "$fingerprint_file" ]] ||
    die "Expected upload certificate fingerprint is missing: $fingerprint_file"
  normalize_sha1 < "$fingerprint_file"
}

verify_android_apk() {
  local apk="$1" expected_abi="$2" expected_version="$3" expected_build="$4"
  local aapt apksigner badging zip_entries native_entries native_abis certs actual_sha1 expected_sha1
  aapt="$(android_build_tool aapt)"
  apksigner="$(android_build_tool apksigner)"
  certs="$("$apksigner" verify --print-certs "$apk")" ||
    die "APK signature verification failed: $apk"
  actual_sha1="$(
    awk -F': ' '/Signer #1 certificate SHA-1 digest:/ { print $2; exit }' <<< "$certs" |
      normalize_sha1
  )"
  expected_sha1="$(expected_upload_sha1)"
  [[ -n "$actual_sha1" && "$actual_sha1" == "$expected_sha1" ]] ||
    die "APK signing certificate does not match the pinned upload certificate: $apk"
  badging="$("$aapt" dump badging "$apk")" || die "APK metadata inspection failed: $apk"
  grep -Fq "package: name='com.trebuchetdynamics.fractal.forge'" <<< "$badging" ||
    die "APK package name does not match com.trebuchetdynamics.fractal.forge: $apk"
  grep -Fq "versionCode='$expected_build'" <<< "$badging" ||
    die "APK versionCode does not match $expected_build: $apk"
  grep -Fq "versionName='$expected_version'" <<< "$badging" ||
    die "APK versionName does not match $expected_version: $apk"
  zip_entries="$(unzip -Z1 "$apk")" || die "APK ZIP inventory failed: $apk"
  native_entries="$(awk '/^lib\/[^/]+\/[^/]+[.]so$/ { print }' <<< "$zip_entries")"
  grep -Fxq "lib/$expected_abi/libapp.so" <<< "$native_entries" ||
    die "APK is missing lib/$expected_abi/libapp.so: $apk"
  native_abis="$(cut -d/ -f2 <<< "$native_entries" | sort -u)"
  [[ "$native_abis" == "$expected_abi" ]] ||
    die "APK contains native libraries for unexpected ABI(s): $apk ($native_abis)"
}

verify_android_aab() {
  local aab="$1" expected_version="$2" expected_build="$3"
  local bundletool actual_version actual_build actual_package cert_info actual_sha1 expected_sha1
  bundletool="$(ensure_bundletool)"
  java -jar "$bundletool" validate --bundle="$aab" ||
    die "AAB structure validation failed: $aab"
  jarsigner -verify "$aab" >/dev/null || die "AAB signature verification failed: $aab"
  cert_info="$(keytool -printcert -jarfile "$aab")" ||
    die "Could not inspect AAB signing certificate: $aab"
  actual_sha1="$(awk -F': ' '/^[[:space:]]*SHA1:/ { print $2; exit }' <<< "$cert_info" | normalize_sha1)"
  expected_sha1="$(expected_upload_sha1)"
  [[ -n "$actual_sha1" && "$actual_sha1" == "$expected_sha1" ]] ||
    die "AAB signing certificate does not match the pinned upload certificate: $aab"
  actual_version="$(java -jar "$bundletool" dump manifest --bundle="$aab" \
    --xpath='/manifest/@android:versionName')"
  actual_build="$(java -jar "$bundletool" dump manifest --bundle="$aab" \
    --xpath='/manifest/@android:versionCode')"
  actual_package="$(java -jar "$bundletool" dump manifest --bundle="$aab" \
    --xpath='/manifest/@package')"
  [[ "$actual_version" == "$expected_version" ]] ||
    die "AAB versionName does not match $expected_version: $aab"
  [[ "$actual_build" == "$expected_build" ]] ||
    die "AAB versionCode does not match $expected_build: $aab"
  [[ "$actual_package" == "com.trebuchetdynamics.fractal.forge" ]] ||
    die "AAB package name does not match com.trebuchetdynamics.fractal.forge: $aab"
}

write_artifact_provenance() {
  local artifact="$1" version="$2" build_number="$3" commit="$4"
  local sidecar="${artifact}.provenance"
  {
    printf 'version=%s\n' "$version"
    printf 'build_number=%s\n' "$build_number"
    printf 'commit=%s\n' "$commit"
    printf 'sha256=%s\n' "$(sha256sum "$artifact" | awk '{ print $1 }')"
  } >"$sidecar"
}

if [[ "$stage" == android_build ]]; then
  resolve_upcoming_android_version
  [[ "$PREPARE_VERSION" == "$RESOLVED_ANDROID_VERSION" ]] ||
    die "Prepare confirmation '$PREPARE_VERSION' does not match release version '$RESOLVED_ANDROID_VERSION'"
  [[ "$PUBLISH_BUILD_NUMBER" == "$RESOLVED_ANDROID_BUILD_NUMBER" ]] ||
    die "Confirmed build number does not match resolved Android build number"
fi

mkdir -p "$ARTIFACT_DIR"
ARTIFACT_DIR="$(cd "$ARTIFACT_DIR" && pwd -P)"

# Flutter embeds the absolute source path in libapp.so. Share the fixed path
# and lock with build-fdroid-references.sh, for the lifetime of this worker.
if [[ "$stage" == android_build || "$stage" == linux ]]; then
  repro_root="${RELEASE_TEST_REPRO_PARENT:-/tmp}/fractal-forge-reproducible"
  exec 8>>"$repro_root.lock"
  flock -n 8 || die "another build is using $repro_root"
  rm -rf -- "$repro_root"
  trap 'rm -rf -- "$repro_root"' EXIT
  git clone --no-local "$PROJECT_ROOT" "$repro_root"
  git -C "$repro_root" checkout --detach "$(git rev-parse HEAD)"
fi

stage_android_build() {
  log "=== android-build: build and verify without publication ==="
  need curl
  need java
  need jarsigner
  need keytool
  need sha256sum
  need sort
  need unzip

  cp android/key.properties "$repro_root/android/key.properties"
  "$repro_root/scripts/build-play-console.sh" \
    --output-dir "$PROJECT_ROOT/play-console-upload" \
    --build-name="$RESOLVED_ANDROID_VERSION" \
    --build-number="$RESOLVED_ANDROID_BUILD_NUMBER"
  local built_name built_number
  built_name="$(awk -F= '$1=="versionName" {print $2}' play-console-upload/LATEST_BUILD_INFO.txt)"
  built_number="$(awk -F= '$1=="buildNumber" {print $2}' play-console-upload/LATEST_BUILD_INFO.txt)"
  [[ "$built_name" == "$RESOLVED_ANDROID_VERSION" &&
     "$built_number" == "$RESOLVED_ANDROID_BUILD_NUMBER" ]] ||
    die "Built Android identity '${built_name}+${built_number}' does not match confirmed '${RESOLVED_ANDROID_VERSION}+${RESOLVED_ANDROID_BUILD_NUMBER}'"

  local latest_aab staged_aab
  latest_aab="$(tr -d '\r\n' < play-console-upload/LATEST_AAB.txt)"
  [[ -f "$latest_aab" ]] || die "Built AAB not found: $latest_aab"
  rm -f "$ARTIFACT_DIR"/fractal-forge-android-v*.aab
  staged_aab="$ARTIFACT_DIR/fractal-forge-android-v${RESOLVED_ANDROID_VERSION}.aab"
  cp "$latest_aab" "$staged_aab"
  verify_android_aab "$staged_aab" "$RESOLVED_ANDROID_VERSION" \
    "$RESOLVED_ANDROID_BUILD_NUMBER"
  write_artifact_provenance "$staged_aab" "$RESOLVED_ANDROID_VERSION" \
    "$RESOLVED_ANDROID_BUILD_NUMBER" "$(git rev-parse HEAD)"
  build_and_verify_android_apks "$staged_aab"
  log "android-build stage complete: $RESOLVED_ANDROID_VERSION"
}

build_and_verify_android_apks() {
  local target_spec abi abi_code artifact preflight_evidence
  local android_evidence_args=(--artifact "$1")
  rm -f "$ARTIFACT_DIR"/fractal-forge-android-*-v*.apk
  (
    cd "$repro_root"
    export PUB_CACHE="$PWD/.pub-cache"
    "$FLUTTER_BIN" pub get --enforce-lockfile
    "$FLUTTER_BIN" build apk --release --split-per-abi \
        --build-name="$RESOLVED_ANDROID_VERSION" \
        --build-number="$RESOLVED_ANDROID_BUILD_NUMBER"
  )
  for target_spec in \
    armeabi-v7a:1 \
    arm64-v8a:2 \
    x86_64:3; do
    abi="${target_spec%%:*}"
    abi_code="${target_spec##*:}"
    artifact="$ARTIFACT_DIR/fractal-forge-android-${abi}-v${RESOLVED_ANDROID_VERSION}.apk"
    cp "$repro_root/build/app/outputs/flutter-apk/app-${abi}-release.apk" "$artifact"
    verify_android_apk "$artifact" "$abi" "$RESOLVED_ANDROID_VERSION" \
      "$((RESOLVED_ANDROID_BUILD_NUMBER * 10 + abi_code))"
    write_artifact_provenance "$artifact" "$RESOLVED_ANDROID_VERSION" \
      "$RESOLVED_ANDROID_BUILD_NUMBER" "$(git rev-parse HEAD)"
    android_evidence_args+=(--artifact "$artifact")
  done

  preflight_evidence="$ARTIFACT_DIR/.android-preflight-evidence"
  rm -rf "$preflight_evidence"
  "$SCRIPT_DIR/generate_release_evidence.py" \
    --project-root "$PROJECT_ROOT" \
    --output-dir "$preflight_evidence" \
    --version "$RESOLVED_ANDROID_VERSION" \
    --build-number "$RESOLVED_ANDROID_BUILD_NUMBER" \
    "${android_evidence_args[@]}"
  "$SCRIPT_DIR/generate_release_evidence.py" \
    --verify "$preflight_evidence/release-manifest.json"
  rm -rf "$preflight_evidence"
}

# Keep the worker's EXIT cleanup in the original directory even on failure.
# Match the F-Droid recipe archive: retries must not change the digest of
# an already published bundle merely because the files were rebuilt later.
archive_bundle() {
  local archive="$1" commit="$2" directory="$3" entry="$4" epoch
  epoch="$(git show -s --format=%ct "$commit")"
  TZ=UTC tar --sort=name --mtime="@$epoch" --owner=0 --group=0 --numeric-owner \
    -C "$directory" -cf - "$entry" | gzip -n > "$archive"
}

stage_linux() (
  log "=== linux: build + package release bundle ==="
  need tar
  need git
  local version build_number commit
  version="${PREPARE_VERSION%%+*}"
  build_number="$PUBLISH_BUILD_NUMBER"
  commit="$(git rev-parse HEAD)"
  cd "$repro_root"
  "$FLUTTER_BIN" build linux --release \
    --build-name="$version" \
    --build-number="$build_number" \
    --dart-define="RELEASE_VERSION=$version" \
    --dart-define="RELEASE_BUILD_NUMBER=$build_number" \
    --dart-define="RELEASE_COMMIT=$commit"

  local bundle_dir
  bundle_dir="$(find build/linux -maxdepth 3 -type d -path '*/release/bundle' | head -n1)"
  [[ -n "$bundle_dir" ]] || die "Linux release bundle not found under build/linux"

  local archive
  archive="$ARTIFACT_DIR/fractal-forge-linux-x64-v${version//+/-}.tar.gz"

  # Remove stale archives from earlier releases.
  rm -f "$ARTIFACT_DIR"/fractal-forge-linux-x64-v*.tar.gz*

  archive_bundle "$archive" "$commit" "$(dirname "$bundle_dir")" "$(basename "$bundle_dir")"
  sha256sum "$archive" | tee "$archive.sha256"
  write_artifact_provenance "$archive" "$version" "$build_number" "$commit"
  log "linux stage complete: $archive"
)

stage_web_build() {
  need tar
  local version build_number commit archive web_output
  version="${PREPARE_VERSION%%+*}"
  build_number="$PUBLISH_BUILD_NUMBER"
  commit="$(git rev-parse HEAD)"
  web_output="$ARTIFACT_DIR/web"
  rm -rf "$web_output"
  WEB_OUTPUT_DIR="$web_output" FLUTTER_BIN="$FLUTTER_BIN" \
    "$SCRIPT_DIR/build-web-preview.sh" / --build-name="$version" \
    --build-number="$build_number" --dart-define="RELEASE_VERSION=$version" \
    --dart-define="RELEASE_BUILD_NUMBER=$build_number" --dart-define="RELEASE_COMMIT=$commit"
  [[ -d "$web_output" ]] || die "Web build output is missing"
  python3 - "$web_output" "$version" "$build_number" "$commit" <<'PY'
import hashlib, json, pathlib, sys
root = pathlib.Path(sys.argv[1])
files = {}
for path in sorted(root.rglob("*")):
    if path.is_symlink():
        raise SystemExit(f"Web bundle contains a symlink: {path}")
    if path.is_file():
        files[path.relative_to(root).as_posix()] = hashlib.sha256(path.read_bytes()).hexdigest()
identity = {"version": sys.argv[2], "build_number": sys.argv[3], "commit": sys.argv[4], "files": files}
(root / "release-identity.json").write_text(json.dumps(identity, sort_keys=True, separators=(",", ":")) + "\n")
PY
  archive="$ARTIFACT_DIR/fractal-forge-web-v${version}.tar.gz"
  rm -f "$ARTIFACT_DIR"/fractal-forge-web-v*.tar.gz*
  archive_bundle "$archive" "$commit" "$ARTIFACT_DIR" web
  write_artifact_provenance "$archive" "$version" "$build_number" "$commit"
}

stage_fdroid() {
  log "=== fdroid: official catalog source-build readiness ==="
  need git
  need sha256sum
  local version build_number commit
  version="${PREPARE_VERSION%%+*}"
  build_number="$PUBLISH_BUILD_NUMBER"
  commit="$(git rev-parse HEAD)"
  "$SCRIPT_DIR/build-fdroid.sh" \
    --flutter-bin="$FLUTTER_BIN" \
    --version="$version" \
    --build-number="$build_number" \
    --commit="$commit" \
    --output-dir="$ARTIFACT_DIR/fdroid" \
    --reproducible
  log "fdroid stage complete: $ARTIFACT_DIR/fdroid"
}

"stage_$stage"
log "Done: $stage"
