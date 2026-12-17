import 'dart:io';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_test/flutter_test.dart';

bool _isDiagnosticModule(String id, String shaderAsset) {
  return id.startsWith('test_') ||
      id == 'gpu_gradient' ||
      id == 'gpu_sampler_diag' ||
      shaderAsset.startsWith('shaders/diagnostic/');
}

void main() {
  group('Curated catalog goal guardrails', () {
    test('live registry keeps the current shader-backed renderable floor', () {
      final registry = ModuleRegistry();
      final catalog = CatalogRepository.fromRegistry(registry);
      expect(catalog.byCatalogId('core.henon_recurrence').category,
          'Maps, flows and attractors');

      final threeply = catalog.byCatalogId('core.threeply');
      expect(threeply.category, 'Maps, flows and attractors');
      expect(threeply.module.shaderAsset,
          'shaders/strange_attractors/threeply_gpu.frag');

      final cubic = catalog.byCatalogId('core.quaternion_julia_cubic_3d');
      expect(cubic.category, 'Complex dynamics');
      expect(cubic.module.shaderAsset, 'shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_cubic_3d_gpu.frag');
      final section = catalog.byCatalogId('core.menger_4d_slice');
      expect(section.category, 'IFS and geometric constructions');
      expect(section.module.shaderAsset,
          'shaders/ifs_and_geometric/raymarched_3d/menger_4d_slice_gpu.frag');

      final baker = catalog.byCatalogId('core.baker_map');
      expect(baker.category, 'Maps, flows and attractors');
      expect(baker.module.shaderAsset, 'shaders/strange_attractors/baker_map_gpu.frag');

      var nonDiagnostic = 0;
      var shaderBacked = 0;
      var canvasModules = 0;
      final missingShaders = <String>[];

      const canvasRenderers = {
        'dla_3d': 'lib/features/renderer/widgets/renderer/dla_3d_view.dart',
        'langton_ant': 'lib/features/viewer/langton_ant_view.dart',
        'epicycles': 'lib/features/viewer/epicycles_view.dart',
        'tesseract': 'lib/features/viewer/tesseract_view.dart',
        'sle_trace':
            'lib/features/renderer/widgets/renderer/sle_trace_view.dart',
        'fk_random_cluster':
            'lib/features/renderer/widgets/renderer/fk_random_cluster_view.dart',
        'self_similar_measure':
            'lib/features/renderer/widgets/renderer/self_similar_measure_view.dart',
        'poisson_voronoi_crossing':
            'lib/features/renderer/widgets/renderer/poisson_voronoi_crossing_view.dart',
        'uniform_spanning_tree':
            'lib/features/renderer/widgets/renderer/uniform_spanning_tree_view.dart',
        'coupled_logistic_map_lattice':
            'lib/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart',
        'double_dimer':
            'lib/features/renderer/widgets/renderer/double_dimer_view.dart',
        'lorenz_3d': 'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart',
        'rossler_3d': 'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart',
        'henon_recurrence':
            'lib/features/renderer/widgets/renderer/henon_recurrence_view.dart',
        'feedback_loop':
            'lib/features/renderer/widgets/renderer/feedback_loop_view.dart',
      };
      for (final entry in catalog.entries) {
        final module = entry.module;
        if (_isDiagnosticModule(module.id, module.shaderAsset)) continue;
        nonDiagnostic++;

        final canvasPath = canvasRenderers[module.id];
        if (canvasPath != null) {
          expect(module.shaderAsset, isEmpty);
          expect(File(canvasPath).existsSync(), isTrue);
          canvasModules++;
        } else if (File(module.shaderAsset).existsSync()) {
          shaderBacked++;
        } else {
          missingShaders.add('${module.id}|${module.shaderAsset}');
        }
      }

      expect(missingShaders, isEmpty);
      expect(canvasModules, canvasRenderers.length);
      expect(shaderBacked + canvasModules, nonDiagnostic);
      expect(shaderBacked, greaterThanOrEqualTo(890));
    });
  });
}
