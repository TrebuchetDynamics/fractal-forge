import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test/helpers/render_test_shader.dart';

void main() {
  test(
    'each directory revision has one comparison with a live Explore target',
    () {
      final directory = File('opensource/REPOSITORIES.md').readAsLinesSync();
      final matrix = File('opensource/MATRIX.md').readAsLinesSync();
      final entries = CatalogRepository.fromRegistry(
        ModuleRegistry(),
      ).exploreEntries;
      final renderers = {
        for (final e in entries) e.module.id:
          e.module.id == 'coupled_logistic_map_lattice' && e.module.shaderAsset.isEmpty
              ? 'lib/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart'
              : e.module.shaderAsset,
      };
      final remaining = <String, String>{};
      final revision = RegExp(
        r'https://github\.com/([^/]+/[^/]+)/tree/([0-9a-f]{40})',
      );
      for (final line in directory.where((s) => s.startsWith('| ['))) {
        final match = revision.firstMatch(line)!;
        expect(remaining.containsKey(match[1]), isFalse, reason: line);
        remaining[match[1]!] = match[2]!;
      }
      expect(remaining, isNotEmpty);
      final counts = <String, int>{};
      String? category;
      for (final line in matrix) {
        if (line.startsWith('## ')) category = line.substring(3);
        if (!line.startsWith('| [')) continue;
        final cells = line.split(' | ');
        expect(cells, hasLength(5), reason: line);
        final project = cells.first.split('](').first.substring(3);
        final sha = remaining.remove(project);
        expect(sha, isNotNull, reason: 'Duplicate or unknown project $project');
        expect(
          cells.first,
          startsWith('| [$project](https://github.com/$project/blob/$sha/'),
        );
        expect(
          directory.singleWhere((s) => s.startsWith('| [$project](')),
          contains(' `$category/'),
        );
        final use = cells[1];
        expect(['Add', 'Compare', 'Extend', 'Tool', 'Exclude'], contains(use));
        counts.update(use, (v) => v + 1, ifAbsent: () => 1);
        if (use == 'Exclude') {
          expect(cells[3], '—');
          continue;
        }
        final id = cells[3].split('`')[1];
        expect(renderers, contains(id), reason: project);
        expect(cells[3], '[`$id`](../${renderers[id]})', reason: project);
        expect(File(renderers[id]!).existsSync(), isTrue, reason: id);
      }
      expect(remaining, isEmpty);
      for (final c in counts.entries) {
        expect(
          matrix.any((s) => s.startsWith('| ${c.key} | ${c.value} | ')),
          isTrue,
        );
      }
    },
  );

  test('two synchronous generations on a four-site periodic ring', () {
    var row = [0.0, 0.25, 0.5, 0.75];
    for (final expected in [
      [0.375, 0.625, 0.875, 0.625],
      [0.9375, 0.8125, 0.6875, 0.8125],
    ]) {
      row = [
        for (var i = 0; i < row.length; i++)
          coupledLogisticStep(
            left: row[(i - 1) % row.length],
            center: row[i],
            right: row[(i + 1) % row.length],
            r: 4,
            coupling: 0.5,
          ),
      ];
      expect(row, expected);
    }
  });

  // Log the observed differences. Do not require an ineffective control to stay ineffective.
  test('measure Buddhabrot control response against the default frame', () async {
    const asset =
        'shaders/escape_time_family/families/buddhabrot/buddhabrot_full_gpu.frag';
    final program = await ui.FragmentProgram.fromAsset(asset);
    Future<List<int>> render(double samples, double minIter) async =>
        renderTestShaderFrame(
          program: program,
          shaderAsset: asset,
          width: 64,
          height: 64,
          uniforms: [0, 64, 64, 0, 0, 1, 158, 4, 0, 0, samples, minIter],
        );
    final reference = await render(18, 10);
    expect(reference, hasLength(4096 * 4));
    for (final (samples, minimum) in [
      (4.0, 10.0),
      (18.0, 1.0),
      (32.0, 10.0),
      (18.0, 80.0),
    ]) {
      final frame = await render(samples, minimum);
      var changed = 0;
      for (var i = 0; i < frame.length; i += 4) {
        if (frame[i] != reference[i] ||
            frame[i + 1] != reference[i + 1] ||
            frame[i + 2] != reference[i + 2]) {
          changed++;
        }
      }
      stdout.writeln(
        'Samples $samples, minIter $minimum changed $changed of 4096 RGB pixels',
      );
      if (samples > 18 || minimum > 10) expect(changed, greaterThan(0));
    }
  });
}
