#!/usr/bin/env python3
"""Check, append or compact visual presentation stages from the repo root."""

import argparse
from decimal import Decimal
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory


STAGE_DIR = Path("migration/oracles/visual-presentation")
TABLE = Path("test/migration/support/visual_presentation_evolution.dart")
TABLE_START = "const maintenanceStages = <MaintenanceStage>[\n"
SDK_PREFIXES = ("flutter/", "flutter-sdk/", "flutter-test/", "dart-sdk/")
MAPS = {"modules", "parameters", "presets", "capabilities", "shader-contracts",
        "state-replay", "precision-replay", "param-interpolation", "physical-events",
        "randomization", "reference"}
HASH = re.compile(r"[a-f0-9]{64}")
HEADER = {"schema", "task", "base_revision", "candidate_identity"}


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def canonical_json(value):
    text = json.dumps(value, ensure_ascii=False, indent=2, sort_keys=True, allow_nan=False)
    # Match Dart double.toString for semantic numbers. In indented JSON a
    # numeric token ends its line (possibly with a comma); strings never do.

    def dart_number(match):
        number, exponent = match.groups()
        power = int(exponent)
        if -6 <= power < 21:
            fixed = format(Decimal(match[0]), "f")
            return fixed if "." in fixed else fixed + ".0"
        return f"{number}e{power:+d}"

    if "e-0" in text or "e+" in text:
        text = re.sub(r"(-?\d+(?:\.\d+)?)e([+-]\d+)(?=,?$)", dart_number, text, flags=re.M)
    return (text + "\n").encode()


def candidate_identity(stage):
    # Catalog and module-semantics evidence is part of the logical seal too.
    return sha256(canonical_json({k: v for k, v in stage.items() if k not in HEADER}))


def read_stage(path):
    def unique(pairs):
        result = dict(pairs)
        if len(result) != len(pairs):
            raise ValueError(f"{path}: duplicate JSON key")
        return result

    stage = json.loads(path.read_bytes(), object_pairs_hook=unique)
    if not isinstance(stage, dict) or type(stage.get("schema")) is not int or stage["schema"] not in (1, 2):
        raise ValueError(f"{path}: expected schema 1 or 2")
    if (not isinstance(stage.get("task"), str) or not stage["task"]
            or not isinstance(stage.get("base_revision"), str)
            or not re.fullmatch(r"[a-f0-9]{40}", stage["base_revision"])
            or not isinstance(stage.get("candidate_identity"), str)
            or not HASH.fullmatch(stage["candidate_identity"])
            or not isinstance(stage.get("semantic_deltas"), dict)
            or not isinstance(stage.get("compiled_artifacts"), list)):
        raise ValueError(f"{path}: malformed stage metadata or identity")
    if stage["task"] == "VIEWER-EXPORT-STATE-01":
        raise ValueError(f"{path}: archived candidate is not active")
    return stage


def bundle(stage, edge):
    return {name: record[edge] for name, record in stage["binding_maps"].items()}


def validate_full(stage):
    maps = stage.get("binding_maps")
    if (stage["schema"] != 1 or "binding_changes" in stage or "parent_identity" in stage
            or not isinstance(maps, dict) or maps.keys() != MAPS):
        raise ValueError(f"{stage['task']}: expected full schema 1 binding_maps inventory")
    for name, record in maps.items():
        if not isinstance(record, dict) or record.keys() != {"before", "after"}:
            raise ValueError(f"{name}: expected before and after maps")
        for bindings in record.values():
            if not isinstance(bindings, dict) or not bindings or not all(
                    isinstance(v, str) and HASH.fullmatch(v) for v in bindings.values()):
                raise ValueError(f"{name}: malformed binding hash or empty map")
    if stage["candidate_identity"] != candidate_identity(stage):
        raise ValueError(f"{stage['task']}: stale candidate identity")


