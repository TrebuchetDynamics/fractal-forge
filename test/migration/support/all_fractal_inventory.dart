import 'dart:convert';
import 'dart:io';

// Same locked hashing dependency as baseline_inventory.dart.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/modules/burning_ship_degrees.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart'
    show legacyModuleIdAliases;
import 'package:flutter_fractals/features/catalog/data/catalog_family.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';

import '../../../research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart'
    show isNonFractalModule, rendererPathFor;
import 'baseline_inventory.dart';

/// Independently reviewed, sorted (id, shaderAsset) pairs, including blanks.
const animationFixture = 'test/fixtures/animation_capability_inventory.json';
const _m0 = 'migration/baseline/modules.json';
const _widgets = 'lib/features/renderer/widgets';
const _models = 'lib/core/modules/fractals';
const _ledger =
    'research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart';

/// Unmodified schema-1 baseline documents, keyed by kind.
typedef LiveEnvelopes = Map<String, Map<String, Object?>>;

String _digest(List<int> bytes) => sha256.convert(bytes).toString();
String _jsonDigest(Object? value) => _digest(utf8.encode(canonicalJson(value)));

// Default dispatch, not a claim that a render ran. A trajectory takes the
// Canvas branch even for descriptors with a classic shader. Number Walls
// samples an exact field; the sampler shader does not compute the field.
Map _dispatch(FractalModule module) {
  final id = module.id;
  final path = rendererPathFor(module);
  final (kind, source, owner) = switch (id) {
    'number_wall' => (
      'exact',
      '$_widgets/renderer/number_wall_exact_renderer.dart',
      'lib/core/models/number_wall_model.dart',
    ),
    'epicycles' ||
    'tesseract' => ('view', path, 'rust/crates/fractal-core/src/$id.rs'),
    'feedback_loop' ||
    'double_dimer' ||
    'sle_trace' ||
    'fk_random_cluster' ||
    'self_similar_measure' ||
    'poisson_voronoi_crossing' ||
    'uniform_spanning_tree' => (
      'view',
      '$_widgets/renderer/${id}_view.dart',
      id == 'feedback_loop'
          ? '$_models/feedback_loop_frame.dart'
          : '$_models/${id}_model.dart',
    ),
    'langton_ant' => ('view', path, '$_models/langton_ant_frame.dart'),
    'dla_3d' => ('view', path, '$_models/dla_3d_model.dart'),
    'coupled_logistic_map_lattice' => (
      'view',
      path,
      '$_models/coupled_logistic_lattice.dart',
    ),
    'henon_recurrence' => ('view', path, '$_models/henon_recurrence.dart'),
    _ when module.defaultPreset.view.trajectory != null => (
      'trajectory',
      '$_widgets/canvas/attractor_trajectory_canvas.dart',
      'lib/core/modules/attractor_trajectory.dart',
    ),
    _ when module.shaderAsset.isNotEmpty => (
      'shader',
      path,
      module.shaderAsset,
    ),
    _ => ('view', path, null),
  };
  return {
    'renderer': {'kind': kind, 'source': source},
    'algorithm': owner == null
        ? {
            'kind': 'unknown',
            'reason': 'Dedicated view without a reviewed computation source',
          }
        : {'kind': owner.split('.').last, 'source': owner},
  };
}

Map? _alias(FractalModule module) {
  final power = burningShipDegrees[module.id];
  if (power == null) return null;
  // A zero default pan cannot distinguish identity from reflection.
  final view = module.defaultPreset.view;
  final probe = view.copyWith(pan: view.pan..y = 1);
  final transformed = burningShipDegreeView(module.id, probe);
  return {
    'target': 'burning_ship',
    'power': power,
    'view_transform': transformed.pan.y == -1 ? 'flip_pan_y' : 'identity',
  };
}

