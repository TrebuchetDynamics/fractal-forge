import 'dart:math';

import 'package:flutter/foundation.dart' show mapEquals;

import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/controllers/params/fractal_param_value_normalizer.dart';

// With one live seed many elementary rules die out or fill the frame.
// Keep every rule available to the slider and saved presets.
const _patternRules = [
  18, 22, 30, 45, 54, 60, 86, 90, 102, 105, 110, 124, 126, 129, 135, 149,
  150, 182,
];

/// Generates one randomized value for a fractal parameter schema.
///
/// This pure helper keeps the controller's randomization data flow visible and
/// replayable in tests without depending on FractalController state. Returned
/// values are normalized through the same schema contract used for presets,
/// replayed state, and direct UI updates.
Object randomFractalParamValue(FractalParameter param, Random random) {
  final lower = param.randomMin ?? param.min;
  final upper = param.randomMax ?? param.max;
  final hasRandomRange = param.randomMin != null || param.randomMax != null;
  switch (param.type) {
    case FractalParamType.float:
      if (param.id == 'rule' && lower == 0 && upper == 255 && param.step == 1) {
        return _patternRules[random.nextInt(_patternRules.length)].toDouble();
      }
      // A random range replaces the near-default rule of a Julia seed.
      final raw = _isJuliaSeedParam(param.id) && !hasRandomRange
          ? _randomNearDefault(param, random, radius: 0.35)
          : lower + random.nextDouble() * (upper - lower);
      final snapped = roundFractalParamValueToStep(raw, param.step);
      // Random endpoints need not be multiples of the slider step.
      return normalizeFractalParamValue(
        param,
        hasRandomRange ? snapped.clamp(lower, upper) : snapped,
      );
    case FractalParamType.integer:
      final bounds = FractalNumericParamBounds(min: lower, max: upper);
      assert(
        bounds.containsInteger,
        'integer parameter bounds must include at least one integer value',
      );
      if (!bounds.containsInteger) {
        return normalizeFractalParamValue(param, param.defaultValue);
      }
      final min = bounds.min.ceil();
      final max = bounds.max.floor();
      return normalizeFractalParamValue(
        param,
        min + random.nextInt(max - min + 1),
      );
    case FractalParamType.enumeration:
      if (param.options.isNotEmpty) {
        final choice = param.options[random.nextInt(param.options.length)];
        return choice.value;
      }
      return param.defaultValue;
    case FractalParamType.decimalInteger:
    case FractalParamType.turnRule:
      return param.defaultValue;
    case FractalParamType.boolean:
      return random.nextBool();
  }
}

bool _isJuliaSeedParam(String id) => id == 'juliaCReal' || id == 'juliaCImag';

double _randomNearDefault(
  FractalParameter param,
  Random random, {
  required double radius,
}) {
  final defaultValue = param.defaultValue;
  final center = defaultValue is num
      ? defaultValue.toDouble()
      : (param.min + param.max) * 0.5;
  return (center + (random.nextDouble() * 2.0 - 1.0) * radius)
      .clamp(param.min, param.max)
      .toDouble();
}

/// Replayable decision for snapping a randomized float to slider precision.
///
/// Parameter schemas are hand-authored across a large catalog. A malformed
/// non-finite step or raw value must not crash randomization before the shared
/// schema normalizer gets a chance to clamp/fallback the value.
final class FractalParamStepSnapPlan {
  final double inputValue;
  final double step;
  final double value;
  final bool appliedStep;

  const FractalParamStepSnapPlan._({
    required this.inputValue,
    required this.step,
    required this.value,
    required this.appliedStep,
  });

  factory FractalParamStepSnapPlan.fromValue({
    required double value,
    required double step,
  }) {
    if (!value.isFinite || !step.isFinite || step <= 0.0) {
      return FractalParamStepSnapPlan._(
        inputValue: value,
        step: step,
        value: value,
        appliedStep: false,
      );
    }

    final snapped = (value / step).round() * step;
    if (!snapped.isFinite) {
      return FractalParamStepSnapPlan._(
        inputValue: value,
        step: step,
        value: value,
        appliedStep: false,
      );
    }

    return FractalParamStepSnapPlan._(
      inputValue: value,
      step: step,
      value: double.parse(snapped.toStringAsFixed(6)),
      appliedStep: true,
    );
  }
}

/// Snaps float randomization to slider step precision while avoiding typical
/// binary floating-point display noise.
double roundFractalParamValueToStep(double value, double step) {
  return FractalParamStepSnapPlan.fromValue(value: value, step: step).value;
}

