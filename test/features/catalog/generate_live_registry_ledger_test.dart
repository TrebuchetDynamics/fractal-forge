import 'dart:convert';
import 'dart:io';

import '../../../research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('generates live registry promoted ledger', () {
    final ledger = buildLiveRegistryLedger(
      generatedAt: DateTime.utc(2026, 6, 26),
    );
    final dir = Directory.systemTemp.createTempSync('live_registry_ledger_');
    addTearDown(() => dir.deleteSync(recursive: true));
    final ledgerPath = '${dir.path}/ledger.json';
    final worklistPath = '${dir.path}/worklist.json';
    writeLiveRegistryLedger(
      ledger,
      ledgerPath: ledgerPath,
      worklistPath: worklistPath,
    );

    final entries = ledger['entries']! as List<Object?>;
    final skipped = ledger['skipped']! as Map<String, Object>;

    expect(entries.length, greaterThanOrEqualTo(890));
    expect(skipped['nonFractal'], 11);
    expect(skipped['missingThumbnail'], 0);
    expect(skipped['unknownFamily'], 0);
    expect(File(ledgerPath).existsSync(), isTrue);
    expect(File(worklistPath).existsSync(), isTrue);

    final decoded =
        jsonDecode(File(ledgerPath).readAsStringSync()) as Map<String, Object?>;
    expect(decoded['entries'], hasLength(entries.length));
    final decodedEntries =
        (decoded['entries']! as List).cast<Map<String, Object?>>();
    for (final id in ['lorenz_3d', 'rossler_3d']) {
      final orbit = decodedEntries.singleWhere((e) => e['stable_id'] == id);
      expect(orbit['family'], 'strange_attractors_maps');
      expect(orbit['renderer_path'],
          'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart');
    }
    final threeply = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'threeply',
    );
    expect(threeply['family'], 'strange_attractors_maps');
    expect(threeply['mathematical_identity_type'], 'map');
    expect(threeply['renderer_path'], 'shaders/strange_attractors/threeply_gpu.frag');
    final lifeLike = decodedEntries.firstWhere(
      (entry) => entry['stable_id'] == 'life_like_b000_s000',
    );
    expect(lifeLike['family'], 'cellular_automata');
    final lattice = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'coupled_logistic_map_lattice',
    );
    expect(lattice['family'], 'cellular_automata');
    expect(lattice['mathematical_identity_type'], 'rule');
    expect(lattice['renderer_path'], 'lib/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart');
    final dla = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'dla_3d',
    );
    expect(dla['family'], 'cellular_automata');
    expect(dla['mathematical_identity_type'], 'rule');
    expect(dla['renderer_path'], 'lib/features/renderer/widgets/renderer/dla_3d_view.dart');
    final cubic = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'quaternion_julia_cubic_3d',
    );
    expect(cubic['family'], 'distance_estimated_3d_raymarch');
    expect(cubic['renderer_path'], 'shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_cubic_3d_gpu.frag');
    final section = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'menger_4d_slice',
    );
    expect(section['family'], 'ifs_geometric');
    expect(section['renderer_path'],
        'shaders/ifs_and_geometric/raymarched_3d/menger_4d_slice_gpu.frag');
    final baker = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'baker_map',
    );
    expect(baker['family'], 'strange_attractors_maps');
    expect(baker['mathematical_identity_type'], 'map');
    expect(baker['renderer_path'],
        'shaders/strange_attractors/baker_map_gpu.frag');
    final ant = decodedEntries.singleWhere(
      (entry) => entry['stable_id'] == 'langton_ant',
    );
    expect(ant['family'], 'cellular_automata');
    expect(ant['renderer_path'], 'lib/features/viewer/langton_ant_view.dart');
    expect(
      decodedEntries.any((entry) =>
          const {'hydrogen_orbital', 'epicycles', 'tesseract', 'feedback_loop', 'sle_trace', 'fk_random_cluster', 'self_similar_measure', 'poisson_voronoi_crossing', 'uniform_spanning_tree', 'double_dimer', 'henon_recurrence'}
              .contains(entry['stable_id'])),
      isFalse,
    );

    final worklist = jsonDecode(File(worklistPath).readAsStringSync())
        as Map<String, Object?>;
    expect(worklist['missingCount'], 0);
    expect(worklist['batches'], isEmpty);
    expect(worklist['missingThumbnails'], isEmpty);
  });
}
