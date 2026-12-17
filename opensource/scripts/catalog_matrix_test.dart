import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/renderer/cpu/formulas/cpu_formulas.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart'
    show rendererPathFor;
import '../../test/helpers/production_catalog.dart';
import '../../test/helpers/render_test_shader.dart';

String _page(Map<String, Object> data) {
  final template = File(
    'opensource/scripts/catalog_matrix.html',
  ).readAsStringSync();
  // JSON in a script data block must never close the surrounding element.
  final json = jsonEncode(data).replaceAll('<', r'\u003c');
  return template.replaceFirst('@@CATALOG@@', json);
}

Object? _payload(String page) => jsonDecode(
  page
      .split('<script type="application/json" id="catalog">')
      .last
      .split('</script>')
      .first,
);

void main() {
  test('the embedded JSON is literal text, including markup and quotes', () {
    const data = {'example': '</script><b>"π" & +1</b>'};
    final page = _page(data);
    expect(page, isNot(contains('</script><b>')));
    expect(_payload(page), data);
  });

  test(
    'each directory revision has one comparison with a live Explore target',
    () {
      final directory = File('opensource/REPOSITORIES.md').readAsLinesSync();
      final matrix = File('opensource/MATRIX.md').readAsLinesSync();
      final visible = productionCatalog(ModuleRegistry()).visible;
      final english = AppLocalizationsEn();
      final entries = [
        for (final entry in visible)
          {
            'label': entry.module.displayName(english),
            'module': entry.module.id,
            'catalogId': entry.catalogId,
            'category': entry.category,
            'aliases': entry.aliases.join('; '),
            'renderer': rendererPathFor(entry.module),
          },
      ];
      final renderers = {
        for (final row in entries) row['module']!: row['renderer']!,
      };
      expect(renderers, hasLength(visible.length));
      expect(
        renderers['langton_ant'],
        'lib/features/viewer/langton_ant_view.dart',
      );
      expect(
        renderers['coupled_logistic_map_lattice'],
        'lib/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart',
      );
      for (final renderer in renderers.values.toSet()) {
        expect(File(renderer).existsSync(), isTrue, reason: renderer);
      }
      final projects = <Map<String, String>>[];
      final remaining =
          <String, ({String sha, String category, String license})>{};
      final revision = RegExp(
        r'https://github\.com/([^/]+/[^/]+)/tree/([0-9a-f]{40})',
      );
      for (final line in directory.where((s) => s.startsWith('| ['))) {
        final match = revision.firstMatch(line)!;
        expect(remaining.containsKey(match[1]), isFalse, reason: line);
        final cells = line.split(' | ');
        expect(cells.first, startsWith('| [${match[1]}]('));
        remaining[match[1]!] = (
          sha: match[2]!,
          category: cells[1].substring(1).split('/').first,
          license: cells[3],
        );
      }
      expect(remaining, isNotEmpty);
      final counts = <String, int>{};
      String? category;
      for (final line in matrix) {
        if (line.startsWith('## ')) category = line.substring(3);
        if (!line.startsWith('| [')) continue;
        expect(line, endsWith(' |'));
        final cells = line.substring(2, line.length - 2).split(' | ');
        expect(cells, hasLength(5), reason: line);
        final link = RegExp(r'^\[([^\]]+)\]\((.+)\)$').firstMatch(cells.first)!;
        final project = link[1]!;
        final source = link[2]!;
        final record = remaining.remove(project);
        expect(
          record,
          isNotNull,
          reason: 'Duplicate or unknown project $project',
        );
        expect(
          source,
          startsWith('https://github.com/$project/blob/${record!.sha}/'),
        );
        expect(category, record.category, reason: project);
        final use = cells[1];
        expect(['Add', 'Compare', 'Extend', 'Tool', 'Exclude'], contains(use));
        counts.update(use, (v) => v + 1, ifAbsent: () => 1);
        final id = use == 'Exclude' ? '' : cells[3].split('`')[1];
        if (use == 'Exclude') {
          expect(cells[3], '—');
        } else {
          expect(renderers, contains(id), reason: project);
          expect(cells[3], '[`$id`](../${renderers[id]})', reason: project);
        }
        projects.add({
          'project': project,
          'revision': record.sha,
          'category': record.category,
          'license': record.license,
          'action': use,
          'topic': cells[2],
          'module': id,
          'experiment': cells.last,
          'source': source,
          'renderer': renderers[id] ?? '',
        });
      }
      expect(remaining, isEmpty);
      for (final c in counts.entries) {
        expect(
          matrix.any((s) => s.startsWith('| ${c.key} | ${c.value} | ')),
          isTrue,
        );
      }
      final data = {'projects': projects, 'entries': entries};
      final page = _page(data);
      expect(_payload(page), data);
      if (const bool.fromEnvironment('WRITE_CATALOG_MATRIX')) {
        File('build/catalog-matrix.html').writeAsStringSync(page);
        stdout.writeln(
          'Wrote ${projects.length} projects and ${entries.length} entries to build/catalog-matrix.html',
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
