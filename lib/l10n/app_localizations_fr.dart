// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Milnor — Orbite inspirée de Brieskorn';

  @override
  String get milnorGpuOnly =>
      'Cette orbite inspirée de Brieskorn nécessite un rendu par shader. L’affichage sur processeur (CPU) n’est pas pris en charge. Aucune image de remplacement n’est affichée.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'Zoom maximal pour cette fractale';

  @override
  String get catalogOption3Fold => 'Symétrie d’ordre 3';

  @override
  String get catalogOption6Fold => 'Symétrie d’ordre 6';

  @override
  String get catalogOptionBilateral => 'Bilatérale';

  @override
  String get catalogOptionBlueYellowOpponent => 'Opposition bleu-jaune';

  @override
  String get catalogOptionClassicBubbles => 'Bulles classiques';

  @override
  String get catalogOptionCrystalline => 'Cristalline';

  @override
  String get catalogOptionCube => 'Cube';

  @override
  String get catalogOptionCubicVoids => 'Cavités cubiques';

  @override
  String get catalogOptionCubicZZz => 'Cubique z(zz)';

  @override
  String get catalogOptionCubicZzZ => 'Cubique (zz)z';

  @override
  String get catalogOptionCustom => 'Personnalisé';

  @override
  String get catalogOptionDensity => 'Densité';

  @override
  String get catalogOptionHighContrastMono => 'Monochrome à fort contraste';

  @override
  String get catalogOptionHorseshoe => 'Fer à cheval';

  @override
  String get catalogOptionLazySusan => 'Plateau tournant';

  @override
  String get catalogParamRateSequence => 'Suite des taux';

  @override
  String get catalogParamRateC => 'Taux C';

  @override
  String get lyapunovGpuOnly =>
      'Cette suite de Lyapunov est indisponible sur CPU. Passez au GPU.';

  @override
  String get lazySusanGpuOnly =>
      'Le plateau tournant nécessite le GPU. Passez au GPU ou sélectionnez une autre variation.';

  @override
  String get catalogOptionHydrogenBlue => 'Bleu hydrogène';

  @override
  String get catalogOptionLinear => 'Linéaire';

  @override
  String get catalogOptionMagmaCore => 'Cœur de magma';

  @override
  String get catalogOptionNone => 'Aucun';

  @override
  String get catalogOptionOctahedron => 'Octaèdre';

  @override
  String get catalogOptionOrganic => 'Organique';

  @override
  String get catalogOptionPearlDrift => 'Dérive nacrée';

  @override
  String get catalogOptionQuadratic => 'Quadratique';

  @override
  String get catalogOptionQuadraticJulia => 'Julia quadratique';

  @override
  String get catalogOptionSinusoidal => 'Sinusoïdale';

  @override
  String get catalogOptionSpectral => 'Spectrale';

  @override
  String get catalogOptionSphere => 'Sphère';

  @override
  String get catalogOptionSpherical => 'Sphérique';

  @override
  String get catalogOptionSpiral => 'Spirale';

  @override
  String get catalogOptionSwirl => 'Tourbillon';

  @override
  String get catalogOptionTetrahedral => 'Tétraédrique';

  @override
  String get catalogOptionTorus => 'Tore';

  @override
  String get catalogOptionViridisDepth => 'Profondeur Viridis';

  @override
  String get catalogOptionWarmCoolRelief => 'Relief chaud-froid';

  @override
  String get catalogParamAImag => 'a (partie imaginaire)';

  @override
  String get catalogParamAReal => 'a (partie réelle)';

  @override
  String get catalogParamAdvection => 'Advection';

  @override
  String get catalogParamAffineScale => 'Échelle affine';

  @override
  String get catalogParamAffineWeight => 'Poids affine';

  @override
  String get catalogParamAlpha => 'Alpha';

  @override
  String get catalogParamAlphaWeight => 'Poids alpha';

  @override
  String get catalogParamAngularRepeats => 'Répétitions angulaires';

  @override
  String get catalogParamArchesPerSpan => 'Arches par travée';

  @override
  String get catalogParamAutomatonMode => 'Mode de l’automate';

  @override
  String get catalogParamBImag => 'b (partie imaginaire)';

  @override
  String get catalogParamBReal => 'b (partie réelle)';

  @override
  String get catalogParamBarThickness => 'Épaisseur des barres';

  @override
  String get catalogParamBaseFrequency => 'Fréquence de base';

  @override
  String get catalogParamBasinCount => 'Nombre de bassins';

  @override
  String get catalogParamBetaWeight => 'Poids bêta';

  @override
  String get catalogParamBirthMask => 'Masque de naissance';

  @override
  String get catalogParamBranchAngle => 'Angle des branches';

  @override
  String get catalogParamBranchDensity => 'Densité des branches';

  @override
  String get catalogParamBranchPoint => 'Point de branchement';

  @override
  String get catalogParamBranchRatio => 'Rapport des branches';

  @override
  String get catalogParamBranchScale => 'Échelle des branches';

  @override
  String get catalogParamBranchSpread => 'Écartement des branches';

  @override
  String get catalogParamBulbPower => 'Puissance du bulbe';

  @override
  String get catalogParamC2Imag => 'Partie imaginaire de C2';

  @override
  String get catalogParamC2Real => 'Partie réelle de C2';

  @override
  String get catalogParamCImag => 'Partie imaginaire de C';

  @override
  String get catalogParamCImagLabel => 'Partie imaginaire de C';

  @override
  String get catalogParamCReal => 'Partie réelle de C';

  @override
  String get catalogParamCRealLabel => 'Partie réelle de C';

  @override
  String get catalogParamCanopySpread => 'Envergure de la canopée';

  @override
  String get catalogParamCellJitter => 'Fluctuation des cellules';

  @override
  String get catalogParamCellScale => 'Échelle des cellules';

  @override
  String get catalogParamCellsPerUnit => 'Cellules par unité';

  @override
  String get catalogParamChamberGrowth => 'Croissance des chambres';

  @override
  String get catalogParamChildDivisor => 'Diviseur des sous-éléments';

  @override
  String get catalogParamChildRatio => 'Rapport des sous-éléments';

  @override
  String get catalogParamChildScale => 'Échelle des sous-éléments';

  @override
  String get catalogParamChirpPeriod => 'Période du balayage de fréquence';

  @override
  String get catalogParamCircleRadius => 'Rayon du cercle';

  @override
  String get catalogParamCircles => 'Cercles';

  @override
  String get catalogParamCoefficientDecay => 'Décroissance des coefficients';

  @override
  String get catalogParamColorCount => 'Nombre de couleurs';

  @override
  String get catalogParamColorMode => 'Mode de couleur';

  @override
  String get catalogParamColorSpeed => 'Vitesse des couleurs';

  @override
  String get catalogParamColourCycle => 'Cycle des couleurs';

  @override
  String get catalogParamComplexity => 'Complexité';

  @override
  String get catalogParamConformalWarp => 'Déformation conforme';

  @override
  String get catalogParamConstant => 'Constante';

  @override
  String get catalogParamConstantImag => 'Partie imaginaire de la constante';

  @override
  String get catalogParamConstantReal => 'Partie réelle de la constante';

  @override
  String get catalogParamControlSeed => 'Graine de contrôle';

  @override
  String get catalogParamCoupling => 'Couplage';

  @override
  String get catalogParamCriticalOrbitMode => 'Mode de l’orbite critique';

  @override
  String get catalogParamCriticalPerturbation => 'Perturbation critique';

  @override
  String get catalogParamCriticalPointIm =>
      'Partie imaginaire du point critique';

  @override
  String get catalogParamCriticalPointRe => 'Partie réelle du point critique';

  @override
  String get catalogParamCurvature => 'Courbure';

  @override
  String get catalogParamCurveMode => 'Mode de courbe';

  @override
  String get catalogParamCutRadius => 'Rayon de coupe';

  @override
  String get catalogParamDamping => 'Amortissement';

  @override
  String get catalogParamDeformMode => 'Mode de déformation';

  @override
  String get catalogParamDegree => 'Degré';

  @override
  String get catalogParamDensityGain => 'Gain de densité';

  @override
  String get catalogParamDepth => 'Profondeur';

  @override
  String get catalogParamDiffractionMode => 'Mode de diffraction';

  @override
  String get catalogParamDiffusionU => 'Diffusion de U';

  @override
  String get catalogParamDiffusionV => 'Diffusion de V';

  @override
  String get catalogParamDigitBase => 'Base de numération';

  @override
  String get catalogParamDiscSize => 'Taille du disque';

  @override
  String get catalogParamDiscView => 'Vue du disque';

  @override
  String get catalogParamDiskTilt => 'Inclinaison du disque';

  @override
  String get catalogParamDispersion => 'Dispersion';

  @override
  String get catalogParamDivergenceAngle => 'Angle de divergence';

  @override
  String get catalogParamDomainWarp => 'Déformation du domaine';

  @override
  String get catalogParamDrosteScale => 'Échelle de Droste';

  @override
  String get catalogParamDualCoupling => 'Couplage double';

  @override
  String get catalogParamEchoScale => 'Échelle de l’écho';

  @override
  String get catalogParamEdgeFraction => 'Fraction de l’arête';

  @override
  String get catalogParamEdgeWeight => 'Poids des arêtes';

  @override
  String get catalogParamEpsilon => 'Epsilon';

  @override
  String get catalogParamEquipotentialBands => 'Bandes équipotentielles';

  @override
  String get catalogParamExponentBase => 'Base de la puissance';

  @override
  String get catalogParamExponentN1 => 'Exposant n1';

  @override
  String get catalogParamExponentN2 => 'Exposant n2';

  @override
  String get catalogParamFamilyMix => 'Mélange de familles';

  @override
  String get catalogParamFeedRate => 'Taux d’apport';

  @override
  String get catalogParamFiberWinding => 'Enroulement des fibres';

  @override
  String get catalogParamFieldMode => 'Mode de champ';

  @override
  String get catalogParamFiligree => 'Filigrane';

  @override
  String get catalogParamFlowStrength => 'Intensité du flux';

  @override
  String get catalogParamFoldAxis => 'Axe de pliage';

  @override
  String get catalogParamFoldLimit => 'Limite de pliage';

  @override
  String get catalogParamFoldRotation => 'Rotation du pliage';

  @override
  String get catalogParamFoldScale => 'Échelle de pliage';

  @override
  String get catalogParamFolding => 'Pliage';

  @override
  String get catalogParamFoldingVariant => 'Variante de pliage';

  @override
  String get catalogParamFractalFormula => 'Formule fractale';

  @override
  String get catalogParamFriction => 'Frottement';

  @override
  String get catalogParamGammaWeight => 'Poids gamma';

  @override
  String get catalogParamGeneratorCount => 'Nombre de générateurs';

  @override
  String get catalogParamGraphThickness => 'Épaisseur du tracé';

  @override
  String get catalogParamGratingAperture => 'Ouverture du réseau';

  @override
  String get catalogParamGrowthCenter => 'Centre de croissance';

  @override
  String get catalogParamGrowthSpeed => 'Vitesse de croissance';

  @override
  String get catalogParamGrowthWidth => 'Largeur de croissance';

  @override
  String get catalogParamHamiltonianEnergy => 'Énergie hamiltonienne';

  @override
  String get catalogParamInnerScale => 'Échelle interne';

  @override
  String get catalogParamIntegrationStep => 'Pas d’intégration';

  @override
  String get catalogParamIntermittency => 'Intermittence';

  @override
  String get catalogParamInversionRadius => 'Rayon d’inversion';

  @override
  String get catalogParamInvolutionA => 'Involution a';

  @override
  String get catalogParamIterationScheme => 'Schéma d’itération';

  @override
  String get catalogParamJuliaCIm => 'Julia : Im(c)';

  @override
  String get catalogParamJuliaCImaginary => 'Julia : partie imaginaire de c';

  @override
  String get catalogParamJuliaCRe => 'Julia : Re(c)';

  @override
  String get catalogParamJuliaCReal => 'Julia : partie réelle de c';

  @override
  String get catalogParamJuliaImag => 'Julia : partie imaginaire';

  @override
  String get catalogParamJuliaMode => 'Mode Julia';

  @override
  String get catalogParamJuliaReal => 'Julia : partie réelle';

  @override
  String get catalogParamJumpRatio => 'Rapport de saut';

  @override
  String get catalogParamJumpiness => 'Amplitude des sauts';

  @override
  String get catalogParamKeepProbability => 'Probabilité de conservation';

  @override
  String get catalogParamKernelRadius => 'Rayon du noyau';

  @override
  String get catalogParamKeyframePhase => 'Phase de l’image clé';

  @override
  String get catalogParamKillRate => 'Taux d’élimination';

  @override
  String get catalogParamKnotTurns => 'Tours du nœud';

  @override
  String get catalogParamLacunarity => 'Lacunarité';

  @override
  String get catalogParamLambdaIm => 'Partie imaginaire de lambda';

  @override
  String get catalogParamLambdaRe => 'Partie réelle de lambda';

  @override
  String get catalogParamLatticeDensity => 'Densité du réseau';

  @override
  String get catalogParamLatticeMode => 'Mode de réseau';

  @override
  String get catalogParamLatticeScale => 'Échelle du réseau';

  @override
  String get catalogParamLensMass => 'Masse de la lentille';

  @override
  String get catalogParamLineThickness => 'Épaisseur des lignes';

  @override
  String get catalogParamLineWeight => 'Graisse du trait';

  @override
  String get catalogParamLoxodromicTwist => 'Torsion loxodromique';

  @override
  String get catalogParamMapVariant => 'Variante de l’application';

  @override
  String get catalogParamMinEscapeIterations =>
      'Itérations min. avant échappement';

  @override
  String get catalogParamMirrorFolds => 'Plis en miroir';

  @override
  String get catalogParamMobiusP => 'Möbius : p';

  @override
  String get catalogParamMobiusQ => 'Möbius : q';

  @override
  String get catalogParamMobiusR => 'Möbius : r';

  @override
  String get catalogParamMobiusS => 'Möbius : s';

  @override
  String get catalogParamMode => 'Mode';

  @override
  String get catalogParamModulus => 'Module';

  @override
  String get catalogParamModulusK => 'Module k';

  @override
  String get catalogParamMomentumKickL =>
      'Impulsion sur la quantité de mouvement L';

  @override
  String get catalogParamMortality => 'Mortalité';

  @override
  String get catalogParamMosaicMode => 'Mode mosaïque';

  @override
  String get catalogParamMotifIdentityFixed => 'Identité du motif (fixe)';

  @override
  String get catalogParamMotionRate => 'Vitesse du mouvement';

  @override
  String get catalogParamMultiplier => 'Multiplicateur';

  @override
  String get catalogParamNesting => 'Imbrication';

  @override
  String get catalogParamNewtonDamping => 'Amortissement de Newton';

  @override
  String get catalogParamNodalSharpness => 'Netteté des nœuds';

  @override
  String get catalogParamNomeQ => 'Nome elliptique q';

  @override
  String get catalogParamOffsetImag => 'Partie imaginaire du décalage';

  @override
  String get catalogParamOffsetReal => 'Partie réelle du décalage';

  @override
  String get catalogParamOrbitDwell => 'Temps de séjour de l’orbite';

  @override
  String get catalogParamOrbitSeedIm => 'Orbite initiale : partie imaginaire';

  @override
  String get catalogParamOrbitSeedRe => 'Orbite initiale : partie réelle';

  @override
  String get catalogParamOrbitalScale => 'Échelle orbitale';

  @override
  String get catalogParamOrder => 'Ordre';

  @override
  String get catalogParamOrderNu => 'Ordre (nu)';

  @override
  String get catalogParamOuterNoise => 'Bruit externe';

  @override
  String get catalogParamPackingScale => 'Échelle de l’empilement';

  @override
  String get catalogParamPaletteShift => 'Décalage de palette';

  @override
  String get catalogParamPathMode => 'Mode de tracé';

  @override
  String get catalogParamPatternScale => 'Échelle du motif';

  @override
  String get catalogParamPearlRadius => 'Rayon des perles';

  @override
  String get catalogParamPetalCount => 'Nombre de pétales';

  @override
  String get catalogParamPhase => 'Phase';

  @override
  String get catalogParamPhoenixCImaginary =>
      'Phoenix : partie imaginaire de c';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix : partie réelle de c';

  @override
  String get catalogParamPhoenixDegree => 'Degré de Phoenix';

  @override
  String get catalogParamPhoenixFeedback => 'Rétroaction de Phoenix';

  @override
  String get catalogParamPlaneAngleA => 'Angle du plan A';

  @override
  String get catalogParamPlaneAngleB => 'Angle du plan B';

  @override
  String get catalogParamPlantDiffusion => 'Diffusion des plantes';

  @override
  String get catalogParamPoints => 'Points';

  @override
  String get catalogParamPolygonSides => 'Côtés du polygone';

  @override
  String get catalogParamPolygonSidesP => 'Côtés du polygone p';

  @override
  String get catalogParamPolygonSpread => 'Étalement des polygones';

  @override
  String get catalogParamPolygonsPerVertexQ => 'Polygones par sommet q';

  @override
  String get catalogParamPolylogOrder => 'Ordre du polylogarithme';

  @override
  String get catalogParamPolynomial => 'Polynôme';

  @override
  String get catalogParamPolynomialDegree => 'Degré du polynôme';

  @override
  String get catalogParamPolynomialOrder => 'Ordre du polynôme';

  @override
  String get catalogParamPositionKickK => 'Impulsion sur la position K';

  @override
  String get catalogParamPowerD => 'Puissance (d)';

  @override
  String get catalogParamPowerM => 'Puissance m';

  @override
  String get catalogParamPowerN => 'Puissance n';

  @override
  String get catalogParamPredation => 'Prédation';

  @override
  String get catalogParamPredatorDeath => 'Mortalité des prédateurs';

  @override
  String get catalogParamPredatorDiffusion => 'Diffusion des prédateurs';

  @override
  String get catalogParamPresetScale => 'Échelle du préréglage';

  @override
  String get catalogParamPreyDiffusion => 'Diffusion des proies';

  @override
  String get catalogParamPreyGrowth => 'Croissance des proies';

  @override
  String get catalogParamPrimeP => 'Nombre premier p';

  @override
  String get catalogParamQDeformation => 'Déformation q';

  @override
  String get catalogParamQuasiFuchsianBend => 'Courbure quasi fuchsienne';

  @override
  String get catalogParamQuasiperiodicForcing => 'Forçage quasi périodique';

  @override
  String get catalogParamRadialRepeats => 'Répétitions radiales';

  @override
  String get catalogParamRadialSymmetry => 'Symétrie radiale';

  @override
  String get catalogParamRadiusRatio => 'Rapport des rayons';

  @override
  String get catalogParamRainfall => 'Précipitations';

  @override
  String get catalogParamRandomSeed => 'Graine aléatoire';

  @override
  String get catalogParamRayDensity => 'Densité des rayons';

  @override
  String get catalogParamRaySteps => 'Pas par rayon';

  @override
  String get catalogParamRecursiveDetail => 'Détail récursif';

  @override
  String get catalogParamRefractoryPeriod => 'Période réfractaire';

  @override
  String get catalogParamRelaxation => 'Relaxation';

  @override
  String get catalogParamResonanceMode => 'Mode de résonance';

  @override
  String get catalogParamRiddleScale => 'Échelle du criblage';

  @override
  String get catalogParamRidgeMix => 'Mélange des crêtes';

  @override
  String get catalogParamRingCount => 'Nombre d’anneaux';

  @override
  String get catalogParamRingRadius => 'Rayon de l’anneau';

  @override
  String get catalogParamRingsPerRing => 'Anneaux par anneau';

  @override
  String get catalogParamRotationPhase => 'Phase de rotation';

  @override
  String get catalogParamRotationRate => 'Vitesse de rotation';

  @override
  String get catalogParamRotationTurns => 'Rotation (tours)';

  @override
  String get catalogParamRoughness => 'Rugosité';

  @override
  String get catalogParamRule => 'Règle';

  @override
  String get catalogParamSampleRadius => 'Rayon d’échantillonnage';

  @override
  String get catalogParamSamples => 'Échantillons';

  @override
  String get catalogParamScale => 'Échelle';

  @override
  String get catalogParamSectionRoll => 'Roulis de la coupe';

  @override
  String get catalogParamSeed => 'Graine';

  @override
  String get catalogParamSeedImaginary => 'Partie imaginaire de la graine';

  @override
  String get catalogParamSeedReal => 'Partie réelle de la graine';

  @override
  String get catalogParamSeedSize => 'Taille de la graine';

  @override
  String get catalogParamSeeds => 'Graines';

  @override
  String get catalogParamSeriesTerms => 'Termes de la série';

  @override
  String get catalogParamSeriesWeight => 'Poids de la série';

  @override
  String get catalogParamSettleSteps => 'Pas de stabilisation';

  @override
  String get catalogParamShading => 'Ombrage';

  @override
  String get catalogParamShape => 'Forme';

  @override
  String get catalogParamShapeScale => 'Échelle de la forme';

  @override
  String get catalogParamSharpness => 'Netteté';

  @override
  String get catalogParamSides => 'Côtés';

  @override
  String get catalogParamSpeedFactor => 'Facteur de vitesse';

  @override
  String get catalogParamSphereRadius => 'Rayon de la sphère';

  @override
  String get catalogParamSpin => 'Spin';

  @override
  String get catalogParamSpiralArmsA => 'Bras de spirale A';

  @override
  String get catalogParamSpiralArmsB => 'Bras de spirale B';

  @override
  String get catalogParamStarPoints => 'Pointes de l’étoile';

  @override
  String get catalogParamStates => 'États';

  @override
  String get catalogParamStopChance => 'Probabilité d’arrêt';

  @override
  String get catalogParamSturmianSlope => 'Pente sturmienne';

  @override
  String get catalogParamSubstitutionSequence => 'Suite de substitutions';

  @override
  String get catalogParamSurvivalMask => 'Masque de survie';

  @override
  String get catalogParamSymmetry => 'Symétrie';

  @override
  String get catalogParamSymmetryM => 'Symétrie m';

  @override
  String get catalogParamSymmetryOrder => 'Ordre de symétrie';

  @override
  String get catalogParamSystemVariant => 'Variante du système';

  @override
  String get catalogParamTermAAmplitude => 'Amplitude du terme A';

  @override
  String get catalogParamTermAPower => 'Puissance du terme A';

  @override
  String get catalogParamTermDAmplitude => 'Amplitude du terme D';

  @override
  String get catalogParamTermDPower => 'Puissance du terme D';

  @override
  String get catalogParamTermGAmplitude => 'Amplitude du terme G';

  @override
  String get catalogParamTermGPower => 'Puissance du terme G';

  @override
  String get catalogParamThetaFamily => 'Famille thêta';

  @override
  String get catalogParamThreshold => 'Seuil';

  @override
  String get catalogParamThueMorseRows => 'Lignes de Thue-Morse';

  @override
  String get catalogParamTileMotif => 'Motif de la tuile';

  @override
  String get catalogParamTilePhase => 'Phase de la tuile';

  @override
  String get catalogParamTileScale => 'Échelle de la tuile';

  @override
  String get catalogParamTileShape => 'Forme de la tuile';

  @override
  String get catalogParamTilesAroundVertex => 'Tuiles autour du sommet';

  @override
  String get catalogParamTilt => 'Inclinaison';

  @override
  String get catalogParamTipScale => 'Échelle des pointes';

  @override
  String get catalogParamTongueMode => 'Mode des langues';

  @override
  String get catalogParamTraceImag => 'Partie imaginaire de la trace';

  @override
  String get catalogParamTraceReal => 'Partie réelle de la trace';

  @override
  String get catalogParamTrackedRoot => 'Racine suivie';

  @override
  String get catalogParamTrapImag => 'Piège (partie imaginaire)';

  @override
  String get catalogParamTrapMode => 'Mode de piège';

  @override
  String get catalogParamTrapReal => 'Piège (partie réelle)';

  @override
  String get catalogParamTurnsPerTurn => 'Tours par tour';

  @override
  String get catalogParamTwist => 'Torsion';

  @override
  String get catalogParamVariant => 'Variante';

  @override
  String get catalogParamVariant0Pascal1Ulam => 'Variante (0 Pascal, 1 Ulam)';

  @override
  String get catalogParamVariation => 'Variation';

  @override
  String get catalogParamVertices => 'Sommets';

  @override
  String get catalogParamViewMode => 'Mode d’affichage';

  @override
  String get catalogParamVolumeSteps => 'Pas dans le volume';

  @override
  String get catalogParamWalkerJitter => 'Fluctuation du marcheur';

  @override
  String get catalogParamWarpStrength => 'Intensité de la déformation';

  @override
  String get catalogParamWaterDiffusion => 'Diffusion de l’eau';

  @override
  String get catalogParamWindowAngle => 'Angle de la fenêtre';

  @override
  String get catalogParamWireScale => 'Échelle du fil';

  @override
  String get catalogParamWireWidth => 'Largeur du fil';

  @override
  String get catalogParamYScale => 'Échelle en y';

  @override
  String get catalogPreset3DFractalRelief => 'Relief fractal 3D';

  @override
  String get catalogPresetAngryRelief => 'Relief furieux';

  @override
  String get catalogPresetArmada => 'Armada';

  @override
  String get catalogPresetAshFlame => 'Cendre et flamme';

  @override
  String get catalogPresetAsymmetricN5M2 => 'Asymétrique (n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => 'Aurore boréale';

  @override
  String get catalogPresetAxis => 'Axe';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Relief de Barnsley J1';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Relief de Barnsley J2';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Relief de Barnsley J3';

  @override
  String get catalogPresetBasReliefDawn => 'Bas-relief : aube';

  @override
  String get catalogPresetBasReliefDusk => 'Bas-relief : crépuscule';

  @override
  String get catalogPresetBasReliefForge => 'Bas-relief : forge';

  @override
  String get catalogPresetBasReliefHull => 'Bas-relief : coque';

  @override
  String get catalogPresetBasReliefIron => 'Bas-relief : fer';

  @override
  String get catalogPresetBasReliefJade => 'Bas-relief : jade';

  @override
  String get catalogPresetBasReliefKnot => 'Bas-relief : nœud';

  @override
  String get catalogPresetBasReliefMoonlit => 'Bas-relief : clair de lune';

  @override
  String get catalogPresetBasReliefPlains => 'Bas-relief : plaines';

  @override
  String get catalogPresetBasReliefQuad => 'Bas-relief : quatuor';

  @override
  String get catalogPresetBasReliefQuint => 'Bas-relief : quintette';

  @override
  String get catalogPresetBasReliefSeahorse => 'Bas-relief : hippocampe';

  @override
  String get catalogPresetBasReliefStampede => 'Bas-relief : ruée';

  @override
  String get catalogPresetBasReliefStorm => 'Bas-relief : tempête';

  @override
  String get catalogPresetBasReliefSunrise => 'Bas-relief : lever du soleil';

  @override
  String get catalogPresetBasReliefTrine => 'Bas-relief : trigone';

  @override
  String get catalogPresetBicomplexRelief => 'Relief bicomplexe';

  @override
  String get catalogPresetBiomorphRelief => 'Relief biomorphe';

  @override
  String get catalogPresetBlaschkeRelief => 'Relief de Blaschke';

  @override
  String get catalogPresetBoundaryGlow => 'Lueur des contours';

  @override
  String get catalogPresetBoundedSphere => 'Sphère bornée';

  @override
  String get catalogPresetBranching => 'Ramification';

  @override
  String get catalogPresetBreathingForm => 'Forme qui respire';

  @override
  String get catalogPresetBulbilCluster => 'Grappe de bulbilles';

  @override
  String get catalogPresetBulletShotRelief => 'Relief d’impact';

  @override
  String get catalogPresetBurningShipD100 => 'Burning Ship d=10.0';

  @override
  String get catalogPresetBurningShipD110 => 'Burning Ship d=11.0';

  @override
  String get catalogPresetBurningShipD120 => 'Burning Ship d=12.0';

  @override
  String get catalogPresetBurningShipD15 => 'Burning Ship d=1.5';

  @override
  String get catalogPresetBurningShipD25 => 'Burning Ship d=2.5';

  @override
  String get catalogPresetBurningShipD30 => 'Burning Ship d=3.0';

  @override
  String get catalogPresetBurningShipD40 => 'Burning Ship d=4.0';

  @override
  String get catalogPresetBurningShipD50 => 'Burning Ship d=5.0';

  @override
  String get catalogPresetBurningShipD60 => 'Burning Ship d=6.0';

  @override
  String get catalogPresetBurningShipD70 => 'Burning Ship d=7.0';

  @override
  String get catalogPresetBurningShipD80 => 'Burning Ship d=8.0';

  @override
  String get catalogPresetBurningShipD90 => 'Burning Ship d=9.0';

  @override
  String get catalogPresetCactusRelief => 'Relief de cactus';

  @override
  String get catalogPresetCantorCircles => 'Cercles de Cantor';

  @override
  String get catalogPresetCarRoadRelief => 'Route en relief';

  @override
  String get catalogPresetCathedral => 'Cathédrale';

  @override
  String get catalogPresetChebyshevRelief => 'Relief de Chebyshev';

  @override
  String get catalogPresetClassicBulb => 'Bulbe classique';

  @override
  String get catalogPresetClassicM3 => 'Classique m=3';

  @override
  String get catalogPresetCleanY20 => 'Y20 épuré';

  @override
  String get catalogPresetCloseUp => 'Gros plan';

  @override
  String get catalogPresetCollatzRelief => 'Relief de Collatz';

  @override
  String get catalogPresetCompactWirebox => 'Boîte filaire compacte';

  @override
  String get catalogPresetContusedFieldsRelief => 'Champs meurtris en relief';

  @override
  String get catalogPresetCoralReef => 'Récif corallien';

  @override
  String get catalogPresetCoshRelief => 'Relief en cosh';

  @override
  String get catalogPresetCosineRelief => 'Relief en cosinus';

  @override
  String get catalogPresetCosmicRebirth => 'Renaissance cosmique';

  @override
  String get catalogPresetCosmicWeb => 'Toile cosmique';

  @override
  String get catalogPresetCowlickRelief => 'Épi en relief';

  @override
  String get catalogPresetCrazybrotRelief => 'Relief de Crazybrot';

  @override
  String get catalogPresetCrossBasins => 'Bassins en croix';

  @override
  String get catalogPresetCrystal => 'Cristal';

  @override
  String get catalogPresetCrystalCathedral => 'Cathédrale de cristal';

  @override
  String get catalogPresetCrystalPyramid => 'Pyramide de cristal';

  @override
  String get catalogPresetCubicBasins => 'Bassins cubiques';

  @override
  String get catalogPresetCurvatureBands => 'Bandes de courbure';

  @override
  String get catalogPresetCurvatureRelief => 'Courbure en relief';

  @override
  String get catalogPresetCymbalLace => 'Dentelle de cymbale';

  @override
  String get catalogPresetDamagedDoubleBrotRelief =>
      'DoubleBrot abîmé en relief';

  @override
  String get catalogPresetDecagonalBoundary => 'Frontière décagonale';

  @override
  String get catalogPresetDeepOcean => 'Océan profond';

  @override
  String get catalogPresetDeepSeaWreck => 'Épave des abysses';

  @override
  String get catalogPresetDeepSlice => 'Coupe profonde';

  @override
  String get catalogPresetDeepSpiral => 'Spirale profonde';

  @override
  String get catalogPresetDeepTrap => 'Piège profond';

  @override
  String get catalogPresetDendrite => 'Dendrite';

  @override
  String get catalogPresetDendriteGrowth => 'Croissance dendritique';

  @override
  String get catalogPresetDenseStripe => 'Bande dense';

  @override
  String get catalogPresetDouadyRabbit => 'Lapin de Douady';

  @override
  String get catalogPresetDragonGlow => 'Lueur du dragon';

  @override
  String get catalogPresetDragonRelief => 'Dragon en relief';

  @override
  String get catalogPresetDragonSBreath => 'Souffle du dragon';

  @override
  String get catalogPresetDrillRelief => 'Foret en relief';

  @override
  String get catalogPresetDruidRelief => 'Druide en relief';

  @override
  String get catalogPresetDuckyRelief => 'Relief de Ducky';

  @override
  String get catalogPresetEatenRelief => 'Relief rongé';

  @override
  String get catalogPresetElectricStorm => 'Orage électrique';

  @override
  String get catalogPresetElephantValley => 'Vallée des éléphants';

  @override
  String get catalogPresetEmberGlow => 'Lueur des braises';

  @override
  String get catalogPresetEmberKnot => 'Nœud de braises';

  @override
  String get catalogPresetEmberVault => 'Voûte de braises';

  @override
  String get catalogPresetEmbossedJulia => 'Julia en relief';

  @override
  String get catalogPresetEmbossedPhoenix => 'Phoenix en relief';

  @override
  String get catalogPresetEmission => 'Émission';

  @override
  String get catalogPresetExactOverlap => 'Superposition exacte';

  @override
  String get catalogPresetExponentialRelief => 'Relief exponentiel';

  @override
  String get catalogPresetFatouRelief => 'Relief de Fatou';

  @override
  String get catalogPresetFeatherRelief => 'Plume en relief';

  @override
  String get catalogPresetFeatheredWings => 'Ailes de plumes';

  @override
  String get catalogPresetFilamentJuliaRelief => 'Julia filamentaire en relief';

  @override
  String get catalogPresetFilamentRelief => 'Filament en relief';

  @override
  String get catalogPresetFilamentStorm => 'Tempête de filaments';

  @override
  String get catalogPresetFineDetail => 'Détail fin';

  @override
  String get catalogPresetFirePentagon => 'Pentagone de feu';

  @override
  String get catalogPresetFirebird => 'Oiseau de feu';

  @override
  String get catalogPresetFishRelief => 'Poisson en relief';

  @override
  String get catalogPresetFlameRelief => 'Flamme en relief';

  @override
  String get catalogPresetFoldRelief => 'Pli en relief';

  @override
  String get catalogPresetFoldedSpace => 'Espace replié';

  @override
  String get catalogPresetFullSet => 'Ensemble complet';

  @override
  String get catalogPresetGhostShip => 'Navire fantôme';

  @override
  String get catalogPresetGlynnRelief => 'Relief de Glynn';

  @override
  String get catalogPresetGoldenBubbles => 'Bulles dorées';

  @override
  String get catalogPresetGoldenOrnaments => 'Ornements dorés';

  @override
  String get catalogPresetHalfPowerRelief => 'Relief à la puissance ½';

  @override
  String get catalogPresetHerdRelief => 'Troupeau en relief';

  @override
  String get catalogPresetHornRelief => 'Corne en relief';

  @override
  String get catalogPresetHorseshoeKaleidoscope =>
      'Kaléidoscope en fer à cheval';

  @override
  String get catalogPresetIceCrystal => 'Cristal de glace';

  @override
  String get catalogPresetIceLantern => 'Lanterne de glace';

  @override
  String get catalogPresetInfernoBox => 'Boîte infernale';

  @override
  String get catalogPresetInfernoCore => 'Cœur infernal';

  @override
  String get catalogPresetInverseMandelbrotRelief =>
      'Mandelbrot inversé en relief';

  @override
  String get catalogPresetJuliaFilaments => 'Filaments de Julia';

  @override
  String get catalogPresetLaceRosette => 'Rosace de dentelle';

  @override
  String get catalogPresetLambdaRelief => 'Relief lambda';

  @override
  String get catalogPresetLambertWRelief => 'Relief de W de Lambert';

  @override
  String get catalogPresetLatticeCrown => 'Couronne en treillis';

  @override
  String get catalogPresetLichenPattern => 'Motif de lichen';

  @override
  String get catalogPresetLightningRelief => 'Éclair en relief';

  @override
  String get catalogPresetLightningStrike => 'Coup de foudre';

  @override
  String get catalogPresetLightningTree => 'Arbre de foudre';

  @override
  String get catalogPresetMagnetIIRelief => 'Relief de Magnet II';

  @override
  String get catalogPresetMagnetRelief => 'Relief de Magnet';

  @override
  String get catalogPresetMandalaFence => 'Clôture de mandalas';

  @override
  String get catalogPresetManowarRelief => 'Relief de Manowar';

  @override
  String get catalogPresetMastRigging => 'Mât et gréement';

  @override
  String get catalogPresetMembraneGlow => 'Lueur de membrane';

  @override
  String get catalogPresetMidnightPhoenix => 'Phoenix de minuit';

  @override
  String get catalogPresetMiniMandelbrot => 'Mini-Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => 'Miroir en relief';

  @override
  String get catalogPresetNecklaceRelief => 'Collier en relief';

  @override
  String get catalogPresetNecklaceRing => 'Anneau de perles';

  @override
  String get catalogPresetNeonVoyage => 'Voyage au néon';

  @override
  String get catalogPresetNovaClassic => 'Nova classique';

  @override
  String get catalogPresetNovaSpiral => 'Spirale de Nova';

  @override
  String get catalogPresetOcticBoundary => 'Frontière de degré 8';

  @override
  String get catalogPresetOcticCrown => 'Couronne de degré 8';

  @override
  String get catalogPresetOpeningRosette => 'Rosace en éclosion';

  @override
  String get catalogPresetOrganicFlow => 'Flux organique';

  @override
  String get catalogPresetOverRelaxed => 'Surrelaxation';

  @override
  String get catalogPresetPearlNecklace => 'Collier de perles';

  @override
  String get catalogPresetPentagonalBasins => 'Bassins pentagonaux';

  @override
  String get catalogPresetPlane2070 => 'Plan 20/70';

  @override
  String get catalogPresetPlane35115 => 'Plan 35/115';

  @override
  String get catalogPresetPlane7020 => 'Plan 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'Nappe de plasma';

  @override
  String get catalogPresetPlateFigure => 'Figure sur plaque';

  @override
  String get catalogPresetPowerSumRelief => 'Somme de puissances en relief';

  @override
  String get catalogPresetPrairieThunder => 'Tonnerre des prairies';

  @override
  String get catalogPresetPrisonRelief => 'Prison en relief';

  @override
  String get catalogPresetQuadSymmetry => 'Symétrie d’ordre 4';

  @override
  String get catalogPresetQuadraticBody => 'Corps quadratique';

  @override
  String get catalogPresetQuantumJellyfish => 'Méduse quantique';

  @override
  String get catalogPresetQuarticAttraction => 'Attraction quartique';

  @override
  String get catalogPresetQuarticRings => 'Anneaux quartiques';

  @override
  String get catalogPresetQuaternionRelief => 'Quaternion en relief';

  @override
  String get catalogPresetRationalMapRelief =>
      'Application rationnelle en relief';

  @override
  String get catalogPresetRationalRelief => 'Relief rationnel';

  @override
  String get catalogPresetRauzyWindow => 'Fenêtre de Rauzy';

  @override
  String get catalogPresetRelaxed => 'Avec relaxation';

  @override
  String get catalogPresetRelaxedQuartic => 'Quartique avec relaxation';

  @override
  String get catalogPresetRelief => 'Relief de ℘';

  @override
  String get catalogPresetReliefGlow => 'Lueur du relief';

  @override
  String get catalogPresetRising => 'Ascension';

  @override
  String get catalogPresetRookMod2 => 'Tour mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'Quadrilobe de saphir';

  @override
  String get catalogPresetSeahorseValley => 'Vallée des hippocampes';

  @override
  String get catalogPresetSharkFinRelief => 'Aileron de requin en relief';

  @override
  String get catalogPresetSiegelDisk => 'Disque de Siegel';

  @override
  String get catalogPresetSimonbrotRelief => 'Relief de Simonbrot';

  @override
  String get catalogPresetSinZ2Relief => 'Relief de sin(z²)';

  @override
  String get catalogPresetSineMandelbrotRelief =>
      'Mandelbrot sinusoïdal en relief';

  @override
  String get catalogPresetSineRelief => 'Sinus en relief';

  @override
  String get catalogPresetSingularityRelief => 'Singularité en relief';

  @override
  String get catalogPresetSinhRelief => 'Relief en sinh';

  @override
  String get catalogPresetSolarFlare => 'Éruption solaire';

  @override
  String get catalogPresetSpaceFractalRelief => 'Fractale spatiale en relief';

  @override
  String get catalogPresetSpiderRelief => 'Araignée en relief';

  @override
  String get catalogPresetSpikyVariant => 'Variante hérissée';

  @override
  String get catalogPresetSpiralArms => 'Bras de spirale';

  @override
  String get catalogPresetSpiralGalaxy => 'Galaxie spirale';

  @override
  String get catalogPresetSpiralWeb => 'Toile en spirale';

  @override
  String get catalogPresetSplitComplexRelief =>
      'Relief des nombres hyperboliques';

  @override
  String get catalogPresetSquareLattice => 'Réseau carré';

  @override
  String get catalogPresetSquaresMod2 => 'Carrés mod 2';

  @override
  String get catalogPresetStoneFold => 'Pli de pierre';

  @override
  String get catalogPresetStripeRelief => 'Bande en relief';

  @override
  String get catalogPresetSwirlTriad => 'Triade de tourbillons';

  @override
  String get catalogPresetSymmetric => 'Symétrique';

  @override
  String get catalogPresetSymmetricN3M3 => 'Symétrique (n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'Relief TIA';

  @override
  String get catalogPresetTalisRelief => 'Relief de Talis';

  @override
  String get catalogPresetTangentRelief => 'Tangente en relief';

  @override
  String get catalogPresetTanhRelief => 'Relief en tanh';

  @override
  String get catalogPresetTessarineRelief => 'Tessarine en relief';

  @override
  String get catalogPresetTetrationRelief => 'Tétration en relief';

  @override
  String get catalogPresetTheVessel => 'Le navire';

  @override
  String get catalogPresetThreeBasins => 'Trois bassins';

  @override
  String get catalogPresetThreeRoots => 'Trois racines';

  @override
  String get catalogPresetToroidalFold => 'Pli toroïdal';

  @override
  String get catalogPresetTrefoilBasins => 'Bassins en trèfle';

  @override
  String get catalogPresetTripleHorn => 'Triple corne';

  @override
  String get catalogPresetTwinHourglass => 'Sabliers jumeaux';

  @override
  String get catalogPresetTwoAndHalfRelief => 'Relief à la puissance 2,5';

  @override
  String get catalogPresetUndefinedRelief => 'Relief indéfini';

  @override
  String get catalogPresetVaseRelief => 'Vase en relief';

  @override
  String get catalogPresetVeil => 'Voile';

  @override
  String get catalogPresetVioletCathedral => 'Cathédrale violette';

  @override
  String get catalogPresetVioletShell => 'Coquille violette';

  @override
  String get catalogPresetVirialRelief => 'Relief du viriel';

  @override
  String get catalogPresetVolcanicAsh => 'Cendres volcaniques';

  @override
  String get catalogPresetWeierstrassRelief => 'Relief de Weierstrass';

  @override
  String get catalogPresetWhiteCore => 'Cœur blanc';

  @override
  String get catalogPresetWovenShell => 'Coquille tissée';

  @override
  String get catalogPresetZetaRelief => 'Relief de zêta';

  @override
  String get catalogPresetZirconZityRelief => 'Relief de Zircon Zity';

  @override
  String get catalogTitle34LifeB34S34 => 'Vie aux trois quarts B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'Empilement apollonien de sphères en 3D';

  @override
  String get catalogTitleAbelianSandpile => 'Tas de sable abélien';

  @override
  String get catalogTitleAirplaneJulia => 'Avion de Julia';

  @override
  String get catalogTitleAizawaAttractor => 'Attracteur d’Aizawa';

  @override
  String get catalogTitleAlternatedIteration => 'Itération alternée';

  @override
  String get catalogTitleAmazingBox => 'Boîte étonnante';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Pavage d’Ammann-Beenker';

  @override
  String get catalogTitleAnnealB4678S35678 => 'Recuit B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'Anti-Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Joints d’Apollonius';

  @override
  String get catalogTitleArneodoAttractor => 'Attracteur d’Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'Application du chat d’Arnold';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'Langues d’Arnold / application du cercle';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Fractale d’Arnoux-Rauzy';

  @override
  String get catalogTitleAstralSigilLoom =>
      'Métier à tisser les sceaux astraux';

  @override
  String get catalogTitleAstroidFractal => 'Fractale en astroïde';

  @override
  String get moduleDla3d => 'Agrégation limitée par diffusion 3D';

  @override
  String get dlaSites => 'Nombre de sites';

  @override
  String get dlaBudget => 'Limite de pas';

  @override
  String get dlaTruncated => 'Limite de pas atteinte';

  @override
  String get mathDla3d =>
      'Les particules en marche aléatoire se fixent aux faces voisines sur un réseau fini.';

  @override
  String get moduleCubicQuaternionJulia => 'Julia cubique en quaternions';

  @override
  String get mathFiniteConstruction =>
      'Construction finie, pas une fractale infinie.';

  @override
  String get mathOrbitSample =>
      'Seul un échantillon fini d’une seule orbite est affiché.';

  @override
  String get mathSeparatedCircles =>
      'Les cercles voisins sont séparés, pas tangents.';

  @override
  String get mathPixelOrbitLimits =>
      'Chaque pixel est le départ d’une orbite finie. L’image ne trace pas l’attracteur entier.';

  @override
  String get mathSteffensen => 'Méthode de Steffensen';

  @override
  String get mathElementaryLimits =>
      'Seules les règles 90 et 150 utilisent des formules closes. Les autres utilisent des textures.';

  @override
  String get mathRuleTexture =>
      'Le shader dessine une texture procédurale, pas l’évolution selon cette règle.';

  @override
  String get mathZetaNewtonLimits =>
      'Approximation de zêta par un nombre fini de termes ; la couleur ne prouve pas la convergence';

  @override
  String get mathAizawaLimits =>
      'L’image projette six courtes trajectoires calculées numériquement sur un plan.';

  @override
  String get mathRayMarching => 'Parcours du rayon par pas';

  @override
  String get mathRayMarchingLimits =>
      'Le parcours du rayon utilise une estimation de la distance avec un nombre maximal fixe d’itérations.';

  @override
  String get mathCubicQuaternionLimits =>
      'La résolution est limitée. Les détails plus fins qu’un pas du rayon peuvent disparaître.';

  @override
  String get moduleMengerSection => 'Section de l’éponge de Menger 4D';

  @override
  String get paramMengerSlice => 'Coupe k';

  @override
  String get mathMengerSection =>
      'À chaque niveau, un seul chiffre ternaire au plus peut valoir 1. Chaque coupe conserve les coins. Si la vue est vide, réinitialisez-la.';

  @override
  String get moduleBakerMap => 'Transformation du boulanger (carré unité)';

  @override
  String get mathBakerLimits =>
      'Étirement et empilement. Le rouge et le vert indiquent les coordonnées finales. Les points hors du carré sont masqués.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'Application de Baker / à domaine errant';

  @override
  String get catalogTitleBarnsleyFern => 'Fougère de Barnsley';

  @override
  String get catalogTitleBasilicaJulia => 'Basilique de Julia';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'Entropie des bassins / carte d’incertitude';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Tapis de Bedford-McMullen';

  @override
  String get catalogTitleBenesiFractal => 'Fractale de Benesi';

  @override
  String get catalogTitleBesselZeroField => 'Champ des zéros de Bessel';

  @override
  String get catalogTitleBicomplexMandelbrot => 'Mandelbrot bicomplexe';

  @override
  String get catalogTitleBifurcationDiagramExplorer =>
      'Explorateur de diagrammes de bifurcation';

  @override
  String get catalogTitleBiomorph => 'Biomorphe';

  @override
  String get catalogTitleBlaschkeProduct => 'Produit de Blaschke';

  @override
  String get catalogTitleBogdanovMap => 'Application de Bogdanov';

  @override
  String get catalogTitleBoualiAttractor => 'Attracteur de Bouali';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'Puissance à branche choisie z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'Puissance à branche choisie z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'Puissance à branche choisie z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'Puissance à branche choisie z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'Puissance à branche choisie z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'Puissance à branche choisie z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'Puissance à branche choisie z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'Puissance à branche choisie z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'Puissance à branche choisie z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => 'Arbre ramifié en 3D';

  @override
  String get catalogTitleBrianSBrain => 'Cerveau de Brian';

  @override
  String get catalogTitleBroccoliJulia => 'Brocoli de Julia';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot (approx.)';

  @override
  String get catalogTitleBuddhabrotFull => 'Buddhabrot complet';

  @override
  String get catalogTitleBuffaloCubic => 'Buffalo cubique';

  @override
  String get catalogTitleBuffaloCubicJulia => 'Julia de Buffalo cubique';

  @override
  String get catalogTitleBuffaloPower7 => 'Buffalo puissance 7';

  @override
  String get catalogTitleBugsB3567S15678 => 'Insectes B3567/S15678';

  @override
  String get catalogTitleBulbils => 'Bulbilles';

  @override
  String get catalogTitleBulletShot => 'Impact de balle';

  @override
  String get catalogTitleBurkeShawAttractor => 'Attracteur de Burke-Shaw';

  @override
  String get catalogTitleBurningShip4 => 'Burning Ship ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'Julia de Burning Ship⁴';

  @override
  String get catalogTitleBurningShip5 => 'Burning Ship ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'Julia de Burning Ship⁵';

  @override
  String get catalogTitleBurningShip6 => 'Burning Ship⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'Julia de Burning Ship⁶';

  @override
  String get catalogTitleBurningShipCubicJulia =>
      'Julia de Burning Ship cubique';

  @override
  String get catalogTitleBurningShipD10 => 'Burning Ship d=10';

  @override
  String get catalogTitleBurningShipD11 => 'Burning Ship d=11';

  @override
  String get catalogTitleBurningShipD12 => 'Burning Ship d=12';

  @override
  String get catalogTitleBurningShipD7 => 'Burning Ship d=7';

  @override
  String get catalogTitleBurningShipD8 => 'Burning Ship d=8';

  @override
  String get catalogTitleBurningShipD9 => 'Burning Ship d=9';

  @override
  String get catalogTitleBurningShipJulia => 'Julia de Burning Ship';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'Pavage log-polaire de Burning Ship';

  @override
  String get catalogTitleBurningShipPower7 => 'Burning Ship puissance 7';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'Julia de Burning Ship puissance 7';

  @override
  String get catalogTitleBurningShipZ15 => 'Burning Ship z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Burning Ship z^2.5';

  @override
  String get catalogTitleCactusFractal => 'Fractale cactus';

  @override
  String get catalogTitleCactusJulia => 'Julia cactus';

  @override
  String get catalogTitleCantorCrossCrystal => 'Cristal en croix de Cantor';

  @override
  String get catalogTitleCantorDust => 'Poussière de Cantor';

  @override
  String get catalogTitleCantorDust3D => 'Poussière de Cantor en 3D';

  @override
  String get catalogTitleCantorSet => 'Ensemble de Cantor';

  @override
  String get catalogTitleCarRoad => 'Route';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'Julia à bulbe de chou-fleur';

  @override
  String get catalogTitleCayleyGraphFractal => 'Fractale du graphe de Cayley';

  @override
  String get catalogTitleCelticCubic => 'Celtique cubique';

  @override
  String get catalogTitleCelticCubicJulia => 'Julia celtique cubique';

  @override
  String get catalogTitleCelticHeart => 'Cœur celtique';

  @override
  String get catalogTitleCelticPower7 => 'Celtique puissance 7';

  @override
  String get catalogTitleCentrallySymmetricJulia => 'Julia à symétrie centrale';

  @override
  String get catalogTitleCesaroFractal => 'Fractale de Cesàro';

  @override
  String get catalogTitleChairTiling => 'Pavage en chaises';

  @override
  String get catalogTitleChebyshevFractal => 'Fractale de Chebyshev';

  @override
  String get catalogTitleChebyshevHalleyParam =>
      'Paramètre de Chebyshev-Halley';

  @override
  String get catalogTitleChebyshevNodalLantern =>
      'Lanterne nodale de Chebyshev';

  @override
  String get catalogTitleChenAttractor => 'Attracteur de Chen';

  @override
  String get catalogTitleChenLeeAttractor => 'Attracteur de Chen-Lee';

  @override
  String get catalogTitleChladniNodalField => 'Champ nodal de Chladni';

  @override
  String get catalogTitleChromaticArachnidLattice =>
      'Treillis arachnéen chromatique';

  @override
  String get catalogTitleChuaSCircuit => 'Circuit de Chua';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'Double spirale du circuit de Chua';

  @override
  String get catalogTitleCircleInversionGasket =>
      'Empilement par inversion de cercles';

  @override
  String get catalogTitleCircleMapLyapunov =>
      'Exposant de Lyapunov de l’application du cercle';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'Application conforme par empilement de cercles';

  @override
  String get catalogTitleCliffordArms => 'Bras de Clifford';

  @override
  String get catalogTitleCliffordAttractor => 'Attracteur de Clifford';

  @override
  String get catalogTitleCliffordButterfly => 'Papillon de Clifford';

  @override
  String get catalogTitleCliffordCoral => 'Corail de Clifford';

  @override
  String get catalogTitleCliffordCrystal => 'Cristal de Clifford';

  @override
  String get catalogTitleCliffordDisk => 'Disque de Clifford';

  @override
  String get catalogTitleCliffordDunes => 'Dunes de Clifford';

  @override
  String get catalogTitleCliffordFan => 'Éventail de Clifford';

  @override
  String get catalogTitleCliffordFlame => 'Flamme de Clifford';

  @override
  String get catalogTitleCliffordFlower => 'Fleur de Clifford';

  @override
  String get catalogTitleCliffordGalaxy => 'Galaxie de Clifford';

  @override
  String get catalogTitleCliffordHearts => 'Cœurs de Clifford';

  @override
  String get catalogTitleCliffordInfinity => 'Infini de Clifford';

  @override
  String get catalogTitleCliffordKnot => 'Nœud de Clifford';

  @override
  String get catalogTitleCliffordLace => 'Dentelle de Clifford';

  @override
  String get catalogTitleCliffordMist => 'Brume de Clifford';

  @override
  String get catalogTitleCliffordMoth => 'Papillon de nuit de Clifford';

  @override
  String get catalogTitleCliffordNebula => 'Nébuleuse de Clifford';

  @override
  String get catalogTitleCliffordOcean => 'Océan de Clifford';

  @override
  String get catalogTitleCliffordRibbon => 'Ruban de Clifford';

  @override
  String get catalogTitleCliffordRose => 'Rose de Clifford';

  @override
  String get catalogTitleCliffordScroll => 'Volute de Clifford';

  @override
  String get catalogTitleCliffordShell => 'Coquille de Clifford';

  @override
  String get catalogTitleCliffordSpirals => 'Spirales de Clifford';

  @override
  String get catalogTitleCliffordStar => 'Étoile de Clifford';

  @override
  String get catalogTitleCliffordSwirl => 'Tourbillon de Clifford';

  @override
  String get catalogTitleCliffordTendrils => 'Vrilles de Clifford';

  @override
  String get catalogTitleCliffordTornado => 'Tornade de Clifford';

  @override
  String get catalogTitleCliffordTorus => 'Tore de Clifford';

  @override
  String get catalogTitleCliffordVeil => 'Voile de Clifford';

  @override
  String get catalogTitleCliffordVortex => 'Vortex de Clifford';

  @override
  String get catalogTitleCliffordWeb => 'Toile de Clifford';

  @override
  String get catalogTitleCliffordWhirl => 'Remous de Clifford';

  @override
  String get catalogTitleCoagulationsB378S => 'Coagulations B378/S';

  @override
  String get catalogTitleCoiledCoil => 'Hélice enroulée';

  @override
  String get catalogTitleCollatzFractal => 'Fractale de Collatz';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'Coupe de Julia de Hénon complexe';

  @override
  String get catalogTitleContusedFields => 'Champs meurtris';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 =>
      'Jeu de la vie de Conway B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'Croissance du corail (2D)';

  @override
  String get catalogTitleCoralGrowth3D => 'Croissance du corail (3D)';

  @override
  String get catalogTitleCosecantJulia => 'Julia à cosécante';

  @override
  String get catalogTitleCosecantMandelbrot => 'Mandelbrot à cosécante';

  @override
  String get catalogTitleCoshJulia => 'Julia en cosh';

  @override
  String get catalogTitleCoshMandelbrot => 'Mandelbrot en cosh';

  @override
  String get catalogTitleCosineJulia => 'Julia à cosinus';

  @override
  String get catalogTitleCosineMandelbrot => 'Mandelbrot à cosinus';

  @override
  String get catalogTitleCotangentJulia => 'Julia à cotangente';

  @override
  String get catalogTitleCotangentMandelbrot => 'Mandelbrot à cotangente';

  @override
  String get catalogTitleCoulletAttractor => 'Attracteur de Coullet';

  @override
  String get catalogTitleCoulletSystem => 'Système de Coullet';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'Réseau d’applications logistiques couplées';

  @override
  String get catalogTitleCubeFlake => 'Flocon de cubes';

  @override
  String get catalogTitleCubicBurningShip => 'Burning Ship cubique';

  @override
  String get catalogTitleCubicConnectednessLocus => 'Lieu de connexité cubique';

  @override
  String get catalogTitleCurvatureChaosGame => 'Jeu du chaos à courbure';

  @override
  String get catalogTitleCyclicCA => 'AC cyclique';

  @override
  String get catalogTitleCyclicCAN16 => 'Automate cellulaire cyclique (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'Automate cellulaire cyclique (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton =>
      'Automate cellulaire cyclique';

  @override
  String get catalogTitleCyclosorusFern => 'Fougère Cyclosorus';

  @override
  String get catalogTitleDLAApproximation => 'DLA (approximation)';

  @override
  String get catalogTitleDadrasAttractor => 'Attracteur de Dadras';

  @override
  String get catalogTitleDamagedDoubleBrot => 'DoubleBrot abîmé';

  @override
  String get catalogTitleDampedNewton => 'Newton amorti';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'Jour et nuit B3678/S34678';

  @override
  String get catalogTitleDayNight => 'Jour et nuit';

  @override
  String get catalogTitleDeJongButterfly => 'Papillon de Jong';

  @override
  String get catalogTitleDeJongCascade => 'Cascade de Jong';

  @override
  String get catalogTitleDeJongClassic => 'Classique de Jong';

  @override
  String get catalogTitleDeJongCloud => 'Nuage de Jong';

  @override
  String get catalogTitleDeJongCoral => 'Corail de Jong';

  @override
  String get catalogTitleDeJongCrescent => 'Croissant de Jong';

  @override
  String get catalogTitleDeJongDouble => 'Double de Jong';

  @override
  String get catalogTitleDeJongEye => 'Œil de Jong';

  @override
  String get catalogTitleDeJongFiligree => 'Filigrane de Jong';

  @override
  String get catalogTitleDeJongFlame => 'Flamme de Jong';

  @override
  String get catalogTitleDeJongFlow => 'Flux de Jong';

  @override
  String get catalogTitleDeJongHurricane => 'Ouragan de Jong';

  @override
  String get catalogTitleDeJongLeaf => 'Feuille de Jong';

  @override
  String get catalogTitleDeJongMaze => 'Labyrinthe de Jong';

  @override
  String get catalogTitleDeJongMesh => 'Maillage de Jong';

  @override
  String get catalogTitleDeJongPeacock => 'Paon de Jong';

  @override
  String get catalogTitleDeJongPetals => 'Pétales de Jong';

  @override
  String get catalogTitleDeJongRibbon => 'Ruban de Jong';

  @override
  String get catalogTitleDeJongSpirals => 'Spirales de Jong';

  @override
  String get catalogTitleDeJongStorm => 'Tempête de Jong';

  @override
  String get catalogTitleDeJongWeb => 'Toile de Jong';

  @override
  String get catalogTitleDeJongWhirlpool => 'Tourbillon de Jong';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'Courbes auto-affines de la famille de Rham';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'Champ fractal de la fonction êta de Dedekind';

  @override
  String get catalogTitleDeltoidFractal => 'Fractale deltoïde';

  @override
  String get catalogTitleDendriteJulia => 'Dendrite de Julia';

  @override
  String get catalogTitleDendriticTreeJulia => 'Arbre dendritique de Julia';

  @override
  String get catalogTitleDequanLiAttractor => 'Attracteur de Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'Claquage diélectrique';

  @override
  String get catalogTitleDirichletEta => 'Fonction êta de Dirichlet';

  @override
  String get catalogTitleDodecahedralKIFS => 'KIFS dodécaédrique';

  @override
  String get catalogTitleDomainColoring => 'Coloration du domaine';

  @override
  String get catalogTitleDomainWarpNebula => 'Nébuleuse à domaine déformé';

  @override
  String get catalogTitleDotLifeB3S023 => 'Vie ponctuée B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Empilement en spirale de Doyle';

  @override
  String get catalogTitleDragonCurve => 'Courbe du dragon';

  @override
  String get catalogTitleDragonJulia => 'Dragon de Julia';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Vie de Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'Fractale en foret';

  @override
  String get catalogTitleDrosteSpiral => 'Spirale de Droste';

  @override
  String get catalogTitleDruidFractal => 'Fractale du druide';

  @override
  String get catalogTitleDualComplexFractal => 'Fractale des complexes duaux';

  @override
  String get catalogTitleDualQuaternionJulia => 'Julia des quaternions duaux';

  @override
  String get catalogTitleDualSubstitutionTiling =>
      'Pavage par substitution duale';

  @override
  String get catalogTitleDuckyFractal => 'Fractale Ducky';

  @override
  String get catalogTitleDuffingMap => 'Application de Duffing';

  @override
  String get catalogTitleDuffingOscillatorForced =>
      'Oscillateur de Duffing forcé';

  @override
  String get catalogTitleEaten => 'Dévoré';

  @override
  String get catalogTitleEdenGrowthModel => 'Modèle de croissance d’Eden';

  @override
  String get catalogTitleEightLifeB3S238 => 'Vie à huit B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Fractale d’Eisenstein';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'Champ modulaire des séries d’Eisenstein';

  @override
  String get catalogTitleElephantValleyJulia =>
      'Julia de la vallée des éléphants';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'Mandelbrot à exponentielle additive';

  @override
  String get catalogTitleExponentialFractal => 'Fractale exponentielle';

  @override
  String get catalogTitleExponentialJulia => 'Julia exponentielle';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'Rayons externes / superposition d’équipotentielles';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'Application standard de Chirikov';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'Piège orbital : croix';

  @override
  String get catalogTitleFareyDiagram => 'Diagramme de Farey';

  @override
  String get catalogTitleFatouDustJulia => 'Julia en poussière de Fatou';

  @override
  String get catalogTitleFatouExponential => 'Exponentielle de Fatou';

  @override
  String get catalogTitleFatouSet => 'Ensemble de Fatou';

  @override
  String get catalogTitleFeatherFractal => 'Fractale plume';

  @override
  String get catalogTitleFeatherJulia => 'Plume de Julia';

  @override
  String get catalogTitleFeigenbaumLogisticMap =>
      'Application logistique de Feigenbaum';

  @override
  String get catalogTitleFibonacciConeBloom => 'Floraison conique de Fibonacci';

  @override
  String get catalogTitleFibonacciSpiralFractal =>
      'Fractale en spirale de Fibonacci';

  @override
  String get catalogTitleFibonacciWordFractal => 'Fractale du mot de Fibonacci';

  @override
  String get catalogTitleFiligreeJulia => 'Filigrane de Julia';

  @override
  String get catalogTitleFishFractal => 'Fractale poisson';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'Fractale par itération du point fixe';

  @override
  String get catalogTitleFlockB3S12 => 'Nuée B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'Fleur de Julia';

  @override
  String get catalogTitleFlyingBirdJulia => 'Oiseau en vol de Julia';

  @override
  String get catalogTitleFordCircles => 'Cercles de Ford';

  @override
  String get catalogTitleFordCirclesCayleyDisc =>
      'Cercles de Ford (disque de Cayley)';

  @override
  String get catalogTitleForestFireCA => 'Automate cellulaire de feu de forêt';

  @override
  String get catalogTitleForestFireModel => 'Modèle de feu de forêt';

  @override
  String get catalogTitleFourWingAttractor => 'Attracteur à quatre ailes';

  @override
  String get catalogTitleFourWingChaotic => 'Système chaotique à quatre ailes';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'Métamorphose d’un motif d’ordre 4';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'Antenne fractale / Minkowski / arbre en H';

  @override
  String get catalogTitleFractalCanopy => 'Canopée fractale';

  @override
  String get catalogTitleFractalDream => 'Rêve fractal';

  @override
  String get catalogTitleFractalFlame => 'Flamme fractale';

  @override
  String get catalogTitleFractalFlameV0Linear => 'Flamme fractale V0 linéaire';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic =>
      'Flamme fractale V10 hyperbolique';

  @override
  String get catalogTitleFractalFlameV11Diamond =>
      'Flamme fractale V11 diamant';

  @override
  String get catalogTitleFractalFlameV12Ex => 'Flamme fractale V12 Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => 'Flamme fractale V13 Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'Flamme fractale V14 courbée';

  @override
  String get catalogTitleFractalFlameV15Waves => 'Flamme fractale V15 vagues';

  @override
  String get catalogTitleFractalFlameV16Fisheye =>
      'Flamme fractale V16 grand-angle';

  @override
  String get catalogTitleFractalFlameV17Popcorn =>
      'Flamme fractale V17 pop-corn';

  @override
  String get catalogTitleFractalFlameV18Exponential =>
      'Flamme fractale V18 exponentielle';

  @override
  String get catalogTitleFractalFlameV19Power =>
      'Flamme fractale V19 puissance';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal =>
      'Flamme fractale V1 sinusoïdale';

  @override
  String get catalogTitleFractalFlameV20Cosine => 'Flamme fractale V20 cosinus';

  @override
  String get catalogTitleFractalFlameV21Rings => 'Flamme fractale V21 anneaux';

  @override
  String get catalogTitleFractalFlameV22Fan => 'Flamme fractale V22 éventail';

  @override
  String get catalogTitleFractalFlameV23Blob => 'Flamme fractale V23 goutte';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'Flamme fractale V24 PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 =>
      'Flamme fractale V25 éventail 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 =>
      'Flamme fractale V26 anneaux 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish =>
      'Flamme fractale V27 Eyefish';

  @override
  String get catalogTitleFractalFlameV28Bubble => 'Flamme fractale V28 bulle';

  @override
  String get catalogTitleFractalFlameV29Cylinder =>
      'Flamme fractale V29 cylindre';

  @override
  String get catalogTitleFractalFlameV2Spherical =>
      'Flamme fractale V2 sphérique';

  @override
  String get catalogTitleFractalFlameV30Perspective =>
      'Flamme fractale V30 perspective';

  @override
  String get catalogTitleFractalFlameV31Noise => 'Flamme fractale V31 bruit';

  @override
  String get catalogTitleFractalFlameV32JuliaN => 'Flamme fractale V32 JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'Flamme fractale V33 JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur => 'Flamme fractale V34 flou';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'Flamme fractale V35 flou gaussien';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'Flamme fractale V36 flou radial';

  @override
  String get catalogTitleFractalFlameV37Pie => 'Flamme fractale V37 secteurs';

  @override
  String get catalogTitleFractalFlameV38Ngon =>
      'Flamme fractale V38 polygone à n côtés';

  @override
  String get catalogTitleFractalFlameV39Curl => 'Flamme fractale V39 boucle';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'Flamme fractale V3 tourbillon';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'Flamme fractale V40 rectangles';

  @override
  String get catalogTitleFractalFlameV4Horseshoe =>
      'Flamme fractale V4 fer à cheval';

  @override
  String get catalogTitleFractalFlameV5Polar => 'Flamme fractale V5 polaire';

  @override
  String get catalogTitleFractalFlameV6Handkerchief =>
      'Flamme fractale V6 mouchoir';

  @override
  String get catalogTitleFractalFlameV7Heart => 'Flamme fractale V7 cœur';

  @override
  String get catalogTitleFractalFlameV8Disc => 'Flamme fractale V8 disque';

  @override
  String get catalogTitleFractalFlameV9Spiral => 'Flamme fractale V9 spirale';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'Courbes d’interpolation fractale';

  @override
  String get catalogTitleFractalInterpolationRelief =>
      'Relief par interpolation fractale';

  @override
  String get catalogTitleFractalSpirograph => 'Spirographe fractal';

  @override
  String get catalogTitleFractalTalbotCarpet => 'Tapis fractal de Talbot';

  @override
  String get catalogTitleFractalTerrainNoise => 'Bruit de terrain fractal';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'Application fractionnaire à cosinus complexe';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Réplicateur de Fredkin B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Ensemble limite fuchsien / quasi fuchsien';

  @override
  String get catalogTitleGalaxyJulia => 'Galaxie de Julia';

  @override
  String get catalogTitleGammaFractal => 'Fractale gamma';

  @override
  String get catalogTitleGaussMap => 'Application de Gauss';

  @override
  String get catalogTitleGaussianPrimeLattice =>
      'Réseau des nombres premiers de Gauss';

  @override
  String get catalogTitleGeneralizedMcMullen => 'McMullen généralisé';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Attracteur de Genesio-Tesi';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'Automate cellulaire de Gerhardt-Schuster-Tyson';

  @override
  String get catalogTitleGingerbreadmanMap =>
      'Application du bonhomme en pain d’épices';

  @override
  String get catalogTitleGloboToroidAttractor => 'Attracteur globo-toroïdal';

  @override
  String get catalogTitleGlynnFractal => 'Fractale de Glynn';

  @override
  String get catalogTitleGnarlB1S1 => 'Nœud B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'Dragon doré';

  @override
  String get catalogTitleGosperCurve => 'Courbe de Gosper';

  @override
  String get catalogTitleGossamerJulia => 'Voile de Julia';

  @override
  String get catalogTitleGrainyJulia => 'Julia granuleuse';

  @override
  String get catalogTitleGrayScottRd => 'Réaction-diffusion de Gray-Scott';

  @override
  String get catalogTitleGreekCrossFractal => 'Fractale en croix grecque';

  @override
  String get catalogTitleGreenbergHastingsCA =>
      'Automate cellulaire de Greenberg-Hastings';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Papillon de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCoralReef =>
      'Récif corallien de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Couronne de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Fleurs de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Galaxie de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Méduse de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLace => 'Dentelle de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Lampe de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraMap => 'Application de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Pieuvre de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Paon de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Hélice de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Oursin de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraShell => 'Coquille de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Crânes de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Spirales de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Tempête de Gumowski-Mira';

  @override
  String get catalogTitleGyroidEchoReliquary =>
      'Reliquaire des échos du gyroïde';

  @override
  String get catalogTitleHTree => 'Arbre en H';

  @override
  String get catalogTitleHadleyCirculation => 'Circulation de Hadley';

  @override
  String get catalogTitleHalfMix23 => 'Mélange à parts égales 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Fractale de Halley';

  @override
  String get catalogTitleHalvorsenAttractor => 'Attracteur de Halvorsen';

  @override
  String get catalogTitleHeartFractal => 'Fractale en cœur';

  @override
  String get catalogTitleHeartJulia => 'Cœur de Julia';

  @override
  String get catalogTitleHenonHeilesEscapeBasins =>
      'Bassins d’échappement de Hénon–Heiles';

  @override
  String get catalogTitleThreeplyMap => 'Application de Threeply';

  @override
  String get catalogTitleHenonMap => 'Application de Hénon';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Anneau de Herman / bande torique de Fatou';

  @override
  String get catalogTitleHermiteFractal => 'Fractale de Hermite';

  @override
  String get catalogTitleHexaflake => 'Flocon hexagonal';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor =>
      'Attracteur hyperchaotique caché';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'Famille de bassins de racines d’ordre supérieur';

  @override
  String get catalogTitleHilbertCurve => 'Courbe de Hilbert';

  @override
  String get catalogTitleHitomezashiStitching => 'Broderie hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'Machine à mélanges';

  @override
  String get catalogTitleHodgepodgeMachineSpiral =>
      'Machine à mélanges (spirale)';

  @override
  String get catalogTitleHofstadterButterfly => 'Papillon de Hofstadter';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'Vie de miel B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Attracteur de Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'Fractale de Householder';

  @override
  String get catalogTitleHydrogenOrbital => 'Orbitale de l’hydrogène';

  @override
  String get catalogTitleHyperbolicChaosGame => 'Jeu du chaos hyperbolique';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'Mandelbrot à cosinus hyperbolique';

  @override
  String get catalogTitleHyperbolicJulia => 'Julia hyperbolique';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'Mandelbrot à sinus hyperbolique';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'Mandelbrot à tangente hyperbolique';

  @override
  String get catalogTitleHyperbolicTiling => 'Pavage hyperbolique';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'Newton hypercomplexe (quaternion z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'Boules de glace B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'KIFS icosaédrique';

  @override
  String get catalogTitleIcosidodecahedralKIFS => 'KIFS icosidodécaédrique';

  @override
  String get catalogTitleIkedaMap => 'Application d’Ikeda';

  @override
  String get catalogTitleImplicitAffineFractalSurface =>
      'Surface fractale affine implicite';

  @override
  String get catalogTitleInfinityJulia => 'Infini de Julia';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'Vie inversée B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'Mandelbrot inversé';

  @override
  String get catalogTitleInverseQuadratic => 'Quadratique inverse';

  @override
  String get catalogTitleInversionFoldLattice => 'Réseau de plis par inversion';

  @override
  String get catalogTitleInversiveLimitSet3D =>
      'Ensemble limite par inversion en 3D';

  @override
  String get catalogTitleInvertedMengerSponge => 'Éponge de Menger inversée';

  @override
  String get catalogTitleJacobiSn => 'Fonction sn de Jacobi';

  @override
  String get catalogTitleJacobiThetaFunctionField =>
      'Champ de la fonction thêta de Jacobi';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'Cube de Jérusalem (coupe 2D)';

  @override
  String get catalogTitleJerusalemCube3D => 'Cube de Jérusalem en 3D';

  @override
  String get catalogTitleJuliaDEGlow =>
      'Lueur de Julia par estimation de distance';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'Pavage log-polaire de Julia';

  @override
  String get catalogTitleJumpingJackJulia => 'Pantin sauteur de Julia';

  @override
  String get catalogTitleKIFSMengerSponge => 'Éponge de Menger KIFS';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'Tétraèdre de Sierpiński KIFS';

  @override
  String get catalogTitleKIFSSnowflake3D => 'Flocon de neige 3D KIFS';

  @override
  String get catalogTitleKaleidoscopeBasic => 'Kaléidoscope simple';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'Kaléidoscope de cristal';

  @override
  String get catalogTitleKaleidoscopeFlower => 'Kaléidoscope floral';

  @override
  String get catalogTitleKaleidoscopeFractal => 'Kaléidoscope fractal';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'Kaléidoscope géométrique';

  @override
  String get catalogTitleKaleidoscopeJewel => 'Kaléidoscope de joyaux';

  @override
  String get catalogTitleKaleidoscopeJulia => 'Kaléidoscope de Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => 'Kaléidoscope mandala';

  @override
  String get catalogTitleKaleidoscopeNebula => 'Kaléidoscope nébuleux';

  @override
  String get catalogTitleKaleidoscopeRays => 'Kaléidoscope à rayons';

  @override
  String get catalogTitleKaleidoscopeRing => 'Kaléidoscope en anneau';

  @override
  String get catalogTitleKaleidoscopeRosette => 'Kaléidoscope en rosace';

  @override
  String get catalogTitleKaleidoscopeSnowflake => 'Kaléidoscope en flocon';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'Kaléidoscope en spirale';

  @override
  String get catalogTitleKaleidoscopeStar => 'Kaléidoscope en étoile';

  @override
  String get catalogTitleKaleidoscopeWave => 'Kaléidoscope en vagues';

  @override
  String get catalogTitleKaliMandala => 'Mandala de Kali';

  @override
  String get catalogTitleKickedHarperResonanceWeb =>
      'Réseau de résonances de Harper à impulsions';

  @override
  String get catalogTitleKickedRotator => 'Rotateur à impulsions';

  @override
  String get catalogTitleKlausmeierVegetation => 'Végétation de Klausmeier';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'Champ modulaire du j-invariant de Klein';

  @override
  String get catalogTitleKleinianLimitSet => 'Ensemble limite kleinien';

  @override
  String get catalogTitleKleinianSchottkyNecklace =>
      'Collier kleinien / de Schottky';

  @override
  String get catalogTitleKochAntiSnowflake => 'Anti-flocon de Koch';

  @override
  String get catalogTitleKochSnowflake => 'Flocon de Koch';

  @override
  String get catalogTitleLSystemPlantsTrees =>
      'Plantes / arbres par L-systèmes';

  @override
  String get catalogTitleLaceworkJulia => 'Dentelle de Julia';

  @override
  String get catalogTitleLacunaryNaturalBoundary =>
      'Frontière naturelle d’une série lacunaire';

  @override
  String get catalogTitleLaguerreFractal => 'Fractale de Laguerre';

  @override
  String get catalogTitleLambdaFractal => 'Fractale lambda';

  @override
  String get catalogTitleLambdaWFractal => 'Fractale lambda W';

  @override
  String get catalogTitleLandRushB35S234578 =>
      'Ruée vers les terres B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Fourmi de Langton';

  @override
  String get catalogTitleLattesMapJuliaSet =>
      'Ensemble de Julia de l’application de Lattès';

  @override
  String get catalogTitleLegendreFractal => 'Fractale de Legendre';

  @override
  String get catalogTitleLevyCCurve => 'Courbe en C de Lévy';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'Vol de Lévy / trajectoires browniennes';

  @override
  String get catalogTitleLevyTapestry => 'Tapisserie de Lévy';

  @override
  String get catalogTitleLichtenbergGrowth => 'Croissance de Lichtenberg';

  @override
  String get catalogTitleLifeLikeB0123S => 'Variante du jeu de la vie B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'Variante du jeu de la vie B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'Variante du jeu de la vie B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'Variante du jeu de la vie B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'Variante du jeu de la vie B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'Variante du jeu de la vie B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'Variante du jeu de la vie B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'Variante du jeu de la vie B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'Variante du jeu de la vie B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'Variante du jeu de la vie B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'Variante du jeu de la vie B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'Variante du jeu de la vie B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'Variante du jeu de la vie B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'Variante du jeu de la vie B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'Variante du jeu de la vie B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'Variante du jeu de la vie B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'Variante du jeu de la vie B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'Variante du jeu de la vie B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'Vie sans mort B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'Éclair de Julia';

  @override
  String get catalogTitleLiuChaoticSystem => 'Système chaotique de Liu';

  @override
  String get catalogTitleLiuChenAttractor => 'Attracteur de Liu-Chen';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'Vivre libre ou mourir B2/S0';

  @override
  String get catalogTitleLogSpiralFractal =>
      'Fractale en spirale logarithmique';

  @override
  String get catalogTitleLogisticLyapunov => 'Exposant de Lyapunov logistique';

  @override
  String get catalogTitleLongLifeB345S5 => 'Longue vie B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Attracteur de Lorenz (2D)';

  @override
  String get catalogTitleLorenzSystem => 'Système de Lorenz';

  @override
  String get catalogTitleLoziClassic => 'Lozi classique';

  @override
  String get catalogTitleLoziCompact => 'Lozi compact';

  @override
  String get catalogTitleLoziEdge => 'Bord de Lozi';

  @override
  String get catalogTitleLoziMap => 'Application de Lozi';

  @override
  String get catalogTitleLoziSaddle => 'Selle de Lozi';

  @override
  String get catalogTitleLoziStrange => 'Lozi étrange';

  @override
  String get catalogTitleLoziWide => 'Lozi étendu';

  @override
  String get catalogTitleLuChenAttractor => 'Attracteur de Lu-Chen';

  @override
  String get catalogTitleLuSystem => 'Système de Lü';

  @override
  String get catalogTitleLuminousFoldLattice => 'Réseau de plis lumineux';

  @override
  String get catalogTitleLyapunovFractal => 'Fractale de Lyapunov';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Fractale Magnet (type I)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Fractale Magnet (type II)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Fractale Magnet (type III)';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet de type I';

  @override
  String get catalogTitleMagneticPendulum => 'Pendule magnétique';

  @override
  String get catalogTitleManAirFire => 'Homme-Air-Feu';

  @override
  String get catalogTitleMandelJuliaDual => 'Duo Mandel-Julia';

  @override
  String get catalogTitleMandelStepEscape => 'Échappement par étapes de Mandel';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'Mandelbar cubique (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion =>
      'Inversion de forme de Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg =>
      'Courbure moyenne de Mandelbrot';

  @override
  String get catalogTitleMandelbrotDEGlow =>
      'Lueur de Mandelbrot par estimation de distance';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot à gradient dur';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Pavage log-polaire de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mélange de Mandelbrot 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mélange de Mandelbrot 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mélange de Mandelbrot 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mélange de Mandelbrot 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mélange de Mandelbrot 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 =>
      'Mélange triple de Mandelbrot 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 =>
      'Mélange triple de Mandelbrot 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 =>
      'Mélange triple de Mandelbrot 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mélange de Mandelbrot 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'Mélange triple équilibré de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'Mélange triple fractionnaire de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'Mélange triple de Mandelbrot à queue inverse';

  @override
  String get catalogTitleMandelbrotMixJulia23 =>
      'Mélange de Mandelbrot et Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mélange de Mandelbrot et Julia en dendrite';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Piège orbital de Mandelbrot';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'Tapis de percolation de Mandelbrot';

  @override
  String get catalogTitleMandelbrotSimple => 'Mandelbrot simple';

  @override
  String get catalogTitleMandelbrotStripeAverage =>
      'Moyenne des bandes de Mandelbrot';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot texturé';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Colliers de Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'Fractale Manowar';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong (classique)';

  @override
  String get catalogTitleMartinHopalongCloud => 'Nuage de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Cristal de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Diamant de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Galaxie de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Mosaïque de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongRosette => 'Rosace de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpider => 'Araignée de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Spirale de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongStorm => 'Tempête de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongTight => 'Martin Hopalong resserré';

  @override
  String get catalogTitleMartinHopalongVortex => 'Vortex de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongWide => 'Martin Hopalong étendu';

  @override
  String get catalogTitleMatrixLogisticSpectrum =>
      'Spectre logistique matriciel';

  @override
  String get catalogTitleMazeB3S12345 => 'Labyrinthe B3/S12345';

  @override
  String get catalogTitleMazeCA => 'Automate cellulaire labyrinthe';

  @override
  String get catalogTitleMazeJulia => 'Labyrinthe de Julia';

  @override
  String get catalogTitleMazeWithMiceB37S12345 =>
      'Labyrinthe aux souris B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'Application de McMullen';

  @override
  String get catalogTitleMcWorterSPentigree => 'Pentigree de McWorter';

  @override
  String get catalogTitleMedusaJulia => 'Méduse de Julia';

  @override
  String get catalogTitleMengerCross3D => 'Croix de Menger en 3D';

  @override
  String get catalogTitleMengerGeode => 'Géode de Menger';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'Éponge de Menger (coupe 2D)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Éponge de Menger (tranche 3D)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'Julia à sinus méromorphe (z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'Prédateurs et proies de Mimura-Murray';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Fonction point d’interrogation de Minkowski / Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot =>
      'Mélange dégénéré (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Nid d’échos de Möbius';

  @override
  String get catalogTitleMobiusRotationAngle07 =>
      'Angle de rotation de Möbius 0,7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'Julia par transformation de Möbius';

  @override
  String get catalogTitleModularTimesTable =>
      'Table de multiplication modulaire';

  @override
  String get catalogTitleMondrianSubdivision => 'Subdivision de Mondrian';

  @override
  String get catalogTitleMooreCurve => 'Courbe de Moore';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Attracteur de Moore-Spiegel';

  @override
  String get catalogTitleMoselySnowflake => 'Flocon de Mosely';

  @override
  String get catalogTitleMoselySnowflakeHeavier =>
      'Flocon de Mosely (plus dense)';

  @override
  String get catalogTitleMoveB368S245 => 'Mouvement B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'Cascade de plasma multifractale';

  @override
  String get catalogTitleMultiminSlice00 => 'Coupe Multimin 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Coupe Multimin 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Coupe Multimin 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Coupe Multimin 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Coupe cubique Multirot';

  @override
  String get catalogTitleMultirotSixPlaneCut => 'Coupe Multirot à six plans';

  @override
  String get catalogTitleNearBoundaryJulia => 'Julia près de la frontière';

  @override
  String get catalogTitleNearElephantJulia => 'Julia près de l’éléphant';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot (approx.)';

  @override
  String get catalogTitleNewtonCosineEscape =>
      'Échappement de Newton à cosinus';

  @override
  String get catalogTitleNewtonFlowStreamlines =>
      'Lignes de courant du flot de Newton';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Fractale de Newton (z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Fractale de Newton (z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor =>
      'Attracteur de Newton-Leipnik';

  @override
  String get catalogTitleNewtonParameterPlane =>
      'Plan des paramètres de Newton';

  @override
  String get catalogTitleNorthernLightJulia => 'Aurore boréale de Julia';

  @override
  String get catalogTitleNoseHooverAttractor => 'Attracteur de Nosé-Hoover';

  @override
  String get catalogTitleNovaCubic => 'Nova cubique';

  @override
  String get catalogTitleNovaCubicJulia => 'Julia de Nova cubique';

  @override
  String get catalogTitleNovaDegree5 => 'Nova de degré 5';

  @override
  String get catalogTitleNovaDegree5Julia => 'Julia de Nova de degré 5';

  @override
  String get catalogTitleOctahedralCrystalBloom =>
      'Floraison cristalline octaédrique';

  @override
  String get catalogTitleOctahedronFlake => 'Flocon d’octaèdres';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'Piège orbital : hypocycloïde à 3 rebroussements';

  @override
  String get catalogTitleOrbitTrap5PointStar =>
      'Piège orbital : étoile à 5 branches';

  @override
  String get catalogTitleOrbitTrapAstroid => 'Piège orbital : astroïde';

  @override
  String get catalogTitleOrbitTrapCardioid => 'Piège orbital : cardioïde';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'Piège orbital : tiges circulaires de Pickover';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'Piège orbital : formes combinées';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'Piège orbital : anneaux concentriques';

  @override
  String get catalogTitleOrbitTrapCross => 'Piège orbital en croix';

  @override
  String get catalogTitleOrbitTrapEpicycloid => 'Piège orbital : épicycloïde';

  @override
  String get catalogTitleOrbitTrapFieldLines =>
      'Piège orbital : lignes de champ';

  @override
  String get catalogTitleOrbitTrapHeartCurve =>
      'Piège orbital : courbe en cœur';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'Piège orbital : réseau hexagonal';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'Piège orbital : axe imaginaire';

  @override
  String get catalogTitleOrbitTrapLemniscate => 'Piège orbital : lemniscate';

  @override
  String get catalogTitleOrbitTrapLimacon => 'Piège orbital : limaçon';

  @override
  String get catalogTitleOrbitTrapPoint => 'Piège orbital ponctuel';

  @override
  String get catalogTitleOrbitTrapPointCustom =>
      'Piège orbital : point personnalisé';

  @override
  String get catalogTitleOrbitTrapPointOrigin => 'Piège orbital : origine';

  @override
  String get catalogTitleOrbitTrapRealAxisLine => 'Piège orbital : axe réel';

  @override
  String get catalogTitleOrbitTrapRing => 'Piège orbital en anneau';

  @override
  String get catalogTitleOrbitTrapRoseCurve => 'Piège orbital : rosace';

  @override
  String get catalogTitleOrbitTrapSpiral => 'Piège orbital : spirale';

  @override
  String get catalogTitleOrbitTrapSquare => 'Piège orbital : carré';

  @override
  String get catalogTitleOrbitTrapSquareLattice =>
      'Piège orbital : réseau carré';

  @override
  String get catalogTitleOrbitTrapTextA => 'Piège orbital : lettre A';

  @override
  String get catalogTitleOrbitTrapTextM => 'Piège orbital : lettre M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'Ostrowski au carré (ordre 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli =>
      'Couronnes de Mandelbrot p-adiques';

  @override
  String get catalogTitlePaperfoldingCurveAtlas =>
      'Atlas des courbes de pliage de papier';

  @override
  String get catalogTitlePappusChain => 'Chaîne de Pappus';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'Julia à pétale parabolique (Leau-Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'Fractales arithmétiques de Pascal / Ulam';

  @override
  String get catalogTitlePeanoCurve => 'Courbe de Peano';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'Vie piétonne B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Pavage de Penrose (P3)';

  @override
  String get catalogTitlePentaflake => 'Flocon pentagonal';

  @override
  String get catalogTitlePercolationCluster => 'Amas de percolation';

  @override
  String get catalogTitlePeriod3Julia => 'Julia de période 3';

  @override
  String get catalogTitlePeriod4Julia => 'Julia de période 4';

  @override
  String get catalogTitlePeriod5Julia => 'Julia de période 5';

  @override
  String get catalogTitlePeriod6Julia => 'Julia de période 6';

  @override
  String get catalogTitlePeriod7Julia => 'Julia de période 7';

  @override
  String get catalogTitlePeriod8Julia => 'Julia de période 8';

  @override
  String get catalogTitlePeriod9Julia => 'Julia de période 9';

  @override
  String get catalogTitlePerpBSCubicJulia =>
      'Julia de BS cubique perpendiculaire';

  @override
  String get catalogTitlePerpendicularBS4 => 'BS⁴ perpendiculaire';

  @override
  String get catalogTitlePerpendicularBS5 => 'BS⁵ perpendiculaire';

  @override
  String get catalogTitlePerpendicularBSCubic => 'BS cubique perpendiculaire';

  @override
  String get catalogTitlePerpendicularBSJulia => 'Julia de BS perpendiculaire';

  @override
  String get catalogTitlePerpendicularBuffalo => 'Buffalo perpendiculaire';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'Burning Ship perpendiculaire';

  @override
  String get catalogTitlePerpendicularCeltic => 'Celtique perpendiculaire';

  @override
  String get catalogTitlePerpendicularCelticCubic =>
      'Celtique cubique perpendiculaire';

  @override
  String get catalogTitlePerpendicularJulia => 'Julia perpendiculaire';

  @override
  String get catalogTitlePerpendicularMandelbrot =>
      'Mandelbrot perpendiculaire';

  @override
  String get catalogTitlePerpendicularShipJulia =>
      'Julia du navire perpendiculaire';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Attracteur de Peter de Jong';

  @override
  String get catalogTitlePhasePortrait => 'Portrait de phase';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Julia de Phoenix';

  @override
  String get catalogTitlePickoverBiomorph => 'Biomorphe de Pickover';

  @override
  String get catalogTitlePinwheelTiling => 'Pavage en moulin à vent';

  @override
  String get catalogTitlePlowWorldB378S012345678 =>
      'Monde labouré B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Pavage du disque de Poincaré';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Hybride Pola-Sierpiński';

  @override
  String get catalogTitlePolarCowlick => 'Épi polaire';

  @override
  String get catalogTitlePolygonWhirlPentagon =>
      'Tourbillon polygonal (pentagone)';

  @override
  String get catalogTitlePolygonWhirlSquare => 'Tourbillon polygonal (carré)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'Champ de Julia du polylogarithme';

  @override
  String get catalogTitlePopcornFractal => 'Fractale pop-corn';

  @override
  String get catalogTitlePowerSumFractal => 'Fractale de somme de puissances';

  @override
  String get catalogTitlePrison => 'Prison';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Mosaïque ternaire de Prouhet';

  @override
  String get catalogTitlePseudoKleinian => 'Pseudo-kleinien';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'Pseudo-vie B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'Boule casse-tête';

  @override
  String get catalogTitlePythagorasCubeTree => 'Arbre de cubes de Pythagore';

  @override
  String get catalogTitlePythagoreanTree => 'Arbre de Pythagore';

  @override
  String get catalogTitleQExponentialJuliaField =>
      'Champ de Julia de la q-exponentielle';

  @override
  String get catalogTitleQiChaoticSystem => 'Système chaotique de Qi';

  @override
  String get catalogTitleQiChenAttractor => 'Attracteur de Qi-Chen';

  @override
  String get catalogTitleQuadraticKochIsland => 'Île de Koch quadratique';

  @override
  String get catalogTitleQuasicrystalInterference =>
      'Interférences de quasi-cristaux';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'Julia quaternionique (coupe 2D)';

  @override
  String get catalogTitleQuaternionJulia3D => 'Julia quaternionique en 3D';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'Mandelbrot quaternionique en 3D';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Attracteur de Rabinovich-Fabrikant';

  @override
  String get catalogTitleRadialCubicMap => 'Application cubique radiale';

  @override
  String get catalogTitleRationalMapFractal =>
      'Fractale d’application rationnelle';

  @override
  String get catalogTitleRationalMapZ3C => 'Application rationnelle z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => 'Application rationnelle z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => 'Application rationnelle z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes =>
      'Rayons de phyllotaxie rationnelle';

  @override
  String get catalogTitleRauzyFractal => 'Fractale de Rauzy';

  @override
  String get catalogTitleRayleighBenardAttractor =>
      'Attracteur de Rayleigh-Bénard';

  @override
  String get catalogTitleRecursiveAqueduct => 'Aqueduc récursif';

  @override
  String get catalogTitleRecursiveArcanaFrames =>
      'Cadres récursifs des arcanes';

  @override
  String get catalogTitleRecursiveCubeFrame => 'Arêtes d’un cube récursif';

  @override
  String get catalogTitleRecursiveOctagramField =>
      'Champ d’octagrammes récursifs';

  @override
  String get catalogTitleRecursivePagoda => 'Pagode récursive';

  @override
  String get catalogTitleRecursiveRingCircles => 'Anneaux récursifs de cercles';

  @override
  String get catalogTitleRecursiveStarRosette => 'Rosace étoilée récursive';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'Effet de lentille relativiste d’un trou noir';

  @override
  String get catalogTitleRepTileExplorer =>
      'Explorateur de tuiles autoréplicantes';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'Réplicateur 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'Réplicateur B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'Automate cellulaire réplicateur';

  @override
  String get catalogTitleRidgedFractalMountains =>
      'Montagnes fractales à crêtes';

  @override
  String get catalogTitleRiemannZetaFractal =>
      'Fractale de la fonction zêta de Riemann';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Bassins de Newton de la fonction zêta de Riemann';

  @override
  String get catalogTitleRikitakeDynamo => 'Dynamo de Rikitake';

  @override
  String get catalogTitleRingOfRings => 'Anneau d’anneaux';

  @override
  String get catalogTitleRobinsonAttractor => 'Attracteur de Robinson';

  @override
  String get catalogTitleRosslerAttractor => 'Attracteur de Rössler';

  @override
  String get catalogTitleRosslerAttractor2D => 'Attracteur de Rössler (2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Attracteur de Rucklidge';

  @override
  String get catalogTitleRule150LinearCA =>
      'Automate cellulaire linéaire de règle 150';

  @override
  String get catalogTitleRule90LinearCA =>
      'Automate cellulaire linéaire de règle 90';

  @override
  String get catalogTitleSakaryaAttractor => 'Attracteur de Sakarya';

  @override
  String get catalogTitleSchottkyLimitSet => 'Ensemble limite de Schottky';

  @override
  String get catalogTitleSchroderSFractal => 'Fractale de Schröder';

  @override
  String get catalogTitleScrollWavesAttractor =>
      'Attracteur à ondes en volutes';

  @override
  String get catalogTitleSeahorseValleyJulia =>
      'Julia de la vallée des hippocampes';

  @override
  String get catalogTitleSeashellHorn => 'Coquillage en corne';

  @override
  String get catalogTitleSecantCosecantMap => 'Application sécante/cosécante';

  @override
  String get catalogTitleSecantFractal => 'Fractale de la sécante';

  @override
  String get catalogTitleSecantJulia => 'Julia à sécante';

  @override
  String get catalogTitleSecantMandelbrot => 'Mandelbrot à sécante';

  @override
  String get catalogTitleSeedsCA => 'Automate cellulaire à graines';

  @override
  String get catalogTitleSeedsCAB2S => 'Automate cellulaire à graines B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'Fractale auto-affine de type fini';

  @override
  String get catalogTitleServiettesB234S => 'Serviettes B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'Julia au module de forme';

  @override
  String get catalogTitleSharkFin => 'Aileron de requin';

  @override
  String get catalogTitleShimizuMoriokaAttractor =>
      'Attracteur de Shimizu-Morioka';

  @override
  String get catalogTitleSiegelDiskJulia => 'Julia à disque de Siegel';

  @override
  String get catalogTitleSierpinskiArrowhead =>
      'Pointe de flèche de Sierpiński';

  @override
  String get catalogTitleSierpinskiCarpet => 'Tapis de Sierpiński';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Julia à courbe de Sierpiński';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'Julia rationnelle de Sierpiński';

  @override
  String get catalogTitleSierpinskiOctahedron3D =>
      'Octaèdre de Sierpiński en 3D';

  @override
  String get catalogTitleSierpinskiPentagon => 'Pentagone de Sierpiński';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Tétraèdre de Sierpiński (projection 2D)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Triangle de Sierpiński';

  @override
  String get catalogTitleSineJulia => 'Julia à sinus';

  @override
  String get catalogTitleSineMandelbrot => 'Mandelbrot à sinus';

  @override
  String get catalogTitleSineMapLyapunov =>
      'Exposant de Lyapunov de l’application sinus';

  @override
  String get catalogTitleSingularity => 'Singularité';

  @override
  String get catalogTitleSinhFractal => 'Fractale en sinh';

  @override
  String get catalogTitleSinhJulia => 'Julia en sinh';

  @override
  String get catalogTitleSinhMandelbrot => 'Mandelbrot en sinh';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'Goutte lente B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'Taches lentes B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'Cristal de neige';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'Flocons B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'Fractale spatiale';

  @override
  String get catalogTitleSparseDustJulia => 'Julia en poussière éparse';

  @override
  String get catalogTitleSphereflake => 'Flocon de sphères';

  @override
  String get catalogTitleSphericalChaosGame => 'Jeu du chaos sphérique';

  @override
  String get catalogTitleSphinxTiling => 'Pavage du sphinx';

  @override
  String get catalogTitleSpiderFractal => 'Fractale araignée';

  @override
  String get catalogTitleSpiderJulia => 'Araignée de Julia';

  @override
  String get catalogTitleSpiralJulia => 'Spirale de Julia';

  @override
  String get catalogTitleSplitComplexFractal =>
      'Fractale des nombres hyperboliques';

  @override
  String get catalogTitleSpringJulia => 'Ressort de Julia';

  @override
  String get catalogTitleSprottCaseA => 'Cas de Sprott A';

  @override
  String get catalogTitleSprottCaseB => 'Cas de Sprott B';

  @override
  String get catalogTitleSprottCaseC => 'Cas de Sprott C';

  @override
  String get catalogTitleSprottCaseD => 'Cas de Sprott D';

  @override
  String get catalogTitleSprottCaseE => 'Cas de Sprott E';

  @override
  String get catalogTitleSprottCaseF => 'Cas de Sprott F';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'Modèle de Turing à carrés stables';

  @override
  String get catalogTitleStainsB3678S235678 => 'Taches B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov =>
      'Application standard (Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'Application standard (Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'Application standard K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'Application standard K=6.0';

  @override
  String get catalogTitleStarJulia => 'Étoile de Julia';

  @override
  String get catalogTitleSteffensenOrder8 => 'Steffensen d’ordre 8';

  @override
  String get catalogTitleSteinerChain => 'Chaîne de Steiner';

  @override
  String get catalogTitleStrangeNonchaoticAttractor =>
      'Attracteur étrange non chaotique';

  @override
  String get catalogTitleSubstitutionDiffractionField =>
      'Champ de diffraction par substitution';

  @override
  String get catalogTitleSuperexponential => 'Superexponentielle';

  @override
  String get catalogTitleSuperformulaBloom => 'Floraison par superformule';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'Métamorphose superfractale (IFS aléatoire)';

  @override
  String get catalogTitleSvenssonArc => 'Arc de Svensson';

  @override
  String get catalogTitleSvenssonAttractor => 'Attracteur de Svensson';

  @override
  String get catalogTitleSvenssonBay => 'Baie de Svensson';

  @override
  String get catalogTitleSvenssonBloom => 'Floraison de Svensson';

  @override
  String get catalogTitleSvenssonClassic => 'Svensson classique';

  @override
  String get catalogTitleSvenssonCoral => 'Corail de Svensson';

  @override
  String get catalogTitleSvenssonCyclone => 'Cyclone de Svensson';

  @override
  String get catalogTitleSvenssonDisk => 'Disque de Svensson';

  @override
  String get catalogTitleSvenssonEye => 'Œil de Svensson';

  @override
  String get catalogTitleSvenssonFan => 'Éventail de Svensson';

  @override
  String get catalogTitleSvenssonHalo => 'Halo de Svensson';

  @override
  String get catalogTitleSvenssonIris => 'Iris de Svensson';

  @override
  String get catalogTitleSvenssonLace => 'Dentelle de Svensson';

  @override
  String get catalogTitleSvenssonMandala => 'Mandala de Svensson';

  @override
  String get catalogTitleSvenssonMist => 'Brume de Svensson';

  @override
  String get catalogTitleSvenssonNet => 'Filet de Svensson';

  @override
  String get catalogTitleSvenssonPetals => 'Pétales de Svensson';

  @override
  String get catalogTitleSvenssonStorm => 'Tempête de Svensson';

  @override
  String get catalogTitleSvenssonTornado => 'Tornade de Svensson';

  @override
  String get catalogTitleSvenssonTwist => 'Torsion de Svensson';

  @override
  String get catalogTitleSvenssonWave => 'Vague de Svensson';

  @override
  String get catalogTitleSwirlJulia => 'Tourbillon de Julia';

  @override
  String get catalogTitleSymmetricIcon => 'Icône symétrique';

  @override
  String get catalogTitleTORTOISEToroidalFractal =>
      'Fractale toroïdale TORTOISE';

  @override
  String get catalogTitleTSUCSAttractor => 'Attracteur TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'Fractale en équerre';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi / blanc-manger / escalier du diable';

  @override
  String get catalogTitleTalisFractal => 'Fractale de Talis';

  @override
  String get catalogTitleTamariAttractor => 'Attracteur de Tamari';

  @override
  String get catalogTitleTangentFractal => 'Fractale tangente';

  @override
  String get catalogTitleTangentJulia => 'Julia à tangente';

  @override
  String get catalogTitleTangentMandelbrot => 'Mandelbrot à tangente';

  @override
  String get catalogTitleTanhJulia => 'Julia en tanh';

  @override
  String get catalogTitleTanhMandelbrot => 'Mandelbrot en tanh';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Fractale en série de Taylor';

  @override
  String get catalogTitleTempestAuroraTides => 'Marées d’aurores en tempête';

  @override
  String get catalogTitleTentMap => 'Application tente';

  @override
  String get catalogTitleTerdragon => 'Terdragon';

  @override
  String get catalogTitleTernaryCayleyLumen => 'Lumière ternaire de Cayley';

  @override
  String get catalogTitleTessarineJulia => 'Julia tessarine';

  @override
  String get catalogTitleTetrahedralOrbitLantern =>
      'Lanterne à orbite tétraédrique';

  @override
  String get catalogTitleTetrationFractal => 'Fractale de tétration';

  @override
  String get catalogTitleTgladSFormula => 'Formule de Tglad';

  @override
  String get catalogTitleTheHatMonotile => 'Tuile unique du chapeau';

  @override
  String get catalogTitleTheSpectreMonotile => 'Tuile unique du spectre';

  @override
  String get catalogTitleThistleJulia => 'Chardon de Julia';

  @override
  String get catalogTitleThomaePopcornFunction => 'Fonction pop-corn de Thomae';

  @override
  String get catalogTitleThomasAttractor => 'Attracteur de Thomas';

  @override
  String get catalogTitleThueMorseQuilt => 'Mosaïque de Thue-Morse';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'Mandelbulb modulé dans le temps';

  @override
  String get catalogTitleTinkerbellClassic => 'Tinkerbell classique';

  @override
  String get catalogTitleTinkerbellDistorted => 'Tinkerbell déformé';

  @override
  String get catalogTitleTinkerbellMap => 'Application de Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'Anneau de Tinkerbell';

  @override
  String get catalogTitleTinkerbellWing => 'Aile de Tinkerbell';

  @override
  String get catalogTitleTranscendentalSin => 'Sinus transcendant';

  @override
  String get catalogTitleTricornCubic => 'Tricorn cubique';

  @override
  String get catalogTitleTricornCubicJulia => 'Julia de Tricorn cubique';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'Pavage log-polaire de Tricorn';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Mosaïque fractale de Truchet';

  @override
  String get catalogTitleTurmite => 'Turmite';

  @override
  String get catalogTitleTwinDragon => 'Dragon jumeau';

  @override
  String get catalogTitleTwinSpiralJulia => 'Double spirale de Julia';

  @override
  String get catalogTitleTwistedRingCircles => 'Cercles en anneau torsadé';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Automates d’Ulam-Warburton / des cure-dents';

  @override
  String get catalogTitleUndefinedFractal => 'Fractale indéfinie';

  @override
  String get catalogTitleVase => 'Vase';

  @override
  String get catalogTitleVicsekFractal => 'Fractale de Vicsek';

  @override
  String get catalogTitleVirialFractal => 'Fractale du viriel';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Phyllotaxie de Vogel';

  @override
  String get catalogTitleVoronoiFractalCrackle =>
      'Craquelures fractales de Voronoï';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'Visualisation des bassins de Wada / criblés';

  @override
  String get catalogTitleWalledCitiesB45678S2345 =>
      'Villes fortifiées B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Attracteur de Wang-Sun';

  @override
  String get catalogTitleWangSunCangAttractor => 'Attracteur de Wang-Sun-Cang';

  @override
  String get catalogTitleWashedAway => 'Emporté par les eaux';

  @override
  String get catalogTitleWeierstrassElliptic =>
      'Fonction elliptique de Weierstrass';

  @override
  String get catalogTitleWeierstrassFunction => 'Fonction de Weierstrass';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Fonction de Weierstrass (a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Racines de Weierstrass';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'Ensemble limite de perles en nœud sauvage';

  @override
  String get catalogTitleWolframRule30 => 'Règle 30 de Wolfram';

  @override
  String get catalogTitleXORMunchingSquares => 'Carrés grignoteurs XOR';

  @override
  String get catalogTitleYuWangAttractor => 'Attracteur de Yu-Wang';

  @override
  String get catalogTitleZOrderCurveMorton => 'Courbe en Z (Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'Application de Zaslavskii';

  @override
  String get catalogTitleZaslavskyMap => 'Application de Zaslavsky';

  @override
  String get catalogTitleZhouChenAttractor => 'Attracteur de Zhou-Chen';

  @override
  String get catalogTitleZigZagJulia => 'Julia en zigzag';

  @override
  String get catalogTitleZonePlateMoire => 'Moiré de lentille à zones';

  @override
  String get tabExplore => 'Explorer';

  @override
  String get gaussianWalk => 'Marche';

  @override
  String get gaussianZoomIn => 'Zoom avant';

  @override
  String get gaussianZoomOut => 'Zoom arrière';

  @override
  String get gaussianMapOnly =>
      'Carte bornée exacte : la marche et la recherche de composantes ne sont pas encore disponibles.';

  @override
  String gaussianDomain(int bound) {
    return 'Domaine calculé B=$bound : −B ≤ a,b ≤ B ; aucun calcul au-delà';
  }

  @override
  String get gaussianComputing => 'Calcul exact des nombres premiers…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nombres premiers exacts',
      one: '$count nombre premier exact',
    );
    return 'Calcul terminé : $_temp0';
  }

  @override
  String get gaussianError =>
      'Échec du calcul. Réessayez ou réduisez le domaine.';

  @override
  String get gaussianBound => 'Demi-largeur B du domaine (1–128)';

  @override
  String get gaussianInvalidBound => 'Saisissez un entier de 1 à 128.';

  @override
  String get gaussianCoordinates =>
      'Saisissez des coordonnées entières a et b.';

  @override
  String get gaussianSelect => 'Sélectionner le candidat';

  @override
  String get gaussianSetStart => 'Définir le départ';

  @override
  String get gaussianStepLimit => 'Carré du pas maximal';

  @override
  String get gaussianPlay => 'Animer la croissance du rayon';

  @override
  String get gaussianPause => 'Suspendre la croissance du rayon';

  @override
  String get gaussianStep => 'Avancer jusqu’au candidat';

  @override
  String get gaussianUndo => 'Annuler le pas';

  @override
  String get gaussianResetPath => 'Réinitialiser le trajet';

  @override
  String get gaussianBoundaryUnknown =>
      ' · prolongement possible au-delà de la limite';

  @override
  String get gaussianBoundaryContained =>
      ' · aucun contact détecté avec la limite';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pas',
      one: '$steps pas',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size nombres premiers',
      one: '$size nombre premier',
    );
    return 'Trajet : $_temp0 · composante : $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pas',
      one: '$steps pas',
    );
    return 'Départ : ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'Candidat : ($a, $b) · norme $norm · $state';
  }

  @override
  String get gaussianPrime => 'Nombre premier de Gauss';

  @override
  String get gaussianComposite => 'n’est pas un nombre premier de Gauss';

  @override
  String get gaussianUncomputed => 'non calculé — hors du domaine';

  @override
  String get gaussianUnavailable =>
      'Les effets, la comparaison et l’analyse de Fourier ne sont disponibles qu’en mode Explorer.';

  @override
  String get gaussianAbout => 'Principes mathématiques';

  @override
  String get gaussianMath =>
      'Hors des axes, a+bi est premier si a²+b² est un nombre premier ordinaire. Sur un axe, la valeur absolue de la coordonnée non nulle doit être un nombre premier congru à 3 modulo 4. L’origine et les unités sont exclues. Cette carte finie ne prouve aucun théorème sur les douves de Gauss dans le plan infini.';

  @override
  String get quaternionBack => 'Retour à la carte de Gauss';

  @override
  String get quaternionTitle => 'Coupe des quaternions de norme première';

  @override
  String quaternionDisclosure(int slice) {
    return 'Points entiers (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² est un nombre premier ordinaire ; uniquement pour la coupe à d fixe.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'Sélection : ($a, $b, $c, $d) · norme $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pas',
      one: '$steps pas',
    );
    return 'Marche : $_temp0 · composante de taille $size · uniquement à d=$slice fixe · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue =>
      'prolongement possible au-delà de la limite';

  @override
  String get quaternionBoundaryContained => 'frontière contenue dans la coupe';

  @override
  String quaternionStepLimit(int limit) {
    return 'Limite du carré du pas : $limit';
  }

  @override
  String get quaternionStep => 'Avancer';

  @override
  String get quaternionUndo => 'Annuler le pas';

  @override
  String get quaternionResetPath => 'Réinitialiser le trajet';

  @override
  String get quaternionCapture => 'Capturer en PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'Passez à la vue 3D pour capturer le graphique en PNG.';

  @override
  String get quaternionCaptured => 'Vue à d fixe capturée en PNG';

  @override
  String get quaternionDecreaseSlice => 'Diminuer la valeur fixe de d';

  @override
  String get quaternionIncreaseSlice => 'Augmenter la valeur fixe de d';

  @override
  String get quaternionCoordinateList => 'Liste des coordonnées';

  @override
  String get quaternionView3d => 'Vue 3D';

  @override
  String get quaternionResetView => 'Réinitialiser la vue';

  @override
  String get quaternionNormLegend =>
      'Légende des normes : seuls les points dont la norme est un nombre premier ordinaire sont affichés. Tourner la caméra modifie la projection, pas l’appartenance à l’ensemble.';

  @override
  String get quaternionPointsSemantic =>
      'Points représentant des quaternions de norme première. Utilisez les flèches pour faire pivoter la vue et la liste des coordonnées pour sélectionner les points superposés.';

  @override
  String get quaternionListSemantic =>
      'Coordonnées des quaternions de norme première. Activez une ligne pour afficher un aperçu du point.';

  @override
  String get tabFavorites => 'Favoris';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String get settingsLanguageSaveFailed =>
      'Impossible d’enregistrer la langue. Réessayez.';

  @override
  String get settingsPreferenceSaveFailed =>
      'Impossible d’enregistrer cette modification. Réessayez.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get catalogTitle => 'Catalogue de fractales';

  @override
  String get semanticExploreCatalog => 'Explorer le catalogue';

  @override
  String get viewerBackToCatalog => 'Retour au catalogue';

  @override
  String get viewerAddToFavorites => 'Ajouter aux favoris';

  @override
  String get viewerRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get autoExploreSaveView => 'Enregistrer cette vue';

  @override
  String get viewerAddedToFavorites => 'Ajout aux favoris effectué';

  @override
  String get viewerRemovedFromFavorites => 'Retrait des favoris effectué';

  @override
  String get catalogFavoriteSaveFailed =>
      'Impossible d’enregistrer la modification des favoris. Réessayez.';

  @override
  String get catalogStartHere => 'Pour commencer';

  @override
  String get catalogRecent => 'Récents';

  @override
  String get catalogAllDimensions => 'Toutes les dimensions';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'Filtre par dimension : $value';
  }

  @override
  String get catalogDimensionFilterHint => 'Ouvre un menu';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'Rechercher par nom, formule ou famille';

  @override
  String get catalogNameFormulaOrFamily => 'Nom, formule ou famille';

  @override
  String get catalogSearchHint => 'Rechercher des fractales';

  @override
  String get catalogFavoritesEmpty =>
      'Aucun favori pour le moment. Touchez l’étoile d’une fractale pour la retrouver ici.';

  @override
  String get catalogRecentEmpty =>
      'Vous n’avez encore ouvert aucune fractale. Elles apparaîtront ici une fois ouvertes.';

  @override
  String get catalogGoToExplore => 'Aller à Explorer';

  @override
  String get catalogSearchEmpty =>
      'Aucune fractale ne correspond à votre recherche.';

  @override
  String get catalogSearchSuggestion =>
      'Essayez un nom de famille comme Julia ou Lyapunov.';

  @override
  String get catalogApproximatePreview =>
      'Aperçu approximatif de qualité réduite';

  @override
  String get catalogApproximatePreviewShort => 'Aperçu approximatif';

  @override
  String get catalogMathDetails => 'Formule et limites';

  @override
  String get actionClearSearch => 'Effacer la recherche';

  @override
  String get catalogClearFilters => 'Tout effacer';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '$count résultat',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'Visionneuse de fractales';

  @override
  String get semanticFractalCanvas => 'Zone interactive de la fractale';

  @override
  String get controlsTitle => 'Commandes';

  @override
  String get presetsTitle => 'Préréglages';

  @override
  String get batchExportTitle => 'Export par lot';

  @override
  String get batchExportAllPresets => 'Exporter tous les préréglages';

  @override
  String get batchExportPreparing => 'Préparation…';

  @override
  String get batchExportCancelling => 'Annulation…';

  @override
  String get batchExportCancelled => 'Annulé';

  @override
  String get batchExportDone => 'Terminé';

  @override
  String batchExportPartial(int exported, int total) {
    return 'Exportés : $exported sur $total';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count images non copiées dans la galerie (enregistrées uniquement dans le dossier de l’application).',
      one:
          '$count image non copiée dans la galerie (enregistrée uniquement dans le dossier de l’application).',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => 'Aucun préréglage à exporter.';

  @override
  String get batchExportSavedTo => 'Emplacement :';

  @override
  String get batchExportContactSheet => 'Planche-contact';

  @override
  String get batchExportCancel => 'Annuler';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionDismiss => 'Masquer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionApply => 'Appliquer';

  @override
  String get builtInPresets => 'Intégrés';

  @override
  String get userPresets => 'Vos préréglages';

  @override
  String get loadingPresets => 'Chargement des préréglages…';

  @override
  String get noUserPresets => 'Aucun préréglage enregistré pour le moment.';

  @override
  String get presetsLoadFailed => 'Impossible de charger les préréglages.';

  @override
  String get savePreset => 'Enregistrer le préréglage';

  @override
  String get presetNameHint => 'Nom du préréglage';

  @override
  String get presetSaved => 'Préréglage enregistré';

  @override
  String get presetNameRequired => 'Saisissez un nom de préréglage.';

  @override
  String presetSaveFailed(String error) {
    return 'Impossible d’enregistrer le préréglage : $error';
  }

  @override
  String get sectionActions => 'Actions';

  @override
  String get sectionParameters => 'Paramètres';

  @override
  String get sectionGlow => 'Lueur';

  @override
  String get glowEnable => 'Activer';

  @override
  String get glowStrength => 'Intensité';

  @override
  String get glowSoftness => 'Douceur';

  @override
  String get resetView => 'Réinitialiser la vue';

  @override
  String get resetParams => 'Réinitialiser les paramètres';

  @override
  String get randomize => 'Au hasard';

  @override
  String get kaleidoscopeEnable => 'Activer';

  @override
  String get kaleidoscopeSectors => 'Secteurs';

  @override
  String get kaleidoscopeRotation => 'Pivoter';

  @override
  String get kaleidoscopeMirror => 'Miroir';

  @override
  String get kaleidoscopeMirrorAlternate => 'Alterné';

  @override
  String get kaleidoscopeMirrorDouble => 'Double';

  @override
  String get kaleidoscopeMirrorTriple => 'Triple';

  @override
  String get kaleidoscopeMirrorNone => 'Aucun';

  @override
  String get exportTitle => 'Exporter';

  @override
  String get exportQuickPresets => 'Préréglages rapides';

  @override
  String get exportPresetSocial => 'Réseaux sociaux';

  @override
  String get exportPresetHighQuality => 'Haute qualité';

  @override
  String get exportPresetWeb => 'Web';

  @override
  String get exportPresetTransparent => 'Transparent';

  @override
  String get exportFormat => 'Format';

  @override
  String get exportFormatHintPng =>
      'Sans perte, avec transparence. Idéal pour la retouche.';

  @override
  String get exportFormatHintJpg =>
      'Fichier plus léger, idéal pour le partage. Sans transparence.';

  @override
  String get exportFormatHintWebp =>
      'L’encodage WebP n’est pas encore disponible. Les images sont exportées en PNG.';

  @override
  String get exportResolution => 'Résolution';

  @override
  String get exportWidth => 'Largeur';

  @override
  String get exportHeight => 'Hauteur';

  @override
  String get exportQuality => 'Qualité';

  @override
  String get exportAdvancedOptions => 'Options avancées';

  @override
  String get exportTransparentBg => 'Fond transparent';

  @override
  String get exportTransparentBgHint =>
      'Retirer le fond pour superposer l’image';

  @override
  String get exportEmbedMetadata => 'Intégrer les métadonnées';

  @override
  String get exportEmbedMetadataHint =>
      'Inclure les paramètres de la fractale dans le fichier image';

  @override
  String get exportWatermark => 'Filigrane';

  @override
  String get exportWatermarkHint =>
      'Ajouter une petite mention @FractalForge dans un coin';

  @override
  String get exportQuoteOverlay => 'Citation en surimpression';

  @override
  String get exportQuoteOverlayHint =>
      'À l’export, chaque pixel du texte prend la couleur inverse de celle de la fractale.';

  @override
  String get exportQuoteOverlayPlaceholder =>
      'Saisissez une citation à centrer';

  @override
  String get textOverlayTitle => 'Texte en surimpression';

  @override
  String get textOverlaySubtitle =>
      'Ajoutez une courte légende sur l’image rendue.';

  @override
  String get tooltipTextOverlayOn =>
      'Texte en surimpression activé. Appuyez longuement pour le modifier.';

  @override
  String get tooltipTextOverlayOff =>
      'Texte en surimpression désactivé. Touchez pour ajouter du texte.';

  @override
  String get exportScreenResolution => 'Taille de l’écran';

  @override
  String get exportSummary => 'Récapitulatif de l’export';

  @override
  String get exportNow => 'Exporter maintenant';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'PNG transparent';

  @override
  String exportFailed(String error) {
    return 'Échec de l’export : $error';
  }

  @override
  String get exportSaved => 'Export enregistré';

  @override
  String get exportSavedAppFolderOnly =>
      'Enregistrement dans le dossier de l’application uniquement.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'Enregistrement dans le dossier de l’application uniquement. Le menu de partage ne s’est pas ouvert.';

  @override
  String get exporting => 'Export en cours…';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionOpenSettings => 'Ouvrir les réglages';

  @override
  String get share => 'Partager';

  @override
  String get loadingShaders => 'Chargement des shaders…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia =>
      'Julia de Fibonacci à degrés premiers';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), c fixe ; état initial (z,w) = (p,p). C² a quatre coordonnées réelles ; cette coupe initiale 2D n’est pas invariante. Après k itérations, la première coordonnée est de degré F(k+2). Or : échappement à un degré premier (k=1 : 2 ; k=2 : 3 ; k=3 : 5 ; k=5 : 13). Bleu : autres étapes d’échappement. Sombre : aucun échappement en N itérations, sans preuve que l’orbite soit bornée. Magenta : calcul numérique non concluant, toujours opaque. Les deux modules doivent dépasser R=max(2+|c|, bailout) ; les comparaisons en virgule flottante ne sont pas des preuves. Un indice premier ne suffit pas : F19 = 4181 = 37 × 113. Les degrés premiers sont toujours mis en évidence ; ces bandes discrètes fixes n’utilisent pas de lissage quadratique.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'L’export de Fibonacci en PNG transparent nécessite un rendu GPU opérationnel. Le processeur (CPU) ne produit que du RVB. Choisissez un export opaque ou passez au GPU.';

  @override
  String get moduleBurningShip => 'Burning Ship';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'Murs de nombres';

  @override
  String get numberWallSource => 'Suite';

  @override
  String get numberWallPrime => 'Module premier';

  @override
  String get numberWallColumns => 'Colonnes';

  @override
  String get numberWallRows => 'Lignes';

  @override
  String get numberWallOrigin => 'Origine des colonnes';

  @override
  String get numberWallColorMode => 'Coloration des cellules';

  @override
  String get numberWallWindows => 'Fenêtres binaires';

  @override
  String get numberWallPrimeHint =>
      'Saisissez des chiffres décimaux, puis appliquez pour vérifier la primalité.';

  @override
  String get numberWallApplyPrime => 'Appliquer le nombre premier vérifié';

  @override
  String get numberWallCheckingPrime => 'Test exact de primalité…';

  @override
  String get numberWallPrimeApplied => 'Nombre premier vérifié et appliqué.';

  @override
  String get numberWallPrimeUnverified =>
      'Vérification non concluante ; valeur précédente conservée.';

  @override
  String get numberWallPrimeInvalid =>
      'Nombre premier non valide ; valeur précédente conservée.';

  @override
  String get numberWallVerifying => 'Vérification du module…';

  @override
  String get numberWallComputing => 'Calcul exact du mur sur un corps fini…';

  @override
  String get numberWallVerificationFailed =>
      'Impossible de vérifier les paramètres du mur de nombres.';

  @override
  String get numberWallRetainedUnverified =>
      'Module non vérifié ; mur exact précédent conservé.';

  @override
  String get numberWallRetainedInvalid =>
      'Module premier non valide ; mur exact précédent conservé.';

  @override
  String get numberWallRetainedOrigin =>
      'Origine des colonnes trop petite ; mur précédent conservé.';

  @override
  String get numberWallCancelled =>
      'Vérification annulée ; mur précédent conservé.';

  @override
  String get numberWallContinue => 'Poursuivre la vérification';

  @override
  String get numberWallExactCanvas =>
      'Champ d’entiers exact · affichage Canvas';

  @override
  String get numberWallExactSampler => 'Champ d’entiers exact · affichage GPU';

  @override
  String get numberWallGpuUnavailable =>
      'Affichage GPU indisponible. Choisissez Auto ou CPU.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'Cellule m=$row, n=$column, p=$prime, résidu=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'Divisible par p';

  @override
  String get numberWallNonzero => 'Non divisible par p';

  @override
  String get numberWallForeground => 'Couleur des valeurs non nulles';

  @override
  String get numberWallZero => 'Couleur du zéro';

  @override
  String get numberWallBackground => 'Couleur de fond';

  @override
  String get numberWallGrid => 'Lignes de la grille';

  @override
  String get numberWallRandomizeModulus =>
      'Module aléatoire (sélections rapides vérifiées uniquement)';

  @override
  String get numberWallSeed => 'Graine aléatoire';

  @override
  String get numberWallUndo => 'Annuler le tirage';

  @override
  String get numberWallReplay => 'Réutiliser la graine';

  @override
  String get numberWallColorHex => 'RVB hexadécimal (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'Mur statique exact : animation, boucle et effets visuels indisponibles.';

  @override
  String get numberWallResidues => 'Résidus';

  @override
  String get numberWallSignedPagoda => 'Pagode signée';

  @override
  String get numberWallRook => 'Tour';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'Carrés';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'Zoom profond';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'Kaléidoscope';

  @override
  String get paramIterations => 'Itérations';

  @override
  String get moduleFeedbackLoop => 'Boucle de rétroaction';

  @override
  String get feedbackRotation => 'Rotation par image (°)';

  @override
  String get feedbackScale => 'Échelle par image';

  @override
  String get feedbackOffsetX => 'Décalage horizontal (fraction de la largeur)';

  @override
  String get feedbackOffsetY => 'Décalage vertical (fraction de la hauteur)';

  @override
  String get feedbackHue => 'Décalage de teinte par image (°)';

  @override
  String get feedbackDecay => 'Atténuation par image';

  @override
  String get feedbackSeed => 'Forme initiale';

  @override
  String get feedbackDot => 'Point';

  @override
  String get feedbackRing => 'Anneau';

  @override
  String get feedbackLine => 'Ligne';

  @override
  String get feedbackTunnel => 'Tunnel';

  @override
  String get feedbackBloom => 'Floraison';

  @override
  String get feedbackStep => 'Avancer';

  @override
  String get feedbackReset => 'Réinitialiser la rétroaction';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Image $countString';
  }

  @override
  String feedbackSettings(
    double rotation,
    double scale,
    double decay,
    double offsetX,
    double offsetY,
    int hue,
    String seed,
  ) {
    final intl.NumberFormat rotationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String rotationString = rotationNumberFormat.format(rotation);
    final intl.NumberFormat scaleNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String scaleString = scaleNumberFormat.format(scale);
    final intl.NumberFormat decayNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String decayString = decayNumberFormat.format(decay);
    final intl.NumberFormat offsetXNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String offsetXString = offsetXNumberFormat.format(offsetX);
    final intl.NumberFormat offsetYNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String offsetYString = offsetYNumberFormat.format(offsetY);
    final intl.NumberFormat hueNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String hueString = hueNumberFormat.format(hue);

    return 'Rotation de $rotationString°, échelle $scaleString, atténuation $decayString, décalage horizontal de $offsetXString et vertical de $offsetYString, décalage de teinte de $hueString°, forme initiale : $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'La réduction des animations est activée. Utilisez « Avancer » pour passer à l’image suivante.';

  @override
  String get feedbackRenderFailed =>
      'Impossible de tracer l’image de rétroaction. Réinitialisez la rétroaction et essayez « Avancer ».';

  @override
  String get langtonAntRule => 'Règle de rotation (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'Saisissez de 2 à 20 lettres, uniquement L ou R.';

  @override
  String get langtonAntComputing => 'Calcul de la grille de la fourmi…';

  @override
  String langtonAntBoundary(int steps) {
    return 'Arrêt au pas $steps : bord de la grille atteint.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'Pas actuel : $steps';
  }

  @override
  String get paramSteps => 'Pas';

  @override
  String get paramBailout => 'Seuil d’échappement';

  @override
  String get paramPower => 'Puissance';

  @override
  String get paramColorScheme => 'Palette de couleurs';

  @override
  String get paramFractalType => 'Type de fractale';

  @override
  String get paramJuliaCReal => 'Julia : C (partie réelle)';

  @override
  String get paramJuliaCImag => 'Julia : C (partie imaginaire)';

  @override
  String get paramPhoenixCReal => 'Phoenix : C (partie réelle)';

  @override
  String get paramPhoenixCImag => 'Phoenix : C (partie imaginaire)';

  @override
  String get paramPhoenixP => 'Phoenix : P (mémoire)';

  @override
  String get paramOpacity => 'Opacité';

  @override
  String get paramLockOverlay => 'Verrouiller la superposition';

  @override
  String get paramTransparentBg => 'Fond transparent';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'Sculptural';

  @override
  String get colorFire => 'Feu';

  @override
  String get colorOcean => 'Océan';

  @override
  String get colorPsychedelic => 'Psychédélique';

  @override
  String get colorGrayscale => 'Niveaux de gris';

  @override
  String get colorPhoenix => 'Phoenix';

  @override
  String get fractalTypeMandelbulb => 'Mandelbulb';

  @override
  String get fractalTypeMandelbox => 'Mandelbox';

  @override
  String get fractalTypeJulia => 'Julia';

  @override
  String get fractalTypeSierpinski => 'Sierpiński';

  @override
  String get tooltipOpenControls => 'Commandes';

  @override
  String get tooltipOpenPresets => 'Préréglages';

  @override
  String get tooltipExport => 'Exporter';

  @override
  String get viewerActionsMenu => 'Actions de la visionneuse';

  @override
  String get tooltipWallpaper => 'Définir comme fond d’écran';

  @override
  String get tooltipResetViewWithParams =>
      'Réinitialiser la vue. Appuyez longuement pour réinitialiser les paramètres.';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'Itérations +. Appuyez longuement pour −.';

  @override
  String get tooltipColorSchemeWithPalette =>
      'Jeu de couleurs. Appuyez longuement pour ouvrir la palette.';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'Paramètres aléatoires. Appuyez longuement pour ouvrir les commandes.';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'Palette aléatoire. Appuyez longuement pour régler la palette.';

  @override
  String get tooltipQuickSaveWithOptions =>
      'Enregistrer l’image. Appuyez longuement pour voir les options d’enregistrement et de partage.';

  @override
  String get tooltipKaleidoscopeOn => 'Kaléidoscope activé';

  @override
  String get tooltipKaleidoscopeOff => 'Kaléidoscope désactivé';

  @override
  String get tooltipCameraLooper => 'Boucle de caméra';

  @override
  String get tooltipPlayLooper => 'Lire la boucle de caméra';

  @override
  String get tooltipPauseLooper => 'Suspendre la boucle de caméra';

  @override
  String get tooltipFourierOn => 'Vue de Fourier activée';

  @override
  String get tooltipFourierOff => 'Vue de Fourier désactivée';

  @override
  String get fourierOptionsDescription =>
      'Observez la fractale actuelle dans les domaines spatial et fréquentiel.';

  @override
  String get fourierSettingsTitle => 'Vue de Fourier';

  @override
  String get fourierDisplay => 'Affichage';

  @override
  String get fourierSplit => 'Vue partagée';

  @override
  String get fourierSpectrum => 'Spectre';

  @override
  String get fourierResolution => 'Résolution';

  @override
  String get fourierResolutionAuto => 'Auto';

  @override
  String get fourierWindowHann =>
      'Appliquer une fenêtre de Hann à l’image rendue';

  @override
  String get fourierRemoveDc => 'Retirer le niveau moyen (composante continue)';

  @override
  String get fourierOpenLab => 'Ouvrir le laboratoire d’incertitude fractale';

  @override
  String get fourierSpatialUnitsNote =>
      'Les fréquences spatiales s’expriment en cycles par zone de vue, pas en hertz.';

  @override
  String get fourierFiniteDisclaimer =>
      'Expérience numérique finie, et non preuve mathématique.';

  @override
  String get fourierRequiresApp =>
      'L’analyse de Fourier nécessite l’installation de l’application.';

  @override
  String get fourierUnavailable => 'Impossible de lancer l’analyse de Fourier.';

  @override
  String get fourierUpdatingSpectrum => 'Mise à jour du spectre…';

  @override
  String get fourierFrameUnavailable => 'Spectre indisponible pour cette image';

  @override
  String get fourierFrameUnavailableRetained =>
      'Spectre indisponible pour l’image actuelle. Le dernier résultat disponible reste affiché.';

  @override
  String get fourierSpectrumSemantic => 'Spectre de Fourier';

  @override
  String get fourierLowPower => 'puissance des basses fréquences';

  @override
  String get fourierMidPower => 'puissance des fréquences moyennes';

  @override
  String get fourierHighPower => 'puissance des hautes fréquences';

  @override
  String get fourierDominantVariation => 'Axe dominant de l’énergie de Fourier';

  @override
  String get fourierNoStrongDirectionalAxis =>
      'Aucun axe directionnel marqué détecté';

  @override
  String get fourierOrientationHorizontal => 'horizontal';

  @override
  String get fourierOrientationVertical => 'vertical';

  @override
  String get fourierOrientationDiagonal => 'diagonal';

  @override
  String get fourierDegrees => 'degrés';

  @override
  String get fourierAt => 'à';

  @override
  String get fourierPercent => 'pour cent';

  @override
  String get fourierEntropy => 'entropie spectrale';

  @override
  String get fourierFlatness => 'platitude spectrale';

  @override
  String get fourierAnisotropy => 'anisotropie';

  @override
  String get fourierFlux => 'flux spectral';

  @override
  String get fourierViewportAnalysis =>
      'Analyse numérique finie du champ de base de la zone visible.';

  @override
  String get fourierBaseFieldNote =>
      'L’analyse reproduit le champ de base effectivement utilisé pour le rendu visible. Elle exclut les superpositions de fluide, de morphose, de célébration et d’interface.';

  @override
  String get compareDivider => 'Séparateur de comparaison';

  @override
  String get fourierSpatialPane => 'Rendu du champ spatial de base';

  @override
  String get fourierSpectrumPane =>
      'Module échantillonné de la transformée de Fourier';

  @override
  String get uncertaintyLabTitle => 'Laboratoire d’incertitude fractale';

  @override
  String get uncertaintyLabIntro =>
      'Estimez dans quelle mesure un signal fini peut rester concentré à la fois dans le masque spatial et dans le masque de Fourier sélectionnés. Les coordonnées du spectre sont des fréquences sur une grille finie, pas des fréquences sonores en hertz.';

  @override
  String get uncertaintyExperiment => 'Expérience';

  @override
  String get uncertaintyProductDust =>
      'Poussière de Cantor (produit de deux ensembles à tiers central retiré)';

  @override
  String get uncertaintySierpinski => 'Tapis de Sierpiński';

  @override
  String get uncertaintyOrthogonalLines => 'Paire de droites orthogonales';

  @override
  String get uncertaintyLineObstruction =>
      'Obstacle connu des droites orthogonales';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'La porosité par boules ne suffit pas à exclure les couloirs rectilignes de fréquences. En dimension supérieure, le théorème de Cohen suppose, aux échelles pertinentes, une porosité par boules dans l’espace physique et une porosité le long des droites dans l’espace des fréquences.';

  @override
  String get uncertaintyRecursionDepth => 'Profondeur de récursion';

  @override
  String get uncertaintyBaseGrid => 'Grille en base 3';

  @override
  String get uncertaintySpatialMask => 'Masque spatial X';

  @override
  String get uncertaintyFourierMask => 'Masque de Fourier Y';

  @override
  String get uncertaintyOccupiedCells => 'cellules occupées';

  @override
  String get uncertaintyTotalCells => 'cellules au total';

  @override
  String get uncertaintyEstimating => 'Estimation…';

  @override
  String get uncertaintyRun => 'Lancer l’expérience finie';

  @override
  String get uncertaintyUnavailable => 'Expérience indisponible';

  @override
  String get uncertaintyEstimatedNorm =>
      'Norme estimée de la transformée de Fourier restreinte';

  @override
  String get uncertaintyRetainedEnergy =>
      'Estimation de l’énergie maximale retenue';

  @override
  String get uncertaintyWorstLeakage => 'Estimation de la fuite minimale';

  @override
  String get uncertaintyHilbertSchmidt => 'Borne de Hilbert–Schmidt';

  @override
  String get uncertaintyConvergenceResidual => 'Résidu de convergence';

  @override
  String get uncertaintyAfterIterations => 'après les itérations';

  @override
  String get uncertaintyConverged => 'convergence atteinte';

  @override
  String get uncertaintyNotConverged => 'convergence non atteinte';

  @override
  String get uncertaintyFiniteEstimate =>
      'Estimation empirique sur un domaine fini.';

  @override
  String get shareToSocialTargets => 'Partager sur X / Reddit';

  @override
  String get tooltipShareImage => 'Partager l’image';

  @override
  String get wallpaperTitle => 'Fond d’écran';

  @override
  String get wallpaperAndroidNote =>
      'Exporte l’image à la résolution native de votre appareil et la définit comme fond d’écran.';

  @override
  String get wallpaperIosNote =>
      'iOS ne permet pas aux applications de définir directement le fond d’écran. L’image sera enregistrée dans Photos, où vous pourrez la choisir comme fond d’écran.';

  @override
  String get wallpaperTarget => 'Écran cible';

  @override
  String get wallpaperTargetHome => 'Accueil';

  @override
  String get wallpaperTargetLock => 'Verrouillage';

  @override
  String get wallpaperTargetBoth => 'Les deux';

  @override
  String get wallpaperPresets => 'Préréglages';

  @override
  String get wallpaperPresetPlain => 'Simple';

  @override
  String get wallpaperPresetHome => 'Optimisé pour l’accueil';

  @override
  String get wallpaperPresetLock => 'Optimisé pour l’écran verrouillé';

  @override
  String get wallpaperSaveCopy => 'Enregistrer une copie';

  @override
  String get wallpaperSaveCopySubtitle =>
      'Enregistre aussi une copie dans votre galerie.';

  @override
  String get wallpaperApply => 'Appliquer';

  @override
  String get wallpaperApplied => 'Fond d’écran prêt';

  @override
  String get wallpaperSavedToPhotos => 'Image enregistrée dans Photos';

  @override
  String get wallpaperFailed => 'Impossible d’appliquer le fond d’écran';

  @override
  String get wallpaperAppliedCopyFailed =>
      'Fond d’écran prêt, mais impossible d’enregistrer la copie';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'La copie a été enregistrée uniquement dans le dossier de l’application.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'Impossible d’appliquer le fond d’écran : $error';
  }

  @override
  String get presetDefault => 'Par défaut';

  @override
  String get presetClassic => 'Classique';

  @override
  String get presetSoftGlow => 'Lueur douce';

  @override
  String get presetPsychedelic => 'Psychédélique';

  @override
  String get presetDeepBloom => 'Halo intense';

  @override
  String get tooltipExpand => 'Développer';

  @override
  String get tooltipCollapse => 'Réduire';

  @override
  String get tooltipPreviousParameter => 'Paramètre précédent';

  @override
  String get tooltipNextParameter => 'Paramètre suivant';

  @override
  String get errorOverlayNotReady => 'Superposition pas encore prête';

  @override
  String get errorCameraNotReady => 'Caméra pas encore prête';

  @override
  String get shaderLoadFailed => 'Impossible de charger le shader';

  @override
  String get contextMenuResetView => 'Réinitialiser la vue';

  @override
  String get contextMenuOpenControls => 'Ouvrir les commandes';

  @override
  String get contextMenuOpenPresets => 'Ouvrir les préréglages';

  @override
  String get contextMenuRandomize => 'Au hasard';

  @override
  String get contextMenuExport => 'Exporter';

  @override
  String get gestureDoubleTapReset => 'Vue réinitialisée';

  @override
  String get exportActionSaveImage => 'Enregistrer l’image';

  @override
  String get exportActionSaveAndShare => 'Enregistrer et partager';

  @override
  String get exportSaveLocationHint =>
      'Enregistrement dans Pictures/FractalForge sans demande d’autorisation de stockage.';

  @override
  String exportSaveFolderHint(String path) {
    return 'Enregistrement dans $path';
  }

  @override
  String get exportChooseFolderHint =>
      'Choisissez ou confirmez un dossier lors de l’enregistrement.';

  @override
  String get exportFormatFallbackPng => 'PNG de secours';

  @override
  String get exportSavedShareFailed =>
      'Export enregistré. Le partage ne s’est pas ouvert. Essayez de partager l’image enregistrée depuis Photos.';

  @override
  String get accessibilityTitle => 'Accessibilité';

  @override
  String get accessibilityHighContrast => 'Contraste élevé';

  @override
  String get accessibilityHighContrastHint =>
      'Utiliser des couleurs vives au contraste maximal';

  @override
  String get accessibilityReducedMotion => 'Réduire les animations';

  @override
  String get accessibilityReducedMotionHint =>
      'Limiter les animations et les transitions';

  @override
  String get accessibilityLargeTargets => 'Grandes zones tactiles';

  @override
  String get accessibilityLargeTargetsHint =>
      'Agrandir les éléments interactifs';

  @override
  String get accessibilityZoomButtons => 'Boutons de zoom';

  @override
  String get accessibilityZoomButtonsHint =>
      'Afficher les boutons de zoom avant et arrière dans la visionneuse de fractales';

  @override
  String get accessibilityZoomSizeComparison => 'Repères de taille du zoom';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'Comparer la vue 2D à des tailles familières en supposant que la vue initiale mesure un mètre de large.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'Zoom d’environ 10 puissance $exponent.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'un mètre',
      'tenCentimetres': 'dix centimètres sur une règle',
      'centimetre': 'un centimètre sur une règle',
      'millimetre': 'l’écart entre deux graduations millimétriques d’une règle',
      'hair': 'l’épaisseur d’un cheveu',
      'redBloodCell': 'la largeur d’un globule rouge',
      'bacterium': 'la largeur d’une bactérie',
      'influenzaVirus': 'la largeur d’un virus de la grippe',
      'antibody': 'la largeur d’un anticorps',
      'glucoseMolecule': 'la largeur d’une molécule de glucose',
      'hydrogenAtom': 'la largeur d’un atome d’hydrogène',
      'tenthOfAtom': 'un dixième de la largeur d’un atome d’hydrogène',
      'other': 'un centième de la largeur d’un atome d’hydrogène',
    });
    return 'Si la vue initiale mesurait un mètre de large, la largeur de cette vue correspondrait à peu près à $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive => 'Lecteur d’écran actif';

  @override
  String get accessibilitySystemReducedMotion =>
      'Réduction des animations activée dans le système';

  @override
  String get accessibilitySystemHighContrast =>
      'Contraste élevé activé dans le système';

  @override
  String get soundEffectsTitle => 'Effets sonores';

  @override
  String get soundEffectsEnabled => 'Sons de l’interface';

  @override
  String get soundEffectsEnabledHint =>
      'Émettre des sons discrets lors des appuis et des transitions';

  @override
  String get soundEffectsVolume => 'Volume';

  @override
  String get semanticFractalViewer =>
      'Visionneuse de fractales interactive. Pincez pour zoomer, faites glisser pour déplacer la vue.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'Fractale $name, $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'Fractale $name, $dimension, dans « Pour commencer »';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'Curseur $label. Valeur actuelle : $value. Minimum : $min, maximum : $max';
  }

  @override
  String get semanticNavExplore =>
      'Onglet Explorer. Parcourez le catalogue de fractales.';

  @override
  String get semanticBackButton => 'Revenir à l’écran précédent';

  @override
  String get semanticCloseButton => 'Fermer cette boîte de dialogue';

  @override
  String get semanticSearchField => 'Rechercher des fractales par nom';

  @override
  String get semanticExportButton =>
      'Exporter la fractale actuelle sous forme d’image';

  @override
  String get semanticControlsButton =>
      'Ouvrir les commandes des paramètres de la fractale';

  @override
  String get semanticPresetsButton => 'Ouvrir les préréglages enregistrés';

  @override
  String get semanticRandomizeButton =>
      'Choisir au hasard tous les paramètres de la fractale';

  @override
  String get semanticResetViewButton =>
      'Rétablir la position initiale de la vue';

  @override
  String get semanticResetParamsButton =>
      'Rétablir les valeurs par défaut de tous les paramètres';

  @override
  String semanticZoomLevel(Object percent) {
    return 'Niveau de zoom : $percent pour cent';
  }

  @override
  String get semanticLoadingShaders =>
      'Chargement des shaders de la fractale, veuillez patienter';

  @override
  String semanticExportProgress(Object percent) {
    return 'Export de l’image en cours, $percent pour cent effectués';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'Fractale $name chargée';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'Préréglage $name appliqué';
  }

  @override
  String get announceExportComplete => 'Export terminé';

  @override
  String get announceViewReset => 'Vue initiale rétablie';

  @override
  String get announceParamsRandomized => 'Paramètres choisis au hasard';

  @override
  String get semanticSplashScreen => 'Écran de démarrage de Fractal Forge';

  @override
  String get splashTagline => 'Explorez des motifs mathématiques infinis';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'Prise en main, étape $step sur $total';
  }

  @override
  String get tooltipExitFullscreen => 'Quitter le plein écran';

  @override
  String get announceEnteredFullscreen => 'Plein écran activé';

  @override
  String get announceExitedFullscreen => 'Plein écran désactivé';

  @override
  String get shareViewLinkTitle => 'Partager le lien de la vue';

  @override
  String get shareViewLinkDescription =>
      'Envoyez une vue interactive que d’autres pourront ouvrir et explorer. Pour partager une image, utilisez « Exporter l’image ».';

  @override
  String get shareViewLinkCopy => 'Copier le lien';

  @override
  String get shareViewLinkShare => 'Partager le lien';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'Échec de l’action « $action » : $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'Aperçu indisponible';

  @override
  String get shareFullLinkShow => 'Afficher le lien complet';

  @override
  String get shareFullLinkHide => 'Masquer le lien complet';

  @override
  String get shareTitle => 'Partager la fractale';

  @override
  String shareSubtitle(Object fractalName) {
    return 'Découvrez la fractale $fractalName que j’ai créée !';
  }

  @override
  String get tooltipShare => 'Partager';

  @override
  String get shareExportTitle => 'Partager et exporter';

  @override
  String get shareLinkAction => 'Copier le lien de la vue';

  @override
  String get actionCopy => 'Copier';

  @override
  String get actionShare => 'Partager';

  @override
  String get linkCopied => 'Lien copié dans le presse-papiers';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'Découvrez cette fractale $fractalName ! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'Fractale $fractalName - Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'Exporter la vidéo';

  @override
  String get videoPresetQuickGif => 'GIF rapide';

  @override
  String get videoPresetSocial => 'Réseaux sociaux';

  @override
  String get videoPresetHighQuality => 'Haute qualité';

  @override
  String get videoPresetLoop => 'GIF en boucle';

  @override
  String get videoTabAnimation => 'Animation';

  @override
  String get videoTabQuality => 'Qualité';

  @override
  String get videoTabAdvanced => 'Avancé';

  @override
  String get videoAnimationType => 'Type d’animation';

  @override
  String get videoDuration => 'Durée';

  @override
  String get videoFrames => 'images';

  @override
  String get videoZoomFactor => 'Facteur de zoom';

  @override
  String get videoEasing => 'Courbe de vitesse';

  @override
  String get videoParameterSweep => 'Balayage de paramètre';

  @override
  String get videoSelectParameter => 'Choisir un paramètre';

  @override
  String get videoSweepStart => 'Valeur initiale';

  @override
  String get videoSweepEnd => 'Valeur finale';

  @override
  String get videoPingPong => 'Aller-retour';

  @override
  String get videoPingPongHint => 'Animer le retour à la valeur initiale';

  @override
  String get videoFormat => 'Format';

  @override
  String get videoResolution => 'Résolution';

  @override
  String get videoFrameRate => 'Cadence';

  @override
  String get videoQualityPreset => 'Qualité';

  @override
  String get videoLoop => 'Boucle';

  @override
  String get videoLoopHint => 'Répéter l’animation en continu';

  @override
  String get videoWatermark => 'Ajouter un filigrane';

  @override
  String get videoWatermarkHint => 'Ajouter la mention « Flutter Fractals »';

  @override
  String get videoEstimatedOutput => 'Résultat estimé';

  @override
  String get videoTotalFrames => 'Nombre total d’images';

  @override
  String get videoEstimatedSize => 'Taille estimée du fichier';

  @override
  String get videoExportNow => 'Exporter la vidéo';

  @override
  String get videoExporting => 'Export de la vidéo…';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'Rendu de l’image $current sur $total';
  }

  @override
  String get videoExportComplete => 'Vidéo exportée';

  @override
  String videoExportFailed(String error) {
    return 'Échec de l’export vidéo : $error';
  }

  @override
  String get tooltipExportVideo => 'Exporter la vidéo';

  @override
  String get tooltipOpenHistory => 'Historique';

  @override
  String get autoPilotAlignmentLabel =>
      'Pilotage automatique en pause. Alignez le zoom sur le réticule central.';

  @override
  String get autoExploreTitle => 'Exploration automatique';

  @override
  String get autoExploreSubtitle =>
      'Découvrir automatiquement des zones intéressantes';

  @override
  String get autoExplorePausedUserCorrection =>
      'Pilotage automatique en pause pendant que vous ajustez la vue.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'En 2D, l’exploration automatique déplace la vue vers les détails de la fractale. En 3D, elle se limite au zoom.';

  @override
  String get autoExploreMiniCopyTitle => 'Plonger vers une copie miniature';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'Impossible de préparer la plongée vers une copie miniature. Dézoomez et réessayez, ou désactivez ces plongées.';

  @override
  String get autoExploreContinueTitle => 'Passer à la fractale suivante';

  @override
  String get autoExploreContinueSubtitle =>
      'Explorer une fractale au hasard après chaque plongée.';

  @override
  String get autoExploreTourLength => 'Durée de la visite';

  @override
  String get autoExploreEndlessTour => 'Sans fin';

  @override
  String get autoExploreTourFinished => 'Visite terminée';

  @override
  String get autoExploreContinueTour => 'Continuer';

  @override
  String get actionResume => 'Reprendre';

  @override
  String get tooltipStartExplore => 'Lancer l’exploration automatique';

  @override
  String get tooltipPauseExplore => 'Suspendre l’exploration automatique';

  @override
  String get statusIdle => 'Tout est prêt pour l’exploration';

  @override
  String get statusPaused => 'En pause';

  @override
  String get statusExploring => 'Exploration…';

  @override
  String get speedLabel => 'Vitesse';

  @override
  String get speedSlow => 'Lent';

  @override
  String get speedFast => 'Rapide';

  @override
  String get actionPlay => 'Lire';

  @override
  String get actionPause => 'Pause';

  @override
  String get actionStop => 'Arrêter';

  @override
  String get historyTitle => 'Historique';

  @override
  String historyPosition(Object current, Object total) {
    return '$current sur $total';
  }

  @override
  String get historyGoBack => 'Reculer';

  @override
  String get historyGoForward => 'Avancer';

  @override
  String get historyTabHistory => 'Historique';

  @override
  String get historyTabFavorites => 'Favoris';

  @override
  String get historyEmptyTitle => 'Historique vide';

  @override
  String get historyEmptySubtitle =>
      'Explorez des fractales pour créer votre historique';

  @override
  String get favoritesEmptyTitle => 'Aucun favori';

  @override
  String get favoritesEmptySubtitle =>
      'Enregistrez vos vues préférées pour y accéder rapidement';

  @override
  String get saveFavoriteTitle => 'Enregistrer le favori';

  @override
  String get favoritePlaceholder => 'Nommez cette vue';

  @override
  String get buttonCancel => 'Annuler';

  @override
  String get buttonSave => 'Enregistrer';

  @override
  String get renameFavoriteTitle => 'Renommer le favori';

  @override
  String get deleteFavoriteTitle => 'Supprimer le favori';

  @override
  String deleteFavoriteMessage(Object name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String get buttonDelete => 'Supprimer';

  @override
  String get alreadyFavorite => 'Déjà enregistré';

  @override
  String get saveAsFavorite => 'Ajouter aux favoris';

  @override
  String get disable3dMessage =>
      'Les fractales 3D sont désactivées sur cet appareil.\n(Le chargement du shader Mandelbulb se bloque.)';

  @override
  String get deepZoomCpuFallback =>
      'Zoom profond — touchez pour bénéficier de la précision du CPU';

  @override
  String get rendererAuto => 'Rendu préféré : auto';

  @override
  String get rendererCpu => 'Rendu préféré : CPU uniquement';

  @override
  String get rendererGpu => 'Rendu préféré : GPU uniquement (débogage)';

  @override
  String get tooltipGpuDebug => 'Rapport de débogage GPU';

  @override
  String get tooltipRandomFractal => 'Fractale aléatoire';

  @override
  String get deletePresetTitle => 'Supprimer le préréglage';

  @override
  String deletePresetMessage(Object name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String get presetDeleted => 'Préréglage supprimé';

  @override
  String get presetDeleteFailed => 'Impossible de supprimer le préréglage';

  @override
  String get renamePresetTitle => 'Renommer le préréglage';

  @override
  String get renamePresetHint => 'Nouveau nom du préréglage';

  @override
  String get presetRenamed => 'Préréglage renommé';

  @override
  String get presetRenameFailed => 'Impossible de renommer le préréglage';

  @override
  String get tooltipDeletePreset => 'Supprimer le préréglage';

  @override
  String get tooltipRenamePreset => 'Renommer le préréglage';

  @override
  String get quickActionSaveLocation => 'Enregistrer la position';

  @override
  String get quickActionOpenPresets => 'Ouvrir les préréglages';

  @override
  String get quickActionRandomFractal => 'Fractale aléatoire';

  @override
  String get quickActionBackInHistory => 'Reculer dans l’historique des vues';

  @override
  String get quickActionForwardInHistory =>
      'Avancer dans l’historique des vues';

  @override
  String get quickActionRendererMode => 'Mode de rendu';

  @override
  String get quickActionViewLogs => 'Consulter les journaux';

  @override
  String get quickActionGpuDebugReport => 'Rapport de débogage GPU';

  @override
  String get debugReportOpenShaderLab => 'Ouvrir le laboratoire de shaders';

  @override
  String get debugReportCopyJson => 'Copier le JSON';

  @override
  String get rendererBackendTitle => 'Moteur de rendu';

  @override
  String get rendererBackendSubtitle =>
      'Choisissez le mode de rendu des fractales. Le mode Auto est recommandé.';

  @override
  String get rendererBackendAuto => 'Auto';

  @override
  String get rendererBackendAutoSubtitle =>
      'Utiliser le GPU s’il fonctionne correctement et passer au CPU si nécessaire.';

  @override
  String get rendererBackendCpuOnly => 'CPU uniquement (stable)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'Toujours utiliser le moteur de rendu stable du CPU.';

  @override
  String get rendererBackendGpuOnly => 'GPU uniquement (débogage)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'Toujours tenter le rendu GPU. Sur certains appareils, le résultat peut être noir ou incorrect.';

  @override
  String get cpuFallbackTryGpu => 'Essayer le GPU';

  @override
  String get cpuFallbackReport => 'Signaler';

  @override
  String get cpuFallbackBannerMessage =>
      'Relais assuré par le CPU (le rendu GPU semblait noir).';

  @override
  String get looperTitle => 'Boucle de caméra';

  @override
  String get looperKeyframeLoop => 'Boucle A/B';

  @override
  String get looperSeamlessZoom => 'Zoom continu';

  @override
  String get looperSuggestMiniCopy => 'Utiliser une copie miniature pour B';

  @override
  String get looperMiniCopyUnavailable =>
      'Aucune copie miniature trouvée à un zoom plus fort. Définissez B manuellement ou élargissez la vue A.';

  @override
  String get looperSeamlessDeeperB => 'Zoomez davantage, puis redéfinissez B.';

  @override
  String get looperSeamlessUnsupported =>
      'Le zoom continu nécessite une vue 2D avec shader. Utilisez la boucle A/B pour cette vue.';

  @override
  String get looperCrossfade => 'Fondu enchaîné au raccord';

  @override
  String get looperCloseMatch => 'Bonne correspondance';

  @override
  String get looperPartialMatch => 'Correspondance partielle';

  @override
  String get looperPoorMatch => 'Faible correspondance';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. Écart moyen en niveaux de gris : $differenceString sur 255.';
  }

  @override
  String get looperSimilarityPending => 'Vérification de la correspondance…';

  @override
  String get looperSimilarityUnavailable =>
      'Estimation de la correspondance indisponible.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · Boucle infinie';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'Ce zoom nécessite un rendu CPU. Réduisez le zoom des images clés ou utilisez la boucle A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent %';
  }

  @override
  String get looperSubtitle =>
      'Enregistrez des images clés avec la caméra et les paramètres, puis prévisualisez ou exportez un GIF en boucle de 15 s maximum.';

  @override
  String get looperSetStartHint =>
      'Placez-vous sur la vue de départ, puis définissez A.';

  @override
  String get looperSetEndHint => 'Passez à la vue suivante, puis définissez B.';

  @override
  String get looperIdenticalKeyframes =>
      'Toutes les images clés sont identiques. Déplacez la vue ou modifiez un paramètre, puis redéfinissez B.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images clés prêtes',
      one: '$count image clé prête',
    );
    return '$_temp0. Prévisualisez la boucle ou exportez-la.';
  }

  @override
  String get looperSetA => 'Définir A';

  @override
  String get looperSetB => 'Définir B';

  @override
  String looperRandomizePoint(Object label) {
    return 'Choisir $label au hasard';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'Point de caméra $label choisi au hasard. Aperçu arrêté.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Point de caméra $label inchangé : indisponible, non valide ou à la limite autorisée.';
  }

  @override
  String get looperAddRandomPoint => 'Ajouter un point aléatoire';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Les points de caméra aléatoires sont indisponibles lorsque les paramètres de trajectoire sont actifs.';

  @override
  String looperUpdatePoint(Object label) {
    return 'Mettre à jour $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'Ajouter $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'Supprimer l’image clé $label';
  }

  @override
  String get looperDuration => 'Durée';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds s / 15 s max.';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get looperPreview => 'Aperçu';

  @override
  String get looperStop => 'Arrêter';

  @override
  String get looperExportGif => 'Exporter le GIF';

  @override
  String get looperShareLoopTooLarge =>
      'La boucle était trop volumineuse pour le lien.';

  @override
  String get looperExportSuccess => 'GIF de la boucle exporté';

  @override
  String looperExportFailed(String error) {
    return 'Échec de l’export GIF de la boucle : $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'GIF de la boucle enregistré. Le partage ne s’est pas ouvert. Partagez le fichier manuellement.';

  @override
  String get shaderErrorTryAgain => 'Réessayer';

  @override
  String get shaderErrorGoBack => 'Retour';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return 'Journal ($filtered/$total)';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées',
      one: '$count entrée',
    );
    return 'Exporter le journal ($_temp0)';
  }

  @override
  String get logCopyText => 'Copier le texte';

  @override
  String get logShareText => 'Partager le texte';

  @override
  String get logShareJson => 'Partager le JSON';

  @override
  String get logCopied => 'Journal copié dans le presse-papiers';

  @override
  String logShareFailed(String error) {
    return 'Échec du partage : $error';
  }

  @override
  String get logFilterTooltip => 'Filtrer par niveau';

  @override
  String get logFilterAll => 'Tous';

  @override
  String get logFilterDebug => 'Débogage et plus';

  @override
  String get logFilterInfo => 'Infos et plus';

  @override
  String get logFilterWarn => 'Avertissements et plus';

  @override
  String get logFilterError => 'Erreur';

  @override
  String get logNoEntries => 'Aucune entrée dans le journal';

  @override
  String get logTooltipExport => 'Exporter';

  @override
  String get logTooltipClear => 'Effacer';

  @override
  String get exportSimpleModeHint =>
      'Mode simple : choisissez un préréglage rapide, puis touchez « Enregistrer l’image » ou « Enregistrer et partager ».';

  @override
  String get exportCustomizeModeHint =>
      'Personnalisation activée : toutes les commandes d’export sont visibles.';

  @override
  String get exportButtonSimple => 'Simple';

  @override
  String get exportButtonCustomize => 'Personnaliser';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy =>
      'Terminez l’opération en cours, puis rouvrez le lien.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'Le rendu de la vue précédente n’était pas terminé. Le lien n’a pas été ouvert.';

  @override
  String get homeOpenLinkAnyway => 'Ouvrir quand même le lien';

  @override
  String homeUnknownFractalType(Object type) {
    return 'Type de fractale inconnu : $type';
  }

  @override
  String get homeFractalCountBadge => '1 113 fractales';

  @override
  String get catalogAllFractals => 'Toutes les fractales';

  @override
  String get catalogCategoriesScrollForward => 'Autres catégories';

  @override
  String get catalogCategoriesScrollBack => 'Catégories précédentes';

  @override
  String get catalogFilterAll => 'Toutes';

  @override
  String get catalogFilterSortOrder => 'Ordre de tri';

  @override
  String get catalogSortByCategory => 'Par catégorie';

  @override
  String get catalogSortAlphabetical => 'De A à Z';

  @override
  String get catalogSortAlphabeticalShort => 'A-Z';

  @override
  String get catalogSwitchToList => 'Passer à la liste';

  @override
  String get catalogSwitchToMiniatures => 'Passer aux miniatures';

  @override
  String get catalogSwitchToGrid => 'Passer à la grille';

  @override
  String get catalogListView => 'Vue en liste';

  @override
  String get catalogGridView => 'Vue en grille';

  @override
  String get catalogFeatured => 'À LA UNE';

  @override
  String get catalogFilterCategories => 'Catégories';

  @override
  String get catalogResults => 'Résultats';

  @override
  String get catalogCategories => 'Catégories';

  @override
  String get actionClearFilters => 'Effacer les filtres';

  @override
  String get historyCurrentLocation => 'ICI';

  @override
  String get historySaveAsFavorite => 'Ajouter aux favoris';

  @override
  String get historyUnnamed => 'Sans nom';

  @override
  String get historyRename => 'Renommer';

  @override
  String get historyDelete => 'Supprimer';

  @override
  String get navBack => 'Retour';

  @override
  String get navDockZoomOutTooltip => 'Zoom arrière';

  @override
  String get navDockZoomInTooltip => 'Zoom avant';

  @override
  String get viewerSecondaryActionHint =>
      'Un appui long ou Maj+Entrée ouvre l’action secondaire.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'Un appui long ouvre l’action secondaire.';

  @override
  String get viewerRandomizeShape => 'Forme aléatoire';

  @override
  String get viewerRandomizeColors => 'Couleurs aléatoires';

  @override
  String get viewerRandomizeHint =>
      'Touchez pour choisir au hasard. Maintenez pour modifier.';

  @override
  String get viewerDismissRandomHint => 'Masquer l’astuce';

  @override
  String get tooltipFullscreen => 'Plein écran';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'Régler de $min à $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fractales',
      one: '1 fractale',
      zero: '0 fractale',
    );
    return 'Section $name, $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fractales',
      one: '$count fractale',
    );
    return 'Filtre $label, $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'Section de commandes : $title';
  }

  @override
  String get tooltipReportFractal => 'Signaler la fractale';

  @override
  String get randomOptionsTitle => 'Options de tirage';

  @override
  String get randomOptionsSubtitle =>
      'Tirez au hasard des fractales, des paramètres ou des couleurs. Choisissez les catégories.';

  @override
  String get randomCategoriesTitle => 'Catégories du tirage';

  @override
  String get randomCategoriesSubtitle =>
      'Choisissez les catégories de fractales à inclure dans le tirage.';

  @override
  String get randomCategoriesAll => 'Toutes les catégories';

  @override
  String get randomCategoriesRequired =>
      'Gardez au moins une catégorie sélectionnée.';

  @override
  String get randomOptionsCatalogDescription =>
      'Passer à une autre fractale du catalogue.';

  @override
  String get randomOptionsParamsDescription =>
      'Garder cette fractale et choisir ses paramètres au hasard.';

  @override
  String get randomOptionsColors => 'Couleurs aléatoires';

  @override
  String get randomOptionsColorsDescription =>
      'Garder cette fractale et choisir une autre palette.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'Enregistrez, partagez ou adaptez le rendu actuel à votre appareil.';

  @override
  String get exportOptionsSubtitle =>
      'Enregistrez ou partagez le rendu actuel.';

  @override
  String get exportOptionsExportDescription =>
      'Choisir la résolution et la transparence du fond.';

  @override
  String get exportOptionsLinkDescription =>
      'Copier un lien qui permet de reproduire exactement cette vue.';

  @override
  String get exportOptionsImageDescription =>
      'Générer une image et l’envoyer aux applications installées.';

  @override
  String get exportOptionsWallpaperDescription =>
      'Utiliser cette vue comme fond d’écran d’accueil ou de verrouillage.';

  @override
  String get kaleidoscopeOptionsTitle => 'Secteurs du kaléidoscope';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'Choisissez l’ordre de symétrie et le mode miroir de cette vue.';

  @override
  String get kaleidoscopeWedgeCount => 'Nombre de secteurs';

  @override
  String get kaleidoscopeMirrorWedges => 'Secteurs en miroir';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'Refléter chaque secteur pour accentuer la symétrie radiale.';

  @override
  String get hudPalette => 'Palette';

  @override
  String get hudKaleidoscope => 'Kaléidoscope';

  @override
  String get hudRotation => 'Rotation';

  @override
  String get hudResetViewLabel => 'Réinitialiser la vue';

  @override
  String get hudResetParamsLabel => 'Réinitialiser les paramètres';

  @override
  String get hudRandomizeTooltip => 'Paramètres aléatoires';

  @override
  String get hudSemanticKaleidoscopeSectors => 'Secteurs du kaléidoscope';

  @override
  String get hudSemanticKaleidoscopeRotation => 'Rotation du kaléidoscope';

  @override
  String get paletteChoicesUnavailable =>
      'Aucune palette au choix pour cette fractale.';

  @override
  String get paletteOffset => 'Décalage';

  @override
  String get settingsAccessibilitySubtitle =>
      'Contraste élevé, animations réduites, grandes zones tactiles';

  @override
  String get settingsControlsSubtitle =>
      'Régler les gestes tactiles et les outils de la visionneuse';

  @override
  String get controlsDragSensitivity => 'Sensibilité au glissement';

  @override
  String controlsDragSensitivityValue(double factor) {
    final intl.NumberFormat factorNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String factorString = factorNumberFormat.format(factor);

    return '$factorString×';
  }

  @override
  String get controlsDoubleTapZoom => 'Zoom par double appui';

  @override
  String get controlsViewerToolbar => 'Barre d’outils de la visionneuse';

  @override
  String get controlsRestoreToolbar => 'Rétablir la barre d’outils';

  @override
  String get controlsRestoreToolbarConfirm =>
      'Afficher les six outils dans leur ordre d’origine ?';

  @override
  String controlsMoveToolUp(String tool) {
    return 'Monter l’outil $tool';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'Descendre l’outil $tool';
  }

  @override
  String get settingsPaletteSubtitle =>
      'Personnaliser les palettes de couleurs';

  @override
  String get settingsFormulaLab => 'Laboratoire de formules';

  @override
  String get settingsFormulaLabSubtitle =>
      'Écrire et prévisualiser des formules FRM personnalisées';

  @override
  String get settingsDebugMode => 'Mode débogage';

  @override
  String get settingsDebugModeSubtitle =>
      'Afficher le bouton « Signaler la fractale » dans la visionneuse';

  @override
  String get ambientSound => 'Son ambiant';

  @override
  String get ambientSoundVolume => 'Volume du son ambiant';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'Volume du son ambiant : $percent %';
  }

  @override
  String get ambientSoundUnavailable =>
      'Son ambiant indisponible. Réactivez-le pour réessayer.';

  @override
  String get settingsExplorationReminder => 'Rappel du temps d’exploration';

  @override
  String get settingsExplorationReminderInterval =>
      'Intervalle entre les rappels';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return 'Vous explorez depuis $_temp0.';
  }

  @override
  String get settingsAbout => 'À propos';

  @override
  String settingsVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeDarkDescription =>
      'Thème violet cosmique sur fond gris foncé';

  @override
  String get settingsThemeOled => 'Noir OLED';

  @override
  String get settingsThemeOledDescription =>
      'Fond noir pur pour les écrans OLED';

  @override
  String get settingsThemeHighContrast => 'Contraste élevé';

  @override
  String get settingsThemeHighContrastDescription =>
      'Contraste maximal pour l’accessibilité';

  @override
  String get exportResolutionScreen => 'Écran';

  @override
  String get exportResolutionHd => 'HD (1280×720)';

  @override
  String get exportResolutionFullHd => 'Full HD (1920×1080)';

  @override
  String get exportResolutionQuadHd => '2K (2560×1440)';

  @override
  String get exportResolution4k => '4K (3840×2160)';

  @override
  String get exportResolutionInstagram => 'Instagram (1080×1080)';

  @override
  String get exportResolutionInstagramStory => 'Story Instagram (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'Personnalisée';

  @override
  String get settingsColorTheme => 'Thème de couleurs';

  @override
  String get settingsColorThemeSubtitle =>
      'Choisissez le contraste et le style des surfaces.';

  @override
  String get settingsAboutBlurb =>
      'Explorez 1 113 fractales disponibles avec accélération GPU, zoom profond et rendu en temps réel.';

  @override
  String get settingsSourceCode => 'Code source';

  @override
  String get settingsSourceCodeSubtitle => 'Voir Fractal Forge sur GitHub';

  @override
  String get settingsSourceCodeOpenFailed =>
      'Impossible d’ouvrir le code source.';

  @override
  String get settingsLicencesAndCredits => 'Licences et crédits';

  @override
  String get settingsLicencesLoadFailed =>
      'Impossible de charger les licences et les crédits. Réessayez.';

  @override
  String get frmFormulaFieldLabel => 'Formule FRM';

  @override
  String get frmRender => 'Générer';

  @override
  String get frmTapRenderToPreview => 'Touchez « Générer » pour voir l’aperçu';

  @override
  String get frmSyntaxHelp =>
      'Utilisez + - * / ^, des fonctions (sqr, conj, exp, sin, …) et des valeurs littérales (re, im) avec les variables pixel / z / c. Par défaut, il y a échappement si |z|² > 4. Pour changer ce critère, ajoutez une ligne comme cabs2(z) <= 4.';

  @override
  String get debugReportTitle => 'Rapport de débogage GPU';

  @override
  String debugReportSavedReport(Object path) {
    return 'Rapport enregistré : $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'Capture d’écran enregistrée : $path';
  }

  @override
  String get debugReportCopiedJson =>
      'JSON de débogage GPU copié dans le presse-papiers. Collez-le dans Telegram.';

  @override
  String fractalReportSaved(Object path) {
    return 'Rapport enregistré : $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'Échec du signalement : $error';
  }

  @override
  String get reportDialogTitle => 'Signaler un problème de rendu';

  @override
  String get reportDialogSymptoms => 'Sélectionnez tous les symptômes observés';

  @override
  String get reportDialogSymptomsHint =>
      'La vue actuelle, les paramètres et les étiquettes seront enregistrés.';

  @override
  String get reportDialogNotes => 'Notes';

  @override
  String get reportDialogNotesHint =>
      'Précisions facultatives pour la correction';

  @override
  String get reportDialogCopyHint =>
      'Sélectionnez des étiquettes et ajoutez des notes, puis copiez le rapport et transmettez-le à un agent de programmation IA. Rien n’est envoyé automatiquement.';

  @override
  String get reportDialogPreview => 'Aperçu du rapport';

  @override
  String get reportDialogCopiedText => 'Rapport copié';

  @override
  String get reportDialogAiInstructions =>
      'Analysez cette fractale dans Flutter Fractal Forge et corrigez-la ou améliorez-la en vous appuyant sur les étiquettes sélectionnées et les notes ci-dessous. Reproduisez le problème à l’aide du lien de reproduction, des paramètres et de la vue enregistrés. L’état du moteur de rendu indique le mode choisi, pas une mesure de performance. Identifiez la cause, apportez une modification ciblée et vérifiez-la à l’aide de tests et de contrôles de rendu adaptés.';

  @override
  String get reportDialogPublish => 'Publier sur GitHub';

  @override
  String get reportDialogPublishHint =>
      'Pi Bolt reçoit votre rapport. Le ticket GitHub sera public, y compris vos notes et les paramètres de la vue.';

  @override
  String get reportPublishing =>
      'Rapport enregistré sur cet appareil. Publication sur GitHub…';

  @override
  String get reportPublicationUnconfirmed =>
      'Publication sur GitHub non confirmée. Le rapport est enregistré localement.';

  @override
  String get reportDialogSave => 'Enregistrer le rapport';

  @override
  String get reportDialogCopyJsonTitle => 'Copier le rapport JSON';

  @override
  String get reportDialogCopiedJson => 'Rapport JSON copié';

  @override
  String get reportGroupRendering => 'Image et performances';

  @override
  String get reportGroupNavigation => 'Déplacement et zoom';

  @override
  String get reportGroupControls => 'Commandes et réglages';

  @override
  String get reportGroupCatalog => 'Catalogue, export et partage';

  @override
  String get reportTagFreezes => 'L’appli se fige';

  @override
  String get reportTagCrashes => 'L’appli se ferme toute seule';

  @override
  String get reportTagFlicker => 'L’image scintille';

  @override
  String get reportTagArtifacts => 'Des lignes ou blocs parasites apparaissent';

  @override
  String get reportTagColors => 'Les couleurs semblent fausses';

  @override
  String get reportTagRotationReversed => 'La rotation est inversée';

  @override
  String get reportTagPanReversed => 'Le déplacement est inversé';

  @override
  String get reportTagZoomDrift => 'Le zoom dévie du point visé';

  @override
  String get reportTagUnresponsive => 'Les commandes ne répondent pas';

  @override
  String get reportTagOverlap => 'Les boutons se chevauchent';

  @override
  String get reportTagExportMismatch => 'L’export diffère de l’aperçu';

  @override
  String get reportTagLinkMismatch => 'Le lien partagé ouvre une autre vue';

  @override
  String get reportTagLowPerformance => 'Performances faibles';

  @override
  String get reportTagWeakDeepZoom => 'Zoom profond insuffisant';

  @override
  String get reportTagNeedsDeepZoomImplementation =>
      'Zoom profond à implémenter';

  @override
  String get reportTagLowDetail => 'Peu de détails';

  @override
  String get reportTagNoImage => 'Aucune image';

  @override
  String get reportTagBadInitialView => 'Vue initiale inadaptée';

  @override
  String get reportTagBadDefaultParams => 'Paramètres par défaut inadaptés';

  @override
  String get reportTagNeedsMoreControlParams =>
      'Paramètres de contrôle insuffisants';

  @override
  String get reportTagRandomizeBreaks => 'Échec du tirage aléatoire';

  @override
  String get reportTagRemoveCandidate => 'Suppression à envisager';

  @override
  String get reportTagBadThumbnail => 'Miniature incorrecte';

  @override
  String get reportTagWrongFractal => 'Mauvaise fractale';

  @override
  String get reportTagMissingShader => 'Shader manquant';

  @override
  String get reportTagOther => 'Autre';

  @override
  String get moduleZetaCriticalStrip =>
      'Bande critique de la fonction zêta de Riemann';

  @override
  String get zetaContours => 'Contours colorés';

  @override
  String get zetaPhaseOnly => 'Phase seule';

  @override
  String get zetaPhaseAndModulus => 'Phase et bandes de module';

  @override
  String get zetaGpuOnly =>
      'Ce tracé de la fonction zêta nécessite son shader. Passez au rendu GPU pour l’afficher. Aucune solution de remplacement sur CPU n’est disponible.';

  @override
  String get zetaGuides => 'Repères de bande et de fenêtre';

  @override
  String get moduleRecamanArcs => 'Suite de Recamán';

  @override
  String get moduleSacksSpiral => 'Spirale de Sacks';

  @override
  String get sacksMarks => 'Marques';

  @override
  String get sacksPrimes => 'Nombres premiers';

  @override
  String get sacksPrimesAndSquares => 'Nombres premiers et carrés';

  @override
  String get moduleUlamSpiral => 'Spirale d’Ulam';

  @override
  String get ulamStartValue => 'Valeur centrale';

  @override
  String get ulamPattern => 'Motif';

  @override
  String get ulamPrimes => 'Nombres premiers';

  @override
  String get ulamRandom =>
      'Aléatoire, de même densité que les nombres premiers';

  @override
  String get recamanTerms => 'Termes';

  @override
  String get recamanLineWidth => 'Épaisseur du trait (px)';

  @override
  String get recamanLayout => 'Disposition des arcs';

  @override
  String get recamanAlternating => 'En alternance';

  @override
  String get recamanAllAbove => 'Tous au-dessus';

  @override
  String get modulePerronTree => 'Besicovitch — Arbre de Perron (fini)';

  @override
  String get perronDepth => 'Profondeur de construction';

  @override
  String get perronOverlap => 'Échelle du cœur';

  @override
  String get perronAngle => 'Rotation (degrés)';

  @override
  String get perronGlow => 'Intensité de la lueur';

  @override
  String get perronStyle => 'Style de rendu';

  @override
  String get perronGeometric => 'Géométrique';

  @override
  String get perronLuminous => 'Lumineux';

  @override
  String get perronHue => 'Teinte';

  @override
  String get perronGpuOnly =>
      'Cette visualisation finie de l’arbre de Perron nécessite un rendu par shader. Le rendu CPU n’est pas disponible. Aucune image de remplacement n’est affichée.';

  @override
  String get recursiveSineSphereName =>
      'Sphère à déformation sinusoïdale récursive';

  @override
  String get recursiveSineSphereDepth => 'Profondeur de déformation';

  @override
  String get recursiveSineSphereStrength => 'Intensité de la déformation';

  @override
  String get recursiveSineSphereRadius => 'Rayon de la sphère';

  @override
  String get recursiveSineSpherePhase => 'Phase (radians)';

  @override
  String get recursiveSineSphereRaySteps => 'Nombre maximal de pas par rayon';

  @override
  String get recursiveSineSphereAnimate => 'Animer la phase';

  @override
  String get viewerFormulaDetails => 'Détails de la formule';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. Afficher la formule et ses limites.';
  }

  @override
  String get viewerUndo => 'Annuler';

  @override
  String get viewerRedo => 'Rétablir';

  @override
  String get viewerPlayCompact => 'Lire';

  @override
  String get viewerEditCompact => 'Éditer';

  @override
  String get viewerEditHint =>
      'Touchez « Éditer » pour un tirage aléatoire. Maintenez le doigt sur « Éditer » pour ouvrir les commandes.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label : $value';
  }

  @override
  String get viewerEditHintOn => 'Activé';

  @override
  String get viewerEditHintOff => 'Désactivé';

  @override
  String get viewerColorCompact => 'Couleur';

  @override
  String get viewerMixCompact => 'Hasard';

  @override
  String get viewerSaveCompact => 'Sauver';

  @override
  String get viewerEditTools => 'Modifier la fractale';

  @override
  String get viewerChooseColors =>
      'Choisir les couleurs. Appuyez longuement pour les tirer au hasard.';

  @override
  String get viewerToolsCompact => 'Outils';

  @override
  String get viewerMoreTools => 'Outils';

  @override
  String get viewerToolOptions => 'Options';

  @override
  String get viewerCopyLinkAction => 'Copier le lien';

  @override
  String get viewerActionSectionSaveShare => 'Enregistrer et partager';

  @override
  String get viewerActionSectionExploreAnimate => 'Explorer et animer';

  @override
  String get viewerActionSectionVisualEffects => 'Effets visuels';

  @override
  String get viewerActionSectionViewReport => 'Voir et signaler';

  @override
  String get viewerActionSettingsPalette => 'Réglages de palette';

  @override
  String get viewerActionSettingsExplore => 'Réglages d’exploration';

  @override
  String get viewerActionSettingsKaleidoscope => 'Réglages du kaléidoscope';

  @override
  String get viewerActionSettingsFourier => 'Réglages de Fourier';

  @override
  String get viewerActionSettingsText => 'Modifier le texte en surimpression';

  @override
  String get viewerActionSettingsCyclePalette => 'Palette suivante';

  @override
  String get viewerActionSettingsExploreCompact => 'Régler l’exploration';

  @override
  String get viewerActionSettingsPaletteCompact => 'Modifier la palette';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'Palette suivante';

  @override
  String get viewerActionSettingsFourierCompact => 'Régler Fourier';

  @override
  String get viewerActionSettingsTextCompact => 'Modifier le texte';

  @override
  String get viewerActionSettingsTextCompactTitle => 'Texte';

  @override
  String get viewerActionSettingsReportCompact => 'Signaler';

  @override
  String get viewerActionSettingsRandomCompact => 'Choix aléatoires';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'Arc-en-ciel';

  @override
  String paletteReliefName(String base, int number) {
    return '$base en relief $number';
  }

  @override
  String get paletteHueRed => 'Rouge';

  @override
  String get paletteHueOrange => 'Orange';

  @override
  String get paletteHueYellow => 'Jaune';

  @override
  String get paletteHueLime => 'Vert citron';

  @override
  String get paletteHueGreen => 'Vert';

  @override
  String get paletteHueTeal => 'Bleu sarcelle';

  @override
  String get paletteHueCyan => 'Cyan';

  @override
  String get paletteHueBlue => 'Bleu';

  @override
  String get paletteHueViolet => 'Violet';

  @override
  String get paletteHueMagenta => 'Magenta';

  @override
  String get paletteHuePink => 'Rose';

  @override
  String get paletteCyclic => 'Cyclique';

  @override
  String get paletteNonCyclic => 'Non cyclique';

  @override
  String get palettePreviewUnavailable => 'Aperçu de la palette indisponible';

  @override
  String get mathMilnorLimits =>
      'Inspiration seulement : il ne s’agit pas d’une sphère exotique. L’absence d’échappement en N itérations ne prouve pas que l’orbite soit bornée. Seule l’orbite de 0 est étudiée, pas le lieu de connexité complet.';

  @override
  String get mathTriangleUnion => 'Union de triangles translatés';

  @override
  String get mathPerronLimits =>
      'Approximation finie : ni ensemble d’aire nulle ni mouvement continu d’une aiguille';

  @override
  String get mathImplicitSurface => 'Surface implicite 3D';

  @override
  String get mathLevelSetIntersection =>
      'Intersection prudente d’ensembles de niveau';

  @override
  String get mathSineSphereLimits =>
      'Sphère à déformation sinusoïdale finie : ni fonction de distance signée (SDF) ni fractale infinie';

  @override
  String get mathDomainWarping =>
      'D’après la déformation de domaine d’Íñigo Quílez';

  @override
  String get mathNumberWalls => 'Murs de nombres';

  @override
  String get mathFiniteField => 'Corps fini';

  @override
  String get mathDiscreteField => 'Champ discret';

  @override
  String get mathToeplitzDeterminants => 'Déterminants de Toeplitz exacts';

  @override
  String get mathWallSimilarity =>
      'L’autosimilarité dépend de la suite et du module';

  @override
  String get mathWallVariants =>
      'Variantes d’un même mur de nombres selon la suite';

  @override
  String get mathComplexDynamics => 'Dynamique complexe';

  @override
  String get mathRootFinding => 'Recherche de racines';

  @override
  String get mathGeometricConstructions => 'IFS et constructions géométriques';

  @override
  String get mathMapsAndFlows => 'Applications, flots et attracteurs';

  @override
  String get mathTilings => 'Pavages, substitutions et L-systèmes';

  @override
  String get mathAutomata => 'Automates cellulaires et croissance';

  @override
  String get mathScientificFields =>
      'Champs, spectres et visualisation scientifique';

  @override
  String get mathArtisticSystems => 'Systèmes procéduraux et artistiques';

  @override
  String get mathUnclassified => 'Non classé';

  @override
  String get mathReviewedRecurrence =>
      'Récurrence vérifiée dans le code source';

  @override
  String get mathNamedConfiguration => 'Configuration nommée';

  @override
  String get mathUnverifiedIdentity => 'Identité non vérifiée';

  @override
  String get mathFormulaNotReviewed => 'Formule non examinée';

  @override
  String get mathInspiredTiling => 'Visualisation inspirée des pavages';

  @override
  String get mathInspiredPacking => 'Construction inspirée des empilements';

  @override
  String get mathParameters => 'Configuration des paramètres';

  @override
  String get mathExponentFamily => 'Membre d’une famille d’exposants';

  @override
  String get mathColoringVariant => 'Variante de coloration';

  @override
  String get mathMeasurementVariant => 'Variante de coloration ou de mesure';

  @override
  String get mathRelatedMethod => 'Méthode apparentée';

  @override
  String get mathDifferentRecurrence => 'Récurrence différente';

  @override
  String get mathParameterPlane => 'Plan des paramètres';

  @override
  String get mathDynamicalPlane => 'Plan dynamique';

  @override
  String get mathRootBasins => 'Bassins des racines';

  @override
  String get mathEscapeView => 'Vue de l’échappement ou du caractère borné';

  @override
  String get mathSlice2d => 'Coupe 2D';

  @override
  String get mathVolume3d => 'Volume 3D';

  @override
  String get mathComplex => 'Complexes';

  @override
  String get mathReal => 'Réels';

  @override
  String get mathQuaternion => 'Quaternions';

  @override
  String get mathBicomplex => 'Bicomplexes';

  @override
  String get mathUnverified => 'Non vérifié';

  @override
  String get mathDiscrete => 'Discret';

  @override
  String get mathView2d => 'Vue 2D';

  @override
  String get mathView3d => 'Vue 3D';

  @override
  String get mathReviewedConfiguration =>
      'Récurrence vérifiée dans le code source ; configuration initiale nommée';

  @override
  String get mathNumericalRegularization =>
      'Récurrence vérifiée dans le code source ; régularisation numérique possible';

  @override
  String get mathConvergenceCaution =>
      'Règle de mise à jour vérifiée dans le code source ; la couleur ne prouve pas la convergence';

  @override
  String get mathUnboundUpdate =>
      'Mise à jour effective non vérifiée : aucune valeur n’est liée à la variable uniforme de relaxation';

  @override
  String get mathTilingLimits =>
      'Inspiré des pavages ; pavage exact par substitution non vérifié';

  @override
  String get mathPackingLimits =>
      'Inspiré des empilements ; tangence canonique non vérifiée';

  @override
  String get mathInspiredRule =>
      'Visualisation procédurale inspirée d’une règle';

  @override
  String get mathRuleView => 'Vue procédurale de la règle';

  @override
  String get mathRuleVisualization => 'Visualisation procédurale de la règle';

  @override
  String get mathNearestRoot =>
      'Coloration des bassins selon la racine la plus proche';

  @override
  String get mathInitialConditions =>
      'Échappement ou caractère borné selon les conditions initiales, et non densité des orbites';

  @override
  String get mathTimeSlice => 'Coupe 2D variable dans le temps d’un état 4D';

  @override
  String get mathEscapeTime => 'Temps d’échappement';

  @override
  String get mathOrbitTrap => 'Coloration par piège orbital';

  @override
  String get mathHouseholder => 'Correction de Householder';

  @override
  String get mathNoRelationship => 'Aucune relation vérifiée';

  @override
  String get mathJuliaParameters =>
      'Configuration des paramètres de Julia quadratique';

  @override
  String get mathExponentLimits =>
      'Membre d’une famille d’exposants ; pas nécessairement un polynôme';

  @override
  String get mathPhoenixMemory =>
      'Récurrence différente : terme de mémoire, et non coloration de Julia';

  @override
  String get mathMandelbrotColoring =>
      'Variante de coloration ou de mesure de Mandelbrot quadratique';

  @override
  String get mathConjugatePower =>
      'Récurrence différente : conjugaison avant élévation à la puissance';

  @override
  String get mathAbsolutePower =>
      'Récurrence différente : valeur absolue de chaque composante avant élévation à la puissance';

  @override
  String get mathProceduralRule =>
      'Configuration de règle ; visualisation procédurale, et non évolution vérifiée d’un automate cellulaire';

  @override
  String get mathRootMethods =>
      'Méthodes de recherche de racines apparentées, mais distinctes';

  @override
  String get mathAperiodicTilings =>
      'Pavages apériodiques apparentés, mais distincts';

  @override
  String get mathInversiveConstructions =>
      'Constructions par inversion apparentées, de dimensions différentes ; coupe ou projection non vérifiée';

  @override
  String get mathAlgebraDimension =>
      'La dimension de l’algèbre sous-jacente diffère de celle du rendu';

  @override
  String get mathDifferentAlgebra =>
      'Méthode apparentée dans une autre algèbre, et non autre nom de la version complexe';

  @override
  String get mathUnverifiedFormula =>
      'Formule non vérifiée : ce moteur de rendu n’a pas fait l’objet d’un examen mathématique';

  @override
  String get mathPerformance => 'Fractales pour le spectacle audiovisuel';

  @override
  String get mathProjectionXZ => 'Orbite 3D finie projetée sur le plan x-z';

  @override
  String get mathProjectionOblique =>
      'Orbite 3D finie projetée sur un plan oblique muni d’un repère orthonormé';

  @override
  String get mathFixedStep => 'Trajectoire RK4 à pas fixe';

  @override
  String get mathTrajectoryLimits =>
      'Approximation numérique finie (graine, pas, itérations initiales écartées et nombre d’échantillons enregistrés) ; les anciennes vues conservent le portrait précédent';

  @override
  String get mathNumberTheory => 'Théorie des nombres';

  @override
  String get mathDomainColoring => 'Coloration du domaine';

  @override
  String get mathBorwein =>
      'Série êta accélérée par la méthode de Borwein avec équation fonctionnelle';

  @override
  String get mathZetaLimits =>
      'Calcul numérique de ζ pour −10 ≤ Re(s) ≤ 10 et |Im(s)| ≤ 50. Les couleurs se rejoignent aux zéros : les zéros triviaux se situent aux entiers pairs négatifs sur l’axe réel. Les zéros non triviaux affichés sur Re(s) = ½ illustrent l’hypothèse de Riemann sans la démontrer.';

  @override
  String get mathSquareGrid => 'Grille carrée';

  @override
  String get mathAntWalk => 'Marche multicolore exacte de la fourmi';

  @override
  String get mathAntLimits => 'Marche finie sur une grille bornée';

  @override
  String get mathAntRules =>
      'Variantes de la règle de rotation d’une même fourmi';

  @override
  String get mathIntegers => 'Entiers';

  @override
  String get mathSquareSpiral => 'Spirale carrée des entiers';

  @override
  String get mathUlam => 'Spirale des nombres premiers d’Ulam';

  @override
  String get mathUlamLimits =>
      'Répartition des nombres premiers sur une spirale carrée finie, et non fractale autosimilaire';

  @override
  String get mathArchimedeanSpiral => 'Spirale d’Archimède des entiers';

  @override
  String get mathSacks => 'Spirale des nombres de Sacks';

  @override
  String get mathSacksLimits =>
      'Répartition des nombres premiers sur une spirale finie, et non fractale autosimilaire';

  @override
  String get mathNumberLine => 'Demi-cercles sur la droite numérique';

  @override
  String get mathRecaman => 'Diagramme en arcs de la suite OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'Diagramme fini d’une suite d’entiers, et non fractale autosimilaire';

  @override
  String mathStartingName(String name) {
    return 'Configuration initiale : $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation ; uniquement l’orbite finie de 0';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, avec réflexion pour Re(s) < ½. La teinte représente arg ζ(s) ; les bandes facultatives indiquent log|ζ(s)|. Le repère lumineux marque Re(s) = ½ et les repères plus sombres marquent Re(s) = 0 et 1.';
  }

  @override
  String get mathLatticeLimits =>
      '256 sites sur un anneau, jusqu’à 160 générations. Chaque site utilise ses deux voisins de la ligne précédente.';

  @override
  String mathAntRule(String turn) {
    return 'Tourner selon $turn, attribuer la couleur (k + 1) mod longueur de la règle, puis avancer d’une cellule';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation ; k = 1 au centre, puis progression vers la droite, le haut, la gauche et le bas en anneaux carrés croissants. La primalité est déterminée exactement par divisions successives dans les anneaux 0–500.';
  }

  @override
  String get mathSacksRule =>
      'n au rayon √n, à l’angle 2π√n ; les carrés sont sur le demi-axe positif des x';

  @override
  String get mathRecamanRule =>
      'a(0) = 0 ; a(n) = a(n−1) − n si le résultat est strictement positif et encore inutilisé, sinon a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations ; approximation RK4 finie à partir de $seed, dt=$step, pas initiaux écartés=$burnIn, échantillons=$samples ; projection=$projection ; les anciennes vues enregistrées conservent le portrait des conditions initiales';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation ; puissance réelle à branche choisie (atan) ; $initial ; rayon minimal 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation ; variante d’application rationnelle, et non itération inverse ; $initial ; rayon minimal 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation ; polynôme de degré entier ; $initial ; rayon minimal 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation ; Tricorn quadratique';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation ; membre de la famille des puissances';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation ; membre de la famille des puissances ; puissance réelle à branche choisie';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation ; le mode de piège orbital $mode modifie la mesure ou la coloration, pas la récurrence';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation ; composantes transcendantes limitées à +/-20 ; logarithme et division protégés';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation ; composantes d’entrée limitées à +/-12 ; logarithme et division protégés';
  }

  @override
  String mathLifeRule(String rule) {
    return 'Variante du jeu de la vie $rule ; visualisation procédurale de la règle, et non évolution vérifiée d’un automate cellulaire';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation ; division régularisée ; la couleur ne prouve pas la convergence';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'Formule effective non vérifiée : shader $equation ; aucune valeur liée à la variable uniforme de relaxation';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation ; division régularisée';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; En radians. À partir de (0.1, 0), on ignore les 50 premiers pas. La couleur de chaque pixel indique la distance au point le plus proche de l’orbite restante, pas le nombre de passages.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations ; état initial = 4*pixel ; vue de l’échappement ou du caractère borné';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation ; quaternion ; $initial';
  }

  @override
  String get mathStartingConfiguration => 'Configuration initiale';

  @override
  String get mathCurrentRule => 'Règle ou formule actuelle';

  @override
  String get mathFibonacciStatus =>
      'Coupe initiale 2D de C², non invariante. Sombre : aucun échappement en N itérations, sans preuve que l’orbite soit bornée. Les comparaisons en virgule flottante ne sont pas des preuves.';

  @override
  String get moduleUniformSpanningTree => 'Arbre couvrant uniforme';

  @override
  String get treeDescription =>
      'Marches à boucles effacées de Wilson sur une grille carrée finie. Les sommets du bord ne sont reliés qu’à leurs voisins dans la grille. Touchez un sommet pour voir son chemin vers la racine. Réinitialisez la marche pour la rejouer pas à pas.';

  @override
  String get treeSide => 'Côté de la grille';

  @override
  String get treeRoot => 'Racine';

  @override
  String get treeTopLeft => 'En haut à gauche';

  @override
  String get treeTopRight => 'En haut à droite';

  @override
  String get treeBottomLeft => 'En bas à gauche';

  @override
  String get treeBottomRight => 'En bas à droite';

  @override
  String get treeCenter => 'Centre';

  @override
  String get treeSeed => 'Graine';

  @override
  String get treeBudget => 'Limite de la marche (pas)';

  @override
  String get treeReset => 'Réinitialiser la marche';

  @override
  String get treeFinish => 'Terminer la marche';

  @override
  String get treeStep => 'Avancer';

  @override
  String treeStatus(int vertex, int root) {
    return 'Sommet $vertex · Racine $root';
  }

  @override
  String treeWalking(int step) {
    return 'Pas de marche $step';
  }

  @override
  String get treeCapped =>
      'Nombre maximal de pas atteint. Augmentez la limite de la marche ou changez de graine.';

  @override
  String get moduleSleTrace => 'Trace de Schramm–Loewner (SLE)';

  @override
  String get sleDescription =>
      'Suivez une approximation finie de la SLE chordale dans le demi-plan supérieur. Un processus brownien de variance κt initialisé par une graine déplace la fente. La dimension théorique décrit la courbe limite.';

  @override
  String get sleKappa => 'Diffusivité κ';

  @override
  String get sleSteps => 'Pas';

  @override
  String get sleMillis => 'Pas de temps (× 0,001)';

  @override
  String get sleSeed => 'Graine';

  @override
  String get sleReseed => 'Changer de graine';

  @override
  String sleSettings(int seed, int steps) {
    return 'Graine $seed · $steps pas';
  }

  @override
  String sleTheory(String dimension) {
    return 'Dimension théorique 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'Amas aléatoires FK';

  @override
  String get fkDescription =>
      'Les couleurs regroupent les sites connectés. La boucle d’interface la plus longue apparaît en or. Le câblage relie les sites du bord par le cadre extérieur. Pour q = 1, chaque liaison s’ouvre indépendamment avec une probabilité p. Pour q supérieur à 1, les 12 balayages de mise à jour des liaisons peuvent se terminer avant que l’échantillon n’atteigne l’équilibre.';

  @override
  String get fkSize => 'Sites par côté';

  @override
  String get fkP => 'Paramètre de liaison p';

  @override
  String get fkQ => 'Poids des amas q';

  @override
  String get fkSeed => 'Graine';

  @override
  String get fkWired => 'Relier les sites du bord';

  @override
  String get fkFreeLabel => 'Libre';

  @override
  String get fkWiredLabel => 'Câblé';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amas',
      one: 'amas',
      zero: 'amas',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => 'Mesure autosimilaire';

  @override
  String get measureDescription =>
      'Comparez la répartition de la masse par les applications pondérées fᵢ(x) = rᵢx + tᵢ. Les barres indiquent les intervalles englobants. La bande montre un histogramme fini. La formule utilise les probabilités des applications composées distinctes et donne une estimation même en cas de chevauchement.';

  @override
  String measureRate(int index) {
    return 'Taux $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return 'Translation $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return 'Poids $index';
  }

  @override
  String measureDimension(String value) {
    return 'Dimension approchée · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => 'Applications identiques regroupées';

  @override
  String get measureRebuild => 'Reconstruire';

  @override
  String get modulePoissonVoronoiCrossing => 'Traversée de Poisson–Voronoï';

  @override
  String get vorDescription =>
      'Augmentez p pour occuper davantage de cellules sans modifier leurs marques. Les couleurs regroupent les cellules qui partagent des arêtes. L’or indique une traversée. Cette approximation finie de Poisson échantillonne jusqu’à 180 sites dans le carré et ignore les sites extérieurs.';

  @override
  String get vorProbability => 'Probabilité d’occupation p';

  @override
  String get vorSeed => 'Graine';

  @override
  String get vorBudget => 'Limite de recherche (cellules)';

  @override
  String get vorFound => 'Traversée trouvée';

  @override
  String get vorAbsent => 'Aucune traversée dans cette fenêtre finie';

  @override
  String get vorCapped => 'Recherche arrêtée à la limite de calcul';

  @override
  String get mathProjectionCamera => 'Orbite 3D orientable';

  @override
  String get moduleLorenz3D => 'Attracteur de Lorenz (3D)';

  @override
  String get moduleRossler3D => 'Attracteur de Rössler (3D)';

  @override
  String get moduleHenonRecurrence => 'Récurrence de Hénon';

  @override
  String get henonRecurrenceRate => 'Récurrence';

  @override
  String get mathHenonRecurrence =>
      'Comparez 256 points après 100 pas depuis l’origine. Une case allumée indique deux visites séparées d’une distance inférieure ou égale au seuil.';

  @override
  String get moduleDoubleDimer => 'Boucles de doubles dimères';

  @override
  String get dimerDescription =>
      'Comparez deux couplages parfaits indépendants d’une grille carrée finie. Les arêtes communes apparaissent une seule fois, en gris. La couleur des autres boucles indique leur profondeur d’imbrication. Ce modèle fini ne représente pas la limite d’échelle dans le demi-plan.';

  @override
  String get dimerLayer => 'Couche';

  @override
  String get dimerGrid => 'Taille de la grille';

  @override
  String get dimerSeed => 'Graine';

  @override
  String get dimerBudget => 'Limite de comptage (états)';

  @override
  String get dimerOverlay => 'Superposition';

  @override
  String get dimerA => 'Couplage A';

  @override
  String get dimerB => 'Couplage B';

  @override
  String get dimerLoops => 'Boucles seules';

  @override
  String get dimerCapped =>
      'Aucun échantillon : limite de comptage atteinte. Augmentez la limite ou réduisez la grille.';

  @override
  String get moduleEpicycles => 'Épicycles';

  @override
  String get epicyclesPath => 'Tracé';

  @override
  String get epicyclesStar => 'Étoile';

  @override
  String get epicyclesSquare => 'Carré';

  @override
  String get epicyclesKoch => 'Flocon de Koch';

  @override
  String get epicyclesHilbert => 'Boucle de Hilbert';

  @override
  String get epicyclesCustom => 'Tracé personnalisé';

  @override
  String get epicyclesTerms => 'Termes';

  @override
  String get epicyclesSpeed => 'Vitesse';

  @override
  String get epicyclesShowCircles => 'Afficher les cercles';

  @override
  String get epicyclesShowTrace => 'Afficher la trace';

  @override
  String get epicyclesWave => 'Cercle et onde';

  @override
  String get epicyclesDrawing => 'Dessiner avec des cercles';

  @override
  String get epicyclesDraw => 'Dessiner';

  @override
  String get epicyclesTime => 'Temps';

  @override
  String get epicyclesReadyToDraw =>
      'Dessinez d’un seul trait sur le graphique. Le tracé se fermera au relâchement.';

  @override
  String get epicyclesShortStroke =>
      'Dessinez un trait plus long (au moins 8 points). Le tracé précédent a été conservé.';

  @override
  String get epicyclesEmptyStroke =>
      'Dessinez un trait en vous déplaçant sur le graphique. Le tracé précédent a été conservé.';

  @override
  String get epicyclesUnavailable =>
      'Impossible de charger les épicycles. Rouvrez le module pour réessayer.';

  @override
  String epicyclesPlotValue(String path, int count, double error) {
    final intl.NumberFormat errorNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 2,
        );
    final String errorString = errorNumberFormat.format(error);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cercles',
      one: '$count cercle',
    );
    return 'Épicycles : $path, $_temp0, erreur de $errorString % de la taille du tracé.';
  }

  @override
  String get epicyclesWaveValue =>
      'Cercle et onde : la hauteur du point en rotation décrit une sinusoïde.';

  @override
  String get param4DSlice => 'Coupe 4D';

  @override
  String get moduleTesseract => 'Tesseract';

  @override
  String get tesseractView => 'Vue 4D';

  @override
  String get tesseractWireframe => 'Tesseract en fil de fer';

  @override
  String get tesseractHypersphere => 'Coupe d’hypersphère';

  @override
  String get tesseractSlicePosition => 'Position de la coupe (w)';

  @override
  String tesseractAngle(String plane) {
    return 'Rotation dans le plan $plane';
  }

  @override
  String get tesseractProjectionDistance => 'Distance de projection (w)';

  @override
  String tesseractAxis(String axis) {
    return 'Axe $axis';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return 'Rotation : $angles.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Coupe à w = $wString : vide. Réglez w entre −1 et 1 pour voir une coupe.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Coupe à w = $wString : un point.';
  }

  @override
  String tesseractBall(double w, double radius) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);
    final intl.NumberFormat radiusNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String radiusString = radiusNumberFormat.format(radius);

    return 'Coupe à w = $wString : une boule de rayon $radiusString.';
  }

  @override
  String get tesseractLoading => 'Chargement de la géométrie 4D…';

  @override
  String get tesseractUnavailable =>
      'Impossible de charger la géométrie 4D. Redémarrez l’application ou rechargez la page pour réessayer.';

  @override
  String get coastlineMeasure => 'Mesurer';

  @override
  String get coastlineTitle => 'Règle de mesure du littoral';

  @override
  String get coastlineShape => 'Forme de référence';

  @override
  String get coastlineSnowflake => 'Flocon de Koch';

  @override
  String get coastlineOpenCurve => 'Courbe de Koch ouverte';

  @override
  String get coastlineReference =>
      'Pas de compas sur la courbe de référence. L’unité de longueur est le côté de la figure de base.';

  @override
  String get coastlineRuler => 'Longueur de la règle';

  @override
  String coastlineRulerValue(String ruler) {
    return 'Longueur de la règle : $ruler';
  }

  @override
  String get coastlineLength => 'Longueur mesurée';

  @override
  String coastlineLengthValue(String length) {
    return 'Longueur mesurée : $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'Dimension estimée : $estimate. Dimension connue : $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'Profondeur $depth · Longueurs de règle : de $small à $large';
  }

  @override
  String get coastlineChart => 'Ajustement log-log · Dimension = 1 − pente';

  @override
  String get coastlineLogRuler => 'ln(longueur de la règle)';

  @override
  String get coastlineLogLength => 'ln(longueur mesurée)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'Longueur de la règle : $ruler ; longueur mesurée : $length.';
  }

  @override
  String get coastlineLoading => 'Mesure de la courbe de référence…';

  @override
  String get coastlineUnavailable =>
      'Impossible de charger la mesure. Fermez puis rouvrez « Mesurer » pour réessayer. Si le problème persiste, rechargez l’application.';

  @override
  String get startupLoading => 'Chargement…';

  @override
  String get startupFailed => 'Échec du démarrage';

  @override
  String get startupRecovery =>
      'Le chargement de l’application n’a pas abouti. Réessayez ou lancez-la avec SAFE_MODE=1 pour établir un diagnostic.';

  @override
  String get safeModeBanner =>
      'MODE SANS ÉCHEC : rendu par shader désactivé pour diagnostiquer les plantages de l’appareil.';

  @override
  String get catalogListPreviewApproximate => 'Aperçu approximatif';

  @override
  String get gaussianQuaternionSlice => 'Coupe de quaternions';

  @override
  String gaussianStepValue(int limit) {
    return 'Carré du pas maximal : $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'Graine aléatoire : $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'Temps : $percent %';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'Palette de couleurs $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'Fondu enchaîné au raccord · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'Préréglage d’export $name, $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'Préréglage d’export $name, $details, sélectionné';
  }

  @override
  String exportPlan(String format, String resolution) {
    return '$format • $resolution';
  }

  @override
  String exportFormatWithFallback(String format, String fallback) {
    return '$format ($fallback)';
  }

  @override
  String exportFileDetail(String resolution, String format, String size) {
    return '$resolution • $format • $size';
  }

  @override
  String get exportVideoDefaults =>
      'L’interface d’export vidéo est provisoire. Touchez « Exporter » pour utiliser les options par défaut.';

  @override
  String shareFractalCaption(String name) {
    return '$name dans Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog =>
      'Journal de diagnostic de Flutter Fractal Forge';

  @override
  String get failureRetry => 'Veuillez réessayer.';

  @override
  String get failureStorage =>
      'Vérifiez l’espace disponible et les droits d’écriture, puis réessayez.';

  @override
  String get failureDirectory =>
      'Impossible d’ouvrir le dossier de destination. Vérifiez les droits d’accès et réessayez.';

  @override
  String get failureUnsupported =>
      'Cette opération n’est pas disponible sur cette plateforme.';

  @override
  String get failureSize =>
      'Choisissez une image de plus petite taille et réessayez.';

  @override
  String get failureBusy =>
      'Attendez la fin de l’export en cours et réessayez.';

  @override
  String get batchRestoreFailed =>
      'Impossible de rétablir la vue initiale. Rouvrez la fractale.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'Export $index/$total : $name';
  }

  @override
  String get batchBuildingSheet => 'Création de la planche-contact…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'Annulé après $count/$total';
  }

  @override
  String batchExportLocation(String path) {
    return 'Enregistrement dans : $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'Planche-contact : $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'Impossible d’appliquer le fond d’écran : $error La copie a été enregistrée uniquement dans le dossier de l’application.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'Erreur de syntaxe FRM au caractère $position. Consultez l’exemple ci-dessous.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'Variable inconnue : $name';
  }

  @override
  String get frmEvaluationFailed =>
      'Impossible d’évaluer la formule. Vérifiez les variables et les opérations.';

  @override
  String get cpuFallbackTitle => 'Moteur de rendu stable actif';

  @override
  String get trajectoryRenderFailed =>
      'Impossible de tracer la trajectoire. Réinitialisez la vue ou essayez une autre fractale.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'Contrôle CPU : réussi, proportion=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'Contrôle CPU : avertissement, proportion=$ratio';
  }

  @override
  String get cpuRenderFailed =>
      'Échec du rendu CPU. Essayez une autre fractale.';

  @override
  String get cpuHighResolution => 'Haute résolution ✦';

  @override
  String get rendererHighPrecision => 'Haute précision (CPU)';

  @override
  String get rendererFiniteTrajectory => 'Trajectoire RK4 finie';

  @override
  String get rendererPrecisionPending => 'Précision en attente';

  @override
  String get rendererDeepPreview => 'Aperçu GPU du zoom profond';

  @override
  String get rendererCpuPrecision => 'Précision CPU';

  @override
  String get fourierSpatialView => 'Vue spatiale';

  @override
  String get fourierMagnitude => 'Module de la transformée de Fourier';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees degrés',
      one: '$degrees degré',
    );
    return 'Axe dominant de l’énergie de Fourier : $orientation à $_temp0';
  }

  @override
  String fourierSummary(
    int low,
    int mid,
    int high,
    String axis,
    String entropy,
    String flatness,
    String anisotropy,
    String flux,
  ) {
    return 'Spectre de Fourier. Puissance des basses fréquences : $low pour cent, des fréquences moyennes : $mid pour cent, des hautes fréquences : $high pour cent. $axis. Entropie spectrale : $entropy, platitude spectrale : $flatness, anisotropie : $anisotropy, flux spectral : $flux. Analyse numérique finie du champ de base de la zone visible.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'Spectre indisponible pour l’image actuelle. Le dernier résultat disponible reste affiché. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'Profondeur de récursion : $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'Grille en base 3 : $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied cellules occupées',
      one: '$occupied cellule occupée',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total cellules au total',
      one: '$total cellule au total',
    );
    return '$name, $_temp0, $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'Norme estimée de la transformée de Fourier restreinte : $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'Estimation de l’énergie maximale retenue : $value %';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'Estimation de la fuite minimale : $value %';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Borne de Hilbert–Schmidt : $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations itérations',
      one: '$iterations itération',
    );
    return 'Résidu de convergence : $value, après $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'Erreur de shader';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'Tentative $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'Échec de la compilation du shader. Cette fractale est peut-être incompatible avec votre appareil.';

  @override
  String get shaderMissing =>
      'Fichier du shader introuvable. Réinstallez l’application.';

  @override
  String get shaderMemory =>
      'Mémoire GPU insuffisante. Essayez de fermer d’autres applications.';

  @override
  String get shaderUnsupported =>
      'Votre GPU ne prend pas en charge les fonctions requises par le shader de cette fractale.';

  @override
  String get shaderCompilationTip =>
      'Le shader de cette fractale est peut-être incompatible avec votre GPU. Essayez un type de fractale plus simple.';

  @override
  String get shaderMissingTip =>
      'Le fichier du shader semble manquer. Réinstaller l’application pourrait résoudre le problème.';

  @override
  String get shaderMemoryTip =>
      'Fermez d’autres applications pour libérer de la mémoire GPU, puis réessayez.';

  @override
  String get shaderUnsupportedTip =>
      'Le GPU de votre appareil ne prend peut-être pas en charge les fonctions requises par cette fractale.';

  @override
  String get shaderRestartTip =>
      'Si le problème persiste, essayez de redémarrer l’application ou votre appareil.';

  @override
  String get errorShowDetails => 'Afficher les détails';

  @override
  String get errorHideDetails => 'Masquer les détails';

  @override
  String get errorStackTrace => 'Pile d’appels';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes de plus',
      one: '$count ligne de plus',
    );
    return '$trace\n… et $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'Impossible de compiler ou de charger le shader. Essayez une autre fractale ou redémarrez l’application.';

  @override
  String get errorNetworkTitle => 'Erreur de connexion';

  @override
  String get errorNetworkRecovery =>
      'Connexion impossible. Vérifiez votre connexion Internet.';

  @override
  String get errorCriticalTitle => 'Un problème est survenu';

  @override
  String get errorCriticalRecovery =>
      'Une erreur inattendue s’est produite. Redémarrez l’application.';

  @override
  String get errorGenericTitle => 'Une erreur s’est produite';

  @override
  String get errorGenericRecovery => 'Un problème est survenu. Réessayez.';

  @override
  String get errorShaderPermanent => 'Échec du chargement du shader';

  @override
  String get errorShaderIncompatible =>
      'Cette fractale est incompatible avec votre appareil. Essayez-en une autre.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'Impossible de compiler le shader. Tentative $attempt sur $total.';
  }

  @override
  String get errorSwitchFractal => 'Changer de fractale';

  @override
  String get shaderLabTitle => 'Laboratoire de shaders';

  @override
  String get shaderLabFailed => 'Erreur de chargement de FragmentProgram';

  @override
  String get shaderLabLoading => 'FragmentProgram : chargement…';

  @override
  String get shaderLabLoaded => 'FragmentProgram : chargé';

  @override
  String get shaderLabRun => 'Lancer le test';

  @override
  String get shaderLabRunning => 'Test en cours…';

  @override
  String get shaderLabSolid => '1) Couleur unie (Container)';

  @override
  String get shaderLabGradient => '2) LinearGradient intégré';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title (proportion de pixels sombres : $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'Chargement du shader…';

  @override
  String viewerFourierHint(String action) {
    return 'Observez la fractale actuelle dans les domaines spatial et fréquentiel. $action';
  }

  @override
  String viewerZoomComparisonSpoken(String zoom, String comparison) {
    return '$zoom $comparison';
  }

  @override
  String tesseractRotationAndSlice(String rotation, String slice) {
    return '$rotation $slice';
  }

  @override
  String screenReaderSliderValue(String value, int percent) {
    return '$value ($percent %)';
  }

  @override
  String exportTooLarge(int width, int height, int limit) {
    return 'Export trop volumineux : $width×$height dépasse la limite de $limit pixels. Choisissez une taille inférieure.';
  }

  @override
  String get performanceTitle => 'PERFORMANCES';

  @override
  String get performanceShort => 'PERF.';

  @override
  String get performanceUnavailable => 'Indisponible';

  @override
  String get performanceBuild => 'CONSTRUCTION';

  @override
  String get performanceRaster => 'RASTÉRISATION';

  @override
  String get performanceTotal => 'TOTAL';

  @override
  String get performanceLong => 'LENTES';

  @override
  String get performanceMemory => 'MÉMOIRE';

  @override
  String get performanceExcellent => 'EXCELLENTE';

  @override
  String get performanceGood => 'BONNE';

  @override
  String get performanceFair => 'MOYENNE';

  @override
  String get performancePoor => 'FAIBLE';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compilations de shaders détectées',
      one: '$count compilation de shader détectée',
    );
    return '$_temp0';
  }
}