def expand(patch, parent):
    stage = patch.copy()
    if "binding_maps" in stage or stage.pop("parent_identity") != parent["candidate_identity"]:
        raise ValueError(f"{stage['task']}: unexpected binding_maps or wrong parent")
    changes = stage.pop("binding_changes", None)
    if not isinstance(changes, list) or not changes:
        raise ValueError(f"{stage['task']}: expected nonempty binding_changes")
    maps = {name: {"before": bindings, "after": bindings.copy()}
            for name, bindings in bundle(parent, "after").items()}
    previous = None
    for change in changes:
        if not isinstance(change, dict) or change.keys() != {"map", "path", "before", "after"}:
            raise ValueError("expected map, path, before and after in binding change")
        name, path = change["map"], change["path"]
        if not isinstance(name, str) or name not in maps or not isinstance(path, str) or not path:
            raise ValueError(f"unknown binding map or path: {name}/{path}")
        if previous is not None and (name, path) <= previous:
            raise ValueError(f"{name}/{path}: duplicate or unsorted binding change")
        previous = name, path
        old, new = change["before"], change["after"]
        if any(v is not None and (not isinstance(v, str) or not HASH.fullmatch(v)) for v in (old, new)):
            raise ValueError(f"{name}/{path}: invalid hash")
        if old == new:
            raise ValueError(f"{name}/{path}: no-op binding change")
        if maps[name]["before"].get(path) != old:
            raise ValueError(f"{name}/{path}: before does not match parent")
        if new is None:
            del maps[name]["after"][path]
        else:
            maps[name]["after"][path] = new
    stage.update(schema=1, binding_maps=maps)
    validate_full(stage)
    return stage


def bundle_key(stage, edge):
    return sha256(json.dumps(bundle(stage, edge), sort_keys=True).encode())


def compact(stage, parent, active_bundles):
    validate_full(stage)
    if bundle(stage, "before") != bundle(parent, "after"):
        raise ValueError("expected a full candidate starting at the active terminal")
    if bundle_key(stage, "after") in active_bundles:
        raise ValueError("candidate would create a cycle in the active binding bundles")
    patch = stage.copy()
    changes = []
    for name, record in sorted(patch.pop("binding_maps").items()):
        before, after = record["before"], record["after"]
        for path in sorted(before.keys() | after.keys()):
            if before.get(path) != after.get(path):
                changes.append({"map": name, "path": path,
                                "before": before.get(path), "after": after.get(path)})
    patch.update(schema=2, parent_identity=parent["candidate_identity"], binding_changes=changes)
    data = canonical_json(patch)
    if expand(json.loads(data), parent) != stage:
        raise ValueError("compact stage failed round trip")
    return data


def read_terminal_stage():
    # Index only paths, identities and complete bundle fingerprints. Each
    # compact run can then replay forward from its own full anchor, even if
    # a later full record follows the run. Never cache the expanded corpus.
    anchors, children, outgoing = {}, {}, {}
    tasks, identities, ends = set(), set(), set()

    def index(stage, path):
        before, after = bundle_key(stage, "before"), bundle_key(stage, "after")
        if before in outgoing or after in ends:
            raise ValueError(f"{path}: fork in candidate bundle adjacency")
        outgoing[before] = after, path
        ends.add(after)
        return after

    for path in STAGE_DIR.glob("*.json"):
        stage = read_stage(path)
        task, identity = stage["task"].lower(), stage["candidate_identity"]
        if identity in identities:
            raise ValueError(f"{path}: ambiguous candidate identity")
        if task in tasks:
            raise ValueError(f"{path}: duplicate task {task}")
        identities.add(identity)
        tasks.add(task)
        if stage["schema"] == 1:
            validate_full(stage)
            anchors[identity] = path
            index(stage, path)
        else:
            parent = stage.get("parent_identity")
            if not isinstance(parent, str) or not HASH.fullmatch(parent):
                raise ValueError(f"{path}: invalid parent_identity")
            if parent in children:
                raise ValueError(f"{path}: fork at parent {parent}")
            children[parent] = path

    terminal = None
    for identity, path in anchors.items():
        if identity not in children:
            continue
        stage = read_stage(path)
        while stage["candidate_identity"] in children:
            path = children.pop(stage["candidate_identity"])
            stage = expand(read_stage(path), stage)
            after = index(stage, path)
        if after not in outgoing:
            terminal = stage
    if children:
        raise ValueError(f"missing active parent or cyclic patch chain: {next(iter(children))}")
    roots = outgoing.keys() - ends
    if len(roots) != 1:
        raise ValueError("broken or cyclic candidate bundle adjacency: expected one root")
    root = cursor = roots.pop()
    while cursor in outgoing:
        cursor, path = outgoing.pop(cursor)
    if outgoing:
        raise ValueError("disconnected candidate bundle adjacency")
    return terminal or read_stage(path), tasks, ends | {root}


