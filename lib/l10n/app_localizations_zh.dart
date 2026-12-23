// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Milnor — Brieskorn 軌道（靈感創作）';

  @override
  String get milnorGpuOnly =>
      '這個軌道以 Milnor — Brieskorn 為靈感，必須使用著色器繪製。不支援 CPU 顯示，也不會顯示替代影像。';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => '此碎形的最大放大倍率';

  @override
  String get catalogOption3Fold => '三重對稱';

  @override
  String get catalogOption6Fold => '六重對稱';

  @override
  String get catalogOptionBilateral => '左右對稱';

  @override
  String get catalogOptionBlueYellowOpponent => '藍黃對立色';

  @override
  String get catalogOptionClassicBubbles => '經典氣泡';

  @override
  String get catalogOptionCrystalline => '晶體狀';

  @override
  String get catalogOptionCube => '立方體';

  @override
  String get catalogOptionCubicVoids => '立方體空洞';

  @override
  String get catalogOptionCubicZZz => '三次式 z(zz)';

  @override
  String get catalogOptionCubicZzZ => '三次式 (zz)z';

  @override
  String get catalogOptionCustom => '自訂';

  @override
  String get catalogOptionDensity => '密度';

  @override
  String get catalogOptionHighContrastMono => '高對比單色';

  @override
  String get catalogOptionHorseshoe => '馬蹄形';

  @override
  String get catalogOptionLazySusan => '旋轉盤';

  @override
  String get catalogParamRateSequence => '速率順序';

  @override
  String get catalogParamRateC => '速率 C';

  @override
  String get lyapunovGpuOnly => '無法使用 CPU 顯示此李雅普諾夫序列。請切換至 GPU。';

  @override
  String get lazySusanGpuOnly => '旋轉盤需要 GPU。請切換至 GPU 或選擇其他變體。';

  @override
  String get catalogOptionHydrogenBlue => '氫藍';

  @override
  String get catalogOptionLinear => '線性';

  @override
  String get catalogOptionMagmaCore => '岩漿核心';

  @override
  String get catalogOptionNone => '無';

  @override
  String get catalogOptionOctahedron => '正八面體';

  @override
  String get catalogOptionOrganic => '有機形態';

  @override
  String get catalogOptionPearlDrift => '珍珠漂流';

  @override
  String get catalogOptionQuadratic => '二次式';

  @override
  String get catalogOptionQuadraticJulia => '二次 Julia';

  @override
  String get catalogOptionSinusoidal => '正弦形';

  @override
  String get catalogOptionSpectral => '光譜';

  @override
  String get catalogOptionSphere => '球體';

  @override
  String get catalogOptionSpherical => '球形';

  @override
  String get catalogOptionSpiral => '螺旋';

  @override
  String get catalogOptionSwirl => '漩渦';

  @override
  String get catalogOptionTetrahedral => '四面體形';

  @override
  String get catalogOptionTorus => '環面';

  @override
  String get catalogOptionViridisDepth => 'Viridis 景深';

  @override
  String get catalogOptionWarmCoolRelief => '冷暖浮雕';

  @override
  String get catalogParamAImag => 'a（虛部）';

  @override
  String get catalogParamAReal => 'a（實部）';

  @override
  String get catalogParamAdvection => '平流';

  @override
  String get catalogParamAffineScale => '仿射縮放';

  @override
  String get catalogParamAffineWeight => '仿射權重';

  @override
  String get catalogParamAlpha => 'α 值';

  @override
  String get catalogParamAlphaWeight => 'α 權重';

  @override
  String get catalogParamAngularRepeats => '角向重複次數';

  @override
  String get catalogParamArchesPerSpan => '每跨拱數';

  @override
  String get catalogParamAutomatonMode => '自動機模式';

  @override
  String get catalogParamBImag => 'b（虛部）';

  @override
  String get catalogParamBReal => 'b（實部）';

  @override
  String get catalogParamBarThickness => '桿粗';

  @override
  String get catalogParamBaseFrequency => '基頻';

  @override
  String get catalogParamBasinCount => '吸引域數';

  @override
  String get catalogParamBetaWeight => 'β 權重';

  @override
  String get catalogParamBirthMask => '誕生遮罩';

  @override
  String get catalogParamBranchAngle => '分枝角度';

  @override
  String get catalogParamBranchDensity => '分枝密度';

  @override
  String get catalogParamBranchPoint => '分枝點';

  @override
  String get catalogParamBranchRatio => '分枝比例';

  @override
  String get catalogParamBranchScale => '分枝縮放';

  @override
  String get catalogParamBranchSpread => '分枝展幅';

  @override
  String get catalogParamBulbPower => '球莖次方';

  @override
  String get catalogParamC2Imag => 'C2 虛部';

  @override
  String get catalogParamC2Real => 'C2 實部';

  @override
  String get catalogParamCImag => 'C 虛部';

  @override
  String get catalogParamCImagLabel => 'C 虛部';

  @override
  String get catalogParamCReal => 'C 實部';

  @override
  String get catalogParamCRealLabel => 'C 實部';

  @override
  String get catalogParamCanopySpread => '樹冠展幅';

  @override
  String get catalogParamCellJitter => '細胞抖動';

  @override
  String get catalogParamCellScale => '細胞尺度';

  @override
  String get catalogParamCellsPerUnit => '每單位細胞數';

  @override
  String get catalogParamChamberGrowth => '腔室生長';

  @override
  String get catalogParamChildDivisor => '子層除數';

  @override
  String get catalogParamChildRatio => '子層比例';

  @override
  String get catalogParamChildScale => '子層縮放';

  @override
  String get catalogParamChirpPeriod => '掃頻週期';

  @override
  String get catalogParamCircleRadius => '圓半徑';

  @override
  String get catalogParamCircles => '圓數';

  @override
  String get catalogParamCoefficientDecay => '係數衰減';

  @override
  String get catalogParamColorCount => '顏色數';

  @override
  String get catalogParamColorMode => '色彩模式';

  @override
  String get catalogParamColorSpeed => '變色速度';

  @override
  String get catalogParamColourCycle => '色彩循環';

  @override
  String get catalogParamComplexity => '複雜度';

  @override
  String get catalogParamConformalWarp => '保角扭曲';

  @override
  String get catalogParamConstant => '常數';

  @override
  String get catalogParamConstantImag => '常數虛部';

  @override
  String get catalogParamConstantReal => '常數實部';

  @override
  String get catalogParamControlSeed => '控制種子';

  @override
  String get catalogParamCoupling => '耦合';

  @override
  String get catalogParamCriticalOrbitMode => '臨界軌道模式';

  @override
  String get catalogParamCriticalPerturbation => '臨界擾動';

  @override
  String get catalogParamCriticalPointIm => '臨界點虛部';

  @override
  String get catalogParamCriticalPointRe => '臨界點實部';

  @override
  String get catalogParamCurvature => '曲率';

  @override
  String get catalogParamCurveMode => '曲線模式';

  @override
  String get catalogParamCutRadius => '切割半徑';

  @override
  String get catalogParamDamping => '阻尼';

  @override
  String get catalogParamDeformMode => '變形模式';

  @override
  String get catalogParamDegree => '次數';

  @override
  String get catalogParamDensityGain => '密度增益';

  @override
  String get catalogParamDepth => '深度';

  @override
  String get catalogParamDiffractionMode => '繞射模式';

  @override
  String get catalogParamDiffusionU => 'U 擴散率';

  @override
  String get catalogParamDiffusionV => 'V 擴散率';

  @override
  String get catalogParamDigitBase => '進位基數';

  @override
  String get catalogParamDiscSize => '圓盤大小';

  @override
  String get catalogParamDiscView => '圓盤視圖';

  @override
  String get catalogParamDiskTilt => '圓盤傾角';

  @override
  String get catalogParamDispersion => '色散';

  @override
  String get catalogParamDivergenceAngle => '發散角';

  @override
  String get catalogParamDomainWarp => '定義域扭曲';

  @override
  String get catalogParamDrosteScale => 'Droste 縮放';

  @override
  String get catalogParamDualCoupling => '雙重耦合';

  @override
  String get catalogParamEchoScale => '回聲縮放';

  @override
  String get catalogParamEdgeFraction => '邊長比例';

  @override
  String get catalogParamEdgeWeight => '邊權重';

  @override
  String get catalogParamEpsilon => 'ε 值';

  @override
  String get catalogParamEquipotentialBands => '等位帶';

  @override
  String get catalogParamExponentBase => '指數底數';

  @override
  String get catalogParamExponentN1 => '指數 n1';

  @override
  String get catalogParamExponentN2 => '指數 n2';

  @override
  String get catalogParamFamilyMix => '族系混合';

  @override
  String get catalogParamFeedRate => '供料速率';

  @override
  String get catalogParamFiberWinding => '纖維纏繞';

  @override
  String get catalogParamFieldMode => '場模式';

  @override
  String get catalogParamFiligree => '細絲花紋';

  @override
  String get catalogParamFlowStrength => '流動強度';

  @override
  String get catalogParamFoldAxis => '摺疊軸';

  @override
  String get catalogParamFoldLimit => '摺疊界限';

  @override
  String get catalogParamFoldRotation => '摺疊旋轉';

  @override
  String get catalogParamFoldScale => '摺疊縮放';

  @override
  String get catalogParamFolding => '摺疊';

  @override
  String get catalogParamFoldingVariant => '摺疊變體';

  @override
  String get catalogParamFractalFormula => '碎形公式';

  @override
  String get catalogParamFriction => '摩擦力';

  @override
  String get catalogParamGammaWeight => 'γ 權重';

  @override
  String get catalogParamGeneratorCount => '生成元數';

  @override
  String get catalogParamGraphThickness => '圖線粗細';

  @override
  String get catalogParamGratingAperture => '光柵孔徑';

  @override
  String get catalogParamGrowthCenter => '生長中心';

  @override
  String get catalogParamGrowthSpeed => '生長速度';

  @override
  String get catalogParamGrowthWidth => '生長寬度';

  @override
  String get catalogParamHamiltonianEnergy => 'Hamilton 能量';

  @override
  String get catalogParamInnerScale => '內部尺度';

  @override
  String get catalogParamIntegrationStep => '積分步長';

  @override
  String get catalogParamIntermittency => '間歇性';

  @override
  String get catalogParamInversionRadius => '反演半徑';

  @override
  String get catalogParamInvolutionA => '對合參數 a';

  @override
  String get catalogParamIterationScheme => '迭代方式';

  @override
  String get catalogParamJuliaCIm => 'Julia c 虛部';

  @override
  String get catalogParamJuliaCImaginary => 'Julia c 虛部';

  @override
  String get catalogParamJuliaCRe => 'Julia c 實部';

  @override
  String get catalogParamJuliaCReal => 'Julia c 實部';

  @override
  String get catalogParamJuliaImag => 'Julia 虛部';

  @override
  String get catalogParamJuliaMode => 'Julia 模式';

  @override
  String get catalogParamJuliaReal => 'Julia 實部';

  @override
  String get catalogParamJumpRatio => '跳躍比例';

  @override
  String get catalogParamJumpiness => '跳動程度';

  @override
  String get catalogParamKeepProbability => '保留機率';

  @override
  String get catalogParamKernelRadius => '核半徑';

  @override
  String get catalogParamKeyframePhase => '關鍵影格相位';

  @override
  String get catalogParamKillRate => '移除速率';

  @override
  String get catalogParamKnotTurns => '結的圈數';

  @override
  String get catalogParamLacunarity => '孔隙度';

  @override
  String get catalogParamLambdaIm => 'λ 虛部';

  @override
  String get catalogParamLambdaRe => 'λ 實部';

  @override
  String get catalogParamLatticeDensity => '晶格密度';

  @override
  String get catalogParamLatticeMode => '晶格模式';

  @override
  String get catalogParamLatticeScale => '晶格尺度';

  @override
  String get catalogParamLensMass => '透鏡質量';

  @override
  String get catalogParamLineThickness => '線條粗細';

  @override
  String get catalogParamLineWeight => '線條權重';

  @override
  String get catalogParamLoxodromicTwist => '斜航扭轉';

  @override
  String get catalogParamMapVariant => '映射變體';

  @override
  String get catalogParamMinEscapeIterations => '逃逸前最少迭代次數';

  @override
  String get catalogParamMirrorFolds => '鏡射摺疊次數';

  @override
  String get catalogParamMobiusP => 'Möbius 參數 p';

  @override
  String get catalogParamMobiusQ => 'Möbius 參數 q';

  @override
  String get catalogParamMobiusR => 'Möbius 參數 r';

  @override
  String get catalogParamMobiusS => 'Möbius 參數 s';

  @override
  String get catalogParamMode => '模式';

  @override
  String get catalogParamModulus => '模數';

  @override
  String get catalogParamModulusK => '模數 k';

  @override
  String get catalogParamMomentumKickL => '動量脈衝 L';

  @override
  String get catalogParamMortality => '死亡率';

  @override
  String get catalogParamMosaicMode => '鑲嵌模式';

  @override
  String get catalogParamMotifIdentityFixed => '圖案識別碼（固定）';

  @override
  String get catalogParamMotionRate => '移動速率';

  @override
  String get catalogParamMultiplier => '乘數';

  @override
  String get catalogParamNesting => '巢狀層次';

  @override
  String get catalogParamNewtonDamping => 'Newton 阻尼';

  @override
  String get catalogParamNodalSharpness => '節點銳利度';

  @override
  String get catalogParamNomeQ => '橢圓模參數 q';

  @override
  String get catalogParamOffsetImag => '偏移量虛部';

  @override
  String get catalogParamOffsetReal => '偏移量實部';

  @override
  String get catalogParamOrbitDwell => '軌道停留時間';

  @override
  String get catalogParamOrbitSeedIm => '軌道初值虛部';

  @override
  String get catalogParamOrbitSeedRe => '軌道初值實部';

  @override
  String get catalogParamOrbitalScale => '軌域尺度';

  @override
  String get catalogParamOrder => '階數';

  @override
  String get catalogParamOrderNu => '階數（nu）';

  @override
  String get catalogParamOuterNoise => '外部雜訊';

  @override
  String get catalogParamPackingScale => '堆積尺度';

  @override
  String get catalogParamPaletteShift => '色盤偏移';

  @override
  String get catalogParamPathMode => '路徑模式';

  @override
  String get catalogParamPatternScale => '圖樣尺度';

  @override
  String get catalogParamPearlRadius => '珍珠半徑';

  @override
  String get catalogParamPetalCount => '花瓣數';

  @override
  String get catalogParamPhase => '相位';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix c 虛部';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix c 實部';

  @override
  String get catalogParamPhoenixDegree => 'Phoenix 次數';

  @override
  String get catalogParamPhoenixFeedback => 'Phoenix 回饋';

  @override
  String get catalogParamPlaneAngleA => '平面角 A';

  @override
  String get catalogParamPlaneAngleB => '平面角 B';

  @override
  String get catalogParamPlantDiffusion => '植物擴散率';

  @override
  String get catalogParamPoints => '點數';

  @override
  String get catalogParamPolygonSides => '多邊形邊數';

  @override
  String get catalogParamPolygonSidesP => '多邊形邊數 p';

  @override
  String get catalogParamPolygonSpread => '多邊形展幅';

  @override
  String get catalogParamPolygonsPerVertexQ => '每個頂點的多邊形數 q';

  @override
  String get catalogParamPolylogOrder => '多重對數階數';

  @override
  String get catalogParamPolynomial => '多項式';

  @override
  String get catalogParamPolynomialDegree => '多項式次數';

  @override
  String get catalogParamPolynomialOrder => '多項式階數';

  @override
  String get catalogParamPositionKickK => '位置脈衝 K';

  @override
  String get catalogParamPowerD => '次方（d）';

  @override
  String get catalogParamPowerM => '次方 m';

  @override
  String get catalogParamPowerN => '次方 n';

  @override
  String get catalogParamPredation => '捕食率';

  @override
  String get catalogParamPredatorDeath => '掠食者死亡率';

  @override
  String get catalogParamPredatorDiffusion => '掠食者擴散率';

  @override
  String get catalogParamPresetScale => '預設組合縮放';

  @override
  String get catalogParamPreyDiffusion => '獵物擴散率';

  @override
  String get catalogParamPreyGrowth => '獵物生長率';

  @override
  String get catalogParamPrimeP => '質數 p';

  @override
  String get catalogParamQDeformation => 'q 變形';

  @override
  String get catalogParamQuasiFuchsianBend => '擬 Fuchs 彎曲';

  @override
  String get catalogParamQuasiperiodicForcing => '準週期驅動';

  @override
  String get catalogParamRadialRepeats => '徑向重複次數';

  @override
  String get catalogParamRadialSymmetry => '徑向對稱';

  @override
  String get catalogParamRadiusRatio => '半徑比';

  @override
  String get catalogParamRainfall => '降雨量';

  @override
  String get catalogParamRandomSeed => '隨機種子';

  @override
  String get catalogParamRayDensity => '射線密度';

  @override
  String get catalogParamRaySteps => '射線步數';

  @override
  String get catalogParamRecursiveDetail => '遞迴細節';

  @override
  String get catalogParamRefractoryPeriod => '不應期';

  @override
  String get catalogParamRelaxation => '鬆弛度';

  @override
  String get catalogParamResonanceMode => '共振模式';

  @override
  String get catalogParamRiddleScale => '謎紋尺度';

  @override
  String get catalogParamRidgeMix => '稜脊混合';

  @override
  String get catalogParamRingCount => '環數';

  @override
  String get catalogParamRingRadius => '環半徑';

  @override
  String get catalogParamRingsPerRing => '每環子環數';

  @override
  String get catalogParamRotationPhase => '旋轉相位';

  @override
  String get catalogParamRotationRate => '旋轉速率';

  @override
  String get catalogParamRotationTurns => '旋轉（圈）';

  @override
  String get catalogParamRoughness => '粗糙度';

  @override
  String get catalogParamRule => '規則';

  @override
  String get catalogParamSampleRadius => '取樣半徑';

  @override
  String get catalogParamSamples => '樣本數';

  @override
  String get catalogParamScale => '縮放比例';

  @override
  String get catalogParamSectionRoll => '截面滾轉角';

  @override
  String get catalogParamSeed => '種子';

  @override
  String get catalogParamSeedImaginary => '種子虛部';

  @override
  String get catalogParamSeedReal => '種子實部';

  @override
  String get catalogParamSeedSize => '種子大小';

  @override
  String get catalogParamSeeds => '種子數';

  @override
  String get catalogParamSeriesTerms => '級數項數';

  @override
  String get catalogParamSeriesWeight => '級數權重';

  @override
  String get catalogParamSettleSteps => '穩定步數';

  @override
  String get catalogParamShading => '明暗處理';

  @override
  String get catalogParamShape => '形狀';

  @override
  String get catalogParamShapeScale => '形狀尺度';

  @override
  String get catalogParamSharpness => '銳利度';

  @override
  String get catalogParamSides => '邊數';

  @override
  String get catalogParamSpeedFactor => '速度倍率';

  @override
  String get catalogParamSphereRadius => '球半徑';

  @override
  String get catalogParamSpin => '自旋';

  @override
  String get catalogParamSpiralArmsA => '旋臂 A';

  @override
  String get catalogParamSpiralArmsB => '旋臂 B';

  @override
  String get catalogParamStarPoints => '星芒數';

  @override
  String get catalogParamStates => '狀態數';

  @override
  String get catalogParamStopChance => '停止機率';

  @override
  String get catalogParamSturmianSlope => 'Sturm 斜率';

  @override
  String get catalogParamSubstitutionSequence => '替換序列';

  @override
  String get catalogParamSurvivalMask => '存活遮罩';

  @override
  String get catalogParamSymmetry => '對稱性';

  @override
  String get catalogParamSymmetryM => '對稱性 m';

  @override
  String get catalogParamSymmetryOrder => '對稱階數';

  @override
  String get catalogParamSystemVariant => '系統變體';

  @override
  String get catalogParamTermAAmplitude => 'A 項振幅';

  @override
  String get catalogParamTermAPower => 'A 項次方';

  @override
  String get catalogParamTermDAmplitude => 'D 項振幅';

  @override
  String get catalogParamTermDPower => 'D 項次方';

  @override
  String get catalogParamTermGAmplitude => 'G 項振幅';

  @override
  String get catalogParamTermGPower => 'G 項次方';

  @override
  String get catalogParamThetaFamily => 'θ 函數族';

  @override
  String get catalogParamThreshold => '臨界值';

  @override
  String get catalogParamThueMorseRows => 'Thue-Morse 列數';

  @override
  String get catalogParamTileMotif => '磚面圖案';

  @override
  String get catalogParamTilePhase => '鋪磚相位';

  @override
  String get catalogParamTileScale => '磚塊尺度';

  @override
  String get catalogParamTileShape => '磚塊形狀';

  @override
  String get catalogParamTilesAroundVertex => '頂點周圍磚塊數';

  @override
  String get catalogParamTilt => '傾角';

  @override
  String get catalogParamTipScale => '尖端尺度';

  @override
  String get catalogParamTongueMode => '舌形模式';

  @override
  String get catalogParamTraceImag => '跡的虛部';

  @override
  String get catalogParamTraceReal => '跡的實部';

  @override
  String get catalogParamTrackedRoot => '追蹤的根';

  @override
  String get catalogParamTrapImag => '陷阱（虛部）';

  @override
  String get catalogParamTrapMode => '陷阱模式';

  @override
  String get catalogParamTrapReal => '陷阱（實部）';

  @override
  String get catalogParamTurnsPerTurn => '每圈子圈數';

  @override
  String get catalogParamTwist => '扭轉';

  @override
  String get catalogParamVariant => '變體';

  @override
  String get catalogParamVariant0Pascal1Ulam => '變體（0 Pascal，1 Ulam）';

  @override
  String get catalogParamVariation => '變化';

  @override
  String get catalogParamVertices => '頂點數';

  @override
  String get catalogParamViewMode => '檢視模式';

  @override
  String get catalogParamVolumeSteps => '體積取樣步數';

  @override
  String get catalogParamWalkerJitter => '行走者抖動';

  @override
  String get catalogParamWarpStrength => '扭曲強度';

  @override
  String get catalogParamWaterDiffusion => '水分擴散率';

  @override
  String get catalogParamWindowAngle => '視窗角度';

  @override
  String get catalogParamWireScale => '線框尺度';

  @override
  String get catalogParamWireWidth => '線框寬度';

  @override
  String get catalogParamYScale => 'y 軸縮放';

  @override
  String get catalogPreset3DFractalRelief => '3D 碎形浮雕';

  @override
  String get catalogPresetAngryRelief => '怒意浮雕';

  @override
  String get catalogPresetArmada => '艦隊';

  @override
  String get catalogPresetAshFlame => '灰燼與火焰';

  @override
  String get catalogPresetAsymmetricN5M2 => '非對稱（n=5,m=2）';

  @override
  String get catalogPresetAuroraBorealis => '北極光';

  @override
  String get catalogPresetAxis => '軸線';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Barnsley J1 浮雕';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Barnsley J2 浮雕';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Barnsley J3 浮雕';

  @override
  String get catalogPresetBasReliefDawn => '淺浮雕：晨曦';

  @override
  String get catalogPresetBasReliefDusk => '淺浮雕：暮色';

  @override
  String get catalogPresetBasReliefForge => '淺浮雕：熔爐';

  @override
  String get catalogPresetBasReliefHull => '淺浮雕：船身';

  @override
  String get catalogPresetBasReliefIron => '淺浮雕：鐵';

  @override
  String get catalogPresetBasReliefJade => '淺浮雕：翠玉';

  @override
  String get catalogPresetBasReliefKnot => '淺浮雕：繩結';

  @override
  String get catalogPresetBasReliefMoonlit => '淺浮雕：月色';

  @override
  String get catalogPresetBasReliefPlains => '淺浮雕：平原';

  @override
  String get catalogPresetBasReliefQuad => '淺浮雕：四重奏';

  @override
  String get catalogPresetBasReliefQuint => '淺浮雕：五重奏';

  @override
  String get catalogPresetBasReliefSeahorse => '淺浮雕：海馬';

  @override
  String get catalogPresetBasReliefStampede => '淺浮雕：奔騰';

  @override
  String get catalogPresetBasReliefStorm => '淺浮雕：風暴';

  @override
  String get catalogPresetBasReliefSunrise => '淺浮雕：日出';

  @override
  String get catalogPresetBasReliefTrine => '淺浮雕：三重奏';

  @override
  String get catalogPresetBicomplexRelief => '雙複數浮雕';

  @override
  String get catalogPresetBiomorphRelief => '生物形態浮雕';

  @override
  String get catalogPresetBlaschkeRelief => 'Blaschke 浮雕';

  @override
  String get catalogPresetBoundaryGlow => '邊界輝光';

  @override
  String get catalogPresetBoundedSphere => '有界球體';

  @override
  String get catalogPresetBranching => '分枝';

  @override
  String get catalogPresetBreathingForm => '呼吸之形';

  @override
  String get catalogPresetBulbilCluster => '珠芽簇';

  @override
  String get catalogPresetBulletShotRelief => '彈痕浮雕';

  @override
  String get catalogPresetBurningShipD100 => '燃燒之船 d=10.0';

  @override
  String get catalogPresetBurningShipD110 => '燃燒之船 d=11.0';

  @override
  String get catalogPresetBurningShipD120 => '燃燒之船 d=12.0';

  @override
  String get catalogPresetBurningShipD15 => '燃燒之船 d=1.5';

  @override
  String get catalogPresetBurningShipD25 => '燃燒之船 d=2.5';

  @override
  String get catalogPresetBurningShipD30 => '燃燒之船 d=3.0';

  @override
  String get catalogPresetBurningShipD40 => '燃燒之船 d=4.0';

  @override
  String get catalogPresetBurningShipD50 => '燃燒之船 d=5.0';

  @override
  String get catalogPresetBurningShipD60 => '燃燒之船 d=6.0';

  @override
  String get catalogPresetBurningShipD70 => '燃燒之船 d=7.0';

  @override
  String get catalogPresetBurningShipD80 => '燃燒之船 d=8.0';

  @override
  String get catalogPresetBurningShipD90 => '燃燒之船 d=9.0';

  @override
  String get catalogPresetCactusRelief => '仙人掌浮雕';

  @override
  String get catalogPresetCantorCircles => 'Cantor 圓環';

  @override
  String get catalogPresetCarRoadRelief => '公路浮雕';

  @override
  String get catalogPresetCathedral => '大教堂';

  @override
  String get catalogPresetChebyshevRelief => 'Chebyshev 浮雕';

  @override
  String get catalogPresetClassicBulb => '經典球莖';

  @override
  String get catalogPresetClassicM3 => '經典 m=3';

  @override
  String get catalogPresetCleanY20 => '純淨 Y20';

  @override
  String get catalogPresetCloseUp => '特寫';

  @override
  String get catalogPresetCollatzRelief => 'Collatz 浮雕';

  @override
  String get catalogPresetCompactWirebox => '緊密線框盒';

  @override
  String get catalogPresetContusedFieldsRelief => '瘀痕原野浮雕';

  @override
  String get catalogPresetCoralReef => '珊瑚礁';

  @override
  String get catalogPresetCoshRelief => '雙曲餘弦浮雕';

  @override
  String get catalogPresetCosineRelief => '餘弦浮雕';

  @override
  String get catalogPresetCosmicRebirth => '宇宙重生';

  @override
  String get catalogPresetCosmicWeb => '宇宙網';

  @override
  String get catalogPresetCowlickRelief => '髮旋浮雕';

  @override
  String get catalogPresetCrazybrotRelief => 'Crazybrot 浮雕';

  @override
  String get catalogPresetCrossBasins => '十字吸引域';

  @override
  String get catalogPresetCrystal => '水晶';

  @override
  String get catalogPresetCrystalCathedral => '水晶大教堂';

  @override
  String get catalogPresetCrystalPyramid => '水晶金字塔';

  @override
  String get catalogPresetCubicBasins => '三次吸引域';

  @override
  String get catalogPresetCurvatureBands => '曲率帶';

  @override
  String get catalogPresetCurvatureRelief => '曲率浮雕';

  @override
  String get catalogPresetCymbalLace => '銅鈸蕾絲';

  @override
  String get catalogPresetDamagedDoubleBrotRelief => '殘破 DoubleBrot 浮雕';

  @override
  String get catalogPresetDecagonalBoundary => '十邊形邊界';

  @override
  String get catalogPresetDeepOcean => '深海';

  @override
  String get catalogPresetDeepSeaWreck => '深海沉船';

  @override
  String get catalogPresetDeepSlice => '深層切片';

  @override
  String get catalogPresetDeepSpiral => '深邃螺旋';

  @override
  String get catalogPresetDeepTrap => '深層陷阱';

  @override
  String get catalogPresetDendrite => '樹枝晶';

  @override
  String get catalogPresetDendriteGrowth => '樹枝晶生長';

  @override
  String get catalogPresetDenseStripe => '密集條紋';

  @override
  String get catalogPresetDouadyRabbit => 'Douady 兔';

  @override
  String get catalogPresetDragonGlow => '龍之光';

  @override
  String get catalogPresetDragonRelief => '龍形浮雕';

  @override
  String get catalogPresetDragonSBreath => '龍息';

  @override
  String get catalogPresetDrillRelief => '鑽頭浮雕';

  @override
  String get catalogPresetDruidRelief => '德魯伊浮雕';

  @override
  String get catalogPresetDuckyRelief => '小鴨浮雕';

  @override
  String get catalogPresetEatenRelief => '侵蝕浮雕';

  @override
  String get catalogPresetElectricStorm => '雷暴';

  @override
  String get catalogPresetElephantValley => '大象谷';

  @override
  String get catalogPresetEmberGlow => '餘燼微光';

  @override
  String get catalogPresetEmberKnot => '餘燼之結';

  @override
  String get catalogPresetEmberVault => '餘燼穹頂';

  @override
  String get catalogPresetEmbossedJulia => '壓紋 Julia';

  @override
  String get catalogPresetEmbossedPhoenix => '壓紋 Phoenix';

  @override
  String get catalogPresetEmission => '發射';

  @override
  String get catalogPresetExactOverlap => '完全重合';

  @override
  String get catalogPresetExponentialRelief => '指數浮雕';

  @override
  String get catalogPresetFatouRelief => 'Fatou 浮雕';

  @override
  String get catalogPresetFeatherRelief => '羽毛浮雕';

  @override
  String get catalogPresetFeatheredWings => '羽翼';

  @override
  String get catalogPresetFilamentJuliaRelief => '絲狀 Julia 浮雕';

  @override
  String get catalogPresetFilamentRelief => '細絲浮雕';

  @override
  String get catalogPresetFilamentStorm => '細絲風暴';

  @override
  String get catalogPresetFineDetail => '精細紋理';

  @override
  String get catalogPresetFirePentagon => '火焰五邊形';

  @override
  String get catalogPresetFirebird => '火鳥';

  @override
  String get catalogPresetFishRelief => '魚形浮雕';

  @override
  String get catalogPresetFlameRelief => '火焰浮雕';

  @override
  String get catalogPresetFoldRelief => '摺疊浮雕';

  @override
  String get catalogPresetFoldedSpace => '摺疊空間';

  @override
  String get catalogPresetFullSet => '完整集合';

  @override
  String get catalogPresetGhostShip => '幽靈船';

  @override
  String get catalogPresetGlynnRelief => 'Glynn 浮雕';

  @override
  String get catalogPresetGoldenBubbles => '金色氣泡';

  @override
  String get catalogPresetGoldenOrnaments => '金色飾品';

  @override
  String get catalogPresetHalfPowerRelief => '二分之一次方浮雕';

  @override
  String get catalogPresetHerdRelief => '獸群浮雕';

  @override
  String get catalogPresetHornRelief => '角狀浮雕';

  @override
  String get catalogPresetHorseshoeKaleidoscope => '馬蹄形萬花筒';

  @override
  String get catalogPresetIceCrystal => '冰晶';

  @override
  String get catalogPresetIceLantern => '冰燈';

  @override
  String get catalogPresetInfernoBox => '煉獄之盒';

  @override
  String get catalogPresetInfernoCore => '煉獄核心';

  @override
  String get catalogPresetInverseMandelbrotRelief => '反 Mandelbrot 浮雕';

  @override
  String get catalogPresetJuliaFilaments => 'Julia 細絲';

  @override
  String get catalogPresetLaceRosette => '蕾絲花飾';

  @override
  String get catalogPresetLambdaRelief => 'Lambda 浮雕';

  @override
  String get catalogPresetLambertWRelief => 'Lambert W 浮雕';

  @override
  String get catalogPresetLatticeCrown => '晶格王冠';

  @override
  String get catalogPresetLichenPattern => '地衣紋樣';

  @override
  String get catalogPresetLightningRelief => '閃電浮雕';

  @override
  String get catalogPresetLightningStrike => '雷擊';

  @override
  String get catalogPresetLightningTree => '閃電樹';

  @override
  String get catalogPresetMagnetIIRelief => '磁鐵 II 浮雕';

  @override
  String get catalogPresetMagnetRelief => '磁鐵浮雕';

  @override
  String get catalogPresetMandalaFence => '曼陀羅圍欄';

  @override
  String get catalogPresetManowarRelief => 'Manowar 浮雕';

  @override
  String get catalogPresetMastRigging => '桅杆與索具';

  @override
  String get catalogPresetMembraneGlow => '薄膜輝光';

  @override
  String get catalogPresetMidnightPhoenix => '午夜 Phoenix';

  @override
  String get catalogPresetMiniMandelbrot => '迷你 Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => '鏡面浮雕';

  @override
  String get catalogPresetNecklaceRelief => '項鍊浮雕';

  @override
  String get catalogPresetNecklaceRing => '珠鍊環';

  @override
  String get catalogPresetNeonVoyage => '霓虹航程';

  @override
  String get catalogPresetNovaClassic => '經典 Nova';

  @override
  String get catalogPresetNovaSpiral => 'Nova 螺旋';

  @override
  String get catalogPresetOcticBoundary => '八次邊界';

  @override
  String get catalogPresetOcticCrown => '八次王冠';

  @override
  String get catalogPresetOpeningRosette => '綻放花飾';

  @override
  String get catalogPresetOrganicFlow => '有機流動';

  @override
  String get catalogPresetOverRelaxed => '超鬆弛';

  @override
  String get catalogPresetPearlNecklace => '珍珠項鍊';

  @override
  String get catalogPresetPentagonalBasins => '五邊形吸引域';

  @override
  String get catalogPresetPlane2070 => '平面 20/70';

  @override
  String get catalogPresetPlane35115 => '平面 35/115';

  @override
  String get catalogPresetPlane7020 => '平面 70/20';

  @override
  String get catalogPresetPlasmaSheet => '電漿薄層';

  @override
  String get catalogPresetPlateFigure => '板上圖形';

  @override
  String get catalogPresetPowerSumRelief => '冪和浮雕';

  @override
  String get catalogPresetPrairieThunder => '草原雷鳴';

  @override
  String get catalogPresetPrisonRelief => '牢籠浮雕';

  @override
  String get catalogPresetQuadSymmetry => '四重對稱';

  @override
  String get catalogPresetQuadraticBody => '二次體';

  @override
  String get catalogPresetQuantumJellyfish => '量子水母';

  @override
  String get catalogPresetQuarticAttraction => '四次吸引';

  @override
  String get catalogPresetQuarticRings => '四次環';

  @override
  String get catalogPresetQuaternionRelief => '四元數浮雕';

  @override
  String get catalogPresetRationalMapRelief => '有理映射浮雕';

  @override
  String get catalogPresetRationalRelief => '有理式浮雕';

  @override
  String get catalogPresetRauzyWindow => 'Rauzy 視窗';

  @override
  String get catalogPresetRelaxed => '鬆弛';

  @override
  String get catalogPresetRelaxedQuartic => '鬆弛四次式';

  @override
  String get catalogPresetRelief => '℘ 浮雕';

  @override
  String get catalogPresetReliefGlow => '浮雕輝光';

  @override
  String get catalogPresetRising => '上升';

  @override
  String get catalogPresetRookMod2 => 'Rook 序列 mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => '藍寶石四葉飾';

  @override
  String get catalogPresetSeahorseValley => '海馬谷';

  @override
  String get catalogPresetSharkFinRelief => '鯊魚鰭浮雕';

  @override
  String get catalogPresetSiegelDisk => 'Siegel 圓盤';

  @override
  String get catalogPresetSimonbrotRelief => 'Simonbrot 浮雕';

  @override
  String get catalogPresetSinZ2Relief => 'sin(z²) 浮雕';

  @override
  String get catalogPresetSineMandelbrotRelief => '正弦 Mandelbrot 浮雕';

  @override
  String get catalogPresetSineRelief => '正弦浮雕';

  @override
  String get catalogPresetSingularityRelief => '奇點浮雕';

  @override
  String get catalogPresetSinhRelief => '雙曲正弦浮雕';

  @override
  String get catalogPresetSolarFlare => '太陽閃焰';

  @override
  String get catalogPresetSpaceFractalRelief => '空間碎形浮雕';

  @override
  String get catalogPresetSpiderRelief => '蜘蛛浮雕';

  @override
  String get catalogPresetSpikyVariant => '尖刺變體';

  @override
  String get catalogPresetSpiralArms => '旋臂';

  @override
  String get catalogPresetSpiralGalaxy => '螺旋星系';

  @override
  String get catalogPresetSpiralWeb => '螺旋網';

  @override
  String get catalogPresetSplitComplexRelief => '分裂複數浮雕';

  @override
  String get catalogPresetSquareLattice => '正方晶格';

  @override
  String get catalogPresetSquaresMod2 => '平方數 mod 2';

  @override
  String get catalogPresetStoneFold => '岩石褶皺';

  @override
  String get catalogPresetStripeRelief => '條紋浮雕';

  @override
  String get catalogPresetSwirlTriad => '三重漩渦';

  @override
  String get catalogPresetSymmetric => '對稱';

  @override
  String get catalogPresetSymmetricN3M3 => '對稱（n=3,m=3）';

  @override
  String get catalogPresetTIARelief => 'TIA 浮雕';

  @override
  String get catalogPresetTalisRelief => 'Talis 浮雕';

  @override
  String get catalogPresetTangentRelief => '正切浮雕';

  @override
  String get catalogPresetTanhRelief => '雙曲正切浮雕';

  @override
  String get catalogPresetTessarineRelief => 'Tessarine 浮雕';

  @override
  String get catalogPresetTetrationRelief => '冪塔浮雕';

  @override
  String get catalogPresetTheVessel => '航船';

  @override
  String get catalogPresetThreeBasins => '三個吸引域';

  @override
  String get catalogPresetThreeRoots => '三個根';

  @override
  String get catalogPresetToroidalFold => '環面摺疊';

  @override
  String get catalogPresetTrefoilBasins => '三葉形吸引域';

  @override
  String get catalogPresetTripleHorn => '三重尖角';

  @override
  String get catalogPresetTwinHourglass => '雙沙漏';

  @override
  String get catalogPresetTwoAndHalfRelief => '二又二分之一浮雕';

  @override
  String get catalogPresetUndefinedRelief => '未定義浮雕';

  @override
  String get catalogPresetVaseRelief => '花瓶浮雕';

  @override
  String get catalogPresetVeil => '面紗';

  @override
  String get catalogPresetVioletCathedral => '紫羅蘭大教堂';

  @override
  String get catalogPresetVioletShell => '紫羅蘭貝殼';

  @override
  String get catalogPresetVirialRelief => '位力浮雕';

  @override
  String get catalogPresetVolcanicAsh => '火山灰';

  @override
  String get catalogPresetWeierstrassRelief => 'Weierstrass 浮雕';

  @override
  String get catalogPresetWhiteCore => '白色核心';

  @override
  String get catalogPresetWovenShell => '編織貝殼';

  @override
  String get catalogPresetZetaRelief => 'Zeta 浮雕';

  @override
  String get catalogPresetZirconZityRelief => 'Zircon Zity 浮雕';

  @override
  String get catalogTitle34LifeB34S34 => '3/4 生命 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking => '3D Apollonius 球堆積';

  @override
  String get catalogTitleAbelianSandpile => 'Abel 沙堆';

  @override
  String get catalogTitleAirplaneJulia => '飛機 Julia';

  @override
  String get catalogTitleAizawaAttractor => 'Aizawa 吸引子';

  @override
  String get catalogTitleAlternatedIteration => '交替迭代';

  @override
  String get catalogTitleAmazingBox => '奇妙盒子';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Ammann-Beenker 鋪磚';

  @override
  String get catalogTitleAnnealB4678S35678 => '退火 B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => '反 Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Apollonius 圓墊';

  @override
  String get catalogTitleArneodoAttractor => 'Arneodo 吸引子';

  @override
  String get catalogTitleArnoldSCatMap => 'Arnold 貓映射';

  @override
  String get catalogTitleArnoldTonguesCircleMap => 'Arnold 舌形區／圓映射';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Arnoux-Rauzy 碎形';

  @override
  String get catalogTitleAstralSigilLoom => '星符織機';

  @override
  String get catalogTitleAstroidFractal => '星形線碎形';

  @override
  String get moduleDla3d => '三維擴散限制聚集';

  @override
  String get dlaSites => '格點數';

  @override
  String get dlaBudget => '移動上限';

  @override
  String get dlaTruncated => '已達移動上限';

  @override
  String get mathDla3d => '粒子在有限晶格中隨機移動，接觸相鄰面時會附著。';

  @override
  String get moduleCubicQuaternionJulia => '三次四元數茱莉亞集';

  @override
  String get mathFiniteConstruction => '有限次構造，並非無限碎形。';

  @override
  String get mathOrbitSample => '僅顯示單一軌道上有限個取樣點。';

  @override
  String get mathSeparatedCircles => '相鄰的圓彼此分離，並不相切。';

  @override
  String get mathPixelOrbitLimits => '每個像素都是一條有限軌道的起點。圖像並未描繪完整的吸引子。';

  @override
  String get mathSteffensen => '斯特芬森法';

  @override
  String get mathElementaryLimits => '只有規則 90 和 150 使用封閉形式的公式。其他規則都使用紋理。';

  @override
  String get mathRuleTexture => '著色器繪製的是程序生成的紋理，而非依此規則演化的結果。';

  @override
  String get mathZetaNewtonLimits => '以有限項近似 ζ 函數；顏色不能證明收斂';

  @override
  String get mathAizawaLimits => '圖像將數值計算得到的六條短軌跡投影到平面上。';

  @override
  String get mathRayMarching => '光線步進';

  @override
  String get mathRayMarchingLimits => '光線步進使用固定的迭代次數上限來估算距離。';

  @override
  String get mathCubicQuaternionLimits => '解析度有限，可能會漏掉比光線步長更細的部分。';

  @override
  String get moduleMengerSection => '四維門格海綿截面';

  @override
  String get paramMengerSlice => '截面 k';

  @override
  String get mathMengerSection => '每一層最多只有一個軸的三進位數字能是 1。每個截面都保留角落。若畫面空白，請重設視圖。';

  @override
  String get moduleBakerMap => '麵包師映射（單位正方形）';

  @override
  String get mathBakerLimits => '拉伸後堆疊。紅色和綠色表示最終座標。正方形外的點不顯示。';

  @override
  String get catalogTitleBakerWanderingDomainMap => 'Baker／遊蕩域映射';

  @override
  String get catalogTitleBarnsleyFern => 'Barnsley 蕨';

  @override
  String get catalogTitleBasilicaJulia => '教堂 Julia';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap => '吸引域熵／不確定性圖';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Bedford-McMullen 地毯';

  @override
  String get catalogTitleBenesiFractal => 'Benesi 碎形';

  @override
  String get catalogTitleBesselZeroField => 'Bessel 零點場';

  @override
  String get catalogTitleBicomplexMandelbrot => '雙複數 Mandelbrot';

  @override
  String get catalogTitleBifurcationDiagramExplorer => '分岔圖探索器';

  @override
  String get catalogTitleBiomorph => '生物形態';

  @override
  String get catalogTitleBlaschkeProduct => 'Blaschke 乘積';

  @override
  String get catalogTitleBogdanovMap => 'Bogdanov 映射';

  @override
  String get catalogTitleBoualiAttractor => 'Bouali 吸引子';

  @override
  String get catalogTitleBranchSelectedPowerZ05C => '選定分支的冪次 z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C => '選定分支的冪次 z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C => '選定分支的冪次 z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C => '選定分支的冪次 z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C => '選定分支的冪次 z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C => '選定分支的冪次 z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C => '選定分支的冪次 z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C => '選定分支的冪次 z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C => '選定分支的冪次 z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => '3D 分枝樹';

  @override
  String get catalogTitleBrianSBrain => 'Brian 的大腦';

  @override
  String get catalogTitleBroccoliJulia => '青花菜 Julia';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot（近似）';

  @override
  String get catalogTitleBuddhabrotFull => '完整 Buddhabrot';

  @override
  String get catalogTitleBuffaloCubic => '三次水牛';

  @override
  String get catalogTitleBuffaloCubicJulia => '三次水牛 Julia';

  @override
  String get catalogTitleBuffaloPower7 => '七次水牛';

  @override
  String get catalogTitleBugsB3567S15678 => '蟲群 B3567/S15678';

  @override
  String get catalogTitleBulbils => '珠芽';

  @override
  String get catalogTitleBulletShot => '彈痕';

  @override
  String get catalogTitleBurkeShawAttractor => 'Burke-Shaw 吸引子';

  @override
  String get catalogTitleBurningShip4 => '燃燒之船 ⁴';

  @override
  String get catalogTitleBurningShip4Julia => '燃燒之船⁴ Julia';

  @override
  String get catalogTitleBurningShip5 => '燃燒之船 ⁵';

  @override
  String get catalogTitleBurningShip5Julia => '燃燒之船⁵ Julia';

  @override
  String get catalogTitleBurningShip6 => '燃燒之船⁶';

  @override
  String get catalogTitleBurningShip6Julia => '燃燒之船⁶ Julia';

  @override
  String get catalogTitleBurningShipCubicJulia => '燃燒之船 三次 Julia';

  @override
  String get catalogTitleBurningShipD10 => '燃燒之船 d=10';

  @override
  String get catalogTitleBurningShipD11 => '燃燒之船 d=11';

  @override
  String get catalogTitleBurningShipD12 => '燃燒之船 d=12';

  @override
  String get catalogTitleBurningShipD7 => '燃燒之船 d=7';

  @override
  String get catalogTitleBurningShipD8 => '燃燒之船 d=8';

  @override
  String get catalogTitleBurningShipD9 => '燃燒之船 d=9';

  @override
  String get catalogTitleBurningShipJulia => '燃燒之船 Julia';

  @override
  String get catalogTitleBurningShipLogPolarTessellation => '燃燒之船 對數極座標鑲嵌';

  @override
  String get catalogTitleBurningShipPower7 => '燃燒之船 七次';

  @override
  String get catalogTitleBurningShipPower7Julia => '燃燒之船 七次 Julia';

  @override
  String get catalogTitleBurningShipZ15 => '燃燒之船 z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => '燃燒之船 z^2.5';

  @override
  String get catalogTitleCactusFractal => '仙人掌碎形';

  @override
  String get catalogTitleCactusJulia => '仙人掌 Julia';

  @override
  String get catalogTitleCantorCrossCrystal => 'Cantor 十字晶體';

  @override
  String get catalogTitleCantorDust => 'Cantor 塵';

  @override
  String get catalogTitleCantorDust3D => '3D Cantor 塵';

  @override
  String get catalogTitleCantorSet => 'Cantor 集合';

  @override
  String get catalogTitleCarRoad => '公路';

  @override
  String get catalogTitleCauliflowerBulbJulia => '花椰菜球莖 Julia';

  @override
  String get catalogTitleCayleyGraphFractal => 'Cayley 圖碎形';

  @override
  String get catalogTitleCelticCubic => '三次塞爾特紋';

  @override
  String get catalogTitleCelticCubicJulia => '三次塞爾特紋 Julia';

  @override
  String get catalogTitleCelticHeart => '塞爾特心形';

  @override
  String get catalogTitleCelticPower7 => '七次塞爾特紋';

  @override
  String get catalogTitleCentrallySymmetricJulia => '中心對稱 Julia';

  @override
  String get catalogTitleCesaroFractal => 'Cesàro 碎形';

  @override
  String get catalogTitleChairTiling => '椅形鋪磚';

  @override
  String get catalogTitleChebyshevFractal => 'Chebyshev 碎形';

  @override
  String get catalogTitleChebyshevHalleyParam => 'Chebyshev Halley 參數';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Chebyshev 節點燈籠';

  @override
  String get catalogTitleChenAttractor => 'Chen 吸引子';

  @override
  String get catalogTitleChenLeeAttractor => 'Chen-Lee 吸引子';

  @override
  String get catalogTitleChladniNodalField => 'Chladni 節線場';

  @override
  String get catalogTitleChromaticArachnidLattice => '彩色蛛網晶格';

  @override
  String get catalogTitleChuaSCircuit => 'Chua 電路';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll => 'Chua 電路雙渦卷';

  @override
  String get catalogTitleCircleInversionGasket => '圓反演墊片';

  @override
  String get catalogTitleCircleMapLyapunov => '圓映射 Lyapunov 指數';

  @override
  String get catalogTitleCirclePackingConformalMap => '圓堆積保角映射';

  @override
  String get catalogTitleCliffordArms => 'Clifford 旋臂';

  @override
  String get catalogTitleCliffordAttractor => 'Clifford 吸引子';

  @override
  String get catalogTitleCliffordButterfly => 'Clifford 蝴蝶';

  @override
  String get catalogTitleCliffordCoral => 'Clifford 珊瑚';

  @override
  String get catalogTitleCliffordCrystal => 'Clifford 水晶';

  @override
  String get catalogTitleCliffordDisk => 'Clifford 圓盤';

  @override
  String get catalogTitleCliffordDunes => 'Clifford 沙丘';

  @override
  String get catalogTitleCliffordFan => 'Clifford 摺扇';

  @override
  String get catalogTitleCliffordFlame => 'Clifford 火焰';

  @override
  String get catalogTitleCliffordFlower => 'Clifford 花朵';

  @override
  String get catalogTitleCliffordGalaxy => 'Clifford 星系';

  @override
  String get catalogTitleCliffordHearts => 'Clifford 心形';

  @override
  String get catalogTitleCliffordInfinity => 'Clifford 無限';

  @override
  String get catalogTitleCliffordKnot => 'Clifford 繩結';

  @override
  String get catalogTitleCliffordLace => 'Clifford 蕾絲';

  @override
  String get catalogTitleCliffordMist => 'Clifford 薄霧';

  @override
  String get catalogTitleCliffordMoth => 'Clifford 飛蛾';

  @override
  String get catalogTitleCliffordNebula => 'Clifford 星雲';

  @override
  String get catalogTitleCliffordOcean => 'Clifford 海洋';

  @override
  String get catalogTitleCliffordRibbon => 'Clifford 緞帶';

  @override
  String get catalogTitleCliffordRose => 'Clifford 玫瑰';

  @override
  String get catalogTitleCliffordScroll => 'Clifford 渦卷';

  @override
  String get catalogTitleCliffordShell => 'Clifford 貝殼';

  @override
  String get catalogTitleCliffordSpirals => 'Clifford 螺旋';

  @override
  String get catalogTitleCliffordStar => 'Clifford 星辰';

  @override
  String get catalogTitleCliffordSwirl => 'Clifford 漩渦';

  @override
  String get catalogTitleCliffordTendrils => 'Clifford 卷鬚';

  @override
  String get catalogTitleCliffordTornado => 'Clifford 龍捲風';

  @override
  String get catalogTitleCliffordTorus => 'Clifford 環面';

  @override
  String get catalogTitleCliffordVeil => 'Clifford 面紗';

  @override
  String get catalogTitleCliffordVortex => 'Clifford 渦流';

  @override
  String get catalogTitleCliffordWeb => 'Clifford 蛛網';

  @override
  String get catalogTitleCliffordWhirl => 'Clifford 旋風';

  @override
  String get catalogTitleCoagulationsB378S => '凝結 B378/S';

  @override
  String get catalogTitleCoiledCoil => '螺旋纏繞';

  @override
  String get catalogTitleCollatzFractal => 'Collatz 碎形';

  @override
  String get catalogTitleComplexHenonJuliaSlice => '複數 Hénon Julia 切片';

  @override
  String get catalogTitleContusedFields => '瘀痕原野';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 => 'Conway 生命遊戲 B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => '珊瑚生長（2D）';

  @override
  String get catalogTitleCoralGrowth3D => '珊瑚生長（3D）';

  @override
  String get catalogTitleCosecantJulia => '餘割 Julia';

  @override
  String get catalogTitleCosecantMandelbrot => '餘割 Mandelbrot';

  @override
  String get catalogTitleCoshJulia => '雙曲餘弦 Julia';

  @override
  String get catalogTitleCoshMandelbrot => 'cosh 型 Mandelbrot';

  @override
  String get catalogTitleCosineJulia => '餘弦 Julia';

  @override
  String get catalogTitleCosineMandelbrot => '餘弦 Mandelbrot';

  @override
  String get catalogTitleCotangentJulia => '餘切 Julia';

  @override
  String get catalogTitleCotangentMandelbrot => '餘切 Mandelbrot';

  @override
  String get catalogTitleCoulletAttractor => 'Coullet 吸引子';

  @override
  String get catalogTitleCoulletSystem => 'Coullet 系統';

  @override
  String get catalogTitleCoupledLogisticMapLattice => '耦合邏輯斯映射晶格';

  @override
  String get catalogTitleCubeFlake => '立方體雪花';

  @override
  String get catalogTitleCubicBurningShip => '三次燃燒之船';

  @override
  String get catalogTitleCubicConnectednessLocus => '三次連通軌跡';

  @override
  String get catalogTitleCurvatureChaosGame => '曲率混沌遊戲';

  @override
  String get catalogTitleCyclicCA => '循環細胞自動機（CA）';

  @override
  String get catalogTitleCyclicCAN16 => '循環細胞自動機（n=16）';

  @override
  String get catalogTitleCyclicCAN4 => '循環細胞自動機（n=4）';

  @override
  String get catalogTitleCyclicCellularAutomaton => '循環細胞自動機';

  @override
  String get catalogTitleCyclosorusFern => '毛蕨';

  @override
  String get catalogTitleDLAApproximation => 'DLA（近似）';

  @override
  String get catalogTitleDadrasAttractor => 'Dadras 吸引子';

  @override
  String get catalogTitleDamagedDoubleBrot => '殘破 DoubleBrot';

  @override
  String get catalogTitleDampedNewton => '阻尼 Newton 法';

  @override
  String get catalogTitleDayAndNightB3678S34678 => '晝夜 B3678/S34678';

  @override
  String get catalogTitleDayNight => '晝與夜';

  @override
  String get catalogTitleDeJongButterfly => 'de Jong 蝴蝶';

  @override
  String get catalogTitleDeJongCascade => 'de Jong 瀑布';

  @override
  String get catalogTitleDeJongClassic => 'de Jong 經典';

  @override
  String get catalogTitleDeJongCloud => 'de Jong 雲朵';

  @override
  String get catalogTitleDeJongCoral => 'de Jong 珊瑚';

  @override
  String get catalogTitleDeJongCrescent => 'de Jong 新月';

  @override
  String get catalogTitleDeJongDouble => 'de Jong 雙影';

  @override
  String get catalogTitleDeJongEye => 'de Jong 眼睛';

  @override
  String get catalogTitleDeJongFiligree => 'de Jong 細絲花紋';

  @override
  String get catalogTitleDeJongFlame => 'de Jong 火焰';

  @override
  String get catalogTitleDeJongFlow => 'de Jong 流動';

  @override
  String get catalogTitleDeJongHurricane => 'de Jong 颶風';

  @override
  String get catalogTitleDeJongLeaf => 'de Jong 葉片';

  @override
  String get catalogTitleDeJongMaze => 'de Jong 迷宮';

  @override
  String get catalogTitleDeJongMesh => 'de Jong 網格';

  @override
  String get catalogTitleDeJongPeacock => 'de Jong 孔雀';

  @override
  String get catalogTitleDeJongPetals => 'de Jong 花瓣';

  @override
  String get catalogTitleDeJongRibbon => 'de Jong 緞帶';

  @override
  String get catalogTitleDeJongSpirals => 'de Jong 螺旋';

  @override
  String get catalogTitleDeJongStorm => 'de Jong 風暴';

  @override
  String get catalogTitleDeJongWeb => 'de Jong 蛛網';

  @override
  String get catalogTitleDeJongWhirlpool => 'de Jong 漩渦';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily => 'de Rham 自仿射曲線族';

  @override
  String get catalogTitleDedekindEtaFractalField => 'Dedekind η 碎形場';

  @override
  String get catalogTitleDeltoidFractal => '三尖瓣線碎形';

  @override
  String get catalogTitleDendriteJulia => '樹枝晶 Julia';

  @override
  String get catalogTitleDendriticTreeJulia => '樹枝狀 Julia';

  @override
  String get catalogTitleDequanLiAttractor => 'Dequan Li 吸引子';

  @override
  String get catalogTitleDielectricBreakdown => '介電崩潰';

  @override
  String get catalogTitleDirichletEta => 'Dirichlet η 函數';

  @override
  String get catalogTitleDodecahedralKIFS => '十二面體 KIFS';

  @override
  String get catalogTitleDomainColoring => '定義域著色';

  @override
  String get catalogTitleDomainWarpNebula => '定義域扭曲星雲';

  @override
  String get catalogTitleDotLifeB3S023 => '點狀生命 B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Doyle 螺旋堆積';

  @override
  String get catalogTitleDragonCurve => '龍形曲線';

  @override
  String get catalogTitleDragonJulia => '龍形 Julia';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Drigh 生命 B367/S23';

  @override
  String get catalogTitleDrillFractal => '鑽頭碎形';

  @override
  String get catalogTitleDrosteSpiral => 'Droste 螺旋';

  @override
  String get catalogTitleDruidFractal => '德魯伊碎形';

  @override
  String get catalogTitleDualComplexFractal => '對偶複數碎形';

  @override
  String get catalogTitleDualQuaternionJulia => '對偶四元數 Julia';

  @override
  String get catalogTitleDualSubstitutionTiling => '對偶替換鋪磚';

  @override
  String get catalogTitleDuckyFractal => '小鴨碎形';

  @override
  String get catalogTitleDuffingMap => 'Duffing 映射';

  @override
  String get catalogTitleDuffingOscillatorForced => '受迫 Duffing 振盪器';

  @override
  String get catalogTitleEaten => '侵蝕';

  @override
  String get catalogTitleEdenGrowthModel => 'Eden 生長模型';

  @override
  String get catalogTitleEightLifeB3S238 => '八號生命 B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Eisenstein 碎形';

  @override
  String get catalogTitleEisensteinSeriesModularField => 'Eisenstein 級數模形式場';

  @override
  String get catalogTitleElephantValleyJulia => '大象谷 Julia';

  @override
  String get catalogTitleExpAdditiveMandelbrot => '指數相加 Mandelbrot';

  @override
  String get catalogTitleExponentialFractal => '指數碎形';

  @override
  String get catalogTitleExponentialJulia => '指數 Julia';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay => '外射線／等位線疊圖';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel => 'Chirikov 標準映射';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel => '軌道陷阱：十字';

  @override
  String get catalogTitleFareyDiagram => 'Farey 圖';

  @override
  String get catalogTitleFatouDustJulia => 'Fatou 塵 Julia';

  @override
  String get catalogTitleFatouExponential => 'Fatou 指數映射';

  @override
  String get catalogTitleFatouSet => 'Fatou 集合';

  @override
  String get catalogTitleFeatherFractal => '羽毛碎形';

  @override
  String get catalogTitleFeatherJulia => '羽毛 Julia';

  @override
  String get catalogTitleFeigenbaumLogisticMap => 'Feigenbaum 邏輯斯映射';

  @override
  String get catalogTitleFibonacciConeBloom => 'Fibonacci 錐花';

  @override
  String get catalogTitleFibonacciSpiralFractal => 'Fibonacci 螺旋碎形';

  @override
  String get catalogTitleFibonacciWordFractal => 'Fibonacci 字串碎形';

  @override
  String get catalogTitleFiligreeJulia => '細絲花紋 Julia';

  @override
  String get catalogTitleFishFractal => '魚形碎形';

  @override
  String get catalogTitleFixedPointIterationFractal => '不動點迭代碎形';

  @override
  String get catalogTitleFlockB3S12 => '鳥群 B3/S12';

  @override
  String get catalogTitleFlowerJulia => '花朵 Julia';

  @override
  String get catalogTitleFlyingBirdJulia => '飛鳥 Julia';

  @override
  String get catalogTitleFordCircles => 'Ford 圓';

  @override
  String get catalogTitleFordCirclesCayleyDisc => 'Ford 圓（Cayley 圓盤）';

  @override
  String get catalogTitleForestFireCA => '森林火災細胞自動機';

  @override
  String get catalogTitleForestFireModel => '森林火災模型';

  @override
  String get catalogTitleFourWingAttractor => '四翼吸引子';

  @override
  String get catalogTitleFourWingChaotic => '四翼混沌系統';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis => '四重圖案變形';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree => '碎形天線／Minkowski／H 樹';

  @override
  String get catalogTitleFractalCanopy => '碎形樹冠';

  @override
  String get catalogTitleFractalDream => '碎形夢境';

  @override
  String get catalogTitleFractalFlame => '碎形火焰';

  @override
  String get catalogTitleFractalFlameV0Linear => '碎形火焰 V0 線性';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic => '碎形火焰 V10 雙曲';

  @override
  String get catalogTitleFractalFlameV11Diamond => '碎形火焰 V11 鑽石';

  @override
  String get catalogTitleFractalFlameV12Ex => '碎形火焰 V12 Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => '碎形火焰 V13 Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => '碎形火焰 V14 彎折';

  @override
  String get catalogTitleFractalFlameV15Waves => '碎形火焰 V15 波浪';

  @override
  String get catalogTitleFractalFlameV16Fisheye => '碎形火焰 V16 魚眼';

  @override
  String get catalogTitleFractalFlameV17Popcorn => '碎形火焰 V17 爆米花';

  @override
  String get catalogTitleFractalFlameV18Exponential => '碎形火焰 V18 指數';

  @override
  String get catalogTitleFractalFlameV19Power => '碎形火焰 V19 冪次';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal => '碎形火焰 V1 正弦';

  @override
  String get catalogTitleFractalFlameV20Cosine => '碎形火焰 V20 餘弦';

  @override
  String get catalogTitleFractalFlameV21Rings => '碎形火焰 V21 圓環';

  @override
  String get catalogTitleFractalFlameV22Fan => '碎形火焰 V22 摺扇';

  @override
  String get catalogTitleFractalFlameV23Blob => '碎形火焰 V23 團塊';

  @override
  String get catalogTitleFractalFlameV24PDJ => '碎形火焰 V24 PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => '碎形火焰 V25 摺扇 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 => '碎形火焰 V26 圓環 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish => '碎形火焰 V27 反向魚眼';

  @override
  String get catalogTitleFractalFlameV28Bubble => '碎形火焰 V28 氣泡';

  @override
  String get catalogTitleFractalFlameV29Cylinder => '碎形火焰 V29 圓柱';

  @override
  String get catalogTitleFractalFlameV2Spherical => '碎形火焰 V2 球形';

  @override
  String get catalogTitleFractalFlameV30Perspective => '碎形火焰 V30 透視';

  @override
  String get catalogTitleFractalFlameV31Noise => '碎形火焰 V31 雜訊';

  @override
  String get catalogTitleFractalFlameV32JuliaN => '碎形火焰 V32 JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope => '碎形火焰 V33 JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur => '碎形火焰 V34 模糊';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur => '碎形火焰 V35 Gauss 模糊';

  @override
  String get catalogTitleFractalFlameV36RadialBlur => '碎形火焰 V36 徑向模糊';

  @override
  String get catalogTitleFractalFlameV37Pie => '碎形火焰 V37 圓餅';

  @override
  String get catalogTitleFractalFlameV38Ngon => '碎形火焰 V38 多邊形';

  @override
  String get catalogTitleFractalFlameV39Curl => '碎形火焰 V39 捲曲';

  @override
  String get catalogTitleFractalFlameV3Swirl => '碎形火焰 V3 漩渦';

  @override
  String get catalogTitleFractalFlameV40Rectangles => '碎形火焰 V40 矩形';

  @override
  String get catalogTitleFractalFlameV4Horseshoe => '碎形火焰 V4 馬蹄形';

  @override
  String get catalogTitleFractalFlameV5Polar => '碎形火焰 V5 極座標';

  @override
  String get catalogTitleFractalFlameV6Handkerchief => '碎形火焰 V6 手帕';

  @override
  String get catalogTitleFractalFlameV7Heart => '碎形火焰 V7 心形';

  @override
  String get catalogTitleFractalFlameV8Disc => '碎形火焰 V8 圓盤';

  @override
  String get catalogTitleFractalFlameV9Spiral => '碎形火焰 V9 螺旋';

  @override
  String get catalogTitleFractalInterpolationCurves => '碎形內插曲線';

  @override
  String get catalogTitleFractalInterpolationRelief => '碎形內插浮雕';

  @override
  String get catalogTitleFractalSpirograph => '碎形萬花尺';

  @override
  String get catalogTitleFractalTalbotCarpet => '碎形 Talbot 地毯';

  @override
  String get catalogTitleFractalTerrainNoise => '碎形地形雜訊';

  @override
  String get catalogTitleFractionalComplexCosineMap => '分數階複餘弦映射';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Fredkin 複製器 B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet => 'Fuchs／擬 Fuchs 極限集';

  @override
  String get catalogTitleGalaxyJulia => '星系 Julia';

  @override
  String get catalogTitleGammaFractal => 'Gamma 碎形';

  @override
  String get catalogTitleGaussMap => 'Gauss 映射';

  @override
  String get catalogTitleGaussianPrimeLattice => '高斯質數晶格';

  @override
  String get catalogTitleGeneralizedMcMullen => '廣義 McMullen';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Genesio-Tesi 吸引子';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'Gerhardt-Schuster-Tyson 細胞自動機';

  @override
  String get catalogTitleGingerbreadmanMap => '薑餅人映射';

  @override
  String get catalogTitleGloboToroidAttractor => '球環吸引子';

  @override
  String get catalogTitleGlynnFractal => 'Glynn 碎形';

  @override
  String get catalogTitleGnarlB1S1 => '樹瘤 B1/S1';

  @override
  String get catalogTitleGoldenDragon => '金龍';

  @override
  String get catalogTitleGosperCurve => 'Gosper 曲線';

  @override
  String get catalogTitleGossamerJulia => '遊絲 Julia';

  @override
  String get catalogTitleGrainyJulia => '顆粒 Julia';

  @override
  String get catalogTitleGrayScottRd => 'Gray Scott 反應擴散';

  @override
  String get catalogTitleGreekCrossFractal => '希臘十字碎形';

  @override
  String get catalogTitleGreenbergHastingsCA => 'Greenberg-Hastings 細胞自動機';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Gumowski-Mira 蝴蝶';

  @override
  String get catalogTitleGumowskiMiraCoralReef => 'Gumowski-Mira 珊瑚礁';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Gumowski-Mira 王冠';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Gumowski-Mira 花朵';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Gumowski-Mira 星系';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Gumowski-Mira 水母';

  @override
  String get catalogTitleGumowskiMiraLace => 'Gumowski-Mira 蕾絲';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Gumowski-Mira 燈盞';

  @override
  String get catalogTitleGumowskiMiraMap => 'Gumowski-Mira 映射';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Gumowski-Mira 章魚';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Gumowski-Mira 孔雀';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Gumowski-Mira 螺旋槳';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Gumowski-Mira 海膽';

  @override
  String get catalogTitleGumowskiMiraShell => 'Gumowski-Mira 貝殼';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Gumowski-Mira 骷髏';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Gumowski-Mira 螺旋';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Gumowski-Mira 風暴';

  @override
  String get catalogTitleGyroidEchoReliquary => '螺旋極小曲面迴音聖龕';

  @override
  String get catalogTitleHTree => 'H 樹';

  @override
  String get catalogTitleHadleyCirculation => 'Hadley 環流';

  @override
  String get catalogTitleHalfMix23 => '各半混合 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Halley 碎形';

  @override
  String get catalogTitleHalvorsenAttractor => 'Halvorsen 吸引子';

  @override
  String get catalogTitleHeartFractal => '心形碎形';

  @override
  String get catalogTitleHeartJulia => '心形 Julia';

  @override
  String get catalogTitleHenonHeilesEscapeBasins => 'Hénon–Heiles 逃逸域';

  @override
  String get catalogTitleThreeplyMap => 'Threeply 映射';

  @override
  String get catalogTitleHenonMap => 'Hénon 映射';

  @override
  String get catalogTitleHermanRingToralBandFatou => 'Herman 環／環帶形 Fatou 域';

  @override
  String get catalogTitleHermiteFractal => 'Hermite 碎形';

  @override
  String get catalogTitleHexaflake => '六角雪花';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor => '隱藏超混沌吸引子';

  @override
  String get catalogTitleHigherOrderRootBasinFamily => '高階求根吸引域族';

  @override
  String get catalogTitleHilbertCurve => 'Hilbert 曲線';

  @override
  String get catalogTitleHitomezashiStitching => '一目刺繡';

  @override
  String get catalogTitleHodgepodgeMachine => '大雜燴機';

  @override
  String get catalogTitleHodgepodgeMachineSpiral => '大雜燴機（螺旋）';

  @override
  String get catalogTitleHofstadterButterfly => 'Hofstadter 蝴蝶';

  @override
  String get catalogTitleHoneyLifeB38S238 => '蜂蜜生命 B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Hopalong 吸引子';

  @override
  String get catalogTitleHouseholderFractal => 'Householder 碎形';

  @override
  String get catalogTitleHydrogenOrbital => '氫原子軌域';

  @override
  String get catalogTitleHyperbolicChaosGame => '雙曲混沌遊戲';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot => '雙曲餘弦 Mandelbrot';

  @override
  String get catalogTitleHyperbolicJulia => '雙曲 Julia';

  @override
  String get catalogTitleHyperbolicSineMandelbrot => '雙曲正弦 Mandelbrot';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot => '雙曲正切 Mandelbrot';

  @override
  String get catalogTitleHyperbolicTiling => '雙曲鋪磚';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      '超複數 Newton 法（四元數 z³ - 1）';

  @override
  String get catalogTitleIceballsB25678S5678 => '冰球 B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => '二十面體 KIFS';

  @override
  String get catalogTitleIcosidodecahedralKIFS => '截半二十面體 KIFS';

  @override
  String get catalogTitleIkedaMap => 'Ikeda 映射';

  @override
  String get catalogTitleImplicitAffineFractalSurface => '隱式仿射碎形曲面';

  @override
  String get catalogTitleInfinityJulia => '無限 Julia';

  @override
  String get catalogTitleInverseLifeB0123478S34678 => '反向生命 B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => '反 Mandelbrot';

  @override
  String get catalogTitleInverseQuadratic => '反二次式';

  @override
  String get catalogTitleInversionFoldLattice => '反演摺疊晶格';

  @override
  String get catalogTitleInversiveLimitSet3D => '3D 反演極限集';

  @override
  String get catalogTitleInvertedMengerSponge => '反轉 Menger 海綿';

  @override
  String get catalogTitleJacobiSn => 'Jacobi Sn 函數';

  @override
  String get catalogTitleJacobiThetaFunctionField => 'Jacobi θ 函數場';

  @override
  String get catalogTitleJerusalemCube2DCrossSection => '耶路撒冷立方體（2D 截面）';

  @override
  String get catalogTitleJerusalemCube3D => '3D 耶路撒冷立方體';

  @override
  String get catalogTitleJuliaDEGlow => 'Julia DE 輝光';

  @override
  String get catalogTitleJuliaLogPolarTessellation => 'Julia 對數極座標鑲嵌';

  @override
  String get catalogTitleJumpingJackJulia => '開合跳 Julia';

  @override
  String get catalogTitleKIFSMengerSponge => 'KIFS Menger 海綿';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron => 'KIFS Sierpinski 四面體';

  @override
  String get catalogTitleKIFSSnowflake3D => 'KIFS 3D 雪花';

  @override
  String get catalogTitleKaleidoscopeBasic => '萬花筒：基礎';

  @override
  String get catalogTitleKaleidoscopeCrystal => '萬花筒：水晶';

  @override
  String get catalogTitleKaleidoscopeFlower => '萬花筒：花朵';

  @override
  String get catalogTitleKaleidoscopeFractal => '萬花筒：碎形';

  @override
  String get catalogTitleKaleidoscopeGeometric => '萬花筒：幾何';

  @override
  String get catalogTitleKaleidoscopeJewel => '萬花筒：寶石';

  @override
  String get catalogTitleKaleidoscopeJulia => '萬花筒：Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => '萬花筒：曼陀羅';

  @override
  String get catalogTitleKaleidoscopeNebula => '萬花筒：星雲';

  @override
  String get catalogTitleKaleidoscopeRays => '萬花筒：光芒';

  @override
  String get catalogTitleKaleidoscopeRing => '萬花筒：圓環';

  @override
  String get catalogTitleKaleidoscopeRosette => '萬花筒：花飾';

  @override
  String get catalogTitleKaleidoscopeSnowflake => '萬花筒：雪花';

  @override
  String get catalogTitleKaleidoscopeSpiral => '萬花筒：螺旋';

  @override
  String get catalogTitleKaleidoscopeStar => '萬花筒：星辰';

  @override
  String get catalogTitleKaleidoscopeWave => '萬花筒：波浪';

  @override
  String get catalogTitleKaliMandala => 'Kali 曼陀羅';

  @override
  String get catalogTitleKickedHarperResonanceWeb => '脈衝 Harper 共振網';

  @override
  String get catalogTitleKickedRotator => '脈衝轉子';

  @override
  String get catalogTitleKlausmeierVegetation => 'Klausmeier 植被';

  @override
  String get catalogTitleKleinJInvariantModularField => 'Klein j 不變量模函數場';

  @override
  String get catalogTitleKleinianLimitSet => 'Klein 群極限集';

  @override
  String get catalogTitleKleinianSchottkyNecklace => 'Klein 群／Schottky 項鍊';

  @override
  String get catalogTitleKochAntiSnowflake => 'Koch 反雪花';

  @override
  String get catalogTitleKochSnowflake => 'Koch 雪花';

  @override
  String get catalogTitleLSystemPlantsTrees => 'L 系統植物／樹木';

  @override
  String get catalogTitleLaceworkJulia => '蕾絲 Julia';

  @override
  String get catalogTitleLacunaryNaturalBoundary => '缺項級數自然邊界';

  @override
  String get catalogTitleLaguerreFractal => 'Laguerre 碎形';

  @override
  String get catalogTitleLambdaFractal => 'Lambda 碎形';

  @override
  String get catalogTitleLambdaWFractal => 'Lambda W 碎形';

  @override
  String get catalogTitleLandRushB35S234578 => '搶地潮 B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Langton 螞蟻';

  @override
  String get catalogTitleLattesMapJuliaSet => 'Lattès 映射 Julia 集合';

  @override
  String get catalogTitleLegendreFractal => 'Legendre 碎形';

  @override
  String get catalogTitleLevyCCurve => 'Lévy C 曲線';

  @override
  String get catalogTitleLevyFlightBrownianPaths => 'Lévy 飛行／布朗運動路徑';

  @override
  String get catalogTitleLevyTapestry => 'Lévy 掛毯';

  @override
  String get catalogTitleLichtenbergGrowth => 'Lichtenberg 生長';

  @override
  String get catalogTitleLifeLikeB0123S => '類生命遊戲 B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => '類生命遊戲 B012/S';

  @override
  String get catalogTitleLifeLikeB013S => '類生命遊戲 B013/S';

  @override
  String get catalogTitleLifeLikeB01S => '類生命遊戲 B01/S';

  @override
  String get catalogTitleLifeLikeB023S => '類生命遊戲 B023/S';

  @override
  String get catalogTitleLifeLikeB02S => '類生命遊戲 B02/S';

  @override
  String get catalogTitleLifeLikeB03S => '類生命遊戲 B03/S';

  @override
  String get catalogTitleLifeLikeB04S => '類生命遊戲 B04/S';

  @override
  String get catalogTitleLifeLikeB0S => '類生命遊戲 B0/S';

  @override
  String get catalogTitleLifeLikeB123S => '類生命遊戲 B123/S';

  @override
  String get catalogTitleLifeLikeB12S => '類生命遊戲 B12/S';

  @override
  String get catalogTitleLifeLikeB13S => '類生命遊戲 B13/S';

  @override
  String get catalogTitleLifeLikeB1S => '類生命遊戲 B1/S';

  @override
  String get catalogTitleLifeLikeB23S => '類生命遊戲 B23/S';

  @override
  String get catalogTitleLifeLikeB2S => '類生命遊戲 B2/S';

  @override
  String get catalogTitleLifeLikeB3S => '類生命遊戲 B3/S';

  @override
  String get catalogTitleLifeLikeB4S => '類生命遊戲 B4/S';

  @override
  String get catalogTitleLifeLikeBS => '類生命遊戲 B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 => '永生 B3/S012345678';

  @override
  String get catalogTitleLightningJulia => '閃電 Julia';

  @override
  String get catalogTitleLiuChaoticSystem => 'Liu 混沌系統';

  @override
  String get catalogTitleLiuChenAttractor => 'Liu-Chen 吸引子';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => '不自由毋寧死 B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => '對數螺旋碎形';

  @override
  String get catalogTitleLogisticLyapunov => '邏輯斯映射 Lyapunov 指數';

  @override
  String get catalogTitleLongLifeB345S5 => '長壽 B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Lorenz 吸引子（2D）';

  @override
  String get catalogTitleLorenzSystem => 'Lorenz 系統';

  @override
  String get catalogTitleLoziClassic => '經典 Lozi';

  @override
  String get catalogTitleLoziCompact => '緊密 Lozi';

  @override
  String get catalogTitleLoziEdge => 'Lozi 邊緣';

  @override
  String get catalogTitleLoziMap => 'Lozi 映射';

  @override
  String get catalogTitleLoziSaddle => 'Lozi 鞍點';

  @override
  String get catalogTitleLoziStrange => '奇異 Lozi';

  @override
  String get catalogTitleLoziWide => '寬幅 Lozi';

  @override
  String get catalogTitleLuChenAttractor => 'Lu-Chen 吸引子';

  @override
  String get catalogTitleLuSystem => 'Lü 系統';

  @override
  String get catalogTitleLuminousFoldLattice => '發光摺疊晶格';

  @override
  String get catalogTitleLyapunovFractal => 'Lyapunov 碎形';

  @override
  String get catalogTitleMagnetFractalTypeI => '磁鐵碎形（I 型）';

  @override
  String get catalogTitleMagnetFractalTypeII => '磁鐵碎形（II 型）';

  @override
  String get catalogTitleMagnetFractalTypeIII => '磁鐵碎形（III 型）';

  @override
  String get catalogTitleMagnetTypeI => 'I 型磁鐵';

  @override
  String get catalogTitleMagneticPendulum => '磁擺';

  @override
  String get catalogTitleManAirFire => '人・風・火';

  @override
  String get catalogTitleMandelJuliaDual => 'Mandel Julia 雙重映射';

  @override
  String get catalogTitleMandelStepEscape => 'Mandel 階梯逃逸';

  @override
  String get catalogTitleMandelbarCubicTricorn3 => '三次 Mandelbar（Tricorn ³）';

  @override
  String get catalogTitleMandelboxShapeInversion => 'Mandelbox 形狀反演';

  @override
  String get catalogTitleMandelbrotCurvatureAvg => 'Mandelbrot 平均曲率';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Mandelbrot DE 輝光';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot 硬邊漸層';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation => 'Mandelbrot 對數極座標鑲嵌';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mandelbrot 混合 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mandelbrot 混合 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mandelbrot 混合 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mandelbrot 混合 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mandelbrot 混合 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 => 'Mandelbrot 三重混合 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 => 'Mandelbrot 三重混合 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 => 'Mandelbrot 三重混合 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mandelbrot 混合 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced => 'Mandelbrot 三重混合：均衡';

  @override
  String get catalogTitleMandelbrotMix3Fractional => 'Mandelbrot 三重混合：分數次方';

  @override
  String get catalogTitleMandelbrotMix3InverseTail => 'Mandelbrot 三重混合：反向尾項';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'Mandelbrot 混合 Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mandelbrot 混合 Julia 樹枝晶';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Mandelbrot 軌道陷阱';

  @override
  String get catalogTitleMandelbrotPercolationCarpet => 'Mandelbrot 滲流地毯';

  @override
  String get catalogTitleMandelbrotSimple => '簡易 Mandelbrot';

  @override
  String get catalogTitleMandelbrotStripeAverage => 'Mandelbrot 條紋平均';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot 紋理';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Mandelpinski 項鍊';

  @override
  String get catalogTitleManowarFractal => 'Manowar 碎形';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong 經典';

  @override
  String get catalogTitleMartinHopalongCloud => 'Martin Hopalong 雲朵';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Martin Hopalong 水晶';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Martin Hopalong 鑽石';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Martin Hopalong 星系';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Martin Hopalong 鑲嵌';

  @override
  String get catalogTitleMartinHopalongRosette => 'Martin Hopalong 花飾';

  @override
  String get catalogTitleMartinHopalongSpider => 'Martin Hopalong 蜘蛛';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Martin Hopalong 螺旋';

  @override
  String get catalogTitleMartinHopalongStorm => 'Martin Hopalong 風暴';

  @override
  String get catalogTitleMartinHopalongTight => 'Martin Hopalong 緊密';

  @override
  String get catalogTitleMartinHopalongVortex => 'Martin Hopalong 渦流';

  @override
  String get catalogTitleMartinHopalongWide => 'Martin Hopalong 寬幅';

  @override
  String get catalogTitleMatrixLogisticSpectrum => '矩陣邏輯斯譜';

  @override
  String get catalogTitleMazeB3S12345 => '迷宮 B3/S12345';

  @override
  String get catalogTitleMazeCA => '迷宮細胞自動機';

  @override
  String get catalogTitleMazeJulia => '迷宮 Julia';

  @override
  String get catalogTitleMazeWithMiceB37S12345 => '迷宮與老鼠 B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'McMullen 映射';

  @override
  String get catalogTitleMcWorterSPentigree => 'McWorter 五邊形曲線';

  @override
  String get catalogTitleMedusaJulia => 'Medusa Julia 集合';

  @override
  String get catalogTitleMengerCross3D => '3D Menger 十字';

  @override
  String get catalogTitleMengerGeode => 'Menger 晶洞';

  @override
  String get catalogTitleMengerSponge2DCrossSection => 'Menger 海綿（2D 截面）';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Menger 海綿（3D 切片）';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ => '亞純正弦 Julia（z·sin z）';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey => 'Mimura-Murray 掠食者與獵物';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Minkowski 問號函數／Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot => '退化混合（Mandelbrot）';

  @override
  String get catalogTitleMobiusEchoNest => 'Möbius 迴音巢';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'Möbius 旋轉角 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia => 'Möbius 變換 Julia';

  @override
  String get catalogTitleModularTimesTable => '模乘法表';

  @override
  String get catalogTitleMondrianSubdivision => 'Mondrian 細分';

  @override
  String get catalogTitleMooreCurve => 'Moore 曲線';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Moore-Spiegel 吸引子';

  @override
  String get catalogTitleMoselySnowflake => 'Mosely 雪花';

  @override
  String get catalogTitleMoselySnowflakeHeavier => 'Mosely 雪花（加厚）';

  @override
  String get catalogTitleMoveB368S245 => '移動 B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade => '多重碎形電漿級聯';

  @override
  String get catalogTitleMultiminSlice00 => 'Multimin 切片 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Multimin 切片 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Multimin 切片 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Multimin 切片 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Multirot 立方體切割';

  @override
  String get catalogTitleMultirotSixPlaneCut => 'Multirot 六平面切割';

  @override
  String get catalogTitleNearBoundaryJulia => '近邊界 Julia';

  @override
  String get catalogTitleNearElephantJulia => '近大象谷 Julia';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot（近似）';

  @override
  String get catalogTitleNewtonCosineEscape => 'Newton 餘弦逃逸';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'Newton 流線';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Newton 碎形（z³ - 1）';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Newton 碎形（z⁴ - 1）';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Newton-Leipnik 吸引子';

  @override
  String get catalogTitleNewtonParameterPlane => 'Newton 參數平面';

  @override
  String get catalogTitleNorthernLightJulia => '北極光 Julia';

  @override
  String get catalogTitleNoseHooverAttractor => 'Nosé-Hoover 吸引子';

  @override
  String get catalogTitleNovaCubic => '三次 Nova';

  @override
  String get catalogTitleNovaCubicJulia => '三次 Nova Julia';

  @override
  String get catalogTitleNovaDegree5 => '五次 Nova';

  @override
  String get catalogTitleNovaDegree5Julia => '五次 Nova Julia';

  @override
  String get catalogTitleOctahedralCrystalBloom => '八面體晶花';

  @override
  String get catalogTitleOctahedronFlake => '八面體雪花';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid => '軌道陷阱：三尖點內擺線';

  @override
  String get catalogTitleOrbitTrap5PointStar => '軌道陷阱：五角星';

  @override
  String get catalogTitleOrbitTrapAstroid => '軌道陷阱：星形線';

  @override
  String get catalogTitleOrbitTrapCardioid => '軌道陷阱：心臟線';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks => '軌道陷阱：圓形 Pickover 莖';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape => '軌道陷阱：多形狀組合';

  @override
  String get catalogTitleOrbitTrapConcentricRings => '軌道陷阱：同心環';

  @override
  String get catalogTitleOrbitTrapCross => '十字形軌道陷阱';

  @override
  String get catalogTitleOrbitTrapEpicycloid => '軌道陷阱：外擺線';

  @override
  String get catalogTitleOrbitTrapFieldLines => '軌道陷阱：場線';

  @override
  String get catalogTitleOrbitTrapHeartCurve => '軌道陷阱：心形曲線';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice => '軌道陷阱：六角晶格';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine => '軌道陷阱：虛軸';

  @override
  String get catalogTitleOrbitTrapLemniscate => '軌道陷阱：雙紐線';

  @override
  String get catalogTitleOrbitTrapLimacon => '軌道陷阱：蝸牛線';

  @override
  String get catalogTitleOrbitTrapPoint => '軌道陷阱：點';

  @override
  String get catalogTitleOrbitTrapPointCustom => '軌道陷阱：自訂點';

  @override
  String get catalogTitleOrbitTrapPointOrigin => '軌道陷阱：原點';

  @override
  String get catalogTitleOrbitTrapRealAxisLine => '軌道陷阱：實軸';

  @override
  String get catalogTitleOrbitTrapRing => '軌道陷阱：圓環';

  @override
  String get catalogTitleOrbitTrapRoseCurve => '軌道陷阱：玫瑰線';

  @override
  String get catalogTitleOrbitTrapSpiral => '軌道陷阱：螺旋';

  @override
  String get catalogTitleOrbitTrapSquare => '軌道陷阱：正方形';

  @override
  String get catalogTitleOrbitTrapSquareLattice => '軌道陷阱：正方晶格';

  @override
  String get catalogTitleOrbitTrapTextA => '軌道陷阱：文字 A';

  @override
  String get catalogTitleOrbitTrapTextM => '軌道陷阱：文字 M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 => 'Ostrowski 平方（16 階）';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli => 'p 進 Mandelbrot 圓環';

  @override
  String get catalogTitlePaperfoldingCurveAtlas => '摺紙曲線圖集';

  @override
  String get catalogTitlePappusChain => 'Pappus 圓鏈';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      '拋物花瓣（Leau-Fatou）Julia';

  @override
  String get catalogTitlePascalUlamNumberFractals => 'Pascal／Ulam 數字碎形';

  @override
  String get catalogTitlePeanoCurve => 'Peano 曲線';

  @override
  String get catalogTitlePedestrianLifeB38S23 => '行人生命 B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Penrose 鋪磚（P3）';

  @override
  String get catalogTitlePentaflake => '五角雪花';

  @override
  String get catalogTitlePercolationCluster => '滲流叢集';

  @override
  String get catalogTitlePeriod3Julia => '週期 3 Julia';

  @override
  String get catalogTitlePeriod4Julia => '週期 4 Julia';

  @override
  String get catalogTitlePeriod5Julia => '週期 5 Julia';

  @override
  String get catalogTitlePeriod6Julia => '週期 6 Julia';

  @override
  String get catalogTitlePeriod7Julia => '週期 7 Julia';

  @override
  String get catalogTitlePeriod8Julia => '週期 8 Julia';

  @override
  String get catalogTitlePeriod9Julia => '週期 9 Julia';

  @override
  String get catalogTitlePerpBSCubicJulia => '垂直三次 BS Julia';

  @override
  String get catalogTitlePerpendicularBS4 => '垂直 BS⁴';

  @override
  String get catalogTitlePerpendicularBS5 => '垂直 BS⁵';

  @override
  String get catalogTitlePerpendicularBSCubic => '垂直三次 BS';

  @override
  String get catalogTitlePerpendicularBSJulia => '垂直 BS Julia';

  @override
  String get catalogTitlePerpendicularBuffalo => '垂直水牛';

  @override
  String get catalogTitlePerpendicularBurningShip => '垂直燃燒之船';

  @override
  String get catalogTitlePerpendicularCeltic => '垂直塞爾特紋';

  @override
  String get catalogTitlePerpendicularCelticCubic => '垂直三次塞爾特紋';

  @override
  String get catalogTitlePerpendicularJulia => '垂直 Julia';

  @override
  String get catalogTitlePerpendicularMandelbrot => '垂直 Mandelbrot';

  @override
  String get catalogTitlePerpendicularShipJulia => '垂直船形 Julia';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Peter de Jong 吸引子';

  @override
  String get catalogTitlePhasePortrait => '相圖';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Phoenix Julia';

  @override
  String get catalogTitlePickoverBiomorph => 'Pickover 生物形態';

  @override
  String get catalogTitlePinwheelTiling => '風車鋪磚';

  @override
  String get catalogTitlePlowWorldB378S012345678 => '耕作世界 B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Poincaré 圓盤鋪磚';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Pola-Sierpinski 混合型';

  @override
  String get catalogTitlePolarCowlick => '極座標髮旋';

  @override
  String get catalogTitlePolygonWhirlPentagon => '多邊形旋渦（五邊形）';

  @override
  String get catalogTitlePolygonWhirlSquare => '多邊形旋渦（正方形）';

  @override
  String get catalogTitlePolylogarithmJuliaField => '多重對數 Julia 場';

  @override
  String get catalogTitlePopcornFractal => '爆米花碎形';

  @override
  String get catalogTitlePowerSumFractal => '冪和碎形';

  @override
  String get catalogTitlePrison => '牢籠';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Prouhet 三進位拼布';

  @override
  String get catalogTitlePseudoKleinian => '擬 Klein 群';

  @override
  String get catalogTitlePseudoLifeB357S238 => '擬生命 B357/S238';

  @override
  String get catalogTitlePuzzleBall => '拼圖球';

  @override
  String get catalogTitlePythagorasCubeTree => 'Pythagoras 立方體樹';

  @override
  String get catalogTitlePythagoreanTree => 'Pythagoras 樹';

  @override
  String get catalogTitleQExponentialJuliaField => 'q 指數 Julia 場';

  @override
  String get catalogTitleQiChaoticSystem => 'Qi 混沌系統';

  @override
  String get catalogTitleQiChenAttractor => 'Qi-Chen 吸引子';

  @override
  String get catalogTitleQuadraticKochIsland => '二次 Koch 島';

  @override
  String get catalogTitleQuasicrystalInterference => '準晶體干涉';

  @override
  String get catalogTitleQuaternionJulia2DSlice => '四元數 Julia（2D 切片）';

  @override
  String get catalogTitleQuaternionJulia3D => '3D 四元數 Julia';

  @override
  String get catalogTitleQuaternionMandelbrot3D => '3D 四元數 Mandelbrot';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Rabinovich-Fabrikant 吸引子';

  @override
  String get catalogTitleRadialCubicMap => '徑向三次映射';

  @override
  String get catalogTitleRationalMapFractal => '有理映射碎形';

  @override
  String get catalogTitleRationalMapZ3C => '有理映射 z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => '有理映射 z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => '有理映射 z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes => '有理數葉序輻條';

  @override
  String get catalogTitleRauzyFractal => 'Rauzy 碎形';

  @override
  String get catalogTitleRayleighBenardAttractor => 'Rayleigh-Bénard 吸引子';

  @override
  String get catalogTitleRecursiveAqueduct => '遞迴引水道';

  @override
  String get catalogTitleRecursiveArcanaFrames => '遞迴神祕畫框';

  @override
  String get catalogTitleRecursiveCubeFrame => '遞迴立方體框架';

  @override
  String get catalogTitleRecursiveOctagramField => '遞迴八芒星場';

  @override
  String get catalogTitleRecursivePagoda => '遞迴寶塔';

  @override
  String get catalogTitleRecursiveRingCircles => '遞迴圓環';

  @override
  String get catalogTitleRecursiveStarRosette => '遞迴星形花飾';

  @override
  String get catalogTitleRelativisticBlackHoleLensing => '相對論黑洞透鏡效應';

  @override
  String get catalogTitleRepTileExplorer => '自複製鋪磚探索器';

  @override
  String get catalogTitleReplicator4B1357S03567 => '複製器 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => '複製器 B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => '複製細胞自動機';

  @override
  String get catalogTitleRidgedFractalMountains => '稜脊碎形山脈';

  @override
  String get catalogTitleRiemannZetaFractal => 'Riemann Zeta 碎形';

  @override
  String get catalogTitleRiemannZetaNewtonBasins => 'Riemann Zeta 的 Newton 吸引域';

  @override
  String get catalogTitleRikitakeDynamo => 'Rikitake 發電機';

  @override
  String get catalogTitleRingOfRings => '環中環';

  @override
  String get catalogTitleRobinsonAttractor => 'Robinson 吸引子';

  @override
  String get catalogTitleRosslerAttractor => 'Rössler 吸引子';

  @override
  String get catalogTitleRosslerAttractor2D => 'Rossler 吸引子（2D）';

  @override
  String get catalogTitleRucklidgeAttractor => 'Rucklidge 吸引子';

  @override
  String get catalogTitleRule150LinearCA => '規則 150 線性細胞自動機';

  @override
  String get catalogTitleRule90LinearCA => '規則 90 線性細胞自動機';

  @override
  String get catalogTitleSakaryaAttractor => 'Sakarya 吸引子';

  @override
  String get catalogTitleSchottkyLimitSet => 'Schottky 極限集';

  @override
  String get catalogTitleSchroderSFractal => 'Schröder 碎形';

  @override
  String get catalogTitleScrollWavesAttractor => '渦卷波吸引子';

  @override
  String get catalogTitleSeahorseValleyJulia => '海馬谷 Julia';

  @override
  String get catalogTitleSeashellHorn => '海螺角';

  @override
  String get catalogTitleSecantCosecantMap => '正割／餘割映射';

  @override
  String get catalogTitleSecantFractal => '割線法碎形';

  @override
  String get catalogTitleSecantJulia => '正割 Julia';

  @override
  String get catalogTitleSecantMandelbrot => '正割 Mandelbrot';

  @override
  String get catalogTitleSeedsCA => '種子細胞自動機';

  @override
  String get catalogTitleSeedsCAB2S => '種子細胞自動機 B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal => '自仿射有限型碎形';

  @override
  String get catalogTitleServiettesB234S => '餐巾 B234/S';

  @override
  String get catalogTitleShapeModulusJulia => '形狀模數 Julia';

  @override
  String get catalogTitleSharkFin => '鯊魚鰭';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'Shimizu-Morioka 吸引子';

  @override
  String get catalogTitleSiegelDiskJulia => 'Siegel 圓盤 Julia';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Sierpiński 箭頭';

  @override
  String get catalogTitleSierpinskiCarpet => 'Sierpiński 地毯';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Sierpiński 曲線 Julia';

  @override
  String get catalogTitleSierpinskiJuliaRational => 'Sierpiński 有理式 Julia';

  @override
  String get catalogTitleSierpinskiOctahedron3D => '3D Sierpiński 八面體';

  @override
  String get catalogTitleSierpinskiPentagon => 'Sierpiński 五邊形';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Sierpiński 四面體（2D 投影）';

  @override
  String get catalogTitleSierpinskiTriangle => 'Sierpiński 三角形';

  @override
  String get catalogTitleSineJulia => '正弦 Julia';

  @override
  String get catalogTitleSineMandelbrot => '正弦 Mandelbrot';

  @override
  String get catalogTitleSineMapLyapunov => '正弦映射 Lyapunov 指數';

  @override
  String get catalogTitleSingularity => '奇點';

  @override
  String get catalogTitleSinhFractal => '雙曲正弦碎形';

  @override
  String get catalogTitleSinhJulia => '雙曲正弦 Julia';

  @override
  String get catalogTitleSinhMandelbrot => 'sinh 型 Mandelbrot';

  @override
  String get catalogTitleSlowBlobB367S23478 => '緩慢團塊 B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => '慢速斑痕 B36/S378';

  @override
  String get catalogTitleSnowCrystal => '雪晶';

  @override
  String get catalogTitleSnowflakesB1S12345678 => '雪花 B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => '空間碎形';

  @override
  String get catalogTitleSparseDustJulia => '稀疏塵埃 Julia';

  @override
  String get catalogTitleSphereflake => '球形雪花';

  @override
  String get catalogTitleSphericalChaosGame => '球面混沌遊戲';

  @override
  String get catalogTitleSphinxTiling => '獅身人面像鋪磚';

  @override
  String get catalogTitleSpiderFractal => '蜘蛛碎形';

  @override
  String get catalogTitleSpiderJulia => '蜘蛛 Julia';

  @override
  String get catalogTitleSpiralJulia => '螺旋 Julia';

  @override
  String get catalogTitleSplitComplexFractal => '分裂複數碎形';

  @override
  String get catalogTitleSpringJulia => '彈簧 Julia';

  @override
  String get catalogTitleSprottCaseA => 'Sprott 案例 A';

  @override
  String get catalogTitleSprottCaseB => 'Sprott 案例 B';

  @override
  String get catalogTitleSprottCaseC => 'Sprott 案例 C';

  @override
  String get catalogTitleSprottCaseD => 'Sprott 案例 D';

  @override
  String get catalogTitleSprottCaseE => 'Sprott 案例 E';

  @override
  String get catalogTitleSprottCaseF => 'Sprott 案例 F';

  @override
  String get catalogTitleStableSquareTuringModel => '穩定方格 Turing 模型';

  @override
  String get catalogTitleStainsB3678S235678 => '斑痕 B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov => '標準映射（Chirikov）';

  @override
  String get catalogTitleStandardMapChirikovK097 => '標準映射（Chirikov K=0.97）';

  @override
  String get catalogTitleStandardMapK20 => '標準映射 K=2.0';

  @override
  String get catalogTitleStandardMapK60 => '標準映射 K=6.0';

  @override
  String get catalogTitleStarJulia => '星形 Julia';

  @override
  String get catalogTitleSteffensenOrder8 => '八階 Steffensen 法';

  @override
  String get catalogTitleSteinerChain => 'Steiner 圓鏈';

  @override
  String get catalogTitleStrangeNonchaoticAttractor => '奇異非混沌吸引子';

  @override
  String get catalogTitleSubstitutionDiffractionField => '替換繞射場';

  @override
  String get catalogTitleSuperexponential => '超指數';

  @override
  String get catalogTitleSuperformulaBloom => '超公式之花';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS => '超碎形變形（隨機 IFS）';

  @override
  String get catalogTitleSvenssonArc => 'Svensson 圓弧';

  @override
  String get catalogTitleSvenssonAttractor => 'Svensson 吸引子';

  @override
  String get catalogTitleSvenssonBay => 'Svensson 海灣';

  @override
  String get catalogTitleSvenssonBloom => 'Svensson 花開';

  @override
  String get catalogTitleSvenssonClassic => 'Svensson 經典';

  @override
  String get catalogTitleSvenssonCoral => 'Svensson 珊瑚';

  @override
  String get catalogTitleSvenssonCyclone => 'Svensson 氣旋';

  @override
  String get catalogTitleSvenssonDisk => 'Svensson 圓盤';

  @override
  String get catalogTitleSvenssonEye => 'Svensson 眼睛';

  @override
  String get catalogTitleSvenssonFan => 'Svensson 摺扇';

  @override
  String get catalogTitleSvenssonHalo => 'Svensson 光環';

  @override
  String get catalogTitleSvenssonIris => 'Svensson 虹膜';

  @override
  String get catalogTitleSvenssonLace => 'Svensson 蕾絲';

  @override
  String get catalogTitleSvenssonMandala => 'Svensson 曼陀羅';

  @override
  String get catalogTitleSvenssonMist => 'Svensson 薄霧';

  @override
  String get catalogTitleSvenssonNet => 'Svensson 網格';

  @override
  String get catalogTitleSvenssonPetals => 'Svensson 花瓣';

  @override
  String get catalogTitleSvenssonStorm => 'Svensson 風暴';

  @override
  String get catalogTitleSvenssonTornado => 'Svensson 龍捲風';

  @override
  String get catalogTitleSvenssonTwist => 'Svensson 扭轉';

  @override
  String get catalogTitleSvenssonWave => 'Svensson 波浪';

  @override
  String get catalogTitleSwirlJulia => '漩渦 Julia';

  @override
  String get catalogTitleSymmetricIcon => '對稱圖案';

  @override
  String get catalogTitleTORTOISEToroidalFractal => 'TORTOISE 環面碎形';

  @override
  String get catalogTitleTSUCSAttractor => 'TSUCS 吸引子';

  @override
  String get catalogTitleTSquareFractal => 'T 形方塊碎形';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi 函數／奶凍曲線／魔鬼階梯';

  @override
  String get catalogTitleTalisFractal => 'Talis 碎形';

  @override
  String get catalogTitleTamariAttractor => 'Tamari 吸引子';

  @override
  String get catalogTitleTangentFractal => '正切碎形';

  @override
  String get catalogTitleTangentJulia => '正切 Julia';

  @override
  String get catalogTitleTangentMandelbrot => '正切 Mandelbrot';

  @override
  String get catalogTitleTanhJulia => '雙曲正切 Julia';

  @override
  String get catalogTitleTanhMandelbrot => 'tanh 型 Mandelbrot';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Taylor 級數碎形';

  @override
  String get catalogTitleTempestAuroraTides => '風暴極光潮';

  @override
  String get catalogTitleTentMap => '帳篷映射';

  @override
  String get catalogTitleTerdragon => '三分龍曲線';

  @override
  String get catalogTitleTernaryCayleyLumen => '三元 Cayley 之光';

  @override
  String get catalogTitleTessarineJulia => 'Tessarine Julia 集合';

  @override
  String get catalogTitleTetrahedralOrbitLantern => '四面體軌道燈籠';

  @override
  String get catalogTitleTetrationFractal => '冪塔碎形';

  @override
  String get catalogTitleTgladSFormula => 'Tglad 公式';

  @override
  String get catalogTitleTheHatMonotile => '帽形單磚';

  @override
  String get catalogTitleTheSpectreMonotile => '幽靈單磚';

  @override
  String get catalogTitleThistleJulia => '薊花 Julia';

  @override
  String get catalogTitleThomaePopcornFunction => 'Thomae 爆米花函數';

  @override
  String get catalogTitleThomasAttractor => 'Thomas 吸引子';

  @override
  String get catalogTitleThueMorseQuilt => 'Thue-Morse 拼布';

  @override
  String get catalogTitleTimeModulatedMandelbulb => '時間調變 Mandelbulb';

  @override
  String get catalogTitleTinkerbellClassic => '經典 Tinkerbell';

  @override
  String get catalogTitleTinkerbellDistorted => '扭曲 Tinkerbell';

  @override
  String get catalogTitleTinkerbellMap => 'Tinkerbell 映射';

  @override
  String get catalogTitleTinkerbellRing => 'Tinkerbell 環';

  @override
  String get catalogTitleTinkerbellWing => 'Tinkerbell 翅膀';

  @override
  String get catalogTitleTranscendentalSin => '超越正弦函數';

  @override
  String get catalogTitleTricornCubic => '三次 Tricorn';

  @override
  String get catalogTitleTricornCubicJulia => '三次 Tricorn Julia';

  @override
  String get catalogTitleTricornLogPolarTessellation => 'Tricorn 對數極座標鑲嵌';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Truchet 碎形鑲嵌';

  @override
  String get catalogTitleTurmite => '圖靈蟻';

  @override
  String get catalogTitleTwinDragon => '雙龍';

  @override
  String get catalogTitleTwinSpiralJulia => '雙螺旋 Julia';

  @override
  String get catalogTitleTwistedRingCircles => '扭轉圓環';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Ulam-Warburton／牙籤自動機';

  @override
  String get catalogTitleUndefinedFractal => '未定義碎形';

  @override
  String get catalogTitleVase => '花瓶';

  @override
  String get catalogTitleVicsekFractal => 'Vicsek 碎形';

  @override
  String get catalogTitleVirialFractal => '位力碎形';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Vogel 葉序';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'Voronoi 碎形裂紋';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer => 'Wada／穿孔吸引域視覺化';

  @override
  String get catalogTitleWalledCitiesB45678S2345 => '圍城 B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Wang-Sun 吸引子';

  @override
  String get catalogTitleWangSunCangAttractor => 'Wang-Sun-Cang 吸引子';

  @override
  String get catalogTitleWashedAway => '沖刷';

  @override
  String get catalogTitleWeierstrassElliptic => 'Weierstrass 橢圓函數';

  @override
  String get catalogTitleWeierstrassFunction => 'Weierstrass 函數';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Weierstrass 函數（a=0.3, b=7）';

  @override
  String get catalogTitleWeierstrassRoots => 'Weierstrass 函數的根';

  @override
  String get catalogTitleWildKnotPearlLimitSet => '野結珍珠極限集';

  @override
  String get catalogTitleWolframRule30 => 'Wolfram 規則 30';

  @override
  String get catalogTitleXORMunchingSquares => 'XOR 蠶食方塊';

  @override
  String get catalogTitleYuWangAttractor => 'Yu-Wang 吸引子';

  @override
  String get catalogTitleZOrderCurveMorton => 'Z 序曲線（Morton）';

  @override
  String get catalogTitleZaslavskiiMap => 'Zaslavskii 映射';

  @override
  String get catalogTitleZaslavskyMap => 'Zaslavsky 映射';

  @override
  String get catalogTitleZhouChenAttractor => 'Zhou-Chen 吸引子';

  @override
  String get catalogTitleZigZagJulia => '鋸齒形 Julia';

  @override
  String get catalogTitleZonePlateMoire => '波帶片莫列紋';

  @override
  String get tabExplore => '探索';

  @override
  String get gaussianWalk => '漫步';

  @override
  String get gaussianZoomIn => '放大';

  @override
  String get gaussianZoomOut => '縮小';

  @override
  String get gaussianMapOnly => '僅顯示有限範圍內的精確地圖，尚不支援漫步及連通分量搜尋。';

  @override
  String gaussianDomain(int bound) {
    return '計算範圍 B=$bound：−B ≤ a,b ≤ B；範圍外尚未計算';
  }

  @override
  String get gaussianComputing => '正在精確計算質數…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已精確算出 $count 個質數',
    );
    return '就緒：$_temp0';
  }

  @override
  String get gaussianError => '計算失敗。請重試或縮小範圍。';

  @override
  String get gaussianBound => '範圍半寬 B（1–128）';

  @override
  String get gaussianInvalidBound => '請輸入 1 到 128 之間的整數。';

  @override
  String get gaussianCoordinates => '請輸入整數座標 a 和 b。';

  @override
  String get gaussianSelect => '選取候選點';

  @override
  String get gaussianSetStart => '設定起點';

  @override
  String get gaussianStepLimit => '最大步長平方';

  @override
  String get gaussianPlay => '播放半徑增長動畫';

  @override
  String get gaussianPause => '暫停半徑增長動畫';

  @override
  String get gaussianStep => '走到候選點';

  @override
  String get gaussianUndo => '復原上一步';

  @override
  String get gaussianResetPath => '重設路徑';

  @override
  String get gaussianBoundaryUnknown => ' · 可能延伸至邊界外';

  @override
  String get gaussianBoundaryContained => ' · 未發現與邊界相接的點';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps 步',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size 個質數',
    );
    return '路徑：$_temp0 · 連通分量：$_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps 步',
    );
    return '起點：($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return '候選點：($a, $b) · 範數 $norm · $state';
  }

  @override
  String get gaussianPrime => '高斯質數';

  @override
  String get gaussianComposite => '不是高斯質數';

  @override
  String get gaussianUncomputed => '超出範圍，尚未計算';

  @override
  String get gaussianUnavailable => '特效、比較和 Fourier 分析僅適用於探索模式。';

  @override
  String get gaussianAbout => '數學原理';

  @override
  String get gaussianMath =>
      '若 a+bi 不在座標軸上，則當且僅當 a²+b² 為一般質數時，a+bi 才是高斯質數。若在座標軸上，則非零座標的絕對值必須是除以 4 餘 3 的質數。原點及單位元素除外。這張有限範圍的地圖無法證明無限範圍的護城河定理。';

  @override
  String get quaternionBack => '返回高斯質數地圖';

  @override
  String get quaternionTitle => '質數範數四元數切片';

  @override
  String quaternionDisclosure(int slice) {
    return '整數點 (a,b,c,d)，−6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² 為一般質數；僅顯示固定 d 的切片。';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return '已選取 ($a, $b, $c, $d) · 範數 $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps 步',
    );
    return '漫步：$_temp0 · 連通分量大小 $size · 僅限固定 d=$slice · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => '可能延伸至邊界外';

  @override
  String get quaternionBoundaryContained => '完全在邊界內';

  @override
  String quaternionStepLimit(int limit) {
    return '步長平方上限：$limit';
  }

  @override
  String get quaternionStep => '前進一步';

  @override
  String get quaternionUndo => '復原上一步';

  @override
  String get quaternionResetPath => '重設路徑';

  @override
  String get quaternionCapture => '擷取 PNG';

  @override
  String get quaternionCaptureRequires3d => '請切換至 3D 視圖，才能將圖表擷取為 PNG。';

  @override
  String get quaternionCaptured => '已將固定 d 的視圖擷取為 PNG';

  @override
  String get quaternionDecreaseSlice => '減小固定值 d';

  @override
  String get quaternionIncreaseSlice => '增大固定值 d';

  @override
  String get quaternionCoordinateList => '座標清單';

  @override
  String get quaternionView3d => '3D 視圖';

  @override
  String get quaternionResetView => '重設視圖';

  @override
  String get quaternionNormLegend => '範數圖例：僅顯示範數為一般質數的點。旋轉相機只會改變投影，不會改變點集。';

  @override
  String get quaternionPointsSemantic => '範數為質數的四元數點。請用方向鍵旋轉，並在「座標清單」中選取重疊的點。';

  @override
  String get quaternionListSemantic => '範數為質數的四元數座標。啟用任一列即可預覽該點。';

  @override
  String get tabFavorites => '我的最愛';

  @override
  String get tabSettings => '設定';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '跟隨系統';

  @override
  String get settingsLanguageSaveFailed => '無法儲存語言設定，請重試。';

  @override
  String get settingsPreferenceSaveFailed => '無法儲存這項變更，請重試。';

  @override
  String get settingsTitle => '設定';

  @override
  String get catalogTitle => '碎形目錄';

  @override
  String get semanticExploreCatalog => '探索目錄';

  @override
  String get viewerBackToCatalog => '返回目錄';

  @override
  String get viewerAddToFavorites => '加入我的最愛';

  @override
  String get viewerRemoveFromFavorites => '從我的最愛移除';

  @override
  String get autoExploreSaveView => '儲存此視圖';

  @override
  String get viewerAddedToFavorites => '已加入我的最愛';

  @override
  String get viewerRemovedFromFavorites => '已從我的最愛移除';

  @override
  String get catalogFavoriteSaveFailed => '無法儲存對「我的最愛」所做的變更，請重試。';

  @override
  String get catalogStartHere => '從這裡開始';

  @override
  String get catalogRecent => '最近開啟';

  @override
  String get catalogAllDimensions => '所有維度';

  @override
  String catalogDimensionFilterLabel(String value) {
    return '維度篩選條件：$value';
  }

  @override
  String get catalogDimensionFilterHint => '開啟選單';

  @override
  String get catalogSearchByNameFormulaOrFamily => '依名稱、公式或族系搜尋';

  @override
  String get catalogNameFormulaOrFamily => '名稱、公式或族系';

  @override
  String get catalogSearchHint => '搜尋碎形';

  @override
  String get catalogFavoritesEmpty => '「我的最愛」還是空的。輕點碎形上的星號即可加入。';

  @override
  String get catalogRecentEmpty => '尚未開啟任何碎形。開啟過的碎形會顯示在這裡。';

  @override
  String get catalogGoToExplore => '前往探索';

  @override
  String get catalogSearchEmpty => '找不到符合搜尋條件的碎形。';

  @override
  String get catalogSearchSuggestion => '試試族系名稱，例如 Julia 或 Lyapunov。';

  @override
  String get catalogApproximatePreview => '近似預覽，畫質較低';

  @override
  String get catalogApproximatePreviewShort => '近似預覽';

  @override
  String get catalogMathDetails => '公式與限制';

  @override
  String get actionClearSearch => '清除搜尋內容';

  @override
  String get catalogClearFilters => '全部清除';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 筆結果',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => '碎形檢視器';

  @override
  String get semanticFractalCanvas => '互動式碎形畫布';

  @override
  String get controlsTitle => '控制項';

  @override
  String get presetsTitle => '預設組合';

  @override
  String get batchExportTitle => '批次匯出';

  @override
  String get batchExportAllPresets => '匯出所有預設組合';

  @override
  String get batchExportPreparing => '準備中…';

  @override
  String get batchExportCancelling => '正在取消…';

  @override
  String get batchExportCancelled => '已取消';

  @override
  String get batchExportDone => '完成';

  @override
  String batchExportPartial(int exported, int total) {
    return '已匯出 $exported 項，共 $total 項';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 張影像未複製到相簿（僅儲存在應用程式資料夾中）。',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => '沒有可匯出的預設組合。';

  @override
  String get batchExportSavedTo => '儲存位置：';

  @override
  String get batchExportContactSheet => '縮圖總覽';

  @override
  String get batchExportCancel => '取消';

  @override
  String get actionClose => '關閉';

  @override
  String get actionDismiss => '關閉提示';

  @override
  String get actionCancel => '取消';

  @override
  String get actionApply => '套用';

  @override
  String get builtInPresets => '內建';

  @override
  String get userPresets => '我的預設組合';

  @override
  String get loadingPresets => '正在載入預設組合…';

  @override
  String get noUserPresets => '尚未儲存任何預設組合。';

  @override
  String get presetsLoadFailed => '無法載入預設組合。';

  @override
  String get savePreset => '儲存預設組合';

  @override
  String get presetNameHint => '預設組合名稱';

  @override
  String get presetSaved => '已儲存預設組合';

  @override
  String get presetNameRequired => '請輸入預設組合名稱。';

  @override
  String presetSaveFailed(String error) {
    return '無法儲存預設組合：$error';
  }

  @override
  String get sectionActions => '操作';

  @override
  String get sectionParameters => '參數';

  @override
  String get sectionGlow => '輝光';

  @override
  String get glowEnable => '啟用';

  @override
  String get glowStrength => '強度';

  @override
  String get glowSoftness => '柔和度';

  @override
  String get resetView => '重設視圖';

  @override
  String get resetParams => '重設參數';

  @override
  String get randomize => '隨機設定';

  @override
  String get kaleidoscopeEnable => '啟用';

  @override
  String get kaleidoscopeSectors => '扇區數';

  @override
  String get kaleidoscopeRotation => '旋轉';

  @override
  String get kaleidoscopeMirror => '鏡射';

  @override
  String get kaleidoscopeMirrorAlternate => '交替';

  @override
  String get kaleidoscopeMirrorDouble => '雙重';

  @override
  String get kaleidoscopeMirrorTriple => '三重';

  @override
  String get kaleidoscopeMirrorNone => '無';

  @override
  String get exportTitle => '匯出';

  @override
  String get exportQuickPresets => '快速預設組合';

  @override
  String get exportPresetSocial => '社群媒體';

  @override
  String get exportPresetHighQuality => '高畫質';

  @override
  String get exportPresetWeb => '網頁';

  @override
  String get exportPresetTransparent => '透明';

  @override
  String get exportFormat => '格式';

  @override
  String get exportFormatHintPng => '畫質無損，支援透明背景，最適合編輯。';

  @override
  String get exportFormatHintJpg => '檔案較小，方便分享。不支援透明背景。';

  @override
  String get exportFormatHintWebp => '尚不支援 WebP 編碼，匯出時會改用 PNG。';

  @override
  String get exportResolution => '解析度';

  @override
  String get exportWidth => '寬度';

  @override
  String get exportHeight => '高度';

  @override
  String get exportQuality => '畫質';

  @override
  String get exportAdvancedOptions => '進階選項';

  @override
  String get exportTransparentBg => '透明背景';

  @override
  String get exportTransparentBgHint => '移除背景，方便疊加影像';

  @override
  String get exportEmbedMetadata => '嵌入中繼資料';

  @override
  String get exportEmbedMetadataHint => '將碎形參數寫入影像檔';

  @override
  String get exportWatermark => '浮水印';

  @override
  String get exportWatermarkHint => '在角落加上小型 @FractalForge 標記';

  @override
  String get exportQuoteOverlay => '疊加引文';

  @override
  String get exportQuoteOverlayHint => '匯出時，文字的每個像素都會使用下方碎形的反相色。';

  @override
  String get exportQuoteOverlayPlaceholder => '輸入要放在中央的引文';

  @override
  String get textOverlayTitle => '疊加文字';

  @override
  String get textOverlaySubtitle => '在算繪出的影像上加一段簡短說明。';

  @override
  String get tooltipTextOverlayOn => '已開啟疊加文字。長按即可編輯。';

  @override
  String get tooltipTextOverlayOff => '已關閉疊加文字。輕點即可新增文字。';

  @override
  String get exportScreenResolution => '螢幕大小';

  @override
  String get exportSummary => '匯出摘要';

  @override
  String get exportNow => '立即匯出';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => '透明 PNG';

  @override
  String exportFailed(String error) {
    return '匯出失敗：$error';
  }

  @override
  String get exportSaved => '已儲存匯出的檔案';

  @override
  String get exportSavedAppFolderOnly => '僅儲存在應用程式資料夾中。';

  @override
  String get exportSavedAppFolderOnlyShareFailed => '僅儲存在應用程式資料夾中。未能開啟分享功能。';

  @override
  String get exporting => '正在匯出…';

  @override
  String get actionRetry => '重試';

  @override
  String get actionOpenSettings => '開啟設定';

  @override
  String get share => '分享';

  @override
  String get loadingShaders => '正在載入著色器…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia => 'Fibonacci 質數次 Julia';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z)，c 固定；初值 (z,w) = (p,p)。C² 有四個實座標，這個 2D 初始切片並非不變集。更新 k 次後，第一個座標的次數為 F(k+2)。金色：在次數為質數時逃逸（k=1: 2; k=2: 3; k=3: 5; k=5: 13）。藍色：在其他步驟逃逸。深色：在 N 步內未逃逸，並不表示已證明有界。洋紅色：數值計算無法判定，一律不透明。兩個模長都必須超過 R=max(2+|c|, bailout)；浮點數比較並非證明。僅有索引為質數並不足夠：F19 = 4181 = 37 × 113。質數標示一律開啟；這些固定的離散色帶不採用二次平滑處理。';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      '匯出透明的 Fibonacci PNG 需要可正常運作的 GPU 算繪器。CPU 僅能輸出 RGB。請改為匯出不透明影像，或切換至 GPU。';

  @override
  String get moduleBurningShip => '燃燒之船';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => '數牆';

  @override
  String get numberWallSource => '數列';

  @override
  String get numberWallPrime => '質數模數';

  @override
  String get numberWallColumns => '欄數';

  @override
  String get numberWallRows => '列數';

  @override
  String get numberWallOrigin => '起始欄';

  @override
  String get numberWallColorMode => '方格著色';

  @override
  String get numberWallWindows => '二元視窗';

  @override
  String get numberWallPrimeHint => '請輸入十進位數字，再按「套用」驗證是否為質數。';

  @override
  String get numberWallApplyPrime => '套用已驗證的質數';

  @override
  String get numberWallCheckingPrime => '正在精確檢驗質數…';

  @override
  String get numberWallPrimeApplied => '已套用驗證通過的質數。';

  @override
  String get numberWallPrimeUnverified => '尚未驗證，已保留原值。';

  @override
  String get numberWallPrimeInvalid => '質數無效，已保留原值。';

  @override
  String get numberWallVerifying => '正在驗證模數…';

  @override
  String get numberWallComputing => '正在精確計算有限體上的數牆…';

  @override
  String get numberWallVerificationFailed => '無法驗證數牆設定。';

  @override
  String get numberWallRetainedUnverified => '模數尚未驗證，已保留原本精確計算的數牆。';

  @override
  String get numberWallRetainedInvalid => '質數模數無效，已保留原本精確計算的數牆。';

  @override
  String get numberWallRetainedOrigin => '起始欄太小，已保留原本的數牆。';

  @override
  String get numberWallCancelled => '已取消檢查，保留原本的數牆。';

  @override
  String get numberWallContinue => '繼續檢查';

  @override
  String get numberWallExactCanvas => '精確整數場 · Canvas 顯示';

  @override
  String get numberWallExactSampler => '精確整數場 · GPU 顯示';

  @override
  String get numberWallGpuUnavailable => '無法使用 GPU 顯示，請選擇「自動」或 CPU。';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return '方格 m=$row，n=$column，p=$prime，餘數=$residue。$divisibility';
  }

  @override
  String get numberWallDivisible => '可被 p 整除';

  @override
  String get numberWallNonzero => '無法被 p 整除';

  @override
  String get numberWallForeground => '非零值顏色';

  @override
  String get numberWallZero => '零值顏色';

  @override
  String get numberWallBackground => '背景色';

  @override
  String get numberWallGrid => '格線';

  @override
  String get numberWallRandomizeModulus => '隨機選取模數（僅限已驗證的快速選項）';

  @override
  String get numberWallSeed => '隨機種子';

  @override
  String get numberWallUndo => '復原隨機設定';

  @override
  String get numberWallReplay => '重播種子';

  @override
  String get numberWallColorHex => 'RGB 十六進位值（RRGGBB）';

  @override
  String get numberWallUnsupportedTools => '精確計算的靜態數牆不支援動畫、循環播放及視覺特效。';

  @override
  String get numberWallResidues => '餘數';

  @override
  String get numberWallSignedPagoda => '帶正負號的 Pagoda 序列';

  @override
  String get numberWallRook => 'Rook 序列';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => '平方數';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => '深度縮放';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => '萬花筒';

  @override
  String get paramIterations => '迭代次數';

  @override
  String get moduleFeedbackLoop => '回饋迴路';

  @override
  String get feedbackRotation => '每格旋轉角度（°）';

  @override
  String get feedbackScale => '每格縮放比例';

  @override
  String get feedbackOffsetX => '水平偏移（相對於寬度的比例）';

  @override
  String get feedbackOffsetY => '垂直偏移（相對於高度的比例）';

  @override
  String get feedbackHue => '每格色相偏移（°）';

  @override
  String get feedbackDecay => '每格衰減量';

  @override
  String get feedbackSeed => '種子形狀';

  @override
  String get feedbackDot => '點';

  @override
  String get feedbackRing => '環';

  @override
  String get feedbackLine => '線';

  @override
  String get feedbackTunnel => '隧道';

  @override
  String get feedbackBloom => '綻放';

  @override
  String get feedbackStep => '前進一格';

  @override
  String get feedbackReset => '重設回饋';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '第 $countString 格';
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

    return '旋轉 $rotationString°，縮放比例 $scaleString，衰減量 $decayString，水平偏移 $offsetXString，垂直偏移 $offsetYString，色相偏移 $hueString°，種子形狀為「$seed」';
  }

  @override
  String get feedbackReducedMotion => '已開啟「減少動態效果」。請按「前進一格」逐格播放。';

  @override
  String get feedbackRenderFailed => '無法繪製回饋影格。請重設回饋，再試著按「前進一格」。';

  @override
  String get langtonAntRule => '轉向規則（L/R）';

  @override
  String get langtonAntInvalidRule => '請輸入 2 至 20 個字母，只能使用 L 或 R。';

  @override
  String get langtonAntComputing => '正在計算螞蟻網格…';

  @override
  String langtonAntBoundary(int steps) {
    return '已在第 $steps 步停止：到達網格邊界。';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return '目前步數：$steps';
  }

  @override
  String get paramSteps => '步數';

  @override
  String get paramBailout => '逃逸閾值';

  @override
  String get paramPower => '次方';

  @override
  String get paramColorScheme => '配色';

  @override
  String get paramFractalType => '碎形類型';

  @override
  String get paramJuliaCReal => 'Julia C（實部）';

  @override
  String get paramJuliaCImag => 'Julia C（虛部）';

  @override
  String get paramPhoenixCReal => 'Phoenix C（實部）';

  @override
  String get paramPhoenixCImag => 'Phoenix C（虛部）';

  @override
  String get paramPhoenixP => 'Phoenix P（記憶）';

  @override
  String get paramOpacity => '不透明度';

  @override
  String get paramLockOverlay => '鎖定疊圖';

  @override
  String get paramTransparentBg => '透明背景';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => '雕塑';

  @override
  String get colorFire => '火焰';

  @override
  String get colorOcean => '海洋';

  @override
  String get colorPsychedelic => '迷幻';

  @override
  String get colorGrayscale => '灰階';

  @override
  String get colorPhoenix => 'Phoenix 配色';

  @override
  String get fractalTypeMandelbulb => 'Mandelbulb';

  @override
  String get fractalTypeMandelbox => 'Mandelbox';

  @override
  String get fractalTypeJulia => 'Julia';

  @override
  String get fractalTypeSierpinski => 'Sierpiński';

  @override
  String get tooltipOpenControls => '控制項';

  @override
  String get tooltipOpenPresets => '預設組合';

  @override
  String get tooltipExport => '匯出';

  @override
  String get viewerActionsMenu => '檢視器操作';

  @override
  String get tooltipWallpaper => '設為桌布';

  @override
  String get tooltipResetViewWithParams => '重設視圖。長按可重設參數';

  @override
  String get tooltipIncreaseIterationsWithDecrease => '增加迭代次數。長按可減少';

  @override
  String get tooltipColorSchemeWithPalette => '配色。長按可開啟色盤';

  @override
  String get tooltipRandomizeParamsWithControls => '隨機設定參數。長按可開啟控制項';

  @override
  String get tooltipRandomizePaletteWithSettings => '隨機選取色盤。長按可開啟色盤設定';

  @override
  String get tooltipQuickSaveWithOptions => '儲存影像。長按可開啟儲存與分享選項';

  @override
  String get tooltipKaleidoscopeOn => '萬花筒已開啟';

  @override
  String get tooltipKaleidoscopeOff => '萬花筒已關閉';

  @override
  String get tooltipCameraLooper => '相機循環播放';

  @override
  String get tooltipPlayLooper => '播放相機循環動畫';

  @override
  String get tooltipPauseLooper => '暫停相機循環動畫';

  @override
  String get tooltipFourierOn => 'Fourier 視圖已開啟';

  @override
  String get tooltipFourierOff => 'Fourier 視圖已關閉';

  @override
  String get fourierOptionsDescription => '從空間域和頻率域檢視目前的碎形。';

  @override
  String get fourierSettingsTitle => 'Fourier 視圖';

  @override
  String get fourierDisplay => '顯示';

  @override
  String get fourierSplit => '分割畫面';

  @override
  String get fourierSpectrum => '頻譜';

  @override
  String get fourierResolution => '解析度';

  @override
  String get fourierResolutionAuto => '自動';

  @override
  String get fourierWindowHann => '對算繪影像套用 Hann 窗函數';

  @override
  String get fourierRemoveDc => '移除平均值（DC）';

  @override
  String get fourierOpenLab => '開啟碎形不確定性實驗室';

  @override
  String get fourierSpatialUnitsNote => '空間頻率的單位是每個視窗內的週期數，而非赫茲。';

  @override
  String get fourierFiniteDisclaimer => '這是有限範圍的數值實驗，並非數學證明。';

  @override
  String get fourierRequiresApp => '必須安裝應用程式才能進行 Fourier 分析。';

  @override
  String get fourierUnavailable => '無法啟動 Fourier 分析。';

  @override
  String get fourierUpdatingSpectrum => '正在更新頻譜…';

  @override
  String get fourierFrameUnavailable => '無法取得此影格的頻譜';

  @override
  String get fourierFrameUnavailableRetained => '無法取得目前影格的頻譜。現正顯示上次可用的結果。';

  @override
  String get fourierSpectrumSemantic => 'Fourier 頻譜';

  @override
  String get fourierLowPower => '低頻功率';

  @override
  String get fourierMidPower => '中頻功率';

  @override
  String get fourierHighPower => '高頻功率';

  @override
  String get fourierDominantVariation => 'Fourier 能量主軸';

  @override
  String get fourierNoStrongDirectionalAxis => '未偵測到明顯的方向軸';

  @override
  String get fourierOrientationHorizontal => '水平';

  @override
  String get fourierOrientationVertical => '垂直';

  @override
  String get fourierOrientationDiagonal => '斜向';

  @override
  String get fourierDegrees => '度';

  @override
  String get fourierAt => '位於';

  @override
  String get fourierPercent => '百分比';

  @override
  String get fourierEntropy => '頻譜熵';

  @override
  String get fourierFlatness => '頻譜平坦度';

  @override
  String get fourierAnisotropy => '異向性';

  @override
  String get fourierFlux => '頻譜通量';

  @override
  String get fourierViewportAnalysis => '針對目前視窗的基礎場進行有限範圍的數值分析。';

  @override
  String get fourierBaseFieldNote => '分析時會重現畫面算繪器實際使用的基礎場，不含流體、變形、慶祝特效和介面疊圖。';

  @override
  String get compareDivider => '比較分隔線';

  @override
  String get fourierSpatialPane => '算繪出的空間基礎場';

  @override
  String get fourierSpectrumPane => '取樣的 Fourier 振幅';

  @override
  String get uncertaintyLabTitle => '碎形不確定性實驗室';

  @override
  String get uncertaintyLabIntro =>
      '估算有限訊號能在所選的空間遮罩與 Fourier 遮罩中同時維持多高的集中度。頻譜座標代表有限網格上的頻率，並非以赫茲表示的聲音頻率。';

  @override
  String get uncertaintyExperiment => '實驗';

  @override
  String get uncertaintyProductDust => '三等分去中段的乘積塵集';

  @override
  String get uncertaintySierpinski => 'Sierpiński 地毯';

  @override
  String get uncertaintyOrthogonalLines => '一對正交直線';

  @override
  String get uncertaintyLineObstruction => '已知的正交直線障礙';

  @override
  String get uncertaintyLineObstructionExplanation =>
      '僅有球孔隙性，並不能排除頻率空間中暢通無阻的直線通道。Cohen 的高維定理假設在相關的各個尺度上，物理空間具有球孔隙性，頻率空間則具有直線孔隙性。';

  @override
  String get uncertaintyRecursionDepth => '遞迴深度';

  @override
  String get uncertaintyBaseGrid => '三進位網格';

  @override
  String get uncertaintySpatialMask => '空間遮罩 X';

  @override
  String get uncertaintyFourierMask => 'Fourier 遮罩 Y';

  @override
  String get uncertaintyOccupiedCells => '已佔用格數';

  @override
  String get uncertaintyTotalCells => '總格數';

  @override
  String get uncertaintyEstimating => '正在估算…';

  @override
  String get uncertaintyRun => '執行有限範圍實驗';

  @override
  String get uncertaintyUnavailable => '無法進行實驗';

  @override
  String get uncertaintyEstimatedNorm => '受限 Fourier 變換範數估計值';

  @override
  String get uncertaintyRetainedEnergy => '最大保留能量估計值';

  @override
  String get uncertaintyWorstLeakage => '最小洩漏量估計值';

  @override
  String get uncertaintyHilbertSchmidt => 'Hilbert–Schmidt 界限';

  @override
  String get uncertaintyConvergenceResidual => '收斂殘差';

  @override
  String get uncertaintyAfterIterations => '迭代後';

  @override
  String get uncertaintyConverged => '已收斂';

  @override
  String get uncertaintyNotConverged => '尚未收斂';

  @override
  String get uncertaintyFiniteEstimate => '有限範圍的經驗估計值。';

  @override
  String get shareToSocialTargets => '分享到 X／Reddit';

  @override
  String get tooltipShareImage => '分享影像';

  @override
  String get wallpaperTitle => '桌布';

  @override
  String get wallpaperAndroidNote => '以裝置的原生解析度匯出並設為桌布。';

  @override
  String get wallpaperIosNote => 'iOS 不允許應用程式直接設定桌布。影像會儲存到「照片」，你可以從那裡設為桌布。';

  @override
  String get wallpaperTarget => '套用位置';

  @override
  String get wallpaperTargetHome => '主畫面';

  @override
  String get wallpaperTargetLock => '鎖定畫面';

  @override
  String get wallpaperTargetBoth => '兩者';

  @override
  String get wallpaperPresets => '預設組合';

  @override
  String get wallpaperPresetPlain => '原圖';

  @override
  String get wallpaperPresetHome => '適合主畫面';

  @override
  String get wallpaperPresetLock => '適合鎖定畫面';

  @override
  String get wallpaperSaveCopy => '儲存副本';

  @override
  String get wallpaperSaveCopySubtitle => '同時在相簿中儲存一份副本。';

  @override
  String get wallpaperApply => '套用';

  @override
  String get wallpaperApplied => '桌布已備妥';

  @override
  String get wallpaperSavedToPhotos => '已儲存到「照片」';

  @override
  String get wallpaperFailed => '無法套用桌布';

  @override
  String get wallpaperAppliedCopyFailed => '桌布已備妥，但無法儲存副本';

  @override
  String get wallpaperCopySavedAppFolderOnly => '副本僅儲存在應用程式資料夾中。';

  @override
  String wallpaperFailedWithError(String error) {
    return '無法套用桌布：$error';
  }

  @override
  String get presetDefault => '預設';

  @override
  String get presetClassic => '經典';

  @override
  String get presetSoftGlow => '柔光';

  @override
  String get presetPsychedelic => '迷幻';

  @override
  String get presetDeepBloom => '濃郁光暈';

  @override
  String get tooltipExpand => '展開';

  @override
  String get tooltipCollapse => '收合';

  @override
  String get tooltipPreviousParameter => '上一個參數';

  @override
  String get tooltipNextParameter => '下一個參數';

  @override
  String get errorOverlayNotReady => '疊圖尚未就緒';

  @override
  String get errorCameraNotReady => '相機尚未就緒';

  @override
  String get shaderLoadFailed => '無法載入著色器';

  @override
  String get contextMenuResetView => '重設視圖';

  @override
  String get contextMenuOpenControls => '開啟控制項';

  @override
  String get contextMenuOpenPresets => '開啟預設組合';

  @override
  String get contextMenuRandomize => '隨機設定';

  @override
  String get contextMenuExport => '匯出';

  @override
  String get gestureDoubleTapReset => '已重設視圖';

  @override
  String get exportActionSaveImage => '儲存影像';

  @override
  String get exportActionSaveAndShare => '儲存並分享';

  @override
  String get exportSaveLocationHint => '儲存到 Pictures/FractalForge。不會要求儲存空間存取權。';

  @override
  String exportSaveFolderHint(String path) {
    return '儲存到 $path';
  }

  @override
  String get exportChooseFolderHint => '儲存時請選擇或確認資料夾。';

  @override
  String get exportFormatFallbackPng => '改用 PNG';

  @override
  String get exportSavedShareFailed => '已儲存匯出的檔案，但未能開啟分享功能。請試著從「照片」分享已儲存的影像。';

  @override
  String get accessibilityTitle => '輔助使用';

  @override
  String get accessibilityHighContrast => '高對比';

  @override
  String get accessibilityHighContrastHint => '使用對比度最高的鮮明色彩';

  @override
  String get accessibilityReducedMotion => '減少動態效果';

  @override
  String get accessibilityReducedMotionHint => '盡量減少動畫和轉場效果';

  @override
  String get accessibilityLargeTargets => '加大觸控區域';

  @override
  String get accessibilityLargeTargetsHint => '放大可互動的元件';

  @override
  String get accessibilityZoomButtons => '縮放按鈕';

  @override
  String get accessibilityZoomButtonsHint => '在碎形檢視器中顯示放大和縮小按鈕';

  @override
  String get accessibilityZoomSizeComparison => '縮放尺寸比較';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      '假設初始視圖寬一公尺，將 2D 視圖與熟悉的物體大小相比。';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return '放大倍率約為 10 的 $exponent 次方。';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': '一公尺',
      'tenCentimetres': '尺上的十公分',
      'centimetre': '尺上的一公分',
      'millimetre': '尺上相鄰毫米刻度的間距',
      'hair': '一根頭髮的寬度',
      'redBloodCell': '一個紅血球的寬度',
      'bacterium': '一個細菌的寬度',
      'influenzaVirus': '一個流感病毒的寬度',
      'antibody': '一個抗體的寬度',
      'glucoseMolecule': '一個葡萄糖分子的寬度',
      'hydrogenAtom': '一個氫原子的寬度',
      'tenthOfAtom': '氫原子寬度的十分之一',
      'other': '氫原子寬度的百分之一',
    });
    return '假設初始視圖寬 1 公尺，目前視圖的寬度約為$_temp0。';
  }

  @override
  String get accessibilityScreenReaderActive => '螢幕閱讀器使用中';

  @override
  String get accessibilitySystemReducedMotion => '系統已啟用「減少動態效果」';

  @override
  String get accessibilitySystemHighContrast => '系統已啟用「高對比」';

  @override
  String get soundEffectsTitle => '音效';

  @override
  String get soundEffectsEnabled => '介面音效';

  @override
  String get soundEffectsEnabledHint => '輕點按鈕和切換畫面時播放輕柔音效';

  @override
  String get soundEffectsVolume => '音量';

  @override
  String get semanticFractalViewer => '互動式碎形檢視器。雙指開合可縮放，拖曳可平移。';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return '$dimension 碎形：$name';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return '$dimension 碎形：$name，位於「從這裡開始」';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return '「$label」滑桿。目前值：$value。最小值：$min，最大值：$max';
  }

  @override
  String get semanticNavExplore => '探索分頁。瀏覽碎形目錄。';

  @override
  String get semanticBackButton => '返回上一個畫面';

  @override
  String get semanticCloseButton => '關閉此對話框';

  @override
  String get semanticSearchField => '依名稱搜尋碎形';

  @override
  String get semanticExportButton => '將目前的碎形匯出為影像';

  @override
  String get semanticControlsButton => '開啟碎形參數控制項';

  @override
  String get semanticPresetsButton => '開啟已儲存的預設組合';

  @override
  String get semanticRandomizeButton => '隨機設定所有碎形參數';

  @override
  String get semanticResetViewButton => '將視圖重設至預設位置';

  @override
  String get semanticResetParamsButton => '將所有參數重設為預設值';

  @override
  String semanticZoomLevel(Object percent) {
    return '縮放比例：百分之 $percent';
  }

  @override
  String get semanticLoadingShaders => '正在載入碎形著色器，請稍候';

  @override
  String semanticExportProgress(Object percent) {
    return '正在匯出影像，已完成百分之 $percent';
  }

  @override
  String announceFractalLoaded(Object name) {
    return '已載入碎形「$name」';
  }

  @override
  String announcePresetApplied(Object name) {
    return '已套用預設組合「$name」';
  }

  @override
  String get announceExportComplete => '匯出完成';

  @override
  String get announceViewReset => '視圖已重設為預設狀態';

  @override
  String get announceParamsRandomized => '已隨機設定參數';

  @override
  String get semanticSplashScreen => 'Fractal Forge 啟動畫面';

  @override
  String get splashTagline => '探索無窮的數學圖樣';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return '入門導覽進度，第 $step 步，共 $total 步';
  }

  @override
  String get tooltipExitFullscreen => '結束全螢幕檢視';

  @override
  String get announceEnteredFullscreen => '已進入全螢幕檢視';

  @override
  String get announceExitedFullscreen => '已結束全螢幕檢視';

  @override
  String get shareViewLinkTitle => '分享視圖連結';

  @override
  String get shareViewLinkDescription =>
      '傳送互動式視圖，讓其他人也能開啟並探索。如要分享影像，請使用「匯出影像」。';

  @override
  String get shareViewLinkCopy => '複製連結';

  @override
  String get shareViewLinkShare => '分享連結';

  @override
  String shareViewLinkFailed(String action, String error) {
    return '$action失敗：$error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => '無法預覽';

  @override
  String get shareFullLinkShow => '顯示完整連結';

  @override
  String get shareFullLinkHide => '隱藏完整連結';

  @override
  String get shareTitle => '分享碎形';

  @override
  String shareSubtitle(Object fractalName) {
    return '來看看我創作的 $fractalName 碎形！';
  }

  @override
  String get tooltipShare => '分享';

  @override
  String get shareExportTitle => '分享與匯出';

  @override
  String get shareLinkAction => '複製視圖連結';

  @override
  String get actionCopy => '複製';

  @override
  String get actionShare => '分享';

  @override
  String get linkCopied => '已將連結複製到剪貼簿';

  @override
  String shareMessage(Object fractalName, Object link) {
    return '來看看這個 $fractalName 碎形！$link';
  }

  @override
  String shareSubject(Object fractalName) {
    return '$fractalName 碎形 - Flutter Fractals';
  }

  @override
  String get videoExportTitle => '匯出影片';

  @override
  String get videoPresetQuickGif => '快速 GIF';

  @override
  String get videoPresetSocial => '社群媒體';

  @override
  String get videoPresetHighQuality => '高畫質';

  @override
  String get videoPresetLoop => '循環 GIF';

  @override
  String get videoTabAnimation => '動畫';

  @override
  String get videoTabQuality => '畫質';

  @override
  String get videoTabAdvanced => '進階';

  @override
  String get videoAnimationType => '動畫類型';

  @override
  String get videoDuration => '持續時間';

  @override
  String get videoFrames => '影格';

  @override
  String get videoZoomFactor => '縮放倍率';

  @override
  String get videoEasing => '緩動';

  @override
  String get videoParameterSweep => '參數掃描';

  @override
  String get videoSelectParameter => '選擇參數';

  @override
  String get videoSweepStart => '起始值';

  @override
  String get videoSweepEnd => '結束值';

  @override
  String get videoPingPong => '來回播放';

  @override
  String get videoPingPongHint => '反向播放動畫，回到起始值';

  @override
  String get videoFormat => '格式';

  @override
  String get videoResolution => '解析度';

  @override
  String get videoFrameRate => '影格率';

  @override
  String get videoQualityPreset => '畫質';

  @override
  String get videoLoop => '循環播放';

  @override
  String get videoLoopHint => '持續重播動畫';

  @override
  String get videoWatermark => '加入浮水印';

  @override
  String get videoWatermarkHint => '加上「Flutter Fractals」品牌標記';

  @override
  String get videoEstimatedOutput => '預估輸出';

  @override
  String get videoTotalFrames => '總影格數';

  @override
  String get videoEstimatedSize => '預估檔案大小';

  @override
  String get videoExportNow => '匯出影片';

  @override
  String get videoExporting => '正在匯出影片…';

  @override
  String videoExportProgress(Object current, Object total) {
    return '正在算繪第 $current 格，共 $total 格';
  }

  @override
  String get videoExportComplete => '影片已成功匯出';

  @override
  String videoExportFailed(String error) {
    return '影片匯出失敗：$error';
  }

  @override
  String get tooltipExportVideo => '匯出影片';

  @override
  String get tooltipOpenHistory => '歷史紀錄';

  @override
  String get autoPilotAlignmentLabel => '自動導航已暫停。請將縮放目標對準中央十字線。';

  @override
  String get autoExploreTitle => '自動探索';

  @override
  String get autoExploreSubtitle => '自動尋找有趣的區域';

  @override
  String get autoExplorePausedUserCorrection => '調整視圖時，自動導航會暫停。';

  @override
  String get autoExploreZoomOnlyDescription =>
      '自動探索會在 2D 碎形中平移到細節豐富之處。在 3D 中則只會縮放。';

  @override
  String get autoExploreMiniCopyTitle => '深入迷你副本';

  @override
  String get autoExploreMiniCopyUnavailable =>
      '無法規劃深入迷你副本的路徑。請縮小後重試，或關閉「深入迷你副本」。';

  @override
  String get autoExploreContinueTitle => '繼續探索下一個碎形';

  @override
  String get autoExploreContinueSubtitle => '每次深入探索後，隨機挑選一個碎形繼續探索。';

  @override
  String get autoExploreTourLength => '導覽長度';

  @override
  String get autoExploreEndlessTour => '無限';

  @override
  String get autoExploreTourFinished => '導覽結束';

  @override
  String get autoExploreContinueTour => '繼續';

  @override
  String get actionResume => '繼續';

  @override
  String get tooltipStartExplore => '開始自動探索';

  @override
  String get tooltipPauseExplore => '暫停自動探索';

  @override
  String get statusIdle => '準備好探索了';

  @override
  String get statusPaused => '已暫停';

  @override
  String get statusExploring => '探索中…';

  @override
  String get speedLabel => '速度';

  @override
  String get speedSlow => '慢';

  @override
  String get speedFast => '快';

  @override
  String get actionPlay => '播放';

  @override
  String get actionPause => '暫停';

  @override
  String get actionStop => '停止';

  @override
  String get historyTitle => '歷史紀錄';

  @override
  String historyPosition(Object current, Object total) {
    return '第 $current 筆，共 $total 筆';
  }

  @override
  String get historyGoBack => '返回';

  @override
  String get historyGoForward => '前進';

  @override
  String get historyTabHistory => '歷史紀錄';

  @override
  String get historyTabFavorites => '我的最愛';

  @override
  String get historyEmptyTitle => '尚無歷史紀錄';

  @override
  String get historyEmptySubtitle => '開始探索碎形，就能在這裡查看歷史紀錄';

  @override
  String get favoritesEmptyTitle => '「我的最愛」還是空的';

  @override
  String get favoritesEmptySubtitle => '儲存喜愛的視圖，方便快速開啟';

  @override
  String get saveFavoriteTitle => '儲存到我的最愛';

  @override
  String get favoritePlaceholder => '輸入此視圖的名稱';

  @override
  String get buttonCancel => '取消';

  @override
  String get buttonSave => '儲存';

  @override
  String get renameFavoriteTitle => '重新命名我的最愛項目';

  @override
  String get deleteFavoriteTitle => '刪除我的最愛項目';

  @override
  String deleteFavoriteMessage(Object name) {
    return '要刪除「$name」嗎？此動作無法復原。';
  }

  @override
  String get buttonDelete => '刪除';

  @override
  String get alreadyFavorite => '已儲存過';

  @override
  String get saveAsFavorite => '存入我的最愛';

  @override
  String get disable3dMessage => '此裝置已停用 3D 碎形。\n（載入 Mandelbulb 著色器時會停滯。）';

  @override
  String get deepZoomCpuFallback => '深度縮放，輕點可改用 CPU 精密運算';

  @override
  String get rendererAuto => '偏好的算繪器：自動';

  @override
  String get rendererCpu => '偏好的算繪器：僅限 CPU';

  @override
  String get rendererGpu => '偏好的算繪器：僅限 GPU（偵錯）';

  @override
  String get tooltipGpuDebug => 'GPU 偵錯報告';

  @override
  String get tooltipRandomFractal => '隨機碎形';

  @override
  String get deletePresetTitle => '刪除預設組合';

  @override
  String deletePresetMessage(Object name) {
    return '要刪除「$name」嗎？此動作無法復原。';
  }

  @override
  String get presetDeleted => '已刪除預設組合';

  @override
  String get presetDeleteFailed => '無法刪除預設組合';

  @override
  String get renamePresetTitle => '重新命名預設組合';

  @override
  String get renamePresetHint => '預設組合新名稱';

  @override
  String get presetRenamed => '已重新命名預設組合';

  @override
  String get presetRenameFailed => '無法重新命名預設組合';

  @override
  String get tooltipDeletePreset => '刪除預設組合';

  @override
  String get tooltipRenamePreset => '重新命名預設組合';

  @override
  String get quickActionSaveLocation => '儲存位置';

  @override
  String get quickActionOpenPresets => '開啟預設組合';

  @override
  String get quickActionRandomFractal => '隨機碎形';

  @override
  String get quickActionBackInHistory => '回到上一筆視圖紀錄';

  @override
  String get quickActionForwardInHistory => '前往下一筆視圖紀錄';

  @override
  String get quickActionRendererMode => '算繪器模式';

  @override
  String get quickActionViewLogs => '查看記錄檔';

  @override
  String get quickActionGpuDebugReport => 'GPU 偵錯報告';

  @override
  String get debugReportOpenShaderLab => '開啟著色器實驗室';

  @override
  String get debugReportCopyJson => '複製 JSON';

  @override
  String get rendererBackendTitle => '算繪後端';

  @override
  String get rendererBackendSubtitle => '選擇算繪碎形的方式。建議使用「自動」。';

  @override
  String get rendererBackendAuto => '自動';

  @override
  String get rendererBackendAutoSubtitle => 'GPU 正常時使用 GPU，必要時改用 CPU。';

  @override
  String get rendererBackendCpuOnly => '僅限 CPU（穩定）';

  @override
  String get rendererBackendCpuOnlySubtitle => '一律使用穩定的 CPU 算繪器。';

  @override
  String get rendererBackendGpuOnly => '僅限 GPU（偵錯）';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      '一律嘗試使用 GPU 算繪。部分裝置可能出現黑畫面或異常影像。';

  @override
  String get cpuFallbackTryGpu => '試用 GPU';

  @override
  String get cpuFallbackReport => '回報';

  @override
  String get cpuFallbackBannerMessage => '已改用 CPU 算繪（GPU 輸出看起來一片漆黑）。';

  @override
  String get looperTitle => '相機循環播放';

  @override
  String get looperKeyframeLoop => 'A/B 循環';

  @override
  String get looperSeamlessZoom => '無縫縮放';

  @override
  String get looperSuggestMiniCopy => '將迷你副本設為 B';

  @override
  String get looperMiniCopyUnavailable => '找不到更深處的迷你副本。請手動設定 B，或將 A 的視野放寬後重試。';

  @override
  String get looperSeamlessDeeperB => '請再放大一些，然後重新設定 B。';

  @override
  String get looperSeamlessUnsupported => '無縫縮放需要以著色器算繪的 2D 視圖。此視圖請使用 A/B 循環。';

  @override
  String get looperCrossfade => '接縫交叉淡化';

  @override
  String get looperCloseMatch => '高度相符';

  @override
  String get looperPartialMatch => '部分相符';

  @override
  String get looperPoorMatch => '相似度低';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match。平均灰階差為 $differenceString，最大值為 255。';
  }

  @override
  String get looperSimilarityPending => '正在比對…';

  @override
  String get looperSimilarityUnavailable => '無法估算相似度。';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · 無限循環';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      '此縮放倍率需要 CPU 算繪器。請選擇放大倍率較低的關鍵影格，或使用 A/B 循環。';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle => '儲存相機與參數的關鍵影格，再預覽或匯出循環 GIF。最長 15 秒。';

  @override
  String get looperSetStartHint => '移至起始視圖，再設定 A。';

  @override
  String get looperSetEndHint => '移至下一個視圖，再設定 B。';

  @override
  String get looperIdenticalKeyframes => '所有關鍵影格都相同。請移動視圖或變更參數，再重新設定 B。';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已備妥 $count 個關鍵影格',
    );
    return '$_temp0。可以預覽或匯出循環動畫。';
  }

  @override
  String get looperSetA => '設定 A';

  @override
  String get looperSetB => '設定 B';

  @override
  String looperRandomizePoint(Object label) {
    return '隨機設定 $label';
  }

  @override
  String looperPointRandomized(Object label) {
    return '已隨機設定相機位置 $label。預覽已停止。';
  }

  @override
  String looperPointUnchanged(Object label) {
    return '相機位置 $label 未變更：無法使用、位置無效或已達界限。';
  }

  @override
  String get looperAddRandomPoint => '新增隨機位置';

  @override
  String get looperRandomUnavailableTrajectory => '啟用軌跡設定時，無法隨機選取相機位置。';

  @override
  String looperUpdatePoint(Object label) {
    return '更新 $label';
  }

  @override
  String looperAddPoint(Object label) {
    return '新增 $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return '移除關鍵影格 $label';
  }

  @override
  String get looperDuration => '持續時間';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds 秒／最長 15 秒';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds 秒';
  }

  @override
  String get looperPreview => '預覽';

  @override
  String get looperStop => '停止';

  @override
  String get looperExportGif => '匯出 GIF';

  @override
  String get looperShareLoopTooLarge => '循環動畫太大，無法放入連結。';

  @override
  String get looperExportSuccess => '已匯出循環 GIF';

  @override
  String looperExportFailed(String error) {
    return '循環 GIF 匯出失敗：$error';
  }

  @override
  String get looperExportSavedShareFailed => '已儲存循環 GIF，但未能開啟分享功能。請手動分享已儲存的檔案。';

  @override
  String get shaderErrorTryAgain => '再試一次';

  @override
  String get shaderErrorGoBack => '返回';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return '記錄檔（$filtered/$total）';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 筆',
    );
    return '匯出記錄檔（$_temp0）';
  }

  @override
  String get logCopyText => '複製文字';

  @override
  String get logShareText => '分享文字';

  @override
  String get logShareJson => '分享 JSON';

  @override
  String get logCopied => '已將記錄複製到剪貼簿';

  @override
  String logShareFailed(String error) {
    return '分享失敗：$error';
  }

  @override
  String get logFilterTooltip => '篩選層級';

  @override
  String get logFilterAll => '全部';

  @override
  String get logFilterDebug => '偵錯以上';

  @override
  String get logFilterInfo => '資訊以上';

  @override
  String get logFilterWarn => '警告以上';

  @override
  String get logFilterError => '錯誤';

  @override
  String get logNoEntries => '沒有記錄';

  @override
  String get logTooltipExport => '匯出';

  @override
  String get logTooltipClear => '清除';

  @override
  String get exportSimpleModeHint => '簡易模式：選擇快速預設組合，再輕點「儲存影像」或「儲存並分享」。';

  @override
  String get exportCustomizeModeHint => '已啟用自訂模式，顯示所有匯出控制項。';

  @override
  String get exportButtonSimple => '簡易';

  @override
  String get exportButtonCustomize => '自訂';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy => '請完成目前的操作，再重新開啟連結。';

  @override
  String get homeLinkRenderUnconfirmed => '上一個檢視器尚未完成算繪，因此未開啟連結。';

  @override
  String get homeOpenLinkAnyway => '仍要開啟連結';

  @override
  String homeUnknownFractalType(Object type) {
    return '未知的碎形類型：$type';
  }

  @override
  String get homeFractalCountBadge => '1113 個碎形';

  @override
  String get catalogAllFractals => '所有碎形';

  @override
  String get catalogCategoriesScrollForward => '更多類別';

  @override
  String get catalogCategoriesScrollBack => '之前的類別';

  @override
  String get catalogFilterAll => '全部';

  @override
  String get catalogFilterSortOrder => '排序方式';

  @override
  String get catalogSortByCategory => '依類別';

  @override
  String get catalogSortAlphabetical => '依字母順序 A-Z';

  @override
  String get catalogSortAlphabeticalShort => 'A-Z';

  @override
  String get catalogSwitchToList => '切換至清單檢視';

  @override
  String get catalogSwitchToMiniatures => '切換至縮圖檢視';

  @override
  String get catalogSwitchToGrid => '切換至格狀檢視';

  @override
  String get catalogListView => '清單檢視';

  @override
  String get catalogGridView => '格狀檢視';

  @override
  String get catalogFeatured => '精選';

  @override
  String get catalogFilterCategories => '類別';

  @override
  String get catalogResults => '結果';

  @override
  String get catalogCategories => '類別';

  @override
  String get actionClearFilters => '清除篩選條件';

  @override
  String get historyCurrentLocation => '目前位置';

  @override
  String get historySaveAsFavorite => '存入我的最愛';

  @override
  String get historyUnnamed => '未命名';

  @override
  String get historyRename => '重新命名';

  @override
  String get historyDelete => '刪除';

  @override
  String get navBack => '返回';

  @override
  String get navDockZoomOutTooltip => '縮小';

  @override
  String get navDockZoomInTooltip => '放大';

  @override
  String get viewerSecondaryActionHint => '長按或按 Shift+Enter 可開啟次要操作。';

  @override
  String get viewerSecondaryActionTouchHint => '長按可開啟次要操作。';

  @override
  String get viewerRandomizeShape => '隨機設定形狀';

  @override
  String get viewerRandomizeColors => '隨機設定顏色';

  @override
  String get viewerRandomizeHint => '輕點可隨機設定，長按可編輯。';

  @override
  String get viewerDismissRandomHint => '關閉提示';

  @override
  String get tooltipFullscreen => '全螢幕檢視';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return '可在 $min 到 $max 之間調整';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個碎形',
      one: '1 個碎形',
    );
    return '「$name」區段，$_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個碎形',
    );
    return '「$label」篩選條件，$_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return '「$title」控制區';
  }

  @override
  String get tooltipReportFractal => '回報碎形問題';

  @override
  String get randomOptionsTitle => '隨機選項';

  @override
  String get randomOptionsSubtitle => '隨機變換碎形、參數或顏色，並選擇適用類別。';

  @override
  String get randomCategoriesTitle => '隨機選取的類別';

  @override
  String get randomCategoriesSubtitle => '選擇可供隨機抽選的碎形類別。';

  @override
  String get randomCategoriesAll => '所有類別';

  @override
  String get randomCategoriesRequired => '請至少保留一個已選類別。';

  @override
  String get randomOptionsCatalogDescription => '切換至目錄中的另一個項目。';

  @override
  String get randomOptionsParamsDescription => '保留目前的碎形，隨機設定控制項。';

  @override
  String get randomOptionsColors => '隨機顏色';

  @override
  String get randomOptionsColorsDescription => '保留目前的碎形，另選一個色盤。';

  @override
  String get exportOptionsSubtitleWithWallpaper => '儲存、分享目前算繪的影像，或調整大小以配合裝置。';

  @override
  String get exportOptionsSubtitle => '儲存或分享目前算繪的影像。';

  @override
  String get exportOptionsExportDescription => '選擇解析度與透明背景選項。';

  @override
  String get exportOptionsLinkDescription => '複製可重現此視圖的連結。';

  @override
  String get exportOptionsImageDescription => '算繪影像並傳送至已安裝的應用程式。';

  @override
  String get exportOptionsWallpaperDescription => '將此視圖設為主畫面或鎖定畫面的桌布。';

  @override
  String get kaleidoscopeOptionsTitle => '萬花筒分區';

  @override
  String get kaleidoscopeOptionsSubtitle => '選擇此視圖的對稱階數與鏡射方式。';

  @override
  String get kaleidoscopeWedgeCount => '扇區數';

  @override
  String get kaleidoscopeMirrorWedges => '鏡射扇區';

  @override
  String get kaleidoscopeMirrorWedgesDescription => '逐一鏡射各扇區，讓徑向對稱更鮮明。';

  @override
  String get hudPalette => '色盤';

  @override
  String get hudKaleidoscope => '萬花筒';

  @override
  String get hudRotation => '旋轉';

  @override
  String get hudResetViewLabel => '重設視圖';

  @override
  String get hudResetParamsLabel => '重設參數';

  @override
  String get hudRandomizeTooltip => '隨機設定參數';

  @override
  String get hudSemanticKaleidoscopeSectors => '萬花筒扇區數';

  @override
  String get hudSemanticKaleidoscopeRotation => '萬花筒旋轉角度';

  @override
  String get paletteChoicesUnavailable => '此碎形沒有可選的色盤。';

  @override
  String get paletteOffset => '偏移量';

  @override
  String get settingsAccessibilitySubtitle => '高對比、減少動態效果、加大觸控區域';

  @override
  String get settingsControlsSubtitle => '調整觸控手勢與檢視器工具';

  @override
  String get controlsDragSensitivity => '拖曳靈敏度';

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
  String get controlsDoubleTapZoom => '點兩下縮放';

  @override
  String get controlsViewerToolbar => '檢視器工具列';

  @override
  String get controlsRestoreToolbar => '還原工具列';

  @override
  String get controlsRestoreToolbarConfirm => '要依照原始順序顯示全部六項工具嗎？';

  @override
  String controlsMoveToolUp(String tool) {
    return '將「$tool」上移';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return '將「$tool」下移';
  }

  @override
  String get settingsPaletteSubtitle => '自訂色盤';

  @override
  String get settingsFormulaLab => '公式實驗室';

  @override
  String get settingsFormulaLabSubtitle => '撰寫及預覽自訂 FRM 公式';

  @override
  String get settingsDebugMode => '偵錯模式';

  @override
  String get settingsDebugModeSubtitle => '在檢視器中顯示「回報碎形問題」按鈕';

  @override
  String get ambientSound => '環境音';

  @override
  String get ambientSoundVolume => '環境音音量';

  @override
  String ambientSoundVolumePercent(int percent) {
    return '環境音音量：$percent%';
  }

  @override
  String get ambientSoundUnavailable => '無法播放環境音。請重新開啟以重試。';

  @override
  String get settingsExplorationReminder => '探索時間提醒';

  @override
  String get settingsExplorationReminderInterval => '提醒間隔';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '你已探索了 $_temp0。';
  }

  @override
  String get settingsAbout => '關於';

  @override
  String settingsVersion(Object version) {
    return '版本 $version';
  }

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsThemeDarkDescription => '深灰色背景的宇宙紫主題';

  @override
  String get settingsThemeOled => 'OLED 純黑';

  @override
  String get settingsThemeOledDescription => '適合 OLED 螢幕的純黑背景';

  @override
  String get settingsThemeHighContrast => '高對比';

  @override
  String get settingsThemeHighContrastDescription => '將對比度調至最高，方便辨識';

  @override
  String get exportResolutionScreen => '螢幕';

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
  String get exportResolutionInstagramStory => 'Instagram 限時動態（1080×1920）';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => '自訂';

  @override
  String get settingsColorTheme => '色彩主題';

  @override
  String get settingsColorThemeSubtitle => '選擇對比度與介面風格。';

  @override
  String get settingsAboutBlurb => '透過 GPU 加速、深度縮放與即時算繪，探索正式版收錄的 1113 個碎形。';

  @override
  String get settingsSourceCode => '原始碼';

  @override
  String get settingsSourceCodeSubtitle => '在 GitHub 上查看 Fractal Forge';

  @override
  String get settingsSourceCodeOpenFailed => '無法開啟原始碼。';

  @override
  String get settingsLicencesAndCredits => '授權條款與致謝';

  @override
  String get settingsLicencesLoadFailed => '無法載入授權條款與致謝，請重試。';

  @override
  String get frmFormulaFieldLabel => 'FRM 公式';

  @override
  String get frmRender => '算繪';

  @override
  String get frmTapRenderToPreview => '輕點「算繪」即可預覽';

  @override
  String get frmSyntaxHelp =>
      '支援 + - * / ^、函數（sqr、conj、exp、sin 等）及 (re, im) 形式的常值，可使用變數 pixel / z / c。預設逃逸條件為 |z|² > 4；如要自訂條件，可另起一行輸入 cabs2(z) <= 4 等判斷式。';

  @override
  String get debugReportTitle => 'GPU 偵錯報告';

  @override
  String debugReportSavedReport(Object path) {
    return '報告已儲存至：$path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return '螢幕截圖已儲存至：$path';
  }

  @override
  String get debugReportCopiedJson => '已將 GPU 偵錯 JSON 複製到剪貼簿。請貼到 Telegram。';

  @override
  String fractalReportSaved(Object path) {
    return '報告已儲存至：$path';
  }

  @override
  String fractalReportFailed(String error) {
    return '回報失敗：$error';
  }

  @override
  String get reportDialogTitle => '回報算繪問題';

  @override
  String get reportDialogSymptoms => '選取所有觀察到的問題';

  @override
  String get reportDialogSymptomsHint => '這會儲存目前的視圖、參數和標籤。';

  @override
  String get reportDialogNotes => '備註';

  @override
  String get reportDialogNotesHint => '提供修正時可參考的細節（選填）';

  @override
  String get reportDialogCopyHint =>
      '選取標籤並加入備註，再將報告複製給 AI 程式設計代理。系統不會自動傳送任何內容。';

  @override
  String get reportDialogPreview => '報告預覽';

  @override
  String get reportDialogCopiedText => '已複製報告';

  @override
  String get reportDialogAiInstructions =>
      '請依據下方所選的標籤和備註，調查並修正或改善 Flutter Fractal Forge 中的這個碎形。請使用重現連結及擷取的參數與視圖來重現問題。算繪器狀態表示所選的後端，並非實測效能。請找出原因，針對問題修改，再以相關測試及算繪檢查驗證結果。';

  @override
  String get reportDialogPublish => '发布到 GitHub';

  @override
  String get reportDialogPublishHint =>
      '报告将发送给 Pi Bolt。GitHub 上的问题将公开显示，包括你的备注和视图设置。';

  @override
  String get reportPublishing => '报告已保存到本机。正在发布到 GitHub…';

  @override
  String get reportPublicationUnconfirmed => '无法确认是否已发布到 GitHub。报告已保存在本地。';

  @override
  String get reportDialogSave => '儲存報告';

  @override
  String get reportDialogCopyJsonTitle => '複製報告 JSON';

  @override
  String get reportDialogCopiedJson => '已複製報告 JSON';

  @override
  String get reportGroupRendering => '影像與效能';

  @override
  String get reportGroupNavigation => '移動與縮放';

  @override
  String get reportGroupControls => '操作與設定';

  @override
  String get reportGroupCatalog => '目錄、匯出與分享';

  @override
  String get reportTagFreezes => '應用程式卡住';

  @override
  String get reportTagCrashes => '應用程式突然關閉';

  @override
  String get reportTagFlicker => '畫面閃爍';

  @override
  String get reportTagArtifacts => '出現多餘的線條或方塊';

  @override
  String get reportTagColors => '顏色異常';

  @override
  String get reportTagRotationReversed => '旋轉方向相反';

  @override
  String get reportTagPanReversed => '平移方向相反';

  @override
  String get reportTagZoomDrift => '縮放時中心點偏移';

  @override
  String get reportTagUnresponsive => '操作沒有反應';

  @override
  String get reportTagOverlap => '按鈕重疊';

  @override
  String get reportTagExportMismatch => '匯出結果與預覽不同';

  @override
  String get reportTagLinkMismatch => '分享連結開啟了不同的視圖';

  @override
  String get reportTagLowPerformance => '效能不佳';

  @override
  String get reportTagWeakDeepZoom => '深度縮放效果不佳';

  @override
  String get reportTagNeedsDeepZoomImplementation => '需要實作深度縮放功能';

  @override
  String get reportTagLowDetail => '細節不足';

  @override
  String get reportTagNoImage => '沒有影像';

  @override
  String get reportTagBadInitialView => '初始視圖不佳';

  @override
  String get reportTagBadDefaultParams => '預設參數不佳';

  @override
  String get reportTagNeedsMoreControlParams => '需要更多控制參數';

  @override
  String get reportTagRandomizeBreaks => '隨機設定後出錯';

  @override
  String get reportTagRemoveCandidate => '建議移除';

  @override
  String get reportTagBadThumbnail => '縮圖不佳';

  @override
  String get reportTagWrongFractal => '碎形錯誤';

  @override
  String get reportTagMissingShader => '缺少著色器';

  @override
  String get reportTagOther => '其他';

  @override
  String get moduleZetaCriticalStrip => 'Riemann Zeta 臨界帶';

  @override
  String get zetaContours => '色彩等高線';

  @override
  String get zetaPhaseOnly => '僅顯示相位';

  @override
  String get zetaPhaseAndModulus => '相位與模長色帶';

  @override
  String get zetaGpuOnly => '這張 Zeta 函數圖需要專用著色器。請切換至 GPU 算繪器檢視，沒有可用的 CPU 替代方案。';

  @override
  String get zetaGuides => '臨界帶與視窗輔助線';

  @override
  String get moduleRecamanArcs => 'Recamán 數列';

  @override
  String get moduleSacksSpiral => 'Sacks 螺旋';

  @override
  String get sacksMarks => '標記';

  @override
  String get sacksPrimes => '質數';

  @override
  String get sacksPrimesAndSquares => '質數與平方數';

  @override
  String get moduleUlamSpiral => 'Ulam 螺旋';

  @override
  String get ulamStartValue => '中心值';

  @override
  String get ulamPattern => '圖樣';

  @override
  String get ulamPrimes => '質數';

  @override
  String get ulamRandom => '依質數密度隨機分布';

  @override
  String get recamanTerms => '項數';

  @override
  String get recamanLineWidth => '線寬（px）';

  @override
  String get recamanLayout => '圓弧配置';

  @override
  String get recamanAlternating => '上下交替';

  @override
  String get recamanAllAbove => '全在上方';

  @override
  String get modulePerronTree => 'Besicovitch — Perron 樹（有限）';

  @override
  String get perronDepth => '建構深度';

  @override
  String get perronOverlap => '核心縮放比例';

  @override
  String get perronAngle => '旋轉角度（度）';

  @override
  String get perronGlow => '輝光強度';

  @override
  String get perronStyle => '算繪風格';

  @override
  String get perronGeometric => '幾何';

  @override
  String get perronLuminous => '發光';

  @override
  String get perronHue => '色相';

  @override
  String get perronGpuOnly => '這棵有限的 Perron 樹需要以著色器繪製。不支援 CPU 算繪，也不會顯示替代影像。';

  @override
  String get recursiveSineSphereName => '遞迴正弦扭曲球體';

  @override
  String get recursiveSineSphereDepth => '扭曲深度';

  @override
  String get recursiveSineSphereStrength => '扭曲強度';

  @override
  String get recursiveSineSphereRadius => '球半徑';

  @override
  String get recursiveSineSpherePhase => '相位（弧度）';

  @override
  String get recursiveSineSphereRaySteps => '射線步數上限';

  @override
  String get recursiveSineSphereAnimate => '播放相位動畫';

  @override
  String get viewerFormulaDetails => '公式詳情';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name。顯示公式與限制。';
  }

  @override
  String get viewerUndo => '復原';

  @override
  String get viewerRedo => '重做';

  @override
  String get viewerPlayCompact => '播放';

  @override
  String get viewerEditCompact => '編輯';

  @override
  String get viewerEditHint => '輕點「編輯」可隨機變換，長按可開啟控制項。';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String get viewerEditHintOn => '開';

  @override
  String get viewerEditHintOff => '關';

  @override
  String get viewerColorCompact => '顏色';

  @override
  String get viewerMixCompact => '混合';

  @override
  String get viewerSaveCompact => '儲存';

  @override
  String get viewerEditTools => '編輯碎形';

  @override
  String get viewerChooseColors => '選擇顏色。長按可隨機設定';

  @override
  String get viewerToolsCompact => '工具';

  @override
  String get viewerMoreTools => '工具';

  @override
  String get viewerToolOptions => '選項';

  @override
  String get viewerCopyLinkAction => '複製連結';

  @override
  String get viewerActionSectionSaveShare => '儲存並分享';

  @override
  String get viewerActionSectionExploreAnimate => '探索與動畫';

  @override
  String get viewerActionSectionVisualEffects => '視覺特效';

  @override
  String get viewerActionSectionViewReport => '檢視與回報';

  @override
  String get viewerActionSettingsPalette => '色盤設定';

  @override
  String get viewerActionSettingsExplore => '探索設定';

  @override
  String get viewerActionSettingsKaleidoscope => '萬花筒設定';

  @override
  String get viewerActionSettingsFourier => 'Fourier 設定';

  @override
  String get viewerActionSettingsText => '編輯疊加文字';

  @override
  String get viewerActionSettingsCyclePalette => '下一個色盤';

  @override
  String get viewerActionSettingsExploreCompact => '探索設定';

  @override
  String get viewerActionSettingsPaletteCompact => '編輯色盤';

  @override
  String get viewerActionSettingsCyclePaletteCompact => '下一個色盤';

  @override
  String get viewerActionSettingsFourierCompact => 'Fourier 設定';

  @override
  String get viewerActionSettingsTextCompact => '編輯文字';

  @override
  String get viewerActionSettingsTextCompactTitle => '文字';

  @override
  String get viewerActionSettingsReportCompact => '回報';

  @override
  String get viewerActionSettingsRandomCompact => '隨機選項';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => '彩虹';

  @override
  String paletteReliefName(String base, int number) {
    return '$base浮雕 $number';
  }

  @override
  String get paletteHueRed => '紅色';

  @override
  String get paletteHueOrange => '橙色';

  @override
  String get paletteHueYellow => '黃色';

  @override
  String get paletteHueLime => '萊姆綠';

  @override
  String get paletteHueGreen => '綠色';

  @override
  String get paletteHueTeal => '藍綠色';

  @override
  String get paletteHueCyan => '青色';

  @override
  String get paletteHueBlue => '藍色';

  @override
  String get paletteHueViolet => '紫羅蘭色';

  @override
  String get paletteHueMagenta => '洋紅色';

  @override
  String get paletteHuePink => '粉紅色';

  @override
  String get paletteCyclic => '循環';

  @override
  String get paletteNonCyclic => '非循環';

  @override
  String get palettePreviewUnavailable => '無法預覽色盤';

  @override
  String get mathMilnorLimits =>
      '靈感創作，並非奇異球面。在 N 步內未逃逸不代表已證明有界。僅檢查 0 的軌道，並非完整的連通軌跡。';

  @override
  String get mathTriangleUnion => '平移後的三角形聯集';

  @override
  String get mathPerronLimits => '有限近似，並非面積為零的集合，也未呈現針的連續運動。';

  @override
  String get mathImplicitSurface => '3D 隱式曲面';

  @override
  String get mathLevelSetIntersection => '保守估計等值集交點';

  @override
  String get mathSineSphereLimits => '有限次正弦扭曲的球體，並非帶正負號的距離函數（SDF），也不是無限碎形。';

  @override
  String get mathDomainWarping => '靈感來自 Íñigo Quílez 的定義域扭曲法';

  @override
  String get mathNumberWalls => '數牆';

  @override
  String get mathFiniteField => '有限體';

  @override
  String get mathDiscreteField => '離散場';

  @override
  String get mathToeplitzDeterminants => '精確的 Toeplitz 行列式';

  @override
  String get mathWallSimilarity => '自相似性取決於數列與模數';

  @override
  String get mathWallVariants => '同一數牆的不同數列變體';

  @override
  String get mathComplexDynamics => '複動力系統';

  @override
  String get mathRootFinding => '求根';

  @override
  String get mathGeometricConstructions => '迭代函數系統（IFS）與幾何構造';

  @override
  String get mathMapsAndFlows => '映射、流與吸引子';

  @override
  String get mathTilings => '鋪磚、替換與 L 系統';

  @override
  String get mathAutomata => '細胞自動機與生長';

  @override
  String get mathScientificFields => '場、頻譜與科學視覺化';

  @override
  String get mathArtisticSystems => '程序生成與藝術系統';

  @override
  String get mathUnclassified => '未分類';

  @override
  String get mathReviewedRecurrence => '已核對原始碼的遞迴式';

  @override
  String get mathNamedConfiguration => '具名設定';

  @override
  String get mathUnverifiedIdentity => '數學定義尚未驗證';

  @override
  String get mathFormulaNotReviewed => '公式尚未審查';

  @override
  String get mathInspiredTiling => '以鋪磚為靈感的視覺化';

  @override
  String get mathInspiredPacking => '以堆積為靈感的構造';

  @override
  String get mathParameters => '參數設定';

  @override
  String get mathExponentFamily => '指數族成員';

  @override
  String get mathColoringVariant => '著色變體';

  @override
  String get mathMeasurementVariant => '著色／量測變體';

  @override
  String get mathRelatedMethod => '相關方法';

  @override
  String get mathDifferentRecurrence => '不同的遞迴式';

  @override
  String get mathParameterPlane => '參數平面';

  @override
  String get mathDynamicalPlane => '動力平面';

  @override
  String get mathRootBasins => '根的吸引域';

  @override
  String get mathEscapeView => '逃逸／有界性視圖';

  @override
  String get mathSlice2d => '2D 切片';

  @override
  String get mathVolume3d => '3D 體積';

  @override
  String get mathComplex => '複數';

  @override
  String get mathReal => '實數';

  @override
  String get mathQuaternion => '四元數';

  @override
  String get mathBicomplex => '雙複數';

  @override
  String get mathUnverified => '尚未驗證';

  @override
  String get mathDiscrete => '離散';

  @override
  String get mathView2d => '2D 視圖';

  @override
  String get mathView3d => '3D 視圖';

  @override
  String get mathReviewedConfiguration => '已核對原始碼中的遞迴式；採用具名初始設定';

  @override
  String get mathNumericalRegularization => '已核對原始碼中的遞迴式；可能採用數值正則化';

  @override
  String get mathConvergenceCaution => '已核對原始碼中的更新規則；顏色不能證明收斂';

  @override
  String get mathUnboundUpdate => '實際更新規則尚未驗證：鬆弛參數的 uniform 未綁定值';

  @override
  String get mathTilingLimits => '靈感來自鋪磚；尚未驗證是否為精確的替換鋪磚';

  @override
  String get mathPackingLimits => '靈感來自堆積；尚未驗證是否符合標準相切條件';

  @override
  String get mathInspiredRule => '以規則為靈感的程序化視覺呈現';

  @override
  String get mathRuleView => '程序規則視圖';

  @override
  String get mathRuleVisualization => '程序規則視覺化';

  @override
  String get mathNearestRoot => '依最近的根為吸引域著色';

  @override
  String get mathInitialConditions => '顯示各初始條件下的逃逸／有界性，而非軌道密度';

  @override
  String get mathTimeSlice => '4D 狀態隨時間變化的 2D 切片';

  @override
  String get mathEscapeTime => '逃逸時間';

  @override
  String get mathOrbitTrap => '軌道陷阱著色';

  @override
  String get mathHouseholder => 'Householder 修正';

  @override
  String get mathNoRelationship => '尚無已驗證的關聯';

  @override
  String get mathJuliaParameters => '二次 Julia 的參數設定';

  @override
  String get mathExponentLimits => '指數族成員，不一定是多項式';

  @override
  String get mathPhoenixMemory => '遞迴式不同：含記憶項，並非 Julia 著色變體';

  @override
  String get mathMandelbrotColoring => '二次 Mandelbrot 的著色／量測變體';

  @override
  String get mathConjugatePower => '遞迴式不同：先取共軛再取冪';

  @override
  String get mathAbsolutePower => '遞迴式不同：先對各分量取絕對值再取冪';

  @override
  String get mathProceduralRule => '規則設定；以程序生成圖像，並非已驗證的細胞自動機演化';

  @override
  String get mathRootMethods => '相關的求根方法，並非同一方法的別名';

  @override
  String get mathAperiodicTilings => '相關的非週期鋪磚，並非同一鋪磚的別名';

  @override
  String get mathInversiveConstructions => '相關的反演構造，維度不同；尚未驗證切片／投影';

  @override
  String get mathAlgebraDimension => '底層代數的維度與算繪維度不同';

  @override
  String get mathDifferentAlgebra => '不同代數中的相關方法，並非複數版本的別名';

  @override
  String get mathUnverifiedFormula => '公式尚未驗證：此算繪器尚未經過數學審查';

  @override
  String get mathPerformance => '視聽表演碎形';

  @override
  String get mathProjectionXZ => '將有限 3D 軌道投影至 x-z 平面';

  @override
  String get mathProjectionOblique => '將有限 3D 軌道投影至具有標準正交基底的斜平面';

  @override
  String get mathFixedStep => '固定步長 RK4 軌跡';

  @override
  String get mathTrajectoryLimits =>
      '有限數值近似（儲存種子、步長、捨棄的起始步數及樣本數）；舊版視圖保留原先的初始條件圖';

  @override
  String get mathNumberTheory => '數論';

  @override
  String get mathDomainColoring => '定義域著色';

  @override
  String get mathBorwein => 'Borwein 加速的 η 級數搭配函數方程式';

  @override
  String get mathZetaLimits =>
      '在 −10 ≤ Re(s) ≤ 10 且 |Im(s)| ≤ 50 的範圍內以數值法計算 ζ。各色在零點交會：平凡零點位於實軸上的負偶數處。圖中 Re(s) = ½ 上的非平凡零點用來說明 Riemann 猜想，並非證明。';

  @override
  String get mathSquareGrid => '方格網';

  @override
  String get mathAntWalk => '精確的多色螞蟻漫步';

  @override
  String get mathAntLimits => '有界網格上的有限步漫步';

  @override
  String get mathAntRules => '同一隻螞蟻的轉向規則變體';

  @override
  String get mathIntegers => '整數';

  @override
  String get mathSquareSpiral => '整數方螺旋';

  @override
  String get mathUlam => 'Ulam 質數螺旋';

  @override
  String get mathUlamLimits => '有限方螺旋上的質數分布，並非自相似碎形';

  @override
  String get mathArchimedeanSpiral => '整數的 Archimedes 螺旋';

  @override
  String get mathSacks => 'Sacks 數字螺旋';

  @override
  String get mathSacksLimits => '有限螺旋上的質數分布，並非自相似碎形';

  @override
  String get mathNumberLine => '數線上的半圓';

  @override
  String get mathRecaman => 'OEIS A005132 的圓弧圖';

  @override
  String get mathRecamanLimits => '有限整數序列圖，並非自相似碎形';

  @override
  String mathStartingName(String name) {
    return '初始設定：$name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation；僅計算 0 的有限軌道';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation，在 Re(s) < ½ 時使用反射公式。色相表示 arg ζ(s)；可選的色帶表示 log|ζ(s)|。亮輔助線標示 Re(s) = ½，暗輔助線標示 Re(s) = 0 和 1。';
  }

  @override
  String get mathLatticeLimits => '環上有 256 個位置，最多 160 代。每個位置都使用上一列左右兩側的鄰居值。';

  @override
  String mathAntRule(String turn) {
    return '依 $turn 轉向，將顏色設為 (k + 1) mod 規則長度，再前進一格';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation；中心為 k = 1，接著依序向右、上、左、下繞行，逐圈擴大成方環。第 0–500 圈以試除法精確判定是否為質數。';
  }

  @override
  String get mathSacksRule => '將 n 放在半徑 √n、角度 2π√n 處；平方數位於 x 軸正半軸上';

  @override
  String get mathRecamanRule =>
      'a(0) = 0；若 a(n−1) − n 為正且未曾出現，則 a(n) = a(n−1) − n，否則為 a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations；從 $seed 出發的有限步 RK4 近似，dt=$step，捨棄起始步數=$burnIn，樣本數=$samples；投影=$projection；舊版儲存的視圖保留初始條件圖';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation；選定分支的實數次方（atan）；$initial；半徑下限 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation；有理映射變體，並非反向迭代；$initial；半徑下限 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation；整數次多項式；$initial；半徑下限 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation；二次 Tricorn';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation；冪次族成員';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation；冪次族成員；選定分支的實數次方';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation；軌道陷阱模式 $mode 只改變量測／著色方式，不改變遞迴式';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation；超越函數分量限制在 +/-20 內；對數與除法採用安全運算';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation；輸入分量限制在 +/-12 內；對數與除法採用安全運算';
  }

  @override
  String mathLifeRule(String rule) {
    return '類生命遊戲 $rule；以程序呈現規則，並非已驗證的細胞自動機演化';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation；除法經正則化；顏色不能證明收斂';
  }

  @override
  String mathUnboundFormula(String equation) {
    return '實際公式尚未驗證：著色器 $equation；鬆弛參數的 uniform 未綁定值';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation；除法經正則化';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; 角度以弧度表示。從 (0.1, 0) 開始，略過前 50 步。每個像素依其與剩餘軌道上最近點的距離著色，而非依造訪次數。';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations；初始狀態 = 4*pixel；逃逸／有界性視圖';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation；四元數；$initial';
  }

  @override
  String get mathStartingConfiguration => '初始設定';

  @override
  String get mathCurrentRule => '目前規則／公式';

  @override
  String get mathFibonacciStatus =>
      'C² 的 2D 初始切片，並非不變集。深色表示在 N 步內未逃逸，不代表已證明有界。浮點數比較並非證明。';

  @override
  String get moduleUniformSpanningTree => '均勻隨機生成樹';

  @override
  String get treeDescription =>
      '在有限方格網上進行 Wilson 消圈隨機漫步。邊界頂點只連接網格內的相鄰頂點。輕點頂點可查看通往根節點的路徑。重設後可逐步重播。';

  @override
  String get treeSide => '網格邊長';

  @override
  String get treeRoot => '根節點';

  @override
  String get treeTopLeft => '左上';

  @override
  String get treeTopRight => '右上';

  @override
  String get treeBottomLeft => '左下';

  @override
  String get treeBottomRight => '右下';

  @override
  String get treeCenter => '中央';

  @override
  String get treeSeed => '種子';

  @override
  String get treeBudget => '漫步上限（步）';

  @override
  String get treeReset => '重設漫步';

  @override
  String get treeFinish => '完成漫步';

  @override
  String get treeStep => '前進一步';

  @override
  String treeStatus(int vertex, int root) {
    return '頂點 $vertex · 根節點 $root';
  }

  @override
  String treeWalking(int step) {
    return '漫步第 $step 步';
  }

  @override
  String get treeCapped => '已達步數上限。請提高漫步上限或更換種子。';

  @override
  String get moduleSleTrace => 'Schramm–Loewner 軌跡（SLE）';

  @override
  String get sleDescription =>
      '觀察上半平面中弦型 SLE 的有限近似。以種子產生、變異數為 κt 的布朗運動驅動狹縫移動。理論維度描述的是極限曲線。';

  @override
  String get sleKappa => '擴散係數 κ';

  @override
  String get sleSteps => '步數';

  @override
  String get sleMillis => '時間步長（× 0.001）';

  @override
  String get sleSeed => '種子';

  @override
  String get sleReseed => '更換種子';

  @override
  String sleSettings(int seed, int steps) {
    return '種子 $seed · $steps 步';
  }

  @override
  String sleTheory(String dimension) {
    return '理論維度 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'FK 隨機叢集';

  @override
  String get fkDescription =>
      '以顏色區分相互連通的格點群。金色描繪最長的介面迴圈。接線會透過外框連接邊界格點。當 q = 1 時，各邊以機率 p 獨立開通。當 q 較大時，完成 12 輪邊的更新後，樣本仍可能尚未達到平衡。';

  @override
  String get fkSize => '每邊格點數';

  @override
  String get fkP => '邊參數 p';

  @override
  String get fkQ => '叢集權重 q';

  @override
  String get fkSeed => '種子';

  @override
  String get fkWired => '連接邊界格點';

  @override
  String get fkFreeLabel => '自由邊界';

  @override
  String get fkWiredLabel => '接線邊界';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '個叢集',
      one: '個叢集',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => '自相似測度';

  @override
  String get measureDescription =>
      '比較加權映射 fᵢ(x) = rᵢx + tᵢ 如何分配質量。長條顯示界定範圍的區間，色帶顯示有限分組的直方圖。公式採用各個相異複合映射的機率，即使映射重疊也能給出估計值。';

  @override
  String measureRate(int index) {
    return '比率 $index（÷12）';
  }

  @override
  String measureShift(int index) {
    return '平移量 $index（÷12）';
  }

  @override
  String measureWeight(int index) {
    return '權重 $index';
  }

  @override
  String measureDimension(String value) {
    return '近似維度 · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => '已合併重合的映射';

  @override
  String get measureRebuild => '重新建構';

  @override
  String get modulePoissonVoronoiCrossing => 'Poisson–Voronoi 橫越';

  @override
  String get vorDescription =>
      '提高 p 可佔用更多區格，而不改變原有標記。以顏色區分共用邊的區格群，金色標示橫越路徑。這個有限的 Poisson 近似只在正方形內取樣，最多取 180 個點，不考慮外部的點。';

  @override
  String get vorProbability => '佔用機率 p';

  @override
  String get vorSeed => '種子';

  @override
  String get vorBudget => '搜尋上限（格）';

  @override
  String get vorFound => '找到橫越路徑';

  @override
  String get vorAbsent => '此有限視窗內沒有橫越路徑';

  @override
  String get vorCapped => '已達運算量上限，搜尋停止';

  @override
  String get mathProjectionCamera => '可旋轉的 3D 軌道';

  @override
  String get moduleLorenz3D => 'Lorenz 吸引子（3D）';

  @override
  String get moduleRossler3D => 'Rössler 吸引子（3D）';

  @override
  String get moduleHenonRecurrence => '埃農映射的回歸圖';

  @override
  String get henonRecurrenceRate => '回歸率';

  @override
  String get mathHenonRecurrence =>
      '從原點走 100 步後，比較接下來的 256 個點。亮格表示兩次到達的位置相距不超過閾值。';

  @override
  String get moduleDoubleDimer => '雙二聚體迴圈';

  @override
  String get dimerDescription =>
      '比較有限方格網上兩組獨立的完美匹配。重合的邊以灰色顯示一次，其餘迴圈按巢狀深度著色。此有限模型不代表半平面的尺度極限。';

  @override
  String get dimerLayer => '圖層';

  @override
  String get dimerGrid => '網格大小';

  @override
  String get dimerSeed => '種子';

  @override
  String get dimerBudget => '計數上限（狀態數）';

  @override
  String get dimerOverlay => '疊合';

  @override
  String get dimerA => '匹配 A';

  @override
  String get dimerB => '匹配 B';

  @override
  String get dimerLoops => '僅顯示迴圈';

  @override
  String get dimerCapped => '沒有樣本：已達計數上限。請提高上限或改用較小的網格。';

  @override
  String get moduleEpicycles => '本輪';

  @override
  String get epicyclesPath => '路徑';

  @override
  String get epicyclesStar => '星形';

  @override
  String get epicyclesSquare => '正方形';

  @override
  String get epicyclesKoch => 'Koch 雪花';

  @override
  String get epicyclesHilbert => 'Hilbert 迴圈';

  @override
  String get epicyclesCustom => '自訂路徑';

  @override
  String get epicyclesTerms => '項數';

  @override
  String get epicyclesSpeed => '速度';

  @override
  String get epicyclesShowCircles => '顯示圓形';

  @override
  String get epicyclesShowTrace => '顯示軌跡';

  @override
  String get epicyclesWave => '圓與波';

  @override
  String get epicyclesDrawing => '用圓作畫';

  @override
  String get epicyclesDraw => '繪圖';

  @override
  String get epicyclesTime => '時間';

  @override
  String get epicyclesReadyToDraw => '在圖上畫一筆。放開時，路徑會自動閉合。';

  @override
  String get epicyclesShortStroke => '請畫長一點（至少 8 個點）。已保留原本的路徑。';

  @override
  String get epicyclesEmptyStroke => '請在圖上移動並畫出一筆。已保留原本的路徑。';

  @override
  String get epicyclesUnavailable => '無法載入本輪。請重新開啟模組以重試。';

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
      other: '$count 個圓',
    );
    return '本輪：$path，$_temp0，平均重建誤差為路徑大小的百分之 $errorString。';
  }

  @override
  String get epicyclesWaveValue => '圓與波：旋轉點的高度變化描繪出正弦波。';

  @override
  String get param4DSlice => '4D 切片';

  @override
  String get moduleTesseract => '超立方體';

  @override
  String get tesseractView => '4D 視圖';

  @override
  String get tesseractWireframe => '超立方體線框';

  @override
  String get tesseractHypersphere => '超球面切片';

  @override
  String get tesseractSlicePosition => '切片位置（w）';

  @override
  String tesseractAngle(String plane) {
    return '$plane 平面旋轉';
  }

  @override
  String get tesseractProjectionDistance => '投影距離（w）';

  @override
  String tesseractAxis(String axis) {
    return '$axis 軸';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return '旋轉角度：$angles。';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'w = $wString 處的切片為空。請將 w 移至 −1 到 1 之間以查看切片。';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'w = $wString 處的切片是一個點。';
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

    return 'w = $wString 處的切片是半徑為 $radiusString 的球體。';
  }

  @override
  String get tesseractLoading => '正在載入 4D 幾何圖形…';

  @override
  String get tesseractUnavailable => '無法載入 4D 幾何圖形。請重新啟動應用程式或重新載入網頁以重試。';

  @override
  String get coastlineMeasure => '量測';

  @override
  String get coastlineTitle => '海岸線量尺';

  @override
  String get coastlineShape => '參考形狀';

  @override
  String get coastlineSnowflake => 'Koch 雪花';

  @override
  String get coastlineOpenCurve => '開放式 Koch 曲線';

  @override
  String get coastlineReference => '用圓規沿參考曲線逐步量測。長度以一條基準邊的長度為單位。';

  @override
  String get coastlineRuler => '量尺長度';

  @override
  String coastlineRulerValue(String ruler) {
    return '量尺長度：$ruler';
  }

  @override
  String get coastlineLength => '量得的長度';

  @override
  String coastlineLengthValue(String length) {
    return '量得的長度：$length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return '維度估計值：$estimate。已知值：$known。';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return '深度 $depth · 量尺範圍：$small 至 $large';
  }

  @override
  String get coastlineChart => '雙對數擬合 · 維度 = 1 − 斜率';

  @override
  String get coastlineLogRuler => 'ln(量尺長度)';

  @override
  String get coastlineLogLength => 'ln(量得的長度)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return '量尺長度 $ruler；量得的長度 $length。';
  }

  @override
  String get coastlineLoading => '正在量測參考曲線…';

  @override
  String get coastlineUnavailable => '無法載入量測結果。請關閉「量測」後重新開啟。若問題持續，請重新載入應用程式。';

  @override
  String get startupLoading => '載入中…';

  @override
  String get startupFailed => '啟動失敗';

  @override
  String get startupRecovery => '應用程式未能完成載入。請重試，或使用 SAFE_MODE=1 啟動以進行診斷。';

  @override
  String get safeModeBanner => '安全模式：已停用著色器算繪，以排查裝置當機的原因。';

  @override
  String get catalogListPreviewApproximate => '近似預覽';

  @override
  String get gaussianQuaternionSlice => '四元數切片';

  @override
  String gaussianStepValue(int limit) {
    return '最大步長平方：$limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return '隨機種子：$seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return '時間：$percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return '配色 $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return '接縫交叉淡化 · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return '$name匯出預設組合，$details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return '$name匯出預設組合，$details，已選取';
  }

  @override
  String exportPlan(String format, String resolution) {
    return '$format • $resolution';
  }

  @override
  String exportFormatWithFallback(String format, String fallback) {
    return '$format（$fallback）';
  }

  @override
  String exportFileDetail(String resolution, String format, String size) {
    return '$resolution • $format • $size';
  }

  @override
  String get exportVideoDefaults => '影片匯出介面目前僅有基本架構。輕點「匯出」即可以預設選項執行。';

  @override
  String shareFractalCaption(String name) {
    return 'Fractal Forge 中的 $name。';
  }

  @override
  String get shareDiagnosticLog => 'Flutter Fractal Forge 診斷記錄';

  @override
  String get failureRetry => '請再試一次。';

  @override
  String get failureStorage => '請檢查可用空間與寫入權限，然後重試。';

  @override
  String get failureDirectory => '無法開啟目的地資料夾。請檢查存取權限後重試。';

  @override
  String get failureUnsupported => '此平台不支援這項操作。';

  @override
  String get failureSize => '請選擇較小的影像尺寸後重試。';

  @override
  String get failureBusy => '請等目前的匯出作業完成後再試。';

  @override
  String get batchRestoreFailed => '無法還原原本的視圖。請重新開啟碎形。';

  @override
  String batchExportItem(int index, int total, String name) {
    return '正在匯出第 $index/$total 項：$name';
  }

  @override
  String get batchBuildingSheet => '正在建立縮圖總覽…';

  @override
  String batchCancelledAfter(int count, int total) {
    return '完成 $count/$total 項後已取消';
  }

  @override
  String batchExportLocation(String path) {
    return '儲存位置：$path';
  }

  @override
  String batchSheetLocation(String path) {
    return '縮圖總覽：$path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status。$warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return '無法套用桌布：$error副本僅儲存在應用程式資料夾中。';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status。$warning';
  }

  @override
  String frmSyntaxError(int position) {
    return '第 $position 個字元處不符合 FRM 語法。請參考下方範例。';
  }

  @override
  String frmUnknownVariable(String name) {
    return '未知的變數：$name';
  }

  @override
  String get frmEvaluationFailed => '無法計算公式。請檢查變數與運算。';

  @override
  String get cpuFallbackTitle => '正在使用穩定版算繪器';

  @override
  String get trajectoryRenderFailed => '無法算繪軌跡。請重設視圖或嘗試其他碎形。';

  @override
  String cpuCheckPassed(String ratio) {
    return 'CPU 檢查：通過，非黑色像素比例=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'CPU 檢查：警告，非黑色像素比例=$ratio';
  }

  @override
  String get cpuRenderFailed => 'CPU 算繪失敗。請嘗試其他碎形。';

  @override
  String get cpuHighResolution => '高解析度 ✦';

  @override
  String get rendererHighPrecision => '高精度（CPU）';

  @override
  String get rendererFiniteTrajectory => '有限步 RK4 軌跡';

  @override
  String get rendererPrecisionPending => '等待精度確認';

  @override
  String get rendererDeepPreview => 'GPU 深度縮放預覽';

  @override
  String get rendererCpuPrecision => 'CPU 精密運算';

  @override
  String get fourierSpatialView => '空間視圖';

  @override
  String get fourierMagnitude => 'Fourier 振幅';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees 度',
    );
    return 'Fourier 能量主軸：$orientation，角度為 $_temp0';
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
    return 'Fourier 頻譜。低頻功率百分之 $low，中頻功率百分之 $mid，高頻功率百分之 $high。$axis。頻譜熵 $entropy，頻譜平坦度 $flatness，異向性 $anisotropy，頻譜通量 $flux。這是針對目前視窗基礎場的有限範圍數值分析。';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return '無法取得目前影格的頻譜。現正顯示上次可用的結果。$summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return '遞迴深度：$depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return '三進位網格：$side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '已佔用 $occupied 格',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '共 $total 格',
    );
    return '$name，$_temp0，$_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return '受限 Fourier 變換範數估計值：$value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return '最大保留能量估計值：$value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return '最小洩漏量估計值：$value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Hilbert–Schmidt 界限：$value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '迭代 $iterations 次',
    );
    return '$_temp0後的收斂殘差：$value（$status）';
  }

  @override
  String get shaderErrorTitle => '著色器錯誤';

  @override
  String shaderAttempt(int attempt, int total) {
    return '第 $attempt/$total 次嘗試';
  }

  @override
  String get shaderCompilationFailed => '著色器編譯失敗。此碎形可能與你的裝置不相容。';

  @override
  String get shaderMissing => '找不到著色器檔案。請重新安裝應用程式。';

  @override
  String get shaderMemory => 'GPU 記憶體不足。請試著關閉其他應用程式。';

  @override
  String get shaderUnsupported => '你的 GPU 不支援此碎形的著色器所需的功能。';

  @override
  String get shaderCompilationTip => '此碎形的著色器可能與你的 GPU 不相容。請嘗試較簡單的碎形類型。';

  @override
  String get shaderMissingTip => '似乎缺少著色器檔案。重新安裝應用程式或許能解決此問題。';

  @override
  String get shaderMemoryTip => '請關閉其他應用程式以釋放 GPU 記憶體，然後重試。';

  @override
  String get shaderUnsupportedTip => '裝置的 GPU 可能不支援此碎形所需的功能。';

  @override
  String get shaderRestartTip => '若問題持續，請嘗試重新啟動應用程式或裝置。';

  @override
  String get errorShowDetails => '顯示詳細資料';

  @override
  String get errorHideDetails => '隱藏詳細資料';

  @override
  String get errorStackTrace => '堆疊追蹤';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另有 $count 行',
    );
    return '$trace\n…$_temp0';
  }

  @override
  String get errorShaderRecovery => '無法編譯或載入著色器。請嘗試其他碎形或重新啟動應用程式。';

  @override
  String get errorNetworkTitle => '連線錯誤';

  @override
  String get errorNetworkRecovery => '無法連線。請檢查網際網路連線。';

  @override
  String get errorCriticalTitle => '發生問題';

  @override
  String get errorCriticalRecovery => '發生未預期的錯誤。請重新啟動應用程式。';

  @override
  String get errorGenericTitle => '發生錯誤';

  @override
  String get errorGenericRecovery => '出了點問題。請重試。';

  @override
  String get errorShaderPermanent => '著色器載入失敗';

  @override
  String get errorShaderIncompatible => '此碎形與你的裝置不相容。請嘗試其他碎形。';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return '著色器編譯失敗。這是第 $attempt 次嘗試，最多可嘗試 $total 次。';
  }

  @override
  String get errorSwitchFractal => '切換碎形';

  @override
  String get shaderLabTitle => '著色器實驗室';

  @override
  String get shaderLabFailed => 'FragmentProgram 載入錯誤';

  @override
  String get shaderLabLoading => 'FragmentProgram：載入中…';

  @override
  String get shaderLabLoaded => 'FragmentProgram：已載入';

  @override
  String get shaderLabRun => '執行測試';

  @override
  String get shaderLabRunning => '執行中…';

  @override
  String get shaderLabSolid => '1) 純色（Container）';

  @override
  String get shaderLabGradient => '2) 內建 LinearGradient';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title（暗色像素比例 darkRatio：$ratio）';
  }

  @override
  String get shaderLabLoadingShader => '正在載入著色器…';

  @override
  String viewerFourierHint(String action) {
    return '從空間域和頻率域檢視目前的碎形。$action';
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
    return '$value（$percent%）';
  }

  @override
  String exportTooLarge(int width, int height, int limit) {
    return '匯出尺寸過大：$width×$height 超過 $limit 像素。請選擇較小的尺寸。';
  }

  @override
  String get performanceTitle => '效能';

  @override
  String get performanceShort => '效能';

  @override
  String get performanceUnavailable => '無法取得';

  @override
  String get performanceBuild => '建構';

  @override
  String get performanceRaster => '光柵化';

  @override
  String get performanceTotal => '總計';

  @override
  String get performanceLong => '耗時過長的影格';

  @override
  String get performanceMemory => '記憶體';

  @override
  String get performanceExcellent => '極佳';

  @override
  String get performanceGood => '良好';

  @override
  String get performanceFair => '尚可';

  @override
  String get performancePoor => '不佳';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '偵測到 $count 次著色器編譯',
    );
    return '$_temp0';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get mathFiniteConstruction => '有限次構造，並非無限碎形。';

  @override
  String get mathOrbitSample => '僅顯示單一軌道上有限個取樣點。';

  @override
  String get mathSeparatedCircles => '相鄰的圓彼此分離，並不相切。';

  @override
  String get mathPixelOrbitLimits => '每個像素都是一條有限軌道的起點。圖像並未描繪完整的吸引子。';

  @override
  String get mathSteffensen => '斯特芬森法';

  @override
  String get mathElementaryLimits => '只有規則 90 和 150 使用封閉形式的公式。其他規則都使用紋理。';

  @override
  String get mathRuleTexture => '著色器繪製的是程序生成的紋理，而非依此規則演化的結果。';

  @override
  String get mathZetaNewtonLimits => '以有限項近似 ζ 函數；顏色不能證明收斂';

  @override
  String get mathAizawaLimits => '圖像將數值計算得到的六條短軌跡投影到平面上。';

  @override
  String get mathRayMarching => '光線步進';

  @override
  String get mathRayMarchingLimits => '光線步進使用固定的迭代次數上限來估算距離。';
}
