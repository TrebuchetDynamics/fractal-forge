// Third-party: sierpinski-carpet, see THIRD_PARTY_NOTICES.md
// Third-party: sierpinski-pentagon, see THIRD_PARTY_NOTICES.md
// Third-party: barnsley-piecewise, see THIRD_PARTY_NOTICES.md
// Third-party: levy-tapestry, see THIRD_PARTY_NOTICES.md
// Third-party: fractal-canopy, see THIRD_PARTY_NOTICES.md
// Third-party: steiner-chain, see THIRD_PARTY_NOTICES.md
// Third-party: penrose-tiling, see THIRD_PARTY_NOTICES.md
// Third-party: ammann-beenker, see THIRD_PARTY_NOTICES.md
// Third-party: wolfram-rule-30, see THIRD_PARTY_NOTICES.md
// Third-party: wolfram-linear-rules, see THIRD_PARTY_NOTICES.md
// Third-party: abelian-sandpile, see THIRD_PARTY_NOTICES.md
// Third-party: wireworld, see THIRD_PARTY_NOTICES.md
// Third-party: cyclic-ca, see THIRD_PARTY_NOTICES.md
// Third-party: brians-brain, see THIRD_PARTY_NOTICES.md
// Third-party: newton-method, see THIRD_PARTY_NOTICES.md
// Third-party: steffensen-method, see THIRD_PARTY_NOTICES.md
// Third-party: dirichlet-eta-zeta, see THIRD_PARTY_NOTICES.md
// Third-party: quadratic-mandelbrot-julia, see THIRD_PARTY_NOTICES.md
// Third-party: clifford, see THIRD_PARTY_NOTICES.md
// Third-party: gumowski-mira, see THIRD_PARTY_NOTICES.md
// Third-party: hopalong, see THIRD_PARTY_NOTICES.md
// Third-party: aizawa, see THIRD_PARTY_NOTICES.md
// Third-party: white-nylander-polar-power, see THIRD_PARTY_NOTICES.md
// Third-party: mandelbox, see THIRD_PARTY_NOTICES.md
// Third-party: vicsek-three-dimensional, see THIRD_PARTY_NOTICES.md
// Third-party: jerusalem-cube-construction, see THIRD_PARTY_NOTICES.md
// Third-party: tsuiki-layered-ifs, see THIRD_PARTY_NOTICES.md
// Third-party: cantor-dust, see THIRD_PARTY_NOTICES.md
// Third-party: sierpinski-octahedron, see THIRD_PARTY_NOTICES.md
// Third-party: menger-cross, see THIRD_PARTY_NOTICES.md
// Third-party: bouali-p0, see THIRD_PARTY_NOTICES.md
// Third-party: lyapunov-slices, see THIRD_PARTY_NOTICES.md
// Third-party: dla-3d, see THIRD_PARTY_NOTICES.md
// Third-party: rotatable-attractors, see THIRD_PARTY_NOTICES.md
// Third-party: norton-quaternion-julia, see THIRD_PARTY_NOTICES.md
// Third-party: lazy-susan, see THIRD_PARTY_NOTICES.md
// Third-party: baker-map, see THIRD_PARTY_NOTICES.md
// Third-party: henon-recurrence, see THIRD_PARTY_NOTICES.md
// Third-party: par-threeply, see THIRD_PARTY_NOTICES.md
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_escape_power_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_julia_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_life_like_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_multibrot_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_orbit_trap_catalog.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_phoenix_catalog.dart';
import 'package:flutter_fractals/core/models/attractor_trajectory_settings.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/life_like_rule.dart';

/// Source-based browse facets, not certification of every named identity.
class FractalMathematics {
  final FractalModule _module;
  final String family;
  final String algebra;
  final String view;
  final String method;
  final String qualification;
  final String groupId;
  final String relationship;

  const FractalMathematics._(
    this._module, {
    required this.family,
    this.algebra = 'Unverified',
    required this.view,
    this.method = 'Unverified',
    this.qualification = 'Unverified identity',
    required this.groupId,
    this.relationship = 'No verified relationship',
  });

