import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

/// Reviewed cosine formulas from shaders/shared/color.glsl.
enum ShaderPalette { palette, getPaletteColor }

/// Samples a shader palette in sRGB before any lighting or blending.
Color shaderPaletteColor(ShaderPalette formula, int scheme, double t) {
  const phases = [
    [0.0, 0.4, 0.7],
    [0.5, 0.3, 0.0],
    [0.0, 0.33, 0.67],
    [0.0, 0.0, 0.0],
  ];
  final iq = formula == ShaderPalette.getPaletteColor;
  if (iq) t -= t.floor();

  // The sine hash amplifies even a one-ulp input difference. Match the
  // shader's float constants, multiplication and product before fract().
  final scratch = Float32List(1);
  double f32(double value) {
    scratch[0] = value;
    return scratch[0];
  }

  int channel(int i) {
    var a = 0.5;
    var b = 0.5;
    var c = 1.0;
    double d;
    if (scheme < 4) {
      if (iq && scheme == 2) {
        c = const [1.0, 0.7, 0.4][i];
        d = const [0.0, 0.15, 0.20][i];
      } else {
        d = phases[iq && scheme == 0 ? 2 : scheme][i];
      }
    } else {
      a = 0.55 + 0.15 * math.sin((i + 1) * (0.37 * scheme + 0.1));
      b =
          0.45 +
          0.25 * math.cos(const [1.7, 2.3, 2.9][i] * (0.29 * scheme + 0.2));
      c =
          1.0 +
          0.80 * math.sin(const [0.8, 1.3, 1.7][i] * (0.11 * scheme + 0.3));
      final seed = f32(const [12.9898, 78.233, 37.719][i]);
      final hash = f32(math.sin(f32(seed * (scheme + 0.5))) * 43758.5453);
      d = hash - hash.floor();
    }
    final linear = (a + b * math.cos(6.28318 * (c * t + d))).clamp(0.0, 1.0);
    final srgb = linear < 0.0031308
        ? 12.92 * linear
        : 1.055 * math.pow(linear, 1 / 2.4) - 0.055;
    return (255 * srgb).round();
  }

  return Color.fromARGB(255, channel(0), channel(1), channel(2));
}

/// Shaders with a path that samples the app's palette texture.
const paletteSamplerAssets = {
  'shaders/legacy/escape_time/mandelbrot_tex.frag',
  'shaders/escape_time_family/core/escape_time_perturb_gpu.frag',
};

