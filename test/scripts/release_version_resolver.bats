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
  resolver="$({
    awk '
      /^resolve_upcoming_android_version\(\)/ { capture=1 }
      capture { print }
      capture && /^}/ { exit }
    ' "$REPO_ROOT/scripts/release.sh"
  })"
}

@test "defaults to the release after the latest numeric tag" {
  run bash -c '
    set -euo pipefail
    cd "$1"
    die() { echo "$*" >&2; return 1; }
    eval "$2"
    PUBLISH_BUILD_NUMBER=
    resolve_upcoming_android_version
    printf "%s+%s" "$RESOLVED_ANDROID_VERSION" "$RESOLVED_ANDROID_BUILD_NUMBER"
  ' _ "$TEST_REPO" "$resolver"

  [ "$status" -eq 0 ]
  [ "$output" = "1.1.91+91" ]
}

@test "accepts an explicitly confirmed gap for a consumed untagged version" {
  run bash -c '
    set -euo pipefail
    cd "$1"
    die() { echo "$*" >&2; return 1; }
    eval "$2"
    PUBLISH_BUILD_NUMBER=92
    resolve_upcoming_android_version
    printf "%s+%s" "$RESOLVED_ANDROID_VERSION" "$RESOLVED_ANDROID_BUILD_NUMBER"
  ' _ "$TEST_REPO" "$resolver"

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

resolve_confirmed() {
  run bash -c '
    set -euo pipefail
    cd "$1"
    die() { echo "$*" >&2; return 1; }
    eval "$2"
    PUBLISH_BUILD_NUMBER="$3"
    resolve_upcoming_android_version
    printf "%s+%s" "$RESOLVED_ANDROID_VERSION" "$RESOLVED_ANDROID_BUILD_NUMBER"
  ' _ "$TEST_REPO" "$resolver" "$1"
}

@test "resolver accepts the build number of a tag at HEAD" {
  tag_release
  resolve_confirmed 140
  [ "$status" -eq 0 ]
  [ "$output" = "1.2.1+140" ]
}

@test "rejects a confirmed build at or behind the latest tag" {
  tag_release
  git -C "$TEST_REPO" commit --allow-empty -qm 'later change'
  for build in 140 139; do
    resolve_confirmed "$build"
    [ "$status" -ne 0 ]
    [[ "$output" == *"must be newer than v1.2.1"* ]]
  done
}

@test "1.2 starts at build 139 and advances once per patch" {
  run bash -c '
    set -euo pipefail
    cd "$1"
    die() { echo "$*" >&2; return 1; }
    eval "$2"
    printf "version: 1.2.0+139\n" >pubspec.yaml
    PUBLISH_BUILD_NUMBER=
    resolve_upcoming_android_version
    echo "$RESOLVED_ANDROID_VERSION+$RESOLVED_ANDROID_BUILD_NUMBER"
    git tag v1.2.0
    resolve_upcoming_android_version
    echo "$RESOLVED_ANDROID_VERSION+$RESOLVED_ANDROID_BUILD_NUMBER"
  ' _ "$TEST_REPO" "$resolver"
  [ "$status" -eq 0 ]
  [ "$output" = $'1.2.0+139\n1.2.1+140' ]
}
