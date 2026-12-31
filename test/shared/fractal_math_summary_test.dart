import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/modules/builders/escape_time_builder.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/shared/widgets/fractal_math_summary.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  late FractalControllerWidgetHarness harness;
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    harness = FractalControllerWidgetHarness();
  });
  tearDown(() => harness.dispose());

  for (final id in [
    'sle_trace',
    'fk_random_cluster',
    'self_similar_measure',
    'poisson_voronoi_crossing',
    'uniform_spanning_tree',
    'double_dimer',
  ]) {
    testWidgets(
      '$id uses readable Controls text and keeps its catalog caption',
      (tester) async {
        final module = harness.registry.byId(id);
        harness.controller.selectModule(module, animate: false);
        final description = find.descendant(
          of: find.byType(FractalMathSummary),
          matching: find.byType(Text),
        );
        await tester.pumpWidget(
          harness.wrapScaffold(
            const FractalControlsHud(),
            theme: AppTheme.dark,
          ),
        );
        await tester.pumpAndSettle();
        final full = tester.widget<Text>(description);
        expect(full.style!.fontSize, 12);
        expect(full.style!.height, 1.25);
        expect(full.style!.color, AppTheme.dark.colorScheme.onSurface);
        expect(full.maxLines, isNull);

        await tester.pumpWidget(
          harness.wrapScaffold(
            FractalMathSummary(module: module, compact: true),
            theme: AppTheme.dark,
          ),
        );
        final caption = tester.widget<Text>(description);
        expect(caption.data, full.data);
        expect(caption.style, AppTypography.labelSmall);
        expect(caption.maxLines, 2);
        expect(caption.overflow, TextOverflow.ellipsis);
      },
    );
  }

  testWidgets('gallery geometry HUD follows the zoomed and capped GPU budget',
      (tester) async {
    final controller = harness.controller;
    controller.selectModule(harness.registry.byId('penrose_tiling'), animate: false);
    controller.updateZoom(10);
    controller.updateParam('iterations', 20);
    await tester.pumpWidget(harness.wrapScaffold(const FractalControlsHud()));
    await tester.pumpAndSettle();
    final formula = find.byKey(const Key('currentMathematicalFormula'));
    expect(tester.widget<Text>(formula).data, contains('N = 27;'));
    controller.updateParam('iterations', 200);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(formula).data, contains('N = 160;'));
    expect(controller.params['iterations'], 200);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('gallery cellular HUD follows the zoomed and capped GPU budget',
      (tester) async {
    final controller = harness.controller;
    controller.selectModule(harness.registry.byId('cyclic_ca'), animate: false);
    controller.updateZoom(10);
    controller.updateParam('iterations', 20);
    await tester.pumpWidget(harness.wrapScaffold(const FractalControlsHud()));
    await tester.pumpAndSettle();
    final formula = find.byKey(const Key('currentMathematicalFormula'));
    expect(tester.widget<Text>(formula).data, contains('N = 27;'));
    controller.updateParam('iterations', 200);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(formula).data, contains('N = 160;'));
    expect(controller.params['iterations'], 200);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('gallery attractors HUD shows Aizawa steps after GPU zoom scaling',
      (tester) async {
    final controller = harness.controller;
    controller.selectModule(harness.registry.byId('aizawa'), animate: false);
    // Zoom in before editing: adaptive zoom can raise the base iteration count.
    controller.updateZoom(10);
    controller.updateParam('iterations', 20);
    await tester.pumpWidget(harness.wrapScaffold(const FractalControlsHud()));
    await tester.pumpAndSettle();
    final formula = find.byKey(const Key('currentMathematicalFormula'));
    expect(tester.widget<Text>(formula).data, contains('N = 27'));
    controller.updateZoom(1);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(formula).data, contains('N = 20'));
    expect(controller.params['iterations'], 20);
  });

  testWidgets('gallery 3d HUD follows the GPU depth and ray budget on zoom',
      (tester) async {
    final controller = harness.controller;
    controller.selectModule(harness.registry.byId('jerusalem_cube_3d'),
        animate: false);
    await tester.pumpWidget(harness.wrapScaffold(const FractalControlsHud()));
    await tester.pumpAndSettle();
    final formula = find.byKey(const Key('currentMathematicalFormula'));
    expect(tester.widget<Text>(formula).data, contains('N = 6; Ray Steps ≤ 110'));
    controller.updateZoom(10);
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(formula).data, contains('N = 8; Ray Steps ≤ 82'));
    expect(controller.params['iterations'], 6);
  });

  testWidgets('all catalog math labels have a Spanish presentation', (
    tester,
  ) async {
    final labels = <String>{};
    for (final entry in CatalogRepository.fromRegistry(
      harness.registry,
    ).entries) {
      final math = entry.mathematics;
      labels.addAll([
        entry.category,
        math.family,
        math.algebra,
        math.view,
        math.method,
        math.qualification,
        math.relationship,
      ]);
    }
    final missing = <String>[];
    await tester.pumpWidget(
      harness.wrapScaffold(
        Builder(
          builder: (context) {
            for (final label in labels) {
              // Proper names and the field of real numbers have identical spellings.
              if (!const {'Newton', 'Halley', 'Real'}.contains(label) &&
                  mathematicalLabel(context, label) == label) {
                missing.add(label);
              }
            }
            return const SizedBox.shrink();
          },
        ),
        locale: const Locale('es'),
      ),
    );
    expect(missing, isEmpty);
  });

  testWidgets('unknown technical tokens survive intact in Spanish', (
    tester,
  ) async {
    const token =
        'quaternion: initial state = radius floor + safe log/division';
    await tester.pumpWidget(
      harness.wrapScaffold(
        Builder(builder: (context) => Text(mathematicalLabel(context, token))),
        locale: const Locale('es'),
      ),
    );
    expect(find.text(token), findsOneWidget);
  });

  testWidgets(
    'the open trajectory sheet follows the locale and preserves equations',
    (tester) async {
      final language = ValueNotifier(const Locale('en'));
      addTearDown(language.dispose);
      final module = harness.registry.byId('four_wing');
      await tester.pumpWidget(
        ValueListenableBuilder<Locale>(
          valueListenable: language,
          builder: (_, locale, child) =>
              harness.wrapScaffold(child!, locale: locale),
          child: Builder(
            builder: (context) => TextButton(
              onPressed: () => showFractalMathDetails(
                context,
                module: module,
                category: 'Maps, flows and attractors',
                catalogId: 'core.four_wing',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final finder = find.byKey(const Key('currentMathematicalFormula'));
      final element = tester.element(finder);
      const equations =
          'dx/dt = 0.2x+yz; dy/dt = 0.01x-0.4y-xz; dz/dt = -z-xy+0.6';
      expect(
        tester.widget<Text>(finder).data,
        startsWith('$equations; finite RK4'),
      );
      language.value = const Locale('es');
      await tester.pumpAndSettle();
      expect(tester.element(finder), same(element));
      final formula = tester.widget<Text>(finder).data!;
      expect(formula, startsWith('$equations; aproximación finita'));
      expect(formula, contains('(1.0, 1.0, 1.0), dt=0.01'));
      expect(formula, contains('5000'));
      expect(formula, contains('20000'));
      expect(formula, contains('proyección=xz'));
      expect(
        find.textContaining('Aproximación numérica finita'),
        findsOneWidget,
      );
      expect(find.textContaining('Finite numerical'), findsNothing);
    },
  );

  for (final locale in const [Locale('en'), Locale('es')]) {
    testWidgets(
      'Bouali describes P0 as the default, not the Classic field ($locale)',
      (tester) async {
        final spanish = locale.languageCode == 'es';
        for (final id in ['bouali', 'f0077_bouali_attractor']) {
          await tester.pumpWidget(
            harness.wrapScaffold(
              FractalMathSummary(module: harness.registry.byId(id)),
              locale: locale,
            ),
          );
          final text = tester
              .widget<Text>(find.byKey(const Key('currentMathematicalFormula')))
              .data!;
          expect(
            text,
            startsWith(spanish ? 'Predeterminado (P0)' : 'Default (P0)'),
          );
          expect(
            text,
            contains(
              'dx/dt = x(4-y)+0.3z, dy/dt = y(x²-1), dz/dt = -x(1.5-z)-0.05z',
            ),
          );
          expect(text, contains(spanish ? 'proyección=xy' : 'projection=xy'));
          expect(
            text,
            contains(spanish ? 'aproximación finita' : 'finite RK4'),
          );
          expect(
            find.textContaining(spanish ? 'Vista 2D' : '2D view'),
            findsOneWidget,
          );
          expect(
            find.text(
              spanish ? 'Regla / fórmula actual' : 'Current rule / formula',
            ),
            findsNothing,
          );
        }
      },
    );

    testWidgets('translated rules retain signs, bounds and proof limits ($locale)',
        (tester) async {
      final spanish = locale.languageCode == 'es';
      await tester.pumpWidget(harness.wrapScaffold(
        FractalMathSummary(module: harness.registry.byId('recaman_arcs')),
        locale: locale,
      ));
      final formula = find.byKey(const Key('currentMathematicalFormula'));
      expect(
        tester.widget<Text>(formula).data,
        spanish
            ? 'a(0) = 0; a(n) = a(n−1) − n si el resultado es positivo y no se ha usado. En otro caso, a(n−1) + n'
            : 'a(0) = 0; a(n) = a(n−1) − n if positive and unused, otherwise a(n−1) + n',
      );

      await tester.pumpWidget(harness.wrapScaffold(
        FractalMathSummary(module: harness.registry.byId('zeta_critical_strip')),
        locale: locale,
      ));
      expect(tester.widget<Text>(formula).data,
          startsWith('ζ(s) = η(s)/(1 − 2^(1−s)),'));
      expect(find.textContaining('−10 ≤ Re(s) ≤ 10'), findsOneWidget);
      expect(find.textContaining('|Im(s)| ≤ 50'), findsOneWidget);
      expect(
          find.textContaining(spanish
              ? 'ilustran la hipótesis de Riemann sin demostrarla.'
              : 'illustrate the Riemann hypothesis; this is not a proof.'),
          findsOneWidget);
    });

    testWidgets('lattice describes the current ring parameters ($locale)', (tester) async {
      await tester.pumpWidget(harness.wrapScaffold(
        FractalMathSummary(module: harness.registry.byId('coupled_logistic_map_lattice'),
          params: const {'r': 3.7, 'coupling': .42}),
        locale: locale,
      ));
      expect(find.textContaining('f(x) = 3.7·x(1−x); c = 0.42'), findsOneWidget);
      expect(find.textContaining(locale.languageCode == 'es'
          ? 'ambos vecinos de la fila anterior' : 'both neighbors from the previous row'), findsOneWidget);
    });

    testWidgets('combined qualifiers, unbound updates and rule tokens ($locale)',
        (tester) async {
      final unbound = buildEscapeTimeModule(
        const EscapeTimeConfig(
          id: 'unbound_halley',
          name: 'Halley',
          shaderAsset: 'shaders/root_finding/halley_gpu.frag',
        ),
      );
      await tester.pumpWidget(
        harness.wrapScaffold(
          SingleChildScrollView(
            child: Column(
              children: [
                FractalMathSummary(
                  module: harness.registry.byId('tricorn'),
                  params: const {'power': 3.5},
                ),
                FractalMathSummary(module: unbound),
                FractalMathSummary(
                  module: harness.registry.byId('langton_ant'),
                  params: const {'rule': 'LRRL'},
                ),
              ],
            ),
          ),
          locale: locale,
        ),
      );
      final spanish = locale.languageCode == 'es';
      const power = 'z(n+1) = conj(z(n))^3.5 + c; z(0) = 0';
      const update =
          "z(n+1) = z - relaxation*2*f*f'/(2*f'^2 - f*f''), f(z) = z^3 - 1";
      expect(
        find.text(spanish
            ? '$power; miembro de una familia de potencias; potencia real con rama seleccionada'
            : '$power; power-family member; branch-selected real power'),
        findsOneWidget,
      );
      expect(
        find.text(spanish
            ? 'Fórmula efectiva no verificada del shader $update; la relajación no está vinculada'
            : 'Unverified effective formula: shader $update; relaxation uniform not bound'),
        findsOneWidget,
      );
      expect(
        find.text(spanish
            ? 'Actualización efectiva no verificada: la relajación no está vinculada'
            : 'Unverified effective update: relaxation uniform is not bound'),
        findsOneWidget,
      );
      expect(
        find.text(spanish
            ? 'Gira según LRRL[k], cambia el color a (k + 1) mod la longitud de la regla y avanza una celda'
            : 'Turn by LRRL[k], set colour to (k + 1) mod rule length, then move one cell'),
        findsOneWidget,
      );
    });

    testWidgets(
        'HUD distinguishes starting name from current edited Julia formula (${locale.languageCode})',
        (tester) async {
      harness.controller
          .selectModule(harness.registry.byId('f0166_chebyshev_julia'));
      await tester.pumpWidget(harness.wrapScaffold(
        const FractalControlsHud(),
        locale: locale,
      ));
      await tester.pumpAndSettle();
      final startingName = locale.languageCode == 'es'
          ? 'Configuración inicial: Chebyshev Julia'
          : 'Starting configuration: Chebyshev Julia';
      expect(find.text(startingName), findsNothing);
      final qualification = locale.languageCode == 'es'
          ? 'Recurrencia revisada en código; configuración inicial con nombre'
          : 'Source-reviewed recurrence; named starting configuration';
      final family = locale.languageCode == 'es'
          ? 'Dinámica compleja'
          : 'Complex dynamics';
      final qualificationText =
          find.byKey(const Key('currentMathematicalQualification'));
      expect(qualificationText, findsNothing);
      expect(find.textContaining(family), findsNothing);
      final formula = find.byKey(const Key('currentMathematicalFormula'));
      expect(formula, findsOneWidget);
      final formulaText = tester.widget<Text>(formula);
      expect(formulaText.data, contains('(-2.0, 0.0)'));
      expect(formulaText.maxLines, 2);
      expect(formulaText.overflow, TextOverflow.ellipsis);
      harness.controller.updateParam('juliaCReal', 0.2);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(formula).data, contains('(0.2, 0.0)'));
      expect(find.text(startingName), findsNothing);

      final details = find.text(locale.languageCode == 'es'
          ? 'Detalles de la fórmula'
          : 'Formula details');
      await tester.ensureVisible(details);
      await tester.tap(details);
      await tester.pumpAndSettle();
      expect(find.text(startingName), findsOneWidget);
      expect(qualificationText, findsOneWidget);
      expect(tester.widget<Text>(qualificationText).data, qualification);
      expect(find.textContaining(family), findsOneWidget);
      expect(formula, findsOneWidget);
      expect(tester.widget<Text>(formula).maxLines, isNull);
      expect(tester.widget<Text>(formula).data, contains('(0.2, 0.0)'));
    });
  }

  testWidgets('Spanish summary localizes family and uncertainty qualification',
      (tester) async {
    await tester.pumpWidget(harness.wrapScaffold(
      FractalMathSummary(module: harness.registry.byId('ammann_beenker')),
      locale: const Locale('es'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Regla / fórmula actual'), findsOneWidget);
    expect(
        find.text('Inspirado en teselados; sustitución exacta no verificada'),
        findsOneWidget);
    expect(find.textContaining('Teselados, sustituciones y sistemas L'),
        findsOneWidget);
    expect(find.textContaining('πk/8'), findsOneWidget);
    expect(find.textContaining('Fórmula no verificada'), findsNothing);
  });

  testWidgets('Spanish summary keeps the unreviewed packing warning',
      (tester) async {
    await tester.pumpWidget(harness.wrapScaffold(
      FractalMathSummary(module: harness.registry.byId('apollonian_gasket')),
      locale: const Locale('es'),
    ));
    await tester.pumpAndSettle();
    expect(
        find.textContaining(
            'este renderizador no se ha revisado matemáticamente'),
        findsOneWidget);
  });

  for (final locale in const [Locale('en'), Locale('es')]) {
    testWidgets(
        'compact Fibonacci legend fits the caption and keeps full semantics (${locale.languageCode})',
        (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(harness.wrapScaffold(
        Center(
          child: SizedBox(
            width: 201,
            height: 106,
            child: Align(
              alignment: Alignment.topLeft,
              child: FractalMathSummary(
                module: harness.registry.byId('fibonacci_complex_julia'),
                compact: true,
              ),
            ),
          ),
        ),
        locale: locale,
      ));
      await tester.pumpAndSettle();
      final legend = find.byKey(const Key('fibonacciComplexLegend'));
      final text = tester.widget<Text>(legend).data!;
      expect(text.length, greaterThan(400));
      expect(tester.getSize(legend).height, lessThanOrEqualTo(42));
      expect(tester.getSemantics(legend).label, text);
      semantics.dispose();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('sine sphere summary exposes edited finite formula in EN and ES',
      (tester) async {
    for (final language in ['en', 'es']) {
      await tester.pumpWidget(harness.wrapScaffold(
        FractalMathSummary(
          module: harness.registry.byId('recursive_sine_sphere'),
          params: const {
            'depth': 2,
            'strength': 0.5,
            'radius': 1.25,
            'phase': 0.4,
            'animate': true,
          },
        ),
        locale: Locale(language),
      ));
      await tester.pumpAndSettle();
      final formula = tester
          .widget<Text>(find.byKey(const Key('currentMathematicalFormula')))
          .data!;
      expect(formula, contains('q(n+1)=q(n)+a*2^-n*sin(2^n*C(q(n))+phase(t))'));
      expect(formula, contains('C(x,y,z)=(y,z,x)'));
      expect(formula, contains('|q(N)|-R=0; N=2, a=0.5, R=1.25, phi=0.4'));
      expect(formula, contains('phase(t)=phi+0.0002*t'));
      expect(find.textContaining('Íñigo Quílez'), findsOneWidget);
      expect(
          find.text(language == 'es'
              ? 'Esfera finita deformada por seno; no es un SDF ni un fractal infinito'
              : 'Finite sine-warped sphere; not an SDF or an infinite fractal'),
          findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('cellular rule view does not claim simulated evolution',
      (tester) async {
    await tester.pumpWidget(harness.wrapScaffold(
      FractalMathSummary(module: harness.registry.byId('life_like_b008_s000')),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Rule-inspired procedural visualization'), findsOneWidget);
    expect(find.textContaining('Life-like B3/S;'), findsOneWidget);
    expect(
        find.textContaining('Procedural rule visualization'), findsOneWidget);
  });
}