def scan(before):
    hashes = {}
    changed = set()
    for bindings in before.values():
        for path, old_hash in bindings.items():
            if path.startswith(SDK_PREFIXES):
                continue
            if path not in hashes:
                try:
                    hashes[path] = sha256(Path(path).read_bytes())
                except (FileNotFoundError, NotADirectoryError, IsADirectoryError):
                    hashes[path] = None
            if hashes[path] != old_hash:
                changed.add(path)
    return hashes, changed


def warn_import_change(path, base):
    def import_lines(source):
        # Ignore comments like the closure collector. Compare whole directives,
        # including conditional imports that continue on another line.
        source = re.sub(rb"/\*[\s\S]*?\*/|//[^\n]*", b"", source)
        return re.findall(rb"""\bimport\s+['"][^'"]+['"][^;]*;""", source)

    detail = f"could not compare import lines with {base}"
    try:
        result = subprocess.run(
            ["git", "show", f"{base}:{path}"], capture_output=True, timeout=10,
        )
        if result.returncode == 0:
            if import_lines(result.stdout) == import_lines(Path(path).read_bytes()):
                return
            detail = f"import lines changed since {base}"
    except (OSError, subprocess.TimeoutExpired):
        pass  # The comparison is advisory; the path still has uncovered drift.
    print(f"warning: {path}: {detail}; flutter test test/migration decides "
          "whether the bindings are valid", file=sys.stderr)


def dart_string(value):
    escaped = value.replace("\\", "\\\\").replace("'", "\\'").replace("$", "\\$")
    return f"'{escaped}'"


