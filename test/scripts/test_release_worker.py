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


class ReleaseDefaultsTest(unittest.TestCase):
    def test_shell_defaults_are_production(self):
        source = (ROOT / 'scripts/build-upload-playstore.sh').read_text()
        self.assertIn('${PLAY_TRACK:-production}', source)
        self.assertIn('${PLAY_RELEASE_STATUS:-completed}', source)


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
    'tag --list '*) ;;
    *) exit 99 ;;
esac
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
        provenance = dict(line.split('=', 1) for line in
                          Path(f'{archive}.provenance').read_text().splitlines())
        self.assertEqual(provenance['sha256'], hashlib.sha256(archive.read_bytes()).hexdigest())


if __name__ == '__main__':
    unittest.main()
