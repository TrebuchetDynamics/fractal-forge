import csv
import hashlib
import subprocess
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'scripts'))
import check_android_distribution as distribution


CERT = '8d5f69b91dd44476ceaad141f1fa9f6abeccdfa20cd3f7bcdfe709df623878fd'
SIGNER = f'Signer #1 certificate SHA-256 digest: {CERT}\n'
HEADER = ['channel', 'apk', 'tag', 'versionCode', 'abi', 'digest']


@pytest.fixture
def rows(tmp_path):
    records = []
    for channel, version, base in [('fdroid', '1.2.2', 141), ('github', '1.2.5', 144)]:
        for offset, abi in enumerate(('armeabi-v7a', 'arm64-v8a', 'x86_64'), 1):
            code = str(base * 10 + offset)
            apk = tmp_path / f'private {code}.apk'
            apk.write_bytes(code.encode())
            digest = hashlib.sha256(apk.read_bytes()).hexdigest()
            records.append([channel, apk.name, 'v' + version, code, abi, 'sha256:' + digest])
    return records


@pytest.fixture
def tools(monkeypatch, rows, tmp_path):
    outputs = {}
    for _, name, tag, code, abi, _ in rows:
        outputs[code] = {
            'aapt': (f"package: name='com.trebuchetdynamics.fractal.forge' versionCode='{code}' "
                     f"versionName='{tag[1:]}' platformBuildVersionName='16'\n"
                     f"native-code: '{abi}'\n"),
            'apksigner': 'Signer #1 certificate DN: private\n' + SIGNER,
        }

    def run(command, **kwargs):
        assert kwargs['check'] is True
        assert list(command[:-1]) in (['aapt', 'dump', 'badging'], ['apksigner', 'verify', '--print-certs'])
        apk = Path(command[-1])
        assert apk.parent == tmp_path
        output = outputs[apk.read_text()][command[0]]
        if isinstance(output, Exception):
            raise output
        return subprocess.CompletedProcess(command, 0, output, '')

    monkeypatch.setattr(subprocess, 'run', run)
    return outputs


@pytest.fixture
def check(tmp_path, rows, tools, capsys):
    def invoke(error=None):
        manifest = tmp_path / 'private.csv'
        with manifest.open('w', newline='') as stream:
            csv.writer(stream).writerows([HEADER, *rows])
        status = distribution.main(['--manifest', str(manifest)])
        captured = capsys.readouterr()
        output = captured.out + captured.err
        assert 'private' not in output and str(tmp_path) not in output
        if error:
            assert status != 0 and 'FAIL' in output and error in output
        else:
            assert status == 0 and not captured.err
        return output
    return invoke


def test_independent_release_trios(check, rows):
    lines = check().splitlines()
    assert len(lines) == 6
    for channel, _, tag, code, abi, digest in rows:
        assert any(all(value in line for value in ('PASS', channel, tag, code, abi, digest, CERT))
                   for line in lines)


@pytest.fixture
def matching_release(rows, tmp_path):
    for fdroid, github in zip(rows[:3], rows[3:]):
        github[2:] = fdroid[2:]
        (tmp_path / github[1]).write_bytes((tmp_path / fdroid[1]).read_bytes())
    return rows


def test_same_release_with_separate_matching_downloads(check, matching_release):
    assert check().count('PASS') == 6


def test_one_download_cannot_count_for_both_channels(check, matching_release):
    matching_release[4][1] = matching_release[1][1]
    assert 'FAIL row 5 github arm64-v8a' in check('already used by row 2 fdroid')


def test_same_tag_and_abi_cannot_have_two_digests(check, matching_release, tmp_path, tools):
    github = matching_release[4]
    apk = tmp_path / github[1]
    apk.write_bytes(b'different')
    github[-1] = 'sha256:' + hashlib.sha256(apk.read_bytes()).hexdigest()
    tools['different'] = tools['1412']
    assert 'FAIL row 5 github arm64-v8a' in check('conflicting digest for same asset as row 2 fdroid')


def test_newer_github_digest_does_not_verify_older_fdroid_apk(check, rows):
    rows[1][-1] = rows[4][-1]
    output = check('digest mismatch')
    failure, = [line for line in output.splitlines() if line.startswith('FAIL')]
    assert all(value in failure for value in ('row 2', 'fdroid', '1412', 'arm64-v8a'))
    assert output.count('PASS') == 5


