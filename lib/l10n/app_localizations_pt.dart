// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Milnor — Órbita inspirada em Brieskorn';

  @override
  String get milnorGpuOnly =>
      'Esta órbita inspirada no modelo original requer o renderizador de shaders. Não há suporte à visualização por CPU nem exibição de uma imagem substituta.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'Zoom máximo para este fractal';

  @override
  String get catalogOption3Fold => 'Simetria de ordem 3';

  @override
  String get catalogOption6Fold => 'Simetria de ordem 6';

  @override
  String get catalogOptionBilateral => 'Bilateral';

  @override
  String get catalogOptionBlueYellowOpponent => 'Oponência azul-amarelo';

  @override
  String get catalogOptionClassicBubbles => 'Bolhas clássicas';

  @override
  String get catalogOptionCrystalline => 'Cristalina';

  @override
  String get catalogOptionCube => 'Cubo';

  @override
  String get catalogOptionCubicVoids => 'Vazios cúbicos';

  @override
  String get catalogOptionCubicZZz => 'Cúbica z(zz)';

  @override
  String get catalogOptionCubicZzZ => 'Cúbica (zz)z';

  @override
  String get catalogOptionCustom => 'Personalizado';

  @override
  String get catalogOptionDensity => 'Densidade';

  @override
  String get catalogOptionHighContrastMono => 'Monocromático de alto contraste';

  @override
  String get catalogOptionHorseshoe => 'Ferradura';

  @override
  String get catalogOptionLazySusan => 'Bandeja giratória';

  @override
  String get catalogParamRateSequence => 'Sequência de taxas';

  @override
  String get catalogParamRateC => 'Taxa C';

  @override
  String get lyapunovGpuOnly =>
      'Esta sequência de Lyapunov não está disponível na CPU. Mude para a GPU.';

  @override
  String get lazySusanGpuOnly =>
      'A bandeja giratória requer a GPU. Mude para a GPU ou escolha outra variação.';

  @override
  String get catalogOptionHydrogenBlue => 'Azul de hidrogênio';

  @override
  String get catalogOptionLinear => 'Linear';

  @override
  String get catalogOptionMagmaCore => 'Núcleo de magma';

  @override
  String get catalogOptionNone => 'Nenhum';

  @override
  String get catalogOptionOctahedron => 'Octaedro';

  @override
  String get catalogOptionOrganic => 'Orgânica';

  @override
  String get catalogOptionPearlDrift => 'Pérolas à deriva';

  @override
  String get catalogOptionQuadratic => 'Quadrática';

  @override
  String get catalogOptionQuadraticJulia => 'Julia quadrático';

  @override
  String get catalogOptionSinusoidal => 'Senoidal';

  @override
  String get catalogOptionSpectral => 'Espectral';

  @override
  String get catalogOptionSphere => 'Esfera';

  @override
  String get catalogOptionSpherical => 'Esférica';

  @override
  String get catalogOptionSpiral => 'Espiral';

  @override
  String get catalogOptionSwirl => 'Turbilhão';

  @override
  String get catalogOptionTetrahedral => 'Tetraédrica';

  @override
  String get catalogOptionTorus => 'Toro';

  @override
  String get catalogOptionViridisDepth => 'Profundidade Viridis';

  @override
  String get catalogOptionWarmCoolRelief => 'Relevo em tons quentes e frios';

  @override
  String get catalogParamAImag => 'a (imag.)';

  @override
  String get catalogParamAReal => 'a (real)';

  @override
  String get catalogParamAdvection => 'Advecção';

  @override
  String get catalogParamAffineScale => 'Escala afim';

  @override
  String get catalogParamAffineWeight => 'Peso afim';

  @override
  String get catalogParamAlpha => 'Alfa';

  @override
  String get catalogParamAlphaWeight => 'Peso de alfa';

  @override
  String get catalogParamAngularRepeats => 'Repetições angulares';

  @override
  String get catalogParamArchesPerSpan => 'Arcos por vão';

  @override
  String get catalogParamAutomatonMode => 'Modo do autômato';

  @override
  String get catalogParamBImag => 'b (imag.)';

  @override
  String get catalogParamBReal => 'b (real)';

  @override
  String get catalogParamBarThickness => 'Espessura da barra';

  @override
  String get catalogParamBaseFrequency => 'Frequência base';

  @override
  String get catalogParamBasinCount => 'Número de bacias';

  @override
  String get catalogParamBetaWeight => 'Peso de beta';

  @override
  String get catalogParamBirthMask => 'Máscara de nascimento';

  @override
  String get catalogParamBranchAngle => 'Ângulo dos ramos';

  @override
  String get catalogParamBranchDensity => 'Densidade dos ramos';

  @override
  String get catalogParamBranchPoint => 'Ponto de ramificação';

  @override
  String get catalogParamBranchRatio => 'Razão dos ramos';

  @override
  String get catalogParamBranchScale => 'Escala dos ramos';

  @override
  String get catalogParamBranchSpread => 'Abertura dos ramos';

  @override
  String get catalogParamBulbPower => 'Potência do bulbo';

  @override
  String get catalogParamC2Imag => 'C2 imag.';

  @override
  String get catalogParamC2Real => 'C2 real';

  @override
  String get catalogParamCImag => 'C imag.';

  @override
  String get catalogParamCImagLabel => 'Parte imaginária de C';

  @override
  String get catalogParamCReal => 'Parte real de C';

  @override
  String get catalogParamCRealLabel => 'C real';

  @override
  String get catalogParamCanopySpread => 'Abertura da copa';

  @override
  String get catalogParamCellJitter => 'Variação aleatória das células';

  @override
  String get catalogParamCellScale => 'Escala das células';

  @override
  String get catalogParamCellsPerUnit => 'Células por unidade';

  @override
  String get catalogParamChamberGrowth => 'Crescimento da câmara';

  @override
  String get catalogParamChildDivisor => 'Divisor dos filhos';

  @override
  String get catalogParamChildRatio => 'Razão dos filhos';

  @override
  String get catalogParamChildScale => 'Escala dos filhos';

  @override
  String get catalogParamChirpPeriod => 'Período da varredura de frequência';

  @override
  String get catalogParamCircleRadius => 'Raio do círculo';

  @override
  String get catalogParamCircles => 'Círculos';

  @override
  String get catalogParamCoefficientDecay => 'Decaimento dos coeficientes';

  @override
  String get catalogParamColorCount => 'Número de cores';

  @override
  String get catalogParamColorMode => 'Modo de cor';

  @override
  String get catalogParamColorSpeed => 'Velocidade das cores';

  @override
  String get catalogParamColourCycle => 'Ciclo de cores';

  @override
  String get catalogParamComplexity => 'Complexidade';

  @override
  String get catalogParamConformalWarp => 'Deformação conforme';

  @override
  String get catalogParamConstant => 'Constante';

  @override
  String get catalogParamConstantImag => 'Parte imaginária da constante';

  @override
  String get catalogParamConstantReal => 'Parte real da constante';

  @override
  String get catalogParamControlSeed => 'Semente de controle';

  @override
  String get catalogParamCoupling => 'Acoplamento';

  @override
  String get catalogParamCriticalOrbitMode => 'Modo da órbita crítica';

  @override
  String get catalogParamCriticalPerturbation => 'Perturbação crítica';

  @override
  String get catalogParamCriticalPointIm => 'Im do ponto crítico';

  @override
  String get catalogParamCriticalPointRe => 'Re do ponto crítico';

  @override
  String get catalogParamCurvature => 'Curvatura';

  @override
  String get catalogParamCurveMode => 'Modo da curva';

  @override
  String get catalogParamCutRadius => 'Raio de corte';

  @override
  String get catalogParamDamping => 'Amortecimento';

  @override
  String get catalogParamDeformMode => 'Modo de deformação';

  @override
  String get catalogParamDegree => 'Grau';

  @override
  String get catalogParamDensityGain => 'Ganho de densidade';

  @override
  String get catalogParamDepth => 'Profundidade';

  @override
  String get catalogParamDiffractionMode => 'Modo de difração';

  @override
  String get catalogParamDiffusionU => 'Difusão de U';

  @override
  String get catalogParamDiffusionV => 'Difusão de V';

  @override
  String get catalogParamDigitBase => 'Base dos dígitos';

  @override
  String get catalogParamDiscSize => 'Tamanho do disco';

  @override
  String get catalogParamDiscView => 'Vista do disco';

  @override
  String get catalogParamDiskTilt => 'Inclinação do disco';

  @override
  String get catalogParamDispersion => 'Dispersão';

  @override
  String get catalogParamDivergenceAngle => 'Ângulo de divergência';

  @override
  String get catalogParamDomainWarp => 'Deformação do domínio';

  @override
  String get catalogParamDrosteScale => 'Escala de Droste';

  @override
  String get catalogParamDualCoupling => 'Acoplamento duplo';

  @override
  String get catalogParamEchoScale => 'Escala do eco';

  @override
  String get catalogParamEdgeFraction => 'Fração da borda';

  @override
  String get catalogParamEdgeWeight => 'Peso da borda';

  @override
  String get catalogParamEpsilon => 'Épsilon';

  @override
  String get catalogParamEquipotentialBands => 'Faixas equipotenciais';

  @override
  String get catalogParamExponentBase => 'Base da potência';

  @override
  String get catalogParamExponentN1 => 'Expoente n1';

  @override
  String get catalogParamExponentN2 => 'Expoente n2';

  @override
  String get catalogParamFamilyMix => 'Mistura de famílias';

  @override
  String get catalogParamFeedRate => 'Taxa de alimentação';

  @override
  String get catalogParamFiberWinding => 'Enrolamento da fibra';

  @override
  String get catalogParamFieldMode => 'Modo do campo';

  @override
  String get catalogParamFiligree => 'Filigrana';

  @override
  String get catalogParamFlowStrength => 'Intensidade do fluxo';

  @override
  String get catalogParamFoldAxis => 'Eixo de dobra';

  @override
  String get catalogParamFoldLimit => 'Limite de dobra';

  @override
  String get catalogParamFoldRotation => 'Rotação da dobra';

  @override
  String get catalogParamFoldScale => 'Escala da dobra';

  @override
  String get catalogParamFolding => 'Dobramento';

  @override
  String get catalogParamFoldingVariant => 'Variante de dobramento';

  @override
  String get catalogParamFractalFormula => 'Fórmula fractal';

  @override
  String get catalogParamFriction => 'Atrito';

  @override
  String get catalogParamGammaWeight => 'Peso de gama';

  @override
  String get catalogParamGeneratorCount => 'Número de geradores';

  @override
  String get catalogParamGraphThickness => 'Espessura do gráfico';

  @override
  String get catalogParamGratingAperture => 'Abertura da rede de difração';

  @override
  String get catalogParamGrowthCenter => 'Centro de crescimento';

  @override
  String get catalogParamGrowthSpeed => 'Velocidade de crescimento';

  @override
  String get catalogParamGrowthWidth => 'Largura do crescimento';

  @override
  String get catalogParamHamiltonianEnergy => 'Energia hamiltoniana';

  @override
  String get catalogParamInnerScale => 'Escala interna';

  @override
  String get catalogParamIntegrationStep => 'Passo de integração';

  @override
  String get catalogParamIntermittency => 'Intermitência';

  @override
  String get catalogParamInversionRadius => 'Raio de inversão';

  @override
  String get catalogParamInvolutionA => 'Involução a';

  @override
  String get catalogParamIterationScheme => 'Esquema de iteração';

  @override
  String get catalogParamJuliaCIm => 'Julia: Im de c';

  @override
  String get catalogParamJuliaCImaginary => 'Julia: parte imaginária de c';

  @override
  String get catalogParamJuliaCRe => 'Julia: Re de c';

  @override
  String get catalogParamJuliaCReal => 'Julia: parte real de c';

  @override
  String get catalogParamJuliaImag => 'Julia: parte imaginária';

  @override
  String get catalogParamJuliaMode => 'Modo Julia';

  @override
  String get catalogParamJuliaReal => 'Julia: parte real';

  @override
  String get catalogParamJumpRatio => 'Razão do salto';

  @override
  String get catalogParamJumpiness => 'Intensidade dos saltos';

  @override
  String get catalogParamKeepProbability => 'Probabilidade de retenção';

  @override
  String get catalogParamKernelRadius => 'Raio do núcleo';

  @override
  String get catalogParamKeyframePhase => 'Fase do quadro-chave';

  @override
  String get catalogParamKillRate => 'Taxa de remoção';

  @override
  String get catalogParamKnotTurns => 'Voltas do nó';

  @override
  String get catalogParamLacunarity => 'Lacunaridade';

  @override
  String get catalogParamLambdaIm => 'Im de lambda';

  @override
  String get catalogParamLambdaRe => 'Re de lambda';

  @override
  String get catalogParamLatticeDensity => 'Densidade do reticulado';

  @override
  String get catalogParamLatticeMode => 'Modo do reticulado';

  @override
  String get catalogParamLatticeScale => 'Escala do reticulado';

  @override
  String get catalogParamLensMass => 'Massa da lente';

  @override
  String get catalogParamLineThickness => 'Espessura da linha';

  @override
  String get catalogParamLineWeight => 'Peso da linha';

  @override
  String get catalogParamLoxodromicTwist => 'Torção loxodrômica';

  @override
  String get catalogParamMapVariant => 'Variante do mapa';

  @override
  String get catalogParamMinEscapeIterations => 'Iterações mín. para escape';

  @override
  String get catalogParamMirrorFolds => 'Dobras em espelho';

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
  String get catalogParamMomentumKickL => 'Impulso no momento L';

  @override
  String get catalogParamMortality => 'Mortalidade';

  @override
  String get catalogParamMosaicMode => 'Modo de mosaico';

  @override
  String get catalogParamMotifIdentityFixed => 'Identidade do motivo (fixa)';

  @override
  String get catalogParamMotionRate => 'Velocidade de movimento';

  @override
  String get catalogParamMultiplier => 'Multiplicador';

  @override
  String get catalogParamNesting => 'Aninhamento';

  @override
  String get catalogParamNewtonDamping => 'Amortecimento de Newton';

  @override
  String get catalogParamNodalSharpness => 'Nitidez nodal';

  @override
  String get catalogParamNomeQ => 'Nome elíptico q';

  @override
  String get catalogParamOffsetImag => 'Parte imaginária do deslocamento';

  @override
  String get catalogParamOffsetReal => 'Parte real do deslocamento';

  @override
  String get catalogParamOrbitDwell => 'Permanência na órbita';

  @override
  String get catalogParamOrbitSeedIm => 'Im da semente da órbita';

  @override
  String get catalogParamOrbitSeedRe => 'Re da semente da órbita';

  @override
  String get catalogParamOrbitalScale => 'Escala orbital';

  @override
  String get catalogParamOrder => 'Ordem';

  @override
  String get catalogParamOrderNu => 'Ordem (nu)';

  @override
  String get catalogParamOuterNoise => 'Ruído externo';

  @override
  String get catalogParamPackingScale => 'Escala do empacotamento';

  @override
  String get catalogParamPaletteShift => 'Deslocamento da paleta';

  @override
  String get catalogParamPathMode => 'Modo do trajeto';

  @override
  String get catalogParamPatternScale => 'Escala do padrão';

  @override
  String get catalogParamPearlRadius => 'Raio da pérola';

  @override
  String get catalogParamPetalCount => 'Número de pétalas';

  @override
  String get catalogParamPhase => 'Fase';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix: parte imaginária de c';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix: parte real de c';

  @override
  String get catalogParamPhoenixDegree => 'Grau de Phoenix';

  @override
  String get catalogParamPhoenixFeedback => 'Realimentação de Phoenix';

  @override
  String get catalogParamPlaneAngleA => 'Ângulo do plano A';

  @override
  String get catalogParamPlaneAngleB => 'Ângulo do plano B';

  @override
  String get catalogParamPlantDiffusion => 'Difusão das plantas';

  @override
  String get catalogParamPoints => 'Pontos';

  @override
  String get catalogParamPolygonSides => 'Lados do polígono';

  @override
  String get catalogParamPolygonSidesP => 'Lados do polígono p';

  @override
  String get catalogParamPolygonSpread => 'Abertura do polígono';

  @override
  String get catalogParamPolygonsPerVertexQ => 'Polígonos por vértice q';

  @override
  String get catalogParamPolylogOrder => 'Ordem do polilogaritmo';

  @override
  String get catalogParamPolynomial => 'Polinômio';

  @override
  String get catalogParamPolynomialDegree => 'Grau do polinômio';

  @override
  String get catalogParamPolynomialOrder => 'Ordem do polinômio';

  @override
  String get catalogParamPositionKickK => 'Impulso na posição K';

  @override
  String get catalogParamPowerD => 'Potência (d)';

  @override
  String get catalogParamPowerM => 'Potência m';

  @override
  String get catalogParamPowerN => 'Potência n';

  @override
  String get catalogParamPredation => 'Predação';

  @override
  String get catalogParamPredatorDeath => 'Morte dos predadores';

  @override
  String get catalogParamPredatorDiffusion => 'Difusão dos predadores';

  @override
  String get catalogParamPresetScale => 'Escala da predefinição';

  @override
  String get catalogParamPreyDiffusion => 'Difusão das presas';

  @override
  String get catalogParamPreyGrowth => 'Crescimento das presas';

  @override
  String get catalogParamPrimeP => 'Primo p';

  @override
  String get catalogParamQDeformation => 'Deformação q';

  @override
  String get catalogParamQuasiFuchsianBend => 'Flexão quase fuchsiana';

  @override
  String get catalogParamQuasiperiodicForcing => 'Forçamento quase periódico';

  @override
  String get catalogParamRadialRepeats => 'Repetições radiais';

  @override
  String get catalogParamRadialSymmetry => 'Simetria radial';

  @override
  String get catalogParamRadiusRatio => 'Razão dos raios';

  @override
  String get catalogParamRainfall => 'Precipitação';

  @override
  String get catalogParamRandomSeed => 'Semente aleatória';

  @override
  String get catalogParamRayDensity => 'Densidade de raios';

  @override
  String get catalogParamRaySteps => 'Passos por raio';

  @override
  String get catalogParamRecursiveDetail => 'Detalhe recursivo';

  @override
  String get catalogParamRefractoryPeriod => 'Período refratário';

  @override
  String get catalogParamRelaxation => 'Relaxação';

  @override
  String get catalogParamResonanceMode => 'Modo de ressonância';

  @override
  String get catalogParamRiddleScale => 'Escala do enigma';

  @override
  String get catalogParamRidgeMix => 'Mistura de cristas';

  @override
  String get catalogParamRingCount => 'Número de anéis';

  @override
  String get catalogParamRingRadius => 'Raio do anel';

  @override
  String get catalogParamRingsPerRing => 'Anéis por anel';

  @override
  String get catalogParamRotationPhase => 'Fase da rotação';

  @override
  String get catalogParamRotationRate => 'Velocidade de rotação';

  @override
  String get catalogParamRotationTurns => 'Rotação (voltas)';

  @override
  String get catalogParamRoughness => 'Rugosidade';

  @override
  String get catalogParamRule => 'Regra';

  @override
  String get catalogParamSampleRadius => 'Raio de amostragem';

  @override
  String get catalogParamSamples => 'Amostras';

  @override
  String get catalogParamScale => 'Escala';

  @override
  String get catalogParamSectionRoll => 'Giro da seção';

  @override
  String get catalogParamSeed => 'Semente';

  @override
  String get catalogParamSeedImaginary => 'Parte imaginária da semente';

  @override
  String get catalogParamSeedReal => 'Parte real da semente';

  @override
  String get catalogParamSeedSize => 'Tamanho da semente';

  @override
  String get catalogParamSeeds => 'Sementes';

  @override
  String get catalogParamSeriesTerms => 'Termos da série';

  @override
  String get catalogParamSeriesWeight => 'Peso da série';

  @override
  String get catalogParamSettleSteps => 'Passos de estabilização';

  @override
  String get catalogParamShading => 'Sombreamento';

  @override
  String get catalogParamShape => 'Forma';

  @override
  String get catalogParamShapeScale => 'Escala da forma';

  @override
  String get catalogParamSharpness => 'Nitidez';

  @override
  String get catalogParamSides => 'Lados';

  @override
  String get catalogParamSpeedFactor => 'Fator de velocidade';

  @override
  String get catalogParamSphereRadius => 'Raio da esfera';

  @override
  String get catalogParamSpin => 'Giro';

  @override
  String get catalogParamSpiralArmsA => 'Braços espirais A';

  @override
  String get catalogParamSpiralArmsB => 'Braços espirais B';

  @override
  String get catalogParamStarPoints => 'Pontas da estrela';

  @override
  String get catalogParamStates => 'Estados';

  @override
  String get catalogParamStopChance => 'Chance de parar';

  @override
  String get catalogParamSturmianSlope => 'Inclinação sturmiana';

  @override
  String get catalogParamSubstitutionSequence => 'Sequência de substituição';

  @override
  String get catalogParamSurvivalMask => 'Máscara de sobrevivência';

  @override
  String get catalogParamSymmetry => 'Simetria';

  @override
  String get catalogParamSymmetryM => 'Simetria m';

  @override
  String get catalogParamSymmetryOrder => 'Ordem de simetria';

  @override
  String get catalogParamSystemVariant => 'Variante do sistema';

  @override
  String get catalogParamTermAAmplitude => 'Amplitude do termo A';

  @override
  String get catalogParamTermAPower => 'Potência do termo A';

  @override
  String get catalogParamTermDAmplitude => 'Amplitude do termo D';

  @override
  String get catalogParamTermDPower => 'Potência do termo D';

  @override
  String get catalogParamTermGAmplitude => 'Amplitude do termo G';

  @override
  String get catalogParamTermGPower => 'Potência do termo G';

  @override
  String get catalogParamThetaFamily => 'Família teta';

  @override
  String get catalogParamThreshold => 'Limiar';

  @override
  String get catalogParamThueMorseRows => 'Linhas de Thue-Morse';

  @override
  String get catalogParamTileMotif => 'Motivo do ladrilho';

  @override
  String get catalogParamTilePhase => 'Fase do ladrilho';

  @override
  String get catalogParamTileScale => 'Escala do ladrilho';

  @override
  String get catalogParamTileShape => 'Forma do ladrilho';

  @override
  String get catalogParamTilesAroundVertex => 'Ladrilhos por vértice';

  @override
  String get catalogParamTilt => 'Inclinação';

  @override
  String get catalogParamTipScale => 'Escala da ponta';

  @override
  String get catalogParamTongueMode => 'Modo das línguas';

  @override
  String get catalogParamTraceImag => 'Parte imaginária do traço';

  @override
  String get catalogParamTraceReal => 'Parte real do traço';

  @override
  String get catalogParamTrackedRoot => 'Raiz acompanhada';

  @override
  String get catalogParamTrapImag => 'Armadilha (imag.)';

  @override
  String get catalogParamTrapMode => 'Modo da armadilha';

  @override
  String get catalogParamTrapReal => 'Armadilha (real)';

  @override
  String get catalogParamTurnsPerTurn => 'Voltas por volta';

  @override
  String get catalogParamTwist => 'Torção';

  @override
  String get catalogParamVariant => 'Variante';

  @override
  String get catalogParamVariant0Pascal1Ulam => 'Variante (0 Pascal, 1 Ulam)';

  @override
  String get catalogParamVariation => 'Variação';

  @override
  String get catalogParamVertices => 'Vértices';

  @override
  String get catalogParamViewMode => 'Modo de visualização';

  @override
  String get catalogParamVolumeSteps => 'Passos no volume';

  @override
  String get catalogParamWalkerJitter => 'Variação aleatória do caminhante';

  @override
  String get catalogParamWarpStrength => 'Intensidade da deformação';

  @override
  String get catalogParamWaterDiffusion => 'Difusão da água';

  @override
  String get catalogParamWindowAngle => 'Ângulo da janela';

  @override
  String get catalogParamWireScale => 'Escala do fio';

  @override
  String get catalogParamWireWidth => 'Largura do fio';

  @override
  String get catalogParamYScale => 'Escala de y';

  @override
  String get catalogPreset3DFractalRelief => 'Relevo fractal 3D';

  @override
  String get catalogPresetAngryRelief => 'Relevo furioso';

  @override
  String get catalogPresetArmada => 'Frota';

  @override
  String get catalogPresetAshFlame => 'Cinzas e chamas';

  @override
  String get catalogPresetAsymmetricN5M2 => 'Assimétrico (n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => 'Aurora boreal';

  @override
  String get catalogPresetAxis => 'Eixo';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Relevo de Barnsley J1';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Relevo de Barnsley J2';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Relevo de Barnsley J3';

  @override
  String get catalogPresetBasReliefDawn => 'Baixo-relevo: Aurora';

  @override
  String get catalogPresetBasReliefDusk => 'Baixo-relevo: Crepúsculo';

  @override
  String get catalogPresetBasReliefForge => 'Baixo-relevo: Forja';

  @override
  String get catalogPresetBasReliefHull => 'Baixo-relevo: Casco';

  @override
  String get catalogPresetBasReliefIron => 'Baixo-relevo: Ferro';

  @override
  String get catalogPresetBasReliefJade => 'Baixo-relevo: Jade';

  @override
  String get catalogPresetBasReliefKnot => 'Baixo-relevo: Nó';

  @override
  String get catalogPresetBasReliefMoonlit => 'Baixo-relevo: Luar';

  @override
  String get catalogPresetBasReliefPlains => 'Baixo-relevo: Planícies';

  @override
  String get catalogPresetBasReliefQuad => 'Baixo-relevo: Quarteto';

  @override
  String get catalogPresetBasReliefQuint => 'Baixo-relevo: Quinteto';

  @override
  String get catalogPresetBasReliefSeahorse => 'Baixo-relevo: Cavalo-marinho';

  @override
  String get catalogPresetBasReliefStampede =>
      'Baixo-relevo: Estouro da boiada';

  @override
  String get catalogPresetBasReliefStorm => 'Baixo-relevo: Tempestade';

  @override
  String get catalogPresetBasReliefSunrise => 'Baixo-relevo: Nascer do sol';

  @override
  String get catalogPresetBasReliefTrine => 'Baixo-relevo: Tríade';

  @override
  String get catalogPresetBicomplexRelief => 'Relevo bicomplexo';

  @override
  String get catalogPresetBiomorphRelief => 'Relevo biomorfo';

  @override
  String get catalogPresetBlaschkeRelief => 'Relevo de Blaschke';

  @override
  String get catalogPresetBoundaryGlow => 'Brilho da fronteira';

  @override
  String get catalogPresetBoundedSphere => 'Esfera limitada';

  @override
  String get catalogPresetBranching => 'Ramificação';

  @override
  String get catalogPresetBreathingForm => 'Forma pulsante';

  @override
  String get catalogPresetBulbilCluster => 'Cacho de bulbilhos';

  @override
  String get catalogPresetBulletShotRelief => 'Relevo de disparo';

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
  String get catalogPresetCactusRelief => 'Relevo de cacto';

  @override
  String get catalogPresetCantorCircles => 'Círculos de Cantor';

  @override
  String get catalogPresetCarRoadRelief => 'Relevo de estrada';

  @override
  String get catalogPresetCathedral => 'Catedral';

  @override
  String get catalogPresetChebyshevRelief => 'Relevo de Chebyshev';

  @override
  String get catalogPresetClassicBulb => 'Bulbo clássico';

  @override
  String get catalogPresetClassicM3 => 'Clássico m=3';

  @override
  String get catalogPresetCleanY20 => 'Y20 limpo';

  @override
  String get catalogPresetCloseUp => 'Em detalhe';

  @override
  String get catalogPresetCollatzRelief => 'Relevo de Collatz';

  @override
  String get catalogPresetCompactWirebox => 'Caixa de arame compacta';

  @override
  String get catalogPresetContusedFieldsRelief => 'Relevo de campos marcados';

  @override
  String get catalogPresetCoralReef => 'Recife de coral';

  @override
  String get catalogPresetCoshRelief => 'Relevo de cosh';

  @override
  String get catalogPresetCosineRelief => 'Relevo de cosseno';

  @override
  String get catalogPresetCosmicRebirth => 'Renascimento cósmico';

  @override
  String get catalogPresetCosmicWeb => 'Teia cósmica';

  @override
  String get catalogPresetCowlickRelief => 'Relevo de redemoinho';

  @override
  String get catalogPresetCrazybrotRelief => 'Relevo de Crazybrot';

  @override
  String get catalogPresetCrossBasins => 'Bacias em cruz';

  @override
  String get catalogPresetCrystal => 'Cristal';

  @override
  String get catalogPresetCrystalCathedral => 'Catedral de cristal';

  @override
  String get catalogPresetCrystalPyramid => 'Pirâmide de cristal';

  @override
  String get catalogPresetCubicBasins => 'Bacias cúbicas';

  @override
  String get catalogPresetCurvatureBands => 'Faixas de curvatura';

  @override
  String get catalogPresetCurvatureRelief => 'Relevo de curvatura';

  @override
  String get catalogPresetCymbalLace => 'Renda de címbalos';

  @override
  String get catalogPresetDamagedDoubleBrotRelief =>
      'Relevo de DoubleBrot danificado';

  @override
  String get catalogPresetDecagonalBoundary => 'Fronteira decagonal';

  @override
  String get catalogPresetDeepOcean => 'Oceano profundo';

  @override
  String get catalogPresetDeepSeaWreck => 'Naufrágio abissal';

  @override
  String get catalogPresetDeepSlice => 'Corte profundo';

  @override
  String get catalogPresetDeepSpiral => 'Espiral profunda';

  @override
  String get catalogPresetDeepTrap => 'Armadilha profunda';

  @override
  String get catalogPresetDendrite => 'Dendrito';

  @override
  String get catalogPresetDendriteGrowth => 'Crescimento de dendritos';

  @override
  String get catalogPresetDenseStripe => 'Faixa densa';

  @override
  String get catalogPresetDouadyRabbit => 'Coelho de Douady';

  @override
  String get catalogPresetDragonGlow => 'Brilho do dragão';

  @override
  String get catalogPresetDragonRelief => 'Relevo de dragão';

  @override
  String get catalogPresetDragonSBreath => 'Sopro do dragão';

  @override
  String get catalogPresetDrillRelief => 'Relevo de broca';

  @override
  String get catalogPresetDruidRelief => 'Relevo de druida';

  @override
  String get catalogPresetDuckyRelief => 'Relevo de Ducky';

  @override
  String get catalogPresetEatenRelief => 'Relevo corroído';

  @override
  String get catalogPresetElectricStorm => 'Tempestade elétrica';

  @override
  String get catalogPresetElephantValley => 'Vale dos elefantes';

  @override
  String get catalogPresetEmberGlow => 'Brilho de brasas';

  @override
  String get catalogPresetEmberKnot => 'Nó de brasas';

  @override
  String get catalogPresetEmberVault => 'Abóbada de brasas';

  @override
  String get catalogPresetEmbossedJulia => 'Julia em relevo';

  @override
  String get catalogPresetEmbossedPhoenix => 'Phoenix em relevo';

  @override
  String get catalogPresetEmission => 'Emissão';

  @override
  String get catalogPresetExactOverlap => 'Sobreposição exata';

  @override
  String get catalogPresetExponentialRelief => 'Relevo exponencial';

  @override
  String get catalogPresetFatouRelief => 'Relevo de Fatou';

  @override
  String get catalogPresetFeatherRelief => 'Relevo de pena';

  @override
  String get catalogPresetFeatheredWings => 'Asas emplumadas';

  @override
  String get catalogPresetFilamentJuliaRelief =>
      'Relevo de filamentos de Julia';

  @override
  String get catalogPresetFilamentRelief => 'Relevo de filamentos';

  @override
  String get catalogPresetFilamentStorm => 'Tempestade de filamentos';

  @override
  String get catalogPresetFineDetail => 'Detalhe fino';

  @override
  String get catalogPresetFirePentagon => 'Pentágono de fogo';

  @override
  String get catalogPresetFirebird => 'Pássaro de fogo';

  @override
  String get catalogPresetFishRelief => 'Relevo de peixe';

  @override
  String get catalogPresetFlameRelief => 'Relevo de chama';

  @override
  String get catalogPresetFoldRelief => 'Relevo de dobra';

  @override
  String get catalogPresetFoldedSpace => 'Espaço dobrado';

  @override
  String get catalogPresetFullSet => 'Conjunto completo';

  @override
  String get catalogPresetGhostShip => 'Navio fantasma';

  @override
  String get catalogPresetGlynnRelief => 'Relevo de Glynn';

  @override
  String get catalogPresetGoldenBubbles => 'Bolhas douradas';

  @override
  String get catalogPresetGoldenOrnaments => 'Ornamentos dourados';

  @override
  String get catalogPresetHalfPowerRelief => 'Relevo de potência ½';

  @override
  String get catalogPresetHerdRelief => 'Relevo de manada';

  @override
  String get catalogPresetHornRelief => 'Relevo de chifre';

  @override
  String get catalogPresetHorseshoeKaleidoscope =>
      'Caleidoscópio de ferraduras';

  @override
  String get catalogPresetIceCrystal => 'Cristal de gelo';

  @override
  String get catalogPresetIceLantern => 'Lanterna de gelo';

  @override
  String get catalogPresetInfernoBox => 'Caixa infernal';

  @override
  String get catalogPresetInfernoCore => 'Núcleo infernal';

  @override
  String get catalogPresetInverseMandelbrotRelief =>
      'Relevo de Mandelbrot inverso';

  @override
  String get catalogPresetJuliaFilaments => 'Filamentos de Julia';

  @override
  String get catalogPresetLaceRosette => 'Rosácea de renda';

  @override
  String get catalogPresetLambdaRelief => 'Relevo lambda';

  @override
  String get catalogPresetLambertWRelief => 'Relevo de W de Lambert';

  @override
  String get catalogPresetLatticeCrown => 'Coroa de reticulado';

  @override
  String get catalogPresetLichenPattern => 'Padrão de líquen';

  @override
  String get catalogPresetLightningRelief => 'Relevo de relâmpago';

  @override
  String get catalogPresetLightningStrike => 'Queda de raio';

  @override
  String get catalogPresetLightningTree => 'Árvore de raios';

  @override
  String get catalogPresetMagnetIIRelief => 'Relevo de Magnet II';

  @override
  String get catalogPresetMagnetRelief => 'Relevo de Magnet';

  @override
  String get catalogPresetMandalaFence => 'Cerca de mandalas';

  @override
  String get catalogPresetManowarRelief => 'Relevo de Manowar';

  @override
  String get catalogPresetMastRigging => 'Mastro e cordame';

  @override
  String get catalogPresetMembraneGlow => 'Brilho da membrana';

  @override
  String get catalogPresetMidnightPhoenix => 'Phoenix da meia-noite';

  @override
  String get catalogPresetMiniMandelbrot => 'Mandelbrot em miniatura';

  @override
  String get catalogPresetMirrorRelief => 'Relevo de espelho';

  @override
  String get catalogPresetNecklaceRelief => 'Relevo de colar';

  @override
  String get catalogPresetNecklaceRing => 'Anel de contas';

  @override
  String get catalogPresetNeonVoyage => 'Viagem em neon';

  @override
  String get catalogPresetNovaClassic => 'Nova clássico';

  @override
  String get catalogPresetNovaSpiral => 'Espiral de Nova';

  @override
  String get catalogPresetOcticBoundary => 'Fronteira de grau oito';

  @override
  String get catalogPresetOcticCrown => 'Coroa de grau oito';

  @override
  String get catalogPresetOpeningRosette => 'Rosácea se abrindo';

  @override
  String get catalogPresetOrganicFlow => 'Fluxo orgânico';

  @override
  String get catalogPresetOverRelaxed => 'Com sobrerrelaxação';

  @override
  String get catalogPresetPearlNecklace => 'Colar de pérolas';

  @override
  String get catalogPresetPentagonalBasins => 'Bacias pentagonais';

  @override
  String get catalogPresetPlane2070 => 'Plano 20/70';

  @override
  String get catalogPresetPlane35115 => 'Plano 35/115';

  @override
  String get catalogPresetPlane7020 => 'Plano 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'Lâmina de plasma';

  @override
  String get catalogPresetPlateFigure => 'Figura na placa';

  @override
  String get catalogPresetPowerSumRelief => 'Relevo de soma de potências';

  @override
  String get catalogPresetPrairieThunder => 'Trovão na pradaria';

  @override
  String get catalogPresetPrisonRelief => 'Relevo de prisão';

  @override
  String get catalogPresetQuadSymmetry => 'Simetria quádrupla';

  @override
  String get catalogPresetQuadraticBody => 'Corpo quadrático';

  @override
  String get catalogPresetQuantumJellyfish => 'Água-viva quântica';

  @override
  String get catalogPresetQuarticAttraction => 'Atração quártica';

  @override
  String get catalogPresetQuarticRings => 'Anéis quárticos';

  @override
  String get catalogPresetQuaternionRelief => 'Relevo de quatérnios';

  @override
  String get catalogPresetRationalMapRelief => 'Relevo de mapa racional';

  @override
  String get catalogPresetRationalRelief => 'Relevo racional';

  @override
  String get catalogPresetRauzyWindow => 'Janela de Rauzy';

  @override
  String get catalogPresetRelaxed => 'Com relaxação';

  @override
  String get catalogPresetRelaxedQuartic => 'Quártica com relaxação';

  @override
  String get catalogPresetRelief => 'Relevo de ℘';

  @override
  String get catalogPresetReliefGlow => 'Brilho do relevo';

  @override
  String get catalogPresetRising => 'Ascensão';

  @override
  String get catalogPresetRookMod2 => 'Torre mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'Quadrifólio de safira';

  @override
  String get catalogPresetSeahorseValley => 'Vale dos cavalos-marinhos';

  @override
  String get catalogPresetSharkFinRelief => 'Relevo de barbatana de tubarão';

  @override
  String get catalogPresetSiegelDisk => 'Disco de Siegel';

  @override
  String get catalogPresetSimonbrotRelief => 'Relevo de Simonbrot';

  @override
  String get catalogPresetSinZ2Relief => 'Relevo de sin(z²)';

  @override
  String get catalogPresetSineMandelbrotRelief =>
      'Relevo de Mandelbrot com seno';

  @override
  String get catalogPresetSineRelief => 'Relevo de seno';

  @override
  String get catalogPresetSingularityRelief => 'Relevo de singularidade';

  @override
  String get catalogPresetSinhRelief => 'Relevo de sinh';

  @override
  String get catalogPresetSolarFlare => 'Erupção solar';

  @override
  String get catalogPresetSpaceFractalRelief => 'Relevo fractal espacial';

  @override
  String get catalogPresetSpiderRelief => 'Relevo de aranha';

  @override
  String get catalogPresetSpikyVariant => 'Variante pontiaguda';

  @override
  String get catalogPresetSpiralArms => 'Braços espirais';

  @override
  String get catalogPresetSpiralGalaxy => 'Galáxia espiral';

  @override
  String get catalogPresetSpiralWeb => 'Teia espiral';

  @override
  String get catalogPresetSplitComplexRelief =>
      'Relevo de complexos hiperbólicos';

  @override
  String get catalogPresetSquareLattice => 'Reticulado quadrado';

  @override
  String get catalogPresetSquaresMod2 => 'Quadrados mod 2';

  @override
  String get catalogPresetStoneFold => 'Dobra de pedra';

  @override
  String get catalogPresetStripeRelief => 'Relevo de faixas';

  @override
  String get catalogPresetSwirlTriad => 'Tríade de turbilhões';

  @override
  String get catalogPresetSymmetric => 'Simétrico';

  @override
  String get catalogPresetSymmetricN3M3 => 'Simétrico (n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'Relevo TIA';

  @override
  String get catalogPresetTalisRelief => 'Relevo de Talis';

  @override
  String get catalogPresetTangentRelief => 'Relevo de tangente';

  @override
  String get catalogPresetTanhRelief => 'Relevo de tanh';

  @override
  String get catalogPresetTessarineRelief => 'Relevo de tessarinas';

  @override
  String get catalogPresetTetrationRelief => 'Relevo de tetração';

  @override
  String get catalogPresetTheVessel => 'A embarcação';

  @override
  String get catalogPresetThreeBasins => 'Três bacias';

  @override
  String get catalogPresetThreeRoots => 'Três raízes';

  @override
  String get catalogPresetToroidalFold => 'Dobra toroidal';

  @override
  String get catalogPresetTrefoilBasins => 'Bacias de trevo';

  @override
  String get catalogPresetTripleHorn => 'Chifre triplo';

  @override
  String get catalogPresetTwinHourglass => 'Ampulheta dupla';

  @override
  String get catalogPresetTwoAndHalfRelief => 'Relevo de dois e meio';

  @override
  String get catalogPresetUndefinedRelief => 'Relevo indefinido';

  @override
  String get catalogPresetVaseRelief => 'Relevo de vaso';

  @override
  String get catalogPresetVeil => 'Véu';

  @override
  String get catalogPresetVioletCathedral => 'Catedral violeta';

  @override
  String get catalogPresetVioletShell => 'Concha violeta';

  @override
  String get catalogPresetVirialRelief => 'Relevo do virial';

  @override
  String get catalogPresetVolcanicAsh => 'Cinza vulcânica';

  @override
  String get catalogPresetWeierstrassRelief => 'Relevo de Weierstrass';

  @override
  String get catalogPresetWhiteCore => 'Núcleo branco';

  @override
  String get catalogPresetWovenShell => 'Concha tecida';

  @override
  String get catalogPresetZetaRelief => 'Relevo zeta';

  @override
  String get catalogPresetZirconZityRelief => 'Relevo de Zircon Zity';

  @override
  String get catalogTitle34LifeB34S34 => 'Vida 3/4 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'Empacotamento apoloniano de esferas em 3D';

  @override
  String get catalogTitleAbelianSandpile => 'Pilha de areia abeliana';

  @override
  String get catalogTitleAirplaneJulia => 'Julia avião';

  @override
  String get catalogTitleAizawaAttractor => 'Atrator de Aizawa';

  @override
  String get catalogTitleAlternatedIteration => 'Iteração alternada';

  @override
  String get catalogTitleAmazingBox => 'Caixa fantástica';

  @override
  String get catalogTitleAmmannBeenkerTiling =>
      'Ladrilhamento de Ammann-Beenker';

  @override
  String get catalogTitleAnnealB4678S35678 => 'Recozimento B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'Anti-Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Gaxeta de Apolônio';

  @override
  String get catalogTitleArneodoAttractor => 'Atrator de Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'Mapa do gato de Arnold';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'Línguas de Arnold / Mapa do círculo';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Fractal de Arnoux-Rauzy';

  @override
  String get catalogTitleAstralSigilLoom => 'Tear de sigilos astrais';

  @override
  String get catalogTitleAstroidFractal => 'Fractal de astroide';

  @override
  String get moduleDla3d => 'Agregação limitada por difusão 3D';

  @override
  String get dlaSites => 'Sítios';

  @override
  String get dlaBudget => 'Limite de passos';

  @override
  String get dlaTruncated => 'Limite de passos atingido';

  @override
  String get mathDla3d =>
      'Partículas em movimento aleatório aderem às faces vizinhas em uma rede finita.';

  @override
  String get moduleCubicQuaternionJulia => 'Julia cúbico de quatérnios';

  @override
  String get mathFiniteConstruction =>
      'Construção finita, não um fractal infinito.';

  @override
  String get mathOrbitSample =>
      'Apenas uma amostra finita de uma única órbita é exibida.';

  @override
  String get mathSeparatedCircles =>
      'Os círculos vizinhos estão separados, não são tangentes.';

  @override
  String get mathPixelOrbitLimits =>
      'Cada pixel inicia uma órbita finita. A imagem não mostra o atrator completo.';

  @override
  String get mathSteffensen => 'Método de Steffensen';

  @override
  String get mathElementaryLimits =>
      'Somente as regras 90 e 150 usam fórmulas fechadas. As demais usam texturas.';

  @override
  String get mathRuleTexture =>
      'O shader desenha uma textura procedural, não a evolução segundo esta regra.';

  @override
  String get mathZetaNewtonLimits =>
      'Aproximação de zeta com um número finito de termos; a cor não comprova a convergência';

  @override
  String get mathAizawaLimits =>
      'A imagem projeta seis trajetórias numéricas curtas em um plano.';

  @override
  String get mathRayMarching => 'Avanço do raio em etapas';

  @override
  String get mathRayMarchingLimits =>
      'O avanço do raio usa uma estimativa de distância com um limite fixo de iterações.';

  @override
  String get mathCubicQuaternionLimits =>
      'A resolução é limitada. Detalhes mais finos que um passo do raio podem desaparecer.';

  @override
  String get moduleMengerSection => 'Seção da esponja de Menger 4D';

  @override
  String get paramMengerSlice => 'Corte k';

  @override
  String get mathMengerSection =>
      'Em cada nível, no máximo um dígito ternário pode ser 1. Os cantos sempre permanecem. Se a vista parecer vazia, redefina-a.';

  @override
  String get moduleBakerMap => 'Mapa do padeiro (quadrado unitário)';

  @override
  String get mathBakerLimits =>
      'Esticar e empilhar. O vermelho e o verde mostram as coordenadas finais. Os pontos fora do quadrado são omitidos.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'Mapa do padeiro / de domínio errante';

  @override
  String get catalogTitleBarnsleyFern => 'Samambaia de Barnsley';

  @override
  String get catalogTitleBasilicaJulia => 'Julia basílica';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'Entropia de bacias / Mapa de incerteza';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Tapete de Bedford-McMullen';

  @override
  String get catalogTitleBenesiFractal => 'Fractal de Benesi';

  @override
  String get catalogTitleBesselZeroField => 'Campo de zeros de Bessel';

  @override
  String get catalogTitleBicomplexMandelbrot => 'Mandelbrot bicomplexo';

  @override
  String get catalogTitleBifurcationDiagramExplorer =>
      'Explorador do diagrama de bifurcação';

  @override
  String get catalogTitleBiomorph => 'Biomorfo';

  @override
  String get catalogTitleBlaschkeProduct => 'Produto de Blaschke';

  @override
  String get catalogTitleBogdanovMap => 'Mapa de Bogdanov';

  @override
  String get catalogTitleBoualiAttractor => 'Atrator de Bouali';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'Potência com escolha de ramo z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'Potência com escolha de ramo z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'Potência com escolha de ramo z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'Potência com escolha de ramo z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'Potência com escolha de ramo z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'Potência com escolha de ramo z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'Potência com escolha de ramo z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'Potência com escolha de ramo z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'Potência com escolha de ramo z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => 'Árvore ramificada 3D';

  @override
  String get catalogTitleBrianSBrain => 'Cérebro de Brian';

  @override
  String get catalogTitleBroccoliJulia => 'Julia brócolis';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot (aprox.)';

  @override
  String get catalogTitleBuddhabrotFull => 'Buddhabrot completo';

  @override
  String get catalogTitleBuffaloCubic => 'Buffalo cúbico';

  @override
  String get catalogTitleBuffaloCubicJulia => 'Julia de Buffalo cúbico';

  @override
  String get catalogTitleBuffaloPower7 => 'Buffalo de potência 7';

  @override
  String get catalogTitleBugsB3567S15678 => 'Insetos B3567/S15678';

  @override
  String get catalogTitleBulbils => 'Bulbilhos';

  @override
  String get catalogTitleBulletShot => 'Disparo';

  @override
  String get catalogTitleBurkeShawAttractor => 'Atrator de Burke-Shaw';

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
      'Julia de Burning Ship cúbico';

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
      'Ladrilhamento log-polar de Burning Ship';

  @override
  String get catalogTitleBurningShipPower7 => 'Burning Ship de potência 7';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'Julia de Burning Ship de potência 7';

  @override
  String get catalogTitleBurningShipZ15 => 'Burning Ship z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Burning Ship z^2.5';

  @override
  String get catalogTitleCactusFractal => 'Fractal de cacto';

  @override
  String get catalogTitleCactusJulia => 'Julia cacto';

  @override
  String get catalogTitleCantorCrossCrystal => 'Cristal em cruz de Cantor';

  @override
  String get catalogTitleCantorDust => 'Poeira de Cantor';

  @override
  String get catalogTitleCantorDust3D => 'Poeira de Cantor 3D';

  @override
  String get catalogTitleCantorSet => 'Conjunto de Cantor';

  @override
  String get catalogTitleCarRoad => 'Estrada';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'Julia bulbo de couve-flor';

  @override
  String get catalogTitleCayleyGraphFractal => 'Fractal do grafo de Cayley';

  @override
  String get catalogTitleCelticCubic => 'Celtic cúbico';

  @override
  String get catalogTitleCelticCubicJulia => 'Julia de Celtic cúbico';

  @override
  String get catalogTitleCelticHeart => 'Coração celta';

  @override
  String get catalogTitleCelticPower7 => 'Celtic de potência 7';

  @override
  String get catalogTitleCentrallySymmetricJulia =>
      'Julia com simetria central';

  @override
  String get catalogTitleCesaroFractal => 'Fractal de Cesàro';

  @override
  String get catalogTitleChairTiling => 'Ladrilhamento de cadeiras';

  @override
  String get catalogTitleChebyshevFractal => 'Fractal de Chebyshev';

  @override
  String get catalogTitleChebyshevHalleyParam =>
      'Parâmetro de Chebyshev-Halley';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Lanterna nodal de Chebyshev';

  @override
  String get catalogTitleChenAttractor => 'Atrator de Chen';

  @override
  String get catalogTitleChenLeeAttractor => 'Atrator de Chen-Lee';

  @override
  String get catalogTitleChladniNodalField => 'Campo nodal de Chladni';

  @override
  String get catalogTitleChromaticArachnidLattice =>
      'Reticulado aracnídeo cromático';

  @override
  String get catalogTitleChuaSCircuit => 'Circuito de Chua';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'Espiral dupla do circuito de Chua';

  @override
  String get catalogTitleCircleInversionGasket =>
      'Gaxeta por inversão de círculos';

  @override
  String get catalogTitleCircleMapLyapunov => 'Lyapunov do mapa do círculo';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'Mapa conforme por empacotamento de círculos';

  @override
  String get catalogTitleCliffordArms => 'Braços de Clifford';

  @override
  String get catalogTitleCliffordAttractor => 'Atrator de Clifford';

  @override
  String get catalogTitleCliffordButterfly => 'Borboleta de Clifford';

  @override
  String get catalogTitleCliffordCoral => 'Coral de Clifford';

  @override
  String get catalogTitleCliffordCrystal => 'Cristal de Clifford';

  @override
  String get catalogTitleCliffordDisk => 'Disco de Clifford';

  @override
  String get catalogTitleCliffordDunes => 'Dunas de Clifford';

  @override
  String get catalogTitleCliffordFan => 'Leque de Clifford';

  @override
  String get catalogTitleCliffordFlame => 'Chama de Clifford';

  @override
  String get catalogTitleCliffordFlower => 'Flor de Clifford';

  @override
  String get catalogTitleCliffordGalaxy => 'Galáxia de Clifford';

  @override
  String get catalogTitleCliffordHearts => 'Corações de Clifford';

  @override
  String get catalogTitleCliffordInfinity => 'Infinito de Clifford';

  @override
  String get catalogTitleCliffordKnot => 'Nó de Clifford';

  @override
  String get catalogTitleCliffordLace => 'Renda de Clifford';

  @override
  String get catalogTitleCliffordMist => 'Névoa de Clifford';

  @override
  String get catalogTitleCliffordMoth => 'Mariposa de Clifford';

  @override
  String get catalogTitleCliffordNebula => 'Nebulosa de Clifford';

  @override
  String get catalogTitleCliffordOcean => 'Oceano de Clifford';

  @override
  String get catalogTitleCliffordRibbon => 'Fita de Clifford';

  @override
  String get catalogTitleCliffordRose => 'Rosa de Clifford';

  @override
  String get catalogTitleCliffordScroll => 'Espiral enrolada de Clifford';

  @override
  String get catalogTitleCliffordShell => 'Concha de Clifford';

  @override
  String get catalogTitleCliffordSpirals => 'Espirais de Clifford';

  @override
  String get catalogTitleCliffordStar => 'Estrela de Clifford';

  @override
  String get catalogTitleCliffordSwirl => 'Turbilhão de Clifford';

  @override
  String get catalogTitleCliffordTendrils => 'Gavinhas de Clifford';

  @override
  String get catalogTitleCliffordTornado => 'Tornado de Clifford';

  @override
  String get catalogTitleCliffordTorus => 'Toro de Clifford';

  @override
  String get catalogTitleCliffordVeil => 'Véu de Clifford';

  @override
  String get catalogTitleCliffordVortex => 'Vórtice de Clifford';

  @override
  String get catalogTitleCliffordWeb => 'Teia de Clifford';

  @override
  String get catalogTitleCliffordWhirl => 'Redemoinho de Clifford';

  @override
  String get catalogTitleCoagulationsB378S => 'Coagulações B378/S';

  @override
  String get catalogTitleCoiledCoil => 'Hélice enrolada';

  @override
  String get catalogTitleCollatzFractal => 'Fractal de Collatz';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'Corte de Julia do mapa de Hénon complexo';

  @override
  String get catalogTitleContusedFields => 'Campos marcados';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 =>
      'Jogo da Vida de Conway B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'Crescimento de coral (2D)';

  @override
  String get catalogTitleCoralGrowth3D => 'Crescimento de coral (3D)';

  @override
  String get catalogTitleCosecantJulia => 'Julia com cossecante';

  @override
  String get catalogTitleCosecantMandelbrot => 'Mandelbrot com cossecante';

  @override
  String get catalogTitleCoshJulia => 'Julia com cosh';

  @override
  String get catalogTitleCoshMandelbrot => 'Mandelbrot com cosh';

  @override
  String get catalogTitleCosineJulia => 'Julia com cosseno';

  @override
  String get catalogTitleCosineMandelbrot => 'Mandelbrot com cosseno';

  @override
  String get catalogTitleCotangentJulia => 'Julia com cotangente';

  @override
  String get catalogTitleCotangentMandelbrot => 'Mandelbrot com cotangente';

  @override
  String get catalogTitleCoulletAttractor => 'Atrator de Coullet';

  @override
  String get catalogTitleCoulletSystem => 'Sistema de Coullet';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'Rede de mapas logísticos acoplados';

  @override
  String get catalogTitleCubeFlake => 'Floco de cubos';

  @override
  String get catalogTitleCubicBurningShip => 'Burning Ship cúbico';

  @override
  String get catalogTitleCubicConnectednessLocus =>
      'Lugar de conexidade cúbico';

  @override
  String get catalogTitleCurvatureChaosGame => 'Jogo do caos por curvatura';

  @override
  String get catalogTitleCyclicCA => 'AC cíclico';

  @override
  String get catalogTitleCyclicCAN16 => 'AC cíclico (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'AC cíclico (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton => 'Autômato celular cíclico';

  @override
  String get catalogTitleCyclosorusFern => 'Samambaia Cyclosorus';

  @override
  String get catalogTitleDLAApproximation => 'DLA (aproximação)';

  @override
  String get catalogTitleDadrasAttractor => 'Atrator de Dadras';

  @override
  String get catalogTitleDamagedDoubleBrot => 'DoubleBrot danificado';

  @override
  String get catalogTitleDampedNewton => 'Newton amortecido';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'Dia e noite B3678/S34678';

  @override
  String get catalogTitleDayNight => 'Dia e noite';

  @override
  String get catalogTitleDeJongButterfly => 'de Jong: borboleta';

  @override
  String get catalogTitleDeJongCascade => 'de Jong: cascata';

  @override
  String get catalogTitleDeJongClassic => 'de Jong clássico';

  @override
  String get catalogTitleDeJongCloud => 'de Jong: nuvem';

  @override
  String get catalogTitleDeJongCoral => 'de Jong: coral';

  @override
  String get catalogTitleDeJongCrescent => 'de Jong: lua crescente';

  @override
  String get catalogTitleDeJongDouble => 'de Jong duplo';

  @override
  String get catalogTitleDeJongEye => 'de Jong: olho';

  @override
  String get catalogTitleDeJongFiligree => 'de Jong: filigrana';

  @override
  String get catalogTitleDeJongFlame => 'de Jong: chama';

  @override
  String get catalogTitleDeJongFlow => 'de Jong: fluxo';

  @override
  String get catalogTitleDeJongHurricane => 'de Jong: furacão';

  @override
  String get catalogTitleDeJongLeaf => 'de Jong: folha';

  @override
  String get catalogTitleDeJongMaze => 'de Jong: labirinto';

  @override
  String get catalogTitleDeJongMesh => 'de Jong: malha';

  @override
  String get catalogTitleDeJongPeacock => 'de Jong: pavão';

  @override
  String get catalogTitleDeJongPetals => 'de Jong: pétalas';

  @override
  String get catalogTitleDeJongRibbon => 'de Jong: fita';

  @override
  String get catalogTitleDeJongSpirals => 'de Jong: espirais';

  @override
  String get catalogTitleDeJongStorm => 'de Jong: tempestade';

  @override
  String get catalogTitleDeJongWeb => 'de Jong: teia';

  @override
  String get catalogTitleDeJongWhirlpool => 'de Jong: redemoinho';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'de Rham: família de curvas autoafins';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'Campo fractal da função eta de Dedekind';

  @override
  String get catalogTitleDeltoidFractal => 'Fractal de deltoide';

  @override
  String get catalogTitleDendriteJulia => 'Julia dendrito';

  @override
  String get catalogTitleDendriticTreeJulia => 'Julia árvore dendrítica';

  @override
  String get catalogTitleDequanLiAttractor => 'Atrator de Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'Ruptura dielétrica';

  @override
  String get catalogTitleDirichletEta => 'Eta de Dirichlet';

  @override
  String get catalogTitleDodecahedralKIFS => 'KIFS dodecaédrico';

  @override
  String get catalogTitleDomainColoring => 'Coloração de domínio';

  @override
  String get catalogTitleDomainWarpNebula =>
      'Nebulosa com deformação de domínio';

  @override
  String get catalogTitleDotLifeB3S023 => 'Vida pontilhada B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking =>
      'Empacotamento em espiral de Doyle';

  @override
  String get catalogTitleDragonCurve => 'Curva do dragão';

  @override
  String get catalogTitleDragonJulia => 'Julia dragão';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Vida de Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'Fractal de broca';

  @override
  String get catalogTitleDrosteSpiral => 'Espiral de Droste';

  @override
  String get catalogTitleDruidFractal => 'Fractal de druida';

  @override
  String get catalogTitleDualComplexFractal => 'Fractal de complexos duais';

  @override
  String get catalogTitleDualQuaternionJulia => 'Julia de quatérnios duais';

  @override
  String get catalogTitleDualSubstitutionTiling =>
      'Ladrilhamento por substituição dual';

  @override
  String get catalogTitleDuckyFractal => 'Fractal de Ducky';

  @override
  String get catalogTitleDuffingMap => 'Mapa de Duffing';

  @override
  String get catalogTitleDuffingOscillatorForced =>
      'Oscilador de Duffing forçado';

  @override
  String get catalogTitleEaten => 'Corroído';

  @override
  String get catalogTitleEdenGrowthModel => 'Modelo de crescimento de Eden';

  @override
  String get catalogTitleEightLifeB3S238 => 'Vida oito B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Fractal de Eisenstein';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'Campo modular da série de Eisenstein';

  @override
  String get catalogTitleElephantValleyJulia => 'Julia do vale dos elefantes';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'Mandelbrot exponencial aditivo';

  @override
  String get catalogTitleExponentialFractal => 'Fractal exponencial';

  @override
  String get catalogTitleExponentialJulia => 'Julia exponencial';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'Sobreposição de raios externos e equipotenciais';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'Mapa padrão de Chirikov';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'Armadilha de órbita: cruz';

  @override
  String get catalogTitleFareyDiagram => 'Diagrama de Farey';

  @override
  String get catalogTitleFatouDustJulia => 'Julia poeira de Fatou';

  @override
  String get catalogTitleFatouExponential => 'Exponencial de Fatou';

  @override
  String get catalogTitleFatouSet => 'Conjunto de Fatou';

  @override
  String get catalogTitleFeatherFractal => 'Fractal de pena';

  @override
  String get catalogTitleFeatherJulia => 'Julia pena';

  @override
  String get catalogTitleFeigenbaumLogisticMap =>
      'Mapa logístico de Feigenbaum';

  @override
  String get catalogTitleFibonacciConeBloom => 'Flor cônica de Fibonacci';

  @override
  String get catalogTitleFibonacciSpiralFractal =>
      'Fractal da espiral de Fibonacci';

  @override
  String get catalogTitleFibonacciWordFractal =>
      'Fractal da palavra de Fibonacci';

  @override
  String get catalogTitleFiligreeJulia => 'Julia filigrana';

  @override
  String get catalogTitleFishFractal => 'Fractal de peixe';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'Fractal de iteração de ponto fixo';

  @override
  String get catalogTitleFlockB3S12 => 'Bando B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'Julia flor';

  @override
  String get catalogTitleFlyingBirdJulia => 'Julia pássaro em voo';

  @override
  String get catalogTitleFordCircles => 'Círculos de Ford';

  @override
  String get catalogTitleFordCirclesCayleyDisc =>
      'Círculos de Ford (disco de Cayley)';

  @override
  String get catalogTitleForestFireCA => 'AC de incêndio florestal';

  @override
  String get catalogTitleForestFireModel => 'Modelo de incêndio florestal';

  @override
  String get catalogTitleFourWingAttractor => 'Atrator de quatro asas';

  @override
  String get catalogTitleFourWingChaotic => 'Caos de quatro asas';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'Metamorfose de motivo quádruplo';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'Antena fractal / Minkowski / Árvore em H';

  @override
  String get catalogTitleFractalCanopy => 'Copa fractal';

  @override
  String get catalogTitleFractalDream => 'Sonho fractal';

  @override
  String get catalogTitleFractalFlame => 'Chama fractal';

  @override
  String get catalogTitleFractalFlameV0Linear => 'Chama fractal V0 Linear';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic =>
      'Chama fractal V10 Hiperbólica';

  @override
  String get catalogTitleFractalFlameV11Diamond => 'Chama fractal V11 Diamante';

  @override
  String get catalogTitleFractalFlameV12Ex => 'Chama fractal V12 Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => 'Chama fractal V13 Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'Chama fractal V14 Curvada';

  @override
  String get catalogTitleFractalFlameV15Waves => 'Chama fractal V15 Ondas';

  @override
  String get catalogTitleFractalFlameV16Fisheye =>
      'Chama fractal V16 Olho de peixe';

  @override
  String get catalogTitleFractalFlameV17Popcorn => 'Chama fractal V17 Pipoca';

  @override
  String get catalogTitleFractalFlameV18Exponential =>
      'Chama fractal V18 Exponencial';

  @override
  String get catalogTitleFractalFlameV19Power => 'Chama fractal V19 Potência';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal =>
      'Chama fractal V1 Senoidal';

  @override
  String get catalogTitleFractalFlameV20Cosine => 'Chama fractal V20 Cosseno';

  @override
  String get catalogTitleFractalFlameV21Rings => 'Chama fractal V21 Anéis';

  @override
  String get catalogTitleFractalFlameV22Fan => 'Chama fractal V22 Leque';

  @override
  String get catalogTitleFractalFlameV23Blob =>
      'Chama fractal V23 Bolha irregular';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'Chama fractal V24 PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => 'Chama fractal V25 Leque 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 => 'Chama fractal V26 Anéis 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish => 'Chama fractal V27 Eyefish';

  @override
  String get catalogTitleFractalFlameV28Bubble => 'Chama fractal V28 Bolha';

  @override
  String get catalogTitleFractalFlameV29Cylinder =>
      'Chama fractal V29 Cilindro';

  @override
  String get catalogTitleFractalFlameV2Spherical => 'Chama fractal V2 Esférica';

  @override
  String get catalogTitleFractalFlameV30Perspective =>
      'Chama fractal V30 Perspectiva';

  @override
  String get catalogTitleFractalFlameV31Noise => 'Chama fractal V31 Ruído';

  @override
  String get catalogTitleFractalFlameV32JuliaN => 'Chama fractal V32 JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'Chama fractal V33 JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur => 'Chama fractal V34 Desfoque';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'Chama fractal V35 Desfoque gaussiano';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'Chama fractal V36 Desfoque radial';

  @override
  String get catalogTitleFractalFlameV37Pie =>
      'Chama fractal V37 Fatia de torta';

  @override
  String get catalogTitleFractalFlameV38Ngon =>
      'Chama fractal V38 Polígono de n lados';

  @override
  String get catalogTitleFractalFlameV39Curl => 'Chama fractal V39 Caracol';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'Chama fractal V3 Turbilhão';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'Chama fractal V40 Retângulos';

  @override
  String get catalogTitleFractalFlameV4Horseshoe =>
      'Chama fractal V4 Ferradura';

  @override
  String get catalogTitleFractalFlameV5Polar => 'Chama fractal V5 Polar';

  @override
  String get catalogTitleFractalFlameV6Handkerchief => 'Chama fractal V6 Lenço';

  @override
  String get catalogTitleFractalFlameV7Heart => 'Chama fractal V7 Coração';

  @override
  String get catalogTitleFractalFlameV8Disc => 'Chama fractal V8 Disco';

  @override
  String get catalogTitleFractalFlameV9Spiral => 'Chama fractal V9 Espiral';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'Curvas de interpolação fractal';

  @override
  String get catalogTitleFractalInterpolationRelief =>
      'Relevo de interpolação fractal';

  @override
  String get catalogTitleFractalSpirograph => 'Espirógrafo fractal';

  @override
  String get catalogTitleFractalTalbotCarpet => 'Tapete fractal de Talbot';

  @override
  String get catalogTitleFractalTerrainNoise => 'Ruído de terreno fractal';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'Mapa do cosseno complexo fracionário';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Replicador de Fredkin B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Conjunto limite fuchsiano / quase fuchsiano';

  @override
  String get catalogTitleGalaxyJulia => 'Julia galáxia';

  @override
  String get catalogTitleGammaFractal => 'Fractal gama';

  @override
  String get catalogTitleGaussMap => 'Mapa de Gauss';

  @override
  String get catalogTitleGaussianPrimeLattice =>
      'Reticulado de primos gaussianos';

  @override
  String get catalogTitleGeneralizedMcMullen => 'McMullen generalizado';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Atrator de Genesio-Tesi';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'AC de Gerhardt-Schuster-Tyson';

  @override
  String get catalogTitleGingerbreadmanMap => 'Mapa de Gingerbreadman';

  @override
  String get catalogTitleGloboToroidAttractor => 'Atrator globo-toroidal';

  @override
  String get catalogTitleGlynnFractal => 'Fractal de Glynn';

  @override
  String get catalogTitleGnarlB1S1 => 'Nó retorcido B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'Dragão dourado';

  @override
  String get catalogTitleGosperCurve => 'Curva de Gosper';

  @override
  String get catalogTitleGossamerJulia => 'Julia teia fina';

  @override
  String get catalogTitleGrainyJulia => 'Julia granulado';

  @override
  String get catalogTitleGrayScottRd => 'Reação-difusão de Gray-Scott';

  @override
  String get catalogTitleGreekCrossFractal => 'Fractal de cruz grega';

  @override
  String get catalogTitleGreenbergHastingsCA => 'AC de Greenberg-Hastings';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Borboleta de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCoralReef =>
      'Recife de coral de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Coroa de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Flores de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Galáxia de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Água-viva de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLace => 'Renda de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Lâmpada de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraMap => 'Mapa de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Polvo de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Pavão de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Hélice de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin =>
      'Ouriço-do-mar de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraShell => 'Concha de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Caveiras de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Espirais de Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Tempestade de Gumowski-Mira';

  @override
  String get catalogTitleGyroidEchoReliquary => 'Relicário de ecos do giroide';

  @override
  String get catalogTitleHTree => 'Árvore em H';

  @override
  String get catalogTitleHadleyCirculation => 'Circulação de Hadley';

  @override
  String get catalogTitleHalfMix23 => 'Meia mistura 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Fractal de Halley';

  @override
  String get catalogTitleHalvorsenAttractor => 'Atrator de Halvorsen';

  @override
  String get catalogTitleHeartFractal => 'Fractal de coração';

  @override
  String get catalogTitleHeartJulia => 'Julia coração';

  @override
  String get catalogTitleHenonHeilesEscapeBasins =>
      'Bacias de escape de Hénon–Heiles';

  @override
  String get catalogTitleThreeplyMap => 'Mapa de Threeply';

  @override
  String get catalogTitleHenonMap => 'Mapa de Hénon';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Anel de Herman / Faixa toroidal de Fatou';

  @override
  String get catalogTitleHermiteFractal => 'Fractal de Hermite';

  @override
  String get catalogTitleHexaflake => 'Hexafloco';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor =>
      'Atrator hipercaótico oculto';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'Família de bacias de raízes de ordem superior';

  @override
  String get catalogTitleHilbertCurve => 'Curva de Hilbert';

  @override
  String get catalogTitleHitomezashiStitching => 'Bordado Hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'Máquina de Hodgepodge';

  @override
  String get catalogTitleHodgepodgeMachineSpiral =>
      'Máquina de Hodgepodge (espiral)';

  @override
  String get catalogTitleHofstadterButterfly => 'Borboleta de Hofstadter';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'Vida de mel B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Atrator de Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'Fractal de Householder';

  @override
  String get catalogTitleHydrogenOrbital => 'Orbital de hidrogênio';

  @override
  String get catalogTitleHyperbolicChaosGame => 'Jogo do caos hiperbólico';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'Mandelbrot com cosseno hiperbólico';

  @override
  String get catalogTitleHyperbolicJulia => 'Julia hiperbólico';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'Mandelbrot com seno hiperbólico';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'Mandelbrot com tangente hiperbólica';

  @override
  String get catalogTitleHyperbolicTiling => 'Ladrilhamento hiperbólico';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'Newton hipercomplexo (quatérnios z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'Bolas de gelo B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'KIFS icosaédrico';

  @override
  String get catalogTitleIcosidodecahedralKIFS => 'KIFS icosidodecaédrico';

  @override
  String get catalogTitleIkedaMap => 'Mapa de Ikeda';

  @override
  String get catalogTitleImplicitAffineFractalSurface =>
      'Superfície fractal afim implícita';

  @override
  String get catalogTitleInfinityJulia => 'Julia infinito';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'Vida inversa B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'Mandelbrot inverso';

  @override
  String get catalogTitleInverseQuadratic => 'Quadrática inversa';

  @override
  String get catalogTitleInversionFoldLattice =>
      'Reticulado de dobras por inversão';

  @override
  String get catalogTitleInversiveLimitSet3D =>
      'Conjunto limite por inversão 3D';

  @override
  String get catalogTitleInvertedMengerSponge => 'Esponja de Menger invertida';

  @override
  String get catalogTitleJacobiSn => 'Sn de Jacobi';

  @override
  String get catalogTitleJacobiThetaFunctionField =>
      'Campo da função teta de Jacobi';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'Cubo de Jerusalém (seção 2D)';

  @override
  String get catalogTitleJerusalemCube3D => 'Cubo de Jerusalém 3D';

  @override
  String get catalogTitleJuliaDEGlow => 'Brilho DE de Julia';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'Ladrilhamento log-polar de Julia';

  @override
  String get catalogTitleJumpingJackJulia => 'Julia polichinelo';

  @override
  String get catalogTitleKIFSMengerSponge => 'Esponja de Menger KIFS';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'Tetraedro de Sierpiński KIFS';

  @override
  String get catalogTitleKIFSSnowflake3D => 'Floco de neve KIFS 3D';

  @override
  String get catalogTitleKaleidoscopeBasic => 'Caleidoscópio básico';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'Caleidoscópio de cristal';

  @override
  String get catalogTitleKaleidoscopeFlower => 'Caleidoscópio de flores';

  @override
  String get catalogTitleKaleidoscopeFractal => 'Caleidoscópio fractal';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'Caleidoscópio geométrico';

  @override
  String get catalogTitleKaleidoscopeJewel => 'Caleidoscópio de joias';

  @override
  String get catalogTitleKaleidoscopeJulia => 'Caleidoscópio de Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => 'Caleidoscópio de mandalas';

  @override
  String get catalogTitleKaleidoscopeNebula => 'Caleidoscópio de nebulosas';

  @override
  String get catalogTitleKaleidoscopeRays => 'Caleidoscópio de raios';

  @override
  String get catalogTitleKaleidoscopeRing => 'Caleidoscópio de anéis';

  @override
  String get catalogTitleKaleidoscopeRosette => 'Caleidoscópio de rosáceas';

  @override
  String get catalogTitleKaleidoscopeSnowflake =>
      'Caleidoscópio de flocos de neve';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'Caleidoscópio de espirais';

  @override
  String get catalogTitleKaleidoscopeStar => 'Caleidoscópio de estrelas';

  @override
  String get catalogTitleKaleidoscopeWave => 'Caleidoscópio de ondas';

  @override
  String get catalogTitleKaliMandala => 'Mandala de Kali';

  @override
  String get catalogTitleKickedHarperResonanceWeb =>
      'Teia de ressonância de Harper com impulsos';

  @override
  String get catalogTitleKickedRotator => 'Rotor com impulsos';

  @override
  String get catalogTitleKlausmeierVegetation => 'Vegetação de Klausmeier';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'Campo modular do invariante j de Klein';

  @override
  String get catalogTitleKleinianLimitSet => 'Conjunto limite kleiniano';

  @override
  String get catalogTitleKleinianSchottkyNecklace =>
      'Colar kleiniano / de Schottky';

  @override
  String get catalogTitleKochAntiSnowflake => 'Antifloco de neve de Koch';

  @override
  String get catalogTitleKochSnowflake => 'Floco de neve de Koch';

  @override
  String get catalogTitleLSystemPlantsTrees =>
      'Plantas e árvores de sistemas L';

  @override
  String get catalogTitleLaceworkJulia => 'Julia rendado';

  @override
  String get catalogTitleLacunaryNaturalBoundary => 'Fronteira natural lacunar';

  @override
  String get catalogTitleLaguerreFractal => 'Fractal de Laguerre';

  @override
  String get catalogTitleLambdaFractal => 'Fractal lambda';

  @override
  String get catalogTitleLambdaWFractal => 'Fractal lambda W';

  @override
  String get catalogTitleLandRushB35S234578 => 'Corrida por terras B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Formiga de Langton';

  @override
  String get catalogTitleLattesMapJuliaSet =>
      'Conjunto de Julia do mapa de Lattès';

  @override
  String get catalogTitleLegendreFractal => 'Fractal de Legendre';

  @override
  String get catalogTitleLevyCCurve => 'Curva em C de Lévy';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'Voo de Lévy / Trajetórias brownianas';

  @override
  String get catalogTitleLevyTapestry => 'Tapeçaria de Lévy';

  @override
  String get catalogTitleLichtenbergGrowth => 'Crescimento de Lichtenberg';

  @override
  String get catalogTitleLifeLikeB0123S => 'Tipo Jogo da Vida B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'Tipo Jogo da Vida B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'Tipo Jogo da Vida B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'Tipo Jogo da Vida B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'Tipo Jogo da Vida B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'Tipo Jogo da Vida B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'Tipo Jogo da Vida B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'Tipo Jogo da Vida B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'Tipo Jogo da Vida B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'Tipo Jogo da Vida B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'Tipo Jogo da Vida B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'Tipo Jogo da Vida B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'Tipo Jogo da Vida B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'Tipo Jogo da Vida B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'Tipo Jogo da Vida B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'Tipo Jogo da Vida B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'Tipo Jogo da Vida B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'Tipo Jogo da Vida B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'Vida sem morte B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'Julia relâmpago';

  @override
  String get catalogTitleLiuChaoticSystem => 'Sistema caótico de Liu';

  @override
  String get catalogTitleLiuChenAttractor => 'Atrator de Liu-Chen';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'Viver livre ou morrer B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => 'Fractal de espiral logarítmica';

  @override
  String get catalogTitleLogisticLyapunov => 'Lyapunov logístico';

  @override
  String get catalogTitleLongLifeB345S5 => 'Vida longa B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Atrator de Lorenz (2D)';

  @override
  String get catalogTitleLorenzSystem => 'Sistema de Lorenz';

  @override
  String get catalogTitleLoziClassic => 'Lozi clássico';

  @override
  String get catalogTitleLoziCompact => 'Lozi compacto';

  @override
  String get catalogTitleLoziEdge => 'Borda de Lozi';

  @override
  String get catalogTitleLoziMap => 'Mapa de Lozi';

  @override
  String get catalogTitleLoziSaddle => 'Sela de Lozi';

  @override
  String get catalogTitleLoziStrange => 'Lozi estranho';

  @override
  String get catalogTitleLoziWide => 'Lozi amplo';

  @override
  String get catalogTitleLuChenAttractor => 'Atrator de Lu-Chen';

  @override
  String get catalogTitleLuSystem => 'Sistema de Lü';

  @override
  String get catalogTitleLuminousFoldLattice =>
      'Reticulado de dobras luminosas';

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
  String get catalogTitleMagneticPendulum => 'Pêndulo magnético';

  @override
  String get catalogTitleManAirFire => 'Homem-ar-fogo';

  @override
  String get catalogTitleMandelJuliaDual => 'Mandel e Julia duais';

  @override
  String get catalogTitleMandelStepEscape => 'Escape por passos de Mandel';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'Mandelbar cúbico (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion =>
      'Inversão de forma do Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg =>
      'Curvatura média de Mandelbrot';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Brilho DE de Mandelbrot';

  @override
  String get catalogTitleMandelbrotHardgrad =>
      'Mandelbrot com gradiente abrupto';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Ladrilhamento log-polar de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mistura de Mandelbrot 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mistura de Mandelbrot 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mistura de Mandelbrot 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mistura de Mandelbrot 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mistura de Mandelbrot 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 =>
      'Mistura tripla de Mandelbrot 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 =>
      'Mistura tripla de Mandelbrot 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 =>
      'Mistura tripla de Mandelbrot 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mistura de Mandelbrot 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'Mistura tripla equilibrada de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'Mistura tripla fracionária de Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'Mistura tripla de Mandelbrot com cauda inversa';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'Mistura Mandelbrot-Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mistura Mandelbrot-Julia dendrítica';

  @override
  String get catalogTitleMandelbrotOrbitTrap =>
      'Armadilha de órbita de Mandelbrot';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'Tapete de percolação de Mandelbrot';

  @override
  String get catalogTitleMandelbrotSimple => 'Mandelbrot simples';

  @override
  String get catalogTitleMandelbrotStripeAverage =>
      'Média de faixas de Mandelbrot';

  @override
  String get catalogTitleMandelbrotTex => 'Textura de Mandelbrot';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Colares de Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'Fractal de Manowar';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong (clássico)';

  @override
  String get catalogTitleMartinHopalongCloud => 'Nuvem de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Cristal de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Diamante de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Galáxia de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Mosaico de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongRosette => 'Rosácea de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpider => 'Aranha de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Espiral de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongStorm => 'Tempestade de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongTight => 'Martin Hopalong compacto';

  @override
  String get catalogTitleMartinHopalongVortex => 'Vórtice de Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongWide => 'Martin Hopalong amplo';

  @override
  String get catalogTitleMatrixLogisticSpectrum =>
      'Espectro logístico matricial';

  @override
  String get catalogTitleMazeB3S12345 => 'Labirinto B3/S12345';

  @override
  String get catalogTitleMazeCA => 'AC de labirinto';

  @override
  String get catalogTitleMazeJulia => 'Julia labirinto';

  @override
  String get catalogTitleMazeWithMiceB37S12345 =>
      'Labirinto com ratos B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'Mapa de McMullen';

  @override
  String get catalogTitleMcWorterSPentigree => 'Pentigree de McWorter';

  @override
  String get catalogTitleMedusaJulia => 'Julia medusa';

  @override
  String get catalogTitleMengerCross3D => 'Cruz de Menger 3D';

  @override
  String get catalogTitleMengerGeode => 'Geodo de Menger';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'Esponja de Menger (seção 2D)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Esponja de Menger (corte 3D)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'Julia de seno meromorfo (z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'Predador e presa de Mimura-Murray';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Função ponto de interrogação de Minkowski / Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot =>
      'Mistura degenerada (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Ninho de ecos de Möbius';

  @override
  String get catalogTitleMobiusRotationAngle07 =>
      'Ângulo de rotação de Möbius 0,7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'Julia da transformação de Möbius';

  @override
  String get catalogTitleModularTimesTable => 'Tabuada modular';

  @override
  String get catalogTitleMondrianSubdivision => 'Subdivisão de Mondrian';

  @override
  String get catalogTitleMooreCurve => 'Curva de Moore';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Atrator de Moore-Spiegel';

  @override
  String get catalogTitleMoselySnowflake => 'Floco de neve de Mosely';

  @override
  String get catalogTitleMoselySnowflakeHeavier =>
      'Floco de neve de Mosely (mais pesado)';

  @override
  String get catalogTitleMoveB368S245 => 'Movimento B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'Cascata de plasma multifractal';

  @override
  String get catalogTitleMultiminSlice00 => 'Corte Multimin 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Corte Multimin 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Corte Multimin 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Corte Multimin 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Corte cúbico Multirot';

  @override
  String get catalogTitleMultirotSixPlaneCut => 'Corte Multirot em seis planos';

  @override
  String get catalogTitleNearBoundaryJulia => 'Julia perto da fronteira';

  @override
  String get catalogTitleNearElephantJulia => 'Julia perto do elefante';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot (aprox.)';

  @override
  String get catalogTitleNewtonCosineEscape => 'Escape de Newton com cosseno';

  @override
  String get catalogTitleNewtonFlowStreamlines =>
      'Linhas de corrente do fluxo de Newton';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Fractal de Newton (z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Fractal de Newton (z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Atrator de Newton-Leipnik';

  @override
  String get catalogTitleNewtonParameterPlane =>
      'Plano de parâmetros de Newton';

  @override
  String get catalogTitleNorthernLightJulia => 'Julia aurora boreal';

  @override
  String get catalogTitleNoseHooverAttractor => 'Atrator de Nosé-Hoover';

  @override
  String get catalogTitleNovaCubic => 'Nova cúbico';

  @override
  String get catalogTitleNovaCubicJulia => 'Julia de Nova cúbico';

  @override
  String get catalogTitleNovaDegree5 => 'Nova de grau 5';

  @override
  String get catalogTitleNovaDegree5Julia => 'Julia de Nova de grau 5';

  @override
  String get catalogTitleOctahedralCrystalBloom => 'Flor de cristal octaédrico';

  @override
  String get catalogTitleOctahedronFlake => 'Floco de octaedros';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'Armadilha de órbita: hipocicloide de 3 cúspides';

  @override
  String get catalogTitleOrbitTrap5PointStar =>
      'Armadilha de órbita: estrela de 5 pontas';

  @override
  String get catalogTitleOrbitTrapAstroid => 'Armadilha de órbita: astroide';

  @override
  String get catalogTitleOrbitTrapCardioid => 'Armadilha de órbita: cardioide';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'Armadilha de órbita: hastes circulares de Pickover';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'Armadilha de órbita: composição de várias formas';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'Armadilha de órbita: anéis concêntricos';

  @override
  String get catalogTitleOrbitTrapCross => 'Armadilha de órbita: cruz';

  @override
  String get catalogTitleOrbitTrapEpicycloid =>
      'Armadilha de órbita: epicicloide';

  @override
  String get catalogTitleOrbitTrapFieldLines =>
      'Armadilha de órbita: linhas de campo';

  @override
  String get catalogTitleOrbitTrapHeartCurve =>
      'Armadilha de órbita: curva de coração';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'Armadilha de órbita: reticulado hexagonal';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'Armadilha de órbita: reta do eixo imaginário';

  @override
  String get catalogTitleOrbitTrapLemniscate =>
      'Armadilha de órbita: lemniscata';

  @override
  String get catalogTitleOrbitTrapLimacon => 'Armadilha de órbita: limaçon';

  @override
  String get catalogTitleOrbitTrapPoint => 'Armadilha de órbita: ponto';

  @override
  String get catalogTitleOrbitTrapPointCustom =>
      'Armadilha de órbita: ponto personalizado';

  @override
  String get catalogTitleOrbitTrapPointOrigin =>
      'Armadilha de órbita: ponto de origem';

  @override
  String get catalogTitleOrbitTrapRealAxisLine =>
      'Armadilha de órbita: reta do eixo real';

  @override
  String get catalogTitleOrbitTrapRing => 'Armadilha de órbita: anel';

  @override
  String get catalogTitleOrbitTrapRoseCurve =>
      'Armadilha de órbita: curva de rosa';

  @override
  String get catalogTitleOrbitTrapSpiral => 'Armadilha de órbita: espiral';

  @override
  String get catalogTitleOrbitTrapSquare => 'Armadilha de órbita: quadrado';

  @override
  String get catalogTitleOrbitTrapSquareLattice =>
      'Armadilha de órbita: reticulado quadrado';

  @override
  String get catalogTitleOrbitTrapTextA => 'Armadilha de órbita: texto A';

  @override
  String get catalogTitleOrbitTrapTextM => 'Armadilha de órbita: texto M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'Ostrowski ao quadrado (ordem 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli =>
      'Anéis p-ádicos de Mandelbrot';

  @override
  String get catalogTitlePaperfoldingCurveAtlas =>
      'Atlas de curvas de dobradura de papel';

  @override
  String get catalogTitlePappusChain => 'Cadeia de Pappus';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'Julia pétala parabólica (Leau-Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'Fractais numéricos de Pascal / Ulam';

  @override
  String get catalogTitlePeanoCurve => 'Curva de Peano';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'Vida de pedestre B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Ladrilhamento de Penrose (P3)';

  @override
  String get catalogTitlePentaflake => 'Pentafloco';

  @override
  String get catalogTitlePercolationCluster => 'Aglomerado de percolação';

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
  String get catalogTitlePerpBSCubicJulia => 'Julia de BS cúbico perp.';

  @override
  String get catalogTitlePerpendicularBS4 => 'BS⁴ perpendicular';

  @override
  String get catalogTitlePerpendicularBS5 => 'BS⁵ perpendicular';

  @override
  String get catalogTitlePerpendicularBSCubic => 'BS cúbico perpendicular';

  @override
  String get catalogTitlePerpendicularBSJulia => 'Julia de BS perpendicular';

  @override
  String get catalogTitlePerpendicularBuffalo => 'Buffalo perpendicular';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'Burning Ship perpendicular';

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
      'Julia de Ship perpendicular';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Atrator de Peter de Jong';

  @override
  String get catalogTitlePhasePortrait => 'Retrato de fase';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Julia de Phoenix';

  @override
  String get catalogTitlePickoverBiomorph => 'Biomorfo de Pickover';

  @override
  String get catalogTitlePinwheelTiling => 'Ladrilhamento de cataventos';

  @override
  String get catalogTitlePlowWorldB378S012345678 =>
      'Mundo arado B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling =>
      'Ladrilhamento do disco de Poincaré';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Híbrido de Pola e Sierpiński';

  @override
  String get catalogTitlePolarCowlick => 'Redemoinho polar';

  @override
  String get catalogTitlePolygonWhirlPentagon =>
      'Redemoinho poligonal (pentágono)';

  @override
  String get catalogTitlePolygonWhirlSquare =>
      'Redemoinho poligonal (quadrado)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'Campo de Julia do polilogaritmo';

  @override
  String get catalogTitlePopcornFractal => 'Fractal pipoca';

  @override
  String get catalogTitlePowerSumFractal => 'Fractal de soma de potências';

  @override
  String get catalogTitlePrison => 'Prisão';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Colcha ternária de Prouhet';

  @override
  String get catalogTitlePseudoKleinian => 'Pseudokleiniano';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'Pseudovida B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'Esfera quebra-cabeça';

  @override
  String get catalogTitlePythagorasCubeTree => 'Árvore de cubos de Pitágoras';

  @override
  String get catalogTitlePythagoreanTree => 'Árvore pitagórica';

  @override
  String get catalogTitleQExponentialJuliaField =>
      'Campo de Julia q-exponencial';

  @override
  String get catalogTitleQiChaoticSystem => 'Sistema caótico de Qi';

  @override
  String get catalogTitleQiChenAttractor => 'Atrator de Qi-Chen';

  @override
  String get catalogTitleQuadraticKochIsland => 'Ilha de Koch quadrática';

  @override
  String get catalogTitleQuasicrystalInterference =>
      'Interferência de quasicristais';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'Julia de quatérnios (corte 2D)';

  @override
  String get catalogTitleQuaternionJulia3D => 'Julia de quatérnios 3D';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'Mandelbrot de quatérnios 3D';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Atrator de Rabinovich-Fabrikant';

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
      'Raios de filotaxia racional';

  @override
  String get catalogTitleRauzyFractal => 'Fractal de Rauzy';

  @override
  String get catalogTitleRayleighBenardAttractor =>
      'Atrator de Rayleigh-Bénard';

  @override
  String get catalogTitleRecursiveAqueduct => 'Aqueduto recursivo';

  @override
  String get catalogTitleRecursiveArcanaFrames =>
      'Molduras recursivas dos arcanos';

  @override
  String get catalogTitleRecursiveCubeFrame => 'Armação de cubo recursiva';

  @override
  String get catalogTitleRecursiveOctagramField =>
      'Campo de octagramas recursivos';

  @override
  String get catalogTitleRecursivePagoda => 'Pagode recursivo';

  @override
  String get catalogTitleRecursiveRingCircles => 'Círculos em anéis recursivos';

  @override
  String get catalogTitleRecursiveStarRosette =>
      'Rosácea de estrelas recursivas';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'Lente gravitacional relativística de buraco negro';

  @override
  String get catalogTitleRepTileExplorer =>
      'Explorador de ladrilhos autorreplicantes';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'Replicador 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'Replicador B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'AC replicador';

  @override
  String get catalogTitleRidgedFractalMountains =>
      'Montanhas fractais com cristas';

  @override
  String get catalogTitleRiemannZetaFractal =>
      'Fractal da função zeta de Riemann';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Bacias de Newton da função zeta de Riemann';

  @override
  String get catalogTitleRikitakeDynamo => 'Dínamo de Rikitake';

  @override
  String get catalogTitleRingOfRings => 'Anel de anéis';

  @override
  String get catalogTitleRobinsonAttractor => 'Atrator de Robinson';

  @override
  String get catalogTitleRosslerAttractor => 'Atrator de Rössler';

  @override
  String get catalogTitleRosslerAttractor2D => 'Atrator de Rössler (2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Atrator de Rucklidge';

  @override
  String get catalogTitleRule150LinearCA => 'AC linear da regra 150';

  @override
  String get catalogTitleRule90LinearCA => 'AC linear da regra 90';

  @override
  String get catalogTitleSakaryaAttractor => 'Atrator de Sakarya';

  @override
  String get catalogTitleSchottkyLimitSet => 'Conjunto limite de Schottky';

  @override
  String get catalogTitleSchroderSFractal => 'Fractal de Schröder';

  @override
  String get catalogTitleScrollWavesAttractor => 'Atrator de ondas em espiral';

  @override
  String get catalogTitleSeahorseValleyJulia =>
      'Julia do vale dos cavalos-marinhos';

  @override
  String get catalogTitleSeashellHorn => 'Chifre de concha marinha';

  @override
  String get catalogTitleSecantCosecantMap => 'Mapa secante/cossecante';

  @override
  String get catalogTitleSecantFractal => 'Fractal de secante';

  @override
  String get catalogTitleSecantJulia => 'Julia com secante';

  @override
  String get catalogTitleSecantMandelbrot => 'Mandelbrot com secante';

  @override
  String get catalogTitleSeedsCA => 'AC de sementes';

  @override
  String get catalogTitleSeedsCAB2S => 'AC de sementes B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'Fractal autoafim de tipo finito';

  @override
  String get catalogTitleServiettesB234S => 'Guardanapos B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'Julia do módulo da forma';

  @override
  String get catalogTitleSharkFin => 'Barbatana de tubarão';

  @override
  String get catalogTitleShimizuMoriokaAttractor =>
      'Atrator de Shimizu-Morioka';

  @override
  String get catalogTitleSiegelDiskJulia => 'Julia com disco de Siegel';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Ponta de flecha de Sierpiński';

  @override
  String get catalogTitleSierpinskiCarpet => 'Tapete de Sierpiński';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Julia da curva de Sierpiński';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'Julia racional de Sierpiński';

  @override
  String get catalogTitleSierpinskiOctahedron3D => 'Octaedro de Sierpiński 3D';

  @override
  String get catalogTitleSierpinskiPentagon => 'Pentágono de Sierpiński';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Tetraedro de Sierpiński (projeção 2D)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Triângulo de Sierpiński';

  @override
  String get catalogTitleSineJulia => 'Julia com seno';

  @override
  String get catalogTitleSineMandelbrot => 'Mandelbrot com seno';

  @override
  String get catalogTitleSineMapLyapunov => 'Lyapunov do mapa do seno';

  @override
  String get catalogTitleSingularity => 'Singularidade';

  @override
  String get catalogTitleSinhFractal => 'Fractal de sinh';

  @override
  String get catalogTitleSinhJulia => 'Julia com sinh';

  @override
  String get catalogTitleSinhMandelbrot => 'Mandelbrot com sinh';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'Bolha lenta B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'Manchas lentas B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'Cristal de neve';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'Flocos de neve B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'Fractal espacial';

  @override
  String get catalogTitleSparseDustJulia => 'Julia poeira esparsa';

  @override
  String get catalogTitleSphereflake => 'Floco de esferas';

  @override
  String get catalogTitleSphericalChaosGame => 'Jogo do caos esférico';

  @override
  String get catalogTitleSphinxTiling => 'Ladrilhamento de esfinges';

  @override
  String get catalogTitleSpiderFractal => 'Fractal de aranha';

  @override
  String get catalogTitleSpiderJulia => 'Julia aranha';

  @override
  String get catalogTitleSpiralJulia => 'Julia espiral';

  @override
  String get catalogTitleSplitComplexFractal =>
      'Fractal de complexos hiperbólicos';

  @override
  String get catalogTitleSpringJulia => 'Julia mola';

  @override
  String get catalogTitleSprottCaseA => 'Sprott caso A';

  @override
  String get catalogTitleSprottCaseB => 'Sprott caso B';

  @override
  String get catalogTitleSprottCaseC => 'Sprott caso C';

  @override
  String get catalogTitleSprottCaseD => 'Sprott caso D';

  @override
  String get catalogTitleSprottCaseE => 'Sprott caso E';

  @override
  String get catalogTitleSprottCaseF => 'Sprott caso F';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'Modelo de Turing de quadrados estáveis';

  @override
  String get catalogTitleStainsB3678S235678 => 'Manchas B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov => 'Mapa padrão (Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'Mapa padrão (Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'Mapa padrão K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'Mapa padrão K=6.0';

  @override
  String get catalogTitleStarJulia => 'Julia estrela';

  @override
  String get catalogTitleSteffensenOrder8 => 'Steffensen de ordem 8';

  @override
  String get catalogTitleSteinerChain => 'Cadeia de Steiner';

  @override
  String get catalogTitleStrangeNonchaoticAttractor =>
      'Atrator estranho não caótico';

  @override
  String get catalogTitleSubstitutionDiffractionField =>
      'Campo de difração por substituição';

  @override
  String get catalogTitleSuperexponential => 'Superexponencial';

  @override
  String get catalogTitleSuperformulaBloom => 'Flor da superfórmula';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'Metamorfose superfractal (IFS aleatório)';

  @override
  String get catalogTitleSvenssonArc => 'Arco de Svensson';

  @override
  String get catalogTitleSvenssonAttractor => 'Atrator de Svensson';

  @override
  String get catalogTitleSvenssonBay => 'Baía de Svensson';

  @override
  String get catalogTitleSvenssonBloom => 'Flor de Svensson';

  @override
  String get catalogTitleSvenssonClassic => 'Svensson clássico';

  @override
  String get catalogTitleSvenssonCoral => 'Coral de Svensson';

  @override
  String get catalogTitleSvenssonCyclone => 'Ciclone de Svensson';

  @override
  String get catalogTitleSvenssonDisk => 'Disco de Svensson';

  @override
  String get catalogTitleSvenssonEye => 'Olho de Svensson';

  @override
  String get catalogTitleSvenssonFan => 'Leque de Svensson';

  @override
  String get catalogTitleSvenssonHalo => 'Halo de Svensson';

  @override
  String get catalogTitleSvenssonIris => 'Íris de Svensson';

  @override
  String get catalogTitleSvenssonLace => 'Renda de Svensson';

  @override
  String get catalogTitleSvenssonMandala => 'Mandala de Svensson';

  @override
  String get catalogTitleSvenssonMist => 'Névoa de Svensson';

  @override
  String get catalogTitleSvenssonNet => 'Rede de Svensson';

  @override
  String get catalogTitleSvenssonPetals => 'Pétalas de Svensson';

  @override
  String get catalogTitleSvenssonStorm => 'Tempestade de Svensson';

  @override
  String get catalogTitleSvenssonTornado => 'Tornado de Svensson';

  @override
  String get catalogTitleSvenssonTwist => 'Torção de Svensson';

  @override
  String get catalogTitleSvenssonWave => 'Onda de Svensson';

  @override
  String get catalogTitleSwirlJulia => 'Julia turbilhão';

  @override
  String get catalogTitleSymmetricIcon => 'Ícone simétrico';

  @override
  String get catalogTitleTORTOISEToroidalFractal => 'Fractal toroidal TORTOISE';

  @override
  String get catalogTitleTSUCSAttractor => 'Atrator TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'Fractal do esquadro em T';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi / Manjar branco / Escada do diabo';

  @override
  String get catalogTitleTalisFractal => 'Fractal de Talis';

  @override
  String get catalogTitleTamariAttractor => 'Atrator de Tamari';

  @override
  String get catalogTitleTangentFractal => 'Fractal de tangente';

  @override
  String get catalogTitleTangentJulia => 'Julia com tangente';

  @override
  String get catalogTitleTangentMandelbrot => 'Mandelbrot com tangente';

  @override
  String get catalogTitleTanhJulia => 'Julia com tanh';

  @override
  String get catalogTitleTanhMandelbrot => 'Mandelbrot com tanh';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Fractal da série de Taylor';

  @override
  String get catalogTitleTempestAuroraTides => 'Marés da aurora tempestuosa';

  @override
  String get catalogTitleTentMap => 'Mapa da tenda';

  @override
  String get catalogTitleTerdragon => 'Terdragon';

  @override
  String get catalogTitleTernaryCayleyLumen => 'Lume ternário de Cayley';

  @override
  String get catalogTitleTessarineJulia => 'Julia de tessarinas';

  @override
  String get catalogTitleTetrahedralOrbitLantern =>
      'Lanterna de órbita tetraédrica';

  @override
  String get catalogTitleTetrationFractal => 'Fractal de tetração';

  @override
  String get catalogTitleTgladSFormula => 'Fórmula de Tglad';

  @override
  String get catalogTitleTheHatMonotile => 'Monoladrilho The Hat';

  @override
  String get catalogTitleTheSpectreMonotile => 'Monoladrilho The Spectre';

  @override
  String get catalogTitleThistleJulia => 'Julia cardo';

  @override
  String get catalogTitleThomaePopcornFunction => 'Função pipoca de Thomae';

  @override
  String get catalogTitleThomasAttractor => 'Atrator de Thomas';

  @override
  String get catalogTitleThueMorseQuilt => 'Colcha de Thue-Morse';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'Mandelbulb modulado no tempo';

  @override
  String get catalogTitleTinkerbellClassic => 'Tinkerbell clássico';

  @override
  String get catalogTitleTinkerbellDistorted => 'Tinkerbell distorcido';

  @override
  String get catalogTitleTinkerbellMap => 'Mapa de Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'Anel de Tinkerbell';

  @override
  String get catalogTitleTinkerbellWing => 'Asa de Tinkerbell';

  @override
  String get catalogTitleTranscendentalSin => 'Seno transcendental';

  @override
  String get catalogTitleTricornCubic => 'Tricorn cúbico';

  @override
  String get catalogTitleTricornCubicJulia => 'Julia de Tricorn cúbico';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'Ladrilhamento log-polar de Tricorn';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Mosaico fractal de Truchet';

  @override
  String get catalogTitleTurmite => 'Turmita';

  @override
  String get catalogTitleTwinDragon => 'Dragão gêmeo';

  @override
  String get catalogTitleTwinSpiralJulia => 'Julia espiral dupla';

  @override
  String get catalogTitleTwistedRingCircles => 'Círculos em anéis torcidos';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Autômatos de Ulam-Warburton / de palitos';

  @override
  String get catalogTitleUndefinedFractal => 'Fractal indefinido';

  @override
  String get catalogTitleVase => 'Vaso';

  @override
  String get catalogTitleVicsekFractal => 'Fractal de Vicsek';

  @override
  String get catalogTitleVirialFractal => 'Fractal do virial';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Filotaxia de Vogel';

  @override
  String get catalogTitleVoronoiFractalCrackle =>
      'Craquelado fractal de Voronoi';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'Visualizador de bacias de Wada / crivadas';

  @override
  String get catalogTitleWalledCitiesB45678S2345 =>
      'Cidades muradas B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Atrator de Wang-Sun';

  @override
  String get catalogTitleWangSunCangAttractor => 'Atrator de Wang-Sun-Cang';

  @override
  String get catalogTitleWashedAway => 'Levado pela água';

  @override
  String get catalogTitleWeierstrassElliptic =>
      'Função elíptica de Weierstrass';

  @override
  String get catalogTitleWeierstrassFunction => 'Função de Weierstrass';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Função de Weierstrass (a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Raízes de Weierstrass';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'Conjunto limite de pérolas de um nó selvagem';

  @override
  String get catalogTitleWolframRule30 => 'Regra 30 de Wolfram';

  @override
  String get catalogTitleXORMunchingSquares => 'Quadrados devoradores XOR';

  @override
  String get catalogTitleYuWangAttractor => 'Atrator de Yu-Wang';

  @override
  String get catalogTitleZOrderCurveMorton => 'Curva em Z (Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'Mapa de Zaslavskii';

  @override
  String get catalogTitleZaslavskyMap => 'Mapa de Zaslavsky';

  @override
  String get catalogTitleZhouChenAttractor => 'Atrator de Zhou-Chen';

  @override
  String get catalogTitleZigZagJulia => 'Julia zigue-zague';

  @override
  String get catalogTitleZonePlateMoire => 'Moiré de placa de zonas';

  @override
  String get tabExplore => 'Explorar';

  @override
  String get gaussianWalk => 'Caminhar';

  @override
  String get gaussianZoomIn => 'Ampliar';

  @override
  String get gaussianZoomOut => 'Reduzir';

  @override
  String get gaussianMapOnly =>
      'Mapa exato em domínio limitado. A caminhada e a busca de componentes ainda não estão disponíveis.';

  @override
  String gaussianDomain(int bound) {
    return 'Domínio calculado B=$bound: −B ≤ a,b ≤ B; fora dele, nada foi calculado';
  }

  @override
  String get gaussianComputing => 'Calculando primos exatos…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count primos exatos',
      one: '1 primo exato',
      zero: '0 primos exatos',
    );
    return 'Pronto: $_temp0';
  }

  @override
  String get gaussianError =>
      'Falha no cálculo. Tente de novo ou reduza o domínio.';

  @override
  String get gaussianBound => 'Semilargura do domínio B (1–128)';

  @override
  String get gaussianInvalidBound => 'Digite um número inteiro de 1 a 128.';

  @override
  String get gaussianCoordinates => 'Digite coordenadas inteiras para a e b.';

  @override
  String get gaussianSelect => 'Selecionar candidato';

  @override
  String get gaussianSetStart => 'Definir início';

  @override
  String get gaussianStepLimit => 'Passo máximo ao quadrado';

  @override
  String get gaussianPlay => 'Iniciar aumento do raio';

  @override
  String get gaussianPause => 'Pausar aumento do raio';

  @override
  String get gaussianStep => 'Avançar até o candidato';

  @override
  String get gaussianUndo => 'Desfazer passo';

  @override
  String get gaussianResetPath => 'Reiniciar trajeto';

  @override
  String get gaussianBoundaryUnknown => ' · pode continuar além da borda';

  @override
  String get gaussianBoundaryContained =>
      ' · sem contato detectado com a borda';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps passos',
      one: '1 passo',
      zero: '0 passos',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size primos',
      one: '1 primo',
      zero: '0 primos',
    );
    return 'Trajeto: $_temp0 · componente: $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps passos',
      one: '1 passo',
      zero: '0 passos',
    );
    return 'Início: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'Candidato: ($a, $b) · norma $norm · $state';
  }

  @override
  String get gaussianPrime => 'Primo gaussiano';

  @override
  String get gaussianComposite => 'não é primo gaussiano';

  @override
  String get gaussianUncomputed => 'não calculado — fora do domínio';

  @override
  String get gaussianUnavailable =>
      'Efeitos, comparação e Fourier só estão disponíveis no modo Explorar.';

  @override
  String get gaussianAbout => 'Sobre a matemática';

  @override
  String get gaussianMath =>
      'Fora dos eixos, a+bi é primo quando a²+b² é um primo comum. Sobre um eixo, o valor absoluto da coordenada não nula deve ser primo e congruente a 3 módulo 4. Excluem-se a origem e as unidades. Este mapa finito não pode comprovar um teorema sobre um fosso infinito.';

  @override
  String get quaternionBack => 'Voltar ao mapa gaussiano';

  @override
  String get quaternionTitle => 'Corte de quatérnios de norma prima';

  @override
  String quaternionDisclosure(int slice) {
    return 'Pontos inteiros (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² é um primo comum; apenas o corte com d fixo.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'Seleção: ($a, $b, $c, $d) · norma $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps passos',
      one: '1 passo',
      zero: '0 passos',
    );
    return 'Caminhada: $_temp0 · componente $size · apenas d=$slice fixo · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => 'pode continuar além da borda';

  @override
  String get quaternionBoundaryContained => 'dentro dos limites';

  @override
  String quaternionStepLimit(int limit) {
    return 'Limite do passo ao quadrado: $limit';
  }

  @override
  String get quaternionStep => 'Avançar';

  @override
  String get quaternionUndo => 'Desfazer passo';

  @override
  String get quaternionResetPath => 'Reiniciar trajeto';

  @override
  String get quaternionCapture => 'Capturar PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'Mude para a vista 3D para capturar o gráfico em PNG.';

  @override
  String get quaternionCaptured => 'Vista com d fixo capturada em PNG';

  @override
  String get quaternionDecreaseSlice => 'Diminuir d fixo';

  @override
  String get quaternionIncreaseSlice => 'Aumentar d fixo';

  @override
  String get quaternionCoordinateList => 'Lista de coordenadas';

  @override
  String get quaternionView3d => 'Vista 3D';

  @override
  String get quaternionResetView => 'Redefinir vista';

  @override
  String get quaternionNormLegend =>
      'Legenda da norma: exibem-se normas que são primos comuns. Girar a câmera muda a projeção, não os pontos do conjunto.';

  @override
  String get quaternionPointsSemantic =>
      'Pontos de quatérnios de norma prima. Use as setas para girar e a lista de coordenadas para selecionar pontos sobrepostos.';

  @override
  String get quaternionListSemantic =>
      'Coordenadas de quatérnios de norma prima. Ative uma linha para visualizar um ponto.';

  @override
  String get tabFavorites => 'Favoritos';

  @override
  String get tabSettings => 'Configurações';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsLanguageSaveFailed =>
      'Não foi possível salvar o idioma. Tente novamente.';

  @override
  String get settingsPreferenceSaveFailed =>
      'Não foi possível salvar esta alteração. Tente novamente.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get catalogTitle => 'Catálogo de fractais';

  @override
  String get semanticExploreCatalog => 'Explorar catálogo';

  @override
  String get viewerBackToCatalog => 'Voltar ao catálogo';

  @override
  String get viewerAddToFavorites => 'Adicionar aos favoritos';

  @override
  String get viewerRemoveFromFavorites => 'Remover dos favoritos';

  @override
  String get autoExploreSaveView => 'Salvar esta vista';

  @override
  String get viewerAddedToFavorites => 'Adicionado aos favoritos';

  @override
  String get viewerRemovedFromFavorites => 'Removido dos favoritos';

  @override
  String get catalogFavoriteSaveFailed =>
      'Não foi possível salvar a alteração nos favoritos. Tente novamente.';

  @override
  String get catalogStartHere => 'Comece aqui';

  @override
  String get catalogRecent => 'Recentes';

  @override
  String get catalogAllDimensions => 'Todas as dimensões';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'Filtro de dimensão: $value';
  }

  @override
  String get catalogDimensionFilterHint => 'Abre um menu';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'Buscar por nome, fórmula ou família';

  @override
  String get catalogNameFormulaOrFamily => 'Nome, fórmula ou família';

  @override
  String get catalogSearchHint => 'Buscar fractais';

  @override
  String get catalogFavoritesEmpty =>
      'Nenhum favorito ainda. Toque na estrela de um fractal para guardá-lo aqui.';

  @override
  String get catalogRecentEmpty =>
      'Você ainda não abriu nenhum fractal. Os que abrir aparecerão aqui.';

  @override
  String get catalogGoToExplore => 'Ir para Explorar';

  @override
  String get catalogSearchEmpty => 'Nenhum fractal corresponde à busca.';

  @override
  String get catalogSearchSuggestion =>
      'Tente o nome de uma família, como Julia ou Lyapunov.';

  @override
  String get catalogApproximatePreview =>
      'Prévia aproximada, com qualidade reduzida';

  @override
  String get catalogApproximatePreviewShort => 'Prévia aproximada';

  @override
  String get catalogMathDetails => 'Fórmula e limites';

  @override
  String get actionClearSearch => 'Limpar busca';

  @override
  String get catalogClearFilters => 'Limpar tudo';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
      zero: '0 resultados',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'Visualizador de fractais';

  @override
  String get semanticFractalCanvas => 'Área interativa do fractal';

  @override
  String get controlsTitle => 'Controles';

  @override
  String get presetsTitle => 'Predefinições';

  @override
  String get batchExportTitle => 'Exportação em lote';

  @override
  String get batchExportAllPresets => 'Exportar todas as predefinições';

  @override
  String get batchExportPreparing => 'Preparando…';

  @override
  String get batchExportCancelling => 'Cancelando…';

  @override
  String get batchExportCancelled => 'Cancelado';

  @override
  String get batchExportDone => 'Concluído';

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
          '$count imagens não foram copiadas para a galeria (salvas apenas na pasta do app).',
      one:
          '$count imagem não foi copiada para a galeria (salva apenas na pasta do app).',
      zero:
          '0 imagens não foram copiadas para a galeria (salvas apenas na pasta do app).',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => 'Não há predefinições para exportar.';

  @override
  String get batchExportSavedTo => 'Salvo em:';

  @override
  String get batchExportContactSheet => 'Folha de contato';

  @override
  String get batchExportCancel => 'Cancelar';

  @override
  String get actionClose => 'Fechar';

  @override
  String get actionDismiss => 'Dispensar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionApply => 'Aplicar';

  @override
  String get builtInPresets => 'Do app';

  @override
  String get userPresets => 'Suas predefinições';

  @override
  String get loadingPresets => 'Carregando predefinições…';

  @override
  String get noUserPresets => 'Nenhuma predefinição salva ainda.';

  @override
  String get presetsLoadFailed => 'Não foi possível carregar as predefinições.';

  @override
  String get savePreset => 'Salvar predefinição';

  @override
  String get presetNameHint => 'Nome da predefinição';

  @override
  String get presetSaved => 'Predefinição salva';

  @override
  String get presetNameRequired => 'Digite um nome para a predefinição.';

  @override
  String presetSaveFailed(String error) {
    return 'Não foi possível salvar a predefinição: $error';
  }

  @override
  String get sectionActions => 'Ações';

  @override
  String get sectionParameters => 'Parâmetros';

  @override
  String get sectionGlow => 'Brilho';

  @override
  String get glowEnable => 'Ativar';

  @override
  String get glowStrength => 'Intensidade';

  @override
  String get glowSoftness => 'Suavidade';

  @override
  String get resetView => 'Redefinir vista';

  @override
  String get resetParams => 'Redefinir parâmetros';

  @override
  String get randomize => 'Sortear';

  @override
  String get kaleidoscopeEnable => 'Ativar';

  @override
  String get kaleidoscopeSectors => 'Setores';

  @override
  String get kaleidoscopeRotation => 'Girar';

  @override
  String get kaleidoscopeMirror => 'Espelhar';

  @override
  String get kaleidoscopeMirrorAlternate => 'Alternar';

  @override
  String get kaleidoscopeMirrorDouble => 'Duplo';

  @override
  String get kaleidoscopeMirrorTriple => 'Triplo';

  @override
  String get kaleidoscopeMirrorNone => 'Nenhum';

  @override
  String get exportTitle => 'Exportar';

  @override
  String get exportQuickPresets => 'Predefinições rápidas';

  @override
  String get exportPresetSocial => 'Redes sociais';

  @override
  String get exportPresetHighQuality => 'Alta qualidade';

  @override
  String get exportPresetWeb => 'Web';

  @override
  String get exportPresetTransparent => 'Transparente';

  @override
  String get exportFormat => 'Formato';

  @override
  String get exportFormatHintPng =>
      'Sem perda de qualidade, com transparência. Ideal para edição.';

  @override
  String get exportFormatHintJpg =>
      'Arquivo menor, ótimo para compartilhar. Sem transparência.';

  @override
  String get exportFormatHintWebp =>
      'A codificação WebP ainda não está disponível. A exportação usa PNG.';

  @override
  String get exportResolution => 'Resolução';

  @override
  String get exportWidth => 'Largura';

  @override
  String get exportHeight => 'Altura';

  @override
  String get exportQuality => 'Qualidade';

  @override
  String get exportAdvancedOptions => 'Opções avançadas';

  @override
  String get exportTransparentBg => 'Fundo transparente';

  @override
  String get exportTransparentBgHint =>
      'Remover o fundo para usar como sobreposição';

  @override
  String get exportEmbedMetadata => 'Incorporar metadados';

  @override
  String get exportEmbedMetadataHint =>
      'Incluir os parâmetros do fractal no arquivo de imagem';

  @override
  String get exportWatermark => 'Marca-d’água';

  @override
  String get exportWatermarkHint =>
      'Adicionar uma pequena assinatura @FractalForge no canto';

  @override
  String get exportQuoteOverlay => 'Citação sobreposta';

  @override
  String get exportQuoteOverlayHint =>
      'Na exportação, cada pixel dos caracteres inverte a cor do fractal nesse ponto.';

  @override
  String get exportQuoteOverlayPlaceholder =>
      'Digite uma citação para o centro da imagem';

  @override
  String get textOverlayTitle => 'Texto sobreposto';

  @override
  String get textOverlaySubtitle =>
      'Adicione uma legenda curta sobre a imagem renderizada.';

  @override
  String get tooltipTextOverlayOn =>
      'Texto sobreposto ativado. Toque e segure para editar.';

  @override
  String get tooltipTextOverlayOff =>
      'Texto sobreposto desativado. Toque para adicionar texto.';

  @override
  String get exportScreenResolution => 'Tamanho da tela';

  @override
  String get exportSummary => 'Resumo da exportação';

  @override
  String get exportNow => 'Exportar agora';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'PNG transparente';

  @override
  String exportFailed(String error) {
    return 'Falha na exportação: $error';
  }

  @override
  String get exportSaved => 'Exportação salva';

  @override
  String get exportSavedAppFolderOnly => 'Salvo apenas na pasta do app.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'Salvo apenas na pasta do app. O compartilhamento não abriu.';

  @override
  String get exporting => 'Exportando…';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get actionOpenSettings => 'Abrir configurações';

  @override
  String get share => 'Compartilhar';

  @override
  String get loadingShaders => 'Carregando shaders…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia =>
      'Julia de graus primos de Fibonacci';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), com c fixo; valor inicial (z,w) = (p,p). C² tem quatro coordenadas reais; este corte inicial 2D não é invariante. Após k atualizações, a primeira coordenada tem grau F(k+2). Dourado: escape em grau primo (k=1: 2; k=2: 3; k=3: 5; k=5: 13). Azul: outros passos de escape. Escuro: sem escape em N passos, o que não prova que a órbita seja limitada. Magenta: sem resolução numérica, sempre opaco. Ambos os módulos devem exceder R=max(2+|c|, bailout); comparações em ponto flutuante não são provas. Não basta que o índice seja primo: F19 = 4181 = 37 × 113. O destaque dos primos fica sempre ativo; estas faixas discretas fixas não usam suavização quadrática.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'O PNG transparente de Fibonacci exige um renderizador de GPU funcional. A CPU só gera RGB. Exporte com fundo opaco ou mude para a GPU.';

  @override
  String get moduleBurningShip => 'Burning Ship';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'Muros numéricos';

  @override
  String get numberWallSource => 'Sequência';

  @override
  String get numberWallPrime => 'Módulo primo';

  @override
  String get numberWallColumns => 'Colunas';

  @override
  String get numberWallRows => 'Linhas';

  @override
  String get numberWallOrigin => 'Origem das colunas';

  @override
  String get numberWallColorMode => 'Coloração das células';

  @override
  String get numberWallWindows => 'Janelas binárias';

  @override
  String get numberWallPrimeHint =>
      'Digite algarismos decimais e toque em Aplicar para verificar a primalidade.';

  @override
  String get numberWallApplyPrime => 'Aplicar primo verificado';

  @override
  String get numberWallCheckingPrime => 'Verificando a primalidade exata…';

  @override
  String get numberWallPrimeApplied => 'Primo verificado aplicado.';

  @override
  String get numberWallPrimeUnverified =>
      'Não verificado. Valor anterior mantido.';

  @override
  String get numberWallPrimeInvalid =>
      'Primo inválido. Valor anterior mantido.';

  @override
  String get numberWallVerifying => 'Verificando módulo…';

  @override
  String get numberWallComputing =>
      'Calculando o muro exato sobre um corpo finito…';

  @override
  String get numberWallVerificationFailed =>
      'Não foi possível verificar as configurações dos muros numéricos.';

  @override
  String get numberWallRetainedUnverified =>
      'Módulo não verificado. Muro exato anterior mantido.';

  @override
  String get numberWallRetainedInvalid =>
      'Módulo primo inválido. Muro exato anterior mantido.';

  @override
  String get numberWallRetainedOrigin =>
      'Origem das colunas muito pequena. Muro anterior mantido.';

  @override
  String get numberWallCancelled =>
      'Verificação cancelada. Muro anterior mantido.';

  @override
  String get numberWallContinue => 'Continuar verificação';

  @override
  String get numberWallExactCanvas =>
      'Campo exato de inteiros · Exibição via Canvas';

  @override
  String get numberWallExactSampler =>
      'Campo exato de inteiros · Exibição por GPU';

  @override
  String get numberWallGpuUnavailable =>
      'Exibição por GPU indisponível. Escolha Automático ou CPU.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'Célula m=$row, n=$column, p=$prime, resíduo=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'Divisível por p';

  @override
  String get numberWallNonzero => 'Não divisível por p';

  @override
  String get numberWallForeground => 'Cor dos valores não nulos';

  @override
  String get numberWallZero => 'Cor do zero';

  @override
  String get numberWallBackground => 'Cor de fundo';

  @override
  String get numberWallGrid => 'Linhas da grade';

  @override
  String get numberWallRandomizeModulus =>
      'Sortear módulo (somente opções rápidas verificadas)';

  @override
  String get numberWallSeed => 'Semente aleatória';

  @override
  String get numberWallUndo => 'Desfazer sorteio';

  @override
  String get numberWallReplay => 'Repetir com a mesma semente';

  @override
  String get numberWallColorHex => 'RGB hexadecimal (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'Muro estático exato: animação, ciclo da câmera e efeitos visuais indisponíveis.';

  @override
  String get numberWallResidues => 'Resíduos';

  @override
  String get numberWallSignedPagoda => 'Pagode com sinais';

  @override
  String get numberWallRook => 'Torre';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'Quadrados';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'Zoom profundo';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'Caleidoscópio';

  @override
  String get paramIterations => 'Iterações';

  @override
  String get moduleFeedbackLoop => 'Ciclo de realimentação';

  @override
  String get feedbackRotation => 'Rotação por quadro (°)';

  @override
  String get feedbackScale => 'Escala por quadro';

  @override
  String get feedbackOffsetX => 'Deslocamento horizontal (fração da largura)';

  @override
  String get feedbackOffsetY => 'Deslocamento vertical (fração da altura)';

  @override
  String get feedbackHue => 'Variação de matiz por quadro (°)';

  @override
  String get feedbackDecay => 'Decaimento por quadro';

  @override
  String get feedbackSeed => 'Forma da semente';

  @override
  String get feedbackDot => 'Ponto';

  @override
  String get feedbackRing => 'Anel';

  @override
  String get feedbackLine => 'Linha';

  @override
  String get feedbackTunnel => 'Túnel';

  @override
  String get feedbackBloom => 'Floração';

  @override
  String get feedbackStep => 'Avançar';

  @override
  String get feedbackReset => 'Reiniciar realimentação';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Quadro $countString';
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

    return 'Rotação de $rotationString°, escala $scaleString, decaimento $decayString, deslocamento horizontal de $offsetXString e vertical de $offsetYString, variação de matiz de $hueString°, semente $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'A redução de movimento está ativa. Use Avançar para passar um quadro.';

  @override
  String get feedbackRenderFailed =>
      'Não foi possível desenhar o quadro de realimentação. Reinicie a realimentação e toque em Avançar.';

  @override
  String get langtonAntRule => 'Regra de giro (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'Digite de 2 a 20 letras, usando apenas L ou R.';

  @override
  String get langtonAntComputing => 'Calculando a grade da formiga…';

  @override
  String langtonAntBoundary(int steps) {
    return 'Parou no passo $steps: borda da grade atingida.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'Passo atual: $steps';
  }

  @override
  String get paramSteps => 'Passos';

  @override
  String get paramBailout => 'Limite de escape';

  @override
  String get paramPower => 'Potência';

  @override
  String get paramColorScheme => 'Esquema de cores';

  @override
  String get paramFractalType => 'Tipo de fractal';

  @override
  String get paramJuliaCReal => 'Julia: C (real)';

  @override
  String get paramJuliaCImag => 'Julia: C (imag.)';

  @override
  String get paramPhoenixCReal => 'Phoenix: C (real)';

  @override
  String get paramPhoenixCImag => 'Phoenix: C (imag.)';

  @override
  String get paramPhoenixP => 'Phoenix: P (memória)';

  @override
  String get paramOpacity => 'Opacidade';

  @override
  String get paramLockOverlay => 'Bloquear sobreposição';

  @override
  String get paramTransparentBg => 'Fundo transparente';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'Escultural';

  @override
  String get colorFire => 'Fogo';

  @override
  String get colorOcean => 'Oceano';

  @override
  String get colorPsychedelic => 'Psicodélico';

  @override
  String get colorGrayscale => 'Tons de cinza';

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
  String get tooltipOpenControls => 'Controles';

  @override
  String get tooltipOpenPresets => 'Predefinições';

  @override
  String get tooltipExport => 'Exportar';

  @override
  String get viewerActionsMenu => 'Ações do visualizador';

  @override
  String get tooltipWallpaper => 'Definir como papel de parede';

  @override
  String get tooltipResetViewWithParams =>
      'Redefinir vista. Toque e segure para redefinir os parâmetros';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'Iterações +. Toque e segure para −';

  @override
  String get tooltipColorSchemeWithPalette =>
      'Esquema de cores. Toque e segure para abrir a paleta';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'Sortear parâmetros. Toque e segure para abrir os controles';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'Sortear paleta. Toque e segure para configurar a paleta';

  @override
  String get tooltipQuickSaveWithOptions =>
      'Salvar imagem. Toque e segure para ver opções de salvar e compartilhar';

  @override
  String get tooltipKaleidoscopeOn => 'Caleidoscópio ativado';

  @override
  String get tooltipKaleidoscopeOff => 'Caleidoscópio desativado';

  @override
  String get tooltipCameraLooper => 'Ciclo da câmera';

  @override
  String get tooltipPlayLooper => 'Reproduzir ciclo da câmera';

  @override
  String get tooltipPauseLooper => 'Pausar ciclo da câmera';

  @override
  String get tooltipFourierOn => 'Vista de Fourier ativada';

  @override
  String get tooltipFourierOff => 'Vista de Fourier desativada';

  @override
  String get fourierOptionsDescription =>
      'Veja o fractal atual nos domínios espacial e da frequência.';

  @override
  String get fourierSettingsTitle => 'Vista de Fourier';

  @override
  String get fourierDisplay => 'Exibição';

  @override
  String get fourierSplit => 'Tela dividida';

  @override
  String get fourierSpectrum => 'Espectro';

  @override
  String get fourierResolution => 'Resolução';

  @override
  String get fourierResolutionAuto => 'Automático';

  @override
  String get fourierWindowHann => 'Aplicar janela de Hann à imagem renderizada';

  @override
  String get fourierRemoveDc => 'Remover nível médio (DC)';

  @override
  String get fourierOpenLab => 'Abrir laboratório de incerteza fractal';

  @override
  String get fourierSpatialUnitsNote =>
      'As frequências espaciais são medidas em ciclos por área visível, não em hertz.';

  @override
  String get fourierFiniteDisclaimer =>
      'Experimento numérico finito, não uma prova matemática.';

  @override
  String get fourierRequiresApp =>
      'A análise de Fourier requer o app instalado.';

  @override
  String get fourierUnavailable =>
      'Não foi possível iniciar a análise de Fourier.';

  @override
  String get fourierUpdatingSpectrum => 'Atualizando espectro…';

  @override
  String get fourierFrameUnavailable =>
      'Espectro indisponível para este quadro';

  @override
  String get fourierFrameUnavailableRetained =>
      'Espectro indisponível para o quadro atual. Exibindo o último resultado disponível.';

  @override
  String get fourierSpectrumSemantic => 'Espectro de Fourier';

  @override
  String get fourierLowPower => 'potência nas baixas frequências';

  @override
  String get fourierMidPower => 'potência nas médias frequências';

  @override
  String get fourierHighPower => 'potência nas altas frequências';

  @override
  String get fourierDominantVariation => 'Eixo dominante da energia de Fourier';

  @override
  String get fourierNoStrongDirectionalAxis =>
      'Nenhum eixo direcional forte detectado';

  @override
  String get fourierOrientationHorizontal => 'horizontal';

  @override
  String get fourierOrientationVertical => 'vertical';

  @override
  String get fourierOrientationDiagonal => 'diagonal';

  @override
  String get fourierDegrees => 'graus';

  @override
  String get fourierAt => 'a';

  @override
  String get fourierPercent => 'por cento';

  @override
  String get fourierEntropy => 'entropia espectral';

  @override
  String get fourierFlatness => 'planicidade espectral';

  @override
  String get fourierAnisotropy => 'anisotropia';

  @override
  String get fourierFlux => 'fluxo espectral';

  @override
  String get fourierViewportAnalysis =>
      'Análise numérica finita do campo base da área visível atual.';

  @override
  String get fourierBaseFieldNote =>
      'A análise reproduz o campo base efetivo do renderizador visível. Não inclui sobreposições de fluido, transformação, celebração ou interface.';

  @override
  String get compareDivider => 'Divisor da comparação';

  @override
  String get fourierSpatialPane => 'Campo espacial de base renderizado';

  @override
  String get fourierSpectrumPane => 'Magnitude de Fourier amostrada';

  @override
  String get uncertaintyLabTitle => 'Laboratório de incerteza fractal';

  @override
  String get uncertaintyLabIntro =>
      'Estime o quanto um sinal finito pode se concentrar ao mesmo tempo nas máscaras espacial e de Fourier selecionadas. As coordenadas do espectro são frequências de uma grade finita, não frequências sonoras em hertz.';

  @override
  String get uncertaintyExperiment => 'Experimento';

  @override
  String get uncertaintyProductDust =>
      'Poeira do produto de conjuntos dos terços médios';

  @override
  String get uncertaintySierpinski => 'Tapete de Sierpiński';

  @override
  String get uncertaintyOrthogonalLines => 'Par de retas ortogonais';

  @override
  String get uncertaintyLineObstruction =>
      'Obstrução conhecida por retas ortogonais';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'A porosidade em bolas, por si só, não exclui corredores retos de frequência. O teorema de Cohen para dimensões superiores pressupõe porosidade em bolas no espaço físico e em retas no espaço das frequências nas escalas relevantes.';

  @override
  String get uncertaintyRecursionDepth => 'Profundidade de recursão';

  @override
  String get uncertaintyBaseGrid => 'Grade de base 3';

  @override
  String get uncertaintySpatialMask => 'Máscara espacial X';

  @override
  String get uncertaintyFourierMask => 'Máscara de Fourier Y';

  @override
  String get uncertaintyOccupiedCells => 'células ocupadas';

  @override
  String get uncertaintyTotalCells => 'total de células';

  @override
  String get uncertaintyEstimating => 'Estimando…';

  @override
  String get uncertaintyRun => 'Executar experimento finito';

  @override
  String get uncertaintyUnavailable => 'Experimento indisponível';

  @override
  String get uncertaintyEstimatedNorm =>
      'Norma estimada da transformada de Fourier restrita';

  @override
  String get uncertaintyRetainedEnergy => 'Energia máxima retida estimada';

  @override
  String get uncertaintyWorstLeakage => 'Vazamento mínimo estimado';

  @override
  String get uncertaintyHilbertSchmidt => 'Cota de Hilbert–Schmidt';

  @override
  String get uncertaintyConvergenceResidual => 'Resíduo de convergência';

  @override
  String get uncertaintyAfterIterations => 'após as iterações';

  @override
  String get uncertaintyConverged => 'convergiu';

  @override
  String get uncertaintyNotConverged => 'não convergiu';

  @override
  String get uncertaintyFiniteEstimate => 'Estimativa empírica finita.';

  @override
  String get shareToSocialTargets => 'Compartilhar no X / Reddit';

  @override
  String get tooltipShareImage => 'Compartilhar imagem';

  @override
  String get wallpaperTitle => 'Papel de parede';

  @override
  String get wallpaperAndroidNote =>
      'Exporta na resolução nativa do dispositivo e define a imagem como papel de parede.';

  @override
  String get wallpaperIosNote =>
      'O iOS não permite que apps definam o papel de parede diretamente. Vamos salvar a imagem no app Fotos para você defini-la por lá.';

  @override
  String get wallpaperTarget => 'Destino';

  @override
  String get wallpaperTargetHome => 'Tela inicial';

  @override
  String get wallpaperTargetLock => 'Tela de bloqueio';

  @override
  String get wallpaperTargetBoth => 'Ambas';

  @override
  String get wallpaperPresets => 'Predefinições';

  @override
  String get wallpaperPresetPlain => 'Simples';

  @override
  String get wallpaperPresetHome => 'Para a tela inicial';

  @override
  String get wallpaperPresetLock => 'Para a tela de bloqueio';

  @override
  String get wallpaperSaveCopy => 'Salvar uma cópia';

  @override
  String get wallpaperSaveCopySubtitle => 'Também salva uma cópia na galeria.';

  @override
  String get wallpaperApply => 'Aplicar';

  @override
  String get wallpaperApplied => 'Papel de parede pronto';

  @override
  String get wallpaperSavedToPhotos => 'Salvo no app Fotos';

  @override
  String get wallpaperFailed => 'Não foi possível aplicar o papel de parede';

  @override
  String get wallpaperAppliedCopyFailed =>
      'Papel de parede pronto, mas não foi possível salvar a cópia';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'A cópia foi salva apenas na pasta do app.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'Não foi possível aplicar o papel de parede: $error';
  }

  @override
  String get presetDefault => 'Padrão';

  @override
  String get presetClassic => 'Clássico';

  @override
  String get presetSoftGlow => 'Brilho suave';

  @override
  String get presetPsychedelic => 'Psicodélico';

  @override
  String get presetDeepBloom => 'Brilho profundo';

  @override
  String get tooltipExpand => 'Expandir';

  @override
  String get tooltipCollapse => 'Recolher';

  @override
  String get tooltipPreviousParameter => 'Parâmetro anterior';

  @override
  String get tooltipNextParameter => 'Próximo parâmetro';

  @override
  String get errorOverlayNotReady => 'Sobreposição ainda não disponível';

  @override
  String get errorCameraNotReady => 'Câmera ainda não disponível';

  @override
  String get shaderLoadFailed => 'Falha ao carregar o shader';

  @override
  String get contextMenuResetView => 'Redefinir vista';

  @override
  String get contextMenuOpenControls => 'Abrir controles';

  @override
  String get contextMenuOpenPresets => 'Abrir predefinições';

  @override
  String get contextMenuRandomize => 'Sortear';

  @override
  String get contextMenuExport => 'Exportar';

  @override
  String get gestureDoubleTapReset => 'Vista redefinida';

  @override
  String get exportActionSaveImage => 'Salvar imagem';

  @override
  String get exportActionSaveAndShare => 'Salvar e compartilhar';

  @override
  String get exportSaveLocationHint =>
      'Salva em Pictures/FractalForge sem pedir permissão de armazenamento.';

  @override
  String exportSaveFolderHint(String path) {
    return 'Salva em $path';
  }

  @override
  String get exportChooseFolderHint =>
      'Escolha ou confirme uma pasta ao salvar.';

  @override
  String get exportFormatFallbackPng => 'PNG como alternativa';

  @override
  String get exportSavedShareFailed =>
      'Exportação salva. O compartilhamento não abriu. Tente compartilhar a imagem salva pelo app Fotos.';

  @override
  String get accessibilityTitle => 'Acessibilidade';

  @override
  String get accessibilityHighContrast => 'Alto contraste';

  @override
  String get accessibilityHighContrastHint =>
      'Usar cores vivas com contraste máximo';

  @override
  String get accessibilityReducedMotion => 'Reduzir movimento';

  @override
  String get accessibilityReducedMotionHint =>
      'Minimizar animações e transições';

  @override
  String get accessibilityLargeTargets => 'Áreas de toque maiores';

  @override
  String get accessibilityLargeTargetsHint =>
      'Aumentar o tamanho dos elementos interativos';

  @override
  String get accessibilityZoomButtons => 'Botões de zoom';

  @override
  String get accessibilityZoomButtonsHint =>
      'Exibir botões para ampliar e reduzir no visualizador de fractais';

  @override
  String get accessibilityZoomSizeComparison =>
      'Comparação de tamanhos no zoom';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'Compare a vista 2D com tamanhos conhecidos, supondo que a vista inicial tenha um metro de largura.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'Zoom de aproximadamente 10 elevado a $exponent.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'um metro',
      'tenCentimetres': 'dez centímetros em uma régua',
      'centimetre': 'um centímetro em uma régua',
      'millimetre': 'uma divisão de milímetro em uma régua',
      'hair': 'um fio de cabelo humano',
      'redBloodCell': 'uma hemácia',
      'bacterium': 'uma bactéria',
      'influenzaVirus': 'um vírus da gripe',
      'antibody': 'um anticorpo',
      'glucoseMolecule': 'uma molécula de glicose',
      'hydrogenAtom': 'um átomo de hidrogênio',
      'tenthOfAtom': 'um décimo da largura de um átomo de hidrogênio',
      'other': 'um centésimo da largura de um átomo de hidrogênio',
    });
    return 'Se a vista inicial tivesse 1 metro de largura, a largura desta vista seria de aproximadamente $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive => 'Leitor de tela ativo';

  @override
  String get accessibilitySystemReducedMotion =>
      'A redução de movimento está ativada no sistema';

  @override
  String get accessibilitySystemHighContrast =>
      'O alto contraste está ativado no sistema';

  @override
  String get soundEffectsTitle => 'Efeitos sonoros';

  @override
  String get soundEffectsEnabled => 'Sons da interface';

  @override
  String get soundEffectsEnabledHint =>
      'Reproduzir sons suaves ao tocar em botões e durante transições';

  @override
  String get soundEffectsVolume => 'Volume';

  @override
  String get semanticFractalViewer =>
      'Visualizador interativo de fractais. Faça o gesto de pinça para ajustar o zoom e arraste para mover.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'Fractal $name, $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'Fractal $name, $dimension, em Comece aqui';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'Controle deslizante: $label. Valor atual: $value. Mínimo: $min. Máximo: $max.';
  }

  @override
  String get semanticNavExplore =>
      'Aba Explorar. Navegue pelo catálogo de fractais.';

  @override
  String get semanticBackButton => 'Voltar à tela anterior';

  @override
  String get semanticCloseButton => 'Fechar esta caixa de diálogo';

  @override
  String get semanticSearchField => 'Buscar fractais por nome';

  @override
  String get semanticExportButton => 'Exportar o fractal atual como imagem';

  @override
  String get semanticControlsButton =>
      'Abrir controles de parâmetros do fractal';

  @override
  String get semanticPresetsButton => 'Abrir predefinições salvas';

  @override
  String get semanticRandomizeButton =>
      'Sortear todos os parâmetros do fractal';

  @override
  String get semanticResetViewButton => 'Voltar à posição padrão da vista';

  @override
  String get semanticResetParamsButton =>
      'Restaurar todos os parâmetros padrão';

  @override
  String semanticZoomLevel(Object percent) {
    return 'Nível de zoom: $percent por cento';
  }

  @override
  String get semanticLoadingShaders =>
      'Carregando shaders de fractais. Aguarde.';

  @override
  String semanticExportProgress(Object percent) {
    return 'Exportando imagem, $percent por cento concluídos';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'Fractal $name carregado';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'Predefinição $name aplicada';
  }

  @override
  String get announceExportComplete => 'Exportação concluída';

  @override
  String get announceViewReset => 'Vista padrão restaurada';

  @override
  String get announceParamsRandomized => 'Parâmetros sorteados';

  @override
  String get semanticSplashScreen => 'Tela de abertura do Fractal Forge';

  @override
  String get splashTagline => 'Explore padrões matemáticos infinitos';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'Progresso da introdução, etapa $step de $total';
  }

  @override
  String get tooltipExitFullscreen => 'Sair da tela cheia';

  @override
  String get announceEnteredFullscreen => 'Modo de tela cheia ativado';

  @override
  String get announceExitedFullscreen => 'Modo de tela cheia desativado';

  @override
  String get shareViewLinkTitle => 'Compartilhar link da vista';

  @override
  String get shareViewLinkDescription =>
      'Envie uma vista interativa para outras pessoas abrirem e explorarem. Para compartilhar uma imagem, use Exportar imagem.';

  @override
  String get shareViewLinkCopy => 'Copiar link';

  @override
  String get shareViewLinkShare => 'Compartilhar link';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'Falha ao executar a ação “$action”: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'Prévia indisponível';

  @override
  String get shareFullLinkShow => 'Mostrar link completo';

  @override
  String get shareFullLinkHide => 'Ocultar link completo';

  @override
  String get shareTitle => 'Compartilhar fractal';

  @override
  String shareSubtitle(Object fractalName) {
    return 'Olha o fractal $fractalName que eu criei!';
  }

  @override
  String get tooltipShare => 'Compartilhar';

  @override
  String get shareExportTitle => 'Compartilhar e exportar';

  @override
  String get shareLinkAction => 'Copiar link da vista';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionShare => 'Compartilhar';

  @override
  String get linkCopied => 'Link copiado para a área de transferência';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'Olha este fractal $fractalName! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'Fractal $fractalName - Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'Exportar vídeo';

  @override
  String get videoPresetQuickGif => 'GIF rápido';

  @override
  String get videoPresetSocial => 'Redes sociais';

  @override
  String get videoPresetHighQuality => 'Alta qualidade';

  @override
  String get videoPresetLoop => 'GIF em ciclo';

  @override
  String get videoTabAnimation => 'Animação';

  @override
  String get videoTabQuality => 'Qualidade';

  @override
  String get videoTabAdvanced => 'Avançado';

  @override
  String get videoAnimationType => 'Tipo de animação';

  @override
  String get videoDuration => 'Duração';

  @override
  String get videoFrames => 'quadros';

  @override
  String get videoZoomFactor => 'Fator de zoom';

  @override
  String get videoEasing => 'Suavização';

  @override
  String get videoParameterSweep => 'Varredura de parâmetro';

  @override
  String get videoSelectParameter => 'Selecionar parâmetro';

  @override
  String get videoSweepStart => 'Valor inicial';

  @override
  String get videoSweepEnd => 'Valor final';

  @override
  String get videoPingPong => 'Ida e volta';

  @override
  String get videoPingPongHint => 'Animar a volta ao valor inicial';

  @override
  String get videoFormat => 'Formato';

  @override
  String get videoResolution => 'Resolução';

  @override
  String get videoFrameRate => 'Taxa de quadros';

  @override
  String get videoQualityPreset => 'Qualidade';

  @override
  String get videoLoop => 'Repetir';

  @override
  String get videoLoopHint => 'Repetir a animação continuamente';

  @override
  String get videoWatermark => 'Adicionar marca-d’água';

  @override
  String get videoWatermarkHint => 'Adicionar a marca “Flutter Fractals”';

  @override
  String get videoEstimatedOutput => 'Estimativa da exportação';

  @override
  String get videoTotalFrames => 'Total de quadros';

  @override
  String get videoEstimatedSize => 'Tamanho estimado';

  @override
  String get videoExportNow => 'Exportar vídeo';

  @override
  String get videoExporting => 'Exportando vídeo…';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'Renderizando quadro $current de $total';
  }

  @override
  String get videoExportComplete => 'Vídeo exportado com sucesso';

  @override
  String videoExportFailed(String error) {
    return 'Falha ao exportar vídeo: $error';
  }

  @override
  String get tooltipExportVideo => 'Exportar vídeo';

  @override
  String get tooltipOpenHistory => 'Histórico';

  @override
  String get autoPilotAlignmentLabel =>
      'Piloto automático em pausa. Alinhe o zoom com a mira central.';

  @override
  String get autoExploreTitle => 'Exploração automática';

  @override
  String get autoExploreSubtitle =>
      'Descobrir áreas interessantes automaticamente';

  @override
  String get autoExplorePausedUserCorrection =>
      'Piloto automático em pausa enquanto você ajusta a vista.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'Nos fractais 2D, a exploração automática se move em direção aos detalhes. Em 3D, só ajusta o zoom.';

  @override
  String get autoExploreMiniCopyTitle => 'Mergulhar em uma minicópia';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'Não foi possível planejar o mergulho em uma minicópia. Reduza o zoom e tente de novo ou desative os mergulhos em minicópias.';

  @override
  String get autoExploreContinueTitle => 'Seguir para o próximo fractal';

  @override
  String get autoExploreContinueSubtitle =>
      'Explore um fractal aleatório após cada mergulho.';

  @override
  String get autoExploreTourLength => 'Duração do passeio';

  @override
  String get autoExploreEndlessTour => 'Sem fim';

  @override
  String get autoExploreTourFinished => 'Passeio concluído';

  @override
  String get autoExploreContinueTour => 'Continuar';

  @override
  String get actionResume => 'Retomar';

  @override
  String get tooltipStartExplore => 'Iniciar exploração automática';

  @override
  String get tooltipPauseExplore => 'Pausar exploração automática';

  @override
  String get statusIdle => 'Tudo pronto para explorar';

  @override
  String get statusPaused => 'Em pausa';

  @override
  String get statusExploring => 'Explorando…';

  @override
  String get speedLabel => 'Velocidade';

  @override
  String get speedSlow => 'Lenta';

  @override
  String get speedFast => 'Rápida';

  @override
  String get actionPlay => 'Reproduzir';

  @override
  String get actionPause => 'Pausar';

  @override
  String get actionStop => 'Parar';

  @override
  String get historyTitle => 'Histórico';

  @override
  String historyPosition(Object current, Object total) {
    return '$current de $total';
  }

  @override
  String get historyGoBack => 'Voltar';

  @override
  String get historyGoForward => 'Avançar';

  @override
  String get historyTabHistory => 'Histórico';

  @override
  String get historyTabFavorites => 'Favoritos';

  @override
  String get historyEmptyTitle => 'Histórico vazio';

  @override
  String get historyEmptySubtitle =>
      'Comece a explorar fractais para criar seu histórico';

  @override
  String get favoritesEmptyTitle => 'Nenhum favorito ainda';

  @override
  String get favoritesEmptySubtitle =>
      'Salve suas vistas favoritas para acessá-las rapidamente';

  @override
  String get saveFavoriteTitle => 'Salvar favorito';

  @override
  String get favoritePlaceholder => 'Digite um nome para esta vista';

  @override
  String get buttonCancel => 'Cancelar';

  @override
  String get buttonSave => 'Salvar';

  @override
  String get renameFavoriteTitle => 'Renomear favorito';

  @override
  String get deleteFavoriteTitle => 'Excluir favorito';

  @override
  String deleteFavoriteMessage(Object name) {
    return 'Excluir “$name”? Não é possível desfazer esta ação.';
  }

  @override
  String get buttonDelete => 'Excluir';

  @override
  String get alreadyFavorite => 'Já salvo';

  @override
  String get saveAsFavorite => 'Salvar como favorito';

  @override
  String get disable3dMessage =>
      'Fractais 3D estão desativados neste dispositivo.\n(O carregamento do shader de Mandelbulb trava.)';

  @override
  String get deepZoomCpuFallback =>
      'Zoom profundo — toque para usar a precisão da CPU';

  @override
  String get rendererAuto => 'Renderizador preferido: automático';

  @override
  String get rendererCpu => 'Renderizador preferido: só CPU';

  @override
  String get rendererGpu => 'Renderizador preferido: só GPU (depuração)';

  @override
  String get tooltipGpuDebug => 'Relatório de depuração da GPU';

  @override
  String get tooltipRandomFractal => 'Fractal aleatório';

  @override
  String get deletePresetTitle => 'Excluir predefinição';

  @override
  String deletePresetMessage(Object name) {
    return 'Excluir “$name”? Não é possível desfazer esta ação.';
  }

  @override
  String get presetDeleted => 'Predefinição excluída';

  @override
  String get presetDeleteFailed => 'Não foi possível excluir a predefinição';

  @override
  String get renamePresetTitle => 'Renomear predefinição';

  @override
  String get renamePresetHint => 'Novo nome da predefinição';

  @override
  String get presetRenamed => 'Predefinição renomeada';

  @override
  String get presetRenameFailed => 'Não foi possível renomear a predefinição';

  @override
  String get tooltipDeletePreset => 'Excluir predefinição';

  @override
  String get tooltipRenamePreset => 'Renomear predefinição';

  @override
  String get quickActionSaveLocation => 'Local para salvar';

  @override
  String get quickActionOpenPresets => 'Abrir predefinições';

  @override
  String get quickActionRandomFractal => 'Fractal aleatório';

  @override
  String get quickActionBackInHistory => 'Voltar no histórico de vistas';

  @override
  String get quickActionForwardInHistory => 'Avançar no histórico de vistas';

  @override
  String get quickActionRendererMode => 'Modo de renderização';

  @override
  String get quickActionViewLogs => 'Ver registros';

  @override
  String get quickActionGpuDebugReport => 'Relatório de depuração da GPU';

  @override
  String get debugReportOpenShaderLab => 'Abrir laboratório de shaders';

  @override
  String get debugReportCopyJson => 'Copiar JSON';

  @override
  String get rendererBackendTitle => 'Motor de renderização';

  @override
  String get rendererBackendSubtitle =>
      'Escolha como renderizar os fractais. Recomendamos o modo automático.';

  @override
  String get rendererBackendAuto => 'Automático';

  @override
  String get rendererBackendAutoSubtitle =>
      'Usar a GPU quando funcionar bem e recorrer à CPU se necessário.';

  @override
  String get rendererBackendCpuOnly => 'Só CPU (estável)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'Sempre usar o renderizador estável da CPU.';

  @override
  String get rendererBackendGpuOnly => 'Só GPU (depuração)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'Sempre tentar renderizar com a GPU. Em alguns dispositivos, a imagem pode ficar preta ou inválida.';

  @override
  String get cpuFallbackTryGpu => 'Testar GPU';

  @override
  String get cpuFallbackReport => 'Relatório';

  @override
  String get cpuFallbackBannerMessage =>
      'CPU ativada como alternativa (a imagem da GPU parecia preta).';

  @override
  String get looperTitle => 'Ciclo da câmera';

  @override
  String get looperKeyframeLoop => 'Ciclo A/B';

  @override
  String get looperSeamlessZoom => 'Zoom contínuo';

  @override
  String get looperSuggestMiniCopy => 'Usar uma minicópia para B';

  @override
  String get looperMiniCopyUnavailable =>
      'Nenhuma minicópia mais profunda encontrada. Defina B manualmente ou tente uma vista mais ampla para A.';

  @override
  String get looperSeamlessDeeperB => 'Amplie mais e defina B novamente.';

  @override
  String get looperSeamlessUnsupported =>
      'O zoom contínuo exige uma vista 2D com shader. Use o ciclo A/B nesta vista.';

  @override
  String get looperCrossfade => 'Fusão na emenda';

  @override
  String get looperCloseMatch => 'Boa correspondência';

  @override
  String get looperPartialMatch => 'Correspondência parcial';

  @override
  String get looperPoorMatch => 'Baixa correspondência';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. Diferença média em tons de cinza: $differenceString de 255.';
  }

  @override
  String get looperSimilarityPending => 'Verificando a correspondência…';

  @override
  String get looperSimilarityUnavailable =>
      'Estimativa de correspondência indisponível.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · Repetição infinita';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'Este zoom requer renderização por CPU. Escolha quadros-chave com menos zoom ou use o ciclo A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle =>
      'Salve quadros-chave da câmera e dos parâmetros. Depois, veja a prévia ou exporte um GIF em ciclo. Máximo de 15 s.';

  @override
  String get looperSetStartHint => 'Escolha a vista inicial e defina A.';

  @override
  String get looperSetEndHint => 'Vá para a próxima vista e defina B.';

  @override
  String get looperIdenticalKeyframes =>
      'Todos os quadros-chave são iguais. Mova a vista ou altere um parâmetro e defina B de novo.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quadros-chave prontos',
      one: '1 quadro-chave pronto',
      zero: '0 quadros-chave prontos',
    );
    return '$_temp0. Veja a prévia do ciclo ou exporte-o.';
  }

  @override
  String get looperSetA => 'Definir A';

  @override
  String get looperSetB => 'Definir B';

  @override
  String looperRandomizePoint(Object label) {
    return 'Sortear $label';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'Ponto $label da câmera sorteado. Prévia interrompida.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Ponto $label da câmera inalterado: indisponível, inválido ou no limite.';
  }

  @override
  String get looperAddRandomPoint => 'Adicionar ponto aleatório';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Não é possível sortear pontos da câmera com as configurações de trajetória ativas.';

  @override
  String looperUpdatePoint(Object label) {
    return 'Atualizar $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'Adicionar $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'Remover quadro-chave $label';
  }

  @override
  String get looperDuration => 'Duração';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds s / máx. 15 s';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get looperPreview => 'Prévia';

  @override
  String get looperStop => 'Parar';

  @override
  String get looperExportGif => 'Exportar GIF';

  @override
  String get looperShareLoopTooLarge => 'O ciclo é grande demais para o link.';

  @override
  String get looperExportSuccess => 'GIF do ciclo exportado';

  @override
  String looperExportFailed(String error) {
    return 'Falha ao exportar o GIF do ciclo: $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'GIF do ciclo salvo. O compartilhamento não abriu. Compartilhe o arquivo salvo manualmente.';

  @override
  String get shaderErrorTryAgain => 'Tentar de novo';

  @override
  String get shaderErrorGoBack => 'Voltar';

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
      zero: '0 entradas',
    );
    return 'Exportar registro ($_temp0)';
  }

  @override
  String get logCopyText => 'Copiar texto';

  @override
  String get logShareText => 'Compartilhar texto';

  @override
  String get logShareJson => 'Compartilhar JSON';

  @override
  String get logCopied => 'Registro copiado para a área de transferência';

  @override
  String logShareFailed(String error) {
    return 'Falha ao compartilhar: $error';
  }

  @override
  String get logFilterTooltip => 'Filtrar por nível';

  @override
  String get logFilterAll => 'Todos';

  @override
  String get logFilterDebug => 'Depuração+';

  @override
  String get logFilterInfo => 'Informação+';

  @override
  String get logFilterWarn => 'Aviso+';

  @override
  String get logFilterError => 'Erro';

  @override
  String get logNoEntries => 'Nenhuma entrada no registro';

  @override
  String get logTooltipExport => 'Exportar';

  @override
  String get logTooltipClear => 'Limpar';

  @override
  String get exportSimpleModeHint =>
      'Modo simples — escolha uma predefinição rápida e toque em Salvar imagem ou Salvar e compartilhar.';

  @override
  String get exportCustomizeModeHint =>
      'Personalização ativada — todos os controles de exportação estão visíveis.';

  @override
  String get exportButtonSimple => 'Simples';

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
      'Conclua a operação atual e abra o link novamente.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'O visualizador anterior não terminou de renderizar. Por isso, o link não foi aberto.';

  @override
  String get homeOpenLinkAnyway => 'Abrir o link mesmo assim';

  @override
  String homeUnknownFractalType(Object type) {
    return 'Tipo de fractal desconhecido: $type';
  }

  @override
  String get homeFractalCountBadge => '1113 fractais';

  @override
  String get catalogAllFractals => 'Todos os fractais';

  @override
  String get catalogCategoriesScrollForward => 'Mais categorias';

  @override
  String get catalogCategoriesScrollBack => 'Categorias anteriores';

  @override
  String get catalogFilterAll => 'Todos';

  @override
  String get catalogFilterSortOrder => 'Ordenação';

  @override
  String get catalogSortByCategory => 'Por categoria';

  @override
  String get catalogSortAlphabetical => 'Ordem alfabética A-Z';

  @override
  String get catalogSortAlphabeticalShort => 'A-Z';

  @override
  String get catalogSwitchToList => 'Mudar para lista';

  @override
  String get catalogSwitchToMiniatures => 'Mudar para miniaturas';

  @override
  String get catalogSwitchToGrid => 'Mudar para grade';

  @override
  String get catalogListView => 'Em lista';

  @override
  String get catalogGridView => 'Em grade';

  @override
  String get catalogFeatured => 'DESTAQUES';

  @override
  String get catalogFilterCategories => 'Categorias';

  @override
  String get catalogResults => 'Resultados';

  @override
  String get catalogCategories => 'Categorias';

  @override
  String get actionClearFilters => 'Limpar filtros';

  @override
  String get historyCurrentLocation => 'AQUI';

  @override
  String get historySaveAsFavorite => 'Salvar como favorito';

  @override
  String get historyUnnamed => 'Sem nome';

  @override
  String get historyRename => 'Renomear';

  @override
  String get historyDelete => 'Excluir';

  @override
  String get navBack => 'Voltar';

  @override
  String get navDockZoomOutTooltip => 'Reduzir';

  @override
  String get navDockZoomInTooltip => 'Ampliar';

  @override
  String get viewerSecondaryActionHint =>
      'Toque e segure ou pressione Shift+Enter para abrir a ação secundária.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'Toque e segure para abrir a ação secundária.';

  @override
  String get viewerRandomizeShape => 'Sortear forma';

  @override
  String get viewerRandomizeColors => 'Sortear cores';

  @override
  String get viewerRandomizeHint => 'Toque para sortear. Segure para editar.';

  @override
  String get viewerDismissRandomHint => 'Dispensar dica';

  @override
  String get tooltipFullscreen => 'Tela cheia';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'Ajustar de $min a $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fractais',
      one: '1 fractal',
      zero: '0 fractais',
    );
    return 'Seção $name, $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fractais',
      one: '1 fractal',
      zero: '0 fractais',
    );
    return 'Filtro $label, $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'Seção de controles: $title';
  }

  @override
  String get tooltipReportFractal => 'Relatar problema no fractal';

  @override
  String get randomOptionsTitle => 'Opções de sorteio';

  @override
  String get randomOptionsSubtitle =>
      'Sorteie fractais, parâmetros ou cores. Escolha as categorias.';

  @override
  String get randomCategoriesTitle => 'Categorias do sorteio';

  @override
  String get randomCategoriesSubtitle =>
      'Escolha quais categorias de fractais entram no sorteio.';

  @override
  String get randomCategoriesAll => 'Todas as categorias';

  @override
  String get randomCategoriesRequired =>
      'Mantenha pelo menos uma categoria selecionada.';

  @override
  String get randomOptionsCatalogDescription =>
      'Mude para outro item do catálogo.';

  @override
  String get randomOptionsParamsDescription =>
      'Mantenha este fractal e sorteie os valores dos controles.';

  @override
  String get randomOptionsColors => 'Cores aleatórias';

  @override
  String get randomOptionsColorsDescription =>
      'Mantenha este fractal e escolha outra paleta.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'Salve, compartilhe ou ajuste a imagem atual ao dispositivo.';

  @override
  String get exportOptionsSubtitle => 'Salve ou compartilhe a imagem atual.';

  @override
  String get exportOptionsExportDescription =>
      'Escolha a resolução e as opções de fundo transparente.';

  @override
  String get exportOptionsLinkDescription =>
      'Copie um link para reproduzir exatamente esta vista.';

  @override
  String get exportOptionsImageDescription =>
      'Renderize uma imagem e envie para os apps instalados.';

  @override
  String get exportOptionsWallpaperDescription =>
      'Use esta vista como papel de parede da tela inicial ou de bloqueio.';

  @override
  String get kaleidoscopeOptionsTitle => 'Seções do caleidoscópio';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'Escolha a quantidade de simetrias e o tipo de espelhamento desta vista.';

  @override
  String get kaleidoscopeWedgeCount => 'Número de setores';

  @override
  String get kaleidoscopeMirrorWedges => 'Espelhar setores';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'Reflita cada setor para realçar a simetria radial.';

  @override
  String get hudPalette => 'Paleta';

  @override
  String get hudKaleidoscope => 'Caleidoscópio';

  @override
  String get hudRotation => 'Rotação';

  @override
  String get hudResetViewLabel => 'Redefinir vista';

  @override
  String get hudResetParamsLabel => 'Redefinir parâmetros';

  @override
  String get hudRandomizeTooltip => 'Sortear parâmetros';

  @override
  String get hudSemanticKaleidoscopeSectors => 'Setores do caleidoscópio';

  @override
  String get hudSemanticKaleidoscopeRotation => 'Rotação do caleidoscópio';

  @override
  String get paletteChoicesUnavailable =>
      'Não há paletas para escolher neste fractal.';

  @override
  String get paletteOffset => 'Deslocamento';

  @override
  String get settingsAccessibilitySubtitle =>
      'Alto contraste, movimento reduzido e áreas de toque maiores';

  @override
  String get settingsControlsSubtitle =>
      'Ajuste os gestos de toque e as ferramentas do visualizador';

  @override
  String get controlsDragSensitivity => 'Sensibilidade ao arrastar';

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
  String get controlsDoubleTapZoom => 'Zoom com toque duplo';

  @override
  String get controlsViewerToolbar => 'Barra de ferramentas do visualizador';

  @override
  String get controlsRestoreToolbar => 'Restaurar barra de ferramentas';

  @override
  String get controlsRestoreToolbarConfirm =>
      'Mostrar as seis ferramentas na ordem original?';

  @override
  String controlsMoveToolUp(String tool) {
    return 'Mover $tool para cima';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'Mover $tool para baixo';
  }

  @override
  String get settingsPaletteSubtitle => 'Personalize as paletas de cores';

  @override
  String get settingsFormulaLab => 'Laboratório de fórmulas';

  @override
  String get settingsFormulaLabSubtitle =>
      'Escreva e visualize fórmulas FRM personalizadas';

  @override
  String get settingsDebugMode => 'Modo de depuração';

  @override
  String get settingsDebugModeSubtitle =>
      'Mostrar o botão Relatar problema no fractal no visualizador';

  @override
  String get ambientSound => 'Som ambiente';

  @override
  String get ambientSoundVolume => 'Volume do som ambiente';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'Volume do som ambiente: $percent%';
  }

  @override
  String get ambientSoundUnavailable =>
      'Som ambiente indisponível. Ative-o de novo para tentar novamente.';

  @override
  String get settingsExplorationReminder => 'Lembrete de tempo de exploração';

  @override
  String get settingsExplorationReminderInterval => 'Intervalo entre lembretes';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
      zero: '0 minutos',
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
      zero: '0 minutos',
    );
    return 'Você está explorando há $_temp0.';
  }

  @override
  String get settingsAbout => 'Sobre';

  @override
  String settingsVersion(Object version) {
    return 'Versão $version';
  }

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsThemeDarkDescription =>
      'Tema roxo cósmico com fundo cinza-escuro';

  @override
  String get settingsThemeOled => 'Preto OLED';

  @override
  String get settingsThemeOledDescription => 'Fundo preto puro para telas OLED';

  @override
  String get settingsThemeHighContrast => 'Alto contraste';

  @override
  String get settingsThemeHighContrastDescription =>
      'Contraste máximo para acessibilidade';

  @override
  String get exportResolutionScreen => 'Tela';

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
  String get exportResolutionInstagramStory => 'Story do Instagram (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'Personalizado';

  @override
  String get settingsColorTheme => 'Tema de cores';

  @override
  String get settingsColorThemeSubtitle =>
      'Escolha o contraste e o estilo das superfícies.';

  @override
  String get settingsAboutBlurb =>
      'Explore 1113 fractais disponíveis no app com aceleração por GPU, zoom profundo e renderização em tempo real.';

  @override
  String get settingsSourceCode => 'Código-fonte';

  @override
  String get settingsSourceCodeSubtitle => 'Ver o Fractal Forge no GitHub';

  @override
  String get settingsSourceCodeOpenFailed =>
      'Não foi possível abrir o código-fonte.';

  @override
  String get settingsLicencesAndCredits => 'Licenças e créditos';

  @override
  String get settingsLicencesLoadFailed =>
      'Não foi possível carregar as licenças e os créditos. Tente novamente.';

  @override
  String get frmFormulaFieldLabel => 'Fórmula FRM';

  @override
  String get frmRender => 'Renderizar';

  @override
  String get frmTapRenderToPreview => 'Toque em Renderizar para ver a prévia';

  @override
  String get frmSyntaxHelp =>
      'Aceita + - * / ^, funções (sqr, conj, exp, sin, …) e literais (re, im) com as variáveis pixel / z / c. O escape padrão é |z|² > 4. Adicione uma linha como cabs2(z) <= 4 para definir seu próprio limite.';

  @override
  String get debugReportTitle => 'Relatório de depuração da GPU';

  @override
  String debugReportSavedReport(Object path) {
    return 'Relatório salvo: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'Captura de tela salva: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'JSON de depuração da GPU copiado para a área de transferência. Cole no Telegram.';

  @override
  String fractalReportSaved(Object path) {
    return 'Relatório salvo: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'Falha no relatório: $error';
  }

  @override
  String get reportDialogTitle => 'Relatar problema de renderização';

  @override
  String get reportDialogSymptoms => 'Selecione todos os sintomas observados';

  @override
  String get reportDialogSymptomsHint =>
      'Isso salva a vista atual, os parâmetros e as etiquetas.';

  @override
  String get reportDialogNotes => 'Observações';

  @override
  String get reportDialogNotesHint => 'Detalhes opcionais para a correção';

  @override
  String get reportDialogCopyHint =>
      'Selecione as etiquetas, adicione observações e copie o relatório para um agente de programação com IA. Nada é enviado automaticamente.';

  @override
  String get reportDialogPreview => 'Prévia do relatório';

  @override
  String get reportDialogCopiedText => 'Relatório copiado';

  @override
  String get reportDialogAiInstructions =>
      'Investigue e corrija ou melhore este fractal no Flutter Fractal Forge com base nas etiquetas selecionadas e nas observações abaixo. Use o link de reprodução, os parâmetros e a vista capturados para reproduzir o problema. O status do renderizador indica o motor selecionado, não uma medição de desempenho. Identifique a causa, faça uma alteração pontual e verifique o resultado com testes e verificações de renderização pertinentes.';

  @override
  String get reportDialogPublish => 'Publicar no GitHub';

  @override
  String get reportDialogPublishHint =>
      'O Pi Bolt recebe o relatório. A ocorrência no GitHub será pública, incluindo as suas notas e as definições da vista.';

  @override
  String get reportPublishing =>
      'Relatório guardado neste dispositivo. A publicar no GitHub…';

  @override
  String get reportPublicationUnconfirmed =>
      'Publicação no GitHub não confirmada. O relatório foi guardado localmente.';

  @override
  String get reportDialogSave => 'Salvar relatório';

  @override
  String get reportDialogCopyJsonTitle => 'Copiar JSON do relatório';

  @override
  String get reportDialogCopiedJson => 'JSON do relatório copiado';

  @override
  String get reportGroupRendering => 'Imagem e desempenho';

  @override
  String get reportGroupNavigation => 'Movimento e zoom';

  @override
  String get reportGroupControls => 'Controles e ajustes';

  @override
  String get reportGroupCatalog => 'Catálogo, exportação e compartilhamento';

  @override
  String get reportTagFreezes => 'O app trava';

  @override
  String get reportTagCrashes => 'O app fecha sozinho';

  @override
  String get reportTagFlicker => 'A imagem pisca';

  @override
  String get reportTagArtifacts => 'Aparecem linhas ou blocos estranhos';

  @override
  String get reportTagColors => 'As cores parecem erradas';

  @override
  String get reportTagRotationReversed => 'A rotação está invertida';

  @override
  String get reportTagPanReversed => 'O deslocamento está invertido';

  @override
  String get reportTagZoomDrift => 'O zoom desvia do ponto escolhido';

  @override
  String get reportTagUnresponsive => 'Os controles não respondem';

  @override
  String get reportTagOverlap => 'Os botões se sobrepõem';

  @override
  String get reportTagExportMismatch => 'A exportação difere da prévia';

  @override
  String get reportTagLinkMismatch => 'O link compartilhado abre outra vista';

  @override
  String get reportTagLowPerformance => 'Baixo desempenho';

  @override
  String get reportTagWeakDeepZoom => 'Zoom profundo limitado';

  @override
  String get reportTagNeedsDeepZoomImplementation =>
      'É preciso implementar o zoom profundo';

  @override
  String get reportTagLowDetail => 'Poucos detalhes';

  @override
  String get reportTagNoImage => 'Sem imagem';

  @override
  String get reportTagBadInitialView => 'Vista inicial ruim';

  @override
  String get reportTagBadDefaultParams => 'Parâmetros padrão ruins';

  @override
  String get reportTagNeedsMoreControlParams => 'Faltam parâmetros de controle';

  @override
  String get reportTagRandomizeBreaks => 'Falha ao sortear';

  @override
  String get reportTagRemoveCandidate => 'Candidato à remoção';

  @override
  String get reportTagBadThumbnail => 'Miniatura ruim';

  @override
  String get reportTagWrongFractal => 'Fractal errado';

  @override
  String get reportTagMissingShader => 'Falta o shader';

  @override
  String get reportTagOther => 'Outro';

  @override
  String get moduleZetaCriticalStrip =>
      'Faixa crítica da função zeta de Riemann';

  @override
  String get zetaContours => 'Contornos de cor';

  @override
  String get zetaPhaseOnly => 'Só fase';

  @override
  String get zetaPhaseAndModulus => 'Fase e faixas de módulo';

  @override
  String get zetaGpuOnly =>
      'Este gráfico da função zeta requer um shader específico. Mude para o renderizador da GPU para vê-lo. Não há alternativa para CPU.';

  @override
  String get zetaGuides => 'Guias da faixa e da janela';

  @override
  String get moduleRecamanArcs => 'Sequência de Recamán';

  @override
  String get moduleSacksSpiral => 'Espiral de Sacks';

  @override
  String get sacksMarks => 'Marcas';

  @override
  String get sacksPrimes => 'Primos';

  @override
  String get sacksPrimesAndSquares => 'Primos e quadrados';

  @override
  String get moduleUlamSpiral => 'Espiral de Ulam';

  @override
  String get ulamStartValue => 'Valor central';

  @override
  String get ulamPattern => 'Padrão';

  @override
  String get ulamPrimes => 'Primos';

  @override
  String get ulamRandom => 'Aleatório com densidade de primos';

  @override
  String get recamanTerms => 'Termos';

  @override
  String get recamanLineWidth => 'Largura da linha (px)';

  @override
  String get recamanLayout => 'Disposição dos arcos';

  @override
  String get recamanAlternating => 'Alternados';

  @override
  String get recamanAllAbove => 'Todos acima';

  @override
  String get modulePerronTree => 'Besicovitch — Árvore de Perron (finita)';

  @override
  String get perronDepth => 'Profundidade da construção';

  @override
  String get perronOverlap => 'Escala do coração';

  @override
  String get perronAngle => 'Rotação (graus)';

  @override
  String get perronGlow => 'Intensidade do brilho';

  @override
  String get perronStyle => 'Estilo de renderização';

  @override
  String get perronGeometric => 'Geométrico';

  @override
  String get perronLuminous => 'Luminoso';

  @override
  String get perronHue => 'Matiz';

  @override
  String get perronGpuOnly =>
      'Esta visualização finita da árvore de Perron requer o renderizador de shaders. A renderização por CPU não está disponível e nenhuma imagem substituta é exibida.';

  @override
  String get recursiveSineSphereName =>
      'Esfera com deformação senoidal recursiva';

  @override
  String get recursiveSineSphereDepth => 'Profundidade da deformação';

  @override
  String get recursiveSineSphereStrength => 'Intensidade da deformação';

  @override
  String get recursiveSineSphereRadius => 'Raio da esfera';

  @override
  String get recursiveSineSpherePhase => 'Fase (radianos)';

  @override
  String get recursiveSineSphereRaySteps => 'Limite de passos por raio';

  @override
  String get recursiveSineSphereAnimate => 'Animar fase';

  @override
  String get viewerFormulaDetails => 'Detalhes da fórmula';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. Mostrar fórmula e limites.';
  }

  @override
  String get viewerUndo => 'Desfazer';

  @override
  String get viewerRedo => 'Refazer';

  @override
  String get viewerPlayCompact => 'Reproduzir';

  @override
  String get viewerEditCompact => 'Editar';

  @override
  String get viewerEditHint =>
      'Toque em Editar para sortear. Segure para abrir os controles.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get viewerEditHintOn => 'Ativado';

  @override
  String get viewerEditHintOff => 'Desativado';

  @override
  String get viewerColorCompact => 'Cor';

  @override
  String get viewerMixCompact => 'Mistura';

  @override
  String get viewerSaveCompact => 'Salvar';

  @override
  String get viewerEditTools => 'Editar fractal';

  @override
  String get viewerChooseColors =>
      'Escolha as cores. Toque e segure para sortear';

  @override
  String get viewerToolsCompact => 'Ferramentas';

  @override
  String get viewerMoreTools => 'Ferramentas';

  @override
  String get viewerToolOptions => 'Opções';

  @override
  String get viewerCopyLinkAction => 'Copiar link';

  @override
  String get viewerActionSectionSaveShare => 'Salvar e compartilhar';

  @override
  String get viewerActionSectionExploreAnimate => 'Explorar e animar';

  @override
  String get viewerActionSectionVisualEffects => 'Efeitos visuais';

  @override
  String get viewerActionSectionViewReport => 'Visualizar e relatar';

  @override
  String get viewerActionSettingsPalette => 'Configurações da paleta';

  @override
  String get viewerActionSettingsExplore => 'Configurações de exploração';

  @override
  String get viewerActionSettingsKaleidoscope =>
      'Configurações do caleidoscópio';

  @override
  String get viewerActionSettingsFourier => 'Configurações de Fourier';

  @override
  String get viewerActionSettingsText => 'Editar texto sobreposto';

  @override
  String get viewerActionSettingsCyclePalette => 'Próxima paleta';

  @override
  String get viewerActionSettingsExploreCompact => 'Configurar exploração';

  @override
  String get viewerActionSettingsPaletteCompact => 'Editar paleta';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'Próxima paleta';

  @override
  String get viewerActionSettingsFourierCompact => 'Configurar Fourier';

  @override
  String get viewerActionSettingsTextCompact => 'Editar texto';

  @override
  String get viewerActionSettingsTextCompactTitle => 'Texto';

  @override
  String get viewerActionSettingsReportCompact => 'Relatar';

  @override
  String get viewerActionSettingsRandomCompact => 'Escolhas aleatórias';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'Arco-íris';

  @override
  String paletteReliefName(String base, int number) {
    return 'Relevo de $base $number';
  }

  @override
  String get paletteHueRed => 'Vermelho';

  @override
  String get paletteHueOrange => 'Laranja';

  @override
  String get paletteHueYellow => 'Amarelo';

  @override
  String get paletteHueLime => 'Verde-limão';

  @override
  String get paletteHueGreen => 'Verde';

  @override
  String get paletteHueTeal => 'Verde-azulado';

  @override
  String get paletteHueCyan => 'Ciano';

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
  String get paletteNonCyclic => 'Não cíclica';

  @override
  String get palettePreviewUnavailable => 'Prévia da paleta indisponível';

  @override
  String get mathMilnorLimits =>
      'Visualização inspirada no modelo, não uma esfera exótica. Não escapar em N passos não prova que a órbita seja limitada. Só se considera a órbita de 0, não o lugar de conexidade completo';

  @override
  String get mathTriangleUnion => 'União de triângulos transladados';

  @override
  String get mathPerronLimits =>
      'Aproximação finita; não representa um conjunto de área zero nem o movimento contínuo de uma agulha';

  @override
  String get mathImplicitSurface => 'Superfície implícita 3D';

  @override
  String get mathLevelSetIntersection =>
      'Interseção conservadora de conjuntos de nível';

  @override
  String get mathSineSphereLimits =>
      'Esfera finita com deformação senoidal; não é uma SDF nem um fractal infinito';

  @override
  String get mathDomainWarping =>
      'Inspirado na deformação de domínio de Íñigo Quílez';

  @override
  String get mathNumberWalls => 'Muros numéricos';

  @override
  String get mathFiniteField => 'Corpo finito';

  @override
  String get mathDiscreteField => 'Campo discreto';

  @override
  String get mathToeplitzDeterminants => 'Determinantes exatos de Toeplitz';

  @override
  String get mathWallSimilarity =>
      'A autossimilaridade depende da sequência e do módulo';

  @override
  String get mathWallVariants =>
      'Variantes de sequência de um mesmo muro numérico';

  @override
  String get mathComplexDynamics => 'Dinâmica complexa';

  @override
  String get mathRootFinding => 'Busca de raízes';

  @override
  String get mathGeometricConstructions =>
      'Sistemas de funções iteradas (IFS) e construções geométricas';

  @override
  String get mathMapsAndFlows => 'Mapas, fluxos e atratores';

  @override
  String get mathTilings => 'Ladrilhamentos, substituições e sistemas L';

  @override
  String get mathAutomata => 'Autômatos celulares e crescimento';

  @override
  String get mathScientificFields =>
      'Campos, espectros e visualização científica';

  @override
  String get mathArtisticSystems => 'Sistemas procedurais e artísticos';

  @override
  String get mathUnclassified => 'Sem classificação';

  @override
  String get mathReviewedRecurrence => 'Recorrência verificada no código-fonte';

  @override
  String get mathNamedConfiguration => 'Configuração com nome';

  @override
  String get mathUnverifiedIdentity => 'Identidade não verificada';

  @override
  String get mathFormulaNotReviewed => 'Fórmula não revisada';

  @override
  String get mathInspiredTiling => 'Visualização inspirada em ladrilhamento';

  @override
  String get mathInspiredPacking => 'Construção inspirada em empacotamento';

  @override
  String get mathParameters => 'Configuração de parâmetros';

  @override
  String get mathExponentFamily => 'Membro da família de expoentes';

  @override
  String get mathColoringVariant => 'Variante de coloração';

  @override
  String get mathMeasurementVariant => 'Variante de coloração ou medição';

  @override
  String get mathRelatedMethod => 'Método relacionado';

  @override
  String get mathDifferentRecurrence => 'Recorrência diferente';

  @override
  String get mathParameterPlane => 'Plano de parâmetros';

  @override
  String get mathDynamicalPlane => 'Plano dinâmico';

  @override
  String get mathRootBasins => 'Bacias de raízes';

  @override
  String get mathEscapeView => 'Vista de escape e limitação';

  @override
  String get mathSlice2d => 'Corte 2D';

  @override
  String get mathVolume3d => 'Volume 3D';

  @override
  String get mathComplex => 'Complexo';

  @override
  String get mathReal => 'Real';

  @override
  String get mathQuaternion => 'Quatérnio';

  @override
  String get mathBicomplex => 'Bicomplexo';

  @override
  String get mathUnverified => 'Não verificado';

  @override
  String get mathDiscrete => 'Discreto';

  @override
  String get mathView2d => 'Vista 2D';

  @override
  String get mathView3d => 'Vista 3D';

  @override
  String get mathReviewedConfiguration =>
      'Recorrência verificada no código-fonte; configuração inicial com nome';

  @override
  String get mathNumericalRegularization =>
      'Recorrência verificada no código-fonte; pode haver regularização numérica';

  @override
  String get mathConvergenceCaution =>
      'Atualização verificada no código-fonte; a cor não prova convergência';

  @override
  String get mathUnboundUpdate =>
      'Atualização efetiva não verificada: o parâmetro uniforme de relaxação não recebe valor';

  @override
  String get mathTilingLimits =>
      'Inspirado em ladrilhamento; não se verificou se o ladrilhamento por substituição é exato';

  @override
  String get mathPackingLimits =>
      'Inspirado em empacotamento; tangência canônica não verificada';

  @override
  String get mathInspiredRule =>
      'Visualização procedural inspirada em uma regra';

  @override
  String get mathRuleView => 'Vista de regra procedural';

  @override
  String get mathRuleVisualization => 'Visualização de regra procedural';

  @override
  String get mathNearestRoot => 'Coloração de bacias pela raiz mais próxima';

  @override
  String get mathInitialConditions =>
      'Escape ou limitação das condições iniciais, não densidade de órbitas';

  @override
  String get mathTimeSlice => 'Corte 2D variável no tempo de um estado 4D';

  @override
  String get mathEscapeTime => 'Tempo de escape';

  @override
  String get mathOrbitTrap => 'Coloração por armadilha de órbita';

  @override
  String get mathHouseholder => 'Correção de Householder';

  @override
  String get mathNoRelationship => 'Nenhuma relação verificada';

  @override
  String get mathJuliaParameters =>
      'Configuração de parâmetros do Julia quadrático';

  @override
  String get mathExponentLimits =>
      'Membro da família de expoentes; não é necessariamente um polinômio';

  @override
  String get mathPhoenixMemory =>
      'Recorrência diferente: termo de memória, não coloração de Julia';

  @override
  String get mathMandelbrotColoring =>
      'Variante de coloração ou medição do Mandelbrot quadrático';

  @override
  String get mathConjugatePower =>
      'Recorrência diferente: conjugação antes da potenciação';

  @override
  String get mathAbsolutePower =>
      'Recorrência diferente: valor absoluto de cada componente antes da potenciação';

  @override
  String get mathProceduralRule =>
      'Configuração de regra; visualização procedural, não evolução verificada de um autômato celular';

  @override
  String get mathRootMethods =>
      'Métodos relacionados de busca de raízes; não são sinônimos';

  @override
  String get mathAperiodicTilings =>
      'Ladrilhamentos aperiódicos relacionados; não são sinônimos';

  @override
  String get mathInversiveConstructions =>
      'Construções inversivas relacionadas, em dimensões diferentes; corte ou projeção não verificados';

  @override
  String get mathAlgebraDimension =>
      'A álgebra subjacente difere da dimensão renderizada';

  @override
  String get mathDifferentAlgebra =>
      'Método relacionado em outra álgebra; não equivale à versão complexa';

  @override
  String get mathUnverifiedFormula =>
      'Fórmula não verificada: este renderizador não passou por revisão matemática';

  @override
  String get mathPerformance => 'Fractais para performances audiovisuais';

  @override
  String get mathProjectionXZ => 'Órbita 3D finita projetada em x-z';

  @override
  String get mathProjectionOblique =>
      'Órbita 3D finita projetada em um plano oblíquo com base ortonormal';

  @override
  String get mathFixedStep => 'Trajetória RK4 com passo fixo';

  @override
  String get mathTrajectoryLimits =>
      'Aproximação numérica finita (salvam-se a semente, o tamanho do passo e as quantidades de passos descartados e de amostras); vistas antigas mantêm o retrato anterior';

  @override
  String get mathNumberTheory => 'Teoria dos números';

  @override
  String get mathDomainColoring => 'Coloração de domínio';

  @override
  String get mathBorwein =>
      'Série eta acelerada pelo método de Borwein com equação funcional';

  @override
  String get mathZetaLimits =>
      'Cálculo numérico de ζ para −10 ≤ Re(s) ≤ 10 e |Im(s)| ≤ 50. As cores se encontram nos zeros: os zeros triviais ficam nos inteiros pares negativos do eixo real. Os zeros não triviais exibidos em Re(s) = ½ ilustram a hipótese de Riemann; isto não é uma prova.';

  @override
  String get mathSquareGrid => 'Grade quadrada';

  @override
  String get mathAntWalk => 'Caminhada multicolorida exata da formiga';

  @override
  String get mathAntLimits => 'Caminhada finita em uma grade limitada';

  @override
  String get mathAntRules => 'Variantes da regra de giro de uma mesma formiga';

  @override
  String get mathIntegers => 'Inteiros';

  @override
  String get mathSquareSpiral => 'Espiral quadrada de inteiros';

  @override
  String get mathUlam => 'Espiral de primos de Ulam';

  @override
  String get mathUlamLimits =>
      'Distribuição de primos em uma espiral quadrada finita, não um fractal autossimilar';

  @override
  String get mathArchimedeanSpiral =>
      'Espiral de Arquimedes de números inteiros';

  @override
  String get mathSacks => 'Espiral numérica de Sacks';

  @override
  String get mathSacksLimits =>
      'Distribuição de primos em uma espiral finita, não um fractal autossimilar';

  @override
  String get mathNumberLine => 'Semicírculos na reta numérica';

  @override
  String get mathRecaman => 'Diagrama de arcos da sequência OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'Diagrama finito de uma sequência de inteiros, não um fractal autossimilar';

  @override
  String mathStartingName(String name) {
    return 'Configuração inicial: $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation; apenas a órbita finita de 0';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, refletida para Re(s) < ½. O matiz mostra arg ζ(s); as faixas opcionais mostram log|ζ(s)|. A guia clara marca Re(s) = ½ e as guias tênues marcam Re(s) = 0 e 1.';
  }

  @override
  String get mathLatticeLimits =>
      '256 pontos em um anel, até 160 gerações. Cada ponto usa os dois vizinhos da linha anterior.';

  @override
  String mathAntRule(String turn) {
    return 'Gire conforme $turn, defina a cor como (k + 1) mod comprimento da regra e avance uma célula';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation; k = 1 no centro, depois à direita, para cima, à esquerda e para baixo em anéis quadrados cada vez maiores. A primalidade é determinada de forma exata por divisão por tentativa nos anéis 0–500.';
  }

  @override
  String get mathSacksRule =>
      'n no raio √n, ângulo 2π√n; quadrados no semieixo x positivo';

  @override
  String get mathRecamanRule =>
      'a(0) = 0; a(n) = a(n−1) − n se o resultado for positivo e ainda não tiver aparecido; caso contrário, a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations; aproximação finita por RK4 a partir de $seed, dt=$step, passos descartados=$burnIn, amostras=$samples; projeção=$projection; vistas salvas em versões anteriores mantêm o retrato das condições iniciais';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation; potência real com escolha de ramo (atan); $initial; raio mínimo 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation; variante de mapa racional, não iteração inversa; $initial; raio mínimo 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation; polinômio de grau inteiro; $initial; raio mínimo 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation; Tricorn quadrático';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation; membro da família de potências';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation; membro da família de potências; potência real com escolha de ramo';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation; o modo $mode da armadilha de órbita muda a medição ou a coloração, não a recorrência';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation; componentes transcendentais limitados a +/-20; log e divisão com proteção';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation; componentes de entrada limitados a +/-12; log e divisão com proteção';
  }

  @override
  String mathLifeRule(String rule) {
    return 'Tipo Jogo da Vida $rule; visualização procedural da regra, não evolução verificada de um autômato celular';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation; divisão regularizada; a cor não prova convergência';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'Fórmula efetiva não verificada: shader $equation; o parâmetro uniforme de relaxação não recebe valor';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation; divisão regularizada';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; Em radianos. A partir de (0.1, 0), pule 50 passos. A cor de cada pixel indica a distância até o ponto mais próximo da órbita restante, não o número de visitas.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations; estado inicial = 4*pixel; vista de escape e limitação';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation; quatérnio; $initial';
  }

  @override
  String get mathStartingConfiguration => 'Configuração inicial';

  @override
  String get mathCurrentRule => 'Regra ou fórmula atual';

  @override
  String get mathFibonacciStatus =>
      'Corte inicial 2D de C², não invariante. Escuro: sem escape em N passos, o que não prova que a órbita seja limitada. Comparações em ponto flutuante não são provas.';

  @override
  String get moduleUniformSpanningTree => 'Árvore geradora uniforme';

  @override
  String get treeDescription =>
      'Caminhadas de Wilson com eliminação de laços em uma grade quadrada finita. Os vértices da borda só se ligam a vizinhos dentro da grade. Toque em um vértice para ver o caminho até a raiz. Reinicie para repetir um passo por vez.';

  @override
  String get treeSide => 'Lado da grade';

  @override
  String get treeRoot => 'Raiz';

  @override
  String get treeTopLeft => 'Superior esquerdo';

  @override
  String get treeTopRight => 'Superior direito';

  @override
  String get treeBottomLeft => 'Inferior esquerdo';

  @override
  String get treeBottomRight => 'Inferior direito';

  @override
  String get treeCenter => 'Centro';

  @override
  String get treeSeed => 'Semente';

  @override
  String get treeBudget => 'Limite da caminhada (passos)';

  @override
  String get treeReset => 'Reiniciar caminhada';

  @override
  String get treeFinish => 'Concluir caminhada';

  @override
  String get treeStep => 'Avançar';

  @override
  String treeStatus(int vertex, int root) {
    return 'Vértice $vertex · Raiz $root';
  }

  @override
  String treeWalking(int step) {
    return 'Passo $step da caminhada';
  }

  @override
  String get treeCapped =>
      'Limite de passos atingido. Aumente o limite da caminhada ou mude a semente.';

  @override
  String get moduleSleTrace => 'Traço de Schramm–Loewner (SLE)';

  @override
  String get sleDescription =>
      'Acompanhe uma aproximação finita da SLE cordal no semiplano superior. Um processo browniano gerado a partir de uma semente, com variância κt, move a fenda. A dimensão teórica descreve a curva limite.';

  @override
  String get sleKappa => 'Difusividade κ';

  @override
  String get sleSteps => 'Passos';

  @override
  String get sleMillis => 'Passo de tempo (× 0,001)';

  @override
  String get sleSeed => 'Semente';

  @override
  String get sleReseed => 'Trocar semente';

  @override
  String sleSettings(int seed, int steps) {
    return 'Semente $seed · Passos: $steps';
  }

  @override
  String sleTheory(String dimension) {
    return 'Dimensão teórica 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'Aglomerados aleatórios FK';

  @override
  String get fkDescription =>
      'As cores agrupam os sítios conectados. O dourado traça o laço de interface mais longo. A ligação pela moldura externa une os sítios da borda. Com q = 1, as ligações se abrem de forma independente com probabilidade p. Para q maior, as 12 varreduras de atualização das ligações podem terminar antes de a amostra atingir o equilíbrio.';

  @override
  String get fkSize => 'Sítios por lado';

  @override
  String get fkP => 'Parâmetro de ligação p';

  @override
  String get fkQ => 'Peso do aglomerado q';

  @override
  String get fkSeed => 'Semente';

  @override
  String get fkWired => 'Unir sítios da borda';

  @override
  String get fkFreeLabel => 'Livre';

  @override
  String get fkWiredLabel => 'Interligada';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aglomerados',
      one: 'aglomerado',
      zero: 'aglomerados',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => 'Medida autossimilar';

  @override
  String get measureDescription =>
      'Compare como os mapas ponderados fᵢ(x) = rᵢx + tᵢ distribuem a massa. As barras mostram os intervalos delimitadores. A faixa mostra um histograma finito. A fórmula usa as probabilidades de mapas compostos distintos e fornece uma estimativa mesmo quando há sobreposição de mapas.';

  @override
  String measureRate(int index) {
    return 'Razão $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return 'Translação $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return 'Peso $index';
  }

  @override
  String measureDimension(String value) {
    return 'Dimensão aproximada · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => 'Mapas coincidentes combinados';

  @override
  String get measureRebuild => 'Reconstruir';

  @override
  String get modulePoissonVoronoiCrossing => 'Travessia de Poisson–Voronoi';

  @override
  String get vorDescription =>
      'Aumente p para ocupar mais células sem alterar suas marcas. As cores agrupam células que compartilham arestas. O dourado indica uma travessia. Esta aproximação finita de Poisson usa uma amostra de até 180 sítios dentro do quadrado e ignora os de fora.';

  @override
  String get vorProbability => 'Probabilidade de ocupação p';

  @override
  String get vorSeed => 'Semente';

  @override
  String get vorBudget => 'Limite de busca (células)';

  @override
  String get vorFound => 'Travessia encontrada';

  @override
  String get vorAbsent => 'Sem travessia nesta janela finita';

  @override
  String get vorCapped => 'Busca interrompida ao atingir o limite de cálculo';

  @override
  String get mathProjectionCamera => 'Órbita 3D giratória';

  @override
  String get moduleLorenz3D => 'Atrator de Lorenz (3D)';

  @override
  String get moduleRossler3D => 'Atrator de Rössler (3D)';

  @override
  String get moduleHenonRecurrence => 'Recorrência de Hénon';

  @override
  String get henonRecurrenceRate => 'Recorrência';

  @override
  String get mathHenonRecurrence =>
      'Compare 256 pontos após 100 passos a partir da origem. Uma célula iluminada indica duas visitas cuja distância não ultrapassa o limite.';

  @override
  String get moduleDoubleDimer => 'Laços do modelo de dímeros duplos';

  @override
  String get dimerDescription =>
      'Compare dois emparelhamentos perfeitos independentes de uma grade quadrada finita. As arestas comuns aparecem uma só vez em cinza. Os demais laços recebem cores conforme a profundidade de aninhamento. Este modelo finito não representa o limite de escala no semiplano.';

  @override
  String get dimerLayer => 'Camada';

  @override
  String get dimerGrid => 'Tamanho da grade';

  @override
  String get dimerSeed => 'Semente';

  @override
  String get dimerBudget => 'Limite de contagem (estados)';

  @override
  String get dimerOverlay => 'Sobreposição';

  @override
  String get dimerA => 'Emparelhamento A';

  @override
  String get dimerB => 'Emparelhamento B';

  @override
  String get dimerLoops => 'Apenas laços';

  @override
  String get dimerCapped =>
      'Sem amostra: limite de contagem atingido. Aumente o limite ou use uma grade menor.';

  @override
  String get moduleEpicycles => 'Epiciclos';

  @override
  String get epicyclesPath => 'Trajeto';

  @override
  String get epicyclesStar => 'Estrela';

  @override
  String get epicyclesSquare => 'Quadrado';

  @override
  String get epicyclesKoch => 'Floco de neve de Koch';

  @override
  String get epicyclesHilbert => 'Laço de Hilbert';

  @override
  String get epicyclesCustom => 'Trajeto personalizado';

  @override
  String get epicyclesTerms => 'Termos';

  @override
  String get epicyclesSpeed => 'Velocidade';

  @override
  String get epicyclesShowCircles => 'Mostrar círculos';

  @override
  String get epicyclesShowTrace => 'Mostrar traçado';

  @override
  String get epicyclesWave => 'Círculo e onda';

  @override
  String get epicyclesDrawing => 'Desenho com círculos';

  @override
  String get epicyclesDraw => 'Desenhar';

  @override
  String get epicyclesTime => 'Tempo';

  @override
  String get epicyclesReadyToDraw =>
      'Faça um traço no gráfico. Ele se fechará quando você soltar.';

  @override
  String get epicyclesShortStroke =>
      'Faça um traço mais longo (pelo menos 8 pontos). O trajeto anterior foi mantido.';

  @override
  String get epicyclesEmptyStroke =>
      'Faça um traço que percorra o gráfico. O trajeto anterior foi mantido.';

  @override
  String get epicyclesUnavailable =>
      'Não foi possível carregar os epiciclos. Reabra o módulo para tentar novamente.';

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
      zero: '0 círculos',
    );
    return 'Epiciclos: $path, $_temp0, erro de $errorString% do tamanho do trajeto.';
  }

  @override
  String get epicyclesWaveValue =>
      'Círculo e onda: a altura do ponto em rotação traça uma onda senoidal.';

  @override
  String get param4DSlice => 'Corte 4D';

  @override
  String get moduleTesseract => 'Tesserato';

  @override
  String get tesseractView => 'Vista 4D';

  @override
  String get tesseractWireframe => 'Estrutura de arestas do tesserato';

  @override
  String get tesseractHypersphere => 'Corte de hiperesfera';

  @override
  String get tesseractSlicePosition => 'Posição do corte (w)';

  @override
  String tesseractAngle(String plane) {
    return 'Rotação no plano $plane';
  }

  @override
  String get tesseractProjectionDistance => 'Distância de projeção (w)';

  @override
  String tesseractAxis(String axis) {
    return 'Eixo $axis';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return 'Rotação: $angles.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Corte em w = $wString: vazio. Mova w para um valor entre −1 e 1 para ver um corte.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Corte em w = $wString: um ponto.';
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

    return 'Corte em w = $wString: uma bola de raio $radiusString.';
  }

  @override
  String get tesseractLoading => 'Carregando geometria 4D…';

  @override
  String get tesseractUnavailable =>
      'Não foi possível carregar a geometria 4D. Reinicie o app ou recarregue a página para tentar novamente.';

  @override
  String get coastlineMeasure => 'Medir';

  @override
  String get coastlineTitle => 'Régua do litoral';

  @override
  String get coastlineShape => 'Forma de referência';

  @override
  String get coastlineSnowflake => 'Floco de neve de Koch';

  @override
  String get coastlineOpenCurve => 'Curva de Koch aberta';

  @override
  String get coastlineReference =>
      'Passos do compasso na curva de referência. A unidade de comprimento é o lado da base.';

  @override
  String get coastlineRuler => 'Comprimento da régua';

  @override
  String coastlineRulerValue(String ruler) {
    return 'Comprimento da régua: $ruler';
  }

  @override
  String get coastlineLength => 'Comprimento medido';

  @override
  String coastlineLengthValue(String length) {
    return 'Comprimento medido: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'Dimensão estimada: $estimate. Conhecida: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'Profundidade $depth · Faixa da régua: de $small a $large';
  }

  @override
  String get coastlineChart => 'Ajuste log-log · Dimensão = 1 − inclinação';

  @override
  String get coastlineLogRuler => 'ln(comprimento da régua)';

  @override
  String get coastlineLogLength => 'ln(comprimento medido)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'Comprimento da régua: $ruler; comprimento medido: $length.';
  }

  @override
  String get coastlineLoading => 'Medindo a curva de referência…';

  @override
  String get coastlineUnavailable =>
      'Não foi possível carregar a medição. Feche e reabra Medir para tentar de novo. Se o problema persistir, recarregue o app.';

  @override
  String get startupLoading => 'Carregando…';

  @override
  String get startupFailed => 'Falha na inicialização';

  @override
  String get startupRecovery =>
      'Não foi possível concluir o carregamento do app. Tente novamente ou inicie com SAFE_MODE=1 para obter um diagnóstico.';

  @override
  String get safeModeBanner =>
      'MODO SEGURO: renderização por shaders desativada para investigar falhas no dispositivo.';

  @override
  String get catalogListPreviewApproximate => 'Prévia aproximada';

  @override
  String get gaussianQuaternionSlice => 'Corte de quatérnios';

  @override
  String gaussianStepValue(int limit) {
    return 'Passo máximo ao quadrado: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'Semente aleatória: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'Tempo: $percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'Esquema de cores $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'Fusão na emenda · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'Predefinição de exportação $name, $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'Predefinição de exportação $name, $details, selecionada';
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
      'A interface de exportação de vídeo está em desenvolvimento. Toque em Exportar para usar as opções padrão.';

  @override
  String shareFractalCaption(String name) {
    return '$name no Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog =>
      'Registro de diagnóstico do Flutter Fractal Forge';

  @override
  String get failureRetry => 'Tente novamente.';

  @override
  String get failureStorage =>
      'Verifique o espaço livre e as permissões de gravação e tente de novo.';

  @override
  String get failureDirectory =>
      'Não foi possível abrir a pasta de destino. Verifique o acesso e tente novamente.';

  @override
  String get failureUnsupported =>
      'Esta operação não está disponível nesta plataforma.';

  @override
  String get failureSize => 'Escolha uma imagem menor e tente novamente.';

  @override
  String get failureBusy =>
      'Aguarde o fim da exportação atual e tente novamente.';

  @override
  String get batchRestoreFailed =>
      'Não foi possível restaurar a vista original. Reabra o fractal.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'Exportando $index/$total: $name';
  }

  @override
  String get batchBuildingSheet => 'Montando a folha de contato…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'Cancelado após $count/$total';
  }

  @override
  String batchExportLocation(String path) {
    return 'Salvo em: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'Folha de contato: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'Não foi possível aplicar o papel de parede: $error A cópia foi salva apenas na pasta do app.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'Sintaxe FRM inválida no caractere $position. Confira o exemplo abaixo.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'Variável desconhecida: $name';
  }

  @override
  String get frmEvaluationFailed =>
      'Não foi possível calcular a fórmula. Verifique as variáveis e as operações.';

  @override
  String get cpuFallbackTitle => 'Renderizador estável ativo';

  @override
  String get trajectoryRenderFailed =>
      'Não foi possível renderizar a trajetória. Redefina a vista ou tente outro fractal.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'Verificação da CPU: APROVADA, proporção=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'Verificação da CPU: ALERTA, proporção=$ratio';
  }

  @override
  String get cpuRenderFailed =>
      'Falha na renderização por CPU. Tente outro fractal.';

  @override
  String get cpuHighResolution => 'Alta resolução ✦';

  @override
  String get rendererHighPrecision => 'Alta precisão (CPU)';

  @override
  String get rendererFiniteTrajectory => 'Trajetória RK4 finita';

  @override
  String get rendererPrecisionPending => 'Precisão pendente';

  @override
  String get rendererDeepPreview => 'Prévia de zoom profundo na GPU';

  @override
  String get rendererCpuPrecision => 'Precisão da CPU';

  @override
  String get fourierSpatialView => 'Vista espacial';

  @override
  String get fourierMagnitude => 'Magnitude de Fourier';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees graus',
      one: '1 grau',
      zero: '0 graus',
    );
    return 'Eixo dominante da energia de Fourier: $orientation a $_temp0';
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
    return 'Espectro de Fourier. Potência nas baixas frequências: $low por cento, nas médias: $mid por cento e nas altas: $high por cento. $axis. Entropia espectral $entropy, planicidade espectral $flatness, anisotropia $anisotropy, fluxo espectral $flux. Análise numérica finita do campo base da área visível atual.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'Espectro indisponível para o quadro atual. Exibindo o último resultado disponível. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'Profundidade de recursão: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'Grade de base 3: $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied células ocupadas',
      one: '1 célula ocupada',
      zero: '0 células ocupadas',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total células no total',
      one: '1 célula no total',
      zero: '0 células no total',
    );
    return '$name, $_temp0, $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'Norma estimada da transformada de Fourier restrita: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'Energia máxima retida estimada: $value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'Vazamento mínimo estimado: $value%';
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
      other: '$iterations iterações',
      one: '1 iteração',
      zero: '0 iterações',
    );
    return 'Resíduo de convergência: $value, após $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'Erro de shader';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'Tentativa $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'Falha ao compilar o shader. Este fractal pode ser incompatível com seu dispositivo.';

  @override
  String get shaderMissing =>
      'Arquivo de shader não encontrado. Reinstale o app.';

  @override
  String get shaderMemory =>
      'Memória da GPU insuficiente. Tente fechar outros apps.';

  @override
  String get shaderUnsupported =>
      'Sua GPU não atende aos requisitos do shader deste fractal.';

  @override
  String get shaderCompilationTip =>
      'O shader deste fractal pode ser incompatível com sua GPU. Tente um tipo de fractal mais simples.';

  @override
  String get shaderMissingTip =>
      'Parece que o arquivo de shader está faltando. Reinstalar o app pode resolver o problema.';

  @override
  String get shaderMemoryTip =>
      'Feche outros apps para liberar memória da GPU e tente novamente.';

  @override
  String get shaderUnsupportedTip =>
      'A GPU do dispositivo pode não ter os recursos exigidos por este fractal.';

  @override
  String get shaderRestartTip =>
      'Se o problema persistir, tente reiniciar o app ou o dispositivo.';

  @override
  String get errorShowDetails => 'Mostrar detalhes';

  @override
  String get errorHideDetails => 'Ocultar detalhes';

  @override
  String get errorStackTrace => 'Pilha de chamadas';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas',
      one: '1 linha',
      zero: '0 linhas',
    );
    return '$trace\n… e mais $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'Falha ao compilar ou carregar o shader. Tente outro fractal ou reinicie o app.';

  @override
  String get errorNetworkTitle => 'Erro de conexão';

  @override
  String get errorNetworkRecovery =>
      'Não foi possível conectar. Verifique sua conexão com a internet.';

  @override
  String get errorCriticalTitle => 'Algo deu errado';

  @override
  String get errorCriticalRecovery =>
      'Ocorreu um erro inesperado. Reinicie o app.';

  @override
  String get errorGenericTitle => 'Ocorreu um erro';

  @override
  String get errorGenericRecovery => 'Algo deu errado. Tente novamente.';

  @override
  String get errorShaderPermanent => 'Falha ao carregar o shader';

  @override
  String get errorShaderIncompatible =>
      'Este fractal não é compatível com seu dispositivo. Tente outro fractal.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'Falha ao compilar o shader. Tentativa $attempt de $total.';
  }

  @override
  String get errorSwitchFractal => 'Trocar fractal';

  @override
  String get shaderLabTitle => 'Laboratório de shaders';

  @override
  String get shaderLabFailed => 'Erro ao carregar FragmentProgram';

  @override
  String get shaderLabLoading => 'FragmentProgram: carregando…';

  @override
  String get shaderLabLoaded => 'FragmentProgram: carregado';

  @override
  String get shaderLabRun => 'Executar teste';

  @override
  String get shaderLabRunning => 'Executando…';

  @override
  String get shaderLabSolid => '1) Cor sólida (Container)';

  @override
  String get shaderLabGradient => '2) LinearGradient integrado';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title  (proporção de pixels escuros: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'Carregando shader…';

  @override
  String viewerFourierHint(String action) {
    return 'Veja o fractal atual nos domínios espacial e da frequência. $action';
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
    return '$value ($percent%)';
  }

  @override
  String exportTooLarge(int width, int height, int limit) {
    return 'Exportação grande demais: $width×$height ultrapassa o limite de $limit pixels. Escolha um tamanho menor.';
  }

  @override
  String get performanceTitle => 'DESEMPENHO';

  @override
  String get performanceShort => 'DESEMP.';

  @override
  String get performanceUnavailable => 'Indisponível';

  @override
  String get performanceBuild => 'CONSTRUÇÃO';

  @override
  String get performanceRaster => 'RASTERIZAÇÃO';

  @override
  String get performanceTotal => 'TOTAL';

  @override
  String get performanceLong => 'LONGOS';

  @override
  String get performanceMemory => 'MEMÓRIA';

  @override
  String get performanceExcellent => 'EXCELENTE';

  @override
  String get performanceGood => 'BOA';

  @override
  String get performanceFair => 'REGULAR';

  @override
  String get performancePoor => 'RUIM';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compilações de shader detectadas',
      one: '1 compilação de shader detectada',
      zero: '0 compilações de shader detectadas',
    );
    return '$_temp0';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get mathFiniteConstruction =>
      'Construção finita, não um fractal infinito.';

  @override
  String get mathOrbitSample =>
      'Apenas uma amostra finita de uma única órbita é exibida.';

  @override
  String get mathSeparatedCircles =>
      'Os círculos vizinhos estão separados, não são tangentes.';

  @override
  String get mathPixelOrbitLimits =>
      'Cada pixel inicia uma órbita finita. A imagem não mostra o atrator completo.';

  @override
  String get mathSteffensen => 'Método de Steffensen';

  @override
  String get mathElementaryLimits =>
      'Somente as regras 90 e 150 usam fórmulas fechadas. As demais usam texturas.';

  @override
  String get mathRuleTexture =>
      'O shader desenha uma textura procedural, não a evolução segundo esta regra.';

  @override
  String get mathZetaNewtonLimits =>
      'Aproximação de zeta com um número finito de termos; a cor não comprova a convergência';

  @override
  String get mathAizawaLimits =>
      'A imagem projeta seis trajetórias numéricas curtas em um plano.';

  @override
  String get mathRayMarching => 'Avanço do raio em etapas';

  @override
  String get mathRayMarchingLimits =>
      'O avanço do raio usa uma estimativa de distância com um limite fixo de iterações.';
}
