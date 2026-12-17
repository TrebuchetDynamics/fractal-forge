import 'package:flutter/foundation.dart';
import 'package:flutter_fractals/core/modules/burning_ship_degrees.dart';
import 'package:flutter_fractals/core/modules/builders/escape_time/catalog.dart';
import 'package:flutter_fractals/core/modules/builders/raymarched_3d/catalog.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_entry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_family.dart';
import 'package:flutter_fractals/features/catalog/data/performance_fractal_catalog.dart';

/// Catalog data source for the Explore screen.
///
/// Phase 1: derives entries from currently implemented modules while assigning
/// stable catalog IDs. This keeps IDs future-proof for PRD-200 ingest.
class CatalogRepository {
  final List<CatalogEntry> entries;

  const CatalogRepository({required this.entries});

  /// Hide legacy copies from Explore without removing their saved identities.
  /// Life-like rule B/S has no birth or survival counts, so it only shows an
  /// empty grid.
  Iterable<CatalogEntry> get exploreEntries => entries.where((entry) =>
      !burningShipDegrees.containsKey(entry.module.id) &&
      entry.catalogId != 'core.f1143_anti_buddhabrot' &&
      entry.catalogId != 'core.life_like_b000_s000');

  factory CatalogRepository.fromRegistry(ModuleRegistry registry) {
    return CatalogRepository.fromFamilies(
      coreModules: registry.modules,
      performanceModules: PerformanceFractalCatalog.buildModules(),
    );
  }

  static final _categoriesById = {
    for (final config in escapeTimeCatalog) config.id: config.category,
    for (final config in raymarched3DCatalog) config.id: config.category,
    'hydrogen_orbital': 'Scientific Visualization',
    'epicycles': 'Spectral Fractals',
    'tesseract': 'Scientific Visualization',
    'sle_trace': 'Maps, flows and attractors',
    'lorenz_3d': 'Maps, flows and attractors',
    'rossler_3d': 'Maps, flows and attractors',
    'henon_recurrence': 'Maps, flows and attractors',
    'fk_random_cluster': 'Cellular automata and growth',
    'self_similar_measure': 'IFS and geometric constructions',
    'poisson_voronoi_crossing': 'Cellular automata and growth',
    'uniform_spanning_tree': 'Cellular automata and growth',
    'coupled_logistic_map_lattice': 'Spatiotemporal Chaos',
    'dla_3d': 'Cellular automata and growth',
    'double_dimer': 'Cellular automata and growth',
    'feedback_loop': 'Procedural and artistic systems',
    // Phoenix is a custom module with no catalog config.
    'phoenix': 'Escape-Time',
    'quaternion_julia_cubic_3d': 'Complex dynamics',
    'number_wall': 'Number Walls',
  };

  factory CatalogRepository.fromFamilies({
    required Iterable<FractalModule> coreModules,
    Iterable<FractalModule> performanceModules = const [],
  }) {
    final performanceIds =
        performanceModules.map((module) => module.id).toSet();
    final entries = <CatalogEntry>[
      for (final module in coreModules)
        if (!performanceIds.contains(module.id))
          entryForModule(module, family: CatalogFamily.core),
      for (final module in performanceModules)
        entryForModule(module, family: CatalogFamily.performance),
    ];

    return CatalogRepository(entries: List.unmodifiable(entries));
  }

  /// Derives the catalog ID and category for a single runtime module.
  static CatalogEntry entryForModule(
    FractalModule module, {
    required CatalogFamily family,
  }) {
    return CatalogEntry(
      // Stable prefix to decouple future module refactors from IDs.
      catalogId: family.catalogIdFor(module),
      module: module,
      category: family.forcedCategory ??
          (module.id == 'number_wall'
              ? 'Number Walls'
              : FractalMathematics.forModule(module,
                      category: _categoriesById[module.id])
                  .family),
      aliases: module.id == 'baker_map'
          ? const ["baker's map", 'baker map', 'stretch and stack', 'unit square']
          : module.id == 'dla_3d'
              ? const ['3D DLA', 'diffusion limited aggregation']
              : const [],
      family: family,
    );
  }

  CatalogEntry byCatalogId(String catalogId) {
    return entries.firstWhere((entry) => entry.catalogId == catalogId);
  }

  @visibleForTesting
  Set<String> allIds() => entries.map((e) => e.catalogId).toSet();
}