  static FractalMathematics forModule(FractalModule module,
      {String? category}) {
    final shader = module.shaderAsset;
    final file = _reviewedFile(shader);
    var family = _familyForSource(shader, category);
    var algebra = 'Unverified';
    var view =
        module.dimension == FractalDimension.threeD ? '3D view' : '2D view';
    var method = 'Unverified';
    var qualification = 'Unverified identity';
    var groupId = module.id;
    var relationship = 'No verified relationship';

    if (module.id == 'number_wall' &&
        shader == 'shaders/number_theory/number_wall_gpu.frag') {
      return FractalMathematics._(module,
          family: 'Number Walls',
          algebra: 'Finite field',
          view: 'Discrete field',
          method: 'Exact Toeplitz determinants',
          qualification: 'Self-similarity depends on sequence and modulus',
          groupId: 'number_wall',
          relationship: 'Sequence variants of one number wall');
    }
    final trajectory = OrbitTrajectorySettings.defaultsForOrNull(module.id);
    if (trajectory != null) {
      family = 'Maps, flows and attractors';
      algebra = 'Real';
      view = switch (trajectory.projection) {
        OrbitProjection.camera => _english.mathProjectionCamera,
        OrbitProjection.xy => _english.mathView2d,
        OrbitProjection.xz => 'Finite 3D orbit projected to x-z',
        OrbitProjection.thomasOblique =>
          'Finite 3D orbit projected to an orthonormal oblique plane',
      };
      method = 'Fixed-step RK4 trajectory';
      qualification =
          'Finite numerical approximation (seed, step size, burn-in and sample count are saved); legacy views retain the prior portrait';
    }

    // Only reviewed catalog membership establishes groups; shader reuse does not.
    if ((module.id == 'julia' ||
            sharedJuliaCatalogEntries.any((e) => e.id == module.id)) &&
        file == 'julia_gpu.frag') {
      groupId = 'quadratic-julia';
      relationship = 'Parameter configuration of quadratic Julia';
    } else if ((module.id == 'multibrot3' ||
            sharedMultibrotCatalogEntries.any((e) => e.id == module.id)) &&
        file == 'multibrot3_gpu.frag') {
      groupId = 'multibrot-power';
      relationship = 'Exponent-family member; not necessarily polynomial';
    } else if ((module.id == 'phoenix' ||
            sharedPhoenixCatalogEntries.any((e) => e.id == module.id)) &&
        file == 'phoenix_gpu.frag') {
      groupId = 'phoenix-memory';
      relationship = 'Different recurrence: memory term, not Julia coloring';
    } else if ((const {'mandelbrot', 'mandelbrot_orbit_trap'}
                .contains(module.id) ||
            sharedOrbitTrapCatalogEntries.any((e) => e.id == module.id)) &&
        const {'mandel_step_smooth.frag', 'mandelbrot_orbit_trap_gpu.frag'}
            .contains(file)) {
      groupId = 'quadratic-mandelbrot';
      relationship = 'Coloring/measurement variant of quadratic Mandelbrot';
    } else if ((const {'tricorn', 'burning_ship'}.contains(module.id) ||
            sharedEscapePowerCatalogEntries.any((e) => e.id == module.id)) &&
        const {'tricorn_gpu.frag', 'burning_ship_gpu.frag'}.contains(file)) {
      groupId =
          file == 'tricorn_gpu.frag' ? 'multicorn-power' : 'burning-ship-power';
      relationship =
          'Different recurrence: ${file == 'tricorn_gpu.frag' ? 'conjugate' : 'componentwise absolute value'} before powering';
    } else if (sharedLifeLikeCatalogEntries.any((e) => e.id == module.id) &&
        file == 'maze_ca_gpu.frag') {
      groupId = 'life-like-rules';
      relationship =
          'Rule configuration; procedural visualization, not verified CA evolution';
    }

    if (shader.startsWith('shaders/escape_time_family/') ||
        shader.startsWith('shaders/trigonometric_and_transcendental/')) {
      algebra = 'Complex';
    }
    if (const {'julia_gpu.frag', 'phoenix_gpu.frag'}.contains(file)) {
      family = 'Complex dynamics';
      algebra = 'Complex';
      view = 'Dynamical plane';
      method = 'Escape-time';
      qualification =
          'Source-reviewed recurrence; named starting configuration';
    } else if (const {
      'mandel_step_smooth.frag',
      'multibrot3_gpu.frag',
      'tricorn_gpu.frag',
      'burning_ship_gpu.frag',
      'mandelbrot_orbit_trap_gpu.frag',
      'sine_mandelbrot_gpu.frag',
      'cosine_mandelbrot_gpu.frag'
    }.contains(file)) {
      family = 'Complex dynamics';
      algebra = 'Complex';
      view = 'Parameter plane';
      method = file == 'mandelbrot_orbit_trap_gpu.frag'
          ? 'Orbit-trap coloring'
          : 'Escape-time';
      qualification =
          'Source-reviewed recurrence; numerical regularization may apply';
    } else if (file == 'mandel_julia_dual_gpu.frag') {
      view = 'Escape/boundedness view';
      method = 'Escape-time';
      qualification =
          'Source-reviewed recurrence; named starting configuration';
    } else if (file == 'zeta_newton_gpu.frag') {
      algebra = 'Complex';
      view = 'Root basins';
      method = 'Newton';
      qualification = _english.mathZetaNewtonLimits;
    } else if (const {
      'newton_z4_gpu.frag',
      'newton_z5_gpu.frag',
      'steffensen_z3_gpu.frag',
    }.contains(file)) {
      algebra = 'Complex';
      view = 'Nearest-root basin coloring';
      method = file == 'steffensen_z3_gpu.frag'
          ? _english.mathSteffensen
          : 'Newton';
      qualification =
          'Source-reviewed update; color does not prove convergence';
    } else if (const {
      'newton_z3_gpu.frag',
      'halley_gpu.frag',
      'householder_gpu.frag'
    }.contains(file)) {
      family = 'Root finding';
      algebra = 'Complex';
      view = 'Nearest-root basin coloring';
      method = switch (file) {
        'newton_z3_gpu.frag' => 'Newton',
        'halley_gpu.frag' => 'Halley',
        _ => 'Householder correction',
      };
      qualification =
          'Source-reviewed update; color does not prove convergence';
      if (file == 'halley_gpu.frag' &&
          !module.defaultPreset.params.containsKey('relaxation')) {
        qualification =
            'Unverified effective update: relaxation uniform is not bound';
      }
      relationship = 'Related root-finding methods; not aliases';
    } else if (file == 'clifford_gpu.frag' ||
        file == 'gumowski_mira_gpu.frag' ||
        file == 'hopalong_gpu.frag') {
      algebra = 'Real';
      view = 'Dynamical plane';
      method = file == 'hopalong_gpu.frag' ? 'Orbit-trap coloring' : 'Escape-time';
      qualification = _english.mathPixelOrbitLimits;
    } else if (file == 'aizawa_gpu.frag') {
      algebra = 'Real';
      view = '2D view';
      method = 'Fixed-step RK4 trajectory';
      qualification = _english.mathAizawaLimits;
    } else if (file == 'threeply_gpu.frag') {
      algebra = 'Real';
      view = '2D view';
      method = 'Orbit-trap coloring';
      qualification = 'Source-reviewed recurrence';
    } else if (file == 'henon_gpu.frag') {
      family = 'Maps, flows and attractors';
      algebra = 'Real';
      view = 'Escape/boundedness of initial conditions, not orbit density';
      method = 'Escape-time';
      qualification = 'Source-reviewed recurrence';
    } else if (reviewedRayMarchedShaders.contains(shader)) {
      algebra = file == 'quaternion_julia_3d_gpu.frag' ? 'Quaternion' : 'Real';
      view = '3D implicit surface';
      method = _english.mathRayMarching;
      qualification = _english.mathRayMarchingLimits;
    } else if (file == 'quaternion_julia_2d_gpu.frag') {
      family = 'Complex dynamics';
      algebra = 'Quaternion';
      view = '2D time-varying slice of 4D state';
      method = 'Escape-time';
      qualification = 'Source-reviewed recurrence';
      relationship = 'Underlying algebra differs from rendered dimension';
    } else if (file == 'hypercomplex_newton_gpu.frag') {
      family = 'Root finding';
      algebra = 'Quaternion';
      view = '2D slice';
      relationship =
          'Related method in a different algebra; not a complex alias';
    } else if (const {'ammann_beenker_gpu.frag', 'penrose_tiling_gpu.frag'}
        .contains(file)) {
      family = 'Tilings, substitutions and L-systems';
      algebra = 'Real';
      view = '2D view';
      method = 'Tiling-inspired visualization';
      qualification = 'Tiling-inspired; exact substitution tiling unverified';
      relationship = 'Related aperiodic tilings; not aliases';
    } else if (reviewedGeometryShaders.contains(shader)) {
      algebra = 'Real';
      view = '2D view';
      method = switch (file) {
        'barnsley_fern_gpu.frag' || 'levy_tapestry_gpu.frag' => 'Orbit-trap coloring',
        'steiner_chain_gpu.frag' => 'Packing-inspired construction',
        _ => 'Procedural rule visualization',
      };
      qualification = switch (file) {
        'barnsley_fern_gpu.frag' => _english.mathOrbitSample,
        'steiner_chain_gpu.frag' => _english.mathSeparatedCircles,
        _ => _english.mathFiniteConstruction,
      };
    } else if (const {
      'apollonian_gasket_gpu.frag',
      'apollonian_sphere_packing_gpu.frag'
    }.contains(file)) {
      family = 'IFS and geometric constructions';
      qualification = 'Packing-inspired; canonical tangency unverified';
      relationship =
          'Related inversive constructions, different dimension; slice/projection unverified';
    } else if (reviewedCellularShaders.contains(shader)) {
      algebra = 'Discrete';
      view = 'Discrete field';
      method = file == 'wolfram_rule30_gpu.frag'
          ? 'Source-reviewed recurrence'
          : 'Procedural rule visualization';
      qualification = file == 'wolfram_rule30_gpu.frag'
          ? _english.mathElementaryLimits
          : 'Rule configuration; procedural visualization, not verified CA evolution';
    } else if (file == 'maze_ca_gpu.frag') {
      family = 'Cellular automata and growth';
      algebra = 'Discrete';
      view = 'Procedural rule view';
      method = 'Procedural rule visualization';
      qualification = 'Rule-inspired procedural visualization';
    }
    if (file == 'recursive_sine_sphere_gpu.frag') {
      family = 'IFS and geometric constructions';
      algebra = 'Real';
      view = '3D implicit surface';
      method = 'Conservative level-set intersection';
      qualification =
          'Finite sine-warped sphere; not an SDF or an infinite fractal';
      relationship = "Inspired by Íñigo Quílez's domain warping";
    }
    if (module.id == 'milnor_brieskorn') {
      family = 'Complex dynamics';
      algebra = 'Complex';
      view = 'Parameter plane';
      method = 'Escape-time';
      qualification =
          'Inspired; not an exotic sphere. Not escaped within N is not proven boundedness; orbit of 0 only, not complete connectedness locus';
    }
    if (module.id == 'zeta_critical_strip') {
      family = 'Number Theory';
      algebra = 'Complex';
      view = 'Domain colouring';
      method = 'Borwein accelerated eta series with functional equation';
      qualification =
          'Numerical ζ for −10 ≤ Re(s) ≤ 10 and |Im(s)| ≤ 50. Colours meet at zeros: the trivial zeros lie at negative even integers on the real axis. The non-trivial zeros shown on Re(s) = ½ illustrate the Riemann hypothesis; this is not a proof.';
    }
    if (module.id == 'henon_recurrence') {
      family = 'Maps, flows and attractors';
      algebra = 'Real';
      view = 'Discrete field';
      method = 'Source-reviewed recurrence';
      qualification = _english.mathHenonRecurrence;
    }
    if (module.id == 'coupled_logistic_map_lattice') {
      family = 'Cellular automata and growth';
      algebra = 'Real';
      view = 'Discrete field';
      method = 'Source-reviewed recurrence';
      qualification = _english.mathLatticeLimits;
    }
    if (module.id == 'langton_ant') {
      family = 'Cellular automata and growth';
      algebra = 'Discrete';
      view = 'Square grid';
      method = 'Exact multicolour ant walk';
      qualification = 'Finite walk on a bounded grid';
      relationship = 'Turn-rule variants of one ant';
    }
    if (module.id == 'dla_3d') {
      family = 'Cellular automata and growth';
      algebra = 'Integers';
      method = 'Discrete';
      qualification = _english.mathDla3d;
    }
    if (module.id == 'quaternion_julia_cubic_3d') {
      algebra = 'Quaternion';
      method = 'Escape-time';
      view = '3D volume';
      qualification = _english.mathCubicQuaternionLimits;
    }
    // Third-party: menger-sponge, see THIRD_PARTY_NOTICES.md
    if (module.id == 'menger_4d_slice') {
      family = 'IFS and geometric constructions';
      algebra = 'Discrete';
      method = 'Discrete';
      qualification = _english.mathMengerSection;
    }
    if (module.id == 'baker_map') {
      algebra = 'Real';
      method = 'Discrete';
      qualification = 'Stretch and stack on the half-open unit square';
    }
    if (module.id == 'ulam_spiral') {
      family = 'Number Theory';
      algebra = 'Integers';
      view = 'Square spiral of integers';
      method = 'Ulam prime spiral';
      qualification =
          'Prime distribution on a finite square spiral, not a self-similar fractal';
    }
    if (module.id == 'sacks_spiral') {
      family = 'Number Theory';
      algebra = 'Integers';
      view = 'Archimedean spiral of integers';
      method = 'Sacks number spiral';
      qualification =
          'Prime distribution on a finite spiral, not a self-similar fractal';
    }
    if (module.id == 'recaman_arcs') {
      family = 'Number Theory';
      algebra = 'Integers';
      view = 'Semicircles on the number line';
      method = 'Arc diagram of OEIS A005132';
      qualification = 'Finite integer-sequence diagram, not a self-similar fractal';
    }
    if (module.id == 'perron_tree') {
      family = 'IFS and geometric constructions';
      algebra = 'Real';
      view = '2D view';
      method = 'Translated-triangle union';
      qualification =
          'Finite approximation; not a zero-area set or continuous needle motion';
    }
    return FractalMathematics._(module,
        family: family,
        algebra: algebra,
        view: view,
        method: method,
        qualification: qualification,
        groupId: groupId,
        relationship: relationship);
  }

