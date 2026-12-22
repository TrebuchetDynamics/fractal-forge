#!/usr/bin/env bash
# Opt-in proof check. Rattle proves that seeded_random.rs and view.rs of
# fractal-core have no undefined behaviour, then a verified probe and the cargo
# build of the same sources must print the same bytes. Provision the pinned
# Rattle, Bazel and Rust separately: this script installs nothing.
set -euo pipefail

RATTLE_COMMIT=3237c1496bb7566637d2bacf51c67d8c984d4e56
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

refuse() {
  echo "rattle-check: $*" >&2
  exit 2
}

cache=${AUTOWORK_CACHE:-}
if [[ -z $cache ]] && common=$(git -C "$ROOT" rev-parse --path-format=absolute --git-common-dir 2>/dev/null); then
  cache="$common/autowork-execution/cache"
fi
RATTLE_HOME=${RATTLE_HOME:-$cache/rattle-${RATTLE_COMMIT:0:7}}
RATTLE_BAZEL=${RATTLE_BAZEL:-$cache/bazelisk-1.31.0/bazel}
RATTLE_BAZEL_ROOT=${RATTLE_BAZEL_ROOT:-$cache/rattle-${RATTLE_COMMIT:0:7}-bazel}
export BAZELISK_HOME=${BAZELISK_HOME:-$cache/bazelisk-1.31.0/home}

# The Rattle inputs come first: these checks need only bash and git.
top=$(git -C "$RATTLE_HOME" rev-parse --path-format=absolute --show-toplevel 2>/dev/null) || top=
[[ -n $top && $top -ef $RATTLE_HOME ]] ||
  refuse "RATTLE_HOME ($RATTLE_HOME) is not a Git checkout of Rattle at $RATTLE_COMMIT"
head=$(git -C "$RATTLE_HOME" rev-parse HEAD 2>/dev/null) || head=
[[ $head == "$RATTLE_COMMIT" ]] ||
  refuse "RATTLE_HOME ($RATTLE_HOME) is at ${head:-no commit}, not at $RATTLE_COMMIT"
[[ -x $RATTLE_HOME/rattle/build/rattle ]] ||
  refuse "RATTLE_HOME has no executable compiler at $RATTLE_HOME/rattle/build/rattle"
[[ -x $RATTLE_BAZEL ]] ||
  refuse "RATTLE_BAZEL ($RATTLE_BAZEL) is not executable"

pinned=$(awk -F '"' '/^channel = / { print $2 }' "$ROOT/rust/rust-toolchain.toml")
if [[ -z $pinned ]] || ! command -v rustc >/dev/null || [[ "$(rustc --version)" != "rustc $pinned "* ]]; then
  refuse "expected Rust $pinned on PATH; this script does not install toolchains"
fi

crate="$ROOT/rust/crates/fractal-core"
probe=examples/rattle_probe
startup=(--output_user_root="$RATTLE_BAZEL_ROOT" --output_base="$RATTLE_BAZEL_ROOT/output-base")
module=(--override_module=rattle="$RATTLE_HOME/rattle" --lockfile_mode=off)
download=(--repository_disable_download)
# Only for the first run in a cold Bazel folder.
[[ ${RATTLE_ALLOW_DOWNLOAD:-} != 1 ]] || download=()

cd "$crate"
# Rattle's rule fails the build when a proof does not check.
"$RATTLE_BAZEL" "${startup[@]}" build "${module[@]}" --symlink_prefix=/ "${download[@]}" \
  //:fractal_core "//$probe:rattle_probe" ||
  { echo "rattle-check: FAIL the Rattle build or a proof failed" >&2; exit 1; }

execution_root=$("$RATTLE_BAZEL" "${startup[@]}" info "${module[@]}" execution_root)
binary=$("$RATTLE_BAZEL" "${startup[@]}" cquery "${module[@]}" --output=files "//$probe:rattle_probe" 2>/dev/null)
[[ -n $binary && -x $execution_root/$binary ]] ||
  { echo "rattle-check: FAIL the verified probe was not found" >&2; exit 1; }

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
"$execution_root/$binary" >"$work/rattle.txt"
(cd "$ROOT/rust" && cargo run --locked --offline --quiet -p fractal-core --example rattle_probe) >"$work/cargo.txt"

for name in rattle cargo; do
  cmp "$work/$name.txt" "$crate/$probe/expected.txt" >&2 ||
    { echo "rattle-check: FAIL the $name probe output differs from $probe/expected.txt" >&2; exit 1; }
done

echo "rattle-check: PASS proved=fractal_core probe=identical"
