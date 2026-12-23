// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Milnor — Brieskorn에서 착안한 궤도';

  @override
  String get milnorGpuOnly =>
      '이 궤도는 셰이더로만 렌더링할 수 있습니다. CPU에서는 볼 수 없으며 대체 이미지도 표시되지 않습니다.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => '이 프랙탈의 최고 확대 배율';

  @override
  String get catalogOption3Fold => '3중 회전 대칭';

  @override
  String get catalogOption6Fold => '6중 회전 대칭';

  @override
  String get catalogOptionBilateral => '좌우 대칭';

  @override
  String get catalogOptionBlueYellowOpponent => '파랑·노랑 대립색';

  @override
  String get catalogOptionClassicBubbles => '기본 비눗방울';

  @override
  String get catalogOptionCrystalline => '결정 구조';

  @override
  String get catalogOptionCube => '정육면체';

  @override
  String get catalogOptionCubicVoids => '정육면체 빈 공간';

  @override
  String get catalogOptionCubicZZz => '3차 z(zz)';

  @override
  String get catalogOptionCubicZzZ => '3차 (zz)z';

  @override
  String get catalogOptionCustom => '사용자 지정';

  @override
  String get catalogOptionDensity => '밀도';

  @override
  String get catalogOptionHighContrastMono => '고대비 흑백';

  @override
  String get catalogOptionHorseshoe => '말발굽';

  @override
  String get catalogOptionLazySusan => '회전판';

  @override
  String get catalogParamRateSequence => '비율 순서';

  @override
  String get catalogParamRateC => '비율 C';

  @override
  String get lyapunovGpuOnly => '이 랴푸노프 수열은 CPU에서 표시할 수 없습니다. GPU로 전환하세요.';

  @override
  String get lazySusanGpuOnly => '회전판에는 GPU가 필요합니다. GPU로 전환하거나 다른 변형을 선택하세요.';

  @override
  String get catalogOptionHydrogenBlue => '수소의 푸른빛';

  @override
  String get catalogOptionLinear => '선형';

  @override
  String get catalogOptionMagmaCore => '마그마 중심부';

  @override
  String get catalogOptionNone => '없음';

  @override
  String get catalogOptionOctahedron => '정팔면체';

  @override
  String get catalogOptionOrganic => '유기적 형태';

  @override
  String get catalogOptionPearlDrift => '떠다니는 진주';

  @override
  String get catalogOptionQuadratic => '2차';

  @override
  String get catalogOptionQuadraticJulia => '2차 Julia';

  @override
  String get catalogOptionSinusoidal => '사인파';

  @override
  String get catalogOptionSpectral => '스펙트럼';

  @override
  String get catalogOptionSphere => '구';

  @override
  String get catalogOptionSpherical => '구형';

  @override
  String get catalogOptionSpiral => '나선';

  @override
  String get catalogOptionSwirl => '소용돌이';

  @override
  String get catalogOptionTetrahedral => '정사면체형';

  @override
  String get catalogOptionTorus => '원환면';

  @override
  String get catalogOptionViridisDepth => 'Viridis 깊이';

  @override
  String get catalogOptionWarmCoolRelief => '난색·한색 부조';

  @override
  String get catalogParamAImag => 'a (허수부)';

  @override
  String get catalogParamAReal => 'a (실수부)';

  @override
  String get catalogParamAdvection => '이류';

  @override
  String get catalogParamAffineScale => '아핀 변환 배율';

  @override
  String get catalogParamAffineWeight => '아핀 변환 가중치';

  @override
  String get catalogParamAlpha => '알파';

  @override
  String get catalogParamAlphaWeight => '알파 가중치';

  @override
  String get catalogParamAngularRepeats => '각도별 반복 횟수';

  @override
  String get catalogParamArchesPerSpan => '경간당 아치 수';

  @override
  String get catalogParamAutomatonMode => '오토마톤 모드';

  @override
  String get catalogParamBImag => 'b (허수부)';

  @override
  String get catalogParamBReal => 'b (실수부)';

  @override
  String get catalogParamBarThickness => '막대 두께';

  @override
  String get catalogParamBaseFrequency => '기본 주파수';

  @override
  String get catalogParamBasinCount => '끌림 영역 수';

  @override
  String get catalogParamBetaWeight => '베타 가중치';

  @override
  String get catalogParamBirthMask => '탄생 마스크';

  @override
  String get catalogParamBranchAngle => '분기 각도';

  @override
  String get catalogParamBranchDensity => '가지 밀도';

  @override
  String get catalogParamBranchPoint => '분기점';

  @override
  String get catalogParamBranchRatio => '분기 비율';

  @override
  String get catalogParamBranchScale => '가지 배율';

  @override
  String get catalogParamBranchSpread => '가지 퍼짐';

  @override
  String get catalogParamBulbPower => '구근 지수';

  @override
  String get catalogParamC2Imag => 'C2 허수부';

  @override
  String get catalogParamC2Real => 'C2 실수부';

  @override
  String get catalogParamCImag => 'C 허수부';

  @override
  String get catalogParamCImagLabel => 'C 허수부';

  @override
  String get catalogParamCReal => 'C 실수부';

  @override
  String get catalogParamCRealLabel => 'C 실수부';

  @override
  String get catalogParamCanopySpread => '나무갓 퍼짐';

  @override
  String get catalogParamCellJitter => '셀 위치 흔들림';

  @override
  String get catalogParamCellScale => '셀 배율';

  @override
  String get catalogParamCellsPerUnit => '단위당 셀 수';

  @override
  String get catalogParamChamberGrowth => '방의 성장률';

  @override
  String get catalogParamChildDivisor => '하위 요소의 제수';

  @override
  String get catalogParamChildRatio => '하위 요소 비율';

  @override
  String get catalogParamChildScale => '하위 요소 배율';

  @override
  String get catalogParamChirpPeriod => '처프 주기';

  @override
  String get catalogParamCircleRadius => '원 반지름';

  @override
  String get catalogParamCircles => '원 개수';

  @override
  String get catalogParamCoefficientDecay => '계수 감쇠';

  @override
  String get catalogParamColorCount => '색상 수';

  @override
  String get catalogParamColorMode => '색상 모드';

  @override
  String get catalogParamColorSpeed => '색상 변화 속도';

  @override
  String get catalogParamColourCycle => '색상 순환';

  @override
  String get catalogParamComplexity => '복잡도';

  @override
  String get catalogParamConformalWarp => '등각 변형';

  @override
  String get catalogParamConstant => '상수';

  @override
  String get catalogParamConstantImag => '상수 허수부';

  @override
  String get catalogParamConstantReal => '상수 실수부';

  @override
  String get catalogParamControlSeed => '제어 시드';

  @override
  String get catalogParamCoupling => '결합';

  @override
  String get catalogParamCriticalOrbitMode => '임계 궤도 모드';

  @override
  String get catalogParamCriticalPerturbation => '임계 섭동';

  @override
  String get catalogParamCriticalPointIm => '임계점 허수부';

  @override
  String get catalogParamCriticalPointRe => '임계점 실수부';

  @override
  String get catalogParamCurvature => '곡률';

  @override
  String get catalogParamCurveMode => '곡선 모드';

  @override
  String get catalogParamCutRadius => '절단 반지름';

  @override
  String get catalogParamDamping => '감쇠';

  @override
  String get catalogParamDeformMode => '변형 모드';

  @override
  String get catalogParamDegree => '차수';

  @override
  String get catalogParamDensityGain => '밀도 증폭';

  @override
  String get catalogParamDepth => '깊이';

  @override
  String get catalogParamDiffractionMode => '회절 모드';

  @override
  String get catalogParamDiffusionU => 'U 확산';

  @override
  String get catalogParamDiffusionV => 'V 확산';

  @override
  String get catalogParamDigitBase => '진법의 밑';

  @override
  String get catalogParamDiscSize => '원판 크기';

  @override
  String get catalogParamDiscView => '원판 보기';

  @override
  String get catalogParamDiskTilt => '원반 기울기';

  @override
  String get catalogParamDispersion => '분산';

  @override
  String get catalogParamDivergenceAngle => '발산각';

  @override
  String get catalogParamDomainWarp => '정의역 변형';

  @override
  String get catalogParamDrosteScale => 'Droste 배율';

  @override
  String get catalogParamDualCoupling => '이중 결합';

  @override
  String get catalogParamEchoScale => '메아리 배율';

  @override
  String get catalogParamEdgeFraction => '변의 비율';

  @override
  String get catalogParamEdgeWeight => '변의 가중치';

  @override
  String get catalogParamEpsilon => '엡실론';

  @override
  String get catalogParamEquipotentialBands => '등전위 띠';

  @override
  String get catalogParamExponentBase => '지수함수의 밑';

  @override
  String get catalogParamExponentN1 => '지수 n1';

  @override
  String get catalogParamExponentN2 => '지수 n2';

  @override
  String get catalogParamFamilyMix => '계열 혼합';

  @override
  String get catalogParamFeedRate => '공급률';

  @override
  String get catalogParamFiberWinding => '섬유 감김';

  @override
  String get catalogParamFieldMode => '장 모드';

  @override
  String get catalogParamFiligree => '세공 무늬';

  @override
  String get catalogParamFlowStrength => '흐름 강도';

  @override
  String get catalogParamFoldAxis => '접기 축';

  @override
  String get catalogParamFoldLimit => '접기 한계';

  @override
  String get catalogParamFoldRotation => '접기 회전';

  @override
  String get catalogParamFoldScale => '접기 배율';

  @override
  String get catalogParamFolding => '접기';

  @override
  String get catalogParamFoldingVariant => '접기 유형';

  @override
  String get catalogParamFractalFormula => '프랙탈 수식';

  @override
  String get catalogParamFriction => '마찰';

  @override
  String get catalogParamGammaWeight => '감마 가중치';

  @override
  String get catalogParamGeneratorCount => '생성자 수';

  @override
  String get catalogParamGraphThickness => '그래프 두께';

  @override
  String get catalogParamGratingAperture => '격자 개구부';

  @override
  String get catalogParamGrowthCenter => '성장 중심';

  @override
  String get catalogParamGrowthSpeed => '성장 속도';

  @override
  String get catalogParamGrowthWidth => '성장 폭';

  @override
  String get catalogParamHamiltonianEnergy => '해밀토니안 에너지';

  @override
  String get catalogParamInnerScale => '내부 배율';

  @override
  String get catalogParamIntegrationStep => '적분 간격';

  @override
  String get catalogParamIntermittency => '간헐성';

  @override
  String get catalogParamInversionRadius => '반전 반지름';

  @override
  String get catalogParamInvolutionA => '대합 변환 a';

  @override
  String get catalogParamIterationScheme => '반복 방식';

  @override
  String get catalogParamJuliaCIm => 'Julia c 허수부';

  @override
  String get catalogParamJuliaCImaginary => 'Julia c 허수부';

  @override
  String get catalogParamJuliaCRe => 'Julia c 실수부';

  @override
  String get catalogParamJuliaCReal => 'Julia c 실수부';

  @override
  String get catalogParamJuliaImag => 'Julia 허수부';

  @override
  String get catalogParamJuliaMode => 'Julia 모드';

  @override
  String get catalogParamJuliaReal => 'Julia 실수부';

  @override
  String get catalogParamJumpRatio => '도약 비율';

  @override
  String get catalogParamJumpiness => '도약 정도';

  @override
  String get catalogParamKeepProbability => '유지 확률';

  @override
  String get catalogParamKernelRadius => '커널 반지름';

  @override
  String get catalogParamKeyframePhase => '키프레임 위상';

  @override
  String get catalogParamKillRate => '제거율';

  @override
  String get catalogParamKnotTurns => '매듭 감김 수';

  @override
  String get catalogParamLacunarity => '공극 분포도';

  @override
  String get catalogParamLambdaIm => '람다 허수부';

  @override
  String get catalogParamLambdaRe => '람다 실수부';

  @override
  String get catalogParamLatticeDensity => '격자 밀도';

  @override
  String get catalogParamLatticeMode => '격자 모드';

  @override
  String get catalogParamLatticeScale => '격자 배율';

  @override
  String get catalogParamLensMass => '렌즈 질량';

  @override
  String get catalogParamLineThickness => '선 두께';

  @override
  String get catalogParamLineWeight => '선 가중치';

  @override
  String get catalogParamLoxodromicTwist => '항정선 비틀림';

  @override
  String get catalogParamMapVariant => '사상 유형';

  @override
  String get catalogParamMinEscapeIterations => '탈출 판정 최소 반복 횟수';

  @override
  String get catalogParamMirrorFolds => '거울 접기 횟수';

  @override
  String get catalogParamMobiusP => 'Möbius p';

  @override
  String get catalogParamMobiusQ => 'Möbius q';

  @override
  String get catalogParamMobiusR => 'Möbius r';

  @override
  String get catalogParamMobiusS => 'Möbius s';

  @override
  String get catalogParamMode => '모드';

  @override
  String get catalogParamModulus => '법';

  @override
  String get catalogParamModulusK => '타원 모듈러스 k';

  @override
  String get catalogParamMomentumKickL => '운동량 충격 L';

  @override
  String get catalogParamMortality => '사망률';

  @override
  String get catalogParamMosaicMode => '모자이크 모드';

  @override
  String get catalogParamMotifIdentityFixed => '모티프 식별자(고정)';

  @override
  String get catalogParamMotionRate => '움직임 속도';

  @override
  String get catalogParamMultiplier => '배수';

  @override
  String get catalogParamNesting => '중첩';

  @override
  String get catalogParamNewtonDamping => 'Newton 감쇠';

  @override
  String get catalogParamNodalSharpness => '마디 선명도';

  @override
  String get catalogParamNomeQ => '세타 급수의 밑 q';

  @override
  String get catalogParamOffsetImag => '오프셋 허수부';

  @override
  String get catalogParamOffsetReal => '오프셋 실수부';

  @override
  String get catalogParamOrbitDwell => '궤도 체류 시간';

  @override
  String get catalogParamOrbitSeedIm => '궤도 초깃값 허수부';

  @override
  String get catalogParamOrbitSeedRe => '궤도 초깃값 실수부';

  @override
  String get catalogParamOrbitalScale => '궤도 배율';

  @override
  String get catalogParamOrder => '차수';

  @override
  String get catalogParamOrderNu => '차수(nu)';

  @override
  String get catalogParamOuterNoise => '외부 잡음';

  @override
  String get catalogParamPackingScale => '채우기 배율';

  @override
  String get catalogParamPaletteShift => '팔레트 이동';

  @override
  String get catalogParamPathMode => '경로 모드';

  @override
  String get catalogParamPatternScale => '무늬 배율';

  @override
  String get catalogParamPearlRadius => '진주 반지름';

  @override
  String get catalogParamPetalCount => '꽃잎 수';

  @override
  String get catalogParamPhase => '위상';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix c 허수부';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix c 실수부';

  @override
  String get catalogParamPhoenixDegree => 'Phoenix 차수';

  @override
  String get catalogParamPhoenixFeedback => 'Phoenix 피드백';

  @override
  String get catalogParamPlaneAngleA => '평면 각도 A';

  @override
  String get catalogParamPlaneAngleB => '평면 각도 B';

  @override
  String get catalogParamPlantDiffusion => '식생 확산';

  @override
  String get catalogParamPoints => '점 개수';

  @override
  String get catalogParamPolygonSides => '다각형 변의 수';

  @override
  String get catalogParamPolygonSidesP => '다각형 변의 수 p';

  @override
  String get catalogParamPolygonSpread => '다각형 퍼짐';

  @override
  String get catalogParamPolygonsPerVertexQ => '꼭짓점당 다각형 수 q';

  @override
  String get catalogParamPolylogOrder => '다중로그 차수';

  @override
  String get catalogParamPolynomial => '다항식';

  @override
  String get catalogParamPolynomialDegree => '다항식 차수';

  @override
  String get catalogParamPolynomialOrder => '다항식 차수';

  @override
  String get catalogParamPositionKickK => '위치 충격 K';

  @override
  String get catalogParamPowerD => '지수(d)';

  @override
  String get catalogParamPowerM => '지수 m';

  @override
  String get catalogParamPowerN => '지수 n';

  @override
  String get catalogParamPredation => '포식';

  @override
  String get catalogParamPredatorDeath => '포식자 사망';

  @override
  String get catalogParamPredatorDiffusion => '포식자 확산';

  @override
  String get catalogParamPresetScale => '프리셋 배율';

  @override
  String get catalogParamPreyDiffusion => '피식자 확산';

  @override
  String get catalogParamPreyGrowth => '피식자 증가';

  @override
  String get catalogParamPrimeP => '소수 p';

  @override
  String get catalogParamQDeformation => 'q 변형';

  @override
  String get catalogParamQuasiFuchsianBend => '준 Fuchs 군 굽힘';

  @override
  String get catalogParamQuasiperiodicForcing => '준주기 외력';

  @override
  String get catalogParamRadialRepeats => '방사형 반복 횟수';

  @override
  String get catalogParamRadialSymmetry => '방사 대칭';

  @override
  String get catalogParamRadiusRatio => '반지름 비율';

  @override
  String get catalogParamRainfall => '강수량';

  @override
  String get catalogParamRandomSeed => '난수 시드';

  @override
  String get catalogParamRayDensity => '광선 밀도';

  @override
  String get catalogParamRaySteps => '광선 진행 단계 수';

  @override
  String get catalogParamRecursiveDetail => '재귀 세부 수준';

  @override
  String get catalogParamRefractoryPeriod => '불응기';

  @override
  String get catalogParamRelaxation => '완화';

  @override
  String get catalogParamResonanceMode => '공명 모드';

  @override
  String get catalogParamRiddleScale => '구멍 무늬 배율';

  @override
  String get catalogParamRidgeMix => '능선 혼합';

  @override
  String get catalogParamRingCount => '고리 수';

  @override
  String get catalogParamRingRadius => '고리 반지름';

  @override
  String get catalogParamRingsPerRing => '고리당 하위 고리 수';

  @override
  String get catalogParamRotationPhase => '회전 위상';

  @override
  String get catalogParamRotationRate => '회전 속도';

  @override
  String get catalogParamRotationTurns => '회전(바퀴)';

  @override
  String get catalogParamRoughness => '거칠기';

  @override
  String get catalogParamRule => '규칙';

  @override
  String get catalogParamSampleRadius => '표본 반지름';

  @override
  String get catalogParamSamples => '표본 수';

  @override
  String get catalogParamScale => '배율';

  @override
  String get catalogParamSectionRoll => '단면 회전';

  @override
  String get catalogParamSeed => '시드';

  @override
  String get catalogParamSeedImaginary => '시드 허수부';

  @override
  String get catalogParamSeedReal => '시드 실수부';

  @override
  String get catalogParamSeedSize => '시드 크기';

  @override
  String get catalogParamSeeds => '시드 수';

  @override
  String get catalogParamSeriesTerms => '급수 항 수';

  @override
  String get catalogParamSeriesWeight => '급수 가중치';

  @override
  String get catalogParamSettleSteps => '안정화 단계 수';

  @override
  String get catalogParamShading => '음영';

  @override
  String get catalogParamShape => '모양';

  @override
  String get catalogParamShapeScale => '모양 배율';

  @override
  String get catalogParamSharpness => '선명도';

  @override
  String get catalogParamSides => '변의 수';

  @override
  String get catalogParamSpeedFactor => '속도 배수';

  @override
  String get catalogParamSphereRadius => '구 반지름';

  @override
  String get catalogParamSpin => '자전';

  @override
  String get catalogParamSpiralArmsA => '나선팔 A';

  @override
  String get catalogParamSpiralArmsB => '나선팔 B';

  @override
  String get catalogParamStarPoints => '별의 꼭짓점 수';

  @override
  String get catalogParamStates => '상태 수';

  @override
  String get catalogParamStopChance => '정지 확률';

  @override
  String get catalogParamSturmianSlope => 'Sturm 수열 기울기';

  @override
  String get catalogParamSubstitutionSequence => '치환 수열';

  @override
  String get catalogParamSurvivalMask => '생존 마스크';

  @override
  String get catalogParamSymmetry => '대칭';

  @override
  String get catalogParamSymmetryM => '대칭 m';

  @override
  String get catalogParamSymmetryOrder => '대칭 차수';

  @override
  String get catalogParamSystemVariant => '시스템 유형';

  @override
  String get catalogParamTermAAmplitude => 'A항 진폭';

  @override
  String get catalogParamTermAPower => 'A항 지수';

  @override
  String get catalogParamTermDAmplitude => 'D항 진폭';

  @override
  String get catalogParamTermDPower => 'D항 지수';

  @override
  String get catalogParamTermGAmplitude => 'G항 진폭';

  @override
  String get catalogParamTermGPower => 'G항 지수';

  @override
  String get catalogParamThetaFamily => '세타 함수 계열';

  @override
  String get catalogParamThreshold => '임곗값';

  @override
  String get catalogParamThueMorseRows => 'Thue-Morse 행 수';

  @override
  String get catalogParamTileMotif => '타일 무늬';

  @override
  String get catalogParamTilePhase => '타일 위상';

  @override
  String get catalogParamTileScale => '타일 배율';

  @override
  String get catalogParamTileShape => '타일 모양';

  @override
  String get catalogParamTilesAroundVertex => '꼭짓점 주위 타일 수';

  @override
  String get catalogParamTilt => '기울기';

  @override
  String get catalogParamTipScale => '끝부분 배율';

  @override
  String get catalogParamTongueMode => '혀 모양 모드';

  @override
  String get catalogParamTraceImag => '대각합 허수부';

  @override
  String get catalogParamTraceReal => '대각합 실수부';

  @override
  String get catalogParamTrackedRoot => '추적할 근';

  @override
  String get catalogParamTrapImag => '트랩(허수부)';

  @override
  String get catalogParamTrapMode => '트랩 모드';

  @override
  String get catalogParamTrapReal => '트랩(실수부)';

  @override
  String get catalogParamTurnsPerTurn => '한 바퀴당 회전 수';

  @override
  String get catalogParamTwist => '비틀림';

  @override
  String get catalogParamVariant => '유형';

  @override
  String get catalogParamVariant0Pascal1Ulam => '유형(0 Pascal, 1 Ulam)';

  @override
  String get catalogParamVariation => '변형';

  @override
  String get catalogParamVertices => '꼭짓점 수';

  @override
  String get catalogParamViewMode => '보기 모드';

  @override
  String get catalogParamVolumeSteps => '볼륨 단계 수';

  @override
  String get catalogParamWalkerJitter => '보행자 흔들림';

  @override
  String get catalogParamWarpStrength => '변형 강도';

  @override
  String get catalogParamWaterDiffusion => '물 확산';

  @override
  String get catalogParamWindowAngle => '창 각도';

  @override
  String get catalogParamWireScale => '철사 배율';

  @override
  String get catalogParamWireWidth => '철사 굵기';

  @override
  String get catalogParamYScale => 'y 배율';

  @override
  String get catalogPreset3DFractalRelief => '3D 프랙탈 부조';

  @override
  String get catalogPresetAngryRelief => '분노의 부조';

  @override
  String get catalogPresetArmada => '대함대';

  @override
  String get catalogPresetAshFlame => '재와 불꽃';

  @override
  String get catalogPresetAsymmetricN5M2 => '비대칭(n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => '북극광';

  @override
  String get catalogPresetAxis => '축';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Barnsley J1 부조';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Barnsley J2 부조';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Barnsley J3 부조';

  @override
  String get catalogPresetBasReliefDawn => '얕은 부조: 새벽';

  @override
  String get catalogPresetBasReliefDusk => '얕은 부조: 황혼';

  @override
  String get catalogPresetBasReliefForge => '얕은 부조: 대장간';

  @override
  String get catalogPresetBasReliefHull => '얕은 부조: 선체';

  @override
  String get catalogPresetBasReliefIron => '얕은 부조: 철';

  @override
  String get catalogPresetBasReliefJade => '얕은 부조: 비취';

  @override
  String get catalogPresetBasReliefKnot => '얕은 부조: 매듭';

  @override
  String get catalogPresetBasReliefMoonlit => '얕은 부조: 달빛';

  @override
  String get catalogPresetBasReliefPlains => '얕은 부조: 평원';

  @override
  String get catalogPresetBasReliefQuad => '얕은 부조: 사중주';

  @override
  String get catalogPresetBasReliefQuint => '얕은 부조: 오중주';

  @override
  String get catalogPresetBasReliefSeahorse => '얕은 부조: 해마';

  @override
  String get catalogPresetBasReliefStampede => '얕은 부조: 질주';

  @override
  String get catalogPresetBasReliefStorm => '얕은 부조: 폭풍';

  @override
  String get catalogPresetBasReliefSunrise => '얕은 부조: 일출';

  @override
  String get catalogPresetBasReliefTrine => '얕은 부조: 삼각 구도';

  @override
  String get catalogPresetBicomplexRelief => '이중복소수 부조';

  @override
  String get catalogPresetBiomorphRelief => '생물 형상 부조';

  @override
  String get catalogPresetBlaschkeRelief => 'Blaschke 부조';

  @override
  String get catalogPresetBoundaryGlow => '빛나는 경계';

  @override
  String get catalogPresetBoundedSphere => '유계 구';

  @override
  String get catalogPresetBranching => '가지 뻗기';

  @override
  String get catalogPresetBreathingForm => '숨 쉬는 형상';

  @override
  String get catalogPresetBulbilCluster => '주아 군집';

  @override
  String get catalogPresetBulletShotRelief => '탄흔 부조';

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
  String get catalogPresetCactusRelief => '선인장 부조';

  @override
  String get catalogPresetCantorCircles => 'Cantor 원';

  @override
  String get catalogPresetCarRoadRelief => '자동차 도로 부조';

  @override
  String get catalogPresetCathedral => '대성당';

  @override
  String get catalogPresetChebyshevRelief => 'Chebyshev 부조';

  @override
  String get catalogPresetClassicBulb => '기본 Mandelbulb';

  @override
  String get catalogPresetClassicM3 => '기본형 m=3';

  @override
  String get catalogPresetCleanY20 => '선명한 Y20';

  @override
  String get catalogPresetCloseUp => '근접 보기';

  @override
  String get catalogPresetCollatzRelief => 'Collatz 부조';

  @override
  String get catalogPresetCompactWirebox => '작은 철사 상자';

  @override
  String get catalogPresetContusedFieldsRelief => '멍든 들판 부조';

  @override
  String get catalogPresetCoralReef => '산호초';

  @override
  String get catalogPresetCoshRelief => '쌍곡코사인 부조';

  @override
  String get catalogPresetCosineRelief => '코사인 부조';

  @override
  String get catalogPresetCosmicRebirth => '우주의 재탄생';

  @override
  String get catalogPresetCosmicWeb => '우주 그물';

  @override
  String get catalogPresetCowlickRelief => '곱슬머리 부조';

  @override
  String get catalogPresetCrazybrotRelief => 'Crazybrot 부조';

  @override
  String get catalogPresetCrossBasins => '십자형 끌림 영역';

  @override
  String get catalogPresetCrystal => '결정';

  @override
  String get catalogPresetCrystalCathedral => '수정 대성당';

  @override
  String get catalogPresetCrystalPyramid => '수정 피라미드';

  @override
  String get catalogPresetCubicBasins => '3차 끌림 영역';

  @override
  String get catalogPresetCurvatureBands => '곡률 띠';

  @override
  String get catalogPresetCurvatureRelief => '곡률 부조';

  @override
  String get catalogPresetCymbalLace => '심벌즈 레이스';

  @override
  String get catalogPresetDamagedDoubleBrotRelief => '손상된 DoubleBrot 부조';

  @override
  String get catalogPresetDecagonalBoundary => '십각형 경계';

  @override
  String get catalogPresetDeepOcean => '깊은 바다';

  @override
  String get catalogPresetDeepSeaWreck => '심해의 난파선';

  @override
  String get catalogPresetDeepSlice => '깊은 단면';

  @override
  String get catalogPresetDeepSpiral => '깊은 나선';

  @override
  String get catalogPresetDeepTrap => '깊은 트랩';

  @override
  String get catalogPresetDendrite => '수지상 결정';

  @override
  String get catalogPresetDendriteGrowth => '수지상 성장';

  @override
  String get catalogPresetDenseStripe => '촘촘한 줄무늬';

  @override
  String get catalogPresetDouadyRabbit => 'Douady 토끼';

  @override
  String get catalogPresetDragonGlow => '용의 광채';

  @override
  String get catalogPresetDragonRelief => '용 부조';

  @override
  String get catalogPresetDragonSBreath => '용의 숨결';

  @override
  String get catalogPresetDrillRelief => '드릴 부조';

  @override
  String get catalogPresetDruidRelief => '드루이드 부조';

  @override
  String get catalogPresetDuckyRelief => '오리 부조';

  @override
  String get catalogPresetEatenRelief => '갉아먹힌 부조';

  @override
  String get catalogPresetElectricStorm => '뇌우';

  @override
  String get catalogPresetElephantValley => '코끼리 계곡';

  @override
  String get catalogPresetEmberGlow => '불씨의 빛';

  @override
  String get catalogPresetEmberKnot => '불씨 매듭';

  @override
  String get catalogPresetEmberVault => '불씨의 둥근 천장';

  @override
  String get catalogPresetEmbossedJulia => '양각 Julia';

  @override
  String get catalogPresetEmbossedPhoenix => '양각 Phoenix';

  @override
  String get catalogPresetEmission => '방출';

  @override
  String get catalogPresetExactOverlap => '정확한 겹침';

  @override
  String get catalogPresetExponentialRelief => '지수함수 부조';

  @override
  String get catalogPresetFatouRelief => 'Fatou 부조';

  @override
  String get catalogPresetFeatherRelief => '깃털 부조';

  @override
  String get catalogPresetFeatheredWings => '깃털 날개';

  @override
  String get catalogPresetFilamentJuliaRelief => '실 모양 Julia 부조';

  @override
  String get catalogPresetFilamentRelief => '실 가닥 부조';

  @override
  String get catalogPresetFilamentStorm => '실 가닥 폭풍';

  @override
  String get catalogPresetFineDetail => '섬세한 무늬';

  @override
  String get catalogPresetFirePentagon => '불의 오각형';

  @override
  String get catalogPresetFirebird => '불새';

  @override
  String get catalogPresetFishRelief => '물고기 부조';

  @override
  String get catalogPresetFlameRelief => '불꽃 부조';

  @override
  String get catalogPresetFoldRelief => '접힌 부조';

  @override
  String get catalogPresetFoldedSpace => '접힌 공간';

  @override
  String get catalogPresetFullSet => '전체 집합';

  @override
  String get catalogPresetGhostShip => '유령선';

  @override
  String get catalogPresetGlynnRelief => 'Glynn 부조';

  @override
  String get catalogPresetGoldenBubbles => '황금 비눗방울';

  @override
  String get catalogPresetGoldenOrnaments => '황금 장식';

  @override
  String get catalogPresetHalfPowerRelief => '1/2제곱 부조';

  @override
  String get catalogPresetHerdRelief => '무리 부조';

  @override
  String get catalogPresetHornRelief => '뿔 부조';

  @override
  String get catalogPresetHorseshoeKaleidoscope => '말발굽 만화경';

  @override
  String get catalogPresetIceCrystal => '얼음 결정';

  @override
  String get catalogPresetIceLantern => '얼음 등불';

  @override
  String get catalogPresetInfernoBox => '화염 상자';

  @override
  String get catalogPresetInfernoCore => '화염의 핵';

  @override
  String get catalogPresetInverseMandelbrotRelief => '역 Mandelbrot 부조';

  @override
  String get catalogPresetJuliaFilaments => 'Julia 실 가닥';

  @override
  String get catalogPresetLaceRosette => '레이스 꽃무늬';

  @override
  String get catalogPresetLambdaRelief => '람다 부조';

  @override
  String get catalogPresetLambertWRelief => 'Lambert W 부조';

  @override
  String get catalogPresetLatticeCrown => '격자 왕관';

  @override
  String get catalogPresetLichenPattern => '지의류 무늬';

  @override
  String get catalogPresetLightningRelief => '번개 부조';

  @override
  String get catalogPresetLightningStrike => '벼락';

  @override
  String get catalogPresetLightningTree => '번개 나무';

  @override
  String get catalogPresetMagnetIIRelief => 'Magnet II 부조';

  @override
  String get catalogPresetMagnetRelief => 'Magnet 부조';

  @override
  String get catalogPresetMandalaFence => '만다라 울타리';

  @override
  String get catalogPresetManowarRelief => 'Manowar 부조';

  @override
  String get catalogPresetMastRigging => '돛대와 삭구';

  @override
  String get catalogPresetMembraneGlow => '빛나는 막';

  @override
  String get catalogPresetMidnightPhoenix => '한밤의 Phoenix';

  @override
  String get catalogPresetMiniMandelbrot => '작은 Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => '거울 부조';

  @override
  String get catalogPresetNecklaceRelief => '목걸이 부조';

  @override
  String get catalogPresetNecklaceRing => '목걸이 고리';

  @override
  String get catalogPresetNeonVoyage => '네온 항해';

  @override
  String get catalogPresetNovaClassic => '기본 Nova';

  @override
  String get catalogPresetNovaSpiral => 'Nova 나선';

  @override
  String get catalogPresetOcticBoundary => '8차 경계';

  @override
  String get catalogPresetOcticCrown => '8차 왕관';

  @override
  String get catalogPresetOpeningRosette => '피어나는 꽃무늬';

  @override
  String get catalogPresetOrganicFlow => '유기적인 흐름';

  @override
  String get catalogPresetOverRelaxed => '과완화';

  @override
  String get catalogPresetPearlNecklace => '진주 목걸이';

  @override
  String get catalogPresetPentagonalBasins => '오각형 끌림 영역';

  @override
  String get catalogPresetPlane2070 => '평면 20/70';

  @override
  String get catalogPresetPlane35115 => '평면 35/115';

  @override
  String get catalogPresetPlane7020 => '평면 70/20';

  @override
  String get catalogPresetPlasmaSheet => '플라스마 막';

  @override
  String get catalogPresetPlateFigure => '진동판 무늬';

  @override
  String get catalogPresetPowerSumRelief => '거듭제곱합 부조';

  @override
  String get catalogPresetPrairieThunder => '대초원의 천둥';

  @override
  String get catalogPresetPrisonRelief => '감옥 부조';

  @override
  String get catalogPresetQuadSymmetry => '4중 대칭';

  @override
  String get catalogPresetQuadraticBody => '2차 입체';

  @override
  String get catalogPresetQuantumJellyfish => '양자 해파리';

  @override
  String get catalogPresetQuarticAttraction => '4차 끌림';

  @override
  String get catalogPresetQuarticRings => '4차 고리';

  @override
  String get catalogPresetQuaternionRelief => '사원수 부조';

  @override
  String get catalogPresetRationalMapRelief => '유리 사상 부조';

  @override
  String get catalogPresetRationalRelief => '유리함수 부조';

  @override
  String get catalogPresetRauzyWindow => 'Rauzy 창';

  @override
  String get catalogPresetRelaxed => '완화형';

  @override
  String get catalogPresetRelaxedQuartic => '완화된 4차식';

  @override
  String get catalogPresetRelief => '℘ 부조';

  @override
  String get catalogPresetReliefGlow => '빛나는 부조';

  @override
  String get catalogPresetRising => '상승';

  @override
  String get catalogPresetRookMod2 => 'Rook mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => '사파이어 네잎무늬';

  @override
  String get catalogPresetSeahorseValley => '해마 계곡';

  @override
  String get catalogPresetSharkFinRelief => '상어 지느러미 부조';

  @override
  String get catalogPresetSiegelDisk => 'Siegel 원판';

  @override
  String get catalogPresetSimonbrotRelief => 'Simonbrot 부조';

  @override
  String get catalogPresetSinZ2Relief => 'sin(z²) 부조';

  @override
  String get catalogPresetSineMandelbrotRelief => '사인 Mandelbrot 부조';

  @override
  String get catalogPresetSineRelief => '사인 부조';

  @override
  String get catalogPresetSingularityRelief => '특이점 부조';

  @override
  String get catalogPresetSinhRelief => '쌍곡사인 부조';

  @override
  String get catalogPresetSolarFlare => '태양 폭발';

  @override
  String get catalogPresetSpaceFractalRelief => '공간 프랙탈 부조';

  @override
  String get catalogPresetSpiderRelief => '거미 부조';

  @override
  String get catalogPresetSpikyVariant => '뾰족한 변형';

  @override
  String get catalogPresetSpiralArms => '나선팔';

  @override
  String get catalogPresetSpiralGalaxy => '나선 은하';

  @override
  String get catalogPresetSpiralWeb => '나선 그물';

  @override
  String get catalogPresetSplitComplexRelief => '분할복소수 부조';

  @override
  String get catalogPresetSquareLattice => '정사각 격자';

  @override
  String get catalogPresetSquaresMod2 => '제곱수 mod 2';

  @override
  String get catalogPresetStoneFold => '접힌 돌';

  @override
  String get catalogPresetStripeRelief => '줄무늬 부조';

  @override
  String get catalogPresetSwirlTriad => '세 소용돌이';

  @override
  String get catalogPresetSymmetric => '대칭';

  @override
  String get catalogPresetSymmetricN3M3 => '대칭(n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'TIA 부조';

  @override
  String get catalogPresetTalisRelief => 'Talis 부조';

  @override
  String get catalogPresetTangentRelief => '탄젠트 부조';

  @override
  String get catalogPresetTanhRelief => '쌍곡탄젠트 부조';

  @override
  String get catalogPresetTessarineRelief => '테사린 부조';

  @override
  String get catalogPresetTetrationRelief => '거듭제곱탑 부조';

  @override
  String get catalogPresetTheVessel => '선박';

  @override
  String get catalogPresetThreeBasins => '세 끌림 영역';

  @override
  String get catalogPresetThreeRoots => '세 근';

  @override
  String get catalogPresetToroidalFold => '원환형 접기';

  @override
  String get catalogPresetTrefoilBasins => '세잎매듭 끌림 영역';

  @override
  String get catalogPresetTripleHorn => '세 뿔';

  @override
  String get catalogPresetTwinHourglass => '쌍둥이 모래시계';

  @override
  String get catalogPresetTwoAndHalfRelief => '2.5차 부조';

  @override
  String get catalogPresetUndefinedRelief => '미정의 부조';

  @override
  String get catalogPresetVaseRelief => '꽃병 부조';

  @override
  String get catalogPresetVeil => '베일';

  @override
  String get catalogPresetVioletCathedral => '보랏빛 대성당';

  @override
  String get catalogPresetVioletShell => '보랏빛 껍질';

  @override
  String get catalogPresetVirialRelief => '비리얼 부조';

  @override
  String get catalogPresetVolcanicAsh => '화산재';

  @override
  String get catalogPresetWeierstrassRelief => 'Weierstrass 부조';

  @override
  String get catalogPresetWhiteCore => '하얀 핵';

  @override
  String get catalogPresetWovenShell => '엮은 껍질';

  @override
  String get catalogPresetZetaRelief => '제타 부조';

  @override
  String get catalogPresetZirconZityRelief => 'Zircon Zity 부조';

  @override
  String get catalogTitle34LifeB34S34 => '3/4 생명 게임 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking => '3D Apollonius 구 채우기';

  @override
  String get catalogTitleAbelianSandpile => '아벨 모래더미';

  @override
  String get catalogTitleAirplaneJulia => '비행기 Julia';

  @override
  String get catalogTitleAizawaAttractor => 'Aizawa 끌개';

  @override
  String get catalogTitleAlternatedIteration => '교대 반복';

  @override
  String get catalogTitleAmazingBox => '놀라운 상자';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Ammann-Beenker 타일링';

  @override
  String get catalogTitleAnnealB4678S35678 => '풀림 B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => '역 Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Apollonius 개스킷';

  @override
  String get catalogTitleArneodoAttractor => 'Arneodo 끌개';

  @override
  String get catalogTitleArnoldSCatMap => 'Arnold의 고양이 사상';

  @override
  String get catalogTitleArnoldTonguesCircleMap => 'Arnold의 혀 / 원 사상';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Arnoux-Rauzy 프랙탈';

  @override
  String get catalogTitleAstralSigilLoom => '별의 인장을 짜는 베틀';

  @override
  String get catalogTitleAstroidFractal => '별모양선 프랙탈';

  @override
  String get moduleDla3d => '3차원 확산 제한 응집';

  @override
  String get dlaSites => '격자점';

  @override
  String get dlaBudget => '이동 한도';

  @override
  String get dlaTruncated => '이동 한도 도달';

  @override
  String get mathDla3d => '유한한 격자에서 무작위로 움직이는 입자가 이웃 면에 달라붙습니다.';

  @override
  String get moduleCubicQuaternionJulia => '3차 사원수 줄리아 집합';

  @override
  String get mathFiniteConstruction => '유한한 단계로 구성되며 무한 프랙털이 아닙니다.';

  @override
  String get mathOrbitSample => '하나의 궤도에서 유한한 수의 점만 표시합니다.';

  @override
  String get mathSeparatedCircles => '이웃한 원은 떨어져 있으며 서로 접하지 않습니다.';

  @override
  String get mathPixelOrbitLimits =>
      '각 픽셀에서 시작해 궤도를 유한한 횟수만큼 계산합니다. 끌개 전체를 그린 것은 아닙니다.';

  @override
  String get mathSteffensen => '스테펜센 방법';

  @override
  String get mathElementaryLimits =>
      '규칙 90과 150만 닫힌 형식의 수식을 사용합니다. 나머지 규칙은 텍스처를 사용합니다.';

  @override
  String get mathRuleTexture =>
      '셰이더는 절차적으로 생성한 텍스처를 그리며 이 규칙에 따른 변화를 계산하지 않습니다.';

  @override
  String get mathZetaNewtonLimits => '유한 개의 항으로 제타 함수를 근사합니다. 색은 수렴을 증명하지 않습니다';

  @override
  String get mathAizawaLimits => '수치 계산으로 구한 짧은 궤적 여섯 개를 평면에 투영합니다.';

  @override
  String get mathRayMarching => '레이 마칭';

  @override
  String get mathRayMarchingLimits => '레이 마칭은 반복 횟수의 상한을 고정하고 거리를 추정합니다.';

  @override
  String get mathCubicQuaternionLimits =>
      '해상도가 제한되어 광선 한 단계보다 얇은 부분은 보이지 않을 수 있습니다.';

  @override
  String get moduleMengerSection => '4차원 멩거 스펀지 단면';

  @override
  String get paramMengerSlice => '단면 k';

  @override
  String get mathMengerSection =>
      '각 단계에서 3진수 자릿값이 1인 축은 최대 하나입니다. 모든 단면에 모서리가 남습니다. 비어 보이면 보기를 초기화하세요.';

  @override
  String get moduleBakerMap => '제빵사 사상(단위 정사각형)';

  @override
  String get mathBakerLimits =>
      '늘여서 쌓습니다. 빨간색과 초록색은 최종 좌표를 나타냅니다. 정사각형 밖의 점은 표시하지 않습니다.';

  @override
  String get catalogTitleBakerWanderingDomainMap => 'Baker 사상 / 방랑 영역 사상';

  @override
  String get catalogTitleBarnsleyFern => 'Barnsley 양치식물';

  @override
  String get catalogTitleBasilicaJulia => '바실리카 Julia';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap => '끌림 영역 엔트로피 / 불확실성 지도';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Bedford-McMullen 카펫';

  @override
  String get catalogTitleBenesiFractal => 'Benesi 프랙탈';

  @override
  String get catalogTitleBesselZeroField => 'Bessel 영점장';

  @override
  String get catalogTitleBicomplexMandelbrot => '이중복소수 Mandelbrot';

  @override
  String get catalogTitleBifurcationDiagramExplorer => '분기 도표 탐색기';

  @override
  String get catalogTitleBiomorph => '생물 형상';

  @override
  String get catalogTitleBlaschkeProduct => 'Blaschke 곱';

  @override
  String get catalogTitleBogdanovMap => 'Bogdanov 사상';

  @override
  String get catalogTitleBoualiAttractor => 'Bouali 끌개';

  @override
  String get catalogTitleBranchSelectedPowerZ05C => '분기를 선택한 거듭제곱 z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C => '분기를 선택한 거듭제곱 z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C => '분기를 선택한 거듭제곱 z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C => '분기를 선택한 거듭제곱 z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C => '분기를 선택한 거듭제곱 z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C => '분기를 선택한 거듭제곱 z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C => '분기를 선택한 거듭제곱 z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C => '분기를 선택한 거듭제곱 z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C => '분기를 선택한 거듭제곱 z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => '3D 가지 뻗는 나무';

  @override
  String get catalogTitleBrianSBrain => 'Brian의 뇌';

  @override
  String get catalogTitleBroccoliJulia => '브로콜리 Julia';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot(근사)';

  @override
  String get catalogTitleBuddhabrotFull => '전체 Buddhabrot';

  @override
  String get catalogTitleBuffaloCubic => '3차 Buffalo';

  @override
  String get catalogTitleBuffaloCubicJulia => '3차 Buffalo Julia';

  @override
  String get catalogTitleBuffaloPower7 => '7제곱 Buffalo';

  @override
  String get catalogTitleBugsB3567S15678 => '벌레 B3567/S15678';

  @override
  String get catalogTitleBulbils => '주아';

  @override
  String get catalogTitleBulletShot => '탄흔';

  @override
  String get catalogTitleBurkeShawAttractor => 'Burke-Shaw 끌개';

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
  String get catalogTitleBurningShipCubicJulia => '3차 Burning Ship Julia';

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
      'Burning Ship 로그 극좌표 타일링';

  @override
  String get catalogTitleBurningShipPower7 => '7제곱 Burning Ship';

  @override
  String get catalogTitleBurningShipPower7Julia => '7제곱 Burning Ship Julia';

  @override
  String get catalogTitleBurningShipZ15 => 'Burning Ship z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Burning Ship z^2.5';

  @override
  String get catalogTitleCactusFractal => '선인장 프랙탈';

  @override
  String get catalogTitleCactusJulia => '선인장 Julia';

  @override
  String get catalogTitleCantorCrossCrystal => 'Cantor 십자 결정';

  @override
  String get catalogTitleCantorDust => 'Cantor 먼지';

  @override
  String get catalogTitleCantorDust3D => '3D Cantor 먼지';

  @override
  String get catalogTitleCantorSet => 'Cantor 집합';

  @override
  String get catalogTitleCarRoad => '자동차 도로';

  @override
  String get catalogTitleCauliflowerBulbJulia => '콜리플라워 구근 Julia';

  @override
  String get catalogTitleCayleyGraphFractal => 'Cayley 그래프 프랙탈';

  @override
  String get catalogTitleCelticCubic => '3차 Celtic';

  @override
  String get catalogTitleCelticCubicJulia => '3차 Celtic Julia';

  @override
  String get catalogTitleCelticHeart => 'Celtic 하트';

  @override
  String get catalogTitleCelticPower7 => '7제곱 Celtic';

  @override
  String get catalogTitleCentrallySymmetricJulia => '중심 대칭 Julia';

  @override
  String get catalogTitleCesaroFractal => 'Cesàro 프랙탈';

  @override
  String get catalogTitleChairTiling => '의자 타일링';

  @override
  String get catalogTitleChebyshevFractal => 'Chebyshev 프랙탈';

  @override
  String get catalogTitleChebyshevHalleyParam => 'Chebyshev Halley 매개변수';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Chebyshev 마디 등불';

  @override
  String get catalogTitleChenAttractor => 'Chen 끌개';

  @override
  String get catalogTitleChenLeeAttractor => 'Chen-Lee 끌개';

  @override
  String get catalogTitleChladniNodalField => 'Chladni 마디장';

  @override
  String get catalogTitleChromaticArachnidLattice => '오색 거미 격자';

  @override
  String get catalogTitleChuaSCircuit => 'Chua 회로';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll => 'Chua 회로 이중 나선';

  @override
  String get catalogTitleCircleInversionGasket => '원 반전 개스킷';

  @override
  String get catalogTitleCircleMapLyapunov => '원 사상 Lyapunov 지수';

  @override
  String get catalogTitleCirclePackingConformalMap => '원 채우기 등각 사상';

  @override
  String get catalogTitleCliffordArms => 'Clifford 팔';

  @override
  String get catalogTitleCliffordAttractor => 'Clifford 끌개';

  @override
  String get catalogTitleCliffordButterfly => 'Clifford 나비';

  @override
  String get catalogTitleCliffordCoral => 'Clifford 산호';

  @override
  String get catalogTitleCliffordCrystal => 'Clifford 결정';

  @override
  String get catalogTitleCliffordDisk => 'Clifford 원판';

  @override
  String get catalogTitleCliffordDunes => 'Clifford 모래 언덕';

  @override
  String get catalogTitleCliffordFan => 'Clifford 부채';

  @override
  String get catalogTitleCliffordFlame => 'Clifford 불꽃';

  @override
  String get catalogTitleCliffordFlower => 'Clifford 꽃';

  @override
  String get catalogTitleCliffordGalaxy => 'Clifford 은하';

  @override
  String get catalogTitleCliffordHearts => 'Clifford 하트';

  @override
  String get catalogTitleCliffordInfinity => 'Clifford 무한대';

  @override
  String get catalogTitleCliffordKnot => 'Clifford 매듭';

  @override
  String get catalogTitleCliffordLace => 'Clifford 레이스';

  @override
  String get catalogTitleCliffordMist => 'Clifford 안개';

  @override
  String get catalogTitleCliffordMoth => 'Clifford 나방';

  @override
  String get catalogTitleCliffordNebula => 'Clifford 성운';

  @override
  String get catalogTitleCliffordOcean => 'Clifford 바다';

  @override
  String get catalogTitleCliffordRibbon => 'Clifford 리본';

  @override
  String get catalogTitleCliffordRose => 'Clifford 장미';

  @override
  String get catalogTitleCliffordScroll => 'Clifford 두루마리';

  @override
  String get catalogTitleCliffordShell => 'Clifford 조개껍데기';

  @override
  String get catalogTitleCliffordSpirals => 'Clifford 나선';

  @override
  String get catalogTitleCliffordStar => 'Clifford 별';

  @override
  String get catalogTitleCliffordSwirl => 'Clifford 소용돌이';

  @override
  String get catalogTitleCliffordTendrils => 'Clifford 덩굴손';

  @override
  String get catalogTitleCliffordTornado => 'Clifford 회오리바람';

  @override
  String get catalogTitleCliffordTorus => 'Clifford 원환면';

  @override
  String get catalogTitleCliffordVeil => 'Clifford 베일';

  @override
  String get catalogTitleCliffordVortex => 'Clifford 와류';

  @override
  String get catalogTitleCliffordWeb => 'Clifford 그물';

  @override
  String get catalogTitleCliffordWhirl => 'Clifford 회오리';

  @override
  String get catalogTitleCoagulationsB378S => '응고 B378/S';

  @override
  String get catalogTitleCoiledCoil => '겹나선';

  @override
  String get catalogTitleCollatzFractal => 'Collatz 프랙탈';

  @override
  String get catalogTitleComplexHenonJuliaSlice => '복소 Hénon Julia 단면';

  @override
  String get catalogTitleContusedFields => '멍든 들판';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 => 'Conway의 생명 게임 B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => '산호 성장(2D)';

  @override
  String get catalogTitleCoralGrowth3D => '산호 성장(3D)';

  @override
  String get catalogTitleCosecantJulia => '코시컨트 Julia';

  @override
  String get catalogTitleCosecantMandelbrot => '코시컨트 Mandelbrot';

  @override
  String get catalogTitleCoshJulia => '쌍곡코사인 Julia';

  @override
  String get catalogTitleCoshMandelbrot => '쌍곡코사인 Mandelbrot';

  @override
  String get catalogTitleCosineJulia => '코사인 Julia';

  @override
  String get catalogTitleCosineMandelbrot => '코사인 Mandelbrot';

  @override
  String get catalogTitleCotangentJulia => '코탄젠트 Julia';

  @override
  String get catalogTitleCotangentMandelbrot => '코탄젠트 Mandelbrot';

  @override
  String get catalogTitleCoulletAttractor => 'Coullet 끌개';

  @override
  String get catalogTitleCoulletSystem => 'Coullet 계';

  @override
  String get catalogTitleCoupledLogisticMapLattice => '결합 로지스틱 사상 격자';

  @override
  String get catalogTitleCubeFlake => '정육면체 눈송이';

  @override
  String get catalogTitleCubicBurningShip => '3차 Burning Ship';

  @override
  String get catalogTitleCubicConnectednessLocus => '3차 연결성 자취';

  @override
  String get catalogTitleCurvatureChaosGame => '곡률 혼돈 게임';

  @override
  String get catalogTitleCyclicCA => '순환형 CA';

  @override
  String get catalogTitleCyclicCAN16 => '순환형 CA(n=16)';

  @override
  String get catalogTitleCyclicCAN4 => '순환형 CA(n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton => '순환형 세포 오토마톤';

  @override
  String get catalogTitleCyclosorusFern => 'Cyclosorus 양치식물';

  @override
  String get catalogTitleDLAApproximation => 'DLA(근사)';

  @override
  String get catalogTitleDadrasAttractor => 'Dadras 끌개';

  @override
  String get catalogTitleDamagedDoubleBrot => '손상된 DoubleBrot';

  @override
  String get catalogTitleDampedNewton => '감쇠 Newton 법';

  @override
  String get catalogTitleDayAndNightB3678S34678 => '낮과 밤 B3678/S34678';

  @override
  String get catalogTitleDayNight => '낮과 밤';

  @override
  String get catalogTitleDeJongButterfly => 'de Jong 나비';

  @override
  String get catalogTitleDeJongCascade => 'de Jong 폭포';

  @override
  String get catalogTitleDeJongClassic => 'de Jong 기본형';

  @override
  String get catalogTitleDeJongCloud => 'de Jong 구름';

  @override
  String get catalogTitleDeJongCoral => 'de Jong 산호';

  @override
  String get catalogTitleDeJongCrescent => 'de Jong 초승달';

  @override
  String get catalogTitleDeJongDouble => 'de Jong 이중형';

  @override
  String get catalogTitleDeJongEye => 'de Jong 눈';

  @override
  String get catalogTitleDeJongFiligree => 'de Jong 세공 무늬';

  @override
  String get catalogTitleDeJongFlame => 'de Jong 불꽃';

  @override
  String get catalogTitleDeJongFlow => 'de Jong 흐름';

  @override
  String get catalogTitleDeJongHurricane => 'de Jong 허리케인';

  @override
  String get catalogTitleDeJongLeaf => 'de Jong 잎';

  @override
  String get catalogTitleDeJongMaze => 'de Jong 미로';

  @override
  String get catalogTitleDeJongMesh => 'de Jong 그물망';

  @override
  String get catalogTitleDeJongPeacock => 'de Jong 공작';

  @override
  String get catalogTitleDeJongPetals => 'de Jong 꽃잎';

  @override
  String get catalogTitleDeJongRibbon => 'de Jong 리본';

  @override
  String get catalogTitleDeJongSpirals => 'de Jong 나선';

  @override
  String get catalogTitleDeJongStorm => 'de Jong 폭풍';

  @override
  String get catalogTitleDeJongWeb => 'de Jong 그물';

  @override
  String get catalogTitleDeJongWhirlpool => 'de Jong 소용돌이';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily => 'de Rham 자기 아핀 곡선족';

  @override
  String get catalogTitleDedekindEtaFractalField => 'Dedekind 에타 프랙탈장';

  @override
  String get catalogTitleDeltoidFractal => '삼각첨점선 프랙탈';

  @override
  String get catalogTitleDendriteJulia => '수지상 Julia';

  @override
  String get catalogTitleDendriticTreeJulia => '나뭇가지 Julia';

  @override
  String get catalogTitleDequanLiAttractor => 'Dequan Li 끌개';

  @override
  String get catalogTitleDielectricBreakdown => '절연 파괴';

  @override
  String get catalogTitleDirichletEta => 'Dirichlet 에타 함수';

  @override
  String get catalogTitleDodecahedralKIFS => '정십이면체 KIFS';

  @override
  String get catalogTitleDomainColoring => '정의역 채색';

  @override
  String get catalogTitleDomainWarpNebula => '정의역 변형 성운';

  @override
  String get catalogTitleDotLifeB3S023 => '점 생명 게임 B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Doyle 나선 채우기';

  @override
  String get catalogTitleDragonCurve => '용 곡선';

  @override
  String get catalogTitleDragonJulia => '용 Julia';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Drigh 생명 게임 B367/S23';

  @override
  String get catalogTitleDrillFractal => '드릴 프랙탈';

  @override
  String get catalogTitleDrosteSpiral => 'Droste 나선';

  @override
  String get catalogTitleDruidFractal => '드루이드 프랙탈';

  @override
  String get catalogTitleDualComplexFractal => '이원복소수 프랙탈';

  @override
  String get catalogTitleDualQuaternionJulia => '이원사원수 Julia';

  @override
  String get catalogTitleDualSubstitutionTiling => '쌍대 치환 타일링';

  @override
  String get catalogTitleDuckyFractal => '오리 프랙탈';

  @override
  String get catalogTitleDuffingMap => 'Duffing 사상';

  @override
  String get catalogTitleDuffingOscillatorForced => '강제 Duffing 진동자';

  @override
  String get catalogTitleEaten => '갉아먹힌 모습';

  @override
  String get catalogTitleEdenGrowthModel => 'Eden 성장 모형';

  @override
  String get catalogTitleEightLifeB3S238 => '팔 생명 게임 B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Eisenstein 프랙탈';

  @override
  String get catalogTitleEisensteinSeriesModularField => 'Eisenstein 급수 모듈러 장';

  @override
  String get catalogTitleElephantValleyJulia => '코끼리 계곡 Julia';

  @override
  String get catalogTitleExpAdditiveMandelbrot => '지수함수 가산형 Mandelbrot';

  @override
  String get catalogTitleExponentialFractal => '지수함수 프랙탈';

  @override
  String get catalogTitleExponentialJulia => '지수함수 Julia';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      '외부 광선 / 등전위선 겹쳐 보기';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel => 'Chirikov 표준 사상';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel => '궤도 트랩: 십자';

  @override
  String get catalogTitleFareyDiagram => 'Farey 도표';

  @override
  String get catalogTitleFatouDustJulia => 'Fatou 먼지 Julia';

  @override
  String get catalogTitleFatouExponential => 'Fatou 지수함수';

  @override
  String get catalogTitleFatouSet => 'Fatou 집합';

  @override
  String get catalogTitleFeatherFractal => '깃털 프랙탈';

  @override
  String get catalogTitleFeatherJulia => '깃털 Julia';

  @override
  String get catalogTitleFeigenbaumLogisticMap => 'Feigenbaum 로지스틱 사상';

  @override
  String get catalogTitleFibonacciConeBloom => 'Fibonacci 원뿔꽃';

  @override
  String get catalogTitleFibonacciSpiralFractal => 'Fibonacci 나선 프랙탈';

  @override
  String get catalogTitleFibonacciWordFractal => 'Fibonacci 단어 프랙탈';

  @override
  String get catalogTitleFiligreeJulia => '세공 무늬 Julia';

  @override
  String get catalogTitleFishFractal => '물고기 프랙탈';

  @override
  String get catalogTitleFixedPointIterationFractal => '고정점 반복 프랙탈';

  @override
  String get catalogTitleFlockB3S12 => '무리 B3/S12';

  @override
  String get catalogTitleFlowerJulia => '꽃 Julia';

  @override
  String get catalogTitleFlyingBirdJulia => '나는 새 Julia';

  @override
  String get catalogTitleFordCircles => 'Ford 원';

  @override
  String get catalogTitleFordCirclesCayleyDisc => 'Ford 원(Cayley 원판)';

  @override
  String get catalogTitleForestFireCA => '산불 CA';

  @override
  String get catalogTitleForestFireModel => '산불 모형';

  @override
  String get catalogTitleFourWingAttractor => '네 날개 끌개';

  @override
  String get catalogTitleFourWingChaotic => '네 날개 혼돈계';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis => '4중 무늬 변형';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      '프랙탈 안테나 / Minkowski / H 트리';

  @override
  String get catalogTitleFractalCanopy => '프랙탈 나무갓';

  @override
  String get catalogTitleFractalDream => '프랙탈의 꿈';

  @override
  String get catalogTitleFractalFlame => '프랙탈 불꽃';

  @override
  String get catalogTitleFractalFlameV0Linear => '프랙탈 불꽃 V0 선형';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic => '프랙탈 불꽃 V10 쌍곡선';

  @override
  String get catalogTitleFractalFlameV11Diamond => '프랙탈 불꽃 V11 다이아몬드';

  @override
  String get catalogTitleFractalFlameV12Ex => '프랙탈 불꽃 V12 Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => '프랙탈 불꽃 V13 Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => '프랙탈 불꽃 V14 굽힘';

  @override
  String get catalogTitleFractalFlameV15Waves => '프랙탈 불꽃 V15 물결';

  @override
  String get catalogTitleFractalFlameV16Fisheye => '프랙탈 불꽃 V16 어안 렌즈';

  @override
  String get catalogTitleFractalFlameV17Popcorn => '프랙탈 불꽃 V17 팝콘';

  @override
  String get catalogTitleFractalFlameV18Exponential => '프랙탈 불꽃 V18 지수함수';

  @override
  String get catalogTitleFractalFlameV19Power => '프랙탈 불꽃 V19 거듭제곱';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal => '프랙탈 불꽃 V1 사인파';

  @override
  String get catalogTitleFractalFlameV20Cosine => '프랙탈 불꽃 V20 코사인';

  @override
  String get catalogTitleFractalFlameV21Rings => '프랙탈 불꽃 V21 고리';

  @override
  String get catalogTitleFractalFlameV22Fan => '프랙탈 불꽃 V22 부채';

  @override
  String get catalogTitleFractalFlameV23Blob => '프랙탈 불꽃 V23 방울';

  @override
  String get catalogTitleFractalFlameV24PDJ => '프랙탈 불꽃 V24 PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => '프랙탈 불꽃 V25 부채 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 => '프랙탈 불꽃 V26 고리 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish => '프랙탈 불꽃 V27 역어안 렌즈';

  @override
  String get catalogTitleFractalFlameV28Bubble => '프랙탈 불꽃 V28 비눗방울';

  @override
  String get catalogTitleFractalFlameV29Cylinder => '프랙탈 불꽃 V29 원기둥';

  @override
  String get catalogTitleFractalFlameV2Spherical => '프랙탈 불꽃 V2 구형';

  @override
  String get catalogTitleFractalFlameV30Perspective => '프랙탈 불꽃 V30 원근법';

  @override
  String get catalogTitleFractalFlameV31Noise => '프랙탈 불꽃 V31 잡음';

  @override
  String get catalogTitleFractalFlameV32JuliaN => '프랙탈 불꽃 V32 JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope => '프랙탈 불꽃 V33 JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur => '프랙탈 불꽃 V34 흐림';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur => '프랙탈 불꽃 V35 가우스 흐림';

  @override
  String get catalogTitleFractalFlameV36RadialBlur => '프랙탈 불꽃 V36 방사형 흐림';

  @override
  String get catalogTitleFractalFlameV37Pie => '프랙탈 불꽃 V37 부채꼴';

  @override
  String get catalogTitleFractalFlameV38Ngon => '프랙탈 불꽃 V38 다각형';

  @override
  String get catalogTitleFractalFlameV39Curl => '프랙탈 불꽃 V39 말림';

  @override
  String get catalogTitleFractalFlameV3Swirl => '프랙탈 불꽃 V3 소용돌이';

  @override
  String get catalogTitleFractalFlameV40Rectangles => '프랙탈 불꽃 V40 직사각형';

  @override
  String get catalogTitleFractalFlameV4Horseshoe => '프랙탈 불꽃 V4 말발굽';

  @override
  String get catalogTitleFractalFlameV5Polar => '프랙탈 불꽃 V5 극좌표';

  @override
  String get catalogTitleFractalFlameV6Handkerchief => '프랙탈 불꽃 V6 손수건';

  @override
  String get catalogTitleFractalFlameV7Heart => '프랙탈 불꽃 V7 하트';

  @override
  String get catalogTitleFractalFlameV8Disc => '프랙탈 불꽃 V8 원판';

  @override
  String get catalogTitleFractalFlameV9Spiral => '프랙탈 불꽃 V9 나선';

  @override
  String get catalogTitleFractalInterpolationCurves => '프랙탈 보간 곡선';

  @override
  String get catalogTitleFractalInterpolationRelief => '프랙탈 보간 부조';

  @override
  String get catalogTitleFractalSpirograph => '프랙탈 회전 도형';

  @override
  String get catalogTitleFractalTalbotCarpet => '프랙탈 Talbot 카펫';

  @override
  String get catalogTitleFractalTerrainNoise => '프랙탈 지형 잡음';

  @override
  String get catalogTitleFractionalComplexCosineMap => '분수차 복소 코사인 사상';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Fredkin의 복제자 B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Fuchs 군 / 준 Fuchs 군 극한 집합';

  @override
  String get catalogTitleGalaxyJulia => '은하 Julia';

  @override
  String get catalogTitleGammaFractal => '감마 프랙탈';

  @override
  String get catalogTitleGaussMap => 'Gauss 사상';

  @override
  String get catalogTitleGaussianPrimeLattice => '가우스 소수 격자';

  @override
  String get catalogTitleGeneralizedMcMullen => '일반화된 McMullen';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Genesio-Tesi 끌개';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'Gerhardt-Schuster-Tyson 세포 오토마톤';

  @override
  String get catalogTitleGingerbreadmanMap => '진저브레드맨 사상';

  @override
  String get catalogTitleGloboToroidAttractor => 'Globo-Toroid 끌개';

  @override
  String get catalogTitleGlynnFractal => 'Glynn 프랙탈';

  @override
  String get catalogTitleGnarlB1S1 => '옹이 B1/S1';

  @override
  String get catalogTitleGoldenDragon => '황금 용';

  @override
  String get catalogTitleGosperCurve => 'Gosper 곡선';

  @override
  String get catalogTitleGossamerJulia => '거미줄 Julia';

  @override
  String get catalogTitleGrainyJulia => '알갱이 Julia';

  @override
  String get catalogTitleGrayScottRd => 'Gray Scott 반응 확산';

  @override
  String get catalogTitleGreekCrossFractal => '그리스 십자 프랙탈';

  @override
  String get catalogTitleGreenbergHastingsCA => 'Greenberg-Hastings 세포 오토마톤';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Gumowski-Mira 나비';

  @override
  String get catalogTitleGumowskiMiraCoralReef => 'Gumowski-Mira 산호초';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Gumowski-Mira 왕관';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Gumowski-Mira 꽃';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Gumowski-Mira 은하';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Gumowski-Mira 해파리';

  @override
  String get catalogTitleGumowskiMiraLace => 'Gumowski-Mira 레이스';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Gumowski-Mira 등불';

  @override
  String get catalogTitleGumowskiMiraMap => 'Gumowski-Mira 사상';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Gumowski-Mira 문어';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Gumowski-Mira 공작';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Gumowski-Mira 프로펠러';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Gumowski-Mira 성게';

  @override
  String get catalogTitleGumowskiMiraShell => 'Gumowski-Mira 조개껍데기';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Gumowski-Mira 해골';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Gumowski-Mira 나선';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Gumowski-Mira 폭풍';

  @override
  String get catalogTitleGyroidEchoReliquary => '자이로이드 메아리 성물함';

  @override
  String get catalogTitleHTree => 'H 트리';

  @override
  String get catalogTitleHadleyCirculation => 'Hadley 순환';

  @override
  String get catalogTitleHalfMix23 => '반반 혼합 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Halley 프랙탈';

  @override
  String get catalogTitleHalvorsenAttractor => 'Halvorsen 끌개';

  @override
  String get catalogTitleHeartFractal => '하트 프랙탈';

  @override
  String get catalogTitleHeartJulia => '하트 Julia';

  @override
  String get catalogTitleHenonHeilesEscapeBasins => 'Hénon–Heiles 탈출 영역';

  @override
  String get catalogTitleThreeplyMap => 'Threeply 사상';

  @override
  String get catalogTitleHenonMap => 'Hénon 사상';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Herman 고리 / 원환 띠 Fatou 영역';

  @override
  String get catalogTitleHermiteFractal => 'Hermite 프랙탈';

  @override
  String get catalogTitleHexaflake => '육각 눈송이';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor => '숨은 초혼돈 끌개';

  @override
  String get catalogTitleHigherOrderRootBasinFamily => '고차 구근법의 끌림 영역 계열';

  @override
  String get catalogTitleHilbertCurve => 'Hilbert 곡선';

  @override
  String get catalogTitleHitomezashiStitching => 'Hitomezashi 자수';

  @override
  String get catalogTitleHodgepodgeMachine => '뒤섞기 기계';

  @override
  String get catalogTitleHodgepodgeMachineSpiral => '뒤섞기 기계(나선)';

  @override
  String get catalogTitleHofstadterButterfly => 'Hofstadter 나비';

  @override
  String get catalogTitleHoneyLifeB38S238 => '꿀 생명 게임 B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Hopalong 끌개';

  @override
  String get catalogTitleHouseholderFractal => 'Householder 프랙탈';

  @override
  String get catalogTitleHydrogenOrbital => '수소 오비탈';

  @override
  String get catalogTitleHyperbolicChaosGame => '쌍곡 혼돈 게임';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot => '쌍곡코사인 Mandelbrot';

  @override
  String get catalogTitleHyperbolicJulia => '쌍곡 Julia';

  @override
  String get catalogTitleHyperbolicSineMandelbrot => '쌍곡사인 Mandelbrot';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot => '쌍곡탄젠트 Mandelbrot';

  @override
  String get catalogTitleHyperbolicTiling => '쌍곡 타일링';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      '초복소수 Newton 법(사원수 z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => '얼음 구슬 B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => '정이십면체 KIFS';

  @override
  String get catalogTitleIcosidodecahedralKIFS => '십이이십면체 KIFS';

  @override
  String get catalogTitleIkedaMap => 'Ikeda 사상';

  @override
  String get catalogTitleImplicitAffineFractalSurface => '음함수 아핀 프랙탈 곡면';

  @override
  String get catalogTitleInfinityJulia => '무한대 Julia';

  @override
  String get catalogTitleInverseLifeB0123478S34678 => '역생명 게임 B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => '역 Mandelbrot';

  @override
  String get catalogTitleInverseQuadratic => '역이차식';

  @override
  String get catalogTitleInversionFoldLattice => '반전 접기 격자';

  @override
  String get catalogTitleInversiveLimitSet3D => '3D 반전 극한 집합';

  @override
  String get catalogTitleInvertedMengerSponge => '반전 Menger 스펀지';

  @override
  String get catalogTitleJacobiSn => 'Jacobi Sn';

  @override
  String get catalogTitleJacobiThetaFunctionField => 'Jacobi 세타 함수장';

  @override
  String get catalogTitleJerusalemCube2DCrossSection => '예루살렘 정육면체(2D 단면)';

  @override
  String get catalogTitleJerusalemCube3D => '3D 예루살렘 정육면체';

  @override
  String get catalogTitleJuliaDEGlow => 'Julia DE 광채';

  @override
  String get catalogTitleJuliaLogPolarTessellation => 'Julia 로그 극좌표 타일링';

  @override
  String get catalogTitleJumpingJackJulia => '꼭두각시 Julia';

  @override
  String get catalogTitleKIFSMengerSponge => 'KIFS Menger 스펀지';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron => 'KIFS Sierpiński 정사면체';

  @override
  String get catalogTitleKIFSSnowflake3D => '3D KIFS 눈송이';

  @override
  String get catalogTitleKaleidoscopeBasic => '만화경 기본형';

  @override
  String get catalogTitleKaleidoscopeCrystal => '만화경 결정';

  @override
  String get catalogTitleKaleidoscopeFlower => '만화경 꽃';

  @override
  String get catalogTitleKaleidoscopeFractal => '만화경 프랙탈';

  @override
  String get catalogTitleKaleidoscopeGeometric => '만화경 기하 무늬';

  @override
  String get catalogTitleKaleidoscopeJewel => '만화경 보석';

  @override
  String get catalogTitleKaleidoscopeJulia => '만화경 Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => '만화경 만다라';

  @override
  String get catalogTitleKaleidoscopeNebula => '만화경 성운';

  @override
  String get catalogTitleKaleidoscopeRays => '만화경 광선';

  @override
  String get catalogTitleKaleidoscopeRing => '만화경 고리';

  @override
  String get catalogTitleKaleidoscopeRosette => '만화경 꽃무늬';

  @override
  String get catalogTitleKaleidoscopeSnowflake => '만화경 눈송이';

  @override
  String get catalogTitleKaleidoscopeSpiral => '만화경 나선';

  @override
  String get catalogTitleKaleidoscopeStar => '만화경 별';

  @override
  String get catalogTitleKaleidoscopeWave => '만화경 물결';

  @override
  String get catalogTitleKaliMandala => 'Kali 만다라';

  @override
  String get catalogTitleKickedHarperResonanceWeb => '충격을 받은 Harper 공명 그물';

  @override
  String get catalogTitleKickedRotator => '충격 회전자';

  @override
  String get catalogTitleKlausmeierVegetation => 'Klausmeier 식생';

  @override
  String get catalogTitleKleinJInvariantModularField => 'Klein j-불변량 모듈러 장';

  @override
  String get catalogTitleKleinianLimitSet => 'Klein 군 극한 집합';

  @override
  String get catalogTitleKleinianSchottkyNecklace => 'Klein 군 / Schottky 목걸이';

  @override
  String get catalogTitleKochAntiSnowflake => 'Koch 역눈송이';

  @override
  String get catalogTitleKochSnowflake => 'Koch 눈송이';

  @override
  String get catalogTitleLSystemPlantsTrees => 'L-시스템 식물 / 나무';

  @override
  String get catalogTitleLaceworkJulia => '레이스 무늬 Julia';

  @override
  String get catalogTitleLacunaryNaturalBoundary => '결항급수의 자연 경계';

  @override
  String get catalogTitleLaguerreFractal => 'Laguerre 프랙탈';

  @override
  String get catalogTitleLambdaFractal => '람다 프랙탈';

  @override
  String get catalogTitleLambdaWFractal => '람다 W 프랙탈';

  @override
  String get catalogTitleLandRushB35S234578 => '땅 차지하기 B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Langton의 개미';

  @override
  String get catalogTitleLattesMapJuliaSet => 'Lattès 사상의 Julia 집합';

  @override
  String get catalogTitleLegendreFractal => 'Legendre 프랙탈';

  @override
  String get catalogTitleLevyCCurve => 'Lévy C 곡선';

  @override
  String get catalogTitleLevyFlightBrownianPaths => 'Lévy 비행 / 브라운 운동 경로';

  @override
  String get catalogTitleLevyTapestry => 'Lévy 태피스트리';

  @override
  String get catalogTitleLichtenbergGrowth => 'Lichtenberg 성장';

  @override
  String get catalogTitleLifeLikeB0123S => '생명 게임 계열 B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => '생명 게임 계열 B012/S';

  @override
  String get catalogTitleLifeLikeB013S => '생명 게임 계열 B013/S';

  @override
  String get catalogTitleLifeLikeB01S => '생명 게임 계열 B01/S';

  @override
  String get catalogTitleLifeLikeB023S => '생명 게임 계열 B023/S';

  @override
  String get catalogTitleLifeLikeB02S => '생명 게임 계열 B02/S';

  @override
  String get catalogTitleLifeLikeB03S => '생명 게임 계열 B03/S';

  @override
  String get catalogTitleLifeLikeB04S => '생명 게임 계열 B04/S';

  @override
  String get catalogTitleLifeLikeB0S => '생명 게임 계열 B0/S';

  @override
  String get catalogTitleLifeLikeB123S => '생명 게임 계열 B123/S';

  @override
  String get catalogTitleLifeLikeB12S => '생명 게임 계열 B12/S';

  @override
  String get catalogTitleLifeLikeB13S => '생명 게임 계열 B13/S';

  @override
  String get catalogTitleLifeLikeB1S => '생명 게임 계열 B1/S';

  @override
  String get catalogTitleLifeLikeB23S => '생명 게임 계열 B23/S';

  @override
  String get catalogTitleLifeLikeB2S => '생명 게임 계열 B2/S';

  @override
  String get catalogTitleLifeLikeB3S => '생명 게임 계열 B3/S';

  @override
  String get catalogTitleLifeLikeB4S => '생명 게임 계열 B4/S';

  @override
  String get catalogTitleLifeLikeBS => '생명 게임 계열 B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      '죽음 없는 생명 게임 B3/S012345678';

  @override
  String get catalogTitleLightningJulia => '번개 Julia';

  @override
  String get catalogTitleLiuChaoticSystem => 'Liu 혼돈계';

  @override
  String get catalogTitleLiuChenAttractor => 'Liu-Chen 끌개';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => '자유 아니면 죽음 B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => '로그 나선 프랙탈';

  @override
  String get catalogTitleLogisticLyapunov => '로지스틱 사상 Lyapunov 지수';

  @override
  String get catalogTitleLongLifeB345S5 => '장수 B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Lorenz 끌개(2D)';

  @override
  String get catalogTitleLorenzSystem => 'Lorenz 계';

  @override
  String get catalogTitleLoziClassic => 'Lozi 기본형';

  @override
  String get catalogTitleLoziCompact => 'Lozi 소형';

  @override
  String get catalogTitleLoziEdge => 'Lozi 가장자리';

  @override
  String get catalogTitleLoziMap => 'Lozi 사상';

  @override
  String get catalogTitleLoziSaddle => 'Lozi 안장';

  @override
  String get catalogTitleLoziStrange => 'Lozi 기묘한 형태';

  @override
  String get catalogTitleLoziWide => 'Lozi 광폭형';

  @override
  String get catalogTitleLuChenAttractor => 'Lu-Chen 끌개';

  @override
  String get catalogTitleLuSystem => 'Lü 계';

  @override
  String get catalogTitleLuminousFoldLattice => '빛나는 접기 격자';

  @override
  String get catalogTitleLyapunovFractal => 'Lyapunov 프랙탈';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Magnet 프랙탈(I형)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Magnet 프랙탈(II형)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Magnet 프랙탈(III형)';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet I형';

  @override
  String get catalogTitleMagneticPendulum => '자기 진자';

  @override
  String get catalogTitleManAirFire => '사람·공기·불';

  @override
  String get catalogTitleMandelJuliaDual => 'Mandel Julia 쌍대';

  @override
  String get catalogTitleMandelStepEscape => 'Mandel 단계별 탈출';

  @override
  String get catalogTitleMandelbarCubicTricorn3 => '3차 Mandelbar(Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion => 'Mandelbox 형상 반전';

  @override
  String get catalogTitleMandelbrotCurvatureAvg => 'Mandelbrot 평균 곡률';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Mandelbrot DE 광채';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot 급경사';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Mandelbrot 로그 극좌표 타일링';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mandelbrot 혼합 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mandelbrot 혼합 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mandelbrot 혼합 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mandelbrot 혼합 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mandelbrot 혼합 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 => 'Mandelbrot 3중 혼합 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 => 'Mandelbrot 3중 혼합 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 => 'Mandelbrot 3중 혼합 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mandelbrot 혼합 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced => 'Mandelbrot 균형 3중 혼합';

  @override
  String get catalogTitleMandelbrotMix3Fractional => 'Mandelbrot 분수 3중 혼합';

  @override
  String get catalogTitleMandelbrotMix3InverseTail => 'Mandelbrot 역꼬리 3중 혼합';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'Mandelbrot 혼합 Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mandelbrot 혼합 수지상 Julia';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Mandelbrot 궤도 트랩';

  @override
  String get catalogTitleMandelbrotPercolationCarpet => 'Mandelbrot 침투 카펫';

  @override
  String get catalogTitleMandelbrotSimple => '기본 Mandelbrot';

  @override
  String get catalogTitleMandelbrotStripeAverage => 'Mandelbrot 줄무늬 평균';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot 질감';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Mandelpinski 목걸이';

  @override
  String get catalogTitleManowarFractal => 'Manowar 프랙탈';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong(기본형)';

  @override
  String get catalogTitleMartinHopalongCloud => 'Martin Hopalong 구름';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Martin Hopalong 결정';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Martin Hopalong 다이아몬드';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Martin Hopalong 은하';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Martin Hopalong 모자이크';

  @override
  String get catalogTitleMartinHopalongRosette => 'Martin Hopalong 꽃무늬';

  @override
  String get catalogTitleMartinHopalongSpider => 'Martin Hopalong 거미';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Martin Hopalong 나선';

  @override
  String get catalogTitleMartinHopalongStorm => 'Martin Hopalong 폭풍';

  @override
  String get catalogTitleMartinHopalongTight => 'Martin Hopalong 밀집형';

  @override
  String get catalogTitleMartinHopalongVortex => 'Martin Hopalong 와류';

  @override
  String get catalogTitleMartinHopalongWide => 'Martin Hopalong 광폭형';

  @override
  String get catalogTitleMatrixLogisticSpectrum => '행렬 로지스틱 스펙트럼';

  @override
  String get catalogTitleMazeB3S12345 => '미로 B3/S12345';

  @override
  String get catalogTitleMazeCA => '미로 CA';

  @override
  String get catalogTitleMazeJulia => '미로 Julia';

  @override
  String get catalogTitleMazeWithMiceB37S12345 => '쥐가 있는 미로 B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'McMullen 사상';

  @override
  String get catalogTitleMcWorterSPentigree => 'McWorter의 오각 곡선';

  @override
  String get catalogTitleMedusaJulia => 'Medusa 형상 Julia';

  @override
  String get catalogTitleMengerCross3D => '3D Menger 십자';

  @override
  String get catalogTitleMengerGeode => 'Menger 정동석';

  @override
  String get catalogTitleMengerSponge2DCrossSection => 'Menger 스펀지(2D 단면)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Menger 스펀지(3D 단면)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ => '유리형 사인 Julia(z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey => 'Mimura-Murray 포식자와 피식자';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Minkowski 물음표 함수 / Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot => '퇴화 혼합(Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Möbius 메아리 둥지';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'Möbius 회전각 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia => 'Möbius 변환 Julia';

  @override
  String get catalogTitleModularTimesTable => '모듈러 곱셈표';

  @override
  String get catalogTitleMondrianSubdivision => 'Mondrian 세분할';

  @override
  String get catalogTitleMooreCurve => 'Moore 곡선';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Moore-Spiegel 끌개';

  @override
  String get catalogTitleMoselySnowflake => 'Mosely 눈송이';

  @override
  String get catalogTitleMoselySnowflakeHeavier => 'Mosely 눈송이(더 묵직하게)';

  @override
  String get catalogTitleMoveB368S245 => '이동 B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade => '다중 프랙탈 플라스마 연쇄';

  @override
  String get catalogTitleMultiminSlice00 => 'Multimin 단면 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Multimin 단면 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Multimin 단면 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Multimin 단면 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Multirot 정육면체 절단';

  @override
  String get catalogTitleMultirotSixPlaneCut => 'Multirot 여섯 평면 절단';

  @override
  String get catalogTitleNearBoundaryJulia => '경계 부근 Julia';

  @override
  String get catalogTitleNearElephantJulia => '코끼리 부근 Julia';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot(근사)';

  @override
  String get catalogTitleNewtonCosineEscape => 'Newton 코사인 탈출';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'Newton 흐름의 유선';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Newton 프랙탈(z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Newton 프랙탈(z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Newton-Leipnik 끌개';

  @override
  String get catalogTitleNewtonParameterPlane => 'Newton 매개변수 평면';

  @override
  String get catalogTitleNorthernLightJulia => '북극광 Julia';

  @override
  String get catalogTitleNoseHooverAttractor => 'Nosé-Hoover 끌개';

  @override
  String get catalogTitleNovaCubic => '3차 Nova';

  @override
  String get catalogTitleNovaCubicJulia => '3차 Nova Julia';

  @override
  String get catalogTitleNovaDegree5 => '5차 Nova';

  @override
  String get catalogTitleNovaDegree5Julia => '5차 Nova Julia';

  @override
  String get catalogTitleOctahedralCrystalBloom => '팔면체 결정꽃';

  @override
  String get catalogTitleOctahedronFlake => '팔면체 눈송이';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid => '궤도 트랩: 첨점 3개인 내사이클로이드';

  @override
  String get catalogTitleOrbitTrap5PointStar => '궤도 트랩: 오각별';

  @override
  String get catalogTitleOrbitTrapAstroid => '궤도 트랩: 별모양선';

  @override
  String get catalogTitleOrbitTrapCardioid => '궤도 트랩: 심장형 곡선';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      '궤도 트랩: 원형 Pickover 줄기';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape => '궤도 트랩: 여러 도형의 합성';

  @override
  String get catalogTitleOrbitTrapConcentricRings => '궤도 트랩: 동심 고리';

  @override
  String get catalogTitleOrbitTrapCross => '궤도 트랩: 십자';

  @override
  String get catalogTitleOrbitTrapEpicycloid => '궤도 트랩: 외사이클로이드';

  @override
  String get catalogTitleOrbitTrapFieldLines => '궤도 트랩: 장선';

  @override
  String get catalogTitleOrbitTrapHeartCurve => '궤도 트랩: 하트 곡선';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice => '궤도 트랩: 육각 격자';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine => '궤도 트랩: 허수축';

  @override
  String get catalogTitleOrbitTrapLemniscate => '궤도 트랩: 쌍엽선';

  @override
  String get catalogTitleOrbitTrapLimacon => '궤도 트랩: 달팽이꼴 곡선';

  @override
  String get catalogTitleOrbitTrapPoint => '궤도 트랩: 점';

  @override
  String get catalogTitleOrbitTrapPointCustom => '궤도 트랩: 사용자 지정 점';

  @override
  String get catalogTitleOrbitTrapPointOrigin => '궤도 트랩: 원점';

  @override
  String get catalogTitleOrbitTrapRealAxisLine => '궤도 트랩: 실수축';

  @override
  String get catalogTitleOrbitTrapRing => '궤도 트랩: 고리';

  @override
  String get catalogTitleOrbitTrapRoseCurve => '궤도 트랩: 장미 곡선';

  @override
  String get catalogTitleOrbitTrapSpiral => '궤도 트랩: 나선';

  @override
  String get catalogTitleOrbitTrapSquare => '궤도 트랩: 정사각형';

  @override
  String get catalogTitleOrbitTrapSquareLattice => '궤도 트랩: 정사각 격자';

  @override
  String get catalogTitleOrbitTrapTextA => '궤도 트랩: 문자 A';

  @override
  String get catalogTitleOrbitTrapTextM => '궤도 트랩: 문자 M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 => 'Ostrowski 제곱(16차)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli => 'p진 Mandelbrot 고리 영역';

  @override
  String get catalogTitlePaperfoldingCurveAtlas => '종이접기 곡선 모음';

  @override
  String get catalogTitlePappusChain => 'Pappus 사슬';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      '포물형 꽃잎(Leau-Fatou) Julia';

  @override
  String get catalogTitlePascalUlamNumberFractals => 'Pascal / Ulam 수 프랙탈';

  @override
  String get catalogTitlePeanoCurve => 'Peano 곡선';

  @override
  String get catalogTitlePedestrianLifeB38S23 => '보행자 생명 게임 B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Penrose 타일링(P3)';

  @override
  String get catalogTitlePentaflake => '오각 눈송이';

  @override
  String get catalogTitlePercolationCluster => '침투 군집';

  @override
  String get catalogTitlePeriod3Julia => '주기 3 Julia';

  @override
  String get catalogTitlePeriod4Julia => '주기 4 Julia';

  @override
  String get catalogTitlePeriod5Julia => '주기 5 Julia';

  @override
  String get catalogTitlePeriod6Julia => '주기 6 Julia';

  @override
  String get catalogTitlePeriod7Julia => '주기 7 Julia';

  @override
  String get catalogTitlePeriod8Julia => '주기 8 Julia';

  @override
  String get catalogTitlePeriod9Julia => '주기 9 Julia';

  @override
  String get catalogTitlePerpBSCubicJulia => '수직 3차 BS Julia';

  @override
  String get catalogTitlePerpendicularBS4 => '수직 BS⁴';

  @override
  String get catalogTitlePerpendicularBS5 => '수직 BS⁵';

  @override
  String get catalogTitlePerpendicularBSCubic => '수직 3차 BS';

  @override
  String get catalogTitlePerpendicularBSJulia => '수직 BS Julia';

  @override
  String get catalogTitlePerpendicularBuffalo => '수직 Buffalo';

  @override
  String get catalogTitlePerpendicularBurningShip => '수직 Burning Ship';

  @override
  String get catalogTitlePerpendicularCeltic => '수직 Celtic';

  @override
  String get catalogTitlePerpendicularCelticCubic => '수직 3차 Celtic';

  @override
  String get catalogTitlePerpendicularJulia => '수직 Julia';

  @override
  String get catalogTitlePerpendicularMandelbrot => '수직 Mandelbrot';

  @override
  String get catalogTitlePerpendicularShipJulia => '수직 Ship Julia';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Peter de Jong 끌개';

  @override
  String get catalogTitlePhasePortrait => '위상도';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Phoenix Julia';

  @override
  String get catalogTitlePickoverBiomorph => 'Pickover 생물 형상';

  @override
  String get catalogTitlePinwheelTiling => '바람개비 타일링';

  @override
  String get catalogTitlePlowWorldB378S012345678 => '쟁기의 세계 B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Poincaré 원판 타일링';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Pola-Sierpiński 혼합형';

  @override
  String get catalogTitlePolarCowlick => '극좌표 곱슬머리';

  @override
  String get catalogTitlePolygonWhirlPentagon => '다각형 소용돌이(정오각형)';

  @override
  String get catalogTitlePolygonWhirlSquare => '다각형 소용돌이(정사각형)';

  @override
  String get catalogTitlePolylogarithmJuliaField => '다중로그 Julia 장';

  @override
  String get catalogTitlePopcornFractal => '팝콘 프랙탈';

  @override
  String get catalogTitlePowerSumFractal => '거듭제곱합 프랙탈';

  @override
  String get catalogTitlePrison => '감옥';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Prouhet 삼진 조각보';

  @override
  String get catalogTitlePseudoKleinian => '유사 Klein 군';

  @override
  String get catalogTitlePseudoLifeB357S238 => '유사 생명 게임 B357/S238';

  @override
  String get catalogTitlePuzzleBall => '퍼즐 공';

  @override
  String get catalogTitlePythagorasCubeTree => 'Pythagoras 정육면체 나무';

  @override
  String get catalogTitlePythagoreanTree => 'Pythagoras 나무';

  @override
  String get catalogTitleQExponentialJuliaField => 'q-지수 Julia 장';

  @override
  String get catalogTitleQiChaoticSystem => 'Qi 혼돈계';

  @override
  String get catalogTitleQiChenAttractor => 'Qi-Chen 끌개';

  @override
  String get catalogTitleQuadraticKochIsland => '직각 Koch 섬';

  @override
  String get catalogTitleQuasicrystalInterference => '준결정 간섭';

  @override
  String get catalogTitleQuaternionJulia2DSlice => '사원수 Julia(2D 단면)';

  @override
  String get catalogTitleQuaternionJulia3D => '3D 사원수 Julia';

  @override
  String get catalogTitleQuaternionMandelbrot3D => '3D 사원수 Mandelbrot';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Rabinovich-Fabrikant 끌개';

  @override
  String get catalogTitleRadialCubicMap => '방사형 3차 사상';

  @override
  String get catalogTitleRationalMapFractal => '유리 사상 프랙탈';

  @override
  String get catalogTitleRationalMapZ3C => '유리 사상 z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => '유리 사상 z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => '유리 사상 z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes => '유리수 잎차례의 방사선';

  @override
  String get catalogTitleRauzyFractal => 'Rauzy 프랙탈';

  @override
  String get catalogTitleRayleighBenardAttractor => 'Rayleigh-Bénard 끌개';

  @override
  String get catalogTitleRecursiveAqueduct => '재귀 수도교';

  @override
  String get catalogTitleRecursiveArcanaFrames => '재귀 신비의 액자';

  @override
  String get catalogTitleRecursiveCubeFrame => '재귀 정육면체 골격';

  @override
  String get catalogTitleRecursiveOctagramField => '재귀 팔각별 장';

  @override
  String get catalogTitleRecursivePagoda => '재귀 목탑';

  @override
  String get catalogTitleRecursiveRingCircles => '재귀 고리 모양 원';

  @override
  String get catalogTitleRecursiveStarRosette => '재귀 별꽃 무늬';

  @override
  String get catalogTitleRelativisticBlackHoleLensing => '상대론적 블랙홀 렌즈 효과';

  @override
  String get catalogTitleRepTileExplorer => '자기복제 타일 탐색기';

  @override
  String get catalogTitleReplicator4B1357S03567 => '복제자 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => '복제자 B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => '복제자 CA';

  @override
  String get catalogTitleRidgedFractalMountains => '능선이 있는 프랙탈 산맥';

  @override
  String get catalogTitleRiemannZetaFractal => 'Riemann 제타 프랙탈';

  @override
  String get catalogTitleRiemannZetaNewtonBasins => 'Riemann 제타 Newton 끌림 영역';

  @override
  String get catalogTitleRikitakeDynamo => 'Rikitake 발전기';

  @override
  String get catalogTitleRingOfRings => '고리로 만든 고리';

  @override
  String get catalogTitleRobinsonAttractor => 'Robinson 끌개';

  @override
  String get catalogTitleRosslerAttractor => 'Rössler 끌개';

  @override
  String get catalogTitleRosslerAttractor2D => 'Rossler 끌개(2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Rucklidge 끌개';

  @override
  String get catalogTitleRule150LinearCA => '규칙 150 선형 CA';

  @override
  String get catalogTitleRule90LinearCA => '규칙 90 선형 CA';

  @override
  String get catalogTitleSakaryaAttractor => 'Sakarya 끌개';

  @override
  String get catalogTitleSchottkyLimitSet => 'Schottky 극한 집합';

  @override
  String get catalogTitleSchroderSFractal => 'Schröder 프랙탈';

  @override
  String get catalogTitleScrollWavesAttractor => '나선파 끌개';

  @override
  String get catalogTitleSeahorseValleyJulia => '해마 계곡 Julia';

  @override
  String get catalogTitleSeashellHorn => '소라 뿔';

  @override
  String get catalogTitleSecantCosecantMap => '시컨트/코시컨트 사상';

  @override
  String get catalogTitleSecantFractal => '할선법 프랙탈';

  @override
  String get catalogTitleSecantJulia => '시컨트 Julia';

  @override
  String get catalogTitleSecantMandelbrot => '시컨트 Mandelbrot';

  @override
  String get catalogTitleSeedsCA => '씨앗 CA';

  @override
  String get catalogTitleSeedsCAB2S => '씨앗 CA B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal => '유한형 자기 아핀 프랙탈';

  @override
  String get catalogTitleServiettesB234S => '냅킨 B234/S';

  @override
  String get catalogTitleShapeModulusJulia => '형상 절댓값 Julia';

  @override
  String get catalogTitleSharkFin => '상어 지느러미';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'Shimizu-Morioka 끌개';

  @override
  String get catalogTitleSiegelDiskJulia => 'Siegel 원판 Julia';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Sierpiński 화살촉';

  @override
  String get catalogTitleSierpinskiCarpet => 'Sierpiński 카펫';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Sierpiński 곡선 Julia';

  @override
  String get catalogTitleSierpinskiJuliaRational => 'Sierpiński 유리함수 Julia';

  @override
  String get catalogTitleSierpinskiOctahedron3D => '3D Sierpiński 팔면체';

  @override
  String get catalogTitleSierpinskiPentagon => 'Sierpiński 오각형';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Sierpiński 정사면체(2D 투영)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Sierpiński 삼각형';

  @override
  String get catalogTitleSineJulia => '사인 Julia';

  @override
  String get catalogTitleSineMandelbrot => '사인 Mandelbrot';

  @override
  String get catalogTitleSineMapLyapunov => '사인 사상 Lyapunov 지수';

  @override
  String get catalogTitleSingularity => '특이점';

  @override
  String get catalogTitleSinhFractal => '쌍곡사인 프랙탈';

  @override
  String get catalogTitleSinhJulia => '쌍곡사인 Julia';

  @override
  String get catalogTitleSinhMandelbrot => '쌍곡사인 Mandelbrot';

  @override
  String get catalogTitleSlowBlobB367S23478 => '느린 방울 B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => '느린 얼룩 B36/S378';

  @override
  String get catalogTitleSnowCrystal => '눈 결정';

  @override
  String get catalogTitleSnowflakesB1S12345678 => '눈송이 B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => '공간 프랙탈';

  @override
  String get catalogTitleSparseDustJulia => '성긴 먼지 Julia';

  @override
  String get catalogTitleSphereflake => '구형 눈송이';

  @override
  String get catalogTitleSphericalChaosGame => '구면 혼돈 게임';

  @override
  String get catalogTitleSphinxTiling => '스핑크스 타일링';

  @override
  String get catalogTitleSpiderFractal => '거미 프랙탈';

  @override
  String get catalogTitleSpiderJulia => '거미 Julia';

  @override
  String get catalogTitleSpiralJulia => '나선 Julia';

  @override
  String get catalogTitleSplitComplexFractal => '분할복소수 프랙탈';

  @override
  String get catalogTitleSpringJulia => '용수철 Julia';

  @override
  String get catalogTitleSprottCaseA => 'Sprott 사례 A';

  @override
  String get catalogTitleSprottCaseB => 'Sprott 사례 B';

  @override
  String get catalogTitleSprottCaseC => 'Sprott 사례 C';

  @override
  String get catalogTitleSprottCaseD => 'Sprott 사례 D';

  @override
  String get catalogTitleSprottCaseE => 'Sprott 사례 E';

  @override
  String get catalogTitleSprottCaseF => 'Sprott 사례 F';

  @override
  String get catalogTitleStableSquareTuringModel => '안정된 정사각형 Turing 모형';

  @override
  String get catalogTitleStainsB3678S235678 => '얼룩 B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov => '표준 사상(Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 => '표준 사상(Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => '표준 사상 K=2.0';

  @override
  String get catalogTitleStandardMapK60 => '표준 사상 K=6.0';

  @override
  String get catalogTitleStarJulia => '별 Julia';

  @override
  String get catalogTitleSteffensenOrder8 => '8차 Steffensen 법';

  @override
  String get catalogTitleSteinerChain => 'Steiner 사슬';

  @override
  String get catalogTitleStrangeNonchaoticAttractor => '기묘한 비혼돈 끌개';

  @override
  String get catalogTitleSubstitutionDiffractionField => '치환 회절장';

  @override
  String get catalogTitleSuperexponential => '초지수함수';

  @override
  String get catalogTitleSuperformulaBloom => '초공식 꽃무늬';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS => '슈퍼프랙탈 변형(무작위 IFS)';

  @override
  String get catalogTitleSvenssonArc => 'Svensson 호';

  @override
  String get catalogTitleSvenssonAttractor => 'Svensson 끌개';

  @override
  String get catalogTitleSvenssonBay => 'Svensson 만';

  @override
  String get catalogTitleSvenssonBloom => 'Svensson 개화';

  @override
  String get catalogTitleSvenssonClassic => 'Svensson 기본형';

  @override
  String get catalogTitleSvenssonCoral => 'Svensson 산호';

  @override
  String get catalogTitleSvenssonCyclone => 'Svensson 저기압';

  @override
  String get catalogTitleSvenssonDisk => 'Svensson 원판';

  @override
  String get catalogTitleSvenssonEye => 'Svensson 눈';

  @override
  String get catalogTitleSvenssonFan => 'Svensson 부채';

  @override
  String get catalogTitleSvenssonHalo => 'Svensson 빛무리';

  @override
  String get catalogTitleSvenssonIris => 'Svensson 붓꽃';

  @override
  String get catalogTitleSvenssonLace => 'Svensson 레이스';

  @override
  String get catalogTitleSvenssonMandala => 'Svensson 만다라';

  @override
  String get catalogTitleSvenssonMist => 'Svensson 안개';

  @override
  String get catalogTitleSvenssonNet => 'Svensson 그물';

  @override
  String get catalogTitleSvenssonPetals => 'Svensson 꽃잎';

  @override
  String get catalogTitleSvenssonStorm => 'Svensson 폭풍';

  @override
  String get catalogTitleSvenssonTornado => 'Svensson 회오리바람';

  @override
  String get catalogTitleSvenssonTwist => 'Svensson 비틀림';

  @override
  String get catalogTitleSvenssonWave => 'Svensson 파도';

  @override
  String get catalogTitleSwirlJulia => '소용돌이 Julia';

  @override
  String get catalogTitleSymmetricIcon => '대칭 문양';

  @override
  String get catalogTitleTORTOISEToroidalFractal => 'TORTOISE 원환형 프랙탈';

  @override
  String get catalogTitleTSUCSAttractor => 'TSUCS 끌개';

  @override
  String get catalogTitleTSquareFractal => 'T자 정사각형 프랙탈';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi / Blancmange / 악마의 계단';

  @override
  String get catalogTitleTalisFractal => 'Talis 프랙탈';

  @override
  String get catalogTitleTamariAttractor => 'Tamari 끌개';

  @override
  String get catalogTitleTangentFractal => '탄젠트 프랙탈';

  @override
  String get catalogTitleTangentJulia => '탄젠트 Julia';

  @override
  String get catalogTitleTangentMandelbrot => '탄젠트 Mandelbrot';

  @override
  String get catalogTitleTanhJulia => '쌍곡탄젠트 Julia';

  @override
  String get catalogTitleTanhMandelbrot => '쌍곡탄젠트 Mandelbrot';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Taylor 급수 프랙탈';

  @override
  String get catalogTitleTempestAuroraTides => '폭풍 속 오로라의 물결';

  @override
  String get catalogTitleTentMap => '텐트 사상';

  @override
  String get catalogTitleTerdragon => '세 갈래 용 곡선';

  @override
  String get catalogTitleTernaryCayleyLumen => '삼진 Cayley 빛';

  @override
  String get catalogTitleTessarineJulia => '테사린 Julia';

  @override
  String get catalogTitleTetrahedralOrbitLantern => '정사면체 궤도 등불';

  @override
  String get catalogTitleTetrationFractal => '거듭제곱탑 프랙탈';

  @override
  String get catalogTitleTgladSFormula => 'Tglad 공식';

  @override
  String get catalogTitleTheHatMonotile => 'Hat 단일 타일';

  @override
  String get catalogTitleTheSpectreMonotile => 'Spectre 단일 타일';

  @override
  String get catalogTitleThistleJulia => '엉겅퀴 Julia';

  @override
  String get catalogTitleThomaePopcornFunction => 'Thomae 팝콘 함수';

  @override
  String get catalogTitleThomasAttractor => 'Thomas 끌개';

  @override
  String get catalogTitleThueMorseQuilt => 'Thue-Morse 조각보';

  @override
  String get catalogTitleTimeModulatedMandelbulb => '시간에 따라 변조되는 Mandelbulb';

  @override
  String get catalogTitleTinkerbellClassic => 'Tinkerbell 기본형';

  @override
  String get catalogTitleTinkerbellDistorted => 'Tinkerbell 왜곡형';

  @override
  String get catalogTitleTinkerbellMap => 'Tinkerbell 사상';

  @override
  String get catalogTitleTinkerbellRing => 'Tinkerbell 고리';

  @override
  String get catalogTitleTinkerbellWing => 'Tinkerbell 날개';

  @override
  String get catalogTitleTranscendentalSin => '초월 사인 함수';

  @override
  String get catalogTitleTricornCubic => '3차 Tricorn';

  @override
  String get catalogTitleTricornCubicJulia => '3차 Tricorn Julia';

  @override
  String get catalogTitleTricornLogPolarTessellation => 'Tricorn 로그 극좌표 타일링';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Truchet 프랙탈 모자이크';

  @override
  String get catalogTitleTurmite => 'Turmite 오토마톤';

  @override
  String get catalogTitleTwinDragon => '쌍둥이 용';

  @override
  String get catalogTitleTwinSpiralJulia => '쌍나선 Julia';

  @override
  String get catalogTitleTwistedRingCircles => '뒤틀린 고리 모양 원';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Ulam-Warburton / 이쑤시개 오토마톤';

  @override
  String get catalogTitleUndefinedFractal => '미정의 프랙탈';

  @override
  String get catalogTitleVase => '꽃병';

  @override
  String get catalogTitleVicsekFractal => 'Vicsek 프랙탈';

  @override
  String get catalogTitleVirialFractal => '비리얼 프랙탈';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Vogel 잎차례';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'Voronoi 프랙탈 균열';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer => 'Wada / 구멍 난 끌림 영역 시각화';

  @override
  String get catalogTitleWalledCitiesB45678S2345 => '성곽 도시 B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Wang-Sun 끌개';

  @override
  String get catalogTitleWangSunCangAttractor => 'Wang-Sun-Cang 끌개';

  @override
  String get catalogTitleWashedAway => '물에 씻긴 흔적';

  @override
  String get catalogTitleWeierstrassElliptic => 'Weierstrass 타원함수';

  @override
  String get catalogTitleWeierstrassFunction => 'Weierstrass 함수';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Weierstrass 함수(a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Weierstrass 근';

  @override
  String get catalogTitleWildKnotPearlLimitSet => '야생 매듭 진주 극한 집합';

  @override
  String get catalogTitleWolframRule30 => 'Wolfram 규칙 30';

  @override
  String get catalogTitleXORMunchingSquares => 'XOR 잠식하는 정사각형';

  @override
  String get catalogTitleYuWangAttractor => 'Yu-Wang 끌개';

  @override
  String get catalogTitleZOrderCurveMorton => 'Z 순서 곡선(Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'Zaslavskii 사상';

  @override
  String get catalogTitleZaslavskyMap => 'Zaslavsky 사상';

  @override
  String get catalogTitleZhouChenAttractor => 'Zhou-Chen 끌개';

  @override
  String get catalogTitleZigZagJulia => '지그재그 Julia';

  @override
  String get catalogTitleZonePlateMoire => '존 플레이트 무아레';

  @override
  String get tabExplore => '탐색';

  @override
  String get gaussianWalk => '걷기';

  @override
  String get gaussianZoomIn => '확대';

  @override
  String get gaussianZoomOut => '축소';

  @override
  String get gaussianMapOnly =>
      '한정된 범위에서 정확히 계산한 지도입니다. 걷기와 연결 성분 찾기는 아직 지원하지 않습니다.';

  @override
  String gaussianDomain(int bound) {
    return '계산 범위 B=$bound: −B ≤ a,b ≤ B, 범위 밖은 미계산';
  }

  @override
  String get gaussianComputing => '소수를 정확히 계산하는 중…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '준비 완료: 정확히 판별한 소수 $_temp0';
  }

  @override
  String get gaussianError => '계산하지 못했습니다. 다시 시도하거나 범위를 줄이세요.';

  @override
  String get gaussianBound => '계산 범위의 절반 너비 B(1~128)';

  @override
  String get gaussianInvalidBound => '1부터 128까지의 정수를 입력하세요.';

  @override
  String get gaussianCoordinates => '정수 좌표 a와 b를 입력하세요.';

  @override
  String get gaussianSelect => '후보 선택';

  @override
  String get gaussianSetStart => '시작점 지정';

  @override
  String get gaussianStepLimit => '최대 이동 거리의 제곱';

  @override
  String get gaussianPlay => '반지름 늘리기 재생';

  @override
  String get gaussianPause => '반지름 늘리기 일시정지';

  @override
  String get gaussianStep => '후보로 한 걸음 이동';

  @override
  String get gaussianUndo => '한 걸음 취소';

  @override
  String get gaussianResetPath => '경로 초기화';

  @override
  String get gaussianBoundaryUnknown => ' · 경계 너머로 이어질 수 있음';

  @override
  String get gaussianBoundaryContained => ' · 경계와 맞닿은 곳 없음';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps걸음',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size개',
    );
    return '경로: $_temp0 · 연결 성분: 소수 $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps걸음',
    );
    return '시작점: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return '후보: ($a, $b) · 노름 $norm · $state';
  }

  @override
  String get gaussianPrime => '가우스 소수';

  @override
  String get gaussianComposite => '가우스 소수 아님';

  @override
  String get gaussianUncomputed => '미계산 — 범위 밖';

  @override
  String get gaussianUnavailable => '효과, 비교, 푸리에 분석은 탐색 모드에서만 사용할 수 있습니다.';

  @override
  String get gaussianAbout => '수학적 원리';

  @override
  String get gaussianMath =>
      '축 위에 있지 않은 a+bi는 a²+b²이 보통 소수일 때 가우스 소수입니다. 축 위에서는 0이 아닌 좌표의 절댓값이 소수이고 4로 나눈 나머지가 3이어야 합니다. 원점과 가역원은 제외합니다. 이 유한한 지도로는 무한 해자에 관한 정리를 증명할 수 없습니다.';

  @override
  String get quaternionBack => '가우스 소수 지도로 돌아가기';

  @override
  String get quaternionTitle => '노름이 소수인 사원수의 단면';

  @override
  String quaternionDisclosure(int slice) {
    return '정수점 (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d²이 보통 소수인 점만 표시합니다. d를 고정한 단면입니다.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return '선택한 점 ($a, $b, $c, $d) · 노름 $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps걸음',
    );
    return '이동: $_temp0 · 연결 성분 크기 $size · d=$slice인 단면만 해당 · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => '경계 너머로 이어질 수 있음';

  @override
  String get quaternionBoundaryContained => '경계 안에 포함됨';

  @override
  String quaternionStepLimit(int limit) {
    return '이동 거리 제곱의 상한: $limit';
  }

  @override
  String get quaternionStep => '한 걸음 이동';

  @override
  String get quaternionUndo => '한 걸음 취소';

  @override
  String get quaternionResetPath => '경로 초기화';

  @override
  String get quaternionCapture => 'PNG로 캡처';

  @override
  String get quaternionCaptureRequires3d => '그래프를 PNG로 캡처하려면 3D 보기로 전환하세요.';

  @override
  String get quaternionCaptured => 'd를 고정한 화면을 PNG로 캡처했습니다.';

  @override
  String get quaternionDecreaseSlice => '고정값 d 줄이기';

  @override
  String get quaternionIncreaseSlice => '고정값 d 늘리기';

  @override
  String get quaternionCoordinateList => '좌표 목록';

  @override
  String get quaternionView3d => '3D 보기';

  @override
  String get quaternionResetView => '보기 초기화';

  @override
  String get quaternionNormLegend =>
      '노름 범례: 노름이 보통 소수인 점을 표시합니다. 카메라를 회전해도 투영만 달라지고 점의 구성은 그대로입니다.';

  @override
  String get quaternionPointsSemantic =>
      '노름이 소수인 사원수 점입니다. 방향키로 회전하고 겹친 점은 좌표 목록에서 선택하세요.';

  @override
  String get quaternionListSemantic =>
      '노름이 소수인 사원수 좌표입니다. 행을 활성화하면 점을 미리 볼 수 있습니다.';

  @override
  String get tabFavorites => '즐겨찾기';

  @override
  String get tabSettings => '설정';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템 설정 따르기';

  @override
  String get settingsLanguageSaveFailed => '언어를 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get settingsPreferenceSaveFailed => '변경 사항을 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get settingsTitle => '설정';

  @override
  String get catalogTitle => '프랙탈 목록';

  @override
  String get semanticExploreCatalog => '목록 탐색';

  @override
  String get viewerBackToCatalog => '목록으로 돌아가기';

  @override
  String get viewerAddToFavorites => '즐겨찾기에 추가';

  @override
  String get viewerRemoveFromFavorites => '즐겨찾기에서 삭제';

  @override
  String get autoExploreSaveView => '현재 화면 저장';

  @override
  String get viewerAddedToFavorites => '즐겨찾기에 추가했습니다.';

  @override
  String get viewerRemovedFromFavorites => '즐겨찾기에서 삭제했습니다.';

  @override
  String get catalogFavoriteSaveFailed => '즐겨찾기 변경 사항을 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get catalogStartHere => '여기서 시작하세요';

  @override
  String get catalogRecent => '최근 항목';

  @override
  String get catalogAllDimensions => '모든 차원';

  @override
  String catalogDimensionFilterLabel(String value) {
    return '차원 필터: $value';
  }

  @override
  String get catalogDimensionFilterHint => '메뉴를 엽니다.';

  @override
  String get catalogSearchByNameFormulaOrFamily => '이름, 수식 또는 계열로 검색';

  @override
  String get catalogNameFormulaOrFamily => '이름, 수식 또는 계열';

  @override
  String get catalogSearchHint => '프랙탈 검색';

  @override
  String get catalogFavoritesEmpty =>
      '아직 즐겨찾기가 없습니다. 프랙탈의 별표를 누르면 여기에 보관할 수 있습니다.';

  @override
  String get catalogRecentEmpty => '아직 열어 본 프랙탈이 없습니다. 열어 본 프랙탈이 여기에 표시됩니다.';

  @override
  String get catalogGoToExplore => '탐색으로 이동';

  @override
  String get catalogSearchEmpty => '검색 조건에 맞는 프랙탈이 없습니다.';

  @override
  String get catalogSearchSuggestion => 'Julia 또는 Lyapunov 같은 계열 이름으로 검색해 보세요.';

  @override
  String get catalogApproximatePreview => '근사 미리보기, 품질 낮춤';

  @override
  String get catalogApproximatePreviewShort => '근사 미리보기';

  @override
  String get catalogMathDetails => '수식과 한계';

  @override
  String get actionClearSearch => '검색어 지우기';

  @override
  String get catalogClearFilters => '모두 지우기';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '검색 결과 $_temp0';
  }

  @override
  String get viewerTitle => '프랙탈 뷰어';

  @override
  String get semanticFractalCanvas => '직접 조작할 수 있는 프랙탈 캔버스';

  @override
  String get controlsTitle => '조작';

  @override
  String get presetsTitle => '프리셋';

  @override
  String get batchExportTitle => '일괄 내보내기';

  @override
  String get batchExportAllPresets => '모든 프리셋 내보내기';

  @override
  String get batchExportPreparing => '준비 중…';

  @override
  String get batchExportCancelling => '취소 중…';

  @override
  String get batchExportCancelled => '취소됨';

  @override
  String get batchExportDone => '완료';

  @override
  String batchExportPartial(int exported, int total) {
    return '총 $total개 중 $exported개 내보냄';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미지 $count장을 갤러리에 복사하지 못했습니다. 앱 폴더에만 저장했습니다.',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => '내보낼 프리셋이 없습니다.';

  @override
  String get batchExportSavedTo => '저장 위치:';

  @override
  String get batchExportContactSheet => '모아보기 이미지';

  @override
  String get batchExportCancel => '취소';

  @override
  String get actionClose => '닫기';

  @override
  String get actionDismiss => '닫기';

  @override
  String get actionCancel => '취소';

  @override
  String get actionApply => '적용';

  @override
  String get builtInPresets => '기본 제공';

  @override
  String get userPresets => '내 프리셋';

  @override
  String get loadingPresets => '프리셋 불러오는 중…';

  @override
  String get noUserPresets => '아직 저장한 프리셋이 없습니다.';

  @override
  String get presetsLoadFailed => '프리셋을 불러오지 못했습니다.';

  @override
  String get savePreset => '프리셋 저장';

  @override
  String get presetNameHint => '프리셋 이름';

  @override
  String get presetSaved => '프리셋을 저장했습니다.';

  @override
  String get presetNameRequired => '프리셋 이름을 입력하세요.';

  @override
  String presetSaveFailed(String error) {
    return '프리셋을 저장하지 못했습니다. $error';
  }

  @override
  String get sectionActions => '작업';

  @override
  String get sectionParameters => '매개변수';

  @override
  String get sectionGlow => '광채';

  @override
  String get glowEnable => '사용';

  @override
  String get glowStrength => '강도';

  @override
  String get glowSoftness => '부드러움';

  @override
  String get resetView => '보기 초기화';

  @override
  String get resetParams => '매개변수 초기화';

  @override
  String get randomize => '무작위 설정';

  @override
  String get kaleidoscopeEnable => '사용';

  @override
  String get kaleidoscopeSectors => '부채꼴 구역 수';

  @override
  String get kaleidoscopeRotation => '회전';

  @override
  String get kaleidoscopeMirror => '거울 반사';

  @override
  String get kaleidoscopeMirrorAlternate => '번갈아 반사';

  @override
  String get kaleidoscopeMirrorDouble => '이중 반사';

  @override
  String get kaleidoscopeMirrorTriple => '삼중 반사';

  @override
  String get kaleidoscopeMirrorNone => '없음';

  @override
  String get exportTitle => '내보내기';

  @override
  String get exportQuickPresets => '빠른 프리셋';

  @override
  String get exportPresetSocial => '소셜 미디어용';

  @override
  String get exportPresetHighQuality => '고화질';

  @override
  String get exportPresetWeb => '웹용';

  @override
  String get exportPresetTransparent => '투명';

  @override
  String get exportFormat => '형식';

  @override
  String get exportFormatHintPng => '손실 없이 저장하고 투명도를 지원합니다. 편집에 적합합니다.';

  @override
  String get exportFormatHintJpg => '파일이 작아 공유하기 좋습니다. 투명도는 지원하지 않습니다.';

  @override
  String get exportFormatHintWebp => '아직 WebP 인코딩을 지원하지 않아 PNG로 내보냅니다.';

  @override
  String get exportResolution => '해상도';

  @override
  String get exportWidth => '너비';

  @override
  String get exportHeight => '높이';

  @override
  String get exportQuality => '품질';

  @override
  String get exportAdvancedOptions => '고급 옵션';

  @override
  String get exportTransparentBg => '투명 배경';

  @override
  String get exportTransparentBgHint => '다른 이미지에 겹칠 수 있도록 배경 제거';

  @override
  String get exportEmbedMetadata => '메타데이터 삽입';

  @override
  String get exportEmbedMetadataHint => '이미지 파일에 프랙탈 매개변수 포함';

  @override
  String get exportWatermark => '워터마크';

  @override
  String get exportWatermarkHint => '모서리에 작은 @FractalForge 태그 추가';

  @override
  String get exportQuoteOverlay => '인용문 겹치기';

  @override
  String get exportQuoteOverlayHint =>
      '내보낼 때 글자에 해당하는 각 픽셀의 색을 프랙탈의 반전색으로 바꿉니다.';

  @override
  String get exportQuoteOverlayPlaceholder => '가운데에 넣을 인용문 입력';

  @override
  String get textOverlayTitle => '글자 겹치기';

  @override
  String get textOverlaySubtitle => '렌더링한 이미지 위에 짧은 설명을 추가하세요.';

  @override
  String get tooltipTextOverlayOn => '글자 겹치기가 켜져 있습니다. 길게 눌러 편집하세요.';

  @override
  String get tooltipTextOverlayOff => '글자 겹치기가 꺼져 있습니다. 눌러서 글자를 추가하세요.';

  @override
  String get exportScreenResolution => '화면 크기';

  @override
  String get exportSummary => '내보내기 요약';

  @override
  String get exportNow => '지금 내보내기';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => '투명 PNG';

  @override
  String exportFailed(String error) {
    return '내보내지 못했습니다. $error';
  }

  @override
  String get exportSaved => '내보낸 파일을 저장했습니다.';

  @override
  String get exportSavedAppFolderOnly => '앱 폴더에만 저장했습니다.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      '앱 폴더에만 저장했습니다. 공유 화면이 열리지 않았습니다.';

  @override
  String get exporting => '내보내는 중…';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionOpenSettings => '설정 열기';

  @override
  String get share => '공유';

  @override
  String get loadingShaders => '셰이더 불러오는 중…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia => 'Fibonacci 소수 차수 Julia';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), c는 고정, 초깃값은 (z,w) = (p,p)입니다. C²에는 실수 좌표가 네 개 있으며, 이 2D 초기 단면은 불변이 아닙니다. k번 갱신한 뒤 첫 번째 좌표의 차수는 F(k+2)입니다. 금색: 차수가 소수일 때 탈출(k=1: 2; k=2: 3; k=3: 5; k=5: 13). 파란색: 그 밖의 단계에서 탈출. 어두운 색: N번 이내에 탈출하지 않았으나 유계임이 증명된 것은 아닙니다. 자홍색: 수치적으로 판정할 수 없으며 항상 불투명합니다. 두 절댓값 모두 R=max(2+|c|, bailout)을 넘어야 하며 부동소수점 비교는 증명이 아닙니다. 첨자가 소수인 것만으로는 충분하지 않습니다. F19 = 4181 = 37 × 113입니다. 소수 강조는 항상 켜져 있으며 이 고정된 불연속 색 띠에는 2차 평활화를 적용하지 않습니다.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      '투명한 Fibonacci PNG를 만들려면 정상 작동하는 GPU 렌더러가 필요합니다. CPU는 RGB만 출력합니다. 불투명하게 내보내거나 GPU로 전환하세요.';

  @override
  String get moduleBurningShip => 'Burning Ship';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => '수의 벽';

  @override
  String get numberWallSource => '수열';

  @override
  String get numberWallPrime => '소수인 법';

  @override
  String get numberWallColumns => '열 수';

  @override
  String get numberWallRows => '행 수';

  @override
  String get numberWallOrigin => '시작 열';

  @override
  String get numberWallColorMode => '셀 색상 지정';

  @override
  String get numberWallWindows => '이진 창';

  @override
  String get numberWallPrimeHint => '십진 숫자를 입력한 뒤 적용을 눌러 소수인지 확인하세요.';

  @override
  String get numberWallApplyPrime => '확인된 소수 적용';

  @override
  String get numberWallCheckingPrime => '소수 여부를 정확히 판별하는 중…';

  @override
  String get numberWallPrimeApplied => '확인된 소수를 적용했습니다.';

  @override
  String get numberWallPrimeUnverified => '확인하지 못해 이전 값을 유지했습니다.';

  @override
  String get numberWallPrimeInvalid => '올바른 소수가 아니어서 이전 값을 유지했습니다.';

  @override
  String get numberWallVerifying => '법 확인 중…';

  @override
  String get numberWallComputing => '유한체 위에서 수의 벽을 정확히 계산하는 중…';

  @override
  String get numberWallVerificationFailed => '수의 벽 설정을 확인하지 못했습니다.';

  @override
  String get numberWallRetainedUnverified =>
      '법을 확인하지 못해 이전에 정확히 계산한 벽을 유지했습니다.';

  @override
  String get numberWallRetainedInvalid =>
      '법이 올바른 소수가 아니어서 이전에 정확히 계산한 벽을 유지했습니다.';

  @override
  String get numberWallRetainedOrigin => '시작 열의 값이 너무 작아 이전 벽을 유지했습니다.';

  @override
  String get numberWallCancelled => '확인을 취소하여 이전 벽을 유지했습니다.';

  @override
  String get numberWallContinue => '계속 확인';

  @override
  String get numberWallExactCanvas => '정확한 정수 데이터 · 캔버스 표시';

  @override
  String get numberWallExactSampler => '정확한 정수 데이터 · GPU 표시';

  @override
  String get numberWallGpuUnavailable =>
      'GPU 표시를 사용할 수 없습니다. 자동 또는 CPU를 선택하세요.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return '셀 m=$row, n=$column, p=$prime, 나머지=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'p로 나누어떨어짐';

  @override
  String get numberWallNonzero => 'p로 나누어떨어지지 않음';

  @override
  String get numberWallForeground => '0이 아닌 값의 색상';

  @override
  String get numberWallZero => '0의 색상';

  @override
  String get numberWallBackground => '배경색';

  @override
  String get numberWallGrid => '격자선';

  @override
  String get numberWallRandomizeModulus => '법 무작위 선택(확인된 추천값만 사용)';

  @override
  String get numberWallSeed => '난수 시드';

  @override
  String get numberWallUndo => '무작위 설정 취소';

  @override
  String get numberWallReplay => '같은 시드로 다시 실행';

  @override
  String get numberWallColorHex => 'RGB 16진수(RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      '정확히 계산한 정적인 벽입니다. 애니메이션, 반복 재생기, 시각 효과는 사용할 수 없습니다.';

  @override
  String get numberWallResidues => '나머지';

  @override
  String get numberWallSignedPagoda => '부호 있는 Pagoda';

  @override
  String get numberWallRook => 'Rook';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => '제곱수';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => '고배율 확대';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => '만화경';

  @override
  String get paramIterations => '반복 횟수';

  @override
  String get moduleFeedbackLoop => '피드백 루프';

  @override
  String get feedbackRotation => '프레임당 회전각(°)';

  @override
  String get feedbackScale => '프레임당 배율';

  @override
  String get feedbackOffsetX => '가로 이동(너비 대비 비율)';

  @override
  String get feedbackOffsetY => '세로 이동(높이 대비 비율)';

  @override
  String get feedbackHue => '프레임당 색조 변화(°)';

  @override
  String get feedbackDecay => '프레임당 감쇠';

  @override
  String get feedbackSeed => '시작 모양';

  @override
  String get feedbackDot => '점';

  @override
  String get feedbackRing => '고리';

  @override
  String get feedbackLine => '선';

  @override
  String get feedbackTunnel => '터널';

  @override
  String get feedbackBloom => '빛 번짐';

  @override
  String get feedbackStep => '한 프레임 진행';

  @override
  String get feedbackReset => '피드백 초기화';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '프레임 $countString';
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

    return '회전 $rotationString°, 배율 $scaleString, 감쇠 $decayString, 가로 이동 $offsetXString, 세로 이동 $offsetYString, 색조 변화 $hueString°, 시작 모양 $seed';
  }

  @override
  String get feedbackReducedMotion =>
      '동작 줄이기가 켜져 있습니다. 한 프레임 진행을 눌러 다음 프레임으로 이동하세요.';

  @override
  String get feedbackRenderFailed =>
      '피드백 프레임을 그리지 못했습니다. 피드백을 초기화한 뒤 한 프레임 진행을 누르세요.';

  @override
  String get langtonAntRule => '회전 규칙(L/R)';

  @override
  String get langtonAntInvalidRule => 'L과 R만 사용해 2~20자를 입력하세요.';

  @override
  String get langtonAntComputing => '개미 격자 계산 중…';

  @override
  String langtonAntBoundary(int steps) {
    return '$steps단계에서 멈췄습니다. 격자 경계에 도달했습니다.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return '현재 단계: $steps';
  }

  @override
  String get paramSteps => '단계 수';

  @override
  String get paramBailout => '탈출 기준값';

  @override
  String get paramPower => '지수';

  @override
  String get paramColorScheme => '색상 구성';

  @override
  String get paramFractalType => '프랙탈 유형';

  @override
  String get paramJuliaCReal => 'Julia C(실수부)';

  @override
  String get paramJuliaCImag => 'Julia C(허수부)';

  @override
  String get paramPhoenixCReal => 'Phoenix C(실수부)';

  @override
  String get paramPhoenixCImag => 'Phoenix C(허수부)';

  @override
  String get paramPhoenixP => 'Phoenix P(기억값)';

  @override
  String get paramOpacity => '불투명도';

  @override
  String get paramLockOverlay => '오버레이 잠금';

  @override
  String get paramTransparentBg => '투명 배경';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => '조각풍';

  @override
  String get colorFire => '불꽃';

  @override
  String get colorOcean => '바다';

  @override
  String get colorPsychedelic => '환상적인 색채';

  @override
  String get colorGrayscale => '회색조';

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
  String get tooltipOpenControls => '조작';

  @override
  String get tooltipOpenPresets => '프리셋';

  @override
  String get tooltipExport => '내보내기';

  @override
  String get viewerActionsMenu => '뷰어 작업';

  @override
  String get tooltipWallpaper => '배경화면으로 설정';

  @override
  String get tooltipResetViewWithParams => '보기 초기화. 길게 누르면 매개변수를 초기화합니다.';

  @override
  String get tooltipIncreaseIterationsWithDecrease => '반복 횟수 늘리기. 길게 누르면 줄입니다.';

  @override
  String get tooltipColorSchemeWithPalette => '색상 구성. 길게 누르면 팔레트를 엽니다.';

  @override
  String get tooltipRandomizeParamsWithControls =>
      '매개변수 무작위 설정. 길게 누르면 조작 패널을 엽니다.';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      '팔레트 무작위 설정. 길게 누르면 팔레트 설정을 엽니다.';

  @override
  String get tooltipQuickSaveWithOptions => '이미지 저장. 길게 누르면 저장 및 공유 옵션을 엽니다.';

  @override
  String get tooltipKaleidoscopeOn => '만화경 켜짐';

  @override
  String get tooltipKaleidoscopeOff => '만화경 꺼짐';

  @override
  String get tooltipCameraLooper => '카메라 반복 재생기';

  @override
  String get tooltipPlayLooper => '카메라 경로 반복 재생';

  @override
  String get tooltipPauseLooper => '카메라 반복 재생 일시정지';

  @override
  String get tooltipFourierOn => '푸리에 보기 켜짐';

  @override
  String get tooltipFourierOff => '푸리에 보기 꺼짐';

  @override
  String get fourierOptionsDescription => '현재 프랙탈을 공간 영역과 주파수 영역에서 살펴보세요.';

  @override
  String get fourierSettingsTitle => '푸리에 보기';

  @override
  String get fourierDisplay => '표시';

  @override
  String get fourierSplit => '분할';

  @override
  String get fourierSpectrum => '스펙트럼';

  @override
  String get fourierResolution => '해상도';

  @override
  String get fourierResolutionAuto => '자동';

  @override
  String get fourierWindowHann => '렌더링한 이미지에 Hann 창 적용';

  @override
  String get fourierRemoveDc => '평균값(DC) 제거';

  @override
  String get fourierOpenLab => '프랙탈 불확실성 실험실 열기';

  @override
  String get fourierSpatialUnitsNote => '공간 주파수의 단위는 헤르츠가 아니라 화면당 주기 수입니다.';

  @override
  String get fourierFiniteDisclaimer => '유한한 수치 실험이며 수학적 증명이 아닙니다.';

  @override
  String get fourierRequiresApp => '푸리에 분석은 앱을 설치해야 사용할 수 있습니다.';

  @override
  String get fourierUnavailable => '푸리에 분석을 시작하지 못했습니다.';

  @override
  String get fourierUpdatingSpectrum => '스펙트럼 갱신 중…';

  @override
  String get fourierFrameUnavailable => '이 프레임의 스펙트럼을 볼 수 없습니다.';

  @override
  String get fourierFrameUnavailableRetained =>
      '현재 프레임의 스펙트럼을 볼 수 없어 마지막으로 얻은 결과를 표시합니다.';

  @override
  String get fourierSpectrumSemantic => '푸리에 스펙트럼';

  @override
  String get fourierLowPower => '저주파 전력';

  @override
  String get fourierMidPower => '중주파 전력';

  @override
  String get fourierHighPower => '고주파 전력';

  @override
  String get fourierDominantVariation => '푸리에 에너지가 가장 강한 축';

  @override
  String get fourierNoStrongDirectionalAxis => '뚜렷한 방향축이 감지되지 않았습니다.';

  @override
  String get fourierOrientationHorizontal => '수평';

  @override
  String get fourierOrientationVertical => '수직';

  @override
  String get fourierOrientationDiagonal => '대각선';

  @override
  String get fourierDegrees => '도';

  @override
  String get fourierAt => '각도';

  @override
  String get fourierPercent => '퍼센트';

  @override
  String get fourierEntropy => '스펙트럼 엔트로피';

  @override
  String get fourierFlatness => '스펙트럼 평탄도';

  @override
  String get fourierAnisotropy => '이방성';

  @override
  String get fourierFlux => '스펙트럼 변화량';

  @override
  String get fourierViewportAnalysis => '현재 화면의 기본 장에 대한 유한 수치 분석입니다.';

  @override
  String get fourierBaseFieldNote =>
      '화면에 보이는 렌더러가 실제로 사용한 기본 장을 재현해 분석합니다. 유체, 형태 변환, 축하 효과, 인터페이스 오버레이는 제외합니다.';

  @override
  String get compareDivider => '비교 구분선';

  @override
  String get fourierSpatialPane => '렌더링한 공간 영역의 기본 장';

  @override
  String get fourierSpectrumPane => '표본화한 푸리에 변환의 크기';

  @override
  String get uncertaintyLabTitle => '프랙탈 불확실성 실험실';

  @override
  String get uncertaintyLabIntro =>
      '선택한 공간 마스크와 푸리에 마스크에 유한 신호가 동시에 얼마나 집중될 수 있는지 추정합니다. 스펙트럼 좌표는 유한 격자의 주파수이며 가청 주파수(헤르츠)가 아닙니다.';

  @override
  String get uncertaintyExperiment => '실험';

  @override
  String get uncertaintyProductDust => '가운데 3분의 1을 제거한 곱집합 먼지';

  @override
  String get uncertaintySierpinski => 'Sierpiński 카펫';

  @override
  String get uncertaintyOrthogonalLines => '직교하는 두 직선';

  @override
  String get uncertaintyLineObstruction => '알려진 직교선 장애 요인';

  @override
  String get uncertaintyLineObstructionExplanation =>
      '공을 기준으로 한 다공성만으로는 주파수 공간에 곧게 뻗은 통로가 없다고 할 수 없습니다. Cohen의 고차원 정리는 관련된 모든 척도에서 물리 공간의 공 다공성과 주파수 공간의 직선 다공성을 가정합니다.';

  @override
  String get uncertaintyRecursionDepth => '재귀 깊이';

  @override
  String get uncertaintyBaseGrid => '3진 격자';

  @override
  String get uncertaintySpatialMask => '공간 마스크 X';

  @override
  String get uncertaintyFourierMask => '푸리에 마스크 Y';

  @override
  String get uncertaintyOccupiedCells => '점유된 셀 수';

  @override
  String get uncertaintyTotalCells => '전체 셀 수';

  @override
  String get uncertaintyEstimating => '추정 중…';

  @override
  String get uncertaintyRun => '유한 실험 실행';

  @override
  String get uncertaintyUnavailable => '실험을 사용할 수 없습니다.';

  @override
  String get uncertaintyEstimatedNorm => '제한된 푸리에 변환의 노름 추정치';

  @override
  String get uncertaintyRetainedEnergy => '최대 잔류 에너지 추정치';

  @override
  String get uncertaintyWorstLeakage => '최소 누출량 추정치';

  @override
  String get uncertaintyHilbertSchmidt => 'Hilbert–Schmidt 상계';

  @override
  String get uncertaintyConvergenceResidual => '수렴 잔차';

  @override
  String get uncertaintyAfterIterations => '반복 후';

  @override
  String get uncertaintyConverged => '수렴함';

  @override
  String get uncertaintyNotConverged => '수렴하지 않음';

  @override
  String get uncertaintyFiniteEstimate => '유한 실험에 따른 추정치입니다.';

  @override
  String get shareToSocialTargets => 'X / Reddit에 공유';

  @override
  String get tooltipShareImage => '이미지 공유';

  @override
  String get wallpaperTitle => '배경화면';

  @override
  String get wallpaperAndroidNote => '기기의 기본 해상도로 내보낸 뒤 배경화면으로 설정합니다.';

  @override
  String get wallpaperIosNote =>
      'iOS에서는 앱이 배경화면을 직접 설정할 수 없습니다. 사진 앱에 이미지를 저장하면 거기서 배경화면으로 설정할 수 있습니다.';

  @override
  String get wallpaperTarget => '적용할 화면';

  @override
  String get wallpaperTargetHome => '홈 화면';

  @override
  String get wallpaperTargetLock => '잠금 화면';

  @override
  String get wallpaperTargetBoth => '둘 다';

  @override
  String get wallpaperPresets => '프리셋';

  @override
  String get wallpaperPresetPlain => '기본형';

  @override
  String get wallpaperPresetHome => '홈 화면에 최적화';

  @override
  String get wallpaperPresetLock => '잠금 화면에 최적화';

  @override
  String get wallpaperSaveCopy => '사본 저장';

  @override
  String get wallpaperSaveCopySubtitle => '갤러리에도 사본을 저장합니다.';

  @override
  String get wallpaperApply => '적용';

  @override
  String get wallpaperApplied => '배경화면이 준비되었습니다.';

  @override
  String get wallpaperSavedToPhotos => '사진 앱에 저장했습니다.';

  @override
  String get wallpaperFailed => '배경화면을 적용하지 못했습니다.';

  @override
  String get wallpaperAppliedCopyFailed => '배경화면은 준비됐지만 사본을 저장하지 못했습니다.';

  @override
  String get wallpaperCopySavedAppFolderOnly => '사본은 앱 폴더에만 저장했습니다.';

  @override
  String wallpaperFailedWithError(String error) {
    return '배경화면을 적용하지 못했습니다. $error';
  }

  @override
  String get presetDefault => '기본값';

  @override
  String get presetClassic => '기본형';

  @override
  String get presetSoftGlow => '은은한 광채';

  @override
  String get presetPsychedelic => '환상적인 색채';

  @override
  String get presetDeepBloom => '짙은 빛 번짐';

  @override
  String get tooltipExpand => '펼치기';

  @override
  String get tooltipCollapse => '접기';

  @override
  String get tooltipPreviousParameter => '이전 매개변수';

  @override
  String get tooltipNextParameter => '다음 매개변수';

  @override
  String get errorOverlayNotReady => '오버레이가 준비되지 않았습니다.';

  @override
  String get errorCameraNotReady => '카메라가 준비되지 않았습니다.';

  @override
  String get shaderLoadFailed => '셰이더를 불러오지 못했습니다.';

  @override
  String get contextMenuResetView => '보기 초기화';

  @override
  String get contextMenuOpenControls => '조작 패널 열기';

  @override
  String get contextMenuOpenPresets => '프리셋 열기';

  @override
  String get contextMenuRandomize => '무작위 설정';

  @override
  String get contextMenuExport => '내보내기';

  @override
  String get gestureDoubleTapReset => '보기를 초기화했습니다.';

  @override
  String get exportActionSaveImage => '이미지 저장';

  @override
  String get exportActionSaveAndShare => '저장 및 공유';

  @override
  String get exportSaveLocationHint =>
      'Pictures/FractalForge에 저장합니다. 저장소 권한을 요청하지 않습니다.';

  @override
  String exportSaveFolderHint(String path) {
    return '저장 위치: $path';
  }

  @override
  String get exportChooseFolderHint => '저장할 때 폴더를 선택하거나 확인하세요.';

  @override
  String get exportFormatFallbackPng => 'PNG로 대체';

  @override
  String get exportSavedShareFailed =>
      '내보낸 파일은 저장했지만 공유 화면이 열리지 않았습니다. 사진 앱에서 저장한 이미지를 공유해 보세요.';

  @override
  String get accessibilityTitle => '접근성';

  @override
  String get accessibilityHighContrast => '고대비';

  @override
  String get accessibilityHighContrastHint => '대비가 가장 높은 밝은 색상 사용';

  @override
  String get accessibilityReducedMotion => '동작 줄이기';

  @override
  String get accessibilityReducedMotionHint => '애니메이션과 전환 효과 최소화';

  @override
  String get accessibilityLargeTargets => '터치 영역 확대';

  @override
  String get accessibilityLargeTargetsHint => '조작할 수 있는 요소의 크기 키우기';

  @override
  String get accessibilityZoomButtons => '확대·축소 버튼';

  @override
  String get accessibilityZoomButtonsHint => '프랙탈 뷰어에 확대 및 축소 버튼 표시';

  @override
  String get accessibilityZoomSizeComparison => '확대 배율에 따른 크기 비교';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      '처음 화면의 너비를 1미터로 가정하고 2D 화면을 익숙한 물체의 크기와 비교합니다.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return '확대 배율은 약 10의 $exponent제곱 배입니다.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': '1미터',
      'tenCentimetres': '자에서 10센티미터의 길이',
      'centimetre': '자에서 1센티미터의 길이',
      'millimetre': '자의 밀리미터 눈금 사이 간격',
      'hair': '머리카락 한 올의 굵기',
      'redBloodCell': '적혈구 하나의 너비',
      'bacterium': '세균 하나의 너비',
      'influenzaVirus': '독감 바이러스 하나의 너비',
      'antibody': '항체 하나의 너비',
      'glucoseMolecule': '포도당 분자 하나의 너비',
      'hydrogenAtom': '수소 원자 하나의 너비',
      'tenthOfAtom': '수소 원자 너비의 10분의 1',
      'other': '수소 원자 너비의 100분의 1',
    });
    return '처음 화면의 너비가 1미터라면 현재 화면의 너비는 대략 $_temp0 정도입니다.';
  }

  @override
  String get accessibilityScreenReaderActive => '화면 읽기 기능이 켜져 있습니다.';

  @override
  String get accessibilitySystemReducedMotion => '시스템에서 동작 줄이기가 켜져 있습니다.';

  @override
  String get accessibilitySystemHighContrast => '시스템에서 고대비가 켜져 있습니다.';

  @override
  String get soundEffectsTitle => '효과음';

  @override
  String get soundEffectsEnabled => '조작 소리';

  @override
  String get soundEffectsEnabledHint => '버튼을 누르거나 화면이 전환될 때 작은 소리 재생';

  @override
  String get soundEffectsVolume => '음량';

  @override
  String get semanticFractalViewer =>
      '직접 조작할 수 있는 프랙탈 뷰어입니다. 두 손가락을 벌리거나 오므려 확대·축소하고 드래그하여 이동하세요.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return '$name 프랙탈, $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return '여기서 시작하세요 섹션의 $name 프랙탈, $dimension';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return '$label 슬라이더. 현재 값: $value. 최솟값: $min, 최댓값: $max';
  }

  @override
  String get semanticNavExplore => '탐색 탭. 프랙탈 목록을 둘러보세요.';

  @override
  String get semanticBackButton => '이전 화면으로 돌아가기';

  @override
  String get semanticCloseButton => '이 대화상자 닫기';

  @override
  String get semanticSearchField => '이름으로 프랙탈 검색';

  @override
  String get semanticExportButton => '현재 프랙탈을 이미지로 내보내기';

  @override
  String get semanticControlsButton => '프랙탈 매개변수 조작 패널 열기';

  @override
  String get semanticPresetsButton => '저장한 프리셋 열기';

  @override
  String get semanticRandomizeButton => '모든 프랙탈 매개변수 무작위 설정';

  @override
  String get semanticResetViewButton => '보기 위치를 기본값으로 초기화';

  @override
  String get semanticResetParamsButton => '모든 매개변수를 기본값으로 초기화';

  @override
  String semanticZoomLevel(Object percent) {
    return '확대 배율: $percent퍼센트';
  }

  @override
  String get semanticLoadingShaders => '프랙탈 셰이더를 불러오는 중입니다. 잠시 기다려 주세요.';

  @override
  String semanticExportProgress(Object percent) {
    return '이미지 내보내는 중, $percent퍼센트 완료';
  }

  @override
  String announceFractalLoaded(Object name) {
    return '$name 프랙탈을 불러왔습니다.';
  }

  @override
  String announcePresetApplied(Object name) {
    return '프리셋 적용 완료: $name';
  }

  @override
  String get announceExportComplete => '내보내기가 완료되었습니다.';

  @override
  String get announceViewReset => '보기를 기본값으로 초기화했습니다.';

  @override
  String get announceParamsRandomized => '매개변수를 무작위로 설정했습니다.';

  @override
  String get semanticSplashScreen => 'Fractal Forge 시작 화면';

  @override
  String get splashTagline => '끝없이 펼쳐지는 수학 무늬를 탐험하세요';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return '시작 안내 진행 상황, 총 $total단계 중 $step단계';
  }

  @override
  String get tooltipExitFullscreen => '전체 화면 종료';

  @override
  String get announceEnteredFullscreen => '전체 화면으로 전환했습니다.';

  @override
  String get announceExitedFullscreen => '전체 화면을 종료했습니다.';

  @override
  String get shareViewLinkTitle => '보기 링크 공유';

  @override
  String get shareViewLinkDescription =>
      '다른 사람이 열어서 직접 탐색할 수 있는 화면을 보내세요. 이미지를 공유하려면 이미지 내보내기를 사용하세요.';

  @override
  String get shareViewLinkCopy => '링크 복사';

  @override
  String get shareViewLinkShare => '링크 공유';

  @override
  String shareViewLinkFailed(String action, String error) {
    return '$action 실패: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => '미리보기를 사용할 수 없습니다.';

  @override
  String get shareFullLinkShow => '전체 링크 표시';

  @override
  String get shareFullLinkHide => '전체 링크 숨기기';

  @override
  String get shareTitle => '프랙탈 공유';

  @override
  String shareSubtitle(Object fractalName) {
    return '제가 만든 $fractalName 프랙탈을 보세요!';
  }

  @override
  String get tooltipShare => '공유';

  @override
  String get shareExportTitle => '공유 및 내보내기';

  @override
  String get shareLinkAction => '보기 링크 복사';

  @override
  String get actionCopy => '복사';

  @override
  String get actionShare => '공유';

  @override
  String get linkCopied => '링크를 클립보드에 복사했습니다.';

  @override
  String shareMessage(Object fractalName, Object link) {
    return '이 $fractalName 프랙탈을 보세요! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return '$fractalName 프랙탈 - Flutter Fractals';
  }

  @override
  String get videoExportTitle => '동영상 내보내기';

  @override
  String get videoPresetQuickGif => '빠른 GIF';

  @override
  String get videoPresetSocial => '소셜 미디어용';

  @override
  String get videoPresetHighQuality => '고화질';

  @override
  String get videoPresetLoop => '반복 GIF';

  @override
  String get videoTabAnimation => '애니메이션';

  @override
  String get videoTabQuality => '품질';

  @override
  String get videoTabAdvanced => '고급';

  @override
  String get videoAnimationType => '애니메이션 유형';

  @override
  String get videoDuration => '재생 시간';

  @override
  String get videoFrames => '프레임';

  @override
  String get videoZoomFactor => '확대 배수';

  @override
  String get videoEasing => '속도 곡선';

  @override
  String get videoParameterSweep => '매개변수 범위 탐색';

  @override
  String get videoSelectParameter => '매개변수 선택';

  @override
  String get videoSweepStart => '시작 값';

  @override
  String get videoSweepEnd => '끝 값';

  @override
  String get videoPingPong => '왕복 재생';

  @override
  String get videoPingPongHint => '시작 값까지 거꾸로 재생';

  @override
  String get videoFormat => '형식';

  @override
  String get videoResolution => '해상도';

  @override
  String get videoFrameRate => '프레임 속도';

  @override
  String get videoQualityPreset => '품질';

  @override
  String get videoLoop => '반복';

  @override
  String get videoLoopHint => '애니메이션 계속 반복';

  @override
  String get videoWatermark => '워터마크 추가';

  @override
  String get videoWatermarkHint => '‘Flutter Fractals’ 브랜드 표시 추가';

  @override
  String get videoEstimatedOutput => '예상 결과';

  @override
  String get videoTotalFrames => '전체 프레임 수';

  @override
  String get videoEstimatedSize => '예상 파일 크기';

  @override
  String get videoExportNow => '동영상 내보내기';

  @override
  String get videoExporting => '동영상 내보내는 중…';

  @override
  String videoExportProgress(Object current, Object total) {
    return '총 $total프레임 중 $current번째 렌더링 중';
  }

  @override
  String get videoExportComplete => '동영상을 내보냈습니다.';

  @override
  String videoExportFailed(String error) {
    return '동영상을 내보내지 못했습니다. $error';
  }

  @override
  String get tooltipExportVideo => '동영상 내보내기';

  @override
  String get tooltipOpenHistory => '기록';

  @override
  String get autoPilotAlignmentLabel =>
      '자동 탐색을 잠시 멈췄습니다. 확대할 지점을 중앙 십자선에 맞추세요.';

  @override
  String get autoExploreTitle => '자동 탐색';

  @override
  String get autoExploreSubtitle => '흥미로운 영역을 자동으로 찾습니다.';

  @override
  String get autoExplorePausedUserCorrection => '화면을 조정하는 동안 자동 탐색을 잠시 멈췄습니다.';

  @override
  String get autoExploreZoomOnlyDescription =>
      '2D 프랙탈에서는 자동으로 세밀한 부분을 향해 이동합니다. 3D에서는 확대만 합니다.';

  @override
  String get autoExploreMiniCopyTitle => '작은 복제본으로 확대';

  @override
  String get autoExploreMiniCopyUnavailable =>
      '작은 복제본으로 확대할 경로를 찾지 못했습니다. 축소한 뒤 다시 시도하거나 작은 복제본으로 확대를 끄세요.';

  @override
  String get autoExploreContinueTitle => '다음 프랙탈로 이동';

  @override
  String get autoExploreContinueSubtitle => '확대를 마칠 때마다 무작위로 고른 프랙탈을 탐색합니다.';

  @override
  String get autoExploreTourLength => '여정 길이';

  @override
  String get autoExploreEndlessTour => '무제한';

  @override
  String get autoExploreTourFinished => '여정 완료';

  @override
  String get autoExploreContinueTour => '계속';

  @override
  String get actionResume => '재개';

  @override
  String get tooltipStartExplore => '자동 탐색 시작';

  @override
  String get tooltipPauseExplore => '자동 탐색 일시정지';

  @override
  String get statusIdle => '탐색 준비 완료';

  @override
  String get statusPaused => '일시정지됨';

  @override
  String get statusExploring => '탐색 중…';

  @override
  String get speedLabel => '속도';

  @override
  String get speedSlow => '느리게';

  @override
  String get speedFast => '빠르게';

  @override
  String get actionPlay => '재생';

  @override
  String get actionPause => '일시정지';

  @override
  String get actionStop => '중지';

  @override
  String get historyTitle => '기록';

  @override
  String historyPosition(Object current, Object total) {
    return '총 $total개 중 $current번째';
  }

  @override
  String get historyGoBack => '뒤로';

  @override
  String get historyGoForward => '앞으로';

  @override
  String get historyTabHistory => '기록';

  @override
  String get historyTabFavorites => '즐겨찾기';

  @override
  String get historyEmptyTitle => '아직 기록이 없습니다.';

  @override
  String get historyEmptySubtitle => '프랙탈을 탐색하면 기록이 쌓입니다.';

  @override
  String get favoritesEmptyTitle => '아직 즐겨찾기가 없습니다.';

  @override
  String get favoritesEmptySubtitle => '마음에 드는 화면을 저장하면 빠르게 다시 열 수 있습니다.';

  @override
  String get saveFavoriteTitle => '즐겨찾기 저장';

  @override
  String get favoritePlaceholder => '현재 화면의 이름을 입력하세요.';

  @override
  String get buttonCancel => '취소';

  @override
  String get buttonSave => '저장';

  @override
  String get renameFavoriteTitle => '즐겨찾기 이름 변경';

  @override
  String get deleteFavoriteTitle => '즐겨찾기 삭제';

  @override
  String deleteFavoriteMessage(Object name) {
    return '‘$name’ 항목을 삭제할까요? 삭제하면 되돌릴 수 없습니다.';
  }

  @override
  String get buttonDelete => '삭제';

  @override
  String get alreadyFavorite => '이미 저장됨';

  @override
  String get saveAsFavorite => '즐겨찾기에 저장';

  @override
  String get disable3dMessage =>
      '이 기기에서는 3D 프랙탈이 비활성화되어 있습니다.\n(Mandelbulb 셰이더를 불러오다가 멈춥니다.)';

  @override
  String get deepZoomCpuFallback => '고배율 확대 — 누르면 CPU 정밀 계산 사용';

  @override
  String get rendererAuto => '렌더러 설정: 자동';

  @override
  String get rendererCpu => '렌더러 설정: CPU만';

  @override
  String get rendererGpu => '렌더러 설정: GPU만(디버그)';

  @override
  String get tooltipGpuDebug => 'GPU 디버그 보고서';

  @override
  String get tooltipRandomFractal => '무작위 프랙탈';

  @override
  String get deletePresetTitle => '프리셋 삭제';

  @override
  String deletePresetMessage(Object name) {
    return '‘$name’ 프리셋을 삭제할까요? 삭제하면 되돌릴 수 없습니다.';
  }

  @override
  String get presetDeleted => '프리셋을 삭제했습니다.';

  @override
  String get presetDeleteFailed => '프리셋을 삭제하지 못했습니다.';

  @override
  String get renamePresetTitle => '프리셋 이름 변경';

  @override
  String get renamePresetHint => '새 프리셋 이름';

  @override
  String get presetRenamed => '프리셋 이름을 변경했습니다.';

  @override
  String get presetRenameFailed => '프리셋 이름을 변경하지 못했습니다.';

  @override
  String get tooltipDeletePreset => '프리셋 삭제';

  @override
  String get tooltipRenamePreset => '프리셋 이름 변경';

  @override
  String get quickActionSaveLocation => '저장 위치';

  @override
  String get quickActionOpenPresets => '프리셋 열기';

  @override
  String get quickActionRandomFractal => '무작위 프랙탈';

  @override
  String get quickActionBackInHistory => '보기 기록에서 뒤로 이동';

  @override
  String get quickActionForwardInHistory => '보기 기록에서 앞으로 이동';

  @override
  String get quickActionRendererMode => '렌더러 모드';

  @override
  String get quickActionViewLogs => '로그 보기';

  @override
  String get quickActionGpuDebugReport => 'GPU 디버그 보고서';

  @override
  String get debugReportOpenShaderLab => '셰이더 실험실 열기';

  @override
  String get debugReportCopyJson => 'JSON 복사';

  @override
  String get rendererBackendTitle => '렌더링 방식';

  @override
  String get rendererBackendSubtitle => '프랙탈을 그리는 방식을 선택하세요. 자동을 권장합니다.';

  @override
  String get rendererBackendAuto => '자동';

  @override
  String get rendererBackendAutoSubtitle => 'GPU가 정상일 때 사용하고 필요하면 CPU로 전환합니다.';

  @override
  String get rendererBackendCpuOnly => 'CPU만(안정적)';

  @override
  String get rendererBackendCpuOnlySubtitle => '항상 안정적인 CPU 렌더러를 사용합니다.';

  @override
  String get rendererBackendGpuOnly => 'GPU만(디버그)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      '항상 GPU 렌더링을 시도합니다. 일부 기기에서는 화면이 검게 나오거나 잘못 표시될 수 있습니다.';

  @override
  String get cpuFallbackTryGpu => 'GPU 시도';

  @override
  String get cpuFallbackReport => '문제 신고';

  @override
  String get cpuFallbackBannerMessage => 'GPU 출력이 검게 나타나 CPU로 전환했습니다.';

  @override
  String get looperTitle => '카메라 반복 재생기';

  @override
  String get looperKeyframeLoop => 'A/B 반복';

  @override
  String get looperSeamlessZoom => '끊김 없는 확대';

  @override
  String get looperSuggestMiniCopy => '작은 복제본을 B로 사용';

  @override
  String get looperMiniCopyUnavailable =>
      '더 깊은 곳에서 작은 복제본을 찾지 못했습니다. B를 직접 지정하거나 A의 시야를 넓혀 보세요.';

  @override
  String get looperSeamlessDeeperB => '더 확대한 뒤 B를 다시 지정하세요.';

  @override
  String get looperSeamlessUnsupported =>
      '끊김 없는 확대에는 셰이더 기반 2D 화면이 필요합니다. 이 화면에서는 A/B 반복을 사용하세요.';

  @override
  String get looperCrossfade => '연결부 교차 전환';

  @override
  String get looperCloseMatch => '거의 일치';

  @override
  String get looperPartialMatch => '부분 일치';

  @override
  String get looperPoorMatch => '일치도 낮음';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. 평균 회색조 차이: 255 중 $differenceString.';
  }

  @override
  String get looperSimilarityPending => '일치도 확인 중…';

  @override
  String get looperSimilarityUnavailable => '일치도를 추정할 수 없습니다.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · 무한 반복';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      '이 배율에서는 CPU 렌더러가 필요합니다. 확대 배율이 더 낮은 키프레임을 선택하거나 A/B 반복을 사용하세요.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle =>
      '카메라와 매개변수의 키프레임을 저장한 뒤 반복 GIF를 미리 보거나 내보내세요. 최대 15초입니다.';

  @override
  String get looperSetStartHint => '화면을 시작 구도에 맞춘 뒤 A를 지정하세요.';

  @override
  String get looperSetEndHint => '화면을 다음 구도에 맞춘 뒤 B를 지정하세요.';

  @override
  String get looperIdenticalKeyframes =>
      '모든 키프레임이 같습니다. 화면을 이동하거나 매개변수를 바꾼 뒤 B를 다시 지정하세요.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '키프레임 $_temp0가 준비되었습니다. 반복 재생을 미리 보거나 내보내세요.';
  }

  @override
  String get looperSetA => 'A 지정';

  @override
  String get looperSetB => 'B 지정';

  @override
  String looperRandomizePoint(Object label) {
    return '$label 무작위 설정';
  }

  @override
  String looperPointRandomized(Object label) {
    return '카메라 지점 $label 무작위 설정 완료. 미리보기가 중지되었습니다.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return '카메라 지점 $label 변경 안 됨: 사용할 수 없거나, 유효하지 않거나, 한계에 도달했습니다.';
  }

  @override
  String get looperAddRandomPoint => '무작위 지점 추가';

  @override
  String get looperRandomUnavailableTrajectory =>
      '궤적 설정이 활성화되어 있으면 무작위 카메라 지점을 사용할 수 없습니다.';

  @override
  String looperUpdatePoint(Object label) {
    return '$label 갱신';
  }

  @override
  String looperAddPoint(Object label) {
    return '$label 추가';
  }

  @override
  String looperRemovePoint(Object label) {
    return '키프레임 $label 삭제';
  }

  @override
  String get looperDuration => '재생 시간';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds초 / 최대 15초';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds초';
  }

  @override
  String get looperPreview => '미리보기';

  @override
  String get looperStop => '중지';

  @override
  String get looperExportGif => 'GIF 내보내기';

  @override
  String get looperShareLoopTooLarge => '반복 재생 데이터가 너무 커서 링크에 담을 수 없습니다.';

  @override
  String get looperExportSuccess => '반복 GIF를 내보냈습니다.';

  @override
  String looperExportFailed(String error) {
    return '반복 GIF를 내보내지 못했습니다. $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      '반복 GIF를 저장했지만 공유 화면이 열리지 않았습니다. 저장한 파일을 직접 공유하세요.';

  @override
  String get shaderErrorTryAgain => '다시 시도';

  @override
  String get shaderErrorGoBack => '돌아가기';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return '로그($filtered/$total)';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count건',
    );
    return '로그 내보내기($_temp0)';
  }

  @override
  String get logCopyText => '텍스트 복사';

  @override
  String get logShareText => '텍스트 공유';

  @override
  String get logShareJson => 'JSON 공유';

  @override
  String get logCopied => '로그를 클립보드에 복사했습니다.';

  @override
  String logShareFailed(String error) {
    return '공유하지 못했습니다. $error';
  }

  @override
  String get logFilterTooltip => '필터 수준';

  @override
  String get logFilterAll => '전체';

  @override
  String get logFilterDebug => '디버그 이상';

  @override
  String get logFilterInfo => '정보 이상';

  @override
  String get logFilterWarn => '경고 이상';

  @override
  String get logFilterError => '오류';

  @override
  String get logNoEntries => '로그 항목 없음';

  @override
  String get logTooltipExport => '내보내기';

  @override
  String get logTooltipClear => '지우기';

  @override
  String get exportSimpleModeHint =>
      '간편 모드 — 빠른 프리셋을 선택한 뒤 이미지 저장 또는 저장 및 공유를 누르세요.';

  @override
  String get exportCustomizeModeHint => '사용자 지정 모드 — 내보내기 옵션이 모두 표시됩니다.';

  @override
  String get exportButtonSimple => '간편';

  @override
  String get exportButtonCustomize => '사용자 지정';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy => '현재 작업을 마친 뒤 링크를 다시 여세요.';

  @override
  String get homeLinkRenderUnconfirmed => '이전 뷰어에서 렌더링이 끝나지 않아 링크를 열지 않았습니다.';

  @override
  String get homeOpenLinkAnyway => '그래도 링크 열기';

  @override
  String homeUnknownFractalType(Object type) {
    return '알 수 없는 프랙탈 유형: $type';
  }

  @override
  String get homeFractalCountBadge => '프랙탈 1,113개';

  @override
  String get catalogAllFractals => '모든 프랙탈';

  @override
  String get catalogCategoriesScrollForward => '카테고리 더 보기';

  @override
  String get catalogCategoriesScrollBack => '이전 카테고리';

  @override
  String get catalogFilterAll => '전체';

  @override
  String get catalogFilterSortOrder => '정렬 순서';

  @override
  String get catalogSortByCategory => '카테고리별';

  @override
  String get catalogSortAlphabetical => '알파벳순 A-Z';

  @override
  String get catalogSortAlphabeticalShort => 'A-Z';

  @override
  String get catalogSwitchToList => '목록 보기로 전환';

  @override
  String get catalogSwitchToMiniatures => '축소판 보기로 전환';

  @override
  String get catalogSwitchToGrid => '격자 보기로 전환';

  @override
  String get catalogListView => '목록 보기';

  @override
  String get catalogGridView => '격자 보기';

  @override
  String get catalogFeatured => '추천';

  @override
  String get catalogFilterCategories => '카테고리';

  @override
  String get catalogResults => '결과';

  @override
  String get catalogCategories => '카테고리';

  @override
  String get actionClearFilters => '필터 해제';

  @override
  String get historyCurrentLocation => '여기';

  @override
  String get historySaveAsFavorite => '즐겨찾기에 저장';

  @override
  String get historyUnnamed => '이름 없음';

  @override
  String get historyRename => '이름 변경';

  @override
  String get historyDelete => '삭제';

  @override
  String get navBack => '뒤로';

  @override
  String get navDockZoomOutTooltip => '축소';

  @override
  String get navDockZoomInTooltip => '확대';

  @override
  String get viewerSecondaryActionHint =>
      '길게 누르거나 Shift+Enter를 누르면 보조 작업이 열립니다.';

  @override
  String get viewerSecondaryActionTouchHint => '길게 누르면 보조 작업이 열립니다.';

  @override
  String get viewerRandomizeShape => '모양 무작위 설정';

  @override
  String get viewerRandomizeColors => '색상 무작위 설정';

  @override
  String get viewerRandomizeHint => '누르면 무작위로 설정하고 길게 누르면 편집합니다.';

  @override
  String get viewerDismissRandomHint => '도움말 닫기';

  @override
  String get tooltipFullscreen => '전체 화면';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return '조절 범위: $min~$max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
      one: '1개',
    );
    return '$name 섹션, 프랙탈 $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '$label 필터, 프랙탈 $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return '$title 조작 섹션';
  }

  @override
  String get tooltipReportFractal => '프랙탈 문제 신고';

  @override
  String get randomOptionsTitle => '무작위 설정 옵션';

  @override
  String get randomOptionsSubtitle =>
      '프랙탈, 매개변수 또는 색상을 무작위로 바꿔 보세요. 카테고리도 선택할 수 있습니다.';

  @override
  String get randomCategoriesTitle => '무작위 선택 범위';

  @override
  String get randomCategoriesSubtitle => '무작위로 선택할 프랙탈의 카테고리를 지정하세요.';

  @override
  String get randomCategoriesAll => '모든 카테고리';

  @override
  String get randomCategoriesRequired => '카테고리를 하나 이상 선택해 두세요.';

  @override
  String get randomOptionsCatalogDescription => '목록의 다른 항목으로 전환합니다.';

  @override
  String get randomOptionsParamsDescription => '이 프랙탈의 설정값만 무작위로 바꿉니다.';

  @override
  String get randomOptionsColors => '무작위 색상';

  @override
  String get randomOptionsColorsDescription => '이 프랙탈의 팔레트만 바꿉니다.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      '현재 이미지를 저장하거나 공유하거나 기기에 맞춥니다.';

  @override
  String get exportOptionsSubtitle => '현재 이미지를 저장하거나 공유합니다.';

  @override
  String get exportOptionsExportDescription => '해상도와 투명 배경 옵션을 선택하세요.';

  @override
  String get exportOptionsLinkDescription => '현재 화면을 그대로 재현할 수 있는 링크를 복사합니다.';

  @override
  String get exportOptionsImageDescription => '이미지를 렌더링하여 설치된 앱으로 보냅니다.';

  @override
  String get exportOptionsWallpaperDescription =>
      '현재 화면을 홈 화면이나 잠금 화면의 배경으로 설정합니다.';

  @override
  String get kaleidoscopeOptionsTitle => '만화경 구역';

  @override
  String get kaleidoscopeOptionsSubtitle => '현재 화면의 대칭 수와 거울 반사 방식을 선택하세요.';

  @override
  String get kaleidoscopeWedgeCount => '부채꼴 수';

  @override
  String get kaleidoscopeMirrorWedges => '부채꼴 반사';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      '각 부채꼴을 반사해 방사 대칭을 더 뚜렷하게 만듭니다.';

  @override
  String get hudPalette => '팔레트';

  @override
  String get hudKaleidoscope => '만화경';

  @override
  String get hudRotation => '회전';

  @override
  String get hudResetViewLabel => '보기 초기화';

  @override
  String get hudResetParamsLabel => '매개변수 초기화';

  @override
  String get hudRandomizeTooltip => '매개변수 무작위 설정';

  @override
  String get hudSemanticKaleidoscopeSectors => '만화경 구역 수';

  @override
  String get hudSemanticKaleidoscopeRotation => '만화경 회전';

  @override
  String get paletteChoicesUnavailable => '이 프랙털에는 선택할 수 있는 팔레트가 없습니다.';

  @override
  String get paletteOffset => '오프셋';

  @override
  String get settingsAccessibilitySubtitle => '고대비, 동작 줄이기, 터치 영역 확대';

  @override
  String get settingsControlsSubtitle => '터치 동작과 뷰어 도구 조정';

  @override
  String get controlsDragSensitivity => '드래그 감도';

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
  String get controlsDoubleTapZoom => '두 번 눌러 확대';

  @override
  String get controlsViewerToolbar => '뷰어 도구 모음';

  @override
  String get controlsRestoreToolbar => '도구 모음 복원';

  @override
  String get controlsRestoreToolbarConfirm => '도구 6개를 모두 원래 순서대로 표시할까요?';

  @override
  String controlsMoveToolUp(String tool) {
    return '$tool 위로 이동';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return '$tool 아래로 이동';
  }

  @override
  String get settingsPaletteSubtitle => '색상 팔레트 맞춤 설정';

  @override
  String get settingsFormulaLab => '수식 실험실';

  @override
  String get settingsFormulaLabSubtitle => '나만의 FRM 수식 작성 및 미리보기';

  @override
  String get settingsDebugMode => '디버그 모드';

  @override
  String get settingsDebugModeSubtitle => '뷰어에 프랙탈 문제 신고 버튼 표시';

  @override
  String get ambientSound => '배경음';

  @override
  String get ambientSoundVolume => '배경음 음량';

  @override
  String ambientSoundVolumePercent(int percent) {
    return '배경음 음량: $percent%';
  }

  @override
  String get ambientSoundUnavailable => '배경음을 사용할 수 없습니다. 다시 켜서 시도하세요.';

  @override
  String get settingsExplorationReminder => '탐색 시간 알림';

  @override
  String get settingsExplorationReminderInterval => '알림 간격';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '탐색을 시작한 지 $_temp0이 지났습니다.';
  }

  @override
  String get settingsAbout => '앱 정보';

  @override
  String settingsVersion(Object version) {
    return '버전 $version';
  }

  @override
  String get settingsThemeDark => '어두운 테마';

  @override
  String get settingsThemeDarkDescription => '짙은 회색 배경에 우주를 닮은 보랏빛 테마';

  @override
  String get settingsThemeOled => 'OLED 검정';

  @override
  String get settingsThemeOledDescription => 'OLED 화면용 완전한 검정 배경';

  @override
  String get settingsThemeHighContrast => '고대비';

  @override
  String get settingsThemeHighContrastDescription => '접근성을 위해 대비를 최대로 높입니다.';

  @override
  String get exportResolutionScreen => '화면';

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
  String get exportResolutionInstagramStory => 'Instagram 스토리 (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => '사용자 지정';

  @override
  String get settingsColorTheme => '색상 테마';

  @override
  String get settingsColorThemeSubtitle => '대비와 배경 스타일을 선택하세요.';

  @override
  String get settingsAboutBlurb =>
      'GPU 가속으로 앱에 탑재된 프랙탈 1,113개를 실시간으로 렌더링하고 깊이 확대하며 탐색하세요.';

  @override
  String get settingsSourceCode => '소스 코드';

  @override
  String get settingsSourceCodeSubtitle => 'GitHub에서 Fractal Forge 보기';

  @override
  String get settingsSourceCodeOpenFailed => '소스 코드를 열 수 없습니다.';

  @override
  String get settingsLicencesAndCredits => '라이선스 및 제작 참여자';

  @override
  String get settingsLicencesLoadFailed =>
      '라이선스 및 제작 참여자 정보를 불러올 수 없습니다. 다시 시도하세요.';

  @override
  String get frmFormulaFieldLabel => 'FRM 수식';

  @override
  String get frmRender => '렌더링';

  @override
  String get frmTapRenderToPreview => '렌더링을 눌러 미리 보세요.';

  @override
  String get frmSyntaxHelp =>
      '변수 pixel / z / c와 함께 연산자 + - * / ^, 함수(sqr, conj, exp, sin, …), (re, im) 형식의 리터럴을 사용할 수 있습니다. 기본 탈출 조건은 |z|² > 4입니다. 직접 설정하려면 cabs2(z) <= 4 같은 줄을 추가하세요.';

  @override
  String get debugReportTitle => 'GPU 디버그 보고서';

  @override
  String debugReportSavedReport(Object path) {
    return '저장한 보고서: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return '저장한 스크린샷: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'GPU 디버그 JSON을 클립보드에 복사했습니다. Telegram에 붙여넣으세요.';

  @override
  String fractalReportSaved(Object path) {
    return '저장한 보고서: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return '보고서 작성 실패: $error';
  }

  @override
  String get reportDialogTitle => '렌더링 문제 신고';

  @override
  String get reportDialogSymptoms => '나타나는 증상을 모두 선택하세요.';

  @override
  String get reportDialogSymptomsHint => '현재 화면, 매개변수, 태그를 저장합니다.';

  @override
  String get reportDialogNotes => '메모';

  @override
  String get reportDialogNotesHint => '수정할 때 참고할 세부 정보(선택 사항)';

  @override
  String get reportDialogCopyHint =>
      '라벨을 선택하고 메모를 추가한 뒤 보고서를 복사해 AI 코딩 에이전트에 전달하세요. 자동으로 전송되는 정보는 없습니다.';

  @override
  String get reportDialogPreview => '보고서 미리보기';

  @override
  String get reportDialogCopiedText => '보고서를 복사했습니다.';

  @override
  String get reportDialogAiInstructions =>
      '아래에서 선택한 라벨과 메모를 바탕으로 Flutter Fractal Forge의 이 프랙탈을 조사하고 수정하거나 개선해 주세요. 재현 링크와 기록한 매개변수 및 화면을 사용해 문제를 재현하세요. 렌더러 상태는 선택한 백엔드를 나타내며 성능 측정 결과가 아닙니다. 원인을 파악하고 필요한 부분만 수정한 뒤 관련 테스트와 렌더링 검사로 검증하세요.';

  @override
  String get reportDialogPublish => 'GitHub에 게시';

  @override
  String get reportDialogPublishHint =>
      'Pi Bolt로 보고서를 보냅니다. 메모와 보기 설정을 포함한 GitHub 이슈가 공개됩니다.';

  @override
  String get reportPublishing => '기기에 저장했습니다. GitHub에 게시 중…';

  @override
  String get reportPublicationUnconfirmed =>
      'GitHub 게시를 확인할 수 없습니다. 보고서는 기기에 저장되었습니다.';

  @override
  String get reportDialogSave => '보고서 저장';

  @override
  String get reportDialogCopyJsonTitle => '보고서 JSON 복사';

  @override
  String get reportDialogCopiedJson => '보고서 JSON을 복사했습니다.';

  @override
  String get reportGroupRendering => '이미지 및 성능';

  @override
  String get reportGroupNavigation => '이동 및 확대';

  @override
  String get reportGroupControls => '조작 및 설정';

  @override
  String get reportGroupCatalog => '카탈로그, 내보내기 및 공유';

  @override
  String get reportTagFreezes => '앱이 멈춤';

  @override
  String get reportTagCrashes => '앱이 갑자기 종료됨';

  @override
  String get reportTagFlicker => '이미지가 깜박임';

  @override
  String get reportTagArtifacts => '불필요한 선이나 블록이 나타남';

  @override
  String get reportTagColors => '색상이 이상함';

  @override
  String get reportTagRotationReversed => '회전 방향이 반대임';

  @override
  String get reportTagPanReversed => '이동 방향이 반대임';

  @override
  String get reportTagZoomDrift => '확대할 때 중심이 벗어남';

  @override
  String get reportTagUnresponsive => '조작해도 반응이 없음';

  @override
  String get reportTagOverlap => '버튼이 겹침';

  @override
  String get reportTagExportMismatch => '내보낸 이미지가 미리보기와 다름';

  @override
  String get reportTagLinkMismatch => '공유 링크가 다른 화면을 엶';

  @override
  String get reportTagLowPerformance => '성능 저하';

  @override
  String get reportTagWeakDeepZoom => '고배율 확대 미흡';

  @override
  String get reportTagNeedsDeepZoomImplementation => '고배율 확대 구현 필요';

  @override
  String get reportTagLowDetail => '세부 묘사 부족';

  @override
  String get reportTagNoImage => '이미지 없음';

  @override
  String get reportTagBadInitialView => '초기 화면 부적절';

  @override
  String get reportTagBadDefaultParams => '기본 매개변수 부적절';

  @override
  String get reportTagNeedsMoreControlParams => '조절 가능한 매개변수 부족';

  @override
  String get reportTagRandomizeBreaks => '무작위 설정 시 오류';

  @override
  String get reportTagRemoveCandidate => '제거 후보';

  @override
  String get reportTagBadThumbnail => '축소판 부적절';

  @override
  String get reportTagWrongFractal => '다른 프랙탈이 표시됨';

  @override
  String get reportTagMissingShader => '셰이더 누락';

  @override
  String get reportTagOther => '기타';

  @override
  String get moduleZetaCriticalStrip => 'Riemann 제타 함수의 임계 띠';

  @override
  String get zetaContours => '색상 등고선';

  @override
  String get zetaPhaseOnly => '위상만';

  @override
  String get zetaPhaseAndModulus => '위상 및 절댓값 띠';

  @override
  String get zetaGpuOnly =>
      '이 제타 함수 그래프에는 전용 셰이더가 필요합니다. GPU 렌더러로 전환하세요. CPU 대체 렌더링은 지원하지 않습니다.';

  @override
  String get zetaGuides => '띠 및 창 안내선';

  @override
  String get moduleRecamanArcs => 'Recamán 수열';

  @override
  String get moduleSacksSpiral => 'Sacks 나선';

  @override
  String get sacksMarks => '표시할 수';

  @override
  String get sacksPrimes => '소수';

  @override
  String get sacksPrimesAndSquares => '소수와 제곱수';

  @override
  String get moduleUlamSpiral => 'Ulam 나선';

  @override
  String get ulamStartValue => '중심값';

  @override
  String get ulamPattern => '무늬';

  @override
  String get ulamPrimes => '소수';

  @override
  String get ulamRandom => '소수와 같은 밀도로 무작위 배치';

  @override
  String get recamanTerms => '항 수';

  @override
  String get recamanLineWidth => '선 너비(px)';

  @override
  String get recamanLayout => '원호 배치';

  @override
  String get recamanAlternating => '위아래로 번갈아';

  @override
  String get recamanAllAbove => '모두 위로';

  @override
  String get modulePerronTree => 'Besicovitch — Perron 나무(유한)';

  @override
  String get perronDepth => '구성 깊이';

  @override
  String get perronOverlap => '하트 배율';

  @override
  String get perronAngle => '회전각(도)';

  @override
  String get perronGlow => '광채 강도';

  @override
  String get perronStyle => '렌더링 스타일';

  @override
  String get perronGeometric => '기하학적 형태';

  @override
  String get perronLuminous => '발광';

  @override
  String get perronHue => '색조';

  @override
  String get perronGpuOnly =>
      '이 유한 Perron 나무를 표시하려면 셰이더 렌더러가 필요합니다. CPU 렌더링은 지원하지 않으며 대체 이미지도 표시되지 않습니다.';

  @override
  String get recursiveSineSphereName => '사인 함수로 재귀 변형한 구';

  @override
  String get recursiveSineSphereDepth => '변형 깊이';

  @override
  String get recursiveSineSphereStrength => '변형 강도';

  @override
  String get recursiveSineSphereRadius => '구 반지름';

  @override
  String get recursiveSineSpherePhase => '위상(라디안)';

  @override
  String get recursiveSineSphereRaySteps => '광선 진행 단계 한도';

  @override
  String get recursiveSineSphereAnimate => '위상 애니메이션';

  @override
  String get viewerFormulaDetails => '수식 상세 정보';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. 수식과 한계 보기.';
  }

  @override
  String get viewerUndo => '실행 취소';

  @override
  String get viewerRedo => '다시 실행';

  @override
  String get viewerPlayCompact => '재생';

  @override
  String get viewerEditCompact => '편집';

  @override
  String get viewerEditHint => '편집을 누르면 무작위로 바뀝니다. 길게 누르면 조작 패널이 열립니다.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get viewerEditHintOn => '켜짐';

  @override
  String get viewerEditHintOff => '꺼짐';

  @override
  String get viewerColorCompact => '색상';

  @override
  String get viewerMixCompact => '혼합';

  @override
  String get viewerSaveCompact => '저장';

  @override
  String get viewerEditTools => '프랙탈 편집';

  @override
  String get viewerChooseColors => '색상 선택. 길게 누르면 무작위로 설정합니다.';

  @override
  String get viewerToolsCompact => '도구';

  @override
  String get viewerMoreTools => '도구';

  @override
  String get viewerToolOptions => '옵션';

  @override
  String get viewerCopyLinkAction => '링크 복사';

  @override
  String get viewerActionSectionSaveShare => '저장 및 공유';

  @override
  String get viewerActionSectionExploreAnimate => '탐색 및 애니메이션';

  @override
  String get viewerActionSectionVisualEffects => '시각 효과';

  @override
  String get viewerActionSectionViewReport => '보기 및 신고';

  @override
  String get viewerActionSettingsPalette => '팔레트 설정';

  @override
  String get viewerActionSettingsExplore => '탐색 설정';

  @override
  String get viewerActionSettingsKaleidoscope => '만화경 설정';

  @override
  String get viewerActionSettingsFourier => '푸리에 설정';

  @override
  String get viewerActionSettingsText => '겹친 글자 편집';

  @override
  String get viewerActionSettingsCyclePalette => '다음 팔레트';

  @override
  String get viewerActionSettingsExploreCompact => '탐색 설정';

  @override
  String get viewerActionSettingsPaletteCompact => '팔레트 편집';

  @override
  String get viewerActionSettingsCyclePaletteCompact => '다음 팔레트';

  @override
  String get viewerActionSettingsFourierCompact => '푸리에 설정';

  @override
  String get viewerActionSettingsTextCompact => '글자 편집';

  @override
  String get viewerActionSettingsTextCompactTitle => '글자';

  @override
  String get viewerActionSettingsReportCompact => '신고';

  @override
  String get viewerActionSettingsRandomCompact => '무작위 선택';

  @override
  String get viewerActionSettingsFourierCompactTitle => '푸리에';

  @override
  String get paletteRainbow => '무지개';

  @override
  String paletteReliefName(String base, int number) {
    return '$base 부조 $number';
  }

  @override
  String get paletteHueRed => '빨강';

  @override
  String get paletteHueOrange => '주황';

  @override
  String get paletteHueYellow => '노랑';

  @override
  String get paletteHueLime => '연두';

  @override
  String get paletteHueGreen => '초록';

  @override
  String get paletteHueTeal => '청록';

  @override
  String get paletteHueCyan => '하늘색';

  @override
  String get paletteHueBlue => '파랑';

  @override
  String get paletteHueViolet => '보라';

  @override
  String get paletteHueMagenta => '자홍';

  @override
  String get paletteHuePink => '분홍';

  @override
  String get paletteCyclic => '순환형';

  @override
  String get paletteNonCyclic => '비순환형';

  @override
  String get palettePreviewUnavailable => '팔레트를 미리 볼 수 없습니다.';

  @override
  String get mathMilnorLimits =>
      '이국적 구면에서 착안했지만 그 구면 자체는 아닙니다. N번 이내에 탈출하지 않아도 유계임이 증명되지는 않습니다. 0의 궤도만 다루며 전체 연결성 자취를 나타내지 않습니다.';

  @override
  String get mathTriangleUnion => '평행이동한 삼각형들의 합집합';

  @override
  String get mathPerronLimits => '유한 근사이며 넓이가 0인 집합이나 바늘의 연속적인 움직임을 나타내지 않습니다.';

  @override
  String get mathImplicitSurface => '3D 음함수 곡면';

  @override
  String get mathLevelSetIntersection => '보수적으로 계산한 등위 집합과의 교차';

  @override
  String get mathSineSphereLimits =>
      '사인 함수로 유한 번 변형한 구이며 부호 있는 거리 함수(SDF)나 무한 프랙탈이 아닙니다.';

  @override
  String get mathDomainWarping => 'Íñigo Quílez의 정의역 변형에서 착안';

  @override
  String get mathNumberWalls => '수의 벽';

  @override
  String get mathFiniteField => '유한체';

  @override
  String get mathDiscreteField => '이산장';

  @override
  String get mathToeplitzDeterminants => '정확히 계산한 Toeplitz 행렬식';

  @override
  String get mathWallSimilarity => '자기 유사성은 수열과 법에 따라 달라집니다.';

  @override
  String get mathWallVariants => '하나의 수의 벽에서 수열을 바꾼 변형';

  @override
  String get mathComplexDynamics => '복소 동역학';

  @override
  String get mathRootFinding => '근 찾기';

  @override
  String get mathGeometricConstructions => '반복 함수계(IFS)와 기하학적 구성';

  @override
  String get mathMapsAndFlows => '사상, 흐름과 끌개';

  @override
  String get mathTilings => '타일링, 치환과 L-시스템';

  @override
  String get mathAutomata => '세포 오토마톤과 성장';

  @override
  String get mathScientificFields => '장, 스펙트럼과 과학 시각화';

  @override
  String get mathArtisticSystems => '절차적 시스템과 예술적 시스템';

  @override
  String get mathUnclassified => '미분류';

  @override
  String get mathReviewedRecurrence => '소스 코드에서 검토한 점화식';

  @override
  String get mathNamedConfiguration => '이름이 지정된 구성';

  @override
  String get mathUnverifiedIdentity => '동일성 미확인';

  @override
  String get mathFormulaNotReviewed => '검토하지 않은 수식';

  @override
  String get mathInspiredTiling => '타일링에서 착안한 시각화';

  @override
  String get mathInspiredPacking => '도형 채우기에서 착안한 구성';

  @override
  String get mathParameters => '매개변수 구성';

  @override
  String get mathExponentFamily => '지수 계열의 한 유형';

  @override
  String get mathColoringVariant => '채색 방식의 변형';

  @override
  String get mathMeasurementVariant => '채색 또는 측정 방식의 변형';

  @override
  String get mathRelatedMethod => '관련 기법';

  @override
  String get mathDifferentRecurrence => '다른 점화식';

  @override
  String get mathParameterPlane => '매개변수 평면';

  @override
  String get mathDynamicalPlane => '동역학 평면';

  @override
  String get mathRootBasins => '근의 끌림 영역';

  @override
  String get mathEscapeView => '탈출 여부와 유계성 보기';

  @override
  String get mathSlice2d => '2D 단면';

  @override
  String get mathVolume3d => '3D 입체';

  @override
  String get mathComplex => '복소수';

  @override
  String get mathReal => '실수';

  @override
  String get mathQuaternion => '사원수';

  @override
  String get mathBicomplex => '이중복소수';

  @override
  String get mathUnverified => '미검증';

  @override
  String get mathDiscrete => '이산형';

  @override
  String get mathView2d => '2D 보기';

  @override
  String get mathView3d => '3D 보기';

  @override
  String get mathReviewedConfiguration => '소스 코드에서 검토한 점화식과 이름이 지정된 초기 구성';

  @override
  String get mathNumericalRegularization =>
      '소스 코드에서 검토한 점화식이며 수치 정규화를 적용할 수 있습니다.';

  @override
  String get mathConvergenceCaution =>
      '소스 코드에서 갱신 규칙을 검토했으나 색상이 수렴을 증명하지는 않습니다.';

  @override
  String get mathUnboundUpdate => '완화 계수 유니폼에 값이 연결되지 않아 실제 갱신 규칙은 확인되지 않았습니다.';

  @override
  String get mathTilingLimits => '타일링에서 착안했으며 정확한 치환 타일링인지는 확인되지 않았습니다.';

  @override
  String get mathPackingLimits => '도형 채우기에서 착안했으며 표준 접선 조건의 충족 여부는 확인되지 않았습니다.';

  @override
  String get mathInspiredRule => '규칙에서 착안한 절차적 시각화';

  @override
  String get mathRuleView => '절차적 규칙 보기';

  @override
  String get mathRuleVisualization => '규칙의 절차적 시각화';

  @override
  String get mathNearestRoot => '가장 가까운 근의 끌림 영역에 따라 채색';

  @override
  String get mathInitialConditions => '초기 조건별 탈출 여부와 유계성을 나타내며 궤도 밀도는 아닙니다.';

  @override
  String get mathTimeSlice => '시간에 따라 변하는 4D 상태의 2D 단면';

  @override
  String get mathEscapeTime => '탈출 시간';

  @override
  String get mathOrbitTrap => '궤도 트랩 채색';

  @override
  String get mathHouseholder => 'Householder 보정';

  @override
  String get mathNoRelationship => '확인된 관련성 없음';

  @override
  String get mathJuliaParameters => '2차 Julia의 매개변수 구성';

  @override
  String get mathExponentLimits => '지수 계열의 한 유형이며 반드시 다항식인 것은 아닙니다.';

  @override
  String get mathPhoenixMemory => '기억 항이 있는 별개의 점화식이며 Julia 채색이 아닙니다.';

  @override
  String get mathMandelbrotColoring => '2차 Mandelbrot의 채색 또는 측정 방식 변형';

  @override
  String get mathConjugatePower => '다른 점화식: 거듭제곱 전에 켤레복소수로 변환';

  @override
  String get mathAbsolutePower => '다른 점화식: 거듭제곱 전에 성분별 절댓값 적용';

  @override
  String get mathProceduralRule =>
      '규칙 설정에 따른 절차적 시각화이며 세포 오토마톤의 전개를 검증한 것은 아닙니다.';

  @override
  String get mathRootMethods => '서로 관련된 근 찾기 방법이지 같은 방법의 다른 이름이 아닙니다.';

  @override
  String get mathAperiodicTilings => '서로 관련된 비주기 타일링이지 같은 타일링의 다른 이름이 아닙니다.';

  @override
  String get mathInversiveConstructions =>
      '서로 관련된 반전 구성이지만 차원이 다르며 단면이나 투영 관계는 확인되지 않았습니다.';

  @override
  String get mathAlgebraDimension => '바탕이 되는 대수 구조의 차원과 렌더링 차원이 다릅니다.';

  @override
  String get mathDifferentAlgebra =>
      '다른 대수 구조에서 쓰는 관련 기법이며 복소수 기법의 다른 이름이 아닙니다.';

  @override
  String get mathUnverifiedFormula => '미검증 수식: 이 렌더러는 수학적 검토를 거치지 않았습니다.';

  @override
  String get mathPerformance => '공연용 프랙탈';

  @override
  String get mathProjectionXZ => 'x-z 평면에 투영한 유한 3D 궤도';

  @override
  String get mathProjectionOblique => '정규 직교 기저를 갖는 기울어진 평면에 투영한 유한 3D 궤도';

  @override
  String get mathFixedStep => '고정 간격 RK4 궤적';

  @override
  String get mathTrajectoryLimits =>
      '유한 수치 근사입니다. 시드, 간격, 초기 제외 단계 수와 표본 수를 저장합니다. 이전 버전에서 저장한 화면은 기존 초기 조건 그림을 유지합니다.';

  @override
  String get mathNumberTheory => '정수론';

  @override
  String get mathDomainColoring => '정의역 채색';

  @override
  String get mathBorwein => '함수 방정식과 Borwein 가속법을 적용한 에타 급수';

  @override
  String get mathZetaLimits =>
      '−10 ≤ Re(s) ≤ 10, |Im(s)| ≤ 50 범위에서 수치 계산한 ζ입니다. 색상이 만나는 곳이 영점입니다. 자명한 영점은 실수축 위의 음의 짝수에 있습니다. Re(s) = ½ 위에 표시된 비자명한 영점은 Riemann 가설을 시각적으로 보여 줄 뿐 증명하지는 않습니다.';

  @override
  String get mathSquareGrid => '정사각 격자';

  @override
  String get mathAntWalk => '정확히 계산한 다색 개미의 이동';

  @override
  String get mathAntLimits => '경계가 있는 격자에서의 유한 보행';

  @override
  String get mathAntRules => '하나의 개미에 서로 다른 회전 규칙 적용';

  @override
  String get mathIntegers => '정수';

  @override
  String get mathSquareSpiral => '정수의 정사각 나선';

  @override
  String get mathUlam => 'Ulam 소수 나선';

  @override
  String get mathUlamLimits => '유한한 정사각 나선 위의 소수 분포이며 자기 유사 프랙탈이 아닙니다.';

  @override
  String get mathArchimedeanSpiral => '정수의 아르키메데스 나선';

  @override
  String get mathSacks => 'Sacks 수 나선';

  @override
  String get mathSacksLimits => '유한한 나선 위의 소수 분포이며 자기 유사 프랙탈이 아닙니다.';

  @override
  String get mathNumberLine => '수직선 위의 반원';

  @override
  String get mathRecaman => 'OEIS A005132의 원호 도표';

  @override
  String get mathRecamanLimits => '유한한 정수 수열 도표이며 자기 유사 프랙탈이 아닙니다.';

  @override
  String mathStartingName(String name) {
    return '초기 구성: $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation; 0의 유한 궤도만 해당';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, Re(s) < ½에서는 반사합니다. 색조는 arg ζ(s)를 나타내며 선택 사항인 띠는 log|ζ(s)|를 나타냅니다. 밝은 안내선은 Re(s) = ½을, 흐린 안내선은 Re(s) = 0과 1을 표시합니다.';
  }

  @override
  String get mathLatticeLimits =>
      '고리 위의 256개 지점, 최대 160세대. 각 지점은 이전 행의 양쪽 이웃 값을 사용합니다.';

  @override
  String mathAntRule(String turn) {
    return '$turn 규칙에 따라 회전하고 색상을 (k + 1) mod 규칙 길이로 설정한 뒤 한 칸 이동합니다.';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation; 중심에서 k = 1로 시작해 오른쪽, 위, 왼쪽, 아래 순으로 정사각 고리를 넓혀 갑니다. 0–500번 고리에서는 시험 나눗셈으로 소수 여부를 정확히 판별합니다.';
  }

  @override
  String get mathSacksRule => 'n의 위치는 반지름 √n, 각도 2π√n이며 제곱수는 양의 x축 위에 있습니다.';

  @override
  String get mathRecamanRule =>
      'a(0) = 0; 뺀 값이 양수이고 아직 나오지 않았다면 a(n) = a(n−1) − n, 그 외에는 a(n) = a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations; 시작점 $seed에서 유한 RK4 근사, dt=$step, 초기 제외 단계 수=$burnIn, 표본 수=$samples; 투영=$projection; 이전 버전에서 저장한 화면은 초기 조건 그림을 유지합니다.';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation; 분기를 선택한 실수 거듭제곱(atan); $initial; 반지름 하한 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation; 역반복이 아닌 유리 사상의 변형; $initial; 반지름 하한 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation; 정수 차수 다항식; $initial; 반지름 하한 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation; 2차 Tricorn';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation; 거듭제곱 계열의 한 유형';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation; 거듭제곱 계열의 한 유형으로 분기를 선택한 실수 거듭제곱 사용';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation; 궤도 트랩 모드 $mode에서는 점화식은 그대로 두고 측정 및 채색 방식만 바꿉니다.';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation; 초월함수 성분을 +/-20으로 제한하고 로그와 나눗셈을 안전하게 계산합니다.';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation; 입력 성분을 +/-12로 제한하고 로그와 나눗셈을 안전하게 계산합니다.';
  }

  @override
  String mathLifeRule(String rule) {
    return '생명 게임 계열 $rule; 규칙의 절차적 시각화이며 세포 오토마톤의 전개를 검증한 것은 아닙니다.';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation; 나눗셈에 정규화를 적용하며 색상이 수렴을 증명하지는 않습니다.';
  }

  @override
  String mathUnboundFormula(String equation) {
    return '실제 수식 미확인: 셰이더 $equation; 완화 계수 유니폼에 값이 연결되지 않았습니다.';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation; 정규화된 나눗셈';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; 라디안 단위입니다. (0.1, 0)에서 시작해 처음 50단계를 건너뜁니다. 각 픽셀의 색은 방문 횟수가 아니라 남은 궤도에서 가장 가까운 점까지의 거리를 나타냅니다.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations; 초기 상태 = 4*pixel; 탈출 여부와 유계성 보기';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation; 사원수; $initial';
  }

  @override
  String get mathStartingConfiguration => '초기 구성';

  @override
  String get mathCurrentRule => '현재 규칙 / 수식';

  @override
  String get mathFibonacciStatus =>
      'C²의 2D 초기 단면이며 불변이 아닙니다. 어두운 색은 N번 이내에 탈출하지 않았다는 뜻이지 유계임이 증명됐다는 뜻은 아닙니다. 부동소수점 비교는 증명이 아닙니다.';

  @override
  String get moduleUniformSpanningTree => '균등 신장 트리';

  @override
  String get treeDescription =>
      '유한한 정사각 격자에서 고리를 지우며 걷는 Wilson의 방법입니다. 경계의 꼭짓점은 격자 안의 이웃에만 연결됩니다. 꼭짓점을 누르면 뿌리까지의 경로가 표시됩니다. 초기화하면 한 걸음씩 다시 볼 수 있습니다.';

  @override
  String get treeSide => '격자 한 변의 길이';

  @override
  String get treeRoot => '뿌리';

  @override
  String get treeTopLeft => '왼쪽 위';

  @override
  String get treeTopRight => '오른쪽 위';

  @override
  String get treeBottomLeft => '왼쪽 아래';

  @override
  String get treeBottomRight => '오른쪽 아래';

  @override
  String get treeCenter => '중앙';

  @override
  String get treeSeed => '시드';

  @override
  String get treeBudget => '최대 걸음 수';

  @override
  String get treeReset => '보행 초기화';

  @override
  String get treeFinish => '보행 마치기';

  @override
  String get treeStep => '한 걸음 이동';

  @override
  String treeStatus(int vertex, int root) {
    return '꼭짓점 $vertex · 뿌리 $root';
  }

  @override
  String treeWalking(int step) {
    return '보행 $step단계';
  }

  @override
  String get treeCapped => '걸음 수 한도에 도달했습니다. 한도를 높이거나 시드를 바꾸세요.';

  @override
  String get moduleSleTrace => 'Schramm–Loewner 궤적(SLE)';

  @override
  String get sleDescription =>
      '상반평면에서 현형 SLE의 유한 근사를 따라가 보세요. 시드로 생성한 분산 κt의 브라운 운동이 틈을 움직입니다. 이론적 차원은 극한 곡선의 차원입니다.';

  @override
  String get sleKappa => '확산 계수 κ';

  @override
  String get sleSteps => '단계 수';

  @override
  String get sleMillis => '시간 간격(× 0.001)';

  @override
  String get sleSeed => '시드';

  @override
  String get sleReseed => '새 시드 생성';

  @override
  String sleSettings(int seed, int steps) {
    return '시드 $seed · $steps단계';
  }

  @override
  String sleTheory(String dimension) {
    return '이론적 차원 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'FK 무작위 군집';

  @override
  String get fkDescription =>
      '연결된 지점은 같은 색으로 표시합니다. 금색 선은 가장 긴 경계 고리를 따라갑니다. 경계를 연결하면 바깥 테두리를 통해 경계 지점들이 이어집니다. q = 1이면 각 결합이 독립적으로 확률 p로 열립니다. q가 더 크면 전체 결합을 12회 갱신해도 표본이 평형에 도달하지 못할 수 있습니다.';

  @override
  String get fkSize => '한 변의 지점 수';

  @override
  String get fkP => '결합 매개변수 p';

  @override
  String get fkQ => '군집 가중치 q';

  @override
  String get fkSeed => '시드';

  @override
  String get fkWired => '경계 지점 연결';

  @override
  String get fkFreeLabel => '자유 경계';

  @override
  String get fkWiredLabel => '연결 경계';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '개',
      one: '개',
    );
    return '군집 $count$_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => '자기 유사 측도';

  @override
  String get measureDescription =>
      '가중치가 있는 사상 fᵢ(x) = rᵢx + tᵢ가 질량을 어떻게 분포시키는지 비교하세요. 막대는 각 범위를 감싸는 구간을, 띠는 유한 히스토그램을 보여 줍니다. 이 공식은 서로 다른 합성 사상의 확률을 사용하며 사상이 겹칠 때도 추정치를 제공합니다.';

  @override
  String measureRate(int index) {
    return '비율 $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return '평행이동 $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return '가중치 $index';
  }

  @override
  String measureDimension(String value) {
    return '근사 차원 · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => '일치하는 사상 통합됨';

  @override
  String get measureRebuild => '다시 구성';

  @override
  String get modulePoissonVoronoiCrossing => 'Poisson–Voronoi 가로지르기';

  @override
  String get vorDescription =>
      'p를 높이면 각 셀의 표식은 그대로 두고 더 많은 셀을 점유합니다. 변을 공유하며 연결된 셀은 같은 색으로 표시하고 가로지르는 경로는 금색으로 표시합니다. 이 유한 Poisson 근사는 정사각형 안에서 최대 180개 지점을 표본으로 뽑고 바깥 지점은 무시합니다.';

  @override
  String get vorProbability => '점유 확률 p';

  @override
  String get vorSeed => '시드';

  @override
  String get vorBudget => '탐색 한도(셀 수)';

  @override
  String get vorFound => '가로지르는 경로를 찾았습니다.';

  @override
  String get vorAbsent => '이 유한 영역에는 가로지르는 경로가 없습니다.';

  @override
  String get vorCapped => '작업 한도에 도달해 탐색을 멈췄습니다.';

  @override
  String get mathProjectionCamera => '회전 가능한 3D 궤도';

  @override
  String get moduleLorenz3D => 'Lorenz 끌개(3D)';

  @override
  String get moduleRossler3D => 'Rössler 끌개(3D)';

  @override
  String get moduleHenonRecurrence => '에농 사상의 재현도';

  @override
  String get henonRecurrenceRate => '재현율';

  @override
  String get mathHenonRecurrence =>
      '원점에서 100단계 진행한 후 256개 점을 비교합니다. 밝은 칸은 두 방문 위치의 거리가 임계값 이하임을 나타냅니다.';

  @override
  String get moduleDoubleDimer => '이중 이합체 고리';

  @override
  String get dimerDescription =>
      '유한한 정사각 격자에서 서로 독립인 두 완전 매칭을 비교하세요. 공통 변은 회색으로 한 번만 표시합니다. 나머지 고리는 중첩 깊이에 따라 색을 입힙니다. 이 유한 모형은 반평면의 스케일링 극한을 나타내지 않습니다.';

  @override
  String get dimerLayer => '레이어';

  @override
  String get dimerGrid => '격자 크기';

  @override
  String get dimerSeed => '시드';

  @override
  String get dimerBudget => '계수 한도(상태 수)';

  @override
  String get dimerOverlay => '겹쳐 보기';

  @override
  String get dimerA => '매칭 A';

  @override
  String get dimerB => '매칭 B';

  @override
  String get dimerLoops => '고리만';

  @override
  String get dimerCapped => '계수 한도에 도달해 표본이 없습니다. 한도를 높이거나 더 작은 격자를 사용하세요.';

  @override
  String get moduleEpicycles => '주전원';

  @override
  String get epicyclesPath => '경로';

  @override
  String get epicyclesStar => '별';

  @override
  String get epicyclesSquare => '정사각형';

  @override
  String get epicyclesKoch => 'Koch 눈송이';

  @override
  String get epicyclesHilbert => 'Hilbert 고리';

  @override
  String get epicyclesCustom => '사용자 지정 경로';

  @override
  String get epicyclesTerms => '항 수';

  @override
  String get epicyclesSpeed => '속도';

  @override
  String get epicyclesShowCircles => '원 표시';

  @override
  String get epicyclesShowTrace => '궤적 표시';

  @override
  String get epicyclesWave => '원과 파동';

  @override
  String get epicyclesDrawing => '원으로 그리기';

  @override
  String get epicyclesDraw => '그리기';

  @override
  String get epicyclesTime => '시간';

  @override
  String get epicyclesReadyToDraw => '그래프 위에 한 획을 그리세요. 손을 떼면 경로가 닫힙니다.';

  @override
  String get epicyclesShortStroke => '더 길게 그리세요(최소 8개 점). 이전 경로를 유지했습니다.';

  @override
  String get epicyclesEmptyStroke => '그래프를 가로질러 한 획을 그리세요. 이전 경로를 유지했습니다.';

  @override
  String get epicyclesUnavailable => '주전원을 불러오지 못했습니다. 모듈을 다시 열어 시도하세요.';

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
      other: '$count개',
    );
    return '주전원: $path, 원 $_temp0, 오차는 경로 크기의 $errorString%입니다.';
  }

  @override
  String get epicyclesWaveValue => '원과 파동: 회전하는 점의 높이가 사인파를 그립니다.';

  @override
  String get param4DSlice => '4D 단면';

  @override
  String get moduleTesseract => '정팔포체';

  @override
  String get tesseractView => '4D 보기';

  @override
  String get tesseractWireframe => '정팔포체 골격';

  @override
  String get tesseractHypersphere => '초구 단면';

  @override
  String get tesseractSlicePosition => '단면 위치(w)';

  @override
  String tesseractAngle(String plane) {
    return '$plane 회전';
  }

  @override
  String get tesseractProjectionDistance => '투영 거리(w)';

  @override
  String tesseractAxis(String axis) {
    return '$axis축';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return '회전: $angles.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'w = $wString에서 단면이 비어 있습니다. 단면을 보려면 w를 −1과 1 사이로 옮기세요.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'w = $wString에서 단면은 점입니다.';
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

    return 'w = $wString에서 단면은 반지름이 $radiusString인 공입니다.';
  }

  @override
  String get tesseractLoading => '4D 도형 불러오는 중…';

  @override
  String get tesseractUnavailable =>
      '4D 도형을 불러오지 못했습니다. 앱을 다시 시작하거나 페이지를 새로고침하세요.';

  @override
  String get coastlineMeasure => '측정';

  @override
  String get coastlineTitle => '해안선 자';

  @override
  String get coastlineShape => '기준 도형';

  @override
  String get coastlineSnowflake => 'Koch 눈송이';

  @override
  String get coastlineOpenCurve => '열린 Koch 곡선';

  @override
  String get coastlineReference =>
      '기준 곡선을 따라 컴퍼스로 거리를 잽니다. 기본 도형의 한 변 길이가 측정 단위입니다.';

  @override
  String get coastlineRuler => '자 길이';

  @override
  String coastlineRulerValue(String ruler) {
    return '자 길이: $ruler';
  }

  @override
  String get coastlineLength => '측정 길이';

  @override
  String coastlineLengthValue(String length) {
    return '측정 길이: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return '차원 추정치: $estimate. 알려진 값: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return '깊이 $depth · 자 길이 범위: $small~$large';
  }

  @override
  String get coastlineChart => '양대수 적합 · 차원 = 1 − 기울기';

  @override
  String get coastlineLogRuler => 'ln(자 길이)';

  @override
  String get coastlineLogLength => 'ln(측정 길이)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return '자 길이 $ruler, 측정 길이 $length.';
  }

  @override
  String get coastlineLoading => '기준 곡선 측정 중…';

  @override
  String get coastlineUnavailable =>
      '측정값을 불러오지 못했습니다. 측정을 닫았다가 다시 여세요. 문제가 계속되면 앱을 다시 불러오세요.';

  @override
  String get startupLoading => '불러오는 중…';

  @override
  String get startupFailed => '시작 실패';

  @override
  String get startupRecovery =>
      '앱을 끝까지 불러오지 못했습니다. 다시 시도하거나 SAFE_MODE=1로 실행하여 문제를 진단하세요.';

  @override
  String get safeModeBanner => '안전 모드: 기기 충돌 원인을 진단하기 위해 셰이더 렌더링을 껐습니다.';

  @override
  String get catalogListPreviewApproximate => '근사 미리보기';

  @override
  String get gaussianQuaternionSlice => '사원수 단면';

  @override
  String gaussianStepValue(int limit) {
    return '최대 이동 거리의 제곱: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return '난수 시드: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return '시간: $percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return '색상 구성 $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return '연결부 교차 전환 · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return '$name 내보내기 프리셋, $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return '$name 내보내기 프리셋, $details, 선택됨';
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
      '동영상 내보내기 화면은 아직 기본 틀만 갖춰져 있습니다. 내보내기를 누르면 기본 옵션으로 실행됩니다.';

  @override
  String shareFractalCaption(String name) {
    return 'Fractal Forge의 $name.';
  }

  @override
  String get shareDiagnosticLog => 'Flutter Fractal Forge 진단 로그';

  @override
  String get failureRetry => '다시 시도하세요.';

  @override
  String get failureStorage => '여유 공간과 쓰기 권한을 확인한 뒤 다시 시도하세요.';

  @override
  String get failureDirectory => '대상 폴더를 열 수 없습니다. 접근 권한을 확인한 뒤 다시 시도하세요.';

  @override
  String get failureUnsupported => '이 플랫폼에서는 이 작업을 사용할 수 없습니다.';

  @override
  String get failureSize => '더 작은 이미지 크기를 선택한 뒤 다시 시도하세요.';

  @override
  String get failureBusy => '현재 내보내기가 끝날 때까지 기다렸다가 다시 시도하세요.';

  @override
  String get batchRestoreFailed => '원래 화면을 복원하지 못했습니다. 프랙탈을 다시 여세요.';

  @override
  String batchExportItem(int index, int total, String name) {
    return '내보내는 중 $index/$total: $name';
  }

  @override
  String get batchBuildingSheet => '모아보기 이미지 만드는 중…';

  @override
  String batchCancelledAfter(int count, int total) {
    return '$count/$total개 완료 후 취소됨';
  }

  @override
  String batchExportLocation(String path) {
    return '저장 위치: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return '모아보기 이미지: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status · $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return '배경화면을 적용하지 못했습니다. $error 사본은 앱 폴더에만 저장했습니다.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'FRM 수식의 $position번째 문자에 문법 오류가 있습니다. 아래 예시를 확인하세요.';
  }

  @override
  String frmUnknownVariable(String name) {
    return '알 수 없는 변수: $name';
  }

  @override
  String get frmEvaluationFailed => '수식을 계산하지 못했습니다. 변수와 연산을 확인하세요.';

  @override
  String get cpuFallbackTitle => '안정적인 렌더러 사용 중';

  @override
  String get trajectoryRenderFailed =>
      '궤적을 그리지 못했습니다. 보기를 초기화하거나 다른 프랙탈을 사용해 보세요.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'CPU 검사: 통과, 비율=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'CPU 검사: 경고, 비율=$ratio';
  }

  @override
  String get cpuRenderFailed => 'CPU 렌더링에 실패했습니다. 다른 프랙탈을 사용해 보세요.';

  @override
  String get cpuHighResolution => '고해상도 ✦';

  @override
  String get rendererHighPrecision => '고정밀(CPU)';

  @override
  String get rendererFiniteTrajectory => '유한 RK4 궤적';

  @override
  String get rendererPrecisionPending => '정밀 계산 대기 중';

  @override
  String get rendererDeepPreview => '고배율 GPU 미리보기';

  @override
  String get rendererCpuPrecision => 'CPU 정밀 계산';

  @override
  String get fourierSpatialView => '공간 영역 보기';

  @override
  String get fourierMagnitude => '푸리에 변환의 크기';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees도',
    );
    return '푸리에 에너지가 가장 강한 축: $orientation, $_temp0';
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
    return '푸리에 스펙트럼. 저주파 전력 $low퍼센트, 중주파 전력 $mid퍼센트, 고주파 전력 $high퍼센트. $axis. 스펙트럼 엔트로피 $entropy, 스펙트럼 평탄도 $flatness, 이방성 $anisotropy, 스펙트럼 변화량 $flux. 현재 화면의 기본 장에 대한 유한 수치 분석입니다.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return '현재 프레임의 스펙트럼을 볼 수 없어 마지막으로 얻은 결과를 표시합니다. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return '재귀 깊이: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return '3진 격자: $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied개',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total개',
    );
    return '$name, 점유된 셀 $_temp0, 전체 셀 $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return '제한된 푸리에 변환의 노름 추정치: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return '최대 잔류 에너지 추정치: $value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return '최소 누출량 추정치: $value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Hilbert–Schmidt 상계: $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations회',
    );
    return '수렴 잔차: $value, $_temp0 반복 후($status)';
  }

  @override
  String get shaderErrorTitle => '셰이더 오류';

  @override
  String shaderAttempt(int attempt, int total) {
    return '시도 $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      '셰이더를 컴파일하지 못했습니다. 이 프랙탈은 기기와 호환되지 않을 수 있습니다.';

  @override
  String get shaderMissing => '셰이더 파일을 찾을 수 없습니다. 앱을 다시 설치하세요.';

  @override
  String get shaderMemory => 'GPU 메모리가 부족합니다. 다른 앱을 닫아 보세요.';

  @override
  String get shaderUnsupported => '이 기기의 GPU는 이 프랙탈의 셰이더에 필요한 기능을 지원하지 않습니다.';

  @override
  String get shaderCompilationTip =>
      '이 프랙탈의 셰이더가 GPU와 호환되지 않을 수 있습니다. 더 단순한 프랙탈을 사용해 보세요.';

  @override
  String get shaderMissingTip =>
      '셰이더 파일이 없는 것 같습니다. 앱을 다시 설치하면 문제가 해결될 수 있습니다.';

  @override
  String get shaderMemoryTip => '다른 앱을 닫아 GPU 메모리를 확보한 뒤 다시 시도하세요.';

  @override
  String get shaderUnsupportedTip => '기기의 GPU가 이 프랙탈에 필요한 기능을 지원하지 않을 수 있습니다.';

  @override
  String get shaderRestartTip => '문제가 계속되면 앱이나 기기를 다시 시작해 보세요.';

  @override
  String get errorShowDetails => '세부 정보 표시';

  @override
  String get errorHideDetails => '세부 정보 숨기기';

  @override
  String get errorStackTrace => '호출 스택 추적';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄',
    );
    return '$trace\n… 외 $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      '셰이더를 컴파일하거나 불러오지 못했습니다. 다른 프랙탈을 사용하거나 앱을 다시 시작하세요.';

  @override
  String get errorNetworkTitle => '연결 오류';

  @override
  String get errorNetworkRecovery => '연결할 수 없습니다. 인터넷 연결을 확인하세요.';

  @override
  String get errorCriticalTitle => '문제가 발생했습니다.';

  @override
  String get errorCriticalRecovery => '예기치 않은 오류가 발생했습니다. 앱을 다시 시작하세요.';

  @override
  String get errorGenericTitle => '오류가 발생했습니다.';

  @override
  String get errorGenericRecovery => '문제가 발생했습니다. 다시 시도하세요.';

  @override
  String get errorShaderPermanent => '셰이더 불러오기 실패';

  @override
  String get errorShaderIncompatible =>
      '이 프랙탈은 기기와 호환되지 않습니다. 다른 프랙탈을 사용해 보세요.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return '셰이더를 컴파일하지 못했습니다. 총 $total번 중 $attempt번째 시도입니다.';
  }

  @override
  String get errorSwitchFractal => '프랙탈 바꾸기';

  @override
  String get shaderLabTitle => '셰이더 실험실';

  @override
  String get shaderLabFailed => 'FragmentProgram 불러오기 오류';

  @override
  String get shaderLabLoading => 'FragmentProgram: 불러오는 중…';

  @override
  String get shaderLabLoaded => 'FragmentProgram: 불러오기 완료';

  @override
  String get shaderLabRun => '테스트 실행';

  @override
  String get shaderLabRunning => '실행 중…';

  @override
  String get shaderLabSolid => '1) 단색(Container)';

  @override
  String get shaderLabGradient => '2) 기본 제공 LinearGradient';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title  (어두운 픽셀 비율: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => '셰이더 불러오는 중…';

  @override
  String viewerFourierHint(String action) {
    return '현재 프랙탈을 공간 영역과 주파수 영역에서 살펴보세요. $action';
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
    return '내보낼 이미지가 너무 큽니다. $width×$height 크기는 $limit픽셀을 초과합니다. 더 작은 크기를 선택하세요.';
  }

  @override
  String get performanceTitle => '성능';

  @override
  String get performanceShort => '성능';

  @override
  String get performanceUnavailable => '측정 불가';

  @override
  String get performanceBuild => '빌드';

  @override
  String get performanceRaster => '래스터화';

  @override
  String get performanceTotal => '합계';

  @override
  String get performanceLong => '지연';

  @override
  String get performanceMemory => '메모리';

  @override
  String get performanceExcellent => '매우 좋음';

  @override
  String get performanceGood => '좋음';

  @override
  String get performanceFair => '보통';

  @override
  String get performancePoor => '나쁨';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회',
    );
    return '셰이더 컴파일 $_temp0 감지됨';
  }
}
