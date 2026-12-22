#!/usr/bin/env bats

setup() {
  REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  OUTPUT_DIR="$BATS_TEST_TMPDIR/fdroid-output"
  COMMIT="$(git -C "$REPO_ROOT" rev-parse HEAD)"
  RELEASE_VERSION="$(sed -n 's/^versionName=//p' "$REPO_ROOT/fdroid/version.properties")"
  RELEASE_BUILD_NUMBER="$(sed -n 's/^versionCode=//p' "$REPO_ROOT/fdroid/version.properties")"
  BUILT_APK="$REPO_ROOT/build/app/outputs/flutter-apk/app-release.apk"
  if [[ -f "$BUILT_APK" ]]; then
    cp "$BUILT_APK" "$BATS_TEST_TMPDIR/original-app-release.apk"
  fi
  for abi in armeabi-v7a arm64-v8a x86_64; do
    split_apk="$REPO_ROOT/build/app/outputs/flutter-apk/app-$abi-release.apk"
    if [[ -f "$split_apk" ]]; then
      cp "$split_apk" "$BATS_TEST_TMPDIR/original-app-$abi-release.apk"
    fi
  done
}

teardown() {
  if [[ -f "$BATS_TEST_TMPDIR/original-app-release.apk" ]]; then
    mkdir -p "$(dirname "$BUILT_APK")"
    cp "$BATS_TEST_TMPDIR/original-app-release.apk" "$BUILT_APK"
  else
    rm -f "$BUILT_APK"
  fi
  for abi in armeabi-v7a arm64-v8a x86_64; do
    split_apk="$REPO_ROOT/build/app/outputs/flutter-apk/app-$abi-release.apk"
    original="$BATS_TEST_TMPDIR/original-app-$abi-release.apk"
    if [[ -f "$original" ]]; then
      mkdir -p "$(dirname "$split_apk")"
      cp "$original" "$split_apk"
    else
      rm -f "$split_apk"
    fi
  done
}

