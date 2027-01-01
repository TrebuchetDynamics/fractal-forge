"""release_next.py regressions: no network, no publication."""
from contextlib import chdir
import importlib.util
from io import StringIO
import json
from pathlib import Path
import shutil
import stat
import subprocess
import sys
import tempfile
import unittest
import zipfile
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location("release_next", ROOT / "scripts/release_next.py")
release_next = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = release_next  # dataclasses resolve their module here
spec.loader.exec_module(release_next)

MARKER = "# comment\nversionName=1.1.{n}\nversionCode={n}\n"


class FakeRunner:
    """Answers git/gh calls from a table and records every command."""

    def __init__(self, marker=128, tags=(104, 127), log="", pulls=(), merged=True, branch="main"):
        self.calls = []
        self.marker, self.tags, self.log, self.pulls, self.merged = marker, tags, log, list(pulls), merged
        self.branch = branch
        self.restore_error = None
        self.push_error = None
        self.releases = "[]"

    def __call__(self, args, *, input=None, check=True, timeout=None):
        self.calls.append(list(args))
        out = ""
        if args[:2] == ["git", "show"]:
            out = MARKER.format(n=self.marker)
        elif args[:3] == ["git", "ls-remote", "--tags"]:
            out = "\n".join(f"{'a' * 40}\trefs/tags/v1.1.{t}" for t in self.tags)
        elif args == ["git", "rev-parse", "--git-common-dir"]:
            out = ".git\n"
        elif args[:2] == ["git", "rev-parse"]:
            out = "main" if "--abbrev-ref" in args else "b" * 40
        elif args == ["git", "symbolic-ref", "--quiet", "HEAD"]:
            if self.branch is None:
                if check:
                    raise subprocess.CalledProcessError(1, args, output="", stderr="")
                return subprocess.CompletedProcess(args, 1, "", "")
            out = f"refs/heads/{self.branch}\n"
        elif args[:2] == ["git", "push"] and self.push_error:
            raise subprocess.CalledProcessError(1, args, stderr=self.push_error)
        elif "switch" in args and args[-1] == self.branch and self.restore_error:
            raise subprocess.CalledProcessError(1, args, stderr=self.restore_error)
        elif args[:2] == ["git", "log"]:
            out = self.log
        elif args[:2] == ["gh", "api"] and args[2].endswith("/releases"):
            if isinstance(self.releases, Exception):
                raise self.releases
            out = self.releases
        elif args[:2] == ["gh", "api"] and "pulls?state=open" in args[2]:
            out = json.dumps(self.pulls)
        elif args[:4] == ["gh", "api", "-X", "POST"] and args[4].endswith("/pulls"):
            out = json.dumps({"number": 200})
        elif args[:4] == ["gh", "api", "-X", "PUT"] and args[4].endswith("/merge"):
            out = json.dumps({"merged": self.merged, "sha": "c" * 40})
        return subprocess.CompletedProcess(args, 0, out, "")


def merge(title, number=1):
    return f"Merge pull request #{number} from o/b\x1f{title}\n\x1e"


class ReleaseNextPlanTest(unittest.TestCase):
    def release(self, play=128, **kwargs):
        runner = FakeRunner(**kwargs)
        return release_next.Release(run=runner, play_status=lambda: {"latestVersionCode": play}), runner

    def test_marker_ahead_of_tag_and_play_finishes_prepared_version(self):
        for play, marker, tags in [(131, 132, (131,)), (0, 140, ())]:
            with self.subTest(play=play, marker=marker, tags=tags):
                release, _ = self.release(play=play, marker=marker, tags=tags)
                plan = release.plan()
                self.assertEqual((plan.version, plan.build), (f"1.1.{marker}", marker))
                self.assertFalse(plan.needs_prep)
                self.assertIn(f"finishing a prepared version: 1.1.{marker} (build {marker})",
                              plan.describe().splitlines())

    def test_next_build_is_one_above_tags_marker_and_play_when_not_resuming(self):
        for play, marker, tags, expected in [(131, 131, (131,), 132), (131, 132, (132,), 133),
                                             (132, 132, (131,), 133), (131, 128, (127,), 132),
                                             (100, 128, (133,), 134)]:
            with self.subTest(play=play, marker=marker, tags=tags):
                release, _ = self.release(play=play, marker=marker, tags=tags)
                plan = release.plan()
                self.assertEqual((plan.version, plan.build), (f"1.1.{expected}", expected))
                self.assertTrue(plan.needs_prep)
                self.assertIn(f"next release: 1.1.{expected} (build {expected})", plan.describe().splitlines())

    def test_explicit_version_finishes_a_partial_release_without_prep(self):
        release, _ = self.release(play=129, marker=129)
        plan = release.plan(version="1.1.129")
        self.assertEqual(plan.build, 129)
        self.assertFalse(plan.needs_prep)
        self.assertIn("next release: 1.1.129 (build 129)", plan.describe().splitlines())

    def test_rejects_malformed_version_and_inconsistent_marker(self):
        release, _ = self.release()
        with self.assertRaises(ValueError):
            release.plan(version="1.1")
        runner = FakeRunner()
        runner.marker = "x"
        bad = release_next.Release(run=lambda a, **k: subprocess.CompletedProcess(
            a, 0, "versionName=1.1.5\nversionCode=6\n" if a[:2] == ["git", "show"] else "", ""),
            play_status=lambda: {})
        with self.assertRaises(RuntimeError):
            bad.plan()

    def test_notes_stop_at_last_prep_and_skip_chores(self):
        log = (merge("Fix the Apollonian GPU hang", 121) + merge("chore(release): prepare 1.1.128", 120)
               + merge("Add Sacks Spiral", 116))
        release, _ = self.release(log=log)
        self.assertEqual(release.release_notes(), "What's new: Fix the Apollonian GPU hang.")
        log = merge("docs: tidy", 3) + merge("Add Ulam Spiral", 2) + merge("Add Sacks Spiral", 1)
        release, _ = self.release(log=log)
        self.assertEqual(release.release_notes(), "What's new: Add Sacks Spiral; Add Ulam Spiral.")

    def test_notes_fit_the_store_limit_on_a_whole_item(self):
        log = "".join(merge(f"Change number {i} with a fairly long descriptive title", i) for i in range(40))
        release, _ = self.release(log=log)
        notes = release.release_notes()
        self.assertLessEqual(len(notes), release_next.PLAY_NOTES_LIMIT)
        self.assertTrue(notes.endswith("title."))

    def test_prep_files_write_marker_and_identical_abi_changelogs(self):
        release, _ = self.release()
        plan = release_next.Plan("1.1.130", 130, "b" * 40, True, "What's new: X.")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "fdroid").mkdir()
            (root / release_next.MARKER).write_text(MARKER.format(n=129))
            (root / release_next.CHANGELOGS).mkdir(parents=True)
            changed = release.write_prep_files(plan, root)
            self.assertIn("versionName=1.1.130\nversionCode=130", (root / release_next.MARKER).read_text())
            texts = {(root / release_next.CHANGELOGS / f"130{s}.txt").read_text() for s in ("", "1", "2", "3")}
            self.assertEqual(texts, {"What's new: X.\n"})
            spanish = root / "fastlane/metadata/android/es-ES/changelogs"
            for suffix in ("", "1", "2", "3"):
                path = spanish / f"130{suffix}.txt"
                self.assertIn(path.relative_to(root).as_posix(), changed)
                self.assertEqual(path.read_text(), plan.notes_es + "\n")
            self.assertIn("mantenimiento", plan.notes_es)
            self.assertEqual(len(changed), 9)

    def test_spanish_summary_uses_the_planned_changes(self):
        release, _ = self.release(log=merge("Fix catalog search") + merge("Improve PNG export"))
        plan = release.plan()
        self.assertIn("catálogo", plan.notes_es)
        self.assertIn("exportación", plan.notes_es)
        self.assertIn(plan.notes_es, plan.describe())
        self.assertLess(len(plan.notes_es + "\n"), 500)

    def test_spanish_summary_only_mentions_affected_features(self):
        release, _ = self.release()
        plan = release.plan(notes="Improve zoom in Fractal Forge.")
        self.assertEqual(plan.notes_es, "Esta versión incluye cambios en el zoom.")

    def test_spanish_override_is_validated_before_prep(self):
        release, _ = self.release()
        notes = "Ahora puedes guardar la vista actual."
        plan = release.plan(notes="Save the current view.", notes_es=notes)
        self.assertEqual(plan.notes_es, notes)
        for invalid in ("  ", "á" * 499):
            with self.assertRaisesRegex(ValueError, "es-ES"):
                release.plan(notes_es=invalid)

    def test_all_tracked_english_notes_have_spanish_equivalents(self):
        english = ROOT / release_next.CHANGELOGS
        spanish = ROOT / "fastlane/metadata/android/es-ES/changelogs"
        for path in english.glob("[0-9]*.txt"):
            translated = (spanish / path.name).read_text()
            self.assertTrue(translated.strip(), path.name)
            self.assertLess(len(translated), 500, path.name)
            self.assertNotEqual(translated.strip(), path.read_text().strip(), path.name)
            if len(path.stem) >= 4 and (english / f"{path.stem[:-1]}.txt").exists():
                self.assertEqual(translated, (spanish / f"{path.stem[:-1]}.txt").read_text(), path.name)


