import 'dart:convert';
import 'dart:io';

// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/modules/burning_ship_degrees.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/baseline_inventory.dart';
import 'support/module_semantics_oracle.dart';

void _verifyCommitted(String bytes, Map<String, Object?> fresh) {
  // Preserve the historical Rust parity oracle and compose the reviewed
  // transitions in their delivery order.
  final receipt = jsonDecode(
      File('migration/oracles/module-semantics-epicycles-579.json')
          .readAsStringSync()) as Map;
  expect(sha256.convert(utf8.encode(bytes)).toString(),
      receipt['retained_sha256'],
      reason: 'Keep the retained module-semantics.json unchanged.');
  final stored = jsonDecode(bytes) as Map;
  final bindings = (stored['source_bindings'] as Map).cast<String, String>();
  final mandelbrot = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-578.json')
      .readAsStringSync()) as Map;
  expect(mandelbrot.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
    'test/migration/module_semantics_oracle_test.dart',
    'test/migration/support/module_semantics_oracle.dart',
  ]));
  final tesseract = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-580.json')
      .readAsStringSync()) as Map;
  expect(tesseract.keys, unorderedEquals([
    'lib/core/modules/fractals/quaternion_julia_3d_module.dart',
    'lib/core/modules/fractals/tesseract_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  final coastline = jsonDecode(
      File('migration/oracles/module-semantics-coastline-581.json')
          .readAsStringSync()) as Map;
  expect(coastline.keys, unorderedEquals([
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  final feedback = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-582.json')
      .readAsStringSync()) as Map;
  expect(feedback.keys, unorderedEquals([
    'lib/core/modules/fractals/feedback_loop_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  final paletteCycles = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-584.json')
      .readAsStringSync()) as Map;
  expect(paletteCycles.keys, unorderedEquals([
    'lib/core/models/palette/fractal_palette.dart',
    'lib/core/models/palette/palette_color_difference.dart',
    'lib/core/services/rendering/palette/palette_texture_cache.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  final edit = jsonDecode(File('migration/oracles/module-semantics-edit-602.json')
      .readAsStringSync()) as Map;
  expect((edit['source_bindings'] as Map).keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  final expectedBindings = Map.of(bindings);
  void applyTransition(Map transition) {
    for (final entry in transition.entries) {
      expect(entry.value['before'], expectedBindings[entry.key],
          reason: '${entry.key}');
      expectedBindings[entry.key as String] = entry.value['after'] as String;
    }
  }

  for (final transition in [
    mandelbrot,
    receipt['source_bindings'] as Map,
    tesseract,
    coastline,
    feedback,
  ]) {
    applyTransition(transition);
  }
  // Reuse the renderer dependency bindings from the visual successor.
  // This oracle's collector also binds this test itself, outside the eleven
  // visual maps. The retained receipts and replay payload stay unchanged.
  final perturbation = jsonDecode(File(
          'migration/oracles/visual-presentation/deep-zoom-001-mandelbrot-route.json')
      .readAsStringSync()) as Map;
  final replay = perturbation['binding_maps']['precision-replay'] as Map;
  for (final path in [
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/modules/mandelbrot_df2_module.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
  ]) {
    expect(replay['before'][path], expectedBindings[path], reason: path);
    expectedBindings[path] = replay['after'][path] as String;
  }
  const self = 'test/migration/module_semantics_oracle_test.dart';
  final selfBinding = perturbation['module_semantics_test_binding'] as Map;
  expect(selfBinding['before'], expectedBindings[self], reason: self);
  expectedBindings[self] = selfBinding['after'] as String;
  // The Edit randomization transition merged on top of the Mandelbrot
  // perturbation route, so it composes next.
  applyTransition(edit['source_bindings'] as Map);
  // The Edit tooltip label change follows every earlier Edit stage.
  final editTooltip = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-604.json')
      .readAsStringSync()) as Map;
  expect(editTooltip.keys, unorderedEquals([
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(editTooltip);
  applyTransition(paletteCycles);
  final startHerePalette = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-586.json')
      .readAsStringSync()) as Map;
  expect(startHerePalette.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
    'lib/core/modules/fractals/julia_module.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(startHerePalette);
  final fourier = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-623.json')
      .readAsStringSync()) as Map;
  expect(fourier.keys, unorderedEquals(editTooltip.keys));
  applyTransition(fourier);
  final measure = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-674.json')
      .readAsStringSync()) as Map;
  expect(measure.keys, unorderedEquals([
    'lib/core/modules/fractals/sle_trace_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(measure);
  final editUndo = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-618.json')
      .readAsStringSync()) as Map;
  expect(editUndo.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(editUndo);
  final exportFolder = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-622.json')
      .readAsStringSync()) as Map;
  expect(exportFolder.keys, unorderedEquals(coastline.keys));
  applyTransition(exportFolder);
  final localeChoice = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-638.json')
      .readAsStringSync()) as Map;
  expect(localeChoice.keys, unorderedEquals(editTooltip.keys));
  applyTransition(localeChoice);
  final fkSample = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-678.json')
      .readAsStringSync()) as Map;
  expect(fkSample.keys, unorderedEquals([
    'lib/core/modules/fractals/fk_random_cluster_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(fkSample);
  final formulas = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-640.json')
      .readAsStringSync()) as Map;
  expect(formulas.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(formulas);
  final frameUniforms = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-630.json')
      .readAsStringSync()) as Map;
  expect(frameUniforms.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time/builder.dart',
    'lib/core/modules/builders/shared_catalogs/shared_coefficient_attractor_builder.dart',
    'lib/core/modules/builders/shared_catalogs/shared_exact_attractor_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_gumowski_mira_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_hopalong_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_julia_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_life_like_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_lozi_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_multibrot_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_phoenix_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_residual_ca_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_sprott_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_standard_map_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_tinkerbell_catalog.dart',
    'lib/core/modules/builders/uniform_layout.dart',
    'lib/core/modules/fractals/julia_dual_module.dart',
    'lib/core/modules/fractals/julia_module.dart',
    'lib/core/modules/fractals/nova_module.dart',
    'lib/core/modules/fractals/phoenix_module.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(frameUniforms);
  final savedView = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-629.json')
      .readAsStringSync()) as Map;
  expect(savedView.keys, unorderedEquals([
    'lib/core/models/fractal_preset.dart',
    'lib/core/models/saved_view.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(savedView);
  final selfSimilarMeasure = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-673.json')
      .readAsStringSync()) as Map;
  expect(selfSimilarMeasure.keys, unorderedEquals([
    'lib/core/modules/fractals/self_similar_measure_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(selfSimilarMeasure);
  final editHint = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-624.json')
      .readAsStringSync()) as Map;
  expect(editHint.keys, unorderedEquals([
    ...editTooltip.keys,
    'lib/core/services/storage/renderer_settings_service.dart',
  ]));
  applyTransition(editHint);
  final poissonVoronoiCrossing = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-675.json')
      .readAsStringSync()) as Map;
  expect(poissonVoronoiCrossing.keys, unorderedEquals([
    'lib/core/modules/fractals/poisson_voronoi_crossing_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(poissonVoronoiCrossing);
  final tree = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-676.json')
      .readAsStringSync()) as Map;
  expect(tree.keys, unorderedEquals([
    'lib/core/modules/fractals/uniform_spanning_tree_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(tree);
  final doubleDimer = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-677.json')
      .readAsStringSync()) as Map;
  expect(doubleDimer.keys, unorderedEquals([
    'lib/core/modules/fractals/double_dimer_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(doubleDimer);
  final labels = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-641.json')
      .readAsStringSync()) as Map;
  expect(labels.keys, unorderedEquals([
    'lib/core/models/fractal_parameter.dart',
    'lib/core/models/fractal_preset.dart',
    'lib/core/modules/fractal_module.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/l10n/catalog_labels.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(labels);
  final userMessages = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-639.json')
      .readAsStringSync()) as Map;
  expect(userMessages.keys, unorderedEquals([
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(userMessages);
  // The deep input and renderer dependencies share the precision replay
  // bindings. This oracle also binds its own test outside the eleven maps.
  final zoom = jsonDecode(File(
          'migration/oracles/visual-presentation/deep-zoom-limit-551.json')
      .readAsStringSync()) as Map;
  final zoomReplay = zoom['binding_maps']['precision-replay'] as Map;
  applyTransition({
    self: zoom['module_semantics_test_binding'],
    for (final path in const [
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/controllers/input/fractal_view_input_bounds.dart',
      'lib/core/controllers/state/fractal_controller_snapshots.dart',
      'lib/core/models/deep_point.dart',
      'lib/core/models/fractal_view_state.dart',
      'lib/core/models/saved_view.dart',
      'lib/core/modules/builders/uniform_layout.dart',
      'lib/core/modules/escape_time_perturb_module.dart',
      'lib/features/renderer/policy/precision_ladder_policy.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
    ])
      path: {
        'before': zoomReplay['before'][path],
        'after': zoomReplay['after'][path],
      },
  });
  // L10N-22-664: gen-l10n imports one file per language, including
  // qualified variants in their language's file.
  final languages = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-664.json')
      .readAsStringSync()) as Map;
  expect(languages.keys, unorderedEquals([
    self,
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/l10n/app_localizations_ar.dart',
    'lib/l10n/app_localizations_bn.dart',
    'lib/l10n/app_localizations_de.dart',
    'lib/l10n/app_localizations_fa.dart',
    'lib/l10n/app_localizations_fil.dart',
    'lib/l10n/app_localizations_fr.dart',
    'lib/l10n/app_localizations_hi.dart',
    'lib/l10n/app_localizations_id.dart',
    'lib/l10n/app_localizations_it.dart',
    'lib/l10n/app_localizations_ja.dart',
    'lib/l10n/app_localizations_ko.dart',
    'lib/l10n/app_localizations_pl.dart',
    'lib/l10n/app_localizations_pt.dart',
    'lib/l10n/app_localizations_ru.dart',
    'lib/l10n/app_localizations_th.dart',
    'lib/l10n/app_localizations_tr.dart',
    'lib/l10n/app_localizations_uk.dart',
    'lib/l10n/app_localizations_ur.dart',
    'lib/l10n/app_localizations_vi.dart',
    'lib/l10n/app_localizations_zh.dart',
  ]));
  applyTransition(languages);
  final preferenceSaves = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-747.json')
      .readAsStringSync()) as Map;
  expect(preferenceSaves.keys, unorderedEquals([
    'lib/core/services/storage/renderer_settings_service.dart',
    ...languages.keys,
  ]));
  applyTransition(preferenceSaves);
  final toolbarRestore = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-748.json')
      .readAsStringSync()) as Map;
  expect(toolbarRestore.keys, unorderedEquals(preferenceSaves.keys));
  applyTransition(toolbarRestore);
  final deepZoomReports = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-deep-zoom-reports.json')
      .readAsStringSync()) as Map;
  expect(deepZoomReports.keys, unorderedEquals([
    'lib/features/catalog/data/catalog_entry.dart',
    ...languages.keys,
  ]));
  applyTransition(deepZoomReports);
  final lattice = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-762.json')
      .readAsStringSync()) as Map;
  expect(lattice.keys, unorderedEquals([
    ...languages.keys,
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/coupled_logistic_lattice.dart',
    'lib/core/modules/fractals/coupled_logistic_lattice_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart',
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
    'lib/features/renderer/policy/render_plan.dart',
  ]));
  applyTransition(lattice);
  final bakerMap = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-764.json')
      .readAsStringSync()) as Map;
  expect(bakerMap.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/baker_map_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    ...languages.keys,
  ]));
  applyTransition(bakerMap);
  final appReports = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-app-reports.json')
      .readAsStringSync()) as Map;
  expect(appReports.keys, unorderedEquals(languages.keys));
  applyTransition(appReports);
  final threeply = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-763.json')
      .readAsStringSync()) as Map;
  expect(threeply.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/families/maps_attractors.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/l10n/catalog_labels.dart',
    ...languages.keys,
  ]));
  applyTransition(threeply);
  final lazySusan = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-765.json')
      .readAsStringSync()) as Map;
  expect(lazySusan.keys, unorderedEquals([
    ...languages.keys,
    'lib/core/models/fractal_parameter.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_18_web_researched.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    'lib/l10n/catalog_labels.dart',
  ]));
  applyTransition(lazySusan);
  final henonRecurrence = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-766.json')
      .readAsStringSync()) as Map;
  expect(henonRecurrence.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/henon_recurrence.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    ...languages.keys,
  ]));
  applyTransition(henonRecurrence);
  final cubicJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-767.json')
      .readAsStringSync()) as Map;
  expect(cubicJulia.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/quaternion_julia_cubic_3d_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    ...languages.keys,
  ]));
  applyTransition(cubicJulia);
  final trajectories = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-771.json')
      .readAsStringSync()) as Map;
  expect(trajectories.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/attractor_trajectory_settings.dart',
    'lib/core/models/fractal_view_state.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/trajectory_3d_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    ...languages.keys,
  ]));
  applyTransition(trajectories);
  final lyapunov = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-770.json')
      .readAsStringSync()) as Map;
  expect(lyapunov.keys, unorderedEquals([
    ...languages.keys,
    'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
  ]));
  applyTransition(lyapunov);
  final dla3d = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-768.json')
      .readAsStringSync()) as Map;
  expect(dla3d.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/dla_3d_module.dart',
    'lib/core/modules/module_registry.dart',
    'lib/features/catalog/data/catalog_repository.dart',
    ...languages.keys,
  ]));
  applyTransition(dla3d);
  final mengerSection = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-769.json')
      .readAsStringSync()) as Map;
  expect(mengerSection.keys, unorderedEquals([
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
    'lib/core/modules/fractal_mathematics.dart',
    ...languages.keys,
  ]));
  applyTransition(mengerSection);
  final ifsCurveFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-778.json')
      .readAsStringSync()) as Map;
  expect(ifsCurveFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
    self,
  ]));
  applyTransition(ifsCurveFraming);
  final ifsSetFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-777.json')
      .readAsStringSync()) as Map;
  expect(ifsSetFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
    'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
    self,
  ]));
  applyTransition(ifsSetFraming);
  final defaultViewFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-779.json')
      .readAsStringSync()) as Map;
  expect(defaultViewFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
    'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    'lib/core/modules/builders/shared_catalogs/shared_direct_transcendental_catalog.dart',
    self,
  ]));
  applyTransition(defaultViewFraming);
  final lifeLikeExplore = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-781.json')
      .readAsStringSync()) as Map;
  expect(lifeLikeExplore.keys, unorderedEquals([
    'lib/features/catalog/data/catalog_repository.dart',
    self,
  ]));
  applyTransition(lifeLikeExplore);
  final celticSeventh = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-785.json')
      .readAsStringSync()) as Map;
  expect(celticSeventh.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(celticSeventh);
  final celticFifth = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-784.json')
      .readAsStringSync()) as Map;
  expect(celticFifth.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(celticFifth);
  final heartJuliaFrame = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-786.json')
      .readAsStringSync()) as Map;
  expect(heartJuliaFrame.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(heartJuliaFrame);
  final celticSixJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-790.json')
      .readAsStringSync()) as Map;
  expect(celticSixJulia.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(celticSixJulia);
  final foldedSpace = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-789.json')
      .readAsStringSync()) as Map;
  expect(foldedSpace.keys, unorderedEquals([
    'lib/core/modules/fractals/mandelbox_module.dart',
    self,
  ]));
  applyTransition(foldedSpace);
  final tricornSixJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-792.json')
      .readAsStringSync()) as Map;
  expect(tricornSixJulia.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(tricornSixJulia);
  final magnetTwoJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-793.json')
      .readAsStringSync()) as Map;
  expect(magnetTwoJulia.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(magnetTwoJulia);
  final inverseFifth = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-800.json')
      .readAsStringSync()) as Map;
  expect(inverseFifth.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/fractal_view_state.dart',
    'lib/core/modules/builders/shared_catalogs/shared_multibrot_catalog.dart',
    self,
  ]));
  applyTransition(inverseFifth);
  final fibonacciWordFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-835.json')
      .readAsStringSync()) as Map;
  expect(fibonacciWordFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
    self,
  ]));
  applyTransition(fibonacciWordFraming);
  final magnetOneJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-801.json')
      .readAsStringSync()) as Map;
  expect(magnetOneJulia.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(magnetOneJulia);
  final secZSquared = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-796.json')
      .readAsStringSync()) as Map;
  expect(secZSquared.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(secZSquared);
  final sierpinskiPentagonFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-836.json')
      .readAsStringSync()) as Map;
  expect(sierpinskiPentagonFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
    self,
  ]));
  applyTransition(sierpinskiPentagonFraming);
  final tentMapFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-837.json')
      .readAsStringSync()) as Map;
  expect(tentMapFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
    self,
  ]));
  applyTransition(tentMapFraming);
  final deltoidFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-798.json')
      .readAsStringSync()) as Map;
  expect(deltoidFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
    self,
  ]));
  applyTransition(deltoidFraming);
  final druidFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-807.json')
      .readAsStringSync()) as Map;
  expect(druidFraming.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(druidFraming);
  final multijuliaFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-809.json')
      .readAsStringSync()) as Map;
  expect(multijuliaFraming.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(multijuliaFraming);
  final phoenixJuliaFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-808.json')
      .readAsStringSync()) as Map;
  expect(phoenixJuliaFraming.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
    'test/migration/module_semantics_oracle_test.dart',
  ]));
  applyTransition(phoenixJuliaFraming);
  final basilicaFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-810.json')
      .readAsStringSync()) as Map;
  expect(basilicaFraming.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(basilicaFraming);
  final buffaloSixFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-813.json')
      .readAsStringSync()) as Map;
  expect(buffaloSixFraming.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(buffaloSixFraming);
  final magnetTypeOneFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-814.json')
      .readAsStringSync()) as Map;
  expect(magnetTypeOneFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
    self,
  ]));
  applyTransition(magnetTypeOneFraming);
  final burningSixJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-815.json')
      .readAsStringSync()) as Map;
  expect(burningSixJulia.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    self,
  ]));
  applyTransition(burningSixJulia);
  final multirotPlanesFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-816.json')
      .readAsStringSync()) as Map;
  expect(multirotPlanesFraming.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_32_planar_slices.dart',
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(multirotPlanesFraming);
  final chebyshevJuliaBands = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-839.json')
      .readAsStringSync()) as Map;
  expect(chebyshevJuliaBands.keys, unorderedEquals([
    'lib/core/modules/builders/shared_catalogs/shared_julia_catalog.dart',
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(chebyshevJuliaBands);
  final chenDadrasTrajectories = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-840.json')
      .readAsStringSync()) as Map;
  expect(chenDadrasTrajectories.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/attractor_trajectory_settings.dart',
    'lib/core/modules/builders/escape_time/builder.dart',
    'lib/core/modules/builders/shared_catalogs/shared_exact_attractor_catalog.dart',
    'lib/core/modules/fractal_mathematics.dart',
    self,
  ]));
  applyTransition(chenDadrasTrajectories);
  final boualiTrajectory = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-886.json')
      .readAsStringSync()) as Map;
  expect(boualiTrajectory.keys, unorderedEquals([
    'lib/core/models/attractor_trajectory_settings.dart',
    'lib/core/modules/builders/escape_time/builder.dart',
    'lib/core/modules/builders/escape_time_catalog/families/maps_attractors.dart',
    'lib/core/modules/fractal_mathematics.dart',
    self,
  ]));
  applyTransition(boualiTrajectory);
  final looper = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-926.json')
      .readAsStringSync()) as Map;
  expect(looper.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    ...editTooltip.keys,
  ]));
  applyTransition(looper);
  final aboutSourceCode = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-934.json')
      .readAsStringSync()) as Map;
  expect(aboutSourceCode.keys, unorderedEquals(languages.keys));
  applyTransition(aboutSourceCode);
  final gallery3dFormulas = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-944.json')
      .readAsStringSync()) as Map;
  expect(gallery3dFormulas.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    ...languages.keys,
  ]));
  applyTransition(gallery3dFormulas);
  final galleryAttractors = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-945.json')
      .readAsStringSync()) as Map;
  expect(galleryAttractors.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    ...languages.keys,
  ]));
  applyTransition(galleryAttractors);
  final galleryRootFinding = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-946.json')
      .readAsStringSync()) as Map;
  expect(galleryRootFinding.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    ...languages.keys,
  ]));
  applyTransition(galleryRootFinding);
  final galleryCellular = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-947.json')
      .readAsStringSync()) as Map;
  expect(galleryCellular.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    ...languages.keys,
  ]));
  applyTransition(galleryCellular);
  final galleryGeometry = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-948.json')
      .readAsStringSync()) as Map;
  expect(galleryGeometry.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    ...languages.keys,
  ]));
  applyTransition(galleryGeometry);
  final batchRestore = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-991.json')
      .readAsStringSync()) as Map;
  expect(batchRestore.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    self,
  ]));
  applyTransition(batchRestore);
  final editGlide = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1019.json')
      .readAsStringSync()) as Map;
  expect(editGlide.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/input/looper_camera_sampler.dart',
    self,
  ]));
  applyTransition(editGlide);
  final randomRange = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1021.json')
      .readAsStringSync()) as Map;
  expect(randomRange.keys, unorderedEquals([
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    'lib/core/models/fractal_parameter.dart',
    'lib/core/modules/builders/escape_time_catalog.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_1.dart',
    self,
  ]));
  applyTransition(randomRange);
  final shipTricorn = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1022.json')
      .readAsStringSync()) as Map;
  expect(shipTricorn.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog.dart',
    'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_1.dart',
    'lib/core/modules/builders/shared_catalogs/shared_escape_power_catalog.dart',
    self,
  ]));
  applyTransition(shipTricorn);
  final choiceGlide = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1020.json')
      .readAsStringSync()) as Map;
  expect(choiceGlide.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    self,
  ]));
  applyTransition(choiceGlide);
  final threeDRange = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1024.json')
      .readAsStringSync()) as Map;
  expect(threeDRange.keys, unorderedEquals([
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
    'lib/core/modules/common_params.dart',
    'lib/core/modules/fractals/quaternion_julia_cubic_3d_module.dart',
    'lib/core/modules/fractals/recursive_sine_sphere_module.dart',
    self,
  ]));
  applyTransition(threeDRange);
  final artStochastic = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1023.json')
      .readAsStringSync()) as Map;
  expect(artStochastic.keys, unorderedEquals([
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
    'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_20_next_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_24_eighth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_30_high_impact_visuals.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_33_fractal_art_gallery.dart',
    'lib/core/modules/builders/shared_catalogs/shared_julia_catalog.dart',
    self,
  ]));
  applyTransition(artStochastic);
  final cellularSpiral = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1026.json')
      .readAsStringSync()) as Map;
  expect(cellularSpiral.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
    'lib/core/modules/builders/shared_catalogs/shared_residual_ca_catalog.dart',
    'lib/core/modules/fractals/sacks_spiral_module.dart',
    self,
  ]));
  applyTransition(cellularSpiral);
  final threeDEditDraws = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1025.json')
      .readAsStringSync()) as Map;
  expect(threeDEditDraws.keys, unorderedEquals([
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
    'lib/core/modules/builders/raymarched_3d/fractal_sculpture_gallery.dart',
    'lib/core/modules/common_params.dart',
    self,
  ]));
  applyTransition(threeDEditDraws);
  final curveTiling = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1027.json')
      .readAsStringSync()) as Map;
  expect(curveTiling.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog.dart',
    'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
    'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_25_ninth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_26_tenth_wave_research.dart',
    'lib/core/modules/builders/shared_catalogs/shared_exact_escape_catalog.dart',
    'lib/core/modules/builders/shared_catalogs/shared_number_theory_catalog.dart',
    self,
  ]));
  applyTransition(curveTiling);
  final escapeEdit = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1028.json')
      .readAsStringSync()) as Map;
  expect(escapeEdit.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time/builder.dart',
    'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_24_eighth_wave_research.dart',
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
    'lib/core/modules/common_params.dart',
    self,
  ]));
  applyTransition(escapeEdit);
  final mainSourceDrift = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1061.json')
      .readAsStringSync()) as Map;
  expect(mainSourceDrift.keys, unorderedEquals([
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_ar.dart',
    'lib/l10n/app_localizations_bn.dart',
    'lib/l10n/app_localizations_de.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/l10n/app_localizations_fa.dart',
    'lib/l10n/app_localizations_fil.dart',
    'lib/l10n/app_localizations_fr.dart',
    'lib/l10n/app_localizations_hi.dart',
    'lib/l10n/app_localizations_id.dart',
    'lib/l10n/app_localizations_it.dart',
    'lib/l10n/app_localizations_ja.dart',
    'lib/l10n/app_localizations_ko.dart',
    'lib/l10n/app_localizations_pl.dart',
    'lib/l10n/app_localizations_pt.dart',
    'lib/l10n/app_localizations_ru.dart',
    'lib/l10n/app_localizations_th.dart',
    'lib/l10n/app_localizations_tr.dart',
    'lib/l10n/app_localizations_uk.dart',
    'lib/l10n/app_localizations_ur.dart',
    'lib/l10n/app_localizations_vi.dart',
    'lib/l10n/app_localizations_zh.dart',
    self,
  ]));
  applyTransition(mainSourceDrift);
  final gyroidEchoOrbit = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1048.json')
      .readAsStringSync()) as Map;
  expect(gyroidEchoOrbit.keys, unorderedEquals([
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
    'lib/core/modules/fractal_module.dart',
    self,
  ]));
  applyTransition(gyroidEchoOrbit);
  final branchingTree = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1049.json')
      .readAsStringSync()) as Map;
  expect(branchingTree.keys, unorderedEquals([
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    self,
  ]));
  applyTransition(branchingTree);
  final newtonZ5 = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1051.json')
      .readAsStringSync()) as Map;
  expect(newtonZ5.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time/builder.dart',
    self,
  ]));
  applyTransition(newtonZ5);
  final expZSquaredFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1050.json')
      .readAsStringSync()) as Map;
  expect(expZSquaredFraming.keys, unorderedEquals([
    'lib/core/modules/builders/shared_catalogs/shared_escape_expression_catalog.dart',
    self,
  ]));
  applyTransition(expZSquaredFraming);
  final juliaDeRandomize = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1053.json')
      .readAsStringSync()) as Map;
  expect(juliaDeRandomize.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    self,
  ]));
  applyTransition(juliaDeRandomize);
  final elliptic = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1052.json')
      .readAsStringSync()) as Map;
  expect(elliptic.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/shared_catalogs/shared_exact_escape_catalog.dart',
    self,
  ]));
  applyTransition(elliptic);
  final cosPlusOneFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1055.json')
      .readAsStringSync()) as Map;
  expect(cosPlusOneFraming.keys, unorderedEquals([
    'lib/core/modules/builders/shared_catalogs/shared_escape_expression_catalog.dart',
    self,
  ]));
  applyTransition(cosPlusOneFraming);
  final juliaDeZoom = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1054.json')
      .readAsStringSync()) as Map;
  expect(juliaDeZoom.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/modules/builders/escape_time/builder.dart',
    self,
  ]));
  applyTransition(juliaDeZoom);
  final tangentFraming = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1056.json')
      .readAsStringSync()) as Map;
  expect(tangentFraming.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/families/trigonometric.dart',
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
    self,
  ]));
  applyTransition(tangentFraming);
  final viewerPanel = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1096.json')
      .readAsStringSync()) as Map;
  expect(viewerPanel.keys, unorderedEquals([
    ...languages.keys,
    'test/migration/support/module_semantics_oracle.dart',
  ]));
  applyTransition(viewerPanel);
  final logPolarZoom = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1057.json')
      .readAsStringSync()) as Map;
  expect(logPolarZoom.keys, unorderedEquals([
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    self,
  ]));
  applyTransition(logPolarZoom);
  final tricornEightJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1058.json')
      .readAsStringSync()) as Map;
  expect(tricornEightJulia.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    self,
  ]));
  applyTransition(tricornEightJulia);
  final viewerShare = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1075.json')
      .readAsStringSync()) as Map;
  expect(viewerShare.keys, unorderedEquals([
    ...languages.keys,
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/core/models/export_options.dart',
  ]));
  applyTransition(viewerShare);
  final directViewerTools = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1076.json')
      .readAsStringSync()) as Map;
  expect(directViewerTools.keys, unorderedEquals([
    ...languages.keys,
    'lib/core/services/storage/renderer_settings_service.dart',
  ]));
  applyTransition(directViewerTools);
  final panelAndZoom = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-142.json')
      .readAsStringSync()) as Map;
  expect(panelAndZoom.keys, unorderedEquals([
    ...directViewerTools.keys,
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/deep_point.dart',
    'lib/core/models/export_options.dart',
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
  ]));
  applyTransition(panelAndZoom);
  final fixedCameraEdit = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-edit-camera.json')
      .readAsStringSync()) as Map;
  expect(fixedCameraEdit.keys, unorderedEquals([
    self,
    'lib/core/controllers/fractal_controller.dart',
  ]));
  applyTransition(fixedCameraEdit);
  final perpendicular = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1120.json')
      .readAsStringSync()) as Map;
  expect(perpendicular.keys, unorderedEquals([
    self,
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
  ]));
  applyTransition(perpendicular);
  final simonbrot = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1121.json')
      .readAsStringSync()) as Map;
  expect(simonbrot.keys, unorderedEquals([
    'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
    'lib/l10n/catalog_labels.dart',
    self,
  ]));
  applyTransition(simonbrot);
  final catalogFamilies = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1123.json')
      .readAsStringSync()) as Map;
  expect(catalogFamilies.keys, unorderedEquals([
    'lib/core/modules/fractal_mathematics.dart',
    'lib/l10n/catalog_labels.dart',
    ...languages.keys,
  ]));
  applyTransition(catalogFamilies);
  final elementaryCa = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1122.json')
      .readAsStringSync()) as Map;
  expect(elementaryCa.keys, unorderedEquals([
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/modules/fractal_mathematics.dart',
    'lib/core/modules/fractals/coupled_logistic_lattice.dart',
    'lib/core/modules/fractals/elementary_ca.dart',
    'lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart',
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
    'lib/features/renderer/policy/backend_policy.dart',
    'lib/features/renderer/policy/render_plan.dart',
    ...languages.keys,
  ]));
  applyTransition(elementaryCa);
  final visibleRules = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-visible-rules.json')
      .readAsStringSync()) as Map;
  expect(visibleRules.keys, unorderedEquals([
    self,
    'lib/core/controllers/params/fractal_param_randomizer.dart',
  ]));
  applyTransition(visibleRules);
  final traceBands =
      jsonDecode(
            File(
              'migration/oracles/module-semantics-source-transition-1145.json',
            ).readAsStringSync(),
          )
          as Map;
  expect(
    traceBands.keys,
    unorderedEquals([
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/modules/builders/escape_time/builder.dart',
      'lib/core/modules/builders/shared_catalogs/shared_exact_attractor_catalog.dart',
      'lib/core/modules/common_params.dart',
      'lib/core/modules/fractals/trajectory_3d_module.dart',
      ...languages.keys,
    ]),
  );
  applyTransition(traceBands);
  final editRanges =
      jsonDecode(
            File(
              'migration/oracles/module-semantics-source-transition-1146.json',
            ).readAsStringSync(),
          )
          as Map;
  expect(
    editRanges.keys,
    unorderedEquals([
      self,
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/controllers/params/fractal_param_randomizer.dart',
    ]),
  );
  applyTransition(editRanges);
  final catalogDeepZoom = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1170.json')
      .readAsStringSync()) as Map;
  expect(catalogDeepZoom.keys, unorderedEquals(languages.keys));
  applyTransition(catalogDeepZoom);
  final scaledPerturbation = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1166.json')
      .readAsStringSync()) as Map;
  expect(scaledPerturbation.keys, unorderedEquals([
    self,
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/services/rendering/deep_reference_orbit.dart',
    'lib/core/services/rendering/perturb_orbit_texture.dart',
  ]));
  applyTransition(scaledPerturbation);
  final deepViewer = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1167.json')
      .readAsStringSync()) as Map;
  expect(deepViewer.keys, unorderedEquals([
    self,
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/models/saved_view.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
  ]));
  applyTransition(deepViewer);
  final deepFamilies = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1168.json')
      .readAsStringSync()) as Map;
  expect(deepFamilies.keys, unorderedEquals([
    self,
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/services/rendering/deep_reference_orbit.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
  ]));
  applyTransition(deepFamilies);
  final extraJulia = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1171.json')
      .readAsStringSync()) as Map;
  expect(extraJulia.keys, unorderedEquals([
    self,
    'lib/core/modules/escape_time_perturb_module.dart',
  ]));
  applyTransition(extraJulia);
  final juliaOcean = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1184.json')
      .readAsStringSync()) as Map;
  expect(juliaOcean.keys, unorderedEquals(extraJulia.keys));
  applyTransition(juliaOcean);
  final integerPowers = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1172.json')
      .readAsStringSync()) as Map;
  expect(integerPowers.keys, unorderedEquals([
    self,
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/services/rendering/deep_reference_orbit.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
  ]));
  applyTransition(integerPowers);
  final optionCopy = jsonDecode(File(
          'migration/oracles/module-semantics-source-transition-1196.json')
      .readAsStringSync()) as Map;
  expect(optionCopy.keys, unorderedEquals([
    self,
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_de.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/l10n/app_localizations_pt.dart',
  ]));
  applyTransition(optionCopy);
  expect(fresh['source_bindings'], expectedBindings,
      reason: 'module-semantics source bindings changed; verify the current '
          'sources against the recorded transitions.');
  // A partial Burning Ship preset and the two following iteration edits now
  // keep the pre-#586 opening palette. Check these cells before comparing the
  // rest of the capture to the unchanged Edit randomization receipt.
  final normalized = jsonDecode(jsonEncode(fresh)) as Map;
  final ship = (normalized['scenarios'] as List).cast<Map>().singleWhere(
      (scenario) => scenario['id'] == 'burning_ship/session');
  for (final step in (ship['steps'] as List).getRange(10, 13)) {
    final params = step['state']['params'] as Map;
    expect(params['colorScheme'], 1);
    params['colorScheme'] = 0;
  }
  final current = canonicalJson({...normalized, 'source_bindings': bindings});
  expect(sha256.convert(utf8.encode(current)).toString(), edit['runtime_sha256'],
      reason: 'Fresh canonical Dart output differs from the accepted Edit '
          'randomization transition. Review a new scratch export.');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('ordered module semantics are deterministic and current-source bound',
      () async {
    final file = File('migration/oracles/module-semantics.json');
    final before = file.existsSync() ? file.readAsStringSync() : null;
    final actual = await buildModuleSemanticsOracle();
    final canonical = canonicalJson(actual);
    expect(canonicalJson(await buildModuleSemanticsOracle()), canonical);
    final decoded = jsonDecode(canonical) as Map;
    expect(decoded, actual,
        reason: 'Capture only finite JSON values and preserve decimal strings');
    expect(decoded['runtime'], containsPair('dart', '3.13.7'));
    expect(decoded['runtime'], containsPair('flutter', '3.47.9'));
    expect(decoded['source_bindings'],
        contains('lib/core/controllers/fractal_controller.dart'));

    final scenarios = {
      for (final scenario in (decoded['scenarios'] as List).cast<Map>())
        scenario['id']: (scenario['steps'] as List).cast<Map>(),
    };
    Map firstState(String scenario, String op) =>
        scenarios[scenario]!.firstWhere((step) => step['op'] == op)['state']
            as Map;

    expect(
        scenarios.keys,
        unorderedEquals([
          for (final id in [
            'mandelbulb',
            'quaternion_julia_3d',
            'gaussian_prime_lattice',
            'burning_ship'
          ]) ...['$id/session', '$id/number-wall'],
          for (final id in burningShipDegrees.keys) 'burning_ship/alias/$id',
        ]));
    for (final entry in scenarios.entries) {
      expect(entry.value.map((step) => step['seq']),
          orderedEquals(List.generate(entry.value.length, (i) => i)),
          reason: '${entry.key} step order');
      for (final step in entry.value) {
        expect(
            (step['state'] as Map).keys,
            containsAll([
              'module',
              'params',
              'view',
              'transparentBackground',
              'rotationLocked',
              'effects',
              'kaleidoscope',
              'morph',
              'numberWall',
            ]));
      }
    }

    for (final id in [
      'mandelbulb',
      'quaternion_julia_3d',
      'gaussian_prime_lattice',
      'burning_ship',
    ]) {
      final steps = scenarios['$id/session']!;
      final index = steps.indexWhere((step) => step['op'] == 'applyPreset');
      final beforePreset = steps[index - 1]['state'] as Map;
      final full = steps[index];
      final partial = steps[index + 1];
      expect(full['state']['view'], isNot(beforePreset['view']), reason: id);
      expect(full['state']['params']['iterations'],
          isNot(beforePreset['params']['iterations']),
          reason: id);
      expect(full['state']['view'], full['input']['view'], reason: id);
      expect(full['state']['params'], full['input']['params'], reason: id);
      expect(partial['state']['params']['colorScheme'],
          id == 'burning_ship'
              ? 1
              : retainedDefaultPreset(id).params['colorScheme'],
          reason: id);
      expect(partial['state']['params']['colorScheme'],
          isNot(full['state']['params']['colorScheme']),
          reason: id);
    }

    final live = ModuleRegistry();
    for (final id in ['mandelbulb', 'burning_ship']) {
      final retained = retainedBaselineRecord('presets', id)['default'] as Map;
      final selected = firstState('$id/session', 'selectModule');
      expect(selected['view'], retained['view'], reason: '$id retained view');
      expect(selected['params'], retained['params'],
          reason: '$id retained params');
      final current = live.byId(id).defaultPreset.toJson();
      expect(selected['view'], isNot(current['view']),
          reason: '$id live drift');
      if (id == 'burning_ship') {
        expect(selected['params'], isNot(current['params']),
            reason: '$id live palette and iterations differ');
      }
      expect(
          firstState('$id/session', 'resetSession')['view'], retained['view']);
    }
    final bulb = scenarios['mandelbulb/session']!;
    final randomizations =
        bulb.where((step) => step['op'] == 'randomizeParams');
    expect(randomizations.map((step) => step['input']['seed']), [0, 1, 42]);
    expect(randomizations.map((step) => step['state']['params']['fractalType']),
        everyElement(1));
    expect(
        firstState('quaternion_julia_3d/session', 'selectModule')[
            'horizontalOrbitSign'],
        1.0);
    expect(firstState('burning_ship/number-wall', 'loadState')['numberWall'],
        {'pending': false, 'status': 'verifiedPrime'});
    expect(
        firstState('burning_ship/number-wall', 'loadState')['params']['prime'],
        isA<String>().having((value) => value, 'exact decimal', '97'));

    expect(burningShipDegrees, hasLength(13));
    for (final MapEntry(key: id, value: degree) in burningShipDegrees.entries) {
      final steps = scenarios['burning_ship/alias/$id']!;
      final aliasSteps = steps.skip(1).toList(); // retained Mandelbrot start
      expect(aliasSteps.map((step) => step['op']),
          ['selectModule', 'loadState', 'loadState', 'applyPreset'],
          reason: id);
      expect(aliasSteps.map((step) => step['input']['moduleId']),
          everyElement(id));
      expect(aliasSteps.map((step) => step['state']['module']),
          everyElement('burning_ship'));
      expect(aliasSteps.map((step) => step['state']['params']['power']),
          [degree, degree, 13.25, degree]);
      final flip = RegExp(r'^burning_ship_power[4-7]$').hasMatch(id);
      expect(aliasSteps.skip(1).map((step) => step['state']['view']['panY']),
          everyElement(flip ? -0.375 : 0.375));
      expect(aliasSteps.last['state']['params']['colorScheme'], 0,
          reason: '$id partial preset palette fallback');
    }

    expect(() => exportModuleSemanticsOracle(actual, 'relative'),
        throwsArgumentError);
    expect(() => exportModuleSemanticsOracle(actual, Directory.current.path),
        throwsArgumentError);
    exportModuleSemanticsOracle(actual, moduleSemanticsOutput);
    // Permit bootstrapping only via the explicit scratch export. An existing
    // artifact is checked even when exporting a candidate for review.
    if (before != null) {
      _verifyCommitted(before, actual);
      final mutation = jsonDecode(canonical) as Map<String, Object?>;
      final scenarios = mutation['scenarios'] as List;
      scenarios[0]['steps'][0]['state']['view']['zoom'] = -123;
      expect(() => _verifyCommitted(before, mutation),
          throwsA(isA<TestFailure>()));
    } else {
      expect(moduleSemanticsOutput, isNotEmpty,
          reason: 'Missing $file; review a scratch export before promotion.');
    }
    expect(file.existsSync() ? file.readAsStringSync() : null, before);
  });
}
