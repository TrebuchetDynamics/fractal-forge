"""Run the report workflow against local stand-ins, never a real queue."""
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

import pytest


@pytest.fixture
def checkout(tmp_path):
    script = tmp_path / "scripts/report-to-orbi.py"
    script.parent.mkdir()
    shutil.copy(Path(__file__).parents[2] / "scripts" / script.name, script)
    inbox = tmp_path / "issues"
    inbox.mkdir()
    report = inbox / "one.json"
    report.write_text(json.dumps({
        "moduleId": "mandelbrot", "moduleName": "Mandelbrot",
        "tags": ["NEEDS DEEP ZOOM IMPLEMENTATION"], "notes": "Inspect ``` and $(touch bad)",
        "shareUrl": "https://fractal.trebuchetdynamics.com/view?type=mandelbrot",
        "params": {"iterations": 246}, "view": {"zoom": 1e25},
        "visualState": {"glowEnabled": False},
    }))
    (inbox / "fixed").mkdir()
    (inbox / "fixed/old.json").write_text("{}")
    for tool in ["pi-bolt", "gh"]:
        path = tmp_path / tool
        path.write_text("""#!/usr/bin/python3
import json, sys, os
from pathlib import Path
args = sys.argv[1:]
tool = Path(sys.argv[0]).name
with open('calls','a') as log:
    log.write(json.dumps([tool, args, sys.stdin.read()]) + '\\n')
if tool == 'pi-bolt':
    print(os.environ.get('PI_REPLY', json.dumps({
        'title': 'Check Mandelbrot zoom', 'outcome': 'Show detail.',
        'scope': 'Check the anchored camera.', 'acceptance': ['Keep the center stable.'],
        'verification': ['Compare two zoom levels.']
    })))
elif args[:2] == ['issue','list']:
    print(os.environ.get('GH_LIST','[]'))
elif args[:2] == ['issue','create']:
    print('https://github.com/TrebuchetDynamics/fractal-forge/issues/123')
    sys.exit(int(os.environ.get('GH_FAIL','0')))
else:
    sys.exit(3)
""")
        path.chmod(0o755)

    def run(*args, **env):
        return subprocess.run(
            [sys.executable, script, *args], cwd=tmp_path, text=True,
            capture_output=True, timeout=10, env={**os.environ, "PATH": str(tmp_path), **env},
        )

    def calls():
        return [json.loads(line) for line in (tmp_path / "calls").read_text().splitlines()]

    return run, calls, report


def test_preview_then_dispatch_exact_reviewed_issue_once(checkout):
    run, calls, report = checkout
    result = run()
    assert result.returncode == 0, result.stderr
    [(name, args, data)] = calls()
    assert name == "pi-bolt" and "--no-tools" in args and "--no-session" in args
    assert "NEEDS DEEP ZOOM IMPLEMENTATION" in data
    draft, = (report.parent / ".orbi").glob("*.md")
    text = draft.read_text()
    assert "## Acceptance" in text and "## Verification" in text
    assert "1e+25" in text and "glowEnabled" in text and "246" in text
    assert "type=mandelbrot" in text and "NEEDS DEEP ZOOM IMPLEMENTATION" in text
    draft.write_text(text.replace("Show detail.", "Reviewed outcome."))
    result = run("--create", report)
    assert result.returncode == 0, result.stderr
    assert "/issues/123" in result.stdout
    assert [name for name, _, _ in calls()] == ["pi-bolt", "gh", "gh"]
    _, args, body = calls()[-1]
    assert args[:2] == ["issue", "create"]
    assert args[args.index("--label") + 1] == "ai-ready"
    assert args[args.index("--repo") + 1] == "TrebuchetDynamics/fractal-forge"
    assert args[args.index("--title") + 1] == "Check Mandelbrot zoom"
    assert "Reviewed outcome." in body and not Path(report.parents[1], "bad").exists()
    assert run("--create", report).returncode == 0
    assert len(calls()) == 3 and report.is_file()


