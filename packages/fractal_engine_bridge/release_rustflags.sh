#!/usr/bin/env bash
set -euo pipefail

# Run in rust/ so rustup selects the workspace toolchain. Match rustc's
# built-in source paths even when the optional rust-src component is present.
command -v rustc >/dev/null || {
  echo 'Rust core requires rustc on PATH (see rust/rust-toolchain.toml).' >&2
  exit 1
}
sysroot="$(rustc --print sysroot)"
commit="$(rustc -vV | awk '/^commit-hash:/ {print $2}')"
[[ -n "$sysroot" && -n "$commit" ]] || {
  echo 'Cannot determine rustc sysroot and commit-hash for release path remapping.' >&2
  exit 1
}

# Cargo prefers encoded flags. Preserve their argument boundaries, including spaces.
if [[ ! -v CARGO_ENCODED_RUSTFLAGS ]]; then
  read -r -a rustflags <<< "${RUSTFLAGS:-}"
  CARGO_ENCODED_RUSTFLAGS="$(IFS=$'\x1f'; printf '%s' "${rustflags[*]}")"
fi
CARGO_ENCODED_RUSTFLAGS="${CARGO_ENCODED_RUSTFLAGS:+$CARGO_ENCODED_RUSTFLAGS$'\x1f'}--remap-path-prefix=${CARGO_HOME:-$HOME/.cargo}=/cargo"
CARGO_ENCODED_RUSTFLAGS+=$'\x1f'"--remap-path-prefix=$sysroot/lib/rustlib/src/rust=/rustc/$commit"
export CARGO_ENCODED_RUSTFLAGS

# Android sources this once for all ABIs; Linux wraps the build command.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  exec "$@"
fi
