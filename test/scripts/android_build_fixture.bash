# Scratch tools shared by the worker contract and reproducible cleanup tests.
setup_repro_tools() {
  [[ "$PWD" == "$RELEASE_TEST_REPRO_PARENT" ]] || return 99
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
  'rev-parse HEAD') echo "${RELEASE_COMMIT:-0000000000000000000000000000000000000001}" ;;
  '-C '*' show '*':fdroid/flutter.version') echo fixture ;;
  'clone '*)
    [[ "${!#}" == "$RELEASE_TEST_REPRO_PARENT/fractal-forge-reproducible" ]] || exit 99
    mkdir -p "${!#}/android" "${!#}/scripts"
    if [[ -f scripts/build-play-console.sh ]]; then
      cp scripts/build-play-console.sh "${!#}/scripts/"
    fi ;;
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
      echo "flutter $*" >> "$RELEASE_TEST_REPRO_PARENT/build.calls"
      [[ "$PUB_CACHE" == "$PWD/.pub-cache" ]]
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

setup_android_build() {
  [[ "$PWD" == "$RELEASE_TEST_REPRO_PARENT" && "$ANDROID_HOME" == "$PWD/sdk" ]] || return 99
  mkdir -p android
  echo 'keyAlias=fixture' > android/key.properties
  echo ABCD > android/play-upload-cert-sha1.txt
  cat >scripts/build-play-console.sh <<'SH'
#!/usr/bin/env bash
set -eu
echo "bundle $*" >> "$RELEASE_TEST_REPRO_PARENT/build.calls"
cd "$(dirname "$0")/.."
pwd > "$RELEASE_TEST_REPRO_PARENT/play.root"
echo "${PUB_CACHE:-}" > "$RELEASE_TEST_REPRO_PARENT/play.cache"
grep -qx 'keyAlias=fixture' android/key.properties
if [[ "${BUILD_RESULT:-}" == bundle-fail ]]; then echo 'fixture Play build failed' >&2; exit 42; fi
out=play-console-upload
if [[ "$1" == --output-dir ]]; then out="$2"; fi
mkdir -p "$out"
printf 'versionName=1.2.3\nbuildNumber=142\n' > "$out/LATEST_BUILD_INFO.txt"
echo "$out/fixture.aab" > "$out/LATEST_AAB.txt"
echo signed > "$out/fixture.aab"
SH
  cat >scripts/ci/bundletool.sh <<'SH'
ensure_bundletool() { echo fixture.jar; }
curl() { exit 99; }
jarsigner() {
  echo "jarsigner $*" >> build.calls
  [[ "$1" == -verify && -z "${BAD_SIGNATURE:-}" ]]
}
keytool() { [[ "$1 $2" == '-printcert -jarfile' ]] && echo "SHA1: ${AAB_CERT:-ABCD}"; }
java() {
  case "${!#}" in
    */@android:versionName) echo "${AAB_VERSION:-1.2.3}" ;;
    */@android:versionCode) echo "${AAB_CODE:-142}" ;;
    */@package) echo "${AAB_PACKAGE:-com.trebuchetdynamics.fractal.forge}" ;;
    --bundle=*) [[ "$3" == validate && -z "${INVALID_BUNDLE:-}" ]] ;;
    *) exit 99 ;;
  esac
}
# Exclude host SDK tools from the worker's version selection.
sort() { if [[ "$1" == -V ]]; then grep -F "$ANDROID_HOME/"; else command sort "$@"; fi; }
unzip() {
  echo "lib/$(cat "$2")/libapp.so"
  if [[ -n "${EXTRA_ABI:-}" ]]; then echo lib/x86/libother.so; fi
}
SH
  tools="$ANDROID_HOME/build-tools/fixture"
  mkdir -p "$tools"
  cat >"$tools/aapt" <<'SH'
#!/usr/bin/env bash
[[ "$1 $2" == 'dump badging' ]] || exit 99
case "$(cat "$3")" in
  armeabi-v7a) code=1421 ;;
  arm64-v8a) code=1422 ;;
  x86_64) code=1423 ;;
esac
echo "package: name='${APK_PACKAGE:-com.trebuchetdynamics.fractal.forge}' versionCode='${APK_CODE:-$code}' versionName='${APK_VERSION:-1.2.3}'"
SH
  cat >"$tools/apksigner" <<'SH'
#!/usr/bin/env bash
[[ "$1 $2" == 'verify --print-certs' ]] || exit 99
echo "Signer #1 certificate SHA-1 digest: ${APK_CERT:-ABCD}"
SH
  cat >scripts/generate_release_evidence.py <<'SH'
#!/usr/bin/env bash
printf '%s\n' "$@" >> evidence.args
if [[ "$1" == --verify ]]; then exit "${VERIFY_STATUS:-0}"; fi
SH
  chmod +x scripts/build-play-console.sh scripts/generate_release_evidence.py "$tools"/*
}
