import os
from pathlib import Path
import shutil
import subprocess

import pytest


PLUGIN = Path("packages/fractal_engine_bridge")
SOURCE = Path(__file__).resolve().parents[2] / PLUGIN
REGISTRY = "--remap-path-prefix=/fake/cargo=/cargo"
STDLIB = "--remap-path-prefix=/fake/sysroot/lib/rustlib/src/rust=/rustc/0123abcd"


@pytest.fixture
def toolchain(tmp_path):
    rust = tmp_path / "rust"
    rust.mkdir()
    for name in ("Cargo.toml", "Cargo.lock", "rust-toolchain.toml"):
        (rust / name).touch()
    tools = tmp_path / "bin"
    tools.mkdir()
    (tools / "rustc").write_text('''#!/bin/bash
[[ $PWD == "$ROOT/rust" ]] || exit 1
case "$*" in
  '--print sysroot') echo /fake/sysroot ;;
  -vV) printf 'rustc 1.95.0\\ncommit-hash: 0123abcd\\nhost: fake\\n' ;;
  *) exit 1 ;;
esac
''')
    (tools / "cargo").write_text('''#!/bin/bash
set -eu
[[ $1 != fetch ]] || exit 0
[[ $1 == build ]]
printf '%s' "${CARGO_ENCODED_RUSTFLAGS-}" > "$ROOT/flags"
profile=debug target=
while (( $# )); do
  case $1 in
    --target-dir) output=$2 ;;
    --target) target=$2 ;;
    --release) profile=release ;;
  esac
  shift
done
mkdir -p "$output/$target/$profile"
touch "$output/$target/$profile/libfractal_bridge.so"
''')
    for tool in tools.iterdir():
        tool.chmod(0o755)
    plugin = tmp_path / PLUGIN
    shutil.copytree(SOURCE / "linux", plugin / "linux")
    shutil.copy(SOURCE / "release_rustflags.sh", plugin)
    env = dict(os.environ, ROOT=str(tmp_path), PATH=f"{tools}:{os.environ['PATH']}",
               CARGO_HOME="/fake/cargo", RUSTFLAGS="-C opt-level=2")
    env.pop("CARGO_ENCODED_RUSTFLAGS", None)
    return env


def android_build(root, env, mode):
    ndk = root / "ndk"
    (ndk / "toolchains/llvm/prebuilt/linux-x86_64/bin").mkdir(parents=True)
    return subprocess.run(
        ["bash", SOURCE / "android/build_rust.sh", root, ndk, mode,
         root / "output", "android-arm64"], cwd=root, env=env,
        capture_output=True, text=True, timeout=10,
    )


@pytest.mark.parametrize("mode", ["release", "profile", "debug"])
def test_android_release_build_maps_the_standard_library_path(tmp_path, toolchain, mode):
    """Android release build maps the standard library path."""
    result = android_build(tmp_path, toolchain, mode)
    assert result.returncode == 0, result.stderr
    flags = (tmp_path / "flags").read_text()
    if mode == "debug":
        assert flags == ""
    else:
        assert flags.split("\x1f") == ["-C", "opt-level=2", REGISTRY, STDLIB]


def test_android_release_requires_rustc(tmp_path, toolchain):
    tools = tmp_path / "bin"
    (tools / "rustc").unlink()
    for name in ("bash", "dirname", "timeout"):
        (tools / name).symlink_to(shutil.which(name))
    toolchain["PATH"] = str(tools)
    result = android_build(tmp_path, toolchain, "release")
    assert result.returncode != 0
    assert "Rust core requires rustc on PATH" in result.stderr


@pytest.mark.parametrize("mode", ["Release", "Profile", "Debug"])
def test_linux_release_build_maps_the_registry_and_standard_library_paths(tmp_path, toolchain, mode):
    """Linux release build maps the registry and standard library paths."""
    config = tmp_path / "flutter/ephemeral/generated_config.cmake"
    config.parent.mkdir(parents=True)
    config.touch()
    (tmp_path / "CMakeLists.txt").write_text(
        "cmake_minimum_required(VERSION 3.18)\n"
        "project(test LANGUAGES NONE)\n"
        f"add_subdirectory({PLUGIN}/linux)\n"
    )
    subprocess.run(["cmake", "-S", ".", "-B", "build", f"-DCMAKE_BUILD_TYPE={mode}"],
                   cwd=tmp_path, env=toolchain, check=True, timeout=15)
    # Flags supplied only at build time must survive, including embedded spaces.
    caller = ["--cfg", 'label="two words"']
    toolchain["CARGO_ENCODED_RUSTFLAGS"] = "\x1f".join(caller)
    subprocess.run(["cmake", "--build", "build"], cwd=tmp_path, env=toolchain,
                   check=True, timeout=15)
    flags = (tmp_path / "flags").read_text().split("\x1f")
    assert flags == caller + ([] if mode == "Debug" else [REGISTRY, STDLIB])
