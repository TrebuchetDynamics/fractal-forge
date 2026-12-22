"""Run the report workflow against local stand-ins, never a real queue."""
import json
import os
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
from threading import Barrier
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
elif args[:2] == ['api','search/issues']:
    rows = json.loads(os.environ.get('GH_LIST','[]'))
    print(json.dumps({'items': rows, 'total_count': len(rows),
                      'incomplete_results': bool(os.environ.get('GH_INCOMPLETE'))}))
elif args[:2] == ['api','repos/TrebuchetDynamics/fractal-forge/issues']:
    if os.environ.get('GH_LIMIT'):
        sys.exit('gh: API rate limit exceeded (HTTP 403)')
    print(json.dumps({'html_url': 'https://github.com/TrebuchetDynamics/fractal-forge/issues/123'}))
    sys.exit(int(os.environ.get('GH_FAIL','0')))
elif args[0] == 'issue':
    sys.exit('GraphQL: API rate limit already exceeded')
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


def test_reference_lookup_overlaps_drafting(checkout, monkeypatch):
    _, _, report = checkout
    draft_issue = runpy.run_path(str(report.parents[1] / "scripts/report-to-orbi.py"))["draft_issue"]
    started = Barrier(2, timeout=5)

    def lookup(captured):
        started.wait()
        return [f"- Reference for {captured['moduleId']}"]

    def suggest(data):
        started.wait()
        return dict(title=json.loads(data)["moduleName"], outcome="Improve detail.",
                    scope="Zoom", acceptance=["Check detail."], verification=["Run tests."])

    monkeypatch.setitem(draft_issue.__globals__, "reference_links", lookup)
    monkeypatch.setitem(draft_issue.__globals__, "suggest_issue", suggest)
    text = draft_issue(report.read_text(), "<!-- test -->")
    assert text.startswith("# Mandelbrot") and "Reference for mandelbrot" in text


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
    _, search, _ = calls()[1]
    assert search[:4] == ["api", "search/issues", "--method", "GET"]
    token = text.split("<!-- ", 1)[1].split(" -->", 1)[0]
    assert f"q=repo:TrebuchetDynamics/fractal-forge is:issue {token} in:body" in search
    _, args, data = calls()[-1]
    assert args == ["api", "repos/TrebuchetDynamics/fractal-forge/issues",
                    "--method", "POST", "--input", "-"]
    payload = json.loads(data)
    assert payload["labels"] == ["ai-ready"]
    assert payload["title"] == "Check Mandelbrot zoom"
    assert "Reviewed outcome." in payload["body"] and not Path(report.parents[1], "bad").exists()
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


def test_report_links_pinned_source_before_similar_names(checkout, tmp_path):
    run, calls, report = checkout
    library = tmp_path / "opensource"
    repo = library / "repos/renderers/example"
    repo.mkdir(parents=True)
    (tmp_path / "git").symlink_to(shutil.which("git"))
    subprocess.run(["git", "init", "-q"], cwd=repo, check=True)
    for name in ["Gyroid.wgsl", "GyroidEcho.ts", "GyroidEcho.png", "random.cpp"]:
        (repo / name).write_text("source text must stay local")
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "-c", "user.name=Test", "-c", "user.email=test@example.org",
                    "commit", "-qm", "source"], cwd=repo, check=True)
    revision = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=repo, text=True).strip()
    (repo / "gyroid_echo.frag").write_text("local only")
    (library / "REPOSITORIES.md").write_text(
        f"| [example/engine](https://github.com/example/engine/tree/{revision}) "
        "| `renderers/example` | standard | MIT | Rendering |\n")
    data = json.loads(report.read_text())
    data.update(moduleId="f0001_gyroid_echo", moduleName="Gyroid Echo")
    report.write_text(json.dumps(data))
    result = run("--submit", report, PI_REPLY="bad response")
    assert result.returncode == 0, result.stderr
    body = json.loads(calls()[-1][2])["body"]
    url = f"https://github.com/example/engine/blob/{revision}/"
    assert body.index(url + "GyroidEcho.ts") < body.index(url + "Gyroid.wgsl")
    assert "Related name" in body and "MIT" in body
    assert "opensource/repos/renderers/example" in body
    assert "gyroid_echo.frag" not in body and "GyroidEcho.png" not in body
    assert "source text" not in body and str(tmp_path) not in body


