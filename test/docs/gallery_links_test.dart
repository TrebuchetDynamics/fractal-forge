import 'dart:io';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

// English display names are not unique across the catalog.
const _moduleIds = {
  'Lorenz Attractor (2D)': 'lorenz_2d',
  'Thomas Attractor': 'thomas_attractor',
  'Clifford Attractor': 'clifford',
  'Gumowski-Mira Map': 'gumowski_mira',
  'Aizawa Attractor': 'aizawa',
  'Hopalong Attractor': 'hopalong',
  'Sierpinski Carpet': 'sierpinski_carpet',
  'Penrose Tiling (P3)': 'penrose_tiling',
  'Barnsley Fern': 'barnsley_fern',
  'Ammann-Beenker Tiling': 'ammann_beenker',
  'Lévy Tapestry': 'levy_tapestry',
  'Fractal Canopy': 'fractal_canopy',
  'Steiner Chain': 'steiner_chain',
  'Sierpinski Pentagon': 'sierpinski_pentagon',
  'Rule 90 Linear CA': 'rule90_linear_ca',
  'Rule 150 Linear CA': 'rule150_linear_ca',
  'Wolfram Rule 30': 'wolfram_rule30',
  'Abelian Sandpile': 'sandpile',
  'Wireworld': 'wireworld',
  'Maze CA': 'maze_ca',
  'Cyclic CA': 'cyclic_ca',
  "Brian's Brain": 'brian_brain',
  'Mandelbulb': 'mandelbulb',
  'Mandelbox': 'mandelbox',
  'Jerusalem Cube 3D': 'jerusalem_cube_3d',
  'Quaternion Julia 3D': 'quaternion_julia_3d',
  'KIFS Menger Sponge': 'kifs_menger',
  'Recursive Sine-Warped Sphere': 'recursive_sine_sphere',
  'Newton Fractal (z³ - 1)': 'newton_z3',
  'Householder Fractal': 'householder',
  'Newton z⁴−1': 'newton_z4',
  'Newton z⁵−1': 'newton_z5',
  'Steffensen z³−1': 'steffensen_z3',
  'Riemann Zeta Newton Basins': 'zeta_newton',
  'Mandelbrot': 'mandelbrot',
  'Burning Ship': 'burning_ship',
  'Tricorn': 'tricorn',
  'Phoenix': 'phoenix',
  'Julia': 'julia',
  'Mandelbrot + Julia': 'julia_dual',
};

const _unlinked = {
  '../assets/readme/julia-fire-001.webp',
  '../assets/readme/julia-fire-002.webp',
};

// Both layouts capture the original picture and caption, src, module name,
// preset name and optional link. The Deep Spiral zoom isn't part of its name.
final _cell = RegExp(
  r'(<img src="([^"]+)".*?<strong>([^<]+)</strong> · ([^<]+))'
  r'(?:<br><a href="([^"]*)">Open this view</a>)?</td>',
);
final _paragraph = RegExp(
  r'(!\[.*?\]\(([^)]+)\)\n\n\*\*(.+?) · (.+?)(?: · [^*]+)?\*\* — .*)'
  r'(?:\n\n\[Open this view\]\(([^)]*)\))?',
);

void main() {
  test('gallery fractals show a reviewed formula', () {
    final gallery = File('docs/gallery.md').readAsStringSync();
    final links = [
      ..._cell.allMatches(gallery),
      ..._paragraph.allMatches(gallery),
    ].map((match) => match[5]).nonNulls;
    expect(links, isNotEmpty);
    expect(links, hasLength('Open this view'.allMatches(gallery).length));

    final catalog = CatalogRepository.fromRegistry(ModuleRegistry());
    final l10n = AppLocalizationsEn();
    for (final href in links) {
      final uri = Uri.parse(href.replaceAll('&amp;', '&'));
      final link = DeepLinkCodec.parseUri(uri) ?? fail('Invalid link: $uri');
      final entry = catalog.entries.singleWhere(
        (e) => e.module.id == link.type,
      );
      // Compact links omit parameters that match their schema defaults.
      final formula = entry.mathematics.describeFormula(l10n, {
        for (final param in entry.module.parameters)
          param.id: param.defaultValue,
        ...link.toParams(),
      });
      expect(
        formula.warning,
        isFalse,
        reason: '${entry.catalogId}: ${formula.text}',
      );
    }
  });

  test('links open the preset named in the caption', () {
    final file = File('docs/gallery.md');
    final original = file.readAsStringSync();
    final registry = ModuleRegistry();
    final unlinked = <String>[];
    final stale = <String>[];
    var linked = 0;

    String syncLink(Match match, {required bool html}) {
      final caption = match[1]!;
      final src = match[2]!;
      if (_unlinked.contains(src)) {
        unlinked.add(src);
        if (match[5] != null) stale.add(src);
        return '$caption</td>';
      }

      final name = match[3]!.replaceAll('&#x27;', "'");
      final presetName = match[4]!;
      final id = _moduleIds[name] ?? fail('$src: unknown module $name');
      final module = registry.byId(id);
      final preset = presetName == 'Default'
          ? module.defaultPreset
          : module.builtInPresets.singleWhere(
              (preset) => preset.name == presetName,
              orElse: () => fail('$name: unknown preset $presetName'),
            );
      final url = DeepLinkCodec.buildWebUri(
        moduleId: module.id,
        params: preset.params,
        view: preset.view,
      ).toString();
      final href = html ? url.replaceAll('&', '&amp;') : url;
      final actual = html ? match[5]?.replaceAll('&amp;', '&') : match[5];
      if (actual != url || match[5] != href) stale.add(src);
      expect(url.length, lessThanOrEqualTo(4096), reason: src);
      expect(
        DeepLinkCodec.parseUri(Uri.parse(url))?.type,
        module.id,
        reason: src,
      );
      linked++;
      return html
          ? '$caption<br><a href="$href">Open this view</a></td>'
          : '$caption\n\n[Open this view]($href)';
    }

    expect(RegExp(r'<img |!\[').allMatches(original), hasLength(50));
    final updated = original
        .replaceAllMapped(_cell, (m) => syncLink(m, html: true))
        .replaceAllMapped(_paragraph, (m) => syncLink(m, html: false));
    expect(unlinked, unorderedEquals(_unlinked));
    expect(linked, 48);
    expect('Open this view'.allMatches(updated), hasLength(48));
    if (stale.isEmpty) return;
    if (const bool.fromEnvironment('UPDATE_GALLERY_LINKS')) {
      file.writeAsStringSync(updated);
    } else {
      fail(
        'Missing or stale gallery links: ${stale.join(', ')}. '
        'Regenerate with UPDATE_GALLERY_LINKS as described in docs/README.md.',
      );
    }
  });
}