def add_stage(task, base, drops, parent, hashes, changed, tasks, active_bundles):
    before = bundle(parent, "after")
    output = STAGE_DIR / f"{task.lower()}.json"
    if task.lower() in tasks or output.exists():
        raise ValueError(f"task {task} already exists")
    if not changed:
        raise ValueError("no uncovered bound files; run check first")
    for path in sorted(drops):
        if path not in hashes or path == TABLE.as_posix():
            raise ValueError(f"cannot --drop {path}: expected a removable bound repository path")
    missing = sorted(path for path in changed - drops if hashes[path] is None)
    if missing:
        raise ValueError(f"missing bound files: {', '.join(missing)}; restore them or pass --drop PATH")

    original = TABLE.read_text(encoding="utf-8")
    # Include tasks registered via Dart constants (e.g. the archived policy),
    # without loading archived JSON as active stages.
    literal = re.escape(dart_string(task))
    if re.search(rf"\bconst \w+\s*=\s*{literal};|\bMaintenanceStage\(\s*{literal},",
                 original, re.IGNORECASE):
        raise ValueError(f"task {task} already exists")
    start = original.find(TABLE_START)
    end = original.find("\n];", start + len(TABLE_START)) if start >= 0 else -1
    if end < 0:
        raise ValueError(f"cannot find the maintenanceStages table in {TABLE}")

    table_path = TABLE.as_posix()
    allowed = (changed - drops) | ({table_path} & hashes.keys())
    record = [f"  MaintenanceStage({dart_string(task)}, ["]
    record.extend(f"    {dart_string(path)}," for path in sorted(allowed))
    removed = {name: drops & bindings.keys() for name, bindings in before.items()}
    if drops:
        record.append("  ], removedBindings: {")
        for name, paths in sorted(removed.items()):
            if paths:
                values = ", ".join(dart_string(path) for path in sorted(paths))
                record.append(f"    {dart_string(name)}: {{{values}}},")
        record.append("  }),")
    else:
        record.append("  ]),")

    updated = (original[:end] + "\n" + "\n".join(record) + original[end:]).encode()
    if table_path in hashes:
        hashes[table_path] = sha256(updated)
    stage = {
        "schema": 1, "task": task, "base_revision": base,
        "binding_maps": {
            name: {"before": bindings, "after": {
                path: hashes.get(path, old_hash)
                for path, old_hash in bindings.items() if path not in drops
            }}
            for name, bindings in before.items()
        },
        "semantic_deltas": {}, "compiled_artifacts": [],
    }
    stage["candidate_identity"] = candidate_identity(stage)
    data = compact(stage, parent, active_bundles)
    # Never truncate the original: a disk failure can also prevent rollback.
    with TemporaryDirectory(dir=TABLE.parent) as temp:
        pending = Path(temp) / TABLE.name
        if pending.write_bytes(updated) != len(updated):
            raise OSError(f"incomplete write to {TABLE}")
        pending.chmod(TABLE.stat().st_mode)
        created = False
        try:
            with output.open("xb") as file:
                created = True
                if file.write(data) != len(data):
                    raise OSError(f"incomplete write to {output}")
            pending.replace(TABLE)
        except BaseException:
            if created:
                output.unlink()
            raise
    print(output)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("check", help="list uncovered bound repository files")
    add = commands.add_parser("add", help="append a source-only stage and its maintenance policy")
    add.add_argument("task", metavar="TASK")
    add.add_argument("--base", required=True, metavar="REVISION", help="full base commit SHA")
    add.add_argument("--drop", action="extend", nargs="+", default=[], metavar="PATH",
                     help="remove an explicitly named repository binding")
    convert = commands.add_parser("compact", help="write a new external full candidate as schema 2 to stdout")
    convert.add_argument("input", type=Path, metavar="INPUT")
    args = parser.parse_args()
    if args.command == "add":
        if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_-]*", args.task):
            add.error("TASK must start with a letter or digit and use only letters, digits, '-' or '_'")
        if not re.fullmatch(r"[0-9a-fA-F]{40}", args.base):
            add.error("--base must contain 40 hexadecimal digits")

    try:
        if args.command == "compact" and STAGE_DIR.resolve() in args.input.resolve().parents:
            raise ValueError("INPUT must be a new draft outside the active and archive directories")
        terminal, tasks, active_bundles = read_terminal_stage()
        if args.command == "compact":
            stage = read_stage(args.input)
            if stage["task"].lower() in tasks:
                raise ValueError(f"task {stage['task']} already exists")
            sys.stdout.buffer.write(compact(stage, terminal, active_bundles))
            return 0
        hashes, changed = scan(bundle(terminal, "after"))
        if args.command == "check":
            for path in sorted(changed):
                print(path)
                if path.endswith(".dart") and hashes[path] is not None:
                    warn_import_change(path, terminal["base_revision"])
            return int(bool(changed))
        add_stage(args.task, args.base.lower(), set(args.drop), terminal, hashes, changed, tasks,
                  active_bundles)
        return 0
    except (KeyError, TypeError, ValueError, OSError) as error:
        parser.exit(2, f"{parser.prog}: error: {error}\n")


if __name__ == "__main__":
    sys.exit(main())
