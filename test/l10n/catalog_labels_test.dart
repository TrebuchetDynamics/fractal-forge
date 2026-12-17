import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_entry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_favorites_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_filter.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/presets/preset_sheet.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/l10n/catalog_labels.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final es = lookupAppLocalizations(const Locale('es'));
  final registry = ModuleRegistry();
  final repo = CatalogRepository.fromRegistry(registry);

  test('registry labels come from paired dictionaries or named exceptions', () {
    Map<String, dynamic> read(String path) =>
        jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
    final english = read('lib/l10n/app_en.arb');
    final spanish = read('lib/l10n/app_es.arb');
    final pairs = {
      for (final plane in ['XY', 'XZ', 'YZ', 'XW', 'YW', 'ZW'])
        (en.tesseractAngle(plane), es.tesseractAngle(plane)),
      for (var i = 1; i <= 3; i++) ...[
        (en.measureRate(i), es.measureRate(i)),
        (en.measureShift(i), es.measureShift(i)),
        (en.measureWeight(i), es.measureWeight(i)),
      ],
      for (final key in english.keys)
        if (!key.startsWith('@')) (english[key], spanish[key]),
    };
    final exceptions = <String, dynamic>{
      for (final group in read('test/l10n/catalog_invariants.json').values)
        ...group as Map<String, dynamic>,
    };
    final seen = <String>{};
    final missing = <String>{};
    void check(String id, String a, String b) {
      if (a == b && exceptions[id] == a) {
        seen.add(id);
      } else if (!pairs.contains((a, b)) || a == b) {
        missing.add('$id ($a / $b)');
      }
    }

    for (final category in repo.entries.map((e) => e.category).toSet()) {
      check(
        'category/$category',
        catalogCategory(en, category),
        catalogCategory(es, category),
      );
    }
    for (final m in registry.modules) {
      if (m.shaderAsset.startsWith('shaders/diagnostic/')) continue;
      check(m.id, m.displayName(en), m.displayName(es));
      for (final preset in m.builtInPresets) {
        expect(preset.displayName(en), preset.name, reason: preset.id);
        check(
          'preset/${preset.id}',
          preset.displayName(en),
          preset.displayName(es),
        );
      }
      for (final p in m.parameters) {
        check('param/${p.id}/${p.label(en)}', p.label(en), p.label(es));
        for (final o in p.options) {
          // Computed hue pairs and numbered relief labels combine ARB messages.
          if (p.id == 'colorScheme' && (o.value as int) >= 12) {
            expect(
              o.label(es),
              isNot(o.label(en)),
              reason: '${m.id}/${o.value}',
            );
            continue;
          }
          check(
            'option/${p.id}/${o.value}/${o.label(en)}',
            o.label(en),
            o.label(es),
          );
        }
      }
    }
    expect(
      missing.take(20),
      isEmpty,
      reason: '${missing.length} missing labels',
    );
    expect(seen, exceptions.keys.toSet());
  });
  test('Lazy Susan keeps its stored value across locales', () {
    final variation = registry
        .byId('fractal_flame')
        .parameters
        .singleWhere((p) => p.id == 'variation');
    final option = variation.options.singleWhere((o) => o.value == 41);
    expect(option.label(en), 'Lazy Susan');
    expect(option.label(es), 'Plato giratorio');
  });

  test('escape-time power controls use the shared dictionary label', () {
    final power = registry
        .byId('tricorn')
        .parameters
        .singleWhere((p) => p.id == 'power');
    expect(power.label(en), en.paramPower);
    expect(power.label(es), es.paramPower);
  });

  test(
    'search finds the same entry by localized category and canonical ID',
    () {
      final entry = repo.byCatalogId('core.tricorn');
      for (final query in [
        'Dinámica compleja',
        'Complex dynamics',
        'core.tricorn',
      ]) {
        expect(
          CatalogSearchQuery.fromText(query).matches(entry, es),
          isTrue,
          reason: query,
        );
      }
    },
  );
  test(
    'translated names retain canonical spelling, aliases and stable IDs',
    () {
      final original = repo.byCatalogId('core.sierpinski_triangle');
      final entry = CatalogEntry(
        catalogId: original.catalogId,
        module: original.module,
        category: original.category,
        aliases: const ['gasket'],
      );
      expect(entry.module.displayName(es), 'Triángulo de Sierpiński');
      // Match the title itself, not a combination of title and ID tokens.
      expect(
        CatalogSearchQuery.fromText('triangulo de sierpinski')
            .relevanceScore(entry, es),
        0,
      );
      expect(
        CatalogSearchQuery.fromText('Sierpiński Triangle').matches(entry, en),
        isTrue,
      );
      for (final query in [
        'Sierpinski Triangle',
        'gasket',
        'core.sierpinski_triangle',
      ]) {
        expect(
          // Require an exact alias or ID, not just tokens found in metadata.
          CatalogSearchQuery.fromText(query).relevanceScore(entry, es),
          1,
          reason: query,
        );
      }
    },
  );

  // One representative of each of the seven groups in the README.
  for (final (id, control, preset) in [
    ('mandelbox', 'Límite de plegado', 'Espacio plegado'),
    ('tricorn', 'Potencia', 'Bajorrelieve al amanecer'),
    ('gumowski_mira', 'Escala de y', 'Clásico'),
    ('bedford_mcmullen_carpet', 'Profundidad', 'Clásico'),
    ('wolfram_rule30', 'Regla', 'Clásico'),
    ('newton_z3', 'Relajación', 'Clásico'),
    ('poincare_disk_tiling', 'Lados del polígono', 'Clásico'),
  ]) {
    testWidgets('$id shows Spanish controls and built-ins', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      h.controller.selectModule(h.registry.byId(id), animate: false);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester.pumpWidget(
        h.wrapScaffold(const FractalControlsHud(), locale: const Locale('es')),
      );
      await tester.pumpAndSettle();
      expect(find.text(control), findsWidgets);
      await tester.pumpWidget(
        h.wrapScaffold(
          Provider.value(
            value: await PresetStore.create(),
            child: const PresetSheet(),
          ),
          locale: const Locale('es'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(preset), findsWidgets);
    });
  }

  testWidgets('locale switch preserves favorites, user names and saved links', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final h = FractalControllerWidgetHarness();
    addTearDown(h.dispose);
    final c = h.controller;
    final entry = repo.byCatalogId('core.mandelbox');
    c.selectModule(entry.module, animate: false);
    c.updateParam('foldLimit', 1.25);
    final favorites = CatalogFavoritesStore();
    addTearDown(favorites.dispose);
    expect(await favorites.toggle(entry.catalogId), isTrue);
    final store = await PresetStore.create();
    final custom = FractalPreset(
      id: 'mine',
      moduleId: c.module.id,
      name: 'Folded Space',
      params: c.params,
      view: c.view,
      createdAt: DateTime(2026),
    );
    await store.saveUserPreset(custom);
    final uri = DeepLinkService.buildUri(
      moduleId: c.module.id,
      params: c.params,
      view: c.view,
    );
    for (final locale in ['en', 'es']) {
      await tester.pumpWidget(
        h.wrapScaffold(
          Provider.value(value: store, child: const PresetSheet()),
          locale: Locale(locale),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Folded Space'), findsNWidgets(locale == 'en' ? 2 : 1));
    }
    expect(find.text('Espacio plegado'), findsOneWidget);
    final restored = CatalogFavoritesStore();
    addTearDown(restored.dispose);
    await restored.loaded;
    expect(restored.ids, {entry.catalogId});
    expect(
      (await store.loadUserPresets(c.module.id)).single.toJson(),
      custom.toJson(),
    );
    c.selectModule(h.registry.byId('julia'), animate: false);
    final link = DeepLinkService.parseIncomingLink(uri.toString())!;
    c.selectModule(
      h.registry.byId(link.type),
      initialParams: link.toParams(),
      animate: false,
    );
    await tester.pumpAndSettle();
    expect(c.module.id, entry.module.id);
    expect(c.params, custom.params);
    expect(find.text('Espacio plegado'), findsOneWidget);
  });
}
