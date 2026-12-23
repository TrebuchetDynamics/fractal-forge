// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get moduleMilnorBrieskorn =>
      'Milnor — Órbita de Brieskorn (Inspirada)';

  @override
  String get milnorGpuOnly =>
      'Esta órbita inspirada requiere el renderizador de sombreadores. La vista CPU no es compatible; no se muestra una imagen sustituta.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'Zoom máximo para este fractal';

  @override
  String get catalogOption3Fold => 'Triple';

  @override
  String get catalogOption6Fold => 'Séxtuple';

  @override
  String get catalogOptionBilateral => 'Bilateral';

  @override
  String get catalogOptionBlueYellowOpponent => 'Contraste azul y amarillo';

  @override
  String get catalogOptionClassicBubbles => 'Burbujas clásicas';

  @override
  String get catalogOptionCrystalline => 'Cristalino';

  @override
  String get catalogOptionCube => 'Cubo';

  @override
  String get catalogOptionCubicVoids => 'Huecos cúbicos';

  @override
  String get catalogOptionCubicZZz => 'Cúbica z(zz)';

  @override
  String get catalogOptionCubicZzZ => 'Cúbica (zz)z';

  @override
  String get catalogOptionCustom => 'Personalizada';

  @override
  String get catalogOptionDensity => 'Densidad';

  @override
  String get catalogOptionHighContrastMono => 'Monocromo de alto contraste';

  @override
  String get catalogOptionHorseshoe => 'Herradura';

  @override
  String get catalogOptionLazySusan => 'Plato giratorio';

  @override
  String get catalogParamRateSequence => 'Secuencia de tasas';

  @override
  String get catalogParamRateC => 'Tasa C';

  @override
  String get lyapunovGpuOnly =>
      'Esta secuencia de Lyapunov no está disponible en la CPU. Cambia a la GPU.';

  @override
  String get lazySusanGpuOnly =>
      'El plato giratorio requiere la GPU. Cambia a la GPU o elige otra variación.';

  @override
  String get catalogOptionHydrogenBlue => 'Azul de hidrógeno';

  @override
  String get catalogOptionLinear => 'Lineal';

  @override
  String get catalogOptionMagmaCore => 'Núcleo de magma';

  @override
  String get catalogOptionNone => 'Ninguna';

  @override
  String get catalogOptionOctahedron => 'Octaedro';

  @override
  String get catalogOptionOrganic => 'Orgánico';

  @override
  String get catalogOptionPearlDrift => 'Perlas a la deriva';

  @override
  String get catalogOptionQuadratic => 'Cuadrática';

  @override
  String get catalogOptionQuadraticJulia => 'Julia cuadrática';

  @override
  String get catalogOptionSinusoidal => 'Sinusoidal';

  @override
  String get catalogOptionSpectral => 'Espectral';

  @override
  String get catalogOptionSphere => 'Esfera';

  @override
  String get catalogOptionSpherical => 'Esférica';

  @override
  String get catalogOptionSpiral => 'Espiral';

  @override
  String get catalogOptionSwirl => 'Remolino';

  @override
  String get catalogOptionTetrahedral => 'Tetraédrico';

  @override
  String get catalogOptionTorus => 'Toro';

  @override
  String get catalogOptionViridisDepth => 'Profundidad Viridis';

  @override
  String get catalogOptionWarmCoolRelief => 'Relieve cálido y frío';

  @override
  String get catalogParamAImag => 'Parte imaginaria de a';

  @override
  String get catalogParamAReal => 'Parte real de a';

  @override
  String get catalogParamAdvection => 'Advección';

  @override
  String get catalogParamAffineScale => 'Escala afín';

  @override
  String get catalogParamAffineWeight => 'Peso afín';

  @override
  String get catalogParamAlpha => 'Alfa';

  @override
  String get catalogParamAlphaWeight => 'Peso alfa';

  @override
  String get catalogParamAngularRepeats => 'Repeticiones angulares';

  @override
  String get catalogParamArchesPerSpan => 'Arcos por tramo';

  @override
  String get catalogParamAutomatonMode => 'Modo del autómata';

  @override
  String get catalogParamBImag => 'Parte imaginaria de b';

  @override
  String get catalogParamBReal => 'Parte real de b';

  @override
  String get catalogParamBarThickness => 'Grosor de la barra';

  @override
  String get catalogParamBaseFrequency => 'Frecuencia base';

  @override
  String get catalogParamBasinCount => 'Número de cuencas';

  @override
  String get catalogParamBetaWeight => 'Peso beta';

  @override
  String get catalogParamBirthMask => 'Máscara de nacimiento';

  @override
  String get catalogParamBranchAngle => 'Ángulo de ramificación';

  @override
  String get catalogParamBranchDensity => 'Densidad de ramas';

  @override
  String get catalogParamBranchPoint => 'Punto de ramificación';

  @override
  String get catalogParamBranchRatio => 'Proporción de las ramas';

  @override
  String get catalogParamBranchScale => 'Escala de rama';

  @override
  String get catalogParamBranchSpread => 'Amplitud de ramificación';

  @override
  String get catalogParamBulbPower => 'Potencia del bulbo';

  @override
  String get catalogParamC2Imag => 'Parte imaginaria de C2';

  @override
  String get catalogParamC2Real => 'Parte real de C2';

  @override
  String get catalogParamCImag => 'Parte imaginaria de C';

  @override
  String get catalogParamCImagLabel => 'Parte imaginaria de C';

  @override
  String get catalogParamCReal => 'Parte real de C';

  @override
  String get catalogParamCRealLabel => 'Parte real de C';

  @override
  String get catalogParamCanopySpread => 'Amplitud de la copa';

  @override
  String get catalogParamCellJitter => 'Perturbación de celdas';

  @override
  String get catalogParamCellScale => 'Escala de celda';

  @override
  String get catalogParamCellsPerUnit => 'Celdas por unidad';

  @override
  String get catalogParamChamberGrowth => 'Crecimiento de la cámara';

  @override
  String get catalogParamChildDivisor => 'Divisor de la subfigura';

  @override
  String get catalogParamChildRatio => 'Proporción de la subfigura';

  @override
  String get catalogParamChildScale => 'Escala de la subfigura';

  @override
  String get catalogParamChirpPeriod => 'Período del barrido de frecuencia';

  @override
  String get catalogParamCircleRadius => 'Radio del círculo';

  @override
  String get catalogParamCircles => 'Círculos';

  @override
  String get catalogParamCoefficientDecay => 'Decaimiento del coeficiente';

  @override
  String get catalogParamColorCount => 'Número de colores';

  @override
  String get catalogParamColorMode => 'Modo de color';

  @override
  String get catalogParamColorSpeed => 'Velocidad del color';

  @override
  String get catalogParamColourCycle => 'Ciclo de color';

  @override
  String get catalogParamComplexity => 'Complejidad';

  @override
  String get catalogParamConformalWarp => 'Deformación conforme';

  @override
  String get catalogParamConstant => 'Constante';

  @override
  String get catalogParamConstantImag => 'Parte imaginaria de la constante';

  @override
  String get catalogParamConstantReal => 'Parte real de la constante';

  @override
  String get catalogParamControlSeed => 'Semilla de control';

  @override
  String get catalogParamCoupling => 'Acoplamiento';

  @override
  String get catalogParamCriticalOrbitMode => 'Modo de órbita crítica';

  @override
  String get catalogParamCriticalPerturbation => 'Perturbación crítica';

  @override
  String get catalogParamCriticalPointIm =>
      'Parte imaginaria del punto crítico';

  @override
  String get catalogParamCriticalPointRe => 'Parte real del punto crítico';

  @override
  String get catalogParamCurvature => 'Curvatura';

  @override
  String get catalogParamCurveMode => 'Modo de curva';

  @override
  String get catalogParamCutRadius => 'Radio de corte';

  @override
  String get catalogParamDamping => 'Amortiguación';

  @override
  String get catalogParamDeformMode => 'Modo de deformación';

  @override
  String get catalogParamDegree => 'Grado';

  @override
  String get catalogParamDensityGain => 'Ganancia de densidad';

  @override
  String get catalogParamDepth => 'Profundidad';

  @override
  String get catalogParamDiffractionMode => 'Modo de difracción';

  @override
  String get catalogParamDiffusionU => 'Difusión de U';

  @override
  String get catalogParamDiffusionV => 'Difusión de V';

  @override
  String get catalogParamDigitBase => 'Base de numeración';

  @override
  String get catalogParamDiscSize => 'Tamaño del disco';

  @override
  String get catalogParamDiscView => 'Vista del disco';

  @override
  String get catalogParamDiskTilt => 'Inclinación del disco';

  @override
  String get catalogParamDispersion => 'Dispersión';

  @override
  String get catalogParamDivergenceAngle => 'Ángulo de divergencia';

  @override
  String get catalogParamDomainWarp => 'Deformación del dominio';

  @override
  String get catalogParamDrosteScale => 'Escala de Droste';

  @override
  String get catalogParamDualCoupling => 'Acoplamiento dual';

  @override
  String get catalogParamEchoScale => 'Escala del eco';

  @override
  String get catalogParamEdgeFraction => 'Fracción del borde';

  @override
  String get catalogParamEdgeWeight => 'Peso de la arista';

  @override
  String get catalogParamEpsilon => 'Épsilon';

  @override
  String get catalogParamEquipotentialBands => 'Bandas equipotenciales';

  @override
  String get catalogParamExponentBase => 'Base del exponente';

  @override
  String get catalogParamExponentN1 => 'Exponente n1';

  @override
  String get catalogParamExponentN2 => 'Exponente n2';

  @override
  String get catalogParamFamilyMix => 'Mezcla de familias';

  @override
  String get catalogParamFeedRate => 'Tasa de alimentación';

  @override
  String get catalogParamFiberWinding => 'Enrollado de la fibra';

  @override
  String get catalogParamFieldMode => 'Modo de campo';

  @override
  String get catalogParamFiligree => 'Filigrana';

  @override
  String get catalogParamFlowStrength => 'Intensidad del flujo';

  @override
  String get catalogParamFoldAxis => 'Eje de plegado';

  @override
  String get catalogParamFoldLimit => 'Límite de plegado';

  @override
  String get catalogParamFoldRotation => 'Rotación del pliegue';

  @override
  String get catalogParamFoldScale => 'Escala de plegado';

  @override
  String get catalogParamFolding => 'Plegado';

  @override
  String get catalogParamFoldingVariant => 'Variante de plegado';

  @override
  String get catalogParamFractalFormula => 'Fórmula fractal';

  @override
  String get catalogParamFriction => 'Fricción';

  @override
  String get catalogParamGammaWeight => 'Peso gamma';

  @override
  String get catalogParamGeneratorCount => 'Número de generadores';

  @override
  String get catalogParamGraphThickness => 'Grosor de la gráfica';

  @override
  String get catalogParamGratingAperture => 'Apertura de la rejilla';

  @override
  String get catalogParamGrowthCenter => 'Centro de crecimiento';

  @override
  String get catalogParamGrowthSpeed => 'Velocidad de crecimiento';

  @override
  String get catalogParamGrowthWidth => 'Anchura de crecimiento';

  @override
  String get catalogParamHamiltonianEnergy => 'Energía hamiltoniana';

  @override
  String get catalogParamInnerScale => 'Escala interior';

  @override
  String get catalogParamIntegrationStep => 'Paso de integración';

  @override
  String get catalogParamIntermittency => 'Intermitencia';

  @override
  String get catalogParamInversionRadius => 'Radio de inversión';

  @override
  String get catalogParamInvolutionA => 'Involución a';

  @override
  String get catalogParamIterationScheme => 'Esquema de iteración';

  @override
  String get catalogParamJuliaCIm => 'Parte imaginaria de c de Julia';

  @override
  String get catalogParamJuliaCImaginary => 'Parte imaginaria de c de Julia';

  @override
  String get catalogParamJuliaCRe => 'Parte real de c de Julia';

  @override
  String get catalogParamJuliaCReal => 'Parte real de c de Julia';

  @override
  String get catalogParamJuliaImag => 'Parte imaginaria de Julia';

  @override
  String get catalogParamJuliaMode => 'Modo Julia';

  @override
  String get catalogParamJuliaReal => 'Parte real de Julia';

  @override
  String get catalogParamJumpRatio => 'Proporción del salto';

  @override
  String get catalogParamJumpiness => 'Frecuencia de saltos';

  @override
  String get catalogParamKeepProbability => 'Probabilidad de conservación';

  @override
  String get catalogParamKernelRadius => 'Radio del núcleo';

  @override
  String get catalogParamKeyframePhase => 'Fase del fotograma clave';

  @override
  String get catalogParamKillRate => 'Tasa de eliminación';

  @override
  String get catalogParamKnotTurns => 'Vueltas del nudo';

  @override
  String get catalogParamLacunarity => 'Lacunaridad';

  @override
  String get catalogParamLambdaIm => 'Parte imaginaria de lambda';

  @override
  String get catalogParamLambdaRe => 'Parte real de lambda';

  @override
  String get catalogParamLatticeDensity => 'Densidad de la retícula';

  @override
  String get catalogParamLatticeMode => 'Modo de retícula';

  @override
  String get catalogParamLatticeScale => 'Escala de la retícula';

  @override
  String get catalogParamLensMass => 'Masa de la lente';

  @override
  String get catalogParamLineThickness => 'Grosor de línea';

  @override
  String get catalogParamLineWeight => 'Peso de línea';

  @override
  String get catalogParamLoxodromicTwist => 'Torsión loxodrómica';

  @override
  String get catalogParamMapVariant => 'Variante del mapa';

  @override
  String get catalogParamMinEscapeIterations => 'Iteraciones mínimas de escape';

  @override
  String get catalogParamMirrorFolds => 'Pliegues en espejo';

  @override
  String get catalogParamMobiusP => 'p de Möbius';

  @override
  String get catalogParamMobiusQ => 'q de Möbius';

  @override
  String get catalogParamMobiusR => 'r de Möbius';

  @override
  String get catalogParamMobiusS => 's de Möbius';

  @override
  String get catalogParamMode => 'Modo';

  @override
  String get catalogParamModulus => 'Módulo';

  @override
  String get catalogParamModulusK => 'Módulo k';

  @override
  String get catalogParamMomentumKickL => 'Impulso de momento L';

  @override
  String get catalogParamMortality => 'Mortalidad';

  @override
  String get catalogParamMosaicMode => 'Modo de mosaico';

  @override
  String get catalogParamMotifIdentityFixed => 'Identidad del motivo (fija)';

  @override
  String get catalogParamMotionRate => 'Velocidad de movimiento';

  @override
  String get catalogParamMultiplier => 'Multiplicador';

  @override
  String get catalogParamNesting => 'Anidamiento';

  @override
  String get catalogParamNewtonDamping => 'Amortiguación de Newton';

  @override
  String get catalogParamNodalSharpness => 'Nitidez nodal';

  @override
  String get catalogParamNomeQ => 'Nomo elíptico q';

  @override
  String get catalogParamOffsetImag => 'Desplazamiento imaginario';

  @override
  String get catalogParamOffsetReal => 'Desplazamiento real';

  @override
  String get catalogParamOrbitDwell => 'Permanencia orbital';

  @override
  String get catalogParamOrbitSeedIm =>
      'Parte imaginaria de la semilla orbital';

  @override
  String get catalogParamOrbitSeedRe => 'Parte real de la semilla orbital';

  @override
  String get catalogParamOrbitalScale => 'Escala orbital';

  @override
  String get catalogParamOrder => 'Orden';

  @override
  String get catalogParamOrderNu => 'Orden (nu)';

  @override
  String get catalogParamOuterNoise => 'Ruido exterior';

  @override
  String get catalogParamPackingScale => 'Escala de empaquetamiento';

  @override
  String get catalogParamPaletteShift => 'Desplazamiento de paleta';

  @override
  String get catalogParamPathMode => 'Modo de trayectoria';

  @override
  String get catalogParamPatternScale => 'Escala del patrón';

  @override
  String get catalogParamPearlRadius => 'Radio de la perla';

  @override
  String get catalogParamPetalCount => 'Número de pétalos';

  @override
  String get catalogParamPhase => 'Fase';

  @override
  String get catalogParamPhoenixCImaginary => 'Parte imaginaria de c de Fénix';

  @override
  String get catalogParamPhoenixCReal => 'Parte real de c de Fénix';

  @override
  String get catalogParamPhoenixDegree => 'Grado de Fénix';

  @override
  String get catalogParamPhoenixFeedback => 'Realimentación de Fénix';

  @override
  String get catalogParamPlaneAngleA => 'Ángulo del plano A';

  @override
  String get catalogParamPlaneAngleB => 'Ángulo del plano B';

  @override
  String get catalogParamPlantDiffusion => 'Difusión de la vegetación';

  @override
  String get catalogParamPoints => 'Puntos';

  @override
  String get catalogParamPolygonSides => 'Lados del polígono';

  @override
  String get catalogParamPolygonSidesP => 'Lados del polígono p';

  @override
  String get catalogParamPolygonSpread => 'Extensión del polígono';

  @override
  String get catalogParamPolygonsPerVertexQ => 'Polígonos por vértice q';

  @override
  String get catalogParamPolylogOrder => 'Orden del polilogaritmo';

  @override
  String get catalogParamPolynomial => 'Polinomio';

  @override
  String get catalogParamPolynomialDegree => 'Grado del polinomio';

  @override
  String get catalogParamPolynomialOrder => 'Orden del polinomio';

  @override
  String get catalogParamPositionKickK => 'Impulso de posición K';

  @override
  String get catalogParamPowerD => 'Potencia (d)';

  @override
  String get catalogParamPowerM => 'Potencia m';

  @override
  String get catalogParamPowerN => 'Potencia n';

  @override
  String get catalogParamPredation => 'Depredación';

  @override
  String get catalogParamPredatorDeath => 'Mortalidad de los depredadores';

  @override
  String get catalogParamPredatorDiffusion => 'Difusión de los depredadores';

  @override
  String get catalogParamPresetScale => 'Escala del preajuste';

  @override
  String get catalogParamPreyDiffusion => 'Difusión de las presas';

  @override
  String get catalogParamPreyGrowth => 'Crecimiento de las presas';

  @override
  String get catalogParamPrimeP => 'Primo p';

  @override
  String get catalogParamQDeformation => 'Deformación q';

  @override
  String get catalogParamQuasiFuchsianBend => 'Curvatura cuasifuchsiana';

  @override
  String get catalogParamQuasiperiodicForcing => 'Forzamiento cuasiperiódico';

  @override
  String get catalogParamRadialRepeats => 'Repeticiones radiales';

  @override
  String get catalogParamRadialSymmetry => 'Simetría radial';

  @override
  String get catalogParamRadiusRatio => 'Proporción de radios';

  @override
  String get catalogParamRainfall => 'Precipitación';

  @override
  String get catalogParamRandomSeed => 'Semilla aleatoria';

  @override
  String get catalogParamRayDensity => 'Densidad de rayos';

  @override
  String get catalogParamRaySteps => 'Pasos del rayo';

  @override
  String get catalogParamRecursiveDetail => 'Detalle recursivo';

  @override
  String get catalogParamRefractoryPeriod => 'Período refractario';

  @override
  String get catalogParamRelaxation => 'Relajación';

  @override
  String get catalogParamResonanceMode => 'Modo de resonancia';

  @override
  String get catalogParamRiddleScale => 'Escala de perforación';

  @override
  String get catalogParamRidgeMix => 'Mezcla de crestas';

  @override
  String get catalogParamRingCount => 'Número de anillos';

  @override
  String get catalogParamRingRadius => 'Radio del anillo';

  @override
  String get catalogParamRingsPerRing => 'Anillos por anillo';

  @override
  String get catalogParamRotationPhase => 'Fase de rotación';

  @override
  String get catalogParamRotationRate => 'Velocidad de rotación';

  @override
  String get catalogParamRotationTurns => 'Rotación (vueltas)';

  @override
  String get catalogParamRoughness => 'Rugosidad';

  @override
  String get catalogParamRule => 'Regla';

  @override
  String get catalogParamSampleRadius => 'Radio de muestreo';

  @override
  String get catalogParamSamples => 'Muestras';

  @override
  String get catalogParamScale => 'Escala';

  @override
  String get catalogParamSectionRoll => 'Giro de la sección';

  @override
  String get catalogParamSeed => 'Semilla';

  @override
  String get catalogParamSeedImaginary => 'Parte imaginaria de la semilla';

  @override
  String get catalogParamSeedReal => 'Parte real de la semilla';

  @override
  String get catalogParamSeedSize => 'Tamaño de semilla';

  @override
  String get catalogParamSeeds => 'Semillas';

  @override
  String get catalogParamSeriesTerms => 'Términos de la serie';

  @override
  String get catalogParamSeriesWeight => 'Peso de la serie';

  @override
  String get catalogParamSettleSteps => 'Pasos de estabilización';

  @override
  String get catalogParamShading => 'Sombreado';

  @override
  String get catalogParamShape => 'Forma';

  @override
  String get catalogParamShapeScale => 'Escala de la forma';

  @override
  String get catalogParamSharpness => 'Nitidez';

  @override
  String get catalogParamSides => 'Lados';

  @override
  String get catalogParamSpeedFactor => 'Factor de velocidad';

  @override
  String get catalogParamSphereRadius => 'Radio de la esfera';

  @override
  String get catalogParamSpin => 'Giro';

  @override
  String get catalogParamSpiralArmsA => 'Brazos de espiral A';

  @override
  String get catalogParamSpiralArmsB => 'Brazos de espiral B';

  @override
  String get catalogParamStarPoints => 'Puntas de la estrella';

  @override
  String get catalogParamStates => 'Estados';

  @override
  String get catalogParamStopChance => 'Probabilidad de detenerse';

  @override
  String get catalogParamSturmianSlope => 'Pendiente sturmiana';

  @override
  String get catalogParamSubstitutionSequence => 'Secuencia de sustitución';

  @override
  String get catalogParamSurvivalMask => 'Máscara de supervivencia';

  @override
  String get catalogParamSymmetry => 'Simetría';

  @override
  String get catalogParamSymmetryM => 'Simetría m';

  @override
  String get catalogParamSymmetryOrder => 'Orden de simetría';

  @override
  String get catalogParamSystemVariant => 'Variante del sistema';

  @override
  String get catalogParamTermAAmplitude => 'Amplitud del término A';

  @override
  String get catalogParamTermAPower => 'Potencia del término A';

  @override
  String get catalogParamTermDAmplitude => 'Amplitud del término D';

  @override
  String get catalogParamTermDPower => 'Potencia del término D';

  @override
  String get catalogParamTermGAmplitude => 'Amplitud del término G';

  @override
  String get catalogParamTermGPower => 'Potencia del término G';

  @override
  String get catalogParamThetaFamily => 'Familia theta';

  @override
  String get catalogParamThreshold => 'Umbral';

  @override
  String get catalogParamThueMorseRows => 'Filas de Thue-Morse';

  @override
  String get catalogParamTileMotif => 'Motivo de tesela';

  @override
  String get catalogParamTilePhase => 'Fase de tesela';

  @override
  String get catalogParamTileScale => 'Escala de tesela';

  @override
  String get catalogParamTileShape => 'Forma de tesela';

  @override
  String get catalogParamTilesAroundVertex => 'Teselas por vértice';

  @override
  String get catalogParamTilt => 'Inclinación';

  @override
  String get catalogParamTipScale => 'Escala de punta';

  @override
  String get catalogParamTongueMode => 'Modo de lengua';

  @override
  String get catalogParamTraceImag => 'Parte imaginaria de la traza';

  @override
  String get catalogParamTraceReal => 'Parte real de la traza';

  @override
  String get catalogParamTrackedRoot => 'Raíz seguida';

  @override
  String get catalogParamTrapImag => 'Trampa (parte imaginaria)';

  @override
  String get catalogParamTrapMode => 'Modo de trampa';

  @override
  String get catalogParamTrapReal => 'Trampa (parte real)';

  @override
  String get catalogParamTurnsPerTurn => 'Vueltas por vuelta';

  @override
  String get catalogParamTwist => 'Torsión';

  @override
  String get catalogParamVariant => 'Variante';

  @override
  String get catalogParamVariant0Pascal1Ulam => 'Variante (0 Pascal, 1 Ulam)';

  @override
  String get catalogParamVariation => 'Variación';

  @override
  String get catalogParamVertices => 'Vértices';

  @override
  String get catalogParamViewMode => 'Modo de vista';

  @override
  String get catalogParamVolumeSteps => 'Pasos de volumen';

  @override
  String get catalogParamWalkerJitter => 'Perturbación del caminante';

  @override
  String get catalogParamWarpStrength => 'Intensidad de deformación';

  @override
  String get catalogParamWaterDiffusion => 'Difusión del agua';

  @override
  String get catalogParamWindowAngle => 'Ángulo de la ventana';

  @override
  String get catalogParamWireScale => 'Escala del alambre';

  @override
  String get catalogParamWireWidth => 'Grosor del alambre';

  @override
  String get catalogParamYScale => 'Escala de y';

  @override
  String get catalogPreset3DFractalRelief => 'Fractal 3D en relieve';

  @override
  String get catalogPresetAngryRelief => 'Furia en relieve';

  @override
  String get catalogPresetArmada => 'Flota';

  @override
  String get catalogPresetAshFlame => 'Ceniza y llama';

  @override
  String get catalogPresetAsymmetricN5M2 => 'Asimétrico (n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => 'Aurora boreal';

  @override
  String get catalogPresetAxis => 'Eje';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Barnsley J1 en relieve';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Barnsley J2 en relieve';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Barnsley J3 en relieve';

  @override
  String get catalogPresetBasReliefDawn => 'Bajorrelieve al amanecer';

  @override
  String get catalogPresetBasReliefDusk => 'Bajorrelieve al anochecer';

  @override
  String get catalogPresetBasReliefForge => 'Bajorrelieve de fragua';

  @override
  String get catalogPresetBasReliefHull => 'Bajorrelieve del casco';

  @override
  String get catalogPresetBasReliefIron => 'Bajorrelieve de hierro';

  @override
  String get catalogPresetBasReliefJade => 'Bajorrelieve de jade';

  @override
  String get catalogPresetBasReliefKnot => 'Bajorrelieve de nudo';

  @override
  String get catalogPresetBasReliefMoonlit =>
      'Bajorrelieve a la luz de la luna';

  @override
  String get catalogPresetBasReliefPlains => 'Bajorrelieve de llanuras';

  @override
  String get catalogPresetBasReliefQuad => 'Bajorrelieve cuádruple';

  @override
  String get catalogPresetBasReliefQuint => 'Bajorrelieve quíntuple';

  @override
  String get catalogPresetBasReliefSeahorse =>
      'Bajorrelieve de caballito de mar';

  @override
  String get catalogPresetBasReliefStampede => 'Bajorrelieve de estampida';

  @override
  String get catalogPresetBasReliefStorm => 'Bajorrelieve de tormenta';

  @override
  String get catalogPresetBasReliefSunrise => 'Bajorrelieve al salir el sol';

  @override
  String get catalogPresetBasReliefTrine => 'Bajorrelieve triple';

  @override
  String get catalogPresetBicomplexRelief => 'Bicomplejo en relieve';

  @override
  String get catalogPresetBiomorphRelief => 'Biomorfo en relieve';

  @override
  String get catalogPresetBlaschkeRelief => 'Blaschke en relieve';

  @override
  String get catalogPresetBoundaryGlow => 'Resplandor del borde';

  @override
  String get catalogPresetBoundedSphere => 'Esfera acotada';

  @override
  String get catalogPresetBranching => 'Ramificación';

  @override
  String get catalogPresetBreathingForm => 'Forma palpitante';

  @override
  String get catalogPresetBulbilCluster => 'Racimo de bulbillos';

  @override
  String get catalogPresetBulletShotRelief => 'Disparo en relieve';

  @override
  String get catalogPresetBurningShipD100 => 'Barco ardiente d=10.0';

  @override
  String get catalogPresetBurningShipD110 => 'Barco ardiente d=11.0';

  @override
  String get catalogPresetBurningShipD120 => 'Barco ardiente d=12.0';

  @override
  String get catalogPresetBurningShipD15 => 'Barco ardiente d=1.5';

  @override
  String get catalogPresetBurningShipD25 => 'Barco ardiente d=2.5';

  @override
  String get catalogPresetBurningShipD30 => 'Barco ardiente d=3.0';

  @override
  String get catalogPresetBurningShipD40 => 'Barco ardiente d=4.0';

  @override
  String get catalogPresetBurningShipD50 => 'Barco ardiente d=5.0';

  @override
  String get catalogPresetBurningShipD60 => 'Barco ardiente d=6.0';

  @override
  String get catalogPresetBurningShipD70 => 'Barco ardiente d=7.0';

  @override
  String get catalogPresetBurningShipD80 => 'Barco ardiente d=8.0';

  @override
  String get catalogPresetBurningShipD90 => 'Barco ardiente d=9.0';

  @override
  String get catalogPresetCactusRelief => 'Cactus en relieve';

  @override
  String get catalogPresetCantorCircles => 'Círculos de Cantor';

  @override
  String get catalogPresetCarRoadRelief => 'Carretera en relieve';

  @override
  String get catalogPresetCathedral => 'Catedral';

  @override
  String get catalogPresetChebyshevRelief => 'Chebyshev en relieve';

  @override
  String get catalogPresetClassicBulb => 'Bulbo clásico';

  @override
  String get catalogPresetClassicM3 => 'Clásico m=3';

  @override
  String get catalogPresetCleanY20 => 'Y20 limpio';

  @override
  String get catalogPresetCloseUp => 'Primer plano';

  @override
  String get catalogPresetCollatzRelief => 'Collatz en relieve';

  @override
  String get catalogPresetCompactWirebox => 'Caja de alambre compacta';

  @override
  String get catalogPresetContusedFieldsRelief =>
      'Campos magullados en relieve';

  @override
  String get catalogPresetCoralReef => 'Arrecife de coral';

  @override
  String get catalogPresetCoshRelief => 'Cosh en relieve';

  @override
  String get catalogPresetCosineRelief => 'Coseno en relieve';

  @override
  String get catalogPresetCosmicRebirth => 'Renacimiento cósmico';

  @override
  String get catalogPresetCosmicWeb => 'Red cósmica';

  @override
  String get catalogPresetCowlickRelief => 'Remolino en relieve';

  @override
  String get catalogPresetCrazybrotRelief => 'Crazybrot en relieve';

  @override
  String get catalogPresetCrossBasins => 'Cuencas en cruz';

  @override
  String get catalogPresetCrystal => 'Cristal';

  @override
  String get catalogPresetCrystalCathedral => 'Catedral de cristal';

  @override
  String get catalogPresetCrystalPyramid => 'Pirámide de cristal';

  @override
  String get catalogPresetCubicBasins => 'Cuencas cúbicas';

  @override
  String get catalogPresetCurvatureBands => 'Bandas de curvatura';

  @override
  String get catalogPresetCurvatureRelief => 'Curvatura en relieve';

  @override
  String get catalogPresetCymbalLace => 'Encaje de platillo';

  @override
  String get catalogPresetDamagedDoubleBrotRelief =>
      'DoubleBrot dañado en relieve';

  @override
  String get catalogPresetDecagonalBoundary => 'Frontera decagonal';

  @override
  String get catalogPresetDeepOcean => 'Océano profundo';

  @override
  String get catalogPresetDeepSeaWreck => 'Naufragio en las profundidades';

  @override
  String get catalogPresetDeepSlice => 'Corte profundo';

  @override
  String get catalogPresetDeepSpiral => 'Espiral profunda';

  @override
  String get catalogPresetDeepTrap => 'Trampa profunda';

  @override
  String get catalogPresetDendrite => 'Dendrita';

  @override
  String get catalogPresetDendriteGrowth => 'Crecimiento dendrítico';

  @override
  String get catalogPresetDenseStripe => 'Franjas densas';

  @override
  String get catalogPresetDouadyRabbit => 'Conejo de Douady';

  @override
  String get catalogPresetDragonGlow => 'Resplandor de dragón';

  @override
  String get catalogPresetDragonRelief => 'Dragón en relieve';

  @override
  String get catalogPresetDragonSBreath => 'Aliento de dragón';

  @override
  String get catalogPresetDrillRelief => 'Taladro en relieve';

  @override
  String get catalogPresetDruidRelief => 'Druida en relieve';

  @override
  String get catalogPresetDuckyRelief => 'Patito en relieve';

  @override
  String get catalogPresetEatenRelief => 'Mordisco en relieve';

  @override
  String get catalogPresetElectricStorm => 'Tormenta eléctrica';

  @override
  String get catalogPresetElephantValley => 'Valle de los elefantes';

  @override
  String get catalogPresetEmberGlow => 'Resplandor de brasas';

  @override
  String get catalogPresetEmberKnot => 'Nudo de brasas';

  @override
  String get catalogPresetEmberVault => 'Bóveda de brasas';

  @override
  String get catalogPresetEmbossedJulia => 'Julia en relieve';

  @override
  String get catalogPresetEmbossedPhoenix => 'Fénix en relieve';

  @override
  String get catalogPresetEmission => 'Emisión';

  @override
  String get catalogPresetExactOverlap => 'Solapamiento exacto';

  @override
  String get catalogPresetExponentialRelief => 'Exponencial en relieve';

  @override
  String get catalogPresetFatouRelief => 'Fatou en relieve';

  @override
  String get catalogPresetFeatherRelief => 'Pluma en relieve';

  @override
  String get catalogPresetFeatheredWings => 'Alas emplumadas';

  @override
  String get catalogPresetFilamentJuliaRelief =>
      'Julia de filamentos en relieve';

  @override
  String get catalogPresetFilamentRelief => 'Filamento en relieve';

  @override
  String get catalogPresetFilamentStorm => 'Tormenta de filamentos';

  @override
  String get catalogPresetFineDetail => 'Detalle fino';

  @override
  String get catalogPresetFirePentagon => 'Pentágono de fuego';

  @override
  String get catalogPresetFirebird => 'Pájaro de fuego';

  @override
  String get catalogPresetFishRelief => 'Pez en relieve';

  @override
  String get catalogPresetFlameRelief => 'Llama en relieve';

  @override
  String get catalogPresetFoldRelief => 'Pliegue en relieve';

  @override
  String get catalogPresetFoldedSpace => 'Espacio plegado';

  @override
  String get catalogPresetFullSet => 'Conjunto completo';

  @override
  String get catalogPresetGhostShip => 'Barco fantasma';

  @override
  String get catalogPresetGlynnRelief => 'Glynn en relieve';

  @override
  String get catalogPresetGoldenBubbles => 'Burbujas doradas';

  @override
  String get catalogPresetGoldenOrnaments => 'Adornos dorados';

  @override
  String get catalogPresetHalfPowerRelief => 'Potencia media en relieve';

  @override
  String get catalogPresetHerdRelief => 'Manada en relieve';

  @override
  String get catalogPresetHornRelief => 'Cuerno en relieve';

  @override
  String get catalogPresetHorseshoeKaleidoscope =>
      'Caleidoscopio de herraduras';

  @override
  String get catalogPresetIceCrystal => 'Cristal de hielo';

  @override
  String get catalogPresetIceLantern => 'Farol de hielo';

  @override
  String get catalogPresetInfernoBox => 'Caja infernal';

  @override
  String get catalogPresetInfernoCore => 'Núcleo infernal';

  @override
  String get catalogPresetInverseMandelbrotRelief =>
      'Mandelbrot inverso en relieve';

  @override
  String get catalogPresetJuliaFilaments => 'Filamentos de Julia';

  @override
  String get catalogPresetLaceRosette => 'Roseta de encaje';

  @override
  String get catalogPresetLambdaRelief => 'Lambda en relieve';

  @override
  String get catalogPresetLambertWRelief => 'Lambert W en relieve';

  @override
  String get catalogPresetLatticeCrown => 'Corona reticular';

  @override
  String get catalogPresetLichenPattern => 'Patrón de liquen';

  @override
  String get catalogPresetLightningRelief => 'Relámpago en relieve';

  @override
  String get catalogPresetLightningStrike => 'Rayo';

  @override
  String get catalogPresetLightningTree => 'Árbol de rayos';

  @override
  String get catalogPresetMagnetIIRelief => 'Magnet II en relieve';

  @override
  String get catalogPresetMagnetRelief => 'Magnet en relieve';

  @override
  String get catalogPresetMandalaFence => 'Cerca de mandalas';

  @override
  String get catalogPresetManowarRelief => 'Manowar en relieve';

  @override
  String get catalogPresetMastRigging => 'Mástil y aparejos';

  @override
  String get catalogPresetMembraneGlow => 'Resplandor de membrana';

  @override
  String get catalogPresetMidnightPhoenix => 'Fénix de medianoche';

  @override
  String get catalogPresetMiniMandelbrot => 'Mini Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => 'Espejo en relieve';

  @override
  String get catalogPresetNecklaceRelief => 'Collar en relieve';

  @override
  String get catalogPresetNecklaceRing => 'Anillo de cuentas';

  @override
  String get catalogPresetNeonVoyage => 'Viaje de neón';

  @override
  String get catalogPresetNovaClassic => 'Nova clásica';

  @override
  String get catalogPresetNovaSpiral => 'Espiral de Nova';

  @override
  String get catalogPresetOcticBoundary => 'Frontera octogonal';

  @override
  String get catalogPresetOcticCrown => 'Corona de octavo grado';

  @override
  String get catalogPresetOpeningRosette => 'Roseta en flor';

  @override
  String get catalogPresetOrganicFlow => 'Flujo orgánico';

  @override
  String get catalogPresetOverRelaxed => 'Sobrerrelajación';

  @override
  String get catalogPresetPearlNecklace => 'Collar de perlas';

  @override
  String get catalogPresetPentagonalBasins => 'Cuencas pentagonales';

  @override
  String get catalogPresetPlane2070 => 'Plano 20/70';

  @override
  String get catalogPresetPlane35115 => 'Plano 35/115';

  @override
  String get catalogPresetPlane7020 => 'Plano 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'Lámina de plasma';

  @override
  String get catalogPresetPlateFigure => 'Figura de placa';

  @override
  String get catalogPresetPowerSumRelief => 'Suma de potencias en relieve';

  @override
  String get catalogPresetPrairieThunder => 'Trueno en la pradera';

  @override
  String get catalogPresetPrisonRelief => 'Prisión en relieve';

  @override
  String get catalogPresetQuadSymmetry => 'Simetría cuádruple';

  @override
  String get catalogPresetQuadraticBody => 'Cuerpo cuadrático';

  @override
  String get catalogPresetQuantumJellyfish => 'Medusa cuántica';

  @override
  String get catalogPresetQuarticAttraction => 'Atracción cuártica';

  @override
  String get catalogPresetQuarticRings => 'Anillos cuárticos';

  @override
  String get catalogPresetQuaternionRelief => 'Cuaternión en relieve';

  @override
  String get catalogPresetRationalMapRelief => 'Mapa racional en relieve';

  @override
  String get catalogPresetRationalRelief => 'Racional en relieve';

  @override
  String get catalogPresetRauzyWindow => 'Ventana de Rauzy';

  @override
  String get catalogPresetRelaxed => 'Relajado';

  @override
  String get catalogPresetRelaxedQuartic => 'Cuártica relajada';

  @override
  String get catalogPresetRelief => '℘ en relieve';

  @override
  String get catalogPresetReliefGlow => 'Resplandor en relieve';

  @override
  String get catalogPresetRising => 'Ascenso';

  @override
  String get catalogPresetRookMod2 => 'Torre mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'Cuadrifolio de zafiro';

  @override
  String get catalogPresetSeahorseValley => 'Valle de los caballitos de mar';

  @override
  String get catalogPresetSharkFinRelief => 'Aleta de tiburón en relieve';

  @override
  String get catalogPresetSiegelDisk => 'Disco de Siegel';

  @override
  String get catalogPresetSimonbrotRelief => 'Simonbrot en relieve';

  @override
  String get catalogPresetSinZ2Relief => 'sin(z²) en relieve';

  @override
  String get catalogPresetSineMandelbrotRelief =>
      'Mandelbrot de seno en relieve';

  @override
  String get catalogPresetSineRelief => 'Seno en relieve';

  @override
  String get catalogPresetSingularityRelief => 'Singularidad en relieve';

  @override
  String get catalogPresetSinhRelief => 'Sinh en relieve';

  @override
  String get catalogPresetSolarFlare => 'Llamarada solar';

  @override
  String get catalogPresetSpaceFractalRelief => 'Fractal espacial en relieve';

  @override
  String get catalogPresetSpiderRelief => 'Araña en relieve';

  @override
  String get catalogPresetSpikyVariant => 'Variante con púas';

  @override
  String get catalogPresetSpiralArms => 'Brazos de espiral';

  @override
  String get catalogPresetSpiralGalaxy => 'Galaxia espiral';

  @override
  String get catalogPresetSpiralWeb => 'Red en espiral';

  @override
  String get catalogPresetSplitComplexRelief =>
      'Complejo hiperbólico en relieve';

  @override
  String get catalogPresetSquareLattice => 'Retícula cuadrada';

  @override
  String get catalogPresetSquaresMod2 => 'Cuadrados mod 2';

  @override
  String get catalogPresetStoneFold => 'Pliegue de piedra';

  @override
  String get catalogPresetStripeRelief => 'Franja en relieve';

  @override
  String get catalogPresetSwirlTriad => 'Tríada de remolinos';

  @override
  String get catalogPresetSymmetric => 'Simétrico';

  @override
  String get catalogPresetSymmetricN3M3 => 'Simétrico (n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'TIA en relieve';

  @override
  String get catalogPresetTalisRelief => 'Talis en relieve';

  @override
  String get catalogPresetTangentRelief => 'Tangente en relieve';

  @override
  String get catalogPresetTanhRelief => 'Tanh en relieve';

  @override
  String get catalogPresetTessarineRelief => 'Tesarina en relieve';

  @override
  String get catalogPresetTetrationRelief => 'Tetración en relieve';

  @override
  String get catalogPresetTheVessel => 'El navío';

  @override
  String get catalogPresetThreeBasins => 'Tres cuencas';

  @override
  String get catalogPresetThreeRoots => 'Tres raíces';

  @override
  String get catalogPresetToroidalFold => 'Pliegue toroidal';

  @override
  String get catalogPresetTrefoilBasins => 'Cuencas en trébol';

  @override
  String get catalogPresetTripleHorn => 'Cuerno triple';

  @override
  String get catalogPresetTwinHourglass => 'Reloj de arena doble';

  @override
  String get catalogPresetTwoAndHalfRelief => 'Dos y medio en relieve';

  @override
  String get catalogPresetUndefinedRelief => 'Indefinido en relieve';

  @override
  String get catalogPresetVaseRelief => 'Jarrón en relieve';

  @override
  String get catalogPresetVeil => 'Velo';

  @override
  String get catalogPresetVioletCathedral => 'Catedral violeta';

  @override
  String get catalogPresetVioletShell => 'Capa violeta';

  @override
  String get catalogPresetVirialRelief => 'Virial en relieve';

  @override
  String get catalogPresetVolcanicAsh => 'Ceniza volcánica';

  @override
  String get catalogPresetWeierstrassRelief => 'Weierstrass en relieve';

  @override
  String get catalogPresetWhiteCore => 'Núcleo blanco';

  @override
  String get catalogPresetWovenShell => 'Concha tejida';

  @override
  String get catalogPresetZetaRelief => 'Zeta en relieve';

  @override
  String get catalogPresetZirconZityRelief => 'Zircon Zity en relieve';

  @override
  String get catalogTitle34LifeB34S34 => 'Vida 3/4 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'Empaquetamiento apoloniano de esferas 3D';

  @override
  String get catalogTitleAbelianSandpile => 'Pila de arena abeliana';

  @override
  String get catalogTitleAirplaneJulia => 'Julia de avión';

  @override
  String get catalogTitleAizawaAttractor => 'Atractor de Aizawa';

  @override
  String get catalogTitleAlternatedIteration => 'Iteración alternada';

  @override
  String get catalogTitleAmazingBox => 'Caja asombrosa';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Teselado de Ammann-Beenker';

  @override
  String get catalogTitleAnnealB4678S35678 => 'Recocido B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'Antibuddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Tamiz de Apolonio';

  @override
  String get catalogTitleArneodoAttractor => 'Atractor de Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'Mapa del gato de Arnold';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'Lenguas de Arnold y mapa circular';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Fractal de Arnoux-Rauzy';

  @override
  String get catalogTitleAstralSigilLoom => 'Telar de sellos astrales';

  @override
  String get catalogTitleAstroidFractal => 'Fractal astroide';

  @override
  String get moduleDla3d => 'Agregación limitada por difusión 3D';

  @override
  String get dlaSites => 'Sitios';

  @override
  String get dlaBudget => 'Límite de pasos';

  @override
  String get dlaTruncated => 'Límite de pasos alcanzado';

  @override
  String get mathDla3d =>
      'Las partículas se mueven al azar y se adhieren a caras vecinas en una malla finita.';

  @override
  String get moduleCubicQuaternionJulia => 'Julia cuaterniónico cúbico';

  @override
  String get mathFiniteConstruction =>
      'Construcción finita, no un fractal infinito.';

  @override
  String get mathOrbitSample =>
      'Solo se ven algunos puntos de una única órbita.';

  @override
  String get mathSeparatedCircles =>
      'Los círculos vecinos están separados, no son tangentes.';

  @override
  String get mathPixelOrbitLimits =>
      'Cada píxel inicia una órbita finita. La imagen no muestra el atractor completo.';

  @override
  String get mathSteffensen => 'Método de Steffensen';

  @override
  String get mathElementaryLimits =>
      'Solo las reglas 90 y 150 usan fórmulas cerradas. Las demás usan texturas.';

  @override
  String get mathRuleTexture =>
      'El sombreador dibuja una textura procedimental, no la evolución de esta regla.';

  @override
  String get mathZetaNewtonLimits =>
      'Aproximación de zeta con un número finito de términos; el color no demuestra la convergencia';

  @override
  String get mathAizawaLimits =>
      'La imagen proyecta seis trayectorias numéricas cortas sobre un plano.';

  @override
  String get mathRayMarching => 'Avance por pasos a lo largo del rayo';

  @override
  String get mathRayMarchingLimits =>
      'El avance a lo largo del rayo usa una estimación de la distancia con un límite fijo de iteraciones.';

  @override
  String get mathCubicQuaternionLimits =>
      'La resolución es limitada. El muestreo puede omitir detalles más finos que un paso del rayo.';

  @override
  String get moduleMengerSection => 'Sección de la esponja de Menger 4D';

  @override
  String get paramMengerSlice => 'Corte k';

  @override
  String get mathMengerSection =>
      'En cada nivel, como máximo un dígito ternario puede ser 1. Todas las secciones conservan las esquinas. Si no ves nada, restablece la vista.';

  @override
  String get moduleBakerMap => 'Mapa del panadero (cuadrado unidad)';

  @override
  String get mathBakerLimits =>
      'Estirar y apilar. El rojo y el verde muestran las coordenadas finales. Se omiten los puntos fuera del cuadrado.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'Mapa del panadero y dominio errante';

  @override
  String get catalogTitleBarnsleyFern => 'Helecho de Barnsley';

  @override
  String get catalogTitleBasilicaJulia => 'Julia de basílica';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'Entropía de cuencas y mapa de incertidumbre';

  @override
  String get catalogTitleBedfordMcMullenCarpet =>
      'Alfombra de Bedford-McMullen';

  @override
  String get catalogTitleBenesiFractal => 'Fractal de Benesi';

  @override
  String get catalogTitleBesselZeroField => 'Campo de ceros de Bessel';

  @override
  String get catalogTitleBicomplexMandelbrot => 'Mandelbrot bicomplejo';

  @override
  String get catalogTitleBifurcationDiagramExplorer =>
      'Explorador de diagramas de bifurcación';

  @override
  String get catalogTitleBiomorph => 'Biomorfo';

  @override
  String get catalogTitleBlaschkeProduct => 'Producto de Blaschke';

  @override
  String get catalogTitleBogdanovMap => 'Mapa de Bogdanov';

  @override
  String get catalogTitleBoualiAttractor => 'Atractor de Bouali';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'Potencia con rama seleccionada z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'Potencia con rama seleccionada z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'Potencia con rama seleccionada z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'Potencia con rama seleccionada z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'Potencia con rama seleccionada z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'Potencia con rama seleccionada z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'Potencia con rama seleccionada z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'Potencia con rama seleccionada z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'Potencia con rama seleccionada z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => 'Árbol ramificado 3D';

  @override
  String get catalogTitleBrianSBrain => 'Cerebro de Brian';

  @override
  String get catalogTitleBroccoliJulia => 'Julia de brócoli';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot (aprox.)';

  @override
  String get catalogTitleBuddhabrotFull => 'Buddhabrot completo';

  @override
  String get catalogTitleBuffaloCubic => 'Buffalo cúbico';

  @override
  String get catalogTitleBuffaloCubicJulia => 'Julia de Buffalo cúbico';

  @override
  String get catalogTitleBuffaloPower7 => 'Buffalo de potencia 7';

  @override
  String get catalogTitleBugsB3567S15678 => 'Insectos B3567/S15678';

  @override
  String get catalogTitleBulbils => 'Bulbillos';

  @override
  String get catalogTitleBulletShot => 'Disparo';

  @override
  String get catalogTitleBurkeShawAttractor => 'Atractor de Burke-Shaw';

  @override
  String get catalogTitleBurningShip4 => 'Barco ardiente ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'Julia de barco ardiente⁴';

  @override
  String get catalogTitleBurningShip5 => 'Barco ardiente ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'Julia de barco ardiente⁵';

  @override
  String get catalogTitleBurningShip6 => 'Barco ardiente⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'Julia de barco ardiente⁶';

  @override
  String get catalogTitleBurningShipCubicJulia =>
      'Julia de barco ardiente cúbico';

  @override
  String get catalogTitleBurningShipD10 => 'Barco ardiente d=10';

  @override
  String get catalogTitleBurningShipD11 => 'Barco ardiente d=11';

  @override
  String get catalogTitleBurningShipD12 => 'Barco ardiente d=12';

  @override
  String get catalogTitleBurningShipD7 => 'Barco ardiente d=7';

  @override
  String get catalogTitleBurningShipD8 => 'Barco ardiente d=8';

  @override
  String get catalogTitleBurningShipD9 => 'Barco ardiente d=9';

  @override
  String get catalogTitleBurningShipJulia => 'Julia de barco ardiente';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'Teselado logopolar de barco ardiente';

  @override
  String get catalogTitleBurningShipPower7 => 'Barco ardiente de potencia 7';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'Julia de barco ardiente de potencia 7';

  @override
  String get catalogTitleBurningShipZ15 => 'Barco ardiente z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Barco ardiente z^2.5';

  @override
  String get catalogTitleCactusFractal => 'Fractal de cactus';

  @override
  String get catalogTitleCactusJulia => 'Julia de cactus';

  @override
  String get catalogTitleCantorCrossCrystal => 'Cristal de cruces de Cantor';

  @override
  String get catalogTitleCantorDust => 'Polvo de Cantor';

  @override
  String get catalogTitleCantorDust3D => 'Polvo de Cantor 3D';

  @override
  String get catalogTitleCantorSet => 'Conjunto de Cantor';

  @override
  String get catalogTitleCarRoad => 'Carretera';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'Julia de bulbo de coliflor';

  @override
  String get catalogTitleCayleyGraphFractal => 'Fractal del grafo de Cayley';

  @override
  String get catalogTitleCelticCubic => 'Celtic cúbico';

  @override
  String get catalogTitleCelticCubicJulia => 'Julia de Celtic cúbico';

  @override
  String get catalogTitleCelticHeart => 'Corazón Celtic';

  @override
  String get catalogTitleCelticPower7 => 'Celtic de potencia 7';

  @override
  String get catalogTitleCentrallySymmetricJulia =>
      'Julia con simetría central';

  @override
  String get catalogTitleCesaroFractal => 'Fractal de Cesàro';

  @override
  String get catalogTitleChairTiling => 'Teselado de sillas';

  @override
  String get catalogTitleChebyshevFractal => 'Fractal de Chebyshev';

  @override
  String get catalogTitleChebyshevHalleyParam =>
      'Parámetro de Chebyshev-Halley';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Farol nodal de Chebyshev';

  @override
  String get catalogTitleChenAttractor => 'Atractor de Chen';

  @override
  String get catalogTitleChenLeeAttractor => 'Atractor de Chen-Lee';

  @override
  String get catalogTitleChladniNodalField => 'Campo nodal de Chladni';

  @override
  String get catalogTitleChromaticArachnidLattice =>
      'Retícula arácnida cromática';

  @override
  String get catalogTitleChuaSCircuit => 'Circuito de Chua';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'Circuito de Chua de doble espiral';

  @override
  String get catalogTitleCircleInversionGasket => 'Tamiz de inversión circular';

  @override
  String get catalogTitleCircleMapLyapunov => 'Lyapunov del mapa circular';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'Mapa conforme de empaquetamiento de círculos';

  @override
  String get catalogTitleCliffordArms => 'Brazos de Clifford';

  @override
  String get catalogTitleCliffordAttractor => 'Atractor de Clifford';

  @override
  String get catalogTitleCliffordButterfly => 'Mariposa de Clifford';

  @override
  String get catalogTitleCliffordCoral => 'Coral de Clifford';

  @override
  String get catalogTitleCliffordCrystal => 'Cristal de Clifford';

  @override
  String get catalogTitleCliffordDisk => 'Disco de Clifford';

  @override
  String get catalogTitleCliffordDunes => 'Dunas de Clifford';

  @override
  String get catalogTitleCliffordFan => 'Abanico de Clifford';

  @override
  String get catalogTitleCliffordFlame => 'Llama de Clifford';

  @override
  String get catalogTitleCliffordFlower => 'Flor de Clifford';

  @override
  String get catalogTitleCliffordGalaxy => 'Galaxia de Clifford';

  @override
  String get catalogTitleCliffordHearts => 'Corazones de Clifford';

  @override
  String get catalogTitleCliffordInfinity => 'Infinito de Clifford';

  @override
  String get catalogTitleCliffordKnot => 'Nudo de Clifford';

  @override
  String get catalogTitleCliffordLace => 'Encaje de Clifford';

  @override
  String get catalogTitleCliffordMist => 'Neblina de Clifford';

  @override
  String get catalogTitleCliffordMoth => 'Polilla de Clifford';

  @override
  String get catalogTitleCliffordNebula => 'Nebulosa de Clifford';

  @override
  String get catalogTitleCliffordOcean => 'Océano de Clifford';

  @override
  String get catalogTitleCliffordRibbon => 'Cinta de Clifford';

  @override
  String get catalogTitleCliffordRose => 'Rosa de Clifford';

  @override
  String get catalogTitleCliffordScroll => 'Voluta de Clifford';

  @override
  String get catalogTitleCliffordShell => 'Concha de Clifford';

  @override
  String get catalogTitleCliffordSpirals => 'Espirales de Clifford';

  @override
  String get catalogTitleCliffordStar => 'Estrella de Clifford';

  @override
  String get catalogTitleCliffordSwirl => 'Remolino de Clifford';

  @override
  String get catalogTitleCliffordTendrils => 'Zarcillos de Clifford';

  @override
  String get catalogTitleCliffordTornado => 'Tornado de Clifford';

  @override
  String get catalogTitleCliffordTorus => 'Toro de Clifford';

  @override
  String get catalogTitleCliffordVeil => 'Velo de Clifford';

  @override
  String get catalogTitleCliffordVortex => 'Vórtice de Clifford';

  @override
  String get catalogTitleCliffordWeb => 'Red de Clifford';

  @override
  String get catalogTitleCliffordWhirl => 'Torbellino de Clifford';

  @override
  String get catalogTitleCoagulationsB378S => 'Coagulaciones B378/S';

  @override
  String get catalogTitleCoiledCoil => 'Espiral enrollada';

  @override
  String get catalogTitleCollatzFractal => 'Fractal de Collatz';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'Corte de Julia de Hénon complejo';

  @override
  String get catalogTitleContusedFields => 'Campos magullados';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 =>
      'Juego de la vida de Conway B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'Crecimiento de coral (2D)';

  @override
  String get catalogTitleCoralGrowth3D => 'Crecimiento de coral (3D)';

  @override
  String get catalogTitleCosecantJulia => 'Julia de cosecante';

  @override
  String get catalogTitleCosecantMandelbrot => 'Mandelbrot de cosecante';

  @override
  String get catalogTitleCoshJulia => 'Julia de cosh';

  @override
  String get catalogTitleCoshMandelbrot => 'Mandelbrot de cosh';

  @override
  String get catalogTitleCosineJulia => 'Julia de coseno';

  @override
  String get catalogTitleCosineMandelbrot => 'Mandelbrot de coseno';

  @override
  String get catalogTitleCotangentJulia => 'Julia de cotangente';

  @override
  String get catalogTitleCotangentMandelbrot => 'Mandelbrot de cotangente';

  @override
  String get catalogTitleCoulletAttractor => 'Atractor de Coullet';

  @override
  String get catalogTitleCoulletSystem => 'Sistema de Coullet';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'Retícula de mapas logísticos acoplados';

  @override
  String get catalogTitleCubeFlake => 'Copo de cubos';

  @override
  String get catalogTitleCubicBurningShip => 'Barco ardiente cúbico';

  @override
  String get catalogTitleCubicConnectednessLocus => 'Lugar de conexidad cúbico';

  @override
  String get catalogTitleCurvatureChaosGame => 'Juego del caos de curvatura';

  @override
  String get catalogTitleCyclicCA => 'Autómata celular cíclico';

  @override
  String get catalogTitleCyclicCAN16 => 'Autómata celular cíclico (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'Autómata celular cíclico (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton => 'Autómata celular cíclico';

  @override
  String get catalogTitleCyclosorusFern => 'Helecho Cyclosorus';

  @override
  String get catalogTitleDLAApproximation => 'DLA (aproximación)';

  @override
  String get catalogTitleDadrasAttractor => 'Atractor de Dadras';

  @override
  String get catalogTitleDamagedDoubleBrot => 'DoubleBrot dañado';

  @override
  String get catalogTitleDampedNewton => 'Newton amortiguado';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'Día y noche B3678/S34678';

  @override
  String get catalogTitleDayNight => 'Día y noche';

  @override
  String get catalogTitleDeJongButterfly => 'Mariposa de de Jong';

  @override
  String get catalogTitleDeJongCascade => 'Cascada de de Jong';

  @override
  String get catalogTitleDeJongClassic => 'Clásico de de Jong';

  @override
  String get catalogTitleDeJongCloud => 'Nube de de Jong';

  @override
  String get catalogTitleDeJongCoral => 'Coral de de Jong';

  @override
  String get catalogTitleDeJongCrescent => 'Media luna de de Jong';

  @override
  String get catalogTitleDeJongDouble => 'Doble de de Jong';

  @override
  String get catalogTitleDeJongEye => 'Ojo de de Jong';

  @override
  String get catalogTitleDeJongFiligree => 'Filigrana de de Jong';

  @override
  String get catalogTitleDeJongFlame => 'Llama de de Jong';

  @override
  String get catalogTitleDeJongFlow => 'Flujo de de Jong';

  @override
  String get catalogTitleDeJongHurricane => 'Huracán de de Jong';

  @override
  String get catalogTitleDeJongLeaf => 'Hoja de de Jong';

  @override
  String get catalogTitleDeJongMaze => 'Laberinto de de Jong';

  @override
  String get catalogTitleDeJongMesh => 'Malla de de Jong';

  @override
  String get catalogTitleDeJongPeacock => 'Pavo real de de Jong';

  @override
  String get catalogTitleDeJongPetals => 'Pétalos de de Jong';

  @override
  String get catalogTitleDeJongRibbon => 'Cinta de de Jong';

  @override
  String get catalogTitleDeJongSpirals => 'Espirales de de Jong';

  @override
  String get catalogTitleDeJongStorm => 'Tormenta de de Jong';

  @override
  String get catalogTitleDeJongWeb => 'Red de de Jong';

  @override
  String get catalogTitleDeJongWhirlpool => 'Remolino de de Jong';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'Familia de curvas autoafines de de Rham';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'Campo fractal de la eta de Dedekind';

  @override
  String get catalogTitleDeltoidFractal => 'Fractal deltoide';

  @override
  String get catalogTitleDendriteJulia => 'Julia dendrítica';

  @override
  String get catalogTitleDendriticTreeJulia => 'Julia de árbol dendrítico';

  @override
  String get catalogTitleDequanLiAttractor => 'Atractor de Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'Ruptura dieléctrica';

  @override
  String get catalogTitleDirichletEta => 'Eta de Dirichlet';

  @override
  String get catalogTitleDodecahedralKIFS => 'KIFS dodecaédrico';

  @override
  String get catalogTitleDomainColoring => 'Coloreado de dominio';

  @override
  String get catalogTitleDomainWarpNebula => 'Nebulosa de dominio deformado';

  @override
  String get catalogTitleDotLifeB3S023 => 'Vida de puntos B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking =>
      'Empaquetamiento en espiral de Doyle';

  @override
  String get catalogTitleDragonCurve => 'Curva del dragón';

  @override
  String get catalogTitleDragonJulia => 'Julia de dragón';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Vida de Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'Fractal de taladro';

  @override
  String get catalogTitleDrosteSpiral => 'Espiral de Droste';

  @override
  String get catalogTitleDruidFractal => 'Fractal druida';

  @override
  String get catalogTitleDualComplexFractal => 'Fractal de complejos duales';

  @override
  String get catalogTitleDualQuaternionJulia => 'Julia de cuaterniones duales';

  @override
  String get catalogTitleDualSubstitutionTiling =>
      'Teselado por sustitución dual';

  @override
  String get catalogTitleDuckyFractal => 'Fractal de patito';

  @override
  String get catalogTitleDuffingMap => 'Mapa de Duffing';

  @override
  String get catalogTitleDuffingOscillatorForced =>
      'Oscilador forzado de Duffing';

  @override
  String get catalogTitleEaten => 'Mordisco';

  @override
  String get catalogTitleEdenGrowthModel => 'Modelo de crecimiento de Eden';

  @override
  String get catalogTitleEightLifeB3S238 => 'Vida de ocho B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Fractal de Eisenstein';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'Campo modular de series de Eisenstein';

  @override
  String get catalogTitleElephantValleyJulia =>
      'Julia del valle de los elefantes';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'Mandelbrot exponencial aditivo';

  @override
  String get catalogTitleExponentialFractal => 'Fractal exponencial';

  @override
  String get catalogTitleExponentialJulia => 'Julia exponencial';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'Superposición de rayos externos y equipotenciales';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'Mapa estándar de Chirikov';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'Trampa orbital de cruz';

  @override
  String get catalogTitleFareyDiagram => 'Diagrama de Farey';

  @override
  String get catalogTitleFatouDustJulia => 'Julia de polvo de Fatou';

  @override
  String get catalogTitleFatouExponential => 'Fatou exponencial';

  @override
  String get catalogTitleFatouSet => 'Conjunto de Fatou';

  @override
  String get catalogTitleFeatherFractal => 'Fractal de pluma';

  @override
  String get catalogTitleFeatherJulia => 'Julia de pluma';

  @override
  String get catalogTitleFeigenbaumLogisticMap =>
      'Mapa logístico de Feigenbaum';

  @override
  String get catalogTitleFibonacciConeBloom =>
      'Floración de conos de Fibonacci';

  @override
  String get catalogTitleFibonacciSpiralFractal =>
      'Fractal de espiral de Fibonacci';

  @override
  String get catalogTitleFibonacciWordFractal =>
      'Fractal de la palabra de Fibonacci';

  @override
  String get catalogTitleFiligreeJulia => 'Julia de filigrana';

  @override
  String get catalogTitleFishFractal => 'Fractal de pez';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'Fractal de iteración de punto fijo';

  @override
  String get catalogTitleFlockB3S12 => 'Bandada B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'Julia de flor';

  @override
  String get catalogTitleFlyingBirdJulia => 'Julia de ave en vuelo';

  @override
  String get catalogTitleFordCircles => 'Círculos de Ford';

  @override
  String get catalogTitleFordCirclesCayleyDisc =>
      'Círculos de Ford (disco de Cayley)';

  @override
  String get catalogTitleForestFireCA => 'Autómata de incendio forestal';

  @override
  String get catalogTitleForestFireModel => 'Modelo de incendio forestal';

  @override
  String get catalogTitleFourWingAttractor => 'Atractor de cuatro alas';

  @override
  String get catalogTitleFourWingChaotic => 'Caos de cuatro alas';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'Metamorfosis de cuatro motivos';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'Antena fractal, Minkowski y árbol H';

  @override
  String get catalogTitleFractalCanopy => 'Copa fractal';

  @override
  String get catalogTitleFractalDream => 'Sueño fractal';

  @override
  String get catalogTitleFractalFlame => 'Llama fractal';

  @override
  String get catalogTitleFractalFlameV0Linear => 'Llama fractal V0 · Lineal';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic =>
      'Llama fractal V10 · Hiperbólica';

  @override
  String get catalogTitleFractalFlameV11Diamond =>
      'Llama fractal V11 · Diamante';

  @override
  String get catalogTitleFractalFlameV12Ex => 'Llama fractal V12 · Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => 'Llama fractal V13 · Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'Llama fractal V14 · Curvada';

  @override
  String get catalogTitleFractalFlameV15Waves => 'Llama fractal V15 · Ondas';

  @override
  String get catalogTitleFractalFlameV16Fisheye =>
      'Llama fractal V16 · Ojo de pez';

  @override
  String get catalogTitleFractalFlameV17Popcorn =>
      'Llama fractal V17 · Popcorn';

  @override
  String get catalogTitleFractalFlameV18Exponential =>
      'Llama fractal V18 · Exponencial';

  @override
  String get catalogTitleFractalFlameV19Power => 'Llama fractal V19 · Potencia';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal =>
      'Llama fractal V1 · Sinusoidal';

  @override
  String get catalogTitleFractalFlameV20Cosine => 'Llama fractal V20 · Coseno';

  @override
  String get catalogTitleFractalFlameV21Rings => 'Llama fractal V21 · Anillos';

  @override
  String get catalogTitleFractalFlameV22Fan => 'Llama fractal V22 · Abanico';

  @override
  String get catalogTitleFractalFlameV23Blob => 'Llama fractal V23 · Masa';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'Llama fractal V24 · PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => 'Llama fractal V25 · Abanico 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 =>
      'Llama fractal V26 · Anillos 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish =>
      'Llama fractal V27 · Eyefish';

  @override
  String get catalogTitleFractalFlameV28Bubble => 'Llama fractal V28 · Burbuja';

  @override
  String get catalogTitleFractalFlameV29Cylinder =>
      'Llama fractal V29 · Cilindro';

  @override
  String get catalogTitleFractalFlameV2Spherical =>
      'Llama fractal V2 · Esférica';

  @override
  String get catalogTitleFractalFlameV30Perspective =>
      'Llama fractal V30 · Perspectiva';

  @override
  String get catalogTitleFractalFlameV31Noise => 'Llama fractal V31 · Ruido';

  @override
  String get catalogTitleFractalFlameV32JuliaN => 'Llama fractal V32 · JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'Llama fractal V33 · JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur =>
      'Llama fractal V34 · Desenfoque';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'Llama fractal V35 · Desenfoque gaussiano';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'Llama fractal V36 · Desenfoque radial';

  @override
  String get catalogTitleFractalFlameV37Pie =>
      'Llama fractal V37 · Sector circular';

  @override
  String get catalogTitleFractalFlameV38Ngon =>
      'Llama fractal V38 · Polígono de n lados';

  @override
  String get catalogTitleFractalFlameV39Curl => 'Llama fractal V39 · Rizo';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'Llama fractal V3 · Remolino';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'Llama fractal V40 · Rectángulos';

  @override
  String get catalogTitleFractalFlameV4Horseshoe =>
      'Llama fractal V4 · Herradura';

  @override
  String get catalogTitleFractalFlameV5Polar => 'Llama fractal V5 · Polar';

  @override
  String get catalogTitleFractalFlameV6Handkerchief =>
      'Llama fractal V6 · Pañuelo';

  @override
  String get catalogTitleFractalFlameV7Heart => 'Llama fractal V7 · Corazón';

  @override
  String get catalogTitleFractalFlameV8Disc => 'Llama fractal V8 · Disco';

  @override
  String get catalogTitleFractalFlameV9Spiral => 'Llama fractal V9 · Espiral';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'Curvas de interpolación fractal';

  @override
  String get catalogTitleFractalInterpolationRelief =>
      'Relieve de interpolación fractal';

  @override
  String get catalogTitleFractalSpirograph => 'Espirógrafo fractal';

  @override
  String get catalogTitleFractalTalbotCarpet => 'Alfombra fractal de Talbot';

  @override
  String get catalogTitleFractalTerrainNoise => 'Ruido de terreno fractal';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'Mapa de coseno complejo fraccionario';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Replicador de Fredkin B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Conjunto límite fuchsiano y cuasifuchsiano';

  @override
  String get catalogTitleGalaxyJulia => 'Julia de galaxia';

  @override
  String get catalogTitleGammaFractal => 'Fractal gamma';

  @override
  String get catalogTitleGaussMap => 'Mapa de Gauss';

  @override
  String get catalogTitleGaussianPrimeLattice =>
      'Retícula de primos gaussianos';

  @override
  String get catalogTitleGeneralizedMcMullen => 'McMullen generalizado';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Atractor de Genesio-Tesi';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'Autómata celular de Gerhardt-Schuster-Tyson';

  @override
  String get catalogTitleGingerbreadmanMap => 'Mapa de Gingerbreadman';

  @override
  String get catalogTitleGloboToroidAttractor => 'Atractor de Globo-Toroid';

  @override
  String get catalogTitleGlynnFractal => 'Fractal de Glynn';

  @override
  String get catalogTitleGnarlB1S1 => 'Nudo B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'Dragón dorado';

  @override
  String get catalogTitleGosperCurve => 'Curva de Gosper';

  @override
  String get catalogTitleGossamerJulia => 'Julia de telaraña';

  @override
  String get catalogTitleGrainyJulia => 'Julia granulada';

  @override
  String get catalogTitleGrayScottRd => 'Reacción-difusión de Gray-Scott';

  @override
  String get catalogTitleGreekCrossFractal => 'Fractal de cruz griega';

  @override
  String get catalogTitleGreenbergHastingsCA =>
      'Autómata celular de Greenberg-Hastings';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Mariposa de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCoralReef =>
      'Arrecife de coral de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Corona de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Flores de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Galaxia de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Medusa de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLace => 'Encaje de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Lámpara de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraMap => 'Mapa de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Pulpo de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Pavo real de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Hélice de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin =>
      'Erizo de mar de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraShell => 'Concha de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Calaveras de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Espirales de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Tormenta de Gumowski-Mira';

  @override
  String get catalogTitleGyroidEchoReliquary => 'Relicario de ecos giroides';

  @override
  String get catalogTitleHTree => 'Árbol H';

  @override
  String get catalogTitleHadleyCirculation => 'Circulación de Hadley';

  @override
  String get catalogTitleHalfMix23 => 'Mezcla al 50 % 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Fractal de Halley';

  @override
  String get catalogTitleHalvorsenAttractor => 'Atractor de Halvorsen';

  @override
  String get catalogTitleHeartFractal => 'Fractal de corazón';

  @override
  String get catalogTitleHeartJulia => 'Julia de corazón';

  @override
  String get catalogTitleHenonHeilesEscapeBasins =>
      'Cuencas de escape de Hénon–Heiles';

  @override
  String get catalogTitleThreeplyMap => 'Mapa de Threeply';

  @override
  String get catalogTitleHenonMap => 'Mapa de Hénon';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Anillo de Herman y banda toroidal de Fatou';

  @override
  String get catalogTitleHermiteFractal => 'Fractal de Hermite';

  @override
  String get catalogTitleHexaflake => 'Hexacopo';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor =>
      'Atractor hipercaótico oculto';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'Familia de cuencas de raíces de orden superior';

  @override
  String get catalogTitleHilbertCurve => 'Curva de Hilbert';

  @override
  String get catalogTitleHitomezashiStitching => 'Bordado Hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'Máquina de mezclas';

  @override
  String get catalogTitleHodgepodgeMachineSpiral =>
      'Máquina de mezclas (espiral)';

  @override
  String get catalogTitleHofstadterButterfly => 'Mariposa de Hofstadter';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'Vida de miel B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Atractor de Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'Fractal de Householder';

  @override
  String get catalogTitleHydrogenOrbital => 'Orbital de hidrógeno';

  @override
  String get catalogTitleHyperbolicChaosGame => 'Juego del caos hiperbólico';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'Mandelbrot de coseno hiperbólico';

  @override
  String get catalogTitleHyperbolicJulia => 'Julia hiperbólica';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'Mandelbrot de seno hiperbólico';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'Mandelbrot de tangente hiperbólica';

  @override
  String get catalogTitleHyperbolicTiling => 'Teselado hiperbólico';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'Newton hipercomplejo (cuaternión z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'Bolas de hielo B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'KIFS icosaédrico';

  @override
  String get catalogTitleIcosidodecahedralKIFS => 'KIFS icosidodecaédrico';

  @override
  String get catalogTitleIkedaMap => 'Mapa de Ikeda';

  @override
  String get catalogTitleImplicitAffineFractalSurface =>
      'Superficie fractal afín implícita';

  @override
  String get catalogTitleInfinityJulia => 'Julia de infinito';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'Vida inversa B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'Mandelbrot inverso';

  @override
  String get catalogTitleInverseQuadratic => 'Cuadrática inversa';

  @override
  String get catalogTitleInversionFoldLattice =>
      'Retícula de pliegues de inversión';

  @override
  String get catalogTitleInversiveLimitSet3D => 'Conjunto límite inversivo 3D';

  @override
  String get catalogTitleInvertedMengerSponge => 'Esponja de Menger invertida';

  @override
  String get catalogTitleJacobiSn => 'Sn de Jacobi';

  @override
  String get catalogTitleJacobiThetaFunctionField =>
      'Campo de la función theta de Jacobi';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'Cubo de Jerusalén (sección 2D)';

  @override
  String get catalogTitleJerusalemCube3D => 'Cubo de Jerusalén 3D';

  @override
  String get catalogTitleJuliaDEGlow => 'Resplandor DE de Julia';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'Teselado logopolar de Julia';

  @override
  String get catalogTitleJumpingJackJulia => 'Julia de saltarín';

  @override
  String get catalogTitleKIFSMengerSponge => 'Esponja de Menger KIFS';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'Tetraedro de Sierpiński KIFS';

  @override
  String get catalogTitleKIFSSnowflake3D => 'Copo de nieve KIFS 3D';

  @override
  String get catalogTitleKaleidoscopeBasic => 'Caleidoscopio básico';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'Cristal de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeFlower => 'Flor de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeFractal => 'Caleidoscopio fractal';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'Caleidoscopio geométrico';

  @override
  String get catalogTitleKaleidoscopeJewel => 'Joya de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeJulia => 'Julia de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeMandala => 'Mandala de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeNebula => 'Nebulosa de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeRays => 'Rayos de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeRing => 'Anillo de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeRosette => 'Roseta de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeSnowflake =>
      'Copo de nieve de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'Espiral de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeStar => 'Estrella de caleidoscopio';

  @override
  String get catalogTitleKaleidoscopeWave => 'Ola de caleidoscopio';

  @override
  String get catalogTitleKaliMandala => 'Mandala de Kali';

  @override
  String get catalogTitleKickedHarperResonanceWeb =>
      'Red de resonancia de Harper impulsado';

  @override
  String get catalogTitleKickedRotator => 'Rotor impulsado';

  @override
  String get catalogTitleKlausmeierVegetation => 'Vegetación de Klausmeier';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'Campo modular del invariante j de Klein';

  @override
  String get catalogTitleKleinianLimitSet => 'Conjunto límite kleiniano';

  @override
  String get catalogTitleKleinianSchottkyNecklace =>
      'Collar kleiniano de Schottky';

  @override
  String get catalogTitleKochAntiSnowflake => 'Anticopo de Koch';

  @override
  String get catalogTitleKochSnowflake => 'Copo de nieve de Koch';

  @override
  String get catalogTitleLSystemPlantsTrees =>
      'Plantas y árboles de sistemas L';

  @override
  String get catalogTitleLaceworkJulia => 'Julia de encaje';

  @override
  String get catalogTitleLacunaryNaturalBoundary =>
      'Frontera natural lacunaria';

  @override
  String get catalogTitleLaguerreFractal => 'Fractal de Laguerre';

  @override
  String get catalogTitleLambdaFractal => 'Fractal lambda';

  @override
  String get catalogTitleLambdaWFractal => 'Fractal de Lambda W';

  @override
  String get catalogTitleLandRushB35S234578 =>
      'Fiebre por la tierra B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Hormiga de Langton';

  @override
  String get catalogTitleLattesMapJuliaSet =>
      'Conjunto de Julia del mapa de Lattès';

  @override
  String get catalogTitleLegendreFractal => 'Fractal de Legendre';

  @override
  String get catalogTitleLevyCCurve => 'Curva C de Lévy';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'Vuelo de Lévy y trayectorias brownianas';

  @override
  String get catalogTitleLevyTapestry => 'Tapiz de Lévy';

  @override
  String get catalogTitleLichtenbergGrowth => 'Crecimiento de Lichtenberg';

  @override
  String get catalogTitleLifeLikeB0123S => 'Tipo Vida B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'Tipo Vida B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'Tipo Vida B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'Tipo Vida B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'Tipo Vida B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'Tipo Vida B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'Tipo Vida B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'Tipo Vida B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'Tipo Vida B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'Tipo Vida B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'Tipo Vida B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'Tipo Vida B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'Tipo Vida B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'Tipo Vida B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'Tipo Vida B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'Tipo Vida B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'Tipo Vida B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'Tipo Vida B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'Vida sin muerte B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'Julia de relámpago';

  @override
  String get catalogTitleLiuChaoticSystem => 'Sistema caótico de Liu';

  @override
  String get catalogTitleLiuChenAttractor => 'Atractor de Liu-Chen';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'Vive libre o muere B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => 'Fractal de espiral logarítmica';

  @override
  String get catalogTitleLogisticLyapunov => 'Lyapunov logístico';

  @override
  String get catalogTitleLongLifeB345S5 => 'Vida larga B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Atractor de Lorenz (2D)';

  @override
  String get catalogTitleLorenzSystem => 'Sistema de Lorenz';

  @override
  String get catalogTitleLoziClassic => 'Clásico de Lozi';

  @override
  String get catalogTitleLoziCompact => 'Vista compacta de Lozi';

  @override
  String get catalogTitleLoziEdge => 'Borde de Lozi';

  @override
  String get catalogTitleLoziMap => 'Mapa de Lozi';

  @override
  String get catalogTitleLoziSaddle => 'Punto de silla de Lozi';

  @override
  String get catalogTitleLoziStrange => 'Atractor extraño de Lozi';

  @override
  String get catalogTitleLoziWide => 'Vista amplia de Lozi';

  @override
  String get catalogTitleLuChenAttractor => 'Atractor de Lu-Chen';

  @override
  String get catalogTitleLuSystem => 'Sistema de Lü';

  @override
  String get catalogTitleLuminousFoldLattice =>
      'Retícula de pliegues luminosos';

  @override
  String get catalogTitleLyapunovFractal => 'Fractal de Lyapunov';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Fractal Magnet (tipo I)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Fractal Magnet (tipo II)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Fractal Magnet (tipo III)';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet tipo I';

  @override
  String get catalogTitleMagneticPendulum => 'Péndulo magnético';

  @override
  String get catalogTitleManAirFire => 'Hombre-Aire-Fuego';

  @override
  String get catalogTitleMandelJuliaDual => 'Mandel y Julia dual';

  @override
  String get catalogTitleMandelStepEscape => 'Escape por pasos de Mandel';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'Mandelbar cúbico (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion =>
      'Inversión de forma de Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg =>
      'Curvatura media de Mandelbrot';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Resplandor DE de Mandelbrot';

  @override
  String get catalogTitleMandelbrotHardgrad =>
      'Mandelbrot de gradiente abrupto';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Teselado logopolar de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mezcla de Mandelbrot 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mezcla de Mandelbrot 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mezcla de Mandelbrot 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mezcla de Mandelbrot 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mezcla de Mandelbrot 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 =>
      'Mezcla triple de Mandelbrot 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 =>
      'Mezcla triple de Mandelbrot 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 =>
      'Mezcla triple de Mandelbrot 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mezcla de Mandelbrot 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'Mezcla triple equilibrada de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'Mezcla triple fraccionaria de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'Mezcla triple de Mandelbrot con cola inversa';

  @override
  String get catalogTitleMandelbrotMixJulia23 =>
      'Mezcla de Mandelbrot y Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mezcla de Mandelbrot y Julia dendrítica';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Trampa orbital de Mandelbrot';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'Alfombra de percolación de Mandelbrot';

  @override
  String get catalogTitleMandelbrotSimple => 'Mandelbrot simple';

  @override
  String get catalogTitleMandelbrotStripeAverage =>
      'Promedio de franjas de Mandelbrot';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot con textura';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Collares de Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'Fractal Manowar';

  @override
  String get catalogTitleMartinHopalongClassic => 'Clásico de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCloud => 'Nube de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Cristal de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Diamante de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Galaxia de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Mosaico de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongRosette => 'Roseta de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpider => 'Araña de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Espiral de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongStorm => 'Tormenta de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongTight =>
      'Vista estrecha de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongVortex => 'Vórtice de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongWide =>
      'Vista amplia de Martin Hopalong';

  @override
  String get catalogTitleMatrixLogisticSpectrum =>
      'Espectro logístico matricial';

  @override
  String get catalogTitleMazeB3S12345 => 'Laberinto B3/S12345';

  @override
  String get catalogTitleMazeCA => 'Autómata de laberinto';

  @override
  String get catalogTitleMazeJulia => 'Julia de laberinto';

  @override
  String get catalogTitleMazeWithMiceB37S12345 =>
      'Laberinto con ratones B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'Mapa de McMullen';

  @override
  String get catalogTitleMcWorterSPentigree => 'Pentigree de McWorter';

  @override
  String get catalogTitleMedusaJulia => 'Julia de medusa';

  @override
  String get catalogTitleMengerCross3D => 'Cruz de Menger 3D';

  @override
  String get catalogTitleMengerGeode => 'Geoda de Menger';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'Esponja de Menger (sección 2D)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Esponja de Menger (corte 3D)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'Julia de seno meromorfo (z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'Depredador y presa de Mimura-Murray';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Función de interrogación de Minkowski y árbol de Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot =>
      'Mezcla degenerada (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Nido de ecos de Möbius';

  @override
  String get catalogTitleMobiusRotationAngle07 =>
      'Ángulo de rotación de Möbius 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'Julia de transformación de Möbius';

  @override
  String get catalogTitleModularTimesTable => 'Tabla de multiplicar modular';

  @override
  String get catalogTitleMondrianSubdivision => 'Subdivisión de Mondrian';

  @override
  String get catalogTitleMooreCurve => 'Curva de Moore';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Atractor de Moore-Spiegel';

  @override
  String get catalogTitleMoselySnowflake => 'Copo de nieve de Mosely';

  @override
  String get catalogTitleMoselySnowflakeHeavier =>
      'Copo de nieve de Mosely (más denso)';

  @override
  String get catalogTitleMoveB368S245 => 'Movimiento B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'Cascada de plasma multifractal';

  @override
  String get catalogTitleMultiminSlice00 => 'Corte de Multimin 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Corte de Multimin 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Corte de Multimin 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Corte de Multimin 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Corte cúbico de Multirot';

  @override
  String get catalogTitleMultirotSixPlaneCut =>
      'Corte de Multirot en seis planos';

  @override
  String get catalogTitleNearBoundaryJulia => 'Julia cerca de la frontera';

  @override
  String get catalogTitleNearElephantJulia => 'Julia cercana al elefante';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot (aprox.)';

  @override
  String get catalogTitleNewtonCosineEscape => 'Escape de Newton con coseno';

  @override
  String get catalogTitleNewtonFlowStreamlines =>
      'Líneas de corriente del flujo de Newton';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Fractal de Newton (z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Fractal de Newton (z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Atractor de Newton-Leipnik';

  @override
  String get catalogTitleNewtonParameterPlane =>
      'Plano de parámetros de Newton';

  @override
  String get catalogTitleNorthernLightJulia => 'Julia de aurora boreal';

  @override
  String get catalogTitleNoseHooverAttractor => 'Atractor de Nosé-Hoover';

  @override
  String get catalogTitleNovaCubic => 'Nova cúbica';

  @override
  String get catalogTitleNovaCubicJulia => 'Julia de Nova cúbica';

  @override
  String get catalogTitleNovaDegree5 => 'Nova de grado 5';

  @override
  String get catalogTitleNovaDegree5Julia => 'Julia de Nova de grado 5';

  @override
  String get catalogTitleOctahedralCrystalBloom =>
      'Floración de cristales octaédricos';

  @override
  String get catalogTitleOctahedronFlake => 'Copo de octaedros';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'Trampa orbital de hipocicloide de tres cúspides';

  @override
  String get catalogTitleOrbitTrap5PointStar =>
      'Trampa orbital de estrella de cinco puntas';

  @override
  String get catalogTitleOrbitTrapAstroid => 'Trampa orbital de astroide';

  @override
  String get catalogTitleOrbitTrapCardioid => 'Trampa orbital de cardioide';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'Trampa orbital de círculo de tallos de Pickover';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'Trampa orbital de figura compuesta';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'Trampa orbital de anillos concéntricos';

  @override
  String get catalogTitleOrbitTrapCross => 'Trampa orbital en cruz';

  @override
  String get catalogTitleOrbitTrapEpicycloid => 'Trampa orbital de epicicloide';

  @override
  String get catalogTitleOrbitTrapFieldLines =>
      'Trampa orbital de líneas de campo';

  @override
  String get catalogTitleOrbitTrapHeartCurve =>
      'Trampa orbital de curva de corazón';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'Trampa orbital de retícula hexagonal';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'Trampa orbital de eje imaginario';

  @override
  String get catalogTitleOrbitTrapLemniscate => 'Trampa orbital de lemniscata';

  @override
  String get catalogTitleOrbitTrapLimacon =>
      'Trampa orbital de caracol de Pascal';

  @override
  String get catalogTitleOrbitTrapPoint => 'Trampa orbital de punto';

  @override
  String get catalogTitleOrbitTrapPointCustom =>
      'Trampa orbital de punto personalizado';

  @override
  String get catalogTitleOrbitTrapPointOrigin =>
      'Trampa orbital de punto de origen';

  @override
  String get catalogTitleOrbitTrapRealAxisLine => 'Trampa orbital de eje real';

  @override
  String get catalogTitleOrbitTrapRing => 'Trampa orbital de anillo';

  @override
  String get catalogTitleOrbitTrapRoseCurve =>
      'Trampa orbital de curva de rosa';

  @override
  String get catalogTitleOrbitTrapSpiral => 'Trampa orbital de espiral';

  @override
  String get catalogTitleOrbitTrapSquare => 'Trampa orbital de cuadrado';

  @override
  String get catalogTitleOrbitTrapSquareLattice =>
      'Trampa orbital de retícula cuadrada';

  @override
  String get catalogTitleOrbitTrapTextA => 'Trampa orbital de texto A';

  @override
  String get catalogTitleOrbitTrapTextM => 'Trampa orbital de texto M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'Ostrowski al cuadrado (orden 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli =>
      'Anillos p-ádicos de Mandelbrot';

  @override
  String get catalogTitlePaperfoldingCurveAtlas =>
      'Atlas de curvas de plegado de papel';

  @override
  String get catalogTitlePappusChain => 'Cadena de Papo';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'Julia de pétalo parabólico (Leau-Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'Fractales numéricos de Pascal y Ulam';

  @override
  String get catalogTitlePeanoCurve => 'Curva de Peano';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'Vida peatonal B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Teselado de Penrose (P3)';

  @override
  String get catalogTitlePentaflake => 'Pentacopo';

  @override
  String get catalogTitlePercolationCluster => 'Cúmulo de percolación';

  @override
  String get catalogTitlePeriod3Julia => 'Julia de período 3';

  @override
  String get catalogTitlePeriod4Julia => 'Julia de período 4';

  @override
  String get catalogTitlePeriod5Julia => 'Julia de período 5';

  @override
  String get catalogTitlePeriod6Julia => 'Julia de período 6';

  @override
  String get catalogTitlePeriod7Julia => 'Julia de período 7';

  @override
  String get catalogTitlePeriod8Julia => 'Julia de período 8';

  @override
  String get catalogTitlePeriod9Julia => 'Julia de período 9';

  @override
  String get catalogTitlePerpBSCubicJulia =>
      'Julia de barco ardiente cúbico perpendicular';

  @override
  String get catalogTitlePerpendicularBS4 => 'Barco ardiente perpendicular⁴';

  @override
  String get catalogTitlePerpendicularBS5 => 'Barco ardiente perpendicular⁵';

  @override
  String get catalogTitlePerpendicularBSCubic =>
      'Barco ardiente cúbico perpendicular';

  @override
  String get catalogTitlePerpendicularBSJulia =>
      'Julia de barco ardiente perpendicular';

  @override
  String get catalogTitlePerpendicularBuffalo => 'Buffalo perpendicular';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'Barco ardiente perpendicular';

  @override
  String get catalogTitlePerpendicularCeltic => 'Celtic perpendicular';

  @override
  String get catalogTitlePerpendicularCelticCubic =>
      'Celtic cúbico perpendicular';

  @override
  String get catalogTitlePerpendicularJulia => 'Julia perpendicular';

  @override
  String get catalogTitlePerpendicularMandelbrot => 'Mandelbrot perpendicular';

  @override
  String get catalogTitlePerpendicularShipJulia =>
      'Julia de barco perpendicular';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Atractor de Peter de Jong';

  @override
  String get catalogTitlePhasePortrait => 'Retrato de fase';

  @override
  String get catalogTitlePhoenixD2 => 'Fénix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Fénix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Fénix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Julia de Fénix';

  @override
  String get catalogTitlePickoverBiomorph => 'Biomorfo de Pickover';

  @override
  String get catalogTitlePinwheelTiling => 'Teselado de molinetes';

  @override
  String get catalogTitlePlowWorldB378S012345678 =>
      'Mundo arado B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Teselado del disco de Poincaré';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Híbrido Pola-Sierpiński';

  @override
  String get catalogTitlePolarCowlick => 'Remolino polar';

  @override
  String get catalogTitlePolygonWhirlPentagon =>
      'Torbellino poligonal (pentágono)';

  @override
  String get catalogTitlePolygonWhirlSquare =>
      'Torbellino poligonal (cuadrado)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'Campo de Julia de polilogaritmo';

  @override
  String get catalogTitlePopcornFractal => 'Fractal Popcorn';

  @override
  String get catalogTitlePowerSumFractal => 'Fractal de suma de potencias';

  @override
  String get catalogTitlePrison => 'Prisión';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Colcha ternaria de Prouhet';

  @override
  String get catalogTitlePseudoKleinian => 'Seudokleiniano';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'Seudovida B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'Esfera rompecabezas';

  @override
  String get catalogTitlePythagorasCubeTree => 'Árbol de cubos de Pitágoras';

  @override
  String get catalogTitlePythagoreanTree => 'Árbol de Pitágoras';

  @override
  String get catalogTitleQExponentialJuliaField =>
      'Campo de Julia de exponencial q';

  @override
  String get catalogTitleQiChaoticSystem => 'Sistema caótico de Qi';

  @override
  String get catalogTitleQiChenAttractor => 'Atractor de Qi-Chen';

  @override
  String get catalogTitleQuadraticKochIsland => 'Isla cuadrática de Koch';

  @override
  String get catalogTitleQuasicrystalInterference =>
      'Interferencia de cuasicristales';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'Julia de cuaterniones (corte 2D)';

  @override
  String get catalogTitleQuaternionJulia3D => 'Julia de cuaterniones 3D';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'Mandelbrot de cuaterniones 3D';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Atractor de Rabinovich-Fabrikant';

  @override
  String get catalogTitleRadialCubicMap => 'Mapa cúbico radial';

  @override
  String get catalogTitleRationalMapFractal => 'Fractal de mapa racional';

  @override
  String get catalogTitleRationalMapZ3C => 'Mapa racional z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => 'Mapa racional z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => 'Mapa racional z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes =>
      'Radios de filotaxis racional';

  @override
  String get catalogTitleRauzyFractal => 'Fractal de Rauzy';

  @override
  String get catalogTitleRayleighBenardAttractor =>
      'Atractor de Rayleigh-Bénard';

  @override
  String get catalogTitleRecursiveAqueduct => 'Acueducto recursivo';

  @override
  String get catalogTitleRecursiveArcanaFrames => 'Marcos arcanos recursivos';

  @override
  String get catalogTitleRecursiveCubeFrame => 'Armazón de cubo recursivo';

  @override
  String get catalogTitleRecursiveOctagramField =>
      'Campo recursivo de octagramas';

  @override
  String get catalogTitleRecursivePagoda => 'Pagoda recursiva';

  @override
  String get catalogTitleRecursiveRingCircles =>
      'Círculos en anillos recursivos';

  @override
  String get catalogTitleRecursiveStarRosette =>
      'Roseta de estrellas recursivas';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'Efecto de lente relativista de un agujero negro';

  @override
  String get catalogTitleRepTileExplorer =>
      'Explorador de teselas autorreplicantes';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'Replicador 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'Replicador B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'Autómata replicador';

  @override
  String get catalogTitleRidgedFractalMountains =>
      'Montañas fractales con crestas';

  @override
  String get catalogTitleRiemannZetaFractal => 'Fractal de la zeta de Riemann';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Cuencas de Newton de la zeta de Riemann';

  @override
  String get catalogTitleRikitakeDynamo => 'Dinamo de Rikitake';

  @override
  String get catalogTitleRingOfRings => 'Anillo de anillos';

  @override
  String get catalogTitleRobinsonAttractor => 'Atractor de Robinson';

  @override
  String get catalogTitleRosslerAttractor => 'Atractor de Rössler';

  @override
  String get catalogTitleRosslerAttractor2D => 'Atractor de Rossler (2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Atractor de Rucklidge';

  @override
  String get catalogTitleRule150LinearCA => 'Autómata lineal de regla 150';

  @override
  String get catalogTitleRule90LinearCA => 'Autómata lineal de regla 90';

  @override
  String get catalogTitleSakaryaAttractor => 'Atractor de Sakarya';

  @override
  String get catalogTitleSchottkyLimitSet => 'Conjunto límite de Schottky';

  @override
  String get catalogTitleSchroderSFractal => 'Fractal de Schröder';

  @override
  String get catalogTitleScrollWavesAttractor => 'Atractor de ondas espirales';

  @override
  String get catalogTitleSeahorseValleyJulia =>
      'Julia del valle de los caballitos de mar';

  @override
  String get catalogTitleSeashellHorn => 'Cuerno de caracola';

  @override
  String get catalogTitleSecantCosecantMap => 'Mapa de secante y cosecante';

  @override
  String get catalogTitleSecantFractal => 'Fractal de secante';

  @override
  String get catalogTitleSecantJulia => 'Julia de secante';

  @override
  String get catalogTitleSecantMandelbrot => 'Mandelbrot de secante';

  @override
  String get catalogTitleSeedsCA => 'Autómata de semillas';

  @override
  String get catalogTitleSeedsCAB2S => 'Autómata de semillas B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'Fractal autoafín de tipo finito';

  @override
  String get catalogTitleServiettesB234S => 'Servilletas B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'Julia de módulo de forma';

  @override
  String get catalogTitleSharkFin => 'Aleta de tiburón';

  @override
  String get catalogTitleShimizuMoriokaAttractor =>
      'Atractor de Shimizu-Morioka';

  @override
  String get catalogTitleSiegelDiskJulia => 'Julia de disco de Siegel';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Punta de flecha de Sierpiński';

  @override
  String get catalogTitleSierpinskiCarpet => 'Alfombra de Sierpiński';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Julia de curva de Sierpiński';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'Julia racional de Sierpiński';

  @override
  String get catalogTitleSierpinskiOctahedron3D => 'Octaedro de Sierpiński 3D';

  @override
  String get catalogTitleSierpinskiPentagon => 'Pentágono de Sierpiński';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Tetraedro de Sierpiński (proyección 2D)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Triángulo de Sierpiński';

  @override
  String get catalogTitleSineJulia => 'Julia de seno';

  @override
  String get catalogTitleSineMandelbrot => 'Mandelbrot de seno';

  @override
  String get catalogTitleSineMapLyapunov => 'Lyapunov del mapa seno';

  @override
  String get catalogTitleSingularity => 'Singularidad';

  @override
  String get catalogTitleSinhFractal => 'Fractal de seno hiperbólico';

  @override
  String get catalogTitleSinhJulia => 'Julia de sinh';

  @override
  String get catalogTitleSinhMandelbrot => 'Mandelbrot de sinh';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'Masa lenta B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'Manchas lentas B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'Cristal de nieve';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'Copos de nieve B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'Fractal espacial';

  @override
  String get catalogTitleSparseDustJulia => 'Julia de polvo disperso';

  @override
  String get catalogTitleSphereflake => 'Copo de esferas';

  @override
  String get catalogTitleSphericalChaosGame => 'Juego del caos esférico';

  @override
  String get catalogTitleSphinxTiling => 'Teselado de esfinges';

  @override
  String get catalogTitleSpiderFractal => 'Fractal de araña';

  @override
  String get catalogTitleSpiderJulia => 'Julia de araña';

  @override
  String get catalogTitleSpiralJulia => 'Julia espiral';

  @override
  String get catalogTitleSplitComplexFractal =>
      'Fractal de complejos hiperbólicos';

  @override
  String get catalogTitleSpringJulia => 'Julia de resorte';

  @override
  String get catalogTitleSprottCaseA => 'Caso A de Sprott';

  @override
  String get catalogTitleSprottCaseB => 'Caso B de Sprott';

  @override
  String get catalogTitleSprottCaseC => 'Caso C de Sprott';

  @override
  String get catalogTitleSprottCaseD => 'Caso D de Sprott';

  @override
  String get catalogTitleSprottCaseE => 'Caso E de Sprott';

  @override
  String get catalogTitleSprottCaseF => 'Caso F de Sprott';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'Modelo de Turing de cuadrados estables';

  @override
  String get catalogTitleStainsB3678S235678 => 'Manchas B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov => 'Mapa estándar (Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'Mapa estándar (Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'Mapa estándar K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'Mapa estándar K=6.0';

  @override
  String get catalogTitleStarJulia => 'Julia de estrella';

  @override
  String get catalogTitleSteffensenOrder8 => 'Steffensen de orden 8';

  @override
  String get catalogTitleSteinerChain => 'Cadena de Steiner';

  @override
  String get catalogTitleStrangeNonchaoticAttractor =>
      'Atractor extraño no caótico';

  @override
  String get catalogTitleSubstitutionDiffractionField =>
      'Campo de difracción por sustitución';

  @override
  String get catalogTitleSuperexponential => 'Superexponencial';

  @override
  String get catalogTitleSuperformulaBloom => 'Floración de la superfórmula';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'Transformación superfractal (IFS aleatorio)';

  @override
  String get catalogTitleSvenssonArc => 'Arco de Svensson';

  @override
  String get catalogTitleSvenssonAttractor => 'Atractor de Svensson';

  @override
  String get catalogTitleSvenssonBay => 'Bahía de Svensson';

  @override
  String get catalogTitleSvenssonBloom => 'Floración de Svensson';

  @override
  String get catalogTitleSvenssonClassic => 'Clásico de Svensson';

  @override
  String get catalogTitleSvenssonCoral => 'Coral de Svensson';

  @override
  String get catalogTitleSvenssonCyclone => 'Ciclón de Svensson';

  @override
  String get catalogTitleSvenssonDisk => 'Disco de Svensson';

  @override
  String get catalogTitleSvenssonEye => 'Ojo de Svensson';

  @override
  String get catalogTitleSvenssonFan => 'Abanico de Svensson';

  @override
  String get catalogTitleSvenssonHalo => 'Halo de Svensson';

  @override
  String get catalogTitleSvenssonIris => 'Iris de Svensson';

  @override
  String get catalogTitleSvenssonLace => 'Encaje de Svensson';

  @override
  String get catalogTitleSvenssonMandala => 'Mandala de Svensson';

  @override
  String get catalogTitleSvenssonMist => 'Neblina de Svensson';

  @override
  String get catalogTitleSvenssonNet => 'Red de Svensson';

  @override
  String get catalogTitleSvenssonPetals => 'Pétalos de Svensson';

  @override
  String get catalogTitleSvenssonStorm => 'Tormenta de Svensson';

  @override
  String get catalogTitleSvenssonTornado => 'Tornado de Svensson';

  @override
  String get catalogTitleSvenssonTwist => 'Torsión de Svensson';

  @override
  String get catalogTitleSvenssonWave => 'Ola de Svensson';

  @override
  String get catalogTitleSwirlJulia => 'Julia de remolino';

  @override
  String get catalogTitleSymmetricIcon => 'Icono simétrico';

  @override
  String get catalogTitleTORTOISEToroidalFractal => 'Fractal toroidal TORTOISE';

  @override
  String get catalogTitleTSUCSAttractor => 'Atractor de TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'Fractal del cuadrado T';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi, Blancmange y escalera del diablo';

  @override
  String get catalogTitleTalisFractal => 'Fractal de Talis';

  @override
  String get catalogTitleTamariAttractor => 'Atractor de Tamari';

  @override
  String get catalogTitleTangentFractal => 'Fractal de tangente';

  @override
  String get catalogTitleTangentJulia => 'Julia de tangente';

  @override
  String get catalogTitleTangentMandelbrot => 'Mandelbrot de tangente';

  @override
  String get catalogTitleTanhJulia => 'Julia de tanh';

  @override
  String get catalogTitleTanhMandelbrot => 'Mandelbrot de tanh';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Fractal de la serie de Taylor';

  @override
  String get catalogTitleTempestAuroraTides => 'Mareas de aurora tempestuosa';

  @override
  String get catalogTitleTentMap => 'Mapa tienda';

  @override
  String get catalogTitleTerdragon => 'Terdragón';

  @override
  String get catalogTitleTernaryCayleyLumen => 'Luz ternaria de Cayley';

  @override
  String get catalogTitleTessarineJulia => 'Julia de tesarinas';

  @override
  String get catalogTitleTetrahedralOrbitLantern =>
      'Farol de órbitas tetraédricas';

  @override
  String get catalogTitleTetrationFractal => 'Fractal de tetración';

  @override
  String get catalogTitleTgladSFormula => 'Fórmula de Tglad';

  @override
  String get catalogTitleTheHatMonotile => 'Monotesela del sombrero';

  @override
  String get catalogTitleTheSpectreMonotile => 'Monotesela del espectro';

  @override
  String get catalogTitleThistleJulia => 'Julia de cardo';

  @override
  String get catalogTitleThomaePopcornFunction => 'Función de Thomae';

  @override
  String get catalogTitleThomasAttractor => 'Atractor de Thomas';

  @override
  String get catalogTitleThueMorseQuilt => 'Colcha de Thue-Morse';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'Mandelbulb con modulación temporal';

  @override
  String get catalogTitleTinkerbellClassic => 'Clásico de Tinkerbell';

  @override
  String get catalogTitleTinkerbellDistorted => 'Distorsión de Tinkerbell';

  @override
  String get catalogTitleTinkerbellMap => 'Mapa de Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'Anillo de Tinkerbell';

  @override
  String get catalogTitleTinkerbellWing => 'Ala de Tinkerbell';

  @override
  String get catalogTitleTranscendentalSin => 'Seno trascendente';

  @override
  String get catalogTitleTricornCubic => 'Tricorn cúbico';

  @override
  String get catalogTitleTricornCubicJulia => 'Julia de Tricorn cúbico';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'Teselado logopolar de Tricorn';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Mosaico fractal de Truchet';

  @override
  String get catalogTitleTurmite => 'Turmita';

  @override
  String get catalogTitleTwinDragon => 'Dragón gemelo';

  @override
  String get catalogTitleTwinSpiralJulia => 'Julia de espiral doble';

  @override
  String get catalogTitleTwistedRingCircles => 'Círculos en anillos retorcidos';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Autómatas de Ulam-Warburton y palillos';

  @override
  String get catalogTitleUndefinedFractal => 'Fractal indefinido';

  @override
  String get catalogTitleVase => 'Jarrón';

  @override
  String get catalogTitleVicsekFractal => 'Fractal de Vicsek';

  @override
  String get catalogTitleVirialFractal => 'Fractal virial';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Filotaxis de Vogel';

  @override
  String get catalogTitleVoronoiFractalCrackle =>
      'Craquelado fractal de Voronói';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'Visualizador de cuencas de Wada y cuencas perforadas';

  @override
  String get catalogTitleWalledCitiesB45678S2345 =>
      'Ciudades amuralladas B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Atractor de Wang-Sun';

  @override
  String get catalogTitleWangSunCangAttractor => 'Atractor de Wang-Sun-Cang';

  @override
  String get catalogTitleWashedAway => 'Arrastrado por el agua';

  @override
  String get catalogTitleWeierstrassElliptic => 'Elíptica de Weierstrass';

  @override
  String get catalogTitleWeierstrassFunction => 'Función de Weierstrass';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Función de Weierstrass (a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Raíces de Weierstrass';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'Conjunto límite de perlas de nudo salvaje';

  @override
  String get catalogTitleWolframRule30 => 'Regla 30 de Wolfram';

  @override
  String get catalogTitleXORMunchingSquares => 'Cuadrados devoradores XOR';

  @override
  String get catalogTitleYuWangAttractor => 'Atractor de Yu-Wang';

  @override
  String get catalogTitleZOrderCurveMorton => 'Curva de orden Z (Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'Mapa de Zaslavskii';

  @override
  String get catalogTitleZaslavskyMap => 'Mapa de Zaslavsky';

  @override
  String get catalogTitleZhouChenAttractor => 'Atractor de Zhou-Chen';

  @override
  String get catalogTitleZigZagJulia => 'Julia en zigzag';

  @override
  String get catalogTitleZonePlateMoire => 'Muaré de placa de zonas';

  @override
  String get tabExplore => 'Explorar';

  @override
  String get gaussianWalk => 'Caminar';

  @override
  String get gaussianZoomIn => 'Acercar';

  @override
  String get gaussianZoomOut => 'Alejar';

  @override
  String get gaussianMapOnly =>
      'Mapa exacto acotado — caminar y buscar componentes aún no están disponibles.';

  @override
  String gaussianDomain(int bound) {
    return 'Dominio calculado B=$bound: −B ≤ a,b ≤ B; el exterior no está calculado';
  }

  @override
  String get gaussianComputing => 'Calculando primos exactos…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count primos exactos',
      one: '1 primo exacto',
    );
    return 'Listo: $_temp0';
  }

  @override
  String get gaussianError =>
      'El cálculo falló. Reintenta o reduce el dominio.';

  @override
  String get gaussianBound => 'Semiancho del dominio B (1–128)';

  @override
  String get gaussianInvalidBound => 'Introduce un entero de 1 a 128.';

  @override
  String get gaussianCoordinates => 'Introduce coordenadas enteras a y b.';

  @override
  String get gaussianSelect => 'Seleccionar candidato';

  @override
  String get gaussianSetStart => 'Fijar inicio';

  @override
  String get gaussianStepLimit => 'Paso máximo al cuadrado';

  @override
  String get gaussianPlay => 'Reproducir crecimiento del radio';

  @override
  String get gaussianPause => 'Pausar crecimiento del radio';

  @override
  String get gaussianStep => 'Avanzar al candidato';

  @override
  String get gaussianUndo => 'Deshacer paso';

  @override
  String get gaussianResetPath => 'Reiniciar recorrido';

  @override
  String get gaussianBoundaryUnknown => ' · puede continuar fuera del límite';

  @override
  String get gaussianBoundaryContained => ' · sin contacto con el límite';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pasos',
      one: '1 paso',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size primos',
      one: '1 primo',
    );
    return 'Recorrido: $_temp0 · componente: $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pasos',
      one: '1 paso',
    );
    return 'Inicio: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'Candidato: ($a, $b) · norma $norm · $state';
  }

  @override
  String get gaussianPrime => 'primo gaussiano';

  @override
  String get gaussianComposite => 'no es primo gaussiano';

  @override
  String get gaussianUncomputed => 'sin calcular — fuera del dominio';

  @override
  String get gaussianUnavailable =>
      'Los efectos, la comparación y Fourier solo están disponibles en Explorar.';

  @override
  String get gaussianAbout => 'Acerca de las matemáticas';

  @override
  String get gaussianMath =>
      'Fuera de los ejes, a+bi es primo cuando a²+b² es un primo ordinario. En un eje, la coordenada absoluta debe ser prima y congruente con 3 módulo 4. Se excluyen el origen y las unidades. Este mapa finito no certifica un teorema de fosos infinitos.';

  @override
  String get quaternionBack => 'Volver al mapa gaussiano';

  @override
  String get quaternionTitle => 'Rebanada de cuaterniones de norma prima';

  @override
  String quaternionDisclosure(int slice) {
    return 'Puntos enteros (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² es primo ordinario; solo la rebanada fija d.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'Seleccionado ($a, $b, $c, $d) · norma $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps pasos',
      one: '1 paso',
    );
    return 'Recorrido: $_temp0 · componente $size · solo d=$slice fijo · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => 'el límite puede continuar';

  @override
  String get quaternionBoundaryContained => 'componente dentro del límite';

  @override
  String quaternionStepLimit(int limit) {
    return 'Límite del paso al cuadrado: $limit';
  }

  @override
  String get quaternionStep => 'Avanzar';

  @override
  String get quaternionUndo => 'Deshacer paso';

  @override
  String get quaternionResetPath => 'Reiniciar recorrido';

  @override
  String get quaternionCapture => 'Capturar PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'Cambia a la vista 3D para capturar el gráfico PNG.';

  @override
  String get quaternionCaptured => 'Vista de d fijo capturada como PNG';

  @override
  String get quaternionDecreaseSlice => 'Disminuir d fijo';

  @override
  String get quaternionIncreaseSlice => 'Aumentar d fijo';

  @override
  String get quaternionCoordinateList => 'Lista de coordenadas';

  @override
  String get quaternionView3d => 'Vista 3D';

  @override
  String get quaternionResetView => 'Restablecer vista';

  @override
  String get quaternionNormLegend =>
      'Leyenda de norma: se muestran las normas primas ordinarias · la rotación cambia la proyección, no la pertenencia';

  @override
  String get quaternionPointsSemantic =>
      'Puntos de cuaterniones de norma prima; usa las flechas para rotar y Lista de coordenadas para elegir puntos superpuestos';

  @override
  String get quaternionListSemantic =>
      'Coordenadas de cuaterniones de norma prima; activa una fila para previsualizar un punto';

  @override
  String get tabFavorites => 'Favoritos';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsLanguageSaveFailed =>
      'No se pudo guardar el idioma. Inténtalo de nuevo.';

  @override
  String get settingsPreferenceSaveFailed =>
      'No se pudo guardar este cambio. Inténtalo de nuevo.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get catalogTitle => 'Catálogo de fractales';

  @override
  String get semanticExploreCatalog => 'Explorar catálogo';

  @override
  String get viewerBackToCatalog => 'Volver al catálogo';

  @override
  String get viewerAddToFavorites => 'Añadir a favoritos';

  @override
  String get viewerRemoveFromFavorites => 'Quitar de favoritos';

  @override
  String get autoExploreSaveView => 'Guardar esta vista';

  @override
  String get viewerAddedToFavorites => 'Añadido a favoritos';

  @override
  String get viewerRemovedFromFavorites => 'Quitado de favoritos';

  @override
  String get catalogFavoriteSaveFailed =>
      'No se pudo guardar el cambio en favoritos. Inténtalo de nuevo.';

  @override
  String get catalogStartHere => 'Empieza aquí';

  @override
  String get catalogRecent => 'Recientes';

  @override
  String get catalogAllDimensions => 'Todas las dimensiones';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'Filtro de dimensión: $value';
  }

  @override
  String get catalogDimensionFilterHint => 'Abre un menú';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'Buscar por nombre, fórmula o familia';

  @override
  String get catalogNameFormulaOrFamily => 'Nombre, fórmula o familia';

  @override
  String get catalogSearchHint => 'Buscar fractales';

  @override
  String get catalogFavoritesEmpty =>
      'Aún no hay favoritos. Toca la estrella de un fractal para guardarlo aquí.';

  @override
  String get catalogRecentEmpty =>
      'Aún no has abierto ningún fractal. Los fractales que abras aparecerán aquí.';

  @override
  String get catalogGoToExplore => 'Ir a Explorar';

  @override
  String get catalogSearchEmpty =>
      'No hay fractales que coincidan con tu búsqueda.';

  @override
  String get catalogSearchSuggestion =>
      'Prueba con un nombre de familia, como Julia o Lyapunov.';

  @override
  String get catalogApproximatePreview =>
      'Vista previa aproximada; calidad reducida';

  @override
  String get catalogApproximatePreviewShort => 'Vista previa aproximada';

  @override
  String get catalogMathDetails => 'Fórmula y límites';

  @override
  String get actionClearSearch => 'Borrar búsqueda';

  @override
  String get catalogClearFilters => 'Limpiar todo';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'Visor de fractales';

  @override
  String get semanticFractalCanvas => 'Lienzo fractal interactivo';

  @override
  String get controlsTitle => 'Controles';

  @override
  String get presetsTitle => 'Preajustes';

  @override
  String get batchExportTitle => 'Exportación por lote';

  @override
  String get batchExportAllPresets => 'Exportar todos los preajustes';

  @override
  String get batchExportPreparing => 'Preparando…';

  @override
  String get batchExportCancelling => 'Cancelando…';

  @override
  String get batchExportCancelled => 'Cancelado';

  @override
  String get batchExportDone => 'Listo';

  @override
  String batchExportPartial(int exported, int total) {
    return '$exported de $total exportados';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count imágenes no se copiaron a la galería (guardadas solo en la carpeta de la aplicación).',
      one:
          '$count imagen no se copió a la galería (guardada solo en la carpeta de la aplicación).',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => 'No hay preajustes para exportar.';

  @override
  String get batchExportSavedTo => 'Guardado en:';

  @override
  String get batchExportContactSheet => 'Hoja de contacto';

  @override
  String get batchExportCancel => 'Cancelar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionDismiss => 'Descartar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionApply => 'Aplicar';

  @override
  String get builtInPresets => 'Incluidos';

  @override
  String get userPresets => 'Tus preajustes';

  @override
  String get loadingPresets => 'Cargando preajustes…';

  @override
  String get noUserPresets => 'Aún no tienes preajustes guardados.';

  @override
  String get presetsLoadFailed => 'No se pudieron cargar los preajustes.';

  @override
  String get savePreset => 'Guardar preajuste';

  @override
  String get presetNameHint => 'Nombre del preajuste';

  @override
  String get presetSaved => 'Preajuste guardado';

  @override
  String get presetNameRequired => 'Escribe un nombre para el preajuste.';

  @override
  String presetSaveFailed(String error) {
    return 'No se pudo guardar el preajuste: $error';
  }

  @override
  String get sectionActions => 'Acciones';

  @override
  String get sectionParameters => 'Parámetros';

  @override
  String get sectionGlow => 'Brillo';

  @override
  String get glowEnable => 'Activar';

  @override
  String get glowStrength => 'Intensidad';

  @override
  String get glowSoftness => 'Suavidad';

  @override
  String get resetView => 'Restablecer vista';

  @override
  String get resetParams => 'Restablecer parámetros';

  @override
  String get randomize => 'Aleatorizar';

  @override
  String get kaleidoscopeEnable => 'Activar';

  @override
  String get kaleidoscopeSectors => 'Sectores';

  @override
  String get kaleidoscopeRotation => 'Rotar';

  @override
  String get kaleidoscopeMirror => 'Espejo';

  @override
  String get kaleidoscopeMirrorAlternate => 'Alternado';

  @override
  String get kaleidoscopeMirrorDouble => 'Doble';

  @override
  String get kaleidoscopeMirrorTriple => 'Triple';

  @override
  String get kaleidoscopeMirrorNone => 'Sin';

  @override
  String get exportTitle => 'Exportar';

  @override
  String get exportQuickPresets => 'Preajustes Rápidos';

  @override
  String get exportPresetSocial => 'Social';

  @override
  String get exportPresetHighQuality => 'Alta Calidad';

  @override
  String get exportPresetWeb => 'Web';

  @override
  String get exportPresetTransparent => 'Transparente';

  @override
  String get exportFormat => 'Formato';

  @override
  String get exportFormatHintPng =>
      'Calidad sin pérdida, soporta transparencia. Ideal para edición.';

  @override
  String get exportFormatHintJpg =>
      'Archivo más pequeño, excelente para compartir. Sin transparencia.';

  @override
  String get exportFormatHintWebp =>
      'WebP aún no se codifica; la exportación usa PNG de respaldo.';

  @override
  String get exportResolution => 'Resolución';

  @override
  String get exportWidth => 'Ancho';

  @override
  String get exportHeight => 'Alto';

  @override
  String get exportQuality => 'Calidad';

  @override
  String get exportAdvancedOptions => 'Opciones Avanzadas';

  @override
  String get exportTransparentBg => 'Fondo Transparente';

  @override
  String get exportTransparentBgHint =>
      'Eliminar el fondo para usar como superposición';

  @override
  String get exportEmbedMetadata => 'Incluir Metadatos';

  @override
  String get exportEmbedMetadataHint =>
      'Incluir los parámetros del fractal en el archivo';

  @override
  String get exportWatermark => 'Marca de agua';

  @override
  String get exportWatermarkHint =>
      'Añade una pequeña etiqueta @FractalForge en la esquina';

  @override
  String get exportQuoteOverlay => 'Texto superpuesto';

  @override
  String get exportQuoteOverlayHint =>
      'El texto se exporta invirtiendo cada píxel del glifo sobre el fractal.';

  @override
  String get exportQuoteOverlayPlaceholder => 'Escribe una cita para centrarla';

  @override
  String get textOverlayTitle => 'Texto superpuesto';

  @override
  String get textOverlaySubtitle =>
      'Añade un texto breve sobre la imagen fractal renderizada.';

  @override
  String get tooltipTextOverlayOn =>
      'Texto superpuesto activado. Mantén presionado para editar.';

  @override
  String get tooltipTextOverlayOff =>
      'Texto superpuesto desactivado. Toca para añadir texto.';

  @override
  String get exportScreenResolution => 'Tamaño de pantalla';

  @override
  String get exportSummary => 'Resumen de Exportación';

  @override
  String get exportNow => 'Exportar Ahora';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'PNG transparente';

  @override
  String exportFailed(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get exportSaved => 'Exportación guardada';

  @override
  String get exportSavedAppFolderOnly =>
      'Guardado solo en la carpeta de la aplicación.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'Guardado solo en la carpeta de la aplicación. No se abrió el menú para compartir.';

  @override
  String get exporting => 'Exportando...';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionOpenSettings => 'Abrir ajustes';

  @override
  String get share => 'Compartir';

  @override
  String get loadingShaders => 'Cargando sombreadores...';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia => 'Julia de Fibonacci de grado primo';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), c fijo; estado inicial (z,w) = (p,p). C² tiene cuatro coordenadas reales; esta sección inicial 2D no es invariante. Tras k actualizaciones, la primera coordenada tiene grado F(k+2). Dorado: escape con grado primo (k=1: 2; k=2: 3; k=3: 5; k=5: 13). Azul: otros pasos de escape. Oscuro: sin escape en N, no demuestra acotación. Magenta: resultado numérico sin resolver, siempre opaco. Ambos módulos deben superar R=max(2+|c|, radio de escape); las comparaciones flotantes no son demostraciones. Un índice primo no basta: F19 = 4181 = 37 × 113. Los acentos primos están siempre activos; estas bandas discretas fijas no usan suavizado cuadrático.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'El PNG transparente de Fibonacci requiere un renderizador GPU operativo. La salida CPU solo tiene RGB. Elige una exportación opaca o cambia a GPU.';

  @override
  String get moduleBurningShip => 'Barco ardiente';

  @override
  String get modulePhoenix => 'Fénix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'Muros numéricos';

  @override
  String get numberWallSource => 'Secuencia';

  @override
  String get numberWallPrime => 'Módulo primo';

  @override
  String get numberWallColumns => 'Columnas';

  @override
  String get numberWallRows => 'Filas';

  @override
  String get numberWallOrigin => 'Origen de columna';

  @override
  String get numberWallColorMode => 'Color de celda';

  @override
  String get numberWallWindows => 'Ventanas binarias';

  @override
  String get numberWallPrimeHint =>
      'Introduce dígitos decimales y aplícalos para verificar que sea primo.';

  @override
  String get numberWallApplyPrime => 'Aplicar primo verificado';

  @override
  String get numberWallCheckingPrime => 'Verificando primalidad exacta…';

  @override
  String get numberWallPrimeApplied => 'Se aplicó el número primo verificado.';

  @override
  String get numberWallPrimeUnverified =>
      'No se pudo verificar; se conserva el valor anterior.';

  @override
  String get numberWallPrimeInvalid =>
      'Primo no válido; se conserva el valor anterior.';

  @override
  String get numberWallVerifying => 'Verificando módulo…';

  @override
  String get numberWallComputing => 'Calculando muro exacto de campo finito…';

  @override
  String get numberWallVerificationFailed =>
      'No se pudieron verificar los parámetros del muro numérico.';

  @override
  String get numberWallRetainedUnverified =>
      'Módulo sin verificar; se conserva el muro exacto anterior.';

  @override
  String get numberWallRetainedInvalid =>
      'Módulo primo no válido; se conserva el muro exacto anterior.';

  @override
  String get numberWallRetainedOrigin =>
      'El origen de columna es demasiado pequeño; se conserva el muro anterior.';

  @override
  String get numberWallCancelled =>
      'Verificación cancelada; se conserva el muro anterior.';

  @override
  String get numberWallContinue => 'Continuar verificando';

  @override
  String get numberWallExactCanvas =>
      'Campo entero exacto · Visualización Canvas';

  @override
  String get numberWallExactSampler =>
      'Campo entero exacto · Visualización GPU';

  @override
  String get numberWallGpuUnavailable =>
      'Visualización GPU no disponible; elige Auto o CPU.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'Celda m=$row, n=$column, p=$prime, residuo=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'Divisible por p';

  @override
  String get numberWallNonzero => 'No divisible por p';

  @override
  String get numberWallForeground => 'Color de no ceros';

  @override
  String get numberWallZero => 'Color de ceros';

  @override
  String get numberWallBackground => 'Color de fondo';

  @override
  String get numberWallGrid => 'Líneas de cuadrícula';

  @override
  String get numberWallRandomizeModulus =>
      'Aleatorizar módulo (solo primos verificados)';

  @override
  String get numberWallSeed => 'Semilla aleatoria';

  @override
  String get numberWallUndo => 'Deshacer aleatorización';

  @override
  String get numberWallReplay => 'Repetir semilla';

  @override
  String get numberWallColorHex => 'Hexadecimal RGB (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'Muro exacto estático: animación, bucles, música y efectos visuales no disponibles.';

  @override
  String get numberWallResidues => 'Residuos';

  @override
  String get numberWallSignedPagoda => 'Pagoda con signo';

  @override
  String get numberWallRook => 'Torre';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'Cuadrados';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'Zoom profundo';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'Kaleidoscopio';

  @override
  String get paramIterations => 'Iteraciones';

  @override
  String get moduleFeedbackLoop => 'Bucle de realimentación';

  @override
  String get feedbackRotation => 'Rotación por fotograma (°)';

  @override
  String get feedbackScale => 'Escala por fotograma';

  @override
  String get feedbackOffsetX =>
      'Desplazamiento horizontal (fracción del ancho)';

  @override
  String get feedbackOffsetY => 'Desplazamiento vertical (fracción del alto)';

  @override
  String get feedbackHue => 'Cambio de tono por fotograma (°)';

  @override
  String get feedbackDecay => 'Atenuación por fotograma';

  @override
  String get feedbackSeed => 'Forma de la semilla';

  @override
  String get feedbackDot => 'Punto';

  @override
  String get feedbackRing => 'Anillo';

  @override
  String get feedbackLine => 'Línea';

  @override
  String get feedbackTunnel => 'Túnel';

  @override
  String get feedbackBloom => 'Floración';

  @override
  String get feedbackStep => 'Avanzar';

  @override
  String get feedbackReset => 'Reiniciar bucle';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Fotograma $countString';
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

    return 'Rotación $rotationString°, escala $scaleString, atenuación $decayString, desplazamiento $offsetXString horizontal y $offsetYString vertical, cambio de tono $hueString°, semilla $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'El movimiento reducido está activado. Usa Avanzar para ver el siguiente fotograma.';

  @override
  String get feedbackRenderFailed =>
      'No se pudo dibujar el fotograma. Reinicia el bucle y prueba Avanzar.';

  @override
  String get langtonAntRule => 'Regla de giro (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'Introduce entre 2 y 20 letras, solo L o R.';

  @override
  String get langtonAntComputing => 'Calculando la cuadrícula de la hormiga…';

  @override
  String langtonAntBoundary(int steps) {
    return 'Se detuvo en el paso $steps: llegó al límite de la cuadrícula.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'Paso actual: $steps';
  }

  @override
  String get paramSteps => 'Pasos';

  @override
  String get paramBailout => 'Escape';

  @override
  String get paramPower => 'Potencia';

  @override
  String get paramColorScheme => 'Esquema de color';

  @override
  String get paramFractalType => 'Tipo de fractal';

  @override
  String get paramJuliaCReal => 'Parte real de C de Julia';

  @override
  String get paramJuliaCImag => 'Parte imaginaria de C de Julia';

  @override
  String get paramPhoenixCReal => 'Fénix C (Real)';

  @override
  String get paramPhoenixCImag => 'Fénix C (Imag)';

  @override
  String get paramPhoenixP => 'Fénix P (Memoria)';

  @override
  String get paramOpacity => 'Opacidad';

  @override
  String get paramLockOverlay => 'Bloquear superposición';

  @override
  String get paramTransparentBg => 'Fondo transparente';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'Escultural';

  @override
  String get colorFire => 'Fuego';

  @override
  String get colorOcean => 'Océano';

  @override
  String get colorPsychedelic => 'Psicodélico';

  @override
  String get colorGrayscale => 'Escala de grises';

  @override
  String get colorPhoenix => 'Fénix';

  @override
  String get fractalTypeMandelbulb => 'Mandelbulb';

  @override
  String get fractalTypeMandelbox => 'Mandelbox';

  @override
  String get fractalTypeJulia => 'Julia';

  @override
  String get fractalTypeSierpinski => 'Sierpinski';

  @override
  String get tooltipOpenControls => 'Controles';

  @override
  String get tooltipOpenPresets => 'Preajustes';

  @override
  String get tooltipExport => 'Exportar';

  @override
  String get viewerActionsMenu => 'Acciones del visor';

  @override
  String get tooltipWallpaper => 'Establecer como Fondo';

  @override
  String get tooltipResetViewWithParams =>
      'Restablecer vista. Mantén presionado para restablecer parámetros';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'Iteraciones +. Mantén presionado para −';

  @override
  String get tooltipColorSchemeWithPalette =>
      'Esquema de color. Mantén presionado para paleta';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'Aleatorizar parámetros. Mantén presionado para abrir los controles';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'Aleatorizar paleta. Mantén presionado para ajustes de paleta';

  @override
  String get tooltipQuickSaveWithOptions =>
      'Guardar imagen. Mantén presionado para ver las opciones de guardado y uso compartido';

  @override
  String get tooltipKaleidoscopeOn => 'Kaleidoscopio activado';

  @override
  String get tooltipKaleidoscopeOff => 'Kaleidoscopio desactivado';

  @override
  String get tooltipCameraLooper => 'Bucle de cámara';

  @override
  String get tooltipPlayLooper => 'Reproducir bucle de cámara';

  @override
  String get tooltipPauseLooper => 'Pausar bucle de cámara';

  @override
  String get tooltipFourierOn => 'Vista de Fourier activada';

  @override
  String get tooltipFourierOff => 'Vista de Fourier desactivada';

  @override
  String get fourierOptionsDescription =>
      'Muestra el fractal actual en los dominios espacial y de frecuencia.';

  @override
  String get fourierSettingsTitle => 'Vista de Fourier';

  @override
  String get fourierDisplay => 'Visualización';

  @override
  String get fourierSplit => 'Dividida';

  @override
  String get fourierSpectrum => 'Espectro';

  @override
  String get fourierResolution => 'Resolución';

  @override
  String get fourierResolutionAuto => 'Automática';

  @override
  String get fourierWindowHann => 'Aplicar ventana a la imagen (Hann)';

  @override
  String get fourierRemoveDc => 'Eliminar nivel promedio (DC)';

  @override
  String get fourierOpenLab => 'Abrir Laboratorio de Incertidumbre Fractal';

  @override
  String get fourierSpatialUnitsNote =>
      'Las frecuencias espaciales son ciclos por vista, no hercios.';

  @override
  String get fourierFiniteDisclaimer =>
      'Experimento numérico finito, no una demostración matemática.';

  @override
  String get fourierRequiresApp =>
      'El análisis de Fourier requiere la aplicación instalada.';

  @override
  String get fourierUnavailable => 'No se pudo iniciar el análisis de Fourier.';

  @override
  String get fourierUpdatingSpectrum => 'Actualizando el espectro…';

  @override
  String get fourierFrameUnavailable =>
      'Espectro no disponible para este fotograma';

  @override
  String get fourierFrameUnavailableRetained =>
      'El espectro no está disponible para el fotograma actual. Se muestra el último resultado disponible.';

  @override
  String get fourierSpectrumSemantic => 'Espectro de Fourier';

  @override
  String get fourierLowPower => 'potencia de baja frecuencia';

  @override
  String get fourierMidPower => 'potencia de frecuencia media';

  @override
  String get fourierHighPower => 'potencia de alta frecuencia';

  @override
  String get fourierDominantVariation => 'Eje dominante de energía de Fourier';

  @override
  String get fourierNoStrongDirectionalAxis =>
      'No se detectó un eje direccional fuerte';

  @override
  String get fourierOrientationHorizontal => 'horizontal';

  @override
  String get fourierOrientationVertical => 'vertical';

  @override
  String get fourierOrientationDiagonal => 'diagonal';

  @override
  String get fourierDegrees => 'grados';

  @override
  String get fourierAt => 'a';

  @override
  String get fourierPercent => 'por ciento';

  @override
  String get fourierEntropy => 'entropía espectral';

  @override
  String get fourierFlatness => 'planitud espectral';

  @override
  String get fourierAnisotropy => 'anisotropía';

  @override
  String get fourierFlux => 'flujo espectral';

  @override
  String get fourierViewportAnalysis =>
      'Análisis numérico finito del campo base de la vista actual.';

  @override
  String get fourierBaseFieldNote =>
      'El análisis reproduce el campo base efectivo del renderizador visible. Se excluyen los efectos de fluido, transformación, celebración y la interfaz.';

  @override
  String get compareDivider => 'Divisor de comparación';

  @override
  String get fourierSpatialPane => 'Campo base espacial renderizado';

  @override
  String get fourierSpectrumPane => 'Magnitud de Fourier muestreada';

  @override
  String get uncertaintyLabTitle => 'Laboratorio de incertidumbre fractal';

  @override
  String get uncertaintyLabIntro =>
      'Estima cuánto puede permanecer concentrada una señal finita en las máscaras espaciales y de Fourier seleccionadas. Las coordenadas del espectro son frecuencias de una cuadrícula finita, no hercios audibles.';

  @override
  String get uncertaintyExperiment => 'Experimento';

  @override
  String get uncertaintyProductDust => 'Polvo producto de tercios medios';

  @override
  String get uncertaintySierpinski => 'Alfombra de Sierpiński';

  @override
  String get uncertaintyOrthogonalLines => 'Par de líneas ortogonales';

  @override
  String get uncertaintyLineObstruction =>
      'Obstrucción conocida por líneas ortogonales';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'La porosidad en bolas por sí sola no excluye corredores rectos de frecuencia. El teorema de Cohen en dimensiones superiores supone porosidad en bolas del espacio físico y porosidad en líneas del espacio de frecuencias a través de las escalas relevantes.';

  @override
  String get uncertaintyRecursionDepth => 'Profundidad de recursión';

  @override
  String get uncertaintyBaseGrid => 'Cuadrícula de base 3';

  @override
  String get uncertaintySpatialMask => 'Máscara espacial X';

  @override
  String get uncertaintyFourierMask => 'Máscara de Fourier Y';

  @override
  String get uncertaintyOccupiedCells => 'celdas ocupadas';

  @override
  String get uncertaintyTotalCells => 'celdas totales';

  @override
  String get uncertaintyEstimating => 'Estimando…';

  @override
  String get uncertaintyRun => 'Ejecutar experimento finito';

  @override
  String get uncertaintyUnavailable => 'Experimento no disponible';

  @override
  String get uncertaintyEstimatedNorm =>
      'Norma de Fourier restringida estimada';

  @override
  String get uncertaintyRetainedEnergy => 'Energía máxima retenida estimada';

  @override
  String get uncertaintyWorstLeakage => 'Fuga mínima estimada';

  @override
  String get uncertaintyHilbertSchmidt => 'Cota de Hilbert–Schmidt';

  @override
  String get uncertaintyConvergenceResidual => 'Residuo de convergencia';

  @override
  String get uncertaintyAfterIterations => 'después de iteraciones';

  @override
  String get uncertaintyConverged => 'convergió';

  @override
  String get uncertaintyNotConverged => 'no convergió';

  @override
  String get uncertaintyFiniteEstimate => 'Estimación empírica finita.';

  @override
  String get shareToSocialTargets => 'Compartir en X / Reddit';

  @override
  String get tooltipShareImage => 'Compartir imagen';

  @override
  String get wallpaperTitle => 'Fondo de pantalla';

  @override
  String get wallpaperAndroidNote =>
      'Exporta a la resolución nativa del dispositivo y lo establece como fondo.';

  @override
  String get wallpaperIosNote =>
      'iOS no permite que las apps establezcan el fondo directamente. Guardaremos la imagen en Fotos para que la configures desde ahí.';

  @override
  String get wallpaperTarget => 'Destino';

  @override
  String get wallpaperTargetHome => 'Inicio';

  @override
  String get wallpaperTargetLock => 'Bloqueo';

  @override
  String get wallpaperTargetBoth => 'Ambos';

  @override
  String get wallpaperPresets => 'Preajustes';

  @override
  String get wallpaperPresetPlain => 'Normal';

  @override
  String get wallpaperPresetHome => 'Optimizado (Inicio)';

  @override
  String get wallpaperPresetLock => 'Optimizado (Bloqueo)';

  @override
  String get wallpaperSaveCopy => 'Guardar una copia';

  @override
  String get wallpaperSaveCopySubtitle =>
      'También guarda una copia en tu galería.';

  @override
  String get wallpaperApply => 'Aplicar';

  @override
  String get wallpaperApplied => 'Fondo listo';

  @override
  String get wallpaperSavedToPhotos => 'Guardado en Fotos';

  @override
  String get wallpaperFailed => 'No se pudo aplicar el fondo';

  @override
  String get wallpaperAppliedCopyFailed =>
      'Fondo listo, pero no se pudo guardar la copia';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'La copia se guardó solo en la carpeta de la aplicación.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'No se pudo aplicar el fondo: $error';
  }

  @override
  String get presetDefault => 'Predeterminado';

  @override
  String get presetClassic => 'Clásico';

  @override
  String get presetSoftGlow => 'Brillo suave';

  @override
  String get presetPsychedelic => 'Psicodélico';

  @override
  String get presetDeepBloom => 'Floración profunda';

  @override
  String get tooltipExpand => 'Expandir';

  @override
  String get tooltipCollapse => 'Contraer';

  @override
  String get tooltipPreviousParameter => 'Parámetro anterior';

  @override
  String get tooltipNextParameter => 'Parámetro siguiente';

  @override
  String get errorOverlayNotReady => 'Superposición no lista';

  @override
  String get errorCameraNotReady => 'Cámara no lista';

  @override
  String get shaderLoadFailed => 'Error al cargar el sombreador';

  @override
  String get contextMenuResetView => 'Restablecer vista';

  @override
  String get contextMenuOpenControls => 'Abrir controles';

  @override
  String get contextMenuOpenPresets => 'Abrir preajustes';

  @override
  String get contextMenuRandomize => 'Aleatorizar';

  @override
  String get contextMenuExport => 'Exportar';

  @override
  String get gestureDoubleTapReset => 'Vista restablecida';

  @override
  String get exportActionSaveImage => 'Guardar imagen';

  @override
  String get exportActionSaveAndShare => 'Guardar y compartir';

  @override
  String get exportSaveLocationHint =>
      'Se guarda en Imágenes/FractalForge. No requiere permiso de almacenamiento.';

  @override
  String exportSaveFolderHint(String path) {
    return 'Se guarda en $path';
  }

  @override
  String get exportChooseFolderHint =>
      'Elige o confirma una carpeta al guardar.';

  @override
  String get exportFormatFallbackPng => 'PNG de respaldo';

  @override
  String get exportSavedShareFailed =>
      'Exportación guardada. No se abrió compartir; intenta compartir la imagen guardada desde Fotos.';

  @override
  String get accessibilityTitle => 'Accesibilidad';

  @override
  String get accessibilityHighContrast => 'Alto Contraste';

  @override
  String get accessibilityHighContrastHint =>
      'Usar colores brillantes con máximo contraste';

  @override
  String get accessibilityReducedMotion => 'Reducir Movimiento';

  @override
  String get accessibilityReducedMotionHint =>
      'Minimizar animaciones y transiciones';

  @override
  String get accessibilityLargeTargets => 'Objetivos Táctiles Grandes';

  @override
  String get accessibilityLargeTargetsHint =>
      'Aumentar el tamaño de los elementos interactivos';

  @override
  String get accessibilityZoomButtons => 'Botones de zoom';

  @override
  String get accessibilityZoomButtonsHint =>
      'Mostrar botones para acercar y alejar en el visor de fractales';

  @override
  String get accessibilityZoomSizeComparison =>
      'Comparación de tamaños al ampliar';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'Compara la vista 2D con tamaños conocidos, suponiendo que la vista inicial mide un metro de ancho.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'Aumento de alrededor de 10 elevado a $exponent.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'un metro de ancho',
      'tenCentimetres': 'el ancho de diez centímetros en una regla',
      'centimetre': 'el ancho de un centímetro en una regla',
      'millimetre':
          'el ancho del espacio entre dos marcas de milímetro en una regla',
      'hair': 'el grosor de un cabello humano',
      'redBloodCell': 'el ancho de un glóbulo rojo',
      'bacterium': 'el ancho de una bacteria',
      'influenzaVirus': 'el ancho de un virus de la gripe',
      'antibody': 'el ancho de un anticuerpo',
      'glucoseMolecule': 'el ancho de una molécula de glucosa',
      'hydrogenAtom': 'el ancho de un átomo de hidrógeno',
      'tenthOfAtom': 'una décima parte del ancho de un átomo de hidrógeno',
      'other': 'una centésima parte del ancho de un átomo de hidrógeno',
    });
    return 'Si la vista inicial midiera un metro de ancho, esta vista tendría aproximadamente $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive =>
      'El lector de pantalla está activo';

  @override
  String get accessibilitySystemReducedMotion =>
      'El movimiento reducido está activado en el sistema';

  @override
  String get accessibilitySystemHighContrast =>
      'El alto contraste está activado en el sistema';

  @override
  String get soundEffectsTitle => 'Efectos de Sonido';

  @override
  String get soundEffectsEnabled => 'Sonidos de Interfaz';

  @override
  String get soundEffectsEnabledHint =>
      'Reproducir sonidos sutiles para toques y transiciones';

  @override
  String get soundEffectsVolume => 'Volumen';

  @override
  String get semanticFractalViewer =>
      'Visor de fractales interactivo. Pellizca para acercar, arrastra para desplazar.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'Fractal $name, $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'Fractal $name, $dimension, en Empieza aquí';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'Control deslizante $label. Valor actual: $value. Mínimo: $min, Máximo: $max';
  }

  @override
  String get semanticNavExplore =>
      'Pestaña Explorar. Navegar por el catálogo de fractales.';

  @override
  String get semanticBackButton => 'Volver a la pantalla anterior';

  @override
  String get semanticCloseButton => 'Cerrar este diálogo';

  @override
  String get semanticSearchField => 'Buscar fractales por nombre';

  @override
  String get semanticExportButton => 'Exportar el fractal actual como imagen';

  @override
  String get semanticControlsButton =>
      'Abrir controles de parámetros del fractal';

  @override
  String get semanticPresetsButton => 'Abrir preajustes guardados';

  @override
  String get semanticRandomizeButton =>
      'Aleatorizar todos los parámetros del fractal';

  @override
  String get semanticResetViewButton =>
      'Restablecer la vista a la posición predeterminada';

  @override
  String get semanticResetParamsButton =>
      'Restablecer todos los parámetros a sus valores predeterminados';

  @override
  String semanticZoomLevel(Object percent) {
    return 'Nivel de zoom: $percent por ciento';
  }

  @override
  String get semanticLoadingShaders =>
      'Cargando sombreadores de fractales, por favor espere';

  @override
  String semanticExportProgress(Object percent) {
    return 'Exportando imagen, $percent por ciento completado';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'Fractal $name cargado';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'Preajuste $name aplicado';
  }

  @override
  String get announceExportComplete => 'Exportación completada';

  @override
  String get announceViewReset =>
      'Vista restablecida a los valores predeterminados';

  @override
  String get announceParamsRandomized => 'Parámetros aleatorizados';

  @override
  String get semanticSplashScreen =>
      'Pantalla de presentación de Fractal Forge';

  @override
  String get splashTagline => 'Explora patrones matemáticos infinitos';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'Progreso de incorporación, paso $step de $total';
  }

  @override
  String get tooltipExitFullscreen => 'Salir de pantalla completa';

  @override
  String get announceEnteredFullscreen => 'Pantalla completa activada';

  @override
  String get announceExitedFullscreen => 'Pantalla completa desactivada';

  @override
  String get shareViewLinkTitle => 'Compartir enlace interactivo';

  @override
  String get shareViewLinkDescription =>
      'Envía una vista interactiva que se puede abrir y explorar. Para compartir una imagen, usa Exportar imagen.';

  @override
  String get shareViewLinkCopy => 'Copiar enlace';

  @override
  String get shareViewLinkShare => 'Compartir enlace';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'No se pudo completar «$action»: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'Vista previa no disponible';

  @override
  String get shareFullLinkShow => 'Mostrar enlace completo';

  @override
  String get shareFullLinkHide => 'Ocultar enlace completo';

  @override
  String get shareTitle => 'Compartir Fractal';

  @override
  String shareSubtitle(Object fractalName) {
    return '¡Mira este fractal $fractalName que creé!';
  }

  @override
  String get tooltipShare => 'Compartir';

  @override
  String get shareExportTitle => 'Compartir y exportar';

  @override
  String get shareLinkAction => 'Copiar enlace de la vista';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionShare => 'Compartir';

  @override
  String get linkCopied => 'Enlace copiado al portapapeles';

  @override
  String shareMessage(Object fractalName, Object link) {
    return '¡Mira este fractal $fractalName! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'Fractal $fractalName - Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'Exportar Video';

  @override
  String get videoPresetQuickGif => 'GIF Rápido';

  @override
  String get videoPresetSocial => 'Redes Sociales';

  @override
  String get videoPresetHighQuality => 'Alta Calidad';

  @override
  String get videoPresetLoop => 'GIF en Bucle';

  @override
  String get videoTabAnimation => 'Animación';

  @override
  String get videoTabQuality => 'Calidad';

  @override
  String get videoTabAdvanced => 'Avanzado';

  @override
  String get videoAnimationType => 'Tipo de Animación';

  @override
  String get videoDuration => 'Duración';

  @override
  String get videoFrames => 'cuadros';

  @override
  String get videoZoomFactor => 'Factor de Zoom';

  @override
  String get videoEasing => 'Suavizado';

  @override
  String get videoParameterSweep => 'Barrido de Parámetro';

  @override
  String get videoSelectParameter => 'Seleccionar Parámetro';

  @override
  String get videoSweepStart => 'Valor Inicial';

  @override
  String get videoSweepEnd => 'Valor Final';

  @override
  String get videoPingPong => 'Ida y vuelta';

  @override
  String get videoPingPongHint => 'Animar de vuelta al valor inicial';

  @override
  String get videoFormat => 'Formato';

  @override
  String get videoResolution => 'Resolución';

  @override
  String get videoFrameRate => 'Cuadros por Segundo';

  @override
  String get videoQualityPreset => 'Calidad';

  @override
  String get videoLoop => 'Bucle';

  @override
  String get videoLoopHint => 'Repetir animación continuamente';

  @override
  String get videoWatermark => 'Agregar Marca de Agua';

  @override
  String get videoWatermarkHint => 'Agregar marca \'Flutter Fractals\'';

  @override
  String get videoEstimatedOutput => 'Salida Estimada';

  @override
  String get videoTotalFrames => 'Total de Cuadros';

  @override
  String get videoEstimatedSize => 'Tamaño Est. del Archivo';

  @override
  String get videoExportNow => 'Exportar Video';

  @override
  String get videoExporting => 'Exportando video...';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'Renderizando cuadro $current de $total';
  }

  @override
  String get videoExportComplete => 'Video exportado exitosamente';

  @override
  String videoExportFailed(String error) {
    return 'Exportación de video fallida: $error';
  }

  @override
  String get tooltipExportVideo => 'Exportar Video';

  @override
  String get tooltipOpenHistory => 'Historial';

  @override
  String get autoPilotAlignmentLabel =>
      'Piloto automático en pausa. Alinea el zoom con la retícula central.';

  @override
  String get autoExploreTitle => 'Auto-Explorar';

  @override
  String get autoExploreSubtitle =>
      'Descubre automáticamente áreas interesantes';

  @override
  String get autoExplorePausedUserCorrection =>
      'El piloto automático está en pausa mientras ajustas la vista.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'Auto-Explorar se desplaza hacia las zonas con más detalle en fractales 2D. En 3D, solo ajusta el zoom.';

  @override
  String get autoExploreMiniCopyTitle => 'Sumergirse en una copia en miniatura';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'No se pudo planificar la inmersión en una copia en miniatura. Aleja la vista y vuelve a intentarlo o desactiva esta opción.';

  @override
  String get autoExploreContinueTitle => 'Continuar al siguiente fractal';

  @override
  String get autoExploreContinueSubtitle =>
      'Explora un fractal aleatorio después de cada inmersión.';

  @override
  String get autoExploreTourLength => 'Duración del recorrido';

  @override
  String get autoExploreEndlessTour => 'Sin fin';

  @override
  String get autoExploreTourFinished => 'Recorrido terminado';

  @override
  String get autoExploreContinueTour => 'Continuar';

  @override
  String get actionResume => 'Reanudar';

  @override
  String get tooltipStartExplore => 'Iniciar auto-exploración';

  @override
  String get tooltipPauseExplore => 'Pausar auto-exploración';

  @override
  String get statusIdle => 'Listo para explorar';

  @override
  String get statusPaused => 'Pausado';

  @override
  String get statusExploring => 'Explorando...';

  @override
  String get speedLabel => 'Velocidad';

  @override
  String get speedSlow => 'Lento';

  @override
  String get speedFast => 'Rápido';

  @override
  String get actionPlay => 'Reproducir';

  @override
  String get actionPause => 'Pausar';

  @override
  String get actionStop => 'Detener';

  @override
  String get historyTitle => 'Historial';

  @override
  String historyPosition(Object current, Object total) {
    return '$current de $total';
  }

  @override
  String get historyGoBack => 'Atrás';

  @override
  String get historyGoForward => 'Adelante';

  @override
  String get historyTabHistory => 'Historial';

  @override
  String get historyTabFavorites => 'Favoritos';

  @override
  String get historyEmptyTitle => 'Sin historial';

  @override
  String get historyEmptySubtitle =>
      'Explora fractales para construir tu historial';

  @override
  String get favoritesEmptyTitle => 'Sin favoritos';

  @override
  String get favoritesEmptySubtitle =>
      'Guarda tus vistas favoritas para acceder rápidamente';

  @override
  String get saveFavoriteTitle => 'Guardar Favorito';

  @override
  String get favoritePlaceholder => 'Nombre para esta vista';

  @override
  String get buttonCancel => 'Cancelar';

  @override
  String get buttonSave => 'Guardar';

  @override
  String get renameFavoriteTitle => 'Renombrar Favorito';

  @override
  String get deleteFavoriteTitle => 'Eliminar Favorito';

  @override
  String deleteFavoriteMessage(Object name) {
    return '¿Eliminar \"$name\"? Esto no se puede deshacer.';
  }

  @override
  String get buttonDelete => 'Eliminar';

  @override
  String get alreadyFavorite => 'Ya guardado';

  @override
  String get saveAsFavorite => 'Guardar como favorito';

  @override
  String get disable3dMessage =>
      'Los fractales 3D están desactivados en este dispositivo.\n(La carga del sombreador Mandelbulb se detiene.)';

  @override
  String get deepZoomCpuFallback => 'Zoom profundo — toca para precisión CPU';

  @override
  String get rendererAuto => 'Preferencia de renderizado: Automático';

  @override
  String get rendererCpu => 'Preferencia de renderizado: Solo CPU';

  @override
  String get rendererGpu => 'Preferencia de renderizado: Solo GPU (depuración)';

  @override
  String get tooltipGpuDebug => 'Informe de depuración GPU';

  @override
  String get tooltipRandomFractal => 'Fractal aleatorio';

  @override
  String get deletePresetTitle => 'Eliminar preajuste';

  @override
  String deletePresetMessage(Object name) {
    return '¿Eliminar \"$name\"? Esto no se puede deshacer.';
  }

  @override
  String get presetDeleted => 'Preajuste eliminado';

  @override
  String get presetDeleteFailed => 'No se pudo eliminar el preajuste';

  @override
  String get renamePresetTitle => 'Renombrar preajuste';

  @override
  String get renamePresetHint => 'Nuevo nombre del preajuste';

  @override
  String get presetRenamed => 'Preajuste renombrado';

  @override
  String get presetRenameFailed => 'No se pudo renombrar el preajuste';

  @override
  String get tooltipDeletePreset => 'Eliminar preajuste';

  @override
  String get tooltipRenamePreset => 'Renombrar preajuste';

  @override
  String get quickActionSaveLocation => 'Guardar ubicación';

  @override
  String get quickActionOpenPresets => 'Abrir preajustes';

  @override
  String get quickActionRandomFractal => 'Fractal aleatorio';

  @override
  String get quickActionBackInHistory => 'Atrás en el historial';

  @override
  String get quickActionForwardInHistory => 'Adelante en el historial';

  @override
  String get quickActionRendererMode => 'Modo de renderizado';

  @override
  String get quickActionViewLogs => 'Ver registros';

  @override
  String get quickActionGpuDebugReport => 'Informe de depuración GPU';

  @override
  String get debugReportOpenShaderLab => 'Abrir el laboratorio de sombreadores';

  @override
  String get debugReportCopyJson => 'Copiar JSON';

  @override
  String get rendererBackendTitle => 'Motor de renderizado';

  @override
  String get rendererBackendSubtitle =>
      'Elige cómo se renderizan los fractales. Se recomienda Automático.';

  @override
  String get rendererBackendAuto => 'Automático';

  @override
  String get rendererBackendAutoSubtitle =>
      'Usa GPU cuando está sana; cambia a CPU cuando es necesario.';

  @override
  String get rendererBackendCpuOnly => 'Solo CPU (estable)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'Usa siempre el renderizador CPU estable.';

  @override
  String get rendererBackendGpuOnly => 'Solo GPU (depuración)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'Siempre intenta el renderizado GPU. Puede mostrar salida negra o inválida en algunos dispositivos.';

  @override
  String get cpuFallbackTryGpu => 'Probar GPU';

  @override
  String get cpuFallbackReport => 'Reportar';

  @override
  String get cpuFallbackBannerMessage =>
      'Respaldo de CPU activado (la salida de GPU se veía negra).';

  @override
  String get looperTitle => 'Bucle de cámara';

  @override
  String get looperKeyframeLoop => 'Bucle A/B';

  @override
  String get looperSeamlessZoom => 'Zoom continuo';

  @override
  String get looperSuggestMiniCopy => 'Usar una copia en miniatura para B';

  @override
  String get looperMiniCopyUnavailable =>
      'No se encontró una copia en miniatura más profunda. Ajusta B manualmente o elige una vista más amplia para A.';

  @override
  String get looperSeamlessDeeperB => 'Acerca más la vista y vuelve a fijar B.';

  @override
  String get looperSeamlessUnsupported =>
      'El zoom continuo necesita una vista 2D con sombreador. Usa el bucle A/B para esta vista.';

  @override
  String get looperCrossfade => 'Fundido de la unión';

  @override
  String get looperCloseMatch => 'Coincidencia alta';

  @override
  String get looperPartialMatch => 'Coincidencia parcial';

  @override
  String get looperPoorMatch => 'Coincidencia baja';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. Diferencia media en escala de grises: $differenceString de 255.';
  }

  @override
  String get looperSimilarityPending => 'Comprobando la coincidencia…';

  @override
  String get looperSimilarityUnavailable =>
      'Estimación de coincidencia no disponible.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · Se repite indefinidamente';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'Este zoom necesita un renderizador por CPU. Elige fotogramas clave menos profundos o usa el bucle A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent %';
  }

  @override
  String get looperSubtitle =>
      'Guarda fotogramas clave de cámara y parámetros, luego previsualiza o exporta un GIF en bucle. Máx. 15 s.';

  @override
  String get looperSetStartHint => 'Ve a una vista inicial y fija A.';

  @override
  String get looperSetEndHint => 'Ve a la siguiente vista y fija B.';

  @override
  String get looperIdenticalKeyframes =>
      'Todos los fotogramas clave son iguales. Mueve la vista o cambia un parámetro y vuelve a fijar B.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotogramas clave listos',
      one: '1 fotograma clave listo',
    );
    return '$_temp0. Previsualiza el bucle o expórtalo.';
  }

  @override
  String get looperSetA => 'Fijar A';

  @override
  String get looperSetB => 'Fijar B';

  @override
  String looperRandomizePoint(Object label) {
    return 'Aleatorizar $label';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'Fotograma clave $label: posición, zoom y parámetros aleatorizados. Previsualización detenida.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Fotograma clave $label sin cambios: no disponible, no válido o en sus límites.';
  }

  @override
  String get looperAddRandomPoint => 'Añadir punto aleatorio';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Los fotogramas clave aleatorios no están disponibles con ajustes de trayectoria activos.';

  @override
  String looperUpdatePoint(Object label) {
    return 'Actualizar $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'Añadir $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'Eliminar el fotograma clave $label';
  }

  @override
  String get looperDuration => 'Duración';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds s / máx. 15 s';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get looperPreview => 'Previsualizar';

  @override
  String get looperStop => 'Detener';

  @override
  String get looperExportGif => 'Exportar GIF';

  @override
  String get looperShareLoopTooLarge =>
      'El bucle era demasiado grande para el enlace.';

  @override
  String get looperExportSuccess => 'GIF en bucle exportado';

  @override
  String looperExportFailed(String error) {
    return 'Error al exportar el GIF en bucle: $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'GIF en bucle guardado. No se abrió compartir; comparte el archivo guardado manualmente.';

  @override
  String get shaderErrorTryAgain => 'Intentar de nuevo';

  @override
  String get shaderErrorGoBack => 'Volver';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return 'Registro ($filtered/$total)';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '1 entrada',
    );
    return 'Exportar registro ($_temp0)';
  }

  @override
  String get logCopyText => 'Copiar texto';

  @override
  String get logShareText => 'Compartir texto';

  @override
  String get logShareJson => 'Compartir JSON';

  @override
  String get logCopied => 'Registro copiado al portapapeles';

  @override
  String logShareFailed(String error) {
    return 'Error al compartir: $error';
  }

  @override
  String get logFilterTooltip => 'Filtrar nivel';

  @override
  String get logFilterAll => 'Todos';

  @override
  String get logFilterDebug => 'Depuración+';

  @override
  String get logFilterInfo => 'Información+';

  @override
  String get logFilterWarn => 'Advertencia+';

  @override
  String get logFilterError => 'Error';

  @override
  String get logNoEntries => 'Sin entradas de registro';

  @override
  String get logTooltipExport => 'Exportar';

  @override
  String get logTooltipClear => 'Limpiar';

  @override
  String get exportSimpleModeHint =>
      'Modo simple — elige un preajuste rápido, luego toca Guardar imagen o Guardar y compartir.';

  @override
  String get exportCustomizeModeHint =>
      'Personalización activada — todos los controles de exportación visibles.';

  @override
  String get exportButtonSimple => 'Simple';

  @override
  String get exportButtonCustomize => 'Personalizar';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy =>
      'Termina la operación actual y vuelve a abrir el enlace.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'El visor anterior no terminó de renderizar, así que no se abrió el enlace.';

  @override
  String get homeOpenLinkAnyway => 'Abrir enlace de todos modos';

  @override
  String homeUnknownFractalType(Object type) {
    return 'Tipo de fractal desconocido: $type';
  }

  @override
  String get homeFractalCountBadge => '1113 fractales';

  @override
  String get catalogAllFractals => 'Todos los fractales';

  @override
  String get catalogCategoriesScrollForward => 'Más categorías';

  @override
  String get catalogCategoriesScrollBack => 'Categorías anteriores';

  @override
  String get catalogFilterAll => 'Todos';

  @override
  String get catalogFilterSortOrder => 'Orden';

  @override
  String get catalogSortByCategory => 'Por categoría';

  @override
  String get catalogSortAlphabetical => 'Alfabético A-Z';

  @override
  String get catalogSortAlphabeticalShort => 'A-Z';

  @override
  String get catalogSwitchToList => 'Cambiar a vista de lista';

  @override
  String get catalogSwitchToMiniatures => 'Cambiar a miniaturas';

  @override
  String get catalogSwitchToGrid => 'Cambiar a vista de cuadrícula';

  @override
  String get catalogListView => 'Vista de lista';

  @override
  String get catalogGridView => 'Vista de cuadrícula';

  @override
  String get catalogFeatured => 'DESTACADOS';

  @override
  String get catalogFilterCategories => 'Categorías';

  @override
  String get catalogResults => 'Resultados';

  @override
  String get catalogCategories => 'Categorías';

  @override
  String get actionClearFilters => 'Limpiar filtros';

  @override
  String get historyCurrentLocation => 'AQUÍ';

  @override
  String get historySaveAsFavorite => 'Guardar como favorito';

  @override
  String get historyUnnamed => 'Sin nombre';

  @override
  String get historyRename => 'Renombrar';

  @override
  String get historyDelete => 'Eliminar';

  @override
  String get navBack => 'Atrás';

  @override
  String get navDockZoomOutTooltip => 'Alejar';

  @override
  String get navDockZoomInTooltip => 'Acercar';

  @override
  String get viewerSecondaryActionHint =>
      'Mantén pulsado o usa Mayús+Intro para abrir la acción secundaria.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'Mantén pulsado para abrir la acción secundaria.';

  @override
  String get viewerRandomizeShape => 'Forma aleatoria';

  @override
  String get viewerRandomizeColors => 'Colores aleatorios';

  @override
  String get viewerRandomizeHint =>
      'Toca para aleatorizar. Mantén pulsado para editar.';

  @override
  String get viewerDismissRandomHint => 'Ocultar consejo';

  @override
  String get tooltipFullscreen => 'Pantalla completa';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'Ajustar de $min a $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fractales',
      one: '1 fractal',
    );
    return 'Sección $name, $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fractales',
      one: '1 fractal',
    );
    return 'Filtro: $label, $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'Sección de controles $title';
  }

  @override
  String get tooltipReportFractal => 'Informar sobre el fractal';

  @override
  String get randomOptionsTitle => 'Opciones aleatorias';

  @override
  String get randomOptionsSubtitle =>
      'Cambia el fractal, sus parámetros o colores. Elige categorías.';

  @override
  String get randomCategoriesTitle => 'Categorías aleatorias';

  @override
  String get randomCategoriesSubtitle =>
      'Elige las categorías de fractales que puede usar Aleatorio.';

  @override
  String get randomCategoriesAll => 'Todas las categorías';

  @override
  String get randomCategoriesRequired =>
      'Mantén al menos una categoría seleccionada.';

  @override
  String get randomOptionsCatalogDescription =>
      'Cambia a otra entrada del catálogo.';

  @override
  String get randomOptionsParamsDescription =>
      'Quédate en este fractal y aleatoriza sus controles.';

  @override
  String get randomOptionsColors => 'Colores aleatorios';

  @override
  String get randomOptionsColorsDescription =>
      'Quédate en este fractal y elige otra paleta.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'Guarda, comparte o ajusta el render actual a tu dispositivo.';

  @override
  String get exportOptionsSubtitle => 'Guarda o comparte el render actual.';

  @override
  String get exportOptionsExportDescription =>
      'Elige la resolución y las opciones de fondo transparente.';

  @override
  String get exportOptionsLinkDescription =>
      'Copia un enlace que reproduce esta vista exacta.';

  @override
  String get exportOptionsImageDescription =>
      'Genera una imagen y envíala a las apps instaladas.';

  @override
  String get exportOptionsWallpaperDescription =>
      'Establece esta vista como fondo de la pantalla de inicio o de bloqueo.';

  @override
  String get kaleidoscopeOptionsTitle => 'Secciones del kaleidoscopio';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'Elige el número de simetrías y el comportamiento del espejo para esta vista.';

  @override
  String get kaleidoscopeWedgeCount => 'Número de sectores';

  @override
  String get kaleidoscopeMirrorWedges => 'Reflejar sectores';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'Refleja cada sector para lograr una simetría radial más nítida.';

  @override
  String get hudPalette => 'Paleta';

  @override
  String get hudKaleidoscope => 'Kaleidoscopio';

  @override
  String get hudRotation => 'Rotación';

  @override
  String get hudResetViewLabel => 'Restablecer vista';

  @override
  String get hudResetParamsLabel => 'Restablecer parámetros';

  @override
  String get hudRandomizeTooltip => 'Aleatorizar parámetros';

  @override
  String get hudSemanticKaleidoscopeSectors => 'Sectores del kaleidoscopio';

  @override
  String get hudSemanticKaleidoscopeRotation => 'Rotación del kaleidoscopio';

  @override
  String get paletteChoicesUnavailable =>
      'No hay paletas para elegir en este fractal.';

  @override
  String get paletteOffset => 'Desfase';

  @override
  String get settingsAccessibilitySubtitle =>
      'Alto contraste, movimiento reducido, objetivos grandes';

  @override
  String get settingsControlsSubtitle =>
      'Ajusta los gestos táctiles y las herramientas del visor';

  @override
  String get controlsDragSensitivity => 'Sensibilidad de arrastre';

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
  String get controlsDoubleTapZoom => 'Zoom con doble toque';

  @override
  String get controlsViewerToolbar => 'Herramientas del visor';

  @override
  String get controlsRestoreToolbar => 'Restaurar barra de herramientas';

  @override
  String get controlsRestoreToolbarConfirm =>
      '¿Mostrar las seis herramientas en su orden original?';

  @override
  String controlsMoveToolUp(String tool) {
    return 'Subir $tool';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'Bajar $tool';
  }

  @override
  String get settingsPaletteSubtitle => 'Personaliza las paletas de color';

  @override
  String get settingsFormulaLab => 'Laboratorio de fórmulas';

  @override
  String get settingsFormulaLabSubtitle =>
      'Escribe y previsualiza fórmulas FRM personalizadas';

  @override
  String get settingsDebugMode => 'Modo de depuración';

  @override
  String get settingsDebugModeSubtitle =>
      'Mostrar el botón para reportar fractales en el visor';

  @override
  String get ambientSound => 'Sonido ambiental';

  @override
  String get ambientSoundVolume => 'Volumen del sonido ambiental';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'Volumen del sonido ambiental: $percent %';
  }

  @override
  String get ambientSoundUnavailable =>
      'Sonido ambiental no disponible. Vuelve a activarlo para reintentar.';

  @override
  String get settingsExplorationReminder =>
      'Recordatorio de tiempo de exploración';

  @override
  String get settingsExplorationReminderInterval =>
      'Intervalo del recordatorio';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return 'Llevas $_temp0 explorando.';
  }

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String settingsVersion(Object version) {
    return 'Versión $version';
  }

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsThemeDarkDescription =>
      'Tema púrpura cósmico con fondo gris oscuro';

  @override
  String get settingsThemeOled => 'Negro OLED';

  @override
  String get settingsThemeOledDescription =>
      'Fondo negro puro para pantallas OLED';

  @override
  String get settingsThemeHighContrast => 'Alto contraste';

  @override
  String get settingsThemeHighContrastDescription =>
      'Contraste máximo para accesibilidad';

  @override
  String get exportResolutionScreen => 'Pantalla';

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
  String get exportResolutionInstagramStory =>
      'Historia de Instagram (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'Personalizada';

  @override
  String get settingsColorTheme => 'Tema de color';

  @override
  String get settingsColorThemeSubtitle =>
      'Elige un estilo de contraste y superficie.';

  @override
  String get settingsAboutBlurb =>
      'Exploración acelerada por GPU de 1113 fractales de producción, con zoom profundo y renderizado en tiempo real.';

  @override
  String get settingsSourceCode => 'Código fuente';

  @override
  String get settingsSourceCodeSubtitle => 'Ver Fractal Forge en GitHub';

  @override
  String get settingsSourceCodeOpenFailed =>
      'No se pudo abrir el código fuente.';

  @override
  String get settingsLicencesAndCredits => 'Licencias y créditos';

  @override
  String get settingsLicencesLoadFailed =>
      'No se pudieron cargar las licencias y los créditos. Inténtalo de nuevo.';

  @override
  String get frmFormulaFieldLabel => 'Fórmula FRM';

  @override
  String get frmRender => 'Renderizar';

  @override
  String get frmTapRenderToPreview => 'Toca Renderizar para previsualizar';

  @override
  String get frmSyntaxHelp =>
      'Admite + - * / ^, funciones (sqr, conj, exp, sin, …) y literales (re, im) con las variables pixel / z / c. El escape predeterminado es |z|² > 4; añade una línea como cabs2(z) <= 4 para definir el tuyo.';

  @override
  String get debugReportTitle => 'Informe de depuración de GPU';

  @override
  String debugReportSavedReport(Object path) {
    return 'Informe guardado: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'Captura guardada: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'Se copió el JSON de depuración de GPU al portapapeles. Pégalo en Telegram.';

  @override
  String fractalReportSaved(Object path) {
    return 'Informe guardado: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'No se pudo generar el informe: $error';
  }

  @override
  String get reportDialogTitle => 'Informar de un problema con el fractal';

  @override
  String get reportDialogSymptoms => 'Selecciona todo lo que corresponda';

  @override
  String get reportDialogSymptomsHint =>
      'El informe incluye la vista actual, los ajustes y los síntomas seleccionados.';

  @override
  String get reportDialogNotes => 'Notas';

  @override
  String get reportDialogNotesHint =>
      '¿Qué esperabas que ocurriera? ¿Qué pasó en realidad? (Opcional)';

  @override
  String get reportDialogCopyHint =>
      'Elige los síntomas y añade tus notas. Puedes copiar el informe para un asistente de programación con IA. No se envía nada automáticamente.';

  @override
  String get reportDialogPreview => 'Vista previa del informe';

  @override
  String get reportDialogCopiedText => 'Informe copiado';

  @override
  String get reportDialogAiInstructions =>
      'Investiga y corrige o mejora este fractal en Flutter Fractal Forge según las etiquetas y notas seleccionadas. Usa el enlace de reproducción y los parámetros y la vista capturados para reproducirlo. El estado del renderizador describe el motor seleccionado, no una medición de rendimiento. Identifica la causa, realiza un cambio acotado y verifícalo con pruebas y comprobaciones de renderizado pertinentes.';

  @override
  String get reportDialogPublish => 'Publicar en GitHub';

  @override
  String get reportDialogPublishHint =>
      'Pi Bolt recibe tu informe. La incidencia en GitHub será pública, incluidas tus notas y la configuración de la vista.';

  @override
  String get reportPublishing =>
      'Informe guardado en este dispositivo. Publicando en GitHub…';

  @override
  String get reportPublicationUnconfirmed =>
      'No se pudo confirmar la publicación en GitHub. El informe se guardó localmente.';

  @override
  String get reportDialogSave => 'Guardar informe';

  @override
  String get reportDialogCopyJsonTitle => 'Copiar el JSON del informe';

  @override
  String get reportDialogCopiedJson => 'Se copió el JSON del informe';

  @override
  String get reportGroupRendering => 'Imagen y rendimiento';

  @override
  String get reportGroupNavigation => 'Movimiento y zoom';

  @override
  String get reportGroupControls => 'Controles y ajustes';

  @override
  String get reportGroupCatalog => 'Catálogo, exportación y enlaces';

  @override
  String get reportTagFreezes => 'La app se congela';

  @override
  String get reportTagCrashes => 'La app se cierra sola';

  @override
  String get reportTagFlicker => 'La imagen parpadea';

  @override
  String get reportTagArtifacts => 'Aparecen líneas o bloques extraños';

  @override
  String get reportTagColors => 'Los colores se ven mal';

  @override
  String get reportTagRotationReversed => 'Gira en sentido contrario';

  @override
  String get reportTagPanReversed => 'Se desplaza en sentido contrario';

  @override
  String get reportTagZoomDrift => 'El zoom se desvía del punto elegido';

  @override
  String get reportTagUnresponsive => 'Los controles no responden';

  @override
  String get reportTagOverlap => 'Los botones se superponen';

  @override
  String get reportTagExportMismatch =>
      'La exportación difiere de la vista previa';

  @override
  String get reportTagLinkMismatch => 'El enlace compartido abre otra vista';

  @override
  String get reportTagLowPerformance => 'La imagen tarda en dibujarse';

  @override
  String get reportTagWeakDeepZoom => 'Se pierde detalle al ampliar mucho';

  @override
  String get reportTagNeedsDeepZoomImplementation => 'No hay zoom profundo';

  @override
  String get reportTagLowDetail => 'Faltan detalles finos';

  @override
  String get reportTagNoImage => 'No aparece nada';

  @override
  String get reportTagBadInitialView => 'La vista inicial se ve mal';

  @override
  String get reportTagBadDefaultParams => 'Los ajustes iniciales se ven mal';

  @override
  String get reportTagNeedsMoreControlParams => 'Falta un ajuste que necesito';

  @override
  String get reportTagRandomizeBreaks =>
      'La opción aleatoria estropea la imagen';

  @override
  String get reportTagRemoveCandidate => 'Sugiero quitar este fractal';

  @override
  String get reportTagBadThumbnail => 'La miniatura no coincide';

  @override
  String get reportTagWrongFractal => 'Se abre otro fractal';

  @override
  String get reportTagMissingShader => 'Falta el sombreador';

  @override
  String get reportTagOther => 'Otro problema';

  @override
  String get moduleZetaCriticalStrip => 'Franja crítica de la zeta de Riemann';

  @override
  String get zetaContours => 'Contornos de color';

  @override
  String get zetaPhaseOnly => 'Solo fase';

  @override
  String get zetaPhaseAndModulus => 'Fase + bandas de módulo';

  @override
  String get zetaGpuOnly =>
      'Esta gráfica de la zeta requiere su sombreador. Cambia al motor de renderizado GPU para verla; no hay sustituto para CPU.';

  @override
  String get zetaGuides => 'Guías de franja y ventana';

  @override
  String get moduleRecamanArcs => 'Sucesión de Recamán';

  @override
  String get moduleSacksSpiral => 'Espiral de Sacks';

  @override
  String get sacksMarks => 'Marcas';

  @override
  String get sacksPrimes => 'Primos';

  @override
  String get sacksPrimesAndSquares => 'Primos y cuadrados';

  @override
  String get moduleUlamSpiral => 'Espiral de Ulam';

  @override
  String get ulamStartValue => 'Valor central';

  @override
  String get ulamPattern => 'Patrón';

  @override
  String get ulamPrimes => 'Primos';

  @override
  String get ulamRandom => 'Aleatorio con densidad de primos';

  @override
  String get recamanTerms => 'Términos';

  @override
  String get recamanLineWidth => 'Grosor de línea (px)';

  @override
  String get recamanLayout => 'Disposición de arcos';

  @override
  String get recamanAlternating => 'Alternada';

  @override
  String get recamanAllAbove => 'Todos arriba';

  @override
  String get modulePerronTree => 'Besicovitch — Árbol de Perron (finito)';

  @override
  String get perronDepth => 'Profundidad de construcción';

  @override
  String get perronOverlap => 'Escala del núcleo';

  @override
  String get perronAngle => 'Rotación (grados)';

  @override
  String get perronGlow => 'Intensidad del resplandor';

  @override
  String get perronStyle => 'Estilo de renderizado';

  @override
  String get perronGeometric => 'Geométrico';

  @override
  String get perronLuminous => 'Luminoso';

  @override
  String get perronHue => 'Tono';

  @override
  String get perronGpuOnly =>
      'Esta visualización finita del árbol de Perron requiere el renderizador de sombreadores. El renderizado por CPU no está disponible; no se muestra una imagen sustituta.';

  @override
  String get recursiveSineSphereName => 'Esfera recursiva deformada por seno';

  @override
  String get recursiveSineSphereDepth => 'Profundidad de deformación';

  @override
  String get recursiveSineSphereStrength => 'Intensidad de deformación';

  @override
  String get recursiveSineSphereRadius => 'Radio de la esfera';

  @override
  String get recursiveSineSpherePhase => 'Fase (radianes)';

  @override
  String get recursiveSineSphereRaySteps => 'Límite de pasos del rayo';

  @override
  String get recursiveSineSphereAnimate => 'Animar fase';

  @override
  String get viewerFormulaDetails => 'Detalles de la fórmula';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. Mostrar fórmula y límites.';
  }

  @override
  String get viewerUndo => 'Deshacer';

  @override
  String get viewerRedo => 'Rehacer';

  @override
  String get viewerPlayCompact => 'Bucle';

  @override
  String get viewerEditCompact => 'Editar';

  @override
  String get viewerEditHint =>
      'Toca Editar para mezclar. Mantén pulsado Editar para abrir Controles.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get viewerEditHintOn => 'Sí';

  @override
  String get viewerEditHintOff => 'No';

  @override
  String get viewerColorCompact => 'Color';

  @override
  String get viewerMixCompact => 'Azar';

  @override
  String get viewerSaveCompact => 'Guardar';

  @override
  String get viewerEditTools => 'Editar fractal';

  @override
  String get viewerChooseColors =>
      'Elegir colores. Mantén pulsado para aleatorizar';

  @override
  String get viewerToolsCompact => 'Herram.';

  @override
  String get viewerMoreTools => 'Herramientas';

  @override
  String get viewerToolOptions => 'Opciones';

  @override
  String get viewerCopyLinkAction => 'Copiar enlace';

  @override
  String get viewerActionSectionSaveShare => 'Guardar y compartir';

  @override
  String get viewerActionSectionExploreAnimate => 'Explorar y animar';

  @override
  String get viewerActionSectionVisualEffects => 'Efectos visuales';

  @override
  String get viewerActionSectionViewReport => 'Vista e informes';

  @override
  String get viewerActionSettingsPalette => 'Ajustes de paleta';

  @override
  String get viewerActionSettingsExplore => 'Ajustes de exploración';

  @override
  String get viewerActionSettingsKaleidoscope => 'Ajustes de caleidoscopio';

  @override
  String get viewerActionSettingsFourier => 'Ajustes de Fourier';

  @override
  String get viewerActionSettingsText => 'Editar texto superpuesto';

  @override
  String get viewerActionSettingsCyclePalette => 'Siguiente paleta';

  @override
  String get viewerActionSettingsExploreCompact => 'Ajustar ruta';

  @override
  String get viewerActionSettingsPaletteCompact => 'Editar paleta';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'Otra paleta';

  @override
  String get viewerActionSettingsFourierCompact => 'Ajustar Fourier';

  @override
  String get viewerActionSettingsTextCompact => 'Editar texto';

  @override
  String get viewerActionSettingsTextCompactTitle => 'Texto';

  @override
  String get viewerActionSettingsReportCompact => 'Informar';

  @override
  String get viewerActionSettingsRandomCompact => 'Azar: opciones';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'Arcoíris';

  @override
  String paletteReliefName(String base, int number) {
    return 'Relieve $base $number';
  }

  @override
  String get paletteHueRed => 'Rojo';

  @override
  String get paletteHueOrange => 'Naranja';

  @override
  String get paletteHueYellow => 'Amarillo';

  @override
  String get paletteHueLime => 'Lima';

  @override
  String get paletteHueGreen => 'Verde';

  @override
  String get paletteHueTeal => 'Verde azulado';

  @override
  String get paletteHueCyan => 'Cian';

  @override
  String get paletteHueBlue => 'Azul';

  @override
  String get paletteHueViolet => 'Violeta';

  @override
  String get paletteHueMagenta => 'Magenta';

  @override
  String get paletteHuePink => 'Rosa';

  @override
  String get paletteCyclic => 'Cíclica';

  @override
  String get paletteNonCyclic => 'No cíclica';

  @override
  String get palettePreviewUnavailable =>
      'Vista previa de paleta no disponible';

  @override
  String get mathMilnorLimits =>
      'Inspirada; no es una esfera exótica. Sin escape en N no demuestra acotación; solo la órbita de 0, no el lugar completo de conexidad';

  @override
  String get mathTriangleUnion => 'Unión de triángulos trasladados';

  @override
  String get mathPerronLimits =>
      'Aproximación finita; no es un conjunto de área cero ni un movimiento continuo de aguja';

  @override
  String get mathImplicitSurface => 'Superficie implícita 3D';

  @override
  String get mathLevelSetIntersection => 'Intersección conservadora de nivel';

  @override
  String get mathSineSphereLimits =>
      'Esfera finita deformada por seno; no es un SDF ni un fractal infinito';

  @override
  String get mathDomainWarping =>
      'Inspirada en la deformación de dominio de Íñigo Quílez';

  @override
  String get mathNumberWalls => 'Muros numéricos';

  @override
  String get mathFiniteField => 'Campo finito';

  @override
  String get mathDiscreteField => 'Campo discreto';

  @override
  String get mathToeplitzDeterminants => 'Determinantes de Toeplitz exactos';

  @override
  String get mathWallSimilarity =>
      'La autosimilitud depende de la secuencia y del módulo';

  @override
  String get mathWallVariants => 'Variantes de secuencia de un muro numérico';

  @override
  String get mathComplexDynamics => 'Dinámica compleja';

  @override
  String get mathRootFinding => 'Búsqueda de raíces';

  @override
  String get mathGeometricConstructions => 'IFS y construcciones geométricas';

  @override
  String get mathMapsAndFlows => 'Mapas, flujos y atractores';

  @override
  String get mathTilings => 'Teselados, sustituciones y sistemas L';

  @override
  String get mathAutomata => 'Autómatas celulares y crecimiento';

  @override
  String get mathScientificFields =>
      'Campos, espectros y visualización científica';

  @override
  String get mathArtisticSystems => 'Sistemas procedurales y artísticos';

  @override
  String get mathUnclassified => 'Sin clasificar';

  @override
  String get mathReviewedRecurrence => 'Recurrencia revisada en código';

  @override
  String get mathNamedConfiguration => 'Configuración con nombre';

  @override
  String get mathUnverifiedIdentity => 'Identidad no verificada';

  @override
  String get mathFormulaNotReviewed => 'Fórmula no revisada';

  @override
  String get mathInspiredTiling => 'Visualización inspirada en teselados';

  @override
  String get mathInspiredPacking =>
      'Construcción inspirada en empaquetamientos';

  @override
  String get mathParameters => 'Configuración de parámetros';

  @override
  String get mathExponentFamily => 'Miembro de una familia de exponentes';

  @override
  String get mathColoringVariant => 'Variante de coloreado';

  @override
  String get mathMeasurementVariant => 'Variante de coloreado o medición';

  @override
  String get mathRelatedMethod => 'Método relacionado';

  @override
  String get mathDifferentRecurrence => 'Recurrencia diferente';

  @override
  String get mathParameterPlane => 'Plano de parámetros';

  @override
  String get mathDynamicalPlane => 'Plano dinámico';

  @override
  String get mathRootBasins => 'Cuencas de raíces';

  @override
  String get mathEscapeView => 'Vista de escape o acotación';

  @override
  String get mathSlice2d => 'Sección 2D';

  @override
  String get mathVolume3d => 'Volumen 3D';

  @override
  String get mathComplex => 'Complejo';

  @override
  String get mathReal => 'Real';

  @override
  String get mathQuaternion => 'Cuaternión';

  @override
  String get mathBicomplex => 'Bicomplejo';

  @override
  String get mathUnverified => 'No verificado';

  @override
  String get mathDiscrete => 'Discreto';

  @override
  String get mathView2d => 'Vista 2D';

  @override
  String get mathView3d => 'Vista 3D';

  @override
  String get mathReviewedConfiguration =>
      'Recurrencia revisada en código; configuración inicial con nombre';

  @override
  String get mathNumericalRegularization =>
      'Recurrencia revisada en código; puede tener regularización numérica';

  @override
  String get mathConvergenceCaution =>
      'Actualización revisada en código; el color no demuestra convergencia';

  @override
  String get mathUnboundUpdate =>
      'Actualización efectiva no verificada: la relajación no está vinculada';

  @override
  String get mathTilingLimits =>
      'Inspirado en teselados; sustitución exacta no verificada';

  @override
  String get mathPackingLimits =>
      'Inspirado en empaquetamientos; tangencia canónica no verificada';

  @override
  String get mathInspiredRule => 'Visualización procedural inspirada en reglas';

  @override
  String get mathRuleView => 'Vista procedural de reglas';

  @override
  String get mathRuleVisualization => 'Visualización procedural de reglas';

  @override
  String get mathNearestRoot => 'Coloreado según la raíz más cercana';

  @override
  String get mathInitialConditions =>
      'Escape o acotación de condiciones iniciales, no densidad de órbitas';

  @override
  String get mathTimeSlice =>
      'Sección 2D variable en el tiempo de un estado 4D';

  @override
  String get mathEscapeTime => 'Tiempo de escape';

  @override
  String get mathOrbitTrap => 'Coloreado por trampas orbitales';

  @override
  String get mathHouseholder => 'Corrección de Householder';

  @override
  String get mathNoRelationship => 'Sin relación verificada';

  @override
  String get mathJuliaParameters =>
      'Configuración de parámetros de Julia cuadrática';

  @override
  String get mathExponentLimits =>
      'Miembro de una familia de exponentes; no necesariamente polinómico';

  @override
  String get mathPhoenixMemory =>
      'Recurrencia diferente: término de memoria, no coloreado de Julia';

  @override
  String get mathMandelbrotColoring =>
      'Variante de coloreado o medición de Mandelbrot cuadrático';

  @override
  String get mathConjugatePower =>
      'Recurrencia diferente: conjugación antes de elevar a la potencia';

  @override
  String get mathAbsolutePower =>
      'Recurrencia diferente: valor absoluto por componente antes de elevar';

  @override
  String get mathProceduralRule =>
      'Configuración de reglas; visualización procedural, no evolución celular verificada';

  @override
  String get mathRootMethods =>
      'Métodos relacionados de búsqueda de raíces; no son alias';

  @override
  String get mathAperiodicTilings =>
      'Teselados aperiódicos relacionados; no son alias';

  @override
  String get mathInversiveConstructions =>
      'Construcciones inversivas relacionadas de distinta dimensión; sección o proyección no verificada';

  @override
  String get mathAlgebraDimension =>
      'El álgebra subyacente es distinta de la dimensión representada';

  @override
  String get mathDifferentAlgebra =>
      'Método relacionado en otra álgebra; no es un alias complejo';

  @override
  String get mathUnverifiedFormula =>
      'Fórmula no verificada: este renderizador no se ha revisado matemáticamente';

  @override
  String get mathPerformance => 'Fractales de interpretación en vivo';

  @override
  String get mathProjectionXZ => 'Órbita 3D finita proyectada sobre x-z';

  @override
  String get mathProjectionOblique =>
      'Órbita 3D finita proyectada sobre un plano oblicuo ortonormal';

  @override
  String get mathFixedStep => 'Trayectoria RK4 de paso fijo';

  @override
  String get mathTrajectoryLimits =>
      'Aproximación numérica finita (se guardan la semilla, el paso, las iteraciones descartadas y la cantidad de muestras). Las vistas anteriores conservan el retrato previo';

  @override
  String get mathNumberTheory => 'Teoría de números';

  @override
  String get mathDomainColoring => 'Coloreado del dominio';

  @override
  String get mathBorwein =>
      'Serie eta acelerada por el método de Borwein con ecuación funcional';

  @override
  String get mathZetaLimits =>
      'Cálculo numérico de ζ para −10 ≤ Re(s) ≤ 10 y |Im(s)| ≤ 50. Los colores se juntan en los ceros. Los ceros triviales están en los enteros pares negativos del eje real. Los ceros no triviales que se muestran en Re(s) = ½ ilustran la hipótesis de Riemann sin demostrarla.';

  @override
  String get mathSquareGrid => 'Cuadrícula';

  @override
  String get mathAntWalk => 'Recorrido multicolor exacto de la hormiga';

  @override
  String get mathAntLimits => 'Recorrido finito en una cuadrícula acotada';

  @override
  String get mathAntRules =>
      'Variantes de las reglas de giro de una misma hormiga';

  @override
  String get mathIntegers => 'Enteros';

  @override
  String get mathSquareSpiral => 'Espiral cuadrada de números enteros';

  @override
  String get mathUlam => 'Espiral de números primos de Ulam';

  @override
  String get mathUlamLimits =>
      'Distribución de primos en una espiral cuadrada finita, sin autosimilitud fractal';

  @override
  String get mathArchimedeanSpiral =>
      'Espiral de Arquímedes de números enteros';

  @override
  String get mathSacks => 'Espiral numérica de Sacks';

  @override
  String get mathSacksLimits =>
      'Distribución de primos en una espiral finita, sin autosimilitud fractal';

  @override
  String get mathNumberLine => 'Semicírculos sobre la recta numérica';

  @override
  String get mathRecaman => 'Diagrama de arcos de OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'Diagrama finito de una sucesión de enteros, sin autosimilitud fractal';

  @override
  String mathStartingName(String name) {
    return 'Configuración inicial: $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation; solo la órbita finita de 0';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, con reflexión para Re(s) < ½. El tono indica arg ζ(s) y las bandas opcionales muestran log|ζ(s)|. La guía brillante marca Re(s) = ½ y las tenues marcan Re(s) = 0 y 1.';
  }

  @override
  String get mathLatticeLimits =>
      '256 sitios en un anillo, hasta 160 generaciones. Cada sitio usa ambos vecinos de la fila anterior.';

  @override
  String mathAntRule(String turn) {
    return 'Gira según $turn, cambia el color a (k + 1) mod la longitud de la regla y avanza una celda';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation; k = 1 en el centro. Sigue hacia la derecha, arriba, izquierda y abajo en anillos cuadrados cada vez mayores. La división por tentativa determina con exactitud la primalidad en los anillos 0–500.';
  }

  @override
  String get mathSacksRule =>
      'n con radio √n y ángulo 2π√n; los cuadrados se sitúan en el semieje x positivo';

  @override
  String get mathRecamanRule =>
      'a(0) = 0; a(n) = a(n−1) − n si el resultado es positivo y no se ha usado. En otro caso, a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations; aproximación finita mediante RK4 desde $seed, dt=$step, iteraciones descartadas=$burnIn, muestras=$samples; proyección=$projection; las vistas guardadas anteriores conservan el retrato de condiciones iniciales';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation; potencia real con rama seleccionada (atan); $initial; radio mínimo 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation; variante de mapa racional, no iteración inversa; $initial; radio mínimo 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation; polinomio de grado entero; $initial; radio mínimo 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation; Tricorn cuadrático';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation; miembro de una familia de potencias';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation; miembro de una familia de potencias; potencia real con rama seleccionada';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation; el modo de trampa orbital $mode cambia la medición o el coloreado, no la recurrencia';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation; componentes trascendentes limitados a +/-20; logaritmo y división protegidos';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation; componentes de entrada limitados a +/-12; logaritmo y división protegidos';
  }

  @override
  String mathLifeRule(String rule) {
    return 'Regla tipo Life $rule; visualización procedural de reglas, no evolución celular verificada';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation; división regularizada; el color no demuestra convergencia';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'Fórmula efectiva no verificada del shader $equation; la relajación no está vinculada';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation; división regularizada';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; Radianes. Desde (0.1, 0), se omiten 50 pasos. El color de cada píxel indica la distancia al punto más cercano de la órbita restante, no el número de visitas.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations; estado inicial = 4*pixel; vista de escape o acotación';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation; cuaternión; $initial';
  }

  @override
  String get mathStartingConfiguration => 'Configuración inicial';

  @override
  String get mathCurrentRule => 'Regla / fórmula actual';

  @override
  String get mathFibonacciStatus =>
      'Sección inicial 2D de C², no invariante. Oscuro: sin escape en N, no demuestra acotación. Las comparaciones flotantes no son pruebas.';

  @override
  String get moduleUniformSpanningTree => 'Árbol de expansión uniforme';

  @override
  String get treeDescription =>
      'Caminatas de Wilson con borrado de bucles en una cuadrícula finita. Los vértices del borde solo se conectan con vecinos dentro de la cuadrícula. Toca un vértice para ver su ruta a la raíz. Reinicia para avanzar paso a paso.';

  @override
  String get treeSide => 'Lado de la cuadrícula';

  @override
  String get treeRoot => 'Raíz';

  @override
  String get treeTopLeft => 'Superior izquierda';

  @override
  String get treeTopRight => 'Superior derecha';

  @override
  String get treeBottomLeft => 'Inferior izquierda';

  @override
  String get treeBottomRight => 'Inferior derecha';

  @override
  String get treeCenter => 'Centro';

  @override
  String get treeSeed => 'Semilla';

  @override
  String get treeBudget => 'Límite de la caminata (pasos)';

  @override
  String get treeReset => 'Reiniciar caminata';

  @override
  String get treeFinish => 'Completar caminata';

  @override
  String get treeStep => 'Avanzar';

  @override
  String treeStatus(int vertex, int root) {
    return 'Vértice $vertex · Raíz $root';
  }

  @override
  String treeWalking(int step) {
    return 'Paso $step de la caminata';
  }

  @override
  String get treeCapped =>
      'Límite de pasos alcanzado. Aumenta el límite o cambia la semilla.';

  @override
  String get moduleSleTrace => 'Traza de Schramm–Loewner (SLE)';

  @override
  String get sleDescription =>
      'Explora una aproximación finita de la SLE cordal en el semiplano superior. Un movimiento browniano con semilla y varianza κt desplaza la hendidura. La dimensión teórica describe la curva límite.';

  @override
  String get sleKappa => 'Difusividad κ';

  @override
  String get sleSteps => 'Pasos';

  @override
  String get sleMillis => 'Paso temporal (× 0,001)';

  @override
  String get sleSeed => 'Semilla';

  @override
  String get sleReseed => 'Cambiar semilla';

  @override
  String sleSettings(int seed, int steps) {
    return 'Semilla $seed · $steps pasos';
  }

  @override
  String sleTheory(String dimension) {
    return 'Dimensión teórica 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'Cúmulos aleatorios de FK';

  @override
  String get fkDescription =>
      'Los colores agrupan sitios conectados. El dorado traza el lazo de interfaz más largo. El marco exterior une los sitios del borde cuando se conectan. Con q = 1, los enlaces se abren de forma independiente con probabilidad p. Con q mayor, los 12 barridos de actualización pueden terminar antes de alcanzar el equilibrio.';

  @override
  String get fkSize => 'Sitios por lado';

  @override
  String get fkP => 'Parámetro de enlace p';

  @override
  String get fkQ => 'Peso de los cúmulos q';

  @override
  String get fkSeed => 'Semilla';

  @override
  String get fkWired => 'Conectar sitios del borde';

  @override
  String get fkFreeLabel => 'Libre';

  @override
  String get fkWiredLabel => 'Conectado';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'cúmulos',
      one: 'cúmulo',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => 'Medida autosimilar';

  @override
  String get measureDescription =>
      'Compara cómo distribuyen la masa las funciones ponderadas fᵢ(x) = rᵢx + tᵢ. Las barras muestran los intervalos envolventes y la franja muestra un histograma finito. La fórmula usa las probabilidades de las composiciones distintas y da una estimación, incluso si hay solapamiento.';

  @override
  String measureRate(int index) {
    return 'Razón $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return 'Traslación $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return 'Peso $index';
  }

  @override
  String measureDimension(String value) {
    return 'Dimensión aproximada · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => 'Se agruparon las funciones coincidentes';

  @override
  String get measureRebuild => 'Reconstruir';

  @override
  String get modulePoissonVoronoiCrossing => 'Cruce de Poisson–Voronoi';

  @override
  String get vorDescription =>
      'Aumenta p para ocupar más celdas sin cambiar sus marcas. Los colores agrupan celdas con aristas comunes. El dorado señala un cruce. Esta aproximación finita de Poisson usa hasta 180 sitios del cuadrado y omite los exteriores.';

  @override
  String get vorProbability => 'Probabilidad de ocupación p';

  @override
  String get vorSeed => 'Semilla';

  @override
  String get vorBudget => 'Límite de búsqueda (celdas)';

  @override
  String get vorFound => 'Cruce encontrado';

  @override
  String get vorAbsent => 'No hay cruce en esta ventana finita';

  @override
  String get vorCapped => 'Se alcanzó el límite de búsqueda';

  @override
  String get mathProjectionCamera => 'Órbita 3D giratoria';

  @override
  String get moduleLorenz3D => 'Atractor de Lorenz (3D)';

  @override
  String get moduleRossler3D => 'Atractor de Rössler (3D)';

  @override
  String get moduleHenonRecurrence => 'Recurrencia de Hénon';

  @override
  String get henonRecurrenceRate => 'Recurrencia';

  @override
  String get mathHenonRecurrence =>
      'Compara 256 puntos tras 100 pasos desde el origen. Una celda iluminada indica dos visitas cuya distancia no supera el umbral.';

  @override
  String get moduleDoubleDimer => 'Bucles de dímeros dobles';

  @override
  String get dimerDescription =>
      'Compara dos emparejamientos perfectos independientes en una cuadrícula finita. Las aristas compartidas aparecen una vez en gris. El color de los demás bucles indica su nivel de anidamiento. Este modelo finito no representa el límite de escala del semiplano.';

  @override
  String get dimerLayer => 'Capa';

  @override
  String get dimerGrid => 'Tamaño de cuadrícula';

  @override
  String get dimerSeed => 'Semilla';

  @override
  String get dimerBudget => 'Límite de conteo (estados)';

  @override
  String get dimerOverlay => 'Superposición';

  @override
  String get dimerA => 'Emparejamiento A';

  @override
  String get dimerB => 'Emparejamiento B';

  @override
  String get dimerLoops => 'Solo bucles';

  @override
  String get dimerCapped =>
      'Sin muestra: se alcanzó el límite de conteo. Aumenta el límite o reduce la cuadrícula.';

  @override
  String get moduleEpicycles => 'Epiciclos';

  @override
  String get epicyclesPath => 'Trayectoria';

  @override
  String get epicyclesStar => 'Estrella';

  @override
  String get epicyclesSquare => 'Cuadrado';

  @override
  String get epicyclesKoch => 'Copo de Koch';

  @override
  String get epicyclesHilbert => 'Bucle de Hilbert';

  @override
  String get epicyclesCustom => 'Trayectoria personalizada';

  @override
  String get epicyclesTerms => 'Términos';

  @override
  String get epicyclesSpeed => 'Velocidad';

  @override
  String get epicyclesShowCircles => 'Mostrar círculos';

  @override
  String get epicyclesShowTrace => 'Mostrar trazo';

  @override
  String get epicyclesWave => 'Círculo y onda';

  @override
  String get epicyclesDrawing => 'Dibujar con círculos';

  @override
  String get epicyclesDraw => 'Dibujar';

  @override
  String get epicyclesTime => 'Tiempo';

  @override
  String get epicyclesReadyToDraw =>
      'Dibuja un solo trazo en el gráfico. Se cerrará al soltar.';

  @override
  String get epicyclesShortStroke =>
      'Dibuja un trazo más largo (al menos 8 puntos). Se conservó la trayectoria anterior.';

  @override
  String get epicyclesEmptyStroke =>
      'Dibuja un trazo que recorra el gráfico. Se conservó la trayectoria anterior.';

  @override
  String get epicyclesUnavailable =>
      'No se pudo cargar Epiciclos. Vuelve a abrir el módulo para intentarlo de nuevo.';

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
      other: '$count círculos',
      one: '1 círculo',
    );
    return 'Epiciclos: $path, $_temp0, error del $errorString% respecto al tamaño de la trayectoria.';
  }

  @override
  String get epicyclesWaveValue =>
      'Círculo y onda: la altura del punto giratorio traza una onda senoidal.';

  @override
  String get param4DSlice => 'Corte 4D';

  @override
  String get moduleTesseract => 'Teseracto';

  @override
  String get tesseractView => 'Vista 4D';

  @override
  String get tesseractWireframe => 'Aristas del teseracto';

  @override
  String get tesseractHypersphere => 'Corte de la hiperesfera';

  @override
  String get tesseractSlicePosition => 'Posición del corte (w)';

  @override
  String tesseractAngle(String plane) {
    return 'Rotación $plane';
  }

  @override
  String get tesseractProjectionDistance => 'Distancia de proyección (w)';

  @override
  String tesseractAxis(String axis) {
    return 'Eje $axis';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return 'Rotación: $angles.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Corte en w = $wString: vacío. Mueve w entre −1 y 1 para ver un corte.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Corte en w = $wString: un punto.';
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

    return 'Corte en w = $wString: una bola de radio $radiusString.';
  }

  @override
  String get tesseractLoading => 'Cargando geometría 4D…';

  @override
  String get tesseractUnavailable =>
      'No se pudo cargar la geometría 4D. Reinicia la aplicación o recarga la página para volver a intentarlo.';

  @override
  String get coastlineMeasure => 'Medir';

  @override
  String get coastlineTitle => 'Regla costera';

  @override
  String get coastlineShape => 'Figura de referencia';

  @override
  String get coastlineSnowflake => 'Copo de Koch';

  @override
  String get coastlineOpenCurve => 'Curva de Koch abierta';

  @override
  String get coastlineReference =>
      'Pasos del compás sobre la curva de referencia. La unidad de longitud es un lado base.';

  @override
  String get coastlineRuler => 'Longitud de la regla';

  @override
  String coastlineRulerValue(String ruler) {
    return 'Longitud de la regla: $ruler';
  }

  @override
  String get coastlineLength => 'Longitud medida';

  @override
  String coastlineLengthValue(String length) {
    return 'Longitud medida: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'Dimensión estimada: $estimate. Conocida: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'Profundidad $depth · Rango de la regla: de $small a $large';
  }

  @override
  String get coastlineChart => 'Ajuste log-log · Dimensión = 1 − pendiente';

  @override
  String get coastlineLogRuler => 'ln(longitud de la regla)';

  @override
  String get coastlineLogLength => 'ln(longitud medida)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'Longitud de la regla $ruler; longitud medida $length.';
  }

  @override
  String get coastlineLoading => 'Midiendo la curva de referencia…';

  @override
  String get coastlineUnavailable =>
      'No se pudo cargar la medición. Cierra y vuelve a abrir Medir para reintentar. Si el problema persiste, recarga la aplicación.';

  @override
  String get startupLoading => 'Cargando...';

  @override
  String get startupFailed => 'Error de inicio';

  @override
  String get startupRecovery =>
      'La aplicación no pudo terminar de cargarse. Vuelve a intentarlo o inicia con SAFE_MODE=1 para el diagnóstico.';

  @override
  String get safeModeBanner =>
      'MODO SEGURO: renderizado con sombreadores desactivado para diagnosticar fallos del dispositivo.';

  @override
  String get catalogListPreviewApproximate => 'Vista previa aproximada';

  @override
  String get gaussianQuaternionSlice => 'Sección de cuaterniones';

  @override
  String gaussianStepValue(int limit) {
    return 'Paso máximo al cuadrado: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'Semilla aleatoria: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'Tiempo: $percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'Esquema de color $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'Fundido de la unión · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'Preajuste de exportación $name, $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'Preajuste de exportación $name, $details, seleccionado';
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
      'La interfaz de exportación de vídeo es provisional. Pulsa Exportar para usar las opciones predeterminadas.';

  @override
  String shareFractalCaption(String name) {
    return '$name en Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog =>
      'Registro de diagnóstico de Flutter Fractal Forge';

  @override
  String get failureRetry => 'Vuelve a intentarlo.';

  @override
  String get failureStorage =>
      'Comprueba el espacio libre y los permisos de escritura y vuelve a intentarlo.';

  @override
  String get failureDirectory =>
      'No se pudo abrir la carpeta de destino. Comprueba los permisos y vuelve a intentarlo.';

  @override
  String get failureUnsupported =>
      'Esta operación no está disponible en esta plataforma.';

  @override
  String get failureSize =>
      'Elige un tamaño de imagen menor y vuelve a intentarlo.';

  @override
  String get failureBusy =>
      'Espera a que termine la exportación actual y vuelve a intentarlo.';

  @override
  String get batchRestoreFailed =>
      'No se pudo restaurar la vista original. Vuelve a abrir el fractal.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'Exportando $index/$total: $name';
  }

  @override
  String get batchBuildingSheet => 'Creando hoja de contactos…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'Cancelado tras $count/$total';
  }

  @override
  String batchExportLocation(String path) {
    return 'Guardado en: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'Hoja de contacto: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'No se pudo aplicar el fondo: $error La copia se guardó solo en la carpeta de la aplicación.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'Se esperaba sintaxis FRM válida en el carácter $position. Consulta el ejemplo de abajo.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'Variable desconocida: $name';
  }

  @override
  String get frmEvaluationFailed =>
      'No se pudo evaluar la fórmula. Comprueba las variables y las operaciones.';

  @override
  String get cpuFallbackTitle => 'Renderizador estable activo';

  @override
  String get trajectoryRenderFailed =>
      'No se pudo renderizar la trayectoria. Restablece la vista o prueba con otro fractal.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'Comprobación de CPU: correcta, proporción=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'Comprobación de CPU: advertencia, proporción=$ratio';
  }

  @override
  String get cpuRenderFailed =>
      'Falló el renderizado con la CPU. Prueba con otro fractal.';

  @override
  String get cpuHighResolution => 'Alta resolución ✦';

  @override
  String get rendererHighPrecision => 'Alta precisión (CPU)';

  @override
  String get rendererFiniteTrajectory => 'Trayectoria RK4 finita';

  @override
  String get rendererPrecisionPending => 'Precisión pendiente';

  @override
  String get rendererDeepPreview => 'Vista previa de zoom profundo con GPU';

  @override
  String get rendererCpuPrecision => 'Precisión de CPU';

  @override
  String get fourierSpatialView => 'Vista espacial';

  @override
  String get fourierMagnitude => 'Magnitud de Fourier';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees grados',
      one: '1 grado',
    );
    return 'Eje dominante de energía de Fourier: $orientation a $_temp0';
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
    return 'Espectro de Fourier: potencia de baja frecuencia $low por ciento, potencia de frecuencia media $mid por ciento, potencia de alta frecuencia $high por ciento. $axis; entropía espectral $entropy, planitud espectral $flatness, anisotropía $anisotropy, flujo espectral $flux. Análisis numérico finito del campo base de la vista actual.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'El espectro no está disponible para el fotograma actual. Se muestra el último resultado disponible. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'Profundidad de recursión: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'Cuadrícula de base 3: $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied celdas ocupadas',
      one: '1 celda ocupada',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total celdas totales',
      one: '1 celda total',
    );
    return '$name, $_temp0, $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'Norma de Fourier restringida estimada: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'Energía máxima retenida estimada: $value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'Fuga mínima estimada: $value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Cota de Hilbert–Schmidt: $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations iteraciones',
      one: '1 iteración',
    );
    return 'Residuo de convergencia: $value, después de $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'Error de sombreador';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'Intento $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'No se pudo compilar el sombreador. Es posible que este fractal no sea compatible con tu dispositivo.';

  @override
  String get shaderMissing =>
      'No se encontró el archivo del sombreador. Vuelve a instalar la aplicación.';

  @override
  String get shaderMemory =>
      'No hay suficiente memoria en la GPU. Prueba a cerrar otras aplicaciones.';

  @override
  String get shaderUnsupported =>
      'La GPU no cumple los requisitos del sombreador de este fractal.';

  @override
  String get shaderCompilationTip =>
      'Es posible que el sombreador de este fractal no sea compatible con tu GPU. Prueba con un fractal más sencillo.';

  @override
  String get shaderMissingTip =>
      'Parece que falta el archivo del sombreador. Volver a instalar la aplicación podría resolver el problema.';

  @override
  String get shaderMemoryTip =>
      'Cierra otras aplicaciones para liberar memoria de la GPU y vuelve a intentarlo.';

  @override
  String get shaderUnsupportedTip =>
      'Es posible que la GPU del dispositivo no admita las funciones que requiere este fractal.';

  @override
  String get shaderRestartTip =>
      'Si el problema persiste, reinicia la aplicación o el dispositivo.';

  @override
  String get errorShowDetails => 'Mostrar detalles';

  @override
  String get errorHideDetails => 'Ocultar detalles';

  @override
  String get errorStackTrace => 'Traza de la pila';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas más',
      one: '1 línea más',
    );
    return '$trace\n... y $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'No se pudo compilar o cargar el sombreador. Prueba con otro fractal o reinicia la aplicación.';

  @override
  String get errorNetworkTitle => 'Error de conexión';

  @override
  String get errorNetworkRecovery =>
      'No se pudo conectar. Comprueba tu conexión a internet.';

  @override
  String get errorCriticalTitle => 'Algo salió mal';

  @override
  String get errorCriticalRecovery =>
      'Se produjo un error inesperado. Reinicia la aplicación.';

  @override
  String get errorGenericTitle => 'Se produjo un error';

  @override
  String get errorGenericRecovery => 'Algo salió mal. Vuelve a intentarlo.';

  @override
  String get errorShaderPermanent => 'No se pudo cargar el sombreador';

  @override
  String get errorShaderIncompatible =>
      'Este fractal no es compatible con tu dispositivo. Prueba con otro fractal.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'No se pudo compilar el sombreador. Intento $attempt de $total.';
  }

  @override
  String get errorSwitchFractal => 'Cambiar de fractal';

  @override
  String get shaderLabTitle => 'Laboratorio de sombreadores';

  @override
  String get shaderLabFailed => 'Error al cargar FragmentProgram';

  @override
  String get shaderLabLoading => 'FragmentProgram: cargando…';

  @override
  String get shaderLabLoaded => 'FragmentProgram: cargado';

  @override
  String get shaderLabRun => 'Ejecutar prueba';

  @override
  String get shaderLabRunning => 'En curso…';

  @override
  String get shaderLabSolid => '1) Color uniforme (Container)';

  @override
  String get shaderLabGradient => '2) LinearGradient integrado';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title  (proporción oscura: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'Cargando sombreador…';

  @override
  String viewerFourierHint(String action) {
    return 'Muestra el fractal actual en los dominios espacial y de frecuencia. $action';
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
    return '$value ($percent %)';
  }

  @override
  String exportTooLarge(int width, int height, int limit) {
    return 'La exportación es demasiado grande: $width×$height supera el límite de $limit píxeles. Elige un tamaño menor.';
  }

  @override
  String get performanceTitle => 'RENDIMIENTO';

  @override
  String get performanceShort => 'REND.';

  @override
  String get performanceUnavailable => 'No disponible';

  @override
  String get performanceBuild => 'CREACIÓN';

  @override
  String get performanceRaster => 'RÁSTER';

  @override
  String get performanceTotal => 'TOTAL';

  @override
  String get performanceLong => 'LARGOS';

  @override
  String get performanceMemory => 'MEMORIA';

  @override
  String get performanceExcellent => 'EXCELENTE';

  @override
  String get performanceGood => 'BUENO';

  @override
  String get performanceFair => 'REGULAR';

  @override
  String get performancePoor => 'BAJO';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se detectaron $count compilaciones de sombreadores',
      one: 'Se detectó 1 compilación de sombreador',
    );
    return '$_temp0';
  }
}
