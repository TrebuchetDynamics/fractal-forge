import 'dart:convert';

// Existing locked test dependency.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, Object?> _presetIdentity(FractalPreset preset) {
  final params = {...preset.params};
  if (preset.moduleId == 'lyapunov') {
    expect(params.remove('sequence'), 0);
    expect(params.remove('rateC'), 3.5);
  }
  // #580 adds a zero-default slice without changing any retained values.
  if (preset.moduleId == 'quaternion_julia_3d') {
    expect(params.remove('sliceW'), 0.0);
  }
  if (preset.moduleId == 'coupled_logistic_map_lattice') {
    expect(params['iterations'], 160.0);
    params['iterations'] = 204.0;
  }
  final view = preset.toJson()['view'] as Map<String, Object?>;
  // #789 reframed this named preset. Keep the pre-refactor hash intact.
  if (preset.moduleId == 'mandelbox' && preset.id == 'mandelbox-folded-space') {
    expect(view['zoom'], 0.14, reason: 'Folded Space framing');
    view['zoom'] = 0.55;
  }
  // #814 changes only the opening and Relief cameras. Check both new
  // values before reconstructing the pre-refactor identity.
  if (preset.moduleId == 'magnet_type_1' &&
      const {'magnet_type_1-default', 'magnet1-relief'}.contains(preset.id)) {
    expect([view['panX'], view['zoom']], [1.3, 0.2]);
    view['panX'] = 1.0;
    view['zoom'] = 1.2;
  }
  if (preset.moduleId == 'slice_multirot_planes') {
    // #816 changes only the camera shared by Default, Classic and the cuts.
    expect((view['panY'], view['zoom']), (-0.12, 0.3));
    view
      ..['panY'] = 0.0
      ..['zoom'] = 0.9;
  }
  return {
    'id': preset.id,
    'name': preset.name,
    'params': params,
    'view': view,
  };
}

// #1196 changes only the spelling of these five labels. Restore the captured
// text; the pinned hash still covers every other character.
const _capturedSpelling = {
  'Color Cycle': 'Colour Cycle',
  'Color contours': 'Colour contours',
  'Nonzero color': 'Nonzero colour',
  'Zero color': 'Zero colour',
  'Background color': 'Background colour',
};

// Modules added after the capture below. They are not part of the refactor
// this test protects, so leave them out of the pinned dump.
const _addedAfterCapture = {
  // Sculpture gallery batch 4.
  'sculpture_coiled_coil',
  'sculpture_puzzle_ball',
  'sculpture_pythagoras_cube_tree',
  'sculpture_recursive_aqueduct',
  'sculpture_recursive_cube_frame',
  'sculpture_snow_crystal',
  // Curved chaos games.
  'curved_chaos_game_curvature',
  'curved_chaos_game_hyperbolic',
  'curved_chaos_game_spherical',
  // Fractal art gallery batch 5.
  'art_ford_circles',
  'art_ford_circles_disc',
  'art_fractal_spirograph',
  'art_h_tree',
  'art_hitomezashi_stitching',
  'art_hyperbolic_tiling',
  'art_modular_times_table',
  // Fourier visualization.
  'epicycles',
  // 4D visualization.
  'tesseract',
  // Viewer-local image feedback.
  'sle_trace', // Finite Loewner trace on Canvas.
  'fk_random_cluster', // Finite geometry on Canvas.
  'self_similar_measure', // Finite measure on Canvas.
  'poisson_voronoi_crossing', // Finite geometry on Canvas.
  'uniform_spanning_tree', // Finite geometry on Canvas.
  'double_dimer', // Finite geometry on Canvas.
  'lorenz_3d', // Rotatable finite orbits on Canvas.
  'rossler_3d',
  'henon_recurrence', // Thresholded orbit pairs on Canvas.
  'baker_map',
  'dla_3d',
  'menger_4d_slice',
  'quaternion_julia_cubic_3d',
  'feedback_loop',
  'threeply',
};

