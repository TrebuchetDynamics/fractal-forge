import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';

/// Opens the formula and limits sheet, using [params] instead of the module's
/// defaults when the caller supplies the current viewer parameters.
Future<void> showFractalMathDetails(
  BuildContext context, {
  required FractalModule module,
  required String category,
  required String catalogId,
  Map<String, dynamic>? params,
}) =>
    showAppBottomSheet<void>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AppSheetScaffold(
          maxHeightFactor: 0.8,
          icon: Icons.info_outline_rounded,
          title: l10n.catalogMathDetails,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FractalMathSummary(
                module: module,
                category: category,
                params: params,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.catalogApproximatePreview,
                  style: AppTypography.bodySmall),
              const SizedBox(height: AppSpacing.md),
              Text(catalogId,
                  textDirection: TextDirection.ltr, style: AppTypography.labelSmall),
            ],
          ),
        );
      },
    );

/// These exact source labels are also catalog grouping keys. Never rewrite
/// substrings in an unknown label or in a shader expression.
String mathematicalLabel(BuildContext context, String value) {
  final l10n = AppLocalizations.of(context)!;
  return switch (value) {
    'Inspired; not an exotic sphere. Not escaped within N is not proven boundedness; orbit of 0 only, not complete connectedness locus' => l10n.mathMilnorLimits,
    'Translated-triangle union' => l10n.mathTriangleUnion,
    'Finite approximation; not a zero-area set or continuous needle motion' => l10n.mathPerronLimits,
    'Finite construction, not an infinite fractal.' => l10n.mathFiniteConstruction,
    'Only a finite sample of one orbit is shown.' => l10n.mathOrbitSample,
    'Neighboring circles are separated, not tangent.' => l10n.mathSeparatedCircles,
    'Each pixel starts a finite orbit. The image does not show the full attractor.' =>
      l10n.mathPixelOrbitLimits,
    'The image projects six short numerical trajectories onto a plane.' =>
      l10n.mathAizawaLimits,
    'Ray marching' => l10n.mathRayMarching,
    'Ray marching uses a distance estimate with a fixed iteration limit.' =>
      l10n.mathRayMarchingLimits,
    '3D implicit surface' => l10n.mathImplicitSurface,
    'Conservative level-set intersection' => l10n.mathLevelSetIntersection,
    'Finite sine-warped sphere; not an SDF or an infinite fractal' => l10n.mathSineSphereLimits,
    "Inspired by Íñigo Quílez's domain warping" => l10n.mathDomainWarping,
    'Number Walls' => l10n.mathNumberWalls,
    'Finite field' => l10n.mathFiniteField,
    '256 sites on a ring, up to 160 generations. Each site uses both neighbors from the previous row.' => l10n.mathLatticeLimits,
    'Discrete field' => l10n.mathDiscreteField,
    'Compare 256 points after 100 steps from the origin. A lit cell marks two visits within the threshold.' => l10n.mathHenonRecurrence,
    'Exact Toeplitz determinants' => l10n.mathToeplitzDeterminants,
    'Self-similarity depends on sequence and modulus' => l10n.mathWallSimilarity,
    'Sequence variants of one number wall' => l10n.mathWallVariants,
    'Complex dynamics' => l10n.mathComplexDynamics,
    'Root finding' => l10n.mathRootFinding,
    'IFS and geometric constructions' => l10n.mathGeometricConstructions,
    'Maps, flows and attractors' => l10n.mathMapsAndFlows,
    'Tilings, substitutions and L-systems' => l10n.mathTilings,
    'Cellular automata and growth' => l10n.mathAutomata,
    'Fields, spectra and scientific visualization' => l10n.mathScientificFields,
    'Procedural and artistic systems' => l10n.mathArtisticSystems,
    '3D surfaces and volumes' => l10n.mathSurfacesAndVolumes3d,
    'Unclassified' => l10n.mathUnclassified,
    'Source-reviewed recurrence' => l10n.mathReviewedRecurrence,
    'Named configuration' => l10n.mathNamedConfiguration,
    'Unverified identity' => l10n.mathUnverifiedIdentity,
    'Formula not reviewed' => l10n.mathFormulaNotReviewed,
    'Tiling-inspired visualization' => l10n.mathInspiredTiling,
    'Packing-inspired construction' => l10n.mathInspiredPacking,
    'Parameter configuration' => l10n.mathParameters,
    'Exponent-family member' => l10n.mathExponentFamily,
    'Coloring variant' => l10n.mathColoringVariant,
    'Coloring/measurement variant' => l10n.mathMeasurementVariant,
    'Related method' => l10n.mathRelatedMethod,
    'Different recurrence' => l10n.mathDifferentRecurrence,
    'Parameter plane' => l10n.mathParameterPlane,
    'Dynamical plane' => l10n.mathDynamicalPlane,
    'Root basins' => l10n.mathRootBasins,
    'Escape/boundedness view' => l10n.mathEscapeView,
    '2D slice' => l10n.mathSlice2d,
    '3D volume' => l10n.mathVolume3d,
    'Complex' => l10n.mathComplex,
    'Real' => l10n.mathReal,
    'Random walkers stick to neighboring faces on a finite lattice.' =>
      l10n.mathDla3d,
    'Finite resolution. Ray samples can miss details thinner than one step.' =>
      l10n.mathCubicQuaternionLimits,
    'At each level at most one base-three digit may be 1. Every slice keeps the corners. Reset the view if it looks empty.' =>
      l10n.mathMengerSection,
    'Quaternion' => l10n.mathQuaternion,
    'Bicomplex' => l10n.mathBicomplex,
    'Unverified' => l10n.mathUnverified,
    'Stretch and stack on the half-open unit square' => l10n.mathBakerLimits,
    'Discrete' => l10n.mathDiscrete,
    '2D view' => l10n.mathView2d,
    '3D view' => l10n.mathView3d,
    'Source-reviewed recurrence; named starting configuration' => l10n.mathReviewedConfiguration,
    'Source-reviewed recurrence; numerical regularization may apply' => l10n.mathNumericalRegularization,
    'Source-reviewed update; color does not prove convergence' => l10n.mathConvergenceCaution,
    'Unverified effective update: relaxation uniform is not bound' => l10n.mathUnboundUpdate,
    'Tiling-inspired; exact substitution tiling unverified' => l10n.mathTilingLimits,
    'Packing-inspired; canonical tangency unverified' => l10n.mathPackingLimits,
    'Only rules 90 and 150 use closed forms. Other rules evolve from one live cell for a finite number of rows.' =>
      l10n.mathElementaryLimits,
    'Evolution from one live cell, limited to 500 rows.' =>
      l10n.mathRuleTexture,
    'Rule-inspired procedural visualization' => l10n.mathInspiredRule,
    'Procedural rule view' => l10n.mathRuleView,
    'Procedural rule visualization' => l10n.mathRuleVisualization,
    'Steffensen’s method' => l10n.mathSteffensen,
    'Finite zeta approximation; color does not prove convergence' =>
      l10n.mathZetaNewtonLimits,
    'Nearest-root basin coloring' => l10n.mathNearestRoot,
    'Escape/boundedness of initial conditions, not orbit density' => l10n.mathInitialConditions,
    '2D time-varying slice of 4D state' => l10n.mathTimeSlice,
    'Escape-time' => l10n.mathEscapeTime,
    'Orbit-trap coloring' => l10n.mathOrbitTrap,
    'Householder correction' => l10n.mathHouseholder,
    'No verified relationship' => l10n.mathNoRelationship,
    'Parameter configuration of quadratic Julia' => l10n.mathJuliaParameters,
    'Exponent-family member; not necessarily polynomial' => l10n.mathExponentLimits,
    'Different recurrence: memory term, not Julia coloring' => l10n.mathPhoenixMemory,
    'Coloring/measurement variant of quadratic Mandelbrot' => l10n.mathMandelbrotColoring,
    'Different recurrence: conjugate before powering' => l10n.mathConjugatePower,
    'Different recurrence: componentwise absolute value before powering' => l10n.mathAbsolutePower,
    'Rule configuration; procedural visualization, not verified CA evolution' => l10n.mathProceduralRule,
    'Related root-finding methods; not aliases' => l10n.mathRootMethods,
    'Related aperiodic tilings; not aliases' => l10n.mathAperiodicTilings,
    'Related inversive constructions, different dimension; slice/projection unverified' => l10n.mathInversiveConstructions,
    'Underlying algebra differs from rendered dimension' => l10n.mathAlgebraDimension,
    'Related method in a different algebra; not a complex alias' => l10n.mathDifferentAlgebra,
    'Unverified formula: this renderer has not been mathematically reviewed' => l10n.mathUnverifiedFormula,
    'Performance Fractals' => l10n.mathPerformance,
    'Rotatable 3D orbit' => l10n.mathProjectionCamera,
    'Finite 3D orbit projected to x-z' => l10n.mathProjectionXZ,
    'Finite 3D orbit projected to an orthonormal oblique plane' => l10n.mathProjectionOblique,
    'Fixed-step RK4 trajectory' => l10n.mathFixedStep,
    'Finite numerical approximation (seed, step size, burn-in and sample count are saved); legacy views retain the prior portrait' => l10n.mathTrajectoryLimits,
    'Number Theory' => l10n.mathNumberTheory,
    'Domain colouring' => l10n.mathDomainColoring,
    'Borwein accelerated eta series with functional equation' => l10n.mathBorwein,
    'Numerical ζ for −10 ≤ Re(s) ≤ 10 and |Im(s)| ≤ 50. Colours meet at zeros: the trivial zeros lie at negative even integers on the real axis. The non-trivial zeros shown on Re(s) = ½ illustrate the Riemann hypothesis; this is not a proof.' => l10n.mathZetaLimits,
    'Square grid' => l10n.mathSquareGrid,
    'Exact multicolour ant walk' => l10n.mathAntWalk,
    'Finite walk on a bounded grid' => l10n.mathAntLimits,
    'Turn-rule variants of one ant' => l10n.mathAntRules,
    'Integers' => l10n.mathIntegers,
    'Square spiral of integers' => l10n.mathSquareSpiral,
    'Ulam prime spiral' => l10n.mathUlam,
    'Prime distribution on a finite square spiral, not a self-similar fractal' => l10n.mathUlamLimits,
    'Archimedean spiral of integers' => l10n.mathArchimedeanSpiral,
    'Sacks number spiral' => l10n.mathSacks,
    'Prime distribution on a finite spiral, not a self-similar fractal' => l10n.mathSacksLimits,
    'Semicircles on the number line' => l10n.mathNumberLine,
    'Arc diagram of OEIS A005132' => l10n.mathRecaman,
    'Finite integer-sequence diagram, not a self-similar fractal' => l10n.mathRecamanLimits,
    _ => value,
  };
}

