import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/deep_zoom_oracle.dart';

// Explicitly reviewed difference from the 26 mappings at 50756b6.
const _additional = {
  'f0177_mink_julia',
  'f0178_star_julia',
  'f0180_jumping_jack_julia',
  'f0181_twin_spiral_julia',
  'f0182_hyperbolic_julia',
  'f0184_centrally_symmetric_julia',
  'f0185_thistle_julia',
  'f0186_zig_zag_julia',
  'f0187_spider_julia',
  'f0188_flower_julia',
  'f0189_medusa_julia',
  'f0190_broccoli_julia',
  'f0191_spring_julia',
  'f0192_maze_julia',
  'f0193_gossamer_julia',
  'f0194_sparse_dust_julia',
  'f0195_period_8_julia',
  'f0196_period_9_julia',
  'f0197_near_boundary_julia',
  'f0198_grainy_julia',
  'f0199_flying_bird_julia',
  'f0200_infinity_julia',
  'f0201_northern_light_julia',
  'f0202_lacework_julia',
  'yinfinite_julia',
};

void main() {
  test('25 more fixed-c Julia openings support anchored GPU navigation', () {
    final registry = ModuleRegistry();
    expect(_additional, hasLength(25));
    expect(juliaBoundaries.keys, unorderedEquals(_additional));
    for (final id in _additional) {
      final module = registry.byId(id);
      final spec = kJuliaVariantSpecs[id];
      expect(spec?.baseId, 'mandelbrot', reason: id);
      expect((spec!.cReal, spec.cImag), (null, null), reason: id);
      for (final gpu in [false, true]) {
        expect(
          FractalViewInputBounds.maxZoomFor(
            moduleId: id,
            params: module.defaultPreset.params,
            deepZoomBackend: gpu,
          ),
          gpu ? 1e60 : 1e12,
          reason: id,
        );
      }
      for (final zoom in [1e4, 1e20, 1e30, 1e60]) {
        expect(
          const PrecisionLadderPolicy()
              .decide(
                moduleId: id,
                dimension: module.dimension,
                zoom: zoom,
                anchored: zoom > 1e12,
                shortSidePixels: 1080,
              )
              .usesPerturbationGpu,
          isTrue,
          reason: '$id $zoom',
        );
      }
    }
  });

  group('julia variant perturbation specs', () {
    test('core julia and verified family variants are present', () {
      expect(kJuliaVariantSpecs['julia']!.baseId, 'mandelbrot');
      expect(kJuliaVariantSpecs['celtic_julia']!.baseId, 'celtic');
      expect(kJuliaVariantSpecs['celtic_julia']!.cReal, -0.70176);
      expect(kJuliaVariantSpecs['celtic_julia']!.cImag, -0.3842);
      expect(kJuliaVariantSpecs['buffalo_julia']!.cReal, -0.45);
      expect(kJuliaVariantSpecs['burning_ship_julia']!.cReal, -0.52);
      expect(kJuliaVariantSpecs['tricorn_julia']!.cImag, 0.74);
    });

    test('f-series preset julias route as z^2+c with param-sourced c', () {
      for (final id in [
        'f0143_dendrite_julia',
        'f0146_basilica_julia',
        'f0158_period_7_julia',
        'f0176_dendritic_tree_julia',
      ]) {
        final spec = kJuliaVariantSpecs[id];
        expect(spec, isNotNull, reason: id);
        expect(spec!.baseId, 'mandelbrot', reason: id);
        expect(
          spec.cReal,
          isNull,
          reason: '$id must read c from juliaCReal/juliaCImag params',
        );
      }
    });

    test('every spec baseId maps to a real shader formula', () {
      const knownBaseIds = {
        'mandelbrot',
        'burning_ship',
        'buffalo',
        'tricorn',
        'celtic',
        'multibrot3',
        'multibrot4',
        'multibrot5',
        'phoenix',
      };
      for (final spec in kJuliaVariantSpecs.values) {
        expect(knownBaseIds, contains(spec.baseId));
      }
    });

    test('excluded families are not present', () {
      for (final id in [
        'phoenix_julia',
        'celtic_cubic_julia',
        'burning_ship_perp_julia',
        'cosine_julia',
        'perpendicular_julia',
        'dual_quaternion_julia',
      ]) {
        expect(kJuliaVariantSpecs.containsKey(id), isFalse, reason: id);
      }
    });
  });
}