  // Keep the existing locale-independent formula for source evidence.
  static final _english = AppLocalizationsEn();

  String formula(Map<String, dynamic> params) =>
      describeFormula(_english, params).text;

  /// Select prose alongside the inspected shader selector. Equations and
  /// numeric tokens pass through verbatim, without parsing rendered text.
  ({String text, bool warning}) describeFormula(
    AppLocalizations l10n,
    Map<String, dynamic> params,
  ) {
    ({String text, bool warning}) display(String text, {bool warning = false}) =>
        (text: text, warning: warning);

    if (_module.id == 'milnor_brieskorn') {
      return display(l10n.mathMilnorOrbit(
          'z(0) = 0; z(n+1) = z(n)^5 + z(n)^3 + 3*z(n)^2 + c'));
    }
    if (_module.id == 'zeta_critical_strip') {
      return display(l10n.mathZetaRule('ζ(s) = η(s)/(1 − 2^(1−s))'));
    }
    if (_module.id == 'henon_recurrence') {
      final epsilon = params['epsilon'] ?? .1;
      return display('x′ = 1 − 1.4x² + y; y′ = 0.3x; '
          '‖pᵢ − pⱼ‖₂ ≤ ε = $epsilon; i,j = 0…255');
    }
    if (_module.id == 'lyapunov') {
      final options = _module.parameters.singleWhere((p) => p.id == 'sequence').options;
      final selected = options.where((o) => o.value == params['sequence']).firstOrNull;
      final word = (selected ?? options.first).label(l10n);
      final rate = (params['rateC'] as num? ?? 3.5).toStringAsFixed(2);
      final slice = word.contains('C') ? ', C = $rate' : '';
      return display('$word$slice; x₀ = 0.5; x′ = r·x(1−x); λ = ⟨ln |r(1−2x′)|⟩');
    }
    if (_module.id == 'fractal_flame' && params['variation'] == 41) {
      return display('${l10n.catalogOptionLazySusan}: '
          'p′ = R(θ)p, θ = (π/2) max(1 − ‖p‖, 0)');
    }
    if (_module.id == 'coupled_logistic_map_lattice') {
      final r = params['r'] ?? 3.9;
      final c = params['coupling'] ?? 0.18;
      return display('f(x) = $r·x(1−x); c = $c; '
          'x′ᵢ = (1−c)f(xᵢ) + c/2·[f(xᵢ₋₁) + f(xᵢ₊₁)]');
    }
    if (_module.id == 'langton_ant') {
      final rule = params['rule'] ?? _module.defaultPreset.params['rule'];
      return display(l10n.mathAntRule('$rule[k]'));
    }
    if (_module.id == 'ulam_spiral') {
      final raw = params['startValue'];
      final start = raw is num && raw.isFinite ? raw.clamp(1, 100).round() : 1;
      return display(l10n.mathUlamRule('n = $start + k − 1'));
    }
    if (_module.id == 'sacks_spiral') {
      return display(l10n.mathSacksRule);
    }
    if (_module.id == 'recaman_arcs') {
      return display(l10n.mathRecamanRule);
    }
    if (_module.id == 'perron_tree') {
      final rawDepth = params['depth'];
      final rawAlpha = params['overlap'];
      final depth = rawDepth is num && rawDepth.isFinite
          ? rawDepth.round().clamp(0, 5)
          : 5;
      final alpha = rawAlpha is num && rawAlpha.isFinite
          ? rawAlpha.toDouble().clamp(.5, 1.0)
          : .8;
      if (depth == 0) return display('N=1, a=$alpha; t_0=0');
      return display('N=${1 << depth}, a=$alpha; t_j=-sum(bit_k(j) 2^k (2/sqrt(3)/N) [1+a^k(1-2a)]), k=0..${depth - 1}');
    }
    final values = {..._module.defaultPreset.params, ...params};
    double value(String key, [double fallback = 0]) {
      final raw = values[key];
      final defaultValue = _module.defaultPreset.params[key];
      return raw is num && raw.isFinite
          ? raw.toDouble()
          : defaultValue is num && defaultValue.isFinite
              ? defaultValue.toDouble()
              : fallback;
    }

    double bounded(String key, [double fallback = 0]) {
      final raw = value(key, fallback);
      for (final parameter in _module.parameters) {
        if (parameter.id == key)
          return raw.clamp(parameter.min, parameter.max).toDouble();
      }
      return raw;
    }

    if (_module.id == 'dla_3d') {
      return display('pₙ₊₁ = pₙ ± eᵢ, i ∈ {1,2,3}, p ∈ [−20,20]³, '
          'N ≤ ${bounded('sites').round()}, t ≤ ${bounded('budget').round()}');
    }
    if (_module.id == 'quaternion_julia_cubic_3d') {
      final c = [for (var i = 0; i < 4; i++) bounded('c$i')].join(', ');
      return display('q₀ = (x, y, z, ${bounded('sliceW')}), qₙ₊₁ = qₙ³ + c, '
          'c = ($c), |q| > 4, N = ${bounded('iterations').round()}');
    }
    if (_module.id == 'menger_4d_slice') {
      final k = bounded('sliceIndex').round();
      return display('(x,y,z,w) ∈ [0,1)⁴, w = ($k + ½)/81, '
          'N = ${bounded('depth').round()}');
    }
    if (_module.id == 'baker_map') {
      return display('[0,1)²; b = floor(2x); B(x,y) = (2x − b, (y + b)/2); '
          'N = ${bounded('steps').round()}');
    }
    final file = _reviewedFile(_module.shaderAsset);
    final trajectory = OrbitTrajectorySettings.defaultsForOrNull(_module.id);
    if (trajectory != null) {
      final equations = switch (trajectory.system) {
        AttractorSystem.bouali =>
          '${l10n.presetDefault} (P0): dx/dt = x(4-y)+0.3z, dy/dt = y(x²-1), dz/dt = -x(1.5-z)-0.05z',
        AttractorSystem.chen =>
          'dx/dt = 35(y-x), dy/dt = -7x-xz+28y, dz/dt = xy-3z',
        AttractorSystem.dadras =>
          'dx/dt = y-3x+2.7yz, dy/dt = 1.7y-xz+z, dz/dt = 2xy-9z',
        AttractorSystem.thomas =>
          'dx/dt = sin(y)-0.208186x; dy/dt = sin(z)-0.208186y; dz/dt = sin(x)-0.208186z',
        AttractorSystem.fourWing =>
          'dx/dt = 0.2x+yz; dy/dt = 0.01x-0.4y-xz; dz/dt = -z-xy+0.6',
        AttractorSystem.rossler3d =>
          'dx/dt = -y-z; dy/dt = x+0.2y; dz/dt = 0.2+z(x-5.7)',
        AttractorSystem.lorenz2d || AttractorSystem.lorenz3d =>
          'dx/dt = 10(y-x); dy/dt = x(28-z)-y; dz/dt = xy-(8/3)z',
      };
      final seed = trajectory.seed;
      return display(l10n.mathTrajectoryRule(
        equations,
        '(${seed.x}, ${seed.y}, ${seed.z})',
        trajectory.stepSize.toString(),
        trajectory.burnInSteps.toString(),
        trajectory.retainedSteps.toString(),
        trajectory.projection == OrbitProjection.camera
            ? l10n.mathProjectionCamera
            : trajectory.projection.name,
      ));
    }
    String budget([int minimum = 1]) =>
        '${l10n.paramIterations} N = ${value('iterations').toInt().clamp(minimum, 500)}';
    late final cellularSteps = value('iterations').clamp(1, 500).toInt();
    late final bailout = '${l10n.paramBailout} B = ${value('bailout')}';
    switch (file) {
      case 'sierpinski_carpet_gpu.frag':
        return display('${budget()}; q₀ = 1.5p; q′ = 3q; '
            'min(0 ≤ i < N) ‖fract(qᵢ + 0.5) − 0.5‖∞ < 1/6');
      case 'sierpinski_pentagon_gpu.frag':
        return display('${budget()}; v = (cos θ, sin θ), θ = π/2 + 2πk/5, k = 0…4; '
            'P = conv{v}; z ∈ P → z′ = 2.618034z − 1.618034v ∈ P; '
            '${l10n.catalogParamDepth} D = clamp(min(1 + floor(N/18), floor(log(1.9/(3px))/log(2.618034))),1,16); '
            'z₀…zₙ ∈ P, n ∈ {max(1,D−1), D}');
      case 'barnsley_fern_gpu.frag':
        return display('${budget()}; q₀ = (0,0); r = fract(43758.5453 sin(12.9898n)); '
            '(x,y) = qₙ₋₁; qₙ = '
            '(0, 0.16y) [r < 0.01], '
            '(0.85x + 0.04y, −0.04x + 0.85y + 1.6) [0.01 ≤ r < 0.86], '
            '(0.2x − 0.26y, 0.23x + 0.22y + 1.6) [0.86 ≤ r < 0.93], '
            '(−0.15x + 0.28y, 0.26x + 0.24y + 0.44) [r ≥ 0.93]; '
            'd = min(10 ≤ n ≤ N) ‖(1,0.65) ⊙ (qₙ − p)‖');
      case 'levy_tapestry_gpu.frag':
        return display('${budget()}; $bailout; ${l10n.catalogParamDepth} D = min(64, 2 + floor(N/8)); '
            'q = (x,y); q₀ ∈ {p, p+(0.45,−0.12), p+(−0.35,0.26), 0.93R(90°)p}; '
            's = 2[x+y > 0] − 1; q′ = √2 (R(−45°s)q − (0.8s,0)); '
            'dᵢ = |yᵢ|/(√2)^i, i = 1…D; '
            'ρ = min(1.2 max(2,B), mean(0.18 Σ exp(−55dᵢ) + exp(−38 min dᵢ)))');
      case 'fractal_canopy_gpu.frag':
        return display('${budget(8)}; $bailout; '
            '${l10n.catalogParamDepth} D = min(7, floor(4 + 0.06N)); p₀ = (0,−1); θ₀ = π/2; '
            'p′ = p + 0.75·0.73^d (cos θ, sin θ); '
            'θ′ = θ ± (0.32 + 0.46 clamp((B−2)/6,0,1)); '
            'w = 0.03·0.73^d, 0 ≤ d < D');
      case 'steiner_chain_gpu.frag':
        return display('${budget(12)}; $bailout; '
            'n = min(32, 4 + floor(0.08N)); r = 0.55 sin(π/n)/(1 + sin(π/n)); '
            'θ = 2πk/n, k = 0…n−1; c = (1−r)(cos θ, sin θ); '
            '‖p‖ = 1 ∨ ‖p−c‖ = r; '
            'q₀ = p; qᵢ = 1.015qᵢ₋₁ / (0.0001 < L < 1 ? L² : 1); L = ‖qᵢ₋₁‖; '
            'i = 1…min({N} ∪ {j ≥ 1 : ‖qⱼ‖ > 8 max(3,B)})');
      case 'penrose_tiling_gpu.frag':
        return display('${budget()}; ${l10n.catalogParamDepth} D = min(18, 2 + floor(N/24)); '
            'p = 5u; θ = 2πk/5, k = 0…4; φ ≈ 1.618034; '
            'g = minₖ |fract(φ p·(cos θ, sin θ)) − 0.5|; exp(−28gD/6) ≥ 0.08');
      case 'ammann_beenker_gpu.frag':
        return display('${l10n.paramIterations} N = ${value('iterations').toInt()}; K = clamp(floor(4 + 0.03N),4,16); '
            'p = 4u; θ = πk/8, 0 ≤ k < K; '
            'g = minₖ |fract((1+√2) p·(cos θ, sin θ) + 0.5 sin(k + 0.00003t)) − 0.5|; '
            'V = max(exp(−95g), 0.15 exp(−0.35‖p‖²))');
      case 'mandelbulb.frag':
      case 'mandelbox_3d_gpu.frag':
        final legacy = file == 'mandelbulb.frag';
        final iterations =
            bounded('iterations').toInt().clamp(1, legacy ? 50 : 20);
        final steps =
            bounded(legacy ? 'steps' : 'maxSteps').toInt().clamp(10, 150);
        final limits = 'N = $iterations; ${l10n.catalogParamRaySteps} ≤ $steps'
            '${legacy ? '; ${l10n.paramBailout} = ${bounded('bailout')}' : ''}';
        if (legacy && bounded('fractalType').toInt() == 0) {
          return display('${l10n.fractalTypeMandelbulb}: z₀ = p; k = ${bounded('power')}; '
              'z = (x,y,w); r = ‖z‖; θ = acos(clamp(w/max(r, 1e−10), −1, 1)); '
              'φ = atan2(y,x); '
              'z′ = r^k (sin(kθ) cos(kφ), sin(kθ) sin(kφ), cos(kθ)) + p; $limits');
        }
        // Both shaders fold each axis once and use the same squared radii.
        final limit = legacy ? 1.0 : bounded('foldLimit');
        final scale = legacy ? 2.0 : bounded('scale');
        return display('${l10n.fractalTypeMandelbox}: z₀ = p; L = $limit; s = $scale; '
            'b = 2 clamp(z, −L, L) − z; '
            'z′ = s b / clamp(‖b‖², 0.25, 1) + p; $limits');
      case 'quaternion_julia_3d_gpu.frag':
        final variant = bounded('variant').toInt();
        const presets = [
          '(-0.2, 0.6, 0.2, 0.2)',
          '(-0.4, 0.4, -0.3, 0.1)',
          '(0.3, -0.5, 0.1, -0.2)',
          '(-0.1, 0.3, -0.4, 0.4)',
        ];
        final c = variant < 0
            ? '(${[for (var i = 0; i < 4; i++) bounded('c$i')].join(', ')})'
            : '${bounded('power') / 2} × ${presets[variant]}';
        return display('q₀ = (x, y, z, ${bounded('sliceW')}); q′ = q² + c; c = $c; '
            'N = ${bounded('iterations').toInt()}; ${l10n.paramBailout} = ${bounded('bailout')}; '
            '${l10n.catalogParamRaySteps} ≤ ${bounded('steps').toInt().clamp(10, 150)}');
      case 'kifs_menger_gpu.frag':
        final cross = value('fractalType').toInt() == 1;
        final iterations =
            bounded('iterations').toInt().clamp(1, cross ? 20 : 8);
        final fold = 's = ${bounded('power')}; a = s sort↓(abs(p)) − (s−1); '
            'p′ = (a.x, a.y, a.z + 2[a.z < −1])';
        final distance = cross
            ? 'd₀ = max(abs(p₀)) − 1; u = abs(pₙ); '
                'dₙ = min(dₙ₋₁, max(max(u), 0.35 − median(u))/s^n)'
            : 'dₙ = boxSDF(pₙ)/s^n; n = min({i ≥ 1 : dᵢ > 0} ∪ {N})';
        return display('$fold; $distance; N = $iterations; '
            '${l10n.catalogParamRaySteps} ≤ ${bounded('steps').toInt().clamp(10, 150)}');
      case 'polyhedral_ifs_3d_gpu.frag':
        final type = value('fractalType').toInt();
        final (maps, children, ceiling) = switch (type) {
          1 => ('r = √2 − 1; (s,v) ∈ {(r, (±1,±1,±1)), (r², perm(0,±1,±1))}', 20, 9),
          2 => ('s = 1/2; v ∈ {±e₁, ±e₂, ±e₃}', 6, 12),
          3 => ('s = 1/3; v = (±1,±1,±1)', 8, 10),
          _ => ('s = 1/3; v ∈ {0, ±e₁, ±e₂, ±e₃}', 7, 12),
        };
        final distance = type == 2 ? '|‖q‖₁ − 1|/√3' : 'boxSDF(q)';
        final depth = bounded('iterations').toInt().clamp(1, ceiling);
        final steps = bounded('steps').toInt().clamp(20, 160);
        return display('$maps; q = (p − (1−s)v)/s; D(q) = $distance; '
            'p′ = q[argmin(s D(q))]; d = |D(p_N)| ∏sᵢ; N = $depth; '
            '${l10n.catalogParamRaySteps} ≤ ${steps.clamp(0, 13200 ~/ (depth * children))}; '
            '${l10n.paramBailout} = ${bounded('bailout').clamp(3.0, 8.0)}');
      case 'recursive_sine_sphere_gpu.frag':
        final phase = values['animate'] == true ? 'phi+0.0002*t' : 'phi';
        return display('C(x,y,z)=(y,z,x); q(0)=p; q(n+1)=q(n)+a*2^-n*sin(2^n*C(q(n))+phase(t)), 0<=n<N; |q(N)|-R=0; N=${bounded('depth').toInt()}, a=${bounded('strength')}, R=${bounded('radius')}, phi=${bounded('phase')}; phase(t)=$phase');
      case 'mandel_julia_dual_gpu.frag':
        return display('z(n+1) = z(n)^2 + c; '
            '${l10n.moduleMandelbrot}: z(0) = 0, c = pixel; '
            '${l10n.moduleJulia}: z(0) = pixel, '
            'c = (${value('juliaCReal')}, ${value('juliaCImag')})');
      case 'julia_gpu.frag':
        return display('z(n+1) = z(n)^2 + c; c = (${value('juliaCReal')}, ${value('juliaCImag')}); z(0) = pixel');
      case 'phoenix_gpu.frag':
        final power = _module.id == 'phoenix'
            ? 2
            : (value('phoenixPower', 2) + 0.5).floor().clamp(2, 8);
        return display('z(n+1) = z(n)^$power + c + p*z(n-1); c = (${value('phoenixCReal')}, ${value('phoenixCImag')}); p = ${value('phoenixP')}; z(-1) = 0; z(0) = pixel');
      case 'multibrot3_gpu.frag':
        var power = bounded('power', 3).clamp(-8.0, 24.0);
        if (power.abs() < 0.001) power = 3;
        final equation = 'z(n+1) = z(n)^$power + c';
        final initial = "z(0) = ${power < 0 ? 'c' : '0'}";
        if (power != power.truncateToDouble()) {
          return display(l10n.mathFractionalPower(equation, initial));
        }
        return display(power < 0
            ? l10n.mathNegativeDegree(equation, initial)
            : l10n.mathIntegerDegree(equation, initial));
      case 'tricorn_gpu.frag':
      case 'burning_ship_gpu.frag':
        final power = bounded('power', 2).abs().clamp(0.5, double.infinity);
        final base = file == 'tricorn_gpu.frag'
            ? 'conj(z(n))'
            : '(|Re(z(n))| + i*|Im(z(n))|)';
        final equation = 'z(n+1) = $base^$power + c; z(0) = 0';
        if (file == 'tricorn_gpu.frag' && power == 2) {
          return display(l10n.mathQuadraticTricorn(equation));
        }
        return display(power != power.truncateToDouble()
            ? l10n.mathPowerBranch(equation)
            : l10n.mathPowerMember(equation));
      case 'mandel_step_smooth.frag':
      case 'mandelbrot_orbit_trap_gpu.frag':
        const equation = 'z(n+1) = z(n)^2 + c; z(0) = 0';
        if (file == 'mandelbrot_orbit_trap_gpu.frag') {
          final mode = bounded('trapMode').toInt();
          return display(l10n.mathTrapMode(equation, mode.toString()));
        }
        return display(equation);
      case 'sine_mandelbrot_gpu.frag':
      case 'cosine_mandelbrot_gpu.frag':
        final variant = bounded('variant').toInt();
        final sine = file == 'sine_mandelbrot_gpu.frag';
        final expressions = sine ? _sineExpressions : _cosineExpressions;
        final expression = expressions[
            variant >= 0 && variant < expressions.length ? variant : 0];
        final initial = sine && const {9, 11, 12}.contains(variant) ? 'c' : '0';
        final equation = 'z(n+1) = $expression; z(0) = $initial';
        return display(sine
            ? l10n.mathSineClamp(equation)
            : l10n.mathCosineClamp(equation));
      case 'wolfram_rule30_gpu.frag':
        final rule = bounded('rule').round();
        final label = '${l10n.catalogParamRule} $rule';
        // Both paths reject odd n+x, even though Rule 150 normally need not.
        const mask = 'M = [|x| ≤ n]·[(n+x) mod 2 = 0]';
        if (rule == 90) {
          return display('$label: s(n,x) = M·C(n, floor((n+x)/2)) mod 2; $mask');
        }
        if (rule == 150) {
          return display('$label: s(n,x) = M·[z^x](z^-1 + 1 + z)^n mod 2; $mask');
        }
        return display('$label: ${l10n.mathRuleTexture} '
            's(0,x) = [x = 0]; s(n+1,x) = floor($rule / 2^(4L + 2C + R)) mod 2; '
            '(L,C,R) = (s(n,x−1),s(n,x),s(n,x+1))');
      case 'sandpile_gpu.frag':
        return display('N = $cellularSteps; r = length(floor(64p)); '
            'G = 3·floor(0.7N/(r+1)) + 2·sin(0.35r + 0.03N); '
            'W = Σ(i=1..N) sin(0.09i + 0.21r)/i; '
            'h = floor(G + 8W + 256) mod 4');
      case 'wireworld_gpu.frag':
        return display('N = $cellularSteps; h = hash21(x,y); '
            'C = [h > 0.38 ∨ |fract(0.17x + 0.11y) - 0.5| < 0.08]; '
            'φ = (floor(23h) + clamp(floor(N/6), 1, 80) + 0.07(x+y)) mod 24; '
            's = C·(1 + [φ ≥ 1] + [φ ≥ 2])');
      case 'cyclic_ca_gpu.frag':
        final states = bounded('states').round();
        return display('${l10n.catalogParamStates} = $states; N = $cellularSteps; '
            'v(g) = floor($states·hash21(0.37g)); '
            'K = Σ(q ∈ 3×3(g)) [(v(q) - v(g)) mod $states = 1]; '
            's = ((v(g) + floor(0.06N) + floor(0.35K)) mod $states)/$states');
      case 'brian_brain_gpu.frag':
        // wasDying and born have the same test; wasDying wins the ternary.
        return display('N = $cellularSteps; k = floor(0.35N + 0.5t); H = hash21; '
            'a(c,k) = [(H(c+(11.2,-7.7)) ≥ 0.84 ∧ fract(0.19k + H(c)) ≥ 0.5) '
            '∨ H(c+(k,-1.73k)) ≥ 0.985]; K = Σ(q ∈ N₈(c)) a(q,k-1); '
            's = 2a(c,k) + [a(c,k) = a(c,k-1) = 0 ∧ K = 2]');
      case 'maze_ca_gpu.frag':
        return display(l10n.mathLifeRule(lifeLikeRuleName(
            bounded('birthMask'), bounded('survivalMask'))));
      case 'steffensen_z3_gpu.frag':
        return display('f(z) = z^3 - 1; w = z + f(z); '
            'z(n+1) = z - f(z)/(w^2 + w*z + z^2); z(0) = pixel; '
            '|z|^2 ≤ max(B^2, 64); B = ${bounded('bailout')}');
      case 'zeta_newton_gpu.frag':
        final terms = bounded('terms').toInt();
        return display(l10n.mathRegularizedRule(
            "s(n+1) = s - ζ_N(s)/ζ_N'(s); s(0) = pixel + 16i; "
            'ζ_N(s) = η_N(s)/(1 - 2^(1-s)); '
            'η_N(s) = Σ(k=1..N) (-1)^(k-1) k^(-s); N = $terms'));
      case 'newton_z3_gpu.frag':
      case 'newton_z4_gpu.frag':
      case 'newton_z5_gpu.frag':
        final degree = switch (file) {
          'newton_z4_gpu.frag' => 4,
          'newton_z5_gpu.frag' => 5,
          _ => 3,
        };
        return display(l10n.mathNewtonRule(
            'z(n+1) = z - ${bounded('relaxation', 1)}*f/f\'; f(z) = z^$degree - 1'));
      case 'halley_gpu.frag':
        if (!_module.defaultPreset.params.containsKey('relaxation')) {
          return display(l10n.mathUnboundFormula(
              'z(n+1) = z - relaxation*2*f*f\'/(2*f\'^2 - f*f\'\'), f(z) = z^3 - 1'), warning: true);
        }
        return display(l10n.mathRegularizedRule(
            'z(n+1) = z - ${bounded('relaxation', 1)}*2*f*f\'/(2*f\'^2 - f*f\'\'); f(z) = z^3 - 1'));
      case 'householder_gpu.frag':
        return display(l10n.mathRegularizedRule(
            'z(n+1) = z - ${bounded('relaxation', 1)}*(u + 0.5*(f\'\'/f\')*u^2); u = f/f\'; f(z) = z^3 - 1'));
      case 'clifford_gpu.frag':
        // The shared exact-attractor builder binds constants, not controls.
        final coefficients = _module.defaultPreset.params.containsKey('a')
            ? 'a = ${bounded('a')}, b = ${bounded('b')}, c = ${bounded('c')}, d = ${bounded('d')}'
            : 'a = -1.4, b = 1.6, c = 1.0, d = 0.7';
        return display('x′ = sin(a·y) + c·cos(a·x); y′ = sin(b·x) + d·cos(b·y); '
            '$coefficients; (x₀, y₀) = pixel; ${l10n.paramBailout} = ${bounded('bailout')}');
      case 'gumowski_mira_gpu.frag':
        final coefficients = _module.defaultPreset.params.containsKey('mu')
            ? 'μ = ${bounded('mu')}, s = ${bounded('yScale')}'
            : 'μ = 0.008, s = 0.05';
        return display('F(x) = μx + 2(1−μ)x²/(1+x²); '
            'x′ = y − 0.496(1−s·y²)y + F(x); y′ = −x + F(x′); '
            '$coefficients; (x₀, y₀) = 4·pixel; ${l10n.paramBailout} = ${bounded('bailout')}');
      case 'hopalong_gpu.frag':
        return display('x′ = y − sign(x)·√|b·x − c|; y′ = a − x; sign(0) = 1; '
            'a = ${bounded('a')}, b = ${bounded('b')}, c = ${bounded('c')}; '
            '(x₀, y₀) = pixel; ${l10n.paramBailout} = ${bounded('bailout')}');
      case 'aizawa_gpu.frag':
        final steps = value('iterations').toInt().clamp(10, 48);
        return display('dx/dt = (z−0.7)x − 3.5y; dy/dt = 3.5x + (z−0.7)y; '
            'dz/dt = 0.6 + 0.95z − z³/3 − (x²+y²)(1+0.25z) + 0.1zx³; '
            'RK4: dt = 0.008; N = $steps');
      case 'threeply_gpu.frag':
        return display(l10n.mathThreeplyRule(
            'x′ = y − sign(x) |sin(x) cos(b) + c − x sin(a+b+c)|; '
            'y′ = a − x; sign(0) = 0; '
            'a = ${bounded('a')}, b = ${bounded('b')}, c = ${bounded('c')}'));
      case 'henon_gpu.frag':
        return display(l10n.mathHenonRule(
            'x(n+1) = 1 - 1.4*x(n)^2 + y(n); y(n+1) = 0.3*x(n)'));
      case 'quaternion_julia_2d_gpu.frag':
        return display(l10n.mathQuaternionRule(
            'q(n+1) = q(n)^2 + (-0.20, 0.74, 0.12, -0.08)',
            'q(0) = (pixel.x, pixel.y, 0.25*sin(0.17*time), 0.25*cos(0.13*time))'));
      default:
        return display(l10n.mathUnverifiedFormula, warning: true);
    }
  }

