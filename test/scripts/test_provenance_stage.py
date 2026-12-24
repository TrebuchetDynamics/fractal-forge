"""Exercise the provenance CLI against a disposable two-stage checkout."""

import copy
import hashlib
import json
from pathlib import Path
import runpy
import subprocess
import sys

import pytest


TOOL = Path(__file__).resolve().parents[2] / "tool/provenance_stage.py"
STAGES = Path("migration/oracles/visual-presentation")
TABLE = Path("test/migration/support/visual_presentation_evolution.dart")
BASE = "a" * 40
MAPS = ("modules", "parameters", "presets", "capabilities", "shader-contracts",
        "state-replay", "precision-replay", "param-interpolation", "physical-events",
        "randomization", "reference")
SHARED = TOOL.parents[1] / "test/fixtures/visual_binding_changes.json"
SDK = {
    f"{prefix}/example.dart": "b" * 64
    for prefix in ("flutter", "flutter-sdk", "flutter-test", "dart-sdk")
}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def canonical(value, depth=0):
    # Encode structure independently of the CLI's JSON encoder settings.
    pad = "  " * depth
    if isinstance(value, dict) and value:
        rows = [
            f"{pad}  {canonical(key)}: {canonical(value[key], depth + 1)}"
            for key in sorted(value)
        ]
        return "{\n" + ",\n".join(rows) + f"\n{pad}}}"
    if isinstance(value, list) and value:
        rows = [f"{pad}  {canonical(item, depth + 1)}" for item in value]
        return "[\n" + ",\n".join(rows) + f"\n{pad}]"
    return json.dumps(value, ensure_ascii=False)


def seal(stage):
    payload = {k: v for k, v in stage.items()
               if k not in ("schema", "task", "base_revision", "candidate_identity")}
    stage["candidate_identity"] = digest((canonical(payload) + "\n").encode())
    return stage


def full(task, before, after, **extra):
    return seal({
        "schema": 1, "task": task, "base_revision": BASE,
        "binding_maps": {name: {"before": before[name], "after": after[name]} for name in MAPS},
        "semantic_deltas": {}, "compiled_artifacts": [], **extra,
    })


@pytest.fixture
def checkout(tmp_path):
    (tmp_path / STAGES / "archived-candidates").mkdir(parents=True)
    (tmp_path / STAGES / "archived-candidates/ignored.json").write_text("not JSON")
    (tmp_path / TABLE).parent.mkdir(parents=True)
    (tmp_path / TABLE).write_text(
        "const maintenanceStages = <MaintenanceStage>[\n"
        "  MaintenanceStage('TERMINAL', ['a.txt']),\n"
        "];\n\nconst otherList = [\n];\n"
    )
    for name in ("a.txt", "b.txt", "fixture.dart"):
        (tmp_path / name).write_text("original\n")
    current = {
        **{name: SDK for name in MAPS},
        "modules": {"a.txt": digest(b"original\n"), **SDK},
        "reference": {
            str(path): digest((tmp_path / path).read_bytes())
            for path in ("a.txt", "b.txt", "fixture.dart", TABLE)
        },
    }
    middle = {**current, "modules": {**current["modules"], "a.txt": "c" * 64}}
    start = {**middle, "reference": {**middle["reference"], "a.txt": "d" * 64}}
    # The alphabetically first file is last in the chain; neither map alone
    # suffices to order the stages (each has an unchanged map).
    for filename, task, before, after in (
        ("z-first.json", "FIRST", start, middle),
        ("a-terminal.json", "TERMINAL", middle, current),
    ):
        (tmp_path / STAGES / filename).write_text(json.dumps(full(task, before, after)))
    return tmp_path


def run(root, *args):
    return subprocess.run(
        [sys.executable, str(TOOL), *args], cwd=root,
        capture_output=True, text=True, timeout=10,
    )


def test_check_reports_changed_and_missing(checkout):
    result = run(checkout, "check")
    assert (result.returncode, result.stdout, result.stderr) == (0, "", "")

    (checkout / "b.txt").unlink()
    (checkout / "a.txt").write_text("changed\n")
    result = run(checkout, "check")
    assert (result.returncode, result.stdout, result.stderr) == (1, "a.txt\nb.txt\n", "")


