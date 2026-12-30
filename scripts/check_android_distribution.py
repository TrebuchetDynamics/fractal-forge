"""Verify local signed GitHub and F-Droid APK trios against release asset digests."""
import argparse
import csv
import hashlib
import re
import subprocess
import sys
from pathlib import Path

from release_version import build_number


ROOT = Path(__file__).resolve().parents[1]
APP_ID = 'com.trebuchetdynamics.fractal.forge'
SPLITS = {'armeabi-v7a': 1, 'arm64-v8a': 2, 'x86_64': 3}
CHANNELS = ('fdroid', 'github')
HEADER = ['channel', 'apk', 'tag', 'versionCode', 'abi', 'digest']


class CheckError(Exception):
    """A diagnostic safe to print without paths or raw tool output."""


def signing_pin():
    build = (ROOT / 'scripts/build-fdroid.sh').read_text(encoding='utf-8')
    installer = (ROOT / 'install.sh').read_text(encoding='utf-8')
    pins = re.findall(r'^[ \t]*SIGNING_CERT_SHA256=(.*)$', build, re.M)
    signers = re.findall(r'^[ \t]*signer=(.*)$', installer, re.M)
    if len(pins) != 1 or not re.fullmatch(r'"[0-9a-f]{64}"', pins[0]):
        raise CheckError('invalid build-fdroid.sh signing pin')
    pin = pins[0][1:-1]
    if signers != [pin]:
        raise CheckError('install.sh signer does not match signing pin')
    return pin


def tool(*args):
    try:
        return subprocess.run(args, check=True, capture_output=True, text=True, timeout=30).stdout
    except (OSError, subprocess.SubprocessError, UnicodeError):
        raise CheckError(f'{args[0]} failed') from None


def verify_apk(apk, tag, code, abi, digest, pin):
    if not apk.is_file():
        raise CheckError('missing local APK')
    with apk.open('rb') as stream:
        actual = hashlib.file_digest(stream, 'sha256').hexdigest()
    if digest != f'sha256:{actual}':
        raise CheckError(f'digest mismatch (APK sha256:{actual})')

    certs = tool('apksigner', 'verify', '--print-certs', apk)
    signers = re.findall(r'^Signer #[0-9]+ certificate SHA-256 digest:.*$', certs, re.M)
    if signers != [f'Signer #1 certificate SHA-256 digest: {pin}']:
        raise CheckError('expected exactly one pinned APK signer')

    info = tool('aapt', 'dump', 'badging', apk)
    pattern = r"^package: name='([^']*)' versionCode='([^']*)' versionName='([^']*)'"
    packages = re.findall(pattern, info, re.M)
    if len(packages) != 1:
        raise CheckError('invalid package badging')
    package, apk_code, version = packages[0]
    if package != APP_ID:
        raise CheckError('APK package mismatch')
    if apk_code != code:
        raise CheckError('APK versionCode mismatch')
    if version != tag[1:]:
        raise CheckError('APK versionName mismatch')
    if re.findall(r'^native-code: (.*)$', info, re.M) != [f"'{abi}'"]:
        raise CheckError('APK ABI mismatch')


def read_manifest(path):
    releases = {}
    rows = {}
    with path.open(encoding='utf-8', newline='') as stream:
        reader = csv.reader(stream, strict=True)
        if next(reader, None) != HEADER:
            raise CheckError('expected header: ' + ','.join(HEADER))
        for number, row in enumerate(reader, 1):
            label = f'row {number}'
            if len(row) != len(HEADER):
                raise CheckError(f'{label}: expected six fields')
            channel, file, tag, code, abi, digest = row
            if channel not in CHANNELS or abi not in SPLITS:
                raise CheckError(f'{label}: invalid channel or ABI')
            label += f' {channel} {abi}'
            if (channel, abi) in rows:
                raise CheckError(f'{label}: duplicate split')
            if not file.strip() or '\0' in file:
                raise CheckError(f'{label}: invalid APK path')
            if not re.fullmatch(r'v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.[0-9]+', tag):
                raise CheckError(f'{label}: invalid tag')
            try:
                expected_code = str(build_number(tag[1:]) * 10 + SPLITS[abi])
            except ValueError:
                raise CheckError(f'{label}: invalid release version') from None
            if code != expected_code:
                raise CheckError(f'{label}: wrong split versionCode for tag')
            label += f' {tag} versionCode={code}'
            if releases.setdefault(channel, tag) != tag:
                raise CheckError(f'{label}: mixed releases with {releases[channel]}')
            if not re.fullmatch(r'sha256:[0-9a-f]{64}', digest):
                raise CheckError(f'{label}: invalid GitHub asset digest')
            rows[channel, abi] = (label, path.parent / file, tag, code, abi, digest)

    for channel in CHANNELS:
        for abi in SPLITS:
            if (channel, abi) not in rows:
                raise CheckError(f'missing {channel} {abi} split')
    return rows.values()


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest', required=True, type=Path, help='local CSV: ' + ','.join(HEADER))
    args = parser.parse_args(argv)
    try:
        pin = signing_pin()
        rows = read_manifest(args.manifest.absolute())
    except CheckError as error:
        print(f'FAIL {error}', file=sys.stderr)
        return 1
    except (OSError, UnicodeError, csv.Error):
        print('FAIL cannot read manifest or signing pins', file=sys.stderr)
        return 1

    status = 0
    verified = {}
    for label, apk, tag, code, abi, digest in rows:
        try:
            verify_apk(apk, tag, code, abi, digest, pin)
            if (tag, abi) in verified:
                other_label, other_apk, other_digest = verified[tag, abi]
                if apk.samefile(other_apk):
                    raise CheckError(f'APK already used by {other_label}')
                if digest != other_digest:
                    raise CheckError(f'conflicting digest for same asset as {other_label}')
            verified[tag, abi] = (label, apk, digest)
        except (CheckError, OSError) as error:
            reason = 'cannot read APK' if isinstance(error, OSError) else error
            print(f'FAIL {label}: {reason}', file=sys.stderr)
            status = 1
        else:
            print(f'PASS {label} {digest} certificate_sha256={pin}')
    return status


if __name__ == '__main__':
    sys.exit(main())