def test_reject_fixed_missing_stale_or_malformed_input(checkout):
    run, calls, report = checkout
    assert run(report.parent / "fixed/old.json").returncode != 0
    assert run("--create", report).returncode != 0
    assert run(report, PI_REPLY="not a draft").returncode != 0
    assert run(report).returncode == 0
    report.write_text(report.read_text().replace("246", "247"))
    assert run("--create", report).returncode != 0
    report.write_text("{}")
    assert run(report).returncode != 0
    assert [name for name, _, _ in calls()] == ["pi-bolt", "pi-bolt"]


def test_ambiguous_write_cannot_be_repeated(checkout):
    run, calls, report = checkout
    assert run(report).returncode == 0
    assert run("--create", report, GH_FAIL="1").returncode != 0
    assert run("--create", report).returncode != 0
    assert sum(args[:2] == ["issue", "create"] for _, args, _ in calls()) == 1
    draft, = (report.parent / ".orbi").glob("*.md")
    url = "https://github.com/TrebuchetDynamics/fractal-forge/issues/456"
    recovered = run("--create", report, GH_LIST=json.dumps([{"url": url, "body": draft.read_text()}]))
    assert recovered.returncode == 0 and recovered.stdout.strip() == url
    assert sum(args[:2] == ["issue", "create"] for _, args, _ in calls()) == 1


@pytest.fixture
def hook_repo(checkout, tmp_path):
    _, calls, old = checkout
    for name in ("report-hooks.sh", "report-hook"):
        shutil.copy(Path(__file__).parents[2] / "scripts" / name, tmp_path / "scripts")
    (tmp_path / ".gitignore").write_text("/issues/*.json\n/issues/.orbi/\n")
    env = {**os.environ, "PATH": f"{tmp_path}:/usr/bin:/bin", "GIT_CONFIG_GLOBAL": "/dev/null",
           "GIT_CONFIG_NOSYSTEM": "1"}

    def run(*args, check=True, **extra):
        return subprocess.run(args, cwd=tmp_path, env={**env, **extra}, text=True,
                              check=check, capture_output=True, timeout=10)

    run("git", "init", "-q", "-b", "main")
    run("git", "config", "user.name", "Local test")
    run("git", "config", "user.email", "test@example.org")
    run("git", "add", ".gitignore")
    run("git", "commit", "-qm", "base")
    run("git", "init", "-q", "--bare", "-b", "main", "remote.git")
    run("git", "remote", "add", "origin", str(tmp_path / "remote.git"))
    run("git", "push", "-u", "origin", "main")

    def new_report(name):
        path = old.with_name(name + ".json")
        path.write_text(old.read_text().replace("Inspect", name))
        return old.parent / ".orbi" / (name + ".md")

    def wait_for(path, text):
        for _ in range(200):
            if path.exists() and text in path.read_text():
                return
            time.sleep(0.025)
        pytest.fail(f"Missing {text!r} in {path}")

    return run, calls, new_report, wait_for


def test_git_push_and_pull_draft_only_new_reports(hook_repo, tmp_path):
    run, calls, new_report, wait_for = hook_repo
    run("./scripts/report-hooks.sh", "install")
    first = new_report("push one")
    second = new_report("push-two")
    run("./scripts/report-hooks.sh", "install")
    run("git", "push")
    wait_for(first, "## Verification")
    wait_for(second, "## Verification")
    first.write_text("edited draft")
    third = new_report("pull")
    run("git", "pull")
    wait_for(third, "## Verification")
    assert first.read_text() == "edited draft"
    assert not (first.parent / "one.md").exists()
    assert [tool for tool, _, _ in calls()] == ["pi-bolt"] * 3
    run("./scripts/report-hooks.sh", "remove")
    for name in ("pre-push", "reference-transaction"):
        assert not (tmp_path / ".git/hooks" / name).is_symlink()


