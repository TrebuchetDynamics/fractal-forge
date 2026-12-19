import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

// Same locked hashing dependency as the inventory collector.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_julia_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_life_like_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_residual_ca_catalog.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart';

import '../../test/migration/support/all_fractal_inventory.dart';
import '../../test/migration/support/baseline_inventory.dart';
import '../../test/migration/support/family_probe_contract.dart';

const _live = String.fromEnvironment('FAMILY_LIVE');
const _report = String.fromEnvironment('FAMILY_REPORT');
const _probes = String.fromEnvironment('FAMILY_PROBES');
const _julia = 'shaders/escape_time_family/core/julia_gpu.frag';
const _maze = 'shaders/cellular_and_stochastic/maze_ca_gpu.frag';
const _conway = 'f0319_conway_s_game_of_life';
const _height = 96;

String _digest(List<int> bytes) => sha256.convert(bytes).toString();
void _emit(String line) => stdout.writeln('M0 $line');

typedef _Frame = ({
  FractalModule module,
  FractalRenderState state,
  int width,
  double time,
  Map input,
});

// The live catalog, not a round trip through the packet or saved preset, owns
// the setter side. Never filter by Explore visibility.
Map<String, _Frame> _frames(CatalogRepository catalog) {
  final julia = ['julia', for (final e in sharedJuliaCatalogEntries) e.id];
  final cellular = [
    'maze_ca',
    for (final e in sharedResidualCaCatalogEntries)
      if (e.shaderAsset == _maze) e.id,
    for (final e in sharedLifeLikeCatalogEntries) e.id,
  ];
  final frames = <String, _Frame>{};
  for (final id in [...julia, ...cellular]) {
    final entry = catalog.entries.singleWhere((e) => e.module.id == id);
    final module = entry.module;
    final isJulia = julia.contains(id);
    for (final kind in [
      'default',
      'edit',
      if (id == 'f0166_chebyshev_julia') 'classic',
    ]) {
      final classic = kind == 'classic';
      final edit = kind == 'edit';
      final preset = classic
          ? module.builtInPresets.first
          : module.defaultPreset;
      if (classic && preset.name != 'Classic')
        throw StateError('$id: missing Classic at position 0');
      final state = FractalRenderState(
        transparentBackground: edit,
        view: edit
            ? FractalViewState(
                pan: Vector2(0.125, -0.25),
                zoom: 1.5,
                rotation: Vector3.zero(),
              )
            : preset.view,
        params: edit
            ? {
                'iterations': 64,
                'bailout': 4.0,
                'colorScheme': 1,
                if (isJulia) ...{
                  'juliaCReal': -0.75,
                  'juliaCImag': 0.125,
                } else ...{
                  'birthMask': 8,
                  'survivalMask': 12,
                },
              }
            : preset.params,
      );
      final width = edit ? 128 : 96;
      final time = edit ? 0.25 : 0.0;
      final key = '$id:$kind';
      if (frames.containsKey(key)) throw StateError('Duplicate builder: $key');
      frames[key] = (
        module: module,
        state: state,
        width: width,
        time: time,
        input: {
          'case_id': key,
          'module_id': id,
          'catalog_ids': [entry.catalogId],
          'preset': edit
              ? null
              : {
                  'module_id': preset.moduleId,
                  'id': preset.id,
                  'position': 0,
                  'role': classic ? 'built_in' : 'default',
                },
          'params': state.params,
          'camera': encodeSavedView(state.view),
          'width': width,
          'height': _height,
          'time': time,
          'transparent': edit,
          'shader_asset': isJulia ? _julia : _maze,
          'layout_key': isJulia ? 'julia' : 'cellular_bs',
          'layout_version': 1,
          'samplers': [],
        },
      );
    }
  }
  return frames;
}