class UnattendedReleaseTest(unittest.TestCase):
    def setUp(self):
        self.enterContext(patch.object(release_next, "filesystem_space", return_value=(1, Path("/"), 500 * 1024**3)))
        self.enterContext(patch.dict(release_next.os.environ, RELEASE_MIN_FREE_GB="8"))

    def test_failed_offline_gate_prints_stderr_tail_and_saves_json(self):
        root = Path(self.enterContext(tempfile.TemporaryDirectory()))
        gate = root / "scripts/ci/offline-gate.sh"
        gate.parent.mkdir(parents=True)
        gate.write_text("#!/bin/sh\necho '{\"verdict\":\"failed\"}'\n"
                        "printf '\\377\\n' >&2\necho 'dependency resolution failed' >&2\nexit 1\n")
        gate.chmod(0o700)
        release = release_next.Release(run=FakeRunner(), play_status=lambda: {})
        with (patch.multiple(release_next, ROOT=root, Release=lambda: release,
                             local_defaults=lambda: [], lane_blockers=lambda: []),
              patch.object(release_next, "distribute"), patch.object(release_next, "storefront_status"),
              patch.object(sys, "stderr", new_callable=StringIO) as errors):
            self.assertEqual(release_next.run([]), 1)
        self.assertIn("dependency resolution failed", errors.getvalue())
        self.assertNotIn("verdict", errors.getvalue())
        summary = root / "release-artifacts/release-1.1.128/offline-gate.json"
        self.assertEqual(json.loads(summary.read_text()), {"verdict": "failed"})

    def test_no_arguments_prepares_once_and_reports_pending_propagation(self):
        root = Path(self.enterContext(tempfile.TemporaryDirectory()))
        (root / "fdroid").mkdir()
        (root / release_next.MARKER).write_text(MARKER.format(n=128))
        runner = FakeRunner(marker=128, tags=(128,))
        phases = []

        def commands(args, **kwargs):
            if "scripts/release_platform_lanes.py" not in args:
                return runner(args, **kwargs)
            mode = args[3].split("=")[0][2:]
            phases.append(mode)
            self.assertEqual(args[3:5], [f"--{mode}=1.1.129", "--build-number=129"])
            campaign = Path(args[-1].split("=", 1)[1])
            campaign.write_text(json.dumps({
                "mode": f"best-effort-{mode}", "status": "partial",
                "shared_checks": SharedGateTest.PASSED,
                "lanes": {"android_play": {"status": "verified", "publication":
                          "published" if mode == "publish" else "not-attempted"}},
            }))
            return subprocess.CompletedProcess(args, 0)

        def checks(args, **kwargs):
            if "scripts/ci/offline-gate.sh" in args:
                self.assertEqual(args[:5], ["timeout", "--verbose", "--kill-after=10s", "22200s",
                                            "scripts/ci/offline-gate.sh"])
                phases.append("offline")
                for name in ("PLAY_SERVICE_ACCOUNT_JSON", "FLUTTER_BIN", "ANDROID_DEVICE", "ANDROID_DISPOSABLE_DEVICE"):
                    self.assertNotIn(name, kwargs["env"])
                return subprocess.CompletedProcess(args, 0)
            self.assertEqual(args[0], "scripts/ci/play-live-check.sh")
            phases.append("storefront")
            Path(args[-1]).write_text(json.dumps(
                {"checks": {"propagation": {"passed": False}}, "reasons": ["US pending"]}))
            return subprocess.CompletedProcess(args, 1)

        release = release_next.Release(run=commands, play_status=lambda: {"latestVersionCode": 128})
        with (patch.multiple(release_next, ROOT=root, Release=lambda: release,
                             local_defaults=lambda: [], lane_blockers=lambda: []),
              patch.dict(release_next.os.environ, FLUTTER_BIN="/pinned/flutter",
                         ANDROID_DEVICE="fixture", ANDROID_DISPOSABLE_DEVICE="fixture"),
              patch.object(subprocess, "run", side_effect=checks),
              patch.object(release_next, "storefront_status", wraps=release_next.storefront_status),
              patch.object(release_next, "distribute", return_value={"github": {"status": "published"}})):
            self.assertEqual(release_next.main([]), 0)
        self.assertEqual(phases, ["offline", "prepare", "publish", "storefront"])
        summary = json.loads((root / "release-artifacts/release-1.1.129/summary.json").read_text())
        self.assertEqual(summary["storefront"]["status"], "pending")
        self.assertEqual(summary["commit"], "c" * 40)
        self.assertEqual(summary["lanes"]["android_play"]["publication"], "published")

    def test_pinned_environment_ignores_ambient_flutter_and_finds_web_tools(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            cache = root / "cache"
            (root / "fdroid").mkdir()
            (root / "fdroid/flutter.version").write_text("3.47.9\n")
            (root / "rust").mkdir()
            (root / "rust/rust-toolchain.toml").write_text('channel = "1.95.0"\n')
            for name in ["flutter-3.47.9/bin/flutter", "pub-cache/marker", "playwright-browsers/marker",
                         "release/cargo-1.95.0/registry/marker", "release/cargo-1.95.0/bin/wasm-bindgen",
                         "release/rustup-1.95.0/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin/cargo"]:
                path = cache / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.touch(mode=0o755)
            env = {"AUTOWORK_CACHE": str(cache), "PATH": "/ambient"}
            release_next.configure_toolchain(root, env)
            self.assertEqual(env["FLUTTER_ROOT"], str(cache / "flutter-3.47.9"))
            self.assertEqual(env["PUB_CACHE"], str(cache / "pub-cache"))
            self.assertEqual(env["CARGO_HOME"], str(cache / "release/cargo-1.95.0"))
            self.assertEqual(env["PLAYWRIGHT_BROWSERS_PATH"], str(cache / "playwright-browsers"))
            self.assertEqual(env["PATH"].split(":")[0], str(cache / "flutter-3.47.9/bin"))
            (cache / "flutter-3.47.9/bin/flutter").unlink()
            with self.assertRaisesRegex(RuntimeError, "flutter-3.47.9"):
                release_next.configure_toolchain(root, env)

    def test_only_designated_waydroid_is_automatically_selected(self):
        with patch.object(subprocess, "run") as run:
            run.return_value = subprocess.CompletedProcess([], 0,
                "Ready: 192.168.240.55:5555 (WayDroid x86_64 Device), boot completed\n", "")
            env = {}
            release_next.select_waydroid(env, dry_run=True)
            self.assertEqual(env["ANDROID_DEVICE"], "192.168.240.55:5555")
            self.assertEqual(env["ANDROID_DISPOSABLE_DEVICE"], env["ANDROID_DEVICE"])
            self.assertIn("--probe", run.call_args.args[0])
            run.reset_mock()
            explicit = {"ANDROID_DEVICE": "other"}
            release_next.select_waydroid(explicit, dry_run=False)
            run.assert_not_called()
            self.assertNotIn("ANDROID_DISPOSABLE_DEVICE", explicit)
            run.return_value = subprocess.CompletedProcess([], 0, "Ready: phone (Pixel), boot completed", "")
            env = {}
            release_next.select_waydroid(env, dry_run=True)
            self.assertFalse(env)

    def test_interrupted_prepare_cannot_reuse_stale_evidence(self):
        with tempfile.TemporaryDirectory() as tmp:
            first = release_next.attempt_directory(Path(tmp), "1.2.1")
            (first / "campaign.json").write_text('{"status":"partial"}')
            retry = release_next.attempt_directory(Path(tmp), "1.2.1")
            self.assertNotEqual(first, retry)
            self.assertFalse((retry / "campaign.json").exists())
            self.assertTrue((first / "campaign.json").is_file())

    def test_retry_uses_prepared_notes_in_both_languages(self):
        release, runner = ReleaseNextPlanTest().release(play=127, marker=128)
        def read(args, **kwargs):
            if args[:2] == ["git", "show"] and "changelogs" in args[-1]:
                text = "Zoom mejorado" if "es-ES" in args[-1] else "Better zoom"
                return subprocess.CompletedProcess(args, 0, text + "\n", "")
            return runner(args, **kwargs)
        release.run = read
        plan = release.plan()
        self.assertEqual((plan.notes, plan.notes_es), ("Better zoom", "Zoom mejorado"))

    def tagged_release(self, tag_commit="a" * 40, ancestor=True,
                       marker="versionName=1.2.1\nversionCode=140\n"):
        release, runner = ReleaseNextPlanTest().release(play=139)
        main = "b" * 40
        answers = {
            ("rev-parse", "origin/main"): main,
            ("show", f"{main}:{release_next.MARKER}"): "versionName=1.2.1\nversionCode=140\n",
            ("ls-remote", "--tags", "origin", "v*"): f"{tag_commit}\trefs/tags/v1.2.1",
            ("tag", "--list", "v1.2.1"): "v1.2.1",
            ("rev-parse", "refs/tags/v1.2.1^{commit}"): tag_commit,
            ("show", f"{tag_commit}:{release_next.MARKER}"): marker,
            ("show", f"{tag_commit}:{release_next.CHANGELOGS}/140.txt"): "Tagged notes",
            ("show", f"{tag_commit}:{release_next.SPANISH_CHANGELOGS}/140.txt"): "Notas originales",
        }

        def read(args, **kwargs):
            if args == ["git", "merge-base", "--is-ancestor", tag_commit, main] and not ancestor:
                raise subprocess.CalledProcessError(1, args)
            if args[0] == "git" and tuple(args[1:]) in answers:
                return subprocess.CompletedProcess(args, 0, answers[tuple(args[1:])], "")
            return runner(args, **kwargs)

        release.run = read
        return release

    def test_explicit_version_finishes_from_the_tagged_commit(self):
        for commit in ("a" * 40, "b" * 40):
            with self.subTest(commit=commit):
                plan = self.tagged_release(tag_commit=commit).plan("1.2.1")
                self.assertEqual(plan.base_commit, commit)
                self.assertFalse(plan.needs_prep)
                self.assertEqual((plan.notes, plan.notes_es), ("Tagged notes", "Notas originales"))
                self.assertIn(commit[:8], plan.describe())
                self.assertNotIn("from origin/main", plan.describe())

    def test_retry_rejects_a_tag_bound_to_different_source_before_publication(self):
        with self.assertRaises(RuntimeError) as caught:
            self.tagged_release(ancestor=False).plan("1.2.1")
        for value in ("v1.2.1", "a" * 40, "b" * 40):
            self.assertIn(value, str(caught.exception))

    def test_retry_rejects_a_tag_with_the_wrong_marker(self):
        for marker in ("versionName=1.2.0\nversionCode=139", "versionName=1.2.1\nversionCode=139", ""):
            with self.subTest(marker=marker):
                with self.assertRaises(RuntimeError) as caught:
                    self.tagged_release(marker=marker).plan("1.2.1")
                for value in ("v1.2.1", "a" * 40, "b" * 40):
                    self.assertIn(value, str(caught.exception))

    def test_retry_rejects_a_version_after_a_newer_marker_is_prepared(self):
        release, _ = ReleaseNextPlanTest().release(marker=129, tags=(128,))
        with self.assertRaisesRegex(ValueError, "1.1.128 must use a newer build than 129"):
            release.plan("1.1.128")


@unittest.skipUnless(sys.platform == "linux", "the launcher locks on Linux")
class StagedCleanupTest(unittest.TestCase):
    lookup = ["gh", "api", "repos/TrebuchetDynamics/fractal-forge/releases", "--hostname", "github.com",
              "--paginate", "--slurp"]

    @staticmethod
    def published(version, **fields):
        return dict({"tag_name": f"v{version}", "draft": False, "prerelease": False,
                     "published_at": "2026-12-21T12:00:00Z"}, **fields)

    def setUp(self):
        import fcntl
        self.root = Path(self.enterContext(tempfile.TemporaryDirectory()))
        (self.root / ".git").mkdir()
        self.lock = self.enterContext((self.root / ".git/release.lock").open("a"))
        fcntl.flock(self.lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        self.enterContext(patch.object(release_next, "RELEASE_LOCK_FD", self.lock.fileno()))
        self.runner = FakeRunner(branch=None)
        self.runner.releases = json.dumps([[self.published("1.2.2"), self.published("1.2.1")],
                                          [self.published("1.2.0")]])
        release = release_next.Release(run=self.runner, play_status=lambda: {})
        self.marker = self.enterContext(patch.object(release, "marker_at", return_value=("1.2.3", 142)))
        self.space = self.enterContext(patch.object(release_next, "disk_blockers", return_value=[]))
        self.enterContext(patch.dict(release_next.os.environ, TMPDIR=str(self.root), HOME=str(self.root),
                                     AUTOWORK_CACHE=str(self.root / ".cache/fractal-forge-release")))
        release_next.os.environ.pop("RELEASE_LOCK_FILE", None)
        self.enterContext(patch.multiple(release_next, ROOT=self.root, Release=lambda: release,
                                         local_defaults=lambda: [], lane_blockers=lambda: []))
        self.enterContext(patch.object(release_next, "distribute", return_value={"github": {"status": "published"}}))
        self.before_build = []

        def lanes(mode, plan, artifact_dir):
            if mode == "prepare":
                self.before_build.append(self.snapshot())
            return {"status": "partial", "shared_checks": SharedGateTest.PASSED}

        self.enterContext(patch.object(release, "lanes", side_effect=lanes))

    def snapshot(self):
        return {p: p.read_bytes() for p in self.root.rglob("*") if p.is_file() and not p.is_symlink()}

    def launch(self, *args, expected=0):
        with (patch.object(sys, "stdout", new_callable=StringIO) as out,
              patch.object(sys, "stderr", new_callable=StringIO) as err):
            self.assertEqual(release_next.main(list(args)), expected)
        return out.getvalue() + err.getvalue()

    def stage(self, version="1.2.0", *, all_lanes=False):
        import release_platform_lanes as lanes
        directory = release_next.attempt_directory(self.root, version)
        build = str(release_next.build_number(version))
        identity = {"version": version, "build_number": build, "commit": "a" * 40}
        abis = ("armeabi-v7a", "arm64-v8a", "x86_64")
        names = {"web": [f"fractal-forge-web-v{version}.tar.gz"]}
        if all_lanes:
            names.update(android_play=[f"fractal-forge-android-v{version}.aab",
                                       *(f"fractal-forge-android-{abi}-v{version}.apk" for abi in abis)],
                         linux=[f"fractal-forge-linux-x64-v{version}.tar.gz"],
                         fdroid=[f"fdroid/fractal-forge-fdroid-v{version}-{abi}-unsigned.apk" for abi in abis])
        rows = {lane: {"status": "skipped-unavailable"} for lane in lanes.LANES}
        packages = []
        verified = []
        for lane in lanes.LANES:
            if lane not in names:
                continue
            for index, name in enumerate(names[lane]):
                path = directory / name
                path.parent.mkdir(exist_ok=True)
                path.write_bytes(name.encode())
                packages.append(path)
                fields = {**identity, "sha256": lanes.sha256_file(path)}
                if lane == "fdroid":
                    fields.update(base_build_number=fields.pop("build_number"), abi=abis[index],
                                  version_code=f"{build}{index + 1}", unsigned="true")
                Path(f"{path}.provenance").write_text("".join(f"{k}={v}\n" for k, v in fields.items()))
            records = lanes.verify_artifact_receipts(lane, identity, directory)
            self.assertEqual(len(records), len(names[lane]))
            verified.extend(records)
            rows[lane] = {**identity, "status": "verified", "artifacts": records, "artifact_verdict": "passed",
                          "candidate_verdict": "passed", "candidate": f"{lane}:{version}+{build}@{identity['commit']}"}
        manifest = directory / "evidence/release-manifest.json"
        manifest.parent.mkdir()
        artifacts = [{**r, "path": "../" + str(Path(r["path"]).relative_to(directory))} for r in verified]
        manifest.write_text(json.dumps({"schemaVersion": 1, "version": version, "buildNumber": build,
                                        "commit": identity["commit"], "artifacts": artifacts}))
        campaign = {"schemaVersion": 1, "mode": "best-effort-publish", "status": "partial", "identity": identity,
                    "lanes": rows, "verified_artifacts": verified, "shared_checks": SharedGateTest.PASSED,
                    "evidence": {"status": "verified", "manifest": str(manifest)}}
        (directory / "campaign.json").write_text(json.dumps(campaign))
        return directory, packages

    def test_reclaims_only_proven_old_packages_before_build_and_only_once(self):
        directory, packages = self.stage(all_lanes=True)
        _, retry = self.stage()
        for version in ("1.2.1", "1.2.2", "1.2.3"):
            self.stage(version)
            self.stage(version)
        self.stage("1.1.138")  # not in the release inventory
        for name in ("summary.json", "SHA256SUMS", "stage-logs/log.json", "evidence/SHA256SUMS",
                     "play-publication-receipt.json", "verification.txt", "app-debug.apk", "other.tar.gz",
                     "fdroid/build/app.apk", "fdroid-metadata/recipe.tar.gz", "web/index.html",
                     "fdroid-references/fractal-forge-android-arm64-v8a-v1.2.0.apk"):
            path = directory / name
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_bytes(b"untouched")
        cache = self.root / ".cache/fractal-forge-release/toolchain"
        cache.parent.mkdir(parents=True)
        cache.write_bytes(b"sdk")
        keep = self.snapshot()
        size = sum(len(keep.pop(p)) for p in packages + retry)
        output = self.launch()
        self.assertEqual(self.before_build, [keep])
        self.assertEqual(output.count("Staged cleanup:"), 1)
        self.assertIn(f"removed 10 files ({size} bytes)", output)
        self.assertIn("removed 0 files (0 bytes)", self.launch())
        self.assertEqual({p: p.read_bytes() for p in keep}, keep)
        self.assertEqual([c for c in self.runner.calls if c[0] != "git"], [self.lookup] * 2)
        for call in self.runner.calls:
            if call[0] == "git":
                self.assertIn(call[1], ("status", "fetch", "rev-parse", "ls-remote", "tag", "show", "symbolic-ref", "switch"))
                if call[1] == "switch":
                    self.assertIn("--detach", call)

    def test_numeric_order_drafts_and_prereleases(self):
        self.marker.return_value = ("1.2.11", 150)
        self.runner.releases = json.dumps([[self.published(v) for v in ("1.2.9", "1.2.8", "1.2.10")],
                                           [self.published("1.1.137", draft=True, published_at=None),
                                            self.published("1.1.138", prerelease=True), self.published("1.2.11-rc1")]])
        _, expired = self.stage("1.2.8")
        protected = [self.stage(v)[1][0] for v in ("1.1.137", "1.1.138", "1.2.9", "1.2.10")]
        self.launch()
        self.assertFalse(expired[0].exists())
        self.assertTrue(all(path.exists() for path in protected))

    def test_active_retry_is_protected_even_outside_the_two_newest(self):
        self.marker.return_value = ("1.2.0", 139)
        self.stage()
        self.stage()
        before = self.snapshot()
        self.launch("--version", "1.2.0")
        self.assertEqual(self.before_build, [before])

    def test_lookup_must_be_complete_with_three_distinct_stable_versions(self):
        _, packages = self.stage()
        releases = sum(json.loads(self.runner.releases), [])
        for result in ("", "[", json.dumps([releases[1:] + releases[1:2]]), json.dumps([releases, None]),
                       json.dumps([releases, [{"tag_name": "v1.2.4"}]]),
                       json.dumps([[*releases[:2], self.published("1.2.0", published_at=None)]]),
                       subprocess.TimeoutExpired(self.lookup, 60), subprocess.CalledProcessError(1, self.lookup)):
            with self.subTest(result=result):
                self.runner.releases = result
                self.assertIn("Staged cleanup: skipped", self.launch())
                self.assertTrue(packages[0].exists())

    def test_invalid_campaign_receipt_or_unrecognized_attempt_never_authorizes_removal(self):
        for key, value in (("bytes", 1), ("sha256", "0" * 64), ("path", "/stale/copy.tar.gz"),
                           ("name", "elsewhere.tar.gz")):
            directory, _ = self.stage()
            path = directory / "campaign.json"
            campaign = json.loads(path.read_text())
            for record in (campaign["verified_artifacts"][0], campaign["lanes"]["web"]["artifacts"][0]):
                record[key] = value
            path.write_text(json.dumps(campaign))
        for key, value in (("identity", {}), ("verified_artifacts", []), ("mode", "unknown"), ("lanes", None)):
            directory, _ = self.stage()
            path = directory / "campaign.json"
            path.write_text(json.dumps({**json.loads(path.read_text()), key: value}))
        directory, _ = self.stage()
        (directory / "campaign.json").write_text("{")
        directory, _ = self.stage()
        path = directory / "campaign.json"
        campaign = json.loads(path.read_text())
        campaign["lanes"]["web"]["commit"] = "b" * 40
        path.write_text(json.dumps(campaign))
        _, packages = self.stage()
        receipt = Path(f"{packages[0]}.provenance")
        receipt.write_text(receipt.read_text().replace("build_number=139", "build_number=138"))
        _, packages = self.stage()
        Path(f"{packages[0]}.provenance").unlink()
        _, packages = self.stage()
        packages[0].write_bytes(b"x" * packages[0].stat().st_size)
        _, packages = self.stage(all_lanes=True)
        receipt = next(p for p in packages if p.parent.name == "fdroid")
        sidecar = Path(f"{receipt}.provenance")
        sidecar.write_text(sidecar.read_text().replace("unsigned=true", "unsigned=false"))
        directory, _ = self.stage()
        directory.rename(directory.with_name("release-1.2.0-backup"))
        before = self.snapshot()
        self.launch()
        self.assertEqual(self.before_build, [before])

    def test_incomplete_or_contradictory_attempts_remain_intact(self):
        directory, _ = self.stage()
        (directory / "evidence/release-manifest.json").unlink()
        directory, _ = self.stage()
        manifest = directory / "evidence/release-manifest.json"
        manifest.write_text(manifest.read_text().replace("a" * 40, "b" * 40))
        directory, _ = self.stage()
        path = directory / "campaign.json"
        path.write_text(path.read_text().replace("skipped-unavailable", "pending", 1))
        directory, _ = self.stage()
        path = directory / "campaign.json"
        path.write_text(path.read_text().replace('"source_integrity": "passed"', '"source_integrity": "failed"'))
        _, packages = self.stage()
        with Path(f"{packages[0]}.provenance").open("a") as receipt:
            receipt.write("base_build_number=138\n")
        before = self.snapshot()
        self.launch()
        self.assertEqual(self.before_build, [before])

    def test_no_cleanup_without_the_launchers_lock(self):
        self.stage()
        before = self.snapshot()
        with open(self.lock.name, "a") as other, patch.object(release_next, "RELEASE_LOCK_FD", other.fileno()):
            self.assertIn("release lock", self.launch())
        with patch.dict(release_next.os.environ, RELEASE_LOCK_FILE=str(self.root / "other.lock")):
            self.assertIn("release lock", release_next.cleanup_staged(self.runner, "1.2.3"))
        self.assertNotIn(self.lookup, self.runner.calls)
        self.assertEqual(self.before_build, [before])

    def test_even_a_receipted_unrecognized_apk_is_not_a_delivery_package(self):
        directory, packages = self.stage(all_lanes=True)
        apk = packages[1]
        other = directory / apk.name.replace("armeabi-v7a", "debug")
        apk.rename(other)
        Path(f"{apk}.provenance").rename(f"{other}.provenance")
        for path in (directory / "campaign.json", directory / "evidence/release-manifest.json"):
            path.write_text(path.read_text().replace(apk.name, other.name))
        before = self.snapshot()
        self.launch()
        self.assertEqual(self.before_build, [before])

    def test_symlinked_artifact_root_is_not_opened(self):
        self.stage()
        root = self.root / "release-artifacts"
        target = root.rename(self.root / "outside")
        root.symlink_to(target)
        before = self.snapshot()
        self.assertIn("skipped", release_next.cleanup_staged(self.runner, "1.2.3"))
        self.assertEqual(self.snapshot(), before)
        self.assertFalse(self.runner.calls)

    def test_links_and_non_regular_files_are_not_traversed(self):
        for kind in ("attempt", "campaign", "evidence", "manifest", "fdroid", "package", "receipt", "fifo"):
            directory, packages = self.stage(all_lanes=kind == "fdroid")
            path = {"attempt": directory, "campaign": directory / "campaign.json", "fdroid": directory / "fdroid",
                    "evidence": directory / "evidence", "manifest": directory / "evidence/release-manifest.json",
                    "package": packages[0], "receipt": Path(f"{packages[0]}.provenance"), "fifo": packages[0]}[kind]
            target = self.root / kind
            path.rename(target)
            if kind == "fifo":
                release_next.os.mkfifo(path)
            else:
                path.symlink_to(target)
        before = self.snapshot()
        self.launch()
        self.assertEqual(self.before_build, [before])
        self.assertTrue(path.is_fifo())

    def test_unlink_failure_reports_only_actual_removals(self):
        _, packages = self.stage(all_lanes=True)
        unlink = release_next.os.unlink

        def remove(name, **kwargs):
            if name.endswith(".apk"):
                raise PermissionError(name)
            unlink(name, **kwargs)

        size = packages[0].stat().st_size
        with patch.object(release_next.os, "unlink", side_effect=remove):
            output = self.launch()
        self.assertIn(f"removed 1 file ({size} bytes)", output)
        self.assertFalse(packages[0].exists())
        self.assertTrue(all(p.exists() for p in packages[1:]))

    def test_no_lookup_or_cleanup_on_dry_run_or_failed_preflight(self):
        self.stage()
        before = self.snapshot()
        self.launch("--dry-run")
        self.space.return_value = ["/tmp: 3.2 GB free; minimum 8 GB"]
        self.assertIn("fix disk space before releasing", self.launch(expected=1))
        self.assertNotIn(self.lookup, self.runner.calls)
        self.assertFalse(self.before_build)
        self.assertEqual(self.snapshot(), before)


class DotenvTest(unittest.TestCase):
    def test_loads_keys_without_overriding_the_shell(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / ".env"
            path.write_text("# c\nexport A='one'\nB=\"two\"\nC=three\nbad key=x\n\n")
            environ = {"C": "shell"}
            loaded = release_next.load_dotenv(path, environ)
        self.assertEqual(sorted(loaded), ["A", "B"])
        self.assertEqual(environ, {"A": "one", "B": "two", "C": "shell"})


def provision_web_checkout(root):
    # Keep the real image check against fake Podman when changing the release root.
    (root / "scripts/ci").mkdir(parents=True)
    (root / release_next.FDROID_BUILD_CHECK).symlink_to(ROOT / release_next.FDROID_BUILD_CHECK)
    (root / "fdroid").symlink_to(ROOT / "fdroid")
    (root / "package.json").write_text('{"devDependencies":{"playwright":"1.59.2"}}')
    package = root / "node_modules/playwright"
    package.mkdir(parents=True)
    (package / "package.json").write_text('{"version":"1.59.2"}')
    cli = package / "cli.js"
    cli.write_text(f'#!/bin/sh\necho local-playwright >> "{root}/calls"\nexit 1\n')
    cli.chmod(0o755)
    launcher = root / "node_modules/.bin/playwright"
    launcher.parent.mkdir()
    launcher.symlink_to("../playwright/cli.js")


class LocalDefaultsTest(unittest.TestCase):
    def test_makes_an_existing_default_tmpdir_private(self):
        with tempfile.TemporaryDirectory() as tmp:
            home = Path(tmp)
            scratch = home / ".cache/fractal-forge-release/tmp"
            scratch.mkdir(parents=True)
            scratch.chmod(0o755)
            environ = {"AUTOWORK_PORT_BASE": "41000"}
            with patch.object(Path, "home", return_value=home):
                filled = release_next.local_defaults(home, environ, lambda name: None)
            self.assertIn("TMPDIR", filled)
            self.assertEqual(environ["TMPDIR"], str(scratch))
            self.assertEqual(stat.S_IMODE(scratch.stat().st_mode), 0o700)

    def test_leaves_shell_supplied_tmpdir_unchanged(self):
        with tempfile.TemporaryDirectory() as tmp:
            scratch = Path(tmp)
            scratch.chmod(0o755)
            environ = {"TMPDIR": tmp, "AUTOWORK_PORT_BASE": "41000"}
            self.assertNotIn("TMPDIR", release_next.local_defaults(scratch, environ, lambda name: None))
            self.assertEqual(environ["TMPDIR"], tmp)
            self.assertEqual(stat.S_IMODE(scratch.stat().st_mode), 0o755)

    def test_leaves_an_explicitly_empty_tmpdir_for_preflight(self):
        with tempfile.TemporaryDirectory() as tmp:
            home = Path(tmp)
            environ = {"TMPDIR": "", "AUTOWORK_PORT_BASE": "41000"}
            with patch.object(Path, "home", return_value=home):
                self.assertNotIn("TMPDIR", release_next.local_defaults(home, environ, lambda name: None))
            self.assertEqual(environ["TMPDIR"], "")
            self.assertFalse((home / ".cache/fractal-forge-release/tmp").exists())

    def test_fills_only_unset_variables_from_files_that_exist_and_never_a_device(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "play-console-upload").mkdir()
            (root / "play-console-upload/play-service-account.json").write_text("{}")
            (root / "android/app").mkdir(parents=True)
            (root / "android/app/upload.jks").write_bytes(b"fixture")
            (root / "android/key.properties").write_text("storeFile=upload.jks\nkeyAlias=a\n")
            (root / "scripts/ci").mkdir(parents=True)
            (root / "scripts/ci/fdroid-container.sh").write_text("")
            (root / "sdk/bin").mkdir(parents=True)
            (root / "sdk/bin/flutter").write_text("")
            environ = {"PLAY_SERVICE_ACCOUNT_JSON": "/shell/play.json", "TMPDIR": tmp}
            which = lambda name: str(root / "sdk/bin/flutter") if name == "flutter" else None
            filled = release_next.local_defaults(root, environ, which)
        self.assertEqual(environ["PLAY_SERVICE_ACCOUNT_JSON"], "/shell/play.json")
        self.assertEqual(environ["ANDROID_KEYSTORE_BASE64"], "Zml4dHVyZQ==")
        self.assertEqual(environ["ANDROID_KEY_PROPERTIES_FILE"], str(root / "android/key.properties"))
        self.assertEqual(environ["FDROID_BIN"], str(root / "scripts/ci/fdroid-container.sh"))
        self.assertEqual(environ["FLUTTER_ROOT"], str((root / "sdk").resolve()))
        self.assertRegex(environ["AUTOWORK_PORT_BASE"], r"^[0-9]{5}$")
        self.assertNotIn("PLAY_SERVICE_ACCOUNT_JSON", filled)
        self.assertFalse({"ANDROID_DEVICE", "ANDROID_DISPOSABLE_DEVICE"} & set(environ))

    def test_prefers_an_installed_node_24_when_path_has_a_newer_node(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            newer = root / "node"
            newer.write_text("#!/bin/sh\necho v26.14.0\n")
            newer.chmod(0o755)
            for version in ("v24.2.0", "v24.19.0", "v22.1.0"):
                (root / f"nvm/versions/node/{version}/bin").mkdir(parents=True)
                (root / f"nvm/versions/node/{version}/bin/node").write_text("")
            environ = {"TMPDIR": tmp, "AUTOWORK_PORT_BASE": "41000", "NVM_DIR": str(root / "nvm"), "PATH": "/usr/bin"}
            filled = release_next.local_defaults(root, environ, lambda name: str(newer) if name == "node" else None)
        self.assertEqual(environ["PATH"], f"{root}/nvm/versions/node/v24.19.0/bin:/usr/bin")
        self.assertIn("PATH (Node 24)", filled)

    def test_missing_fdroid_image_or_podman_blocks_references(self):
        from test_fdroid_build_check import IMAGE

        with (tempfile.TemporaryDirectory() as tmp,
              patch("release_platform_lanes._host_unavailable", return_value=None)):
            environ = {"TMPDIR": tmp, "PATH": tmp}
            self.assertIn("fdroid references: podman is missing from PATH", release_next.lane_blockers(environ))
            podman = Path(tmp) / "podman"
            podman.write_text(f'#!/bin/sh\n[ "$*" = "--remote=false image exists {IMAGE}" ] || exit 125\nexit 1\n')
            podman.chmod(0o755)
            self.assertTrue(any(line.startswith("fdroid references:") and f"podman pull {IMAGE}" in line
                                for line in release_next.lane_blockers(environ)))

    def test_web_lane_needs_rustup_and_wasm_bindgen_on_PATH(self):
        """web lane needs rustup and wasm-bindgen on PATH"""
        for missing in ("rustup", "wasm-bindgen", None):
            with (self.subTest(missing=missing), tempfile.TemporaryDirectory() as tmp,
                  patch("release_platform_lanes._host_unavailable", return_value=None)):
                tools = Path(tmp) / "bin"
                tools.mkdir()
                (tools / "node").write_text("#!/bin/sh\necho v24.19.0\n")
                (tools / "node").chmod(0o755)
                (tools / "podman").write_text("#!/bin/sh\nexit 0\n")
                (tools / "podman").chmod(0o755)
                for name, output in (("wrangler", "--json"), ("fdroid", "399ac60")):
                    (tools / name).write_text(f"#!/bin/sh\necho {output}\n")
                    (tools / name).chmod(0o755)
                provision_web_checkout(Path(tmp))
                for tool in ("flutter", "rustup", "wasm-bindgen", "npx"):
                    if tool != missing:
                        (tools / tool).touch(mode=0o755)
                environ = {"TMPDIR": tmp, "PATH": str(tools), "FLUTTER_ROOT": tmp, "AUTOWORK_PORT_BASE": "41000",
                           "ANDROID_DEVICE": "fake", "ANDROID_DISPOSABLE_DEVICE": "fake"}
                with patch.object(release_next, "ROOT", Path(tmp)):
                    blockers = release_next.lane_blockers(environ)
                if missing is None:
                    self.assertEqual(blockers, [])
                else:
                    self.assertEqual(len(blockers), 1)
                    self.assertTrue(blockers[0].startswith("web:"))
                    self.assertIn(missing, blockers[0])
                    self.assertIn("scripts/build-rust-web.sh", blockers[0])

    def test_an_empty_machine_sets_nothing_and_the_release_stops_before_any_write(self):
        with tempfile.TemporaryDirectory() as tmp:
            environ = {"TMPDIR": tmp, "AUTOWORK_PORT_BASE": "41000"}
            self.assertEqual(release_next.local_defaults(Path(tmp), environ, lambda name: None), [])
            self.assertTrue(any("ANDROID_DISPOSABLE_DEVICE" in line for line in release_next.lane_blockers(environ)))
            with (patch.dict(release_next.os.environ, environ, clear=True),
                  patch.multiple(release_next, ROOT=Path(tmp), disk_blockers=lambda env: [],
                                 local_defaults=lambda: []),
                  patch.object(release_next, "Release") as release):
                release.return_value.git.return_value = ""
                self.assertEqual(release_next.main([]), 1)
                release.return_value.plan.assert_not_called()
                release.return_value.lanes.assert_not_called()


class ReleaseToolPreflightTest(unittest.TestCase):
    def setUp(self):
        self.root = Path(self.enterContext(tempfile.TemporaryDirectory()))
        self.tools = self.root / "bin"
        self.tools.mkdir()
        self.calls = self.root / "calls"
        (self.root / "build-tools").mkdir()
        for tool in ("flutter", "rustup", "wasm-bindgen"):
            (self.tools / tool).touch(mode=0o755)
        provision_web_checkout(self.root)
        for tool in ("npm", "npx", "playwright"):
            self.tool(tool, "exit 1")
        self.tool("node", "echo v24.19.0")
        self.tool("adb", "printf 'Devices\\nfake device\\n'")
        self.tool("wrangler", "echo '  --json  Output as JSON [boolean]'")
        self.tool("external scanner", '[ "$*" = --version ] && [ ! -e pubspec.yaml ] || exit 2; echo 399ac60')
        self.tool("podman", 'case "$2" in info) echo true;; image) exit 0;; run) exit 0;; *) exit 2;; esac')
        env = {"TMPDIR": str(self.root), "PATH": f"{self.tools}:/usr/bin", "FLUTTER_ROOT": str(self.root),
               "ANDROID_SDK_ROOT": str(self.root), "AUTOWORK_PORT_BASE": "41000", "ANDROID_DEVICE": "fake",
               "ANDROID_DISPOSABLE_DEVICE": "fake", "FDROID_BIN": str(self.tools / "external scanner")}
        env.update(dict.fromkeys(("CLOUDFLARE_API_TOKEN", "CLOUDFLARE_API_KEY", "ANDROID_KEYSTORE_BASE64",
                                  "ANDROID_KEY_PROPERTIES_FILE", "PLAY_SERVICE_ACCOUNT_JSON", "GH_TOKEN",
                                  "GITHUB_TOKEN", "GITLAB_TOKEN", "CI_JOB_TOKEN"), "secret-canary"))
        self.enterContext(patch.dict(release_next.os.environ, env, clear=True))
        self.enterContext(patch.multiple(release_next, ROOT=self.root, load_dotenv=lambda path: [],
                                         local_defaults=lambda: [], disk_blockers=lambda env: []))
        self.release = self.enterContext(patch.object(release_next, "Release")).return_value
        self.release.git.return_value = ""
        self.release.open_and_merge_prep.side_effect = AssertionError("unexpected preparation")
        self.output = self.enterContext(patch.object(sys, "stdout", new_callable=StringIO))
        self.enterContext(patch.object(sys, "stderr", self.output))

    def tool(self, name, body):
        path = self.tools / name
        script = f'#!/bin/sh\necho "{name} $*" >> "{self.calls}"\n'
        if name in ("wrangler", "external scanner", "podman"):
            script += f'/usr/bin/env >> "{self.root}/environment"\n'
        path.write_text(script + body + "\n")
        path.chmod(0o755)

    def assert_no_package_calls(self):
        self.assertNotRegex(self.calls.read_text(), r"(?m)^(npm|npx|playwright|local-playwright)\b")

    def assert_blocked(self, reason, *flags):
        self.assertEqual(release_next.main(list(flags)), 1)
        self.assertRegex(self.output.getvalue(), "would be skipped: " + reason)
        self.assertNotIn("secret-canary", self.output.getvalue())
        self.release.plan.assert_not_called()
        self.output.truncate(0)
        self.output.seek(0)
        self.assertEqual(release_next.main([*flags, "--dry-run"]), 0)
        self.assertRegex(self.output.getvalue(), "would be skipped: " + reason)
        self.assert_no_package_calls()
        self.assertNotIn("secret-canary", self.output.getvalue())
        self.assertNotIn("secret-canary", (self.root / "environment").read_text())
        self.release.open_and_merge_prep.assert_not_called()
        self.release.lanes.assert_not_called()
        calls = self.calls.read_text().splitlines()
        self.assertEqual([call for call in calls if call.startswith("wrangler ")],
                         ["wrangler pages deployment list --help"] * 2)

    def test_global_cli_cannot_replace_checkout_playwright(self):
        shutil.rmtree(self.root / "node_modules/playwright")
        self.assert_blocked(r"web: .*Playwright.*package.json.*npm ci.*release checkout")

    def test_npx_must_be_on_selected_path(self):
        # The process PATH still has npx, but the selected one does not.
        (self.tools / "npx").rename(self.root / "npx")
        release_next.os.environ["PATH"] = f'{self.root}:{release_next.os.environ["PATH"]}'
        env = {**release_next.os.environ, "PATH": str(self.tools)}
        blockers = release_next.lane_blockers(env)
        self.assertEqual(len(blockers), 1)
        self.assertRegex(blockers[0], r"web: .*npx.*Node/npm.*PATH")
        self.assert_no_package_calls()

    def test_missing_npx_blocks_play_and_web(self):
        (self.tools / "npx").unlink()
        release_next.os.environ["PATH"] = str(self.tools)
        self.assert_blocked(r"web: .*npx.*Node/npm.*PATH", "--play-and-web")

    def test_unreadable_playwright_metadata(self):
        metadata = self.root / "node_modules/playwright/package.json"
        metadata.unlink()
        metadata.mkdir()
        self.assert_blocked(r"web: .*Playwright.*package.json.*npm ci.*release checkout")

    def test_invalid_playwright_metadata(self):
        metadata = self.root / "node_modules/playwright/package.json"
        for data in (b"secret-canary", b"\xff", b"[]", b'{"version":"secret-canary"}'):
            with self.subTest(data=data):
                metadata.write_bytes(data)
                blockers = release_next.lane_blockers(play_and_web=True)
                self.assertEqual(len(blockers), 1)
                self.assertRegex(blockers[0], r"web: .*Playwright.*npm ci.*release checkout")
                self.assertNotIn("secret-canary", blockers[0])
        self.assert_no_package_calls()

    def test_invalid_project_pin_does_not_expose_metadata(self):
        (self.root / "package.json").write_text('{"devDependencies":{"playwright":"^1.59.2"},"token":"secret-canary"}')
        self.assert_blocked(r"web: .*Playwright.*package.json.*npm ci.*release checkout")

    def test_playwright_must_match_exact_project_pin(self):
        (self.root / "package.json").write_text('{"devDependencies":{"playwright":"1.59.1"}}')
        self.assert_blocked(r"web: .*Playwright.*version.*npm ci.*release checkout", "--play-and-web")

    def test_broken_playwright_launcher(self):
        (self.root / "node_modules/playwright/cli.js").unlink()
        self.assert_blocked(r"web: .*node_modules/\.bin/playwright.*npm ci.*release checkout", "--play-and-web")

    def test_launcher_link_to_global_cli_is_not_local(self):
        launcher = self.root / "node_modules/.bin/playwright"
        launcher.unlink()
        launcher.symlink_to(self.tools / "playwright")
        self.assert_blocked(r"web: .*node_modules/\.bin/playwright.*npm ci.*release checkout")

    def test_missing_playwright_launcher(self):
        (self.root / "node_modules/.bin/playwright").unlink()
        self.assert_blocked(r"web: .*node_modules/\.bin/playwright.*npm ci.*release checkout")

    def test_non_executable_playwright_launcher(self):
        (self.root / "node_modules/playwright/cli.js").chmod(0o644)
        self.assert_blocked(r"web: .*node_modules/\.bin/playwright.*npm ci.*release checkout")

    def test_checkout_playwright_allows_planning_from_elsewhere(self):
        self.release.plan.side_effect = RuntimeError("reached planning")
        with chdir(self.tools):
            for flags in ([], ["--play-and-web"]):
                with self.assertRaisesRegex(RuntimeError, "reached planning"):
                    release_next.main(flags)
                self.release.plan.assert_called_once()
                self.release.plan.reset_mock()
                self.assertNotIn("would be skipped", self.output.getvalue())
        self.assert_no_package_calls()

    def test_broken_wrangler_shim(self):
        self.tool("wrangler", "echo 'MODULE_NOT_FOUND secret-canary' >&2; exit 1")
        self.assert_blocked(r"web: .*Wrangler.*PATH")

    def test_deployment_list_requires_exact_json_option(self):
        self.tool("wrangler", "echo '  --json-file  Import settings'")
        self.assert_blocked(r"web: .*Wrangler.*--json.*PATH")

    def test_scanner_image_unavailable(self):
        release_next.os.environ["FDROID_BIN"] = str(ROOT / "scripts/ci/fdroid-container.sh")
        self.tool("podman", 'case "$*" in *" info "*) echo true;; *docker-executable-fdroidserver*) exit 1;; esac')
        self.assert_blocked(r"fdroid: .*FDROID_BIN.*cached.*image")
        self.assertNotIn("fdroid references:", self.output.getvalue())
        self.assertNotIn("--remote=false run", self.calls.read_text())

    def test_repository_scanner_needs_rustup_even_with_healthy_builder(self):
        adapter = self.tools / "scanner"
        scanner = self.root / "scripts/ci/fdroid-container.sh"
        shutil.copy2(ROOT / "scripts/ci/fdroid-container.sh", scanner)
        adapter.symlink_to(scanner)
        release_next.os.environ["FDROID_BIN"] = "scanner"
        self.tool("podman", 'case "$*" in *" info "*) echo true;; *--entrypoint=rustup*) exit 127;; esac')
        self.assert_blocked(r"fdroid: .*rustup.*FDROID_BIN")
        self.assertNotIn("fdroid references:", self.output.getvalue())

    def test_timed_out_tool(self):
        # A shim that waits for a child must not leave that child running.
        leaked = self.root / "leaked"
        self.tool("wrangler", f'(/bin/sleep 0.75; echo leaked > "{leaked}") & wait')
        with patch.object(release_next, "TOOL_PROBE_SECONDS", 0.5):
            self.assert_blocked(r"web: .*Wrangler.*timed out.*PATH")
        self.assertFalse(leaked.exists())

    def test_checkout_relative_scanner_would_disappear_in_scan_workspace(self):
        relative = release_next.os.path.relpath(self.tools / "external scanner", ROOT / "scripts")
        release_next.os.environ["FDROID_BIN"] = f"scripts/{relative}"
        self.assert_blocked(r"fdroid: .*FDROID_BIN.*absolute")
        self.assertNotIn("external scanner --version", self.calls.read_text())

    def test_healthy_external_scanner_only_receives_version(self):
        # A project-local bin directory must still resolve from the release checkout.
        self.enterContext(chdir(self.root))
        relative = release_next.os.path.relpath(self.tools, self.root / "scripts")
        release_next.os.environ["PATH"] = f"scripts/{relative}:/usr/bin"
        self.assertEqual(release_next.main(["--dry-run"]), 0)
        self.release.plan.assert_called_once()
        self.assertNotIn("would be skipped", self.output.getvalue())
        calls = self.calls.read_text().splitlines()
        self.assertIn("wrangler pages deployment list --help", calls)
        self.assertEqual([line for line in calls if line.startswith("external scanner")], ["external scanner --version"])
        self.assertNotIn("secret-canary", (self.root / "environment").read_text())

    def test_play_and_web_still_probes_wrangler_but_not_scanner_or_builder(self):
        self.tool("wrangler", "exit 1")
        self.assertEqual(release_next.main(["--play-and-web", "--dry-run"]), 0)
        self.assertIn("would be skipped: web:", self.output.getvalue())
        calls = self.calls.read_text()
        self.assertIn("wrangler pages deployment list --help", calls)
        self.assertNotIn("scanner", calls)
        self.assertNotIn("podman", calls)

    def test_explicit_skip_still_allows_planning(self):
        (self.root / "node_modules/.bin/playwright").unlink()
        self.tool("wrangler", "exit 1")
        self.release.plan.side_effect = RuntimeError("reached planning")
        with self.assertRaisesRegex(RuntimeError, "reached planning"):
            release_next.main(["--allow-skipped-lanes"])
        self.assertIn("would be skipped: web:", self.output.getvalue())
        self.assertIn("npm ci", self.output.getvalue())
        self.assertIn("Wrangler", self.output.getvalue())


class TmpdirPreflightTest(unittest.TestCase):
    def test_reports_nonprivate_modes_and_accepts_0700(self):
        with tempfile.TemporaryDirectory() as tmp:
            scratch = Path(tmp)
            environ = {"TMPDIR": tmp, "PATH": ""}
            for mode in (0o755, 0o710, 0o701, 0o600):
                with self.subTest(mode=oct(mode)):
                    scratch.chmod(mode)
                    self.assertTrue(any(tmp in line and "0700" in line and "chmod 700" in line
                                        for line in release_next.lane_blockers(environ)))
            scratch.chmod(0o700)
            self.assertFalse(any("TMPDIR" in line for line in release_next.lane_blockers(environ)))

    def test_reports_unset_empty_missing_and_nondirectory_paths(self):
        with tempfile.TemporaryDirectory() as tmp:
            file = Path(tmp) / "file"
            file.touch(mode=0o700)
            for path in (None, "", str(Path(tmp) / "missing"), str(file)):
                with self.subTest(path=path):
                    environ = {"PATH": ""}
                    if path is not None:
                        environ["TMPDIR"] = path
                    description = path or ("(unset)" if path is None else "(empty)")
                    self.assertTrue(any("TMPDIR" in line and description in line and "0700" in line
                                        for line in release_next.lane_blockers(environ)))

    def test_stops_before_host_probes_and_planning_even_with_allow_skipped_lanes(self):
        with tempfile.TemporaryDirectory() as tmp:
            for tool in ("rustup", "wasm-bindgen"):
                (Path(tmp) / tool).touch(mode=0o755)
            Path(tmp).chmod(0o755)
            with (patch.dict(release_next.os.environ, {"TMPDIR": tmp, "PATH": tmp}, clear=True),
                  patch.object(release_next, "load_dotenv", return_value=[]),
                  patch.object(release_next, "distribute"), patch.object(release_next, "storefront_status"),
                  patch.object(release_next, "local_defaults", return_value=[]),
                  patch.object(release_next, "filesystem_space", return_value=(1, Path("/"), 500 * 1024**3)),
                  patch("release_platform_lanes._host_unavailable",
                        side_effect=AssertionError("host probes must not run")),
                  patch.object(release_next.Release, "plan", side_effect=AssertionError("planning must not run"))):
                self.assertEqual(release_next.main(["--allow-skipped-lanes"]), 1)
                self.assertEqual(release_next.main(["--dry-run"]), 0)


class ReleaseNextPrepTest(unittest.TestCase):
    plan = release_next.Plan("1.1.130", 130, "b" * 40, True, "What's new: X.")

    def test_existing_open_prep_pr_is_merged_instead_of_duplicated(self):
        pulls = [{"number": 122, "title": "chore(release): prepare 1.1.130", "head": {"sha": "d" * 40}}]
        runner = FakeRunner(pulls=pulls)
        release = release_next.Release(run=runner, play_status=lambda: {})
        self.assertEqual(release.open_and_merge_prep(self.plan), "c" * 40)
        posts = [c for c in runner.calls if c[:4] == ["gh", "api", "-X", "POST"]]
        self.assertEqual(posts, [])
        merge_call = next(c for c in runner.calls if c[-1].startswith("sha="))
        self.assertEqual(merge_call[-1], "sha=" + "d" * 40)

    def test_two_open_prep_prs_stop_the_release(self):
        pulls = [{"number": n, "title": "chore(release): prepare 1.1.130", "head": {"sha": "d" * 40}}
                 for n in (1, 2)]
        release = release_next.Release(run=FakeRunner(pulls=pulls), play_status=lambda: {})
        with self.assertRaises(RuntimeError):
            release.open_and_merge_prep(self.plan)

    def test_unmerged_prep_pr_stops_before_any_lane(self):
        pulls = [{"number": 7, "title": "chore(release): prepare 1.1.130", "head": {"sha": "d" * 40}}]
        runner = FakeRunner(pulls=pulls, merged=False)
        release = release_next.Release(run=runner, play_status=lambda: {})
        with self.assertRaises(RuntimeError):
            release.open_and_merge_prep(self.plan)
        self.assertFalse(any("release_platform_lanes.py" in " ".join(c) for c in runner.calls))

    def test_dirty_tree_refuses_to_open_a_prep_pr(self):
        runner = FakeRunner()
        original = runner.__call__

        def dirty(args, **kwargs):
            if args[:3] == ["git", "status", "--porcelain"]:
                return subprocess.CompletedProcess(args, 0, " M lib/x.dart", "")
            return original(args, **kwargs)

        release = release_next.Release(run=dirty, play_status=lambda: {})
        with self.assertRaises(RuntimeError):
            release.open_and_merge_prep(self.plan)
        self.assertFalse(any(c[:2] == ["git", "push"] for c in runner.calls))


class FdroidDistributionTest(unittest.TestCase):
    def distribute(self, fault='', *, log_error=False):
        from test_fdroid_build_check import APP, CODES, HEAD, MARKER, check_environment

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            env = check_environment(root, fault)
            plan = release_next.Plan(MARKER['versionName'], int(MARKER['versionCode']), HEAD, False, 'Notes')
            linux = root / 'linux.zip'
            linux.write_text('verified')
            campaign = {'stage_log_directory': str(root / 'logs'), 'lanes': {
                'linux': {'status': 'verified', 'artifacts': [{'path': str(linux)}]},
                'fdroid': {'status': 'verified'},
            }}
            if log_error:
                (root / 'logs').touch()  # stage log directory cannot be created
            refs = root / 'fdroid-references'
            recipe = root / f'fdroid-metadata/fdroiddata/metadata/{APP}.yml'

            self.image_started = False

            def run(args, **kwargs):
                if args[1] == 'scripts/build-fdroid-references.sh':
                    refs.mkdir()
                    for abi, code in zip(('armeabi-v7a', 'arm64-v8a', 'x86_64'), CODES):
                        apk = refs / f'fractal-forge-android-{abi}-v{plan.version}.apk'
                        if fault in ('host-path', 'corrupt-member') and abi == 'x86_64':
                            member = 'lib/x86_64/libapp.so'
                            with zipfile.ZipFile(apk, 'w', zipfile.ZIP_DEFLATED) as archive:
                                archive.writestr(member, b'/fixture/home/someone/x.rs')
                            if fault == 'corrupt-member':
                                # Damage the first deflate block, leaving the ZIP directory readable.
                                data = bytearray(apk.read_bytes())
                                data[data.index(member.encode()) + len(member)] = 0xff
                                apk.write_bytes(data)
                        else:
                            apk.write_text(code)
                    return subprocess.CompletedProcess(args, 0, '', '')
                self.assertIn(args[1], ('scripts/build-fdroid.sh', 'scripts/ci/fdroid-build-check.sh'))
                if args[1] == 'scripts/build-fdroid.sh':
                    self.assertIn('--metadata-only', args)
                else:
                    self.image_started = True
                    self.assertIn(f'--commit={HEAD}', args)
                    self.assertIn(f'--recipe={recipe}', args)
                    self.assertIn(f'--references={refs}', args)
                    self.assertEqual(kwargs['timeout'], 90 * 60)
                    if fault == 'timeout':
                        raise subprocess.TimeoutExpired(args, kwargs['timeout'],
                                                        output=f'Building {APP}:{CODES[1]}'.encode(),
                                                        stderr=b'last diagnostic')
                return subprocess.run(args, cwd=ROOT, env=env, capture_output=True, text=True, timeout=10)

            with (patch('release_platform_lanes.host_paths', return_value=['/fixture/home/someone']),
                  patch('release_platform_lanes.publish_once', return_value={'publication': 'published'}) as publish,
                  patch('release_distribute.set_github_notes'), patch('release_fdroid_mr.FdroidMr') as mr):
                mr.return_value.update.return_value = {}
                steps = release_next.distribute(plan, HEAD, campaign, root, run=run)
            self.files = [a['name'] for a in publish.call_args.args[0]['artifacts']]
            self.refs = steps['fdroid-references']
            self.mr = steps['fdroid-mr']
            self.code = CODES[1]
            _, self.output = release_next.report(campaign, steps, plan=plan, commit=HEAD,
                                                 elapsed_seconds=1, records=root / 'summary.json')
            if fault:
                mr.assert_not_called()
            else:
                self.assertNotIn('binary:', json.loads((root / 'inputs').read_text())[f'metadata/{APP}.yml'])
                self.assertEqual(mr.return_value.update.call_args.args[3], recipe.read_text())
                self.assertEqual(recipe.read_text().count('    binary:'), 3)
            if not log_error:
                stage = 'fdroid-image-build' if self.image_started else 'fdroid-references-host-path-scan'
                self.log = json.loads((root / f'logs/{stage}.json').read_text())

    def test_unqualified_fdroid_never_builds_or_attaches_references(self):
        plan = release_next.Plan('1.2.3', 142, 'a' * 40, False, 'Notes')
        with tempfile.TemporaryDirectory() as tmp, patch('release_platform_lanes.publish_once') as publish:
            root = Path(tmp)
            linux = root / 'linux.zip'
            linux.write_text('verified')
            publish.return_value = {'publication': 'published'}
            with patch('release_distribute.set_github_notes'), patch('release_fdroid_mr.FdroidMr') as mr:
                for status in ('skipped-failed', 'skipped-unavailable', None):
                    lanes = {'linux': {'status': 'verified', 'artifacts': [{'path': str(linux)}]}}
                    if status:
                        lanes['fdroid'] = {'status': status}
                    steps = release_next.distribute(plan, plan.base_commit, {'lanes': lanes}, root, run=self.fail)
                    self.assertEqual(steps['fdroid-references']['status'], 'skipped')
                    self.assertEqual([a['name'] for a in publish.call_args.args[0]['artifacts']],
                                     ['linux.zip', 'SHA256SUMS-partial'])
                mr.assert_not_called()

    def test_partial_release_can_add_verified_references_without_replacing_assets(self):
        import release_platform_lanes as lanes
        import release_distribute as dist

        identity = {'version': '1.2.2', 'commit': 'a' * 40}
        remote = {}

        def github(command, **kwargs):
            result = ''
            if command[:2] == ['git', 'ls-remote']:
                result = identity['commit'] + '\trefs/tags/v1.2.2\n'
            elif command[2] == 'view':
                if not remote:
                    return subprocess.CompletedProcess(command, 1, '', 'release not found')
                result = json.dumps({'assets': [{'name': name} for name in remote]})
            elif command[2] == 'download':
                (Path(command[-1]) / command[5]).write_bytes(remote[command[5]])
            else:
                self.assertIn(command[2], ('create', 'upload'))
                for name in command[4:]:
                    if name.startswith('--'):
                        break
                    path = Path(name)
                    self.assertNotIn(path.name, remote)
                    remote[path.name] = path.read_bytes()
            return subprocess.CompletedProcess(command, 0, result, '')

        with (tempfile.TemporaryDirectory() as tmp, patch.object(lanes.shutil, 'which', return_value='gh'),
              patch.object(lanes.subprocess, 'run', side_effect=github)):
            root = Path(tmp)
            linux, apk = root / 'linux.zip', root / 'android.apk'
            linux.write_bytes(b'linux')
            apk.write_bytes(b'apk')
            for files in ([linux], [linux, apk]):
                manifest = dist.write_checksums(files, root / 'SHA256SUMS', partial=apk not in files)
                record = dist.asset_record(identity, [*files, manifest])
                result = lanes.publish_once(record, lanes._github_write, lanes._github_readback)
                self.assertEqual(result['publication'], 'published', result)
            self.assertIn(b'android.apk', remote['SHA256SUMS'])
            self.assertNotIn(b'android.apk', remote['SHA256SUMS-partial'])

            # A missing file must not mask a later conflict in the same request.
            before = remote.copy()
            web = root / 'web.tar.gz'
            web.write_bytes(b'new web')
            linux.write_bytes(b'conflicting rebuild')
            record = dist.asset_record(identity, [web, linux])
            with patch.object(lanes, '_github_write', wraps=lanes._github_write) as write:
                result = lanes.publish_once(record, write, lanes._github_readback)
                self.assertEqual(result['publication'], 'publication-unknown')
                write.assert_not_called()
            self.assertEqual(remote, before)

    def test_reference_apk_with_host_path_is_not_published(self):
        self.distribute('host-path')
        self.assertEqual(self.refs['status'], 'failed')
        self.assertFalse(self.image_started)
        self.assertIn('lib/x86_64/libapp.so', self.refs['reason'])
        self.assertIn(self.refs['reason'], self.output)
        self.assertNotIn('/fixture/home/someone', self.refs['reason'])
        self.assertEqual(self.log['status'], 'failed')
        self.assertNotIn('/fixture/home/someone', json.dumps(self.log))
        self.assertEqual(self.files, ['linux.zip', 'SHA256SUMS-partial'])
        self.assertEqual(self.mr['status'], 'skipped')

    def test_unreadable_reference_member_does_not_abort_other_destinations(self):
        self.distribute('corrupt-member')
        self.assertEqual(self.refs['status'], 'failed')
        self.assertFalse(self.image_started)
        self.assertIn('host-path-scan: cannot read fractal-forge-android-x86_64', self.refs['reason'])
        self.assertEqual(self.log['status'], 'failed')
        self.assertEqual(self.files, ['linux.zip', 'SHA256SUMS-partial'])

    def test_log_write_error_does_not_abort_distribution_or_hide_timeout(self):
        with patch('sys.stderr', new_callable=StringIO) as messages:
            self.distribute('timeout', log_error=True)
        self.assertIn('cannot write fdroid-image-build', messages.getvalue())
        self.assertRegex(self.refs['reason'], r'fdroid-image-build log \(failed, \d+ s\)')
        self.assertEqual(self.refs['status'], 'failed')
        self.assertIn('timed out', self.refs['reason'])
        self.assertIn(self.code, self.output)
        self.assertEqual(self.files, ['linux.zip', 'SHA256SUMS-partial'])
        self.assertEqual(self.mr['status'], 'skipped')

    def test_image_build_failure_stops_fdroid_references(self):
        for fault in ('failed', 'mismatch', 'timeout', 'uncached'):
            with self.subTest(fault=fault):
                self.distribute(fault)
                self.assertEqual(self.refs['status'], 'failed')
                self.assertIn(self.code, self.refs['reason'])
                self.assertIn('podman pull' if fault == 'uncached' else 'last diagnostic', self.refs['reason'])
                if fault == 'timeout':
                    self.assertIn('timed out', self.refs['reason'])
                    self.assertIn(f'Building com.trebuchetdynamics.fractal.forge:{self.code}', self.refs['reason'])
                elif fault != 'uncached':
                    self.assertIn(f'{self.code}: failed', self.refs['reason'])
                self.assertIn(self.code, self.output)
                self.assertEqual(self.files, ['linux.zip', 'SHA256SUMS-partial'])
                self.assertEqual(self.mr['status'], 'skipped')
                self.assertEqual(self.log['status'], 'failed')
                self.assertGreaterEqual(self.log['elapsed_seconds'], 0)

    def test_image_build_allows_signed_references_and_original_bundle(self):
        self.distribute()
        self.assertEqual(self.refs['status'], 'published')
        self.assertEqual(self.log['status'], 'passed')
        self.assertGreaterEqual(self.log['elapsed_seconds'], 0)
        self.assertEqual(sum(name.endswith('.apk') for name in self.files), 3)
        self.assertTrue(any(name.endswith('.tar.gz') for name in self.files))
        self.assertEqual(self.mr['status'], 'published')


class ReleaseResultTest(unittest.TestCase):
    def setUp(self):
        self.plan = release_next.Plan("1.2.3", 142, "ea4bd019" + "a" * 32, False, "Release notes")
        self.lanes = {name: {"status": "verified", "publication": "published"}
                      for name in ("android_play", "linux", "web")}
        self.lanes["fdroid"] = {"status": "verified", "publication": "skipped-unavailable",
                                "publication_reason": "F-Droid has no APK publication API"}
        for name, host in (("ios", "darwin"), ("macos", "darwin"), ("windows", "windows")):
            self.lanes[name] = {"status": "skipped-unavailable", "publication": "not-attempted",
                                "reason": f"required native host unavailable: {host}"}
        self.campaign = {"status": "partial", "lanes": self.lanes, "shared_checks": dict(SharedGateTest.PASSED),
                         "stage_log_directory": "stage-logs/ea4bd019-1234"}
        self.steps = {"github": {"status": "published"}, "fdroid-references": {"status": "published"},
                      "fdroid-mr": {"status": "skipped"}}
        self.store = {"status": "pending", "reason": "storefronts still show 1.2.2"}

    def report(self):
        return release_next.report(self.campaign, self.steps, plan=self.plan, commit=self.plan.base_commit,
                                   elapsed_seconds=4080, records=Path("release-artifacts/release-1.2.3/summary.json"),
                                   storefront=self.store)

    def test_complete_for_all_five_destinations_on_this_host(self):
        status, output = self.report()
        self.assertEqual(status, "complete")
        header, *rows, hosts, records = output.splitlines()
        for part in ("1.2.3", "142", "ea4bd019", "1:08:00", "complete"):
            self.assertIn(part, header)
        self.assertEqual([row.strip().split("  ")[0] for row in rows],
                         ["Google Play", "GitHub", "Linux", "Website", "F-Droid"])
        self.assertIn("production track", rows[0])
        self.assertIn(self.store["reason"], rows[0])
        self.assertIn(f"https://github.com/{release_next.REPO}/releases/tag/v1.2.3", rows[1])
        self.assertIn("on the GitHub release", rows[2])
        self.assertIn("handed over", rows[4])
        self.assertIn("no recipe submitted", rows[4])
        self.assertIn("./release.sh --fdroid-status 142", rows[4])
        self.assertEqual(hosts, "Not built on this host: Windows, macOS, iOS (no native host)")
        self.assertEqual(records, "Records: release-artifacts/release-1.2.3/summary.json")
        self.assertNotRegex(output, "skipped-unavailable|not-attempted|darwin")

    def run_main(self, expected_exit, *flags):
        root = Path(self.enterContext(tempfile.TemporaryDirectory()))
        release = release_next.Release(run=FakeRunner(), play_status=lambda: {})
        with (patch.multiple(release_next, ROOT=root, Release=lambda: release, disk_blockers=lambda env: [],
                             local_defaults=lambda: [], lane_blockers=lambda **kwargs: []),
              patch.object(release, "plan", return_value=self.plan),
              patch.object(release, "lanes", return_value=self.campaign),
              patch.object(release_next, "distribute", return_value=self.steps) as distribute,
              patch.object(release_next, "storefront_status", return_value=self.store),
              patch.object(sys, "stdout", new_callable=StringIO) as output):
            self.assertEqual(release_next.main(["--version", self.plan.version, *flags]), expected_exit)
        return output.getvalue(), root / "release-artifacts/release-1.2.3/summary.json", distribute

    def test_play_and_web_skips_distribution_and_preserves_scope_on_retry(self):
        self.campaign["play_and_web"] = True
        output, _, distribute = self.run_main(0, "--play-and-web")
        distribute.assert_not_called()
        self.assertNotIn("F-Droid", output)
        self.lanes["web"]["publication"] = "publication-unknown"
        output, _, distribute = self.run_main(1, "--play-and-web")
        distribute.assert_not_called()
        self.assertIn("./release.sh --play-and-web --version 1.2.3", output)

    def test_main_ends_with_one_report_and_saves_its_status(self):
        output, path, _ = self.run_main(0)
        self.assertTrue(output.rstrip().endswith("summary.json"))
        self.assertNotRegex(output, "campaign status:|release-wide steps:|Play storefronts:")
        self.assertEqual(output.count("Google Play"), 1)
        self.assertIn("complete", output)
        self.assertEqual(json.loads(path.read_text())["status"], "complete")
        self.assertEqual(self.campaign["status"], "partial")

    def test_unconfirmed_website_or_github_has_reason_and_safe_retry(self):
        mismatch = ("deployed header differs from qualified configuration: "
                    "https://example.test/a.png (cross-origin-opener-policy)")
        for name, target, change, reason in (
            ("Website", self.lanes["web"], {"publication": "publication-unknown", "publication_reason": mismatch}, mismatch),
            ("GitHub", self.steps["github"], {"status": "publication-unknown", "reason": "tag mismatch"}, "tag mismatch"),
        ):
            with self.subTest(name=name), patch.dict(target, change):
                output, path, _ = self.run_main(1)
                self.assertEqual(json.loads(path.read_text())["status"], "partial")
                row = next(line for line in output.splitlines() if line.strip().startswith(name))
                self.assertIn(reason, row)
                self.assertIn("Next: correct the cause, then run ./release.sh --version 1.2.3 "
                              "(it reads the destination before it writes).", row)

    def test_play_unknown_never_suggests_another_upload(self):
        self.lanes["android_play"].update(publication="publication-unknown", publication_reason="timeout")
        status, output = self.report()
        self.assertEqual(status, "partial")
        self.assertIn("Do not upload again. Run scripts/ci/play-status.sh --pretty and compare the build and the hash.",
                      output.splitlines()[1])

    def test_failed_and_unavailable_lanes_explain_what_to_fix(self):
        self.lanes["fdroid"] = {"status": "skipped-failed", "reason": "fdroid scan exited 1"}
        self.lanes["android_play"] = {"status": "skipped-unavailable", "reason": "no test device"}
        status, output = self.report()
        self.assertEqual(status, "partial")
        self.assertIn("no test device", output.splitlines()[1])
        self.assertIn("fdroid scan exited 1", output.splitlines()[5])
        self.assertIn(self.campaign["stage_log_directory"], output.splitlines()[5])

    def test_fdroid_handoff_requires_confirmed_reference_publication(self):
        for status in ('failed', 'publication-unknown', None):
            self.steps['github'] = {'status': status}
            verdict, output = self.report()
            self.assertEqual(verdict, 'partial')
            self.assertIn('not confirmed', output.splitlines()[5])
            self.assertNotIn('handed over', output)

    def test_fdroid_needs_both_steps_and_accepts_a_published_mr(self):
        self.steps["fdroid-mr"]["status"] = "published"
        self.assertEqual(self.report()[0], "complete")
        for step in ("fdroid-references", "fdroid-mr"):
            with patch.dict(self.steps, {step: {"status": "failed", "reason": "recipe problem"}}):
                status, output = self.report()
                self.assertEqual(status, "partial")
                self.assertIn("recipe problem", output.splitlines()[5])

    def test_unavailable_native_host_is_excluded_even_for_linux(self):
        self.lanes["linux"] = {"status": "skipped-unavailable", "reason": "required native host unavailable: linux"}
        status, output = self.report()
        self.assertEqual(status, "complete")
        self.assertIn("Not built on this host: Linux, Windows, macOS, iOS", output)

    def test_nothing_done_is_failed(self):
        for key in ("android_play", "web", "linux"):
            self.lanes[key]["publication"] = "publication-unknown"
        self.steps["github"] = {"status": "failed", "reason": "no verified release files"}
        self.steps["fdroid-references"] = {"status": "failed", "reason": "build failed"}
        self.assertEqual(self.report()[0], "failed")

    def test_shared_gate_stops_once_with_campaign_record_only(self):
        reason = "shared flutter_host_tests failed (1): Failing tests: test/viewer_test.dart"
        self.campaign["shared_checks"]["flutter_host_tests"] = "failed"
        for lane in self.lanes.values():
            lane.update(stage="shared-gate", reason=reason, status="skipped-failed", publication="not-attempted")
        output, path, distribute = self.run_main(1)
        distribute.assert_not_called()
        self.assertFalse(path.exists())
        self.assertEqual(output.count("Publication stopped: shared gate did not pass (flutter_host_tests=failed)"), 1)
        self.assertEqual(output.count(reason), 1)
        self.assertRegex(output, r"Release 1\.2\.3 .*stopped")
        self.assertNotIn("published", output)
        self.assertTrue(output.rstrip().endswith("campaign.json"))


class ReleaseNextCheckoutTest(unittest.TestCase):
    detach = ["git", "switch", "--quiet", "--detach", "b" * 40]
    restore = ["timeout", "--verbose", "--kill-after=5s", "60s", "git", "switch", "--quiet",
               "--no-guess", "--no-overwrite-ignore", "--", "operator/work"]

    def setUp(self):
        self.runner = FakeRunner(branch="operator/work")
        release = release_next.Release(run=self.runner, play_status=lambda: {})
        root = self.enterContext(tempfile.TemporaryDirectory())
        self.scratch = self.enterContext(tempfile.TemporaryDirectory())
        self.enterContext(patch.dict(release_next.os.environ, TMPDIR=self.scratch))
        release_next.os.environ.pop("RELEASE_MIN_FREE_GB", None)
        self.space = self.enterContext(patch.object(release_next, "filesystem_space",
                                                    return_value=(1, Path("/"), 500 * 1024**3)))
        self.enterContext(patch.multiple(release_next, ROOT=Path(root), Release=lambda: release,
                                         local_defaults=lambda: [], lane_blockers=lambda: []))
        campaign = {"status": "complete", "shared_checks": dict.fromkeys(release_next.SHARED_CHECKS, "passed")}

        def lanes(mode, plan, artifact_dir):
            self.assertEqual(self.runner.calls[-1], self.detach)
            return campaign

        def distribute(plan, commit, campaign, artifact_dir):
            self.assertEqual(self.runner.calls[-1], self.detach)
            return {"github": {"status": "published"}}

        self.lanes = self.enterContext(patch.object(release, "lanes", side_effect=lanes))
        self.distribute = self.enterContext(patch.object(release_next, "distribute", side_effect=distribute))
        self.enterContext(patch.object(release_next, "storefront_status", return_value={}))
        self.stderr = self.enterContext(patch.object(sys, "stderr", new_callable=StringIO))

    def run_release(self):
        return release_next.main(["--version", "1.1.128"])

    @staticmethod
    def low_tmp_space(path):
        if path == Path("/tmp"):
            return 2, Path("/tmp"), int(3.2 * 1024**3)
        return 1, Path("/"), 500 * 1024**3

    def test_release_stops_when_a_file_system_is_too_full(self):
        self.space.side_effect = self.low_tmp_space
        with patch.object(sys, "stdout", new_callable=StringIO) as output:
            self.assertEqual(release_next.main([]), 1)
        self.assertRegex(output.getvalue(), r"/tmp.*3\.2 GB.*8 GB")
        self.assertIn("nothing was written", self.stderr.getvalue())
        self.assertEqual(self.runner.calls, [])

    def test_dry_run_reports_low_space_before_the_plan(self):
        self.space.side_effect = self.low_tmp_space
        with patch.object(sys, "stdout", new_callable=StringIO) as output:
            self.assertEqual(release_next.main(["--dry-run"]), 0)
        self.assertRegex(output.getvalue(), r"/tmp.*3\.2 GB.*8 GB")
        self.assertLess(output.getvalue().index("/tmp"), output.getvalue().index("finishing a prepared version"))
        self.lanes.assert_not_called()

    def test_minimum_free_space_can_be_overridden(self):
        self.space.side_effect = self.low_tmp_space
        release_next.os.environ["RELEASE_MIN_FREE_GB"] = "2"
        self.assertEqual(release_next.main([]), 0)
        self.distribute.assert_called_once()

    def test_shared_checkout_and_scratch_report_low_space_once_even_when_skips_allowed(self):
        self.space.side_effect = lambda path: (self.low_tmp_space(path) if path == Path("/tmp")
                                              else (1, Path("/data"), 3 * 1024**3))
        with patch.object(sys, "stdout", new_callable=StringIO) as output:
            self.assertEqual(release_next.main(["--allow-skipped-lanes"]), 1)
        self.assertEqual(output.getvalue().count("/data"), 1)
        self.assertEqual(output.getvalue().count("/tmp"), 1)
        self.assertEqual({call.args[0] for call in self.space.call_args_list},
                         {release_next.ROOT, Path(self.scratch), Path("/tmp")})
        self.assertEqual(self.runner.calls, [])

    def test_dry_run_previews_spanish_file_without_publishing(self):
        path = release_next.ROOT / "notes-es.txt"
        path.write_text("Se ha mejorado la búsqueda.\n", encoding="utf-8")
        with patch.object(sys, "stdout", new_callable=StringIO) as output:
            self.assertEqual(release_next.main(["--dry-run", "--version", "1.1.129",
                                                "--notes-file-es", str(path)]), 0)
        self.assertIn("Se ha mejorado la búsqueda.", output.getvalue())
        self.lanes.assert_not_called()
        self.distribute.assert_not_called()

    def assert_restored(self):
        self.assertEqual(self.runner.calls[-2:], [self.detach, self.restore])

    def test_refused_git_push_prints_protected_branch_error_and_returns_one(self):
        marker = release_next.ROOT / release_next.MARKER
        marker.parent.mkdir()
        marker.write_text(MARKER.format(n=128))
        refusal = "remote: error: GH006: Protected branch update failed"
        self.runner.push_error = "progress\n" * 5000 + refusal + "\n"
        self.assertEqual(release_next.run(["--version", "1.1.129"]), 1)
        self.assertIn(refusal, self.stderr.getvalue())
        self.assertEqual(self.stderr.getvalue().count("progress"), 19)
        self.lanes.assert_not_called()

    def test_failed_gh_without_stderr_prints_last_2000_stdout_characters(self):
        error = subprocess.CalledProcessError(1, ["gh", "api"], stderr="", output="discard" + "x" * 2000)
        with patch.object(release_next, "main", side_effect=error):
            self.assertEqual(release_next.run([]), 1)
        self.assertIn("x" * 2000, self.stderr.getvalue())
        self.assertNotIn("discard", self.stderr.getvalue())

    def test_failed_shared_gate_stops_before_publish_or_distribution(self):
        passed = {"status": "complete", "shared_checks": dict(SharedGateTest.PASSED)}
        failed = {**passed, "shared_checks": dict(SharedGateTest.PASSED, flutter_host_tests="failed")}
        for modes, campaigns in [(["prepare"], [failed]), (["prepare", "publish"], [passed, failed])]:
            with self.subTest(modes=modes):
                self.lanes.reset_mock()
                self.lanes.side_effect = campaigns
                self.assertEqual(self.run_release(), 1)
                self.assertEqual([call.args[0] for call in self.lanes.call_args_list], modes)
                self.distribute.assert_not_called()

    def test_no_publication_after_failed_preparation(self):
        self.lanes.side_effect = None
        self.lanes.return_value = {"status": "failed", "shared_checks": dict(SharedGateTest.PASSED)}
        self.assertEqual(self.run_release(), 1)
        self.lanes.assert_called_once()
        self.distribute.assert_not_called()

    def test_unknown_publication_is_visible_to_automation(self):
        self.lanes.side_effect = None
        self.lanes.return_value = {"status": "partial", "shared_checks": dict(SharedGateTest.PASSED),
            "lanes": {"web": {"status": "verified", "publication": "publication-unknown"}}}
        self.assertEqual(self.run_release(), 1)
        self.distribute.assert_called_once()
        self.assertTrue(any(release_next.ROOT.glob("release-artifacts/*/summary.json")))

    def test_restores_branch_after_release(self):
        self.assertEqual(self.run_release(), 0)
        self.distribute.assert_called_once()
        self.assert_restored()

    def test_restores_branch_when_lane_raises(self):
        self.lanes.side_effect = RuntimeError("lane prepare failed")
        with self.assertRaisesRegex(RuntimeError, "lane prepare failed"):
            self.run_release()
        self.distribute.assert_not_called()
        self.assert_restored()

    def test_initially_detached_has_no_switch_back(self):
        self.runner.branch = None
        self.assertEqual(self.run_release(), 0)
        self.assertEqual([call for call in self.runner.calls if "switch" in call], [self.detach])

    def test_restore_failure_does_not_change_the_release_result(self):
        self.runner.restore_error = "error: local changes would be overwritten\nAborting\n"
        self.assertEqual(self.run_release(), 0)
        self.assert_restored()
        self.assertEqual(self.stderr.getvalue().splitlines(), [
            "release: could not restore branch 'operator/work': error: local changes would be overwritten Aborting",
        ])

    def test_restore_failure_does_not_mask_a_lane_exception(self):
        self.runner.restore_error = "fatal: branch is already checked out\n"
        self.lanes.side_effect = RuntimeError("lane prepare failed")
        with self.assertRaisesRegex(RuntimeError, "lane prepare failed"):
            self.run_release()
        self.assert_restored()
        self.assertIn("branch is already checked out", self.stderr.getvalue())


class SharedGateTest(unittest.TestCase):
    PASSED = {"source_integrity": "passed", "privacy_policy": "passed",
              "flutter_analyze": "passed", "flutter_host_tests": "passed"}

    def test_all_four_passed_allows_the_release_wide_steps(self):
        self.assertIsNone(release_next.shared_gate_blocker({"shared_checks": dict(self.PASSED)}))

    def test_a_timed_out_host_test_blocks_the_release_wide_steps(self):
        # 1.1.130, first attempt: flutter test timed out, every check was recorded as
        # unknown, and the tag, GitHub release and fdroiddata MR update still ran.
        checks = dict.fromkeys(self.PASSED, "unknown")
        self.assertIn("flutter_host_tests=unknown", release_next.shared_gate_blocker({"shared_checks": checks}))

    def test_one_failed_or_missing_check_blocks(self):
        for name in self.PASSED:
            with self.subTest(name=name):
                failed = dict(self.PASSED, **{name: "failed"})
                self.assertIn(f"{name}=failed", release_next.shared_gate_blocker({"shared_checks": failed}))
                missing = {k: v for k, v in self.PASSED.items() if k != name}
                self.assertIn(f"{name}=missing", release_next.shared_gate_blocker({"shared_checks": missing}))
        self.assertIsNotNone(release_next.shared_gate_blocker({}))

    def test_a_shared_stage_log_failure_blocks_even_after_all_checks_pass(self):
        campaign = {"shared_checks": dict(self.PASSED), "lanes": {
            "web": {"status": "skipped-failed", "stage": "shared-gate",
                    "reason": "could not write flutter_host_tests.json"},
        }}
        self.assertIsNotNone(release_next.shared_gate_blocker(campaign))


def test_new_series_preserves_build_numbers_across_tags_and_retries():
    release, runner = ReleaseNextPlanTest().release(play=138, marker=138, tags=(138,))
    plan = release.plan(version="1.2.0")
    assert (plan.version, plan.build) == ("1.2.0", 139)

    def prepared(args, **kwargs):
        if args[:2] == ["git", "show"]:
            return subprocess.CompletedProcess(args, 0, "versionName=1.2.0\nversionCode=139\n", "")
        result = runner(args, **kwargs)
        if args[:3] == ["git", "ls-remote", "--tags"] and tagged:
            result.stdout += f"\n{'b' * 40}\trefs/tags/v1.2.0"
        return result

    tagged = False
    release.run = prepared
    assert release.plan().finishes_prepared
    tagged = True
    plan = release.plan()
    assert (plan.version, plan.build, plan.sources["tag"]) == ("1.2.1", 140, 139)
    assert release.plan("1.2.0").build == 139


if __name__ == "__main__":
    unittest.main()
