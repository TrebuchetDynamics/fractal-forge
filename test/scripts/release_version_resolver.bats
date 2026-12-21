#!/usr/bin/env bats

setup() {
  REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  TEST_REPO="$BATS_TEST_TMPDIR/repo"
  mkdir -p "$TEST_REPO"
  git -C "$TEST_REPO" init -q
  git -C "$TEST_REPO" config user.email test@example.com
  git -C "$TEST_REPO" config user.name Test
  printf 'version: 1.1.0+38\n' >"$TEST_REPO/pubspec.yaml"
  git -C "$TEST_REPO" add pubspec.yaml
  git -C "$TEST_REPO" commit -qm initial
  git -C "$TEST_REPO" tag v1.1.90

  mkdir -p "$TEST_REPO/scripts"
  cp "$REPO_ROOT/scripts/release_version.py" "$TEST_REPO/scripts/"
  mkdir -p "$TEST_REPO/play-console-upload"
  echo 987 >"$TEST_REPO/play-console-upload/LAST_BUILD_NUMBER.txt"
  printf 'versionName=9.9.9\nbuildNumber=987\n' >"$TEST_REPO/play-console-upload/LATEST_BUILD_INFO.txt"
}

resolve() {
  run timeout 10 bash -eu -o pipefail -c '
    cd "$1"
    source "$2/scripts/release.sh"
    PUBLISH_BUILD_NUMBER="$3"
    resolve_upcoming_android_version
    printf "%s+%s" "$RESOLVED_ANDROID_VERSION" "$RESOLVED_ANDROID_BUILD_NUMBER"
  ' _ "$TEST_REPO" "$REPO_ROOT" "${1:-}"
}

@test "defaults to the release after the latest numeric tag, ignoring upload markers" {
  resolve
  [ "$status" -eq 0 ]
  [ "$output" = "1.1.91+91" ]
}

@test "accepts an explicitly confirmed gap for a consumed untagged version" {
  resolve 92
  [ "$status" -eq 0 ]
  [ "$output" = "1.1.92+92" ]
}

tag_release() {
  printf 'version: 1.2.0+139\n' >"$TEST_REPO/pubspec.yaml"
  git -C "$TEST_REPO" commit -qam 'start 1.2'
  git -C "$TEST_REPO" tag v1.2.0
  git -C "$TEST_REPO" commit --allow-empty -qm 'prepare 1.2.1'
  git -C "$TEST_REPO" tag -a v1.2.1 -m 'release 1.2.1'
}

@test "resolver accepts the build number of a tag at HEAD" {
  tag_release
  resolve 140
  [ "$status" -eq 0 ]
  [ "$output" = "1.2.1+140" ]
}

@test "rejects a confirmed build at or behind the latest tag" {
  tag_release
  git -C "$TEST_REPO" commit --allow-empty -qm 'later change'
  for build in 140 139; do
    resolve "$build"
    [ "$status" -ne 0 ]
    [[ "$output" == *"must be newer than v1.2.1"* ]]
  done
}

@test "1.2 starts at build 139 and advances once per patch" {
  printf 'version: 1.2.0+139\n' >"$TEST_REPO/pubspec.yaml"
  resolve
  [ "$status" -eq 0 ]
  [ "$output" = "1.2.0+139" ]
  git -C "$TEST_REPO" tag v1.2.0
  resolve
  [ "$status" -eq 0 ]
  [ "$output" = "1.2.1+140" ]
}