// Reconcile the complete fixture, not just the 109 pilot rows. Each remaining
// ID belongs to one default-asset group in #887 review order.
void _checkGroups(
  Map report,
  Map coverage,
  Map capabilities,
  Map<String, _Frame> frames,
) {
  final reviewed =
      jsonDecode(File(animationFixture).readAsStringSync()) as List;
  final rows = (report['rows'] as List).cast<Map>();
  final assets = <String, List<String>>{};
  final custom = <String, List<String>>{};
  final alternates = <String, List<String>>{};
  final ids = <String>{};
  final added = (coverage['m0']['added'] as List).cast<String>().toSet();
  expect(rows, hasLength(reviewed.length));
  for (final (i, row) in rows.indexed) {
    final id = row['id'] as String;
    final asset = row['shader_asset'] as String;
    final live = coverage['rows'][i] as Map;
    checkAssociation(live, reviewed[i]);
    expect({for (final key in live.keys) key: row[key]}, live, reason: id);
    expect(ids.add(id), isTrue, reason: id);
    (assets[asset] ??= []).add(id);
    final renderer = live['renderer'];
    if (renderer['kind'] != 'shader') {
      (custom[renderer['source']] ??= []).add(id);
    }
    final paths = <String>{
      for (final sample in capabilities[id]['precision_samples'])
        if (sample['shader_asset'] case final String path when path != asset)
          path,
    };
    expect(
      row['precision_alternate_assets'],
      unorderedEquals(paths),
      reason: id,
    );
    for (final path in paths) {
      (alternates[path] ??= []).add(id);
    }
    // Only reconcile the report's diagnostic results, never admit a Session.
    expect(
      row['diagnostic_session'],
      added.contains(id)
          ? 'unprobed'
          : isIn(['admitted', 'unsupported_module']),
      reason: id,
    );
    final pilot = frames['$id:default'];
    expect(row['comparison'], {
      'group': pilot?.input['layout_key'] ?? 'outside_pilot',
      'result': pilot == null ? 'not_applicable' : 'untested',
    }, reason: id);
    if (pilot != null) {
      expect(asset, pilot.input['shader_asset'], reason: id);
      expect(asset, pilot.module.shaderAsset, reason: id);
      expect(row['renderer']['kind'], 'shader', reason: id);
    }
  }
  final scopes = report['scopes'];
  final blank = assets.remove('')!;
  final defaults = report['default_assets'] as Map;
  checkFamilyGroups('default_assets', defaults, assets);
  checkFamilyGroups('custom_paths', report['custom_paths'], custom);
  checkFamilyGroups(
    'precision_alternate_assets',
    report['precision_alternate_assets'],
    alternates,
  );
  expect(report['default_asset_count'], assets.length);
  expect(
    report['shared_asset_count'],
    assets.values.where((users) => users.length > 1).length,
  );
  Iterable<String> matching(bool Function(Map) include) =>
      rows.where(include).map((row) => row['id'] as String);
  checkFamilyGroups('scopes', scopes, {
    'all': ids,
    'registered': matching((r) => r['registry_order'] != null),
    for (final tag in [
      'diagnostic',
      'non_fractal',
      'performance',
      'production_fractal',
      'explore',
      'public',
    ])
      tag: matching((r) => r[tag]),
    'hidden': matching((r) => !r['explore']),
    'saved_alias': matching((r) => r['alias'] != null),
    'retained': ids.difference(added),
    'added': added,
    'removed': (coverage['m0']['removed'] as List).cast<String>(),
    'shaderless': blank,
    'shared_asset': matching((r) => r['shader_users'].length > 1),
    'singleton_asset': matching((r) => r['shader_users'].length == 1),
    'custom': custom.values.expand((users) => users),
    'rust_algorithm': matching((r) => r['algorithm']['kind'] == 'rs'),
    'session_admitted': matching((r) => r['diagnostic_session'] == 'admitted'),
    'session_unsupported': matching(
      (r) => r['diagnostic_session'] == 'unsupported_module',
    ),
    'session_unprobed': added,
    'qualified_ports': [],
    'julia': assets[_julia]!,
    'cellular_bs': assets[_maze]!,
    'outside_pilot': ids.where((id) => !frames.containsKey('$id:default')),
  });
  for (final asset in [_julia, _maze]) {
    final members = assets.remove(asset)!;
    expect(members, hasLength(asset == _julia ? 52 : 57));
    expect(defaults[asset]['declarations'], 'declarations_resolved');
    _emit('shader $asset ${coverage['sources'][asset]} ids=${members.length}');
  }
  final remaining = [...assets.values.expand((group) => group), ...blank];
  expect(
    remaining,
    unorderedEquals(ids.where((id) => !frames.containsKey('$id:default'))),
  );
  final paths = assets.keys.toList()
    ..sort((a, b) {
      final bySize = assets[b]!.length.compareTo(assets[a]!.length);
      return bySize != 0 ? bySize : a.compareTo(b);
    });
  final next = [
    for (final name in [
      'multibrot3',
      'clifford',
      'peter_de_jong',
      'fractal_flame',
    ])
      paths.singleWhere((path) => path.endsWith('/${name}_gpu.frag')),
  ];
  paths.removeWhere(next.contains);
  String tag(String id) => scopes['diagnostic']['ids'].contains(id)
      ? '$id:D'
      : scopes['non_fractal']['ids'].contains(id)
      ? '$id:N'
      : id;
  for (final path in [...next, ...paths, '']) {
    final users = path.isEmpty
        ? blank
        : (defaults[path]['ids'] as List).cast<String>();
    final group = path.isEmpty
        ? 'empty'
        : next.contains(path)
        ? 'next'
        : users.length > 1
        ? 'shared'
        : 'singleton';
    _emit(
      'unqualified $group ${path.isEmpty ? '-' : path} ${users.map(tag).join(' ')}',
    );
  }
  _emit(
    'inventory=${ids.length} outside=${remaining.length} qualified_ports=0',
  );
}