@test "metadata-only mode produces an official fdroiddata recipe bound to the release commit" {
  run "$REPO_ROOT/scripts/build-fdroid.sh" \
    --metadata-only \
    --version="$RELEASE_VERSION" \
    --build-number="$RELEASE_BUILD_NUMBER" \
    --commit="$COMMIT" \
    --output-dir="$OUTPUT_DIR"

  [ "$status" -eq 0 ]
  metadata="$OUTPUT_DIR/fdroiddata/metadata/com.trebuchetdynamics.fractal.forge.yml"
  [ -f "$metadata" ]
  grep -Fq 'RepoType: git' "$metadata"
  grep -Fxq 'Repo: https://github.com/TrebuchetDynamics/fractal-forge.git' "$metadata"
  grep -Fxq 'SourceCode: https://github.com/TrebuchetDynamics/fractal-forge' "$metadata"
  grep -Fxq 'IssueTracker: https://github.com/TrebuchetDynamics/fractal-forge/issues' "$metadata"
  grep -Fxq 'Changelog: https://github.com/TrebuchetDynamics/fractal-forge/blob/HEAD/CHANGELOG.md' "$metadata"
  # fdroiddata CI's rewritemeta (ruamel.yaml 0.18.10) keeps a trailing space
  # before a wrapped long value; without it the rewritemeta job fails.
  [ "$(grep -Fxc '    binary: ' "$metadata")" -eq 3 ]
  ! grep -Exq '(Changelog|    binary):' "$metadata"
  ! grep -Fq 'gitlab.com/TrebuchetDynamics/flutter-fractal-forge' "$metadata"
  [ "$(grep -Fc "versionName: $RELEASE_VERSION" "$metadata")" -eq 3 ]
  grep -Fq "versionCode: ${RELEASE_BUILD_NUMBER}1" "$metadata"
  grep -Fq "versionCode: ${RELEASE_BUILD_NUMBER}2" "$metadata"
  grep -Fq "versionCode: ${RELEASE_BUILD_NUMBER}3" "$metadata"
  grep -Fq "commit: $COMMIT" "$metadata"
  grep -Fq 'flutter@stable' "$metadata"
  grep -Fq 'flutterVersion=$(cat fdroid/flutter.version)' "$metadata"
  grep -Fq 'git -C $$flutter$$ checkout -f $flutterVersion' "$metadata"
  grep -Fq 'ndk: r28c' "$metadata"
  timeout 15 python3 - "$metadata" "$REPO_ROOT/rust/rust-toolchain.toml" <<'PY'
import sys
import tomllib
from pathlib import Path

from ruamel.yaml import YAML

source = Path(sys.argv[1]).read_text()
recipe = YAML(typ='safe').load(source)
version = tomllib.loads(Path(sys.argv[2]).read_text())["toolchain"]["channel"]
assert len(recipe['Builds']) == 3
targets = {'armeabi-v7a': 'armv7-linux-androideabi', 'arm64-v8a': 'aarch64-linux-android',
           'x86_64': 'x86_64-linux-android'}
for build in recipe['Builds']:
    abi = Path(build['output']).name.removeprefix('app-').removesuffix('-release.apk')
    target = targets.pop(abi)
    for phase in ('sudo', 'prebuild', 'build'):
        assert not any(step.lstrip().startswith('(') for step in build[phase]), (abi, phase)
    assert build['sudo'] == ['apt-get update', 'apt-get install -y rustup gcc libc6-dev']
    # fdroiddata !62155 b40cbc4d: rewritemeta preserves this physical wrap.
    first = f'rustup toolchain install {version} --profile minimal --component rustfmt --component'
    second = f'clippy --component rust-src --target {target}'
    assert f'      - {first}\n        {second}\n' in source
    installs = [step for step in build['prebuild'] if 'rustup toolchain install ' in step]
    assert installs == [f'{first} {second}']
    fetch = 'cargo fetch --locked'
    for phase in ('prebuild', 'build'):
        commands = build[phase]
        index = commands.index(fetch)
        assert commands[index-1:index+2] == ['pushd rust', fetch, 'popd']
    steps = build['build']
    apk = next(step for step in steps if 'flutter build apk' in step)
    assert steps.index('rm -rf "$CARGO_HOME/registry/src"') < steps.index(fetch) < steps.index(apk)
    remap = 'export RUSTFLAGS="--remap-path-prefix=$(rustc --print sysroot)/lib/rustlib/src/rust=$rustSrc"'
    assert steps.index(fetch) < steps.index(remap) < steps.index(apk)
    assert any(step.startswith('rustSrc=/rustc/') for step in steps)
    assert '/home/' not in str(build)
    cache = 'export CARGO_HOME="$(pwd)/.cargo-cache"'
    assert cache in build['prebuild'] and cache in build['build']
    assert '.cargo-cache' in build['scandelete']
PY
  grep -Fq 'AllowedAPKSigningKeys: 8d5f69b91dd44476ceaad141f1fa9f6abeccdfa20cd3f7bcdfe709df623878fd' "$metadata"
  grep -Fq 'fractal-forge-android-armeabi-v7a-v%v.apk' "$metadata"
  grep -Fq 'fractal-forge-android-arm64-v8a-v%v.apk' "$metadata"
  grep -Fq 'fractal-forge-android-x86_64-v%v.apk' "$metadata"
  grep -Fq "CurrentVersionCode: ${RELEASE_BUILD_NUMBER}3" "$metadata"
  grep -Fq -- "- '%c * 10 + 3'" "$metadata"
  grep -Fq 'UpdateCheckMode: Tags' "$metadata"
  grep -Fq -- '--build-name=$$VERSION$$' "$metadata"
  grep -Fq -- '--build-number=$(( $$VERCODE$$ / 10 ))' "$metadata"
  ! grep -Fq 'SOURCE_DATE_EPOCH' "$metadata"
  ! grep -Fq 'timeout: 3600' "$metadata"
  ! grep -Fq 'version_name=' "$metadata"
  ! grep -Fq 'version_code=' "$metadata"
  grep -Fq 'export PUB_CACHE="$(pwd)/.pub-cache"' "$metadata"
  tar_option_line="$(grep -F 'export TAR_OPTIONS=' "$metadata" | head -n1)"
  [ -n "$tar_option_line" ]
  run env -u TAR_OPTIONS bash -c "${tar_option_line#*- }; printf '%s' \"\$TAR_OPTIONS\""
  [ "$status" -eq 0 ]
  [ "$output" = '--no-same-owner' ]
  source_fixture="$BATS_TEST_TMPDIR/source-fixture"
  mkdir -p "$source_fixture/docs/qa/export-journey/evidence" "$source_fixture/lib"
  printf 'retained upstream diagnostic archive' > "$source_fixture/docs/qa/export-journey/evidence/driver.log.gz"
  printf 'runtime source' > "$source_fixture/lib/main.dart"
  printf 'Apache-2.0' > "$source_fixture/LICENSE"
  rm_paths="$(awk '/^    rm:$/ { active=1; next } active && /^      - / { sub(/^      - /, ""); print; next } active { exit }' "$metadata")"
  while IFS= read -r relative; do
    case "$relative" in /*|*..*) return 1 ;; esac
    rm -rf -- "$source_fixture/$relative"
  done <<< "$rm_paths"
  [ ! -e "$source_fixture/docs/qa/export-journey/evidence/driver.log.gz" ]
  [ -f "$source_fixture/lib/main.dart" ]
  [ -f "$source_fixture/LICENSE" ]
  ! grep -Fq 'PUB_CACHE=\"' "$metadata"
  ! grep -Fq -- "--build-name=$RELEASE_VERSION" "$metadata"
  ! grep -Fq -- '- node_modules' "$metadata"
  ! grep -Fq -- '- opensource' "$metadata"
  archive="$OUTPUT_DIR/fractal-forge-fdroiddata-v$RELEASE_VERSION.tar.gz"
  [ -f "$archive" ]
  ! grep -Fq "$OUTPUT_DIR/" "$archive.sha256"
}

@test "release changelog has identical copies for each F-Droid ABI version code" {
  for locale in en-US es-ES; do
    changelogs="$REPO_ROOT/fastlane/metadata/android/$locale/changelogs"
    for abi_code in 1 2 3; do
      cmp "$changelogs/$RELEASE_BUILD_NUMBER.txt" "$changelogs/$RELEASE_BUILD_NUMBER$abi_code.txt"
    done
  done
}

@test "metadata-only mode rejects a stale Spanish ABI changelog" {
  fixture="$BATS_TEST_TMPDIR/release"
  mkdir -p "$fixture/scripts" "$fixture/rust"
  cp "$REPO_ROOT/scripts/build-fdroid.sh" "$fixture/scripts/"
  cp "$REPO_ROOT/rust/rust-toolchain.toml" "$fixture/rust/"
  cp -R "$REPO_ROOT/fdroid" "$REPO_ROOT/fastlane" "$fixture/"
  echo "Otra versión" > "$fixture/fastlane/metadata/android/es-ES/changelogs/${RELEASE_BUILD_NUMBER}2.txt"
  run env GIT_DIR="$(git -C "$REPO_ROOT" rev-parse --absolute-git-dir)" \
    "$fixture/scripts/build-fdroid.sh" --metadata-only --version="$RELEASE_VERSION" \
    --build-number="$RELEASE_BUILD_NUMBER" --commit="$COMMIT" --output-dir="$OUTPUT_DIR"
  [ "$status" -ne 0 ]
  [[ "$output" == *"es-ES/changelogs/${RELEASE_BUILD_NUMBER}2.txt"* ]]
}

@test "pipeline rejects a release identity absent from the tracked F-Droid marker" {
  run "$REPO_ROOT/scripts/build-fdroid.sh" \
    --metadata-only \
    --version=1.1.99 \
    --build-number=96 \
    --commit="$COMMIT" \
    --output-dir="$OUTPUT_DIR"

  [ "$status" -ne 0 ]
  [[ "$output" == *"fdroid/version.properties does not match 1.1.99+96"* ]]
}

@test "F-Droid APK verifier rejects an upstream-signed package" {
  tools="$BATS_TEST_TMPDIR/tools"
  mkdir -p "$tools"
  cat >"$tools/aapt" <<'SH'
#!/usr/bin/env bash
echo "package: name='com.trebuchetdynamics.fractal.forge' versionCode='93' versionName='1.1.93'"
SH
  cat >"$tools/apksigner" <<'SH'
#!/usr/bin/env bash
exit 0
SH
  cat >"$tools/unzip" <<'SH'
#!/usr/bin/env bash
printf '%s\n' lib/armeabi-v7a/libapp.so
SH
  chmod +x "$tools/aapt" "$tools/apksigner" "$tools/unzip"
  touch "$BATS_TEST_TMPDIR/app-release.apk"

  run env PATH="$tools:$PATH" "$REPO_ROOT/scripts/verify-fdroid-apk.sh" \
    "$BATS_TEST_TMPDIR/app-release.apk" 1.1.93 93 armeabi-v7a

  [ "$status" -ne 0 ]
  [[ "$output" == *"F-Droid APK must be unsigned"* ]]
}

@test "pipeline rejects a wrong Flutter version even when a later line mentions the pin" {
  flutter="$BATS_TEST_TMPDIR/flutter"
  export FDROID_FLUTTER_VERSION="$(cat "$REPO_ROOT/fdroid/flutter.version")"
  cat >"$flutter" <<'SH'
#!/usr/bin/env bash
[[ "$*" == "--version" ]] || exit 64
printf 'Flutter 0.0.0 • channel stable\nPinned SDK: Flutter %s\n' "$FDROID_FLUTTER_VERSION"
SH
  chmod +x "$flutter"

  run "$REPO_ROOT/scripts/build-fdroid.sh" \
    --flutter-bin="$flutter" \
    --version="$RELEASE_VERSION" \
    --build-number="$RELEASE_BUILD_NUMBER" \
    --commit="$COMMIT" \
    --output-dir="$OUTPUT_DIR"

  [ "$status" -eq 1 ]
  [[ "$output" == *"[fdroid] ERROR: official recipe requires Flutter $FDROID_FLUTTER_VERSION"* ]]
}

@test "full pipeline accepts verbose pinned Flutter and stages unsigned artifacts with provenance" {
  tools="$BATS_TEST_TMPDIR/build-tools"
  mkdir -p "$tools"
  # The build script enforces fdroid/flutter.version, so the fake tool must
  # report that same version. Pass it through the environment: `run env` drops
  # unexported bats locals.
  export FDROID_FLUTTER_VERSION="$(cat "$REPO_ROOT/fdroid/flutter.version")"
  cat >"$tools/flutter" <<'SH'
#!/usr/bin/env bash
if [[ "${1:-}" == "--version" ]]; then
  echo "Flutter $FDROID_FLUTTER_VERSION • channel stable"
  # Write 2,000 lines total and more than a pipe buffer can hold.
  printf 'Additional Flutter SDK version output: details about the framework, engine and tools (line %04d)\n' {2..2000}
  exit 0
fi
if [[ "${1:-}" == "pub" && "${2:-}" == "get" ]]; then
  exit 0
fi
if [[ "${1:-}" == "build" && "${2:-}" == "apk" ]]; then
  [[ "$FDROID_BUILD" == 1 && " $* " == *" --split-per-abi "* ]] || exit 65
  mkdir -p build/app/outputs/flutter-apk
  for abi in armeabi-v7a arm64-v8a x86_64; do
    printf 'deterministic unsigned %s apk fixture\n' "$abi" > "build/app/outputs/flutter-apk/app-$abi-release.apk"
  done
  exit 0
fi
exit 64
SH
  cat >"$tools/aapt" <<SH
#!/usr/bin/env bash
case "\$*" in
  *armeabi-v7a*) code="${RELEASE_BUILD_NUMBER}1" ;;
  *arm64-v8a*) code="${RELEASE_BUILD_NUMBER}2" ;;
  *x86_64*) code="${RELEASE_BUILD_NUMBER}3" ;;
  *) exit 64 ;;
esac
echo "package: name='com.trebuchetdynamics.fractal.forge' versionCode='\$code' versionName='$RELEASE_VERSION'"
SH
  cat >"$tools/apksigner" <<'SH'
#!/usr/bin/env bash
exit 1
SH
  cat >"$tools/unzip" <<'SH'
#!/usr/bin/env bash
case "$*" in
  *armeabi-v7a*) abi=armeabi-v7a ;;
  *arm64-v8a*) abi=arm64-v8a ;;
  *x86_64*) abi=x86_64 ;;
  *) exit 64 ;;
esac
printf 'lib/%s/libapp.so\n' "$abi"
SH
  chmod +x "$tools/flutter" "$tools/aapt" "$tools/apksigner" "$tools/unzip"

  run env PATH="$tools:$PATH" "$REPO_ROOT/scripts/build-fdroid.sh" \
    --flutter-bin="$tools/flutter" \
    --version="$RELEASE_VERSION" \
    --build-number="$RELEASE_BUILD_NUMBER" \
    --commit="$COMMIT" \
    --output-dir="$OUTPUT_DIR"

  [ "$status" -eq 0 ]
  for abi in armeabi-v7a arm64-v8a x86_64; do
    apk="$OUTPUT_DIR/fractal-forge-fdroid-v$RELEASE_VERSION-$abi-unsigned.apk"
    [ -f "$apk" ]
    [ -f "$apk.provenance" ]
    ! grep -Fq "$OUTPUT_DIR/" "$apk.sha256"
    grep -Fq 'unsigned=true' "$apk.provenance"
    grep -Fq "abi=$abi" "$apk.provenance"
    grep -Fq "commit=$COMMIT" "$apk.provenance"
  done
}

@test "Gradle configures unsigned F-Droid splits and single-ABI signed device builds" {
  # Evaluate the real variants without compiling, signing or resolving app dependencies.
  # Use the cached wrapper distribution directly: gradlew can download even with --offline.
  src="$REPO_ROOT/android"
  dist="$(sed -n 's|^distributionUrl=.*/\(gradle-.*\)\.zip$|\1|p' "$src/gradle/wrapper/gradle-wrapper.properties")"
  gradle=("${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/$dist"/*/gradle-*/bin/gradle)
  [[ -x "${gradle[0]}" ]] || { echo "Missing offline Gradle distribution: $dist"; return 1; }
  cd "$BATS_TEST_TMPDIR"
  mkdir -p android/app android/gradle/wrapper
  cp "$REPO_ROOT/pubspec.yaml" .
  cp "$src"/{*.gradle.kts,gradle.properties} android/
  cp "$src/gradle/wrapper/gradle-wrapper.properties" android/gradle/wrapper/
  cp "$src/app/"{build.gradle.kts,proguard-rules.pro} android/app/
  # A fresh checkout has no android/local.properties. Use the release host SDK.
  printf 'sdk.dir=%s\nflutter.sdk=%s\nflutter.versionCode=142\n' \
    "${ANDROID_HOME:-${ANDROID_SDK_ROOT:-/usr/lib/android-sdk}}" "$FLUTTER_ROOT" > android/local.properties
  check=(timeout 120 "${gradle[0]}" --offline --no-daemon -q -p android
         -I "$BATS_TEST_DIRNAME/android_packaging.gradle" :app:checkPackaging)
  # Neither the default nor external file may be read for unsigned splits.
  printf '%s\n' 'keyAlias=\uZZZZ' > android/key.properties
  ANDROID_KEY_PROPERTIES_FILE="$PWD/android/key.properties" FDROID_BUILD=1 \
    "${check[@]}" -Psplit-per-abi=true
  rm android/key.properties
  mkdir -p external/app
  touch external/app/fixture.jks
  printf '%s\n' 'keyAlias=device-fixture' 'storeFile=fixture.jks' > external/key.properties
  # Isolate the app's own filter: Flutter otherwise pre-populates all three ABIs.
  export ANDROID_KEY_PROPERTIES_FILE="$PWD/external/key.properties" FDROID_BUILD=0
  check+=(:app:checkReleaseSigningInputs -Pdisable-abi-filtering=true -Prelease-abi=x86_64 -Ptarget-platform=android-x64)
  run "${check[@]}"
  [[ $status != 0 && $output == *"debug signing is not allowed"* ]]
  printf '%s\n' 'keyPassword=fixture' 'storePassword=fixture' >> external/key.properties
  "${check[@]}"
}

@test "release ProGuard rules exclude the blanket Flutter keep rule" {
  ! grep -Fqx -- '-keep class io.flutter.** { *; }' "$REPO_ROOT/android/app/proguard-rules.pro"
}

@test "the release SDK pin and read-only workflow inventory are current" {
  [ "$(cat "$REPO_ROOT/fdroid/flutter.version")" = 3.47.9 ]
  # Only nonpublishing checks are authorized on GitHub: the pull request
  # check and the isolated Rust check. Neither may read a secret.
  [ "$(ls -A "$REPO_ROOT/.github/workflows" | tr '\n' ' ')" = "flutter.yml rust.yml " ]
  ! grep -q 'secrets\.' "$REPO_ROOT"/.github/workflows/*.yml
  grep -Fq 'contents: read' "$REPO_ROOT/.github/workflows/flutter.yml"
}