  /// The viewer scales the RK4 step budget with zoom before the shader cap.
  static const aizawaShader = 'shaders/strange_attractors/aizawa_gpu.frag';

  /// Geometry and tiling rules that use the live GPU iteration budget.
  static const reviewedGeometryShaders = {
    'shaders/ifs_and_geometric/sierpinski_carpet_gpu.frag',
    'shaders/ifs_and_geometric/sierpinski_pentagon_gpu.frag',
    'shaders/ifs_and_geometric/barnsley_fern_gpu.frag',
    'shaders/ifs_and_geometric/levy_tapestry_gpu.frag',
    'shaders/ifs_and_geometric/fractal_canopy_gpu.frag',
    'shaders/ifs_and_geometric/steiner_chain_gpu.frag',
    'shaders/ifs_and_geometric/penrose_tiling_gpu.frag',
    'shaders/ifs_and_geometric/ammann_beenker_gpu.frag',
  };

  /// Cellular rules whose viewer formulas describe the GPU grid.
  static const reviewedCellularShaders = {
    'shaders/cellular_and_stochastic/wolfram_rule30_gpu.frag',
    'shaders/cellular_and_stochastic/sandpile_gpu.frag',
    'shaders/cellular_and_stochastic/wireworld_gpu.frag',
    'shaders/cellular_and_stochastic/cyclic_ca_gpu.frag',
    'shaders/cellular_and_stochastic/brian_brain_gpu.frag',
  };

