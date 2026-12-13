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
const deepZoomPerturbationTask = 'DEEP-ZOOM-001-PERTURBATION-CORE';
const _perturbationShader = 'shaders/escape_time_family/core/escape_time_perturb_gpu.frag';
const _referenceOrbitWorker = 'lib/core/services/rendering/deep_reference_orbit.dart';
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
];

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

const focalZoomClampTask = 'FOCAL-ZOOM-CLAMP-155';
const focalZoomClampPaths = [
  'lib/features/renderer/widgets/renderer/input/gesture_handler.dart',
  'test/migration/support/provenance_transition.dart',
  'test/migration/support/visual_presentation_evolution.dart',
];
// Wheel-to-max in three physical scenarios: with zero prior pan and no
// rotation, pan is (50, -30) / 240 * (1/10 - 1/1e12), not (50, -30) / 240 / 10.
const _focalZoomClampDeltaHash =
    '1ae75e2f916a79e7814250305f7dec940ed6ad1a0d9b701b769f26bd3fba7bd3';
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
const reliefPaletteNamesTask = 'RELIEF-PALETTE-NAMES-419';
// Only English display labels for colorScheme options 50–63 in the catalog
// parameter inventory and interpolation schema snapshots.
const _reliefPaletteNamesDeltaHash =
    '01fc446ae5c5a63693d9b2101840d01791167f8b6b28eeecfdb21fd20326eda7';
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

[Showing lines 1-1158 of 3013 (50.0KB limit). Use offset=1159 to continue.]