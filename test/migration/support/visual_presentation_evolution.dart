import 'dart:convert';
import 'dart:io';

// Existing locked test dependencies.
// ignore: depend_on_referenced_packages
import 'package:collection/collection.dart';
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart';
import 'package:yaml/yaml.dart';

import 'baseline_inventory.dart' show baselineNames, canonicalJson;

const visualStageRoot = 'migration/oracles/visual-presentation';
const visualPilotIds = [
  'mandelbrot',
  'burning_ship',
  'newton_z3',
  'mandelbulb',
  'mandelbox',
];
const visualFixture = 'test/shaders/sculptural_surface_fixture.frag';
const visualProofTask = 'VISUAL-RICHNESS-PROOF';
const visualSurfaceTask = 'VISUAL-RICHNESS-SCULPTURAL-SURFACE';
const visualDefaultsTask = 'VISUAL-RICHNESS-CURATED-DEFAULTS';
const mandelbrotPaletteTask = 'VISUAL-RICHNESS-MANDELBROT-PALETTE-578';
// Only Mandelbrot's palette defaults and the live oracle cells they drive.
const _mandelbrotPaletteDeltaHash =
    '77db820fdaa9dc0ca52b0a6cafc16c0f6aad644b3e4fec99d26da3b023ea2ab7';
const editRandomizeTask = 'VISUAL-RICHNESS-EDIT-RANDOMIZE-602';
// Pin the approved Dart randomization and interpolation changes without
// rewriting the historical fixtures consumed by the Rust parity tests.
const _editRandomizeDeltaHash = '11e30ad97fbe580127d340e1a7e508fa3a81161395c71237801f1e449ea3e335';
const editGlideTask = 'VISUAL-RICHNESS-EDIT-GLIDE-1019';
const _editGlideDeltaHash =
    '7e392f51f8b399a9b3bfc7dffcf763fcbe62943b46507ad0fc2810d14e8cea7f';