  static const reviewedRayMarchedShaders = {
    'shaders/legacy/raymarched_3d/mandelbulb.frag',
    'shaders/3d_and_hypercomplex/raymarched_volumes/mandelbox_3d_gpu.frag',
    'shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_3d_gpu.frag',
    'shaders/ifs_and_geometric/raymarched_3d/kifs_menger_gpu.frag',
    'shaders/ifs_and_geometric/raymarched_3d/polyhedral_ifs_3d_gpu.frag',
  };

  static String _reviewedFile(String shader) => const {
        ...reviewedRayMarchedShaders,
        'shaders/3d_and_hypercomplex/raymarched_volumes/recursive_sine_sphere_gpu.frag',
        'shaders/legacy/escape_time/mandel_step_smooth.frag',
        'shaders/escape_time_family/core/julia_gpu.frag',
        'shaders/escape_time_family/core/mandel_julia_dual_gpu.frag',
        'shaders/escape_time_family/core/phoenix_gpu.frag',
        'shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag',
        'shaders/escape_time_family/families/tricorn/parameter_plane/tricorn_gpu.frag',
        'shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_gpu.frag',
        'shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_orbit_trap_gpu.frag',
        'shaders/trigonometric_and_transcendental/elementary_trig/sine_mandelbrot_gpu.frag',
        'shaders/trigonometric_and_transcendental/elementary_trig/cosine_mandelbrot_gpu.frag',
        'shaders/root_finding/newton_z3_gpu.frag',
        'shaders/root_finding/newton_z4_gpu.frag',
        'shaders/root_finding/newton_z5_gpu.frag',
        'shaders/root_finding/steffensen_z3_gpu.frag',
        'shaders/root_finding/zeta_newton_gpu.frag',
        'shaders/root_finding/halley_gpu.frag',
        'shaders/root_finding/householder_gpu.frag',
        'shaders/strange_attractors/clifford_gpu.frag',
        'shaders/strange_attractors/gumowski_mira_gpu.frag',
        'shaders/strange_attractors/hopalong_gpu.frag',
        aizawaShader,
        'shaders/strange_attractors/henon_gpu.frag',
        'shaders/strange_attractors/threeply_gpu.frag',
        'shaders/3d_and_hypercomplex/hypercomplex_escape_time/quaternion_julia_2d_gpu.frag',
        'shaders/3d_and_hypercomplex/hypercomplex_escape_time/hypercomplex_newton_gpu.frag',
        ...reviewedGeometryShaders,
        'shaders/ifs_and_geometric/apollonian_gasket_gpu.frag',
        'shaders/3d_and_hypercomplex/raymarched_volumes/apollonian_sphere_packing_gpu.frag',
        ...reviewedCellularShaders,
        'shaders/cellular_and_stochastic/maze_ca_gpu.frag',
      }.contains(shader)
          ? shader.split('/').last
          : '';