// Fixed-camera catalog probes (#1146, evidence on #1143). Vary a single
// effective shape control, or detail for fixed formulas. The levels are
// separated on the rendered image, not just the slider: e.g. Aizawa caps
// at 48, and longer ant walks shrink to a dot. Never use these restrictions
// for presets, manual controls or the general sampler.
(String, List<num>)? _editLevels(String? moduleId) => switch (moduleId) {
  'f1078_tinkerbell_distorted' ||
  'f1080_tinkerbell_ring' => ('a', const [-2, 0, 1, 2]),
  'tinkerbell' => ('a', const [-2, 0.9, 1, 2]),
  'mittag_leffler' => ('alpha', const [0.1, 1.08, 1.5, 2.05]),
  'art_mondrian_subdivision' => ('artSeed', const [0, 25, 50, 74, 99]),
  'threeply' => ('b', const [-3, -1.5, -1, 3]),
  'alternated_iteration' => ('c2Imag', const [0, 0.6, 1, 2]),
  'ulam_warburton_toothpick' => ('cellScale', const [20, 55, 72, 160]),
  'curved_chaos_game_curvature' => ('chaosCurvature', const [-0.6, 0, 0.5, 1]),
  'curved_chaos_game_hyperbolic' => ('chaosVertices', const [5, 6, 7, 8]),
  'kleinian_schottky_necklace' => (
    'circleRadius',
    const [0.62, 0.69, 0.9, 1.1],
  ),
  'coupled_logistic_map_lattice' => ('coupling', const [0, 0.18, 0.5, 1]),
  'f1047_svensson_coral' => ('d', const [-6.96, -6.36, -5.760000000000001]),
  'flow_lenia' => ('dt', const [0.01, 0.51, 0.75, 1]),
  'f0194_sparse_dust_julia' => ('juliaCReal', const [0.25, 0.43, 0.6, 0.78]),
  'tricorn_power5_julia' => ('juliaRe', const [-1, 0, 1, 2]),
  'kicked_harper_map' => ('kickX', const [0, 1.15, 2, 4]),
  'rep_tile_explorer' => ('lineWeight', const [0.13, 0.165, 0.2]),
  'mix3_2_3_4' ||
  'mix3_2_4_6' ||
  'mix3_3_5_7' ||
  'mix3_frac' ||
  'mix_15_2' ||
  'mix_2_25' ||
  'mix_2_3' ||
  'mix_2_4' ||
  'mix_3_4' ||
  'mix_half_2_3' ||
  'mix_julia_2_3' ||
  'mix_julia_dendrite' => ('mixK', const [1.55, 2.25, 3]),
  'fractional_complex_cosine' => ('order', const [1, 1.7, 2.3, 3]),
  'mobius_transformation_julia' => ('paramS', const [0.5, 1, 1.25, 1.65]),
  'chebyshev_nodal_lantern' => ('power', const [2, 3, 3.4, 4]),
  'fibonacci_cone_bloom' => ('power', const [0.3, 0.4, 0.48]),
  'kifs_menger' => ('power', const [4.2, 5]),
  'kifs_sierpinski_tetra' => ('power', const [1.5, 2]),
  'mandelbar_power9' => ('power', const [1, 4.8, 8.5, 9]),
  'mandelbox_shape_inversion' => ('power', const [2, 2.5, 3, 3.5]),
  'mcmullen_map' => ('power', const [2, 3, 4, 8]),
  'sculpture_icosidodecahedral_kifs' => ('power', const [2.1, 2.5, 3, 3.5]),
  'sculpture_puzzle_ball' => ('power', const [0.15, 0.4, 0.5, 0.6]),
  'sculpture_ridged_mountains' => ('power', const [0.3, 0.5, 0.6, 0.7]),
  'ternary_cayley_lumen' => ('power', const [0.48, 0.58]),
  'tricorn_power5' => ('power', const [1, 5, 6.75, 12.5]),
  'tricorn_power8_julia' => ('power', const [3, 3.25, 3.5, 4]),
  'generalized_mcmullen' => ('powerM', const [1, 2, 3, 8]),
  'matrix_logistic_spectrum' => ('r', const [1, 2, 3.8, 4]),
  'schroeder' => ('relaxation', const [0.57, 1, 1.05, 1.53]),
  'schroeder_nova' => ('relaxation', const [0.55, 1, 1.05, 2]),
  'buddhabrot_full' => ('samples', const [18, 32]),
  'mandelbrot_percolation_carpet' => ('seed', const [0, 1, 2.5, 7.5]),
  'lyapunov' => ('sequence', const [0, 1, 3, 4]),
  'slice_multimin_0' ||
  'slice_multimin_30_60' ||
  'slice_multimin_45' ||
  'slice_multimin_90_45' ||
  'slice_multirot_cubic' ||
  'slice_multirot_planes' => ('sliceOffsetRe', const [-2, -1, 0, 1, 2]),
  'cantor_dust_3d' ||
  'jerusalem_cube_3d' ||
  'sierpinski_octahedron_3d' ||
  'vicsek_3d' => ('steps', const [20, 65, 110, 200]),
  'langton_ant' => ('steps', const [2750, 5500, 8250, 11000]),
  'astroid' => ('bailout', const [2, 3.5, 4, 5]),
  'bicomplex' => ('bailout', const [2, 4.5, 7, 12]),
  'blaschke' ||
  'exponential' ||
  'f0104_inverse_multibrot_d_4' ||
  'lambda_w' ||
  'undefined' => ('bailout', const [2, 8]),
  'bullet_shot' ||
  'burning_ship_power6_julia' ||
  'f0492_hyperbolic_cosine_mandelbrot' ||
  'singularity' ||
  'sinh_mandelbrot' ||
  'tangent' => ('bailout', const [2, 4]),
  'chebyshev' => ('bailout', const [2, 5, 6, 8]),
  'collatz' ||
  'contused_fields' ||
  'dirichlet_eta' ||
  'exp_additive_mandelbrot' ||
  'f0491_hyperbolic_sine_mandelbrot' ||
  'mandelbrot_tia' ||
  'nova_degree4_julia' ||
  'nova_degree5' ||
  'talis' => ('bailout', const [2, 4, 8]),
  'cyclosorus_fern' => ('bailout', const [4, 5, 6]),
  'exponential_julia' || 'fatou_exp' => ('bailout', const [2, 14, 26, 50]),
  'f0047_lorenz_system' || 'f0054_l_system' => ('bailout', const [4, 5, 6, 8]),
  'f0205_lozi_map' => ('bailout', const [2, 3.5, 8]),
  'f0514_cot_z_c' ||
  'hermite' ||
  'magnet1' ||
  'nova_degree4' ||
  'nova_degree5_julia' => ('bailout', const [2, 3.5, 5, 8]),
  'nova_cubic' || 'nova_cubic_julia' => ('bailout', const [3.5, 5, 8]),
  'nova_julia' => ('bailout', const [3.5, 5, 6.5, 8]),
  'sin_z2' => ('bailout', const [2, 6.5, 20]),
  'aizawa' ||
  'f0056_aizawa_attractor' => ('iterations', const [20, 27, 34, 41, 48]),
  'anti_buddhabrot' ||
  'apollonian_gasket' ||
  'burning_ship_perp_julia' ||
  'cactus' ||
  'celtic2' ||
  'f0207_bogdanov_map' ||
  'f0208_clifford_attractor' ||
  'f0212_standard_map_chirikov' ||
  'f1143_anti_buddhabrot' ||
  'f1156_orbit_trap_cross' ||
  'ford_circles' ||
  'koch_snowflake' ||
  'laguerre_fractal' ||
  'lambda_julia' ||
  'manair_fire' ||
  'mandel_step_escape' ||
  'mandelbrot_et' ||
  'manowar' ||
  'menger_3d_slice' ||
  'multijulia12' ||
  'multijulia7' ||
  'orbit_trap_cross' ||
  'ostrowski_squared_16' ||
  'quaternion_julia_2d' ||
  'schroeder_z5' ||
  'schroeder_z6' ||
  'secant_mandelbrot' ||
  'sine_map_lyapunov' ||
  'sinh_cosh' ||
  'spider' ||
  'steffensen_z5' => ('iterations', const [20, 140]),
  'barnsley_j1' => ('iterations', const [20, 21]),
  'cantor_dust' => ('iterations', const [20, 39]),
  'chebyshev_fractal' ||
  'f0209_peter_de_jong_attractor' ||
  'f0210_svensson_attractor' ||
  'f0538_newton_sin' ||
  'farey_diagram' ||
  'jarratt' ||
  'magnet_newton' ||
  'mandelbrot_hardgrad' ||
  'muller' ||
  'newton_sin' ||
  'ostrowski' ||
  'spectre_monotile' ||
  'steffensen_order8' ||
  'super_halley' ||
  'weierstrass_roots' => ('iterations', const [20, 140, 500]),
  'dragon_curve' => ('iterations', const [20, 35, 50, 65]),
  'drill' || 'hat_monotile' => ('iterations', const [20, 260]),
  'f0597_sierpinski_carpet_3d_menger_cross' => (
    'iterations',
    const [5, 9, 13, 20],
  ),
  'f1014_wireworld' ||
  'f1020_brian_s_brain' ||
  'f1023_hodgepodge_machine_spiral' ||
  'f1024_forest_fire_ca' => ('iterations', const [20, 260, 500]),
  'feigenbaum' => ('iterations', const [20, 140, 260]),
  'fibonacci_word' => ('iterations', const [53, 153]),
  'greek_cross_fractal' || 'vicsek_fractal' => ('iterations', const [20, 59]),
  'halley_z4' || 'sierpinski_tetrahedron' => ('iterations', const [20, 80]),
  'herman_ring_julia' => ('iterations', const [20, 75, 185]),
  'hexaflake' || 'sierpinski_pentagon' => ('iterations', const [20, 51]),
  'hofstadter_butterfly' => ('iterations', const [20, 23, 26, 32]),
  'koch_anti_snowflake' ||
  'newton_z7' ||
  'newton_z8' ||
  'schroeder_z4' ||
  'steffensen' ||
  'steiner_chain' ||
  'wireworld' => ('iterations', const [20, 140, 260, 500]),
  'levy_c_curve' => ('iterations', const [64, 80, 96, 112, 128]),
  'mandelbrot_de' => ('iterations', const [20, 350]),
  'mandelbrot_simple' => ('iterations', const [20, 500]),
  'moore_curve' => ('iterations', const [20, 40, 60, 80, 100]),
  'pentaflake' => ('iterations', const [20, 43]),
  'pythagorean_tree' => ('iterations', const [60, 140, 182]),
  'sculpture_inverted_menger' ||
  'sculpture_mosely_heavier' ||
  'sculpture_mosely_snowflake' => ('iterations', const [4, 6]),
  'secant_cosecant' => ('iterations', const [20, 100, 140]),
  'sierpinski_arrowhead' => ('iterations', const [20, 30, 40, 50]),
  'sierpinski_triangle' => ('iterations', const [20, 39, 140]),
  'tangent_julia' => ('iterations', const [20, 140, 203]),
  _ => null,
};

