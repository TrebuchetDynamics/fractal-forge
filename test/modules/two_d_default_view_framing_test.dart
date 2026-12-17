import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

// Module id -> the default view that frames the figure, then the view that
// the entry had before, which stays reachable as the Classic preset.
// Each view is (pan x, pan y, zoom).
const _framed = {
  'magnet2_julia': (
    (3.0, 0.3, 0.2),
    (-0.4686274509803922, 0.011764705882352944, 0.6958823529411765),
  ),
  'f0513_sec_z_c': (
    (1.0, 0.0, 0.2),
    (-0.7627450980392158, 0.18117647058823527, 1.3841176470588237),
  ),
  'celtic_power5_julia': (
    (0.0, 0.0, 0.45),
    (-0.37647058823529417, -0.10745098039215686, 1.362941176470588),
  ),
  'transcendental_sin': (
    (0.0, 0.0, 0.3),
    (-0.6352941176470589, 0.14196078431372547, 1.1441176470588237),
  ),
  'astroid': ((-0.5, 0.0, 0.2), (0.4, 0.0, 0.4)),
};

void main() {
  final registry = ModuleRegistry();

  for (final MapEntry(key: id, value: (framed, earlier)) in _framed.entries) {
    test('$id opens on the framed view and keeps the earlier one as Classic',
        () {
      final module = registry.byId(id);
      final view = module.defaultPreset.view;
      expect((view.pan.x, view.pan.y, view.zoom), framed);

      final classic = module.builtInPresets.first;
      expect(classic.id, '$id-classic');
      expect(classic.name, 'Classic');
      expect(
        (classic.view.pan.x, classic.view.pan.y, classic.view.zoom),
        earlier,
      );
      // Only the view moved: parameters are the same in both presets.
      expect(classic.params, module.defaultPreset.params);
    });
  }

  test('other shared transcendental entries keep the id-derived view', () {
    final view = registry.byId('f0514_cot_z_c').defaultPreset.view;
    expect(view.pan.x, isNot(0.0));
    expect(view.zoom, isNot(0.2));
  });
}
