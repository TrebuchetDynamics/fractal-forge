import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:path_provider/path_provider.dart';

class FractalReportService {
  static const defaultIssuesSubdirectory = 'fractal-reports';
  static const issuesDirectoryEnv = 'FRACTAL_FORGE_ISSUES_DIR';

  static const defaultTags = [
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
    'Other',
  ];

  const FractalReportService({
    this.issuesDirectory,
    this.environment,
    this.executable,
  });

  final String? issuesDirectory;
  final Map<String, String>? environment;
  final File? executable;

  String? get _directoryOverride =>
      issuesDirectory ??
      (environment ??
              (kIsWeb ? const {} : Platform.environment))[issuesDirectoryEnv]
          ?.trim();

  /// Only execute the installed helper belonging to this Linux bundle.
  /// A launch directory or a custom report directory cannot opt in.
  Future<String> Function(File)? get githubPublisher {
    if (kIsWeb || !Platform.isLinux || (_directoryOverride ?? '').isNotEmpty) {
      return null;
    }
    final inbox = linuxIssuesDirectory(
      executable ?? File(Platform.resolvedExecutable),
      null,
    );
    if (inbox == null) return null;
    final root = inbox.parent.path;
    final helper = '$root/.git/forge-report-to-orbi.py';
    bool regular(String path) =>
        FileSystemEntity.typeSync(path, followLinks: false) ==
        FileSystemEntityType.file;
    bool enabled() =>
        !Link('$root/.git').existsSync() &&
        !Link(inbox.path).existsSync() &&
        regular('$root/.git/forge-publish-reports') &&
        regular(helper);
    if (!enabled()) return null;

    return (file) async {
      if (!enabled() || file.parent.path != inbox.path || !regular(file.path)) {
        throw const FileSystemException('Report publication unavailable');
      }
      final result = await Process.run('/usr/bin/python3', [
        '-I',
        helper,
        '--submit',
        file.path,
      ], workingDirectory: root);
      final url = (result.stdout as String).trim();
      if (result.exitCode != 0 ||
          !RegExp(
            r'^https://github\.com/TrebuchetDynamics/fractal-forge/issues/[0-9]+$',
          ).hasMatch(url)) {
        throw const FormatException('Unconfirmed GitHub issue');
      }
      return url;
    };
  }

  Future<File> save({
    required String moduleId,
    required String moduleName,
    required List<String> tags,
    required Map<String, Object> params,
    required FractalViewState view,
    required String shareUrl,
    String notes = '',
    Map<String, Object?> visualState = const {},
    DateTime? now,
  }) async {
    final createdAt = (now ?? DateTime.now()).toUtc();
    final dir = await _resolveIssuesDirectory();
    await dir.create(recursive: true);

    final file =
        File('${dir.path}/${_stamp(createdAt)}_${_safe(moduleId)}.json');
    await file.writeAsString(buildJson(
      moduleId: moduleId,
      moduleName: moduleName,
      tags: tags,
      params: params,
      view: view,
      shareUrl: shareUrl,
      notes: notes,
      visualState: visualState,
      now: createdAt,
    ));
    return file;
  }

  String buildJson({
    required String moduleId,
    required String moduleName,
    required List<String> tags,
    required Map<String, Object> params,
    required FractalViewState view,
    required String shareUrl,
    String notes = '',
    Map<String, Object?> visualState = const {},
    DateTime? now,
  }) {
    final createdAt = (now ?? DateTime.now()).toUtc();
    final center = view.centerAsDouble;
    final payload = {
      'createdAt': createdAt.toIso8601String(),
      'moduleId': moduleId,
      'moduleName': moduleName,
      'tags': tags,
      'notes': notes.trim(),
      'shareUrl': shareUrl,
      'params': params,
      'view': {
        'zoom': view.zoom,
        'x': center.x,
        'y': center.y,
        'rotX': view.rotation.x,
        'rotY': view.rotation.y,
        'rotZ': view.rotation.z,
      },
      'visualState': visualState,
    };
    return '${const JsonEncoder.withIndent('  ').convert(payload)}\n';
  }

  Future<Directory> _resolveIssuesDirectory() async {
    final envDirectory = _directoryOverride;
    if (envDirectory != null && envDirectory.isNotEmpty) {
      return Directory(envDirectory);
    }

    if (!kIsWeb && Platform.isLinux) {
      final local = linuxIssuesDirectory(
        executable ?? File(Platform.resolvedExecutable),
        Directory.current,
      );
      if (local != null) return local;
    }

    try {
      final supportDir = await getApplicationSupportDirectory();
      return Directory('${supportDir.path}/$defaultIssuesSubdirectory');
    } catch (_) {
      return Directory(
          '${Directory.systemTemp.path}/$defaultIssuesSubdirectory');
    }
  }

  /// A Linux bundle can be started directly, outside its checkout.
  @visibleForTesting
  static Directory? linuxIssuesDirectory(File executable, Directory? cwd) {
    bool isForge(Directory root) =>
        File('${root.path}/scripts/linux-fractal-forge.sh').existsSync() &&
        File('${root.path}/pubspec.yaml').existsSync() &&
        FileSystemEntity.typeSync('${root.path}/.git') !=
            FileSystemEntityType.notFound;

    for (
      var dir = executable.parent;
      dir.path != dir.parent.path;
      dir = dir.parent
    ) {
      if (isForge(dir)) return Directory('${dir.path}/issues');
    }
    return cwd != null && isForge(cwd) ? Directory('${cwd.path}/issues') : null;
  }

  static String _stamp(DateTime value) => value
      .toUtc()
      .toIso8601String()
      .replaceAll(RegExp(r'[:.]'), '-')
      .replaceAll('Z', 'Z');

  static String _safe(String value) =>
      value.replaceAll(RegExp(r'[^a-zA-Z0-9_-]+'), '_');
}