def test_add_writes_a_valid_stage(checkout):
    (checkout / "a.txt").write_text("changed\n")
    result = run(checkout, "add", "FIXTURE-1", "--base", BASE)
    assert result.returncode == 0, result.stderr
    directory = checkout / STAGES
    predecessor = json.loads((directory / "a-terminal.json").read_text())
    raw = (directory / "fixture-1.json").read_bytes()
    stage = json.loads(raw)
    before = {
        name: entry["after"] for name, entry in predecessor["binding_maps"].items()
    }
    table = (checkout / TABLE).read_text()
    assert "MaintenanceStage('FIXTURE-1', [" in table.split("];", 1)[0]
    assert "'a.txt'" in table and f"'{TABLE}'" in table
    expected_maps = {
        name: {"before": hashes, "after": {
            path: digest((checkout / path).read_bytes())
            if path in ("a.txt", str(TABLE)) else old
            for path, old in hashes.items()
        }}
        for name, hashes in before.items()
    }
    identity = {
        "binding_maps": expected_maps, "semantic_deltas": {}, "compiled_artifacts": [],
    }
    assert stage == {
        "schema": 2, "task": "FIXTURE-1", "base_revision": BASE,
        "parent_identity": predecessor["candidate_identity"],
        "semantic_deltas": {}, "compiled_artifacts": [],
        "binding_changes": [
            {"map": name, "path": path, "before": before[name][path],
             "after": digest((checkout / path).read_bytes())}
            for name, path in [("modules", "a.txt"), ("reference", "a.txt"),
                               ("reference", str(TABLE))]
        ],
        "candidate_identity": digest((canonical(identity) + "\n").encode()),
    }
    assert raw == (canonical(stage) + "\n").encode()
    result = run(checkout, "check")
    assert (result.returncode, result.stdout, result.stderr) == (0, "", "")


@pytest.mark.parametrize("task,options,change,error", [
    ("FIXTURE-1", ["--base", BASE], False, "no uncovered bound files"),
    ("TERMINAL", ["--base", BASE], True, "already exists"),
    ("FIXTURE-1", [], True, "--base"),
    ("FIXTURE-1", ["--base", "bad"], True, "40 hexadecimal digits"),
])
def test_add_refuses(checkout, task, options, change, error):
    if change:
        (checkout / "a.txt").write_text("changed\n")
    directory = checkout / STAGES
    before = {file.name: file.read_bytes() for file in directory.glob("*.json")}
    table = (checkout / TABLE).read_bytes()
    result = run(checkout, "add", task, *options)
    assert result.returncode != 0
    assert error in result.stderr
    assert {file.name: file.read_bytes() for file in directory.glob("*.json")} == before
    assert (checkout / TABLE).read_bytes() == table


@pytest.mark.parametrize("failure", [OSError, ValueError])
def test_add_rolls_back_when_stage_write_fails(checkout, monkeypatch, capsys, failure):
    (checkout / "a.txt").write_text("changed\n")
    table = (checkout / TABLE).read_bytes()
    output = checkout / STAGES / "fixture-1.json"
    actual_open = Path.open

    def open_path(path, mode="r", *args, **kwargs):
        file = actual_open(path, mode, *args, **kwargs)
        if path.name == output.name and mode == "xb":
            original_write = file.write

            def write_partial(data):
                original_write(data[:10])
                raise failure("simulated write failure")

            file.write = write_partial
        return file

    monkeypatch.chdir(checkout)
    monkeypatch.setattr(Path, "open", open_path)
    monkeypatch.setattr(sys, "argv", [str(TOOL), "add", "FIXTURE-1", "--base", BASE])
    with pytest.raises(SystemExit) as error:
        runpy.run_path(str(TOOL), run_name="__main__")
    assert error.value.code == 2
    assert "simulated write failure" in capsys.readouterr().err
    assert not output.exists()
    assert (checkout / TABLE).read_bytes() == table


def test_partial_policy_write_never_truncates_original(checkout, monkeypatch, capsys):
    (checkout / "a.txt").write_text("changed\n")
    original = (checkout / TABLE).read_bytes()
    write_bytes = Path.write_bytes

    def short_write(path, data):
        # The failure persists: a second in-place write cannot repair the first.
        return write_bytes(path, data[:10])

    monkeypatch.chdir(checkout)
    monkeypatch.setattr(Path, "write_bytes", short_write)
    monkeypatch.setattr(sys, "argv", [str(TOOL), "add", "FAIL", "--base", BASE])
    with pytest.raises(SystemExit) as error:
        runpy.run_path(str(TOOL), run_name="__main__")
    assert error.value.code == 2 and "incomplete write" in capsys.readouterr().err
    assert TABLE.read_bytes() == original
    assert not (STAGES / "fail.json").exists()


