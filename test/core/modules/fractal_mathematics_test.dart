import 'package:flutter_fractals/core/modules/builders/escape_time_builder.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final registry = ModuleRegistry();
  final repo = CatalogRepository.fromRegistry(registry);
  FractalMathematics math(String id) =>
      repo.byCatalogId('core.$id').mathematics;

  const geometry = {
    'sierpinski_carpet',
    'sierpinski_pentagon',
    'barnsley_fern',
    'levy_tapestry',
    'fractal_canopy',
    'steiner_chain',
    'penrose_tiling',
    'ammann_beenker',
  };

  test('gallery geometry entries show the renderer’s rule', () {
    final shaders = geometry.map((id) => registry.byId(id).shaderAsset).toSet();
    expect(shaders, hasLength(8));
    expect(
      registry.modules
          .where((m) => shaders.contains(m.shaderAsset))
          .map((m) => m.id),
      unorderedEquals(geometry),
    );
    final rules = <String>{};
    for (final id in geometry) {
      final entry = repo.byCatalogId('core.$id');
      final result = entry.mathematics.describeFormula(
        AppLocalizationsEn(),
        entry.module.defaultPreset.params,
      );
      expect(result.warning, isFalse, reason: '$id: ${result.text}');
      expect(entry.mathematics.qualification, isNot('Unverified identity'));
      expect(entry.mathematics.algebra, 'Real');
      expect(entry.mathematics.method, isNot('Unverified'));
      rules.add(result.text);
    }
    expect(rules, hasLength(8));
  });

  test('gallery geometry rules follow shader budgets and bailout', () {
    for (final id in geometry) {
      final m = math(id);
      expect(m.formula({'iterations': 73}), contains('N = 73;'), reason: id);
    }
    for (final id in ['levy_tapestry', 'fractal_canopy', 'steiner_chain']) {
      expect(math(id).formula({'bailout': 5.25}), contains('B = 5.25;'));
    }
    expect(
      math('sierpinski_carpet').formula({'iterations': 600}),
      contains('N = 500;'),
    );
    expect(
      math('fractal_canopy').formula({'iterations': 4}),
      contains('N = 8;'),
    );
    expect(
      math('steiner_chain').formula({'iterations': 5}),
      contains('N = 12;'),
    );
  });

  test('gallery geometry distinguishes finite constructions and samples', () {
    expect(
      math('sierpinski_carpet').formula({}),
      contains('‖fract(qᵢ + 0.5) − 0.5‖∞ < 1/6'),
    );
    final pentagon = math('sierpinski_pentagon').formula({});
    expect(pentagon, contains('2.618034z − 1.618034v'));
    expect(pentagon, contains('floor(N/18)'));
    final fern = math('barnsley_fern');
    expect(fern.qualification, contains('finite sample'));
    expect(fern.formula({}), contains('0.85x + 0.04y'));
    expect(fern.formula({}), contains('10 ≤ n ≤ N'));
    final levy = math('levy_tapestry').formula({});
    expect(levy, contains('floor(N/8)'));
    expect(levy, contains('1.2 max(2,B)'));
    final canopy = math('fractal_canopy').formula({});
    expect(canopy, contains('0.73'));
    expect(canopy, contains('clamp((B−2)/6,0,1)'));
    final chain = math('steiner_chain');
    expect(chain.qualification, contains('not tangent'));
    expect(chain.formula({}), contains('0.55 sin(π/n)'));
  });

  test('gallery tilings are projected stripes, not verified substitutions', () {
    for (final id in ['penrose_tiling', 'ammann_beenker']) {
      expect(
        math(id).qualification,
        'Tiling-inspired; exact substitution tiling unverified',
      );
    }
    final penrose = math('penrose_tiling').formula({});
    expect(penrose, contains('2πk/5'));
    expect(penrose, contains('floor(N/24)'));
    final ammann = math('ammann_beenker').formula({});
    expect(ammann, contains('πk/8'));
    expect(ammann, contains('0.03N'));
    expect(ammann, contains('sin(k + 0.00003t)'));
  });

  test(
    'gallery cellular entries and shared shaders show the renderer’s rule',
    () {
      const ids = {
        'rule90_linear_ca',
        'rule150_linear_ca',
        'wolfram_rule30',
        'sandpile',
        'wireworld',
        'cyclic_ca',
        'brian_brain',
        'f1014_wireworld',
        'f1020_brian_s_brain',
        'f1021_cyclic_ca_n_4',
        'f1022_cyclic_ca_n_16',
      };
      final shaders = ids.map((id) => registry.byId(id).shaderAsset).toSet();
      expect(shaders, hasLength(5));
      expect(
        registry.modules
            .where((m) => shaders.contains(m.shaderAsset))
            .map((m) => m.id),
        unorderedEquals(ids),
      );
      for (final id in ids) {
        final entry = repo.byCatalogId('core.$id');
        final result = entry.mathematics.describeFormula(
          AppLocalizationsEn(),
          entry.module.defaultPreset.params,
        );
        expect(result.warning, isFalse, reason: '$id: ${result.text}');
        expect(entry.mathematics.algebra, 'Discrete');
        expect(entry.mathematics.qualification, isNot('Unverified identity'));
      }
    },
  );

  test('gallery cellular formulas follow the live elementary rule', () {
    final wolfram = math('wolfram_rule30');
    final rule90 = math('rule90_linear_ca').formula({});
    final rule150 = math('rule150_linear_ca').formula({});
    expect(rule90, contains('Rule 90:'));
    expect(rule90, contains('C(n, floor((n+x)/2)) mod 2'));
    expect(rule150, contains('Rule 150:'));
    expect(rule150, contains('[z^x](z^-1 + 1 + z)^n mod 2'));
    for (final rule in [rule90, rule150]) {
      expect(rule, contains('[(n+x) mod 2 = 0]'));
    }
    expect(wolfram.formula({'rule': 90}), rule90);
    expect(wolfram.formula({'rule': 149.5}), rule150);
    expect(wolfram.formula({}), contains('Rule 30:'));
    for (final id in [
      'wolfram_rule30',
      'rule90_linear_ca',
      'rule150_linear_ca',
    ]) {
      for (final rule in [0, 30, 110, 255]) {
        final text = math(id).formula({'rule': rule});
        expect(text, contains('Rule $rule:'));
        expect(text, isNot(contains('texture')));
        expect(text, contains('one live cell'));
        expect(text, contains('500 rows'));
        expect(text, contains('4L + 2C + R'));
        expect(math(id).qualification, contains('finite number of rows'));
      }
    }
  });

  test(
    'gallery cellular patterns disclose their state and iteration limits',
    () {
      for (final (id, states) in [
        ('cyclic_ca', 8),
        ('f1021_cyclic_ca_n_4', 4),
        ('f1022_cyclic_ca_n_16', 16),
      ]) {
        expect(math(id).formula({}), contains('States = $states;'));
        final text = math(id).formula({'states': 12.6});
        expect(text, contains('States = 13;'));
        expect(text, contains('floor(0.35K)'));
      }
      for (final (id, expression) in [
        ('sandpile', '8W + 256) mod 4'),
        ('wireworld', 'mod 24'),
        ('cyclic_ca', 'floor(0.06N)'),
        ('brian_brain', 'floor(0.35N + 0.5t)'),
      ]) {
        final m = math(id);
        expect(m.qualification, contains('not verified CA evolution'));
        expect(m.formula({}), contains(expression));
        expect(m.formula({'iterations': 123}), contains('N = 123;'));
        expect(m.formula({'iterations': 700}), contains('N = 500;'));
      }
      expect(
        math(
          'cyclic_cellular_automaton',
        ).describeFormula(AppLocalizationsEn(), {}).warning,
        isTrue,
      );
    },
  );

  test('gallery root-finding and linked views show the renderer’s rule', () {
    const ids = {
      'newton_z4',
      'newton_z4_nova',
      'newton_z5',
      'newton_z5_nova',
      'steffensen_z3',
      'zeta_newton',
      'julia_dual',
      'mandel_julia_dual',
    };
    final shaders = ids.map((id) => registry.byId(id).shaderAsset).toSet();
    expect(shaders, hasLength(5));
    expect(
      registry.modules
          .where((m) => shaders.contains(m.shaderAsset))
          .map((m) => m.id),
      unorderedEquals(ids),
    );
    for (final id in ids) {
      final entry = repo.byCatalogId('core.$id');
      final result = entry.mathematics.describeFormula(
        AppLocalizationsEn(),
        entry.module.defaultPreset.params,
      );
      expect(result.warning, isFalse, reason: '$id: ${result.text}');
      expect(entry.mathematics.algebra, 'Complex');
      expect(entry.mathematics.qualification, isNot('Unverified identity'));
    }
  });

  test('gallery root-finding distinguishes degrees and follows relaxation', () {
    final cubic = math('newton_z3');
    final rules = {cubic.formula({})};
    for (final degree in [4, 5]) {
      for (final suffix in ['', '_nova']) {
        final entry = repo.byCatalogId('core.newton_z$degree$suffix');
        final params = entry.module.defaultPreset.params;
        final m = entry.mathematics;
        final rule = m.formula(params);
        expect(rule, contains("${params['relaxation']}*f/f'"));
        expect(rule, contains('f(z) = z^$degree - 1'));
        expect(m.qualification, cubic.qualification);
        expect(
          m.formula({...params, 'relaxation': 1.35}),
          contains("1.35*f/f'"),
        );
        rules.add(rule);
      }
    }
    expect(rules, hasLength(3));
    expect(
      math('newton_z6').describeFormula(AppLocalizationsEn(), {}).warning,
      isTrue,
    );
  });

  test('gallery root-finding shows Steffensen and finite zeta updates', () {
    final steffensen = math('steffensen_z3');
    expect(steffensen.qualification, math('newton_z3').qualification);
    final rule = steffensen.formula({});
    expect(rule, contains('f(z) = z^3 - 1; w = z + f(z)'));
    expect(rule, contains('z - f(z)/(w^2 + w*z + z^2)'));
    expect(rule, contains('max(B^2, 64); B = 8.0'));
    expect(steffensen.formula({'bailout': 5.5}), contains('B = 5.5'));

    final zeta = math('zeta_newton');
    expect(zeta.qualification, contains('Finite'));
    final approximation = zeta.formula({});
    expect(approximation, contains('N = 28'));
    expect(approximation, contains('(-1)^(k-1) k^(-s)'));
    expect(approximation, contains('η_N(s)/(1 - 2^(1-s))'));
    expect(approximation, contains("s - ζ_N(s)/ζ_N'(s)"));
    expect(approximation, contains('s(0) = pixel + 16i'));
    expect(zeta.formula({'terms': 16.9}), contains('N = 16'));
    expect(zeta.formula({'terms': 64}), contains('N = 48'));
  });

  test(
    'gallery root-finding companion links both planes to the Julia seed',
    () {
      for (final id in ['julia_dual', 'mandel_julia_dual']) {
        final dual = math(id);
        expect(dual.formula({}), contains('c = (-0.7269, 0.1889)'));
        final rule = dual.formula({'juliaCReal': -0.25, 'juliaCImag': 0.625});
        expect(rule, contains('z(n+1) = z(n)^2 + c'));
        expect(rule, contains('Mandelbrot: z(0) = 0, c = pixel'));
        expect(rule, contains('Julia: z(0) = pixel, c = (-0.25, 0.625)'));
      }
    },
  );

  test(
    'gallery attractors entries and shared shaders show the renderer’s rule',
    () {
      const counts = {
        'clifford': 34,
        'gumowski_mira': 18,
        'aizawa': 2,
        'hopalong': 14,
      };
      for (final item in counts.entries) {
        final shader = 'shaders/strange_attractors/${item.key}_gpu.frag';
        expect(registry.byId(item.key).shaderAsset, shader);
        final modules = registry.modules.where((m) => m.shaderAsset == shader);
        expect(modules, hasLength(item.value), reason: shader);
        for (final module in modules) {
          final entry = repo.byCatalogId('core.${module.id}');
          final result = entry.mathematics.describeFormula(
            AppLocalizationsEn(),
            module.defaultPreset.params,
          );
          expect(
            result.warning,
            isFalse,
            reason: '${module.id}: ${result.text}',
          );
          expect(entry.mathematics.algebra, 'Real');
          expect(entry.mathematics.qualification, isNot('Unverified identity'));
        }
      }
    },
  );

  test('gallery attractors rules follow live coefficients and RK4 steps', () {
    for (final (id, key, replacement, before, after) in [
      ('clifford', 'a', -1.7, 'a = -1.4', 'a = -1.7'),
      ('gumowski_mira', 'mu', -0.35, 'μ = 0.008', 'μ = -0.35'),
      ('hopalong', 'c', 5.25, 'c = 7.5', 'c = 5.25'),
      ('aizawa', 'iterations', 32, 'N = 48', 'N = 32'),
    ]) {
      final entry = repo.byCatalogId('core.$id');
      final params = entry.module.defaultPreset.params;
      expect(entry.mathematics.formula(params), contains(before));
      final changed = entry.mathematics.formula({...params, key: replacement});
      expect(changed, contains(after));
      expect(changed, isNot(contains(before)));
    }
    final clifford = math('clifford').formula({});
    expect(clifford, contains('sin(a·y) + c·cos(a·x)'));
    expect(clifford, contains('sin(b·x) + d·cos(b·y)'));
    expect(clifford, contains('b = 1.6, c = 1.0, d = 0.7'));
    final mira = math('gumowski_mira').formula({'yScale': 0.125});
    expect(mira, contains('s = 0.125'));
    expect(mira, contains('4·pixel'));
    expect(mira, contains('y′ = −x + F(x′)'));
    final hopalong = math('hopalong').formula({});
    expect(hopalong, contains('sign(0) = 1'));
    expect(hopalong, contains('a = 2.0, b = 1.0'));
    final aizawa = math('aizawa').formula({'iterations': 5});
    expect(aizawa, contains('dt = 0.008; N = 10'));
    expect(aizawa, contains('0.1zx³'));
  });

  test('gallery attractors with fixed uniforms ignore stray coefficients', () {
    final clifford = math('f0208_clifford_attractor').formula({'a': 2});
    expect(clifford, contains('a = -1.4, b = 1.6, c = 1.0, d = 0.7'));
    final mira = math('f0218_gumowski_mira_map').formula({'mu': 1});
    expect(mira, contains('μ = 0.008, s = 0.05'));
  });

  test('gallery 3d entries and shared shaders show the renderer’s rule', () {
    const ids = {
      'mandelbulb',
      'mandelbox',
      'quaternion_julia_3d',
      'kifs_menger',
      'jerusalem_cube_3d',
      'f0597_sierpinski_carpet_3d_menger_cross',
      'sierpinski_octahedron_3d',
      'vicsek_3d',
      'cantor_dust_3d',
    };
    final shaders = ids.map((id) => registry.byId(id).shaderAsset).toSet();
    expect(shaders, hasLength(5));
    expect(
      registry.modules
          .where((m) => shaders.contains(m.shaderAsset))
          .map((m) => m.id),
      unorderedEquals(ids),
    );
    for (final id in ids) {
      final entry = repo.byCatalogId('core.$id');
      final result = entry.mathematics.describeFormula(
        AppLocalizationsEn(),
        entry.module.defaultPreset.params,
      );
      expect(result.warning, isFalse, reason: '$id: ${result.text}');
      final math = entry.mathematics;
      expect(math.algebra, id == 'quaternion_julia_3d' ? 'Quaternion' : 'Real');
      expect(math.view, '3D implicit surface');
      expect(math.method, 'Ray marching');
      expect(math.qualification, contains('distance estimate'));
      expect(math.qualification, contains('iteration limit'));
      final count = entry.module.defaultPreset.params['iterations'] as num;
      expect(result.text, contains('N = ${count.toInt()};'));
    }
  });

  test('gallery 3d Mandelbulb switches between polar power and box folds', () {
    final bulb = math('mandelbulb');
    final classic = bulb.formula({});
    expect(classic, contains('r^k'));
    expect(classic, contains('sin(kθ) cos(kφ)'));
    expect(classic, contains('k = 8.0'));
    expect(bulb.formula({'power': 7.5}), contains('k = 7.5'));
    final box = bulb.formula({
      'fractalType': 1,
      'iterations': 100,
      'bailout': 5,
    });
    expect(box, isNot(classic));
    expect(box, contains('Mandelbox'));
    expect(box, contains('2 clamp(z, −L, L) − z'));
    expect(box, contains('s = 2.0'));
    expect(box, contains('N = 50'));
    expect(box, contains('Bailout = 5.0'));
    expect(box, isNot(contains('r^k')));
  });

  test('gallery 3d Mandelbox uses both folds and the shader ceiling', () {
    final box = math(
      'mandelbox',
    ).formula({'scale': 1.8, 'foldLimit': 0.7, 'iterations': 30});
    expect(box, contains('L = 0.7'));
    expect(box, contains('s = 1.8'));
    expect(box, contains('clamp(‖b‖², 0.25, 1)'));
    expect(box, contains('N = 20'));
  });

  test('gallery 3d quaternion Julia scales presets but not custom c', () {
    final julia = math('quaternion_julia_3d');
    expect(julia.formula({}), contains('(-0.2, 0.6, 0.2, 0.2)'));
    for (final preset in {
      1: '(-0.4, 0.4, -0.3, 0.1)',
      2: '(0.3, -0.5, 0.1, -0.2)',
      3: '(-0.1, 0.3, -0.4, 0.4)',
    }.entries) {
      expect(
        julia.formula({'variant': preset.key, 'power': 3}),
        contains('1.5 × ${preset.value}'),
      );
    }
    final custom = julia.formula({
      'variant': -1,
      'power': 4,
      'c2': 0.3,
      'sliceW': -0.5,
    });
    expect(custom, contains('q₀ = (x, y, z, -0.5)'));
    expect(custom, contains('q′ = q² + c'));
    expect(custom, contains('c = (-0.2, 0.8, 0.3, 0.0)'));
  });

  test(
    'gallery 3d KIFS and polyhedral rules follow scale, depth and selector',
    () {
      final sponge = math('kifs_menger');
      expect(sponge.formula({'power': 2.5}), contains('s = 2.5'));
      expect(sponge.formula({}), contains('boxSDF'));
      expect(sponge.formula({'fractalType': 1}), contains('0.35'));
      expect(
        math('f0597_sierpinski_carpet_3d_menger_cross').formula({}),
        contains('0.35'),
      );
      final cube = math('jerusalem_cube_3d');
      expect(cube.formula({'iterations': 8}), contains('N = 8'));
      expect(cube.formula({}), contains('√2 − 1'));
      expect(cube.formula({}), contains('r²'));
      for (final variant in {
        0: 'vicsek_3d',
        2: 'sierpinski_octahedron_3d',
        3: 'cantor_dust_3d',
      }.entries) {
        final rule = cube.formula({'fractalType': variant.key});
        expect(rule, isNot(cube.formula({})));
        expect(rule, math(variant.value).formula({'iterations': 6}));
      }
    },
  );

  test('semantic source classification overrides renderer builder defaults',
      () {
    for (final pair in {
      'newton_z3': 'Root finding',
      'halley': 'Root finding',
      'hypercomplex_newton': 'Root finding',
      'henon': 'Maps, flows and attractors',
      'highlife': 'Cellular automata and growth',
      'ammann_beenker': 'Tilings, substitutions and L-systems',
      'apollonian_gasket': 'IFS and geometric constructions',
      'quaternion_julia_2d': 'Complex dynamics',
      'julia': 'Complex dynamics',
      'mandelbulb': '3D surfaces and volumes',
      'mandelbox': '3D surfaces and volumes',
      'gaussian_prime_lattice': 'Number Theory',
      'hydrogen_orbital': 'Fields, spectra and scientific visualization',
      'fractal_interpolation_curves': 'Procedural and artistic systems',
    }.entries) {
      expect(repo.byCatalogId('core.${pair.key}').category, pair.value);
      expect(math(pair.key).family, pair.value);
    }
    final unknown = buildEscapeTimeModule(const EscapeTimeConfig(
      id: 'newton_julia_lookalike',
      name: 'Julia Newton',
      shaderAsset: 'shaders/unreviewed/julia_gpu.frag',
    ));
    final metadata =
        FractalMathematics.forModule(unknown, category: 'Escape-Time');
    expect(metadata.family, 'Unclassified');
    expect(
      FractalMathematics.forModule(unknown, category: 'Number Theory').family,
      'Number Theory',
    );
    expect(metadata.qualification, 'Unverified identity');
    expect(metadata.groupId, unknown.id);
    expect(metadata.formula({}), startsWith('Unverified formula'));
    final reused = buildEscapeTimeModule(const EscapeTimeConfig(
      id: 'unreviewed_shader_reuse',
      name: 'Unreviewed',
      shaderAsset: 'shaders/escape_time_family/core/julia_gpu.frag',
    ));
    expect(FractalMathematics.forModule(reused).groupId, reused.id);
  });

  test('Julia defaults and partial edits describe current c, not fixed name',
      () {
    expect(math('julia').formula({}), contains('(-0.8, 0.156)'));
    expect(
        math('julia').formula({'juliaCReal': 0.2}), contains('(0.2, 0.156)'));
    expect(math('julia').view, 'Dynamical plane');
    expect(math('f0166_chebyshev_julia').groupId, math('julia').groupId);
  });

  test('Phoenix uses shader integer selector and fixed core exponent', () {
    expect(math('f0132_phoenix_d_3').formula({'phoenixPower': 4.6}),
        contains('z(n)^5'));
    expect(math('f0132_phoenix_d_3').formula({'phoenixPower': 99}),
        contains('z(n)^8'));
    expect(math('phoenix').formula({'phoenixPower': 7}), contains('z(n)^2'));
    expect(math('phoenix').relationship, contains('memory term'));
    expect(math('phoenix').groupId, isNot(math('julia').groupId));
  });

  test('Multibrot separates polynomial, branch and rational cases and locks',
      () {
    expect(math('multibrot3').formula({'power': 4}),
        contains('integer-degree polynomial'));
    expect(math('multibrot3').formula({'power': 3.5}),
        contains('branch-selected real power'));
    expect(math('multibrot3').formula({'power': -3}),
        contains('rational-map variant, not inverse iteration'));
    expect(math('multibrot3').formula({'power': -3}), contains('z(0) = c'));
    expect(math('multibrot3').formula({'power': 0}), contains('z(n)^3'));
    expect(math('multibrot3').formula({'power': 100}), contains('z(n)^24'));
    expect(math('f0097_multibrot_d_3_5').formula({'power': 12}),
        contains('z(n)^3.5'));
  });

  test('conjugate and absolute-value recurrences retain effective powers', () {
    expect(math('tricorn').formula({}), contains('quadratic Tricorn'));
    expect(math('f0106_tricorn_d_9').formula({'power': 3.5}),
        contains('conj(z(n))^3.5'));
    expect(math('f0113_burning_ship_d_7').formula({'power': 99}),
        contains(')^16.0'));
    expect(math('burning_ship').relationship,
        contains('componentwise absolute value'));
    expect(math('tricorn').groupId, isNot(math('burning_ship').groupId));
  });

  test('expression selector mirrors truncation, clamps and source branches',
      () {
    expect(math('f0498_sin_z_c').formula({'variant': 14.9}),
        contains('z*exp(-z^2)+c'));
    expect(
        math('f0498_sin_z_c').formula({'variant': 99}), contains('exp(z)+z+c'));
    final mobius = math('f0498_sin_z_c').formula({'variant': 9});
    expect(mobius, contains('(exp(0.7*i)*z+1)/(z+exp(-0.7*i))'));
    expect(mobius, contains('z(0) = c'));
    expect(math('f0499_cos_z_c').formula({'variant': 4}),
        contains('z+cos(z)/sin(z)+c'));
    expect(math('f0499_cos_z_c').formula({'variant': 4}),
        contains('input components clamped to +/-12'));
  });

  test('Life-like mask rule reflects current edits including empty survival',
      () {
    expect(math('life_like_b008_s000').formula({}), contains('B3/S;'));
    expect(
        math('life_like_b008_s000')
            .formula({'birthMask': 9, 'survivalMask': 17}),
        contains('B03/S04;'));
    expect(math('life_like_b008_s000').qualification,
        'Rule-inspired procedural visualization');
    expect(math('life_like_b008_s000').view, 'Procedural rule view');
  });

  test(
      'orbit traps group recurrence without claiming identical catalog entries',
      () {
    expect(math('f1162_orbit_trap_multi_lines_cross').groupId,
        math('mandelbrot').groupId);
    expect(math('mandelbrot_orbit_trap').method, 'Orbit-trap coloring');
    expect(math('mandelbrot_orbit_trap').formula({'trapMode': 7}),
        contains('mode 7 changes measurement/coloring'));
    expect(math('mandelbrot_orbit_trap').relationship,
        contains('Coloring/measurement'));
  });

  test('root methods remain distinct and color is not convergence evidence',
      () {
    expect(math('newton_z3').formula({'relaxation': 9}), contains('2.0*f/f\''));
    expect(math('newton_z3').qualification,
        contains('color does not prove convergence'));
    expect(math('halley').method, 'Halley');
    expect(math('halley').formula({}), contains('1.0*2*f'));
    expect(math('halley').formula({'relaxation': 1.7}), contains('1.7*2*f'));
    expect(math('halley').qualification,
        contains('color does not prove convergence'));
    expect(math('householder').groupId, isNot(math('newton_z3').groupId));
  });

  test('algebra, view, inspired qualification and relationship are separate',
      () {
    expect(math('henon').view, contains('not orbit density'));
    expect(math('henon').formula({}), contains('1 - 1.4*x(n)^2'));
    expect(math('quaternion_julia_2d').algebra, 'Quaternion');
    expect(math('quaternion_julia_2d').view, contains('2D'));
    expect(math('ammann_beenker').qualification, startsWith('Tiling-inspired'));
    expect(math('apollonian_gasket').qualification,
        startsWith('Packing-inspired'));
    expect(math('apollonian_gasket').formula({}),
        startsWith('Unverified formula'));
  });
}
