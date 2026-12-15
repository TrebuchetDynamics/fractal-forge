import 'dart:convert';
import 'dart:io';

import 'package:flutter_fractals/core/modules/common_params.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_filter.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:yaml/yaml.dart';

// Only the explicit regeneration command in docs/README.md writes files.
void _syncCounts(String path, int total, {Map<String, int> groups = const {}}) {
  final file = File(path);
  final original = file.readAsStringSync();
  final format = NumberFormat.decimalPattern('en');
  var updated = original;

  void replaceCount(RegExp pattern, String replacement) {
    expect(pattern.allMatches(updated), hasLength(1), reason: '$path: $pattern');
    updated = updated.replaceFirst(pattern, replacement);
  }

  replaceCount(RegExp(r'[\d,]+ fractal entries'),
      '${format.format(total)} fractal entries');
  for (final group in groups.entries) {
    final prefix = '| ${group.key} (';
    replaceCount(RegExp('${RegExp.escape(prefix)}[0-9,]+'),
        '$prefix${format.format(group.value)}');
  }
  if (updated == original) return;
  if (const bool.fromEnvironment('UPDATE_CATALOG_COUNTS')) {
    file.writeAsStringSync(updated);
  } else {
    fail('$path has stale counts. Regenerate them as described in docs/README.md.');
  }
}