def test_add_drops_bindings_only_where_present(checkout):
    (checkout / "a.txt").unlink()
    (checkout / "b.txt").unlink()
    result = run(checkout, "add", "DROP-1", "--base", BASE)
    assert result.returncode != 0
    assert "--drop" in result.stderr
    assert not (checkout / STAGES / "drop-1.json").exists()

    result = run(checkout, "add", "DROP-1", "--base", BASE, "--drop", "a.txt", "b.txt")
    assert result.returncode == 0, result.stderr
    changes = json.loads((checkout / STAGES / "drop-1.json").read_text())["binding_changes"]
    assert [(c["map"], c["path"]) for c in changes if c["after"] is None] == [
        ("modules", "a.txt"), ("reference", "a.txt"), ("reference", "b.txt"),
    ]
    table = (checkout / TABLE).read_text()
    assert "removedBindings: {" in table
    assert "'modules': {'a.txt'}," in table
    assert "'reference': {'a.txt', 'b.txt'}," in table
    assert run(checkout, "check").returncode == 0


@pytest.mark.parametrize("original,updated", [
    ("import 'old.dart';\n", "import 'new.dart';\n"),
    ("import\n  'old.dart';\n", "import\n  'new.dart';\n"),
    ("library; import 'old.dart';\n", "library; import 'new.dart';\n"),
    ("@pragma('fixture') import 'old.dart';\n",
     "@pragma('fixture') import 'new.dart';\n"),
    ("import 'stub.dart'\n    if (dart.library.io) 'old.dart';\n",
     "import 'stub.dart'\n    if (dart.library.io) 'new.dart';\n"),
    ("import 'old.dart';\n", "/*\nimport 'old.dart';\n*/\n"),
])
def test_check_warns_about_import_changes_on_stderr(checkout, original, updated):
    def git(*args):
        return subprocess.run(
            ["git", *args], cwd=checkout, check=True, capture_output=True,
            text=True, timeout=10,
        ).stdout.strip()

    dart = checkout / "fixture.dart"
    dart.write_text(original)
    git("init", "-q")
    git("add", "fixture.dart")
    git("-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid",
        "-c", "commit.gpgSign=false", "-c", "core.hooksPath=/dev/null",
        "commit", "-qm", "fixture base")
    terminal = checkout / STAGES / "a-terminal.json"
    stage = json.loads(terminal.read_text())
    stage["base_revision"] = git("rev-parse", "HEAD")
    stage["binding_maps"]["reference"]["after"]["fixture.dart"] = digest(original.encode())
    terminal.write_text(json.dumps(seal(stage)))

    dart.write_text(original + "// No import change.\n")
    result = run(checkout, "check")
    assert (result.returncode, result.stdout, result.stderr) == (1, "fixture.dart\n", "")

    dart.write_text(updated)
    result = run(checkout, "check")
    assert (result.returncode, result.stdout) == (1, "fixture.dart\n")
    assert "fixture.dart: import lines changed" in result.stderr
    assert "flutter test test/migration" in result.stderr


def test_check_still_reports_drift_when_git_is_unavailable(checkout, monkeypatch):
    (checkout / "fixture.dart").write_text("import 'new.dart';\n")
    monkeypatch.setenv("PATH", str(checkout / "empty-path"))
    result = run(checkout, "check")
    assert (result.returncode, result.stdout) == (1, "fixture.dart\n")
    assert "could not compare import lines" in result.stderr
    assert "flutter test test/migration" in result.stderr


def test_two_appends_only_add_one_file_each(checkout):
    directory = checkout / STAGES
    for task, path in [("SECOND", "a.txt"), ("FIRST-BY-NAME", "b.txt")]:
        prior = {f.name: f.read_bytes() for f in directory.glob("*.json")}
        (checkout / path).write_text(task)
        drift = run(checkout, "check")
        assert (drift.returncode, drift.stdout) == (1, path + "\n")
        result = run(checkout, "add", task, "--base", BASE)
        assert result.returncode == 0, result.stderr
        current = {f.name: f.read_bytes() for f in directory.glob("*.json")}
        patch = json.loads(current.pop(task.lower() + ".json"))
        assert prior == current and patch["schema"] == 2
        assert run(checkout, "check").returncode == 0
        assert "already exists" in run(checkout, "add", task, "--base", BASE).stderr
        assert "no uncovered" in run(checkout, "add", "CLEAN", "--base", BASE).stderr


