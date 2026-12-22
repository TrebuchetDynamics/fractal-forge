"""Release worker regressions: no publication or network calls in tests."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tarfile
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]


class ReleaseWorkerTest(unittest.TestCase):
    """Run the lane worker in a scratch checkout without Play or Android."""

    stages = ('android-build', 'fdroid', 'linux', 'web-build')

    def setUp(self):
        self.root = Path(self.enterContext(tempfile.TemporaryDirectory()))
        for name in ('scripts/release.sh', 'scripts/ci/bundletool.sh', 'scripts/release_version.py'):
            self.copy(name)
        self.write('pubspec.yaml', 'version: 1.2.0+139\n')
        self.stub('bin/git', '''case "$*" in
    'rev-parse HEAD') echo "$RELEASE_COMMIT" ;;
    "show -s --format=%ct $RELEASE_COMMIT") echo 1700000000 ;;
    'tag --list '*|'-C '*' checkout '*) ;;
    'clone '*)
        [[ "${!#}" == "$RELEASE_TEST_REPRO_PARENT/fractal-forge-reproducible" ]]
        mkdir -p "${!#}" ;;
    *) exit 99 ;;
esac
''')
        self.stub('bin/rm', '''[[ "$*" != *'/tmp/fractal-forge-reproducible'* ]]
exec /bin/rm "$@"
''')
        for command in ('bin/flutter', 'bin/curl', 'bin/adb', 'scripts/build-play-console.sh',
                        'scripts/build-web-preview.sh', 'scripts/build-fdroid.sh'):
            self.stub(command, 'exit 99\n')
        self.env = dict(PATH=f'{self.root / "bin"}:{os.defpath}', HOME=str(self.root),
                        TMPDIR=str(self.root), RELEASE_TEST_REPRO_PARENT=str(self.root),
                        RELEASE_LOCAL_STAGE='1', RELEASE_COMMIT='a' * 40)

    def write(self, name, content):
        path = self.root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content)
        return path

    def copy(self, name):
        (self.root / name).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(ROOT / name, self.root / name)

    def stub(self, name, body):
        self.write(name, '#!/usr/bin/env bash\nset -euo pipefail\necho "$0" >> calls\n' + body).chmod(0o755)

    def run_worker(self, *args):
        return subprocess.run(args, cwd=self.root, env=self.env, text=True,
                              capture_output=True, timeout=10)

    def test_invalid_arguments_fail_before_any_stage(self):
        identity = ('--prepare=1.2.3', '--build-number=142')
        cases = [(), identity, ('linux', 'web-build', *identity),
                 ('web-build', '--publish=1.2.3', identity[1]), ('web-build', '--help', '--unknown')]
        for stage in ('all', 'android', 'play', 'windows', 'apple', 'evidence', 'github', 'website'):
            cases.append((stage, *identity))
        for flag in ('--publish=1.2.3', '--resume-from=github', '--dry-run', '--yes', '--unknown'):
            cases.append(('web-build', *identity, flag))
        for stage in self.stages:
            cases.extend([(stage, identity[0]), (stage, identity[1]),
                          (stage, '--prepare=', identity[1]), (stage, identity[0], '--build-number=x')])
        for args in cases:
            with self.subTest(args=args):
                result = self.run_worker('bash', 'scripts/release.sh', *args)
                self.assertNotEqual(result.returncode, 0, result.stdout)
                self.assertIn('Usage:', result.stderr)
                for stage in self.stages:
                    self.assertIn(stage, result.stderr)
                self.assertFalse((self.root / 'calls').exists())
                self.assertFalse((self.root / 'release-artifacts').exists())

    def test_help_lists_build_stages_without_running_tools(self):
        result = self.run_worker('bash', 'scripts/release.sh', '--help')
        self.assertEqual(result.returncode, 0, result.stderr)
        for argument in (*self.stages, '--prepare', '--build-number'):
            self.assertIn(argument, result.stdout)
        self.assertFalse((self.root / 'calls').exists())

    def test_print_version_maps_pubspec_series_without_flutter_or_signing(self):
        self.copy('scripts/build-play-console.sh')
        (self.root / 'bin/flutter').unlink()
        for pubspec, code, expected in [('1.1.0+38', '58', '1.1.58'), ('1.2.0+139', '140', '1.2.1')]:
            with self.subTest(series=pubspec):
                self.write('pubspec.yaml', f'version: {pubspec}\n')
                result = self.run_worker('bash', 'scripts/build-play-console.sh', '--print-version',
                                         '--build-number', code)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertIn(f'versionName={expected}', result.stdout.splitlines())
                self.assertIn(f'buildNumber={code}', result.stdout.splitlines())
        self.assertFalse((self.root / 'play-console-upload').exists())

    def test_android_rejects_stale_build_and_wrong_confirmation_before_building(self):
        self.stub('bin/git', '''case "$*" in
    'tag --list --points-at '*) ;;
    'tag --list v1.2.* '*) echo v1.2.1 ;;
    *) exit 99 ;;
esac
''')
        self.write('play-console-upload/LAST_BUILD_NUMBER.txt', '999\n')
        self.write('play-console-upload/LATEST_BUILD_INFO.txt', 'versionName=9.9.9\nbuildNumber=999\n')
        for version, code, reason in [('1.2.3', '141', '1.2.2'),
                                      ('1.2.1', '140', 'newer than v1.2.1'),
                                      ('1.2.0', '139', 'newer than v1.2.1')]:
            with self.subTest(build=code):
                result = self.run_worker('bash', 'scripts/release.sh', 'android-build',
                                         f'--prepare={version}', f'--build-number={code}')
                self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
                self.assertIn(reason, result.stderr)
                self.assertFalse((self.root / 'release-artifacts').exists())

    def test_retry_rebuilds_identical_archives_despite_changed_file_times(self):
        self.stub('bin/flutter', '''mkdir -p build/linux/x64/release/bundle
echo app > build/linux/x64/release/bundle/app
touch -d "@$BUILD_TIME" build/linux/x64/release/bundle/app
''')
        self.stub('scripts/build-web-preview.sh', '''mkdir -p "$WEB_OUTPUT_DIR"
echo index > "$WEB_OUTPUT_DIR/index.html"
touch -d "@$BUILD_TIME" "$WEB_OUTPUT_DIR/index.html"
''')
        for stage in ('linux', 'web-build'):
            with self.subTest(stage=stage):
                outputs = []
                for timestamp in ('1700000001', '1700000100'):
                    self.env['BUILD_TIME'] = timestamp
                    result = self.run_worker('bash', 'scripts/release.sh', stage,
                                             '--prepare=1.2.3', '--build-number=142')
                    self.assertEqual(result.returncode, 0, result.stderr)
                    archive, = (self.root / 'release-artifacts').glob(f'fractal-forge-{stage.split("-")[0]}-*.tar.gz')
                    outputs.append(hashlib.sha256(archive.read_bytes()).hexdigest())
                self.assertEqual(*outputs)

    def test_linux_bundle_is_built_in_the_neutral_clone(self):
        repro = self.root / 'fractal-forge-reproducible'
        self.env['PUB_CACHE'] = str(self.root / 'package-cache')
        self.write('build/linux/x64/release/bundle/app', 'stale')
        self.stub('bin/flutter', '''[[ "$1 $2" == 'build linux' ]]
[[ "$PUB_CACHE" == "$RELEASE_TEST_REPRO_PARENT/package-cache" ]]
mkdir -p build/linux/x64/release/bundle
pwd > build/linux/x64/release/bundle/app
''')
        result = self.run_worker('bash', 'scripts/release.sh', 'linux',
                                 '--prepare=1.2.3+142', '--build-number=142')
        self.assertEqual(result.returncode, 0, result.stderr)
        archive = self.root / 'release-artifacts/fractal-forge-linux-x64-v1.2.3.tar.gz'
        with tarfile.open(archive) as bundle:
            self.assertEqual(bundle.extractfile('bundle/app').read().decode().strip(), str(repro))
        self.assertFalse(repro.exists())

    def test_linux_build_failure_removes_clone(self):
        # Cleanup must still resolve the same path after changing directories.
        self.env['RELEASE_TEST_REPRO_PARENT'] = '.'
        self.stub('bin/flutter', 'echo "fixture Linux build failed" >&2; exit 42')
        result = self.run_worker('bash', 'scripts/release.sh', 'linux',
                                 '--prepare=1.2.3+142', '--build-number=142')
        self.assertEqual(result.returncode, 42, result.stderr)
        self.assertIn('fixture Linux build failed', result.stderr)
        self.assertFalse((self.root / 'fractal-forge-reproducible').exists())

    def test_linux_archive_and_flutter_build_share_the_confirmed_identity(self):
        self.stub('bin/flutter', '''printf '%s\\n' "$@"
mkdir -p build/linux/x64/release/bundle
''')
        self.stub('bin/gh', 'exit 99\n')
        result = self.run_worker('bash', 'scripts/release.sh', 'linux',
                                 '--prepare=1.2.3+142', '--build-number=142')
        self.assertEqual(result.returncode, 0, result.stderr)
        for arg in ('--build-name=1.2.3', '--build-number=142',
                    f'--dart-define=RELEASE_COMMIT={self.env["RELEASE_COMMIT"]}'):
            self.assertIn(arg, result.stdout.splitlines())
        self.assertNotIn(str(self.root / 'bin/gh'), (self.root / 'calls').read_text().splitlines())
        archive = self.root / 'release-artifacts/fractal-forge-linux-x64-v1.2.3.tar.gz'
        self.assert_provenance(archive)

    def assert_provenance(self, artifact):
        fields = dict(line.split('=', 1) for line in Path(f'{artifact}.provenance').read_text().splitlines())
        self.assertEqual(fields['version'], '1.2.3')
        self.assertEqual(fields['build_number'], '142')
        self.assertEqual(fields['commit'], self.env['RELEASE_COMMIT'])
        self.assertEqual(fields['sha256'], hashlib.sha256(artifact.read_bytes()).hexdigest())

    def android_tools(self):
        self.stub('scripts/build-upload-playstore.sh', 'touch upload-attempted; exit 99\n')
        self.env['ANDROID_HOME'] = str(self.root / 'sdk')
        result = self.run_worker('bash', '-euc', 'source "$1"; setup_repro_tools; setup_android_build',
                                 '_', Path(__file__).with_name('android_build_fixture.bash'))
        self.assertEqual(result.returncode, 0, result.stderr)

    def build_android(self):
        return self.run_worker('bash', 'scripts/release.sh', 'android-build',
                               '--prepare=1.2.3', '--build-number=142')

    def test_android_verifies_staged_bundle_then_splits_and_evidence_without_upload(self):
        self.android_tools()
        result = self.build_android()
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertFalse((self.root / 'upload-attempted').exists())
        self.assertEqual((self.root / 'play.root').read_text().strip(),
                         str(self.root / 'fractal-forge-reproducible'))
        artifacts = self.root / 'release-artifacts'
        bundle, signature, splits = (self.root / 'build.calls').read_text().splitlines()
        identity = {'--build-name=1.2.3', '--build-number=142'}
        self.assertTrue({'bundle', *identity} <= set(bundle.split()))
        self.assertEqual(signature, f'jarsigner -verify {artifacts}/fractal-forge-android-v1.2.3.aab')
        self.assertTrue({'flutter', 'build', 'apk', '--release', '--split-per-abi', *identity} <= set(splits.split()))
        self.assertNotIn('release-abi', splits)
        args = (self.root / 'evidence.args').read_text().splitlines()
        self.assertEqual(args[args.index('--build-number') + 1], '142')
        self.assertEqual(args[-2:], ['--verify', str(artifacts / '.android-preflight-evidence/release-manifest.json')])
        staged = [Path(value) for flag, value in zip(args, args[1:]) if flag == '--artifact']
        self.assertCountEqual(staged, [artifacts / f'fractal-forge-android{suffix}' for suffix in (
            '-v1.2.3.aab', '-armeabi-v7a-v1.2.3.apk', '-arm64-v8a-v1.2.3.apk', '-x86_64-v1.2.3.apk')])
        for artifact in staged:
            self.assert_provenance(artifact)

    def test_android_default_clone_path_matches_the_reproducible_build(self):
        self.android_tools()
        # Keep the default clone destination observable without taking the
        # host's release lock. Bash opens the file before calling flock.
        worker = self.root / 'scripts/release.sh'
        script = worker.read_text()
        self.assertIn('"$repro_root.lock"', script)
        worker.write_text(script.replace('"$repro_root.lock"', '"$TMPDIR/fixture.lock"'))
        self.stub('bin/rm', 'exit 0\n')
        self.stub('bin/git', '''case "$1" in
    tag) ;;
    rev-parse) echo "$RELEASE_COMMIT" ;;
    clone) echo "${!#}"; exit 42 ;;
    *) exit 99 ;;
esac
''')
        del self.env['RELEASE_TEST_REPRO_PARENT']
        result = self.build_android()
        self.assertEqual(result.returncode, 42, result.stderr)
        self.assertIn('/tmp/fractal-forge-reproducible', result.stdout.splitlines())

    def test_bad_bundle_split_or_evidence_fails_android_build(self):
        self.android_tools()
        for fault, reason in [('INVALID_BUNDLE', 'AAB structure'), ('BAD_SIGNATURE', 'AAB signature'),
                              ('AAB_CERT', 'AAB signing certificate'), ('AAB_VERSION', 'AAB versionName'),
                              ('AAB_CODE', 'AAB versionCode'), ('AAB_PACKAGE', 'AAB package'),
                              ('APK_CERT', 'APK signing certificate'), ('APK_PACKAGE', 'APK package'),
                              ('APK_VERSION', 'APK versionName'), ('APK_CODE', 'APK versionCode'),
                              ('EXTRA_ABI', 'unexpected ABI'), ('VERIFY_STATUS', None)]:
            with self.subTest(fault=fault):
                self.env[fault] = '42'
                result = self.build_android()
                del self.env[fault]
                if reason:
                    self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
                    self.assertIn(reason, result.stderr)
                    self.assertFalse((self.root / 'evidence.args').exists())
                else:
                    self.assertEqual(result.returncode, 42, result.stdout + result.stderr)

    def test_native_and_fdroid_check_identity_without_local_switch(self):
        del self.env['RELEASE_LOCAL_STAGE']
        self.env.update(RELEASE_VERSION='1.2.3', RELEASE_BUILD_NUMBER='3')
        for name, args, error in (
            ('scripts/ci/native-build.sh', ['windows'], 'Local release identity mismatch'),
            ('scripts/ci/fdroid-scan.sh', [], 'Local F-Droid scan identity mismatch'),
        ):
            with self.subTest(script=name):
                self.copy(name)
                result = self.run_worker('bash', name, *args)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn(error, result.stderr)

    def test_fdroid_stage_requests_reproducible_source_build(self):
        self.stub('scripts/build-fdroid.sh', 'printf "%s\\n" "$@"\n')
        result = self.run_worker('bash', 'scripts/release.sh', 'fdroid',
                                 '--prepare=1.2.3', '--build-number=142')
        self.assertEqual(result.returncode, 0, result.stderr)
        for flag in ('--version=1.2.3', '--build-number=142', '--reproducible',
                     f'--commit={self.env["RELEASE_COMMIT"]}'):
            self.assertIn(flag, result.stdout.splitlines())

    def test_web_job_produces_the_release_archive_layout(self):
        self.stub('scripts/build-web-preview.sh', '''out="${WEB_OUTPUT_DIR:-build/web}"
mkdir -p "$out"
echo index > "$out/index.html"
echo main > "$out/main.dart.js"
''')
        result = self.run_worker('bash', 'scripts/release.sh', 'web-build',
                                 '--prepare=1.2.3', '--build-number=142')
        self.assertEqual(result.returncode, 0, result.stderr)
        archive = self.root / 'release-artifacts/fractal-forge-web-v1.2.3.tar.gz'
        with tarfile.open(archive) as bundle:
            names = {name.removeprefix('./') for name in bundle.getnames()}
            self.assertIn('web/index.html', names)
            self.assertIn('web/main.dart.js', names)
            self.assertIn('web/release-identity.json', names)
            self.assertNotIn('index.html', names)
            identity = json.load(bundle.extractfile('web/release-identity.json'))
            index_sha256 = hashlib.sha256(bundle.extractfile('web/index.html').read()).hexdigest()
        self.assertEqual(identity['version'], '1.2.3')
        self.assertEqual(identity['build_number'], '142')
        self.assertEqual(identity['commit'], self.env['RELEASE_COMMIT'])
        self.assertEqual(identity['files']['index.html'], index_sha256)
        self.assert_provenance(archive)


if __name__ == '__main__':
    unittest.main()