class FractalMathSummary extends StatelessWidget {
  const FractalMathSummary({
    super.key,
    required this.module,
    this.category,
    this.params,
    this.compact = false,
    this.collapsible = false,
  });

  final FractalModule module;
  final String? category;
  final Map<String, dynamic>? params;
  final bool compact;
  final bool collapsible;

  @override
  Widget build(BuildContext context) {
    if (module.id == 'sle_trace') {
      return Text(
        AppLocalizations.of(context)!.sleDescription,
        maxLines: compact ? 2 : null,
        overflow: compact ? TextOverflow.ellipsis : null,
        style: AppTypography.labelSmall,
      );
    }
    if (module.id == 'fk_random_cluster') {
      return Text(
        AppLocalizations.of(context)!.fkDescription,
        maxLines: compact ? 2 : null,
        overflow: compact ? TextOverflow.ellipsis : null,
        style: AppTypography.labelSmall,
      );
    }
    if (module.id == 'self_similar_measure') {
      return Text(
        AppLocalizations.of(context)!.measureDescription,
        maxLines: compact ? 2 : null,
        overflow: compact ? TextOverflow.ellipsis : null,
        style: AppTypography.labelSmall,
      );
    }
    if (module.id == 'poisson_voronoi_crossing') {
      return Text(
        AppLocalizations.of(context)!.vorDescription,
        maxLines: compact ? 2 : null,
        overflow: compact ? TextOverflow.ellipsis : null,
        style: AppTypography.labelSmall,
      );
    }
    if (module.id == 'uniform_spanning_tree') {
      return Text(
        AppLocalizations.of(context)!.treeDescription,
        maxLines: compact ? 2 : null,
        overflow: compact ? TextOverflow.ellipsis : null,
        style: AppTypography.labelSmall,
      );
    }
    if (module.id == 'double_dimer') {
      return Text(
        AppLocalizations.of(context)!.dimerDescription,
        maxLines: compact ? 2 : null,
        overflow: compact ? TextOverflow.ellipsis : null,
        style: AppTypography.labelSmall,
      );
    }
    if (module.id == 'fibonacci_complex_julia') {
      // Bound the catalog caption visually, retaining the complete legend in
      // Text's semantics and in the unabridged viewer details.
      final legend = Text(AppLocalizations.of(context)!.fibonacciComplexLegend,
          key: const Key('fibonacciComplexLegend'),
          maxLines: compact ? 3 : null,
          overflow: compact ? TextOverflow.ellipsis : null,
          style: compact
              ? AppTypography.labelSmall.copyWith(fontSize: 11, height: 1.25)
              : collapsible
                  ? AppTypography.labelSmall.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 12,
                      height: 1.25,
                    )
                  : AppTypography.labelSmall);
      if (collapsible && !compact) {
        return _MathDisclosure(
          formula: 'H_c(z,w) = (zw+c,z); (z,w) = (p,p)',
          qualification: AppLocalizations.of(context)!.mathFibonacciStatus,
          details: [legend],
        );
      }
      return legend;
    }
    final math = FractalMathematics.forModule(module, category: category);
    final l10n = AppLocalizations.of(context)!;
    final formula = math.describeFormula(
      l10n,
      params ?? module.defaultPreset.params,
    );
    // Bouali's disclosed P0 equations describe the default, not Classic.
    final showCurrentRule = module.id != 'bouali' && module.id != 'f0077_bouali_attractor';
    final qualification = mathematicalLabel(context, math.qualification);
    final style = AppTypography.labelSmall.copyWith(
      color: AppColors.textSecondary,
      fontSize: compact ? 11 : 12,
      height: 1.25,
    );
    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(formula.text,
              textDirection: TextDirection.ltr,
              maxLines: 2, overflow: TextOverflow.ellipsis, style: style),
          Text(qualification,
              maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
        ],
      );
    }
    if (collapsible) {
      final colors = Theme.of(context).colorScheme;
      final readableStyle = style.copyWith(color: colors.onSurface);
      return _MathDisclosure(
        showCurrentRule: showCurrentRule,
        formula: formula.text,
        qualification: qualification,
        // A formula can itself be the warning (unknown source or unbound
        // relaxation). Such warnings must not be visually abbreviated.
        abbreviateFormula: !formula.warning,
        details: [
          Text(
            l10n.mathStartingName(module.displayName(l10n)),
            style: readableStyle,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            [math.family, math.algebra, math.view, math.method]
                .where((value) => value.isNotEmpty)
                .map((value) => mathematicalLabel(context, value))
                .join(' · '),
            style: readableStyle,
          ),
          if (math.relationship != 'No verified relationship')
            Text(mathematicalLabel(context, math.relationship),
                style: readableStyle),
        ],
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.mathStartingName(module.displayName(l10n)),
            style: style,
          ),
          const SizedBox(height: AppSpacing.xs),
          if (showCurrentRule) Text(
            l10n.mathCurrentRule,
            style:
                AppTypography.labelSmall.copyWith(color: AppColors.textPrimary),
          ),
          Text(formula.text,
              textDirection: TextDirection.ltr,
              key: const Key('currentMathematicalFormula'), style: style),
          Text(
            [math.family, math.algebra, math.view, math.method]
                .where((value) => value.isNotEmpty)
                .map((value) => mathematicalLabel(context, value))
                .join(' · '),
            style: style,
          ),
          Text(qualification, style: style),
          if (math.relationship != 'No verified relationship')
            Text(mathematicalLabel(context, math.relationship), style: style),
        ],
      ),
    );
  }
}