  // Semantic shader directories outrank builder defaults (Escape-Time / 3D).
  static String _familyForSource(String shader, String? category) {
    if (const {
      'Complex dynamics',
      'Root finding',
      'IFS and geometric constructions',
      'Maps, flows and attractors',
      'Tilings, substitutions and L-systems',
      'Cellular automata and growth',
      'Fields, spectra and scientific visualization',
      'Procedural and artistic systems'
    }.contains(category)) return category!;
    if (const {'Aperiodic Tiling', 'Image Tessellations', 'L-Systems'}
        .contains(category)) return 'Tilings, substitutions and L-systems';
    if (shader.startsWith('shaders/root_finding/')) return 'Root finding';
    if (shader.startsWith('shaders/strange_attractors/') ||
        shader.startsWith('shaders/lyapunov_and_stability/'))
      return 'Maps, flows and attractors';
    if (shader.startsWith('shaders/cellular_and_stochastic/'))
      return 'Cellular automata and growth';
    if (shader.startsWith('shaders/ifs_and_geometric/'))
      return 'IFS and geometric constructions';
    if (shader.startsWith('shaders/escape_time_family/') ||
        shader.startsWith('shaders/trigonometric_and_transcendental/') ||
        shader.startsWith(
            'shaders/3d_and_hypercomplex/hypercomplex_escape_time/'))
      return 'Complex dynamics';
    return switch (category) {
      'Complex Dynamics' ||
      'Advanced Rational & Polynomial' ||
      'Trigonometric & Transcendental' ||
      'Orbit / Domain Coloring' =>
        'Complex dynamics',
      'Root Finding' ||
      'Root-Finding' ||
      'Convergent & Root-Finding' =>
        'Root finding',
      'IFS & Geometric Construction' ||
      'IFS / Geometric Fractals' ||
      'Self-Affine IFS' =>
        'IFS and geometric constructions',
      'Strange Attractors' ||
      'Lyapunov / Stability' ||
      'Spatiotemporal Chaos' =>
        'Maps, flows and attractors',
      'Aperiodic Tiling' ||
      'Image Tessellations' ||
      'L-Systems' =>
        'Tilings, substitutions and L-systems',
      'Cellular Automata' ||
      'Cellular / Stochastic' ||
      'Cellular & Stochastic Growth' ||
      'Cellular & Stochastic' ||
      'Reaction-Diffusion' =>
        'Cellular automata and growth',
      'Scientific Visualization' ||
      'Spectral Fractals' =>
        'Fields, spectra and scientific visualization',
      'Procedural Fractals' ||
      'Fractalish Motion' ||
      'Kaleidoscopes' =>
        'Procedural and artistic systems',
      _
          when shader.startsWith(
                'shaders/3d_and_hypercomplex/raymarched_volumes/',
              ) ||
              shader.startsWith('shaders/legacy/raymarched_3d/') =>
        '3D surfaces and volumes',
      _
          when shader.startsWith('shaders/number_theory/') ||
              category == 'Number Theory' =>
        'Number Theory',
      _ => 'Unclassified',
    };
  }

  static const _sineExpressions = [
    'sin(z)+c',
    'sin(1/z)+c',
    'sin(z)*cos(z)+c',
    'sinh(z)*cosh(z)+c',
    'log(sin(z))+c',
    'z*sin(z)+c',
    'sin(z)+1+c',
    'sinh(z)+c',
    'exp(z)*sin(z)+c',
    '(exp(0.7*i)*z+1)/(z+exp(-0.7*i))',
    'exp(z^2)+c',
    'log(z^2)+c',
    'exp(1/z)+c',
    'z*tan(z)+c',
    'z*exp(-z^2)+c',
    'exp(i*z)+c',
    'exp(z)+z+c'
  ];
  static const _cosineExpressions = [
    'cos(z)+c',
    'log(cos(z))+c',
    'cos(z)+1+c',
    'z*cos(z)+c',
    'z+cos(z)/sin(z)+c'
  ];
}
