import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_entry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';

import '../../research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart'
    show isNonFractalModule;

/// Production count and the subset visible in Explore, in registry order.
({int production, List<CatalogEntry> visible}) productionCatalog(
  ModuleRegistry registry,
) {
  final modules = registry.modules.where(
    (m) =>
        !m.shaderAsset.startsWith('shaders/diagnostic/') &&
        !isNonFractalModule(m.id),
  );
  final ids = modules.map((m) => m.id).toSet();
  final visible = CatalogRepository.fromRegistry(
    registry,
  ).exploreEntries.where((entry) => ids.contains(entry.module.id)).toList();
  return (production: modules.length, visible: visible);
}