/// Draws a new parameter map without changing [current]. [keep] selects the
/// settings that stay fixed. Only fixed-camera Edit supplies [editModuleId].
/// Returns null when nothing varies; the caller decides the fallback.
Map<String, Object>? randomFractalParams(
  List<FractalParameter> parameters,
  Map<String, Object> current,
  Random source, {
  String? editModuleId,
  double editZoom = 1,
  bool Function(FractalParameter) keep = preserveOnRandomize,
}) {
  if (_editLevels(editModuleId) case (final id, final levels)) {
    // The controller tries shape first and only then allows detail. Never
    // fall through to an unreviewed endpoint, even after an interruption.
    final param = parameters.where((p) => p.id == id).firstOrNull;
    if (param == null || keep(param)) return null;
    final lower = param.randomMin ?? param.min;
    final upper = param.randomMax ?? param.max;
    // A legal endpoint need not be a step multiple (e.g. Ternary's
    // 0.48 and 0.58). Snapping the lower endpoint to 0.5 loses the draw.
    num snapped(num value) {
      if (param.type != FractalParamType.float ||
          value == lower ||
          value == upper) {
        return value;
      }
      return roundFractalParamValueToStep(
        value.toDouble(),
        param.step,
      ).clamp(lower, upper);
    }

    final choices = {
      for (final level in levels)
        if (level >= lower && level <= upper)
          normalizeFractalParamValue(param, snapped(level)) as num,
    };
    if (choices.length < 2) return null;
    final value = (current[id] ?? param.defaultValue) as num;
    // During a glide the closest slider level need not be the one on
    // screen. Compare the shader's parity, degree, depth or loop cap first.
    // Match PrecisionLadderPolicy.scaledGpuIterations before quantizing:
    // even the Lévy C opening zoom scales 75 iterations to 80.
    final scale = editZoom > 1
        ? 1 + 0.35 * (log(editZoom) / ln10).clamp(0, 30)
        : 1;
    num effective(num value) {
      final n = id == 'iterations' ? min(2000, (value * scale).round()) : value;
      return switch (editModuleId) {
        'barnsley_j1' => n.toInt() % 2,
        'chebyshev' => n ~/ 2,
        'hermite' => (n * 0.45).floor(),
        'dragon_curve' => n ~/ 14,
        'cantor_dust' => n ~/ 15,
        'levy_c_curve' => min(9, n ~/ 16),
        'pentaflake' => n ~/ 16,
        'hexaflake' || 'sierpinski_pentagon' => n ~/ 18,
        'greek_cross_fractal' || 'vicsek_fractal' => n ~/ 20,
        'menger_3d_slice' => min(7, n ~/ 20),
        'sierpinski_tetrahedron' => min(3, n ~/ 24),
        'pythagorean_tree' => (n ~/ 30).clamp(2, 6),
        'moore_curve' => min(8, n * 2 ~/ 25),
        'sierpinski_arrowhead' => min(4, n * 2 ~/ 25),
        'farey_diagram' => min(18, max(24, n) * 2 ~/ 25),
        'f0209_peter_de_jong_attractor' => min(220, n),
        'aizawa' || 'f0056_aizawa_attractor' => min(48, n),
        'hofstadter_butterfly' => min(32, n),
        _ => n,
      };
    }

    final rounded = snapped(value);
    final excluded = {effective(value), effective(rounded)};
    final count = choices.length;
    choices.removeWhere((n) => excluded.contains(effective(n)));
    if (choices.isEmpty) return null;
    if (choices.length == count) {
      // Between levels or outside the reviewed range, avoid the nearest.
      choices.remove(
        choices.reduce(
          (a, b) => (a - rounded).abs() <= (b - rounded).abs() ? a : b,
        ),
      );
    }
    final choice = choices.elementAt(source.nextInt(choices.length));
    // At the DE opening, reducing iterations alone changes only 4.94%.
    // The shallow pass needs the wider escape radius (5.13%).
    if (editModuleId == 'mandelbrot_de') {
      final bailout = parameters.where((p) => p.id == 'bailout').firstOrNull;
      if (bailout == null || keep(bailout)) return null;
      return {
        ...current,
        id: choice,
        'bailout': normalizeFractalParamValue(bailout, choice == 20 ? 8 : 4),
      };
    }
    return {...current, id: choice};
  }
  (String, Object)? alternative;
  for (final param in parameters) {
    if (keep(param)) continue;
    final value = _alternateRandomValue(param, current[param.id]);
    if (value != null) {
      alternative = (param.id, value);
      break;
    }
  }
  if (alternative == null) return null;
  final target = {
    for (final param in parameters)
      param.id: keep(param)
          ? (current[param.id] ?? param.defaultValue)
          : randomFractalParamValue(param, source),
  };
// A draw can land back on the current state (for example, a rounded
// Julia seed). Use a known alternative rather than retry indefinitely.
  if (mapEquals(target, current)) {
    target[alternative.$1] = alternative.$2;
  }
  return target;
}