const _editGlidePaths = [
  'lib/core/controllers/fractal_controller.dart',
  'lib/features/history/history_provider.dart',
  'lib/features/looper/looper_controller.dart',
  'lib/features/viewer/fractal_viewer_screen.dart',
  'test/migration/param_interpolation_oracle_test.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
const randomRangeTask = 'VISUAL-RICHNESS-RANDOM-RANGE-1021';
const shipTricornRangeTask = 'VISUAL-RICHNESS-SHIP-TRICORN-1022';
const threeDRangeTask = 'VISUAL-RICHNESS-3D-RANGES-1024';
const artStochasticRangeTask = 'VISUAL-RICHNESS-ART-STOCHASTIC-RANGE-1023';
const cellularSpiralTask = 'VISUAL-RICHNESS-CELLULAR-SPIRAL-1026';
const threeDEditDrawsTask = 'VISUAL-RICHNESS-3D-EDIT-DRAWS-1025';
const curveTilingRangeTask = 'VISUAL-RICHNESS-CURVE-TILING-RANGE-1027';
const escapeEditTask = 'VISUAL-RICHNESS-ESCAPE-EDIT-1028';
const tricornEightJuliaTask = 'VISUAL-RICHNESS-TRICORN-EIGHT-JULIA-1058';
const _randomRangeDeltaHashes = {
  tricornEightJuliaTask:
      '1fa623d64af48deb0eee77c4136f50db24ede8142e21d9963011c3777ea37dcd',
  escapeEditTask:
      '57dd9e640d677fdfa7254ef877a0f1bfc62aefd41d22efc22943306c17815161',
  cellularSpiralTask:
      'b74d961bd261e574c6777126c232c61c772ad25254e359ec07dc28890911e086',
  threeDRangeTask:
      '97f936105f4cf04f3736dfed63c8c60f0cac1ebffa2f65a5588ac500aafbc28b',
  randomRangeTask:
      '26aca6b04d479cae48471e90453ae7b5856a419ec4eb7222e070b12350c5a341',
  shipTricornRangeTask:
      '854d309b730e691cb649efab6b617406d0953b32cdd39d8c1855fe683b015e7f',
  artStochasticRangeTask:
      '65188219d0f32ad1ddc886ba8b9d908b19367680d270e877d92cb3a2e8435b0d',
  threeDEditDrawsTask:
      '3f31c123ad3a6547a71d487923ff6f48b22e90fa90553a0ba70e61f88ff1f331',
  curveTilingRangeTask:
      'f7e6d80fb35038bc392df93b2ce7a2880809c56e3b1770203b6a9e48039b0850',
};
const editChoiceGlideTask = 'VISUAL-RICHNESS-EDIT-CHOICE-GLIDE-1020';
// Choices switch on the first tick; draw-less types keep their value.
const _editChoiceGlideDeltaHash =
    '19d98b1fea584d04585c9071175be2d8949f48551287e5b510bf750191de5ee0';
const startHerePaletteTask = 'VISUAL-RICHNESS-START-HERE-PALETTE-586';
// Pin just the approved palette and replay leaves; retain all original fixtures.
const _startHerePaletteDeltaHash =
    'a584d89231fa2b71b367dc65a6810c29aa33ac5f17fec26bc360373f03da8552';
const shaderCacheRecoveryTask = 'SHADER-CACHE-RECOVERY-01';
const viewerExportStateTask = 'VIEWER-EXPORT-STATE-01';
const presetBatchExportTask = 'PRESET-BATCH-EXPORT-26';
const viewerExportIntegrationTask = 'PR24-VIEWER-EXPORT-INTEGRATION';
const phoneSliderTask = 'PHONE-SINGLE-SLIDER-32';
const directEditControlsTask = 'DIRECT-EDIT-CONTROLS-31';
const overlayHitTargetsTask = 'OVERLAY-HIT-TARGETS-34';
const startupDeepLinksTask = 'STARTUP-DEEP-LINKS-51';
const cpuRenderParamsTask = 'CPU-RENDER-PARAMS-57';
const stateMachineFixesTask = 'STATE-MACHINE-FIXES-49-60';
const catalogAdditionSupportTask = 'CATALOG-ADDITION-SUPPORT-63';
const recamanArcsTask = 'RECAMAN-ARCS-64';
const zetaCriticalStripTask = 'ZETA-CRITICAL-STRIP-65';
const juliaUniformOrderTask = 'JULIA-UNIFORM-ORDER-71';
const escapeTimeUniformDefaultsTask = 'ESCAPE-TIME-UNIFORM-DEFAULTS-72';
const mandelbrotDf2Task = 'MANDELBROT-DF2-73';
const mandelbrotPerturbationTask = 'DEEP-ZOOM-001-MANDELBROT-ROUTE';
const juliaDeDeepZoomTask = 'JULIA-DE-DEEP-ZOOM-1054';
const newtonZ5DeepZoomTask = 'NEWTON-Z5-DEEP-ZOOM-1051';
const integerPowersTask = 'DEEP-ZOOM-002-INTEGER-POWERS';
// Fifteen opening ceilings and four unanchored samples per power.
const _integerPowersDeltaHash =
    '807c7a4fb5a7323bf498fc2bb2a605a04df16d552dd609dab6f7398b32eefc6a';
const extraJuliaTask = 'DEEP-ZOOM-002-JULIA-EXTRA';
// 25 unanchored ceilings and four perturbation samples per opening.
const _extraJuliaDeltaHash =
    'b60265d0272e93ecb8313f1d921d6afd518b2dfba7fd8c2e49575af010e8c88b';
const scaledPerturbationTask = 'DEEP-ZOOM-002-SCALE';
const deepZoomPerturbationTask = 'DEEP-ZOOM-001-PERTURBATION-CORE';
const _perturbationShader = 'shaders/escape_time_family/core/escape_time_perturb_gpu.frag';
const _referenceOrbitWorker = 'lib/core/services/rendering/deep_reference_orbit.dart';
const latticeTask = 'COUPLED-LOGISTIC-LATTICE-762';
const lyapunovTask = 'LYAPUNOV-SEQUENCES-770';
const _lyapunovShader = 'shaders/lyapunov_and_stability/lyapunov_gpu.frag';
const lazySusanTask = 'LAZY-SUSAN-FLAME-765';
const _flameShader = 'shaders/escape_time_family/geometry_and_ifs/fractal_flame_gpu.frag';
const langtonAntTask = 'LANGTON-ANT-96';
const langtonAntPlaybackTask = 'LANGTON-ANT-97';
const ulamSpiralTask = 'ULAM-SPIRAL-111';
const pascalUlamPrimesTask = 'PASCAL-ULAM-PRIMES-112';
const sacksSpiralTask = 'SACKS-SPIRAL-113';
const webReloadCrashGuardTask = 'WEB-RELOAD-CRASH-GUARD-131';
const offsetDefaultViewsTask = 'OFFSET-DEFAULT-VIEWS-139';
const offsetDefaultViewsPaths = [
  'lib/core/controllers/fractal_controller.dart',
  'lib/core/modules/builders/escape_time/builder.dart',
  'lib/core/modules/builders/escape_time_catalog/families/convergent_root_finding.dart',
  'lib/core/modules/builders/escape_time_catalog/research_batches/batch_25_ninth_wave_research.dart',
  'shaders/number_theory/bessel_zero_field_gpu.frag',
  'shaders/root_finding/zeta_newton_gpu.frag',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the two Default/Classic pan translations and Zeta's framing zoom.
const _offsetDefaultViewsDeltaHash =
    'd5f4901e07fd089af1b807b53e430b72fb319997d4f0d043d342fbedf5b21819';
const keepUnreadableEntriesTask = 'KEEP-UNREADABLE-ENTRIES-144';
const deadModulesTask = 'DEAD-MODULES-147';
const deadModulesPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
  'lib/core/modules/fractals/mandelbulb_module.dart',
  'lib/core/modules/module_registry.dart',
  'lib/features/catalog/data/catalog_repository.dart',
  'lib/features/looper/looper_sheet.dart',
  'pubspec.lock',
  'pubspec.yaml',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// The deleted one-line re-export of app_bottom_sheet.dart. Only the full
// viewer (physical-events) reached it, through looper_sheet.dart.
const deadModulesRemovedPath = 'lib/shared/widgets/app_sheet_scaffold.dart';
const deadModulesRemovedDependency =
    '  permission_handler_platform_interface: ^4.2.3\n';
const cpuFallbackFramingTask = 'CPU-FALLBACK-FRAMING-150';
const cpuRefineAfterChangeTask = 'CPU-REFINE-AFTER-CHANGE-149';
const cpuRefineAfterChangePaths = [
  'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// The CPU renderer no longer imports the convergence detector, so the two
// maps that follow the renderer's import graph no longer reach it.
const cpuRefineAfterChangeRemovedPath =
    'lib/features/renderer/validation/convergence_detector.dart';
const attractorTrajectoryPanTask = 'ATTRACTOR-TRAJECTORY-PAN-151';
const shareLinkTrajectoryTask = 'SHARE-LINK-TRAJECTORY-238';
const compactShareLinksTask = 'COMPACT-SHARE-LINKS-241';
const shareLinkCameraLoopTask = 'SHARE-LINK-CAMERA-LOOP-242';

/// Policy for one source-only stage; exceptions name exact keys per collector.
class MaintenanceStage {
  const MaintenanceStage(
    this.task,
    this.allowedPaths, {
    this.removedBindings = const {},
    this.addedPaths = const {},
    this.archived = false,
  });

  final String task;
  final List<String> allowedPaths;
  final Map<String, Set<String>> removedBindings;
  final Map<String, Set<String>> addedPaths;
  final bool archived;
}

const _maintenanceHelpers = [
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];

const _viewerExportStatePaths = [
  'lib/features/viewer/diagnostics/gpu_health_probe.dart',
  'lib/features/viewer/diagnostics/viewer_gpu_health.dart',
  'lib/features/viewer/export/viewer_export_actions.dart',
  'lib/features/viewer/fractal_viewer_screen.dart',
  'lib/features/viewer/navigation/viewer_interactions.dart',
  ..._maintenanceHelpers,
];

/// Maintenance policies in chain order (excluding archived entries in active use).
/// Append source-only records with `python3 tool/provenance_stage.py add`.
const maintenanceStages = <MaintenanceStage>[
  MaintenanceStage(shaderCacheRecoveryTask, [
    'lib/features/renderer/widgets/renderer/shaders/shader_loader.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(viewerExportStateTask, _viewerExportStatePaths,
      archived: true),
  MaintenanceStage(presetBatchExportTask, [
    'lib/core/services/export/batch_export_service.dart',
    'lib/core/services/storage/preset_store.dart',
    'lib/features/export/batch_export_dialog.dart',
    'lib/features/presets/preset_sheet.dart',
    'lib/features/viewer/dialogs/viewer_dialogs.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(viewerExportIntegrationTask, [
    ..._viewerExportStatePaths,
    'lib/features/viewer/export/viewer_export_session.dart'
  ]),
  MaintenanceStage(phoneSliderTask, [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(directEditControlsTask, [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(overlayHitTargetsTask, [
    'lib/features/presets/preset_sheet.dart',
    'lib/features/viewer/export/viewer_export_overlay.dart',
    'lib/features/viewer/rendering/compare_renderer.dart',
    'lib/shared/widgets/app_bottom_sheet.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(startupDeepLinksTask, [
    'lib/core/services/platform/deep_link_service.dart',
    'lib/core/services/rendering/palette/palette_service.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(cpuRenderParamsTask, [
    'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(stateMachineFixesTask, [
    'lib/core/controllers/fractal_controller.dart',
    'lib/features/looper/looper_controller.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/viewer/diagnostics/gpu_health_probe.dart',
    'lib/features/viewer/diagnostics/viewer_gpu_health.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(catalogAdditionSupportTask, _maintenanceHelpers),
  MaintenanceStage('PERTURBATION-ORBIT-CACHE-KEY-74', [
    'lib/core/modules/escape_time_perturb_module.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('HISTORY-REPLAY-MODULE-ID-75', [
    'lib/core/controllers/fractal_controller.dart',
    ..._maintenanceHelpers,
  ], addedPaths: {
    'state-replay': _historyReplayAddedPaths,
    'precision-replay': _historyReplayAddedPaths,
    'param-interpolation': _historyReplayAddedPaths,
    'randomization': _historyReplayAddedPaths,
    'reference': _historyReplayAddedPaths,
  }),
  MaintenanceStage('ANDROID-GALLERY-SAVE-76', [
    'lib/core/services/export/export_service.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/export/viewer_export_feedback.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('EXPORT-CAPTURE-SIZE-LIMIT-77', [
    'lib/core/models/export_options.dart',
    'lib/core/services/export/export_service.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('DIAGNOSTIC-SHARE-UTF8-78', [
    'lib/features/viewer/diagnostics/viewer_debug_report.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('CONTACT-SHEET-ASPECT-79', [
    'lib/core/services/export/batch_export_service.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('WALLPAPER-STYLE-WORKER-80', [
    'lib/core/services/export/export_service.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('UNUSED-HELPERS-82', [
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/services/export/export_coordinator.dart',
    'lib/core/services/rendering/palette/palette_service.dart',
    'lib/core/services/storage/history_store.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(pascalUlamPrimesTask, [
    'shaders/number_theory/pascal_ulam_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('APOLLONIAN-GPU-HANG', [
    'lib/core/services/storage/viewer_session_store.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'shaders/3d_and_hypercomplex/raymarched_volumes/apollonian_sphere_packing_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('FOLD-RAYMARCH-BUDGET-124', [
    'shaders/3d_and_hypercomplex/raymarched_volumes/amazing_box_gpu.frag',
    'shaders/3d_and_hypercomplex/raymarched_volumes/hartverdrahtet_gpu.frag',
    'shaders/3d_and_hypercomplex/raymarched_volumes/tglad_formula_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('RENDER-CONFIRM-FRAMES-127', [
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('LICHTENBERG-GROWTH-BUDGET-125', [
    'shaders/cellular_and_stochastic/lichtenberg_growth_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('CORAL-GROWTH-POSITIONS-126', [
    'shaders/3d_and_hypercomplex/raymarched_volumes/coral_growth_3d_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('VIEWER-SESSION-DEBOUNCE-128', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(webReloadCrashGuardTask, [
    'lib/core/services/platform/deep_link_service.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('SHARED-WEB-LINK-VIEW-PATH-133', [
    'lib/core/services/platform/deep_link_codec.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('LOOPER-NUMBER-WALLS-141', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('NUMBER-WALL-GENERATION-140', [
    'lib/core/models/number_wall_model.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('FLUID-WARP-RETRY-143', [
    'lib/features/renderer/widgets/effects/fluid_warp_effect.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(keepUnreadableEntriesTask, [
    'lib/core/models/fractal_preset.dart',
    'lib/core/services/storage/history_store.dart',
    'lib/core/services/storage/preset_storage_slot.dart',
    'lib/core/services/storage/preset_store.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(deadModulesTask, deadModulesPaths, removedBindings: {
    'physical-events': {deadModulesRemovedPath}
  }),
  MaintenanceStage(cpuFallbackFramingTask, [
    'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
    'lib/features/renderer/cpu/math/cpu_viewport_mapping.dart',
    'lib/features/renderer/cpu/pipeline/cpu_render_isolate.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/viewer/rendering/cpu_fallback_pane.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(cpuRefineAfterChangeTask, cpuRefineAfterChangePaths,
      removedBindings: {
        'physical-events': {cpuRefineAfterChangeRemovedPath},
        'reference': {cpuRefineAfterChangeRemovedPath},
      }),
  MaintenanceStage('CPU-SLOW-MODE-PUBLISH-152', [
    'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('CPU-BLACK-FALLBACK-153', [
    'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(attractorTrajectoryPanTask, [
    'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('ROOT-FINDER-DIVERGENCE-154', [
    'shaders/root_finding/durand_kerner_gpu.frag',
    'shaders/root_finding/ehrlich_aberth_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('BATCH-EXPORT-GALLERY-157', [
    'lib/core/services/export/batch_export_service.dart',
    'lib/core/services/export/export_service.dart',
    'lib/features/export/batch_export_dialog.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('POLYHEDRAL-IFS-BUDGET-156', [
    'shaders/ifs_and_geometric/raymarched_3d/polyhedral_ifs_3d_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('BATCH-EXPORT-CONTINUE-159', [
    'lib/core/services/export/batch_export_service.dart',
    'lib/features/export/batch_export_dialog.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('CONTACT-SHEET-MEMORY-158', [
    'lib/core/services/export/batch_export_service.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('EXPORT-WORKER-EXIT-161', [
    'lib/core/services/export/export_worker.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('RANDOM-CATEGORY-SOURCE-163', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('POLYHEDRAL-IFS-WEB-INDEX-156', [
    'shaders/ifs_and_geometric/raymarched_3d/polyhedral_ifs_3d_gpu.frag',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('UNCERTAINTY-LAB-ISOLATE-168', [
    'lib/features/fourier/lab/fractal_uncertainty_lab_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('ES-FOURIER-DISCLAIMER-167', [
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('UNCERTAINTY-POWER-ITERATION-169', [
    'lib/features/fourier/lab/fractal_uncertainty_estimator.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('UNUSED-RENDERER-EFFECTS-180', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/widgets/animation_effects.dart',
    'lib/features/renderer/policy/backend_policy.dart',
    'lib/features/renderer/renderer_ticker_policy.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('EDIT-TAP-OPENS-CONTROLS-197', [
    'lib/features/viewer/chrome/viewer_tools.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('CPU-FALLBACK-STATUS-204', [
    'lib/features/viewer/rendering/cpu_fallback_pane.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('AUTO-EXPLORE-VISIBLE-STOP-207', [
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('SELF-AFFINE-CARPET-01', [
    'shaders/ifs_and_geometric/self_affine_finite_type_gpu.frag',
    'lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('VIEWER-STATUS-OFFSET-227', [
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/number_wall_exact_renderer.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('GPU-HEALTH-INTERIOR-201', [
    'lib/features/viewer/diagnostics/gpu_health_probe.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('VIEWER-TOOLS-EFFECT-STATE-226', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/shared/widgets/app_tool_button.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('PLAY-STARTS-AUTO-EXPLORE-199', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('ONE-HANDED-ZOOM-208', [
    'lib/core/services/platform/accessibility_service.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('VIEWER-QUICK-SAVE-206', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('MIX-RANDOM-ACTIONS-200', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('PORTRAIT-VIEW-FRAMING-202', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/fractal_view_state.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('AUTO-EXPLORE-DETAIL-212', [
    'lib/features/auto_explore/auto_explore_controls.dart',
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/auto_explore/auto_explore_zoom_planner.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('CONTROLS-NEXT-PARAMETER-236', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('SHORT-LANDSCAPE-LAYOUT-210', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('VIEWER-FAVORITE-211', [
    _catalogFavoritesStorePath,
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ], addedPaths: {
    'physical-events': {_catalogFavoritesStorePath},
  }),
  MaintenanceStage('PALETTE-STRIP-233', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/shared/widgets/app_bottom_sheet.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('LOOPER-IDENTICAL-KEYFRAMES-235', [
    'lib/features/looper/looper_controller.dart',
    'lib/features/looper/looper_sheet.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('NON-MODAL-LOOPER-234', [
    'lib/features/looper/looper_sheet.dart',
    'lib/features/viewer/dialogs/viewer_dialogs.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/shared/widgets/app_bottom_sheet.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('SHARE-LINK-LIMITS-240', [
    'lib/core/services/platform/deep_link_codec.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('VIEWER-SHARE-LINKS-237', [
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/export/viewer_export_session.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage(licencesAndCreditsTask, [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'pubspec.yaml',
    ..._maintenanceHelpers,
  ]),
  MaintenanceStage('MAINTENANCE-STAGE-TABLE-251', _maintenanceHelpers),
  MaintenanceStage(viewerUndoRedoTask, [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage(shareLinkTrajectoryTask, [
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/features/viewer/export/viewer_export_session.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-QUALIFICATION-DISCLOSURE-228', [
    'lib/shared/widgets/fractal_math_summary.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage(compactShareLinksTask, [
    'lib/core/services/platform/deep_link_codec.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PROVENANCE-STAGE-TOOL-252', [
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage(shareLinkCameraLoopTask, [
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/features/looper/looper_controller.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/export/viewer_export_session.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('LANGUAGE-LITERAL-STRINGS-256', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/shared/widgets/fractal_math_summary.dart',
    'test/migration/support/provenance_transition.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-SETTINGS-205', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ESCAPE-TIME-CATALOG-DEFAULTS-254', [
    'lib/core/modules/builders/escape_time_catalog.dart',
    'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
    'lib/core/modules/builders/escape_time_catalog/families/convergent_root_finding.dart',
    'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
    'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
    'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
    'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
    'lib/core/modules/builders/escape_time_catalog/families/maps_attractors.dart',
    'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
    'lib/core/modules/builders/escape_time_catalog/families/rational_polynomial.dart',
    'lib/core/modules/builders/escape_time_catalog/families/trigonometric.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_16_novel_dynamics.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_17_weierstrass_steffensen.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_18_web_researched.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_19_researched_additions.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_20_next_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_21_third_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_22_fourth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_23_fifth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_24_eighth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_25_ninth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_26_tenth_wave_research.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_28_fractalish_motion.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_29_clean_room_visuals.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_30_high_impact_visuals.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_31_mix_family.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/batch_33_fractal_art_gallery.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/final_entries.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_1.dart',
    'lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_2.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('EXPLORATION-TIME-REMINDER-349', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('AUTO-EXPLORE-NEXT-FRACTAL-347', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/auto_explore/auto_explore_controls.dart',
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MAINT-VIEWER-AMBIENT-CHROME-348', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('AUTO-EXPLORE-TOUR-LENGTH-350', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/auto_explore/auto_explore_controls.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MIGRATION-TEST-PERFORMANCE-359', [
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-351', [
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/auto_explore/auto_explore_zoom_planner.dart',
    'lib/features/history/history_provider.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('EDIT-QUICK-PRESS-RANDOMIZES-ADR-0007', [
    'lib/features/viewer/chrome/viewer_tools.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-396', [
    'lib/features/auto_explore/auto_explore_service.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-410', [
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/auto_explore/auto_explore_zoom_planner.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-411', [
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/history/history_provider.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_history.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('RESET-VIEW-CHIP-412', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-413', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-EXPORT-NOTICE-414', [
    'lib/features/looper/looper_sheet.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-MANDELBROT-WHOLE-SET', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-RESTORE-CONTROLS-CLOSED-420', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('KALEIDOSCOPE-GEOMETRIC-427', [
    'shaders/kaleidoscopes/classic_symmetry/kaleidoscope_geometric_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-429', [
    'lib/core/models/fractal_parameter.dart',
    'lib/core/modules/builders/escape_time/builder.dart',
    'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
    'lib/core/modules/common_params.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-435-MANDELBULB-RANDOMIZE', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/fractal_parameter.dart',
    'lib/core/modules/builders/raymarched_3d/builder.dart',
    'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-436-RESET-HINT-HISTORY', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-437', [
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/shared/widgets/app_tool_button.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-450', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {
      'lib/features/viewer/navigation/mix_flat_default_ids.dart'
    },
  }),
  MaintenanceStage('CATALOG-APPROXIMATE-LABEL-454', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('HOME-EXPLORE-SEMANTICS-469', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-SEARCH-RESULT-ANNOUNCEMENTS-472', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-FILTER-CHIP-SEMANTICS-478', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PRESSABLE-SCALE-REDUCED-MOTION-483', [
    'lib/core/widgets/animated_widgets.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-DIMENSION-FILTER-487', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-SECTION-HEADER-COUNT-493', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-START-HERE-SEMANTICS-503', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-SEARCH-SUGGESTION-475', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-UNUSED-FEATURED-STRING-504', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-519-SMOKE-INPUTS', [
    'pubspec.yaml',
    'test/migration/support/baseline_inventory.dart',
    'test/migration/support/provenance_transition.dart',
    'test/migration/support/reference_capture.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-COLLECTION-EMPTY-553', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MIX-UNDO-555', [
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MANDELBROT-MINI-COPY-542', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/auto_explore/auto_explore_controls.dart',
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/auto_explore/auto_explore_zoom_planner.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-559', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-TITLE-FORMULA-557', [
    'lib/features/catalog/data/catalog_repository.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/shared/widgets/fractal_math_summary.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-AMBIENT-SOUND-560', [
    'lib/core/services/export/export_service.dart',
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/gaussian_moat_map.dart',
    'lib/features/viewer/prime_norm_quaternion_slice.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'pubspec.lock',
    'pubspec.yaml',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {
      'lib/core/services/platform/ambient_sound_service.dart',
    },
  }),
  MaintenanceStage('RUST-CORE-DEFAULT-572', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {
      'lib/core/services/engine/rust_engine_adapter.dart',
      'lib/core/services/engine/rust_engine_loader_stub.dart',
    },
  }),
  MaintenanceStage('WINDOWS-RUST-CORE-573', [
    'lib/core/services/engine/rust_engine_adapter.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('RUST-CORE-MACOS-574', [
    'lib/core/services/engine/rust_engine_adapter.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ISSUE-541', [
    'lib/core/services/platform/accessibility_service.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {
      'lib/features/viewer/chrome/zoom_scale_readout.dart',
    },
  }),
  MaintenanceStage('CALM-QUICK-PALETTES-577', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {'lib/features/viewer/calm_quick_palettes.dart'},
  }),
  MaintenanceStage('RUST-CORE-WEB-576', [
    'lib/core/services/diagnostics/logging/app_logger_service.dart',
    'lib/core/services/engine/rust_engine_adapter.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], removedBindings: {
    'physical-events': {'lib/core/services/engine/rust_engine_loader_stub.dart'},
  }),
  MaintenanceStage('DEEP-ZOOM-001-DEEP-POINT', [
    'lib/core/models/fractal_view_state.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    // Each collector already follows the view model's import closure.
    'capabilities': _deepPointPaths,
    'modules': _deepPointPaths,
    'param-interpolation': _deepPointPaths,
    'parameters': _deepPointPaths,
    'physical-events': _deepPointPaths,
    'precision-replay': _deepPointPaths,
    'presets': _deepPointPaths,
    'randomization': _deepPointPaths,
    'reference': _deepPointPaths,
    'shader-contracts': _deepPointPaths,
    'state-replay': _deepPointPaths,
  }),
  MaintenanceStage('ISSUE-543-SEAMLESS-ZOOM', [
    'lib/features/looper/looper_controller.dart',
    'lib/features/looper/looper_sheet.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {
      'lib/core/models/video_export_options.dart',
      'lib/core/services/export/video_export_service.dart',
      'lib/features/export/video_export_sheet.dart',
    },
  }),
  MaintenanceStage('DEEP-ZOOM-001-REFERENCE-ORBIT', [
    'lib/core/services/rendering/perturb_orbit_texture.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DEEP-ZOOM-001-DEEP-VIEW-PERSISTENCE', [
    'lib/core/models/deep_point.dart',
    'lib/core/models/fractal_preset.dart',
    'lib/core/models/fractal_view_state.dart',
    'lib/core/models/history/history_entry.dart',
    'lib/core/models/history/history_location.dart',
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/core/services/storage/viewer_session_store.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('RUST-CORE-IOS-575', [
    'lib/core/services/engine/rust_engine_adapter.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('KOCH-COASTLINE-581', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {
      'lib/features/viewer/dialogs/coastline_measure_dialog.dart',
    },
  }),
  MaintenanceStage('VISIBLE-CATALOG-COUNT-634', [
    'pubspec.yaml',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('EDIT-TOOLTIP-604', [
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PALETTE-CYCLES-584', [
    'lib/core/models/palette/fractal_palette.dart',
    'lib/core/services/rendering/palette/palette_texture_cache.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'capabilities': _paletteDifferencePaths,
    'modules': _paletteDifferencePaths,
    'param-interpolation': _paletteDifferencePaths,
    'parameters': _paletteDifferencePaths,
    'physical-events': _paletteDifferencePaths,
    'precision-replay': _paletteDifferencePaths,
    'presets': _paletteDifferencePaths,
    'randomization': _paletteDifferencePaths,
    'reference': _paletteDifferencePaths,
    'shader-contracts': _paletteDifferencePaths,
    'state-replay': _paletteDifferencePaths,
  }),
  MaintenanceStage('MIX-DARK-DEFAULTS-603', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FOURIER-AVAILABILITY-623', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('LINKED-PLAYBACK-615', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SAVE-NOTICE-617', [
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('EDIT-UNDO-618', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/features/history/history_provider.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_history.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-HEADING-621', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-IMAGE-ENTRY-631', [
    'lib/features/viewer/export/viewer_export_actions.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('LINUX-EXPORT-FOLDER-622', [
    'lib/features/export/export_options_sheet.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('NUMBER-WALLS-CELL-READOUT-620', [
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/number_wall_exact_renderer.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('LOCALE-CHOICE-638', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PHONE-TOOLS-619', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FORMULA-MESSAGES-640', [
    'lib/core/modules/fractal_mathematics.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/shared/widgets/fractal_math_summary.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SELECTED-PALETTE-627', [
    'shaders/cellular_and_stochastic/coupled_logistic_map_lattice_gpu.frag',
    'shaders/cellular_and_stochastic/flow_lenia_gpu.frag',
    'shaders/cellular_and_stochastic/gerhardt_schuster_tyson_ca_gpu.frag',
    'shaders/cellular_and_stochastic/klausmeier_vegetation_gpu.frag',
    'shaders/cellular_and_stochastic/mimura_murray_predator_prey_gpu.frag',
    'shaders/cellular_and_stochastic/stable_square_turing_model_gpu.frag',
    'shaders/escape_time_family/transcendental_maps/complex_henon_julia_slice_gpu.frag',
    'shaders/escape_time_family/transcendental_maps/matrix_logistic_spectrum_gpu.frag',
    'shaders/ifs_and_geometric/bedford_mcmullen_carpet_gpu.frag',
    'shaders/ifs_and_geometric/dual_substitution_tiling_gpu.frag',
    'shaders/root_finding/higher_order_root_basin_family_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FRAME-UNIFORMS-630', [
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SAVED-VIEW-629', [
    'lib/core/models/fractal_preset.dart',
    'lib/core/models/history/history_entry.dart',
    'lib/core/models/history/history_location.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'capabilities': _savedViewPaths,
    'modules': _savedViewPaths,
    'param-interpolation': _savedViewPaths,
    'parameters': _savedViewPaths,
    'physical-events': _savedViewPaths,
    'precision-replay': _savedViewPaths,
    'presets': _savedViewPaths,
    'randomization': _savedViewPaths,
    'reference': _savedViewPaths,
    'shader-contracts': _savedViewPaths,
    'state-replay': _savedViewPaths,
  }),
  MaintenanceStage('EDIT-HOLD-HINT-624', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DIRECTIONALITY-642', [
    'lib/core/services/platform/accessibility_service.dart',
    'lib/features/export/batch_export_dialog.dart',
    'lib/features/export/export_options_sheet.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/number_wall_exact_renderer.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/diagnostics/viewer_debug_report.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/export/viewer_export_overlay.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/gaussian_moat_map.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'lib/features/viewer/prime_norm_quaternion_slice.dart',
    'lib/features/viewer/rendering/compare_renderer.dart',
    'lib/shared/widgets/fractal_math_summary.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {'lib/shared/utils/bidi.dart'},
  }),
  MaintenanceStage('DEEP-ZOOM-001-BURNING-SHIP-DIFFABS', [
    'shaders/escape_time_family/core/escape_time_perturb_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-LABELS-641', [
    'lib/core/models/fractal_parameter.dart',
    'lib/core/models/fractal_preset.dart',
    'lib/core/modules/fractal_module.dart',
    'lib/features/export/batch_export_dialog.dart',
    'lib/features/presets/preset_sheet.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'capabilities': _catalogLabelPaths,
    'modules': _catalogLabelPaths,
    'param-interpolation': _catalogLabelPaths,
    'parameters': _catalogLabelPaths,
    'physical-events': _catalogLabelPaths,
    'precision-replay': _catalogLabelPaths,
    'presets': _catalogLabelPaths,
    'randomization': _catalogLabelPaths,
    'reference': _catalogLabelPaths,
    'shader-contracts': _catalogLabelPaths,
    'state-replay': _catalogLabelPaths,
  }),
  MaintenanceStage('USER-MESSAGES-639', [
    'lib/core/services/export/batch_export_service.dart',
    'lib/features/auto_explore/auto_explore_controls.dart',
    'lib/features/controls/widgets/number_wall_style_controls.dart',
    'lib/features/debug/shader_lab_screen.dart',
    'lib/features/export/batch_export_dialog.dart',
    'lib/features/export/export_options_sheet.dart',
    'lib/features/export/video_export_sheet.dart',
    'lib/features/fourier/lab/fractal_uncertainty_lab_screen.dart',
    'lib/features/fourier/widgets/fourier_spectrum_view.dart',
    'lib/features/looper/looper_sheet.dart',
    'lib/features/presets/preset_sheet.dart',
    'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart',
    'lib/features/renderer/widgets/renderer/errors/shader_error_display.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/shaders/shader_error_policy.dart',
    'lib/features/renderer/widgets/renderer/shaders/shader_loader.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/diagnostics/viewer_debug_report.dart',
    'lib/features/viewer/epicycles_view.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/export/viewer_export_feedback.dart',
    'lib/features/viewer/export/viewer_export_overlay.dart',
    'lib/features/viewer/export/viewer_export_session.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/gaussian_moat_map.dart',
    'lib/features/viewer/overlays/auto_pilot_alignment_overlay.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'lib/features/viewer/rendering/cpu_fallback_pane.dart',
    'lib/features/viewer/tesseract_view.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/shared/widgets/app_tool_button.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {'lib/l10n/messages.dart'},
    'reference': {'lib/l10n/messages.dart'},
  }),
  MaintenanceStage('DEEP-ZOOM-LIMIT-551', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/controllers/state/fractal_controller_snapshots.dart',
    'lib/core/models/deep_point.dart',
    'lib/core/models/fractal_view_state.dart',
    'lib/core/models/saved_view.dart',
    'lib/core/modules/builders/uniform_layout.dart',
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/services/export/video_export_service.dart',
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/core/services/rendering/fractal_report_service.dart',
    'lib/core/services/storage/viewer_session_store.dart',
    'lib/features/auto_explore/auto_explore_service.dart',
    'lib/features/auto_explore/auto_explore_zoom_planner.dart',
    'lib/features/history/history_replay.dart',
    'lib/features/looper/looper_camera_sampler.dart',
    'lib/features/looper/looper_controller.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_view_bounds.dart',
    'lib/features/viewer/diagnostics/gpu_health_probe.dart',
    'lib/features/viewer/diagnostics/viewer_gpu_health.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/navigation/viewer_interactions.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'capabilities': {'lib/core/controllers/input/fractal_view_input_bounds.dart'},
    'modules': {'lib/core/controllers/input/fractal_view_input_bounds.dart'},
    'parameters': {'lib/core/controllers/input/fractal_view_input_bounds.dart'},
    'presets': {'lib/core/controllers/input/fractal_view_input_bounds.dart'},
    'shader-contracts': {'lib/core/controllers/input/fractal_view_input_bounds.dart'},
  }),
  MaintenanceStage('AURORA-APP-ICON', [
    'pubspec.yaml',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DEBUG-REPORT-743', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('L10N-22-664', [
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'lib/l10n/messages.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'capabilities': _languageBindings,
    'modules': _languageBindings,
    'param-interpolation': _languageBindings,
    'parameters': _languageBindings,
    'physical-events': {
      ..._languageBindings,
      'lib/core/services/storage/locale_preference.dart',
    },
    'precision-replay': _languageBindings,
    'presets': _languageBindings,
    'randomization': _languageBindings,
    'reference': {
      ..._languageBindings,
      'lib/core/services/storage/locale_preference.dart',
    },
    'shader-contracts': _languageBindings,
    'state-replay': _languageBindings,
  }),
  MaintenanceStage('PREFERENCE-SAVES-747', [
    'lib/core/services/storage/renderer_settings_service.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('WEB-DEBUG-749', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TOOLBAR-RESTORE-748', [
    'lib/core/services/storage/renderer_settings_service.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DEEP-ZOOM-REPORTS', [
    'lib/core/services/rendering/fractal_report_service.dart',
    'lib/features/catalog/data/catalog_entry.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('BUDDHABROT-FULL-BUDGETS-761', [
    'shaders/escape_time_family/families/buddhabrot/buddhabrot_full_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('APP-REPORTS', [
    'lib/core/services/rendering/fractal_report_service.dart',
    'lib/features/viewer/actions/viewer_effects_controller.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('RENDER-AUDIT-NEAR-BLACK-776', [
    'lib/features/renderer/diagnostics/render_audit_metrics.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('IFS-CURVE-FIGURES-778', [
    'shaders/ifs_and_geometric/dragon_curve_gpu.frag',
    'shaders/ifs_and_geometric/hilbert_curve_gpu.frag',
    'shaders/ifs_and_geometric/peano_curve_gpu.frag',
    'shaders/ifs_and_geometric/rauzy_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('IFS-SET-FIGURES-777', [
    'shaders/ifs_and_geometric/cantor_dust_gpu.frag',
    'shaders/ifs_and_geometric/greek_cross_gpu.frag',
    'shaders/ifs_and_geometric/hexaflake_gpu.frag',
    'shaders/ifs_and_geometric/pentaflake_gpu.frag',
    'shaders/ifs_and_geometric/sierpinski_tetrahedron_gpu.frag',
    'shaders/ifs_and_geometric/vicsek_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DIM-3D-DEFAULTS-780', [
    'shaders/3d_and_hypercomplex/raymarched_volumes/hydrogen_orbital_gpu.frag',
    'shaders/ifs_and_geometric/raymarched_3d/kifs_snowflake_fold_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MIX-FLAT-DEFAULTS-779', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CELTIC-POWER7-FRAME-785', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CELTIC-POWER5-FRAME-784', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('HEART-JULIA-FRAME-786', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('KALEIDOSCOPE-FILL-787', [
    'lib/features/renderer/widgets/canvas/fractal_canvas.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('KICKED-HARPER-CONTRAST-788', [
    'shaders/lyapunov_and_stability/kicked_harper_map_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CELTIC-SIX-JULIA-790', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TRICORN-SIX-JULIA-792', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MAGNET-II-JULIA-FIT-793', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ARROWHEAD-797', [
    'shaders/ifs_and_geometric/sierpinski_arrowhead_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('INVERSE-FIFTH-FRAMING-800', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/models/fractal_view_state.dart',
    'lib/core/modules/builders/shared_catalogs/shared_multibrot_catalog.dart',
    'lib/core/services/platform/deep_link_codec.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PYTHAGOREAN-TREE-799', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'shaders/ifs_and_geometric/pythagorean_tree_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MIX-FLAT-DEFAULTS-788', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FIBONACCI-WORD-CURVE-835', [
    'shaders/ifs_and_geometric/fibonacci_word_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MAGNET-ONE-JULIA-801', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('COSINE-JULIA-ZOOM-802', [
    'shaders/trigonometric_and_transcendental/elementary_trig/cosine_julia_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SEC-OPENING-796', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SIERPINSKI-PENTAGON-FIGURE-836', [
    'shaders/ifs_and_geometric/sierpinski_pentagon_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TENT-MAP-ORBIT-DIAGRAM-837', [
    'shaders/lyapunov_and_stability/tent_map_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SECANT-SETTLED-ORBITS-838', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'shaders/trigonometric_and_transcendental/elementary_trig/secant_julia_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('COSH-JULIA-ZOOM-803', [
    'shaders/trigonometric_and_transcendental/hyperbolic/cosh_julia_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PERCOLATION-CARPET-ZOOM-804', [
    'shaders/cellular_and_stochastic/mandelbrot_percolation_carpet_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MINKOWSKI-ZOOM-805', [
    'shaders/number_theory/minkowski_question_mark_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TANH-JULIA-ZOOM-806', [
    'shaders/trigonometric_and_transcendental/hyperbolic/tanh_julia_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DRUID-FRAMING-807', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MULTIJULIA-FRAMING-809', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('BASILICA-FRAMING-810', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('LEVY-C-CURVE-811', [
    'shaders/ifs_and_geometric/levy_c_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TERDRAGON-812', [
    'shaders/ifs_and_geometric/terdragon_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('BUFFALO-SIX-FRAMING-813', [
    'lib/core/controllers/fractal_controller.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SECANT-MANDELBROT-BANDS-860', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'shaders/trigonometric_and_transcendental/elementary_trig/secant_mandelbrot_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MIX-FLAT-DEFAULTS-MAIN-CI', [
    'lib/features/viewer/navigation/mix_flat_default_ids.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('RELEASE-1-2-0', [
    'pubspec.yaml',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('LOOPER-KEYFRAMES-926', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    'lib/features/looper/looper_camera_sampler.dart',
    'lib/features/looper/looper_controller.dart',
    'lib/features/looper/looper_sheet.dart',
    'lib/l10n/app_localizations.dart',
    'lib/l10n/app_localizations_en.dart',
    'lib/l10n/app_localizations_es.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('ABOUT-SOURCE-CODE-934', [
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TOOLS-AMBIENT-SOUND-931', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('TOOLS-DENSE-ROWS-937', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-ALIGNMENT-932', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-RESIZE-987', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('BATCH-RESTORE-991', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/features/export/batch_export_dialog.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('BATCH-LATE-CANCEL-992', [
    'lib/features/export/batch_export_dialog.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('MAIN-SOURCE-DRIFT-1061', [
    'lib/core/services/rendering/fractal_report_service.dart',
    'lib/core/theme/app_theme.dart',
    'lib/features/viewer/actions/viewer_effects_controller.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'lib/shared/widgets/app_feedback_snack_bar.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    // The viewer now imports the background report publication.
    'physical-events': {'lib/features/viewer/actions/report_publication.dart'},
  }),
  MaintenanceStage('JULIA-DE-RANDOMIZE-1053', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-CATALOG-ICON-1078', [
    'lib/features/viewer/overlays/viewer_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-PANEL-1081', [
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/renderer/widgets/renderer/number_wall_exact_renderer.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/epicycles_view.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/rendering/compare_renderer.dart',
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
    'lib/shared/widgets/app_tool_button.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {'lib/features/viewer/chrome/viewer_panel.dart'},
  }),
  MaintenanceStage('viewer-share-sheet-1075', [
    'lib/core/models/export_options.dart',
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/export/export_actions.dart',
    'lib/features/export/export_options_sheet.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/export/viewer_export_overlay.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'capabilities': {'lib/core/models/export_options.dart'},
    'modules': {'lib/core/models/export_options.dart'},
    'param-interpolation': {'lib/core/models/export_options.dart'},
    'parameters': {'lib/core/models/export_options.dart'},
    'precision-replay': {'lib/core/models/export_options.dart'},
    'presets': {'lib/core/models/export_options.dart'},
    'randomization': {'lib/core/models/export_options.dart'},
    'reference': {'lib/core/models/export_options.dart'},
    'shader-contracts': {'lib/core/models/export_options.dart'},
    'state-replay': {'lib/core/models/export_options.dart'},
  }),
  MaintenanceStage('DIRECT-VIEWER-TOOLS-1076', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/fourier/widgets/fourier_settings_sheet.dart',
    'lib/features/looper/looper_sheet.dart',
    'lib/features/viewer/actions/text_overlay_controller.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-CIRCLE-TOOLBAR-1077', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/shared/widgets/app_tool_button.dart',
    'lib/shared/widgets/circular_tool_surface.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-FLOAT-EDIT-MIX', [
    'lib/features/controls/module_control_sections.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-FLOAT-PLAY-1083', [
    'lib/features/auto_explore/auto_explore_controls.dart',
    'lib/features/looper/looper_sheet.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/viewer/chrome/viewer_chrome_layout.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/shared/widgets/app_tool_button.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-EFFECT-PANELS', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/features/fourier/services/fourier_analysis_controller.dart',
    'lib/features/fourier/widgets/fourier_settings_sheet.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-TEXT-PREVIEW-1085', [
    'lib/core/models/export_options.dart',
    'lib/core/services/export/export_service.dart',
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/export/export_options_sheet.dart',
    'lib/features/viewer/actions/text_overlay_controller.dart',
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-FLOAT-FULLSCREEN-1086', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/renderer/widgets/renderer/feedback_loop_view.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/renderer/widgets/renderer/number_wall_exact_renderer.dart',
    'lib/features/renderer/widgets/renderer/uniform_spanning_tree_view.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/epicycles_view.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/langton_ant_view.dart',
    'lib/features/viewer/rendering/compare_renderer.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-FLOAT-SHARE-1087', [
    'lib/core/services/storage/renderer_settings_service.dart',
    'lib/features/export/export_options_sheet.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/export/number_wall_export.dart',
    'lib/features/viewer/export/viewer_export_actions.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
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
    'lib/shared/widgets/app_tool_button.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-CATALOG-HISTORY-1088', [
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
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
    'test/migration/support/visual_presentation_evolution.dart',
  ], addedPaths: {
    'physical-events': {'lib/features/history/history_sheet.dart'},
  }),
  MaintenanceStage('VIEWER-TOOLBAR-HINTS-1089', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_tools.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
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
    'lib/shared/widgets/app_tool_button.dart',
    'lib/shared/widgets/circular_tool_surface.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('COMPACT-VISUAL-BINDINGS-1098', [
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FIXED-CAMERA-EDIT', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/features/history/history_provider.dart',
    'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/features/viewer/navigation/viewer_history.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('PERPENDICULAR-MANDELBROT-1120', [
    'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
    'shaders/escape_time_family/families/perpendicular/perpendicular_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('visible-rules', [
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('KALEIDOSCOPE-WEDGE-INSETS-1137', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/features/viewer/chrome/viewer_panel.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('COLOR-EXPANDED-HEIGHT-1138', [
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-LARGE-TARGETS-1139', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FIXED-EDIT-VISIBLE-V2-RANGES', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/params/fractal_param_randomizer.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CATALOG-DEEP-ZOOM-1170', [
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DEEP-ZOOM-002-VIEWER', [
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/models/history/history_location.dart',
    'lib/core/models/saved_view.dart',
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/core/services/storage/viewer_session_store.dart',
    'lib/features/auto_explore/auto_explore_zoom_planner.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    'lib/features/viewer/diagnostics/gpu_health_probe.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('DEEP-ZOOM-002-FAMILIES', [
    'lib/core/controllers/fractal_controller.dart',
    'lib/core/controllers/input/fractal_view_input_bounds.dart',
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/core/services/platform/deep_link_codec.dart',
    'lib/core/services/rendering/deep_reference_orbit.dart',
    'lib/features/renderer/policy/precision_ladder_policy.dart',
    'shaders/escape_time_family/core/escape_time_perturb_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('JULIA-OCEAN-1184', [
    'lib/core/modules/escape_time_perturb_module.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'shaders/escape_time_family/core/escape_time_perturb_gpu.frag',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-PANEL-HEIGHT-1188', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/chrome/viewer_panel.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-MODULE-BARS-1187', [
    'lib/features/renderer/widgets/renderer/feedback_loop_view.dart',
    'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
    'lib/features/viewer/epicycles_view.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/langton_ant_view.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-PANEL-INSETS-1189', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-SHORT-LANDSCAPE-1190', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SHARE-SHORT-LANDSCAPE-1191', [
    'lib/features/export/export_options_sheet.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-ROW-ALIGNMENT-1192', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'lib/shared/widgets/fractal_math_summary.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('CONTROLS-CHOICE-VISIBILITY-1193', [
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('SELECTED-STATE-1194', [
    'lib/core/theme/app_theme.dart',
    'lib/features/viewer/chrome/fractal_controls_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-HEADER-1195', [
    'lib/features/viewer/fractal_viewer_screen.dart',
    'lib/features/viewer/overlays/viewer_hud.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('VIEWER-LANDSCAPE-1207', [
    'lib/features/viewer/chrome/fractal_view_controls.dart',
    'lib/features/viewer/fractal_viewer_screen.dart',
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
  MaintenanceStage('FORMULA-LAB-FIRST-RENDER-1215', [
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
    'test/migration/support/visual_presentation_evolution.dart',
  ]),
];

const _languageBindings = {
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
};

const _catalogLabelPaths = {'lib/l10n/catalog_labels.dart'};
const _savedViewPaths = {'lib/core/models/saved_view.dart'};
const _paletteDifferencePaths = {
  'lib/core/models/palette/palette_color_difference.dart',
};
const _deepPointPaths = {'lib/core/models/deep_point.dart'};

const _catalogFavoritesStorePath =
    'lib/features/catalog/data/catalog_favorites_store.dart';

const _historyReplayAddedPaths = {
  'lib/core/services/storage/preset_store.dart',
  'lib/core/services/storage/preset_storage_slot.dart',
};

const viewerZoomTask = 'VIEWER-ZOOM-1101';
// Only 2D pinch/handoff, release and twist cameras and their zoom-adapted
// iterations change. Raw events, callbacks and 3D cameras stay frozen.
const _viewerZoomDeltaHash =
    '911c37b29d1c56e435745abba33d9f9a3a4829db3e58356135fa0ce8262ed70e';
const focalZoomClampTask = 'FOCAL-ZOOM-CLAMP-155';
const cantorFocalZoomTask = 'CANTOR-FOCAL-ZOOM-626';
// Only the last wheel/cantor_set pan changes: (50, -30) / 240 * (1/10 - 1/0.2).
const _cantorFocalZoomDeltaHash =
    'd14b22a7431a1261824159a9d872d04ee12b46a7190ad3d204b717774d2ae704';
const focalZoomClampPaths = [
  'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Wheel-to-max in three physical scenarios: with zero prior pan and no
// rotation, pan is (50, -30) / 240 * (1/10 - 1/1e12), not (50, -30) / 240 / 10.
const _focalZoomClampDeltaHash =
    '1ae75e2f916a79e7814250305f7dec940ed6ad1a0d9b701b769f26bd3fba7bd3';
const rotationLockFlingTask = 'ROTATION-LOCK-FLING-625';
// The locked 3D pinch handoff keeps its starting orientation; only the X/Y
// rotation of its two settled checkpoints changes.
const _rotationLockFlingDeltaHash =
    '32d0265612d0d167a633b11cadeab3f4f3f4db3e8642bb3ce0b1ca98df75b3b4';
const licencesAndCreditsTask = 'LICENCES-AND-CREDITS-246';
const viewerUndoRedoTask = 'VIEWER-UNDO-REDO-198';
const catalogDefaultFramingTask = 'CATALOG-DEFAULT-FRAMING-232';
const catalogDefaultFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only Barnsley Fern default view fields; no named presets.
const _catalogDefaultFramingDeltaHash =
    'd81106d4c07e023572be93a5e34586edd47ce7e88cc7ee371821b7e8a0dd5961';
const ifsCurveFramingTask = 'IFS-CURVE-FRAMING-778';
const ifsCurveFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the default pan and zoom fields of Dragon Curve, Hilbert Curve, Peano
// Curve and Rauzy Fractal; no named presets.
const _ifsCurveFramingDeltaHash =
    '764bbcffd8a8b77350a94d16aeabc01fd2775e993e8b17aa2ba59d142016419e';
const ifsSetFramingTask = 'IFS-SET-FRAMING-777';
const ifsSetFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
  'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the default pan and zoom fields of Cantor Dust, Vicsek, Greek Cross,
// Hexaflake, Pentaflake and Sierpinski Tetrahedron; no named presets.
const _ifsSetFramingDeltaHash =
    '666be149173745e50bddfc75a6a7c52834299d414a1f993f43a203979915ea36';
const defaultViewFraming779Task = 'DEFAULT-VIEW-FRAMING-779';
const defaultViewFraming779Paths = [
  'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
  'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
  'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
  'lib/core/modules/builders/shared_catalogs/shared_direct_transcendental_catalog.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the default pan and zoom fields of Astroid, Celtic 5 Julia, sec(z^2)+c,
// Magnet II Julia and Transcendental Sin; no named presets.
const _defaultViewFraming779DeltaHash =
    'bca9630a2a616a68def078efa6fdac56cafbbf4e144bafb4a3e7890a4384d156';
const fibonacciWordFramingTask = 'FIBONACCI-WORD-FRAMING-835';
const fibonacciWordFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the default pan x and zoom of Fibonacci Word Fractal; no named presets.
const _fibonacciWordFramingDeltaHash =
    'ae27aeb47ea53b42caafdd418e9b9b95b66b9959b837bd1711627c36b44fee48';
const sierpinskiPentagonFramingTask = 'SIERPINSKI-PENTAGON-FRAMING-836';
const sierpinskiPentagonFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the default pan and zoom of Sierpinski Pentagon; no named presets.
const _sierpinskiPentagonFramingDeltaHash =
    '618c2f42e71bda0cd6f5a778158a4dbafcbbca9f15337864e56bfa9f74ccaf08';
const ellipticTask = 'WEIERSTRASS-ELLIPTIC-1052';
const _ellipticShader =
    'shaders/trigonometric_and_transcendental/special_functions/weierstrass_elliptic_gpu.frag';
// Only f0534 Default and its generated Classic change pan and zoom.
const _ellipticDeltaHash =
    'a4fbae950dab4a0aacb6c88a42ffe206956e4025736a9e4ddc062d68d84b00e7';
const expZSquaredFramingTask = 'EXP-Z-SQUARED-FRAMING-1050';
const _expZSquaredShader =
    'shaders/trigonometric_and_transcendental/elementary_trig/sine_mandelbrot_gpu.frag';
const expZSquaredFramingPaths = [
  _expZSquaredShader,
  'lib/core/modules/builders/shared_catalogs/shared_escape_expression_catalog.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the pan x and zoom of the default view and of the generated Classic
// preset of f0500_exp_z_c.
const _expZSquaredFramingDeltaHash =
    '41486c4f22cd17cbb9c4d514cce9be43cbe05aac63a7cacbda20849225fafabd';
const elementaryCaTask = 'ELEMENTARY-CA-1122';
const _elementaryCaShader =
    'shaders/cellular_and_stochastic/wolfram_rule30_gpu.frag';
// Only the three elementary rules' mathematics disclosures change.
const _elementaryCaDeltaHash =
    '7e9c7eab3669dcaa5095bcd27632b3750674e7178bbd7b9a0f102f33e5f92a9e';
const simonbrotTask = 'SIMONBROT-1121';
const _simonbrotShader =
    'shaders/escape_time_family/mandelbrot_variants/iterative_maps/simonbrot_gpu.frag';
// Opening iterations, generated Default/Classic, Full Set and Relief framing.
const _simonbrotDeltaHash =
    'c0575f28f77e750392f51095c9e88f5f15595b28d6d1e639f941e7b870e29476';
const tangentFramingTask = 'TANGENT-FRAMING-1056';
const _tangentShader =
    'shaders/trigonometric_and_transcendental/elementary_trig/tangent_gpu.frag';
// Only the opening zoom changes. Classic and Relief stay at 1x.
const _tangentFramingDeltaHash =
    'dcf212f8d4b102d0b5d3988ef1d740ae3e9f1d19cbd2232128a1115dd8c06d85';
const cosPlusOneFramingTask = 'COS-PLUS-ONE-FRAMING-1055';
// Only f0518_cos_z_1_c's default pan X and zoom, not Classic.
const _cosPlusOneFramingDeltaHash =
    'eceea13e80e4e36cbf468ddfacff64857dc2c9dfea6dbbad0ca6a8a1cb5b87af';
const tentMapFramingTask = 'TENT-MAP-FRAMING-837';
const tentMapFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only the default pan y and zoom of Tent Map; no named presets.
const _tentMapFramingDeltaHash =
    '202c0aca92196ff806eb980fb8c59bc72c37825ef5d8fff196047be1141e6ad7';
const magnetTypeOneFramingTask = 'MAGNET-TYPE-1-FRAMING-814';
const magnetTypeOneFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
  ..._maintenanceHelpers,
];
const _magnetTypeOneFramingDeltaHash =
    '9435576e7b7b2138211bca7dfd502be69f1bb99c07f310f18739c2d7bc3d7883';
const burningSixJuliaTask = 'BURNING-SHIP-SIX-JULIA-815';
const burningSixJuliaPaths = [
  'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
  ..._maintenanceHelpers,
];
const _burningSixJuliaDeltaHash =
    '0e4d4c02748c7f2a48deab91ab5633d93c89631bc26ae524af37c329f9e8f238';
const multirotPlanesFramingTask = 'MULTIROT-PLANES-FRAMING-816';
const multirotPlanesFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/research_batches/batch_32_planar_slices.dart',
  'lib/core/controllers/fractal_controller.dart',
  ..._maintenanceHelpers,
];
const _multirotPlanesFramingDeltaHash =
    '60945fe2f0293267ebbbee34ded2947cdeced6816c25212962a93b11ca30bf7f';
const chebyshevJuliaBandsTask = 'CHEBYSHEV-JULIA-BANDS-839';
const chebyshevShader = 'shaders/escape_time_family/core/julia_gpu.frag';
const chebyshevJuliaBandsPaths = [
  'lib/core/modules/builders/shared_catalogs/shared_julia_catalog.dart',
  'lib/core/controllers/fractal_controller.dart',
  chebyshevShader,
  ..._maintenanceHelpers,
];
const _chebyshevJuliaBandsDeltaHash =
    'b7075316ff96665c874ce59a3cf3dd5503e01a70b54f9f12e2f534cd33de5ce3';
const chenDadrasTrajectoriesTask = 'CHEN-DADRAS-TRAJECTORIES-840';
const chenDadrasTrajectoriesPaths = [
  'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart',
  'lib/core/modules/builders/escape_time/builder.dart',
  'lib/core/controllers/fractal_controller.dart',
  'lib/core/models/attractor_trajectory_settings.dart',
  'lib/core/modules/attractor_trajectory.dart',
  'lib/core/modules/builders/shared_catalogs/shared_exact_attractor_catalog.dart',
  'lib/core/modules/fractal_mathematics.dart',
  'lib/core/services/platform/deep_link_codec.dart',
  'lib/features/viewer/export/viewer_export_actions.dart',

  ..._maintenanceHelpers,
];
const _chenDadrasTrajectoriesDeltaHash =
    'cfc4c90b9c412b72a4d9ea0bc499448a090da28010596d95619e01ea8ee81269';
const boualiTrajectoryTask = 'BOUALI-TRAJECTORY-886';
const boualiTrajectoryPaths = [
  'lib/shared/widgets/fractal_math_summary.dart',
  'lib/core/models/attractor_trajectory_settings.dart',
  'lib/core/modules/attractor_trajectory.dart',
  'lib/core/modules/builders/escape_time/builder.dart',
  'lib/core/modules/builders/escape_time_catalog/families/maps_attractors.dart',
  'lib/core/modules/fractal_mathematics.dart',
  ..._maintenanceHelpers,
];
const _boualiTrajectoryDeltaHash =
    '946e8208cfea024ef84ac01ddf0d6fd10b9c3e33bafcb8c7981e60696ea211bb';
const traceBandsTask = 'TRAJECTORY-TRACE-BANDS-1145';
const traceBandsPaths = [
  'lib/core/controllers/fractal_controller.dart',
  'lib/core/modules/builders/escape_time/builder.dart',
  'lib/core/modules/builders/shared_catalogs/shared_exact_attractor_catalog.dart',
  'lib/core/modules/common_params.dart',
  'lib/core/modules/fractals/trajectory_3d_module.dart',
  _trajectoryCanvas,
  'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
  'lib/features/viewer/chrome/fractal_controls_hud.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._languageBindings,
  'test/migration/support/reference_capture.dart',
  ..._maintenanceHelpers,
];
const gallery3dFormulasTask = 'GALLERY-3D-FORMULAS-944';
const gallery3dFormulasPaths = [
  'lib/core/modules/fractal_mathematics.dart',
  'lib/features/viewer/chrome/fractal_controls_hud.dart',
  'lib/features/viewer/overlays/viewer_hud.dart',
  'lib/shared/widgets/fractal_math_summary.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._languageBindings,
  ..._maintenanceHelpers,
];
const _gallery3dFormulasDeltaHash =
    '58aa691da16769b975baba1a6af8b04b1e3cd47f0b19feb2138ea8d1fe41e35a';
const galleryAttractorsTask = 'GALLERY-ATTRACTORS-FORMULAS-945';
const galleryAttractorsPaths = [
  'lib/core/modules/fractal_mathematics.dart',
  'lib/features/viewer/chrome/fractal_controls_hud.dart',
  'lib/shared/widgets/fractal_math_summary.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._languageBindings,
  ..._maintenanceHelpers,
];
const _galleryAttractorsDeltaHash =
    'bf66b9dfd354f8100fd9a42834a6b97d622a8277c609a4d0f0056a33da9a4880';
const galleryRootFindingTask = 'GALLERY-ROOT-FINDING-FORMULAS-946';
const galleryRootFindingPaths = [
  'lib/core/modules/fractal_mathematics.dart',
  'lib/shared/widgets/fractal_math_summary.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._languageBindings,
  ..._maintenanceHelpers,
];
const _galleryRootFindingDeltaHash =
    'c76812da16c68e206a6eb1a2e0e9e71eed270d1c3fb82908fb51bdeb0c2fa261';
const galleryCellularTask = 'GALLERY-CELLULAR-FORMULAS-947';
const galleryCellularPaths = [
  'lib/core/modules/fractal_mathematics.dart',
  'lib/features/viewer/chrome/fractal_controls_hud.dart',
  'lib/shared/widgets/fractal_math_summary.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._languageBindings,
  ..._maintenanceHelpers,
];
const _galleryCellularDeltaHash =
    '4a57ba361ffb6ac843e498a03742e19736088cec65c8d6ac85dd812d91398256';
const galleryGeometryTask = 'GALLERY-GEOMETRY-FORMULAS-948';
const galleryGeometryPaths = [
  'lib/core/modules/fractal_mathematics.dart',
  'lib/features/viewer/chrome/fractal_controls_hud.dart',
  'lib/shared/widgets/fractal_math_summary.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._languageBindings,
  ..._maintenanceHelpers,
];
const _galleryGeometryDeltaHash =
    'b3774d663504a625815fc0eaa97e487ec15ee615199bd7edfaae8223e9fae178';
const catalogFamiliesTask = 'CATALOG-FAMILIES-1123';
const _catalogFamiliesDeltaHash =
    'de213e76937fae122f210dfb692ad81a007184f2b8fc7c733e8b9c9320071eb5';
const mandelboxFramingTask = 'MANDELBOX-FRAMING-346';
const mandelboxFramingPaths = [
  'lib/core/modules/fractals/mandelbox_module.dart',
  'shaders/3d_and_hypercomplex/raymarched_volumes/mandelbox_3d_gpu.frag',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Only Mandelbox default zoom and X/Y rotation; no named presets.
const _mandelboxFramingDeltaHash =
    'e5fd0f3e3a828bd895ee7f95fd2d35473049d55f7e47da13bc7ad32d759548c2';
const foldedSpaceTask = 'MANDELBOX-FOLDED-SPACE-789';
const _foldedSpaceDeltaHash =
    '55e0611adc5d6c421dcabb1ffa7a444d4d59bba09f638fc1cac0930ab0980e1b';
const deltoidFramingTask = 'DELTOID-FRAMING-798';
const deltoidFramingPaths = [
  'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
  'lib/features/viewer/navigation/mix_flat_default_ids.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
const _deltoidFramingDeltaHash =
    '3333c39e5b4c07e161bfd8a5a41a599d84290bcfe05ca651442cdc7861c85598';
const phoenixJuliaFramingTask = 'PHOENIX-JULIA-FRAMING-808';
const phoenixJuliaFramingPaths = [
  'lib/core/controllers/fractal_controller.dart',
  'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
  'lib/features/viewer/navigation/mix_flat_default_ids.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
const _phoenixJuliaFramingDeltaHash =
    '98994fbaf83b27e9ebc7a84aff995597a60e3ffa1898b0ce963172f97511970d';
const logPolarZoomTask = 'VISUAL-RICHNESS-MANDELBROT-LOG-POLAR-1057';
const branchingTreeTask = 'VISUAL-RICHNESS-BRANCHING-TREE-1049';
const mandelbulbFramingTask = 'MANDELBULB-FRAMING-417';
// Only the registered Mandelbulb default zoom, not Classic or named presets.
const _mandelbulbFramingDeltaHash =
    'd70020ac74298ef126b2c37b5bf22c1e30eb55696d2238218a3045e890840700';
const sierpinskiTriangleFramingTask = 'SIERPINSKI-TRIANGLE-FRAMING-337';
const _sierpinskiTriangleShader =
    'shaders/ifs_and_geometric/sierpinski_triangle_gpu.frag';
// Like #232, only this module's default pan and zoom fields may change.
const _sierpinskiTriangleFramingDeltaHash =
    '37c44480fbfd2cda30fc9ab44faf9808588eed035eb2ed355e33d9725abfd9af';
const optionCopyTask = 'OPTION-COPY-1196';
const reliefPaletteNamesTask = 'RELIEF-PALETTE-NAMES-419';
// Only English display labels for colorScheme options 50–63 in the catalog
// parameter inventory and interpolation schema snapshots.
const _reliefPaletteNamesDeltaHash =
    '01fc446ae5c5a63693d9b2101840d01791167f8b6b28eeecfdb21fd20326eda7';
// Only gyroid_echo_reliquary's horizontal orbit sign may change (-1 to 1).
const gyroidEchoOrbitTask = 'GYROID-ECHO-ORBIT-1048';
const _gyroidEchoOrbitPaths = [
  'lib/core/modules/builders/raymarched_3d/builder.dart',
  'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
  'lib/core/modules/fractal_module.dart',
  'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
  ..._maintenanceHelpers,
];
const lifeLikeB000ExploreTask = 'LIFE-LIKE-B000-EXPLORE-781';
const _lifeLikeB000ExplorePaths = [
  'lib/features/catalog/data/catalog_repository.dart',
  'pubspec.yaml',
  ..._maintenanceHelpers,
];
const catalogStartHereTask = 'CATALOG-START-HERE-203';
const _catalogStartHerePaths = [
  'lib/features/catalog/data/catalog_repository.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  ..._maintenanceHelpers,
];
const _ulamShader = 'shaders/number_theory/ulam_spiral_gpu.frag';
const _sacksShader = 'shaders/number_theory/sacks_spiral_gpu.frag';
const fractalArtGalleriesTask = 'FRACTAL-ART-GALLERIES-01';
// Recorded and merged: later gallery growth appends its own stage below.
const fractalArtGalleryModuleIds = [
  'art_doyle_spiral_packing',
  'art_droste_spiral',
  'art_kali_mandala',
  'art_kaliset',
  'art_lacunary_boundary',
  'art_mondrian_subdivision',
  'art_pappus_chain',
  'art_phyllotaxis_spokes',
  'art_polygon_whirl_pentagon',
  'art_polygon_whirl_square',
  'art_prouhet_ternary_quilt',
  'art_recursive_ring_circles',
  'art_recursive_star_rosette',
  'art_superformula_bloom',
  'art_t_square',
  'art_thue_morse_quilt',
  'art_twisted_ring_circles',
  'art_vogel_phyllotaxis',
  'art_xor_munching_squares',
  'art_zone_plate_moire',
  'sculpture_branching_tree',
  'sculpture_cube_flake',
  'sculpture_dodecahedral_kifs',
  'sculpture_icosahedral_kifs',
  'sculpture_icosidodecahedral_kifs',
  'sculpture_inverted_menger',
  'sculpture_menger_geode',
  'sculpture_mosely_heavier',
  'sculpture_mosely_snowflake',
  'sculpture_octahedron_flake',
  'sculpture_recursive_pagoda',
  'sculpture_ridged_mountains',
  'sculpture_ring_of_rings',
  'sculpture_seashell_horn',
  'sculpture_sphereflake',
];
const _artGalleryShader =
    'shaders/ifs_and_geometric/art_gallery/fractal_art_gallery_gpu.frag';
const _sculptureGalleryShader =
    'shaders/3d_and_hypercomplex/raymarched_volumes/fractal_sculpture_gallery_gpu.frag';
// Six more sculptures on the existing sculpture shader, appended after the
// recorded gallery stage.
const sculptureGalleryBatch4Task = 'SCULPTURE-GALLERY-BATCH-04';
const sculptureGalleryBatch4ModuleIds = [
  'sculpture_coiled_coil',
  'sculpture_puzzle_ball',
  'sculpture_pythagoras_cube_tree',
  'sculpture_recursive_aqueduct',
  'sculpture_recursive_cube_frame',
  'sculpture_snow_crystal',
];
// Curved chaos games on their own shader, appended after sculpture batch 4.
const curvedChaosGamesTask = 'CURVED-CHAOS-GAMES-01';
const curvedChaosGameModuleIds = [
  'curved_chaos_game_curvature',
  'curved_chaos_game_hyperbolic',
  'curved_chaos_game_spherical',
];
const _curvedChaosShader =
    'shaders/ifs_and_geometric/curved_chaos_game_gpu.frag';
// Seven more 2D motifs on the existing art gallery shader, appended after the
// curved chaos games.
const artGalleryBatch5Task = 'ART-GALLERY-BATCH-05';
const artGalleryBatch5ModuleIds = [
  'art_ford_circles',
  'art_ford_circles_disc',
  'art_fractal_spirograph',
  'art_h_tree',
  'art_hitomezashi_stitching',
  'art_hyperbolic_tiling',
  'art_modular_times_table',
];
const _langtonAntPlaybackBase = 'b22c6f494e038a8f5d81c6e38902c8de1bf79350';
// Authorize the complete module replacement independently of its stage seal.
const _antPlaybackDeltaHash =
    'd5907c9207f2e12c076fcba7b6646d78643baa26cdae3d9456ab41cd6f886d4a';
const _latticeBase = 'a0c5015bc1ebf0e23777bffda295f35ac7c743ba';
const _removedLatticeShader =
    'shaders/cellular_and_stochastic/coupled_logistic_map_lattice_gpu.frag';
const _latticeDeltaHash =
    '30f9cc6b3f8f617266e36ac03e1fad0c4731c32dd894651a7854bd35bfbc7464';
const _langtonAntBase = 'df7183703bd6cb8e54744ae49fbbaff766bb4487';
const _removedAntShader =
    'shaders/cellular_and_stochastic/langton_ant_gpu.frag';
// Independent of the candidate seal. Re-sealing cannot approve a different
// module, shader record, preset, or parameter value in this successor.
const _langtonAntDeltaHash =
    'fac26c84b2d387fe47093ac6b658742d5fe334900e8dba1bb56d631a4be157a7';

// This stage may only append these inputs in shader order and add their
// defaults to the generated Default/Classic presets. Existing data is fixed.
const _escapeTimeUniformDefaults = <String, Map<String, double>>{
  'halley': {'relaxation': 1.0},
  'schroeder': {'relaxation': 1.0},
  'newton_z4': {'relaxation': 1.0},
  'newton_z5': {'relaxation': 1.0},
  'newton_z6': {'relaxation': 1.0},
  'bedhead': {'paramA': -0.81, 'paramB': -0.92},
  'chebyshev_halley_param': {'lambda': 0.0},
  'fractal_dream': {
    'paramA': 1.468,
    'paramB': 2.407,
    'paramC': 0.194,
    'paramD': 1.438
  },
  'gray_scott_rd': {'feedRate': 0.04, 'killRate': 0.06, 'scale': 5.0},
  'jason_rampe_1': {'paramA': 1.7, 'paramB': 1.7, 'paramC': 0.6, 'paramD': 1.2},
  'king': {'beta': 0.5},
  'magnetic_pendulum': {'friction': 0.01},
  'orbit_trap_point': {'trapReal': 0.0, 'trapImag': 0.0},
  'orbit_trap_ring': {'ringRadius': 0.01},
  'picard_mann_newton': {'alpha': 0.5},
  'symmetric_icon': {'lambda': 2.409, 'alpha': -2.5, 'symmetryOrder': 5.0},
  'traub_ostrowski': {'alpha': 1.0},
  'weierstrass_elliptic': {'g2': 4.0},
  'f0534_weierstrass_elliptic': {'g2': 4.0},
};
const syntheticCatalogAdditionTask = 'SYNTHETIC-CATALOG-ADDITION';

// Each real catalog addition must register its own exact policy here.
const epicyclesTask = 'EPICYCLES-579';
const _epicyclesView = 'lib/features/viewer/epicycles_view.dart';
const tesseractTask = 'TESSERACT-580';
const _tesseractView = 'lib/features/viewer/tesseract_view.dart';
const _quaternionJuliaId = 'quaternion_julia_3d';
const _quaternionJuliaShader =
    'shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_3d_gpu.frag';
const feedbackLoopTask = 'FEEDBACK-LOOP-582';
const _feedbackLoopView =
    'lib/features/renderer/widgets/renderer/feedback_loop_view.dart';
const sleTraceTask = 'SLE-TRACE-674';
const _sleView =
    'lib/features/renderer/widgets/renderer/sle_trace_view.dart';
const fkRandomClusterTask = 'FK-RANDOM-CLUSTER-678';
const _fkView =
    'lib/features/renderer/widgets/renderer/fk_random_cluster_view.dart';
const selfSimilarMeasureTask = 'SELF-SIMILAR-MEASURE-673';
const _measureView =
    'lib/features/renderer/widgets/renderer/self_similar_measure_view.dart';
const poissonVoronoiCrossingTask = 'POISSON-VORONOI-CROSSING-675';
const _vorView =
    'lib/features/renderer/widgets/renderer/poisson_voronoi_crossing_view.dart';
const uniformSpanningTreeTask = 'UNIFORM-SPANNING-TREE-676';
const _treeView =
    'lib/features/renderer/widgets/renderer/uniform_spanning_tree_view.dart';
const doubleDimerTask = 'DOUBLE-DIMER-677';
const _dimerView =
    'lib/features/renderer/widgets/renderer/double_dimer_view.dart';
const bakerMapTask = 'BAKER-MAP-764';
const _bakerShader = 'shaders/strange_attractors/baker_map_gpu.frag';
const henonRecurrenceTask = 'HENON-RECURRENCE-766';
const _henonView =
    'lib/features/renderer/widgets/renderer/henon_recurrence_view.dart';
const threeplyTask = 'THREEPLY-763';
const _threeplyShader = 'shaders/strange_attractors/threeply_gpu.frag';
const mengerSectionTask = 'MENGER-SECTION-769';
const _mengerSectionShader = 'shaders/ifs_and_geometric/raymarched_3d/menger_4d_slice_gpu.frag';
const cubicJuliaTask = 'CUBIC-JULIA-767';
const _cubicShader = 'shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_cubic_3d_gpu.frag';
const trajectoryCameraTask = 'ROTATABLE-TRAJECTORIES-771';
const _trajectoryCanvas =
    'lib/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
const dla3dTask = 'DLA-3D-768';
const _dlaView = 'lib/features/renderer/widgets/renderer/dla_3d_view.dart';
const _catalogAdditionPolicies = {
  trajectoryCameraTask: {
    'added_module_ids': ['lorenz_3d', 'rossler_3d'],
    'added_paths': ['lib/core/modules/fractals/trajectory_3d_module.dart'],
    'changed_paths': [
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/models/attractor_trajectory_settings.dart',
      'lib/core/models/fractal_view_state.dart',
      'lib/core/modules/attractor_trajectory.dart',
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/controls/module_control_sections.dart',
      'lib/features/export/batch_export_dialog.dart',
      'lib/features/fourier/services/fourier_offscreen_renderer.dart',
      'lib/features/renderer/models/fractal_render_snapshot.dart',
      _trajectoryCanvas,
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/features/viewer/export/viewer_export_actions.dart',
      'lib/features/viewer/fractal_viewer_screen.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/shared/widgets/fractal_math_summary.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  henonRecurrenceTask: {
    'added_module_ids': ['henon_recurrence'],
    'added_paths': [
      'lib/core/modules/fractals/henon_recurrence.dart',
      _henonView,
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/export/batch_export_dialog.dart',
      'lib/features/fourier/services/fourier_offscreen_renderer.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/features/viewer/export/viewer_export_actions.dart',
      'lib/features/viewer/fractal_viewer_screen.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  threeplyTask: {
    'added_module_ids': ['threeply'],
    'added_paths': [_threeplyShader],
    'changed_paths': [
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/modules/builders/escape_time_catalog/families/maps_attractors.dart',
      'lib/core/modules/fractal_mathematics.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/l10n/catalog_labels.dart',
      'pubspec.yaml',
      'test/migration/reference_render_test.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  mengerSectionTask: {
    'added_module_ids': ['menger_4d_slice'],
    'added_paths': [_mengerSectionShader],
    'changed_paths': [
      'lib/core/modules/builders/raymarched_3d/builder.dart',
      'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
      'lib/core/modules/fractal_mathematics.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/shared/widgets/fractal_math_summary.dart',
      'pubspec.yaml',
      'test/migration/reference_render_test.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  bakerMapTask: {
    'added_module_ids': ['baker_map'],
    'added_paths': [
      'lib/core/modules/fractals/baker_map_module.dart',
      _bakerShader,
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/shared/widgets/fractal_math_summary.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  cubicJuliaTask: {
    'added_module_ids': ['quaternion_julia_cubic_3d'],
    'added_paths': [
      'lib/core/modules/fractals/quaternion_julia_cubic_3d_module.dart',
      _cubicShader,
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/shared/widgets/fractal_math_summary.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  dla3dTask: {
    'added_module_ids': ['dla_3d'],
    'added_paths': [
      'lib/core/modules/fractals/dla_3d_module.dart',
      'lib/core/modules/fractals/dla_3d_model.dart',
      _dlaView,
    ],
    'changed_paths': [
      'lib/core/controllers/fractal_controller.dart',
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      ..._languageBindings,
      'lib/shared/widgets/fractal_math_summary.dart',
      'lib/features/export/batch_export_dialog.dart',
      'lib/features/fourier/services/fourier_offscreen_renderer.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/features/viewer/export/viewer_export_actions.dart',
      'lib/features/viewer/fractal_viewer_screen.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  sleTraceTask: {
    'added_module_ids': ['sle_trace'],
    'added_paths': [
      'lib/core/modules/fractals/sle_trace_model.dart',
      'lib/core/modules/fractals/sle_trace_module.dart',
      _sleView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  fkRandomClusterTask: {
    'added_module_ids': ['fk_random_cluster'],
    'added_paths': [
      'lib/core/modules/fractals/fk_random_cluster_model.dart',
      'lib/core/modules/fractals/fk_random_cluster_module.dart',
      _fkView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  selfSimilarMeasureTask: {
    'added_module_ids': ['self_similar_measure'],
    'added_paths': [
      'lib/core/modules/fractals/self_similar_measure_model.dart',
      'lib/core/modules/fractals/self_similar_measure_module.dart',
      _measureView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  poissonVoronoiCrossingTask: {
    'added_module_ids': ['poisson_voronoi_crossing'],
    'added_paths': [
      'lib/core/modules/fractals/poisson_voronoi_crossing_model.dart',
      'lib/core/modules/fractals/poisson_voronoi_crossing_module.dart',
      _vorView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  uniformSpanningTreeTask: {
    'added_module_ids': ['uniform_spanning_tree'],
    'added_paths': [
      'lib/core/modules/fractals/uniform_spanning_tree_model.dart',
      'lib/core/modules/fractals/uniform_spanning_tree_module.dart',
      _treeView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  doubleDimerTask: {
    'added_module_ids': ['double_dimer'],
    'added_paths': [
      'lib/core/modules/fractals/double_dimer_model.dart',
      'lib/core/modules/fractals/double_dimer_module.dart',
      _dimerView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'lib/shared/widgets/fractal_math_summary.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  feedbackLoopTask: {
    'added_module_ids': ['feedback_loop'],
    'added_paths': [
      'lib/core/modules/fractals/feedback_loop_frame.dart',
      'lib/core/modules/fractals/feedback_loop_module.dart',
      _feedbackLoopView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/export/export_options_sheet.dart',
      'lib/features/presets/preset_sheet.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/features/viewer/dialogs/viewer_dialogs.dart',
      'lib/features/viewer/fractal_viewer_screen.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  tesseractTask: {
    'added_module_ids': ['tesseract'],
    'added_paths': [
      'lib/core/modules/fractals/tesseract_module.dart',
      _tesseractView,
    ],
    'changed_paths': [
      'lib/core/modules/fractals/quaternion_julia_3d_module.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      _quaternionJuliaShader,
      'test/migration/support/physical_events_oracle.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },

  epicyclesTask: {
    'added_module_ids': ['epicycles'],
    'added_paths': [
      'lib/core/modules/fractals/epicycles_module.dart',
      _epicyclesView,
    ],
    'changed_paths': [
      'lib/core/modules/module_registry.dart',
      'lib/features/catalog/data/catalog_repository.dart',
      'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  recamanArcsTask: {
    'added_module_ids': ['recaman_arcs'],
    'added_paths': [
      'lib/core/modules/fractals/recaman_arcs_module.dart',
      'shaders/number_theory/recaman_arcs_gpu.frag',
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  zetaCriticalStripTask: {
    'added_module_ids': ['zeta_critical_strip'],
    'added_paths': [
      'lib/core/modules/fractals/zeta_critical_strip_module.dart',
      'shaders/number_theory/zeta_critical_strip_gpu.frag',
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
      'lib/features/viewer/rendering/cpu_fallback_pane.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  ulamSpiralTask: {
    'added_module_ids': ['ulam_spiral'],
    'added_paths': [
      'lib/core/modules/fractals/ulam_spiral_module.dart',
      _ulamShader,
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  sacksSpiralTask: {
    'added_module_ids': ['sacks_spiral'],
    'added_paths': [
      'lib/core/modules/fractals/sacks_spiral_module.dart',
      _sacksShader,
    ],
    'changed_paths': [
      'lib/core/modules/fractal_mathematics.dart',
      'lib/core/modules/module_registry.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  fractalArtGalleriesTask: {
    'added_module_ids': fractalArtGalleryModuleIds,
    'added_paths': [
      'lib/core/modules/builders/escape_time_catalog/research_batches/batch_33_fractal_art_gallery.dart',
      'lib/core/modules/builders/raymarched_3d/fractal_sculpture_gallery.dart',
      _sculptureGalleryShader,
      _artGalleryShader,
    ],
    'changed_paths': [
      'lib/core/modules/builders/escape_time_catalog.dart',
      'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  sculptureGalleryBatch4Task: {
    'added_module_ids': sculptureGalleryBatch4ModuleIds,
    'added_paths': <String>[],
    'changed_paths': [
      'lib/core/modules/builders/raymarched_3d/fractal_sculpture_gallery.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      _sculptureGalleryShader,
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  curvedChaosGamesTask: {
    'added_module_ids': curvedChaosGameModuleIds,
    'added_paths': [
      'lib/core/modules/builders/escape_time_catalog/research_batches/batch_34_curved_chaos_games.dart',
      _curvedChaosShader,
    ],
    'changed_paths': [
      'lib/core/modules/builders/escape_time_catalog.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  artGalleryBatch5Task: {
    'added_module_ids': artGalleryBatch5ModuleIds,
    'added_paths': <String>[],
    'changed_paths': [
      'lib/core/modules/builders/escape_time_catalog/research_batches/batch_33_fractal_art_gallery.dart',
      'lib/l10n/app_localizations.dart',
      'lib/l10n/app_localizations_en.dart',
      'lib/l10n/app_localizations_es.dart',
      'pubspec.yaml',
      _artGalleryShader,
      'test/migration/support/visual_presentation_evolution.dart',
    ],
  },
  syntheticCatalogAdditionTask: {
    'added_module_ids': ['synthetic_catalog_module'],
    'added_paths': [
      'lib/features/catalog/data/synthetic_catalog_module.dart',
      'shaders/synthetic_catalog_module.frag',
    ],
    'changed_paths': [
      'lib/features/catalog/data/catalog_repository.dart',
      'pubspec.yaml',
    ],
  },
};
const _catalogStageKeys = {
  'kind',
  'added_module_ids',
  'added_paths',
  'changed_paths',
};
bool isCatalogAdditionTask(Object? task) =>
    _catalogAdditionPolicies.containsKey(task);

const _equal = DeepCollectionEquality();
const _proofPaths = [
  'test/migration/visual_presentation_evolution_test.dart',
  'test/migration/support/visual_presentation_evolution.dart',
  'test/migration/support/baseline_inventory.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/reference_capture.dart',
  'test/migration/reference_render_test.dart',
  'test/migration/support/randomization_oracle.dart',
  'test/migration/randomization_oracle_test.dart',
];
const _surfacePaths = [
  'lib/features/viewer/fractal_viewer_screen.dart',
  'shaders/shared/surface_lighting.glsl',
  'lib/core/modules/builders/raymarched_3d/builder.dart',
  'lib/core/controllers/fractal_controller.dart',
  'test/migration/support/physical_events_oracle.dart',
  'test/migration/support/visual_presentation_evolution.dart',
  'shaders/legacy/raymarched_3d/mandelbulb.frag',
  'shaders/3d_and_hypercomplex/raymarched_volumes/mandelbox_3d_gpu.frag',
  'lib/core/modules/fractals/mandelbulb_module.dart',
  'lib/core/modules/fractals/mandelbox_module.dart',
  'lib/l10n/app_localizations.dart',
  'lib/l10n/app_localizations_en.dart',
  'lib/l10n/app_localizations_es.dart',
  visualFixture,
  'pubspec.yaml',
];
const _defaultsPaths = [
  'lib/core/controllers/fractal_controller.dart',
  'test/migration/state_replay_test.dart',
  'test/migration/support/visual_presentation_evolution.dart',
  'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
  'lib/core/modules/builders/escape_time_catalog/families/convergent_root_finding.dart',
  'lib/core/modules/builders/escape_time/builder.dart',
  'lib/core/modules/builders/built_in_preset_contract.dart',
];

// #11 approves only these recorded runtime differences, not arbitrary changes
// to replay paths. Pin the complete leaf-delta bundle independently of the
// candidate seal, which a changed stage can recompute.
const _curatedRuntimeDocuments = {
  'state-replay',
  'param-interpolation',
  'physical-events',
};
const _curatedRuntimeDeltaHash =
    'e14030b3249bbbda9ffb08a309bf304165389a1130a71017f682c55c03331213';

String visualHash(Object? value) =>
    sha256.convert(utf8.encode(canonicalJson(value))).toString();
void visualRequire(bool condition, String message) {
  if (!condition) throw StateError('Visual presentation: $message');
}

Map _copy(Map value) => jsonDecode(jsonEncode(value)) as Map;

List<Map>? _diskStages;
List<Map>? _orderedDiskStages;
final _validatedDiskStages = Expando<bool>();

/// Load the checkout's evidence once per isolate as a deeply read-only snapshot.
/// Tamper cases should copy the stage they intend to change.
List<Map> readVisualStages() => _diskStages ??= _readVisualStages();

/// Decode active files into immutable logical stages, independent of file order.
/// [orderedVisualStages] still checks policy, seals and full bundle adjacency.
List<Map> decodeVisualStages(Iterable<String> records) {
  final stages = <Map>[];
  final identities = <String>{};
  final children = <String, Map>{};
  for (final text in records) {
    // The reviver sees every property, even those overwritten by a duplicate
    // JSON key. Each completed object must account for all of its properties.
    var properties = 0;
    final stage =
        jsonDecode(
              text,
              reviver: (key, value) {
                if (key is String) properties++;
                if (value is Map) {
                  properties -= value.length;
                  return Map.unmodifiable(value);
                }
                if (value is List) return List.unmodifiable(value);
                return value;
              },
            )
            as Map;
    visualRequire(properties == 0, 'duplicate JSON key in ${stage['task']}');
    final identity = stage['candidate_identity'];
    visualRequire(
      stage['task'] != viewerExportStateTask,
      'archived candidate cannot be active',
    );
    visualRequire(
      identity is String && identities.add(identity),
      'missing or ambiguous candidate identity $identity',
    );
    final schema = stage['schema'];
    visualRequire(
      schema is int && (schema == 1 || schema == 2),
      'unknown stage schema $schema',
    );
    if (schema == 1) {
      stages.add(stage);
    } else {
      final parent = stage['parent_identity'];
      visualRequire(
        parent is String && _bindingHash.hasMatch(parent),
        'invalid parent_identity for ${stage['task']}',
      );
      visualRequire(!children.containsKey(parent), 'fork at parent $parent');
      children[parent as String] = stage;
    }
  }
  // Each full anchor starts a run. Appending expanded children to this queue
  // resolves arbitrarily long runs without recursion or a filename convention.
  for (var i = 0; i < stages.length; i++) {
    final parent = stages[i];
    final child = children.remove(parent['candidate_identity']);
    if (child != null) stages.add(_expandVisualStage(child, parent));
  }
  visualRequire(
    children.isEmpty,
    'missing active parent or cyclic patch chain: ${children.keys.firstOrNull}',
  );
  return List.unmodifiable(stages);
}

final _bindingHash = RegExp(r'^[a-f0-9]{64}$');

Map _expandVisualStage(Map patch, Map parent) {
  visualRequire(
    !patch.containsKey('binding_maps'),
    'schema 2 has binding_maps',
  );
  final changes = patch['binding_changes'];
  visualRequire(
    changes is List && changes.isNotEmpty,
    'expected nonempty binding_changes',
  );
  final prior = parent['binding_maps'] as Map;
  final changed = <String, Map>{};
  var previousMap = '', previousPath = '';
  for (final change in changes as List) {
    visualRequire(
      change is Map &&
          _equal.equals(change.keys.toSet(), {
            'map',
            'path',
            'before',
            'after',
          }),
      'binding change keys',
    );
    final name = change['map'], path = change['path'];
    visualRequire(
      name is String &&
          prior.containsKey(name) &&
          path is String &&
          path.isNotEmpty,
      'unknown binding map or path $name/$path',
    );
    visualRequire(
      previousMap.compareTo(name as String) < 0 ||
          (previousMap == name && previousPath.compareTo(path as String) < 0),
      'duplicate or unsorted binding change $name/$path',
    );
    previousMap = name;
    previousPath = path as String;
    final old = change['before'], next = change['after'];
    for (final hash in [old, next]) {
      visualRequire(
        hash == null || (hash is String && _bindingHash.hasMatch(hash)),
        'invalid binding hash $name/$path',
      );
    }
    visualRequire(old != next, 'no-op binding change $name/$path');
    final before = prior[name]['after'] as Map;
    visualRequire(
      before[path] == old && before.containsKey(path) == (old != null),
      'before does not match parent $name/$path',
    );
    final after = changed.putIfAbsent(name, () => Map.of(before));
    if (next == null) {
      after.remove(path);
    } else {
      after[path] = next;
    }
  }
  final stage = Map.of(patch)
    ..remove('parent_identity')
    ..remove('binding_changes')
    ..['schema'] = 1
    ..['binding_maps'] = Map.unmodifiable({
      for (final name in prior.keys)
        name: Map.unmodifiable({
          'before': prior[name]['after'],
          'after': changed.containsKey(name)
              ? Map.unmodifiable(changed[name]!)
              : prior[name]['after'],
        }),
    });
  return Map.unmodifiable(stage);
}

List<Map> _readVisualStages() {
  final directory = Directory(visualStageRoot);
  final archive = Directory('$visualStageRoot/archived-candidates');
  final archived = validateVisualArchive({
    if (archive.existsSync())
      for (final entry in archive.listSync(recursive: true, followLinks: false))
        entry.path.substring(archive.path.length + 1):
            entry is File ? entry.readAsBytesSync() : <int>[],
  });
  final files = directory.listSync().whereType<File>().toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final stages =
      decodeVisualStages(files.map((file) => file.readAsStringSync()));
  for (final stage in stages) {
    _validatedDiskStages[stage] = false;
  }
  visualRequire(!stages.any((s) => s['task'] == syntheticCatalogAdditionTask),
      'synthetic catalog addition cannot be loaded from disk');
  final historical = orderedVisualStages([
    ...stages.where(
        (s) => [visualProofTask, shaderCacheRecoveryTask].contains(s['task'])),
    archived,
  ]);
  visualRequire(
      _equal.equals(historical.map((s) => s['task']).toList(),
          [visualProofTask, shaderCacheRecoveryTask, viewerExportStateTask]),
      'exact archived historical chain');
  return stages;
}

/// The one historical sibling is mandatory custody, never an active DAG edge.
Map validateVisualArchive(Map<String, List<int>> entries) {
  visualRequire(
      _equal.equals(entries.keys.toSet(), {'viewer-export-state.json'}),
      'exact archived candidate inventory');
  final bytes = entries['viewer-export-state.json']!;
  visualRequire(
      sha256.convert(bytes).toString() ==
          '6487cb8d58956c4610c60b39fc9b33d8939af3db24bc98bbdf9023192a2663e7',
      'archived candidate raw hash');
  final stage = jsonDecode(utf8.decode(bytes)) as Map;
  visualRequire(
      stage['task'] == viewerExportStateTask &&
          stage['base_revision'] == '92a36981966eddc4b48a6d7c6820bf39e7e8ac25',
      'archived candidate identity');
  validateVisualStage(stage);
  return stage;
}

/// Complete maps are evidence, not a wildcard for future paths or hashes.
void validateVisualStage(Map stage,
    {List<MaintenanceStage> policies = maintenanceStages}) {
  // A caller-supplied stage or policy can change after a successful check.
  final diskStage = identical(policies, maintenanceStages)
      ? _validatedDiskStages[stage]
      : null;
  if (diskStage == true) return;
  final maintenancePolicy =
      policies.where((policy) => policy.task == stage['task']).firstOrNull;
  final catalogPolicy = _catalogAdditionPolicies[stage['task']];
  final mandelbrotPerturbation = stage['task'] == mandelbrotPerturbationTask;
  final bindsSemanticsTest =
      mandelbrotPerturbation || stage['task'] == 'DEEP-ZOOM-LIMIT-551';
  visualRequire(
      _equal.equals(stage.keys.toSet(), {
        'schema',
        'task',
        'base_revision',
        'binding_maps',
        'semantic_deltas',
        'compiled_artifacts',
        'candidate_identity',
        if (catalogPolicy != null) ..._catalogStageKeys,
        if (bindsSemanticsTest) 'module_semantics_test_binding',
      }),
      'stage keys');
  if (catalogPolicy != null) {
    visualRequire(stage['kind'] == 'catalog-addition', 'catalog addition kind');
    for (final entry in catalogPolicy.entries) {
      visualRequire(_equal.equals(stage[entry.key], entry.value),
          'catalog addition policy ${entry.key}');
    }
  }
  if (bindsSemanticsTest) {
    final self = stage['module_semantics_test_binding'] as Map;
    visualRequire(
        _equal.equals(self.keys.toSet(), {'before', 'after'}) &&
            self.values.every(
                (v) => v is String && RegExp(r'^[a-f0-9]{64}$').hasMatch(v)) &&
            self['before'] != self['after'],
        'module-semantics test binding');
  }
  final allowed = maintenancePolicy?.allowedPaths ??
      switch (stage['task']) {
        visualProofTask => _proofPaths,
        visualSurfaceTask => _surfacePaths,
        visualDefaultsTask => _defaultsPaths,
        mandelbrotPaletteTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
            'test/migration/support/physical_events_oracle.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        editGlideTask => _editGlidePaths,
        editChoiceGlideTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/controllers/params/fractal_param_randomizer.dart',
            'test/migration/param_interpolation_oracle_test.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        editRandomizeTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'test/migration/param_interpolation_oracle_test.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        cellularSpiralTask => const [
            'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
            'lib/core/modules/builders/shared_catalogs/shared_residual_ca_catalog.dart',
            'lib/core/modules/fractals/sacks_spiral_module.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        threeDRangeTask => const [
            'lib/core/modules/builders/raymarched_3d/builder.dart',
            'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
            'lib/core/modules/common_params.dart',
            'lib/core/modules/fractals/quaternion_julia_cubic_3d_module.dart',
            'lib/core/modules/fractals/recursive_sine_sphere_module.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        curveTilingRangeTask => const [
            'lib/core/modules/builders/escape_time_catalog.dart',
            'lib/core/modules/builders/escape_time_catalog/families/ifs_geometric_fractals.dart',
            'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_25_ninth_wave_research.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_26_tenth_wave_research.dart',
            'lib/core/modules/builders/shared_catalogs/shared_exact_escape_catalog.dart',
            'lib/core/modules/builders/shared_catalogs/shared_number_theory_catalog.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        tricornEightJuliaTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        escapeEditTask => const [
            'lib/core/modules/builders/escape_time/builder.dart',
            'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_24_eighth_wave_research.dart',
            'lib/core/modules/builders/raymarched_3d/builder.dart',
            'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
            'lib/core/modules/common_params.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        threeDEditDrawsTask => const [
            'lib/core/modules/builders/raymarched_3d/builder.dart',
            'lib/core/modules/builders/raymarched_3d/catalog_impl.dart',
            'lib/core/modules/builders/raymarched_3d/fractal_sculpture_gallery.dart',
            'lib/core/modules/common_params.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        artStochasticRangeTask => const [
            'lib/core/controllers/params/fractal_param_randomizer.dart',
            'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
            'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_20_next_wave_research.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_24_eighth_wave_research.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_30_high_impact_visuals.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_33_fractal_art_gallery.dart',
            'lib/core/modules/builders/shared_catalogs/shared_julia_catalog.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        shipTricornRangeTask => const [
            'lib/core/modules/builders/escape_time_catalog.dart',
            'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_1.dart',
            'lib/core/modules/builders/shared_catalogs/shared_escape_power_catalog.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        randomRangeTask => const [
            'lib/core/controllers/params/fractal_param_randomizer.dart',
            'lib/core/models/fractal_parameter.dart',
            'lib/core/modules/builders/escape_time_catalog.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_1.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        startHerePaletteTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart',
            'lib/core/modules/fractals/julia_module.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        juliaUniformOrderTask => const [
            'lib/core/modules/builders/escape_time/builder.dart',
            'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
            'test/migration/support/provenance_transition.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        offsetDefaultViewsTask => offsetDefaultViewsPaths,
        viewerZoomTask => const [
            ...focalZoomClampPaths,
            'lib/core/models/deep_point.dart',
            'lib/core/modules/escape_time_perturb_module.dart',
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/viewer/diagnostics/gpu_health_probe.dart',
            'lib/features/viewer/fractal_viewer_screen.dart',
            _perturbationShader,
          ],
        focalZoomClampTask || cantorFocalZoomTask || rotationLockFlingTask =>
          focalZoomClampPaths,
        catalogDefaultFramingTask => catalogDefaultFramingPaths,
        ifsCurveFramingTask => ifsCurveFramingPaths,
        ifsSetFramingTask => ifsSetFramingPaths,
        defaultViewFraming779Task => defaultViewFraming779Paths,
        fibonacciWordFramingTask => fibonacciWordFramingPaths,
        sierpinskiPentagonFramingTask => sierpinskiPentagonFramingPaths,
        tentMapFramingTask => tentMapFramingPaths,
        ellipticTask => const [
            _ellipticShader,
            'lib/core/modules/builders/shared_catalogs/shared_exact_escape_catalog.dart',
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/services/platform/deep_link_codec.dart',
            ..._maintenanceHelpers,
          ],
        expZSquaredFramingTask => expZSquaredFramingPaths,
        elementaryCaTask => const [
            _elementaryCaShader,
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/modules/fractal_mathematics.dart',
            'lib/core/modules/fractals/coupled_logistic_lattice.dart',
            'lib/features/export/batch_export_dialog.dart',
            'lib/features/fourier/services/fourier_offscreen_renderer.dart',
            'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
            'lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            'lib/features/renderer/cpu/pipeline/cpu_render_isolate.dart',
            'lib/features/renderer/policy/backend_policy.dart',
            'lib/features/renderer/policy/render_plan.dart',
            'lib/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/viewer/diagnostics/gpu_health_probe.dart',
            'lib/features/viewer/export/viewer_export_actions.dart',
            'lib/features/viewer/fractal_viewer_screen.dart',
            'lib/shared/widgets/fractal_math_summary.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            ..._languageBindings,
            ..._maintenanceHelpers,
          ],
        simonbrotTask => const [
            _simonbrotShader,
            'lib/core/modules/builders/escape_time_catalog/families/new_escape_time_fractals.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            'lib/l10n/catalog_labels.dart',
            ..._maintenanceHelpers,
          ],
        tangentFramingTask => const [
            _tangentShader,
            'lib/core/modules/builders/escape_time_catalog/families/trigonometric.dart',
            'lib/core/controllers/fractal_controller.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            ..._maintenanceHelpers,
          ],
        cosPlusOneFramingTask => const [
            'lib/core/modules/builders/shared_catalogs/shared_escape_expression_catalog.dart',
            ..._maintenanceHelpers,
          ],
        magnetTypeOneFramingTask => magnetTypeOneFramingPaths,
        burningSixJuliaTask => burningSixJuliaPaths,
        multirotPlanesFramingTask => multirotPlanesFramingPaths,
        chebyshevJuliaBandsTask => chebyshevJuliaBandsPaths,
        chenDadrasTrajectoriesTask => chenDadrasTrajectoriesPaths,
        boualiTrajectoryTask => boualiTrajectoryPaths,
        traceBandsTask => traceBandsPaths,
        gallery3dFormulasTask => gallery3dFormulasPaths,
        galleryAttractorsTask => galleryAttractorsPaths,
        galleryRootFindingTask => galleryRootFindingPaths,
        galleryCellularTask => galleryCellularPaths,
        galleryGeometryTask => galleryGeometryPaths,
        catalogFamiliesTask => const [
            'lib/core/modules/fractal_mathematics.dart',
            'lib/shared/widgets/fractal_math_summary.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            ..._catalogLabelPaths,
            ..._languageBindings,
            ..._maintenanceHelpers,
          ],
        mandelboxFramingTask => mandelboxFramingPaths,
        foldedSpaceTask => const [
            'lib/core/modules/fractals/mandelbox_module.dart',
            ..._maintenanceHelpers,
          ],
        deltoidFramingTask => deltoidFramingPaths,
        phoenixJuliaFramingTask => phoenixJuliaFramingPaths,
        logPolarZoomTask => const [
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        branchingTreeTask => const [
            'lib/core/controllers/input/fractal_view_input_bounds.dart',
            'lib/core/modules/builders/raymarched_3d/builder.dart',
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            _sculptureGalleryShader,
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        mandelbulbFramingTask => const [
            'lib/core/modules/fractals/mandelbulb_module.dart',
            ..._maintenanceHelpers,
          ],
        sierpinskiTriangleFramingTask => const [
            ...catalogDefaultFramingPaths,
            _sierpinskiTriangleShader,
            'test/migration/support/reference_capture.dart',
          ],
        optionCopyTask => const [
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_de.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            'lib/l10n/app_localizations_pt.dart',
            ..._maintenanceHelpers,
          ],
        reliefPaletteNamesTask => const [
            'lib/core/models/palette/built_in_palette_names.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            ..._maintenanceHelpers,
          ],
        lifeLikeB000ExploreTask => _lifeLikeB000ExplorePaths,
        gyroidEchoOrbitTask => _gyroidEchoOrbitPaths,
        catalogStartHereTask => _catalogStartHerePaths,
        escapeTimeUniformDefaultsTask => const [
            'lib/core/modules/builders/escape_time_catalog/families/convergent_root_finding.dart',
            'lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart',
            'lib/core/modules/builders/escape_time_catalog/families/rational_polynomial.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart',
            'lib/core/modules/builders/shared_catalogs/shared_exact_escape_catalog.dart',
            'test/migration/support/provenance_transition.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        juliaDeDeepZoomTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/controllers/input/fractal_view_input_bounds.dart',
            'lib/core/modules/builders/escape_time/builder.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'shaders/escape_time_family/julia_variants/julia_de_gpu.frag',
            ..._maintenanceHelpers,
          ],
        newtonZ5DeepZoomTask => const [
            'lib/core/modules/builders/escape_time/builder.dart',
            'shaders/root_finding/newton_z5_gpu.frag',
            ..._maintenanceHelpers,
          ],
        integerPowersTask => const [
            'lib/core/controllers/input/fractal_view_input_bounds.dart',
            'lib/core/modules/escape_time_perturb_module.dart',
            'lib/core/services/platform/deep_link_codec.dart',
            _referenceOrbitWorker,
            'lib/features/looper/looper_controller.dart',
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/viewer/diagnostics/gpu_health_probe.dart',
            _perturbationShader,
            'shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag',
            ..._maintenanceHelpers,
          ],
        extraJuliaTask => const [
            'lib/core/modules/escape_time_perturb_module.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            _perturbationShader,
            ..._maintenanceHelpers,
          ],
        scaledPerturbationTask => const [
            'lib/core/modules/escape_time_perturb_module.dart',
            _referenceOrbitWorker,
            'lib/core/services/rendering/perturb_orbit_texture.dart',
            _perturbationShader,
            ..._maintenanceHelpers,
          ],
        deepZoomPerturbationTask => const [
            'lib/core/modules/escape_time_perturb_module.dart',
            'lib/features/fourier/services/fourier_offscreen_renderer.dart',
            'lib/features/renderer/widgets/canvas/fractal_canvas.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            _perturbationShader,
            ..._maintenanceHelpers,
          ],
        mandelbrotPerturbationTask => const [
            'lib/core/modules/escape_time_perturb_module.dart',
            'lib/core/modules/mandelbrot_df2_module.dart',
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            _perturbationShader,
            'shaders/legacy/precision/mandelbrot_df2.frag',
            'test/migration/support/replay_codec.dart',
            ..._maintenanceHelpers,
          ],
        mandelbrotDf2Task => const [
            'lib/core/modules/mandelbrot_df2_module.dart',
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'shaders/legacy/precision/mandelbrot_df2.frag',
            'test/migration/support/provenance_transition.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        lyapunovTask => const [
            'lib/core/modules/builders/escape_time_catalog/families/lyapunov.dart',
            'lib/core/modules/fractal_mathematics.dart',
            'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            'lib/features/renderer/cpu/pipeline/cpu_render_isolate.dart',
            'lib/features/viewer/chrome/fractal_controls_hud.dart',
            'lib/features/viewer/export/viewer_export_actions.dart',
            'lib/features/viewer/fractal_viewer_screen.dart',
            'lib/features/viewer/rendering/cpu_fallback_pane.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            ..._maintenanceHelpers,
            ..._languageBindings,
            _lyapunovShader,
          ],
        lazySusanTask => const [
            'lib/core/models/fractal_parameter.dart',
            'lib/core/modules/builders/escape_time_catalog/research_batches/batch_18_web_researched.dart',
            'lib/core/modules/fractal_mathematics.dart',
            'lib/features/looper/looper_controller.dart',
            'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            'lib/features/renderer/cpu/pipeline/cpu_render_isolate.dart',
            'lib/features/renderer/policy/precision_ladder_policy.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/viewer/diagnostics/gpu_health_probe.dart',
            'lib/features/viewer/export/viewer_export_actions.dart',
            'lib/features/viewer/fractal_viewer_screen.dart',
            'lib/features/viewer/rendering/cpu_fallback_pane.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            'lib/l10n/catalog_labels.dart',
            ..._maintenanceHelpers,
            ..._languageBindings,
            _flameShader,
          ],
        latticeTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
            'lib/core/modules/fractal_mathematics.dart',
            'lib/core/modules/module_registry.dart',
            'lib/features/catalog/data/catalog_repository.dart',
            'lib/features/export/batch_export_dialog.dart',
            'lib/features/fourier/services/fourier_offscreen_renderer.dart',
            'lib/features/renderer/cpu/cpu_fractal_renderer.dart',
            'lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            'lib/features/renderer/cpu/pipeline/cpu_render_isolate.dart',
            'lib/features/renderer/policy/render_plan.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/viewer/export/viewer_export_actions.dart',
            'lib/features/viewer/fractal_viewer_screen.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            'lib/shared/widgets/fractal_math_summary.dart',
            'pubspec.yaml',
            ..._languageBindings,
            ..._maintenanceHelpers,
          ],
        langtonAntTask => const [
            'lib/core/controllers/fractal_controller.dart',
            'lib/core/controllers/params/fractal_param_randomizer.dart',
            'lib/core/controllers/params/fractal_param_value_normalizer.dart',
            'lib/core/models/fractal_parameter.dart',
            'lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart',
            'lib/core/modules/fractal_mathematics.dart',
            'lib/core/modules/fractal_module.dart',
            'lib/core/modules/module_registry.dart',
            'lib/core/widgets/catalog_thumbnail.dart',
            'lib/features/controls/param_control_plan.dart',
            'lib/features/renderer/cpu/formulas/cpu_formulas.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/export/batch_export_dialog.dart',
            'lib/features/viewer/chrome/fractal_controls_hud.dart',
            'lib/features/viewer/chrome/viewer_tools.dart',
            'lib/features/viewer/diagnostics/viewer_gpu_health.dart',
            'lib/features/viewer/dialogs/viewer_dialogs.dart',
            'lib/features/viewer/export/viewer_export_actions.dart',
            'lib/features/viewer/fractal_viewer_screen.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            'pubspec.yaml',
            'test/migration/support/baseline_inventory.dart',
            'test/migration/support/provenance_transition.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        langtonAntPlaybackTask => const [
            'lib/core/modules/fractal_module.dart',
            'lib/core/modules/fractals/langton_ant_frame.dart',
            'lib/core/modules/fractals/langton_ant_module.dart',
            'lib/features/renderer/widgets/renderer/fractal_renderer.dart',
            'lib/features/viewer/langton_ant_view.dart',
            'lib/l10n/app_localizations.dart',
            'lib/l10n/app_localizations_en.dart',
            'lib/l10n/app_localizations_es.dart',
            'test/migration/support/provenance_transition.dart',
            'test/migration/support/visual_presentation_evolution.dart',
          ],
        _ when catalogPolicy != null => const <String>[],
        _ => throw StateError(
            'Visual presentation: unknown task ${stage['task']}'),
      };
  visualRequire(
      stage['schema'] == 1 &&
          RegExp(r'^[a-f0-9]{40}$').hasMatch(stage['base_revision'] as String),
      'stage identity');
  final maintenance = maintenancePolicy != null;
  final editRandomize = stage['task'] == editRandomizeTask;
  final editGlide = stage['task'] == editGlideTask;
  final randomRange = _randomRangeDeltaHashes.containsKey(stage['task']);
  final editChoiceGlide = stage['task'] == editChoiceGlideTask;
  final catalogVisibility = stage['task'] == catalogStartHereTask ||
      stage['task'] == lifeLikeB000ExploreTask;
  final gyroidEchoOrbit = stage['task'] == gyroidEchoOrbitTask;
  final offsetDefaultViews = stage['task'] == offsetDefaultViewsTask;
  final viewerZoom = stage['task'] == viewerZoomTask;
  final focalZoomClamp = stage['task'] == focalZoomClampTask;
  final cantorFocalZoom = stage['task'] == cantorFocalZoomTask;
  final rotationLockFling = stage['task'] == rotationLockFlingTask;
  final catalogDefaultFraming = stage['task'] == catalogDefaultFramingTask;
  final ifsCurveFraming = stage['task'] == ifsCurveFramingTask;
  final ifsSetFraming = stage['task'] == ifsSetFramingTask;
  final defaultViewFraming779 = stage['task'] == defaultViewFraming779Task;
  final fibonacciWordFraming = stage['task'] == fibonacciWordFramingTask;
  final sierpinskiPentagonFraming = stage['task'] == sierpinskiPentagonFramingTask;
  final tentMapFraming = stage['task'] == tentMapFramingTask;
  final elliptic = stage['task'] == ellipticTask;
  final expZSquaredFraming = stage['task'] == expZSquaredFramingTask;
  final elementaryCa = stage['task'] == elementaryCaTask;
  final simonbrot = stage['task'] == simonbrotTask;
  final tangentFraming = stage['task'] == tangentFramingTask;
  final cosPlusOneFraming = stage['task'] == cosPlusOneFramingTask;
  final magnetTypeOneFraming = stage['task'] == magnetTypeOneFramingTask;
  final burningSixJulia = stage['task'] == burningSixJuliaTask;
  final multirotPlanesFraming = stage['task'] == multirotPlanesFramingTask;
  final chebyshevJuliaBands = stage['task'] == chebyshevJuliaBandsTask;
  final traceBands = stage['task'] == traceBandsTask;
  final boualiTrajectory = stage['task'] == boualiTrajectoryTask;
  final gallery3dFormulas = stage['task'] == gallery3dFormulasTask;
  final galleryAttractors = stage['task'] == galleryAttractorsTask;
  final galleryRootFinding = stage['task'] == galleryRootFindingTask;
  final galleryCellular = stage['task'] == galleryCellularTask;
  final galleryGeometry = stage['task'] == galleryGeometryTask;
  final catalogFamilies = stage['task'] == catalogFamiliesTask;
  final chenDadrasTrajectories = stage['task'] == chenDadrasTrajectoriesTask;
  final mandelboxFraming = stage['task'] == mandelboxFramingTask;
  final foldedSpace = stage['task'] == foldedSpaceTask;
  final deltoidFraming = stage['task'] == deltoidFramingTask;
  final phoenixJuliaFraming = stage['task'] == phoenixJuliaFramingTask;
  final logPolarZoom = stage['task'] == logPolarZoomTask;
  final branchingTree = stage['task'] == branchingTreeTask;
  final mandelbulbFraming = stage['task'] == mandelbulbFramingTask;
  final sierpinskiTriangleFraming =
      stage['task'] == sierpinskiTriangleFramingTask;
  final reliefPaletteNames = stage['task'] == reliefPaletteNamesTask;
  final precisionChange = stage['task'] == mandelbrotDf2Task;
  final deepZoomPerturbation = stage['task'] == deepZoomPerturbationTask;
  final juliaDe = stage['task'] == juliaDeDeepZoomTask;
  final newtonZ5 = stage['task'] == newtonZ5DeepZoomTask;
  final lyapunov = stage['task'] == lyapunovTask;
  final lazySusan = stage['task'] == lazySusanTask;
  final lattice = stage['task'] == latticeTask;
  if (lattice) {
    visualRequire(stage['base_revision'] == _latticeBase, 'lattice base');
  }
  final exactAnt = stage['task'] == langtonAntTask;
  final antPlayback = stage['task'] == langtonAntPlaybackTask;
  if (exactAnt) {
    visualRequire(stage['base_revision'] == _langtonAntBase, 'exact ant base');
  }
  if (antPlayback) {
    visualRequire(
        stage['base_revision'] == _langtonAntPlaybackBase, 'ant playback base');
  }
  final maps = stage['binding_maps'] as Map;
  visualRequire(
      _equal.equals(maps.keys.toSet(), {
        'modules',
        'parameters',
        'presets',
        'capabilities',
        'shader-contracts',
        'state-replay',
        'precision-replay',
        'param-interpolation',
        'physical-events',
        'randomization',
        'reference',
      }),
      'complete map inventory');
  var changed = false;
  final addedPaths = <String>{};
  final changedPaths = <String>{};
  for (final entry in maps.entries) {
    final record = entry.value as Map;
    visualRequire(_equal.equals(record.keys.toSet(), {'before', 'after'}),
        'binding record keys');
    final before = record['before'] as Map, after = record['after'] as Map;
    visualRequire(before.isNotEmpty && after.isNotEmpty, 'empty bindings');
    if (stage['task'] == 'VISIBLE-CATALOG-COUNT-634' &&
        before.containsKey('pubspec.yaml')) {
      // Pin both manifests across all six collectors. The candidate seal
      // alone can be recomputed after an unrelated manifest edit.
      visualRequire(
          before['pubspec.yaml'] ==
                  '3a1944cd53d025234f73f1c0fa3cee3bbfd273e9344523ace58eae12f804b392' &&
              after['pubspec.yaml'] ==
                  '9ea5df61b6147af6520b9160ee75a929ba6e08adf444ea024af6ee484a461f5f',
          'visible catalog count manifest');
    }
    if (stage['task'] == 'RELEASE-1-2-0' &&
        before.containsKey('pubspec.yaml')) {
      visualRequire(
          before['pubspec.yaml'] ==
                  '488182e10747fd41ec8f3249b34180ab4dbb43baaa8594c266f252addbfed343' &&
              after['pubspec.yaml'] ==
                  '419cecaa658597b3e6f4f7eefa666ef348c63d618ad8d3749ddf1a774dc6d02f',
          'release 1.2.0 manifest');
    }
    if (stage['task'] == 'AURORA-APP-ICON' &&
        before.containsKey('pubspec.yaml')) {
      visualRequire(
          before['pubspec.yaml'] ==
                  '9ea5df61b6147af6520b9160ee75a929ba6e08adf444ea024af6ee484a461f5f' &&
              after['pubspec.yaml'] ==
                  '54960bc2958d4353ce3c615bb16bfc38196448301d2a4969bf96107a2c558459',
          'Aurora icon manifest');
    }
    for (final map in [before, after]) {
      visualRequire(
          map.keys.every((k) => k is String) &&
              map.values.every(
                  (v) => v is String && _bindingHash.hasMatch(v)),
          'binding hash format');
    }
    final removed = before.keys.toSet().difference(after.keys.toSet());
    if (editGlide) {
      // Only the viewer previously reached the sampler. It now follows
      // the controller into all six replay/render import closures.
      visualRequire(
          _equal.equals(removed, {
            if (entry.key == 'physical-events')
              'lib/features/looper/looper_camera_sampler.dart',
          }),
          'Edit sampler removal');
    } else if (elementaryCa) {
      visualRequire(
          removed.isEmpty &&
              _equal.equals(after.keys.toSet().difference(before.keys.toSet()),
                  {'lib/core/modules/fractals/elementary_ca.dart'}),
          'elementary CA binding key sets');
    } else if (lattice) {
      visualRequire(
          _equal.equals(after.keys.toSet().difference(before.keys.toSet()), {
            'lib/core/modules/fractals/coupled_logistic_lattice.dart',
            'lib/core/modules/fractals/coupled_logistic_lattice_module.dart',
            if (entry.key == 'reference' || entry.key == 'physical-events')
              'lib/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart',
          }) &&
          _equal.equals(removed, {
            if (baselineNames.contains(entry.key) || entry.key == 'reference')
              _removedLatticeShader,
          }),
          'lattice binding key sets');
    } else if (exactAnt) {
      final expectedAdded = {
        'lib/core/modules/fractals/langton_ant_module.dart',
        'lib/core/modules/fractals/langton_ant_frame.dart',
        if (entry.key == 'reference' || entry.key == 'physical-events')
          'lib/features/viewer/langton_ant_view.dart',
        if (entry.key == 'physical-events')
          'lib/features/controls/widgets/langton_ant_rule_control.dart',
      };
      visualRequire(
          _equal.equals(after.keys.toSet().difference(before.keys.toSet()),
                  expectedAdded) &&
              _equal.equals(removed, {
                if (baselineNames.contains(entry.key) ||
                    entry.key == 'reference')
                  _removedAntShader,
              }),
          'exact ant binding key sets');
    } else {
      visualRequire(
          _equal.equals(
              removed,
              maintenancePolicy?.removedBindings[entry.key] ??
                  const <String>{}),
          'removed binding');
    }
    // The reference renderer newly reaches the ant's accessibility setting.
    // Physical-events already reached it through the full viewer.
    final addedDependencies = maintenancePolicy?.addedPaths[entry.key] ??
        (editGlide &&
                before.containsKey('lib/core/controllers/fractal_controller.dart')
            ? const {'lib/core/controllers/input/looper_camera_sampler.dart'}
            : antPlayback && entry.key == 'reference'
                ? const {'lib/core/services/platform/accessibility_service.dart'}
                : deepZoomPerturbation
                    ? const {_referenceOrbitWorker}
                    : const <String>{});
    if (maintenance ||
        juliaDe ||
        newtonZ5 ||
        lyapunov ||
        lazySusan ||
        randomRange ||
        editRandomize ||
        editGlide ||
        editChoiceGlide ||
        stage['task'] == startHerePaletteTask ||
        viewerZoom ||
        focalZoomClamp ||
        cantorFocalZoom ||
        rotationLockFling ||
        catalogVisibility ||
        gyroidEchoOrbit ||
        offsetDefaultViews ||
        catalogDefaultFraming ||
        ifsCurveFraming ||
        ifsSetFraming ||
        defaultViewFraming779 ||
        fibonacciWordFraming ||
        sierpinskiPentagonFraming ||
        tentMapFraming ||
        elliptic ||
        expZSquaredFraming ||
        simonbrot ||
        tangentFraming ||
        cosPlusOneFraming ||
        magnetTypeOneFraming ||
        burningSixJulia ||
        multirotPlanesFraming ||
        chebyshevJuliaBands ||
        chenDadrasTrajectories ||
        boualiTrajectory ||
        traceBands ||
        gallery3dFormulas ||
        galleryAttractors ||
        galleryRootFinding ||
        galleryCellular ||
        galleryGeometry ||
        catalogFamilies ||
        mandelboxFraming ||
        foldedSpace ||
        deltoidFraming ||
        phoenixJuliaFraming ||
        logPolarZoom ||
        branchingTree ||
        mandelbulbFraming ||
        sierpinskiTriangleFraming ||
        stage['task'] == optionCopyTask ||
        reliefPaletteNames ||
        antPlayback ||
        precisionChange ||
        mandelbrotPerturbation ||
        deepZoomPerturbation ||
        stage['task'] == integerPowersTask ||
        stage['task'] == extraJuliaTask ||
        stage['task'] == scaledPerturbationTask ||
        stage['task'] == juliaUniformOrderTask ||
        stage['task'] == escapeTimeUniformDefaultsTask) {
      visualRequire(
          _equal.equals(after.keys.toSet().difference(before.keys.toSet()),
              addedDependencies),
          'maintenance binding key sets');
    }
    if (catalogPolicy != null) {
      visualRequire(!catalogPolicy['added_paths']!.any(before.containsKey),
          'catalog addition path already bound');
      visualRequire(!_equal.equals(before, after),
          'catalog addition did not update ${entry.key} bindings');
    }
    for (final key in after.keys.cast<String>()) {
      if (before[key] == after[key]) continue;
      changed = true;
      if (addedDependencies.contains(key) ||
          ((exactAnt || lattice || elementaryCa) && !before.containsKey(key))) {
        continue; // Additions have already been checked against exact sets.
      }
      if (catalogPolicy == null) {
        visualRequire(allowed.contains(key), 'undeclared path $key');
        if (traceBands ||
            lazySusan ||
            lyapunov ||
            juliaDe ||
            newtonZ5 ||
            randomRange) {
          changedPaths.add(key);
        }
      } else if (before.containsKey(key)) {
        visualRequire(catalogPolicy['changed_paths']!.contains(key),
            'undeclared path $key');
        changedPaths.add(key);
      } else {
        visualRequire(catalogPolicy['added_paths']!.contains(key),
            'undeclared path $key');
        addedPaths.add(key);
      }
    }
  }
  visualRequire(changed, 'blank approval record');
  final deltas = stage['semantic_deltas'] as Map;
  if (catalogPolicy != null) {
    visualRequire(
        _equal.equals(addedPaths, catalogPolicy['added_paths']!.toSet()) &&
            _equal.equals(
                changedPaths, catalogPolicy['changed_paths']!.toSet()),
        'catalog addition declared paths must all change');
    final canvasView = switch (stage['task']) {
      epicyclesTask => _epicyclesView,
      tesseractTask => _tesseractView,
      sleTraceTask => _sleView,
      fkRandomClusterTask => _fkView,
      selfSimilarMeasureTask => _measureView,
      poissonVoronoiCrossingTask => _vorView,
      uniformSpanningTreeTask => _treeView,
      doubleDimerTask => _dimerView,
      trajectoryCameraTask => _trajectoryCanvas,
      henonRecurrenceTask => _henonView,
      dla3dTask => _dlaView,
      feedbackLoopTask => _feedbackLoopView,
      _ => null,
    };
    if (canvasView != null) {
      visualRequire(
        (maps['reference']['after'] as Map).containsKey(canvasView),
        'catalog addition requires its bound Canvas renderer',
      );
    }
    _validateCatalogAdditionRecords(
        deltas,
        catalogPolicy['added_module_ids']!.toSet(),
        addedPaths,
        changedPaths,
        maps['shader-contracts']['after'] as Map);
  } else if (juliaDe) {
    visualRequire(_equal.equals(changedPaths, allowed.toSet()),
        'Julia DE declared paths must all change');
    // Only append the split center residual, pixel step and preview flag.
    visualRequire(visualHash(deltas) ==
        '03cbcb537d688bdaefd1e13ab2292238c6e5d464c7d620bd99a7fd86b41763af',
        'unapproved Julia DE shader contract');
  } else if (newtonZ5) {
    visualRequire(_equal.equals(changedPaths, allowed.toSet()),
        'Newton z5 declared paths must all change');
    // Only append uLocalView (vec3, slots 11–13) to the shared shader.
    visualRequire(visualHash(deltas) ==
        'f55368f78ba0be053ab85de3cbf952c045d5afa26ab4a607e720b41c25ebab40',
        'unapproved Newton z5 shader contract');
  } else if (lyapunov) {
    visualRequire(_equal.equals(changedPaths, allowed.toSet()),
        'Lyapunov declared paths must all change');
    // Only lyapunov: two appended controls, default/Classic, formula,
    // synthetic CPU capability and the two trailing float slots.
    visualRequire(visualHash(deltas) ==
        'd8b60eb8df7a472e4aac3d79d77a1a25b17c656b6983ab05d44d31d63077c5d7',
        'unapproved Lyapunov slice deltas');
  } else if (lazySusan) {
    visualRequire(_equal.equals(changedPaths, allowed.toSet()),
        'Lazy Susan declared paths must all change');
    // Only the selector maximum and the appended option on fractal_flame.
    visualRequire(
        visualHash(deltas) ==
            '4e7e50e5647649d5a62f966423bac6c5d245eacdce008bdb84825fd8627fc800',
        'unapproved Lazy Susan parameter deltas');
  } else if (lattice) {
    visualRequire(visualHash(deltas) == _latticeDeltaHash,
        'unapproved coupled lattice semantic deltas');
  } else if (exactAnt) {
    visualRequire(visualHash(deltas) == _langtonAntDeltaHash,
        'unapproved exact ant semantic deltas');
  } else if (antPlayback) {
    visualRequire(visualHash(deltas) == _antPlaybackDeltaHash,
        'unapproved ant playback semantic deltas');
  } else if (stage['task'] == mandelbrotPaletteTask) {
    visualRequire(visualHash(deltas) == _mandelbrotPaletteDeltaHash,
        'unapproved Mandelbrot palette default deltas');
  } else if (editGlide) {
    visualRequire(visualHash(deltas) == _editGlideDeltaHash,
        'unapproved Edit camera interpolation deltas');
  } else if (editChoiceGlide) {
    visualRequire(visualHash(deltas) == _editChoiceGlideDeltaHash,
        'unapproved Edit choice interpolation deltas');
  } else if (randomRange) {
    visualRequire(_equal.equals(changedPaths, allowed.toSet()),
        'Edit random range declared paths must all change');
    visualRequire(visualHash(deltas) == _randomRangeDeltaHashes[stage['task']],
        'unapproved ${stage['task']} Edit range deltas');
  } else if (editRandomize) {
    visualRequire(visualHash(deltas) == _editRandomizeDeltaHash,
        'unapproved Edit randomization deltas');
  } else if (stage['task'] == startHerePaletteTask) {
    visualRequire(visualHash(deltas) == _startHerePaletteDeltaHash,
        'unapproved Julia/Burning Ship palette default deltas');
  } else if (offsetDefaultViews) {
    visualRequire(visualHash(deltas) == _offsetDefaultViewsDeltaHash,
        'unapproved offset default view semantic deltas');
  } else if (viewerZoom) {
    visualRequire(visualHash(deltas) == _viewerZoomDeltaHash,
        'unapproved viewer pinch deltas');
  } else if (cantorFocalZoom) {
    visualRequire(visualHash(deltas) == _cantorFocalZoomDeltaHash,
        'unapproved Cantor focal zoom semantic deltas');
  } else if (focalZoomClamp) {
    visualRequire(visualHash(deltas) == _focalZoomClampDeltaHash,
        'unapproved focal zoom clamp semantic deltas');
  } else if (rotationLockFling) {
    visualRequire(visualHash(deltas) == _rotationLockFlingDeltaHash,
        'unapproved rotation lock fling semantic deltas');
  } else if (catalogDefaultFraming) {
    visualRequire(visualHash(deltas) == _catalogDefaultFramingDeltaHash,
        'unapproved catalog default framing semantic deltas');
  } else if (ifsCurveFraming) {
    visualRequire(visualHash(deltas) == _ifsCurveFramingDeltaHash,
        'unapproved IFS-CURVE-FRAMING-778 semantic deltas');
  } else if (ifsSetFraming) {
    visualRequire(visualHash(deltas) == _ifsSetFramingDeltaHash,
        'unapproved IFS-SET-FRAMING-777 semantic deltas');
  } else if (defaultViewFraming779) {
    visualRequire(visualHash(deltas) == _defaultViewFraming779DeltaHash,
        'unapproved DEFAULT-VIEW-FRAMING-779 semantic deltas');
  } else if (fibonacciWordFraming) {
    visualRequire(visualHash(deltas) == _fibonacciWordFramingDeltaHash,
        'unapproved FIBONACCI-WORD-FRAMING-835 semantic deltas');
  } else if (sierpinskiPentagonFraming) {
    visualRequire(visualHash(deltas) == _sierpinskiPentagonFramingDeltaHash,
        'unapproved SIERPINSKI-PENTAGON-FRAMING-836 semantic deltas');
  } else if (elliptic) {
    visualRequire(visualHash(deltas) == _ellipticDeltaHash,
        'unapproved WEIERSTRASS-ELLIPTIC-1052 semantic deltas');
  } else if (expZSquaredFraming) {
    visualRequire(visualHash(deltas) == _expZSquaredFramingDeltaHash,
        'unapproved EXP-Z-SQUARED-FRAMING-1050 semantic deltas');
  } else if (elementaryCa) {
    visualRequire(visualHash(deltas) == _elementaryCaDeltaHash,
        'unapproved elementary CA mathematics change');
  } else if (simonbrot) {
    visualRequire(visualHash(deltas) == _simonbrotDeltaHash,
        'unapproved Simonbrot iteration or preset change');
  } else if (tangentFraming) {
    visualRequire(visualHash(deltas) == _tangentFramingDeltaHash,
        'unapproved TANGENT-FRAMING-1056 semantic deltas');
  } else if (cosPlusOneFraming) {
    visualRequire(visualHash(deltas) == _cosPlusOneFramingDeltaHash,
        'unapproved COS-PLUS-ONE-FRAMING-1055 semantic deltas');
  } else if (tentMapFraming) {
    visualRequire(visualHash(deltas) == _tentMapFramingDeltaHash,
        'unapproved TENT-MAP-FRAMING-837 semantic deltas');
  } else if (magnetTypeOneFraming) {
    visualRequire(visualHash(deltas) == _magnetTypeOneFramingDeltaHash,
        'unapproved MAGNET-TYPE-1-FRAMING-814 semantic deltas');
  } else if (burningSixJulia) {
    visualRequire(visualHash(deltas) == _burningSixJuliaDeltaHash,
        'unapproved BURNING-SHIP-SIX-JULIA-815 semantic deltas');
  } else if (multirotPlanesFraming) {
    visualRequire(visualHash(deltas) == _multirotPlanesFramingDeltaHash,
        'unapproved MULTIROT-PLANES-FRAMING-816 semantic deltas');
  } else if (chebyshevJuliaBands) {
    visualRequire(visualHash(deltas) == _chebyshevJuliaBandsDeltaHash,
        'unapproved CHEBYSHEV-JULIA-BANDS-839 semantic deltas');
  } else if (galleryAttractors) {
    visualRequire(visualHash(deltas) == _galleryAttractorsDeltaHash,
        'unapproved GALLERY-ATTRACTORS-FORMULAS-945 semantic deltas');
  } else if (galleryRootFinding) {
    visualRequire(visualHash(deltas) == _galleryRootFindingDeltaHash,
        'unapproved GALLERY-ROOT-FINDING-FORMULAS-946 semantic deltas');
  } else if (galleryCellular) {
    visualRequire(visualHash(deltas) == _galleryCellularDeltaHash,
        'unapproved GALLERY-CELLULAR-FORMULAS-947 semantic deltas');
  } else if (galleryGeometry) {
    visualRequire(visualHash(deltas) == _galleryGeometryDeltaHash,
        'unapproved GALLERY-GEOMETRY-FORMULAS-948 semantic deltas');
  } else if (catalogFamilies) {
    visualRequire(visualHash(deltas) == _catalogFamiliesDeltaHash,
        'unapproved CATALOG-FAMILIES-1123 semantic deltas');
  } else if (gallery3dFormulas) {
    visualRequire(visualHash(deltas) == _gallery3dFormulasDeltaHash,
        'unapproved GALLERY-3D-FORMULAS-944 semantic deltas');
  } else if (traceBands) {
    visualRequire(
      _equal.equals(changedPaths, allowed.toSet()),
      'trace length declared paths must all change',
    );
    // Exactly eleven appended integer sliders and their default/built-in 64s.
    visualRequire(
      visualHash(deltas) ==
          'c73b0989dc431715a517d36981d7301985902cabd2f887ec6c2c12eba6b72e59',
      'unapproved trajectory trace length deltas',
    );
  } else if (boualiTrajectory) {
    visualRequire(visualHash(deltas) == _boualiTrajectoryDeltaHash,
        'unapproved BOUALI-TRAJECTORY-886 semantic deltas');
  } else if (chenDadrasTrajectories) {
    visualRequire(visualHash(deltas) == _chenDadrasTrajectoriesDeltaHash,
        'unapproved CHEN-DADRAS-TRAJECTORIES-840 semantic deltas');
  } else if (mandelboxFraming) {
    visualRequire(visualHash(deltas) == _mandelboxFramingDeltaHash,
        'unapproved Mandelbox framing semantic deltas');
  } else if (foldedSpace) {
    visualRequire(visualHash(deltas) == _foldedSpaceDeltaHash,
        'unapproved Folded Space preset change');
  } else if (deltoidFraming) {
    visualRequire(visualHash(deltas) == _deltoidFramingDeltaHash,
        'unapproved Deltoid default framing change');
  } else if (phoenixJuliaFraming) {
    visualRequire(visualHash(deltas) == _phoenixJuliaFramingDeltaHash,
        'unapproved Phoenix Julia default framing change');
  } else if (logPolarZoom) {
    final changes = deltas['capabilities'];
    visualRequire(deltas.length == 1 && changes is List && changes.length == 1,
        'Log-polar zoom may change only one capability');
  } else if (branchingTree) {
    visualRequire(
        visualHash(deltas) ==
            '68466db2a06b7bb01fbdaf06dd4c483d314e871672001b98e3427ef662ddf18a',
        'unapproved Branching Tree preset or precision change');
  } else if (mandelbulbFraming) {
    visualRequire(visualHash(deltas) == _mandelbulbFramingDeltaHash,
        'unapproved Mandelbulb framing semantic deltas');
  } else if (sierpinskiTriangleFraming) {
    visualRequire(visualHash(deltas) == _sierpinskiTriangleFramingDeltaHash,
        'unapproved Sierpinski Triangle default framing semantic deltas');
  } else if (stage['task'] == optionCopyTask) {
    // Only the spelling of color in six English labels and the ant formula.
    visualRequire(visualHash(deltas) ==
        'df687baf1e206328ac11ffa62a4fc6700afbca5ffa167bfa028beec2f7042ed0',
        'unapproved option copy deltas');
  } else if (reliefPaletteNames) {
    visualRequire(visualHash(deltas) == _reliefPaletteNamesDeltaHash,
        'unapproved relief palette label deltas');
  } else if (catalogVisibility) {
    final changes = deltas['modules'];
    visualRequire(deltas.length == 1 && changes is List && changes.length == 1,
        'catalog visibility must change only one module field');
  } else if (gyroidEchoOrbit) {
    final changes = deltas['modules'];
    visualRequire(deltas.length == 1 && changes is List && changes.length == 1,
        'Gyroid Echo orbit must change only one module field');
  } else if (deepZoomPerturbation || stage['task'] == scaledPerturbationTask) {
    final changes = deltas['shader-contracts'];
    visualRequire(deltas.length == 1 && changes is List && changes.length == 1,
        'perturbation may update only its shader contract');
  } else if (stage['task'] == integerPowersTask) {
    visualRequire(visualHash(deltas) == _integerPowersDeltaHash,
        'unexpected Multibrot precision samples or ceilings');
  } else if (stage['task'] == extraJuliaTask) {
    visualRequire(visualHash(deltas) == _extraJuliaDeltaHash,
        'unexpected Julia precision samples or ceilings');
  } else if (mandelbrotPerturbation) {
    visualRequire(
        _equal.equals(deltas.keys.toSet(),
            {'capabilities', 'precision-replay', 'shader-contracts'}),
        'Mandelbrot perturbation semantic documents');
  } else if (precisionChange) {
    visualRequire(
        _equal
            .equals(deltas.keys.toSet(), {'capabilities', 'precision-replay'}),
        'DF2 semantic documents');
  } else {
    visualRequire(
        deltas.keys.every((k) => [
              'parameters',
              'presets',
              'shader-contracts',
              if (stage['task'] == escapeTimeUniformDefaultsTask)
                'capabilities',
              if (stage['task'] == visualDefaultsTask)
                ..._curatedRuntimeDocuments,
            ].contains(k)),
        'undeclared semantic document');
    if (stage['task'] == visualDefaultsTask &&
        _curatedRuntimeDocuments.any(deltas.containsKey)) {
      visualRequire(
          visualHash({
                for (final name in _curatedRuntimeDocuments) name: deltas[name],
              }) ==
              _curatedRuntimeDeltaHash,
          'unapproved curated runtime deltas');
    }
  }
  if (stage['task'] == visualProofTask) {
    visualRequire(deltas.isEmpty, 'proof cannot change semantics');
  }
  if (maintenance) {
    visualRequire(deltas.isEmpty, 'maintenance cannot change semantics');
    visualRequire((stage['compiled_artifacts'] as List).isEmpty,
        'maintenance cannot change compiled artifacts');
  }
  final artifacts = (stage['compiled_artifacts'] as List).cast<Map>();
  if (branchingTree) {
    visualRequire(artifacts.length == 1 && artifacts.single['asset'] == _sculptureGalleryShader,
        'Branching Tree compiled shader');
  }
  if (elliptic) {
    visualRequire(artifacts.length == 1, 'f0534 compiled shader');
  }
  if (elementaryCa) {
    visualRequire(artifacts.length == 1, 'Elementary CA compiled shader');
  }
  if (simonbrot) {
    visualRequire(artifacts.length == 1, 'Simonbrot compiled shader');
  }
  if (tangentFraming) {
    visualRequire(artifacts.length == 1, 'Tangent compiled shader');
  }
  if (expZSquaredFraming) {
    visualRequire(artifacts.length == 1, 'exp(z²)+c compiled shader');
  }
  if (chebyshevJuliaBands) {
    visualRequire(artifacts.length == 1 && artifacts.single['asset'] == chebyshevShader,
        'Chebyshev Julia compiled shader');
  }
  if (lyapunov) {
    visualRequire(artifacts.length == 1, 'Lyapunov compiled shader');
  }
  if (lazySusan) {
    visualRequire(artifacts.length == 1, 'Lazy Susan compiled shader');
  }
  if (sierpinskiTriangleFraming) {
    visualRequire(artifacts.length == 1, 'Sierpinski Triangle compiled shader');
  }
  if (stage['task'] == cubicJuliaTask) {
    visualRequire(artifacts.length == 1, 'Cubic Julia compiled shader');
  }
  if (stage['task'] == mengerSectionTask) {
    visualRequire(artifacts.length == 1, 'Menger section compiled shader');
  }
  if (stage['task'] == threeplyTask) {
    visualRequire(artifacts.length == 1, 'Threeply compiled shader');
  }
  for (final artifact in artifacts) {
    final asset = artifact['asset'];
    visualRequire(
        ((stage['task'] == visualSurfaceTask &&
                    _surfacePaths.contains(asset) &&
                    (asset as String).endsWith('.frag')) ||
                (stage['task'] == mengerSectionTask && asset == _mengerSectionShader) ||
                (stage['task'] == threeplyTask && asset == _threeplyShader) ||
                (branchingTree && asset == _sculptureGalleryShader) ||
                (elliptic && asset == _ellipticShader) ||
                (elementaryCa && asset == _elementaryCaShader) ||
                (simonbrot && asset == _simonbrotShader) ||
                (tangentFraming && asset == _tangentShader) ||
                (expZSquaredFraming && asset == _expZSquaredShader) ||
                (chebyshevJuliaBands && asset == chebyshevShader) ||
                (lyapunov && asset == _lyapunovShader) ||
                (stage['task'] == cubicJuliaTask && asset == _cubicShader) ||
                (lazySusan && asset == _flameShader) ||
                (sierpinskiTriangleFraming &&
                    asset == _sierpinskiTriangleShader)) &&
            _equal.equals(artifact.keys.toSet(), {
              'asset',
              'source_sha256',
              'compiled_sha256',
              'backend_sha256',
            }),
        'compiled artifact keys');
    visualRequire(
        maps['reference']['after'][artifact['asset']] ==
            artifact['source_sha256'],
        'artifact source binding');
    for (final key in ['source_sha256', 'compiled_sha256', 'backend_sha256']) {
      visualRequire(RegExp(r'^[a-f0-9]{64}$').hasMatch(artifact[key] as String),
          'artifact hash');
    }
  }
  visualRequire(
      stage['candidate_identity'] ==
          visualHash({
            'binding_maps': maps,
            'semantic_deltas': deltas,
            'compiled_artifacts': stage['compiled_artifacts'],
            if (bindsSemanticsTest)
              'module_semantics_test_binding': stage['module_semantics_test_binding'],
            if (catalogPolicy != null)
              for (final key in _catalogStageKeys) key: stage[key],
          }),
      'candidate identity');
  if (diskStage == false) _validatedDiskStages[stage] = true;
}

String _inventoryRecordKey(String name) => switch (name) {
      'modules' => 'id',
      'shader-contracts' => 'asset',
      _ => 'module_id',
    };

Set<String> _addedAssets(Map deltas, Set<String> ids) =>
    (deltas['modules'] as List)
        .cast<Map>()
        .where((r) => ids.contains(r['id']))
        .map((r) => r['shader_asset'] as String)
        .toSet();

void _validateCatalogAdditionRecords(Map deltas, Set<String> ids,
    Set<String> addedPaths, Set<String> changedPaths, Map shaderBindings) {
  visualRequire(_equal.equals(deltas.keys.toSet(), baselineNames.toSet()),
      'catalog addition requires all five inventories');
  for (final name in baselineNames) {
    final records = deltas[name];
    final key = _inventoryRecordKey(name);
    visualRequire(
        records is List && records.every((r) => r is Map && r[key] is String),
        'catalog addition record IDs in $name');
    final keys = (records as List).map((r) => r[key] as String).toList();
    final sorted = keys.toSet().toList()..sort();
    visualRequire(_equal.equals(keys, sorted),
        'catalog addition record IDs must be unique and sorted in $name');
    if (name != 'shader-contracts') {
      visualRequire(keys.toSet().containsAll(ids),
          'catalog addition missing declared module ID in $name');
    }
  }
  final modules = (deltas['modules'] as List)
      .cast<Map>()
      .where((r) => ids.contains(r['id']));
  final idsByAsset = <String, List<String>>{};
  for (final module in modules) {
    final asset = module['shader_asset'];
    // A Canvas module instead binds its declared viewer source.
    if (asset == '' &&
        ((module['id'] == 'epicycles' && addedPaths.contains(_epicyclesView)) ||
            (module['id'] == 'tesseract' &&
                addedPaths.contains(_tesseractView)) ||
            (module['id'] == 'sle_trace' &&
                addedPaths.contains(_sleView)) ||
            (module['id'] == 'fk_random_cluster' &&
                addedPaths.contains(_fkView)) ||
            (module['id'] == 'self_similar_measure' &&
                addedPaths.contains(_measureView)) ||
            (module['id'] == 'poisson_voronoi_crossing' &&
                addedPaths.contains(_vorView)) ||
            (module['id'] == 'uniform_spanning_tree' &&
                addedPaths.contains(_treeView)) ||
            (module['id'] == 'dla_3d' && addedPaths.contains(_dlaView)) ||
            (module['id'] == 'double_dimer' &&
                addedPaths.contains(_dimerView)) ||
            (const {'lorenz_3d', 'rossler_3d'}.contains(module['id']) &&
                changedPaths.contains(_trajectoryCanvas)) ||
            (module['id'] == 'henon_recurrence' &&
                addedPaths.contains(_henonView)) ||
            (module['id'] == 'feedback_loop' &&
                addedPaths.contains(_feedbackLoopView)))) {
      continue;
    }
    visualRequire(
        asset is String &&
            (addedPaths.contains(asset) || changedPaths.contains(asset)) &&
            shaderBindings.containsKey(asset),
        'catalog addition module requires a new or changed bound shader asset');
    (idsByAsset[asset as String] ??= []).add(module['id'] as String);
  }
  final contracts = {
    for (final contract in (deltas['shader-contracts'] as List).cast<Map>())
      contract['asset']: contract,
  };
  for (final entry in idsByAsset.entries) {
    final members = contracts[entry.key]?['module_ids'];
    visualRequire(
        addedPaths.contains(entry.key)
            ? _equal.equals(members, entry.value)
            : members is List && members.toSet().containsAll(entry.value),
        'catalog addition shader contract membership for ${entry.key}');
  }
}

/// The optional registration is one shader-list addition, not a pubspec waiver.
void validateVisualFixtureRegistration(String before, String after) {
  final old = jsonDecode(jsonEncode(loadYaml(before))) as Map;
  final next = jsonDecode(jsonEncode(loadYaml(after))) as Map;
  final assets = next['flutter']['shaders'] as List;
  visualRequire(
      !((old['flutter']['shaders'] as List).contains(visualFixture)) &&
          assets.where((a) => a == visualFixture).length == 1,
      'exactly one named fixture registration');
  assets.remove(visualFixture);
  visualRequire(_equal.equals(old, next), 'unlisted pubspec change');
}

// Used only after validation: every binding is a path -> SHA-256 string.
// The hash indexes bundles; collisions still compare every map and binding.
class _BindingBundle {
  _BindingBundle(Map stage, String edge)
      : _maps = {
          for (final entry in (stage['binding_maps'] as Map).entries)
            entry.key: entry.value[edge] as Map,
        };

  final Map<Object?, Map> _maps;

  @override
  late final int hashCode = Object.hashAllUnordered(_maps.entries.map((map) =>
      Object.hash(
          map.key,
          Object.hashAllUnordered(map.value.entries
              .map((binding) => Object.hash(binding.key, binding.value))))));

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! _BindingBundle || _maps.length != other._maps.length) {
      return false;
    }
    for (final entry in _maps.entries) {
      final bindings = other._maps[entry.key];
      if (bindings == null || bindings.length != entry.value.length) {
        return false;
      }
      for (final binding in entry.value.entries) {
        if (bindings[binding.key] != binding.value) return false;
      }
    }
    return true;
  }
}

/// Order complete bundles, not individual maps (which may be identities).
/// Semantics must follow the very same uniquely adjacent source chain.
List<Map> orderedVisualStages(List<Map> stages,
    {List<MaintenanceStage> policies = maintenanceStages}) {
  if (stages.isEmpty) return [];
  final diskOrder = identical(policies, maintenanceStages) &&
      (identical(stages, _diskStages) || identical(stages, _orderedDiskStages));
  if (diskOrder && _orderedDiskStages != null) return _orderedDiskStages!;
  visualRequire(stages.map((s) => s['task']).toSet().length == stages.length,
      'duplicate candidate task');
  for (final stage in stages) {
    validateVisualStage(stage, policies: policies);
  }
  final outgoing = <_BindingBundle, List<(Map, _BindingBundle)>>{};
  final ends = <_BindingBundle>{};
  for (final stage in stages) {
    final before = _BindingBundle(stage, 'before');
    final after = _BindingBundle(stage, 'after');
    (outgoing[before] ??= []).add((stage, after));
    ends.add(after);
  }
  final roots =
      outgoing.keys.where((before) => !ends.contains(before)).toList();
  visualRequire(roots.length == 1 && outgoing[roots.single]!.length == 1,
      'broken/ambiguous candidate bundle root');
  var cursor = roots.single;
  final seen = {cursor};
  final ordered = <Map>[];
  while (ordered.length < stages.length) {
    final adjacent = outgoing.remove(cursor);
    visualRequire(adjacent != null && adjacent.length == 1,
        'broken/ambiguous candidate bundle adjacency');
    final (stage, after) = adjacent!.single;
    visualRequire(seen.add(after), 'cyclic candidate bundle adjacency');
    cursor = after;
    ordered.add(stage);
  }
  return diskOrder
      ? _orderedDiskStages = List<Map>.unmodifiable(ordered)
      : ordered;
}

/// Historical stages have already validated their own immutable policy.
void validateVisualSourceChain(
    String name, Map historical, Map current, List<Map> stages,
    {List<MaintenanceStage> policies = maintenanceStages}) {
  Map cursor = historical;
  final ordered = orderedVisualStages(stages, policies: policies);
  String pubspecAt(Object? revision) {
    final result = Process.runSync(
        'timeout', ['10', 'git', 'show', '$revision:pubspec.yaml']);
    visualRequire(
        result.exitCode == 0, 'cannot read base pubspec: ${result.stderr}');
    return result.stdout as String;
  }

  if (name == 'shader-contracts') {
    const latticeRegistration = '    - $_removedLatticeShader\n';
    for (final stage in ordered.where((s) => s['task'] == latticeTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before.replaceFirst(latticeRegistration, '');
      visualRequire(
          before != after &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'lattice removes only its retired shader registration');
    }
    String? beforeAnt;
    for (final stage in ordered.where((s) => s['task'] == langtonAntTask)) {
      final record = stage['binding_maps'][name] as Map;
      beforeAnt = pubspecAt(stage['base_revision']);
      final afterAnt = beforeAnt.replaceFirst('    - $_removedAntShader\n', '');
      visualRequire(
          beforeAnt != afterAnt &&
              sha256.convert(utf8.encode(beforeAnt)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(afterAnt)).toString() ==
                  record['after']['pubspec.yaml'],
          'exact ant removes only its retired shader registration');
    }
    const ulamRegistration = '    - $_ulamShader\n';
    for (final stage in ordered.where((s) => s['task'] == ulamSpiralTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      const recamanRegistration =
          '    - shaders/number_theory/recaman_arcs_gpu.frag\n';
      final after = before
          .replaceFirst(
              recamanRegistration, '$recamanRegistration$ulamRegistration')
          .replaceFirst('1053 production fractals', '1054 production fractals');
      visualRequire(
          !before.contains(ulamRegistration) &&
              after.contains(ulamRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Ulam adds only its shader registration and bumps the count');
    }
    const sacksRegistration = '    - $_sacksShader\n';
    for (final stage in ordered.where((s) => s['task'] == sacksSpiralTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before
          .replaceFirst(ulamRegistration, '$ulamRegistration$sacksRegistration')
          .replaceFirst('1054 production fractals', '1055 production fractals');
      visualRequire(
          !before.contains(sacksRegistration) &&
              after.contains(sacksRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Sacks adds only its shader registration and bumps the count');
    }
    for (final stage in ordered.where((s) => s['task'] == deadModulesTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      visualRequire(
          before.contains(deadModulesRemovedDependency) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256
                      .convert(utf8.encode(before.replaceFirst(
                          deadModulesRemovedDependency, '')))
                      .toString() ==
                  record['after']['pubspec.yaml'],
          'dead modules removes only its unused dev dependency');
    }
    const imordialRegistration =
        '    - shaders/3d_and_hypercomplex/raymarched_volumes/imordial_brot_gpu.frag\n';
    final galleryCount =
        '${1055 + fractalArtGalleryModuleIds.length} production fractals';
    const galleryRegistrations =
        '    - $_artGalleryShader\n    - $_sculptureGalleryShader\n';
    for (final stage
        in ordered.where((s) => s['task'] == fractalArtGalleriesTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before
          .replaceFirst(imordialRegistration,
              '$imordialRegistration$galleryRegistrations')
          .replaceFirst('1055 production fractals', galleryCount);
      visualRequire(
          !before.contains(galleryRegistrations) &&
              after.contains(galleryRegistrations) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Art galleries add only their shader registrations and bump the count');
    }
    const noticesRegistration = '    - THIRD_PARTY_NOTICES.md\n';
    for (final stage
        in ordered.where((s) => s['task'] == licencesAndCreditsTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      const assets = '  assets:\n';
      final after = before.replaceFirst(assets, '$assets$noticesRegistration');
      visualRequire(
          before.contains(assets) &&
              !before.contains(noticesRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'licences and credits adds only its notices asset');
    }
    final batch4Total = 1055 +
        fractalArtGalleryModuleIds.length +
        sculptureGalleryBatch4ModuleIds.length;
    final batch4Count = '$batch4Total production fractals';
    for (final stage
        in ordered.where((s) => s['task'] == sculptureGalleryBatch4Task)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before.replaceFirst(galleryCount, batch4Count);
      visualRequire(
          before.contains(galleryCount) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Sculpture batch 4 changes only the production count');
    }
    // The chaos games share batch 4's base revision; their parent bytes are
    // batch 4's result.
    final chaosCount =
        '${batch4Total + curvedChaosGameModuleIds.length} production fractals';
    const chaosRegistration = '    - $_curvedChaosShader\n';
    const chaosAnchor = '    - $_sculptureGalleryShader\n';
    for (final stage in ordered.where((s) => s['task'] == curvedChaosGamesTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision'])
          .replaceFirst(galleryCount, batch4Count);
      final after = before
          .replaceFirst(chaosAnchor, '$chaosAnchor$chaosRegistration')
          .replaceFirst(batch4Count, chaosCount);
      visualRequire(
          before.contains(batch4Count) &&
              before.contains(chaosAnchor) &&
              !before.contains(chaosRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Curved chaos games add only their shader registration and bump the count');
    }
    // Art gallery batch 5 also shares that base; its parent bytes are the
    // chaos games' result.
    final art5Count =
        '${batch4Total + curvedChaosGameModuleIds.length + artGalleryBatch5ModuleIds.length} production fractals';
    for (final stage in ordered.where((s) => s['task'] == artGalleryBatch5Task)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision'])
          .replaceFirst(galleryCount, chaosCount)
          .replaceFirst(chaosAnchor, '$chaosAnchor$chaosRegistration');
      final after = before.replaceFirst(chaosCount, art5Count);
      visualRequire(
          before.contains(chaosCount) &&
              before.contains(chaosRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Art gallery batch 5 changes only the production count');
    }
    const oldAudioEnvironment = '  sdk: ^3.0.0\n';
    const audioEnvironment = "  sdk: ^3.11.0\n  flutter: '>=3.41.0'\n";
    const audioDependency = '  flutter_soloud: 5.5.2\n'
        'hooks:\n'
        '  user_defines:\n'
        '    flutter_soloud:\n'
        '      # Waveforms need no codecs. Native builds must not fetch prebuilt audio libraries.\n'
        '      no_xiph_libs: true\n'
        '      enable_vst3: false\n';
    for (final stage
        in ordered.where((s) => s['task'] == 'VIEWER-AMBIENT-SOUND-560')) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before
          .replaceFirst(oldAudioEnvironment, audioEnvironment)
          .replaceFirst(
              'dev_dependencies:\n', '${audioDependency}dev_dependencies:\n');
      visualRequire(
          before.contains(oldAudioEnvironment) &&
              !before.contains('flutter_soloud:') &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Ambient audio changes only the toolchain minimums and synth dependency');
    }
    const bakerRegistration = '    - $_bakerShader\n';
    const catRegistration = '    - shaders/strange_attractors/arnold_cat_gpu.frag\n';
    for (final stage in ordered.where((s) => s['task'] == bakerMapTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before
          .replaceFirst(catRegistration, '$catRegistration$bakerRegistration')
          .replaceFirst('1,092 fractal entries', '1,093 fractal entries');
      visualRequire(
          !before.contains(bakerRegistration) &&
              after.contains(bakerRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Baker adds only its shader registration and visible count');
    }
    const threeplyRegistration = '    - $_threeplyShader\n';
    for (final stage in ordered.where((s) => s['task'] == threeplyTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      const anchor = '    - shaders/strange_attractors/hopalong_gpu.frag\n';
      final after = before
          .replaceFirst(anchor, '$anchor$threeplyRegistration')
          .replaceFirst('1,093 fractal entries', '1,094 fractal entries');
      visualRequire(
          !before.contains(threeplyRegistration) &&
              after.contains(threeplyRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Threeply adds only its shader registration and visible count');
    }
    const mengerSectionRegistration = '    - $_mengerSectionShader\n';
    for (final stage in ordered.where((s) => s['task'] == mengerSectionTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      const anchor = '    - shaders/ifs_and_geometric/raymarched_3d/kifs_menger_gpu.frag\n';
      final after = before
          .replaceFirst(anchor, '$anchor$mengerSectionRegistration')
          .replaceFirst('1,098 fractal entries', '1,099 fractal entries');
      visualRequire(
          !before.contains(mengerSectionRegistration) &&
              after.contains(mengerSectionRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Menger section adds only its shader registration and visible count');
    }
    const cubicRegistration = '    - $_cubicShader\n';
    const quadraticRegistration = '    - shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_3d_gpu.frag\n';
    for (final stage in ordered.where((s) => s['task'] == cubicJuliaTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before
          .replaceFirst(quadraticRegistration, '$quadraticRegistration$cubicRegistration')
          .replaceFirst('1,094 fractal entries', '1,095 fractal entries');
      visualRequire(
          !before.contains(cubicRegistration) &&
              after.contains(cubicRegistration) &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Cubic Julia adds only its shader registration and visible count');
    }
    for (final stage in ordered.where((s) => s['task'] == trajectoryCameraTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before.replaceFirst('1,095 fractal entries', '1,097 fractal entries');
      visualRequire(
          before != after &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          'Rotatable trajectories change only the visible count');
    }
    for (final stage in ordered.where((s) => s['task'] == dla3dTask)) {
      final record = stage['binding_maps'][name] as Map;
      final before = pubspecAt(stage['base_revision']);
      final after = before.replaceFirst('1,097 fractal entries', '1,098 fractal entries');
      visualRequire(
          before != after &&
              sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(after)).toString() ==
                  record['after']['pubspec.yaml'],
          '3D DLA changes only the visible catalog count');
    }
    // After #96, the pre-retirement bytes are the historical witness for
    // the fixture insertion, even when a test verifies just a chain prefix.
    // Undo the exact later registrations and dependency edits for that witness.
    const smokeInputsRegistration =
        '    - migration/baseline/reference-renders/smoke-inputs.json\n';
    var pubspec = File('pubspec.yaml')
        .readAsStringSync()
        .replaceFirst('version: 1.2.0+139\n', 'version: 1.1.0+38\n')
        .replaceFirst('adaptive_icon_background: "#df359c"',
            'adaptive_icon_background: "#f300d3"')
        .replaceFirst(audioEnvironment, oldAudioEnvironment)
        .replaceFirst(audioDependency, '')
        .replaceFirst(smokeInputsRegistration, '')
        .replaceFirst(noticesRegistration, '');
    if (!pubspec.contains(latticeRegistration)) {
      const next = '    - shaders/cellular_and_stochastic/sandpile_gpu.frag\n';
      pubspec = pubspec.replaceFirst(next, '$latticeRegistration$next');
    }
    pubspec = pubspec
        .replaceFirst(mengerSectionRegistration, '')
        .replaceFirst('1,099 fractal entries', '1,098 fractal entries')
        .replaceFirst('1,098 fractal entries', '1,097 fractal entries')
        .replaceFirst('1,097 fractal entries', '1,095 fractal entries')
        .replaceFirst(cubicRegistration, '')
        .replaceFirst('1,095 fractal entries', '1,094 fractal entries')
        .replaceFirst(threeplyRegistration, '')
        .replaceFirst('1,094 fractal entries', '1,093 fractal entries')
        .replaceFirst(bakerRegistration, '')
        .replaceFirst('1,093 fractal entries', '1,092 fractal entries')
        .replaceFirst('1,092 fractal entries', art5Count)
        .replaceFirst(art5Count, chaosCount)
        .replaceFirst(chaosRegistration, '')
        .replaceFirst(chaosCount, batch4Count)
        .replaceFirst(batch4Count, galleryCount);
    if (pubspec.contains(galleryRegistrations)) {
      pubspec = pubspec
          .replaceFirst(galleryRegistrations, '')
          .replaceFirst(galleryCount, '1055 production fractals');
    }
    // #147 removed one unused dev dependency. Put it back for the same
    // historical prefix checks.
    if (!pubspec.contains(deadModulesRemovedDependency)) {
      const next = '  flutter_lints: ';
      visualRequire(
          ordered.every((s) => s['task'] != deadModulesTask) ||
              pubspec.contains(next),
          'dead modules pubspec anchor');
      pubspec =
          pubspec.replaceFirst(next, '$deadModulesRemovedDependency$next');
    }
    if (pubspec.contains(sacksRegistration)) {
      pubspec = pubspec
          .replaceFirst(sacksRegistration, '')
          .replaceFirst('1055 production fractals', '1054 production fractals');
    }
    final currentPubspec = pubspec.contains(ulamRegistration)
        ? pubspec.replaceFirst(ulamRegistration, '').replaceFirst(
            '1054 production fractals', '1053 production fractals')
        : pubspec;
    const antRegistration = '    - $_removedAntShader\n';
    var fixturePubspec = currentPubspec;
    if (!currentPubspec.contains(antRegistration)) {
      fixturePubspec = beforeAnt ?? pubspecAt(_langtonAntBase);
      visualRequire(
          currentPubspec == fixturePubspec.replaceFirst(antRegistration, ''),
          'stale pubspec source binding after exact ant');
    }
    for (final stage in ordered.where((s) => s['task'] == visualSurfaceTask)) {
      final record = stage['binding_maps'][name] as Map;
      if (record['before']['pubspec.yaml'] == record['after']['pubspec.yaml']) {
        continue;
      }
      final before = pubspecAt(stage['base_revision']);
      visualRequire(
          sha256.convert(utf8.encode(before)).toString() ==
                  record['before']['pubspec.yaml'] &&
              sha256.convert(utf8.encode(fixturePubspec)).toString() ==
                  record['after']['pubspec.yaml'],
          'stale pubspec source binding');
      validateVisualFixtureRegistration(before, fixturePubspec);
    }
  }
  for (final stage in ordered) {
    visualRequire(_equal.equals(stage['binding_maps'][name]['before'], cursor),
        'broken stage adjacency for $name');
    cursor = stage['binding_maps'][name]['after'] as Map;
  }
  visualRequire(
      _equal.equals(cursor, current), 'stale candidate bindings $name');
}

Object? _at(Object? document, List<String> path) {
  for (final key in path) {
    document =
        document is List ? document[int.parse(key)] : (document as Map)[key];
  }
  return document;
}

bool _mandelbrotPerturbationDelta(
    String name, Map document, Map delta, List<String> path) {
  if (name == 'precision-replay') {
    if (path.length != 2 || path.first != 'expected') return false;
    final inputs = document['inputs'] as List;
    final i = int.tryParse(path.last);
    if (i == null || i < 0 || i >= inputs.length) return false;
    final input = inputs[i] as Map;
    final zoom = input['zoom'];
    final before = _at(document, path) as Map;
    if (input['dimension'] != 'twoD' || zoom is! num) return false;
    if (input['moduleId'] == 'mandelbrot' && zoom >= 1e10 && zoom < 1e30) {
      return _equal.equals(delta['after'], {
        ...before,
        'renderPath': 'gpuPerturbation',
        'tier': 'extendedGpu',
        'exactness': 'extendedGpuPreview',
        'cpuFallbackPending': false,
      });
    }
    return false;
  }
  if (path.length < 3 || path[0] != 'payload' || path[1] != 'records') {
    return false;
  }
  final records = document['payload']['records'] as List;
  final index = int.tryParse(path[2]);
  if (index == null || index < 0 || index >= records.length) return false;
  final record = records[index] as Map;
  if (name == 'shader-contracts' && path.length == 3) {
    return record['asset'] == _perturbationShader &&
        record['float_slot_count'] == 17 &&
        _equal.equals(delta['after'], {
          ...record,
          'float_slot_count': 20,
          'float_slots': [
            ...record['float_slots'] as List,
            {'name': 'uColorScheme', 'type': 'float', 'slot': 17, 'width': 1},
            {'name': 'uAbsoluteCenter', 'type': 'vec2', 'slot': 18, 'width': 2},
          ],
        });
  }
  if (name != 'capabilities' || record['module_id'] != 'mandelbrot') {
    return false;
  }
  if (path.length == 4 && path[3] == 'gpu_ceiling_zoom') {
    return record['gpu_ceiling_zoom'] == 1e12 && delta['after'] == 1e30;
  }
  if (path.length != 5 || path[3] != 'precision_samples') return false;
  final samples = record['precision_samples'] as List;
  final i = int.tryParse(path.last);
  if (i == null || i < 0 || i >= samples.length) return false;
  final before = samples[i] as Map;
  final zoom = before['zoom'] as num;
  return zoom >= 1e10 && zoom < 1e30 &&
      _equal.equals(delta['after'], {
        ...before,
        'path': 'gpuPerturbation',
        'shader_asset': _perturbationShader,
        'tier': 'extendedGpu',
        'exactness': 'extendedGpuPreview',
        'cpu_fallback_pending': false,
      });
}

bool _allowedDelta(String name, Map document, Map delta, String task) {
  final path = (delta['path'] as String).split('/').skip(1).toList();
  if (task == mandelbrotPerturbationTask) {
    return _mandelbrotPerturbationDelta(name, document, delta, path);
  }
  if (task == deepZoomPerturbationTask || task == scaledPerturbationTask) {
    if (name != 'shader-contracts' || path.length != 3 ||
        path[0] != 'payload' || path[1] != 'records') return false;
    final records = document['payload']['records'] as List;
    final index = int.tryParse(path[2]);
    if (index == null || index < 0 || index >= records.length) return false;
    final before = records[index] as Map;
    if (task == scaledPerturbationTask) {
      final slots = before['float_slots'] as List;
      return before['asset'] == _perturbationShader &&
          before['float_slot_count'] == 20 && slots[3]['name'] == 'uZoom' &&
          _equal.equals(delta['after'], {
            ...before,
            'float_slot_count': 21,
            'float_slots': [
              ...slots.take(3),
              {'name': 'uInvZoom', 'type': 'float', 'slot': 5, 'width': 1},
              ...slots.skip(4),
              {'name': 'uInvZoomExponent', 'type': 'float', 'slot': 20, 'width': 1},
            ],
          });
    }
    return before['asset'] == _perturbationShader &&
        before['float_slot_count'] == 13 &&
        _equal.equals(delta['after'], {
          ...before,
          'float_slot_count': 17,
          'float_slots': [
            ...before['float_slots'] as List,
            {'name': 'uOrbitLength', 'type': 'float', 'slot': 13, 'width': 1},
            {'name': 'uCritOffset', 'type': 'float', 'slot': 14, 'width': 1},
            {'name': 'uRefDelta', 'type': 'vec2', 'slot': 15, 'width': 2},
          ],
        });
  }
  if (task == mandelbrotDf2Task && name == 'precision-replay') {
    if (path.length != 2 || path.first != 'expected') return false;
    final inputs = document['inputs'] as List;
    final i = int.tryParse(path.last);
    if (i == null || i < 0 || i >= inputs.length) return false;
    final input = inputs[i] as Map;
    final zoom = input['zoom'];
    final before = _at(document, path) as Map;
    return input['moduleId'] == 'mandelbrot' &&
        input['dimension'] == 'twoD' &&
        zoom is num &&
        zoom >= 1e4 &&
        zoom < 5e6 &&
        before['renderPath'] == 'gpuFloat' &&
        _equal.equals(delta['after'], {
          ...before,
          'renderPath': 'gpuDoubleFloat',
          'tier': 'extendedGpu',
          'exactness': 'extendedGpuPreview',
        });
  }
  if (path.length < 4 || path[0] != 'payload' || path[1] != 'records')
    return false;
  final records = document['payload']['records'] as List;
  final index = int.tryParse(path[2]);
  if (index == null || index < 0 || index >= records.length) return false;
  final record = records[index] as Map;
  if (task == catalogStartHereTask || task == lifeLikeB000ExploreTask) {
    final moduleId = task == catalogStartHereTask
        ? 'f1143_anti_buddhabrot'
        : 'life_like_b000_s000';
    final catalog = record['catalog'];
    return name == 'modules' &&
        record['id'] == moduleId &&
        path.length == 6 &&
        path[3] == 'catalog' &&
        path[4] == '0' &&
        path[5] == 'hidden_from_explore' &&
        catalog is List &&
        catalog.isNotEmpty &&
        catalog.first['id'] == 'core.$moduleId' &&
        delta['before'] == false &&
        delta['after'] == true;
  }
  if (task == gyroidEchoOrbitTask) {
    return name == 'modules' &&
        record['id'] == 'gyroid_echo_reliquary' &&
        path.length == 4 &&
        path[3] == 'horizontal_orbit_sign' &&
        delta['before'] == -1.0 &&
        delta['after'] == 1.0;
  }
  final id = record['module_id'];
  if (task == mandelboxFramingTask) {
    // The stage digest fixes the values; also check the record's identity.
    return name == 'presets' &&
        id == 'mandelbox' &&
        path.length == 6 &&
        path[3] == 'default' &&
        path[4] == 'view' &&
        ['zoom', 'rotX', 'rotY'].contains(path[5]);
  }
  if (task == foldedSpaceTask) {
    return name == 'presets' &&
        id == 'mandelbox' &&
        path.length == 7 &&
        path[3] == 'built_in' &&
        path[4] == '0' &&
        record['built_in'][0]['id'] == 'mandelbox-folded-space' &&
        path[5] == 'view' &&
        path[6] == 'zoom';
  }
  if (task == deltoidFramingTask) {
    return name == 'presets' &&
        id == 'deltoid' &&
        path.length == 6 &&
        path[3] == 'default' &&
        path[4] == 'view' &&
        ['panX', 'panY', 'zoom'].contains(path[5]);
  }
  if (task == phoenixJuliaFramingTask) {
    return name == 'presets' &&
        id == 'phoenix_julia' &&
        path.length == 6 &&
        path[3] == 'default' &&
        path[4] == 'view' &&
        ['panX', 'panY', 'zoom'].contains(path[5]);
  }
  if (task == logPolarZoomTask) {
    return name == 'capabilities' &&
        id == 'mandelbrot_log_polar_tessellation' &&
        path.length == 4 &&
        path[3] == 'gpu_ceiling_zoom' &&
        delta['before'] == 1e7 &&
        delta['after'] == 4096;
  }
  if (task == branchingTreeTask) {
    return id == 'sculpture_branching_tree' &&
        ((name == 'presets' && path.length == 6 && path[3] == 'default') ||
            (name == 'capabilities' && path.length == 4 &&
                ['precision_default_power', 'gpu_ceiling_zoom'].contains(path[3])));
  }
  if (task == mandelbulbFramingTask) {
    return name == 'presets' &&
        id == 'mandelbulb' &&
        path.length == 6 &&
        path[3] == 'default' &&
        path[4] == 'view' &&
        path[5] == 'zoom';
  }
  if (task == mandelbrotDf2Task) {
    if (name != 'capabilities' ||
        id != 'mandelbrot' ||
        path.length != 5 ||
        path[3] != 'precision_samples' ||
        path[4] != '1') {
      return false;
    }
    final before = _at(document, path) as Map;
    return before['zoom'] == 1e5 &&
        before['path'] == 'gpuFloat' &&
        _equal.equals(delta['after'], {
          ...before,
          'path': 'gpuDoubleFloat',
          'shader_asset': 'shaders/legacy/precision/mandelbrot_df2.frag',
          'tier': 'extendedGpu',
          'exactness': 'extendedGpuPreview',
        });
  }
  if (task == juliaUniformOrderTask) {
    if (id != 'mandel_julia_dual') return false;
    if (name == 'parameters' && path.length == 4 && path[3] == 'parameters') {
      final sibling =
          records.singleWhere((r) => r['module_id'] == 'julia_dual');
      final juliaC = (sibling['parameters'] as List)
          .where((p) => p['id'] == 'juliaCReal' || p['id'] == 'juliaCImag');
      return _equal
          .equals(delta['after'], [...record['parameters'], ...juliaC]);
    }
    if (name != 'presets' ||
        !(path.length == 5 && path[3] == 'default' && path[4] == 'params' ||
            path.length == 6 &&
                path[3] == 'built_in' &&
                path[4] == '0' &&
                path[5] == 'params')) {
      return false;
    }
    final params = _at(document, path) as Map;
    return !params.containsKey('juliaCReal') &&
        !params.containsKey('juliaCImag') &&
        _equal.equals(delta['after'], {
          ...params,
          'juliaCReal': -0.7269,
          'juliaCImag': 0.1889,
        });
  }
  if (task == escapeTimeUniformDefaultsTask) {
    if (name == 'capabilities') {
      if (id != 'halley' || path.length != 5 || path[3] != 'mathematics') {
        return false;
      }
      return switch (path[4]) {
        'qualification' => delta['after'] ==
            'Source-reviewed update; color does not prove convergence',
        'default_formula' => delta['after'] ==
            "z(n+1) = z - 1.0*2*f*f'/(2*f'^2 - f*f''); f(z) = z^3 - 1; regularized division",
        _ => false,
      };
    }
    final defaults = _escapeTimeUniformDefaults[id];
    if (defaults == null) return false;
    final after = delta['after'];
    if (name == 'parameters' && path.length == 4 && path[3] == 'parameters') {
      final before = record['parameters'] as List;
      if (after is! List ||
          after.length != before.length + defaults.length ||
          !_equal.equals(after.take(before.length).toList(), before)) {
        return false;
      }
      var index = before.length;
      for (final entry in defaults.entries) {
        final param = after[index];
        if (param is! Map ||
            param['order'] != index ||
            param['id'] != entry.key ||
            param['default'] != entry.value ||
            before.any((p) => p['id'] == entry.key)) {
          return false;
        }
        index++;
      }
      return true;
    }
    if (name != 'presets' ||
        !(path.length == 5 && path[3] == 'default' && path[4] == 'params' ||
            path.length == 6 &&
                path[3] == 'built_in' &&
                path[4] == '0' &&
                path[5] == 'params')) {
      return false;
    }
    final params = _at(document, path) as Map;
    return !defaults.keys.any(params.containsKey) &&
        _equal.equals(after, {...params, ...defaults});
  }
  final ids = task == visualSurfaceTask
      ? ['mandelbulb', 'mandelbox']
      : task == visualDefaultsTask
          ? visualPilotIds.take(3).toList()
          : [];
  if (!ids.contains(id)) return false;
  if (name == 'presets') {
    if (path[3] != 'default') return false;
    if (path.length == 6 && path[4] == 'params' && path[5] == 'colorScheme') {
      final value = delta['after'];
      return value is num &&
          value == value.roundToDouble() &&
          value >= 0 &&
          value <=
              (id == 'mandelbulb'
                  ? 4
                  : id == 'mandelbox'
                      ? 8
                      : 63) &&
          (task != visualSurfaceTask || value == (id == 'mandelbulb' ? 4 : 8));
    }
    return path.length == 6 &&
        path[4] == 'view' &&
        ['zoom', 'panX', 'panY', 'rotX', 'rotY', 'rotZ'].contains(path[5]) &&
        delta['after'] is num &&
        (delta['after'] as num).isFinite &&
        (path[5] != 'zoom' || (delta['after'] as num) > 0);
  }
  if (name != 'parameters' || path.length != 6 || path[3] != 'parameters')
    return false;
  final parameter = _at(document, path.take(5).toList()) as Map;
  if (parameter['id'] != 'colorScheme') return false;
  if (task == visualDefaultsTask) {
    final value = delta['after'];
    return path[5] == 'default' &&
        value is num &&
        value == value.roundToDouble() &&
        value >= (parameter['min'] as num) &&
        value <= (parameter['max'] as num);
  }
  final max = id == 'mandelbulb' ? 4 : 8;
  if (path[5] == 'max')
    return delta['before'] == max - 1 && delta['after'] == max;
  if (path[5] != 'options') return false;
  final old = delta['before'] as List, next = delta['after'] as List;
  return next.length == old.length + 1 &&
      _equal.equals(next.take(old.length).toList(), old) &&
      _equal.equals(next.last, {'value': max, 'label_en': 'Sculptural'});
}

/// Only one named test fixture may be appended; production contracts stay exact.
Map visualFixtureContract() => {
      'asset': visualFixture,
      'declared_in_pubspec': true,
      'module_ids': <String>[],
      'status': 'declarations_resolved',
      'includes': ['flutter/runtime_effect.glsl'],
      'float_slots': [
        {'name': 'uResolution', 'type': 'vec2', 'slot': 0, 'width': 2},
        {'name': 'uCase', 'type': 'float', 'slot': 2, 'width': 1},
      ],
      'float_slot_count': 3,
      'samplers': [],
      'sampler_count': 0,
      'unresolved': [],
      'dart_setter_abi': {
        'status': 'unresolved',
        'source_path': 'lib/core/modules/module_registry.dart',
        'shader_source_path': visualFixture,
        'reason':
            'Opaque UniformSetter closures are not introspected; declarations do not certify setter compatibility or a wgpu ABI.',
      },
    };

// Rank independently of the lexical layout of the records array. Verify the
// actual order is dense before removing the inserted records, so arbitrary
// gaps or duplicate ranks cannot disappear during projection.
void _projectOrder(List<Map> records, String key, Set<Map> removed) {
  visualRequire(
      records.every((r) => r[key] is int), 'catalog addition invalid $key');
  records.sort((a, b) => (a[key] as int).compareTo(b[key] as int));
  for (var i = 0, rank = 0; i < records.length; i++) {
    final record = records[i];
    visualRequire(record[key] == i, 'catalog addition non-dense $key');
    if (!removed.contains(record)) record[key] = rank++;
  }
}

// Understand only the zero-default Julia slice introduced with the tesseract.
// After undoing these exact additions, the normal retained-record comparison
// still rejects any change to an existing formula, parameter, preset or ABI.
void _removeQuaternionSlice(String name, List<Map> records) {
  if (name == 'parameters') {
    final record = records.singleWhere(
      (r) => r['module_id'] == _quaternionJuliaId,
    );
    final params = (record['parameters'] as List).cast<Map>();
    visualRequire(
      _equal.equals(params.first, {
        'id': 'sliceW',
        'label_en': '4D Slice',
        'type': 'float',
        'min': -1.0,
        'max': 1.0,
        'step': 0.01,
        'default': 0.0,
        'order': 0,
        'control': null,
        'resolved_control': 'slider',
        'options': [],
      }),
      'Quaternion Julia 4D Slice declaration',
    );
    _projectOrder(params, 'order', {params.first});
    params.removeAt(0);
  } else if (name == 'presets') {
    final record = records.singleWhere(
      (r) => r['module_id'] == _quaternionJuliaId,
    );
    for (final preset in [record['default'], ...record['built_in']]) {
      visualRequire(
        (preset['params'] as Map).remove('sliceW') == 0.0,
        'Quaternion Julia presets keep the zero slice',
      );
    }
  } else if (name == 'shader-contracts') {
    final record = records.singleWhere(
      (r) => r['asset'] == _quaternionJuliaShader,
    );
    final slots = record['float_slots'] as List;
    visualRequire(
      record['float_slot_count'] == 21 &&
          _equal.equals(slots.last, {
            'name': 'uSliceW',
            'slot': 20,
            'width': 1,
            'type': 'float',
          }),
      'Quaternion Julia 4D Slice uniform',
    );
    slots.removeLast();
    record['float_slot_count'] = 20;
  }
}

void _evolveCatalogAddition(String name, Map document, Map stage) {
  final key = _inventoryRecordKey(name);
  final ids = (stage['added_module_ids'] as List).cast<String>().toSet();
  final deltas = stage['semantic_deltas'] as Map;
  final payload = document['payload'] as Map;
  final before = (payload['records'] as List).cast<Map>();
  // A shader that is already recorded may gain modules; only its module_ids
  // change, so drop the new IDs and compare it with the retained records.
  final extended = name == 'shader-contracts'
      ? _addedAssets(deltas, ids)
          .where((a) => before.any((r) => r[key] == a))
          .toSet()
      : <String>{};
  final added = name == 'shader-contracts'
      ? _addedAssets(deltas, ids).difference(extended)
      : ids;
  visualRequire(!before.any((r) => added.contains(r[key])),
      'catalog addition ID/asset already present in $name');
  final after = (deltas[name] as List).cast<Map>();
  // Copy before re-ranking; never mutate receipt records or historical bytes.
  final juliaSlice =
      stage['task'] == tesseractTask &&
      const {'parameters', 'presets', 'shader-contracts'}.contains(name);
  final projected = name == 'modules' || extended.isNotEmpty || juliaSlice
      ? after.map(_copy).toList()
      : after;
  if (juliaSlice) _removeQuaternionSlice(name, projected);
  for (final record in projected.where((r) => extended.contains(r[key]))) {
    final members = record['module_ids'];
    visualRequire(members is List && members.toSet().containsAll(ids),
        'catalog addition extended shader must list the new modules');
    record['module_ids'] =
        (members as List).where((id) => !ids.contains(id)).toList();
  }
  if (name == 'modules') {
    final removed = projected.where((r) => added.contains(r[key])).toSet();
    final allEntries = <Map>[];
    final removedEntries = <Map>{};
    final catalogIds = <String>{};
    for (final record in projected) {
      final catalog = record['catalog'];
      visualRequire(record.containsKey('registry_order') && catalog is List,
          'catalog addition invalid module order data');
      for (final entry in catalog as List) {
        visualRequire(
            entry is Map &&
                entry['id'] is String &&
                catalogIds.add(entry['id'] as String),
            'catalog addition invalid/duplicate catalog ID');
        allEntries.add(entry as Map);
        if (removed.contains(record)) removedEntries.add(entry);
      }
    }
    _projectOrder(projected.where((r) => r['registry_order'] != null).toList(),
        'registry_order', removed);
    _projectOrder(allEntries, 'order', removedEntries);
  }
  visualRequire(
      canonicalJson(projected.where((r) => !added.contains(r[key])).toList()) ==
          canonicalJson(before),
      'catalog addition changes existing records in $name; restore them before recording the addition');
  // Keep the result independent of the input stage for subsequent evolution.
  payload['records'] = jsonDecode(jsonEncode(after));
}

Map evolveVisualDocument(String name, Map historical, List<Map> stages) {
  final document = _copy(historical);
  for (final stage in orderedVisualStages(stages)) {
    if (isCatalogAdditionTask(stage['task'])) {
      if (baselineNames.contains(name))
        _evolveCatalogAddition(name, document, stage);
      continue;
    }
    for (final delta in ((stage['semantic_deltas'] as Map)[name] as List? ?? [])
        .cast<Map>()) {
      visualRequire(
          _equal.equals(delta.keys.toSet(), {'path', 'before', 'after'}),
          'semantic delta keys');
      final path = (delta['path'] as String).split('/').skip(1).toList();
      if (stage['task'] == traceBandsTask) {
        // The sealed paths above must still identify the reviewed systems.
        final record = _at(document, path.take(3).toList()) as Map;
        visualRequire(
          const {
            'lorenz_3d',
            'rossler_3d',
            'chen',
            'f0053_chen_attractor',
            'dadras',
            'f0061_dadras_attractor',
            'bouali',
            'f0077_bouali_attractor',
            'thomas_attractor',
            'four_wing',
            'lorenz_2d',
          }.contains(record['module_id']),
          'unexpected trace length module',
        );
        final parent = _at(document, path.sublist(0, path.length - 1));
        if (name == 'parameters') {
          final parameters = parent as List;
          visualRequire(
            parameters.length == delta['after']['order'] &&
                !parameters.any((p) => p['id'] == 'traceBands'),
            'stale trace length schema',
          );
          parameters.add(_copy(delta['after'] as Map));
        } else {
          final params = parent as Map;
          visualRequire(
            !params.containsKey('traceBands'),
            'stale trace length preset',
          );
          params[path.last] = delta['after'];
        }
        continue;
      }
      final fixture = name == 'shader-contracts' &&
          stage['task'] == visualSurfaceTask &&
          delta['path'] == '/payload/records/-';
      if (fixture) {
        final records = document['payload']['records'] as List;
        visualRequire(
            delta['before'] == null &&
                _equal.equals(delta['after'], visualFixtureContract()) &&
                !records.cast<Map>().any((r) => r['asset'] == visualFixture) &&
                stage['binding_maps'][name]['after'][visualFixture] is String &&
                stage['binding_maps'][name]['before']['pubspec.yaml'] !=
                    stage['binding_maps'][name]['after']['pubspec.yaml'],
            'only named fixture addition with source/pubspec binding');
        // Collector order is lexical by asset, not appended source order.
        records.add(_copy(delta['after'] as Map));
        records.sort(
            (a, b) => (a['asset'] as String).compareTo(b['asset'] as String));
        continue;
      }
      visualRequire(
          // orderedVisualStages already verified these exact bundles.
          (stage['task'] == integerPowersTask && name == 'capabilities') ||
          (stage['task'] == extraJuliaTask && name == 'capabilities') ||
          stage['task'] == juliaDeDeepZoomTask ||
          stage['task'] == newtonZ5DeepZoomTask ||
          stage['task'] == lyapunovTask ||
          stage['task'] == lazySusanTask ||
          stage['task'] == latticeTask ||
              stage['task'] == langtonAntTask ||
              stage['task'] == langtonAntPlaybackTask ||
              stage['task'] == offsetDefaultViewsTask ||
              stage['task'] == viewerZoomTask ||
              stage['task'] == focalZoomClampTask ||
              stage['task'] == cantorFocalZoomTask ||
              stage['task'] == rotationLockFlingTask ||
              stage['task'] == catalogDefaultFramingTask ||
              stage['task'] == ifsCurveFramingTask ||
              stage['task'] == ifsSetFramingTask ||
              stage['task'] == defaultViewFraming779Task ||
              stage['task'] == fibonacciWordFramingTask ||
              stage['task'] == sierpinskiPentagonFramingTask ||
              stage['task'] == tentMapFramingTask ||
              stage['task'] == ellipticTask ||
              stage['task'] == expZSquaredFramingTask ||
              stage['task'] == simonbrotTask ||
              stage['task'] == tangentFramingTask ||
              stage['task'] == cosPlusOneFramingTask ||
              stage['task'] == magnetTypeOneFramingTask ||
              stage['task'] == burningSixJuliaTask ||
              (stage['task'] == tricornEightJuliaTask && name == 'presets') ||
              stage['task'] == multirotPlanesFramingTask ||
              stage['task'] == chebyshevJuliaBandsTask ||
              stage['task'] == chenDadrasTrajectoriesTask ||
              stage['task'] == boualiTrajectoryTask ||
              (stage['task'] == gallery3dFormulasTask && name == 'capabilities') ||
              (stage['task'] == galleryAttractorsTask && name == 'capabilities') ||
              (stage['task'] == galleryRootFindingTask && name == 'capabilities') ||
              (stage['task'] == elementaryCaTask && name == 'capabilities') ||
              (stage['task'] == galleryCellularTask && name == 'capabilities') ||
              (stage['task'] == galleryGeometryTask && name == 'capabilities') ||
              (stage['task'] == catalogFamiliesTask &&
                  (name == 'modules' || name == 'capabilities')) ||
              stage['task'] == sierpinskiTriangleFramingTask ||
              stage['task'] == optionCopyTask ||
              stage['task'] == reliefPaletteNamesTask ||
              stage['task'] == mandelbrotPaletteTask ||
              (_randomRangeDeltaHashes.containsKey(stage['task']) &&
                  name == 'edit-random-ranges') ||
              stage['task'] == editRandomizeTask ||
              stage['task'] == editGlideTask ||
              stage['task'] == editChoiceGlideTask ||
              stage['task'] == startHerePaletteTask ||
              (stage['task'] == visualDefaultsTask &&
                  _curatedRuntimeDocuments.contains(name)) ||
              _allowedDelta(name, document, delta, stage['task'] as String),
          'undeclared semantic delta $name ${delta['path']}');
      visualRequire(
          _equal.equals(_at(document, path), delta['before']) &&
              !_equal.equals(delta['before'], delta['after']),
          'stale/no-op semantic delta');
      final parent = _at(document, path.take(path.length - 1).toList());
      // Later deltas may edit inside a replacement; never install stage-owned
      // collections in the evolved document.
      final after = delta['after'];
      final replacement =
          after is Map || after is List ? jsonDecode(jsonEncode(after)) : after;
      if (parent is List) {
        final index = int.parse(path.last);
        if ((stage['task'] == langtonAntTask || stage['task'] == latticeTask) &&
            name == 'shader-contracts') {
          parent.removeAt(index); // Verified retired shader record above.
        } else {
          parent[index] = replacement;
        }
      } else {
        (parent as Map)[path.last] = replacement;
      }
    }
  }
  return document;
}

/// Exhaustive accounting is also tested on hosts without plugins/devices.
void validateVisualCaptureCounts(
    {required int selected,
    required int rendered,
    required int failed,
    required int skipped}) {
  visualRequire(
      selected > 0 && rendered == selected && failed == 0 && skipped == 0,
      'incomplete capture: selected=$selected rendered=$rendered failed=$failed skipped=$skipped; restore shader/plugin/export support and rerun');
}