// New default zoom, then the captured id-derived pan x, pan y and zoom.
const _ifsFraming = {
  'dragon_curve': (
    0.9,
    (-0.6705882352941177, 0.1843137254901961, 1.2288235294117649),
  ),
  'hilbert_curve': (
    0.75,
    (-0.6333333333333334, 0.17490196078431375, 1.2005882352941177),
  ),
  'peano_curve': (
    0.75,
    (-0.6000000000000001, -0.17176470588235296, 0.9464705882352942),
  ),
  'rauzy_fractal': (
    0.9,
    (-0.42352941176470593, -0.18274509803921568, 0.6711764705882353),
  ),
  'cantor_dust': (
    0.75,
    (-0.511764705882353, 0.04156862745098038, 0.6676470588235295),
  ),
  'vicsek_fractal': (
    0.75,
    (-0.6431372549019608, 0.1011764705882353, 1.1864705882352942),
  ),
  'greek_cross_fractal': (
    0.75,
    (-0.7725490196078432, 0.011764705882352944, 0.713529411764706),
  ),
  'hexaflake': (
    0.8,
    (-0.45882352941176474, 0.11843137254901959, 0.9994117647058824),
  ),
  'pentaflake': (
    0.8,
    (-0.5647058823529412, -0.1011764705882353, 1.3205882352941178),
  ),
  'sierpinski_tetrahedron': (
    0.8,
    (-0.7745098039215687, -0.19058823529411764, 1.1476470588235295),
  ),
};