def test_serialization_failure_leaves_table_and_directory_intact(checkout, monkeypatch, capsys):
    (checkout / "a.txt").write_text("changed")
    original = (checkout / TABLE).read_bytes()
    dumps = json.dumps

    def fail_patch(value, **options):
        if isinstance(value, dict) and value.get("schema") == 2:
            raise ValueError("cannot serialize patch")
        return dumps(value, **options)

    monkeypatch.chdir(checkout)
    monkeypatch.setattr(json, "dumps", fail_patch)
    monkeypatch.setattr(sys, "argv", [str(TOOL), "add", "FAIL", "--base", BASE])
    with pytest.raises(SystemExit) as error:
        runpy.run_path(str(TOOL), run_name="__main__")
    assert error.value.code == 2 and "cannot serialize patch" in capsys.readouterr().err
    assert (checkout / TABLE).read_bytes() == original
    assert not (checkout / STAGES / "fail.json").exists()


def convert(root, stage):
    candidate = root / "draft.json"
    candidate.write_text(json.dumps(stage))
    return run(root, "compact", str(candidate))


def test_zoom_budget_and_constant_size(tmp_path):
    # Use the historical #1095 input as the exact small-change model. Generate
    # a disposable anchor, then grow every map without changing the patch.
    sample = (TOOL.parents[1] / STAGES / "mandelbrot-log-polar-1057.json").read_bytes()
    assert len(sample) == 1_588_492
    directory = tmp_path / STAGES
    directory.mkdir(parents=True)
    sizes = []
    for extra in (0, 100):
        stage = json.loads(sample)
        maps = stage["binding_maps"]
        assert len(maps) == 11
        for edge in ("before", "after"):
            assert sum(len(m[edge]) for m in maps.values()) == 5697
            for m in maps.values():
                m[edge].update({f"extra/{i}": "b" * 64 for i in range(extra)})
        after = {name: m["before"] for name, m in maps.items()}
        before = copy.deepcopy(after)
        before["modules"]["pubspec.yaml"] = "d" * 64
        (directory / "anchor.json").write_text(json.dumps(full("ANCHOR", before, after)))
        result = convert(tmp_path, seal(stage) if extra else stage)
        assert result.returncode == 0, result.stderr
        patch = json.loads(result.stdout)
        assert patch["semantic_deltas"] == stage["semantic_deltas"]
        assert patch["candidate_identity"] == stage["candidate_identity"]
        assert len(patch["binding_changes"]) == 19
        assert len({c["path"] for c in patch["binding_changes"]}) == 3
        sizes.append(len(result.stdout.encode()))
    print(f"#1095: {len(sample)} -> {sizes} bytes")
    assert sizes[0] == sizes[1] <= 16 * 1024


def test_shared_semantic_and_map_specific_chain(tmp_path):
    directory = tmp_path / STAGES
    directory.mkdir(parents=True)
    start = {name: {"common": "1" * 64} for name in MAPS}
    anchor = copy.deepcopy(start)
    anchor["modules"]["common"] = "2" * 64
    (directory / "z.json").write_text(json.dumps(full("START", start, anchor)))
    middle = copy.deepcopy(anchor)
    asset = "test/shaders/sculptural_surface_fixture.frag"
    middle["reference"][asset] = "3" * 64
    semantic = full("VISUAL-RICHNESS-SCULPTURAL-SURFACE", anchor, middle,
                    semantic_deltas={"presets": [{"path": "/payload/records/0/default/view/zoom", "before": 1.0, "after": 2.0}]},
                    compiled_artifacts=[{"asset": asset, "source_sha256": "3" * 64,
                                         "compiled_sha256": "4" * 64, "backend_sha256": "5" * 64}])
    end = copy.deepcopy(middle)
    del end["reference"][asset]
    end["modules"][asset] = "6" * 64
    end["presets"]["common"] = "7" * 64
    patches = []
    for name, stage in [("b", semantic), ("a", full("MOVE", middle, end))]:
        result = convert(tmp_path, stage)
        assert result.returncode == 0, result.stderr
        patches.append(json.loads(result.stdout))
        (directory / f"{name}.json").write_text(result.stdout)
    assert patches == json.loads(SHARED.read_text())
    final = copy.deepcopy(end)
    final["modules"]["common"] = "8" * 64
    (directory / "c.json").write_text(json.dumps(full("END", end, final)))
    drift = run(tmp_path, "check")
    assert (drift.returncode, drift.stdout) == (1, f"common\n{asset}\n")
    # Only the later full stage has this before value for a new draft.
    next_after = copy.deepcopy(final)
    next_after["modules"]["common"] = "9" * 64
    result = convert(tmp_path, full("NEXT", final, next_after))
    assert result.returncode == 0, result.stderr
    assert json.loads(result.stdout)["binding_changes"] == [
        {"map": "modules", "path": "common", "before": "8" * 64, "after": "9" * 64}
    ]


