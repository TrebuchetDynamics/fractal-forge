"""Exercise the build-check command and real metadata writer without a registry or tag."""
import json
import os
from pathlib import Path
import subprocess

import pytest

ROOT = Path(__file__).resolve().parents[2]
CHECK = ROOT / 'scripts/ci/fdroid-build-check.sh'
IMAGE = ('registry.gitlab.com/fdroid/fdroidserver@sha256:'
         'dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2')
APP = 'com.trebuchetdynamics.fractal.forge'
MARKER = dict(line.split('=', 1) for line in
              (ROOT / 'fdroid/version.properties').read_text().splitlines() if '=' in line)
CODES = [str(int(MARKER['versionCode']) * 10 + i) for i in (1, 2, 3)]
HEAD = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True,
                               timeout=5).strip()


def check_environment(tmp_path, fault=''):
    tools = tmp_path / 'bin'
    tools.mkdir()
    work = tmp_path / 'private tmp'
    work.mkdir(mode=0o700)
    (tools / 'git').write_text('''#!/bin/bash
set -eu
if [[ "$1" == -C && "$3" == rev-parse ]]; then shift 2; fi
case "$1" in
  clone)
    [[ "$3" == https://gitlab.com/fdroid/fdroiddata.git ]]
    mkdir -p "$4"/{srclibs,config,.git}
    touch "$4"/{srclibs/flutter.yml,config/categories.yml,config/category_test.png,config.yml,.git/config}
    echo '# upstream fetch exceptions' > "$4/config/fetch.fsck.skipList"
    ;;
  rev-parse)
    [[ "$*" == *"refs/tags/v$VERSION^{commit}"* ]] || exit 2
    [[ "$FAULT" != missing_tag ]] || exit 1
    echo "$COMMIT"
    ;;
  *) exec /usr/bin/git "$@" ;;
esac
''')
    (tools / 'podman').write_text('''#!/usr/bin/python3
import json, os, shutil, sys
from pathlib import Path
args = sys.argv[1:]
with open(os.environ['LOG'], 'a') as log:
    print(json.dumps(args), file=log)
assert args.pop(0) == '--remote=false'
fault = os.environ['FAULT']
if args == ['info', '--format', '{{.Host.Security.Rootless}}']:
    print('false' if fault == 'rootful' else 'true')
elif args[:2] == ['image', 'exists']:
    sys.exit(125 if fault == 'storage_error' else int(fault == 'uncached'))
elif args[0] == 'run':
    mount = Path(args[args.index('--volume') + 1].split(':')[0])
    files = {str(p.relative_to(mount)): p.read_text() for p in mount.rglob('*') if p.is_file()}
    Path(os.environ['INPUTS']).write_text(json.dumps(files))
    for i, code in enumerate(args[-3:]):
        message = 'INFO: compared built binary to supplied reference binary successfully'
        if (mount / 'tmp').is_dir():
            assert 'cp -- "tmp/${app}_$code.apk" /check/tmp/' in args[args.index('-c') + 1]
            message = 'unsigned build' + ('\\n' + 'verbose ' * 25) * 35
            if i != 1 or fault != 'missing_apk':
                (mount / 'tmp' / f'{args[-4]}_{code}.apk').write_text(code)
        if i == 1 and fault == 'no_comparison':
            message = 'reference not compared'
        status = 1 if i == 1 and fault == 'failed' else 0
        (mount / (code + '.log')).write_text(message + '\\nlast diagnostic ' + code + '\\n')
        (mount / (code + '.result')).write_text(f'{status} 120\\n')
    sys.exit(int(fault == 'runtime'))
elif args[0] == 'unshare':
    assert args[1:4] == ['rm', '-rf', '--']
    assert Path(args[4]).parent == Path(os.environ['TMPDIR'])
    shutil.rmtree(args[4])
else:
    raise AssertionError(args)
''')
    (tools / 'apksigcopier').write_text('''#!/bin/bash
set -eu
[[ $1 == compare && $3 == --unsigned && $# == 4 ]]
[[ $(cat "$2") == "$(cat "$4")" ]]
echo "$2 $4" >> "$LOG.comparisons"
if [[ $FAULT == mismatch && $2 == *arm64-v8a* ]]; then
    echo 'signature mismatch' >&2
    exit 1
fi
''')
    for tool in tools.iterdir():
        tool.chmod(0o755)
    log = tmp_path / 'calls'
    env = dict(os.environ, PATH=f'{tools}:/usr/bin:/bin', LOG=str(log), FAULT=fault,
               INPUTS=str(tmp_path / 'inputs'), TMPDIR=str(work), COMMIT=HEAD,
               VERSION=MARKER['versionName'])
    env.pop('APKSIGCOPIER', None)
    return env


