// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Milnor — Brieskorn に着想を得た軌道';

  @override
  String get milnorGpuOnly =>
      'この軌道の描画にはシェーダーが必要です。CPU での表示には対応しておらず、代替画像も表示されません。';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'このフラクタルの最大拡大率';

  @override
  String get catalogOption3Fold => '3回対称';

  @override
  String get catalogOption6Fold => '6回対称';

  @override
  String get catalogOptionBilateral => '左右対称';

  @override
  String get catalogOptionBlueYellowOpponent => '青と黄の反対色';

  @override
  String get catalogOptionClassicBubbles => '定番の泡';

  @override
  String get catalogOptionCrystalline => '結晶状';

  @override
  String get catalogOptionCube => '立方体';

  @override
  String get catalogOptionCubicVoids => '立方体の空洞';

  @override
  String get catalogOptionCubicZZz => '3次 z(zz)';

  @override
  String get catalogOptionCubicZzZ => '3次 (zz)z';

  @override
  String get catalogOptionCustom => 'カスタム';

  @override
  String get catalogOptionDensity => '密度';

  @override
  String get catalogOptionHighContrastMono => '高コントラストの白黒';

  @override
  String get catalogOptionHorseshoe => '馬蹄形';

  @override
  String get catalogOptionLazySusan => '回転台';

  @override
  String get catalogParamRateSequence => '係数の順序';

  @override
  String get catalogParamRateC => '係数 C';

  @override
  String get lyapunovGpuOnly => 'このリアプノフ数列は CPU では表示できません。GPU に切り替えてください。';

  @override
  String get lazySusanGpuOnly => '回転台には GPU が必要です。GPU に切り替えるか、別の変換を選んでください。';

  @override
  String get catalogOptionHydrogenBlue => '水素の青';

  @override
  String get catalogOptionLinear => '線形';

  @override
  String get catalogOptionMagmaCore => 'マグマの核';

  @override
  String get catalogOptionNone => 'なし';

  @override
  String get catalogOptionOctahedron => '八面体';

  @override
  String get catalogOptionOrganic => '有機的';

  @override
  String get catalogOptionPearlDrift => '漂う真珠';

  @override
  String get catalogOptionQuadratic => '2次';

  @override
  String get catalogOptionQuadraticJulia => '2次 Julia';

  @override
  String get catalogOptionSinusoidal => '正弦波';

  @override
  String get catalogOptionSpectral => 'スペクトル';

  @override
  String get catalogOptionSphere => '球';

  @override
  String get catalogOptionSpherical => '球状';

  @override
  String get catalogOptionSpiral => 'らせん';

  @override
  String get catalogOptionSwirl => '渦巻き';

  @override
  String get catalogOptionTetrahedral => '四面体型';

  @override
  String get catalogOptionTorus => 'トーラス';

  @override
  String get catalogOptionViridisDepth => 'Viridis の奥行き';

  @override
  String get catalogOptionWarmCoolRelief => '暖色と寒色の浮き彫り';

  @override
  String get catalogParamAImag => 'a の虚部';

  @override
  String get catalogParamAReal => 'a の実部';

  @override
  String get catalogParamAdvection => '移流';

  @override
  String get catalogParamAffineScale => 'アフィン変換の倍率';

  @override
  String get catalogParamAffineWeight => 'アフィン変換の重み';

  @override
  String get catalogParamAlpha => 'アルファ';

  @override
  String get catalogParamAlphaWeight => 'アルファの重み';

  @override
  String get catalogParamAngularRepeats => '角度方向の反復数';

  @override
  String get catalogParamArchesPerSpan => '1径間のアーチ数';

  @override
  String get catalogParamAutomatonMode => 'オートマトンのモード';

  @override
  String get catalogParamBImag => 'b の虚部';

  @override
  String get catalogParamBReal => 'b の実部';

  @override
  String get catalogParamBarThickness => '棒の太さ';

  @override
  String get catalogParamBaseFrequency => '基本周波数';

  @override
  String get catalogParamBasinCount => '吸引域の数';

  @override
  String get catalogParamBetaWeight => 'ベータの重み';

  @override
  String get catalogParamBirthMask => '誕生マスク';

  @override
  String get catalogParamBranchAngle => '分岐角';

  @override
  String get catalogParamBranchDensity => '枝の密度';

  @override
  String get catalogParamBranchPoint => '分岐点';

  @override
  String get catalogParamBranchRatio => '分岐比';

  @override
  String get catalogParamBranchScale => '枝の倍率';

  @override
  String get catalogParamBranchSpread => '枝の広がり';

  @override
  String get catalogParamBulbPower => 'バルブの指数';

  @override
  String get catalogParamC2Imag => 'C2 の虚部';

  @override
  String get catalogParamC2Real => 'C2 の実部';

  @override
  String get catalogParamCImag => 'C の虚部';

  @override
  String get catalogParamCImagLabel => 'C の虚部';

  @override
  String get catalogParamCReal => 'C の実部';

  @override
  String get catalogParamCRealLabel => 'C の実部';

  @override
  String get catalogParamCanopySpread => '樹冠の広がり';

  @override
  String get catalogParamCellJitter => 'セルの揺らぎ';

  @override
  String get catalogParamCellScale => 'セルの倍率';

  @override
  String get catalogParamCellsPerUnit => '単位長あたりのセル数';

  @override
  String get catalogParamChamberGrowth => '小室の成長';

  @override
  String get catalogParamChildDivisor => '子要素の除数';

  @override
  String get catalogParamChildRatio => '子要素の比率';

  @override
  String get catalogParamChildScale => '子要素の倍率';

  @override
  String get catalogParamChirpPeriod => 'チャープ周期';

  @override
  String get catalogParamCircleRadius => '円の半径';

  @override
  String get catalogParamCircles => '円の数';

  @override
  String get catalogParamCoefficientDecay => '係数の減衰';

  @override
  String get catalogParamColorCount => '色数';

  @override
  String get catalogParamColorMode => 'カラーモード';

  @override
  String get catalogParamColorSpeed => '色の変化速度';

  @override
  String get catalogParamColourCycle => '色の周期';

  @override
  String get catalogParamComplexity => '複雑さ';

  @override
  String get catalogParamConformalWarp => '等角変形';

  @override
  String get catalogParamConstant => '定数';

  @override
  String get catalogParamConstantImag => '定数の虚部';

  @override
  String get catalogParamConstantReal => '定数の実部';

  @override
  String get catalogParamControlSeed => '制御用シード';

  @override
  String get catalogParamCoupling => '結合';

  @override
  String get catalogParamCriticalOrbitMode => '臨界軌道モード';

  @override
  String get catalogParamCriticalPerturbation => '臨界点の摂動';

  @override
  String get catalogParamCriticalPointIm => '臨界点の虚部';

  @override
  String get catalogParamCriticalPointRe => '臨界点の実部';

  @override
  String get catalogParamCurvature => '曲率';

  @override
  String get catalogParamCurveMode => '曲線モード';

  @override
  String get catalogParamCutRadius => '切断半径';

  @override
  String get catalogParamDamping => '減衰';

  @override
  String get catalogParamDeformMode => '変形モード';

  @override
  String get catalogParamDegree => '次数';

  @override
  String get catalogParamDensityGain => '密度の増幅率';

  @override
  String get catalogParamDepth => '深さ';

  @override
  String get catalogParamDiffractionMode => '回折モード';

  @override
  String get catalogParamDiffusionU => 'U の拡散';

  @override
  String get catalogParamDiffusionV => 'V の拡散';

  @override
  String get catalogParamDigitBase => '記数法の基数';

  @override
  String get catalogParamDiscSize => '円盤の大きさ';

  @override
  String get catalogParamDiscView => '円盤表示';

  @override
  String get catalogParamDiskTilt => '円盤の傾き';

  @override
  String get catalogParamDispersion => '分散';

  @override
  String get catalogParamDivergenceAngle => '発散角';

  @override
  String get catalogParamDomainWarp => '定義域の変形';

  @override
  String get catalogParamDrosteScale => 'Droste 効果の倍率';

  @override
  String get catalogParamDualCoupling => '二重結合';

  @override
  String get catalogParamEchoScale => '残響の倍率';

  @override
  String get catalogParamEdgeFraction => '辺の比率';

  @override
  String get catalogParamEdgeWeight => '輪郭線の太さ';

  @override
  String get catalogParamEpsilon => 'イプシロン';

  @override
  String get catalogParamEquipotentialBands => '等ポテンシャル帯';

  @override
  String get catalogParamExponentBase => '指数関数の底';

  @override
  String get catalogParamExponentN1 => '指数 n1';

  @override
  String get catalogParamExponentN2 => '指数 n2';

  @override
  String get catalogParamFamilyMix => '系統の混合比';

  @override
  String get catalogParamFeedRate => '供給率';

  @override
  String get catalogParamFiberWinding => '繊維の巻き数';

  @override
  String get catalogParamFieldMode => '場のモード';

  @override
  String get catalogParamFiligree => '透かし模様';

  @override
  String get catalogParamFlowStrength => '流れの強さ';

  @override
  String get catalogParamFoldAxis => '折り返し軸';

  @override
  String get catalogParamFoldLimit => '折り返しの境界';

  @override
  String get catalogParamFoldRotation => '折り返しの回転';

  @override
  String get catalogParamFoldScale => '折り返しの倍率';

  @override
  String get catalogParamFolding => '折り返し';

  @override
  String get catalogParamFoldingVariant => '折り返しの種類';

  @override
  String get catalogParamFractalFormula => 'フラクタルの式';

  @override
  String get catalogParamFriction => '摩擦';

  @override
  String get catalogParamGammaWeight => 'ガンマの重み';

  @override
  String get catalogParamGeneratorCount => '生成元の数';

  @override
  String get catalogParamGraphThickness => 'グラフの太さ';

  @override
  String get catalogParamGratingAperture => '回折格子の開口';

  @override
  String get catalogParamGrowthCenter => '成長の中心';

  @override
  String get catalogParamGrowthSpeed => '成長速度';

  @override
  String get catalogParamGrowthWidth => '成長幅';

  @override
  String get catalogParamHamiltonianEnergy => 'ハミルトニアンのエネルギー';

  @override
  String get catalogParamInnerScale => '内側の倍率';

  @override
  String get catalogParamIntegrationStep => '積分の刻み幅';

  @override
  String get catalogParamIntermittency => '間欠性';

  @override
  String get catalogParamInversionRadius => '反転半径';

  @override
  String get catalogParamInvolutionA => '対合 a';

  @override
  String get catalogParamIterationScheme => '反復法';

  @override
  String get catalogParamJuliaCIm => 'Julia の c の虚部';

  @override
  String get catalogParamJuliaCImaginary => 'Julia の c の虚部';

  @override
  String get catalogParamJuliaCRe => 'Julia の c の実部';

  @override
  String get catalogParamJuliaCReal => 'Julia の c の実部';

  @override
  String get catalogParamJuliaImag => 'Julia の虚部';

  @override
  String get catalogParamJuliaMode => 'Julia モード';

  @override
  String get catalogParamJuliaReal => 'Julia の実部';

  @override
  String get catalogParamJumpRatio => '跳躍比';

  @override
  String get catalogParamJumpiness => '跳ねやすさ';

  @override
  String get catalogParamKeepProbability => '保持確率';

  @override
  String get catalogParamKernelRadius => 'カーネル半径';

  @override
  String get catalogParamKeyframePhase => 'キーフレームの位相';

  @override
  String get catalogParamKillRate => '除去率';

  @override
  String get catalogParamKnotTurns => '結び目の巻き数';

  @override
  String get catalogParamLacunarity => '空隙の偏り';

  @override
  String get catalogParamLambdaIm => 'ラムダの虚部';

  @override
  String get catalogParamLambdaRe => 'ラムダの実部';

  @override
  String get catalogParamLatticeDensity => '格子の密度';

  @override
  String get catalogParamLatticeMode => '格子モード';

  @override
  String get catalogParamLatticeScale => '格子の倍率';

  @override
  String get catalogParamLensMass => 'レンズの質量';

  @override
  String get catalogParamLineThickness => '線の太さ';

  @override
  String get catalogParamLineWeight => '線の太さ';

  @override
  String get catalogParamLoxodromicTwist => '螺旋型変換のねじれ';

  @override
  String get catalogParamMapVariant => '写像の種類';

  @override
  String get catalogParamMinEscapeIterations => '発散判定までの最小反復回数';

  @override
  String get catalogParamMirrorFolds => '鏡映の回数';

  @override
  String get catalogParamMobiusP => 'Möbius 変換の p';

  @override
  String get catalogParamMobiusQ => 'Möbius 変換の q';

  @override
  String get catalogParamMobiusR => 'Möbius 変換の r';

  @override
  String get catalogParamMobiusS => 'Möbius 変換の s';

  @override
  String get catalogParamMode => 'モード';

  @override
  String get catalogParamModulus => '法';

  @override
  String get catalogParamModulusK => '母数 k';

  @override
  String get catalogParamMomentumKickL => '運動量への衝撃 L';

  @override
  String get catalogParamMortality => '死亡率';

  @override
  String get catalogParamMosaicMode => 'モザイクモード';

  @override
  String get catalogParamMotifIdentityFixed => 'モチーフの識別子（固定）';

  @override
  String get catalogParamMotionRate => '動きの速さ';

  @override
  String get catalogParamMultiplier => '乗数';

  @override
  String get catalogParamNesting => '入れ子の深さ';

  @override
  String get catalogParamNewtonDamping => 'Newton 法の減衰';

  @override
  String get catalogParamNodalSharpness => '節の鮮明さ';

  @override
  String get catalogParamNomeQ => '楕円ノーム q';

  @override
  String get catalogParamOffsetImag => 'オフセットの虚部';

  @override
  String get catalogParamOffsetReal => 'オフセットの実部';

  @override
  String get catalogParamOrbitDwell => '軌道の滞在時間';

  @override
  String get catalogParamOrbitSeedIm => '軌道初期値の虚部';

  @override
  String get catalogParamOrbitSeedRe => '軌道初期値の実部';

  @override
  String get catalogParamOrbitalScale => '軌道の倍率';

  @override
  String get catalogParamOrder => '次数';

  @override
  String get catalogParamOrderNu => '次数（nu）';

  @override
  String get catalogParamOuterNoise => '外側のノイズ';

  @override
  String get catalogParamPackingScale => '充填の倍率';

  @override
  String get catalogParamPaletteShift => 'パレットのずれ';

  @override
  String get catalogParamPathMode => '経路モード';

  @override
  String get catalogParamPatternScale => '模様の倍率';

  @override
  String get catalogParamPearlRadius => '真珠の半径';

  @override
  String get catalogParamPetalCount => '花びらの数';

  @override
  String get catalogParamPhase => '位相';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix の c の虚部';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix の c の実部';

  @override
  String get catalogParamPhoenixDegree => 'Phoenix の次数';

  @override
  String get catalogParamPhoenixFeedback => 'Phoenix のフィードバック';

  @override
  String get catalogParamPlaneAngleA => '平面角 A';

  @override
  String get catalogParamPlaneAngleB => '平面角 B';

  @override
  String get catalogParamPlantDiffusion => '植物の拡散';

  @override
  String get catalogParamPoints => '点の数';

  @override
  String get catalogParamPolygonSides => '多角形の辺数';

  @override
  String get catalogParamPolygonSidesP => '多角形の辺数 p';

  @override
  String get catalogParamPolygonSpread => '多角形の広がり';

  @override
  String get catalogParamPolygonsPerVertexQ => '頂点ごとの多角形の数 q';

  @override
  String get catalogParamPolylogOrder => '多重対数関数の次数';

  @override
  String get catalogParamPolynomial => '多項式';

  @override
  String get catalogParamPolynomialDegree => '多項式の次数';

  @override
  String get catalogParamPolynomialOrder => '多項式の次数';

  @override
  String get catalogParamPositionKickK => '位置への衝撃 K';

  @override
  String get catalogParamPowerD => '指数（d）';

  @override
  String get catalogParamPowerM => '指数 m';

  @override
  String get catalogParamPowerN => '指数 n';

  @override
  String get catalogParamPredation => '捕食';

  @override
  String get catalogParamPredatorDeath => '捕食者の死亡';

  @override
  String get catalogParamPredatorDiffusion => '捕食者の拡散';

  @override
  String get catalogParamPresetScale => 'プリセットの倍率';

  @override
  String get catalogParamPreyDiffusion => '被食者の拡散';

  @override
  String get catalogParamPreyGrowth => '被食者の成長';

  @override
  String get catalogParamPrimeP => '素数 p';

  @override
  String get catalogParamQDeformation => 'q 変形';

  @override
  String get catalogParamQuasiFuchsianBend => '擬 Fuchs 群の曲げ';

  @override
  String get catalogParamQuasiperiodicForcing => '準周期的な外力';

  @override
  String get catalogParamRadialRepeats => '放射状の反復数';

  @override
  String get catalogParamRadialSymmetry => '放射対称性';

  @override
  String get catalogParamRadiusRatio => '半径比';

  @override
  String get catalogParamRainfall => '降雨量';

  @override
  String get catalogParamRandomSeed => '乱数シード';

  @override
  String get catalogParamRayDensity => '光線の密度';

  @override
  String get catalogParamRaySteps => '光線の最大ステップ数';

  @override
  String get catalogParamRecursiveDetail => '再帰の細かさ';

  @override
  String get catalogParamRefractoryPeriod => '不応期';

  @override
  String get catalogParamRelaxation => '緩和係数';

  @override
  String get catalogParamResonanceMode => '共鳴モード';

  @override
  String get catalogParamRiddleScale => '穴の分布の倍率';

  @override
  String get catalogParamRidgeMix => '尾根の混合比';

  @override
  String get catalogParamRingCount => '輪の数';

  @override
  String get catalogParamRingRadius => '輪の半径';

  @override
  String get catalogParamRingsPerRing => '輪ごとの小さな輪の数';

  @override
  String get catalogParamRotationPhase => '回転の位相';

  @override
  String get catalogParamRotationRate => '回転速度';

  @override
  String get catalogParamRotationTurns => '回転（周）';

  @override
  String get catalogParamRoughness => '粗さ';

  @override
  String get catalogParamRule => '規則';

  @override
  String get catalogParamSampleRadius => 'サンプリング半径';

  @override
  String get catalogParamSamples => 'サンプル数';

  @override
  String get catalogParamScale => '倍率';

  @override
  String get catalogParamSectionRoll => '断面の回転';

  @override
  String get catalogParamSeed => 'シード';

  @override
  String get catalogParamSeedImaginary => '初期値の虚部';

  @override
  String get catalogParamSeedReal => '初期値の実部';

  @override
  String get catalogParamSeedSize => '種の大きさ';

  @override
  String get catalogParamSeeds => '種の数';

  @override
  String get catalogParamSeriesTerms => '級数の項数';

  @override
  String get catalogParamSeriesWeight => '級数の重み';

  @override
  String get catalogParamSettleSteps => '安定化のステップ数';

  @override
  String get catalogParamShading => '陰影';

  @override
  String get catalogParamShape => '形状';

  @override
  String get catalogParamShapeScale => '形状の倍率';

  @override
  String get catalogParamSharpness => '鮮明さ';

  @override
  String get catalogParamSides => '辺数';

  @override
  String get catalogParamSpeedFactor => '速度倍率';

  @override
  String get catalogParamSphereRadius => '球の半径';

  @override
  String get catalogParamSpin => '自転';

  @override
  String get catalogParamSpiralArmsA => 'らせんの腕 A';

  @override
  String get catalogParamSpiralArmsB => 'らせんの腕 B';

  @override
  String get catalogParamStarPoints => '星の頂点数';

  @override
  String get catalogParamStates => '状態数';

  @override
  String get catalogParamStopChance => '停止確率';

  @override
  String get catalogParamSturmianSlope => 'Sturm 語の傾き';

  @override
  String get catalogParamSubstitutionSequence => '置換列';

  @override
  String get catalogParamSurvivalMask => '生存マスク';

  @override
  String get catalogParamSymmetry => '対称性';

  @override
  String get catalogParamSymmetryM => '対称性 m';

  @override
  String get catalogParamSymmetryOrder => '対称性の次数';

  @override
  String get catalogParamSystemVariant => '系の種類';

  @override
  String get catalogParamTermAAmplitude => '項 A の振幅';

  @override
  String get catalogParamTermAPower => '項 A の指数';

  @override
  String get catalogParamTermDAmplitude => '項 D の振幅';

  @override
  String get catalogParamTermDPower => '項 D の指数';

  @override
  String get catalogParamTermGAmplitude => '項 G の振幅';

  @override
  String get catalogParamTermGPower => '項 G の指数';

  @override
  String get catalogParamThetaFamily => 'テータ関数の種類';

  @override
  String get catalogParamThreshold => 'しきい値';

  @override
  String get catalogParamThueMorseRows => 'Thue-Morse 列の行数';

  @override
  String get catalogParamTileMotif => 'タイルの模様';

  @override
  String get catalogParamTilePhase => 'タイルの位相';

  @override
  String get catalogParamTileScale => 'タイルの倍率';

  @override
  String get catalogParamTileShape => 'タイルの形';

  @override
  String get catalogParamTilesAroundVertex => '頂点を囲むタイル数';

  @override
  String get catalogParamTilt => '傾き';

  @override
  String get catalogParamTipScale => '先端の倍率';

  @override
  String get catalogParamTongueMode => '舌状領域のモード';

  @override
  String get catalogParamTraceImag => 'トレースの虚部';

  @override
  String get catalogParamTraceReal => 'トレースの実部';

  @override
  String get catalogParamTrackedRoot => '追跡する根';

  @override
  String get catalogParamTrapImag => 'トラップの虚部';

  @override
  String get catalogParamTrapMode => 'トラップモード';

  @override
  String get catalogParamTrapReal => 'トラップの実部';

  @override
  String get catalogParamTurnsPerTurn => '1周あたりの巻き数';

  @override
  String get catalogParamTwist => 'ねじれ';

  @override
  String get catalogParamVariant => '種類';

  @override
  String get catalogParamVariant0Pascal1Ulam => '種類（0：Pascal、1：Ulam）';

  @override
  String get catalogParamVariation => '変形';

  @override
  String get catalogParamVertices => '頂点数';

  @override
  String get catalogParamViewMode => '表示モード';

  @override
  String get catalogParamVolumeSteps => '体積描画のステップ数';

  @override
  String get catalogParamWalkerJitter => '歩行粒子の揺らぎ';

  @override
  String get catalogParamWarpStrength => 'ゆがみの強さ';

  @override
  String get catalogParamWaterDiffusion => '水の拡散';

  @override
  String get catalogParamWindowAngle => '窓の角度';

  @override
  String get catalogParamWireScale => 'ワイヤーの倍率';

  @override
  String get catalogParamWireWidth => 'ワイヤーの幅';

  @override
  String get catalogParamYScale => 'y 方向の倍率';

  @override
  String get catalogPreset3DFractalRelief => '3D フラクタルの浮き彫り';

  @override
  String get catalogPresetAngryRelief => '怒りの浮き彫り';

  @override
  String get catalogPresetArmada => '大艦隊';

  @override
  String get catalogPresetAshFlame => '灰と炎';

  @override
  String get catalogPresetAsymmetricN5M2 => '非対称（n=5,m=2）';

  @override
  String get catalogPresetAuroraBorealis => '北のオーロラ';

  @override
  String get catalogPresetAxis => '軸';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Barnsley J1 の浮き彫り';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Barnsley J2 の浮き彫り';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Barnsley J3 の浮き彫り';

  @override
  String get catalogPresetBasReliefDawn => '薄浮き彫り：夜明け';

  @override
  String get catalogPresetBasReliefDusk => '薄浮き彫り：夕暮れ';

  @override
  String get catalogPresetBasReliefForge => '薄浮き彫り：鍛冶場';

  @override
  String get catalogPresetBasReliefHull => '薄浮き彫り：船体';

  @override
  String get catalogPresetBasReliefIron => '薄浮き彫り：鉄';

  @override
  String get catalogPresetBasReliefJade => '薄浮き彫り：翡翠';

  @override
  String get catalogPresetBasReliefKnot => '薄浮き彫り：結び目';

  @override
  String get catalogPresetBasReliefMoonlit => '薄浮き彫り：月明かり';

  @override
  String get catalogPresetBasReliefPlains => '薄浮き彫り：平原';

  @override
  String get catalogPresetBasReliefQuad => '薄浮き彫り：四重奏';

  @override
  String get catalogPresetBasReliefQuint => '薄浮き彫り：五重奏';

  @override
  String get catalogPresetBasReliefSeahorse => '薄浮き彫り：タツノオトシゴ';

  @override
  String get catalogPresetBasReliefStampede => '薄浮き彫り：群れの疾走';

  @override
  String get catalogPresetBasReliefStorm => '薄浮き彫り：嵐';

  @override
  String get catalogPresetBasReliefSunrise => '薄浮き彫り：日の出';

  @override
  String get catalogPresetBasReliefTrine => '薄浮き彫り：三重奏';

  @override
  String get catalogPresetBicomplexRelief => '双複素数の浮き彫り';

  @override
  String get catalogPresetBiomorphRelief => '生物形態の浮き彫り';

  @override
  String get catalogPresetBlaschkeRelief => 'Blaschke の浮き彫り';

  @override
  String get catalogPresetBoundaryGlow => '光る境界';

  @override
  String get catalogPresetBoundedSphere => '有界な球';

  @override
  String get catalogPresetBranching => '枝分かれ';

  @override
  String get catalogPresetBreathingForm => '呼吸する形';

  @override
  String get catalogPresetBulbilCluster => 'むかごの房';

  @override
  String get catalogPresetBulletShotRelief => '弾痕の浮き彫り';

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
  String get catalogPresetCactusRelief => 'サボテンの浮き彫り';

  @override
  String get catalogPresetCantorCircles => 'Cantor の円群';

  @override
  String get catalogPresetCarRoadRelief => '車道の浮き彫り';

  @override
  String get catalogPresetCathedral => '大聖堂';

  @override
  String get catalogPresetChebyshevRelief => 'Chebyshev の浮き彫り';

  @override
  String get catalogPresetClassicBulb => '定番のバルブ';

  @override
  String get catalogPresetClassicM3 => '標準 m=3';

  @override
  String get catalogPresetCleanY20 => '澄んだ Y20';

  @override
  String get catalogPresetCloseUp => '拡大図';

  @override
  String get catalogPresetCollatzRelief => 'Collatz の浮き彫り';

  @override
  String get catalogPresetCompactWirebox => '小さなワイヤーの箱';

  @override
  String get catalogPresetContusedFieldsRelief => '傷ついた野原の浮き彫り';

  @override
  String get catalogPresetCoralReef => 'サンゴ礁';

  @override
  String get catalogPresetCoshRelief => '双曲線余弦の浮き彫り';

  @override
  String get catalogPresetCosineRelief => '余弦の浮き彫り';

  @override
  String get catalogPresetCosmicRebirth => '宇宙の再生';

  @override
  String get catalogPresetCosmicWeb => '宇宙の網';

  @override
  String get catalogPresetCowlickRelief => 'つむじの浮き彫り';

  @override
  String get catalogPresetCrazybrotRelief => 'Crazybrot の浮き彫り';

  @override
  String get catalogPresetCrossBasins => '十字の吸引域';

  @override
  String get catalogPresetCrystal => '結晶';

  @override
  String get catalogPresetCrystalCathedral => '水晶の大聖堂';

  @override
  String get catalogPresetCrystalPyramid => '水晶のピラミッド';

  @override
  String get catalogPresetCubicBasins => '3次の吸引域';

  @override
  String get catalogPresetCurvatureBands => '曲率の帯';

  @override
  String get catalogPresetCurvatureRelief => '曲率の浮き彫り';

  @override
  String get catalogPresetCymbalLace => 'シンバルのレース';

  @override
  String get catalogPresetDamagedDoubleBrotRelief => '壊れた DoubleBrot の浮き彫り';

  @override
  String get catalogPresetDecagonalBoundary => '十角形の境界';

  @override
  String get catalogPresetDeepOcean => '深い海';

  @override
  String get catalogPresetDeepSeaWreck => '深海の沈没船';

  @override
  String get catalogPresetDeepSlice => '深部の断面';

  @override
  String get catalogPresetDeepSpiral => '深いらせん';

  @override
  String get catalogPresetDeepTrap => '深いトラップ';

  @override
  String get catalogPresetDendrite => '樹枝状結晶';

  @override
  String get catalogPresetDendriteGrowth => '樹枝状結晶の成長';

  @override
  String get catalogPresetDenseStripe => '密な縞模様';

  @override
  String get catalogPresetDouadyRabbit => 'Douady のウサギ';

  @override
  String get catalogPresetDragonGlow => '竜の輝き';

  @override
  String get catalogPresetDragonRelief => '竜の浮き彫り';

  @override
  String get catalogPresetDragonSBreath => '竜の息吹';

  @override
  String get catalogPresetDrillRelief => 'ドリルの浮き彫り';

  @override
  String get catalogPresetDruidRelief => 'ドルイドの浮き彫り';

  @override
  String get catalogPresetDuckyRelief => 'アヒルの浮き彫り';

  @override
  String get catalogPresetEatenRelief => '食い跡の浮き彫り';

  @override
  String get catalogPresetElectricStorm => '雷嵐';

  @override
  String get catalogPresetElephantValley => 'ゾウの谷';

  @override
  String get catalogPresetEmberGlow => '残り火の輝き';

  @override
  String get catalogPresetEmberKnot => '残り火の結び目';

  @override
  String get catalogPresetEmberVault => '残り火の天蓋';

  @override
  String get catalogPresetEmbossedJulia => 'Julia の浮き彫り';

  @override
  String get catalogPresetEmbossedPhoenix => 'Phoenix の浮き彫り';

  @override
  String get catalogPresetEmission => '放射';

  @override
  String get catalogPresetExactOverlap => '完全な重なり';

  @override
  String get catalogPresetExponentialRelief => '指数関数の浮き彫り';

  @override
  String get catalogPresetFatouRelief => 'Fatou の浮き彫り';

  @override
  String get catalogPresetFeatherRelief => '羽根の浮き彫り';

  @override
  String get catalogPresetFeatheredWings => '羽毛に覆われた翼';

  @override
  String get catalogPresetFilamentJuliaRelief => '糸状 Julia の浮き彫り';

  @override
  String get catalogPresetFilamentRelief => '繊維の浮き彫り';

  @override
  String get catalogPresetFilamentStorm => '糸の嵐';

  @override
  String get catalogPresetFineDetail => '微細な模様';

  @override
  String get catalogPresetFirePentagon => '炎の五角形';

  @override
  String get catalogPresetFirebird => '火の鳥';

  @override
  String get catalogPresetFishRelief => '魚の浮き彫り';

  @override
  String get catalogPresetFlameRelief => '炎の浮き彫り';

  @override
  String get catalogPresetFoldRelief => '折り目の浮き彫り';

  @override
  String get catalogPresetFoldedSpace => '折り畳んだ空間';

  @override
  String get catalogPresetFullSet => '集合全体';

  @override
  String get catalogPresetGhostShip => '幽霊船';

  @override
  String get catalogPresetGlynnRelief => 'Glynn の浮き彫り';

  @override
  String get catalogPresetGoldenBubbles => '黄金の泡';

  @override
  String get catalogPresetGoldenOrnaments => '黄金の装飾';

  @override
  String get catalogPresetHalfPowerRelief => '半乗の浮き彫り';

  @override
  String get catalogPresetHerdRelief => '群れの浮き彫り';

  @override
  String get catalogPresetHornRelief => '角の浮き彫り';

  @override
  String get catalogPresetHorseshoeKaleidoscope => '馬蹄形の万華鏡';

  @override
  String get catalogPresetIceCrystal => '氷の結晶';

  @override
  String get catalogPresetIceLantern => '氷の灯籠';

  @override
  String get catalogPresetInfernoBox => '業火の箱';

  @override
  String get catalogPresetInfernoCore => '業火の核';

  @override
  String get catalogPresetInverseMandelbrotRelief => '逆 Mandelbrot の浮き彫り';

  @override
  String get catalogPresetJuliaFilaments => 'Julia の糸';

  @override
  String get catalogPresetLaceRosette => 'レースの花飾り';

  @override
  String get catalogPresetLambdaRelief => 'ラムダの浮き彫り';

  @override
  String get catalogPresetLambertWRelief => 'Lambert W の浮き彫り';

  @override
  String get catalogPresetLatticeCrown => '格子の冠';

  @override
  String get catalogPresetLichenPattern => '地衣類の模様';

  @override
  String get catalogPresetLightningRelief => '稲妻の浮き彫り';

  @override
  String get catalogPresetLightningStrike => '落雷';

  @override
  String get catalogPresetLightningTree => '稲妻の木';

  @override
  String get catalogPresetMagnetIIRelief => 'Magnet II の浮き彫り';

  @override
  String get catalogPresetMagnetRelief => 'Magnet の浮き彫り';

  @override
  String get catalogPresetMandalaFence => '曼荼羅の垣根';

  @override
  String get catalogPresetManowarRelief => 'Manowar の浮き彫り';

  @override
  String get catalogPresetMastRigging => '帆柱と索具';

  @override
  String get catalogPresetMembraneGlow => '光る膜';

  @override
  String get catalogPresetMidnightPhoenix => '真夜中の Phoenix';

  @override
  String get catalogPresetMiniMandelbrot => '小さな Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => '鏡の浮き彫り';

  @override
  String get catalogPresetNecklaceRelief => '首飾りの浮き彫り';

  @override
  String get catalogPresetNecklaceRing => '首飾りの輪';

  @override
  String get catalogPresetNeonVoyage => 'ネオンの航海';

  @override
  String get catalogPresetNovaClassic => '標準の Nova';

  @override
  String get catalogPresetNovaSpiral => 'Nova のらせん';

  @override
  String get catalogPresetOcticBoundary => '8次の境界';

  @override
  String get catalogPresetOcticCrown => '8次の冠';

  @override
  String get catalogPresetOpeningRosette => '開く花飾り';

  @override
  String get catalogPresetOrganicFlow => '有機的な流れ';

  @override
  String get catalogPresetOverRelaxed => '過緩和';

  @override
  String get catalogPresetPearlNecklace => '真珠の首飾り';

  @override
  String get catalogPresetPentagonalBasins => '五角形の吸引域';

  @override
  String get catalogPresetPlane2070 => '平面 20/70';

  @override
  String get catalogPresetPlane35115 => '平面 35/115';

  @override
  String get catalogPresetPlane7020 => '平面 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'プラズマのシート';

  @override
  String get catalogPresetPlateFigure => '板の模様';

  @override
  String get catalogPresetPowerSumRelief => 'べき和の浮き彫り';

  @override
  String get catalogPresetPrairieThunder => '草原の雷鳴';

  @override
  String get catalogPresetPrisonRelief => '牢獄の浮き彫り';

  @override
  String get catalogPresetQuadSymmetry => '4回対称';

  @override
  String get catalogPresetQuadraticBody => '2次の立体';

  @override
  String get catalogPresetQuantumJellyfish => '量子クラゲ';

  @override
  String get catalogPresetQuarticAttraction => '4次の引力';

  @override
  String get catalogPresetQuarticRings => '4次の輪';

  @override
  String get catalogPresetQuaternionRelief => '四元数の浮き彫り';

  @override
  String get catalogPresetRationalMapRelief => '有理写像の浮き彫り';

  @override
  String get catalogPresetRationalRelief => '有理関数の浮き彫り';

  @override
  String get catalogPresetRauzyWindow => 'Rauzy の窓';

  @override
  String get catalogPresetRelaxed => '緩和あり';

  @override
  String get catalogPresetRelaxedQuartic => '緩和した4次式';

  @override
  String get catalogPresetRelief => '℘ の浮き彫り';

  @override
  String get catalogPresetReliefGlow => '浮き彫りの輝き';

  @override
  String get catalogPresetRising => '上昇';

  @override
  String get catalogPresetRookMod2 => 'ルーク mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'サファイアの四つ葉';

  @override
  String get catalogPresetSeahorseValley => 'タツノオトシゴの谷';

  @override
  String get catalogPresetSharkFinRelief => 'サメの背びれの浮き彫り';

  @override
  String get catalogPresetSiegelDisk => 'Siegel 円板';

  @override
  String get catalogPresetSimonbrotRelief => 'Simonbrot の浮き彫り';

  @override
  String get catalogPresetSinZ2Relief => 'sin(z²) の浮き彫り';

  @override
  String get catalogPresetSineMandelbrotRelief => '正弦 Mandelbrot の浮き彫り';

  @override
  String get catalogPresetSineRelief => '正弦の浮き彫り';

  @override
  String get catalogPresetSingularityRelief => '特異点の浮き彫り';

  @override
  String get catalogPresetSinhRelief => '双曲線正弦の浮き彫り';

  @override
  String get catalogPresetSolarFlare => '太陽フレア';

  @override
  String get catalogPresetSpaceFractalRelief => '宇宙フラクタルの浮き彫り';

  @override
  String get catalogPresetSpiderRelief => 'クモの浮き彫り';

  @override
  String get catalogPresetSpikyVariant => 'とげのある変種';

  @override
  String get catalogPresetSpiralArms => 'らせんの腕';

  @override
  String get catalogPresetSpiralGalaxy => '渦巻銀河';

  @override
  String get catalogPresetSpiralWeb => 'らせんの網';

  @override
  String get catalogPresetSplitComplexRelief => '分解型複素数の浮き彫り';

  @override
  String get catalogPresetSquareLattice => '正方格子';

  @override
  String get catalogPresetSquaresMod2 => '平方数 mod 2';

  @override
  String get catalogPresetStoneFold => '石のひだ';

  @override
  String get catalogPresetStripeRelief => '縞の浮き彫り';

  @override
  String get catalogPresetSwirlTriad => '三つの渦';

  @override
  String get catalogPresetSymmetric => '対称';

  @override
  String get catalogPresetSymmetricN3M3 => '対称（n=3,m=3）';

  @override
  String get catalogPresetTIARelief => 'TIA の浮き彫り';

  @override
  String get catalogPresetTalisRelief => 'Talis の浮き彫り';

  @override
  String get catalogPresetTangentRelief => '正接の浮き彫り';

  @override
  String get catalogPresetTanhRelief => '双曲線正接の浮き彫り';

  @override
  String get catalogPresetTessarineRelief => 'テサリン数の浮き彫り';

  @override
  String get catalogPresetTetrationRelief => '反復累乗の浮き彫り';

  @override
  String get catalogPresetTheVessel => '船';

  @override
  String get catalogPresetThreeBasins => '三つの吸引域';

  @override
  String get catalogPresetThreeRoots => '三つの根';

  @override
  String get catalogPresetToroidalFold => 'トーラス状の折り返し';

  @override
  String get catalogPresetTrefoilBasins => '三つ葉の吸引域';

  @override
  String get catalogPresetTripleHorn => '三本の角';

  @override
  String get catalogPresetTwinHourglass => '双子の砂時計';

  @override
  String get catalogPresetTwoAndHalfRelief => '2.5乗の浮き彫り';

  @override
  String get catalogPresetUndefinedRelief => '未定義の浮き彫り';

  @override
  String get catalogPresetVaseRelief => '花瓶の浮き彫り';

  @override
  String get catalogPresetVeil => '薄絹';

  @override
  String get catalogPresetVioletCathedral => '紫の大聖堂';

  @override
  String get catalogPresetVioletShell => '紫の貝殻';

  @override
  String get catalogPresetVirialRelief => 'ビリアルの浮き彫り';

  @override
  String get catalogPresetVolcanicAsh => '火山灰';

  @override
  String get catalogPresetWeierstrassRelief => 'Weierstrass の浮き彫り';

  @override
  String get catalogPresetWhiteCore => '白い核';

  @override
  String get catalogPresetWovenShell => '編み上げた殻';

  @override
  String get catalogPresetZetaRelief => 'ゼータ関数の浮き彫り';

  @override
  String get catalogPresetZirconZityRelief => 'Zircon Zity の浮き彫り';

  @override
  String get catalogTitle34LifeB34S34 => '3/4 ライフ B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking => 'Apollonius の球充填（3D）';

  @override
  String get catalogTitleAbelianSandpile => '可換砂山モデル';

  @override
  String get catalogTitleAirplaneJulia => '飛行機型 Julia';

  @override
  String get catalogTitleAizawaAttractor => 'Aizawa アトラクター';

  @override
  String get catalogTitleAlternatedIteration => '交互反復';

  @override
  String get catalogTitleAmazingBox => '驚異の箱';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Ammann-Beenker の平面充填';

  @override
  String get catalogTitleAnnealB4678S35678 => '焼きなまし B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => '反 Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Apollonius の円充填';

  @override
  String get catalogTitleArneodoAttractor => 'Arneodo アトラクター';

  @override
  String get catalogTitleArnoldSCatMap => 'Arnold の猫写像';

  @override
  String get catalogTitleArnoldTonguesCircleMap => 'Arnold の舌／円写像';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Arnoux-Rauzy フラクタル';

  @override
  String get catalogTitleAstralSigilLoom => '星の紋章を織る機';

  @override
  String get catalogTitleAstroidFractal => 'アステロイド曲線のフラクタル';

  @override
  String get moduleDla3d => '3次元拡散律速凝集';

  @override
  String get dlaSites => '格子点数';

  @override
  String get dlaBudget => '移動回数の上限';

  @override
  String get dlaTruncated => '移動回数の上限に到達';

  @override
  String get mathDla3d => '有限格子上でランダムに動く粒子が隣の面に付着します。';

  @override
  String get moduleCubicQuaternionJulia => '3次四元数ジュリア集合';

  @override
  String get mathFiniteConstruction => '有限回の構成であり、無限のフラクタルではありません。';

  @override
  String get mathOrbitSample => '単一の軌道から有限個の点だけを表示します。';

  @override
  String get mathSeparatedCircles => '隣り合う円は離れており、接していません。';

  @override
  String get mathPixelOrbitLimits =>
      '各ピクセルを始点に有限回だけ軌道を計算します。アトラクター全体を描いたものではありません。';

  @override
  String get mathSteffensen => 'ステフェンセン法';

  @override
  String get mathElementaryLimits =>
      '閉形式の式を使うのはルール 90 と 150 だけです。他のルールではテクスチャを使います。';

  @override
  String get mathRuleTexture =>
      'シェーダーが描くのは手続き的に生成したテクスチャであり、このルールに従う時間発展ではありません。';

  @override
  String get mathZetaNewtonLimits => '有限個の項を使ったゼータ関数の近似です。色は収束の証明にはなりません';

  @override
  String get mathAizawaLimits => '数値計算で求めた6本の短い軌道を平面に投影します。';

  @override
  String get mathRayMarching => 'レイマーチング';

  @override
  String get mathRayMarchingLimits => 'レイマーチングでは、反復回数に一定の上限を設けて距離を推定します。';

  @override
  String get mathCubicQuaternionLimits =>
      '解像度には限りがあります。レイの刻み幅より細い部分は表示されないことがあります。';

  @override
  String get moduleMengerSection => '4次元メンガースポンジの断面';

  @override
  String get paramMengerSlice => '断面 k';

  @override
  String get mathMengerSection =>
      '各段階で3進数の桁が1になる軸は最大1つです。どの断面にも角が残ります。空に見えたら表示をリセットしてください。';

  @override
  String get moduleBakerMap => 'パン屋の写像（単位正方形）';

  @override
  String get mathBakerLimits => '引き伸ばして重ねます。赤と緑は最終座標を表します。正方形の外の点は表示しません。';

  @override
  String get catalogTitleBakerWanderingDomainMap => 'Baker 写像／遊走領域をもつ写像';

  @override
  String get catalogTitleBarnsleyFern => 'Barnsley のシダ';

  @override
  String get catalogTitleBasilicaJulia => '聖堂型 Julia';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap => '吸引域のエントロピー／不確かさの分布';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Bedford-McMullen の絨毯';

  @override
  String get catalogTitleBenesiFractal => 'Benesi フラクタル';

  @override
  String get catalogTitleBesselZeroField => 'Bessel 関数の零点分布';

  @override
  String get catalogTitleBicomplexMandelbrot => '双複素数 Mandelbrot';

  @override
  String get catalogTitleBifurcationDiagramExplorer => '分岐図の探索';

  @override
  String get catalogTitleBiomorph => '生物形態';

  @override
  String get catalogTitleBlaschkeProduct => 'Blaschke 積';

  @override
  String get catalogTitleBogdanovMap => 'Bogdanov 写像';

  @override
  String get catalogTitleBoualiAttractor => 'Bouali アトラクター';

  @override
  String get catalogTitleBranchSelectedPowerZ05C => '分枝指定のべき関数 z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C => '分枝指定のべき関数 z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C => '分枝指定のべき関数 z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C => '分枝指定のべき関数 z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C => '分枝指定のべき関数 z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C => '分枝指定のべき関数 z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C => '分枝指定のべき関数 z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C => '分枝指定のべき関数 z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C => '分枝指定のべき関数 z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => '枝分かれする木（3D）';

  @override
  String get catalogTitleBrianSBrain => 'Brian の脳';

  @override
  String get catalogTitleBroccoliJulia => 'ブロッコリー型 Julia';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot（近似）';

  @override
  String get catalogTitleBuddhabrotFull => '完全版 Buddhabrot';

  @override
  String get catalogTitleBuffaloCubic => '3次 Buffalo';

  @override
  String get catalogTitleBuffaloCubicJulia => '3次 Buffalo Julia';

  @override
  String get catalogTitleBuffaloPower7 => '7乗 Buffalo';

  @override
  String get catalogTitleBugsB3567S15678 => '虫 B3567/S15678';

  @override
  String get catalogTitleBulbils => 'むかご';

  @override
  String get catalogTitleBulletShot => '弾痕';

  @override
  String get catalogTitleBurkeShawAttractor => 'Burke-Shaw アトラクター';

  @override
  String get catalogTitleBurningShip4 => 'Burning Ship ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'Burning Ship⁴ Julia';

  @override
  String get catalogTitleBurningShip5 => 'Burning Ship ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'Burning Ship⁵ Julia';

  @override
  String get catalogTitleBurningShip6 => 'Burning Ship⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'Burning Ship⁶ Julia';

  @override
  String get catalogTitleBurningShipCubicJulia => '3次 Burning Ship Julia';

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
  String get catalogTitleBurningShipJulia => 'Burning Ship Julia';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'Burning Ship の対数極座標による平面充填';

  @override
  String get catalogTitleBurningShipPower7 => '7乗 Burning Ship';

  @override
  String get catalogTitleBurningShipPower7Julia => '7乗 Burning Ship Julia';

  @override
  String get catalogTitleBurningShipZ15 => 'Burning Ship z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Burning Ship z^2.5';

  @override
  String get catalogTitleCactusFractal => 'サボテンのフラクタル';

  @override
  String get catalogTitleCactusJulia => 'サボテン型 Julia';

  @override
  String get catalogTitleCantorCrossCrystal => 'Cantor の十字結晶';

  @override
  String get catalogTitleCantorDust => 'Cantor の塵';

  @override
  String get catalogTitleCantorDust3D => 'Cantor の塵（3D）';

  @override
  String get catalogTitleCantorSet => 'Cantor 集合';

  @override
  String get catalogTitleCarRoad => '車道';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'カリフラワー状のバルブをもつ Julia';

  @override
  String get catalogTitleCayleyGraphFractal => 'Cayley グラフのフラクタル';

  @override
  String get catalogTitleCelticCubic => '3次 Celtic';

  @override
  String get catalogTitleCelticCubicJulia => '3次 Celtic Julia';

  @override
  String get catalogTitleCelticHeart => 'Celtic のハート';

  @override
  String get catalogTitleCelticPower7 => '7乗 Celtic';

  @override
  String get catalogTitleCentrallySymmetricJulia => '中心対称の Julia';

  @override
  String get catalogTitleCesaroFractal => 'Cesàro フラクタル';

  @override
  String get catalogTitleChairTiling => '椅子形の平面充填';

  @override
  String get catalogTitleChebyshevFractal => 'Chebyshev フラクタル';

  @override
  String get catalogTitleChebyshevHalleyParam => 'Chebyshev-Halley 法のパラメータ';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Chebyshev の節線の灯籠';

  @override
  String get catalogTitleChenAttractor => 'Chen アトラクター';

  @override
  String get catalogTitleChenLeeAttractor => 'Chen-Lee アトラクター';

  @override
  String get catalogTitleChladniNodalField => 'Chladni の節線分布';

  @override
  String get catalogTitleChromaticArachnidLattice => '色鮮やかなクモの巣格子';

  @override
  String get catalogTitleChuaSCircuit => 'Chua 回路';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll => 'Chua 回路の二重らせん';

  @override
  String get catalogTitleCircleInversionGasket => '円反転による円充填';

  @override
  String get catalogTitleCircleMapLyapunov => '円写像の Lyapunov 指数';

  @override
  String get catalogTitleCirclePackingConformalMap => '円充填による等角写像';

  @override
  String get catalogTitleCliffordArms => 'Clifford の腕';

  @override
  String get catalogTitleCliffordAttractor => 'Clifford アトラクター';

  @override
  String get catalogTitleCliffordButterfly => 'Clifford の蝶';

  @override
  String get catalogTitleCliffordCoral => 'Clifford のサンゴ';

  @override
  String get catalogTitleCliffordCrystal => 'Clifford の結晶';

  @override
  String get catalogTitleCliffordDisk => 'Clifford の円板';

  @override
  String get catalogTitleCliffordDunes => 'Clifford の砂丘';

  @override
  String get catalogTitleCliffordFan => 'Clifford の扇';

  @override
  String get catalogTitleCliffordFlame => 'Clifford の炎';

  @override
  String get catalogTitleCliffordFlower => 'Clifford の花';

  @override
  String get catalogTitleCliffordGalaxy => 'Clifford の銀河';

  @override
  String get catalogTitleCliffordHearts => 'Clifford のハート';

  @override
  String get catalogTitleCliffordInfinity => 'Clifford の無限大';

  @override
  String get catalogTitleCliffordKnot => 'Clifford の結び目';

  @override
  String get catalogTitleCliffordLace => 'Clifford のレース';

  @override
  String get catalogTitleCliffordMist => 'Clifford の霧';

  @override
  String get catalogTitleCliffordMoth => 'Clifford の蛾';

  @override
  String get catalogTitleCliffordNebula => 'Clifford の星雲';

  @override
  String get catalogTitleCliffordOcean => 'Clifford の海';

  @override
  String get catalogTitleCliffordRibbon => 'Clifford のリボン';

  @override
  String get catalogTitleCliffordRose => 'Clifford のバラ';

  @override
  String get catalogTitleCliffordScroll => 'Clifford の巻物';

  @override
  String get catalogTitleCliffordShell => 'Clifford の貝殻';

  @override
  String get catalogTitleCliffordSpirals => 'Clifford のらせん';

  @override
  String get catalogTitleCliffordStar => 'Clifford の星';

  @override
  String get catalogTitleCliffordSwirl => 'Clifford の渦巻き';

  @override
  String get catalogTitleCliffordTendrils => 'Clifford の巻きひげ';

  @override
  String get catalogTitleCliffordTornado => 'Clifford の竜巻';

  @override
  String get catalogTitleCliffordTorus => 'Clifford トーラス';

  @override
  String get catalogTitleCliffordVeil => 'Clifford の薄絹';

  @override
  String get catalogTitleCliffordVortex => 'Clifford の渦';

  @override
  String get catalogTitleCliffordWeb => 'Clifford の網';

  @override
  String get catalogTitleCliffordWhirl => 'Clifford の旋回';

  @override
  String get catalogTitleCoagulationsB378S => '凝集 B378/S';

  @override
  String get catalogTitleCoiledCoil => '二重らせん';

  @override
  String get catalogTitleCollatzFractal => 'Collatz フラクタル';

  @override
  String get catalogTitleComplexHenonJuliaSlice => '複素 Hénon Julia の断面';

  @override
  String get catalogTitleContusedFields => '傷ついた野原';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 => 'Conway のライフゲーム B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'サンゴの成長（2D）';

  @override
  String get catalogTitleCoralGrowth3D => 'サンゴの成長（3D）';

  @override
  String get catalogTitleCosecantJulia => '余割 Julia';

  @override
  String get catalogTitleCosecantMandelbrot => '余割 Mandelbrot';

  @override
  String get catalogTitleCoshJulia => '双曲線余弦 Julia';

  @override
  String get catalogTitleCoshMandelbrot => '双曲線余弦 Mandelbrot';

  @override
  String get catalogTitleCosineJulia => '余弦 Julia';

  @override
  String get catalogTitleCosineMandelbrot => '余弦 Mandelbrot';

  @override
  String get catalogTitleCotangentJulia => '余接 Julia';

  @override
  String get catalogTitleCotangentMandelbrot => '余接 Mandelbrot';

  @override
  String get catalogTitleCoulletAttractor => 'Coullet アトラクター';

  @override
  String get catalogTitleCoulletSystem => 'Coullet 系';

  @override
  String get catalogTitleCoupledLogisticMapLattice => '結合ロジスティック写像格子';

  @override
  String get catalogTitleCubeFlake => '立方体の雪片';

  @override
  String get catalogTitleCubicBurningShip => '3次 Burning Ship';

  @override
  String get catalogTitleCubicConnectednessLocus => '3次式の連結性軌跡';

  @override
  String get catalogTitleCurvatureChaosGame => '曲率のカオスゲーム';

  @override
  String get catalogTitleCyclicCA => '巡回型 CA';

  @override
  String get catalogTitleCyclicCAN16 => '巡回型 CA（n=16）';

  @override
  String get catalogTitleCyclicCAN4 => '巡回型 CA（n=4）';

  @override
  String get catalogTitleCyclicCellularAutomaton => '巡回型セルオートマトン';

  @override
  String get catalogTitleCyclosorusFern => 'Cyclosorus 属のシダ';

  @override
  String get catalogTitleDLAApproximation => 'DLA（近似）';

  @override
  String get catalogTitleDadrasAttractor => 'Dadras アトラクター';

  @override
  String get catalogTitleDamagedDoubleBrot => '壊れた DoubleBrot';

  @override
  String get catalogTitleDampedNewton => '減衰 Newton 法';

  @override
  String get catalogTitleDayAndNightB3678S34678 => '昼と夜 B3678/S34678';

  @override
  String get catalogTitleDayNight => '昼と夜';

  @override
  String get catalogTitleDeJongButterfly => 'de Jong の蝶';

  @override
  String get catalogTitleDeJongCascade => 'de Jong の滝';

  @override
  String get catalogTitleDeJongClassic => '標準の de Jong';

  @override
  String get catalogTitleDeJongCloud => 'de Jong の雲';

  @override
  String get catalogTitleDeJongCoral => 'de Jong のサンゴ';

  @override
  String get catalogTitleDeJongCrescent => 'de Jong の三日月';

  @override
  String get catalogTitleDeJongDouble => '二重の de Jong';

  @override
  String get catalogTitleDeJongEye => 'de Jong の目';

  @override
  String get catalogTitleDeJongFiligree => 'de Jong の透かし模様';

  @override
  String get catalogTitleDeJongFlame => 'de Jong の炎';

  @override
  String get catalogTitleDeJongFlow => 'de Jong の流れ';

  @override
  String get catalogTitleDeJongHurricane => 'de Jong の暴風';

  @override
  String get catalogTitleDeJongLeaf => 'de Jong の葉';

  @override
  String get catalogTitleDeJongMaze => 'de Jong の迷路';

  @override
  String get catalogTitleDeJongMesh => 'de Jong の網目';

  @override
  String get catalogTitleDeJongPeacock => 'de Jong のクジャク';

  @override
  String get catalogTitleDeJongPetals => 'de Jong の花びら';

  @override
  String get catalogTitleDeJongRibbon => 'de Jong のリボン';

  @override
  String get catalogTitleDeJongSpirals => 'de Jong のらせん';

  @override
  String get catalogTitleDeJongStorm => 'de Jong の嵐';

  @override
  String get catalogTitleDeJongWeb => 'de Jong のクモの巣';

  @override
  String get catalogTitleDeJongWhirlpool => 'de Jong の渦潮';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily => 'de Rham の自己アフィン曲線族';

  @override
  String get catalogTitleDedekindEtaFractalField => 'Dedekind イータ関数のフラクタル場';

  @override
  String get catalogTitleDeltoidFractal => '三尖点曲線のフラクタル';

  @override
  String get catalogTitleDendriteJulia => '樹枝状の Julia';

  @override
  String get catalogTitleDendriticTreeJulia => '樹形の Julia';

  @override
  String get catalogTitleDequanLiAttractor => 'Dequan Li アトラクター';

  @override
  String get catalogTitleDielectricBreakdown => '絶縁破壊';

  @override
  String get catalogTitleDirichletEta => 'Dirichlet イータ関数';

  @override
  String get catalogTitleDodecahedralKIFS => '十二面体 KIFS';

  @override
  String get catalogTitleDomainColoring => '定義域の彩色';

  @override
  String get catalogTitleDomainWarpNebula => '空間をゆがめた星雲';

  @override
  String get catalogTitleDotLifeB3S023 => '点のライフ B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Doyle らせんの円充填';

  @override
  String get catalogTitleDragonCurve => 'ドラゴン曲線';

  @override
  String get catalogTitleDragonJulia => '竜の Julia';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Drigh ライフ B367/S23';

  @override
  String get catalogTitleDrillFractal => 'ドリルのフラクタル';

  @override
  String get catalogTitleDrosteSpiral => 'Droste のらせん';

  @override
  String get catalogTitleDruidFractal => 'ドルイドのフラクタル';

  @override
  String get catalogTitleDualComplexFractal => '双対複素数のフラクタル';

  @override
  String get catalogTitleDualQuaternionJulia => '双対四元数 Julia';

  @override
  String get catalogTitleDualSubstitutionTiling => '双対置換による平面充填';

  @override
  String get catalogTitleDuckyFractal => 'アヒルのフラクタル';

  @override
  String get catalogTitleDuffingMap => 'Duffing 写像';

  @override
  String get catalogTitleDuffingOscillatorForced => '強制 Duffing 振動子';

  @override
  String get catalogTitleEaten => '食い跡';

  @override
  String get catalogTitleEdenGrowthModel => 'Eden 成長モデル';

  @override
  String get catalogTitleEightLifeB3S238 => '8のライフ B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Eisenstein フラクタル';

  @override
  String get catalogTitleEisensteinSeriesModularField => 'Eisenstein 級数のモジュラー場';

  @override
  String get catalogTitleElephantValleyJulia => 'ゾウの谷の Julia';

  @override
  String get catalogTitleExpAdditiveMandelbrot => '指数関数を加えた Mandelbrot';

  @override
  String get catalogTitleExponentialFractal => '指数関数のフラクタル';

  @override
  String get catalogTitleExponentialJulia => '指数関数の Julia';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      '外射線と等ポテンシャル線の重ね合わせ';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel => 'Chirikov の標準写像';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel => '軌道トラップ：十字';

  @override
  String get catalogTitleFareyDiagram => 'Farey 図';

  @override
  String get catalogTitleFatouDustJulia => 'Fatou の塵の Julia';

  @override
  String get catalogTitleFatouExponential => 'Fatou の指数関数';

  @override
  String get catalogTitleFatouSet => 'Fatou 集合';

  @override
  String get catalogTitleFeatherFractal => '羽根のフラクタル';

  @override
  String get catalogTitleFeatherJulia => '羽根の Julia';

  @override
  String get catalogTitleFeigenbaumLogisticMap => 'Feigenbaum のロジスティック写像';

  @override
  String get catalogTitleFibonacciConeBloom => 'Fibonacci の円錐花';

  @override
  String get catalogTitleFibonacciSpiralFractal => 'Fibonacci らせんのフラクタル';

  @override
  String get catalogTitleFibonacciWordFractal => 'Fibonacci 語のフラクタル';

  @override
  String get catalogTitleFiligreeJulia => '透かし模様の Julia';

  @override
  String get catalogTitleFishFractal => '魚のフラクタル';

  @override
  String get catalogTitleFixedPointIterationFractal => '不動点反復のフラクタル';

  @override
  String get catalogTitleFlockB3S12 => '群れ B3/S12';

  @override
  String get catalogTitleFlowerJulia => '花の Julia';

  @override
  String get catalogTitleFlyingBirdJulia => '飛ぶ鳥の Julia';

  @override
  String get catalogTitleFordCircles => 'Ford の円';

  @override
  String get catalogTitleFordCirclesCayleyDisc => 'Ford の円（Cayley 円板）';

  @override
  String get catalogTitleForestFireCA => '森林火災 CA';

  @override
  String get catalogTitleForestFireModel => '森林火災モデル';

  @override
  String get catalogTitleFourWingAttractor => '四翼アトラクター';

  @override
  String get catalogTitleFourWingChaotic => '四翼のカオス系';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis => '四重模様の変容';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'フラクタルアンテナ／Minkowski／H 字樹';

  @override
  String get catalogTitleFractalCanopy => 'フラクタルの樹冠';

  @override
  String get catalogTitleFractalDream => 'フラクタルの夢';

  @override
  String get catalogTitleFractalFlame => 'フラクタルの炎';

  @override
  String get catalogTitleFractalFlameV0Linear => 'フラクタルの炎 V0：線形';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic => 'フラクタルの炎 V10：双曲型';

  @override
  String get catalogTitleFractalFlameV11Diamond => 'フラクタルの炎 V11：ひし形';

  @override
  String get catalogTitleFractalFlameV12Ex => 'フラクタルの炎 V12：Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => 'フラクタルの炎 V13：Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'フラクタルの炎 V14：折れ曲がり';

  @override
  String get catalogTitleFractalFlameV15Waves => 'フラクタルの炎 V15：波';

  @override
  String get catalogTitleFractalFlameV16Fisheye => 'フラクタルの炎 V16：魚眼';

  @override
  String get catalogTitleFractalFlameV17Popcorn => 'フラクタルの炎 V17：ポップコーン';

  @override
  String get catalogTitleFractalFlameV18Exponential => 'フラクタルの炎 V18：指数関数';

  @override
  String get catalogTitleFractalFlameV19Power => 'フラクタルの炎 V19：べき乗';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal => 'フラクタルの炎 V1：正弦波';

  @override
  String get catalogTitleFractalFlameV20Cosine => 'フラクタルの炎 V20：余弦';

  @override
  String get catalogTitleFractalFlameV21Rings => 'フラクタルの炎 V21：輪';

  @override
  String get catalogTitleFractalFlameV22Fan => 'フラクタルの炎 V22：扇';

  @override
  String get catalogTitleFractalFlameV23Blob => 'フラクタルの炎 V23：塊';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'フラクタルの炎 V24：PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => 'フラクタルの炎 V25：扇 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 => 'フラクタルの炎 V26：輪 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish => 'フラクタルの炎 V27：逆魚眼';

  @override
  String get catalogTitleFractalFlameV28Bubble => 'フラクタルの炎 V28：泡';

  @override
  String get catalogTitleFractalFlameV29Cylinder => 'フラクタルの炎 V29：円柱';

  @override
  String get catalogTitleFractalFlameV2Spherical => 'フラクタルの炎 V2：球状';

  @override
  String get catalogTitleFractalFlameV30Perspective => 'フラクタルの炎 V30：遠近法';

  @override
  String get catalogTitleFractalFlameV31Noise => 'フラクタルの炎 V31：ノイズ';

  @override
  String get catalogTitleFractalFlameV32JuliaN => 'フラクタルの炎 V32：JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope => 'フラクタルの炎 V33：JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur => 'フラクタルの炎 V34：ぼかし';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur => 'フラクタルの炎 V35：ガウスぼかし';

  @override
  String get catalogTitleFractalFlameV36RadialBlur => 'フラクタルの炎 V36：放射状ぼかし';

  @override
  String get catalogTitleFractalFlameV37Pie => 'フラクタルの炎 V37：扇形';

  @override
  String get catalogTitleFractalFlameV38Ngon => 'フラクタルの炎 V38：多角形';

  @override
  String get catalogTitleFractalFlameV39Curl => 'フラクタルの炎 V39：巻き込み';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'フラクタルの炎 V3：渦巻き';

  @override
  String get catalogTitleFractalFlameV40Rectangles => 'フラクタルの炎 V40：長方形';

  @override
  String get catalogTitleFractalFlameV4Horseshoe => 'フラクタルの炎 V4：馬蹄形';

  @override
  String get catalogTitleFractalFlameV5Polar => 'フラクタルの炎 V5：極座標';

  @override
  String get catalogTitleFractalFlameV6Handkerchief => 'フラクタルの炎 V6：ハンカチ';

  @override
  String get catalogTitleFractalFlameV7Heart => 'フラクタルの炎 V7：ハート';

  @override
  String get catalogTitleFractalFlameV8Disc => 'フラクタルの炎 V8：円板';

  @override
  String get catalogTitleFractalFlameV9Spiral => 'フラクタルの炎 V9：らせん';

  @override
  String get catalogTitleFractalInterpolationCurves => 'フラクタル補間曲線';

  @override
  String get catalogTitleFractalInterpolationRelief => 'フラクタル補間の浮き彫り';

  @override
  String get catalogTitleFractalSpirograph => '回転する円で描くフラクタル';

  @override
  String get catalogTitleFractalTalbotCarpet => 'フラクタルの Talbot 絨毯';

  @override
  String get catalogTitleFractalTerrainNoise => 'フラクタル地形ノイズ';

  @override
  String get catalogTitleFractionalComplexCosineMap => '分数次の複素余弦写像';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Fredkin の複製子 B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Fuchs 群／擬 Fuchs 群の極限集合';

  @override
  String get catalogTitleGalaxyJulia => '銀河の Julia';

  @override
  String get catalogTitleGammaFractal => 'ガンマ関数のフラクタル';

  @override
  String get catalogTitleGaussMap => 'Gauss 写像';

  @override
  String get catalogTitleGaussianPrimeLattice => 'Gauss 素数格子';

  @override
  String get catalogTitleGeneralizedMcMullen => '一般化 McMullen 写像';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Genesio-Tesi アトラクター';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'Gerhardt-Schuster-Tyson の CA';

  @override
  String get catalogTitleGingerbreadmanMap => 'ジンジャーブレッドマン写像';

  @override
  String get catalogTitleGloboToroidAttractor => 'Globo-Toroid アトラクター';

  @override
  String get catalogTitleGlynnFractal => 'Glynn フラクタル';

  @override
  String get catalogTitleGnarlB1S1 => 'こぶ B1/S1';

  @override
  String get catalogTitleGoldenDragon => '黄金の竜';

  @override
  String get catalogTitleGosperCurve => 'Gosper 曲線';

  @override
  String get catalogTitleGossamerJulia => '薄絹の Julia';

  @override
  String get catalogTitleGrainyJulia => '粒状の Julia';

  @override
  String get catalogTitleGrayScottRd => 'Gray Scott 反応拡散系';

  @override
  String get catalogTitleGreekCrossFractal => 'ギリシャ十字のフラクタル';

  @override
  String get catalogTitleGreenbergHastingsCA => 'Greenberg-Hastings の CA';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Gumowski-Mira の蝶';

  @override
  String get catalogTitleGumowskiMiraCoralReef => 'Gumowski-Mira のサンゴ礁';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Gumowski-Mira の冠';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Gumowski-Mira の花';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Gumowski-Mira の銀河';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Gumowski-Mira のクラゲ';

  @override
  String get catalogTitleGumowskiMiraLace => 'Gumowski-Mira のレース';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Gumowski-Mira のランプ';

  @override
  String get catalogTitleGumowskiMiraMap => 'Gumowski-Mira 写像';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Gumowski-Mira のタコ';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Gumowski-Mira のクジャク';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Gumowski-Mira のプロペラ';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Gumowski-Mira のウニ';

  @override
  String get catalogTitleGumowskiMiraShell => 'Gumowski-Mira の貝殻';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Gumowski-Mira の頭蓋骨';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Gumowski-Mira のらせん';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Gumowski-Mira の嵐';

  @override
  String get catalogTitleGyroidEchoReliquary => 'ジャイロイドの残響を納めた聖箱';

  @override
  String get catalogTitleHTree => 'H 字樹';

  @override
  String get catalogTitleHadleyCirculation => 'Hadley 循環';

  @override
  String get catalogTitleHalfMix23 => '等量混合 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Halley のフラクタル';

  @override
  String get catalogTitleHalvorsenAttractor => 'Halvorsen アトラクター';

  @override
  String get catalogTitleHeartFractal => 'ハートのフラクタル';

  @override
  String get catalogTitleHeartJulia => 'ハートの Julia';

  @override
  String get catalogTitleHenonHeilesEscapeBasins => 'Hénon–Heiles 系の脱出域';

  @override
  String get catalogTitleThreeplyMap => 'Threeply 写像';

  @override
  String get catalogTitleHenonMap => 'Hénon 写像';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Herman 環／トーラス帯状の Fatou 領域';

  @override
  String get catalogTitleHermiteFractal => 'Hermite フラクタル';

  @override
  String get catalogTitleHexaflake => '六角形の雪片';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor => '隠れた超カオスアトラクター';

  @override
  String get catalogTitleHigherOrderRootBasinFamily => '高次求根法の吸引域族';

  @override
  String get catalogTitleHilbertCurve => 'Hilbert 曲線';

  @override
  String get catalogTitleHitomezashiStitching => '一目刺し';

  @override
  String get catalogTitleHodgepodgeMachine => 'ごちゃ混ぜマシン';

  @override
  String get catalogTitleHodgepodgeMachineSpiral => 'ごちゃ混ぜマシン（らせん）';

  @override
  String get catalogTitleHofstadterButterfly => 'Hofstadter の蝶';

  @override
  String get catalogTitleHoneyLifeB38S238 => '蜂蜜ライフ B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Hopalong アトラクター';

  @override
  String get catalogTitleHouseholderFractal => 'Householder フラクタル';

  @override
  String get catalogTitleHydrogenOrbital => '水素原子の軌道';

  @override
  String get catalogTitleHyperbolicChaosGame => '双曲カオスゲーム';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot => '双曲線余弦の Mandelbrot';

  @override
  String get catalogTitleHyperbolicJulia => '双曲型 Julia';

  @override
  String get catalogTitleHyperbolicSineMandelbrot => '双曲線正弦の Mandelbrot';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot => '双曲線正接の Mandelbrot';

  @override
  String get catalogTitleHyperbolicTiling => '双曲平面の充填';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      '超複素数 Newton 法（四元数 z³ - 1）';

  @override
  String get catalogTitleIceballsB25678S5678 => '氷の玉 B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => '二十面体 KIFS';

  @override
  String get catalogTitleIcosidodecahedralKIFS => '二十・十二面体 KIFS';

  @override
  String get catalogTitleIkedaMap => 'Ikeda 写像';

  @override
  String get catalogTitleImplicitAffineFractalSurface => '陰関数で表したアフィンフラクタル曲面';

  @override
  String get catalogTitleInfinityJulia => '無限大の Julia';

  @override
  String get catalogTitleInverseLifeB0123478S34678 => '逆ライフ B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => '逆 Mandelbrot';

  @override
  String get catalogTitleInverseQuadratic => '逆2次写像';

  @override
  String get catalogTitleInversionFoldLattice => '反転折り返し格子';

  @override
  String get catalogTitleInversiveLimitSet3D => '反転による極限集合（3D）';

  @override
  String get catalogTitleInvertedMengerSponge => '反転した Menger スポンジ';

  @override
  String get catalogTitleJacobiSn => 'Jacobi の Sn 関数';

  @override
  String get catalogTitleJacobiThetaFunctionField => 'Jacobi テータ関数の場';

  @override
  String get catalogTitleJerusalemCube2DCrossSection => 'Jerusalem 立方体（2D 断面）';

  @override
  String get catalogTitleJerusalemCube3D => 'Jerusalem 立方体（3D）';

  @override
  String get catalogTitleJuliaDEGlow => 'Julia の DE 発光';

  @override
  String get catalogTitleJuliaLogPolarTessellation => 'Julia の対数極座標による平面充填';

  @override
  String get catalogTitleJumpingJackJulia => '跳ねる人形の Julia';

  @override
  String get catalogTitleKIFSMengerSponge => 'KIFS の Menger スポンジ';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron => 'KIFS の Sierpiński 四面体';

  @override
  String get catalogTitleKIFSSnowflake3D => 'KIFS の雪片（3D）';

  @override
  String get catalogTitleKaleidoscopeBasic => '万華鏡：基本';

  @override
  String get catalogTitleKaleidoscopeCrystal => '万華鏡：結晶';

  @override
  String get catalogTitleKaleidoscopeFlower => '万華鏡：花';

  @override
  String get catalogTitleKaleidoscopeFractal => '万華鏡のフラクタル';

  @override
  String get catalogTitleKaleidoscopeGeometric => '万華鏡：幾何模様';

  @override
  String get catalogTitleKaleidoscopeJewel => '万華鏡：宝石';

  @override
  String get catalogTitleKaleidoscopeJulia => '万華鏡：Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => '万華鏡：曼荼羅';

  @override
  String get catalogTitleKaleidoscopeNebula => '万華鏡：星雲';

  @override
  String get catalogTitleKaleidoscopeRays => '万華鏡：光線';

  @override
  String get catalogTitleKaleidoscopeRing => '万華鏡：輪';

  @override
  String get catalogTitleKaleidoscopeRosette => '万華鏡：花飾り';

  @override
  String get catalogTitleKaleidoscopeSnowflake => '万華鏡：雪の結晶';

  @override
  String get catalogTitleKaleidoscopeSpiral => '万華鏡：らせん';

  @override
  String get catalogTitleKaleidoscopeStar => '万華鏡：星';

  @override
  String get catalogTitleKaleidoscopeWave => '万華鏡：波';

  @override
  String get catalogTitleKaliMandala => 'Kali の曼荼羅';

  @override
  String get catalogTitleKickedHarperResonanceWeb => 'キックを受ける Harper 系の共鳴網';

  @override
  String get catalogTitleKickedRotator => '周期的に衝撃を受ける回転子';

  @override
  String get catalogTitleKlausmeierVegetation => 'Klausmeier の植生モデル';

  @override
  String get catalogTitleKleinJInvariantModularField => 'Klein の j 不変量のモジュラー場';

  @override
  String get catalogTitleKleinianLimitSet => 'Klein 群の極限集合';

  @override
  String get catalogTitleKleinianSchottkyNecklace => 'Klein 群／Schottky 群の首飾り';

  @override
  String get catalogTitleKochAntiSnowflake => 'Koch の逆雪片';

  @override
  String get catalogTitleKochSnowflake => 'Koch 雪片';

  @override
  String get catalogTitleLSystemPlantsTrees => 'L 系の植物と樹木';

  @override
  String get catalogTitleLaceworkJulia => 'レース編みの Julia';

  @override
  String get catalogTitleLacunaryNaturalBoundary => '間隙級数の自然境界';

  @override
  String get catalogTitleLaguerreFractal => 'Laguerre フラクタル';

  @override
  String get catalogTitleLambdaFractal => 'ラムダのフラクタル';

  @override
  String get catalogTitleLambdaWFractal => 'ラムダ W のフラクタル';

  @override
  String get catalogTitleLandRushB35S234578 => '土地争奪 B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Langton のアリ';

  @override
  String get catalogTitleLattesMapJuliaSet => 'Lattès 写像の Julia 集合';

  @override
  String get catalogTitleLegendreFractal => 'Legendre フラクタル';

  @override
  String get catalogTitleLevyCCurve => 'Lévy の C 曲線';

  @override
  String get catalogTitleLevyFlightBrownianPaths => 'Lévy 飛行／ブラウン運動の軌跡';

  @override
  String get catalogTitleLevyTapestry => 'Lévy のつづれ織り';

  @override
  String get catalogTitleLichtenbergGrowth => 'Lichtenberg 図形の成長';

  @override
  String get catalogTitleLifeLikeB0123S => 'ライフゲーム型 B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'ライフゲーム型 B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'ライフゲーム型 B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'ライフゲーム型 B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'ライフゲーム型 B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'ライフゲーム型 B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'ライフゲーム型 B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'ライフゲーム型 B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'ライフゲーム型 B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'ライフゲーム型 B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'ライフゲーム型 B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'ライフゲーム型 B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'ライフゲーム型 B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'ライフゲーム型 B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'ライフゲーム型 B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'ライフゲーム型 B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'ライフゲーム型 B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'ライフゲーム型 B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      '死のないライフ B3/S012345678';

  @override
  String get catalogTitleLightningJulia => '稲妻の Julia';

  @override
  String get catalogTitleLiuChaoticSystem => 'Liu のカオス系';

  @override
  String get catalogTitleLiuChenAttractor => 'Liu-Chen アトラクター';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => '自由か死か B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => '対数らせんのフラクタル';

  @override
  String get catalogTitleLogisticLyapunov => 'ロジスティック写像の Lyapunov 指数';

  @override
  String get catalogTitleLongLifeB345S5 => '長寿 B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Lorenz アトラクター（2D）';

  @override
  String get catalogTitleLorenzSystem => 'Lorenz 系';

  @override
  String get catalogTitleLoziClassic => '標準の Lozi';

  @override
  String get catalogTitleLoziCompact => '小さな Lozi';

  @override
  String get catalogTitleLoziEdge => 'Lozi の縁';

  @override
  String get catalogTitleLoziMap => 'Lozi 写像';

  @override
  String get catalogTitleLoziSaddle => 'Lozi の鞍点';

  @override
  String get catalogTitleLoziStrange => '奇妙な Lozi';

  @override
  String get catalogTitleLoziWide => '幅広の Lozi';

  @override
  String get catalogTitleLuChenAttractor => 'Lu-Chen アトラクター';

  @override
  String get catalogTitleLuSystem => 'Lü 系';

  @override
  String get catalogTitleLuminousFoldLattice => '光る折り返し格子';

  @override
  String get catalogTitleLyapunovFractal => 'Lyapunov フラクタル';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Magnet フラクタル（I 型）';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Magnet フラクタル（II 型）';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Magnet フラクタル（III 型）';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet I 型';

  @override
  String get catalogTitleMagneticPendulum => '磁気振り子';

  @override
  String get catalogTitleManAirFire => '人・空気・火';

  @override
  String get catalogTitleMandelJuliaDual => 'Mandel と Julia の双対';

  @override
  String get catalogTitleMandelStepEscape => 'Mandel の段階的な発散';

  @override
  String get catalogTitleMandelbarCubicTricorn3 => '3次 Mandelbar（Tricorn ³）';

  @override
  String get catalogTitleMandelboxShapeInversion => 'Mandelbox の形状反転';

  @override
  String get catalogTitleMandelbrotCurvatureAvg => 'Mandelbrot の平均曲率';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Mandelbrot の DE 発光';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot の急勾配';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Mandelbrot の対数極座標による平面充填';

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
  String get catalogTitleMandelbrotMix3234 => 'Mandelbrot 3種混合 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 => 'Mandelbrot 3種混合 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 => 'Mandelbrot 3種混合 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mandelbrot 混合 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced => 'Mandelbrot 3種混合：均等';

  @override
  String get catalogTitleMandelbrotMix3Fractional => 'Mandelbrot 3種混合：分数乗';

  @override
  String get catalogTitleMandelbrotMix3InverseTail => 'Mandelbrot 3種混合：末項が逆数';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'Mandelbrot 混合 Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mandelbrot 混合の樹枝状 Julia';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Mandelbrot の軌道トラップ';

  @override
  String get catalogTitleMandelbrotPercolationCarpet => 'Mandelbrot の浸透モデルの絨毯';

  @override
  String get catalogTitleMandelbrotSimple => '基本の Mandelbrot';

  @override
  String get catalogTitleMandelbrotStripeAverage => 'Mandelbrot の縞の平均';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot の質感';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Mandelpinski の首飾り';

  @override
  String get catalogTitleManowarFractal => 'Manowar フラクタル';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong（標準）';

  @override
  String get catalogTitleMartinHopalongCloud => 'Martin Hopalong の雲';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Martin Hopalong の結晶';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Martin Hopalong のひし形';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Martin Hopalong の銀河';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Martin Hopalong のモザイク';

  @override
  String get catalogTitleMartinHopalongRosette => 'Martin Hopalong の花飾り';

  @override
  String get catalogTitleMartinHopalongSpider => 'Martin Hopalong のクモ';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Martin Hopalong のらせん';

  @override
  String get catalogTitleMartinHopalongStorm => 'Martin Hopalong の嵐';

  @override
  String get catalogTitleMartinHopalongTight => '密な Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongVortex => 'Martin Hopalong の渦';

  @override
  String get catalogTitleMartinHopalongWide => '幅広の Martin Hopalong';

  @override
  String get catalogTitleMatrixLogisticSpectrum => '行列ロジスティック写像のスペクトル';

  @override
  String get catalogTitleMazeB3S12345 => '迷路 B3/S12345';

  @override
  String get catalogTitleMazeCA => '迷路 CA';

  @override
  String get catalogTitleMazeJulia => '迷路の Julia';

  @override
  String get catalogTitleMazeWithMiceB37S12345 => 'ネズミのいる迷路 B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'McMullen 写像';

  @override
  String get catalogTitleMcWorterSPentigree => 'McWorter の五角模様';

  @override
  String get catalogTitleMedusaJulia => 'クラゲの Julia';

  @override
  String get catalogTitleMengerCross3D => 'Menger の十字（3D）';

  @override
  String get catalogTitleMengerGeode => 'Menger の晶洞';

  @override
  String get catalogTitleMengerSponge2DCrossSection => 'Menger スポンジ（2D 断面）';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Menger スポンジ（3D スライス）';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ => '有理型正弦 Julia（z·sin z）';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey => 'Mimura-Murray 捕食者・被食者系';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Minkowski の疑問符関数／Stern-Brocot 木';

  @override
  String get catalogTitleMixDegenerateMandelbrot => '退化した混合（Mandelbrot）';

  @override
  String get catalogTitleMobiusEchoNest => 'Möbius の残響の入れ子';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'Möbius 回転角 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia => 'Möbius 変換の Julia';

  @override
  String get catalogTitleModularTimesTable => '剰余の掛け算表';

  @override
  String get catalogTitleMondrianSubdivision => 'Mondrian 分割';

  @override
  String get catalogTitleMooreCurve => 'Moore 曲線';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Moore-Spiegel アトラクター';

  @override
  String get catalogTitleMoselySnowflake => 'Mosely 雪片';

  @override
  String get catalogTitleMoselySnowflakeHeavier => 'Mosely 雪片（高密度）';

  @override
  String get catalogTitleMoveB368S245 => '移動 B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade => 'マルチフラクタルのプラズマ連鎖';

  @override
  String get catalogTitleMultiminSlice00 => 'Multimin 断面 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Multimin 断面 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Multimin 断面 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Multimin 断面 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Multirot の3次軌道の断面';

  @override
  String get catalogTitleMultirotSixPlaneCut => 'Multirot の6平面切断';

  @override
  String get catalogTitleNearBoundaryJulia => '境界付近の Julia';

  @override
  String get catalogTitleNearElephantJulia => 'ゾウ付近の Julia';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot（近似）';

  @override
  String get catalogTitleNewtonCosineEscape => 'Newton 法の余弦による発散';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'Newton 流の流線';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Newton フラクタル（z³ - 1）';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Newton フラクタル（z⁴ - 1）';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Newton-Leipnik アトラクター';

  @override
  String get catalogTitleNewtonParameterPlane => 'Newton 法のパラメータ平面';

  @override
  String get catalogTitleNorthernLightJulia => 'オーロラの Julia';

  @override
  String get catalogTitleNoseHooverAttractor => 'Nosé-Hoover アトラクター';

  @override
  String get catalogTitleNovaCubic => '3次 Nova';

  @override
  String get catalogTitleNovaCubicJulia => '3次 Nova Julia';

  @override
  String get catalogTitleNovaDegree5 => '5次 Nova';

  @override
  String get catalogTitleNovaDegree5Julia => '5次 Nova Julia';

  @override
  String get catalogTitleOctahedralCrystalBloom => '八面体結晶の花';

  @override
  String get catalogTitleOctahedronFlake => '八面体の雪片';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid => '軌道トラップ：3尖点の内サイクロイド';

  @override
  String get catalogTitleOrbitTrap5PointStar => '軌道トラップ：5つの頂点をもつ星';

  @override
  String get catalogTitleOrbitTrapAstroid => '軌道トラップ：アステロイド曲線';

  @override
  String get catalogTitleOrbitTrapCardioid => '軌道トラップ：心臓形';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      '軌道トラップ：Pickover の茎と円';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape => '軌道トラップ：複数図形の合成';

  @override
  String get catalogTitleOrbitTrapConcentricRings => '軌道トラップ：同心円';

  @override
  String get catalogTitleOrbitTrapCross => '軌道トラップ：十字型';

  @override
  String get catalogTitleOrbitTrapEpicycloid => '軌道トラップ：外サイクロイド';

  @override
  String get catalogTitleOrbitTrapFieldLines => '軌道トラップ：力線';

  @override
  String get catalogTitleOrbitTrapHeartCurve => '軌道トラップ：ハート曲線';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice => '軌道トラップ：六角格子';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine => '軌道トラップ：虚軸';

  @override
  String get catalogTitleOrbitTrapLemniscate => '軌道トラップ：レムニスケート';

  @override
  String get catalogTitleOrbitTrapLimacon => '軌道トラップ：パスカルの蝸牛線';

  @override
  String get catalogTitleOrbitTrapPoint => '軌道トラップ：点';

  @override
  String get catalogTitleOrbitTrapPointCustom => '軌道トラップ：指定した点';

  @override
  String get catalogTitleOrbitTrapPointOrigin => '軌道トラップ：原点';

  @override
  String get catalogTitleOrbitTrapRealAxisLine => '軌道トラップ：実軸';

  @override
  String get catalogTitleOrbitTrapRing => '軌道トラップ：輪';

  @override
  String get catalogTitleOrbitTrapRoseCurve => '軌道トラップ：バラ曲線';

  @override
  String get catalogTitleOrbitTrapSpiral => '軌道トラップ：らせん';

  @override
  String get catalogTitleOrbitTrapSquare => '軌道トラップ：正方形';

  @override
  String get catalogTitleOrbitTrapSquareLattice => '軌道トラップ：正方格子';

  @override
  String get catalogTitleOrbitTrapTextA => '軌道トラップ：文字 A';

  @override
  String get catalogTitleOrbitTrapTextM => '軌道トラップ：文字 M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 => 'Ostrowski 法の二乗（16次）';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli => 'p 進 Mandelbrot の円環';

  @override
  String get catalogTitlePaperfoldingCurveAtlas => '紙折り曲線図集';

  @override
  String get catalogTitlePappusChain => 'Pappus の円鎖';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      '放物型の花弁（Leau-Fatou）の Julia';

  @override
  String get catalogTitlePascalUlamNumberFractals => 'Pascal／Ulam の数のフラクタル';

  @override
  String get catalogTitlePeanoCurve => 'Peano 曲線';

  @override
  String get catalogTitlePedestrianLifeB38S23 => '歩行者ライフ B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Penrose の平面充填（P3）';

  @override
  String get catalogTitlePentaflake => '五角形の雪片';

  @override
  String get catalogTitlePercolationCluster => '浸透クラスター';

  @override
  String get catalogTitlePeriod3Julia => '周期3の Julia';

  @override
  String get catalogTitlePeriod4Julia => '周期4の Julia';

  @override
  String get catalogTitlePeriod5Julia => '周期5の Julia';

  @override
  String get catalogTitlePeriod6Julia => '周期6の Julia';

  @override
  String get catalogTitlePeriod7Julia => '周期7の Julia';

  @override
  String get catalogTitlePeriod8Julia => '周期8の Julia';

  @override
  String get catalogTitlePeriod9Julia => '周期9の Julia';

  @override
  String get catalogTitlePerpBSCubicJulia => '垂直型3次 BS Julia';

  @override
  String get catalogTitlePerpendicularBS4 => '垂直型 BS⁴';

  @override
  String get catalogTitlePerpendicularBS5 => '垂直型 BS⁵';

  @override
  String get catalogTitlePerpendicularBSCubic => '垂直型3次 BS';

  @override
  String get catalogTitlePerpendicularBSJulia => '垂直型 BS Julia';

  @override
  String get catalogTitlePerpendicularBuffalo => '垂直型 Buffalo';

  @override
  String get catalogTitlePerpendicularBurningShip => '垂直型 Burning Ship';

  @override
  String get catalogTitlePerpendicularCeltic => '垂直型 Celtic';

  @override
  String get catalogTitlePerpendicularCelticCubic => '垂直型3次 Celtic';

  @override
  String get catalogTitlePerpendicularJulia => '垂直型 Julia';

  @override
  String get catalogTitlePerpendicularMandelbrot => '垂直型 Mandelbrot';

  @override
  String get catalogTitlePerpendicularShipJulia => '垂直型 Ship Julia';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Peter de Jong アトラクター';

  @override
  String get catalogTitlePhasePortrait => '相図';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Phoenix Julia';

  @override
  String get catalogTitlePickoverBiomorph => 'Pickover の生物形態';

  @override
  String get catalogTitlePinwheelTiling => '風車形の平面充填';

  @override
  String get catalogTitlePlowWorldB378S012345678 => '耕される世界 B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Poincaré 円板の充填';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Pola-Sierpinski の混合型';

  @override
  String get catalogTitlePolarCowlick => '極座標のつむじ';

  @override
  String get catalogTitlePolygonWhirlPentagon => '多角形の渦（五角形）';

  @override
  String get catalogTitlePolygonWhirlSquare => '多角形の渦（正方形）';

  @override
  String get catalogTitlePolylogarithmJuliaField => '多重対数関数の Julia 場';

  @override
  String get catalogTitlePopcornFractal => 'ポップコーンのフラクタル';

  @override
  String get catalogTitlePowerSumFractal => 'べき和のフラクタル';

  @override
  String get catalogTitlePrison => '牢獄';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Prouhet の3進キルト';

  @override
  String get catalogTitlePseudoKleinian => '擬 Klein 群';

  @override
  String get catalogTitlePseudoLifeB357S238 => '擬似ライフ B357/S238';

  @override
  String get catalogTitlePuzzleBall => '球のパズル';

  @override
  String get catalogTitlePythagorasCubeTree => 'Pythagoras の立方体の木';

  @override
  String get catalogTitlePythagoreanTree => 'Pythagoras の木';

  @override
  String get catalogTitleQExponentialJuliaField => 'q 指数関数の Julia 場';

  @override
  String get catalogTitleQiChaoticSystem => 'Qi のカオス系';

  @override
  String get catalogTitleQiChenAttractor => 'Qi-Chen アトラクター';

  @override
  String get catalogTitleQuadraticKochIsland => '直角型 Koch 島';

  @override
  String get catalogTitleQuasicrystalInterference => '準結晶の干渉';

  @override
  String get catalogTitleQuaternionJulia2DSlice => '四元数 Julia（2D 断面）';

  @override
  String get catalogTitleQuaternionJulia3D => '四元数 Julia（3D）';

  @override
  String get catalogTitleQuaternionMandelbrot3D => '四元数 Mandelbrot（3D）';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Rabinovich-Fabrikant アトラクター';

  @override
  String get catalogTitleRadialCubicMap => '放射状の3次写像';

  @override
  String get catalogTitleRationalMapFractal => '有理写像のフラクタル';

  @override
  String get catalogTitleRationalMapZ3C => '有理写像 z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => '有理写像 z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => '有理写像 z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes => '有理数の葉序の放射線';

  @override
  String get catalogTitleRauzyFractal => 'Rauzy フラクタル';

  @override
  String get catalogTitleRayleighBenardAttractor => 'Rayleigh-Bénard アトラクター';

  @override
  String get catalogTitleRecursiveAqueduct => '再帰的な水道橋';

  @override
  String get catalogTitleRecursiveArcanaFrames => '再帰的な神秘の額縁';

  @override
  String get catalogTitleRecursiveCubeFrame => '再帰的な立方体の枠';

  @override
  String get catalogTitleRecursiveOctagramField => '再帰的な八芒星の場';

  @override
  String get catalogTitleRecursivePagoda => '再帰的な仏塔';

  @override
  String get catalogTitleRecursiveRingCircles => '再帰的に輪をなす円';

  @override
  String get catalogTitleRecursiveStarRosette => '再帰的な星の花飾り';

  @override
  String get catalogTitleRelativisticBlackHoleLensing => '相対論に基づくブラックホールの重力レンズ';

  @override
  String get catalogTitleRepTileExplorer => '自己複製タイルの探索';

  @override
  String get catalogTitleReplicator4B1357S03567 => '複製子 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => '複製子 B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => '複製子 CA';

  @override
  String get catalogTitleRidgedFractalMountains => '尾根の連なるフラクタル山脈';

  @override
  String get catalogTitleRiemannZetaFractal => 'Riemann ゼータ関数のフラクタル';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Riemann ゼータ関数の Newton 法の吸引域';

  @override
  String get catalogTitleRikitakeDynamo => 'Rikitake ダイナモ';

  @override
  String get catalogTitleRingOfRings => '輪の連なり';

  @override
  String get catalogTitleRobinsonAttractor => 'Robinson アトラクター';

  @override
  String get catalogTitleRosslerAttractor => 'Rössler アトラクター';

  @override
  String get catalogTitleRosslerAttractor2D => 'Rossler アトラクター（2D）';

  @override
  String get catalogTitleRucklidgeAttractor => 'Rucklidge アトラクター';

  @override
  String get catalogTitleRule150LinearCA => '規則 150 の線形 CA';

  @override
  String get catalogTitleRule90LinearCA => '規則 90 の線形 CA';

  @override
  String get catalogTitleSakaryaAttractor => 'Sakarya アトラクター';

  @override
  String get catalogTitleSchottkyLimitSet => 'Schottky 群の極限集合';

  @override
  String get catalogTitleSchroderSFractal => 'Schröder のフラクタル';

  @override
  String get catalogTitleScrollWavesAttractor => 'らせん波のアトラクター';

  @override
  String get catalogTitleSeahorseValleyJulia => 'タツノオトシゴの谷の Julia';

  @override
  String get catalogTitleSeashellHorn => '角形の巻き貝';

  @override
  String get catalogTitleSecantCosecantMap => '正割・余割写像';

  @override
  String get catalogTitleSecantFractal => '正割のフラクタル';

  @override
  String get catalogTitleSecantJulia => '正割 Julia';

  @override
  String get catalogTitleSecantMandelbrot => '正割 Mandelbrot';

  @override
  String get catalogTitleSeedsCA => '種の CA';

  @override
  String get catalogTitleSeedsCAB2S => '種の CA B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal => '有限型の自己アフィンフラクタル';

  @override
  String get catalogTitleServiettesB234S => 'ナプキン B234/S';

  @override
  String get catalogTitleShapeModulusJulia => '輪郭からの距離で変化する Julia';

  @override
  String get catalogTitleSharkFin => 'サメの背びれ';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'Shimizu-Morioka アトラクター';

  @override
  String get catalogTitleSiegelDiskJulia => 'Siegel 円板の Julia';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Sierpiński の矢じり';

  @override
  String get catalogTitleSierpinskiCarpet => 'Sierpiński の絨毯';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Sierpiński 曲線の Julia';

  @override
  String get catalogTitleSierpinskiJuliaRational => 'Sierpiński の有理型 Julia';

  @override
  String get catalogTitleSierpinskiOctahedron3D => 'Sierpiński 八面体（3D）';

  @override
  String get catalogTitleSierpinskiPentagon => 'Sierpiński 五角形';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Sierpiński 四面体（2D 投影）';

  @override
  String get catalogTitleSierpinskiTriangle => 'Sierpiński の三角形';

  @override
  String get catalogTitleSineJulia => '正弦 Julia';

  @override
  String get catalogTitleSineMandelbrot => '正弦 Mandelbrot';

  @override
  String get catalogTitleSineMapLyapunov => '正弦写像の Lyapunov 指数';

  @override
  String get catalogTitleSingularity => '特異点';

  @override
  String get catalogTitleSinhFractal => '双曲線正弦のフラクタル';

  @override
  String get catalogTitleSinhJulia => '双曲線正弦 Julia';

  @override
  String get catalogTitleSinhMandelbrot => '双曲線正弦 Mandelbrot';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'ゆっくり動く塊 B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'ゆっくり広がる染み B36/S378';

  @override
  String get catalogTitleSnowCrystal => '雪の結晶';

  @override
  String get catalogTitleSnowflakesB1S12345678 => '雪片 B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => '宇宙フラクタル';

  @override
  String get catalogTitleSparseDustJulia => 'まばらな塵の Julia';

  @override
  String get catalogTitleSphereflake => '球状の雪片';

  @override
  String get catalogTitleSphericalChaosGame => '球面カオスゲーム';

  @override
  String get catalogTitleSphinxTiling => 'スフィンクス形の平面充填';

  @override
  String get catalogTitleSpiderFractal => 'クモのフラクタル';

  @override
  String get catalogTitleSpiderJulia => 'クモの Julia';

  @override
  String get catalogTitleSpiralJulia => 'らせんの Julia';

  @override
  String get catalogTitleSplitComplexFractal => '分解型複素数のフラクタル';

  @override
  String get catalogTitleSpringJulia => 'ばねの Julia';

  @override
  String get catalogTitleSprottCaseA => 'Sprott の例 A';

  @override
  String get catalogTitleSprottCaseB => 'Sprott の例 B';

  @override
  String get catalogTitleSprottCaseC => 'Sprott の例 C';

  @override
  String get catalogTitleSprottCaseD => 'Sprott の例 D';

  @override
  String get catalogTitleSprottCaseE => 'Sprott の例 E';

  @override
  String get catalogTitleSprottCaseF => 'Sprott の例 F';

  @override
  String get catalogTitleStableSquareTuringModel => '安定した正方形の Turing モデル';

  @override
  String get catalogTitleStainsB3678S235678 => '染み B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov => '標準写像（Chirikov）';

  @override
  String get catalogTitleStandardMapChirikovK097 => '標準写像（Chirikov K=0.97）';

  @override
  String get catalogTitleStandardMapK20 => '標準写像 K=2.0';

  @override
  String get catalogTitleStandardMapK60 => '標準写像 K=6.0';

  @override
  String get catalogTitleStarJulia => '星の Julia';

  @override
  String get catalogTitleSteffensenOrder8 => '8次の Steffensen 法';

  @override
  String get catalogTitleSteinerChain => 'Steiner の円鎖';

  @override
  String get catalogTitleStrangeNonchaoticAttractor => '非カオス的な奇妙なアトラクター';

  @override
  String get catalogTitleSubstitutionDiffractionField => '置換による回折場';

  @override
  String get catalogTitleSuperexponential => '超指数関数';

  @override
  String get catalogTitleSuperformulaBloom => 'スーパー公式の花';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS => '超フラクタルの変形（ランダム IFS）';

  @override
  String get catalogTitleSvenssonArc => 'Svensson の弧';

  @override
  String get catalogTitleSvenssonAttractor => 'Svensson アトラクター';

  @override
  String get catalogTitleSvenssonBay => 'Svensson の入り江';

  @override
  String get catalogTitleSvenssonBloom => 'Svensson の花';

  @override
  String get catalogTitleSvenssonClassic => '標準の Svensson';

  @override
  String get catalogTitleSvenssonCoral => 'Svensson のサンゴ';

  @override
  String get catalogTitleSvenssonCyclone => 'Svensson の低気圧';

  @override
  String get catalogTitleSvenssonDisk => 'Svensson の円板';

  @override
  String get catalogTitleSvenssonEye => 'Svensson の目';

  @override
  String get catalogTitleSvenssonFan => 'Svensson の扇';

  @override
  String get catalogTitleSvenssonHalo => 'Svensson の光輪';

  @override
  String get catalogTitleSvenssonIris => 'Svensson の虹彩';

  @override
  String get catalogTitleSvenssonLace => 'Svensson のレース';

  @override
  String get catalogTitleSvenssonMandala => 'Svensson の曼荼羅';

  @override
  String get catalogTitleSvenssonMist => 'Svensson の霧';

  @override
  String get catalogTitleSvenssonNet => 'Svensson の網';

  @override
  String get catalogTitleSvenssonPetals => 'Svensson の花びら';

  @override
  String get catalogTitleSvenssonStorm => 'Svensson の嵐';

  @override
  String get catalogTitleSvenssonTornado => 'Svensson の竜巻';

  @override
  String get catalogTitleSvenssonTwist => 'Svensson のねじれ';

  @override
  String get catalogTitleSvenssonWave => 'Svensson の波';

  @override
  String get catalogTitleSwirlJulia => '渦巻きの Julia';

  @override
  String get catalogTitleSymmetricIcon => '対称図形';

  @override
  String get catalogTitleTORTOISEToroidalFractal => 'TORTOISE のトーラス状フラクタル';

  @override
  String get catalogTitleTSUCSAttractor => 'TSUCS アトラクター';

  @override
  String get catalogTitleTSquareFractal => 'T-Square フラクタル';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi 関数／ブラマンジェ曲線／悪魔の階段';

  @override
  String get catalogTitleTalisFractal => 'Talis フラクタル';

  @override
  String get catalogTitleTamariAttractor => 'Tamari アトラクター';

  @override
  String get catalogTitleTangentFractal => '正接のフラクタル';

  @override
  String get catalogTitleTangentJulia => '正接 Julia';

  @override
  String get catalogTitleTangentMandelbrot => '正接 Mandelbrot';

  @override
  String get catalogTitleTanhJulia => '双曲線正接 Julia';

  @override
  String get catalogTitleTanhMandelbrot => '双曲線正接 Mandelbrot';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Taylor 級数のフラクタル';

  @override
  String get catalogTitleTempestAuroraTides => '嵐とオーロラの潮流';

  @override
  String get catalogTitleTentMap => 'テント写像';

  @override
  String get catalogTitleTerdragon => 'Terdragon 曲線';

  @override
  String get catalogTitleTernaryCayleyLumen => '3進 Cayley の光';

  @override
  String get catalogTitleTessarineJulia => 'テサリン数 Julia';

  @override
  String get catalogTitleTetrahedralOrbitLantern => '四面体軌道の灯籠';

  @override
  String get catalogTitleTetrationFractal => '反復累乗のフラクタル';

  @override
  String get catalogTitleTgladSFormula => 'Tglad の式';

  @override
  String get catalogTitleTheHatMonotile => '単一タイル「Hat」';

  @override
  String get catalogTitleTheSpectreMonotile => '単一タイル「Spectre」';

  @override
  String get catalogTitleThistleJulia => 'アザミの Julia';

  @override
  String get catalogTitleThomaePopcornFunction => 'Thomae のポップコーン関数';

  @override
  String get catalogTitleThomasAttractor => 'Thomas アトラクター';

  @override
  String get catalogTitleThueMorseQuilt => 'Thue-Morse のキルト';

  @override
  String get catalogTitleTimeModulatedMandelbulb => '時間変調した Mandelbulb';

  @override
  String get catalogTitleTinkerbellClassic => '標準の Tinkerbell';

  @override
  String get catalogTitleTinkerbellDistorted => 'ゆがんだ Tinkerbell';

  @override
  String get catalogTitleTinkerbellMap => 'Tinkerbell 写像';

  @override
  String get catalogTitleTinkerbellRing => 'Tinkerbell の輪';

  @override
  String get catalogTitleTinkerbellWing => 'Tinkerbell の翼';

  @override
  String get catalogTitleTranscendentalSin => '超越関数の正弦';

  @override
  String get catalogTitleTricornCubic => '3次 Tricorn';

  @override
  String get catalogTitleTricornCubicJulia => '3次 Tricorn Julia';

  @override
  String get catalogTitleTricornLogPolarTessellation => 'Tricorn の対数極座標による平面充填';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Truchet のフラクタルモザイク';

  @override
  String get catalogTitleTurmite => 'Turmite（2次元の Turing 機械）';

  @override
  String get catalogTitleTwinDragon => '双竜';

  @override
  String get catalogTitleTwinSpiralJulia => '二重らせんの Julia';

  @override
  String get catalogTitleTwistedRingCircles => 'ねじれた輪をなす円';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Ulam-Warburton／爪楊枝オートマトン';

  @override
  String get catalogTitleUndefinedFractal => '未定義のフラクタル';

  @override
  String get catalogTitleVase => '花瓶';

  @override
  String get catalogTitleVicsekFractal => 'Vicsek フラクタル';

  @override
  String get catalogTitleVirialFractal => 'ビリアルのフラクタル';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Vogel の葉序';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'Voronoi フラクタルのひび割れ';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer => 'Wada 型／穴だらけの吸引域の可視化';

  @override
  String get catalogTitleWalledCitiesB45678S2345 => '城壁都市 B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Wang-Sun アトラクター';

  @override
  String get catalogTitleWangSunCangAttractor => 'Wang-Sun-Cang アトラクター';

  @override
  String get catalogTitleWashedAway => '洗い流された跡';

  @override
  String get catalogTitleWeierstrassElliptic => 'Weierstrass 楕円関数';

  @override
  String get catalogTitleWeierstrassFunction => 'Weierstrass 関数';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Weierstrass 関数（a=0.3, b=7）';

  @override
  String get catalogTitleWeierstrassRoots => 'Weierstrass 関数の根';

  @override
  String get catalogTitleWildKnotPearlLimitSet => '野生結び目の真珠の極限集合';

  @override
  String get catalogTitleWolframRule30 => 'Wolfram の規則 30';

  @override
  String get catalogTitleXORMunchingSquares => 'XOR で食い進む正方形';

  @override
  String get catalogTitleYuWangAttractor => 'Yu-Wang アトラクター';

  @override
  String get catalogTitleZOrderCurveMorton => 'Z 順序曲線（Morton）';

  @override
  String get catalogTitleZaslavskiiMap => 'Zaslavskii 写像';

  @override
  String get catalogTitleZaslavskyMap => 'Zaslavsky 写像';

  @override
  String get catalogTitleZhouChenAttractor => 'Zhou-Chen アトラクター';

  @override
  String get catalogTitleZigZagJulia => 'ジグザグの Julia';

  @override
  String get catalogTitleZonePlateMoire => 'ゾーンプレートのモアレ';

  @override
  String get tabExplore => '探索';

  @override
  String get gaussianWalk => '歩く';

  @override
  String get gaussianZoomIn => '拡大';

  @override
  String get gaussianZoomOut => '縮小';

  @override
  String get gaussianMapOnly => '範囲内を厳密に計算した図です。歩行と連結成分の検索にはまだ対応していません。';

  @override
  String gaussianDomain(int bound) {
    return '計算範囲 B=$bound：−B ≤ a,b ≤ B。範囲外は未計算';
  }

  @override
  String get gaussianComputing => '素数を厳密に計算中…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '素数 $count 個を厳密に判定',
    );
    return '計算完了：$_temp0';
  }

  @override
  String get gaussianError => '計算できませんでした。再試行するか、範囲を狭めてください。';

  @override
  String get gaussianBound => '計算範囲の半幅 B（1～128）';

  @override
  String get gaussianInvalidBound => '1～128 の整数を入力してください。';

  @override
  String get gaussianCoordinates => '座標 a と b に整数を入力してください。';

  @override
  String get gaussianSelect => '候補を選択';

  @override
  String get gaussianSetStart => '始点を設定';

  @override
  String get gaussianStepLimit => '歩幅の二乗の上限';

  @override
  String get gaussianPlay => '半径の拡大を開始';

  @override
  String get gaussianPause => '半径の拡大を一時停止';

  @override
  String get gaussianStep => '候補へ進む';

  @override
  String get gaussianUndo => '1歩戻る';

  @override
  String get gaussianResetPath => '経路をリセット';

  @override
  String get gaussianBoundaryUnknown => '・境界の先にも続く可能性あり';

  @override
  String get gaussianBoundaryContained => '・境界との接触なし';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps 歩',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '素数 $size 個',
    );
    return '経路：$_temp0・連結成分：$_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps 歩',
    );
    return '始点：($a, $b)・$_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return '候補：($a, $b)・ノルム $norm・$state';
  }

  @override
  String get gaussianPrime => 'ガウス素数';

  @override
  String get gaussianComposite => 'ガウス素数ではない';

  @override
  String get gaussianUncomputed => '範囲外のため未計算';

  @override
  String get gaussianUnavailable => 'エフェクト、比較、Fourier 解析は探索モードでのみ使えます。';

  @override
  String get gaussianAbout => '数学的な背景';

  @override
  String get gaussianMath =>
      '軸上にない a+bi は、a²+b² が通常の素数ならガウス素数です。軸上では、0 でない座標の絶対値が素数で、4 で割った余りが 3 でなければなりません。原点と単元は除きます。この有限の図から、無限領域での堀に関する定理を証明することはできません。';

  @override
  String get quaternionBack => 'ガウス素数の図に戻る';

  @override
  String get quaternionTitle => 'ノルムが素数の四元数の断面';

  @override
  String quaternionDisclosure(int slice) {
    return '整数点 (a,b,c,d)、−6 ≤ a,b,c ≤ 6、d = $slice。N(q)=a²+b²+c²+d² が通常の素数となる点を、d を固定した断面のみで表示します。';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return '選択中：($a, $b, $c, $d)・ノルム $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps 歩',
    );
    return '歩行：$_temp0・連結成分の大きさ $size・d=$slice の断面のみ・$boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => '境界の先にも続く可能性あり';

  @override
  String get quaternionBoundaryContained => '境界内に収まる';

  @override
  String quaternionStepLimit(int limit) {
    return '歩幅の二乗の上限：$limit';
  }

  @override
  String get quaternionStep => '1歩進む';

  @override
  String get quaternionUndo => '1歩戻る';

  @override
  String get quaternionResetPath => '経路をリセット';

  @override
  String get quaternionCapture => 'PNG で撮影';

  @override
  String get quaternionCaptureRequires3d => 'グラフを PNG で撮影するには 3D 表示に切り替えてください。';

  @override
  String get quaternionCaptured => 'd を固定した表示を PNG で撮影しました';

  @override
  String get quaternionDecreaseSlice => '固定値 d を減らす';

  @override
  String get quaternionIncreaseSlice => '固定値 d を増やす';

  @override
  String get quaternionCoordinateList => '座標一覧';

  @override
  String get quaternionView3d => '3D 表示';

  @override
  String get quaternionResetView => '表示をリセット';

  @override
  String get quaternionNormLegend =>
      'ノルムの凡例：通常の素数をノルムにもつ点を表示。カメラを回転しても投影が変わるだけで、点の集合は変わりません。';

  @override
  String get quaternionPointsSemantic =>
      'ノルムが素数の四元数の点群です。矢印キーで回転し、重なった点は座標一覧から選べます。';

  @override
  String get quaternionListSemantic => 'ノルムが素数の四元数の座標です。行を選ぶと点をプレビューできます。';

  @override
  String get tabFavorites => 'お気に入り';

  @override
  String get tabSettings => '設定';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム設定に従う';

  @override
  String get settingsLanguageSaveFailed => '言語を保存できませんでした。もう一度お試しください。';

  @override
  String get settingsPreferenceSaveFailed => 'この変更を保存できませんでした。もう一度お試しください。';

  @override
  String get settingsTitle => '設定';

  @override
  String get catalogTitle => 'フラクタル図鑑';

  @override
  String get semanticExploreCatalog => '図鑑を探索';

  @override
  String get viewerBackToCatalog => '図鑑に戻る';

  @override
  String get viewerAddToFavorites => 'お気に入りに追加';

  @override
  String get viewerRemoveFromFavorites => 'お気に入りから削除';

  @override
  String get autoExploreSaveView => 'この表示を保存';

  @override
  String get viewerAddedToFavorites => 'お気に入りに追加しました';

  @override
  String get viewerRemovedFromFavorites => 'お気に入りから削除しました';

  @override
  String get catalogFavoriteSaveFailed => 'お気に入りの変更を保存できませんでした。もう一度お試しください。';

  @override
  String get catalogStartHere => 'まずはこちら';

  @override
  String get catalogRecent => '最近開いた項目';

  @override
  String get catalogAllDimensions => 'すべての次元';

  @override
  String catalogDimensionFilterLabel(String value) {
    return '次元で絞り込み：$value';
  }

  @override
  String get catalogDimensionFilterHint => 'メニューを開きます';

  @override
  String get catalogSearchByNameFormulaOrFamily => '名前、数式、系統で検索';

  @override
  String get catalogNameFormulaOrFamily => '名前、数式、系統';

  @override
  String get catalogSearchHint => 'フラクタルを検索';

  @override
  String get catalogFavoritesEmpty =>
      'お気に入りはまだありません。フラクタルの星印をタップすると、ここに追加されます。';

  @override
  String get catalogRecentEmpty => 'まだ何も開いていません。開いたフラクタルがここに表示されます。';

  @override
  String get catalogGoToExplore => '探索に移動';

  @override
  String get catalogSearchEmpty => '検索に一致するフラクタルはありません。';

  @override
  String get catalogSearchSuggestion => 'Julia や Lyapunov などの系統名で検索してみてください。';

  @override
  String get catalogApproximatePreview => '近似プレビュー（低画質）';

  @override
  String get catalogApproximatePreviewShort => '近似表示';

  @override
  String get catalogMathDetails => '数式と制限';

  @override
  String get actionClearSearch => '検索をクリア';

  @override
  String get catalogClearFilters => 'すべてクリア';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'フラクタルビューア';

  @override
  String get semanticFractalCanvas => '操作できるフラクタルの描画領域';

  @override
  String get controlsTitle => '調整';

  @override
  String get presetsTitle => 'プリセット';

  @override
  String get batchExportTitle => '一括書き出し';

  @override
  String get batchExportAllPresets => '全プリセットを書き出す';

  @override
  String get batchExportPreparing => '準備中…';

  @override
  String get batchExportCancelling => 'キャンセル中…';

  @override
  String get batchExportCancelled => 'キャンセルしました';

  @override
  String get batchExportDone => '完了';

  @override
  String batchExportPartial(int exported, int total) {
    return '$total 件中 $exported 件を書き出しました';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '画像 $count 枚をギャラリーにコピーできませんでした。アプリのフォルダにのみ保存しました。',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => '書き出すプリセットがありません。';

  @override
  String get batchExportSavedTo => '保存先：';

  @override
  String get batchExportContactSheet => '一覧画像';

  @override
  String get batchExportCancel => 'キャンセル';

  @override
  String get actionClose => '閉じる';

  @override
  String get actionDismiss => '閉じる';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionApply => '適用';

  @override
  String get builtInPresets => '組み込み';

  @override
  String get userPresets => '自分のプリセット';

  @override
  String get loadingPresets => 'プリセットを読み込み中…';

  @override
  String get noUserPresets => '保存したプリセットはまだありません。';

  @override
  String get presetsLoadFailed => 'プリセットを読み込めませんでした。';

  @override
  String get savePreset => 'プリセットを保存';

  @override
  String get presetNameHint => 'プリセット名';

  @override
  String get presetSaved => 'プリセットを保存しました';

  @override
  String get presetNameRequired => 'プリセット名を入力してください。';

  @override
  String presetSaveFailed(String error) {
    return 'プリセットを保存できませんでした：$error';
  }

  @override
  String get sectionActions => '操作';

  @override
  String get sectionParameters => 'パラメータ';

  @override
  String get sectionGlow => '光彩';

  @override
  String get glowEnable => '有効にする';

  @override
  String get glowStrength => '強さ';

  @override
  String get glowSoftness => '柔らかさ';

  @override
  String get resetView => '表示をリセット';

  @override
  String get resetParams => '値をリセット';

  @override
  String get randomize => 'ランダムに変更';

  @override
  String get kaleidoscopeEnable => '有効にする';

  @override
  String get kaleidoscopeSectors => '分割数';

  @override
  String get kaleidoscopeRotation => '回転';

  @override
  String get kaleidoscopeMirror => '鏡映';

  @override
  String get kaleidoscopeMirrorAlternate => '交互';

  @override
  String get kaleidoscopeMirrorDouble => '二重';

  @override
  String get kaleidoscopeMirrorTriple => '三重';

  @override
  String get kaleidoscopeMirrorNone => 'なし';

  @override
  String get exportTitle => '書き出し';

  @override
  String get exportQuickPresets => 'おすすめ設定';

  @override
  String get exportPresetSocial => 'SNS 向け';

  @override
  String get exportPresetHighQuality => '高画質';

  @override
  String get exportPresetWeb => 'ウェブ用';

  @override
  String get exportPresetTransparent => '透過';

  @override
  String get exportFormat => '形式';

  @override
  String get exportFormatHintPng => '画質が劣化せず、透過にも対応。編集に最適です。';

  @override
  String get exportFormatHintJpg => 'ファイルが小さく、共有に最適です。透過はできません。';

  @override
  String get exportFormatHintWebp => 'WebP への変換にはまだ対応していないため、PNG で書き出します。';

  @override
  String get exportResolution => '解像度';

  @override
  String get exportWidth => '幅';

  @override
  String get exportHeight => '高さ';

  @override
  String get exportQuality => '画質';

  @override
  String get exportAdvancedOptions => '詳細設定';

  @override
  String get exportTransparentBg => '背景を透過';

  @override
  String get exportTransparentBgHint => '他の画像に重ねられるよう背景を除きます';

  @override
  String get exportEmbedMetadata => 'メタデータを埋め込む';

  @override
  String get exportEmbedMetadataHint => '画像ファイルにフラクタルのパラメータを含めます';

  @override
  String get exportWatermark => '透かし';

  @override
  String get exportWatermarkHint => '隅に小さく @FractalForge と入れます';

  @override
  String get exportQuoteOverlay => '引用文を重ねる';

  @override
  String get exportQuoteOverlayHint => '書き出し時に文字の各画素を、背後のフラクタルの反転色にします。';

  @override
  String get exportQuoteOverlayPlaceholder => '中央に表示する引用文を入力';

  @override
  String get textOverlayTitle => '文字を重ねる';

  @override
  String get textOverlaySubtitle => '描画した画像に短い説明を重ねます。';

  @override
  String get tooltipTextOverlayOn => '文字を表示中です。長押しで編集できます。';

  @override
  String get tooltipTextOverlayOff => '文字は非表示です。タップで追加できます。';

  @override
  String get exportScreenResolution => '画面サイズ';

  @override
  String get exportSummary => '書き出し内容';

  @override
  String get exportNow => '今すぐ書き出す';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => '透過 PNG';

  @override
  String exportFailed(String error) {
    return '書き出しに失敗しました：$error';
  }

  @override
  String get exportSaved => '書き出して保存しました';

  @override
  String get exportSavedAppFolderOnly => 'アプリのフォルダにのみ保存しました。';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'アプリのフォルダにのみ保存しました。共有画面は開きませんでした。';

  @override
  String get exporting => '書き出し中…';

  @override
  String get actionRetry => '再試行';

  @override
  String get actionOpenSettings => '設定を開く';

  @override
  String get share => '共有';

  @override
  String get loadingShaders => 'シェーダーを読み込み中…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia => '次数が素数となる Fibonacci 型 Julia';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z) で c を固定し、初期値を (z,w) = (p,p) とします。C² は実座標が4つあり、この2次元の初期断面は不変ではありません。k 回更新した後の第1座標の次数は F(k+2) です。金色は次数が素数のときの発散（k=1: 2; k=2: 3; k=3: 5; k=5: 13）、青はそれ以外の回での発散を表します。暗い部分は N 回以内に発散しなかっただけで、有界性が証明されたわけではありません。数値的に判定できない部分は常に不透明なマゼンタで示します。両方の絶対値が R=max(2+|c|, bailout) を超える必要があり、浮動小数点数の比較は証明にはなりません。添字が素数でも十分ではありません。例えば F19 = 4181 = 37 × 113 です。素数の強調表示は常に有効です。色帯は離散的に固定され、2次式用の平滑化は使いません。';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'Fibonacci の透過 PNG には正常に動作する GPU 描画が必要です。CPU 出力は RGB のみです。背景を透過せずに書き出すか、GPU に切り替えてください。';

  @override
  String get moduleBurningShip => 'Burning Ship';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => '数の壁';

  @override
  String get numberWallSource => '数列';

  @override
  String get numberWallPrime => '法となる素数';

  @override
  String get numberWallColumns => '列数';

  @override
  String get numberWallRows => '行数';

  @override
  String get numberWallOrigin => '列の原点';

  @override
  String get numberWallColorMode => 'セルの配色';

  @override
  String get numberWallWindows => '二値の窓';

  @override
  String get numberWallPrimeHint => '10進数で入力し、適用して素数かどうかを確認してください。';

  @override
  String get numberWallApplyPrime => '検証済みの素数を適用';

  @override
  String get numberWallCheckingPrime => '素数かどうかを厳密に判定中…';

  @override
  String get numberWallPrimeApplied => '検証済みの素数を適用しました。';

  @override
  String get numberWallPrimeUnverified => '検証できなかったため、前の値を維持しました。';

  @override
  String get numberWallPrimeInvalid => '有効な素数ではないため、前の値を維持しました。';

  @override
  String get numberWallVerifying => '法を検証中…';

  @override
  String get numberWallComputing => '有限体上で数の壁を厳密に計算中…';

  @override
  String get numberWallVerificationFailed => '数の壁の設定を検証できませんでした。';

  @override
  String get numberWallRetainedUnverified => '法を検証できなかったため、前の厳密な計算結果を維持しました。';

  @override
  String get numberWallRetainedInvalid => '法が有効な素数ではないため、前の厳密な計算結果を維持しました。';

  @override
  String get numberWallRetainedOrigin => '列の原点が小さすぎるため、前の壁を維持しました。';

  @override
  String get numberWallCancelled => '検証をキャンセルしたため、前の壁を維持しました。';

  @override
  String get numberWallContinue => '検証を続ける';

  @override
  String get numberWallExactCanvas => '整数による厳密計算・キャンバス表示';

  @override
  String get numberWallExactSampler => '整数による厳密計算・GPU 表示';

  @override
  String get numberWallGpuUnavailable => 'GPU 表示は使えません。自動または CPU を選んでください。';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'セル m=$row、n=$column、p=$prime、剰余は $residue。$divisibility';
  }

  @override
  String get numberWallDivisible => 'p で割り切れます';

  @override
  String get numberWallNonzero => 'p で割り切れません';

  @override
  String get numberWallForeground => '0 以外の色';

  @override
  String get numberWallZero => '0 の色';

  @override
  String get numberWallBackground => '背景色';

  @override
  String get numberWallGrid => '格子線';

  @override
  String get numberWallRandomizeModulus => '法をランダムに選ぶ（検証済みの候補のみ）';

  @override
  String get numberWallSeed => '乱数シード';

  @override
  String get numberWallUndo => 'ランダム変更を取り消す';

  @override
  String get numberWallReplay => 'シードから再現';

  @override
  String get numberWallColorHex => 'RGB の16進表記（RRGGBB）';

  @override
  String get numberWallUnsupportedTools =>
      '厳密に計算した静止状態の壁です。アニメーション、ループ、視覚効果は使えません。';

  @override
  String get numberWallResidues => '剰余';

  @override
  String get numberWallSignedPagoda => '符号付き Pagoda 数列';

  @override
  String get numberWallRook => 'ルーク数列';

  @override
  String get numberWallThueMorse => 'Thue–Morse 数列';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro 数列';

  @override
  String get numberWallFibonacci => 'Fibonacci 数列';

  @override
  String get numberWallSquares => '平方数';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => '高倍率ズーム';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => '万華鏡';

  @override
  String get paramIterations => '反復回数';

  @override
  String get moduleFeedbackLoop => 'フィードバックループ';

  @override
  String get feedbackRotation => 'フレームごとの回転角（°）';

  @override
  String get feedbackScale => 'フレームごとの倍率';

  @override
  String get feedbackOffsetX => '横方向のずれ（幅に対する割合）';

  @override
  String get feedbackOffsetY => '縦方向のずれ（高さに対する割合）';

  @override
  String get feedbackHue => 'フレームごとの色相の変化（°）';

  @override
  String get feedbackDecay => 'フレームごとの減衰';

  @override
  String get feedbackSeed => '初期形状';

  @override
  String get feedbackDot => '点';

  @override
  String get feedbackRing => '輪';

  @override
  String get feedbackLine => '線';

  @override
  String get feedbackTunnel => 'トンネル';

  @override
  String get feedbackBloom => '開花';

  @override
  String get feedbackStep => '1コマ進む';

  @override
  String get feedbackReset => 'フィードバックをリセット';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'フレーム $countString';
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

    return '回転 $rotationString 度、倍率 $scaleString、減衰 $decayString、横のずれ $offsetXString、縦のずれ $offsetYString、色相の変化 $hueString 度、初期形状は$seed';
  }

  @override
  String get feedbackReducedMotion => '動きを減らす設定が有効です。「1コマ進む」で次のフレームに進めます。';

  @override
  String get feedbackRenderFailed =>
      'フィードバックのフレームを描画できませんでした。フィードバックをリセットして「1コマ進む」をお試しください。';

  @override
  String get langtonAntRule => '曲がる規則（L/R）';

  @override
  String get langtonAntInvalidRule => 'L と R だけで 2～20 文字入力してください。';

  @override
  String get langtonAntComputing => 'アリの格子を計算中…';

  @override
  String langtonAntBoundary(int steps) {
    return '$steps ステップで格子の境界に達したため停止しました。';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return '現在のステップ：$steps';
  }

  @override
  String get paramSteps => 'ステップ数';

  @override
  String get paramBailout => '発散判定値';

  @override
  String get paramPower => '指数';

  @override
  String get paramColorScheme => '配色';

  @override
  String get paramFractalType => 'フラクタルの種類';

  @override
  String get paramJuliaCReal => 'Julia の C の実部';

  @override
  String get paramJuliaCImag => 'Julia の C の虚部';

  @override
  String get paramPhoenixCReal => 'Phoenix の C の実部';

  @override
  String get paramPhoenixCImag => 'Phoenix の C の虚部';

  @override
  String get paramPhoenixP => 'Phoenix の P（記憶）';

  @override
  String get paramOpacity => '不透明度';

  @override
  String get paramLockOverlay => '重ね表示を固定';

  @override
  String get paramTransparentBg => '背景を透過';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => '彫刻風';

  @override
  String get colorFire => '炎';

  @override
  String get colorOcean => '海';

  @override
  String get colorPsychedelic => '幻想色';

  @override
  String get colorGrayscale => 'グレースケール';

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
  String get tooltipOpenControls => '調整';

  @override
  String get tooltipOpenPresets => 'プリセット';

  @override
  String get tooltipExport => '書き出し';

  @override
  String get viewerActionsMenu => 'ビューアの操作';

  @override
  String get tooltipWallpaper => '壁紙に設定';

  @override
  String get tooltipResetViewWithParams => '表示をリセット。長押しでパラメータをリセット';

  @override
  String get tooltipIncreaseIterationsWithDecrease => '反復回数を増やす。長押しで減らす';

  @override
  String get tooltipColorSchemeWithPalette => '配色。長押しでパレットを開く';

  @override
  String get tooltipRandomizeParamsWithControls => 'パラメータをランダムに変更。長押しで調整';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'パレットをランダムに変更。長押しでパレット設定を開く';

  @override
  String get tooltipQuickSaveWithOptions => '画像を保存。長押しで保存と共有のオプションを開く';

  @override
  String get tooltipKaleidoscopeOn => '万華鏡がオン';

  @override
  String get tooltipKaleidoscopeOff => '万華鏡がオフ';

  @override
  String get tooltipCameraLooper => 'カメラループ';

  @override
  String get tooltipPlayLooper => 'カメラループを再生';

  @override
  String get tooltipPauseLooper => 'カメラループを一時停止';

  @override
  String get tooltipFourierOn => 'Fourier 表示がオン';

  @override
  String get tooltipFourierOff => 'Fourier 表示がオフ';

  @override
  String get fourierOptionsDescription => '現在のフラクタルを空間領域と周波数領域で表示します。';

  @override
  String get fourierSettingsTitle => 'Fourier 表示';

  @override
  String get fourierDisplay => '表示';

  @override
  String get fourierSplit => '分割';

  @override
  String get fourierSpectrum => 'スペクトル';

  @override
  String get fourierResolution => '解像度';

  @override
  String get fourierResolutionAuto => '自動';

  @override
  String get fourierWindowHann => '描画画像に窓関数を適用（Hann）';

  @override
  String get fourierRemoveDc => '平均値（直流成分）を除去';

  @override
  String get fourierOpenLab => 'フラクタル不確定性ラボを開く';

  @override
  String get fourierSpatialUnitsNote => '空間周波数は表示範囲あたりの周期数で、ヘルツではありません。';

  @override
  String get fourierFiniteDisclaimer => '有限の数値実験であり、数学的な証明ではありません。';

  @override
  String get fourierRequiresApp => 'Fourier 解析にはアプリのインストールが必要です。';

  @override
  String get fourierUnavailable => 'Fourier 解析を開始できませんでした。';

  @override
  String get fourierUpdatingSpectrum => 'スペクトルを更新中…';

  @override
  String get fourierFrameUnavailable => 'このフレームのスペクトルは取得できません';

  @override
  String get fourierFrameUnavailableRetained =>
      '現在のフレームのスペクトルを取得できないため、直近の結果を表示しています。';

  @override
  String get fourierSpectrumSemantic => 'Fourier スペクトル';

  @override
  String get fourierLowPower => '低周波のパワー';

  @override
  String get fourierMidPower => '中周波のパワー';

  @override
  String get fourierHighPower => '高周波のパワー';

  @override
  String get fourierDominantVariation => 'Fourier エネルギーの主軸';

  @override
  String get fourierNoStrongDirectionalAxis => '顕著な方向性は検出されませんでした';

  @override
  String get fourierOrientationHorizontal => '水平';

  @override
  String get fourierOrientationVertical => '垂直';

  @override
  String get fourierOrientationDiagonal => '斜め';

  @override
  String get fourierDegrees => '度';

  @override
  String get fourierAt => '角度';

  @override
  String get fourierPercent => 'パーセント';

  @override
  String get fourierEntropy => 'スペクトルエントロピー';

  @override
  String get fourierFlatness => 'スペクトル平坦度';

  @override
  String get fourierAnisotropy => '異方性';

  @override
  String get fourierFlux => 'スペクトル変化量';

  @override
  String get fourierViewportAnalysis => '現在の表示範囲の基礎場を、有限の数値計算で解析します。';

  @override
  String get fourierBaseFieldNote =>
      '画面の描画に実際に使われた基礎場を再現して解析します。流体、変形、祝福演出、操作画面の重ね表示は含みません。';

  @override
  String get compareDivider => '比較の境界線';

  @override
  String get fourierSpatialPane => '描画した空間領域の基礎場';

  @override
  String get fourierSpectrumPane => '標本化した Fourier 振幅';

  @override
  String get uncertaintyLabTitle => 'フラクタル不確定性ラボ';

  @override
  String get uncertaintyLabIntro =>
      '有限の信号を、選んだ空間マスクと Fourier マスクの両方にどの程度集中させられるか推定します。スペクトルの座標は有限格子上の周波数で、音の周波数を示すヘルツではありません。';

  @override
  String get uncertaintyExperiment => '実験';

  @override
  String get uncertaintyProductDust => '中央3分の1を除く Cantor 集合の直積';

  @override
  String get uncertaintySierpinski => 'Sierpiński の絨毯';

  @override
  String get uncertaintyOrthogonalLines => '直交する2直線';

  @override
  String get uncertaintyLineObstruction => '直交する直線による既知の障害';

  @override
  String get uncertaintyLineObstructionExplanation =>
      '球状の穴があるという条件だけでは、周波数空間に一直線に通り抜けられる経路が残り得ます。Cohen の高次元の定理では、対象となる各スケールで、物理空間では球に関する多孔性、周波数空間では直線に沿った多孔性を仮定します。';

  @override
  String get uncertaintyRecursionDepth => '再帰の深さ';

  @override
  String get uncertaintyBaseGrid => '3進格子';

  @override
  String get uncertaintySpatialMask => '空間マスク X';

  @override
  String get uncertaintyFourierMask => 'Fourier マスク Y';

  @override
  String get uncertaintyOccupiedCells => '占有セル数';

  @override
  String get uncertaintyTotalCells => '総セル数';

  @override
  String get uncertaintyEstimating => '推定中…';

  @override
  String get uncertaintyRun => '有限の実験を実行';

  @override
  String get uncertaintyUnavailable => '実験を実行できません';

  @override
  String get uncertaintyEstimatedNorm => '制限付き Fourier 変換の推定ノルム';

  @override
  String get uncertaintyRetainedEnergy => '保持できるエネルギーの推定最大値';

  @override
  String get uncertaintyWorstLeakage => '漏れの推定最小値';

  @override
  String get uncertaintyHilbertSchmidt => 'Hilbert–Schmidt 上界';

  @override
  String get uncertaintyConvergenceResidual => '収束残差';

  @override
  String get uncertaintyAfterIterations => '反復回数';

  @override
  String get uncertaintyConverged => '収束';

  @override
  String get uncertaintyNotConverged => '未収束';

  @override
  String get uncertaintyFiniteEstimate => '有限の実験に基づく推定値です。';

  @override
  String get shareToSocialTargets => 'X／Reddit に共有';

  @override
  String get tooltipShareImage => '画像を共有';

  @override
  String get wallpaperTitle => '壁紙';

  @override
  String get wallpaperAndroidNote => '端末本来の解像度で書き出し、壁紙に設定します。';

  @override
  String get wallpaperIosNote =>
      'iOS ではアプリから直接壁紙を設定できません。「写真」に画像を保存するので、そこから壁紙に設定してください。';

  @override
  String get wallpaperTarget => '設定先';

  @override
  String get wallpaperTargetHome => 'ホーム画面';

  @override
  String get wallpaperTargetLock => 'ロック画面';

  @override
  String get wallpaperTargetBoth => '両方';

  @override
  String get wallpaperPresets => 'プリセット';

  @override
  String get wallpaperPresetPlain => '加工なし';

  @override
  String get wallpaperPresetHome => 'ホーム画面向け';

  @override
  String get wallpaperPresetLock => 'ロック画面向け';

  @override
  String get wallpaperSaveCopy => 'コピーを保存';

  @override
  String get wallpaperSaveCopySubtitle => 'ギャラリーにもコピーを保存します。';

  @override
  String get wallpaperApply => '適用';

  @override
  String get wallpaperApplied => '壁紙を設定しました';

  @override
  String get wallpaperSavedToPhotos => '「写真」に保存しました';

  @override
  String get wallpaperFailed => '壁紙を設定できませんでした';

  @override
  String get wallpaperAppliedCopyFailed => '壁紙は設定できましたが、コピーを保存できませんでした';

  @override
  String get wallpaperCopySavedAppFolderOnly => 'コピーはアプリのフォルダにのみ保存しました。';

  @override
  String wallpaperFailedWithError(String error) {
    return '壁紙を設定できませんでした：$error';
  }

  @override
  String get presetDefault => '既定';

  @override
  String get presetClassic => '標準';

  @override
  String get presetSoftGlow => '柔らかな光';

  @override
  String get presetPsychedelic => '幻想色';

  @override
  String get presetDeepBloom => '深い光彩';

  @override
  String get tooltipExpand => '展開';

  @override
  String get tooltipCollapse => '折りたたむ';

  @override
  String get tooltipPreviousParameter => '前のパラメータ';

  @override
  String get tooltipNextParameter => '次のパラメータ';

  @override
  String get errorOverlayNotReady => '重ね表示の準備ができていません';

  @override
  String get errorCameraNotReady => 'カメラの準備ができていません';

  @override
  String get shaderLoadFailed => 'シェーダーを読み込めませんでした';

  @override
  String get contextMenuResetView => '表示をリセット';

  @override
  String get contextMenuOpenControls => '調整画面を開く';

  @override
  String get contextMenuOpenPresets => 'プリセットを開く';

  @override
  String get contextMenuRandomize => 'ランダムに変更';

  @override
  String get contextMenuExport => '書き出し';

  @override
  String get gestureDoubleTapReset => '表示をリセットしました';

  @override
  String get exportActionSaveImage => '画像を保存';

  @override
  String get exportActionSaveAndShare => '保存して共有';

  @override
  String get exportSaveLocationHint =>
      'Pictures/FractalForge に保存します。ストレージへのアクセス許可は求められません。';

  @override
  String exportSaveFolderHint(String path) {
    return '$path に保存します';
  }

  @override
  String get exportChooseFolderHint => '保存時にフォルダを選択または確認してください。';

  @override
  String get exportFormatFallbackPng => '代わりに PNG を使用';

  @override
  String get exportSavedShareFailed =>
      '書き出して保存しました。共有画面が開かなかったため、「写真」から保存した画像を共有してみてください。';

  @override
  String get accessibilityTitle => 'アクセシビリティ';

  @override
  String get accessibilityHighContrast => '高コントラスト';

  @override
  String get accessibilityHighContrastHint => '明るい色を使い、コントラストを最大にします';

  @override
  String get accessibilityReducedMotion => '動きを減らす';

  @override
  String get accessibilityReducedMotionHint => 'アニメーションや画面切り替えの動きを抑えます';

  @override
  String get accessibilityLargeTargets => 'タップ領域を広げる';

  @override
  String get accessibilityLargeTargetsHint => '操作できる部分を大きくします';

  @override
  String get accessibilityZoomButtons => '拡大・縮小ボタン';

  @override
  String get accessibilityZoomButtonsHint => 'ビューアに拡大・縮小ボタンを表示します';

  @override
  String get accessibilityZoomSizeComparison => '拡大時の大きさ比較';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      '最初の表示幅を1メートルと仮定し、2D の表示範囲を身近なものの大きさと比べます。';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return '拡大率は約10の $exponent 乗倍です。';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': '1メートル',
      'tenCentimetres': '定規の10センチメートル分',
      'centimetre': '定規の1センチメートル分',
      'millimetre': '定規の1ミリ目盛りの間隔',
      'hair': '髪の毛1本の太さ',
      'redBloodCell': '赤血球1個の幅',
      'bacterium': '細菌1個の幅',
      'influenzaVirus': 'インフルエンザウイルス1個の幅',
      'antibody': '抗体1個の幅',
      'glucoseMolecule': 'ブドウ糖分子1個の幅',
      'hydrogenAtom': '水素原子1個の幅',
      'tenthOfAtom': '水素原子1個の幅の10分の1',
      'other': '水素原子1個の幅の100分の1',
    });
    return '最初の表示幅を1メートルとすると、今の表示幅はおよそ$_temp0です。';
  }

  @override
  String get accessibilityScreenReaderActive => 'スクリーンリーダーが有効です';

  @override
  String get accessibilitySystemReducedMotion => 'システム設定で動きを減らす機能が有効です';

  @override
  String get accessibilitySystemHighContrast => 'システム設定で高コントラストが有効です';

  @override
  String get soundEffectsTitle => '効果音';

  @override
  String get soundEffectsEnabled => '操作音';

  @override
  String get soundEffectsEnabledHint => 'ボタンのタップや画面切り替えの際に小さな音を鳴らします';

  @override
  String get soundEffectsVolume => '音量';

  @override
  String get semanticFractalViewer =>
      '操作できるフラクタルビューアです。2本の指を開閉して拡大・縮小、ドラッグして移動します。';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'フラクタル $name、$dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return '「まずはこちら」のフラクタル $name、$dimension';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return '$label のスライダー。現在値は $value、最小値は $min、最大値は $max です。';
  }

  @override
  String get semanticNavExplore => '探索タブ。フラクタル図鑑を閲覧します。';

  @override
  String get semanticBackButton => '前の画面に戻る';

  @override
  String get semanticCloseButton => 'このダイアログを閉じる';

  @override
  String get semanticSearchField => '名前でフラクタルを検索';

  @override
  String get semanticExportButton => '現在のフラクタルを画像として書き出す';

  @override
  String get semanticControlsButton => 'フラクタルのパラメータ調整画面を開く';

  @override
  String get semanticPresetsButton => '保存したプリセットを開く';

  @override
  String get semanticRandomizeButton => 'フラクタルの全パラメータをランダムに変更';

  @override
  String get semanticResetViewButton => '表示を初期位置に戻す';

  @override
  String get semanticResetParamsButton => 'すべてのパラメータを初期値に戻す';

  @override
  String semanticZoomLevel(Object percent) {
    return '拡大率は $percent パーセント';
  }

  @override
  String get semanticLoadingShaders => 'フラクタルのシェーダーを読み込んでいます。お待ちください。';

  @override
  String semanticExportProgress(Object percent) {
    return '画像を書き出しています。$percent パーセント完了しました。';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'フラクタル $name を読み込みました';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'プリセット「$name」を適用しました';
  }

  @override
  String get announceExportComplete => '書き出しが完了しました';

  @override
  String get announceViewReset => '表示を初期状態に戻しました';

  @override
  String get announceParamsRandomized => 'パラメータをランダムに変更しました';

  @override
  String get semanticSplashScreen => 'Fractal Forge の起動画面';

  @override
  String get splashTagline => '無限に広がる数学の模様を探索しよう';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return '初めての方向けの案内、全 $total ステップのうち $step 番目';
  }

  @override
  String get tooltipExitFullscreen => '全画面表示を終了';

  @override
  String get announceEnteredFullscreen => '全画面表示に切り替えました';

  @override
  String get announceExitedFullscreen => '全画面表示を終了しました';

  @override
  String get shareViewLinkTitle => '表示のリンクを共有';

  @override
  String get shareViewLinkDescription =>
      '相手が開いて自由に探索できる表示を送ります。画像を共有するには「画像を書き出す」を使ってください。';

  @override
  String get shareViewLinkCopy => 'リンクをコピー';

  @override
  String get shareViewLinkShare => 'リンクを共有';

  @override
  String shareViewLinkFailed(String action, String error) {
    return '「$action」に失敗しました：$error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'プレビューできません';

  @override
  String get shareFullLinkShow => 'リンク全体を表示';

  @override
  String get shareFullLinkHide => 'リンク全体を隠す';

  @override
  String get shareTitle => 'フラクタルを共有';

  @override
  String shareSubtitle(Object fractalName) {
    return '私が作った $fractalName のフラクタルを見てください！';
  }

  @override
  String get tooltipShare => '共有';

  @override
  String get shareExportTitle => '共有と書き出し';

  @override
  String get shareLinkAction => '表示のリンクをコピー';

  @override
  String get actionCopy => 'コピー';

  @override
  String get actionShare => '共有';

  @override
  String get linkCopied => 'リンクをクリップボードにコピーしました';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'この $fractalName のフラクタルを見てください！ $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return '$fractalName のフラクタル - Flutter Fractals';
  }

  @override
  String get videoExportTitle => '動画を書き出す';

  @override
  String get videoPresetQuickGif => 'お手軽 GIF';

  @override
  String get videoPresetSocial => 'SNS 向け';

  @override
  String get videoPresetHighQuality => '高画質';

  @override
  String get videoPresetLoop => 'ループ GIF';

  @override
  String get videoTabAnimation => 'アニメーション';

  @override
  String get videoTabQuality => '画質';

  @override
  String get videoTabAdvanced => '詳細';

  @override
  String get videoAnimationType => 'アニメーションの種類';

  @override
  String get videoDuration => '長さ';

  @override
  String get videoFrames => 'フレーム';

  @override
  String get videoZoomFactor => '拡大倍率';

  @override
  String get videoEasing => '速度変化';

  @override
  String get videoParameterSweep => 'パラメータの連続変化';

  @override
  String get videoSelectParameter => 'パラメータを選択';

  @override
  String get videoSweepStart => '開始値';

  @override
  String get videoSweepEnd => '終了値';

  @override
  String get videoPingPong => '往復再生';

  @override
  String get videoPingPongHint => '逆再生して開始値に戻ります';

  @override
  String get videoFormat => '形式';

  @override
  String get videoResolution => '解像度';

  @override
  String get videoFrameRate => 'フレームレート';

  @override
  String get videoQualityPreset => '画質';

  @override
  String get videoLoop => 'ループ';

  @override
  String get videoLoopHint => 'アニメーションを繰り返し再生します';

  @override
  String get videoWatermark => '透かしを追加';

  @override
  String get videoWatermarkHint => '「Flutter Fractals」のロゴを入れます';

  @override
  String get videoEstimatedOutput => '出力の見積もり';

  @override
  String get videoTotalFrames => '総フレーム数';

  @override
  String get videoEstimatedSize => '推定ファイルサイズ';

  @override
  String get videoExportNow => '動画を書き出す';

  @override
  String get videoExporting => '動画を書き出し中…';

  @override
  String videoExportProgress(Object current, Object total) {
    return '全 $total フレーム中 $current フレーム目を描画中';
  }

  @override
  String get videoExportComplete => '動画を書き出しました';

  @override
  String videoExportFailed(String error) {
    return '動画の書き出しに失敗しました：$error';
  }

  @override
  String get tooltipExportVideo => '動画を書き出す';

  @override
  String get tooltipOpenHistory => '履歴';

  @override
  String get autoPilotAlignmentLabel => '自動操作を一時停止しました。拡大する位置を中央の十字に合わせてください。';

  @override
  String get autoExploreTitle => '自動探索';

  @override
  String get autoExploreSubtitle => '見どころを自動で探します';

  @override
  String get autoExplorePausedUserCorrection => '表示の調整中は自動操作を一時停止します。';

  @override
  String get autoExploreZoomOnlyDescription =>
      '自動探索では、2D なら細部に向かって移動し、3D ならズームのみを行います。';

  @override
  String get autoExploreMiniCopyTitle => '小さな相似形にズーム';

  @override
  String get autoExploreMiniCopyUnavailable =>
      '小さな相似形への経路を作れませんでした。縮小して再試行するか、相似形へのズームをオフにしてください。';

  @override
  String get autoExploreContinueTitle => '次のフラクタルに進む';

  @override
  String get autoExploreContinueSubtitle => 'ズームするたびに別のフラクタルをランダムに探索します。';

  @override
  String get autoExploreTourLength => 'ツアーの長さ';

  @override
  String get autoExploreEndlessTour => '無制限';

  @override
  String get autoExploreTourFinished => 'ツアーが終了しました';

  @override
  String get autoExploreContinueTour => '続ける';

  @override
  String get actionResume => '再開';

  @override
  String get tooltipStartExplore => '自動探索を開始';

  @override
  String get tooltipPauseExplore => '自動探索を一時停止';

  @override
  String get statusIdle => '探索の準備完了';

  @override
  String get statusPaused => '一時停止中';

  @override
  String get statusExploring => '探索中…';

  @override
  String get speedLabel => '速度';

  @override
  String get speedSlow => '遅い';

  @override
  String get speedFast => '速い';

  @override
  String get actionPlay => '再生';

  @override
  String get actionPause => '一時停止';

  @override
  String get actionStop => '停止';

  @override
  String get historyTitle => '履歴';

  @override
  String historyPosition(Object current, Object total) {
    return '全 $total 件中 $current 件目';
  }

  @override
  String get historyGoBack => '戻る';

  @override
  String get historyGoForward => '進む';

  @override
  String get historyTabHistory => '履歴';

  @override
  String get historyTabFavorites => 'お気に入り';

  @override
  String get historyEmptyTitle => '履歴はまだありません';

  @override
  String get historyEmptySubtitle => 'フラクタルの探索を始めると履歴が残ります';

  @override
  String get favoritesEmptyTitle => 'お気に入りはまだありません';

  @override
  String get favoritesEmptySubtitle => '気に入った表示を保存すると、すぐに開けます';

  @override
  String get saveFavoriteTitle => 'お気に入りに保存';

  @override
  String get favoritePlaceholder => 'この表示の名前を入力';

  @override
  String get buttonCancel => 'キャンセル';

  @override
  String get buttonSave => '保存';

  @override
  String get renameFavoriteTitle => 'お気に入りの名前を変更';

  @override
  String get deleteFavoriteTitle => 'お気に入りを削除';

  @override
  String deleteFavoriteMessage(Object name) {
    return '「$name」を削除しますか？この操作は取り消せません。';
  }

  @override
  String get buttonDelete => '削除';

  @override
  String get alreadyFavorite => '保存済み';

  @override
  String get saveAsFavorite => 'お気に入りとして保存';

  @override
  String get disable3dMessage =>
      'この端末では 3D フラクタルは無効です。\n（Mandelbulb のシェーダー読み込みが途中で止まるためです。）';

  @override
  String get deepZoomCpuFallback => '高倍率ズーム。タップで CPU の高精度描画に切り替え';

  @override
  String get rendererAuto => '描画方式：自動';

  @override
  String get rendererCpu => '描画方式：CPU のみ';

  @override
  String get rendererGpu => '描画方式：GPU のみ（デバッグ）';

  @override
  String get tooltipGpuDebug => 'GPU デバッグレポート';

  @override
  String get tooltipRandomFractal => 'ランダムなフラクタル';

  @override
  String get deletePresetTitle => 'プリセットを削除';

  @override
  String deletePresetMessage(Object name) {
    return '「$name」を削除しますか？この操作は取り消せません。';
  }

  @override
  String get presetDeleted => 'プリセットを削除しました';

  @override
  String get presetDeleteFailed => 'プリセットを削除できませんでした';

  @override
  String get renamePresetTitle => 'プリセット名を変更';

  @override
  String get renamePresetHint => '新しいプリセット名';

  @override
  String get presetRenamed => 'プリセット名を変更しました';

  @override
  String get presetRenameFailed => 'プリセット名を変更できませんでした';

  @override
  String get tooltipDeletePreset => 'プリセットを削除';

  @override
  String get tooltipRenamePreset => 'プリセット名を変更';

  @override
  String get quickActionSaveLocation => '現在の位置を保存';

  @override
  String get quickActionOpenPresets => 'プリセットを開く';

  @override
  String get quickActionRandomFractal => 'ランダムなフラクタル';

  @override
  String get quickActionBackInHistory => '表示履歴を戻る';

  @override
  String get quickActionForwardInHistory => '表示履歴を進む';

  @override
  String get quickActionRendererMode => '描画モード';

  @override
  String get quickActionViewLogs => 'ログを表示';

  @override
  String get quickActionGpuDebugReport => 'GPU デバッグレポート';

  @override
  String get debugReportOpenShaderLab => 'シェーダーラボを開く';

  @override
  String get debugReportCopyJson => 'JSON をコピー';

  @override
  String get rendererBackendTitle => '描画方式';

  @override
  String get rendererBackendSubtitle => 'フラクタルの描画方式を選んでください。自動をおすすめします。';

  @override
  String get rendererBackendAuto => '自動';

  @override
  String get rendererBackendAutoSubtitle =>
      '正常に動作するときは GPU を使い、必要に応じて CPU に切り替えます。';

  @override
  String get rendererBackendCpuOnly => 'CPU のみ（安定）';

  @override
  String get rendererBackendCpuOnlySubtitle => '常に安定した CPU 描画を使います。';

  @override
  String get rendererBackendGpuOnly => 'GPU のみ（デバッグ）';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      '常に GPU 描画を試みます。端末によっては画面が黒くなったり、正しく表示されなかったりします。';

  @override
  String get cpuFallbackTryGpu => 'GPU を試す';

  @override
  String get cpuFallbackReport => '報告';

  @override
  String get cpuFallbackBannerMessage => 'GPU の出力が黒く見えたため、CPU 描画に切り替えました。';

  @override
  String get looperTitle => 'カメラループ';

  @override
  String get looperKeyframeLoop => 'A/B ループ';

  @override
  String get looperSeamlessZoom => '継ぎ目のないズーム';

  @override
  String get looperSuggestMiniCopy => 'B に小さな相似形を使う';

  @override
  String get looperMiniCopyUnavailable =>
      'さらに奥に小さな相似形が見つかりません。B を手動で設定するか、A の表示範囲を広げてください。';

  @override
  String get looperSeamlessDeeperB => 'さらに拡大してから、もう一度 B を設定してください。';

  @override
  String get looperSeamlessUnsupported =>
      '継ぎ目のないズームにはシェーダーを使った 2D 表示が必要です。この表示では A/B ループを使ってください。';

  @override
  String get looperCrossfade => '継ぎ目のクロスフェード';

  @override
  String get looperCloseMatch => 'ほぼ一致';

  @override
  String get looperPartialMatch => '一部一致';

  @override
  String get looperPoorMatch => '一致度が低い';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match。グレースケールの平均差は最大 255 のうち $differenceString です。';
  }

  @override
  String get looperSimilarityPending => '一致度を確認中…';

  @override
  String get looperSimilarityUnavailable => '一致度を推定できません。';

  @override
  String looperGifSummary(String duration) {
    return 'GIF・$duration・無限ループ';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'この倍率では CPU 描画が必要です。キーフレームの拡大率を下げるか、A/B ループを使ってください。';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle =>
      'カメラとパラメータをキーフレームに保存して、ループをプレビューしたり GIF に書き出したりできます。最長15秒です。';

  @override
  String get looperSetStartHint => '開始位置に移動し、A を設定してください。';

  @override
  String get looperSetEndHint => '次の位置に移動し、B を設定してください。';

  @override
  String get looperIdenticalKeyframes =>
      'キーフレームがすべて同じです。表示位置かパラメータを変更し、もう一度 B を設定してください。';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'キーフレーム $count 個の準備ができました',
    );
    return '$_temp0。ループをプレビューするか、書き出してください。';
  }

  @override
  String get looperSetA => 'A を設定';

  @override
  String get looperSetB => 'B を設定';

  @override
  String looperRandomizePoint(Object label) {
    return '$label をランダムに変更';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'カメラ位置 $label をランダムに変更し、プレビューを停止しました。';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'カメラ位置 $label は変更していません。利用できないか、値が無効か、限界に達しています。';
  }

  @override
  String get looperAddRandomPoint => 'ランダムな位置を追加';

  @override
  String get looperRandomUnavailableTrajectory => '軌道設定が有効な間はカメラ位置をランダムに選べません。';

  @override
  String looperUpdatePoint(Object label) {
    return '$label を更新';
  }

  @override
  String looperAddPoint(Object label) {
    return '$label を追加';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'キーフレーム $label を削除';
  }

  @override
  String get looperDuration => '長さ';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds 秒／最長15秒';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds 秒';
  }

  @override
  String get looperPreview => 'プレビュー';

  @override
  String get looperStop => '停止';

  @override
  String get looperExportGif => 'GIF を書き出す';

  @override
  String get looperShareLoopTooLarge => 'ループが大きすぎてリンクに含められませんでした。';

  @override
  String get looperExportSuccess => 'ループ GIF を書き出しました';

  @override
  String looperExportFailed(String error) {
    return 'ループ GIF の書き出しに失敗しました：$error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'ループ GIF を保存しました。共有画面が開かなかったため、保存したファイルを手動で共有してください。';

  @override
  String get shaderErrorTryAgain => 'もう一度試す';

  @override
  String get shaderErrorGoBack => '戻る';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return 'ログ（$filtered/$total）';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件',
    );
    return 'ログを書き出す（$_temp0）';
  }

  @override
  String get logCopyText => 'テキストをコピー';

  @override
  String get logShareText => 'テキストを共有';

  @override
  String get logShareJson => 'JSON を共有';

  @override
  String get logCopied => 'ログをクリップボードにコピーしました';

  @override
  String logShareFailed(String error) {
    return '共有に失敗しました：$error';
  }

  @override
  String get logFilterTooltip => '絞り込むレベル';

  @override
  String get logFilterAll => 'すべて';

  @override
  String get logFilterDebug => 'デバッグ以上';

  @override
  String get logFilterInfo => '情報以上';

  @override
  String get logFilterWarn => '警告以上';

  @override
  String get logFilterError => 'エラーのみ';

  @override
  String get logNoEntries => 'ログはありません';

  @override
  String get logTooltipExport => '書き出す';

  @override
  String get logTooltipClear => 'クリア';

  @override
  String get exportSimpleModeHint =>
      '簡易モードです。おすすめ設定を選び、「画像を保存」または「保存して共有」をタップしてください。';

  @override
  String get exportCustomizeModeHint => 'カスタマイズが有効です。書き出し設定をすべて表示しています。';

  @override
  String get exportButtonSimple => '簡易';

  @override
  String get exportButtonCustomize => 'カスタマイズ';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy => '今の操作を終えてから、もう一度リンクを開いてください。';

  @override
  String get homeLinkRenderUnconfirmed => '前のビューアの描画が完了しなかったため、リンクを開きませんでした。';

  @override
  String get homeOpenLinkAnyway => 'それでもリンクを開く';

  @override
  String homeUnknownFractalType(Object type) {
    return '不明なフラクタルの種類：$type';
  }

  @override
  String get homeFractalCountBadge => '1113 種類のフラクタル';

  @override
  String get catalogAllFractals => 'すべてのフラクタル';

  @override
  String get catalogCategoriesScrollForward => '他のカテゴリ';

  @override
  String get catalogCategoriesScrollBack => '前のカテゴリ';

  @override
  String get catalogFilterAll => 'すべて';

  @override
  String get catalogFilterSortOrder => '並べ替え';

  @override
  String get catalogSortByCategory => 'カテゴリ順';

  @override
  String get catalogSortAlphabetical => 'アルファベット順（A-Z）';

  @override
  String get catalogSortAlphabeticalShort => 'A-Z';

  @override
  String get catalogSwitchToList => 'リスト表示に切り替え';

  @override
  String get catalogSwitchToMiniatures => 'サムネイル表示に切り替え';

  @override
  String get catalogSwitchToGrid => 'グリッド表示に切り替え';

  @override
  String get catalogListView => 'リスト表示';

  @override
  String get catalogGridView => 'グリッド表示';

  @override
  String get catalogFeatured => '注目';

  @override
  String get catalogFilterCategories => 'カテゴリ';

  @override
  String get catalogResults => '検索結果';

  @override
  String get catalogCategories => 'カテゴリ';

  @override
  String get actionClearFilters => '絞り込みを解除';

  @override
  String get historyCurrentLocation => '現在地';

  @override
  String get historySaveAsFavorite => 'お気に入りとして保存';

  @override
  String get historyUnnamed => '名前なし';

  @override
  String get historyRename => '名前を変更';

  @override
  String get historyDelete => '削除';

  @override
  String get navBack => '戻る';

  @override
  String get navDockZoomOutTooltip => '縮小';

  @override
  String get navDockZoomInTooltip => '拡大';

  @override
  String get viewerSecondaryActionHint => '長押しまたは Shift+Enter で別の操作を開きます。';

  @override
  String get viewerSecondaryActionTouchHint => '長押しで別の操作を開きます。';

  @override
  String get viewerRandomizeShape => '形をランダムに変更';

  @override
  String get viewerRandomizeColors => '色をランダムに変更';

  @override
  String get viewerRandomizeHint => 'タップでランダムに変更、長押しで編集します。';

  @override
  String get viewerDismissRandomHint => 'ヒントを閉じる';

  @override
  String get tooltipFullscreen => '全画面表示';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return '$min から $max まで調整できます';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'フラクタル $count 件',
      one: 'フラクタル1件',
    );
    return '$name セクション、$_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'フラクタル $count 件',
    );
    return '$label の絞り込み、$_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return '$title の調整項目';
  }

  @override
  String get tooltipReportFractal => 'フラクタルを報告';

  @override
  String get randomOptionsTitle => 'ランダム選択の設定';

  @override
  String get randomOptionsSubtitle => 'カテゴリを選び、フラクタル、パラメータ、色をランダムに変更します。';

  @override
  String get randomCategoriesTitle => 'ランダム選択の対象カテゴリ';

  @override
  String get randomCategoriesSubtitle => 'ランダムに選ぶフラクタルのカテゴリを指定します。';

  @override
  String get randomCategoriesAll => 'すべてのカテゴリ';

  @override
  String get randomCategoriesRequired => '少なくとも1つのカテゴリを選んでください。';

  @override
  String get randomOptionsCatalogDescription => '図鑑の別の項目に切り替えます。';

  @override
  String get randomOptionsParamsDescription => 'このフラクタルのまま、調整値をランダムに変えます。';

  @override
  String get randomOptionsColors => 'ランダムな色';

  @override
  String get randomOptionsColorsDescription => 'このフラクタルのまま、別のパレットを選びます。';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      '現在の画像を保存、共有、または端末に合わせて調整します。';

  @override
  String get exportOptionsSubtitle => '現在の画像を保存または共有します。';

  @override
  String get exportOptionsExportDescription => '解像度と背景の透過を設定します。';

  @override
  String get exportOptionsLinkDescription => '今と同じ表示を再現できるリンクをコピーします。';

  @override
  String get exportOptionsImageDescription => '画像を描画し、インストール済みのアプリに送ります。';

  @override
  String get exportOptionsWallpaperDescription => 'この表示をホーム画面やロック画面の壁紙に設定します。';

  @override
  String get kaleidoscopeOptionsTitle => '万華鏡の分割';

  @override
  String get kaleidoscopeOptionsSubtitle => 'この表示の対称数と鏡映方法を選びます。';

  @override
  String get kaleidoscopeWedgeCount => '扇形の数';

  @override
  String get kaleidoscopeMirrorWedges => '扇形を鏡映';

  @override
  String get kaleidoscopeMirrorWedgesDescription => '各扇形を反転し、放射状の対称性を際立たせます。';

  @override
  String get hudPalette => 'パレット';

  @override
  String get hudKaleidoscope => '万華鏡';

  @override
  String get hudRotation => '回転';

  @override
  String get hudResetViewLabel => '表示をリセット';

  @override
  String get hudResetParamsLabel => 'パラメータをリセット';

  @override
  String get hudRandomizeTooltip => 'パラメータをランダムに変更';

  @override
  String get hudSemanticKaleidoscopeSectors => '万華鏡の分割数';

  @override
  String get hudSemanticKaleidoscopeRotation => '万華鏡の回転';

  @override
  String get paletteChoicesUnavailable => 'このフラクタルではパレットを選択できません。';

  @override
  String get paletteOffset => 'オフセット';

  @override
  String get settingsAccessibilitySubtitle => '高コントラスト、動きの軽減、タップ領域の拡大';

  @override
  String get settingsControlsSubtitle => 'タッチ操作とビューアのツールを調整';

  @override
  String get controlsDragSensitivity => 'ドラッグ感度';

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
  String get controlsDoubleTapZoom => 'ダブルタップでズーム';

  @override
  String get controlsViewerToolbar => 'ビューアのツールバー';

  @override
  String get controlsRestoreToolbar => 'ツールバーを元に戻す';

  @override
  String get controlsRestoreToolbarConfirm => '6 つのツールをすべて元の順序で表示しますか？';

  @override
  String controlsMoveToolUp(String tool) {
    return '$tool を上に移動';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return '$tool を下に移動';
  }

  @override
  String get settingsPaletteSubtitle => 'カラーパレットをカスタマイズ';

  @override
  String get settingsFormulaLab => '数式ラボ';

  @override
  String get settingsFormulaLabSubtitle => '独自の FRM 数式を入力してプレビュー';

  @override
  String get settingsDebugMode => 'デバッグモード';

  @override
  String get settingsDebugModeSubtitle => 'ビューアに「フラクタルを報告」ボタンを表示';

  @override
  String get ambientSound => '環境音';

  @override
  String get ambientSoundVolume => '環境音の音量';

  @override
  String ambientSoundVolumePercent(int percent) {
    return '環境音の音量：$percent%';
  }

  @override
  String get ambientSoundUnavailable => '環境音を再生できません。もう一度オンにしてみてください。';

  @override
  String get settingsExplorationReminder => '探索時間のお知らせ';

  @override
  String get settingsExplorationReminderInterval => 'お知らせの間隔';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分',
    );
    return '探索を始めてから $_temp0が経ちました。';
  }

  @override
  String get settingsAbout => 'このアプリについて';

  @override
  String settingsVersion(Object version) {
    return 'バージョン $version';
  }

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsThemeDarkDescription => '濃い灰色の背景に宇宙を思わせる紫のテーマ';

  @override
  String get settingsThemeOled => '有機 EL ブラック';

  @override
  String get settingsThemeOledDescription => '有機 EL 画面向けの真っ黒な背景';

  @override
  String get settingsThemeHighContrast => '高コントラスト';

  @override
  String get settingsThemeHighContrastDescription => '見やすいようにコントラストを最大にします';

  @override
  String get exportResolutionScreen => '画面';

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
  String get exportResolutionInstagramStory => 'Instagram ストーリーズ（1080×1920）';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'カスタム';

  @override
  String get settingsColorTheme => '配色テーマ';

  @override
  String get settingsColorThemeSubtitle => 'コントラストと背景のスタイルを選びます。';

  @override
  String get settingsAboutBlurb =>
      'GPU による高速なリアルタイム描画と高倍率ズームで、正式収録の 1113 種類のフラクタルを探索できます。';

  @override
  String get settingsSourceCode => 'ソースコード';

  @override
  String get settingsSourceCodeSubtitle => 'GitHub で Fractal Forge を見る';

  @override
  String get settingsSourceCodeOpenFailed => 'ソースコードを開けません。';

  @override
  String get settingsLicencesAndCredits => 'ライセンスとクレジット';

  @override
  String get settingsLicencesLoadFailed => 'ライセンスとクレジットを読み込めません。もう一度お試しください。';

  @override
  String get frmFormulaFieldLabel => 'FRM 数式';

  @override
  String get frmRender => '描画';

  @override
  String get frmTapRenderToPreview => '「描画」をタップしてプレビュー';

  @override
  String get frmSyntaxHelp =>
      '演算子 + - * / ^、関数（sqr、conj、exp、sin など）、(re, im) 形式の定数、変数 pixel / z / c が使えます。標準の発散条件は |z|² > 4 です。条件を変えるには cabs2(z) <= 4 のような行を追加してください。';

  @override
  String get debugReportTitle => 'GPU デバッグレポート';

  @override
  String debugReportSavedReport(Object path) {
    return 'レポートを保存しました：$path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'スクリーンショットを保存しました：$path';
  }

  @override
  String get debugReportCopiedJson =>
      'GPU デバッグ用 JSON をクリップボードにコピーしました。Telegram に貼り付けてください。';

  @override
  String fractalReportSaved(Object path) {
    return 'レポートを保存しました：$path';
  }

  @override
  String fractalReportFailed(String error) {
    return '報告に失敗しました：$error';
  }

  @override
  String get reportDialogTitle => '描画の問題を報告';

  @override
  String get reportDialogSymptoms => '該当する症状をすべて選んでください';

  @override
  String get reportDialogSymptomsHint => '現在の表示、パラメータ、タグを保存します。';

  @override
  String get reportDialogNotes => 'メモ';

  @override
  String get reportDialogNotesHint => '修正に役立つ詳細（任意）';

  @override
  String get reportDialogCopyHint =>
      'ラベルを選んでメモを追加し、レポートをコピーして AI コーディングエージェントに渡してください。自動送信はされません。';

  @override
  String get reportDialogPreview => 'レポートのプレビュー';

  @override
  String get reportDialogCopiedText => 'レポートをコピーしました';

  @override
  String get reportDialogAiInstructions =>
      '以下で選択したラベルとメモをもとに、Flutter Fractal Forge のこのフラクタルを調査し、修正または改善してください。再現用リンクと記録されたパラメータや表示を使って現象を再現してください。描画状態が示すのは選択した描画方式であり、性能の実測結果ではありません。原因を特定し、必要な箇所だけを変更して、関連テストと描画確認で検証してください。';

  @override
  String get reportDialogPublish => 'GitHub に公開';

  @override
  String get reportDialogPublishHint =>
      'レポートは Pi Bolt に送信されます。メモと表示設定を含む Issue が GitHub で一般公開されます。';

  @override
  String get reportPublishing => '端末に保存しました。GitHub に公開中…';

  @override
  String get reportPublicationUnconfirmed =>
      'GitHub への公開を確認できませんでした。レポートは端末に保存されています。';

  @override
  String get reportDialogSave => 'レポートを保存';

  @override
  String get reportDialogCopyJsonTitle => 'レポートの JSON をコピー';

  @override
  String get reportDialogCopiedJson => 'レポートの JSON をコピーしました';

  @override
  String get reportGroupRendering => '画像と動作速度';

  @override
  String get reportGroupNavigation => '移動とズーム';

  @override
  String get reportGroupControls => '操作と設定';

  @override
  String get reportGroupCatalog => 'カタログ・書き出し・共有';

  @override
  String get reportTagFreezes => 'アプリが固まる';

  @override
  String get reportTagCrashes => 'アプリが突然終了する';

  @override
  String get reportTagFlicker => '画像がちらつく';

  @override
  String get reportTagArtifacts => '余計な線やブロックが表示される';

  @override
  String get reportTagColors => '色がおかしい';

  @override
  String get reportTagRotationReversed => '回転の向きが逆';

  @override
  String get reportTagPanReversed => '移動の向きが逆';

  @override
  String get reportTagZoomDrift => 'ズームの中心がずれる';

  @override
  String get reportTagUnresponsive => '操作に反応しない';

  @override
  String get reportTagOverlap => 'ボタンが重なる';

  @override
  String get reportTagExportMismatch => '書き出した画像がプレビューと異なる';

  @override
  String get reportTagLinkMismatch => '共有リンクで別の表示が開く';

  @override
  String get reportTagLowPerformance => '動作が遅い';

  @override
  String get reportTagWeakDeepZoom => '高倍率ズームに弱い';

  @override
  String get reportTagNeedsDeepZoomImplementation => '高倍率ズームの実装が必要';

  @override
  String get reportTagLowDetail => '細部が粗い';

  @override
  String get reportTagNoImage => '画像が出ない';

  @override
  String get reportTagBadInitialView => '初期表示が不適切';

  @override
  String get reportTagBadDefaultParams => '初期値が不適切';

  @override
  String get reportTagNeedsMoreControlParams => '調整項目が足りない';

  @override
  String get reportTagRandomizeBreaks => 'ランダム変更で不具合が起きる';

  @override
  String get reportTagRemoveCandidate => '削除候補';

  @override
  String get reportTagBadThumbnail => 'サムネイルが不適切';

  @override
  String get reportTagWrongFractal => '別のフラクタルが表示される';

  @override
  String get reportTagMissingShader => 'シェーダーがない';

  @override
  String get reportTagOther => 'その他';

  @override
  String get moduleZetaCriticalStrip => 'Riemann ゼータ関数の臨界帯';

  @override
  String get zetaContours => '色の等高線';

  @override
  String get zetaPhaseOnly => '位相のみ';

  @override
  String get zetaPhaseAndModulus => '位相と絶対値の帯';

  @override
  String get zetaGpuOnly =>
      'このゼータ関数の図には専用シェーダーが必要です。GPU 描画に切り替えてください。CPU による代替描画はありません。';

  @override
  String get zetaGuides => '帯と表示範囲の補助線';

  @override
  String get moduleRecamanArcs => 'Recamán 数列';

  @override
  String get moduleSacksSpiral => 'Sacks らせん';

  @override
  String get sacksMarks => '印';

  @override
  String get sacksPrimes => '素数';

  @override
  String get sacksPrimesAndSquares => '素数と平方数';

  @override
  String get moduleUlamSpiral => 'Ulam らせん';

  @override
  String get ulamStartValue => '中心の値';

  @override
  String get ulamPattern => '模様';

  @override
  String get ulamPrimes => '素数';

  @override
  String get ulamRandom => '素数と同じ密度でランダムに配置';

  @override
  String get recamanTerms => '項数';

  @override
  String get recamanLineWidth => '線幅（px）';

  @override
  String get recamanLayout => '円弧の配置';

  @override
  String get recamanAlternating => '交互';

  @override
  String get recamanAllAbove => 'すべて上側';

  @override
  String get modulePerronTree => 'Besicovitch — Perron の木（有限）';

  @override
  String get perronDepth => '構成の深さ';

  @override
  String get perronOverlap => 'ハートの倍率';

  @override
  String get perronAngle => '回転角（度）';

  @override
  String get perronGlow => '光彩の強さ';

  @override
  String get perronStyle => '描画スタイル';

  @override
  String get perronGeometric => '幾何学的';

  @override
  String get perronLuminous => '発光';

  @override
  String get perronHue => '色相';

  @override
  String get perronGpuOnly =>
      'この有限の Perron の木の表示にはシェーダーが必要です。CPU 描画は使えず、代替画像も表示されません。';

  @override
  String get recursiveSineSphereName => '正弦関数で再帰的に変形した球';

  @override
  String get recursiveSineSphereDepth => '変形の深さ';

  @override
  String get recursiveSineSphereStrength => '変形の強さ';

  @override
  String get recursiveSineSphereRadius => '球の半径';

  @override
  String get recursiveSineSpherePhase => '位相（ラジアン）';

  @override
  String get recursiveSineSphereRaySteps => '光線のステップ数上限';

  @override
  String get recursiveSineSphereAnimate => '位相をアニメーションで変化';

  @override
  String get viewerFormulaDetails => '数式の詳細';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name。数式と制限を表示します。';
  }

  @override
  String get viewerUndo => '元に戻す';

  @override
  String get viewerRedo => 'やり直す';

  @override
  String get viewerPlayCompact => '再生';

  @override
  String get viewerEditCompact => '編集';

  @override
  String get viewerEditHint => '「編集」をタップでシャッフル、長押しで調整できます。';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String get viewerEditHintOn => 'オン';

  @override
  String get viewerEditHintOff => 'オフ';

  @override
  String get viewerColorCompact => '色';

  @override
  String get viewerMixCompact => '混合';

  @override
  String get viewerSaveCompact => '保存';

  @override
  String get viewerEditTools => 'フラクタルを編集';

  @override
  String get viewerChooseColors => '色を選択。長押しでランダムに変更';

  @override
  String get viewerToolsCompact => 'ツール';

  @override
  String get viewerMoreTools => 'ツール';

  @override
  String get viewerToolOptions => 'オプション';

  @override
  String get viewerCopyLinkAction => 'リンクをコピー';

  @override
  String get viewerActionSectionSaveShare => '保存と共有';

  @override
  String get viewerActionSectionExploreAnimate => '探索とアニメーション';

  @override
  String get viewerActionSectionVisualEffects => '視覚効果';

  @override
  String get viewerActionSectionViewReport => '表示と報告';

  @override
  String get viewerActionSettingsPalette => 'パレット設定';

  @override
  String get viewerActionSettingsExplore => '探索設定';

  @override
  String get viewerActionSettingsKaleidoscope => '万華鏡の設定';

  @override
  String get viewerActionSettingsFourier => 'Fourier 解析の設定';

  @override
  String get viewerActionSettingsText => '重ねる文字を編集';

  @override
  String get viewerActionSettingsCyclePalette => '次のパレット';

  @override
  String get viewerActionSettingsExploreCompact => '探索の設定';

  @override
  String get viewerActionSettingsPaletteCompact => 'パレットを編集';

  @override
  String get viewerActionSettingsCyclePaletteCompact => '次のパレット';

  @override
  String get viewerActionSettingsFourierCompact => 'Fourier 解析の設定';

  @override
  String get viewerActionSettingsTextCompact => '文字を編集';

  @override
  String get viewerActionSettingsTextCompactTitle => '文字';

  @override
  String get viewerActionSettingsReportCompact => '報告';

  @override
  String get viewerActionSettingsRandomCompact => 'ランダム選択';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier 解析';

  @override
  String get paletteRainbow => '虹';

  @override
  String paletteReliefName(String base, int number) {
    return '$base の浮き彫り $number';
  }

  @override
  String get paletteHueRed => '赤';

  @override
  String get paletteHueOrange => 'オレンジ';

  @override
  String get paletteHueYellow => '黄';

  @override
  String get paletteHueLime => '黄緑';

  @override
  String get paletteHueGreen => '緑';

  @override
  String get paletteHueTeal => '青緑';

  @override
  String get paletteHueCyan => 'シアン';

  @override
  String get paletteHueBlue => '青';

  @override
  String get paletteHueViolet => 'すみれ色';

  @override
  String get paletteHueMagenta => 'マゼンタ';

  @override
  String get paletteHuePink => 'ピンク';

  @override
  String get paletteCyclic => '循環';

  @override
  String get paletteNonCyclic => '非循環';

  @override
  String get palettePreviewUnavailable => 'パレットをプレビューできません';

  @override
  String get mathMilnorLimits =>
      '着想を得た図であり、エキゾチック球面ではありません。N 回以内に発散しなくても有界とは限りません。調べるのは 0 の軌道のみで、連結性軌跡の全体ではありません。';

  @override
  String get mathTriangleUnion => '平行移動した三角形の和集合';

  @override
  String get mathPerronLimits => '有限の近似であり、面積ゼロの集合や針の連続運動を示すものではありません。';

  @override
  String get mathImplicitSurface => '3次元の陰関数曲面';

  @override
  String get mathLevelSetIntersection => '安全側に見積もった等位集合との交差';

  @override
  String get mathSineSphereLimits =>
      '正弦関数で有限回変形した球であり、符号付き距離関数（SDF）でも無限のフラクタルでもありません。';

  @override
  String get mathDomainWarping => 'Íñigo Quílez の定義域の変形に着想を得ています';

  @override
  String get mathNumberWalls => '数の壁';

  @override
  String get mathFiniteField => '有限体';

  @override
  String get mathDiscreteField => '離散場';

  @override
  String get mathToeplitzDeterminants => '厳密な Toeplitz 行列式';

  @override
  String get mathWallSimilarity => '自己相似性は数列と法によって変わります';

  @override
  String get mathWallVariants => '同じ数の壁で数列を変えたもの';

  @override
  String get mathComplexDynamics => '複素力学系';

  @override
  String get mathRootFinding => '求根法';

  @override
  String get mathGeometricConstructions => '反復関数系（IFS）と幾何学的構成';

  @override
  String get mathMapsAndFlows => '写像・流れ・アトラクター';

  @override
  String get mathTilings => '平面充填・置換・L 系';

  @override
  String get mathAutomata => 'セルオートマトンと成長';

  @override
  String get mathScientificFields => '場・スペクトル・科学的可視化';

  @override
  String get mathArtisticSystems => '手続きによる生成と芸術表現';

  @override
  String get mathUnclassified => '未分類';

  @override
  String get mathReviewedRecurrence => 'ソースで確認済みの漸化式';

  @override
  String get mathNamedConfiguration => '名前付き設定';

  @override
  String get mathUnverifiedIdentity => '同一性は未検証';

  @override
  String get mathFormulaNotReviewed => '数式は未確認';

  @override
  String get mathInspiredTiling => '平面充填に着想を得た可視化';

  @override
  String get mathInspiredPacking => '充填に着想を得た構成';

  @override
  String get mathParameters => 'パラメータ設定';

  @override
  String get mathExponentFamily => '指数を変えた関数族の一例';

  @override
  String get mathColoringVariant => '配色の違い';

  @override
  String get mathMeasurementVariant => '配色・測定方法の違い';

  @override
  String get mathRelatedMethod => '関連する手法';

  @override
  String get mathDifferentRecurrence => '異なる漸化式';

  @override
  String get mathParameterPlane => 'パラメータ平面';

  @override
  String get mathDynamicalPlane => '力学平面';

  @override
  String get mathRootBasins => '根の吸引域';

  @override
  String get mathEscapeView => '発散・有界性の表示';

  @override
  String get mathSlice2d => '2次元断面';

  @override
  String get mathVolume3d => '3次元立体';

  @override
  String get mathComplex => '複素数';

  @override
  String get mathReal => '実数';

  @override
  String get mathQuaternion => '四元数';

  @override
  String get mathBicomplex => '双複素数';

  @override
  String get mathUnverified => '未検証';

  @override
  String get mathDiscrete => '離散';

  @override
  String get mathView2d => '2D 表示';

  @override
  String get mathView3d => '3D 表示';

  @override
  String get mathReviewedConfiguration => '漸化式はソースで確認済み。名前付きの初期設定です。';

  @override
  String get mathNumericalRegularization => '漸化式はソースで確認済み。数値計算で正則化を行う場合があります。';

  @override
  String get mathConvergenceCaution => '更新則はソースで確認済み。色は収束の証明にはなりません。';

  @override
  String get mathUnboundUpdate => '緩和係数の uniform 変数に値が設定されていないため、実際の更新則は未検証です。';

  @override
  String get mathTilingLimits => '平面充填に着想を得ています。厳密な置換による充填かどうかは未検証です。';

  @override
  String get mathPackingLimits => '充填に着想を得ています。標準の接触条件を満たすかは未検証です。';

  @override
  String get mathInspiredRule => '規則に着想を得た手続き的な可視化';

  @override
  String get mathRuleView => '手続き的な規則の表示';

  @override
  String get mathRuleVisualization => '手続き的な規則の可視化';

  @override
  String get mathNearestRoot => '最も近い根に応じた吸引域の彩色';

  @override
  String get mathInitialConditions => '初期条件ごとの発散・有界性を示し、軌道密度は示しません';

  @override
  String get mathTimeSlice => '4次元状態の時間とともに変化する2次元断面';

  @override
  String get mathEscapeTime => '発散までの時間';

  @override
  String get mathOrbitTrap => '軌道トラップによる彩色';

  @override
  String get mathHouseholder => 'Householder 補正';

  @override
  String get mathNoRelationship => '関係は確認されていません';

  @override
  String get mathJuliaParameters => '2次 Julia のパラメータ設定';

  @override
  String get mathExponentLimits => '指数を変えた関数族の一例。多項式とは限りません。';

  @override
  String get mathPhoenixMemory => '漸化式が異なります。記憶項があり、Julia の配色を変えただけではありません。';

  @override
  String get mathMandelbrotColoring => '2次 Mandelbrot の配色・測定方法を変えたもの';

  @override
  String get mathConjugatePower => '漸化式が異なり、べき乗の前に複素共役を取ります。';

  @override
  String get mathAbsolutePower => '漸化式が異なり、べき乗の前に成分ごとの絶対値を取ります。';

  @override
  String get mathProceduralRule => '規則の設定に基づく手続き的な可視化で、CA の時間発展を検証したものではありません。';

  @override
  String get mathRootMethods => '関連する求根法ですが、同じ手法の別名ではありません。';

  @override
  String get mathAperiodicTilings => '関連する非周期的な平面充填ですが、同じものの別名ではありません。';

  @override
  String get mathInversiveConstructions =>
      '関連する反転による構成ですが、次元が異なります。断面・射影の関係は未検証です。';

  @override
  String get mathAlgebraDimension => '基礎となる代数の次元と描画の次元が異なります';

  @override
  String get mathDifferentAlgebra => '異なる代数上の関連手法であり、複素数版の別名ではありません。';

  @override
  String get mathUnverifiedFormula => '未検証の数式です。この描画方式は数学的な確認を受けていません。';

  @override
  String get mathPerformance => 'ライブ演出用フラクタル';

  @override
  String get mathProjectionXZ => '有限の3次元軌道を x-z 平面に射影';

  @override
  String get mathProjectionOblique => '有限の3次元軌道を正規直交基底をもつ斜めの平面に射影';

  @override
  String get mathFixedStep => '固定刻みの RK4 軌道';

  @override
  String get mathTrajectoryLimits =>
      '有限の数値近似です。シード、刻み幅、初期に除くステップ数、サンプル数を保存します。旧形式の表示では従来の図を維持します。';

  @override
  String get mathNumberTheory => '数論';

  @override
  String get mathDomainColoring => '定義域の彩色';

  @override
  String get mathBorwein => '関数等式と Borwein の加速法を用いたイータ級数';

  @override
  String get mathZetaLimits =>
      '−10 ≤ Re(s) ≤ 10、|Im(s)| ≤ 50 での ζ の数値計算です。色が集まる点が零点です。自明な零点は実軸上の負の偶数にあります。Re(s) = ½ 上に表示した非自明な零点は Riemann 予想を図示したもので、証明ではありません。';

  @override
  String get mathSquareGrid => '正方格子';

  @override
  String get mathAntWalk => '多色のアリの厳密な歩行';

  @override
  String get mathAntLimits => '有界な格子上の有限回の歩行';

  @override
  String get mathAntRules => '同じアリで曲がる規則を変えたもの';

  @override
  String get mathIntegers => '整数';

  @override
  String get mathSquareSpiral => '整数の正方形らせん';

  @override
  String get mathUlam => 'Ulam の素数らせん';

  @override
  String get mathUlamLimits => '有限の正方形らせん上の素数分布であり、自己相似フラクタルではありません。';

  @override
  String get mathArchimedeanSpiral => '整数を並べたアルキメデスのらせん';

  @override
  String get mathSacks => 'Sacks の数のらせん';

  @override
  String get mathSacksLimits => '有限のらせん上の素数分布であり、自己相似フラクタルではありません。';

  @override
  String get mathNumberLine => '数直線上の半円';

  @override
  String get mathRecaman => 'OEIS A005132 の円弧図';

  @override
  String get mathRecamanLimits => '有限の整数列の図であり、自己相似フラクタルではありません。';

  @override
  String mathStartingName(String name) {
    return '初期設定：$name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation。0 の有限軌道のみを表示します。';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation。Re(s) < ½ では反射公式を使います。色相は arg ζ(s)、任意で表示できる帯は log|ζ(s)| を示します。明るい補助線は Re(s) = ½、暗い補助線は Re(s) = 0 と 1 を示します。';
  }

  @override
  String get mathLatticeLimits => '環状に並ぶ256点、最大160世代。各点は前の行の両隣の値を使います。';

  @override
  String mathAntRule(String turn) {
    return '$turn に従って曲がり、色を (k + 1) mod（規則の長さ）に変更してから、1マス進みます';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation。中心を k = 1 とし、右、上、左、下の順に正方形の輪を広げます。0–500 番目の輪では試し割りで素数を厳密に判定します。';
  }

  @override
  String get mathSacksRule => '整数 n を半径 √n、角度 2π√n に配置します。平方数は x 軸の正の部分に並びます。';

  @override
  String get mathRecamanRule =>
      'a(0) = 0。差が正で未使用なら a(n) = a(n−1) − n、それ以外は a(n) = a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations。初期値 $seed からの有限の RK4 近似。dt=$step、初期に除くステップ数=$burnIn、サンプル数=$samples、射影=$projection。旧形式の保存済み表示では初期条件の図を維持します。';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation。分枝を選んだ実数乗（atan）。$initial。半径の下限は 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation。有理写像の変種であり、逆反復ではありません。$initial。半径の下限は 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation。次数が整数の多項式。$initial。半径の下限は 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation。2次の Tricorn';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation。べき関数族の一例';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation。べき関数族の一例で、分枝を選んだ実数乗を使います';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation。軌道トラップのモード $mode は測定方法や配色を変えますが、漸化式は変えません。';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation。超越関数の成分を +/-20 に制限し、対数と除算を安全に計算します。';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation。入力成分を +/-12 に制限し、対数と除算を安全に計算します。';
  }

  @override
  String mathLifeRule(String rule) {
    return 'ライフゲーム型 $rule。規則を手続き的に可視化したもので、CA の時間発展を検証したものではありません。';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation。除算を正則化しています。色は収束の証明にはなりません。';
  }

  @override
  String mathUnboundFormula(String equation) {
    return '実際の数式は未検証です。シェーダーの式は $equation ですが、緩和係数の uniform 変数に値が設定されていません。';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation。除算を正則化しています。';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; 角度はラジアン。(0.1, 0) から最初の 50 ステップを除き、各ピクセルを通過回数ではなく、残りの軌道上の最も近い点までの距離で色付けします。';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations。初期状態 = 4*pixel。発散・有界性を表示します。';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation。四元数。$initial';
  }

  @override
  String get mathStartingConfiguration => '初期設定';

  @override
  String get mathCurrentRule => '現在の規則・数式';

  @override
  String get mathFibonacciStatus =>
      'C² の2次元の初期断面であり、不変ではありません。暗い部分は N 回以内に発散しなかっただけで、有界性が証明されたわけではありません。浮動小数点数の比較は証明にはなりません。';

  @override
  String get moduleUniformSpanningTree => '一様全域木';

  @override
  String get treeDescription =>
      '有限の正方格子上で Wilson 法によりループを消去しながらランダムに歩きます。境界の頂点は格子内の隣接点にのみつながります。頂点をタップすると根までの経路が表示されます。リセットすると1手ずつ再生できます。';

  @override
  String get treeSide => '格子の一辺';

  @override
  String get treeRoot => '根';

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
  String get treeSeed => 'シード';

  @override
  String get treeBudget => '歩数の上限';

  @override
  String get treeReset => '歩行をリセット';

  @override
  String get treeFinish => '最後まで歩く';

  @override
  String get treeStep => '1歩進む';

  @override
  String treeStatus(int vertex, int root) {
    return '頂点 $vertex・根 $root';
  }

  @override
  String treeWalking(int step) {
    return '歩行の第 $step 歩';
  }

  @override
  String get treeCapped => '歩数の上限に達しました。上限を増やすかシードを変えてください。';

  @override
  String get moduleSleTrace => 'Schramm–Loewner の軌跡（SLE）';

  @override
  String get sleDescription =>
      '上半平面で弦状 SLE の有限近似をたどります。シードから生成した分散 κt のブラウン運動を駆動関数として、切れ込みが動きます。理論上の次元は極限曲線のものです。';

  @override
  String get sleKappa => '拡散係数 κ';

  @override
  String get sleSteps => 'ステップ数';

  @override
  String get sleMillis => '時間刻み（× 0.001）';

  @override
  String get sleSeed => 'シード';

  @override
  String get sleReseed => 'シードを更新';

  @override
  String sleSettings(int seed, int steps) {
    return 'シード $seed・$steps ステップ';
  }

  @override
  String sleTheory(String dimension) {
    return '理論上の次元 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'FK ランダムクラスター';

  @override
  String get fkDescription =>
      'つながった格子点を同じ色で示します。金色の線は最長の境界ループです。境界を接続すると外枠を通して境界上の格子点がつながります。q = 1 では各辺が独立に確率 p で開きます。q が大きいと、すべての辺の更新を12回繰り返しても標本が平衡に達しないことがあります。';

  @override
  String get fkSize => '一辺の格子点数';

  @override
  String get fkP => '辺のパラメータ p';

  @override
  String get fkQ => 'クラスターの重み q';

  @override
  String get fkSeed => 'シード';

  @override
  String get fkWired => '境界の格子点を接続';

  @override
  String get fkFreeLabel => '自由境界';

  @override
  String get fkWiredLabel => '接続境界';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'クラスター',
      one: 'クラスター',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => '自己相似測度';

  @override
  String get measureDescription =>
      '重み付き写像 fᵢ(x) = rᵢx + tᵢ が質量をどう分配するか比べます。棒は各範囲を囲む区間、帯は有限のヒストグラムです。式には異なる合成写像ごとの確率を使い、写像が重なる場合も推定値を求めます。';

  @override
  String measureRate(int index) {
    return '比率 $index（÷12）';
  }

  @override
  String measureShift(int index) {
    return '平行移動量 $index（÷12）';
  }

  @override
  String measureWeight(int index) {
    return '重み $index';
  }

  @override
  String measureDimension(String value) {
    return '推定次元・min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => '一致する写像を統合しました';

  @override
  String get measureRebuild => '再構成';

  @override
  String get modulePoissonVoronoiCrossing => 'Poisson–Voronoi の横断';

  @override
  String get vorDescription =>
      'p を上げると、各セルの印を変えずに占有セルを増やせます。辺を共有してつながるセルを同じ色で、横断経路を金色で示します。この有限の Poisson 近似では正方形内の最大180点を抽出し、外側の点は無視します。';

  @override
  String get vorProbability => '占有確率 p';

  @override
  String get vorSeed => 'シード';

  @override
  String get vorBudget => '探索上限（セル数）';

  @override
  String get vorFound => '横断経路が見つかりました';

  @override
  String get vorAbsent => 'この有限の範囲には横断経路がありません';

  @override
  String get vorCapped => '計算量の上限に達したため探索を停止しました';

  @override
  String get mathProjectionCamera => '回転可能な3D軌道';

  @override
  String get moduleLorenz3D => 'Lorenz アトラクター（3D）';

  @override
  String get moduleRossler3D => 'Rössler アトラクター（3D）';

  @override
  String get moduleHenonRecurrence => 'エノン写像の再帰プロット';

  @override
  String get henonRecurrenceRate => '再帰率';

  @override
  String get mathHenonRecurrence =>
      '原点から 100 ステップ進んだ後の 256 点を比較します。明るいセルは、2 回の訪問位置の距離がしきい値以下であることを示します。';

  @override
  String get moduleDoubleDimer => '二重ダイマーのループ';

  @override
  String get dimerDescription =>
      '有限の正方格子で独立な2つの完全マッチングを比べます。共通の辺は灰色で1回だけ表示し、残りのループは入れ子の深さで色分けします。この有限モデルは半平面でのスケーリング極限を表すものではありません。';

  @override
  String get dimerLayer => 'レイヤー';

  @override
  String get dimerGrid => '格子の大きさ';

  @override
  String get dimerSeed => 'シード';

  @override
  String get dimerBudget => '数え上げの上限（状態数）';

  @override
  String get dimerOverlay => '重ね合わせ';

  @override
  String get dimerA => 'マッチング A';

  @override
  String get dimerB => 'マッチング B';

  @override
  String get dimerLoops => 'ループのみ';

  @override
  String get dimerCapped => '数え上げの上限に達し、標本を得られませんでした。上限を増やすか、格子を小さくしてください。';

  @override
  String get moduleEpicycles => '周転円';

  @override
  String get epicyclesPath => '経路';

  @override
  String get epicyclesStar => '星';

  @override
  String get epicyclesSquare => '正方形';

  @override
  String get epicyclesKoch => 'Koch 雪片';

  @override
  String get epicyclesHilbert => 'Hilbert のループ';

  @override
  String get epicyclesCustom => '独自の経路';

  @override
  String get epicyclesTerms => '項数';

  @override
  String get epicyclesSpeed => '速度';

  @override
  String get epicyclesShowCircles => '円を表示';

  @override
  String get epicyclesShowTrace => '軌跡を表示';

  @override
  String get epicyclesWave => '円と波';

  @override
  String get epicyclesDrawing => '円で描く';

  @override
  String get epicyclesDraw => '描く';

  @override
  String get epicyclesTime => '時間';

  @override
  String get epicyclesReadyToDraw => 'グラフ上に一筆で描いてください。指を離すと線が閉じます。';

  @override
  String get epicyclesShortStroke => 'もう少し長く、8点以上を通る線を描いてください。前の経路は維持しました。';

  @override
  String get epicyclesEmptyStroke => 'グラフ上を移動しながら線を描いてください。前の経路は維持しました。';

  @override
  String get epicyclesUnavailable => '周転円を読み込めませんでした。モジュールを開き直してください。';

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
      other: '円は $count 個',
    );
    return '周転円。経路は $path、$_temp0、誤差は経路の大きさの $errorString パーセントです。';
  }

  @override
  String get epicyclesWaveValue => '円と波。回転する点の高さが正弦波を描きます。';

  @override
  String get param4DSlice => '4次元断面';

  @override
  String get moduleTesseract => '正八胞体';

  @override
  String get tesseractView => '4次元表示';

  @override
  String get tesseractWireframe => '正八胞体の骨組み';

  @override
  String get tesseractHypersphere => '超球面の断面';

  @override
  String get tesseractSlicePosition => '断面の位置（w）';

  @override
  String tesseractAngle(String plane) {
    return '$plane 平面での回転';
  }

  @override
  String get tesseractProjectionDistance => '投影距離（w）';

  @override
  String tesseractAxis(String axis) {
    return '$axis 軸';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return '回転角は $angles です。';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'w = $wString の断面は空です。断面を見るには w を −1 から 1 の間に動かしてください。';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'w = $wString の断面は点です。';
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

    return 'w = $wString の断面は半径 $radiusString の球です。';
  }

  @override
  String get tesseractLoading => '4次元図形を読み込み中…';

  @override
  String get tesseractUnavailable =>
      '4次元図形を読み込めませんでした。アプリを再起動するか、ページを再読み込みしてください。';

  @override
  String get coastlineMeasure => '測定';

  @override
  String get coastlineTitle => '海岸線を測る定規';

  @override
  String get coastlineShape => '基準図形';

  @override
  String get coastlineSnowflake => 'Koch 雪片';

  @override
  String get coastlineOpenCurve => '閉じていない Koch 曲線';

  @override
  String get coastlineReference => '基準曲線に沿ってコンパスで長さを測ります。元の一辺の長さを1とします。';

  @override
  String get coastlineRuler => '定規の長さ';

  @override
  String coastlineRulerValue(String ruler) {
    return '定規の長さ：$ruler';
  }

  @override
  String get coastlineLength => '測定した長さ';

  @override
  String coastlineLengthValue(String length) {
    return '測定した長さ：$length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return '次元の推定値：$estimate。既知の値：$known。';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return '深さ $depth・定規の範囲：$small～$large';
  }

  @override
  String get coastlineChart => '両対数近似・次元 = 1 − 傾き';

  @override
  String get coastlineLogRuler => 'ln(定規の長さ)';

  @override
  String get coastlineLogLength => 'ln(測定した長さ)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return '定規の長さは $ruler、測定した長さは $length です。';
  }

  @override
  String get coastlineLoading => '基準曲線を測定中…';

  @override
  String get coastlineUnavailable =>
      '測定結果を読み込めませんでした。「測定」を閉じて開き直してください。直らない場合はアプリを再読み込みしてください。';

  @override
  String get startupLoading => '読み込み中…';

  @override
  String get startupFailed => '起動できませんでした';

  @override
  String get startupRecovery =>
      'アプリの読み込みが完了しませんでした。再試行するか、診断のため SAFE_MODE=1 を指定して起動してください。';

  @override
  String get safeModeBanner => 'セーフモード：端末のクラッシュの原因を調べるため、シェーダー描画を無効にしています。';

  @override
  String get catalogListPreviewApproximate => '近似表示';

  @override
  String get gaussianQuaternionSlice => '四元数の断面';

  @override
  String gaussianStepValue(int limit) {
    return '歩幅の二乗の上限：$limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return '乱数シード：$seed';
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
    return '継ぎ目のクロスフェード・$percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return '書き出し設定「$name」、$details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return '書き出し設定「$name」、$details、選択中';
  }

  @override
  String exportPlan(String format, String resolution) {
    return '$format・$resolution';
  }

  @override
  String exportFormatWithFallback(String format, String fallback) {
    return '$format（$fallback）';
  }

  @override
  String exportFileDetail(String resolution, String format, String size) {
    return '$resolution・$format・$size';
  }

  @override
  String get exportVideoDefaults => '動画の書き出し画面は開発中です。「書き出し」をタップすると既定の設定で実行します。';

  @override
  String shareFractalCaption(String name) {
    return 'Fractal Forge の $name。';
  }

  @override
  String get shareDiagnosticLog => 'Flutter Fractal Forge の診断ログ';

  @override
  String get failureRetry => 'もう一度お試しください。';

  @override
  String get failureStorage => '空き容量と書き込み権限を確認してから、もう一度お試しください。';

  @override
  String get failureDirectory => '保存先のフォルダを開けませんでした。アクセス権を確認して、もう一度お試しください。';

  @override
  String get failureUnsupported => 'この環境ではこの操作は使えません。';

  @override
  String get failureSize => '画像サイズを小さくして、もう一度お試しください。';

  @override
  String get failureBusy => '今の書き出しが終わってから、もう一度お試しください。';

  @override
  String get batchRestoreFailed => '元の表示に戻せませんでした。フラクタルを開き直してください。';

  @override
  String batchExportItem(int index, int total, String name) {
    return '書き出し中（$index/$total）：$name';
  }

  @override
  String get batchBuildingSheet => '一覧画像を作成中…';

  @override
  String batchCancelledAfter(int count, int total) {
    return '$total 件中 $count 件でキャンセルしました';
  }

  @override
  String batchExportLocation(String path) {
    return '保存先：$path';
  }

  @override
  String batchSheetLocation(String path) {
    return '一覧画像：$path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status。$warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return '壁紙を設定できませんでした：$error コピーはアプリのフォルダにのみ保存しました。';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status。$warning';
  }

  @override
  String frmSyntaxError(int position) {
    return '$position 文字目の FRM 構文に誤りがあります。下の例を確認してください。';
  }

  @override
  String frmUnknownVariable(String name) {
    return '不明な変数：$name';
  }

  @override
  String get frmEvaluationFailed => '数式を評価できませんでした。変数と演算を確認してください。';

  @override
  String get cpuFallbackTitle => '安定した CPU 描画を使用中';

  @override
  String get trajectoryRenderFailed =>
      '軌道を描画できませんでした。表示をリセットするか、別のフラクタルをお試しください。';

  @override
  String cpuCheckPassed(String ratio) {
    return 'CPU 検査：合格 比率=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'CPU 検査：警告 比率=$ratio';
  }

  @override
  String get cpuRenderFailed => 'CPU 描画に失敗しました。別のフラクタルをお試しください。';

  @override
  String get cpuHighResolution => '高解像度 ✦';

  @override
  String get rendererHighPrecision => '高精度（CPU）';

  @override
  String get rendererFiniteTrajectory => '有限の RK4 軌道';

  @override
  String get rendererPrecisionPending => '高精度描画の待機中';

  @override
  String get rendererDeepPreview => 'GPU 高倍率プレビュー';

  @override
  String get rendererCpuPrecision => 'CPU 高精度描画';

  @override
  String get fourierSpatialView => '空間領域の表示';

  @override
  String get fourierMagnitude => 'Fourier 振幅';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees 度',
    );
    return 'Fourier エネルギーの主軸は$orientation方向、角度は $_temp0';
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
    return 'Fourier スペクトル。低周波のパワーは $low パーセント、中周波は $mid パーセント、高周波は $high パーセントです。$axis。スペクトルエントロピーは $entropy、スペクトル平坦度は $flatness、異方性は $anisotropy、スペクトル変化量は $flux です。現在の表示範囲の基礎場を有限の数値計算で解析した結果です。';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return '現在のフレームのスペクトルを取得できないため、直近の結果を表示しています。$summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return '再帰の深さ：$depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return '3進格子：$side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '全 $total セル',
    );
    String _temp1 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: ' $occupied セルを占有',
    );
    return '$name、$_temp0のうち$_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return '制限付き Fourier 変換の推定ノルム：$value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return '保持できるエネルギーの推定最大値：$value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return '漏れの推定最小値：$value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Hilbert–Schmidt 上界：$value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations 回',
    );
    return '$_temp0反復後の収束残差：$value（$status）';
  }

  @override
  String get shaderErrorTitle => 'シェーダーエラー';

  @override
  String shaderAttempt(int attempt, int total) {
    return '試行 $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'シェーダーをコンパイルできませんでした。この端末はこのフラクタルに対応していない可能性があります。';

  @override
  String get shaderMissing => 'シェーダーファイルが見つかりません。アプリを再インストールしてください。';

  @override
  String get shaderMemory => 'GPU メモリが不足しています。他のアプリを閉じてみてください。';

  @override
  String get shaderUnsupported => 'この GPU は、このフラクタルのシェーダーが必要とする機能に対応していません。';

  @override
  String get shaderCompilationTip =>
      'このフラクタルのシェーダーは、お使いの GPU に対応していない可能性があります。より単純なフラクタルをお試しください。';

  @override
  String get shaderMissingTip => 'シェーダーファイルがないようです。アプリを再インストールすると直る場合があります。';

  @override
  String get shaderMemoryTip => '他のアプリを閉じて GPU メモリを空けてから、もう一度お試しください。';

  @override
  String get shaderUnsupportedTip =>
      'お使いの端末の GPU は、このフラクタルに必要な機能に対応していない可能性があります。';

  @override
  String get shaderRestartTip => '問題が続く場合は、アプリまたは端末を再起動してみてください。';

  @override
  String get errorShowDetails => '詳細を表示';

  @override
  String get errorHideDetails => '詳細を隠す';

  @override
  String get errorStackTrace => 'スタックトレース';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行',
    );
    return '$trace\n…ほか $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'シェーダーのコンパイルまたは読み込みに失敗しました。別のフラクタルを試すか、アプリを再起動してください。';

  @override
  String get errorNetworkTitle => '接続エラー';

  @override
  String get errorNetworkRecovery => '接続できません。インターネット接続を確認してください。';

  @override
  String get errorCriticalTitle => '問題が発生しました';

  @override
  String get errorCriticalRecovery => '予期しないエラーが発生しました。アプリを再起動してください。';

  @override
  String get errorGenericTitle => 'エラーが発生しました';

  @override
  String get errorGenericRecovery => '問題が発生しました。もう一度お試しください。';

  @override
  String get errorShaderPermanent => 'シェーダーを読み込めませんでした';

  @override
  String get errorShaderIncompatible =>
      'この端末はこのフラクタルに対応していません。別のフラクタルをお試しください。';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'シェーダーをコンパイルできませんでした。最大 $total 回のうち $attempt 回目の試行です。';
  }

  @override
  String get errorSwitchFractal => 'フラクタルを切り替え';

  @override
  String get shaderLabTitle => 'シェーダーラボ';

  @override
  String get shaderLabFailed => 'FragmentProgram の読み込みエラー';

  @override
  String get shaderLabLoading => 'FragmentProgram：読み込み中…';

  @override
  String get shaderLabLoaded => 'FragmentProgram：読み込み完了';

  @override
  String get shaderLabRun => 'テストを実行';

  @override
  String get shaderLabRunning => '実行中…';

  @override
  String get shaderLabSolid => '1）単色（Container）';

  @override
  String get shaderLabGradient => '2）組み込みの LinearGradient';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title（暗い画素の割合：$ratio）';
  }

  @override
  String get shaderLabLoadingShader => 'シェーダーを読み込み中…';

  @override
  String viewerFourierHint(String action) {
    return '現在のフラクタルを空間領域と周波数領域で表示します。$action';
  }

  @override
  String viewerZoomComparisonSpoken(String zoom, String comparison) {
    return '$zoom$comparison';
  }

  @override
  String tesseractRotationAndSlice(String rotation, String slice) {
    return '$rotation$slice';
  }

  @override
  String screenReaderSliderValue(String value, int percent) {
    return '$value（$percent%）';
  }

  @override
  String exportTooLarge(int width, int height, int limit) {
    return '書き出しサイズが大きすぎます。$width×$height は上限の $limit 画素を超えています。小さいサイズを選んでください。';
  }

  @override
  String get performanceTitle => '描画性能';

  @override
  String get performanceShort => '性能';

  @override
  String get performanceUnavailable => '取得不可';

  @override
  String get performanceBuild => '構築';

  @override
  String get performanceRaster => 'ラスタライズ';

  @override
  String get performanceTotal => '合計';

  @override
  String get performanceLong => '遅延';

  @override
  String get performanceMemory => 'メモリ';

  @override
  String get performanceExcellent => '非常に良好';

  @override
  String get performanceGood => '良好';

  @override
  String get performanceFair => '普通';

  @override
  String get performancePoor => '低調';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'シェーダーのコンパイルを $count 回検出しました',
    );
    return '$_temp0';
  }
}