/// Derived from the reviewed body hashes in shader_palette_map_test.dart.
/// Missing assets have no verified procedural preview.
const shaderPaletteFormulas = <String, ShaderPalette>{
  'shaders/3d_and_hypercomplex/hypercomplex_escape_time/bicomplex_gpu.frag':
      ShaderPalette.palette,
  'shaders/3d_and_hypercomplex/hypercomplex_escape_time/dual_complex_gpu.frag':
      ShaderPalette.palette,
  'shaders/3d_and_hypercomplex/hypercomplex_escape_time/hypercomplex_newton_gpu.frag':
      ShaderPalette.palette,
  'shaders/3d_and_hypercomplex/hypercomplex_escape_time/quaternion_julia_2d_gpu.frag':
      ShaderPalette.palette,
  'shaders/3d_and_hypercomplex/hypercomplex_escape_time/split_complex_gpu.frag':
      ShaderPalette.palette,
  'shaders/3d_and_hypercomplex/hypercomplex_escape_time/tessarine_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/3d_and_hypercomplex/raymarched_volumes/3d_fractal_gpu.frag':
      ShaderPalette.palette,
  'shaders/cellular_and_stochastic/brian_brain_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/day_night_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/dielectric_breakdown_gpu.frag':
      ShaderPalette.palette,
  'shaders/cellular_and_stochastic/dla_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/eden_growth_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/flow_lenia_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/forest_fire_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/gerhardt_schuster_tyson_ca_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/gray_scott_rd_gpu.frag':
      ShaderPalette.palette,
  'shaders/cellular_and_stochastic/highlife_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/klausmeier_vegetation_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/lichtenberg_growth_gpu.frag':
      ShaderPalette.palette,
  'shaders/cellular_and_stochastic/mandelbrot_percolation_carpet_gpu.frag':
      ShaderPalette.palette,
  'shaders/cellular_and_stochastic/mimura_murray_predator_prey_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/percolation_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/sandpile_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/stable_square_turing_model_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/turmite_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/wireworld_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/cellular_and_stochastic/wolfram_rule30_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/core/escape_time_perturb_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/core/julia_gpu.frag': ShaderPalette.palette,
  'shaders/escape_time_family/core/mandel_julia_dual_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/core/phoenix_gpu.frag': ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/coupled_orbits/alternated_iteration_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/coupled_orbits/spider_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/coupled_orbits/spider_x_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/discrete_attractors/bedhead_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/experimental_named/discrete_attractors/ducky_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/discrete_attractors/fish_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/discrete_attractors/fractal_dream_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/experimental_named/discrete_attractors/jason_rampe_1_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/experimental_named/discrete_attractors/jason_rampe_2_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/experimental_named/discrete_attractors/king_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/physical_simulation/car_road_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/physical_simulation/magnetic_pendulum_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/physical_simulation/manair_fire_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/polynomial_variants/bullet_shot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/polynomial_variants/contused_fields_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/polynomial_variants/drill_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/polynomial_variants/polar_cowlick_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/polynomial_variants/washed_away_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/rational_singularities/eaten_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/rational_singularities/prison_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/rational_singularities/singularity_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/rational_singularities/space_fractal_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/experimental_named/rational_singularities/vase_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/buddhabrot/anti_buddhabrot_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/families/buddhabrot/buddhabrot_full_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/buddhabrot/buddhabrot_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/families/buddhabrot/nebulabrot_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/families/buffalo/buffalo2_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/buffalo/buffalo_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/buffalo/julia/buffalo_power_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/buffalo/perp_buffalo_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/buffalo/power_plane/buffalo_power_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/julia_sets/burning_ship_cubic_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/julia_sets/burning_ship_power4_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/julia_sets/burning_ship_power5_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/julia_sets/burning_ship_power6_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/julia_sets/burning_ship_power7_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_cubic_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_perp_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_power4_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_power5_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_power6_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_power7_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/celtic2_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/celtic_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/celtic_heart_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/celtic_mandelbar_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/julia/celtic_power_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/perp_celtic_cubic_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/perp_celtic_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/celtic/power_plane/celtic_power_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/iteration_schemes/fixed_point_iteration_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/mix/mandelbrot_mix_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia10_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia11_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia12_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia3_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia4_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia5_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia6_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia7_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia8_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/multijulia/multijulia9_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/julia_sets/nova_cubic_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/julia_sets/nova_degree4_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/julia_sets/nova_degree5_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/parameter_plane/nova_cubic_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/parameter_plane/nova_degree4_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/parameter_plane/nova_degree5_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/parameter_plane/nova_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/nova/parameter_plane/nova_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/perpendicular/perpendicular_bs_power_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/perpendicular/perpendicular_bs_power_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/perpendicular/perpendicular_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/slice/planar_slice_4d_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/tricorn/julia_sets/tricorn_power_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/families/tricorn/parameter_plane/tricorn_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/geometry_and_ifs/farey_diagram_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/geometry_and_ifs/fractal_flame_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/geometry_and_ifs/generalized_mcmullen_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/geometry_and_ifs/hofstadter_butterfly_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/geometry_and_ifs/mcmullen_map_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/geometry_and_ifs/quadratic_koch_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/geometry_and_ifs/symmetric_icon_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/julia_variants/biomorph_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/feather_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/feather_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/heart_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/lambda_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/magnet1_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/magnet2_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/mobius_transformation_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/parabolic_petal_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/julia_variants/shape_modulus_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_curvature_avg_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_de_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_orbit_trap_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_stripe_avg_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_tia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/angrybrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/crazybrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/damaged_doublebrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/exp_additive_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/inverse_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/lightningbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/simonbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/iterative_maps/undefined_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/mandelbrot_variants/singular_perturbations/mandelpinski_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/milnor_brieskorn_gpu.frag': ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/high_order_root_methods/chebyshev_fractal_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/high_order_root_methods/laguerre_fractal_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/magnet_maps/magnet1_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/magnet_maps/magnet2_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/magnet_maps/magnet3_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/orthogonal_polynomial_maps/chebyshev_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/orthogonal_polynomial_maps/hermite_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/orthogonal_polynomial_maps/laguerre_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/orthogonal_polynomial_maps/legendre_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/newton_and_orthogonal/series_maps/virial_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/orbit_and_domain/domain_coloring_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/orbit_and_domain/orbit_trap_cross_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/orbit_and_domain/orbit_trap_point_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/orbit_and_domain/orbit_trap_ring_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/orbit_and_domain/phase_portrait_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/astroid_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/benesi_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/polynomial_maps/cactus_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/deltoid_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/druid_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/eisenstein_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/glynn_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/inverse_quadratic_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/manowar_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/power_sum_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/shark_fin_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/talis_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/polynomial_maps/zircon_zity_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/baker_wandering_domain_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/blaschke_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/collatz_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/complex_henon_julia_slice_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/transcendental_maps/fatou_exp_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/fractional_complex_cosine_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/herman_ring_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/lambda_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/lambda_w_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/transcendental_maps/lattes_map_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/matrix_logistic_spectrum_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/escape_time_family/transcendental_maps/meromorphic_sine_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/popcorn2_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/popcorn_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/rational_map_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/sierpinski_curve_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/escape_time_family/transcendental_maps/sin_z2_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/ammann_beenker_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/apollonian_gasket_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/art_gallery/fractal_art_gallery_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/barnsley_fern_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/barnsley_j1_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/barnsley_j2_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/barnsley_j3_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/bedford_mcmullen_carpet_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/cantor_dust_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/cantor_set_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/cayley_graph_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/cesaro_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/chair_tiling_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/cyclosorus_fern_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/dragon_curve_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/dual_substitution_tiling_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/fibonacci_spiral_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/fibonacci_word_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/ford_circles_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/fractal_canopy_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/fractal_interpolation_relief_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/golden_dragon_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/gosper_curve_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/greek_cross_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/hat_monotile_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/hexaflake_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/hilbert_curve_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/jerusalem_cube_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/kleinian_limit_set_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/koch_anti_snowflake_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/koch_snowflake_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/levy_c_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/levy_tapestry_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/mcworter_pentigree_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/moore_curve_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/peano_curve_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/penrose_tiling_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/pentaflake_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/pinwheel_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/pola_sierpinski_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/pythagorean_tree_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/rauzy_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/rep_tile_explorer_gpu.frag': ShaderPalette.palette,
  'shaders/ifs_and_geometric/self_similar_sets/menger_3d_slice_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/self_similar_sets/menger_sponge_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/sierpinski_arrowhead_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/sierpinski_carpet_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/sierpinski_julia_rational_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/sierpinski_pentagon_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/sierpinski_tetrahedron_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/sierpinski_triangle_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/spectre_monotile_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/sphinx_tiling_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/steiner_chain_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/superfractal_morph_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/terdragon_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/truchet_fractal_mosaic_gpu.frag':
      ShaderPalette.palette,
  'shaders/ifs_and_geometric/twin_dragon_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/vicsek_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/ifs_and_geometric/z_order_curve_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/legacy/escape_time/mandel_step_escape.frag': ShaderPalette.palette,
  'shaders/legacy/escape_time/mandel_step_smooth.frag': ShaderPalette.palette,
  'shaders/legacy/escape_time/mandelbrot_et.frag': ShaderPalette.palette,
  'shaders/legacy/precision/mandelbrot_df2.frag': ShaderPalette.palette,
  'shaders/lyapunov_and_stability/circle_map_lyapunov_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/lyapunov_and_stability/feigenbaum_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/lyapunov_and_stability/gauss_map_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/lyapunov_and_stability/logistic_lyapunov_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/lyapunov_and_stability/sine_map_lyapunov_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/lyapunov_and_stability/tent_map_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/number_theory/bessel_zero_field_gpu.frag': ShaderPalette.palette,
  'shaders/number_theory/dedekind_eta_field_gpu.frag': ShaderPalette.palette,
  'shaders/number_theory/minkowski_question_mark_gpu.frag':
      ShaderPalette.palette,
  'shaders/number_theory/p_adic_mandelbrot_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/chebyshev_halley_param_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/damped_newton_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/durand_kerner_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/ehrlich_aberth_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/halley_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/higher_order_root_basin_family_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/root_finding/jarratt_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/muller_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/neta_order16_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_flow_streamlines_gpu.frag':
      ShaderPalette.palette,
  'shaders/root_finding/newton_general_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_sin_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_z3_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_z4_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_z5_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_z6_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_z7_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/newton_z8_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/noor_newton_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/ostrowski_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/picard_mann_newton_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/schroeder_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/schroeder_z3_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/schroeder_z4_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/steffensen_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/steffensen_order8_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/steffensen_z3_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/steffensen_z4_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/steffensen_z5_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/super_halley_gpu.frag': ShaderPalette.palette,
  'shaders/root_finding/traub_ostrowski_gpu.frag': ShaderPalette.palette,
  'shaders/strange_attractors/aizawa_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/arneodo_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/arnold_cat_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/bogdanov_map_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/bouali_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/burke_shaw_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/chen_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/chen_lee_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/chua_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/clifford_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/coullet_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/dadras_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/dequan_li_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/four_wing_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/genesio_tesi_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/globo_toroid_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/gumowski_mira_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/hadley_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/halvorsen_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/hidden_hyperchaotic_attractor_gpu.frag':
      ShaderPalette.palette,
  'shaders/strange_attractors/hopalong_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/kicked_rotator_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/liu_chen_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/lorenz_2d_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/lu_chen_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/moore_spiegel_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/newton_leipnik_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/nose_hoover_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/peter_de_jong_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/pickover_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/qi_chen_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/rabinovich_fabrikant_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/rayleigh_benard_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/rikitake_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/robinson_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/rossler_2d_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/rucklidge_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sakarya_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/scroll_waves_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/shimizu_morioka_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_a_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_b_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_c_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_d_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_e_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_f_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_g_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_h_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_i_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_k_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_l_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_m_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_n_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_o_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/sprott_s_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/standard_map_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/svensson_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/tamari_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/thomas_attractor_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/threeply_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/tsucs_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/wang_sun_cang_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/yu_wang_gpu.frag': ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/zaslavsky_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/strange_attractors/zhou_chen_gpu.frag':
      ShaderPalette.getPaletteColor,
  'shaders/trigonometric_and_transcendental/elementary_trig/cosecant_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/cosecant_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/cosine_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/cotangent_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/cotangent_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/secant_fractal_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/secant_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/secant_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/sine_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/sine_mandelbrot_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/tangent_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/tangent_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/elementary_trig/transcendental_sin_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/exponential_iteration/exponential_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/exponential_iteration/exponential_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/exponential_iteration/superexponential_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/exponential_iteration/tetration_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/hyperbolic/cosh_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/hyperbolic/sinh_cosh_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/hyperbolic/sinh_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/hyperbolic/tanh_julia_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/dirichlet_eta_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/jacobi_sn_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/weierstrass_elliptic_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/weierstrass_function_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/weierstrass_p_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/weierstrass_roots_gpu.frag':
      ShaderPalette.palette,
  'shaders/trigonometric_and_transcendental/special_functions/zeta_gpu.frag':
      ShaderPalette.getPaletteColor,
};
