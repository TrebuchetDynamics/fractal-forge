#!/usr/bin/env python3
"""Release the next patch everywhere with one command.

``./release.sh`` (no arguments) runs this. In order, and stopping at the first
failure:

1. plan     finish a version prepared on origin/main if its marker is ahead of
            both remote tags and Play, or pick the next patch
2. prep     open and merge a PR with the version marker and store changelogs
            (skipped when origin/main already carries the identity)
3. prepare  run locked host checks and build and verify each lane
4. publish  ``release_platform_lanes.py --publish``: publish verified lanes once
            (Play, Cloudflare web, Linux to the GitHub release)
5. fdroid    build and sign the references and reproduce them in F-Droid's image
6. github    tag and release with every artifact and the store notes
7. mr        update the fdroiddata MR recipe and comment (never a new MR)
8. report   check storefront propagation, print results and save summary.json

Preparation and publication stay two separately verified phases; this script
only stops chaining them by hand. An ambiguous remote write is never retried.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import os
import re
import shutil
import signal
import stat
import subprocess
import sys
import tempfile
import time
from contextlib import ExitStack
from dataclasses import dataclass, field
from datetime import datetime, timedelta
from pathlib import Path
from typing import BinaryIO, Callable

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from release_version import build_number, version_name

RELEASE_LOCK_FD = 9  # Inherited from release.sh on Linux.
DEFAULT_REPO = "TrebuchetDynamics/fractal-forge"
REPO = os.environ.get("GITHUB_RELEASE_REPO", DEFAULT_REPO)
CHANGELOGS = "fastlane/metadata/android/en-US/changelogs"
SPANISH_CHANGELOGS = "fastlane/metadata/android/es-ES/changelogs"
MARKER = "fdroid/version.properties"
PLAY_NOTES_LIMIT = 500
ABI_SUFFIXES = ("1", "2", "3")
FDROID_BUILD_CHECK = "scripts/ci/fdroid-build-check.sh"
TOOL_PROBE_SECONDS = 40  # Allow the scanner's 30-second container limit plus startup.

Runner = Callable[..., subprocess.CompletedProcess]


def _run(args: list[str], *, input: str | None = None, check: bool = True,
         timeout: int | None = None) -> subprocess.CompletedProcess:
    progress = args[:2] == [sys.executable, "scripts/release_platform_lanes.py"]
    return subprocess.run(args, cwd=ROOT, input=input, text=True, stdout=subprocess.PIPE,
                          stderr=None if progress else subprocess.PIPE, check=check, timeout=timeout)


def spanish_summary(notes: str) -> str:
    """Summarize recognized release topics offline without copying English PR titles."""
    topics = (
        (r"catalog|search|thumbnails?", "el catálogo"),
        (r"export\w*|png|gif", "la exportación de imágenes"),
        (r"wallpapers?", "los fondos de pantalla"),
        (r"zoom", "el zoom"),
        (r"panning|gestures?", "la navegación táctil"),
        (r"palettes?|colou?rs?", "las paletas de colores"),
        (r"presets?", "los presets"),
        (r"favorites?", "los favoritos"),
        (r"history", "el historial"),
        (r"viewer|toolbar|controls?", "el visor"),
        (r"render\w*|shaders?|gpu", "el renderizado"),
        (r"accessibility|talkback|screen readers?", "la accesibilidad"),
        (r"mandelbrot", "Mandelbrot"),
        (r"julia", "Julia"),
        (r"burning ship", "Burning Ship"),
        (r"mandelbulb", "Mandelbulb"),
        (r"fractals?", "los fractales"),
    )
    notes = re.sub(r"\bFractal Forge\b", "", notes, flags=re.I)
    matches = [label for pattern, label in topics if re.search(rf"\b(?:{pattern})\b", notes, re.I)]
    if not matches:
        return "Actualización de mantenimiento de Fractal Forge."
    areas = " y ".join(filter(None, (", ".join(matches[:-1]), matches[-1])))
    return f"Esta versión incluye cambios en {areas}."


@dataclass
class Plan:
    version: str
    build: int
    base_commit: str
    needs_prep: bool
    notes: str
    sources: dict = field(default_factory=dict)
    finishes_prepared: bool = False
    notes_es: str | None = None

    def __post_init__(self) -> None:
        self.notes_es = spanish_summary(self.notes) if self.notes_es is None else self.notes_es.strip()
        if not self.notes_es or len(self.notes_es + "\n") >= PLAY_NOTES_LIMIT:
            raise ValueError("es-ES notes must contain 1–498 characters before the final newline")

    def describe(self) -> str:
        action = "finishing a prepared version" if self.finishes_prepared else "next release"
        lines = [f"{action}: {self.version} (build {self.build})",
                 f"  from commit {self.base_commit[:8]}",
                 "  version sources: " + ", ".join(f"{k}={v}" for k, v in self.sources.items()),
                 f"  prep PR: {'needed' if self.needs_prep else 'not needed (origin/main already carries it)'}",
                 f"  store notes ({len(self.notes)} chars): {self.notes}"]
        if self.needs_prep:
            lines.append(f"  es-ES ({len(self.notes_es)} chars): {self.notes_es}")
        return "\n".join(lines)


class Release:
    def __init__(self, run: Runner = _run, play_status: Callable[[], dict] | None = None):
        self.play_and_web = False
        self.run = run
        self.play_status = play_status or self._play_status

    # ---- read-only helpers -------------------------------------------------
    def git(self, *args: str) -> str:
        return self.run(["git", *args]).stdout.strip()

    def _play_status(self) -> dict:
        result = self.run(["scripts/ci/play-status.sh"])
        return json.loads(result.stdout)

    def remote_tag_builds(self) -> list[int]:
        out = self.git("ls-remote", "--tags", "origin", "v*")
        builds = []
        for line in out.splitlines():
            match = re.search(r"refs/tags/v(\d+)\.(\d+)\.(\d+)$", line)
            if match:
                builds.append(build_number(".".join(match.groups())))
        return builds

    def marker_at(self, commit: str) -> tuple[str, int]:
        text = self.git("show", f"{commit}:{MARKER}")
        values = dict(line.split("=", 1) for line in text.splitlines() if "=" in line and not line.startswith("#"))
        return values["versionName"], int(values["versionCode"])

    def release_notes(self) -> str:
        """Merged PR titles on main since the last release prep, as one short line."""
        log = self.git("log", "--first-parent", "--format=%s%x1f%b%x1e", "origin/main", "-200")
        titles: list[str] = []
        for record in log.split("\x1e"):
            if not record.strip():
                continue
            subject, _, body = record.strip().partition("\x1f")
            title = body.strip().splitlines()[0] if subject.startswith("Merge pull request") and body.strip() else subject
            if title.startswith("chore(release): prepare"):
                break
            if not re.match(r"(chore|docs|test|ci)(\(|:)", title) and not subject.startswith("Merge main"):
                titles.append(title.rstrip("."))
        if not titles:
            return "Maintenance and stability improvements."
        text = "What's new: " + "; ".join(reversed(titles)) + "."
        if len(text) > PLAY_NOTES_LIMIT:
            text = text[: PLAY_NOTES_LIMIT - 1].rsplit(";", 1)[0].rstrip() + "."
        return text

    def plan(self, version: str | None = None, notes: str | None = None, notes_es: str | None = None) -> Plan:
        self.git("fetch", "--quiet", "origin", "main", "--tags")
        base = self.git("rev-parse", "origin/main")
        marker_name, marker_code = self.marker_at(base)
        if build_number(marker_name) != marker_code:
            raise RuntimeError(f"{MARKER} on origin/main is inconsistent: {marker_name} vs {marker_code}")
        tags = self.remote_tag_builds()
        play = int(self.play_status().get("latestVersionCode") or 0)
        sources = {"tag": max(tags, default=0), "marker": marker_code, "play": play}
        finishes_prepared = not version and marker_code > max(sources["tag"], play)
        if version:
            build = build_number(version)
            if version != marker_name and build <= max(sources.values()):
                raise ValueError(f"{version} must use a newer build than {max(sources.values())}")
        elif finishes_prepared:
            version, build = marker_name, marker_code
        else:
            build = max(sources.values()) + 1
            version = version_name(marker_name.rsplit(".", 1)[0], build)
        needs_prep = marker_name != version
        tag = f"v{version}"
        if not needs_prep and self.git("tag", "--list", tag):
            tagged = self.git("rev-parse", f"refs/tags/{tag}^{{commit}}")
            if tagged != base:
                source = f"{tag} ({tagged}) and origin/main ({base})"
                if finishes_prepared:
                    raise RuntimeError(f"{source} differ; refusing publication without --version")
                try:
                    self.git("merge-base", "--is-ancestor", tagged, base)
                except subprocess.CalledProcessError as error:
                    raise RuntimeError(f"{source}: cannot confirm ancestry; refusing publication") from error
                try:
                    identity = self.marker_at(tagged)
                except (KeyError, ValueError, subprocess.CalledProcessError) as error:
                    raise RuntimeError(f"{source}: invalid tagged {MARKER}; refusing publication") from error
                if identity != (version, build):
                    raise RuntimeError(f"{source}: {MARKER} differs; refusing publication")
                base = tagged
        if not needs_prep:
            # A retry must keep the same store and GitHub copy.
            notes = notes or self.git("show", f"{base}:{CHANGELOGS}/{build}.txt")
            if notes_es is None:
                notes_es = self.git("show", f"{base}:{SPANISH_CHANGELOGS}/{build}.txt")
        return Plan(version, build, base, needs_prep, notes or self.release_notes(), sources,
                    finishes_prepared=finishes_prepared, notes_es=notes_es)

    # ---- writes ------------------------------------------------------------
    def write_prep_files(self, plan: Plan, root: Path) -> list[str]:
        marker = root / MARKER
        text = marker.read_text()
        text = re.sub(r"^versionName=.*$", f"versionName={plan.version}", text, flags=re.M)
        text = re.sub(r"^versionCode=.*$", f"versionCode={plan.build}", text, flags=re.M)
        marker.write_text(text)
        changed = [MARKER]
        for directory, notes in ((CHANGELOGS, plan.notes), (SPANISH_CHANGELOGS, plan.notes_es)):
            (root / directory).mkdir(parents=True, exist_ok=True)
            for suffix in ("", *ABI_SUFFIXES):
                path = root / directory / f"{plan.build}{suffix}.txt"
                path.write_text(notes.rstrip() + "\n", encoding="utf-8")
                changed.append(path.relative_to(root).as_posix())
        return changed

    def open_prep_pr(self, plan: Plan) -> dict | None:
        pulls = json.loads(self.run(["gh", "api", f"repos/{REPO}/pulls?state=open&base=main&per_page=100"]).stdout)
        title = f"chore(release): prepare {plan.version}"
        matches = [p for p in pulls if p.get("title") == title]
        if len(matches) > 1:
            raise RuntimeError(f"{len(matches)} open PRs are titled '{title}'; close the extras first")
        return matches[0] if matches else None

    def merge_pr(self, number: int, head_sha: str) -> str:
        merged = json.loads(self.run(["gh", "api", "-X", "PUT", f"repos/{REPO}/pulls/{number}/merge",
                                      "-f", "merge_method=merge", "-f", f"sha={head_sha}"]).stdout)
        if not merged.get("merged"):
            raise RuntimeError(f"prep PR #{number} was not merged; nothing was published")
        self.git("fetch", "--quiet", "origin", "main")
        return merged["sha"]

    def open_and_merge_prep(self, plan: Plan) -> str:
        """Merge an open prep PR for this version, or open one; returns the merge commit."""
        existing = self.open_prep_pr(plan)
        if existing:
            print(f"merging existing prep PR #{existing['number']}", flush=True)
            return self.merge_pr(existing["number"], existing["head"]["sha"])
        branch = f"release/prep-{plan.version}"
        head = self.git("rev-parse", "--abbrev-ref", "HEAD")
        if self.git("status", "--porcelain"):
            raise RuntimeError("working tree is dirty; release from a clean checkout")
        self.git("switch", "--quiet", "-c", branch, "origin/main")
        try:
            changed = self.write_prep_files(plan, ROOT)
            self.git("add", "--", *changed)
            self.git("commit", "--quiet", "-m", f"chore(release): prepare {plan.version}\n\n{plan.notes}")
            commit = self.git("rev-parse", "HEAD")
            self.git("push", "--quiet", "-u", "origin", branch)
        finally:
            self.git("switch", "--quiet", head)
        body = (f"Release identity for **{plan.version} ({plan.build})**, opened by `./release.sh`.\n\n"
                f"Store notes (en-US):\n\n> {plan.notes}\n\nStore notes (es-ES):\n\n> {plan.notes_es}\n")
        pr = json.loads(self.run(["gh", "api", "-X", "POST", f"repos/{REPO}/pulls",
                                  "-f", f"title=chore(release): prepare {plan.version}",
                                  "-f", f"head={branch}", "-f", "base=main", "-f", f"body={body}"]).stdout)
        return self.merge_pr(pr["number"], commit)

    def checkout_release_commit(self, commit: str) -> None:
        if self.git("status", "--porcelain"):
            raise RuntimeError("working tree is dirty; release from a clean checkout")
        self.git("switch", "--quiet", "--detach", commit)

    def lanes(self, mode: str, plan: Plan, artifact_dir: Path) -> dict:
        campaign = artifact_dir / "campaign.json"
        if mode == "prepare":
            from release_platform_lanes import _lane_environment
            # The campaign runs analyze and host tests itself with per-stage receipts.
            print("Running locked dependency preparation, Cargo, Python and Bats checks", flush=True)
            environment = _lane_environment("common")
            # Offline tests supply their own flutter/adb doubles through PATH.
            for key in ("ANDROID_DEVICE", "ANDROID_DISPOSABLE_DEVICE", "FLUTTER_BIN"):
                environment.pop(key, None)
            # Six one-hour stages plus ten minutes for setup outside the stage timeouts.
            gate = subprocess.run(["timeout", "--verbose", "--kill-after=10s", "22200s",
                                   "scripts/ci/offline-gate.sh", "--python-bin", "/usr/bin/python3",
                                   "--skip-analyze", "--skip-tests", "--json"], cwd=ROOT,
                                  env=environment, text=True, errors="replace", capture_output=True)
            (artifact_dir / "offline-gate.json").write_text(gate.stdout or "")
            gate.check_returncode()
        print(f"Release {mode} · {plan.version} · {campaign}", flush=True)
        result = self.run([sys.executable, "scripts/release_platform_lanes.py", "--best-effort",
                           f"--{mode}={plan.version}", f"--build-number={plan.build}",
                           *(["--play-and-web"] if self.play_and_web else []),
                           f"--artifact-dir={artifact_dir}", f"--campaign-file={campaign}"], check=False)
        if not campaign.exists():
            raise RuntimeError(f"lane {mode} produced no campaign (exit {result.returncode})")
        record = json.loads(campaign.read_text())
        if record.get("mode") != f"best-effort-{mode}" or (result.returncode and record.get("status") != "failed"):
            raise RuntimeError(f"lane {mode} did not finish (exit {result.returncode}); inspect {campaign}")
        return record


def load_dotenv(path: Path, environ: dict = os.environ) -> list[str]:
    """Load KEY=VALUE lines without overriding the shell; returns the keys set (never values)."""
    if not path.is_file():
        return []
    loaded = []
    for line in path.read_text().splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.removeprefix("export ").split("=", 1)
        key, value = key.strip(), value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "'\"":
            value = value[1:-1]
        if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", key) and key not in environ:
            environ[key] = value
            loaded.append(key)
    return loaded


def _free_port_base() -> str | None:
    """The first base from 41000 whose 100 ports are all free on loopback."""
    import socket
    for base in range(41000, 61000, 1000):
        held = []
        try:
            for port in range(base, base + 100):
                probe = socket.socket()
                held.append(probe)
                probe.bind(("127.0.0.1", port))
            return str(base)
        except OSError:
            continue
        finally:
            for probe in held:
                probe.close()
    return None


def configure_toolchain(root: Path, environ: dict) -> None:
    """Bind the existing provisioned caches before probing tools or planning a release."""
    if not environ.get("AUTOWORK_CACHE"):
        git_dir = subprocess.check_output(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"],
                                          cwd=root, text=True).strip()
        environ["AUTOWORK_CACHE"] = str(Path(git_dir) / "autowork-execution/cache")
    cache = Path(environ["AUTOWORK_CACHE"])
    flutter = (root / "fdroid/flutter.version").read_text().strip()
    pin = re.search(r'^channel\s*=\s*"([^"]+)"', (root / "rust/rust-toolchain.toml").read_text(), re.M)
    if not pin:
        raise RuntimeError("missing Rust release pin in rust/rust-toolchain.toml")
    rust = pin[1]
    # Release hosts can provision the extra WebAssembly target without changing the offline cache.
    tools = cache / "release" if (cache / "release" / f"rustup-{rust}").is_dir() else cache
    defaults = {"FLUTTER_ROOT": cache / f"flutter-{flutter}", "PUB_CACHE": cache / "pub-cache",
                "CARGO_HOME": tools / f"cargo-{rust}", "RUSTUP_HOME": tools / f"rustup-{rust}",
                "PLAYWRIGHT_BROWSERS_PATH": cache / "playwright-browsers",
                "FDROID_BIN": cache / "release/fdroid"}
    for key, path in defaults.items():
        if key not in ("PLAYWRIGHT_BROWSERS_PATH", "FDROID_BIN") or path.exists():
            environ.setdefault(key, str(path))
    sdk = Path(environ["FLUTTER_ROOT"]) / "bin"
    cargo = Path(environ["CARGO_HOME"])
    rust_bin = Path(environ["RUSTUP_HOME"]) / f"toolchains/{rust}-x86_64-unknown-linux-gnu/bin"
    for path in (sdk / "flutter", rust_bin / "cargo", cargo / "registry", Path(environ["PUB_CACHE"])):
        if not os.access(path, os.X_OK):
            raise RuntimeError(f"missing provisioned release prerequisite: {path}")
    environ["PATH"] = os.pathsep.join([str(sdk), str(rust_bin), str(cargo / "bin"),
                                       "/usr/bin", environ.get("PATH", "")])


def select_waydroid(environ: dict, *, dry_run: bool) -> None:
    """Only the designated session can supply both device identifiers automatically."""
    if "ANDROID_DEVICE" in environ or "ANDROID_DISPOSABLE_DEVICE" in environ:
        return
    command = ["bash", "scripts/waydroid-ready.sh"]
    if dry_run:
        command.append("--probe")
    try:
        from release_platform_lanes import _lane_environment
        result = subprocess.run(command, cwd=ROOT, capture_output=True, text=True, timeout=120,
                                env=_lane_environment("common"))
    except (OSError, subprocess.TimeoutExpired) as error:
        print(f"Waydroid unavailable: {error}", file=sys.stderr)
        return
    ready = re.search(r"^Ready: ([0-9.]+:5555) \(WayDroid x86_64 Device\), boot completed$",
                      result.stdout, re.M)
    if result.returncode or not ready:
        print(f"Waydroid unavailable: {result.stderr.strip() or 'readiness not confirmed'}", file=sys.stderr)
        return
    environ["ANDROID_DEVICE"] = environ["ANDROID_DISPOSABLE_DEVICE"] = ready[1]
    print(f"Designated Waydroid test target: {ready[1]}", flush=True)


def default_scratch() -> Path:
    return Path.home() / ".cache/fractal-forge-release/tmp"


def local_defaults(root: Path = ROOT, environ: dict = os.environ, which: Callable = None) -> list[str]:
    """Fill the lane variables that this checkout and machine already determine.

    Returns the keys set (never values). Device selection is separate.
    """
    import base64
    if sys.platform == "linux" and (root / "fdroid/flutter.version").is_file():
        configure_toolchain(root, environ)
    which = which or shutil.which
    found: dict[str, str] = {}
    node24 = None
    play = root / "play-console-upload/play-service-account.json"
    if play.is_file():
        found["PLAY_SERVICE_ACCOUNT_JSON"] = str(play)
    properties = Path(environ.get("ANDROID_KEY_PROPERTIES_FILE") or root / "android/key.properties")
    if properties.is_file():
        found["ANDROID_KEY_PROPERTIES_FILE"] = str(properties)
        values = dict(line.split("=", 1) for line in properties.read_text().splitlines() if "=" in line)
        store = values.get("storeFile", "").strip()
        for keystore in (Path(store), properties.parent / "app" / store, properties.parent / store):
            if store and keystore.is_file():
                found["ANDROID_KEYSTORE_BASE64"] = base64.b64encode(keystore.read_bytes()).decode()
                break
    if not which(environ.get("FDROID_BIN", "fdroid")) and (root / "scripts/ci/fdroid-container.sh").is_file():
        found["FDROID_BIN"] = str(root / "scripts/ci/fdroid-container.sh")
    flutter = which(environ.get("FLUTTER_BIN", "flutter"))
    if flutter:
        found["FLUTTER_ROOT"] = str(Path(flutter).resolve().parents[1])
    if not re.fullmatch(r"[0-9]{4,5}", environ.get("AUTOWORK_PORT_BASE", "")):
        base = _free_port_base()
        if base:
            found["AUTOWORK_PORT_BASE"] = base
    # Playwright 1.59.1 hangs under Node 26 (the 1.1.132 browser journey ran into its
    # 30-minute limit); prefer Node 24 over both newer and older system versions.
    major = _node_major(which("node"))
    if major is not None and major != 24:
        nvm = Path(environ.get("NVM_DIR") or Path.home() / ".nvm") / "versions/node"
        candidates = sorted(nvm.glob("v24.*/bin/node"), key=lambda path: [int(n) for n in path.parts[-3][1:].split(".")])
        if candidates:
            environ["PATH"] = f"{candidates[-1].parent}{os.pathsep}{environ.get('PATH', '')}"
            node24 = "PATH (Node 24)"
    if "TMPDIR" not in environ:
        scratch = default_scratch()
        scratch.mkdir(parents=True, exist_ok=True, mode=0o700)
        scratch.chmod(0o700)
        found["TMPDIR"] = str(scratch)
    filled = [key for key, value in found.items() if not environ.get(key)]
    for key in filled:
        environ[key] = found[key]
    return filled + ([node24] if node24 else [])


def _node_major(node: str | None) -> int | None:
    if not node:
        return None
    try:
        version = subprocess.run([node, "--version"], capture_output=True, text=True, timeout=10).stdout
    except (OSError, subprocess.SubprocessError):
        return None
    match = re.match(r"v(\d+)\.", version)
    return int(match.group(1)) if match else None


def filesystem_space(path: Path) -> tuple[int, Path, int]:
    """Return device, mount point and free bytes, even before default scratch exists."""
    mount = path.resolve()
    while mount != mount.parent and not mount.is_mount():
        mount = mount.parent
    return mount.stat().st_dev, mount, shutil.disk_usage(mount).free


def disk_blockers(environ: dict) -> list[str]:
    try:
        minimum = float(environ.get("RELEASE_MIN_FREE_GB", "8"))
    except ValueError:
        minimum = 0
    if not math.isfinite(minimum) or minimum <= 0:
        return ["RELEASE_MIN_FREE_GB must be a positive number"]

    scratch = Path(environ["TMPDIR"]) if "TMPDIR" in environ else default_scratch()
    seen = set()
    blockers = []
    for path in (ROOT, scratch, Path("/tmp")):
        device, mount, free = filesystem_space(path)
        if device not in seen and free < minimum * 1024**3:
            blockers.append(f"{mount}: {free / 1024**3:.1f} GB free; minimum {minimum:g} GB")
        seen.add(device)
    return blockers


def scratch_error(environ: dict) -> str | None:
    tmpdir = environ.get("TMPDIR")
    try:
        mode = Path(tmpdir).stat().st_mode if tmpdir else 0
    except OSError:
        mode = 0
    if not stat.S_ISDIR(mode) or stat.S_IMODE(mode) != 0o700:
        path = "(unset)" if tmpdir is None else "(empty)" if not tmpdir else repr(tmpdir)
        return f"TMPDIR {path}: select an existing directory with mode 0700 (chmod 700)"
    return None


def _tool_probe(command: list[str], env: dict, *, option: bytes | None = None) -> str | None:
    """Report only the failure category, never output from a potentially broken shim."""
    try:
        # Keep project .env files out of both probes. Only Podman needs the real HOME.
        with tempfile.TemporaryDirectory(dir=env["TMPDIR"]) as scratch, subprocess.Popen(
            command, env={"HOME": scratch, **env}, cwd=scratch, start_new_session=True,
            stdin=subprocess.DEVNULL, stdout=subprocess.PIPE if option else subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        ) as process:
            try:
                output, _ = process.communicate(timeout=TOOL_PROBE_SECONDS)
            except subprocess.TimeoutExpired:
                # Killing just the shim would leave its Node or Podman child running.
                os.killpg(process.pid, signal.SIGKILL)
                return "timed out"
    except OSError:
        return "could not start"
    if process.returncode:
        return f"failed (exit {process.returncode})"
    if option and option not in output.split():
        return f"does not list {option.decode()}"
    return None


def _playwright_blocker() -> str | None:
    remedy = "provision locked dev dependencies with npm ci in the release checkout"
    try:
        project = json.loads((ROOT / "package.json").read_text(encoding="utf-8"))
        pin = project["devDependencies"]["playwright"]
        if not isinstance(pin, str) or not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", pin):
            raise ValueError
    except (OSError, ValueError, KeyError, TypeError, RecursionError):
        return f"web: restore the exact Playwright pin in package.json, then {remedy}"

    package = ROOT / "node_modules/playwright"
    try:
        version = json.loads((package / "package.json").read_text(encoding="utf-8"))["version"]
    except (OSError, ValueError, KeyError, TypeError, RecursionError):
        return f"web: missing or invalid local Playwright package.json; {remedy}"
    if version != pin:
        return f"web: local Playwright version does not match package.json; {remedy}"
    launcher = ROOT / "node_modules/.bin/playwright"
    try:
        if launcher.is_file() and os.access(launcher, os.X_OK):
            if not launcher.is_symlink() or launcher.samefile(package / "cli.js"):
                return None
    except OSError:
        pass
    return f"web: missing or broken executable node_modules/.bin/playwright; {remedy}"


def _wrangler_blocker(environ: dict, path: str) -> str | None:
    # Even --help can read .env and write Wrangler logs and metrics in HOME.
    env = {"PATH": path, "TMPDIR": environ["TMPDIR"], "WRANGLER_SEND_METRICS": "false"}
    reason = _tool_probe(["wrangler", "pages", "deployment", "list", "--help"], env, option=b"--json")
    if reason:
        return f"web: Wrangler pages deployment list --help {reason}; put a working Wrangler with --json first on PATH"
    return None


def _scanner_blocker(environ: dict) -> str | None:
    # Keep the rootless user's local image store, not release credentials.
    env = {key: environ[key] for key in ("PATH", "HOME", "USER", "TMPDIR", "XDG_RUNTIME_DIR",
                                         "XDG_CONFIG_HOME", "XDG_DATA_HOME") if key in environ}
    scanner = shutil.which(environ.get("FDROID_BIN") or "fdroid", path=env.get("PATH", ""))
    if not scanner:  # Already reported by _host_unavailable.
        return None
    # fdroid-scan.sh changes to a fresh public workspace before invoking the CLI.
    if not os.path.isabs(scanner):
        return "fdroid: scanner resolves relative to the checkout; set FDROID_BIN to an absolute executable path"
    if reason := _tool_probe([scanner, "--version"], env):
        return f"fdroid: scanner FDROID_BIN --version {reason}; check the executable and its cached scanner image"
    if Path(scanner).resolve() == ROOT / "scripts/ci/fdroid-container.sh":
        if reason := _tool_probe([scanner, "--check-rustup"], env):
            return f"fdroid: scanner image rustup --version {reason}; set FDROID_BIN to a Rust-enabled scanner"
    return None


def lane_blockers(environ: dict = os.environ, *, play_and_web: bool = False) -> list[str]:
    """Check the shared scratch directory before host probes (adb can start a daemon)."""
    if problem := scratch_error(environ):
        return [problem]

    import release_platform_lanes as lanes

    targets = lanes.PLAY_AND_WEB if play_and_web else ("android_play", "fdroid", "web", "linux")
    blockers = [f"{lane}: {reason}" for lane in targets
                if (reason := lanes._host_unavailable(lane))]
    device, disposable = environ.get("ANDROID_DEVICE"), environ.get("ANDROID_DISPOSABLE_DEVICE")
    if not device or device != disposable:
        blockers.append("android_play, fdroid: set ANDROID_DEVICE and ANDROID_DISPOSABLE_DEVICE to the same "
                        "dedicated test device (shell or .env); the device gate may erase its app data")
    if not re.fullmatch(r"[0-9]{4,5}", environ.get("AUTOWORK_PORT_BASE", "")):
        blockers.append("web, linux: AUTOWORK_PORT_BASE has no free block of 100 ports")
    major = _node_major(shutil.which("node", path=environ.get("PATH")))
    if major is None or major > 24:
        blockers.append(f"web: Node {major or 'is missing'}; the browser journey needs Node 24 or older first on PATH "
                        "(Playwright 1.59.1 hangs under Node 26)")
    for tool in ("rustup", "wasm-bindgen"):
        if not shutil.which(tool, path=environ.get("PATH", "")):
            blockers.append(f"web: {tool} is missing from PATH; required by scripts/build-rust-web.sh")
    # Both the browser checks and publisher resolve relative PATH entries from the release checkout.
    web_path = os.pathsep.join(str(ROOT / entry) for entry in environ.get("PATH", "").split(os.pathsep))
    if not shutil.which("npx", path=web_path):
        blockers.append("web: npx is missing; restore Node/npm on PATH")
    if problem := _playwright_blocker():
        blockers.append(problem)
    if problem := _wrangler_blocker(environ, web_path):
        blockers.append(problem)
    if play_and_web:
        return blockers
    if problem := _scanner_blocker(environ):
        blockers.append(problem)
    if not (Path(environ.get("FLUTTER_ROOT", "")) / "bin/flutter").is_file():
        blockers.append("fdroid references: FLUTTER_ROOT is not the pinned Flutter SDK")
    podman = shutil.which("podman", path=environ.get("PATH", ""))
    if not podman:
        blockers.append("fdroid references: podman is missing from PATH")
    else:
        try:
            probe = subprocess.run(["bash", FDROID_BUILD_CHECK, f"--check-image={podman}"], cwd=ROOT,
                                   env=lanes._lane_environment("common"), capture_output=True, text=True, timeout=75)
            if probe.returncode:
                blockers.append(f"fdroid references: {probe.stderr.strip()}")
        except (OSError, subprocess.TimeoutExpired) as error:
            blockers.append(f"fdroid references: cannot check local Podman image: {error}")
    return blockers


def report(campaign: dict, steps: dict | None, *, plan: Plan, commit: str, elapsed_seconds: float,
           records: Path, storefront: dict | None = None) -> tuple[str, str]:
    """Return the destination verdict and the final block. No steps means publication stopped."""
    lanes = campaign.get("lanes", {})
    stopped = steps is None
    steps = steps or {}
    logs = campaign.get("stage_log_directory")
    names = {"android_play": "Google Play", "github": "GitHub", "linux": "Linux", "web": "Website",
             "fdroid": "F-Droid", "windows": "Windows", "macos": "macOS", "ios": "iOS"}
    unavailable = [key for key in names if (lanes.get(key, {}).get("reason") or "").startswith(
        "required native host unavailable")]
    shared = next((row.get("reason") for row in lanes.values() if row.get("stage") == "shared-gate"), None)
    rows = []
    done = 0
    scoped = campaign.get("play_and_web")
    targets = ("android_play", "web") if scoped else ("android_play", "github", "linux", "web", "fdroid")
    for key in targets:
        if key in unavailable:
            continue
        lane = lanes.get(key, {})
        publication = lane.get("publication")
        detail = lane.get("publication_reason") or lane.get("reason") or ""
        if key == "github":
            github = steps.get("github", {})
            publication, detail = github.get("status"), github.get("reason") or ""
        # F-Droid builds from the tag; its lane is never an APK upload.
        if stopped or key == "fdroid":
            publication = None
            detail = "" if shared else lane.get("reason") or ""

        state = "not attempted"
        if lane.get("status") == "skipped-failed" and not shared:
            state = "failed"
            if logs:
                detail += f"; see {logs}"
        elif key == "fdroid" and not stopped and lane.get("status") == "verified":
            refs, mr = steps.get("fdroid-references", {}), steps.get("fdroid-mr", {})
            if refs.get("status") != "published":
                state, detail = "failed", refs.get("reason") or "signed reference APKs missing"
            elif steps.get("github", {}).get("status") != "published":
                state, detail = "not confirmed", "GitHub reference APK publication not confirmed"
            elif mr.get("status") not in ("published", "skipped"):
                state, detail = "failed", mr.get("reason") or "fdroiddata update missing"
            else:
                done += 1
                state = "handed over"
                update = "recipe submitted" if mr.get("status") == "published" else "no recipe submitted; tag discovery only"
                detail = (f"signed APKs on GitHub; {update}. Catalog not checked. "
                          f"Run ./release.sh --fdroid-status {plan.build}")
        elif publication == "published":
            done += 1
            state = "published"
            if key == "android_play":
                detail = "production track"
                if storefront:
                    detail += f"; storefronts {storefront['status']}: {storefront['reason']}"
            elif key == "github":
                detail = f"https://github.com/{REPO}/releases/tag/v{plan.version}" + (f"; {detail}" if detail else "")
            elif key == "linux":
                detail = "on the GitHub release"
            elif key == "web":
                detail = "https://fractal.trebuchetdynamics.com"
        elif publication == "publication-unknown":
            state = "not confirmed"
            if key == "android_play":
                detail += " Do not upload again. Run scripts/ci/play-status.sh --pretty and compare the build and the hash."
            else:
                scope = "--play-and-web " if scoped else ""
                detail += (f" Next: correct the cause, then run ./release.sh {scope}--version {plan.version} "
                           "(it reads the destination before it writes).")
        elif publication == "failed":
            state = "failed"
        detail = " ".join(detail.strip().splitlines())
        rows.append(f"  {names[key]:11}  {state:13}  {detail}".rstrip())

    status = "complete" if done == len(rows) else "partial" if done else "failed"
    if stopped:
        status = "stopped"
    duration = timedelta(seconds=round(elapsed_seconds))
    lines = [f"Release {plan.version} (build {plan.build}) · {commit[:8]} · {duration} · {status}"]
    if shared:
        lines.append(f"Shared gate: {shared}" + (f"; see {logs}" if logs else ""))
    lines.extend(rows)
    if unavailable:
        lines.append("Not built on this host: " + ", ".join(names[key] for key in unavailable) + " (no native host)")
    lines.append(f"Records: {records}")
    return status, "\n".join(lines)


def _expired_versions(run: Runner, active: str) -> set[str]:
    """Require a successful, complete GitHub inventory before considering any local files."""
    result = run(["gh", "api", f"repos/{REPO}/releases", "--hostname", "github.com",
                  "--paginate", "--slurp"], timeout=60)
    result.check_returncode()
    pages = json.loads(result.stdout)
    if not isinstance(pages, list) or not all(isinstance(page, list) for page in pages):
        raise ValueError("invalid release pages")
    component = r"(?:0|[1-9][0-9]*)"
    stable = re.compile(rf"v{component}\.{component}\.{component}")
    published = set()
    for page in pages:
        for row in page:
            if not isinstance(row["draft"], bool) or not isinstance(row["prerelease"], bool):
                raise ValueError("invalid release flags")
            tag = row["tag_name"]
            if row["draft"] or row["prerelease"] or not stable.fullmatch(tag):
                continue
            datetime.strptime(row["published_at"], "%Y-%m-%dT%H:%M:%SZ")
            published.add(tag[1:])

    def numeric(version: str) -> tuple[int, ...]:
        return tuple(map(int, version.split(".")))

    return {v for v in sorted(published, key=numeric)[:-2] if numeric(v) < numeric(active)}


def _open_directory(stack: ExitStack, name: str, parent: int | None = None) -> int:
    fd = os.open(name, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW, dir_fd=parent)
    stack.callback(os.close, fd)
    return fd


def _regular_file(parent: int, name: str) -> BinaryIO:
    fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=parent)
    info = os.fstat(fd)
    if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1:
        os.close(fd)
        raise ValueError("not a regular file")
    return os.fdopen(fd, "rb")


def _staged_packages(stack: ExitStack, parent: int, path: Path, version: str) -> list[tuple[int, str, os.stat_result]]:
    """Validate the entire attempt first. Record paths are comparisons, never filesystem inputs."""
    from release_platform_lanes import LANES, _lane_artifact_patterns

    attempt = _open_directory(stack, path.name, parent)
    with _regular_file(attempt, "campaign.json") as stream:
        campaign = json.load(stream)
    build = str(build_number(version))
    commit = campaign["identity"]["commit"]
    identity = {"version": version, "build_number": build, "commit": commit}
    lanes = campaign["lanes"]
    if (campaign["schemaVersion"] != 1 or campaign["mode"] not in ("best-effort-prepare", "best-effort-publish")
            or campaign["status"] not in ("complete", "partial") or campaign["evidence"]["status"] != "verified"
            or not re.fullmatch("[0-9a-f]{40}", commit) or not identity.items() <= campaign["identity"].items()
            or set(lanes) != set(LANES)
            or any(lanes[lane]["status"] not in ("verified", "skipped-unavailable", "skipped-failed") for lane in LANES)
            or shared_gate_blocker(campaign)):
        raise ValueError("unrecognized campaign")
    verified = [item for lane in LANES if lanes[lane]["status"] == "verified" for item in lanes[lane]["artifacts"]]
    if not verified or verified != campaign["verified_artifacts"]:
        raise ValueError("incomplete verified subset")

    # The campaign's verified subset must still agree with the local evidence.
    evidence = _open_directory(stack, "evidence", attempt)
    if campaign["evidence"]["manifest"] != str(path / "evidence/release-manifest.json"):
        raise ValueError("unexpected evidence path")
    with _regular_file(evidence, "release-manifest.json") as stream:
        manifest = json.load(stream)
    expected_artifacts = [{**item, "path": os.path.relpath(item["path"], path / "evidence")} for item in verified]
    if (manifest["schemaVersion"] != 1 or manifest["version"] != version or manifest["buildNumber"] != build
            or manifest["commit"] != commit or manifest["artifacts"] != expected_artifacts):
        raise ValueError("evidence mismatch")

    packages = []
    abis = ("armeabi-v7a", "arm64-v8a", "x86_64")
    for lane in ("android_play", "fdroid", "linux", "web"):
        row = lanes[lane]
        if row["status"] != "verified":
            continue
        if (row["artifact_verdict"] != "passed" or row["candidate_verdict"] != "passed"
                or row["candidate"] != f"{lane}:{version}+{build}@{commit}" or not identity.items() <= row.items()):
            raise ValueError("unverified lane identity")
        expected = [Path(pattern.replace("*", abi)) for pattern in _lane_artifact_patterns(lane, version)
                    for abi in (abis if "*" in pattern else ("",))]
        records = {item["name"]: item for item in row["artifacts"]}
        if len(row["artifacts"]) != len(expected) or set(records) != {p.name for p in expected}:
            raise ValueError("unexpected staged artifacts")
        directory = _open_directory(stack, "fdroid", attempt) if lane == "fdroid" else attempt
        for index, relative in enumerate(expected):
            name = relative.name
            record = records[name]
            if record["path"] != str(path / relative):
                raise ValueError("unexpected staged path")
            with _regular_file(directory, name + ".provenance") as receipt:
                lines = receipt.read().decode().splitlines()
                fields = dict(line.split("=", 1) for line in lines)
            if lane == "fdroid" and (fields["abi"] != abis[index] or fields["unsigned"] != "true"
                                     or fields["version_code"] != build + ABI_SUFFIXES[index]):
                raise ValueError("unsigned APK provenance mismatch")
            build_key = "base_build_number" if lane == "fdroid" else "build_number"
            if (len(fields) != len(lines) or fields["version"] != version or fields[build_key] != build
                    or ("build_number" in fields and "base_build_number" in fields) or fields["commit"] != commit
                    or fields["sha256"] != record["sha256"]):
                raise ValueError("provenance mismatch")
            with _regular_file(directory, name) as binary:
                info = os.fstat(binary.fileno())
                if (not info.st_size or type(record["bytes"]) is not int or info.st_size != record["bytes"]
                        or hashlib.file_digest(binary, "sha256").hexdigest() != record["sha256"]):
                    raise ValueError("staged binary mismatch")
            packages.append((directory, name, info))
    return packages


def cleanup_staged(run: Runner, active: str) -> str:
    """Best effort under the launcher lock; count only successful unlinks."""
    if sys.platform != "linux" or REPO != DEFAULT_REPO:
        return "skipped (requires the Linux launcher and canonical repository)"
    root = ROOT / "release-artifacts"
    removed = total = skipped = 0
    with ExitStack() as stack:
        try:
            parent = _open_directory(stack, str(root))
            attempts = os.listdir(parent)
        except FileNotFoundError:
            return "removed 0 files (0 bytes)"
        except OSError:
            return "skipped (unsafe or inaccessible release-artifacts)"
        # A direct Python invocation must not clean up outside the launcher's lock.
        import fcntl
        try:
            inherited = os.fstat(RELEASE_LOCK_FD)
            lock = os.environ.get("RELEASE_LOCK_FILE")
            if not lock:
                common = run(["git", "rev-parse", "--git-common-dir"], timeout=10).stdout.strip()
                lock = ROOT / common / "release.lock"
            if not stat.S_ISREG(inherited.st_mode) or not os.path.samestat(inherited, os.stat(lock, follow_symlinks=False)):
                return "skipped (missing launcher release lock)"
            fcntl.flock(RELEASE_LOCK_FD, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except (OSError, subprocess.SubprocessError, ValueError):
            return "skipped (cannot confirm release lock)"
        try:
            expired = _expired_versions(run, active)
        except (OSError, subprocess.SubprocessError, KeyError, TypeError, ValueError, RecursionError):
            return "skipped (GitHub release lookup failed or incomplete)"
        if not expired:
            return "skipped (no confirmed versions outside retention)"
        for name in attempts:
            match = re.fullmatch(r"release-([0-9]+\.[0-9]+\.[0-9]+)(?:-[a-z0-9_]{8})?", name)
            if not match or match[1] not in expired:
                continue
            try:
                with ExitStack() as attempt:
                    packages = _staged_packages(attempt, parent, root / name, match[1])
                    for directory, filename, info in packages:
                        current = os.stat(filename, dir_fd=directory, follow_symlinks=False)
                        if not os.path.samestat(info, current) or info.st_ctime_ns != current.st_ctime_ns:
                            raise ValueError("staged file changed")
                        os.unlink(filename, dir_fd=directory)
                        removed += 1
                        total += info.st_size
            except (OSError, KeyError, TypeError, ValueError, AttributeError, RecursionError):
                skipped += 1
    detail = f"; attempts skipped (missing, inaccessible or unverifiable files): {skipped}" if skipped else ""
    return f"removed {removed} {'file' if removed == 1 else 'files'} ({total} bytes){detail}"


def attempt_directory(root: Path, version: str) -> Path:
    path = root / "release-artifacts" / f"release-{version}"
    try:
        path.mkdir(mode=0o700, parents=True)
        return path
    except FileExistsError:
        # Keep old paths valid for the provenance and readback records.
        return Path(tempfile.mkdtemp(prefix=path.name + "-", dir=path.parent))


def storefront_status(version: str, artifact_dir: Path) -> dict:
    """Observe propagation independently of the confirmed Play upload."""
    from release_platform_lanes import _lane_environment
    path = artifact_dir / "play-live-check.json"
    try:
        result = subprocess.run(["scripts/ci/play-live-check.sh", "--expected-version", version,
                                 "--output", str(path)], cwd=ROOT, env=_lane_environment("play"),
                                capture_output=True, timeout=180)
        if result.returncode in (0, 1) and path.is_file():
            data = json.loads(path.read_text())
            failed = {key for key, check in data["checks"].items() if not check["passed"]}
            if result.returncode == 0 and not failed and data["checks"]["propagation"]["passed"]:
                return {"status": "visible", "reason": "sampled storefronts match"}
            status = "pending" if failed == {"propagation"} else "unknown"
            return {"status": status, "reason": " ".join(data["reasons"])}
    except (OSError, subprocess.TimeoutExpired, ValueError, KeyError, TypeError, AttributeError):
        pass
    return {"status": "unknown", "reason": f"run scripts/ci/play-live-check.sh --expected-version {version}"}


def main(argv: list[str] | None = None) -> int:
    started = time.monotonic()
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--play-and-web", action="store_true", help="only release Google Play and the website")
    parser.epilog = "Read-only catalog check: ./release.sh --fdroid-status BASE_BUILD (e.g. 141)"
    parser.add_argument("--dry-run", action="store_true", help="print the plan; write nothing")
    parser.add_argument("--version", help="release this X.Y.Z instead of the next patch (to finish a partial release)")
    parser.add_argument("--notes-file", type=Path, help="store notes to use instead of merged PR titles")
    parser.add_argument("--notes-file-es", type=Path, help="Spanish store notes instead of the offline summary")
    parser.add_argument("--allow-skipped-lanes", action="store_true",
                        help="release although a lane this machine could build will be skipped")
    args = parser.parse_args(argv)
    loaded = load_dotenv(ROOT / ".env")
    if loaded:
        print(f"loaded from .env: {', '.join(sorted(loaded))}", flush=True)
    # Check before local_defaults creates scratch or any host probes or planning run.
    space_errors = disk_blockers(os.environ)
    for problem in space_errors:
        print(f"release: {problem}", flush=True)
    if space_errors and not args.dry_run:
        print("release: fix disk space before releasing; nothing was written", file=sys.stderr)
        return 1
    filled = local_defaults()
    if filled:
        print(f"set from this checkout and machine: {', '.join(sorted(filled))}", flush=True)
    release = Release()
    if not scratch_error(os.environ):
        if not args.dry_run and release.git("status", "--porcelain"):
            raise RuntimeError("working tree is dirty; release from a clean checkout")
        if (ROOT / "scripts/waydroid-ready.sh").is_file():
            select_waydroid(os.environ, dry_run=args.dry_run)
    if args.play_and_web:
        print("Destinations limited to Google Play and the website", flush=True)
        release.play_and_web = True
    blockers = lane_blockers(play_and_web=True) if args.play_and_web else lane_blockers()
    for blocker in blockers:
        print(f"would be skipped: {blocker}", flush=True)
    # TMPDIR is shared by every lane, and planning itself can write (git fetch, Play edit).
    if any(blocker.startswith("TMPDIR ") for blocker in blockers):
        if args.dry_run:
            print("dry run: nothing was written", flush=True)
            return 0
        print("release: fix TMPDIR before releasing; nothing was written", file=sys.stderr)
        return 1
    if blockers and not args.dry_run and not args.allow_skipped_lanes:
        print("release: fix the lines above, or pass --allow-skipped-lanes; nothing was written", file=sys.stderr)
        return 1
    notes = args.notes_file.read_text().strip() if args.notes_file else None
    if notes and len(notes) > PLAY_NOTES_LIMIT:
        parser.error(f"notes are {len(notes)} characters; the store limit is {PLAY_NOTES_LIMIT}")
    notes_es = args.notes_file_es.read_text(encoding="utf-8") if args.notes_file_es else None
    plan = release.plan(args.version, notes, notes_es=notes_es)
    print(plan.describe(), flush=True)
    if args.dry_run:
        print("dry run: no release PR, build or publication", flush=True)
        return 0
    try:
        start_branch = release.git("symbolic-ref", "--quiet", "HEAD").removeprefix("refs/heads/")
    except subprocess.CalledProcessError as error:
        if error.returncode != 1:  # Git uses 1 for a detached HEAD.
            raise
        start_branch = None

    try:
        commit = release.open_and_merge_prep(plan) if plan.needs_prep else plan.base_commit
        release.checkout_release_commit(commit)
        print(f"Staged cleanup: {cleanup_staged(release.run, plan.version)}", flush=True)
        artifact_dir = attempt_directory(ROOT, plan.version)
        campaign = release.lanes("prepare", plan, artifact_dir)
        blocker = shared_gate_blocker(campaign)
        if not blocker and campaign.get("status") not in ("complete", "partial"):
            blocker = "no qualified lanes"
        if not blocker:
            campaign = release.lanes("publish", plan, artifact_dir)
            blocker = shared_gate_blocker(campaign)
        if blocker:
            print(f"Publication stopped: {blocker}", flush=True)
            _, block = report(campaign, None, plan=plan, commit=commit, elapsed_seconds=time.monotonic() - started,
                              records=artifact_dir.relative_to(ROOT) / "campaign.json")
            print(block, flush=True)
            return 1
        steps = {}
        if not args.play_and_web:
            print("Building signed F-Droid references and verifying GitHub downloads", flush=True)
            steps = distribute(plan, commit, campaign, artifact_dir)
        lanes = campaign.get("lanes", {})
        summary = {"version": plan.version, "build": plan.build, "commit": commit,
                   "campaign": "campaign.json", "steps": steps,
                   "lanes": {name: {key: row.get(key) for key in ("status", "publication", "reason",
                                                                  "publication_reason")}
                             for name, row in lanes.items()}}
        if lanes.get("android_play", {}).get("publication") == "published":
            summary["storefront"] = storefront_status(plan.version, artifact_dir)
        summary_path = artifact_dir / "summary.json"
        summary["status"], block = report(campaign, steps, plan=plan, commit=commit,
                                          elapsed_seconds=time.monotonic() - started,
                                          records=summary_path.relative_to(ROOT), storefront=summary.get("storefront"))
        summary_path.write_text(json.dumps(summary, indent=2) + "\n")
        print(block, flush=True)
        lanes_ok = campaign.get("status") in ("complete", "partial") and not any(
            row.get("publication") == "publication-unknown" for row in lanes.values())
        if args.play_and_web:
            return 0 if summary["status"] == "complete" else 1
        return 0 if lanes_ok and all(s["status"] in ("published", "skipped") for s in steps.values()) else 1
    finally:
        if start_branch is not None:
            try:
                # Hooks and checkout filters can block, even though switching is local.
                release.run(["timeout", "--verbose", "--kill-after=5s", "60s", "git", "switch",
                             "--quiet", "--no-guess", "--no-overwrite-ignore", "--", start_branch])
            except (OSError, subprocess.CalledProcessError) as error:
                reason = getattr(error, "stderr", None) or str(error)
                print(f"release: could not restore branch '{start_branch}': {' '.join(reason.splitlines())}",
                      file=sys.stderr)


SHARED_CHECKS = ("source_integrity", "privacy_policy", "flutter_analyze", "flutter_host_tests")


def shared_gate_blocker(campaign: dict) -> str | None:
    """Why the release-wide steps must not run, or None when the shared gate passed.

    The tag, the GitHub release and the fdroiddata MR update are public and are not
    undone, so they need the same shared gate as every lane: all four checks passed
    and the gate completed.
    """
    checks = campaign.get("shared_checks") or {}
    bad = [f"{name}={checks.get(name, 'missing')}" for name in SHARED_CHECKS if checks.get(name) != "passed"]
    if bad:
        return "shared gate did not pass (" + ", ".join(bad) + ")"
    # The checks can all pass before a stage log write fails and stops the gate.
    if any(row.get("stage") == "shared-gate" for row in campaign.get("lanes", {}).values()):
        return "shared gate did not complete"
    return None


def _verified_paths(campaign: dict, lane: str) -> list[Path]:
    row = campaign.get("lanes", {}).get(lane, {})
    if row.get("status") != "verified":
        return []
    return [Path(a["path"]) for a in row.get("artifacts", [])]


def _check_fdroid_image(sh: Runner, campaign: dict, build: int, commit: str, recipe: Path, refs: Path) -> dict:
    from release_platform_lanes import _write_stage_log

    command = ["bash", FDROID_BUILD_CHECK, f"--commit={commit}", f"--recipe={recipe}", f"--references={refs}"]
    started = time.monotonic()
    try:
        result = sh(command, timeout=90 * 60)
        code, stdout, stderr = result.returncode, result.stdout, result.stderr
        failure = f"exited {code}" if code else None
    except subprocess.TimeoutExpired as error:
        # TimeoutExpired can carry partial bytes even when subprocess.run uses text=True.
        code = None
        stdout = error.stdout or ""
        stderr = error.stderr or ""
        if isinstance(stdout, bytes):
            stdout = stdout.decode(errors="replace")
        if isinstance(stderr, bytes):
            stderr = stderr.decode(errors="replace")
        failure = f"timed out after {error.timeout} seconds"
    if failure:
        # Keep ABI verdicts even when a long Gradle log pushes them out of the tail.
        lines = (stderr or stdout).splitlines()
        verdicts = [line for line in lines if re.match(r"^\d+: failed", line)]
        if code is None:
            verdicts += [line for line in stdout.splitlines() if line.startswith("Building ")][-1:]
        affected = "; ".join(verdicts) or ", ".join(f"{build}{suffix}" for suffix in ABI_SUFFIXES)
        tail = "\n".join(line for line in lines[-6:] if line not in verdicts)[-1200:]
        reason = f"fdroid-image-build {failure}: {affected}\n{tail}"
    else:
        reason = "built, signed and reproduced in the F-Droid build image"
    status = "failed" if failure else "passed"
    elapsed = time.monotonic() - started
    try:
        _write_stage_log(Path(campaign["stage_log_directory"]), "fdroid-image-build", command,
                         status=status, returncode=code, stdout=stdout, stderr=stderr,
                         reason=reason, elapsed_seconds=elapsed)
    except OSError as error:
        # Keep the verdict and timing in summary.json without aborting other destinations.
        warning = f"cannot write fdroid-image-build log ({status}, {elapsed:.0f} s): {error}"
        print(f"[release] {warning}", file=sys.stderr)
        reason += f"\n{warning}"
    return {"status": "failed" if failure else "published", "reason": reason}


def distribute(plan: Plan, commit: str, campaign: dict, artifact_dir: Path,
               run: Runner | None = None) -> dict[str, dict]:
    """F-Droid references, GitHub and the fdroiddata MR, each recorded separately."""
    import release_distribute as dist
    import release_fdroid_mr
    import release_platform_lanes as lanes

    sh = run or (lambda args, **kw: subprocess.run(args, cwd=ROOT, text=True, errors="replace", capture_output=True, **kw))
    identity = {"version": plan.version, "build_number": str(plan.build), "commit": commit}
    steps: dict[str, dict] = {}
    refs_dir, meta_dir = artifact_dir / "fdroid-references", artifact_dir / "fdroid-metadata"
    abis = ("armeabi-v7a", "arm64-v8a", "x86_64")
    refs = [refs_dir / f"fractal-forge-android-{abi}-v{plan.version}.apk" for abi in abis]

    if campaign.get("lanes", {}).get("fdroid", {}).get("status") != "verified":
        steps["fdroid-references"] = {"status": "skipped", "reason": "F-Droid qualification did not pass"}
    else:
        build = sh(["bash", "scripts/build-fdroid-references.sh", f"--version={plan.version}",
                    f"--build-number={plan.build}", f"--commit={commit}", f"--output-dir={refs_dir}"])
        meta = sh(["bash", "scripts/build-fdroid.sh", f"--version={plan.version}", f"--build-number={plan.build}",
                   f"--commit={commit}", "--metadata-only", f"--output-dir={meta_dir}"])
        bundle = meta_dir / f"fractal-forge-fdroiddata-v{plan.version}.tar.gz"
        recipe_path = meta_dir / "fdroiddata" / release_fdroid_mr.RECIPE_PATH
        if build.returncode or not all(p.is_file() for p in refs):
            steps["fdroid-references"] = {"status": "failed", "reason": (build.stderr or build.stdout)[-400:]}
        elif meta.returncode or not bundle.is_file() or not recipe_path.is_file():
            steps["fdroid-references"] = {"status": "failed", "reason": "recipe rendering failed: " + meta.stderr[-300:]}
        else:
            try:
                lanes.check_host_paths("fdroid-references", refs, Path(campaign["stage_log_directory"]))
            except lanes.HostPathScanError as error:
                steps["fdroid-references"] = {"status": "failed", "reason": str(error)}
            else:
                steps["fdroid-references"] = _check_fdroid_image(sh, campaign, plan.build, commit, recipe_path, refs_dir)

    files = [*_verified_paths(campaign, "linux"), *_verified_paths(campaign, "web")]
    if steps["fdroid-references"]["status"] == "published":
        files += [*refs, bundle]
    if not files:
        steps["github"] = {"status": "failed", "reason": "no verified release files"}
        steps["fdroid-mr"] = {"status": "skipped", "reason": "no GitHub release to point at"}
        return steps
    files.append(dist.write_checksums(files, artifact_dir / "SHA256SUMS",
                                      partial=steps["fdroid-references"]["status"] != "published"))
    record = dist.asset_record(identity, files)
    record["notes"] = plan.notes

    github = lanes.publish_once(record, lanes._github_write, lanes._github_readback)
    if github["publication"] == "published":
        try:
            dist.set_github_notes(plan.version, plan.notes)
        except RuntimeError as error:
            github["publication_reason"] = f"published; notes not updated: {error}"
    steps["github"] = {"status": github["publication"], "reason": github.get("publication_reason", "")}

    has_refs = steps["fdroid-references"]["status"] == "published"
    if github["publication"] != "published" or not has_refs:
        steps["fdroid-mr"] = {"status": "skipped",
                              "reason": "needs the signed references on a confirmed GitHub release"}
        return steps
    import tarfile
    with tarfile.open(bundle) as archive:
        member = next(m for m in archive.getmembers() if m.name.endswith(release_fdroid_mr.RECIPE_PATH))
        recipe = archive.extractfile(member).read().decode()
    digests = {p.name: dist.sha256_file(p) for p in refs}
    try:
        outcome = release_fdroid_mr.FdroidMr().update(plan.version, plan.build, commit, recipe, digests)
        steps["fdroid-mr"] = {"status": "published", "reason": json.dumps(outcome)}
    except release_fdroid_mr.AlreadyMerged as error:
        steps["fdroid-mr"] = {"status": "skipped", "reason": str(error)}
    except RuntimeError as error:
        steps["fdroid-mr"] = {"status": "failed", "reason": str(error)}
    return steps


def _command_details(error: Exception) -> str:
    if not isinstance(error, subprocess.CalledProcessError):
        return ""
    output = (error.stderr or "").rstrip() or (error.stdout or "").rstrip()
    tail = "\n".join(output.splitlines()[-20:])[-2000:]
    return f"\n{tail}" if tail else ""


def run(argv: list[str] | None = None) -> int:
    try:
        return main(argv)
    except (OSError, RuntimeError, ValueError, subprocess.CalledProcessError) as error:
        print(f"release: {error}{_command_details(error)}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(run())