def test_catalog_comparison_works_without_clone_and_preserves_reviewed_draft(checkout, tmp_path):
    run, calls, report = checkout
    library = tmp_path / "opensource"
    library.mkdir()
    (library / "REPOSITORIES.md").write_text("")
    link = "https://github.com/example/engine/blob/" + "a" * 40 + "/example.frag"
    (library / "MATRIX.md").write_text(
        f"| [example/engine]({link}) | Compare | Shader | [`mandelbrot`](../a.frag) | Inspect |\n"
        f"| [example/engine]({link}.other) | Compare | Other | [`mandelbox`](../b.frag) | Inspect |\n")
    preview = run(report)
    assert preview.returncode == 0, preview.stderr
    assert "Catalog comparison" in preview.stdout and preview.stdout.count(link) == 1
    (library / "MATRIX.md").unlink()
    assert run("--create", report).returncode == 0
    assert link in json.loads(calls()[-1][2])["body"]


def test_ambiguous_write_cannot_be_repeated(checkout):
    run, calls, report = checkout
    assert run(report).returncode == 0
    assert run("--create", report, GH_FAIL="1").returncode != 0
    assert run("--create", report).returncode != 0
    assert sum("POST" in args for _, args, _ in calls()) == 1
    draft, = (report.parent / ".orbi").glob("*.md")
    url = "https://github.com/TrebuchetDynamics/fractal-forge/issues/456"
    recovered = run("--create", report, GH_LIST=json.dumps([{"html_url": url, "body": draft.read_text()}]))
    assert recovered.returncode == 0 and recovered.stdout.strip() == url
    assert sum("POST" in args for _, args, _ in calls()) == 1


def test_incomplete_search_never_creates_an_issue(checkout):
    run, calls, report = checkout
    assert run("--submit", report, GH_INCOMPLETE="1").returncode != 0
    assert not any("POST" in args for _, args, _ in calls())
    assert not list((report.parent / ".orbi").glob("*.url"))


def test_matching_report_without_valid_url_never_creates_a_duplicate(checkout):
    run, calls, report = checkout
    assert run(report).returncode == 0
    draft = report.parent / ".orbi/one.md"
    match = {"body": draft.read_text(), "html_url": None}
    assert run("--submit", report, GH_LIST=json.dumps([match])).returncode != 0
    assert not any("POST" in args for _, args, _ in calls())


def test_explicit_rate_limit_rejection_allows_manual_retry(checkout):
    run, calls, report = checkout
    assert run("--submit", report, GH_LIMIT="1").returncode != 0
    assert sum("POST" in args for _, args, _ in calls()) == 1
    assert run("--submit", report).returncode == 0
    assert run("--submit", report).returncode == 0
    assert sum("POST" in args for _, args, _ in calls()) == 2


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
    # The last draft is visible before the background worker releases its lock.
    run("flock", "-w", "2", ".git/forge-reports.lock", "true")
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
    _, args, data = calls()[-1]
    assert "POST" in args and json.loads(data)["labels"] == ["ai-ready"]
    body = json.loads(data)["body"]
    assert "Check the anchored camera." in body and "1e+25" in body
    assert report.is_file()


def test_submit_can_file_original_when_pi_returns_invalid_output(checkout):
    run, calls, report = checkout
    result = run("--submit", report, PI_REPLY="bad response")
    assert result.returncode == 0, result.stderr
    _, args, data = calls()[-1]
    assert "POST" in args
    payload = json.loads(data)
    assert "Mandelbrot" in payload["title"]
    assert "NEEDS DEEP ZOOM IMPLEMENTATION" in payload["body"] and "type=mandelbrot" in payload["body"]


def test_submit_never_repeats_an_unconfirmed_create(checkout):
    run, calls, report = checkout
    assert run("--submit", report, GH_FAIL="1").returncode != 0
    assert run("--submit", report).returncode != 0
    assert sum("POST" in args for _, args, _ in calls()) == 1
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
