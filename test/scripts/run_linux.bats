#!/usr/bin/env bats

setup() {
  project="$BATS_TEST_TMPDIR/Forge checkout"
  mkdir -p "$project"/{fdroid,rust,bin}
  cp "$BATS_TEST_DIRNAME/../../run.sh" "$project/"
  cd "$project" || return
  git init -q
  echo 3.4.5 > fdroid/flutter.version
  echo 'channel = "1.2.3"' > rust/rust-toolchain.toml
  unset AUTOWORK_CACHE FLUTTER_ROOT PUB_CACHE CARGO_HOME RUSTUP_HOME WAYLAND_DISPLAY
  export DISPLAY=:1 PATH="$project/bin:$PATH" LOG="$project/calls"
  cat > bin/flutter <<'SH'
#!/bin/bash
[[ -f fdroid/flutter.version ]] || exit 10
if [[ $1 == --version ]]; then
  echo '{"frameworkVersion":"3.4.5"}'
else
  echo "flutter $*" >> "$LOG"
  if [[ $1 == pub ]]; then
    if [[ -n ${PUB_OUTPUT:-} ]]; then printf '%s\n' "$PUB_OUTPUT"; fi
    if [[ -n ${PUB_ERROR:-} ]]; then printf '%s\n' "$PUB_ERROR" >&2; fi
    exit "${PUB_RESULT:-0}"
  fi
fi
SH
  cat > bin/systemctl <<'SH'
#!/bin/bash
[[ "$*" == "--user show-environment" ]] || exit 12
printf '%s\n' "HOME=/fixture" ${SESSION_ENV:-}
SH
  cat > bin/cargo <<'SH'
#!/bin/bash
[[ -f rust-toolchain.toml ]] || exit 11
if [[ $1 == --version ]]; then
  echo "cargo 1.2.3 (fixture)"
else
  echo "cargo $*" >> "$LOG"
fi
SH
  chmod +x bin/*
}

@test "run.sh prepares a fresh checkout and runs the release app from any directory" {
  cd "$BATS_TEST_TMPDIR"
  run "$project/run.sh"
  [ "$status" -eq 0 ]
  grep -Fx 'cargo fetch --locked' "$LOG"
  grep -Fx 'flutter pub get --enforce-lockfile' "$LOG"
  [ "$(tail -1 "$LOG")" = 'flutter run -d linux --release --no-pub' ]
}

@test "the shared Git cache supplies pinned tools and locked offline dependencies" {
  cache="$project/.git/autowork-execution/cache"
  tools="$cache/rustup-1.2.3/toolchains/1.2.3-$(uname -m)-unknown-linux-gnu/bin"
  mkdir -p "$tools" "$cache"/{flutter-3.4.5/bin,cargo-1.2.3/registry,pub-cache}
  mv bin/flutter "$cache/flutter-3.4.5/bin/"
  mv bin/cargo "$tools/"
  run ./run.sh --debug
  [ "$status" -eq 0 ]
  grep -Fx 'cargo fetch --locked --offline' "$LOG"
  grep -Fx 'flutter pub get --enforce-lockfile --offline' "$LOG"
  [ "$(tail -1 "$LOG")" = 'flutter run -d linux --debug --no-pub' ]
}

@test "headless runs explain how to build without opening a window" {
  unset DISPLAY
  run ./run.sh
  [ "$status" -ne 0 ]
  [[ "$output" == *--build-only* ]]
  [ ! -f "$LOG" ]
  run ./run.sh --build-only
  [ "$status" -eq 0 ]
  [ "$(tail -1 "$LOG")" = 'flutter build linux --release --no-pub' ]
}

@test "a shell without a display uses the display of the desktop session" {
  unset DISPLAY XAUTHORITY
  cat > bin/flutter <<'SH'
#!/bin/bash
if [[ $1 == --version ]]; then
  echo '{"frameworkVersion":"3.4.5"}'
else
  echo "flutter $* display=${DISPLAY-} wayland=${WAYLAND_DISPLAY-} xauthority=${XAUTHORITY-}" >> "$LOG"
fi
SH
  export SESSION_ENV='DISPLAY=:7 WAYLAND_DISPLAY=wayland-7 XAUTHORITY=/fixture/xauth'
  run ./run.sh
  [ "$status" -eq 0 ]
  [ "$(tail -1 "$LOG")" = 'flutter run -d linux --release --no-pub display=:7 wayland=wayland-7 xauthority=/fixture/xauth' ]
}

@test "a display in the shell is not replaced by the display of the desktop session" {
  cat > bin/flutter <<'SH'
#!/bin/bash
if [[ $1 == --version ]]; then
  echo '{"frameworkVersion":"3.4.5"}'
else
  echo "flutter $* display=${DISPLAY-} wayland=${WAYLAND_DISPLAY-}" >> "$LOG"
fi
SH
  export SESSION_ENV='DISPLAY=:7 WAYLAND_DISPLAY=wayland-7'
  run ./run.sh
  [ "$status" -eq 0 ]
  [ "$(tail -1 "$LOG")" = 'flutter run -d linux --release --no-pub display=:1 wayland=' ]
}

@test "routine package update notices are quiet while progress and warnings remain visible" {
  export PUB_OUTPUT='Resolving dependencies...
  vm_service 15.0.0 (15.2.0 available)
  xml 6.5.0 (6.6.1 available)
  legacy_plugin 1.0.0 (discontinued)
Got dependencies!
9 packages have newer versions incompatible with dependency constraints.
Try `flutter pub outdated` for more information.'
  export PUB_ERROR='Plugin configuration warning'
  run ./run.sh
  [ "$status" -eq 0 ]
  [[ "$output" == *"Got dependencies!"* ]]
  [[ "$output" == *"discontinued"* ]]
  [[ "$output" == *"Plugin configuration warning"* ]]
  [[ "$output" != *"available)"* ]]
  [[ "$output" != *"newer versions"* ]]
  [[ "$output" != *"pub outdated"* ]]
  [ "$(tail -1 "$LOG")" = 'flutter run -d linux --release --no-pub' ]
}

@test "failed dependency preparation preserves diagnostics and never opens a stale app" {
  export PUB_RESULT=17 PUB_OUTPUT='Because the pinned dependency conflicts' PUB_ERROR='version solving failed'
  run ./run.sh
  [ "$status" -eq 17 ]
  [[ "$output" == *"pinned dependency conflicts"* ]]
  [[ "$output" == *"version solving failed"* ]]
  [ "$(tail -1 "$LOG")" = 'flutter pub get --enforce-lockfile' ]
}

@test "a requested offline cache never falls back to system tools" {
  export AUTOWORK_CACHE="$project/missing"
  run ./run.sh
  [ "$status" -ne 0 ]
  [[ "$output" == *"Incomplete offline cache"* ]]
  [ ! -f "$LOG" ]
}

@test "a mismatched Flutter SDK stops before fetching dependencies" {
  echo 4.0.0 > fdroid/flutter.version
  run ./run.sh
  [ "$status" -ne 0 ]
  [[ "$output" == *4.0.0* ]]
  [ ! -f "$LOG" ]
}

@test "the desktop launcher lets the app select the inbox and respects custom storage" {
  mkdir -p "$project/scripts"
  cp "$BATS_TEST_DIRNAME/../../scripts/linux-fractal-forge.sh" "$project/scripts/"
  export PID_FILE="$project/launcher.pid" LOG_FILE="$project/app.log"
  export FLUTTER_BIN="$project/bin/flutter"
  cat > "$FLUTTER_BIN" <<'SH'
#!/bin/bash
echo "${FRACTAL_FORGE_ISSUES_DIR-unset}" >> "$LOG"
SH
  unset FRACTAL_FORGE_ISSUES_DIR
  for expected in unset "$project/private reports"; do
    if [[ $expected != unset ]]; then export FRACTAL_FORGE_ISSUES_DIR="$expected"; fi
    run ./scripts/linux-fractal-forge.sh start
    [ "$status" -eq 0 ]
    for _ in {1..50}; do
      if grep -Fxq "$expected" "$LOG" 2>/dev/null; then break; fi
      sleep .02
    done
    grep -Fxq "$expected" "$LOG"
  done
}
