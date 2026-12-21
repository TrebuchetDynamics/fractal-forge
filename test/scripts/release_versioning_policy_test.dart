import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('release version names follow the series mapping and build checks', () {
    final buildScript = File(
      'scripts/build-play-console.sh',
    ).readAsStringSync();
    final releaseScript = File('scripts/release.sh').readAsStringSync();
    final preReleaseGate = File(
      'scripts/pre-release-gate.sh',
    ).readAsStringSync();
    final androidBuild = File(
      'android/app/build.gradle.kts',
    ).readAsStringSync();

    expect(buildScript, contains('version_name_from_build_number'));
    expect(buildScript, contains('release_version.py'));
    expect(releaseScript, contains('release_version.py'));
    expect(buildScript, contains('1.1.0+38 and build number 58 => 1.1.58'));
    expect(buildScript, contains('--print-version'));
    expect(buildScript, contains(r'versionName=$USED_VERSION_NAME'));
    expect(
      buildScript.indexOf('resolve_versions'),
      lessThan(buildScript.indexOf('command -v flutter')),
    );
    expect(buildScript, contains('major.minor + build'));
    expect(releaseScript, contains('--prepare=<version>'));
    final playUploadScript = File(
      'scripts/build-upload-playstore.sh',
    ).readAsStringSync();
    expect(playUploadScript, contains('data.get("image", data).get("id", "")'));
    expect(playUploadScript, contains('images.get("images"'));
    expect(
      playUploadScript,
      contains('listing["title"] = os.environ["LISTING_TITLE"]'),
    );
    expect(
      playUploadScript,
      contains('Committed Play listing title does not match'),
    );
    expect(playUploadScript, contains('PLAY_LISTINGS_JSON'));
    expect(releaseScript, contains('resolve_upcoming_android_version'));
    expect(releaseScript, contains('git tag --list'));
    expect(
      releaseScript,
      contains(
        'LAST_BUILD_NUMBER.txt (which records the last local script run',
      ),
    );
    expect(
      releaseScript,
      contains(r'[[ "$PREPARE_VERSION" == "$RESOLVED_ANDROID_VERSION" ]]'),
    );
    expect(
      releaseScript,
      contains(r'--build-name="$RESOLVED_ANDROID_VERSION"'),
    );
    expect(
      releaseScript,
      contains(r'--build-number="$RESOLVED_ANDROID_BUILD_NUMBER"'),
    );
    expect(androidBuild, contains('release-abi'));
    expect(androidBuild, contains('abiFilters.add(releaseAbi)'));
    expect(androidBuild, contains(r'.map { "**/$it/**" }'));
    expect(androidBuild, contains('isFdroidBuild'));
    expect(androidBuild, contains('FDROID_BUILD'));
    expect(
      androidBuild,
      isNot(contains('com.google.android.play:feature-delivery')),
    );
    expect(releaseScript, contains(r'"$SCRIPT_DIR/build-fdroid.sh"'));
    expect(releaseScript, contains('--reproducible'));
    expect(releaseScript, contains(r'version="${PREPARE_VERSION%%+*}"'));
    expect(releaseScript, isNot(contains(r'echo "${name}+${build}"')));
    expect(preReleaseGate, isNot(contains(r'match($0,')));
    expect(preReleaseGate, contains(r'sub(/^.*Janky frames:.*\(/'));
    expect(preReleaseGate, contains('clear stale monkey input'));
    expect(
      preReleaseGate,
      contains(r'$NF == "com.android.commands.monkey" { print $2 }'),
    );
    expect(preReleaseGate, contains(r'shell kill -INT "$pid"'));
    expect(preReleaseGate, contains(r'shell kill -KILL "$pid"'));
    expect(preReleaseGate, isNot(contains('pkill')));
    expect(preReleaseGate, contains('close stale system dialogs'));
    expect(preReleaseGate, contains('close system dialogs after restoration'));
    expect(
      preReleaseGate,
      contains('android.intent.action.CLOSE_SYSTEM_DIALOGS'),
    );
    expect(preReleaseGate, contains('trap cleanup_device EXIT'));
  });
}