@pytest.mark.parametrize('old,new,error', [
    ('fractal.forge', 'private', 'package'), ('1.2.2', '1.2.5', 'versionName'),
    ('1412', '1411', 'versionCode'), ('arm64-v8a', 'x86_64', 'ABI'),
    ('arm64-v8a', "arm64-v8a' 'x86_64", 'ABI'), ('native-code:', 'private:', 'ABI'),
])
def test_wrong_apk_identity(check, tools, old, new, error):
    tools['1412']['aapt'] = tools['1412']['aapt'].replace(old, new)
    assert 'row 2' in check(error)


@pytest.mark.parametrize('output', [
    '', 'private', SIGNER.replace(CERT, '0' * 64), SIGNER * 2,
    SIGNER + SIGNER.replace('#1', '#2').replace(CERT, 'a' * 64),
    SIGNER + 'Signer #2 certificate SHA-256 digest:\n',
])
def test_requires_exactly_one_pinned_signer(check, tools, output):
    tools['1443']['apksigner'] = output
    assert 'row 6' in check('signer')


@pytest.mark.parametrize('tool,failure', [
    ('apksigner', subprocess.CalledProcessError(1, 'private', output=SIGNER)),
    ('apksigner', FileNotFoundError('private')), ('aapt', subprocess.TimeoutExpired('private', 30)),
])
def test_tool_failures_are_sanitized(check, tools, tool, failure):
    tools['1412'][tool] = failure
    assert 'row 2' in check(tool)


@pytest.mark.parametrize('index,value', [
    (0, 'private'), (1, ''), (2, '1.2.2'), (2, 'v1.2.2-private'), (2, 'v1.2.02'), (3, '-1412'),
    (3, '1411'), (3, '1442'), (4, 'arm'), (5, 'sha256:' + 'g' * 64), (5, 'sha256:123'),
    pytest.param(2, 'v1.2.' + '9' * 4300, id='oversized-split-code'),
    *[(i, '') for i in (0, 2, 3, 4, 5)],
])
def test_malformed_or_missing_expectations(check, rows, index, value):
    rows[1][index] = value
    check('row 2')


def test_missing_column(check, rows):
    rows[1].pop()
    check('row 2')


def test_duplicate_split(check, rows):
    rows.append(rows[1])
    assert 'row 7' in check('duplicate')


def test_missing_split(check, rows):
    rows.pop(1)
    output = check('missing')
    assert 'fdroid' in output and 'arm64-v8a' in output
    assert 'PASS' not in output


def test_missing_channel(check, rows):
    del rows[3:]
    assert 'github' in check('missing')


def test_cannot_mix_valid_releases_in_one_channel(check, rows):
    rows[1][1:] = rows[4][1:]
    assert 'row 2' in check('mixed')


def test_catalog_metadata_alone_is_not_verification(check, tmp_path):
    for apk in tmp_path.glob('*.apk'):
        apk.unlink()
    assert 'PASS' not in check('APK')


@pytest.mark.parametrize('build', [
    'SIGNING_CERT_SHA256="$(private)"\n',
    f'SIGNING_CERT_SHA256="{CERT}"\n\tSIGNING_CERT_SHA256="{CERT}"\n',
])
def test_invalid_build_pin_is_not_executed(check, monkeypatch, tmp_path, build):
    monkeypatch.setattr(distribution, 'ROOT', tmp_path)
    (tmp_path / 'scripts').mkdir()
    (tmp_path / 'scripts/build-fdroid.sh').write_text(build)
    (tmp_path / 'install.sh').write_text(f'signer={CERT}\n')
    assert 'PASS' not in check('pin')


@pytest.mark.parametrize('pin', [
    'a' * 64, '$(private)', '', CERT + '\nsigner=' + CERT, CERT + '\n  signer=' + 'a' * 64,
])
def test_missing_dynamic_duplicate_or_disagreeing_pin(check, monkeypatch, tmp_path, pin):
    monkeypatch.setattr(distribution, 'ROOT', tmp_path)
    (tmp_path / 'scripts').mkdir()
    (tmp_path / 'scripts/build-fdroid.sh').write_text(f'SIGNING_CERT_SHA256="{CERT}"\n')
    (tmp_path / 'install.sh').write_text(f'signer={pin}\n')
    assert 'PASS' not in check('pin')
