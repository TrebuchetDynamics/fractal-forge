#!/usr/bin/env bash
# Run Fractal Forge from a Linux source checkout.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

usage() {
  echo "Usage: ./run.sh [--debug | --build-only]"
  echo "  No options    Build and launch the Linux release app"
  echo "  --debug       Run with Flutter hot reload"
  echo "  --build-only  Build the release bundle without opening a window"
  echo "  Run flutter pub outdated separately to review package updates."
}

fail() { echo "run.sh: $*" >&2; exit 1; }

if (( $# > 1 )); then usage >&2; exit 2; fi
case "${1:-}" in
  '') mode=--release ;;
  --debug|--build-only) mode=$1 ;;
  -h|--help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac

if [[ $mode != --build-only && -z ${DISPLAY:-} && -z ${WAYLAND_DISPLAY:-} ]]; then
  # A tmux or SSH shell has no display; the desktop session gives its display to systemd.
  while IFS='=' read -r name value; do
    case $name in DISPLAY|WAYLAND_DISPLAY|XAUTHORITY) [[ -z $value ]] || export "$name=$value" ;; esac
  done < <(systemctl --user show-environment 2>/dev/null || true)
  [[ -n ${DISPLAY:-} || -n ${WAYLAND_DISPLAY:-} ]] ||
    fail "Run from a Linux desktop terminal or use ./run.sh --build-only."
fi

flutter_version=$(<fdroid/flutter.version)
rust_version=$(sed -n 's/^channel = "\([^"]*\)".*/\1/p' rust/rust-toolchain.toml)
offline=()
cache=${AUTOWORK_CACHE:-}
if [[ -z $cache ]] && common=$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null); then
  cache="$common/autowork-execution/cache"
fi

# Provisioned checkouts share their pinned SDK and dependencies across worktrees.
if [[ -n ${AUTOWORK_CACHE:-} || -d "$cache/flutter-$flutter_version" ]]; then
  export FLUTTER_ROOT="$cache/flutter-$flutter_version" PUB_CACHE="$cache/pub-cache"
  export CARGO_HOME="$cache/cargo-$rust_version" RUSTUP_HOME="$cache/rustup-$rust_version"
  rust_bin="$RUSTUP_HOME/toolchains/$rust_version-$(uname -m)-unknown-linux-gnu/bin"
  [[ -x $FLUTTER_ROOT/bin/flutter && -x $rust_bin/cargo && -d $PUB_CACHE && -d $CARGO_HOME/registry ]] ||
    fail "Incomplete offline cache at $cache. Check Flutter $flutter_version, Rust $rust_version, pub-cache and the Cargo registry."
  export PATH="$FLUTTER_ROOT/bin:$rust_bin:/usr/bin:$PATH"
  offline=(--offline)
elif [[ -n ${FLUTTER_ROOT:-} ]]; then
  export PATH="$FLUTTER_ROOT/bin:$PATH"
fi

command -v flutter >/dev/null || fail "Install Flutter $flutter_version and add its bin directory to PATH."
command -v cargo >/dev/null || fail "Install Rust $rust_version with rustup. See CONTRIBUTING.md."
actual=$(flutter --version --machine | sed -n 's/.*"frameworkVersion"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[[ $actual == "$flutter_version" ]] || fail "Expected Flutter $flutter_version, found ${actual:-unknown}. Check FLUTTER_ROOT and PATH."

(
  cd rust
  [[ $(cargo --version) == "cargo $rust_version "* ]] || fail "Use Rust $rust_version. See rust/rust-toolchain.toml."
  cargo fetch --locked "${offline[@]}"
)
# Keep progress and diagnostics. Only hide routine update hints on stdout.
# pipefail preserves pub's exit status so a failed resolution stops the launch.
flutter pub get --enforce-lockfile "${offline[@]}" | sed -uE "
  /^  [[:alnum:]_]+ [^ ]+ \([^ ]+ available\)$/d
  /^[0-9]+ (package has|packages have) (a )?newer versions? incompatible with dependency constraints\.$/d
  /^Try \`flutter pub outdated\` for more information\.$/d
"
if [[ $mode == --build-only ]]; then
  exec flutter build linux --release --no-pub
fi
exec flutter run -d linux "$mode" --no-pub