@pytest.mark.parametrize("mode", ["--rebase", "--ff-only"])
def test_pull_and_failed_draft_retry(hook_repo, tmp_path, mode):
    run, calls, new_report, wait_for = hook_repo
    run("./scripts/report-hooks.sh", "install")
    run("git", "clone", "-q", "remote.git", "peer")
    run("git", "-C", "peer", "-c", "user.name=Test", "-c", "user.email=test@example.org",
        "commit", "--allow-empty", "-qm", "remote")
    run("git", "-C", "peer", "push")
    draft = new_report("retry")
    if mode == "--rebase":
        run("git", "fetch")
        run("git", "commit", "--allow-empty", "-qm", "local")
        assert not (tmp_path / ".git/forge-reports.lock").exists()
    run("git", "pull", mode, PI_REPLY="bad draft")
    wait_for(draft.parent / "hooks.log", "report-to-orbi:")
    run("flock", "-w", "2", ".git/forge-reports.lock", "true")
    assert not draft.exists()
    run("git", "push")
    wait_for(draft, "## Verification")
    assert [tool for tool, _, _ in calls()] == ["pi-bolt"] * 2


def test_linked_worktree_push_skips_main_checkout(hook_repo, tmp_path):
    run, _, new_report, _ = hook_repo
    run("./scripts/report-hooks.sh", "install")
    new_report("main-only")
    run("git", "worktree", "add", "--detach", ".worktrees/other")
    run("git", "-C", ".worktrees/other", "push", "origin", "HEAD:refs/heads/other")
    assert not (tmp_path / ".git/forge-reports.lock").exists()
    assert not (tmp_path / "calls").exists()


def test_hook_install_respects_custom_hooks(hook_repo, tmp_path):
    run, *_ = hook_repo
    custom = tmp_path / ".git/hooks/reference-transaction"
    custom.write_text("custom hook")
    assert run("./scripts/report-hooks.sh", "install", check=False).returncode != 0
    assert custom.read_text() == "custom hook"
    assert not (custom.parent / "pre-push").exists()


def test_submit_creates_exact_report_and_returns_only_issue_url(checkout):
    run, calls, report = checkout
    assert run("--submit").returncode != 0
    assert run("--submit", "--create", report).returncode != 0
    for _ in range(2):
        result = run("--submit", report)
        assert result.returncode == 0, result.stderr
        assert result.stdout.strip() == "https://github.com/TrebuchetDynamics/fractal-forge/issues/123"
    assert [name for name, _, _ in calls()] == ["pi-bolt", "gh", "gh"]
    _, args, body = calls()[-1]
    assert args[:2] == ["issue", "create"] and "ai-ready" in args
    assert "Check the anchored camera." in body and "1e+25" in body
    assert report.is_file()


def test_submit_can_file_original_when_pi_returns_invalid_output(checkout):
    run, calls, report = checkout
    result = run("--submit", report, PI_REPLY="bad response")
    assert result.returncode == 0, result.stderr
    _, args, body = calls()[-1]
    assert args[:2] == ["issue", "create"]
    assert "Mandelbrot" in args[args.index("--title")+1]
    assert "NEEDS DEEP ZOOM IMPLEMENTATION" in body and "type=mandelbrot" in body


def test_submit_never_repeats_an_unconfirmed_create(checkout):
    run, calls, report = checkout
    assert run("--submit", report, GH_FAIL="1").returncode != 0
    assert run("--submit", report).returncode != 0
    assert sum(args[:2] == ["issue", "create"] for _, args, _ in calls()) == 1
    assert report.exists()


def test_app_publication_requires_explicit_install(hook_repo, tmp_path):
    run, calls, new_report, _ = hook_repo
    marker = tmp_path / ".git/forge-publish-reports"
    run("./scripts/report-hooks.sh", "install")
    assert not marker.exists()
    run("./scripts/report-hooks.sh", "install", "--publish")
    assert marker.is_file()
    draft = new_report("selected")
    result = run("/usr/bin/python3", "-I", ".git/forge-report-to-orbi.py", "--submit",
                 "issues/selected.json")
    assert result.stdout.strip().endswith("/issues/123")
    assert draft.exists()
    assert not (draft.parent / "one.md").exists()
    assert [call[0] for call in calls()] == ["pi-bolt", "gh", "gh"]
    run("./scripts/report-hooks.sh", "remove")
    assert not marker.exists()
