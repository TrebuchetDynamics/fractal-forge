import 'dart:convert';
import 'dart:io';

import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/services/rendering/fractal_report_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart';

void main() {
  test(
    'only a configured Linux bundle publishes its own saved report',
    () async {
      final root = Directory.systemTemp.createTempSync('forge publish ');
      addTearDown(() => root.deleteSync(recursive: true));
      final app = File('${root.path}/build/linux/bundle/flutter_fractals');
      for (final name in ['pubspec.yaml', 'scripts/linux-fractal-forge.sh']) {
        File('${root.path}/$name').createSync(recursive: true);
      }
      final helper = File('${root.path}/.git/forge-report-to-orbi.py')
        ..createSync(recursive: true);
      final service = FractalReportService(
        executable: app,
        environment: const {},
      );
      expect(service.githubPublisher, isNull);
      final marker = File('${root.path}/.git/forge-publish-reports')
        ..createSync();
      expect(
        FractalReportService(
          executable: app,
          issuesDirectory: root.path,
        ).githubPublisher,
        isNull,
      );
      expect(
        FractalReportService(
          executable: app,
          environment: {FractalReportService.issuesDirectoryEnv: root.path},
        ).githubPublisher,
        isNull,
      );
      final publish = service.githubPublisher!;
      final file = await service.save(
        moduleId: 'mandelbrot',
        moduleName: 'Mandelbrot',
        tags: ['No image'],
        params: const {},
        view: FractalViewState(
          pan: Vector2.zero(),
          zoom: 1,
          rotation: Vector3.zero(),
        ),
        shareUrl: 'https://example.org',
      );
      expect(file.parent.path, '${root.path}/issues');
      const url =
          'https://github.com/TrebuchetDynamics/fractal-forge/issues/42';
      helper.writeAsStringSync('''
import sys, pathlib
assert sys.argv[1:] == ["--submit", r"${file.path}"]
assert pathlib.Path(sys.argv[2]).is_file()
print("$url")
''');
      expect(await publish(file), url);
      await expectLater(publish(helper), throwsA(isA<Exception>()));
      helper.writeAsStringSync('print("not a GitHub issue")');
      await expectLater(publish(file), throwsA(isA<Exception>()));
      helper.writeAsStringSync('raise SystemExit(1)');
      await expectLater(publish(file), throwsA(isA<Exception>()));
      expect(file.existsSync(), isTrue);
      marker.deleteSync();
      await expectLater(publish(file), throwsA(isA<Exception>()));
    },
    skip: !Platform.isLinux,
  );

  test('Linux resolves this checkout from the bundle or launch directory', () {
    final temp = Directory.systemTemp.createTempSync('forge_checkout_');
    addTearDown(() => temp.deleteSync(recursive: true));
    final root = Directory('${temp.path}/Forge checkout')..createSync();
    final binary = File(
      '${root.path}/build/linux/x64/release/bundle/flutter_fractals',
    );
    final installed = File('${temp.path}/installed/flutter_fractals');
    final resolve = FractalReportService.linuxIssuesDirectory;
    File('${root.path}/.git').writeAsStringSync('gitdir: ../linked-worktree');
    File(
      '${root.path}/pubspec.yaml',
    ).writeAsStringSync('name: flutter_fractals');
    expect(resolve(binary, root), isNull);
    File(
      '${root.path}/scripts/linux-fractal-forge.sh',
    ).createSync(recursive: true);
    expect(resolve(binary, temp)?.path, '${root.path}/issues');
    expect(resolve(installed, root)?.path, '${root.path}/issues');
    expect(resolve(installed, temp), isNull);
  });

  test('exposes required study tags and portable default directory name', () {
    expect(FractalReportService.defaultIssuesSubdirectory, 'fractal-reports');
    expect(FractalReportService.defaultTags.toSet(),
        hasLength(FractalReportService.defaultTags.length));
    expect(
      FractalReportService.defaultTags,
      containsAll(const [
        'Low performance',
        'Weak deep zoom',
        'NEEDS DEEP ZOOM IMPLEMENTATION',
        'Low detail',
        'No image',
        'Bad initial view',
        'Bad default params',
        'Needs more Control Params',
        'Randomize breaks',
        'Remove candidate',
        'Bad thumbnail',
        'Wrong fractal',
        'Missing shader',
        'App freezes',
        'App crashes',
        'Image flickers',
        'Visual artifacts',
        'Incorrect colors',
        'Rotation reversed',
        'Pan reversed',
        'Zoom drifts off target',
        'Controls unresponsive',
        'Controls overlap',
        'Export differs from preview',
        'Shared link opens wrong view',
        'Other',
      ]),
    );
  });

  test('uses issue directory from environment when provided', () async {
    final dir = Directory.systemTemp.createTempSync('fractal_issues_env_');
    addTearDown(() => dir.deleteSync(recursive: true));

    final file = await FractalReportService(
      environment: {FractalReportService.issuesDirectoryEnv: dir.path},
    ).save(
      moduleId: 'mandelbrot',
      moduleName: 'Mandelbrot',
      tags: const ['No image'],
      params: const {},
      view: FractalViewState(
        pan: Vector2.zero(),
        zoom: 1,
        rotation: Vector3.zero(),
      ),
      shareUrl: 'https://example.com',
    );

    expect(file.path, startsWith(dir.path));
  });

  test('simultaneous saves keep distinct files and their original settings',
      () async {
    final dir = Directory.systemTemp.createTempSync('parallel_reports_');
    addTearDown(() => dir.deleteSync(recursive: true));
    final service = FractalReportService(issuesDirectory: dir.path);
    final params = {'iterations': 100};
    Future<File> save() => service.save(
          moduleId: 'mandelbrot',
          moduleName: 'Mandelbrot',
          tags: const ['Image flickers'],
          params: params,
          view: FractalViewState(
            pan: Vector2.zero(),
            zoom: 1,
            rotation: Vector3.zero(),
          ),
          shareUrl: 'https://example.com',
          now: DateTime.utc(2026),
        );

    final first = save();
    params['iterations'] = 200;
    final second = save();
    params['iterations'] = 300;
    final files = await Future.wait([first, second]);
    expect(files.first.path, isNot(files.last.path));
    expect(
      files.map((file) => jsonDecode(file.readAsStringSync())['params']),
      [{'iterations': 100}, {'iterations': 200}],
    );
  });

  test('builds copyable fractal report JSON', () {
    final json = FractalReportService().buildJson(
      moduleId: 'mandelbrot',
      moduleName: 'Mandelbrot',
      tags: const ['No image'],
      params: const {'iterations': 200},
      view: FractalViewState(
        pan: Vector2(-0.75, 0.1),
        zoom: 42,
        rotation: Vector3.zero(),
      ),
      shareUrl: 'https://example.com',
      now: DateTime.utc(2026, 6, 26, 12, 0),
    );

    final decoded = jsonDecode(json) as Map<String, Object?>;
    expect(decoded['moduleId'], 'mandelbrot');
    expect((decoded['view']! as Map)['zoom'], 42);
  });

  test('saves tagged fractal report JSON', () async {
    final dir = Directory.systemTemp.createTempSync('fractal_issues_');
    addTearDown(() => dir.deleteSync(recursive: true));

    final file = await FractalReportService(issuesDirectory: dir.path).save(
      moduleId: 'mandelbrot',
      moduleName: 'Mandelbrot',
      tags: const [
        'No image',
        'Low performance',
        'NEEDS DEEP ZOOM IMPLEMENTATION',
      ],
      params: const {'iterations': 200, 'colorScheme': 3},
      view: FractalViewState(
        pan: Vector2(-0.75, 0.1),
        zoom: 42,
        rotation: Vector3.zero(),
      ),
      shareUrl: 'https://fractal.trebuchetdynamics.com/view?type=mandelbrot',
      notes: 'black frame',
      visualState: const {'glowEnabled': true},
      now: DateTime.utc(2026, 6, 26, 12, 0),
    );

    expect(file.path, contains('2026-06-26T12-00-00-000Z_mandelbrot.json'));
    final json = jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
    expect(json['moduleId'], 'mandelbrot');
    expect(json['tags'], contains('No image'));
    expect(json['tags'], contains('NEEDS DEEP ZOOM IMPLEMENTATION'));
    expect(json['shareUrl'], contains('fractal.trebuchetdynamics.com'));
    expect((json['view']! as Map)['zoom'], 42);
  });
}
