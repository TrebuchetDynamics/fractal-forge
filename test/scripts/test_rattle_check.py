"""Exercise the refusals of the Rattle proof check without Rattle, Bazel or Rust."""
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
CHECK = ROOT / 'scripts/ci/rattle-check.sh'
CRATE = ROOT / 'rust/crates/fractal-core'
PIN = '3237c1496bb7566637d2bacf51c67d8c984d4e56'
BAZEL_FILES = [CRATE / 'MODULE.bazel', CRATE / '.bazelrc', CRATE / 'BUILD.bazel',
               CRATE / 'examples/rattle_probe/BUILD.bazel']


def run_check(tmp_path, rattle_home):
    marker = tmp_path / 'bazel-ran'
    bazel = tmp_path / 'bazel'
    bazel.write_text(f'#!/bin/bash\ntouch "{marker}"\n')
    bazel.chmod(0o755)
    env = {'PATH': os.environ['PATH'], 'HOME': str(tmp_path), 'RATTLE_HOME': str(rattle_home),
           'RATTLE_BAZEL': str(bazel), 'RATTLE_BAZEL_ROOT': str(tmp_path / 'bazel-root')}
    result = subprocess.run([str(CHECK)], env=env, capture_output=True, text=True, timeout=30)
    return result, marker


def test_refuses_missing_toolchain(tmp_path):
    home = tmp_path / 'empty'
    home.mkdir()
    result, marker = run_check(tmp_path, home)
    assert result.returncode == 2, result.stderr
    assert result.stderr.startswith('rattle-check:')
    assert 'RATTLE_HOME' in result.stderr
    assert not marker.exists()


def test_refuses_wrong_commit(tmp_path):
    home = tmp_path / 'rattle'
    compiler = home / 'rattle/build/rattle'
    compiler.parent.mkdir(parents=True)
    compiler.write_text('#!/bin/bash\n')
    compiler.chmod(0o755)
    git = ['git', '-C', str(home), '-c', 'user.name=test', '-c', 'user.email=test@example.invalid',
           '-c', 'commit.gpgsign=false']
    subprocess.run(['git', 'init', '--quiet', str(home)], check=True, timeout=10)
    subprocess.run(git + ['commit', '--quiet', '--allow-empty', '-m', 'another commit'],
                   check=True, timeout=10)
    result, marker = run_check(tmp_path, home)
    assert result.returncode == 2, result.stderr
    assert PIN in result.stderr
    assert not marker.exists()


def test_bazel_files_name_no_host_path():
    for path in BAZEL_FILES:
        text = path.read_text()
        assert '/home/' not in text, path
        assert 'local_path_override' not in text, path


def test_proof_root_carries_never_panics():
    root = 'src/rattle_kernel.rt'
    assert f'root = "{root}"' in (CRATE / 'BUILD.bazel').read_text()
    assert '#![never_panics]' in (CRATE / root).read_text().splitlines()


def test_bazel_files_skip_no_proof():
    for path in BAZEL_FILES:
        text = path.read_text()
        assert 'proved = False' not in text, path
        assert 'unproved' not in text, path
