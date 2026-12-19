import 'dart:convert';
import 'dart:io';

// Same locked hashing dependency as the baseline collector.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/modules/burning_ship_degrees.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/production_catalog.dart';
import 'support/all_fractal_inventory.dart';
import 'support/baseline_inventory.dart';
import 'support/provenance_transition.dart';
import 'support/visual_presentation_evolution.dart' show readVisualStages;

void main() {
  final registry = ModuleRegistry();
  final repository = CatalogRepository.fromRegistry(registry);

  test(
    'performance overrides the core descriptor but not its registry slot',
    () {
      final core = registry.byId('julia');
      final override = FractalModule(
        id: core.id,
        displayName: core.displayName,
        dimension: core.dimension,
        shaderAsset: registry.byId('maze_ca').shaderAsset,
        parameters: core.parameters,
        defaultPreset: core.defaultPreset,
        builtInPresets: core.builtInPresets,
        setUniforms: core.setUniforms,
      );
      final modules = [core, registry.byId('maze_ca')];
      final inventory = buildAllFractalInventory(
        modules,
        CatalogRepository.fromFamilies(
          coreModules: modules,
          performanceModules: [override],
        ),
      );
      final row = (inventory.coverage['rows'] as List).first;
      expect(row['id'], 'julia');
      expect(row['registry_order'], 0);
      expect(row['performance'], true);
      expect(row['catalog'].single['id'], 'performance.julia');
      expect(row['catalog'].single['order'], 1);
      expect(row['shader_asset'], override.shaderAsset);
      expect(row['shader_users'], ['julia', 'maze_ca']);
    },
  );

  test(
    'reconcile live descriptors, reviewed associations and immutable M0',
    () {
      final (:envelopes, :coverage) = buildAllFractalInventory(
        registry.modules,
        repository,
      );
      final rows = (coverage['rows'] as List).cast<Map>();
      final byId = <String, dynamic>{for (final row in rows) row['id']: row};
      final reviewed =
          (jsonDecode(File(animationFixture).readAsStringSync()) as List)
              .cast<Map>();
      final frozen =
          (jsonDecode(
                    File('migration/baseline/modules.json').readAsStringSync(),
                  )['payload']['records']
                  as List)
              .map((r) => r['id'] as String)
              .toSet();
      final ids = reviewed.map((r) => r['id'] as String).toSet();
      expect(frozen, hasLength(1059));
      expect(ids, hasLength(1131));
      expect(rows, hasLength(reviewed.length));
      expect(byId.length, rows.length);
      expect(coverage['schema'], 1);
      expect(coverage['m0'], {
        'count': frozen.length,
        'added': ids.difference(frozen).toList()..sort(),
        'removed': frozen.difference(ids).toList()..sort(),
      });
      expect(coverage['m0']['added'], hasLength(72));
      expect(coverage['m0']['removed'], isEmpty);
      // A saved preset keeps its original slot; a link opens the renamed
      // module with the same view. Neither creates another registry identity.
      expect(coverage['renamed_ids'], {
        'neta_order16': {
          'target': 'ostrowski_squared_16',
          'view_transform': 'identity',
        },
      });
      expect(ids, contains('ostrowski_squared_16'));
      expect(ids, isNot(contains('neta_order16')));

      final sources = coverage['sources'] as Map;
      const widgets = 'lib/features/renderer/widgets';
      const routerPath = '$widgets/renderer/fractal_renderer.dart';
      final router = File(routerPath).readAsStringSync();
      final bindings = <String>{
        routerPath,
        'lib/core/services/storage/preset_store.dart',
        'lib/features/home/home_screen.dart',
        animationFixture,
        'test/migration/support/all_fractal_inventory.dart',
        'test/migration/support/baseline_inventory.dart',
        'test/helpers/production_catalog.dart',
      };
      final groups = <String, List<String>>{};
      for (final item in reviewed) {
        final asset = item['shaderAsset'] as String;
        if (asset.isNotEmpty) (groups[asset] ??= []).add(item['id']);
      }
      final shared = groups.values.where((users) => users.length > 1);
      expect(groups, hasLength(543));
      expect(shared, hasLength(115));
      expect(shared.expand((users) => users), hasLength(688));
      expect(groups.values.where((users) => users.length == 1), hasLength(428));
      expect(rows.where((row) => row['shader_asset'] == ''), hasLength(15));
      expect(coverage['auxiliary_assets'], hasLength(14));
      expect(
        (coverage['precision_routes'] as Map<String, int>).values.reduce(
          (a, b) => a + b,
        ),
        1116 * 7,
      );

      final (:production, :visible) = productionCatalog(registry);
      final publicIds = visible.map((e) => e.catalogId).toSet();
      final explore = repository.exploreEntries.map((e) => e.catalogId).toSet();
      expect(explore, hasLength(1116));
      expect(production, 1113);
      expect(publicIds, hasLength(1098));
      expect(rows.where((r) => r['diagnostic']), hasLength(7));
      expect(rows.where((r) => r['non_fractal']), hasLength(11));
      expect(rows.where((r) => r['production_fractal']), hasLength(production));
      expect(rows.where((r) => r['performance']), isEmpty);
      expect(
        rows.where((r) => !r['explore']).map((r) => r['id']),
        unorderedEquals([
          ...burningShipDegrees.keys,
          'f1143_anti_buddhabrot',
          'life_like_b000_s000',
        ]),
      );
      expect(
        byId['f1143_anti_buddhabrot']['hidden_reason'],
        'legacy_copy_of_anti_buddhabrot',
      );
      expect(
        byId['life_like_b000_s000']['hidden_reason'],
        'no_birth_or_survival',
      );
      expect(burningShipDegrees, hasLength(13));
      final ship = registry.byId('burning_ship');
      final catalogIds = <String>[];
      for (var i = 0; i < rows.length; i++) {
        final row = rows[i];
        final id = row['id'] as String;
        checkAssociation(row, reviewed[i]);
        expect(
          row['shader_users'],
          groups[row['shader_asset']] ?? [],
          reason: id,
        );
        expect(registry.modules[row['registry_order']].id, id);
        for (final entry in row['catalog']) {
          final live = repository.entries[entry['order']];
          expect(live.module.id, id);
          expect(entry['id'], live.catalogId);
          expect(entry['aliases'], live.aliases);
          catalogIds.add(entry['id']);
          expect(row['explore'], explore.contains(live.catalogId));
          expect(row['public'], publicIds.contains(live.catalogId));
        }
        if (burningShipDegrees[id] case final power?) {
          final preset = ship.builtInPresets.singleWhere(
            (p) => p.id == '$id-degree',
          );
          expect(preset.params['power'], power);
          expect(row['alias'], {
            'target': preset.moduleId,
            'power': power,
            'view_transform': RegExp(r'^burning_ship_power[4-7]$').hasMatch(id)
                ? 'flip_pan_y'
                : 'identity',
          });
        }
        final renderer = row['renderer'];
        final path = renderer['source'] as String;
        bindings.add(path);
        if (renderer['kind'] != 'shader') {
          final importPath = path
              .replaceFirst('$widgets/renderer/', '')
              .replaceFirst('$widgets/canvas/', '../canvas/')
              .replaceFirst('lib/', 'package:flutter_fractals/');
          expect(router, contains("import '$importPath';"), reason: id);
          final branch = switch (renderer['kind']) {
            'trajectory' => 'if (trajectory != null)',
            _ when id == 'feedback_loop' => 'module.id == feedbackLoopId',
            _ => "module.id == '$id'",
          };
          expect(router, contains(branch), reason: id);
        }
        final algorithm = row['algorithm'];
        if (algorithm['kind'] == 'unknown') {
          expect(algorithm['reason'], isNotEmpty, reason: id);
        } else {
          bindings.add(algorithm['source']);
        }
      }
      for (final path in bindings) {
        checkFileDigest(sources, path, File(path).readAsBytesSync());
      }
      expect(catalogIds, unorderedEquals(repository.allIds()));
      expect(byId['julia']['shader_users'], hasLength(52));
      expect(byId['maze_ca']['shader_users'], hasLength(57));
      expect(byId['lorenz_3d']['renderer']['kind'], 'trajectory');
      expect(byId['chen']['renderer']['kind'], 'trajectory');
      expect(
        byId['tesseract']['algorithm']['source'],
        'rust/crates/fractal-core/src/tesseract.rs',
      );
      expect(
        byId['epicycles']['algorithm']['source'],
        'rust/crates/fractal-core/src/epicycles.rs',
      );
      expect(
        byId['number_wall']['renderer']['source'],
        endsWith('/number_wall_exact_renderer.dart'),
      );
      expect(
        byId['number_wall']['algorithm']['source'],
        endsWith('/number_wall_model.dart'),
      );

      Map record(String kind, String id) =>
          ((envelopes[kind]!['payload'] as Map)['records'] as List).singleWhere(
            (r) => r[kind == 'shader-contracts' ? 'asset' : 'module_id'] == id,
          );
      expect(
        record('presets', 'julia')['built_in'].first['params']['juliaCReal'],
        -0.8,
      );
      expect(
        record('presets', 'maze_ca')['default']['params']['survivalMask'],
        62,
      );
      expect(
        record('capabilities', 'maze_ca')['mathematics']['qualification'],
        'Rule-inspired procedural visualization',
      );
      expect(record('capabilities', 'lorenz_3d')['precision_samples'], isEmpty);
      final wall = record(
        'shader-contracts',
        byId['number_wall']['shader_asset'],
      );
      expect(wall['samplers'].single['name'], 'uGrid');
      expect(wall['dart_setter_abi']['status'], 'unresolved');
      expect(
        record(
          'parameters',
          'number_wall',
        )['parameters'].singleWhere((p) => p['id'] == 'prime')['type'],
        'decimalInteger',
      );

      Matcher mismatch(String text) => throwsA(
        isA<StateError>().having((e) => e.message, 'message', contains(text)),
      );
      Map review(String id) => reviewed.singleWhere((r) => r['id'] == id);
      expect(
        () => checkAssociation({
          ...byId['maze_ca'],
          'id': 'julia',
        }, review('maze_ca')),
        mismatch('maze_ca'),
      );
      expect(
        () => checkAssociation({
          ...byId['julia'],
          'shader_asset': byId['maze_ca']['shader_asset'],
        }, review('julia')),
        mismatch('julia'),
      );
      expect(
        () => checkAssociation({
          ...byId['lorenz_3d'],
          'renderer': {'source': 'missing.dart'},
        }, review('lorenz_3d')),
        mismatch('missing.dart'),
      );
      const legacy = 'burning_ship_power4';
      expect(
        () =>
            checkAssociation({...byId[legacy], 'alias': null}, review(legacy)),
        mismatch(legacy),
      );
      final files = coverage['files_sha256'] as Map;
      expect(
        () => checkFileDigest(files, 'modules.json', [0]),
        mismatch('modules.json'),
      );
      expect(
        () => checkFileDigest(
          {...sources, routerPath: 'stale'},
          routerPath,
          utf8.encode(router),
        ),
        mismatch(routerPath),
      );
      // Pass the same checked stages explicitly to keep this audit read-only
      // even if a separate migration observation define is present.
      for (final name in baselineNames) {
        verifyBoundDocument(
          name,
          File('migration/baseline/$name.json').readAsStringSync(),
          envelopes[name]!,
          visualStages: readVisualStages(),
        );
        checkFileDigest(
          files,
          '$name.json',
          utf8.encode(canonicalJson(envelopes[name])),
        );
      }
      expect(
        coverage['source_set_sha256'],
        sha256.convert(utf8.encode(canonicalJson(sources))).toString(),
      );
      exportAllFractalInventory(envelopes, coverage);
    },
  );
}
