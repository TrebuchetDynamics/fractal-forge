"""Keep current setup/queue entry points aligned without banning historical evidence."""
from pathlib import Path
import re

import pytest

ROOT = Path(__file__).resolve().parents[2]
PIN = (ROOT / "fdroid/flutter.version").read_text().strip()
SETUP_DOC = "CONTRIBUTING.md"
GATE = "CONTRIBUTING.md#common-offline-integration-gate"
RUNBOOK = "docs/engineering/runbook.md"
PIPELINE = "docs/engineering/release/PIPELINE.md"


def section(path, title):
    text = (ROOT / path).read_text()
    heading = re.search(rf"^(#+) {re.escape(title)}$", text, re.M)
    assert heading, f"{path}: missing {title}"
    rest = text[heading.end():]
    end = re.search(rf"^#{{1,{len(heading[1])}}} ", rest, re.M)
    return rest[:end.start()] if end else rest


SETUP = section(SETUP_DOC, "Common offline integration gate")


@pytest.mark.parametrize("path", ["README.md", "CONTRIBUTING.md"])
def test_current_prerequisites_follow_repository_toolchain(path):
    if path == "README.md":
        build = section(path, "Build from source")
        current = build.split("```", 1)[0]
        assert f"Flutter {PIN}" in current
        blocks = re.findall(r"```bash\n(.*?)```", build, re.S)
        assert len(blocks) == 1
        assert blocks[0].splitlines() == [
            f"git clone --branch {PIN} https://github.com/flutter/flutter.git flutter-{PIN}",
            f'export PATH="$PWD/flutter-{PIN}/bin:$PATH"',
            "git clone https://github.com/TrebuchetDynamics/fractal-forge.git",
            "cd fractal-forge",
            "flutter pub get",
            "flutter run -d chrome",
        ]
        assert "--offline" not in build
    else:
        current = section(path, "Prerequisites").split("```", 1)[0]
        assert "fdroid/flutter.version" in current
        assert "(#common-offline-integration-gate)" in current
    assert all(v == PIN for v in re.findall(r"Flutter(?: SDK)? (\d+\.\d+\.\d+)", current))
    dart = re.search(r"Dart (\d+\.\d+\.\d+)", SETUP)[1]
    assert all(v == dart for v in re.findall(r"Dart (\d+\.\d+\.\d+)", current))
    assert "bundled" in current.lower() or "included with Flutter" in current


def test_active_sdk_examples_use_existing_process_local_cache():
    for title in ("Official Dart Flutter MCP workflow", "Owned Linux runtime with reserved ports"):
        current = section(RUNBOOK, title)
        assert GATE in current
        blocks = re.findall(r"```sh\n(.*?)```", current, re.S)
        recipes = [block for block in blocks if "FLUTTER_ROOT=" in block]
        assert recipes, f"{title}: missing process-local SDK selection"
        for recipe in recipes:
            assert re.findall(r'FLUTTER_ROOT="\$AUTOWORK_CACHE/flutter-([^"\n]+)"', recipe) == [PIN]
            assert 'AUTOWORK_CACHE="${AUTOWORK_CACHE:-$(git rev-parse --path-format=absolute --git-common-dir)/autowork-execution/cache}"' in recipe
            assert 'export PUB_CACHE="$AUTOWORK_CACHE/pub-cache"' in recipe
            assert recipe.index("export FLUTTER_ROOT=") < recipe.index("export PATH=")
            assert 'export PATH="$FLUTTER_ROOT/bin:/usr/bin:$PATH"' in recipe
            assert 'test -x "$FLUTTER_ROOT/bin/flutter"' in recipe
            assert 'test -d "$PUB_CACHE"' in recipe
            assert recipe.lstrip().startswith("(") and recipe.rstrip().endswith(")")


def test_current_mcp_guidance_does_not_mutate_a_shared_sdk():
    current = section(RUNBOOK, "Official Dart Flutter MCP workflow")
    assert not re.search(r"git[^\n`]*(?:checkout|switch|reset|pull)\b", current)
    assert not re.search(r"/home/[^\s`]+/flutter\b", current)
    assert not re.search(r"Do not provision a private SDK", current, re.I)