/// Schema 1 coverage.json (five envelopes retain their own schema unchanged):
/// * schema, files_sha256 (filename -> canonical byte digest), sources (relative
///   input path -> SHA-256, including envelope provenance), source_set_sha256
///   (SHA-256 of canonical sources), m0 {count, added, removed} (sorted IDs).
/// * renamed_ids (legacy storage/link ID -> {target, view_transform}). These
///   IDs are not registry rows, catalog search aliases or degree conversions.
/// * auxiliary_assets (sorted contracts with no default users), precision_routes
///   (policy path -> sample count; not default shader users or runtime proof).
/// * rows sorted by id: registry_order (nullable), catalog (unchanged ordered
///   modules records: id, order, family, category, aliases, hidden_from_explore),
///   diagnostic, non_fractal, performance, production_fractal, explore (raw),
///   public (production and Explore), hidden_reason, alias (null or {target,
///   power, view_transform}), shader_asset, shader_users (sorted IDs, [] for
///   blank), renderer {kind, source}, algorithm {kind, source} or {kind: unknown,
///   reason}. Source paths index sources. Sharing a path does not imply parity.
({LiveEnvelopes envelopes, Map<String, dynamic> coverage})
buildAllFractalInventory(
  List<FractalModule> modules,
  CatalogRepository repository,
) {
  // The baseline builder keeps registry descriptors on collision. Substitute
  // the winning catalog descriptor in-place so registry order is not lost.
  final effective = {
    for (final module in modules) module.id: module,
    for (final entry in repository.entries) entry.module.id: entry.module,
  };
  final envelopes = buildBaselineInventory(
    modules: [for (final module in modules) effective[module.id]!],
    repository: repository,
  );
  List<Map> records(String name) =>
      ((envelopes[name]!['payload'] as Map)['records'] as List).cast<Map>();
  final users = {
    for (final shader in records('shader-contracts'))
      shader['asset'] as String: shader['module_ids'] as List,
  };
  final routes = <String, int>{};
  for (final record in records('capabilities')) {
    for (final sample in record['precision_samples']) {
      routes.update(sample['path'], (n) => n + 1, ifAbsent: () => 1);
    }
  }
  final rows = <Map<String, dynamic>>[];
  for (final record in records('modules')) {
    final id = record['id'] as String;
    final module = effective[id]!;
    final catalog = (record['catalog'] as List).cast<Map>();
    final performance = catalog.any(
      (e) => e['family'] == CatalogFamily.performance.name,
    );
    final explore = catalog.any((e) => !e['hidden_from_explore']);
    final nonFractal = isNonFractalModule(id);
    final production =
        record['registry_order'] != null &&
        !record['diagnostic'] &&
        !nonFractal;
    final alias = _alias(module);
    rows.add({
      'id': id,
      'registry_order': record['registry_order'],
      'catalog': catalog,
      'diagnostic': record['diagnostic'],
      'non_fractal': nonFractal,
      'performance': performance,
      'production_fractal': production,
      'explore': explore,
      'public': production && explore,
      'hidden_reason': explore
          ? null
          : switch (id) {
              'f1143_anti_buddhabrot' => 'legacy_copy_of_anti_buddhabrot',
              'life_like_b000_s000' => 'no_birth_or_survival',
              _ when alias != null => 'legacy_degree_preset',
              _ => 'not_in_explore',
            },
      'alias': alias,
      'shader_asset': module.shaderAsset,
      'shader_users': users[module.shaderAsset] ?? const [],
      ..._dispatch(module),
    });
  }
  final frozen =
      (jsonDecode(File(_m0).readAsStringSync())['payload']['records'] as List)
          .map((r) => r['id'] as String)
          .toSet();
  final ids = effective.keys.toSet();
  final sources = Map<String, String>.from(
    (envelopes['modules']!['provenance'] as Map)['sources'],
  );
  for (final path in <String>{
    _m0,
    animationFixture,
    _ledger,
    'test/helpers/production_catalog.dart',
    'test/migration/all_fractal_inventory_test.dart',
    'test/migration/support/all_fractal_inventory.dart',
    'test/migration/support/provenance_transition.dart',
    'test/migration/support/visual_presentation_evolution.dart',
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/services/storage/preset_store.dart',
    'lib/features/home/home_screen.dart',
    '$_widgets/renderer/fractal_renderer.dart',
    '$_models/number_wall_frame.dart',
    'lib/features/number_walls/number_wall_presentation.dart',
    'packages/fractal_engine_bridge/lib/fractal_engine_bridge.dart',
    'rust/crates/fractal-bridge/src/api.rs',
    'rust/Cargo.lock',
    for (final row in rows) row['renderer']['source'],
    for (final row in rows)
      if (row['algorithm']['source'] case final String path) path,
  }) {
    sources.putIfAbsent(path, () => _digest(File(path).readAsBytesSync()));
  }
  return (
    envelopes: envelopes,
    coverage: <String, dynamic>{
      'schema': 1,
      'files_sha256': {
        for (final name in baselineNames)
          '$name.json': _jsonDigest(envelopes[name]),
      },
      'sources': sources,
      'source_set_sha256': _jsonDigest(sources),
      'm0': {
        'count': frozen.length,
        'added': ids.difference(frozen).toList()..sort(),
        'removed': frozen.difference(ids).toList()..sort(),
      },
      'renamed_ids': {
        for (final entry in legacyModuleIdAliases.entries)
          if (ids.contains(entry.key))
            for (final oldId in entry.value)
              oldId: {'target': entry.key, 'view_transform': 'identity'},
      },
      'auxiliary_assets': users.keys
          .where((asset) => users[asset]!.isEmpty)
          .toList(),
      'precision_routes': routes,
      'rows': rows,
    },
  );
}

