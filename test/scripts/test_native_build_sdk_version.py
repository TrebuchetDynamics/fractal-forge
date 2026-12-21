import hashlib
import json
import os
from pathlib import Path
import subprocess

import pytest


ROOT = Path(__file__).resolve().parents[2]


@pytest.fixture
def native_build(tmp_path):
    pin_file = tmp_path / "fdroid/flutter.version"
    pin_file.parent.mkdir()
    pin_file.write_bytes((ROOT / "fdroid/flutter.version").read_bytes())
    pin = pin_file.read_text().strip()

    flutter = tmp_path / ".ci-flutter/bin/flutter"
    flutter.parent.mkdir(parents=True)
    flutter.write_text(
        "#!/usr/bin/env bash\n"
        "printf '%s\\n' \"$*\" >> flutter.log\n"
        "if [[ \"$*\" == '--version --machine' ]]; then\n"
        "  printf '%s\\n' \"$FAKE_FLUTTER_VERSION_JSON\"\n"
        "fi\n"
    )
    flutter.chmod(0o755)

    def git(*args):
        return subprocess.run(
            ["git", *args], cwd=tmp_path, check=True, capture_output=True,
            text=True, timeout=10,
        ).stdout.strip()

    git("init", "-q")
    git("-c", "user.name=SDK Test", "-c", "user.email=sdk-test@example.com",
        "-c", "commit.gpgsign=false", "-c", "core.hooksPath=/dev/null",
        "commit", "--allow-empty", "-qm", "Test release identity")
    environment = dict(
        os.environ, RELEASE_LOCAL_STAGE="1", RELEASE_VERSION="1.1.5",
        RELEASE_BUILD_NUMBER="5", RELEASE_COMMIT=git("rev-parse", "HEAD"),
        RELEASE_ARTIFACT_DIR="release-artifacts",
    )

    def run(framework_version, **overrides):
        result = subprocess.run(
            ["bash", ROOT / "scripts/ci/native-build.sh", "windows"],
            cwd=tmp_path, capture_output=True, text=True, timeout=10,
            env=dict(environment, FAKE_FLUTTER_VERSION_JSON=json.dumps({
                "frameworkVersion": framework_version, "flutterVersion": pin,
            }, indent=2), **overrides),
        )
        log = tmp_path / "flutter.log"
        return result, log.read_text().splitlines() if log.exists() else []

    return pin, run


def test_native_build_rejects_mismatched_cached_sdk(native_build):
    pin, run = native_build
    result, calls = run("0.0.0")

    assert result.returncode != 0
    assert not any(call.startswith(("pub get", "build")) for call in calls), calls
    assert calls == ["--version --machine"]
    assert "0.0.0" in result.stderr
    assert pin in result.stderr
    assert "delete .ci-flutter" in result.stderr


@pytest.mark.parametrize("line_ending", ["\n", "\r\n"], ids=["lf", "crlf"])
def test_native_build_resolves_dependencies_with_matching_cached_sdk(native_build, tmp_path, line_ending):
    pin, run = native_build
    (tmp_path / "fdroid/flutter.version").write_bytes(f"{pin}{line_ending}".encode())
    _, calls = run(pin)

    assert calls[:2] == ["--version --machine", "pub get --enforce-lockfile"]


def test_native_build_rejects_wrong_commit_before_flutter(native_build):
    pin, run = native_build
    result, calls = run(pin, RELEASE_COMMIT="f" * 40)
    assert result.returncode == 1
    assert "identity mismatch" in result.stderr
    assert not calls


def test_native_package_binds_flutter_and_provenance_to_release_identity(native_build, tmp_path):
    pin, run = native_build
    (tmp_path / "build/windows/x64/runner/Release").mkdir(parents=True)
    archive_tool = tmp_path / ".ci-flutter/bin/7z"
    archive_tool.write_text('#!/bin/sh\nprintf fixture > "$3"\n')
    archive_tool.chmod(0o755)
    result, calls = run(pin, RELEASE_VERSION="1.2.3", RELEASE_BUILD_NUMBER="142")
    assert result.returncode == 0, result.stderr
    commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=tmp_path, text=True, timeout=5).strip()
    build, = [call.split() for call in calls if call.startswith("build windows ")]
    assert {"--build-name=1.2.3", "--build-number=142", f"--dart-define=RELEASE_COMMIT={commit}"} <= set(build)
    archive = tmp_path / "release-artifacts/fractal-forge-windows-x64.zip"
    receipt = dict(line.split("=", 1) for line in Path(f"{archive}.provenance").read_text().splitlines())
    assert receipt == {"version": "1.2.3", "build_number": "142", "commit": commit,
                       "sha256": hashlib.sha256(archive.read_bytes()).hexdigest()}
