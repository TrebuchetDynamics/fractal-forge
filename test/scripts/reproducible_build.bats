#!/usr/bin/env bats

setup() {
  repo="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  cd "$BATS_TEST_TMPDIR" || return 1
  export RELEASE_TEST_REPRO_PARENT="$PWD"
  repro="$PWD/fractal-forge-reproducible"
  export FLUTTER_ROOT="$PWD" FLUTTER_BIN="$PWD/bin/flutter" PATH="$PWD/bin:$PATH"
  mkdir -p scripts/ci android bin
  cp "$repo"/scripts/{release.sh,release_version.py,build-fdroid-references.sh,build-fdroid.sh} scripts/
  source "$BATS_TEST_DIRNAME/android_build_fixture.bash"
  setup_repro_tools
}

setup_android_worker() {
  unset GITLAB_CI FDROID_BUILD ANDROID_SDK_ROOT BUILD_RESULT
  export RELEASE_LOCAL_STAGE=1 ANDROID_HOME="$PWD/sdk"
  export RELEASE_ARTIFACT_DIR="$PWD/release-artifacts"
  echo 'version: 1.2.3+142' > pubspec.yaml
  setup_android_build

  worker=(bash scripts/release.sh android-build --prepare=1.2.3 --build-number=142)
}

@test "Play bundle is built in the neutral clone" {
  setup_android_worker
  export PUB_CACHE="$PWD/package-cache"
  run timeout 10 "${worker[@]}"
  [ "$status" -eq 0 ]
  [ "$(cat play.root)" = "$repro" ]
  [ "$(cat play.cache)" = "$PUB_CACHE" ]
  [ "$(cat play-console-upload/LATEST_AAB.txt)" = "$PWD/play-console-upload/fixture.aab" ]
  grep -qx 'buildNumber=142' play-console-upload/LATEST_BUILD_INFO.txt
  cmp play-console-upload/fixture.aab release-artifacts/fractal-forge-android-v1.2.3.aab
  [ ! -e "$repro" ]
}

@test "failed reproducible build leaves no signing copy" {
  setup_android_worker
  run timeout 10 env BUILD_RESULT=bundle-fail "${worker[@]}"
  [ "$status" -eq 42 ]
  [[ "$output" == *'fixture Play build failed'* ]]
  [ ! -e "$repro" ]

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

@test "release builds leave a locked reference clone untouched" {
  setup_android_worker
  mkdir "$repro"
  touch "$repro/in-use"
  exec 7>"$repro.lock"
  flock -n 7
  for stage in android-build linux; do
    run timeout 10 bash scripts/release.sh "$stage" --prepare=1.2.3 --build-number=142
    [ "$status" -eq 1 ]
    [[ "$output" == *'another build is using'* ]]
    [ -f "$repro/in-use" ]
  done
}
