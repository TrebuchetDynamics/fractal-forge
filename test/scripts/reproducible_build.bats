#!/usr/bin/env bats

setup() {
  repo="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  cd "$BATS_TEST_TMPDIR"
  export RELEASE_TEST_REPRO_PARENT="$PWD"
  repro="$PWD/fractal-forge-reproducible"
  export FLUTTER_ROOT="$PWD" FLUTTER_BIN="$PWD/bin/flutter" PATH="$PWD/bin:$PATH"
  mkdir -p scripts/ci android bin
  cp "$repo"/scripts/{release.sh,release_version.py,build-fdroid-references.sh,build-fdroid.sh} scripts/
  # Guard against a lost override before either worker can remove the real clone.
  cat >bin/rm <<'SH'
#!/usr/bin/env bash
[[ "$*" != *'/tmp/fractal-forge-reproducible'* ]] || exit 99
exec /bin/rm "$@"
SH
  cat >bin/git <<'SH'
#!/usr/bin/env bash
case "$*" in
  'tag --list '*|'-C '*' checkout '*) ;;
  'rev-parse HEAD') printf '%040d\n' 1 ;;
  '-C '*' show '*':fdroid/flutter.version') echo fixture ;;
  'clone '*)
    [[ "${!#}" == "$RELEASE_TEST_REPRO_PARENT/fractal-forge-reproducible" ]] || exit 99
    mkdir -p "${!#}/android" ;;
  *) exit 99 ;;
esac
SH
  cat >bin/flutter <<'SH'
#!/usr/bin/env bash
set -eu
case "$1 $2" in
  '--version --machine') echo '{"frameworkVersion":"fixture"}' ;;
  'config --no-analytics'|'pub get') ;;
  'build apk')
    [[ "$PWD" == "$RELEASE_TEST_REPRO_PARENT/fractal-forge-reproducible" ]]
    if [[ "${FDROID_BUILD:-}" != 1 ]]; then
      grep -qx 'keyAlias=fixture' android/key.properties
    fi
    mkdir -p build/app/outputs/flutter-apk
    case "${BUILD_RESULT:-}" in
      fail) echo 'fixture APK build failed' >&2; exit 42 ;;
      interrupt) kill -INT "$$" ;;
    esac
    for abi in armeabi-v7a arm64-v8a x86_64; do
      echo "$abi" > "build/app/outputs/flutter-apk/app-$abi-release.apk"
    done ;;
  *) exit 99 ;;
esac
SH
  chmod +x bin/*
}

@test "failed reproducible build leaves no signing copy" {
  unset GITLAB_CI FDROID_BUILD ANDROID_SDK_ROOT BUILD_RESULT
  export RELEASE_LOCAL_STAGE=1 ANDROID_HOME="$PWD/sdk"
  export RELEASE_ARTIFACT_DIR="$PWD/release-artifacts"
  echo 'version: 1.2.3+142' > pubspec.yaml
  echo 'keyAlias=fixture' > android/key.properties
  echo ABCD > android/play-upload-cert-sha1.txt
  cat >scripts/build-play-console.sh <<'SH'
#!/usr/bin/env bash
mkdir -p play-console-upload
printf 'versionName=1.2.3\nbuildNumber=142\n' > play-console-upload/LATEST_BUILD_INFO.txt
echo fixture.aab > play-console-upload/LATEST_AAB.txt
touch fixture.aab
SH
  cat >scripts/ci/bundletool.sh <<'SH'
ensure_bundletool() { echo fixture.jar; }
curl() { exit 99; }
jarsigner() { :; }
keytool() { echo 'SHA1: ABCD'; }
java() {
  case "${!#}" in
    */@android:versionName) echo 1.2.3 ;;
    */@android:versionCode) echo 142 ;;
    */@package) echo com.trebuchetdynamics.fractal.forge ;;
    --bundle=*) ;;
    *) exit 99 ;;
  esac
}
# Exclude host SDK tools from the worker's version selection.
sort() { if [[ "$1" == -V ]]; then grep -F "$ANDROID_HOME/"; else command sort "$@"; fi; }
unzip() { echo "lib/$(cat "$2")/libapp.so"; }
SH
  tools="$ANDROID_HOME/build-tools/fixture"
  mkdir -p "$tools"
  cat >"$tools/aapt" <<'SH'
#!/usr/bin/env bash
case "$(cat "$3")" in
  armeabi-v7a) code=1421 ;;
  arm64-v8a) code=1422 ;;
  x86_64) code=1423 ;;
esac
echo "package: name='com.trebuchetdynamics.fractal.forge' versionCode='$code' versionName='1.2.3'"
SH
  printf '#!/bin/sh\necho "Signer #1 certificate SHA-1 digest: ABCD"\n' > "$tools/apksigner"
  printf '#!/bin/sh\nexit 0\n' >scripts/generate_release_evidence.py
  chmod +x scripts/build-play-console.sh scripts/generate_release_evidence.py "$tools"/*

  worker=(bash scripts/release.sh android-build --prepare=1.2.3 --build-number=142)
  run timeout 10 env BUILD_RESULT=fail "${worker[@]}"
  [ "$status" -eq 42 ]
  [[ "$output" == *'fixture APK build failed'* ]]
  [ ! -e "$repro" ]

  run timeout 10 env BUILD_RESULT=interrupt "${worker[@]}"
  [ "$status" -eq 130 ]
  [ ! -e "$repro" ]

  run timeout 10 "${worker[@]}"
  [ "$status" -eq 0 ]
  for abi in armeabi-v7a arm64-v8a x86_64; do
    [ "$(cat "release-artifacts/fractal-forge-android-$abi-v1.2.3.apk")" = "$abi" ]
  done
  [ ! -e "$repro" ]
}

@test "failed F-Droid reference build leaves no clone" {
  run timeout 10 env BUILD_RESULT=fail bash scripts/build-fdroid-references.sh \
    --version=1.2.3 --build-number=142 --commit="$(printf '%040d' 1)" \
    --output-dir=references --abis=x86_64 --unsigned-only
  [ "$status" -eq 42 ]
  [[ "$output" == *'fixture APK build failed'* ]]
  [ ! -e "$repro" ]
}