/// The live formula remains accessible in full even when its visual preview is
/// bounded. Qualifications are never ellipsized; expanding reveals the complete
/// formula in place, without a duplicate announcement or stale parameter copy.
class _MathDisclosure extends StatefulWidget {
  const _MathDisclosure({
    required this.formula,
    required this.qualification,
    required this.details,
    this.showCurrentRule = true,
    this.abbreviateFormula = true,
  });

  final String formula;
  final String qualification;
  final List<Widget> details;
  final bool showCurrentRule;
  final bool abbreviateFormula;

  @override
  State<_MathDisclosure> createState() => _MathDisclosureState();
}

class _MathDisclosureState extends State<_MathDisclosure> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = AppTypography.labelSmall
        .copyWith(color: colors.onSurface, fontSize: 12, height: 1.25);
    final abbreviate = widget.abbreviateFormula && !_expanded;
    return Material(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.showCurrentRule)
              Text(AppLocalizations.of(context)!.mathCurrentRule, style: style),
            Text(widget.formula,
                textDirection: TextDirection.ltr,
                key: const Key('currentMathematicalFormula'),
                maxLines: abbreviate ? 2 : null,
                overflow: abbreviate ? TextOverflow.ellipsis : null,
                style: style),
            const SizedBox(height: AppSpacing.xs),
            ExpansionTile(
              title: Text(AppLocalizations.of(context)!.viewerFormulaDetails,
                  style: style),
              onExpansionChanged: (value) => setState(() => _expanded = value),
              backgroundColor: colors.surface,
              collapsedBackgroundColor: colors.surface,
              textColor: colors.onSurface,
              collapsedTextColor: colors.onSurface,
              iconColor: colors.onSurface,
              collapsedIconColor: colors.onSurface,
              tilePadding: EdgeInsets.zero,
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.qualification,
                    key: const Key('currentMathematicalQualification'),
                    style: style.copyWith(color: colors.onSurfaceVariant)),
                ...widget.details,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