def test_current_queue_links_resolve_to_task_store():
    for path, title in (
        ("docs/README.md", "Queues and history"),
        (RUNBOOK, "Queue and retained-check handoff"),
    ):
        current = section(path, title)
        links = re.findall(r"\[[^\]]+\]\(([^)]+)\)", current)
        queue_links = [link for link in links if re.search(r"(?:tasks/|TODO\.md|goals\.json)", link)]
        assert queue_links, f"{path}: {title} lacks a current queue link"
        for link in queue_links:
            target = ((ROOT / path).parent / link.split("#", 1)[0]).resolve()
            assert target.exists(), f"{path}: broken queue link {link}"
            assert target.is_relative_to(ROOT / "tasks"), link
    handoff = section(RUNBOOK, "Queue and retained-check handoff")
    assert "tasks/items/" in handoff and "tasks/goals/" in handoff
    assert "authoritative" in handoff.lower()


def test_release_procedure_uses_root_launcher():
    assert (ROOT / "release.sh").is_file()
    assert "`./release.sh`" in (ROOT / PIPELINE).read_text()


RELEASE_SETUP = [
    RUNBOOK,
    "docs/engineering/release/MULTIPLATFORM.md",
    "docs/engineering/release/FDROID.md",
    "docs/store_listing/PLAY_UPLOAD_CHECKLIST.md",
    "docs/store_listing/UPLOAD_CHECKLIST.md",
]


@pytest.mark.parametrize("path", [PIPELINE, *RELEASE_SETUP])
def test_release_setup_links_to_common_offline_gate(path):
    doc = ROOT / path
    links = re.findall(r"\]\(([^)]*CONTRIBUTING\.md)#common-offline-integration-gate\)", doc.read_text())
    assert any((doc.parent / link).resolve() == ROOT / SETUP_DOC for link in links), path


@pytest.mark.parametrize("path", [
    *RELEASE_SETUP, "docs/planning/PRODUCT_REQUIREMENTS.md", "scripts/AGENTS.md",
    "docs/engineering/test-plan.md", "docs/engineering/release/QUALIFICATION_ADAPTER_REPAIR.md",
])
def test_release_guidance_points_to_root_launcher_and_procedure(path):
    doc = ROOT / path
    current = doc.read_text()
    assert "`./release.sh`" in current
    links = re.findall(r"\]\(([^)]*PIPELINE\.md)#[^)]+\)", current)
    assert any((doc.parent / link).resolve() == ROOT / PIPELINE for link in links), path


def test_testing_requirements_distinguish_local_and_reserved_port_integration():
    current = section(SETUP_DOC, "Testing requirements")
    assert "fdroid/flutter.version" in current
    assert "common-offline-integration-gate" in current
    assert "scripts/run-native-integration.sh" in current
    assert "AUTOWORK_PORT_BASE" in current and "TMPDIR" in current
    assert "local" in current.lower() and "qualification" in current.lower()


def test_physical_android_deferral_is_reachable_from_testing_and_release_guidance():
    plan = ROOT / "docs/engineering/test-plan.md"
    rule = section(plan, "Physical Android testing")
    assert "DEFERRED / NOT_CHECKED" in rule
    assert "owner explicitly resumes" in rule
    assert "#558" in rule and "#1176" in rule
    assert "testing/waydroid-headless.md#working-android-test-sequence" in rule
    assert "release/ANDROID_GATE_SAFETY.md" in rule
    for path in (
        SETUP_DOC, RUNBOOK, "docs/planning/BLOCKERS.md",
        "docs/engineering/development/DEVELOPMENT.md",
        "docs/engineering/rendering/cpu_vs_gpu_rendering.md",
        "docs/engineering/validation/GPU_EMULATOR_FIX.md",
        "docs/engineering/validation/gpu_emulator_validation.md",
        "docs/engineering/release/FDROID.md",
    ):
        doc = ROOT / path
        links = re.findall(r"\]\(([^)]+)#physical-android-testing\)", doc.read_text())
        assert any((doc.parent / link).resolve() == plan for link in links), path

    template = section(".github/PULL_REQUEST_TEMPLATE.md", "Testing done")
    assert "physical Android" in template and "DEFERRED / NOT_CHECKED" in template


def test_waydroid_current_recipe_uses_pin_without_rewriting_dated_evidence():
    current = section("docs/engineering/testing/waydroid-headless.md", "4. Run the selected candidate's tests")
    assert "fdroid/flutter.version" in current
    assert GATE in current
    assert "3.44.6" not in current
    evidence = (ROOT / "docs/engineering/testing/waydroid-export-verification.md").read_text()
    assert "Historical device runs" in evidence and "2026-10-24" in evidence
    assert "3.44.6/Dart 3.12.2" in evidence
    assert "fdroid/flutter.version" in evidence