void main() {
  test('registry modules preserve their pre-refactor catalog identity', () {
    final l10n = AppLocalizationsEn();
    final dump = ModuleRegistry()
        .modules
        .where((module) => !_addedAfterCapture.contains(module.id))
        .map((module) {
      final defaultPreset = _presetIdentity(module.defaultPreset);
      const previousOpeningPalettes = {
        'mandelbrot': 1,
        'julia': 0,
        'burning_ship': 1,
        'f0166_chebyshev_julia': 0,
        'burning_ship_power6_julia': 0,
      };
      final previous = previousOpeningPalettes[module.id];
      if (previous != null) {
        // Only the opening palette changes, not the captured identity.
        final params = defaultPreset['params'] as Map<String, Object>;
        final scheme = const {
              'burning_ship_power6_julia': 52,
              'f0166_chebyshev_julia': 1,
            }[module.id] ??
            19;
        expect(params['colorScheme'], scheme);
        final palette =
            module.parameters.singleWhere((p) => p.id == 'colorScheme');
        expect(palette.defaultValue, module.id == 'julia' ? 0 : scheme);
        defaultPreset['params'] = {...params, 'colorScheme': previous};
      } else if (module.id == 'barnsley_fern') {
        // #232 supersedes only these three fields. Check their new values,
        // then restore the captured values for the historical hash comparison.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (0.016, 0.465, 0.91),
            reason: 'Barnsley Fern default framing');
        view
          ..['panX'] = 0.0
          ..['panY'] = 0.2
          ..['zoom'] = 0.7241176470588235;
      } else if (module.id == 'deltoid') {
        // Only the default camera changed. Compare Classic as captured.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (-0.2, 0.0, 0.3),
            reason: 'Deltoid default framing');
        view
          ..['panX'] = -0.3568627450980393
          ..['panY'] = 0.061960784313725495
          ..['zoom'] = 1.4052941176470588;
      } else if (module.id == 'mandelbox') {
        // #346 changes only the default camera. Retain the historical hash.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['zoom'], view['rotX'], view['rotY']), (0.162, 0.35, 0.0),
            reason: 'Mandelbox default framing');
        view
          ..['zoom'] = 0.55
          ..['rotX'] = 0.3
          ..['rotY'] = -0.4;
      } else if (module.id == 'mandelbulb') {
        // #417 supersedes only the default zoom, not the captured identity.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect(view['zoom'], 1.72, reason: 'Mandelbulb default framing');
        view['zoom'] = 1.15;
      } else if (module.id == 'tangent') {
        // #1074 widened only the opening view. Relief already supplied 150
        // iterations, and Classic retains the captured unit zoom.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect(view['zoom'], 0.25, reason: 'Tangent default framing');
        view['zoom'] = 1.0;
      } else if (module.id == 'sculpture_branching_tree') {
        // #1049 changed only the opening preset. Classic retains the capture.
        final classic = module.builtInPresets.first;
        final params = defaultPreset['params'] as Map<String, Object>;
        expect(
          (params['power'], params['iterations'], params['steps']),
          (28.0, 9, 96),
          reason: 'Branching Tree default parameters',
        );
        for (final key in const ['power', 'iterations', 'steps']) {
          params[key] = classic.params[key]!;
        }
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect(
          (view['panY'], view['zoom'], view['rotX'], view['rotY']),
          (0.12, 0.96, -0.38, -0.36),
          reason: 'Branching Tree default framing',
        );
        view
          ..['panY'] = classic.view.pan.y
          ..['zoom'] = classic.view.zoom
          ..['rotX'] = classic.view.rotation.x
          ..['rotY'] = classic.view.rotation.y;
      } else if (module.id == 'sierpinski_triangle') {
        // #337 changes only the default view, not Classic or catalog identity.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((
          view['panX'],
          view['panY'],
          view['zoom']
        ), (
          0.0,
          0.7216878364870323,
          0.9
        ), reason: 'Sierpinski Triangle default framing');
        view
          ..['panX'] = -0.7941176470588236
          ..['panY'] = 0.08078431372549018
          ..['zoom'] = 0.7947058823529412;
      }
      final builtIns = module.builtInPresets.map(_presetIdentity).toList();
      if (module.id == 'f0166_chebyshev_julia') {
        // #839 retains the previous preset ID and values as Classic.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect(view['zoom'], 0.22);
        view['zoom'] = 1.25;
        expect(builtIns.single['name'], 'Classic');
        builtIns.single['name'] = 'Default';
      }
      final hasClassicMap = const {
        'chen', 'dadras', 'f0053_chen_attractor', 'f0061_dadras_attractor',
        'bouali', 'f0077_bouali_attractor',
      }.contains(module.id);
      if (hasClassicMap) {
        // #840 and #886 keep the original cameras under their existing preset IDs.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect(view['zoom'], 1.0);
        expect(view.remove('trajectory'), isNotNull);
        final classic = builtIns.single['view'] as Map;
        view['zoom'] = classic['zoom'];
        if (module.id == 'bouali') {
          view['panX'] = classic['panX'];
          view['panY'] = classic['panY'];
        }
        expect(builtIns.single['name'], 'Classic');
        if (module.id.startsWith('f00')) builtIns.single['name'] = 'Default';
      }
      // #1145 appends trace length to the captured trajectory modules.
      final parameters = [...module.parameters];
      if (hasClassicMap ||
          const {'thomas_attractor', 'four_wing', 'lorenz_2d'}.contains(module.id)) {
        final trace = parameters.removeLast();
        expect(
          (trace.id, trace.label(l10n), trace.type.name, trace.min, trace.max,
              trace.step, trace.defaultValue),
          ('traceBands', 'Trace length', 'integer', 8, 64, 1, 64),
          reason: module.id,
        );
        expect(trace.options, isEmpty);
        for (final preset in [defaultPreset, builtIns.single]) {
          expect((preset['params'] as Map).remove('traceBands'), 64,
              reason: preset['id'] as String);
        }
      }
      // #779, #815 and #1058 pin the new views in focused tests.
      // Reconstruct only the three changed fields from the retained Classic,
      // which is itself checked by the historical hash below.
      if (const {
        'burning_ship_power6_julia',
        'tricorn_power8_julia',
        'magnet2_julia',
        'f0513_sec_z_c',
        'celtic_power5_julia',
        'transcendental_sin',
        'astroid',
      }.contains(module.id)) {
        final classic = module.builtInPresets.first.view;
        final view = defaultPreset['view'] as Map<String, Object?>;
        view
          ..['panX'] = classic.pan.x
          ..['panY'] = classic.pan.y
          ..['zoom'] = classic.zoom;
      }
      final ifsView = _ifsFraming[module.id];
      if (ifsView != null) {
        // #777 and #778 centre these views. Classic keeps the captured
        // view, so only these three fields leave the captured identity.
        final (zoom, captured) = ifsView;
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (0.0, 0.0, zoom),
            reason: '${module.id} default framing');
        view
          ..['panX'] = captured.$1
          ..['panY'] = captured.$2
          ..['zoom'] = captured.$3;
      }
      // #770 appends two controls; retain the captured three and their order.
      final lyapunov = module.id == 'lyapunov';
      if (lyapunov) {
        final sequence = module.parameters[3], rate = module.parameters[4];
        expect(module.parameters, hasLength(5));
        expect((sequence.id, sequence.label(l10n), sequence.type.name,
            sequence.min, sequence.max, sequence.step, sequence.defaultValue),
            ('sequence', 'Rate sequence', 'enumeration', 0, 4, 1, 0));
        expect(sequence.options.map((o) => o.value), [0, 1, 2, 3, 4]);
        expect(sequence.options.map((o) => o.label(l10n)),
            ['AB', 'AAB', 'ABB', 'ABC', 'ABAC']);
        expect((rate.id, rate.label(l10n), rate.type.name,
            rate.min, rate.max, rate.step, rate.defaultValue),
            ('rateC', 'Rate C', 'float', 0, 4, .01, 3.5));
        expect(rate.options, isEmpty);
      }
      // #765 appends a sparse option without renumbering the captured five.
      final flame = module.id == 'fractal_flame';
      if (flame) {
        final variation = module.parameters.singleWhere((p) => p.id == 'variation');
        expect(variation.max, 41);
        expect(variation.options.map((o) => o.value), [0, 1, 2, 3, 4, 41]);
        expect(variation.options.last.label(l10n), 'Lazy Susan');
      }
      // #762 retires only the lattice shader and bounds the row control.
      final lattice = module.id == 'coupled_logistic_map_lattice';
      if (lattice) {
        expect(module.shaderAsset, isEmpty);
        expect(module.hidesEffectControls, isTrue);
        final rows = module.parameters.singleWhere((p) => p.id == 'iterations');
        expect((rows.min, rows.max, rows.defaultValue), (1, 160, 160));
      }
      if (module.id == 'fibonacci_word') {
        // #835 frames the whole curve. Classic keeps the captured view, so
        // only the pan and the zoom leave the captured identity.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (0.0, 0.0, 0.8),
            reason: 'Fibonacci Word default framing');
        view
          ..['panX'] = 0.2
          ..['zoom'] = 0.4;
      }
      if (module.id == 'phoenix_julia') {
        // #808 frames both lobes. Classic keeps the captured unit view, so
        // only the pan and the zoom leave the captured identity.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (0.08, 0.0, 0.29),
            reason: 'Phoenix Julia default framing');
        view
          ..['panX'] = 0.0
          ..['zoom'] = 1.0;
      }
      if (module.id == 'sierpinski_pentagon') {
        // #836 centres the default view. Classic keeps the captured view, so
        // only these three fields leave the captured identity.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (0.0, 0.0, 0.8),
            reason: 'Sierpinski Pentagon default framing');
        view
          ..['panX'] = -0.6058823529411765
          ..['panY'] = 0.14352941176470588
          ..['zoom'] = 0.7594117647058823;
      }
      if (module.id == 'tent_map') {
        // #837 frames the orbit diagram above the toolbar. Classic keeps the
        // captured view, so only these two fields leave the captured identity.
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (1.0, 0.56, 0.75),
            reason: 'Tent Map default framing');
        view
          ..['panY'] = 0.5
          ..['zoom'] = 0.8158823529411765;
      }
      if (module.id == 'f0500_exp_z_c') {
        // #1050 frames the set; the generated Classic preset follows the
        // default view, so only pan x and zoom leave the captured identity.
        for (final view in [
          defaultPreset['view'] as Map,
          builtIns.single['view'] as Map,
        ]) {
          expect((view['panX'], view['panY'], view['zoom']), (-0.4, 0.0, 0.5),
              reason: 'exp(z²)+c default framing');
          view
            ..['panX'] = 0.0
            ..['zoom'] = 1.2147058823529413;
        }
      }
      if (module.id == 'f0518_cos_z_1_c') {
        // #1055 widens the opening around the shifted set. Classic keeps the
        // captured view, so only pan x and zoom leave the captured identity.
        final classic = builtIns.single['view'] as Map;
        final view = defaultPreset['view'] as Map<String, Object?>;
        expect((view['panX'], view['panY'], view['zoom']), (-1.0, 0.0, 0.2),
            reason: 'cos(z)+1+c default framing');
        expect((classic['panX'], classic['panY'], classic['zoom']),
            (-0.4, 0.0, 0.3), reason: 'cos(z)+1+c Classic framing');
        view
          ..['panX'] = classic['panX']
          ..['zoom'] = classic['zoom'];
      }
      if (module.id == 'f0534_weierstrass_elliptic') {
        // #1052 frames the elliptic orbit. The generated Classic preset
        // follows the default view, so the pan and the zoom leave the
        // captured identity in both presets. The iteration count does not:
        // 215 was the generated default before it became explicit.
        for (final preset in [defaultPreset, builtIns.single]) {
          final view = preset['view'] as Map;
          expect((view['panX'], view['panY'], view['zoom']), (-1.2, 0.0, 0.2),
              reason: 'Weierstrass Elliptic default framing');
          view
            ..['panX'] = -0.311764705882353
            ..['panY'] = 0.0039215686274509665
            ..['zoom'] = 1.0876470588235294;
        }
      }
      // #1121 inserts Full Set before Relief, so Default and Classic now
      // inherit its 150 iterations. Relief previously supplied 200.
      final simonbrot = module.id == 'simonbrot';
      if (simonbrot) {
        expect(builtIns.removeAt(1)['id'], 'simonbrot-overview');
        final iterations = module.parameters.singleWhere((p) => p.id == 'iterations');
        expect(iterations.defaultValue, 150.0);
        for (final preset in [defaultPreset, ...builtIns]) {
          final view = preset['view'] as Map;
          expect((view['panX'], view['panY'], view['zoom']), (-0.23, 0.17, 0.4));
          view
            ..['panX'] = 0.0
            ..['panY'] = 0.0
            ..['zoom'] = 1.0;
          if (preset['id'] != 'simonbrot-relief') {
            final params = preset['params'] as Map;
            expect(params['iterations'], 150.0);
            params['iterations'] = 200.0;
          }
        }
      }
      return jsonEncode({
        'id': module.id,
        'name': module.displayName(l10n),
        'shaderAsset': lattice
            ? 'shaders/cellular_and_stochastic/coupled_logistic_map_lattice_gpu.frag'
            : module.shaderAsset,
        'dimension': module.dimension.name,
        'parameters': [
          for (final parameter in parameters)
            if (!(module.id == 'quaternion_julia_3d' && parameter.id == 'sliceW') &&
                !(lyapunov && const {'sequence', 'rateC'}.contains(parameter.id)))
            {
              'id': parameter.id,
              'label': _capturedSpelling[parameter.label(l10n)] ??
                  parameter.label(l10n),
              'type': parameter.type.name,
              'min': lattice && parameter.id == 'iterations' ? 20.0 : parameter.min,
              'max': flame && parameter.id == 'variation' ? 4.0
                  : lattice && parameter.id == 'iterations' ? 500.0 : parameter.max,
              'step': parameter.step,
              'defaultValue':
                  previous != null && parameter.id == 'colorScheme'
                      ? previous
                      : simonbrot && parameter.id == 'iterations' ? 200.0
                      : lattice && parameter.id == 'iterations' ? 204.0 : parameter.defaultValue,
              'options': [
                for (final option in parameter.options)
                  if (!(flame && parameter.id == 'variation' && option.value == 41))
                    option.value,
              ],
            },
        ],
        'defaultPreset': defaultPreset,
        'builtInPresets': builtIns,
      });
    }).join('\n');

    // Captured from main at 305551067808d7229f62f62d50af25d9ccd44293.
    expect(
      sha256.convert(utf8.encode(dump)).toString(),
      '4ac53ff849db3bf01a4956fbb58533a0fdd59c2db3a160f22280802c8369339e',
    );
  });
}