Map<String, Map> _preflight(
  ModuleRegistry registry,
  CatalogRepository catalog,
  Map<String, _Frame> frames,
) {
  final reportBytes = File(_report).readAsBytesSync();
  final probeBytes = File(_probes).readAsBytesSync();
  final report = jsonDecode(utf8.decode(reportBytes)) as Map;
  final probes = jsonDecode(utf8.decode(probeBytes)) as Map;
  // Rebuild after both producers exit. This rehashes the checkout (including
  // SDK includes) and provides independent byte expectations for all six files.
  final (:coverage, :envelopes) = buildAllFractalInventory(
    registry.modules,
    catalog,
  );
  final hashes = {
    ...coverage['files_sha256'] as Map,
    'coverage.json': _digest(utf8.encode(canonicalJson(coverage))),
  };
  for (final name in hashes.keys) {
    checkFileDigest(hashes, name, File('$_live/$name').readAsBytesSync());
    _emit('file $name ${hashes[name]}');
  }
  final links = {
    'schema': 1,
    'coverage_sha256': hashes['coverage.json'],
    'files_sha256': coverage['files_sha256'],
    'source_set_sha256': coverage['source_set_sha256'],
  };
  checkFamilyLinks(links, report, probes, _digest(reportBytes));
  _emit('sources ${coverage['source_set_sha256']}');
  _emit('report ${_digest(reportBytes)}');
  _emit('probes ${_digest(probeBytes)}');
  for (final key in [
    'm0',
    'renamed_ids',
    'auxiliary_assets',
    'precision_routes',
  ]) {
    expect(report[key], coverage[key], reason: key);
  }
  expect(report['registry_order'], registry.modules.map((m) => m.id));
  expect(report['catalog_order'], catalog.entries.map((e) => e.catalogId));
  expect(report['inventory_complete'], true);
  expect(report['migration_complete'], false);
  expect(probes['evidence'], 'M0_source_expectations');
  expect(probes['setter_comparison'], 'untested');
  expect(frames, hasLength(219));
  final variants = probes['variants'] as Map;
  final pilots = frames.values.map((f) => f.module.id).toSet();
  expect(variants.keys, unorderedEquals(pilots));
  Map records(String name) => {
    for (final row in (envelopes[name]!['payload'] as Map)['records'])
      row['module_id']: row,
  };
  final parameters = records('parameters');
  final capabilities = records('capabilities');
  final presets = records('presets');
  // The producer can hash a report with an incorrect join. Check the inputs
  // in the report itself, including the role of same-ID presets.
  for (final row in report['rows']) {
    final id = row['id'] as String;
    expect(row['parameter_defaults'], {
      for (final p in parameters[id]['parameters']) p['id']: p['default'],
    }, reason: id);
    expect(
      row['capabilities'],
      {...capabilities[id] as Map}..remove('module_id'),
      reason: id,
    );
    expect(row['presets'], [
      for (final p in [presets[id]['default'], ...presets[id]['built_in']])
        {
          'key': {
            'module_id': id,
            'id': p['id'],
            'position': p['order'] ?? 0,
            'role': p['order'] == null ? 'default' : 'built_in',
          },
          'preset': p,
        },
    ], reason: id);
  }
  for (final id in pilots) {
    expect(variants[id], {
      'parameters': parameters[id]['parameters'],
      'mathematics': capabilities[id]['mathematics'],
      'shader_iteration_ceiling':
          frames['$id:default']!.module.shaderAsset == _julia ? 320 : null,
    }, reason: id);
  }
  final packets = checkFamilyPackets(
    frames.map((id, f) => MapEntry(id, f.input)),
    (probes['cases'] as List).cast<Map>(),
  );
  _checkGroups(report, coverage, capabilities, frames);
  return packets;
}

