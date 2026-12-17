import 'dart:io';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

// Module id -> shader and the view that the id-derived auto-defaults gave
// before the entry had an explicit default view (pan x, pan y, zoom).
const _entries = {
  'cantor_dust': (
    'cantor_dust_gpu.frag',
    0.75,
    [-0.511764705882353, 0.04156862745098038, 0.6676470588235295],
  ),
  'vicsek_fractal': (
    'vicsek_gpu.frag',
    0.75,
    [-0.6431372549019608, 0.1011764705882353, 1.1864705882352942],
  ),
  'greek_cross_fractal': (
    'greek_cross_gpu.frag',
    0.75,
    [-0.7725490196078432, 0.011764705882352944, 0.713529411764706],
  ),
  'hexaflake': (
    'hexaflake_gpu.frag',
    0.8,
    [-0.45882352941176474, 0.11843137254901959, 0.9994117647058824],
  ),
  'pentaflake': (
    'pentaflake_gpu.frag',
    0.8,
    [-0.5647058823529412, -0.1011764705882353, 1.3205882352941178],
  ),
  'sierpinski_tetrahedron': (
    'sierpinski_tetrahedron_gpu.frag',
    0.8,
    [-0.7745098039215687, -0.19058823529411764, 1.1476470588235295],
  ),
};

void main() {
  for (final MapEntry(key: id, value: (shader, zoom, classic))
      in _entries.entries) {
    test('$id draws a bounded figure on a plain backdrop', () {
      final source = File(
        'shaders/ifs_and_geometric/$shader',
      ).readAsStringSync();

      // The old backdrop: diagonal stripes that hid the figure.
      expect(source, isNot(contains('sin(17.0 * p.x + 11.0 * p.y)')));
      // Subdivision stops at three pixels a cell, so the set keeps area.
      expect(source, contains('3.0 * px'));
    });

    test('$id opens centred and keeps the earlier view as Classic', () {
      final module = ModuleRegistry().byId(id);
      final view = module.defaultPreset.view;

      expect([view.pan.x, view.pan.y, view.zoom], [0.0, 0.0, zoom]);

      final saved = module.builtInPresets.first;
      expect(saved.id, '$id-classic');
      expect([saved.view.pan.x, saved.view.pan.y, saved.view.zoom], classic);
      expect(
        saved.params['iterations'],
        module.defaultPreset.params['iterations'],
      );
    });
  }
}
