#!/usr/bin/env bash
# Opt-in proof check. Rattle proves that seeded_random.rs and view.rs of
# fractal-core have no undefined behaviour or panics. A verified probe and the
# cargo build of the same sources must print the same bytes. Provision the pinned
# Rattle, Bazel and Rust separately: this script installs nothing.
set -euo pipefail

RATTLE_COMMIT=3237c1496bb7566637d2bacf51c67d8c984d4e56
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

refuse() {
  echo "rattle-check: $*" >&2
  exit 2
}

fail() {
  echo "rattle-check: FAIL $*" >&2
  exit 1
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
[[ -f $RATTLE_HOME/rattle/build/rattle && -x $RATTLE_HOME/rattle/build/rattle ]] ||
  refuse "RATTLE_HOME has no executable compiler at $RATTLE_HOME/rattle/build/rattle"
[[ -f $RATTLE_BAZEL && -x $RATTLE_BAZEL ]] ||
  refuse "RATTLE_BAZEL ($RATTLE_BAZEL) is not executable"

pinned=$(awk -F '"' '/^channel = / { print $2 }' "$ROOT/rust/rust-toolchain.toml")
if [[ -z $pinned ]] || ! version=$(timeout -k 5 15 rustc --version 2>/dev/null) || [[ $version != "rustc $pinned "* ]]; then
  refuse "expected Rust $pinned on PATH; this script does not install toolchains"
fi

# Keep overrides relative to the caller, not the Bazel workspace.
[[ $RATTLE_HOME == /* ]] || RATTLE_HOME=$PWD/$RATTLE_HOME
[[ $RATTLE_BAZEL == /* ]] || RATTLE_BAZEL=$PWD/$RATTLE_BAZEL
[[ $RATTLE_BAZEL_ROOT == /* ]] || RATTLE_BAZEL_ROOT=$PWD/$RATTLE_BAZEL_ROOT
[[ $BAZELISK_HOME == /* ]] || BAZELISK_HOME=$PWD/$BAZELISK_HOME

crate="$ROOT/rust/crates/fractal-core"
probe=examples/rattle_probe
bazel=(timeout --verbose -k 10 600 "$RATTLE_BAZEL"
       --output_user_root="$RATTLE_BAZEL_ROOT" --output_base="$RATTLE_BAZEL_ROOT/output-base")
module=(--override_module=rattle="$RATTLE_HOME/rattle" --lockfile_mode=off)
# Only the first run in a cold Bazel folder needs downloads.
[[ ${RATTLE_ALLOW_DOWNLOAD:-} == 1 ]] || module+=(--repository_disable_download)

cd "$crate"
# Rattle's rule fails the build when a proof does not check.
"${bazel[@]}" build "${module[@]}" --symlink_prefix=/ //:fractal_core "//$probe:rattle_probe" ||
  fail "the Rattle build or a proof failed"

execution_root=$("${bazel[@]}" info "${module[@]}" execution_root) || fail "Bazel info failed"
binary=$("${bazel[@]}" cquery "${module[@]}" --output=files "//$probe:rattle_probe") ||
  fail "Bazel cquery failed for the verified probe"
[[ -n $binary && -x $execution_root/$binary ]] || fail "the verified probe was not found"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
timeout --verbose -k 5 30 "$execution_root/$binary" >"$work/rattle.txt" || fail "the Rattle probe failed"
(cd "$ROOT/rust" && timeout --verbose -k 10 300 cargo run --locked --offline --quiet -p fractal-core --example rattle_probe) \
  >"$work/cargo.txt" || fail "the cargo probe failed"

for name in rattle cargo; do
  cmp "$work/$name.txt" "$crate/$probe/expected.txt" >&2 ||
    fail "the $name probe output differs from $probe/expected.txt"
done

never_panics=no
if grep -Fxq '#![never_panics]' src/rattle_kernel.rt; then
  never_panics=yes
fi
echo "rattle-check: PASS proved=fractal_core never_panics=$never_panics probe=identical"