Future<Uint8List> _draw(
  ui.FragmentProgram program,
  _Frame frame, [
  Float32List? packet,
]) async {
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? image;
  try {
    final size = ui.Size(frame.width.toDouble(), _height.toDouble());
    if (packet == null) {
      frame.module.setUniforms(shader, frame.state, size, frame.time);
    } else {
      for (var i = 0; i < packet.length; i++) {
        shader.setFloat(i, packet[i]);
      }
    }
    final recorder = ui.PictureRecorder();
    try {
      ui.Canvas(
        recorder,
      ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
    } finally {
      picture = recorder.endRecording();
    }
    image = await picture.toImage(frame.width, _height);
    final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    return Uint8List.sublistView(bytes);
  } finally {
    image?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  if (_live.isEmpty || _report.isEmpty || _probes.isEmpty) {
    test('explicit offline inputs required', () {
      fail(
        'FAMILY_LIVE, FAMILY_REPORT and FAMILY_PROBES are required; run bash scripts/migration/check_family_frames.sh',
      );
    });
    return;
  }
  final registry = ModuleRegistry();
  final catalog = CatalogRepository.fromRegistry(registry);
  final frames = _frames(catalog);
  final programs = <String, ui.FragmentProgram>{};
  final completed = <String>{};
  late final Map<String, Map> packets;
  setUpAll(() {
    packets = _preflight(registry, catalog, frames);
  });

  for (final MapEntry(key: id, value: frame) in frames.entries) {
    test('same shader: $id', () async {
      final asset = frame.module.shaderAsset;
      final program = programs[asset] ??= await ui.FragmentProgram.fromAsset(
        asset,
      );
      final packet = packets[id]!;
      final words = Uint32List.fromList(
        (packet['float_bits'] as List).cast<int>(),
      );
      final floats = words.buffer.asFloat32List();
      final setter = await _draw(program, frame);
      final rust = await _draw(program, frame, floats);
      final diff = compareRgba(setter, rust, frame.width, _height);
      _emit(
        'pair $id ${_digest(utf8.encode(canonicalJson(packet)))} ${_digest(setter)} ${_digest(rust)} ${diff.changed} ${diff.maxDelta} ${diff.first}',
      );
      expect(diff.changed, 0, reason: '$id $diff');

      // Corrupt only a private upload buffer after validation. Both controls
      // must discriminate even if the unmodified pair happened to be blank.
      if (id == 'julia:default' || id == '$_conway:default') {
        expect(
          setter.buffer
              .asUint32List(setter.offsetInBytes, setter.length ~/ 4)
              .toSet()
              .length,
          greaterThan(1),
        );
        if (asset == _julia) {
          floats[9] = 0.5;
        } else {
          floats[10] = floats[11] = 0;
        }
        final corrupt = await _draw(program, frame, floats);
        final control = compareRgba(setter, corrupt, frame.width, _height);
        _emit(
          'control $id ${control.changed} ${control.maxDelta} ${control.first}',
        );
        expect(
          control.changed,
          greaterThan(0),
          reason: 'Insensitive upload: $id',
        );
      }
      completed.add(id);
    });
  }
  tearDownAll(() {
    expect(completed, unorderedEquals(frames.keys));
    _emit(
      'pairs=${completed.length} missing=0 duplicates=0 channel_mismatches=0',
    );
  });
}