void main() {
  test('public production fractal counts match the registry', () {
    final registry = ModuleRegistry();
    final modules = registry.modules;
    final diagnostics = modules
        .where((m) => m.shaderAsset.startsWith('shaders/diagnostic/'))
        .length;
    final productionModules = modules
        .where((m) =>
            !m.shaderAsset.startsWith('shaders/diagnostic/') &&
            // Standalone visualizations and image effects are not fractals.
            !const {
              'hydrogen_orbital',
              'epicycles',
              'tesseract',
              'feedback_loop', 'sle_trace', 'fk_random_cluster', 'self_similar_measure', 'poisson_voronoi_crossing', 'uniform_spanning_tree', 'double_dimer',
            }.contains(m.id))
        .toList();
    final production = productionModules.length;

    final productionIds = productionModules.map((m) => m.id).toSet();
    final visible = CatalogRepository.fromRegistry(registry)
        .exploreEntries
        .where((entry) => productionIds.contains(entry.module.id))
        .toList();

    // A 3D or hypercomplex entry can also have a mathematical family.
    // Group it here first so each visible entry contributes exactly once.
    final planar = visible.where((entry) =>
        entry.module.dimension != FractalDimension.threeD &&
        !entry.module.shaderAsset.startsWith('shaders/3d_and_hypercomplex/'));
    final counts = CatalogFilter.countCategories(planar);
    final groups = {
      '3D and hypercomplex': visible.length - planar.length,
      for (final family in [
        'Complex dynamics',
        'Maps, flows and attractors',
        'IFS and geometric constructions',
        'Cellular automata and growth',
        'Root finding',
      ])
        family: counts[family]!,
    };
    groups['Other'] = visible.length - groups.values.reduce((a, b) => a + b);

    _syncCounts('README.md', visible.length, groups: groups);
    _syncCounts('pubspec.yaml', visible.length);
    final pubspec =
        loadYaml(File('pubspec.yaml').readAsStringSync()) as YamlMap;
    expect(pubspec['description'].toString().replaceAll(',', ''),
        contains('${visible.length} fractal entries'));

    expect(production, 1106,
        reason: 'Update the public count when adding a production fractal');
    expect(diagnostics, 7);

    final docs = File('docs/README.md').readAsStringSync().replaceAll(',', '');
    expect(docs, contains('$production production fractals'));
    expect(docs, contains('${production - visible.length} legacy copies'));
    expect(docs, contains('${visible.length} visible fractal entries'));

    expect(
      File('web/landing.html').readAsStringSync(),
      contains('<strong>$production</strong>'),
      reason: 'web landing page has a stale catalog count',
    );

    final listing = jsonDecode(
      File('docs/play-store-localized-listings.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    expect(listing['count'], '$production production fractals');

    // Store campaigns intentionally use a durable, localized 1,000+ claim.
    expect(production, greaterThan(1000));
    final catalogFloor = RegExp(r'\b1[,. ]?000\b');
    final locales = listing['locales'] as Map<String, dynamic>;
    for (final entry in locales.entries) {
      final copy = entry.value as Map<String, dynamic>;
      expect(copy['shortDescription'], matches(catalogFloor),
          reason: '${entry.key} short description has a stale catalog count');
      expect(copy['fullDescription'], matches(catalogFloor),
          reason: '${entry.key} full description has a stale catalog count');
    }

    for (final path in ['lib/l10n/app_en.arb', 'lib/l10n/app_es.arb']) {
      final messages =
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      expect(messages['settingsAboutBlurb'], contains('$production'),
          reason: '$path has a stale About catalog count');
      expect(messages['homeFractalCountBadge'], contains('$production'),
          reason: '$path has a stale home catalog count');
    }
  });

  test('web landing exposes verified downloads', () {
    final landing = File('web/landing.html').readAsStringSync();

    expect(landing, isNot(contains('Public download URL goes here')));
    expect(
      landing,
      contains(
        'https://play.google.com/store/apps/details?id=com.trebuchetdynamics.fractal.forge',
      ),
    );
    expect(
      landing,
      contains(
        'https://github.com/TrebuchetDynamics/fractal-forge/releases/latest',
      ),
    );
  });

  test('README color scheme count is backed by the palette set', () {
    expect(CommonFractalParams.paletteCount, greaterThanOrEqualTo(60));
    expect(File('README.md').readAsStringSync(),
        contains('${CommonFractalParams.paletteCount} color schemes'));
  });

  test('public copy does not advertise undeclared device capabilities', () {
    // Counts are anchored here so stale totals cannot survive translations.
    // Capability claims were not, which is how "camera overlay
    // experiments" reached thirteen locales and the published privacy policy
    // for an app that has never requested camera access.
    //
    // Scope this to store and legal copy. The README's camera looper
    // moves the fractal viewport and does not access a device camera.
    final manifest =
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    final declared = RegExp(r'android:name="android\.permission\.([A-Z_]+)"')
        .allMatches(manifest)
        .map((m) => m.group(1)!)
        .toSet();

    // Capability -> the permission that would justify mentioning it, and the
    // words that name it across the locales the listing ships in.
    const capabilities = <String, ({String permission, List<String> terms})>{
      'camera': (
        permission: 'CAMERA',
        terms: [
          'camera',
          'kamera',
          'caméra',
          'cámara',
          'fotocamera',
          'カメラ',
          '카메라',
          '相机',
          '相機',
          'कैमरा',
        ],
      ),
      'microphone': (
        permission: 'RECORD_AUDIO',
        terms: [
          'microphone',
          'mikrofon',
          'micrófono',
          'microfono',
          'マイク',
          '마이크',
          '麦克风',
          '麥克風',
          'माइक',
        ],
      ),
      'bluetooth': (permission: 'BLUETOOTH', terms: ['bluetooth']),
    };

    final surfaces = <String, String>{
      'docs/store_listing/full_description.txt': '',
      'docs/store_listing/short_description.txt': '',
    };
    for (final path in surfaces.keys.toList()) {
      final f = File(path);
      if (f.existsSync()) surfaces[path] = f.readAsStringSync();
    }
    final listing = jsonDecode(
      File('docs/play-store-localized-listings.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    for (final entry in (listing['locales'] as Map<String, dynamic>).entries) {
      final copy = entry.value as Map<String, dynamic>;
      surfaces['play listing ${entry.key}'] =
          '${copy['title']}\n${copy['shortDescription']}\n'
          '${copy['fullDescription']}';
    }

    // The privacy policy is a different case and is checked separately below:
    // it is correct, and deliberate, for it to enumerate capabilities under
    // "Permissions we do not request". A bare-term scan cannot tell that
    // apart from a claim, so the policy is matched on affirmative phrasing
    // instead. It is a single English document, so English patterns suffice.
    final policy = File('web/privacy-policy.html');
    if (policy.existsSync()) {
      final text = policy.readAsStringSync();
      for (final cap in capabilities.entries) {
        if (declared.contains(cap.value.permission)) continue;
        final claim = RegExp(
          r'(requests?|require[sd]?|uses?|access(es)? (to )?(your )?)'
                  r'[^.<>]{0,40}\b${cap.key}\b'
              .replaceAll(r'${cap.key}', RegExp.escape(cap.key)),
          caseSensitive: false,
        );
        expect(
          claim.hasMatch(text),
          isFalse,
          reason: 'web/privacy-policy.html appears to claim ${cap.key} use, '
              'but android.permission.${cap.value.permission} is not '
              'declared. Stating that a capability is NOT requested is fine; '
              'claiming it is used is not.',
        );
      }
    }

    for (final cap in capabilities.entries) {
      if (declared.contains(cap.value.permission)) continue;
      for (final term in cap.value.terms) {
        // ASCII terms get word boundaries so "camera" does not match inside
        // an unrelated word; CJK and Devanagari have no such boundaries.
        final ascii = RegExp(r'^[a-zA-Zàâçéèêëîïôûùüÿñæœ]+$').hasMatch(term);
        final pattern = RegExp(
          ascii ? '\\b${RegExp.escape(term)}\\b' : RegExp.escape(term),
          caseSensitive: false,
          unicode: true,
        );
        for (final surface in surfaces.entries) {
          expect(
            pattern.hasMatch(surface.value),
            isFalse,
            reason: '${surface.key} mentions "$term", but the app does not '
                'declare android.permission.${cap.value.permission}. Either '
                'add the permission because the feature is real, or reword '
                'the copy — advertising a capability the app cannot use is a '
                'store-policy and privacy-statement problem.',
          );
        }
      }
    }
  });
}