/// Compare sorted rows against the independent review, not just totals.
void checkAssociation(Map row, Map reviewed) {
  final id = row['id'];
  if (id != reviewed['id'] || row['shader_asset'] != reviewed['shaderAsset']) {
    throw StateError(
      'Expected ${reviewed['id']}: ${reviewed['shaderAsset']}, got $id: ${row['shader_asset']}',
    );
  }
  if (burningShipDegrees.containsKey(id) != (row['alias'] != null)) {
    throw StateError('Legacy degree alias mismatch: $id');
  }
  final path = row['renderer']['source'] as String;
  if (!File(path).existsSync())
    throw StateError('Missing renderer for $id: $path');
}

/// Check bound bytes before publishing their sidecar.
void checkFileDigest(Map hashes, String name, List<int> bytes) {
  if (hashes[name] != _digest(bytes)) {
    throw StateError('SHA-256 mismatch: $name');
  }
}

/// Baseline output is opt-in. Reject link ancestors before recursive creation
/// can create even an empty child inside the checkout.
void exportAllFractalInventory(LiveEnvelopes envelopes, Map coverage) {
  if (baselineOutput.isEmpty) return;
  if (baselineOutput.split(Platform.pathSeparator).contains('..')) {
    throw ArgumentError('MIGRATION_BASELINE_OUT must not traverse ..');
  }
  var directory = File.fromUri(
    Directory(baselineOutput).absolute.uri.resolve('coverage.json'),
  ).parent;
  while (directory.path != directory.parent.path) {
    if (FileSystemEntity.isLinkSync(directory.path)) {
      throw ArgumentError('MIGRATION_BASELINE_OUT must not traverse symlinks');
    }
    directory = directory.parent;
  }
  exportBaseline(envelopes);
  for (final name in baselineNames) {
    checkFileDigest(
      coverage['files_sha256'],
      '$name.json',
      File('$baselineOutput/$name.json').readAsBytesSync(),
    );
  }
  File(
    '$baselineOutput/coverage.json',
  ).writeAsStringSync(canonicalJson(coverage));
}