def invoke(tmp_path, fault=''):
    env = check_environment(tmp_path, fault)
    log = Path(env['LOG'])
    work = Path(env['TMPDIR'])
    args = [] if fault in ('missing_tag', 'tag') else [f'--commit={HEAD}']
    result = subprocess.run([CHECK, *args], env=env, cwd=ROOT, text=True, timeout=10,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    calls = [json.loads(line) for line in log.read_text().splitlines()] if log.exists() else []
    assert not list(work.iterdir()), result.stdout
    return result, calls


@pytest.mark.parametrize('fault', ['', 'tag'])
def test_only_public_build_inputs_and_three_accepted_codes(tmp_path, fault):
    result, calls = invoke(tmp_path, fault)
    assert result.returncode == 0, result.stdout
    info, exists, run, cleanup = calls
    assert info == ['--remote=false', 'info', '--format', '{{.Host.Security.Rootless}}']
    assert exists == ['--remote=false', 'image', 'exists', IMAGE]
    volume = run[run.index('--volume') + 1]
    assert run[:run.index(IMAGE)] == [
        '--remote=false', 'run', '--rm', '--pull=never', '--http-proxy=false',
        '--network=bridge', '--timeout=14400', '--volume', volume,
        '--user=0', '--entrypoint=/bin/bash',
    ]
    mount = Path(volume.split(':')[0])
    assert mount.parent.parent == tmp_path / 'private tmp'
    assert not mount.exists()
    assert cleanup == ['--remote=false', 'unshare', 'rm', '-rf', '--', str(mount.parent)]
    files = json.loads((tmp_path / 'inputs').read_text())
    recipe = files.pop(f'metadata/{APP}.yml')
    assert files.pop('config/fetch.fsck.skipList') == '# upstream fetch exceptions\n'
    assert set(files) == {'srclibs/flutter.yml', 'config/categories.yml', 'config/category_test.png'}
    assert recipe.count(f'commit: {HEAD}') == 3
    flag, job, _, app, *codes = run[run.index(IMAGE) + 1:]
    assert (flag, app, codes) == ('-c', APP, CODES)
    subprocess.run(['/bin/bash', '-n', '-c', job], check=True, timeout=5)
    assert 'fetchsrclibs "$app:$code" --verbose' in job
    assert 'build --verbose --test --refresh-scanner --on-server --no-tarball "$app:$code"' in job
    assert IMAGE in result.stdout
    for code in CODES:
        assert f'versionCode: {code}\n' in recipe
        assert f'{code}: accepted (2 minutes)' in result.stdout


@pytest.mark.parametrize('fault', ['failed', 'no_comparison', 'runtime'])
def test_rejects_failed_build_missing_proof_or_runtime_error(tmp_path, fault):
    result, calls = invoke(tmp_path, fault)
    assert result.returncode != 0
    assert calls[-1][:3] == ['--remote=false', 'unshare', 'rm']
    if fault == 'runtime':
        assert 'Podman exited' in result.stdout
    else:
        assert f'{CODES[1]}: failed' in result.stdout
        assert f'last diagnostic {CODES[1]}' in result.stdout
        assert f'{CODES[2]}: accepted' in result.stdout


@pytest.mark.parametrize('fault', ['uncached', 'storage_error', 'rootful', 'missing_tag'])
def test_prerequisites_stop_before_run(tmp_path, fault):
    result, calls = invoke(tmp_path, fault)
    assert result.returncode != 0
    assert not any('run' in call or 'pull' in call for call in calls)
    if fault == 'uncached':
        assert f'podman pull {IMAGE}' in result.stdout.splitlines()
    elif fault == 'storage_error':
        assert 'podman pull' not in result.stdout
        assert 'storage' in result.stdout and '125' in result.stdout
    elif fault == 'missing_tag':
        assert f"v{MARKER['versionName']}" in result.stdout and '--commit' in result.stdout
    else:
        assert 'rootless' in result.stdout


@pytest.mark.parametrize('fault', ['', 'failed', 'missing_apk', 'mismatch', 'wrong_commit'])
def test_unpublished_recipe_and_host_comparison(tmp_path, fault):
    env = check_environment(tmp_path, fault)
    subprocess.run([ROOT / 'scripts/build-fdroid.sh', '--metadata-only', f'--commit={HEAD}',
                    f"--version={MARKER['versionName']}", f"--build-number={MARKER['versionCode']}",
                    f'--output-dir={tmp_path}'], env=env, check=True, timeout=10)
    recipe = tmp_path / f'fdroiddata/metadata/{APP}.yml'
    original = recipe.read_text() + '# use this exact file, not a regenerated recipe\n'
    recipe.write_text(original)
    refs = tmp_path / 'signed references'
    refs.mkdir()
    expected = original
    for abi, code in zip(('armeabi-v7a', 'arm64-v8a', 'x86_64'), CODES):
        (refs / f"fractal-forge-android-{abi}-v{MARKER['versionName']}.apk").write_text(code)
        binary = ('    binary: \n      https://github.com/TrebuchetDynamics/fractal-forge/releases/'
                  f'download/v%v/fractal-forge-android-{abi}-v%v.apk\n')
        assert binary in expected
        expected = expected.replace(binary, '')
    commit = '0' * 40 if fault == 'wrong_commit' else HEAD
    result = subprocess.run([CHECK, f'--commit={commit}', f'--recipe={recipe}', f'--references={refs}'],
                            env=env, text=True, capture_output=True, timeout=10)
    assert recipe.read_text() == original
    assert not list(Path(env['TMPDIR']).iterdir())
    if fault == 'wrong_commit':
        assert result.returncode and 'matching release commits' in result.stderr
        assert not (tmp_path / 'inputs').exists()
        return
    files = json.loads((tmp_path / 'inputs').read_text())
    assert files[f'metadata/{APP}.yml'] == expected
    assert not any(path.endswith('.apk') for path in files)
    if fault:
        assert result.returncode and f'{CODES[1]}: failed' in result.stderr
        assert f'last diagnostic {CODES[1]}' in result.stderr
        if fault == 'mismatch':
            assert 'signature mismatch' in result.stderr
    else:
        assert result.returncode == 0, result.stderr
        comparisons = (tmp_path / 'calls.comparisons').read_text().splitlines()
        assert len(comparisons) == 3
        for code, line in zip(CODES, comparisons):
            assert line.startswith(str(refs) + '/') and line.endswith(f'/tmp/{APP}_{code}.apk')