@pytest.mark.parametrize("case,error", [
    ("missing", "parent"), ("wrong", "before"), ("cycle", "cycl"),
    ("fork", "fork"), ("ambiguous", "ambiguous"), ("archive", "parent"),
    ("duplicate", "duplicate"), ("unknown", "map"), ("noop", "no-op"),
    ("hash", "hash"), ("old", "before"), ("stale", "identity"),
    ("disconnected", "adjacency"), ("both", "binding_maps"), ("order", "sorted"),
])
def test_malformed_chain(checkout, case, error):
    (checkout / "a.txt").write_text("changed")
    assert run(checkout, "add", "PATCH", "--base", BASE).returncode == 0
    directory = checkout / STAGES
    file = directory / "patch.json"
    stage = json.loads(file.read_text())
    changes = stage["binding_changes"]
    first = json.loads((directory / "z-first.json").read_text())
    if case == "missing":
        stage.pop("parent_identity")
    elif case == "wrong":
        stage["parent_identity"] = first["candidate_identity"]
    elif case == "cycle":
        stage["parent_identity"] = stage["candidate_identity"]
    elif case == "fork":
        (directory / "sibling.json").write_text(json.dumps({**stage, "task": "SIBLING",
                                                             "candidate_identity": "a" * 64}))
    elif case == "ambiguous":
        (directory / "duplicate.json").write_text(json.dumps({**first, "task": "DUP"}))
    elif case == "archive":
        (directory / "a-terminal.json").rename(directory / "archived-candidates/parent.json")
    elif case == "duplicate":
        changes.insert(0, changes[0])
    elif case == "unknown":
        changes[0]["map"] = "bogus"
    elif case == "noop":
        changes[0]["after"] = changes[0]["before"]
    elif case == "hash":
        changes[0]["after"] = "invalid"
    elif case == "old":
        changes[0]["before"] = None
    elif case == "stale":
        stage["candidate_identity"] = "f" * 64
    elif case == "disconnected":
        first["binding_maps"]["reference"]["after"]["a.txt"] = "f" * 64
        (directory / "z-first.json").write_text(json.dumps(seal(first)))
    elif case == "both":
        stage["binding_maps"] = {}
    elif case == "order":
        changes.reverse()
    file.write_text(json.dumps(stage))
    result = run(checkout, "check")
    assert result.returncode == 2 and error in result.stderr, result.stderr


def test_compact_refuses_to_close_a_bundle_cycle(checkout):
    terminal = json.loads((checkout / STAGES / "a-terminal.json").read_text())
    maps = terminal["binding_maps"]
    before = {name: record["after"] for name, record in maps.items()}
    after = {name: record["before"] for name, record in maps.items()}
    result = convert(checkout, full("BACK", before, after))
    assert result.returncode == 2 and not result.stdout and "cycl" in result.stderr


def test_compact_refuses_active_duplicate_stale_and_nonadjacent(checkout):
    path = checkout / STAGES / "a-terminal.json"
    stage = json.loads(path.read_text())
    assert "outside" in run(checkout, "compact", str(path)).stderr
    assert "already exists" in convert(checkout, stage).stderr
    stage["task"] = "NEW"
    assert "terminal" in convert(checkout, stage).stderr
    for m in stage["binding_maps"].values():
        m["before"] = m["after"].copy()
    stage["binding_maps"]["modules"]["after"]["a.txt"] = "e" * 64
    result = convert(checkout, stage)
    assert result.returncode == 2 and not result.stdout and "identity" in result.stderr
    stage["module_semantics_test_binding"] = {"before": "1" * 64, "after": "2" * 64}
    assert json.loads(convert(checkout, seal(stage)).stdout)["module_semantics_test_binding"] == stage["module_semantics_test_binding"]


@pytest.mark.parametrize("case,error", [("shape", "binding_maps"), ("stale", "identity"),
                                        ("json", "delimiter"), ("duplicate", "duplicate")])
def test_malformed_input_is_not_published(checkout, case, error):
    source = checkout / STAGES / "a-terminal.json"
    stage = json.loads(source.read_text())
    stage["task"] = "NEW"
    if case == "shape":
        stage["binding_maps"] = []
    if case == "stale":
        stage["compiled_artifacts"] = [{}]
    draft = checkout / "new.json"
    text = json.dumps(stage)
    if case == "json":
        text = text[:-1]
    if case == "duplicate":
        text = '{"schema":1,' + text[1:]
    draft.write_text(text)
    result = run(checkout, "compact", str(draft))
    assert result.returncode == 2 and not result.stdout and error in result.stderr, result.stderr
    assert draft.read_text() == text