/// Whether Edit keeps this setting during draws, preset changes and animation.
bool preserveOnRandomize(FractalParameter param) =>
    param.preserveOnRandomize ||
    param.id == 'colorScheme' ||
    param.id == 'colorCycleSpeed' ||
    param.id == 'iterations' ||
    param.id == 'bailout' ||
    // Neither type has a random draw. Keep edits even on preset fallback.
    param.type == FractalParamType.decimalInteger ||
    param.type == FractalParamType.turnRule;

Object? _alternateRandomValue(FractalParameter param, Object? current) {
  if (param.type == FractalParamType.enumeration) {
    if (param.options.isEmpty) return null;
    final first = param.options.first.value;
    for (final option in param.options.skip(1)) {
      if (option.value != first) {
        return current == first ? option.value : first;
      }
    }
    return null;
  }
  // Numeric draws are monotone after rounding and normalization. Compare
  // the actual outputs: even a nonzero range can snap to one value.
  final low = randomFractalParamValue(param, _RandomEndpoint.low);
  final high = randomFractalParamValue(param, _RandomEndpoint.high);
  if (low == high) return null;
  return current == low ? high : low;
}

/// Exercises the edges of the existing draw and normalization rules without
/// consuming the caller's random stream.
enum _RandomEndpoint implements Random {
  low,
  high;

  @override
  bool nextBool() => this == high;

  @override
  double nextDouble() => this == low ? 0.0 : 0.9999999999999999;

  @override
  int nextInt(int max) => this == low ? 0 : max - 1;
}
