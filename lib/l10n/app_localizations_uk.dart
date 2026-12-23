// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Орбіта за мотивами Milnor — Brieskorn';

  @override
  String get milnorGpuOnly =>
      'Для цієї художньої інтерпретації орбіти потрібен шейдерний рендерер. Перегляд на ЦП не підтримується. Замість орбіти інше зображення не показується.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'Найбільше збільшення цього фрактала';

  @override
  String get catalogOption3Fold => 'Трикратна';

  @override
  String get catalogOption6Fold => 'Шестикратна';

  @override
  String get catalogOptionBilateral => 'Двобічна';

  @override
  String get catalogOptionBlueYellowOpponent => 'Синьо-жовтий контраст';

  @override
  String get catalogOptionClassicBubbles => 'Класичні бульбашки';

  @override
  String get catalogOptionCrystalline => 'Кристалічна';

  @override
  String get catalogOptionCube => 'Куб';

  @override
  String get catalogOptionCubicVoids => 'Кубічні порожнини';

  @override
  String get catalogOptionCubicZZz => 'Кубічна z(zz)';

  @override
  String get catalogOptionCubicZzZ => 'Кубічна (zz)z';

  @override
  String get catalogOptionCustom => 'Власний варіант';

  @override
  String get catalogOptionDensity => 'Густина';

  @override
  String get catalogOptionHighContrastMono => 'Контрастний монохром';

  @override
  String get catalogOptionHorseshoe => 'Підкова';

  @override
  String get catalogOptionLazySusan => 'Обертовий диск';

  @override
  String get catalogParamRateSequence => 'Послідовність коефіцієнтів';

  @override
  String get catalogParamRateC => 'Коефіцієнт C';

  @override
  String get lyapunovGpuOnly =>
      'Ця послідовність Ляпунова недоступна на ЦП. Перейдіть на ГП.';

  @override
  String get lazySusanGpuOnly =>
      'Для обертового диска потрібен графічний процесор. Перейдіть на GPU або виберіть іншу варіацію.';

  @override
  String get catalogOptionHydrogenBlue => 'Воднева блакить';

  @override
  String get catalogOptionLinear => 'Лінійна';

  @override
  String get catalogOptionMagmaCore => 'Магматичне ядро';

  @override
  String get catalogOptionNone => 'Немає';

  @override
  String get catalogOptionOctahedron => 'Октаедр';

  @override
  String get catalogOptionOrganic => 'Органічна';

  @override
  String get catalogOptionPearlDrift => 'Дрейф перлин';

  @override
  String get catalogOptionQuadratic => 'Квадратична';

  @override
  String get catalogOptionQuadraticJulia => 'Квадратична Julia';

  @override
  String get catalogOptionSinusoidal => 'Синусоїдна';

  @override
  String get catalogOptionSpectral => 'Спектральна';

  @override
  String get catalogOptionSphere => 'Сфера';

  @override
  String get catalogOptionSpherical => 'Сферична';

  @override
  String get catalogOptionSpiral => 'Спіраль';

  @override
  String get catalogOptionSwirl => 'Вихор';

  @override
  String get catalogOptionTetrahedral => 'Тетраедрична';

  @override
  String get catalogOptionTorus => 'Тор';

  @override
  String get catalogOptionViridisDepth => 'Глибина Viridis';

  @override
  String get catalogOptionWarmCoolRelief => 'Тепло-холодний рельєф';

  @override
  String get catalogParamAImag => 'a (уявна)';

  @override
  String get catalogParamAReal => 'a (дійсна)';

  @override
  String get catalogParamAdvection => 'Адвекція';

  @override
  String get catalogParamAffineScale => 'Афінний масштаб';

  @override
  String get catalogParamAffineWeight => 'Вага афінного перетворення';

  @override
  String get catalogParamAlpha => 'Альфа';

  @override
  String get catalogParamAlphaWeight => 'Вага альфа';

  @override
  String get catalogParamAngularRepeats => 'Кутові повтори';

  @override
  String get catalogParamArchesPerSpan => 'Арок на проліт';

  @override
  String get catalogParamAutomatonMode => 'Режим автомата';

  @override
  String get catalogParamBImag => 'b (уявна)';

  @override
  String get catalogParamBReal => 'b (дійсна)';

  @override
  String get catalogParamBarThickness => 'Товщина смуги';

  @override
  String get catalogParamBaseFrequency => 'Базова частота';

  @override
  String get catalogParamBasinCount => 'Кількість басейнів';

  @override
  String get catalogParamBetaWeight => 'Вага бета';

  @override
  String get catalogParamBirthMask => 'Маска народження';

  @override
  String get catalogParamBranchAngle => 'Кут розгалуження';

  @override
  String get catalogParamBranchDensity => 'Густота гілок';

  @override
  String get catalogParamBranchPoint => 'Точка розгалуження';

  @override
  String get catalogParamBranchRatio => 'Відношення довжин гілок';

  @override
  String get catalogParamBranchScale => 'Масштаб гілок';

  @override
  String get catalogParamBranchSpread => 'Розмах гілок';

  @override
  String get catalogParamBulbPower => 'Степінь цибулини';

  @override
  String get catalogParamC2Imag => 'Уявна частина C2';

  @override
  String get catalogParamC2Real => 'Дійсна частина C2';

  @override
  String get catalogParamCImag => 'Уявна частина C';

  @override
  String get catalogParamCImagLabel => 'C (уявна)';

  @override
  String get catalogParamCReal => 'Дійсна частина C';

  @override
  String get catalogParamCRealLabel => 'C (дійсна)';

  @override
  String get catalogParamCanopySpread => 'Розмах крони';

  @override
  String get catalogParamCellJitter => 'Збурення клітин';

  @override
  String get catalogParamCellScale => 'Масштаб клітин';

  @override
  String get catalogParamCellsPerUnit => 'Клітин на одиницю';

  @override
  String get catalogParamChamberGrowth => 'Ріст камер';

  @override
  String get catalogParamChildDivisor => 'Дільник дочірніх елементів';

  @override
  String get catalogParamChildRatio => 'Пропорція дочірніх елементів';

  @override
  String get catalogParamChildScale => 'Масштаб дочірніх елементів';

  @override
  String get catalogParamChirpPeriod => 'Період зміни частоти';

  @override
  String get catalogParamCircleRadius => 'Радіус кола';

  @override
  String get catalogParamCircles => 'Кола';

  @override
  String get catalogParamCoefficientDecay => 'Згасання коефіцієнтів';

  @override
  String get catalogParamColorCount => 'Кількість кольорів';

  @override
  String get catalogParamColorMode => 'Колірний режим';

  @override
  String get catalogParamColorSpeed => 'Швидкість зміни кольору';

  @override
  String get catalogParamColourCycle => 'Цикл кольорів';

  @override
  String get catalogParamComplexity => 'Складність';

  @override
  String get catalogParamConformalWarp => 'Конформне викривлення';

  @override
  String get catalogParamConstant => 'Стала';

  @override
  String get catalogParamConstantImag => 'Уявна частина сталої';

  @override
  String get catalogParamConstantReal => 'Дійсна частина сталої';

  @override
  String get catalogParamControlSeed => 'Керівне зерно';

  @override
  String get catalogParamCoupling => 'Зв’язок';

  @override
  String get catalogParamCriticalOrbitMode => 'Режим критичної орбіти';

  @override
  String get catalogParamCriticalPerturbation => 'Критичне збурення';

  @override
  String get catalogParamCriticalPointIm => 'Критична точка (Im)';

  @override
  String get catalogParamCriticalPointRe => 'Критична точка (Re)';

  @override
  String get catalogParamCurvature => 'Кривина';

  @override
  String get catalogParamCurveMode => 'Режим кривої';

  @override
  String get catalogParamCutRadius => 'Радіус зрізу';

  @override
  String get catalogParamDamping => 'Згасання';

  @override
  String get catalogParamDeformMode => 'Режим деформації';

  @override
  String get catalogParamDegree => 'Степінь';

  @override
  String get catalogParamDensityGain => 'Підсилення густини';

  @override
  String get catalogParamDepth => 'Глибина';

  @override
  String get catalogParamDiffractionMode => 'Режим дифракції';

  @override
  String get catalogParamDiffusionU => 'Дифузія U';

  @override
  String get catalogParamDiffusionV => 'Дифузія V';

  @override
  String get catalogParamDigitBase => 'Основа системи числення';

  @override
  String get catalogParamDiscSize => 'Розмір диска';

  @override
  String get catalogParamDiscView => 'Вигляд диска';

  @override
  String get catalogParamDiskTilt => 'Нахил диска';

  @override
  String get catalogParamDispersion => 'Дисперсія';

  @override
  String get catalogParamDivergenceAngle => 'Кут розходження';

  @override
  String get catalogParamDomainWarp => 'Викривлення області';

  @override
  String get catalogParamDrosteScale => 'Масштаб Droste';

  @override
  String get catalogParamDualCoupling => 'Подвійний зв’язок';

  @override
  String get catalogParamEchoScale => 'Масштаб відлуння';

  @override
  String get catalogParamEdgeFraction => 'Частка ребра';

  @override
  String get catalogParamEdgeWeight => 'Вага ребра';

  @override
  String get catalogParamEpsilon => 'Епсилон';

  @override
  String get catalogParamEquipotentialBands => 'Еквіпотенціальні смуги';

  @override
  String get catalogParamExponentBase => 'Основа степеня';

  @override
  String get catalogParamExponentN1 => 'Показник n1';

  @override
  String get catalogParamExponentN2 => 'Показник n2';

  @override
  String get catalogParamFamilyMix => 'Поєднання сімейств';

  @override
  String get catalogParamFeedRate => 'Швидкість подачі';

  @override
  String get catalogParamFiberWinding => 'Намотування волокна';

  @override
  String get catalogParamFieldMode => 'Режим поля';

  @override
  String get catalogParamFiligree => 'Філігрань';

  @override
  String get catalogParamFlowStrength => 'Сила потоку';

  @override
  String get catalogParamFoldAxis => 'Вісь згину';

  @override
  String get catalogParamFoldLimit => 'Межа згину';

  @override
  String get catalogParamFoldRotation => 'Поворот згину';

  @override
  String get catalogParamFoldScale => 'Масштаб згину';

  @override
  String get catalogParamFolding => 'Згинання';

  @override
  String get catalogParamFoldingVariant => 'Варіант згинання';

  @override
  String get catalogParamFractalFormula => 'Формула фрактала';

  @override
  String get catalogParamFriction => 'Тертя';

  @override
  String get catalogParamGammaWeight => 'Вага гамма';

  @override
  String get catalogParamGeneratorCount => 'Кількість генераторів';

  @override
  String get catalogParamGraphThickness => 'Товщина графіка';

  @override
  String get catalogParamGratingAperture => 'Апертура ґратки';

  @override
  String get catalogParamGrowthCenter => 'Центр росту';

  @override
  String get catalogParamGrowthSpeed => 'Швидкість росту';

  @override
  String get catalogParamGrowthWidth => 'Ширина зони росту';

  @override
  String get catalogParamHamiltonianEnergy => 'Енергія гамільтонової системи';

  @override
  String get catalogParamInnerScale => 'Внутрішній масштаб';

  @override
  String get catalogParamIntegrationStep => 'Крок інтегрування';

  @override
  String get catalogParamIntermittency => 'Переміжність';

  @override
  String get catalogParamInversionRadius => 'Радіус інверсії';

  @override
  String get catalogParamInvolutionA => 'Інволюція a';

  @override
  String get catalogParamIterationScheme => 'Схема ітерацій';

  @override
  String get catalogParamJuliaCIm => 'Julia: Im c';

  @override
  String get catalogParamJuliaCImaginary => 'Julia: уявна частина c';

  @override
  String get catalogParamJuliaCRe => 'Julia: Re c';

  @override
  String get catalogParamJuliaCReal => 'Julia: дійсна частина c';

  @override
  String get catalogParamJuliaImag => 'Julia: уявна частина';

  @override
  String get catalogParamJuliaMode => 'Режим Julia';

  @override
  String get catalogParamJuliaReal => 'Julia: дійсна частина';

  @override
  String get catalogParamJumpRatio => 'Коефіцієнт стрибка';

  @override
  String get catalogParamJumpiness => 'Стрибкоподібність';

  @override
  String get catalogParamKeepProbability => 'Імовірність збереження';

  @override
  String get catalogParamKernelRadius => 'Радіус ядра';

  @override
  String get catalogParamKeyframePhase => 'Фаза ключового кадру';

  @override
  String get catalogParamKillRate => 'Швидкість розпаду';

  @override
  String get catalogParamKnotTurns => 'Витки вузла';

  @override
  String get catalogParamLacunarity => 'Лакунарність';

  @override
  String get catalogParamLambdaIm => 'Лямбда (Im)';

  @override
  String get catalogParamLambdaRe => 'Лямбда (Re)';

  @override
  String get catalogParamLatticeDensity => 'Щільність ґратки';

  @override
  String get catalogParamLatticeMode => 'Режим ґратки';

  @override
  String get catalogParamLatticeScale => 'Масштаб ґратки';

  @override
  String get catalogParamLensMass => 'Маса лінзи';

  @override
  String get catalogParamLineThickness => 'Товщина лінії';

  @override
  String get catalogParamLineWeight => 'Вага лінії';

  @override
  String get catalogParamLoxodromicTwist => 'Локсодромічне скручення';

  @override
  String get catalogParamMapVariant => 'Варіант відображення';

  @override
  String get catalogParamMinEscapeIterations => 'Мін. ітерацій до виходу';

  @override
  String get catalogParamMirrorFolds => 'Дзеркальні згини';

  @override
  String get catalogParamMobiusP => 'Параметр Möbius p';

  @override
  String get catalogParamMobiusQ => 'Параметр Möbius q';

  @override
  String get catalogParamMobiusR => 'Параметр Möbius r';

  @override
  String get catalogParamMobiusS => 'Параметр Möbius s';

  @override
  String get catalogParamMode => 'Режим';

  @override
  String get catalogParamModulus => 'Модуль';

  @override
  String get catalogParamModulusK => 'Модуль k';

  @override
  String get catalogParamMomentumKickL => 'Поштовх за імпульсом L';

  @override
  String get catalogParamMortality => 'Смертність';

  @override
  String get catalogParamMosaicMode => 'Режим мозаїки';

  @override
  String get catalogParamMotifIdentityFixed => 'Тип мотиву (сталий)';

  @override
  String get catalogParamMotionRate => 'Швидкість руху';

  @override
  String get catalogParamMultiplier => 'Множник';

  @override
  String get catalogParamNesting => 'Вкладеність';

  @override
  String get catalogParamNewtonDamping => 'Демпфування Newton';

  @override
  String get catalogParamNodalSharpness => 'Чіткість вузлів';

  @override
  String get catalogParamNomeQ => 'Еліптичний ном q';

  @override
  String get catalogParamOffsetImag => 'Уявна частина зсуву';

  @override
  String get catalogParamOffsetReal => 'Дійсна частина зсуву';

  @override
  String get catalogParamOrbitDwell => 'Час перебування на орбіті';

  @override
  String get catalogParamOrbitSeedIm => 'Початок орбіти (Im)';

  @override
  String get catalogParamOrbitSeedRe => 'Початок орбіти (Re)';

  @override
  String get catalogParamOrbitalScale => 'Масштаб орбіти';

  @override
  String get catalogParamOrder => 'Порядок';

  @override
  String get catalogParamOrderNu => 'Порядок (nu)';

  @override
  String get catalogParamOuterNoise => 'Зовнішній шум';

  @override
  String get catalogParamPackingScale => 'Масштаб пакування';

  @override
  String get catalogParamPaletteShift => 'Зсув палітри';

  @override
  String get catalogParamPathMode => 'Режим шляху';

  @override
  String get catalogParamPatternScale => 'Масштаб візерунка';

  @override
  String get catalogParamPearlRadius => 'Радіус перлини';

  @override
  String get catalogParamPetalCount => 'Кількість пелюсток';

  @override
  String get catalogParamPhase => 'Фаза';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix: уявна частина c';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix: дійсна частина c';

  @override
  String get catalogParamPhoenixDegree => 'Степінь Phoenix';

  @override
  String get catalogParamPhoenixFeedback => 'Зворотний зв’язок Phoenix';

  @override
  String get catalogParamPlaneAngleA => 'Кут площини A';

  @override
  String get catalogParamPlaneAngleB => 'Кут площини B';

  @override
  String get catalogParamPlantDiffusion => 'Дифузія рослин';

  @override
  String get catalogParamPoints => 'Точки';

  @override
  String get catalogParamPolygonSides => 'Сторони багатокутника';

  @override
  String get catalogParamPolygonSidesP => 'Сторони багатокутника p';

  @override
  String get catalogParamPolygonSpread => 'Розкид багатокутників';

  @override
  String get catalogParamPolygonsPerVertexQ => 'Багатокутників на вершину q';

  @override
  String get catalogParamPolylogOrder => 'Порядок полілогарифма';

  @override
  String get catalogParamPolynomial => 'Многочлен';

  @override
  String get catalogParamPolynomialDegree => 'Степінь многочлена';

  @override
  String get catalogParamPolynomialOrder => 'Порядок многочлена';

  @override
  String get catalogParamPositionKickK => 'Поштовх за координатою K';

  @override
  String get catalogParamPowerD => 'Степінь (d)';

  @override
  String get catalogParamPowerM => 'Степінь m';

  @override
  String get catalogParamPowerN => 'Степінь n';

  @override
  String get catalogParamPredation => 'Хижацтво';

  @override
  String get catalogParamPredatorDeath => 'Смертність хижаків';

  @override
  String get catalogParamPredatorDiffusion => 'Дифузія хижаків';

  @override
  String get catalogParamPresetScale => 'Масштаб набору';

  @override
  String get catalogParamPreyDiffusion => 'Дифузія здобичі';

  @override
  String get catalogParamPreyGrowth => 'Приріст здобичі';

  @override
  String get catalogParamPrimeP => 'Просте число p';

  @override
  String get catalogParamQDeformation => 'q-деформація';

  @override
  String get catalogParamQuasiFuchsianBend => 'Квазіфуксів вигин';

  @override
  String get catalogParamQuasiperiodicForcing => 'Квазіперіодичний вплив';

  @override
  String get catalogParamRadialRepeats => 'Радіальні повтори';

  @override
  String get catalogParamRadialSymmetry => 'Радіальна симетрія';

  @override
  String get catalogParamRadiusRatio => 'Відношення радіусів';

  @override
  String get catalogParamRainfall => 'Опади';

  @override
  String get catalogParamRandomSeed => 'Зерно генератора';

  @override
  String get catalogParamRayDensity => 'Щільність променів';

  @override
  String get catalogParamRaySteps => 'Кроки вздовж променя';

  @override
  String get catalogParamRecursiveDetail => 'Деталізація рекурсії';

  @override
  String get catalogParamRefractoryPeriod => 'Рефрактерний період';

  @override
  String get catalogParamRelaxation => 'Релаксація';

  @override
  String get catalogParamResonanceMode => 'Режим резонансу';

  @override
  String get catalogParamRiddleScale => 'Масштаб решета';

  @override
  String get catalogParamRidgeMix => 'Домішка гребенів';

  @override
  String get catalogParamRingCount => 'Кількість кілець';

  @override
  String get catalogParamRingRadius => 'Радіус кільця';

  @override
  String get catalogParamRingsPerRing => 'Кілець на кільце';

  @override
  String get catalogParamRotationPhase => 'Фаза обертання';

  @override
  String get catalogParamRotationRate => 'Швидкість обертання';

  @override
  String get catalogParamRotationTurns => 'Поворот (оберти)';

  @override
  String get catalogParamRoughness => 'Шорсткість';

  @override
  String get catalogParamRule => 'Правило';

  @override
  String get catalogParamSampleRadius => 'Радіус вибірки';

  @override
  String get catalogParamSamples => 'Кількість вибірок';

  @override
  String get catalogParamScale => 'Масштаб';

  @override
  String get catalogParamSectionRoll => 'Поворот перерізу';

  @override
  String get catalogParamSeed => 'Зерно';

  @override
  String get catalogParamSeedImaginary => 'Уявна частина зерна';

  @override
  String get catalogParamSeedReal => 'Дійсна частина зерна';

  @override
  String get catalogParamSeedSize => 'Розмір зерна';

  @override
  String get catalogParamSeeds => 'Зерна';

  @override
  String get catalogParamSeriesTerms => 'Члени ряду';

  @override
  String get catalogParamSeriesWeight => 'Вага ряду';

  @override
  String get catalogParamSettleSteps => 'Кроки стабілізації';

  @override
  String get catalogParamShading => 'Затінення';

  @override
  String get catalogParamShape => 'Форма';

  @override
  String get catalogParamShapeScale => 'Масштаб форми';

  @override
  String get catalogParamSharpness => 'Чіткість';

  @override
  String get catalogParamSides => 'Сторони';

  @override
  String get catalogParamSpeedFactor => 'Коефіцієнт швидкості';

  @override
  String get catalogParamSphereRadius => 'Радіус сфери';

  @override
  String get catalogParamSpin => 'Спін';

  @override
  String get catalogParamSpiralArmsA => 'Рукави спіралі A';

  @override
  String get catalogParamSpiralArmsB => 'Рукави спіралі B';

  @override
  String get catalogParamStarPoints => 'Промені зірки';

  @override
  String get catalogParamStates => 'Стани';

  @override
  String get catalogParamStopChance => 'Імовірність зупинки';

  @override
  String get catalogParamSturmianSlope => 'Нахил послідовності Sturm';

  @override
  String get catalogParamSubstitutionSequence => 'Послідовність підстановок';

  @override
  String get catalogParamSurvivalMask => 'Маска виживання';

  @override
  String get catalogParamSymmetry => 'Симетрія';

  @override
  String get catalogParamSymmetryM => 'Симетрія m';

  @override
  String get catalogParamSymmetryOrder => 'Порядок симетрії';

  @override
  String get catalogParamSystemVariant => 'Варіант системи';

  @override
  String get catalogParamTermAAmplitude => 'Амплітуда члена A';

  @override
  String get catalogParamTermAPower => 'Степінь члена A';

  @override
  String get catalogParamTermDAmplitude => 'Амплітуда члена D';

  @override
  String get catalogParamTermDPower => 'Степінь члена D';

  @override
  String get catalogParamTermGAmplitude => 'Амплітуда члена G';

  @override
  String get catalogParamTermGPower => 'Степінь члена G';

  @override
  String get catalogParamThetaFamily => 'Сімейство тета-функцій';

  @override
  String get catalogParamThreshold => 'Поріг';

  @override
  String get catalogParamThueMorseRows => 'Рядки Thue-Morse';

  @override
  String get catalogParamTileMotif => 'Мотив плитки';

  @override
  String get catalogParamTilePhase => 'Фаза плитки';

  @override
  String get catalogParamTileScale => 'Масштаб плитки';

  @override
  String get catalogParamTileShape => 'Форма плитки';

  @override
  String get catalogParamTilesAroundVertex => 'Плиток навколо вершини';

  @override
  String get catalogParamTilt => 'Нахил';

  @override
  String get catalogParamTipScale => 'Масштаб кінчика';

  @override
  String get catalogParamTongueMode => 'Режим язика';

  @override
  String get catalogParamTraceImag => 'Уявна частина сліду';

  @override
  String get catalogParamTraceReal => 'Дійсна частина сліду';

  @override
  String get catalogParamTrackedRoot => 'Відстежуваний корінь';

  @override
  String get catalogParamTrapImag => 'Пастка (уявна частина)';

  @override
  String get catalogParamTrapMode => 'Режим пастки';

  @override
  String get catalogParamTrapReal => 'Пастка (дійсна частина)';

  @override
  String get catalogParamTurnsPerTurn => 'Витків на виток';

  @override
  String get catalogParamTwist => 'Скручення';

  @override
  String get catalogParamVariant => 'Варіант';

  @override
  String get catalogParamVariant0Pascal1Ulam => 'Варіант (0 Pascal, 1 Ulam)';

  @override
  String get catalogParamVariation => 'Варіація';

  @override
  String get catalogParamVertices => 'Вершини';

  @override
  String get catalogParamViewMode => 'Режим перегляду';

  @override
  String get catalogParamVolumeSteps => 'Кроки за об’ємом';

  @override
  String get catalogParamWalkerJitter => 'Збурення блукання';

  @override
  String get catalogParamWarpStrength => 'Сила викривлення';

  @override
  String get catalogParamWaterDiffusion => 'Дифузія води';

  @override
  String get catalogParamWindowAngle => 'Кут вікна';

  @override
  String get catalogParamWireScale => 'Масштаб дроту';

  @override
  String get catalogParamWireWidth => 'Товщина дроту';

  @override
  String get catalogParamYScale => 'Масштаб за y';

  @override
  String get catalogPreset3DFractalRelief => 'Тривимірний фрактальний рельєф';

  @override
  String get catalogPresetAngryRelief => 'Гнівний рельєф';

  @override
  String get catalogPresetArmada => 'Армада';

  @override
  String get catalogPresetAshFlame => 'Попіл і полум’я';

  @override
  String get catalogPresetAsymmetricN5M2 => 'Асиметрія (n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => 'Північне сяйво';

  @override
  String get catalogPresetAxis => 'Вісь';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Рельєф Barnsley J1';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Рельєф Barnsley J2';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Рельєф Barnsley J3';

  @override
  String get catalogPresetBasReliefDawn => 'Барельєф: світанок';

  @override
  String get catalogPresetBasReliefDusk => 'Барельєф: сутінки';

  @override
  String get catalogPresetBasReliefForge => 'Барельєф: кузня';

  @override
  String get catalogPresetBasReliefHull => 'Барельєф: корпус';

  @override
  String get catalogPresetBasReliefIron => 'Барельєф: залізо';

  @override
  String get catalogPresetBasReliefJade => 'Барельєф: нефрит';

  @override
  String get catalogPresetBasReliefKnot => 'Барельєф: вузол';

  @override
  String get catalogPresetBasReliefMoonlit => 'Барельєф: місячне сяйво';

  @override
  String get catalogPresetBasReliefPlains => 'Барельєф: рівнини';

  @override
  String get catalogPresetBasReliefQuad => 'Барельєф: четвірка';

  @override
  String get catalogPresetBasReliefQuint => 'Барельєф: п’ятірка';

  @override
  String get catalogPresetBasReliefSeahorse => 'Барельєф: морський коник';

  @override
  String get catalogPresetBasReliefStampede => 'Барельєф: панічна втеча';

  @override
  String get catalogPresetBasReliefStorm => 'Барельєф: буря';

  @override
  String get catalogPresetBasReliefSunrise => 'Барельєф: схід сонця';

  @override
  String get catalogPresetBasReliefTrine => 'Барельєф: трійця';

  @override
  String get catalogPresetBicomplexRelief => 'Бікомплексний рельєф';

  @override
  String get catalogPresetBiomorphRelief => 'Рельєф біоморфа';

  @override
  String get catalogPresetBlaschkeRelief => 'Рельєф Blaschke';

  @override
  String get catalogPresetBoundaryGlow => 'Сяйво межі';

  @override
  String get catalogPresetBoundedSphere => 'Обмежена сфера';

  @override
  String get catalogPresetBranching => 'Галуження';

  @override
  String get catalogPresetBreathingForm => 'Форма, що дихає';

  @override
  String get catalogPresetBulbilCluster => 'Гроно цибулинок';

  @override
  String get catalogPresetBulletShotRelief => 'Рельєф пострілу';

  @override
  String get catalogPresetBurningShipD100 => 'Палаючий корабель d=10.0';

  @override
  String get catalogPresetBurningShipD110 => 'Палаючий корабель d=11.0';

  @override
  String get catalogPresetBurningShipD120 => 'Палаючий корабель d=12.0';

  @override
  String get catalogPresetBurningShipD15 => 'Палаючий корабель d=1.5';

  @override
  String get catalogPresetBurningShipD25 => 'Палаючий корабель d=2.5';

  @override
  String get catalogPresetBurningShipD30 => 'Палаючий корабель d=3.0';

  @override
  String get catalogPresetBurningShipD40 => 'Палаючий корабель d=4.0';

  @override
  String get catalogPresetBurningShipD50 => 'Палаючий корабель d=5.0';

  @override
  String get catalogPresetBurningShipD60 => 'Палаючий корабель d=6.0';

  @override
  String get catalogPresetBurningShipD70 => 'Палаючий корабель d=7.0';

  @override
  String get catalogPresetBurningShipD80 => 'Палаючий корабель d=8.0';

  @override
  String get catalogPresetBurningShipD90 => 'Палаючий корабель d=9.0';

  @override
  String get catalogPresetCactusRelief => 'Рельєф кактуса';

  @override
  String get catalogPresetCantorCircles => 'Кола Cantor';

  @override
  String get catalogPresetCarRoadRelief => 'Рельєф автошляху';

  @override
  String get catalogPresetCathedral => 'Собор';

  @override
  String get catalogPresetChebyshevRelief => 'Рельєф Chebyshev';

  @override
  String get catalogPresetClassicBulb => 'Класична цибулина';

  @override
  String get catalogPresetClassicM3 => 'Класика m=3';

  @override
  String get catalogPresetCleanY20 => 'Чистий Y20';

  @override
  String get catalogPresetCloseUp => 'Зблизька';

  @override
  String get catalogPresetCollatzRelief => 'Рельєф Collatz';

  @override
  String get catalogPresetCompactWirebox => 'Компактний каркас';

  @override
  String get catalogPresetContusedFieldsRelief => 'Рельєф зранених полів';

  @override
  String get catalogPresetCoralReef => 'Кораловий риф';

  @override
  String get catalogPresetCoshRelief => 'Рельєф гіперболічного косинуса';

  @override
  String get catalogPresetCosineRelief => 'Косинусний рельєф';

  @override
  String get catalogPresetCosmicRebirth => 'Космічне відродження';

  @override
  String get catalogPresetCosmicWeb => 'Космічна павутина';

  @override
  String get catalogPresetCowlickRelief => 'Рельєф вихору волосся';

  @override
  String get catalogPresetCrazybrotRelief => 'Рельєф Crazybrot';

  @override
  String get catalogPresetCrossBasins => 'Хрестові басейни';

  @override
  String get catalogPresetCrystal => 'Кристал';

  @override
  String get catalogPresetCrystalCathedral => 'Кришталевий собор';

  @override
  String get catalogPresetCrystalPyramid => 'Кришталева піраміда';

  @override
  String get catalogPresetCubicBasins => 'Кубічні басейни';

  @override
  String get catalogPresetCurvatureBands => 'Смуги кривини';

  @override
  String get catalogPresetCurvatureRelief => 'Рельєф кривини';

  @override
  String get catalogPresetCymbalLace => 'Мереживо тарілок';

  @override
  String get catalogPresetDamagedDoubleBrotRelief =>
      'Рельєф пошкодженого DoubleBrot';

  @override
  String get catalogPresetDecagonalBoundary => 'Десятикутна межа';

  @override
  String get catalogPresetDeepOcean => 'Глибокий океан';

  @override
  String get catalogPresetDeepSeaWreck => 'Затонулий корабель на глибині';

  @override
  String get catalogPresetDeepSlice => 'Глибокий зріз';

  @override
  String get catalogPresetDeepSpiral => 'Глибока спіраль';

  @override
  String get catalogPresetDeepTrap => 'Глибока пастка';

  @override
  String get catalogPresetDendrite => 'Дендрит';

  @override
  String get catalogPresetDendriteGrowth => 'Ріст дендрита';

  @override
  String get catalogPresetDenseStripe => 'Щільна смуга';

  @override
  String get catalogPresetDouadyRabbit => 'Кролик Douady';

  @override
  String get catalogPresetDragonGlow => 'Сяйво дракона';

  @override
  String get catalogPresetDragonRelief => 'Рельєф дракона';

  @override
  String get catalogPresetDragonSBreath => 'Подих дракона';

  @override
  String get catalogPresetDrillRelief => 'Рельєф свердла';

  @override
  String get catalogPresetDruidRelief => 'Рельєф друїда';

  @override
  String get catalogPresetDuckyRelief => 'Рельєф каченяти';

  @override
  String get catalogPresetEatenRelief => 'Над’їдений рельєф';

  @override
  String get catalogPresetElectricStorm => 'Гроза';

  @override
  String get catalogPresetElephantValley => 'Долина слонів';

  @override
  String get catalogPresetEmberGlow => 'Жар вугілля';

  @override
  String get catalogPresetEmberKnot => 'Вузол із жарин';

  @override
  String get catalogPresetEmberVault => 'Вогняне склепіння';

  @override
  String get catalogPresetEmbossedJulia => 'Карбована Julia';

  @override
  String get catalogPresetEmbossedPhoenix => 'Карбований Phoenix';

  @override
  String get catalogPresetEmission => 'Випромінювання';

  @override
  String get catalogPresetExactOverlap => 'Точний збіг';

  @override
  String get catalogPresetExponentialRelief => 'Експоненційний рельєф';

  @override
  String get catalogPresetFatouRelief => 'Рельєф Fatou';

  @override
  String get catalogPresetFeatherRelief => 'Рельєф пера';

  @override
  String get catalogPresetFeatheredWings => 'Крила з пір’ям';

  @override
  String get catalogPresetFilamentJuliaRelief => 'Нитковий рельєф Julia';

  @override
  String get catalogPresetFilamentRelief => 'Нитковий рельєф';

  @override
  String get catalogPresetFilamentStorm => 'Буря ниток';

  @override
  String get catalogPresetFineDetail => 'Дрібні деталі';

  @override
  String get catalogPresetFirePentagon => 'Вогняний п’ятикутник';

  @override
  String get catalogPresetFirebird => 'Жар-птиця';

  @override
  String get catalogPresetFishRelief => 'Рельєф риби';

  @override
  String get catalogPresetFlameRelief => 'Рельєф полум’я';

  @override
  String get catalogPresetFoldRelief => 'Складчастий рельєф';

  @override
  String get catalogPresetFoldedSpace => 'Складений простір';

  @override
  String get catalogPresetFullSet => 'Уся множина';

  @override
  String get catalogPresetGhostShip => 'Корабель-привид';

  @override
  String get catalogPresetGlynnRelief => 'Рельєф Glynn';

  @override
  String get catalogPresetGoldenBubbles => 'Золоті бульбашки';

  @override
  String get catalogPresetGoldenOrnaments => 'Золоті орнаменти';

  @override
  String get catalogPresetHalfPowerRelief => 'Рельєф степеня ½';

  @override
  String get catalogPresetHerdRelief => 'Рельєф стада';

  @override
  String get catalogPresetHornRelief => 'Рельєф рога';

  @override
  String get catalogPresetHorseshoeKaleidoscope => 'Калейдоскоп підков';

  @override
  String get catalogPresetIceCrystal => 'Кристал льоду';

  @override
  String get catalogPresetIceLantern => 'Крижаний ліхтар';

  @override
  String get catalogPresetInfernoBox => 'Пекельна скриня';

  @override
  String get catalogPresetInfernoCore => 'Пекельне ядро';

  @override
  String get catalogPresetInverseMandelbrotRelief =>
      'Рельєф оберненої множини Mandelbrot';

  @override
  String get catalogPresetJuliaFilaments => 'Нитки Julia';

  @override
  String get catalogPresetLaceRosette => 'Мереживна розетка';

  @override
  String get catalogPresetLambdaRelief => 'Рельєф лямбди';

  @override
  String get catalogPresetLambertWRelief => 'Рельєф Lambert W';

  @override
  String get catalogPresetLatticeCrown => 'Корона з ґратки';

  @override
  String get catalogPresetLichenPattern => 'Візерунок лишайника';

  @override
  String get catalogPresetLightningRelief => 'Рельєф блискавки';

  @override
  String get catalogPresetLightningStrike => 'Удар блискавки';

  @override
  String get catalogPresetLightningTree => 'Дерево блискавок';

  @override
  String get catalogPresetMagnetIIRelief => 'Рельєф Magnet II';

  @override
  String get catalogPresetMagnetRelief => 'Рельєф Magnet';

  @override
  String get catalogPresetMandalaFence => 'Огорожа з мандал';

  @override
  String get catalogPresetManowarRelief => 'Рельєф Manowar';

  @override
  String get catalogPresetMastRigging => 'Щогла й такелаж';

  @override
  String get catalogPresetMembraneGlow => 'Сяйво мембрани';

  @override
  String get catalogPresetMidnightPhoenix => 'Опівнічний Phoenix';

  @override
  String get catalogPresetMiniMandelbrot => 'Мініатюра Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => 'Дзеркальний рельєф';

  @override
  String get catalogPresetNecklaceRelief => 'Рельєф намиста';

  @override
  String get catalogPresetNecklaceRing => 'Кільце намиста';

  @override
  String get catalogPresetNeonVoyage => 'Неонова подорож';

  @override
  String get catalogPresetNovaClassic => 'Класична Nova';

  @override
  String get catalogPresetNovaSpiral => 'Спіраль Nova';

  @override
  String get catalogPresetOcticBoundary => 'Межа восьмого степеня';

  @override
  String get catalogPresetOcticCrown => 'Корона восьмого степеня';

  @override
  String get catalogPresetOpeningRosette => 'Розетка розкривається';

  @override
  String get catalogPresetOrganicFlow => 'Органічний потік';

  @override
  String get catalogPresetOverRelaxed => 'Верхня релаксація';

  @override
  String get catalogPresetPearlNecklace => 'Перлове намисто';

  @override
  String get catalogPresetPentagonalBasins => 'П’ятикутні басейни';

  @override
  String get catalogPresetPlane2070 => 'Площина 20/70';

  @override
  String get catalogPresetPlane35115 => 'Площина 35/115';

  @override
  String get catalogPresetPlane7020 => 'Площина 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'Шар плазми';

  @override
  String get catalogPresetPlateFigure => 'Фігура на пластині';

  @override
  String get catalogPresetPowerSumRelief => 'Рельєф суми степенів';

  @override
  String get catalogPresetPrairieThunder => 'Грім над прерією';

  @override
  String get catalogPresetPrisonRelief => 'Рельєф в’язниці';

  @override
  String get catalogPresetQuadSymmetry => 'Чотирикратна симетрія';

  @override
  String get catalogPresetQuadraticBody => 'Квадратичне тіло';

  @override
  String get catalogPresetQuantumJellyfish => 'Квантова медуза';

  @override
  String get catalogPresetQuarticAttraction => 'Притягання четвертого степеня';

  @override
  String get catalogPresetQuarticRings => 'Кільця четвертого степеня';

  @override
  String get catalogPresetQuaternionRelief => 'Кватерніонний рельєф';

  @override
  String get catalogPresetRationalMapRelief =>
      'Рельєф раціонального відображення';

  @override
  String get catalogPresetRationalRelief => 'Раціональний рельєф';

  @override
  String get catalogPresetRauzyWindow => 'Вікно Rauzy';

  @override
  String get catalogPresetRelaxed => 'З релаксацією';

  @override
  String get catalogPresetRelaxedQuartic => 'Четвертий степінь із релаксацією';

  @override
  String get catalogPresetRelief => 'Рельєф ℘';

  @override
  String get catalogPresetReliefGlow => 'Сяйво рельєфу';

  @override
  String get catalogPresetRising => 'Підйом';

  @override
  String get catalogPresetRookMod2 => 'Тура mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'Сапфіровий чотирилисник';

  @override
  String get catalogPresetSeahorseValley => 'Долина морських коників';

  @override
  String get catalogPresetSharkFinRelief => 'Рельєф акулячого плавця';

  @override
  String get catalogPresetSiegelDisk => 'Диск Siegel';

  @override
  String get catalogPresetSimonbrotRelief => 'Рельєф Simonbrot';

  @override
  String get catalogPresetSinZ2Relief => 'Рельєф sin(z²)';

  @override
  String get catalogPresetSineMandelbrotRelief => 'Синусний рельєф Mandelbrot';

  @override
  String get catalogPresetSineRelief => 'Синусний рельєф';

  @override
  String get catalogPresetSingularityRelief => 'Рельєф сингулярності';

  @override
  String get catalogPresetSinhRelief => 'Рельєф гіперболічного синуса';

  @override
  String get catalogPresetSolarFlare => 'Сонячний спалах';

  @override
  String get catalogPresetSpaceFractalRelief => 'Рельєф просторового фрактала';

  @override
  String get catalogPresetSpiderRelief => 'Рельєф павука';

  @override
  String get catalogPresetSpikyVariant => 'Шпичастий варіант';

  @override
  String get catalogPresetSpiralArms => 'Рукави спіралі';

  @override
  String get catalogPresetSpiralGalaxy => 'Спіральна галактика';

  @override
  String get catalogPresetSpiralWeb => 'Спіральна павутина';

  @override
  String get catalogPresetSplitComplexRelief => 'Подвійно-комплексний рельєф';

  @override
  String get catalogPresetSquareLattice => 'Квадратна ґратка';

  @override
  String get catalogPresetSquaresMod2 => 'Квадрати mod 2';

  @override
  String get catalogPresetStoneFold => 'Кам’яна складка';

  @override
  String get catalogPresetStripeRelief => 'Смугастий рельєф';

  @override
  String get catalogPresetSwirlTriad => 'Тріада вихорів';

  @override
  String get catalogPresetSymmetric => 'Симетрія';

  @override
  String get catalogPresetSymmetricN3M3 => 'Симетрія (n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'Рельєф TIA';

  @override
  String get catalogPresetTalisRelief => 'Рельєф Talis';

  @override
  String get catalogPresetTangentRelief => 'Тангенсний рельєф';

  @override
  String get catalogPresetTanhRelief => 'Рельєф гіперболічного тангенса';

  @override
  String get catalogPresetTessarineRelief => 'Тесаринний рельєф';

  @override
  String get catalogPresetTetrationRelief => 'Рельєф тетрації';

  @override
  String get catalogPresetTheVessel => 'Судно';

  @override
  String get catalogPresetThreeBasins => 'Три басейни';

  @override
  String get catalogPresetThreeRoots => 'Три корені';

  @override
  String get catalogPresetToroidalFold => 'Тороїдальна складка';

  @override
  String get catalogPresetTrefoilBasins => 'Басейни трилисника';

  @override
  String get catalogPresetTripleHorn => 'Потрійний ріг';

  @override
  String get catalogPresetTwinHourglass => 'Подвійний пісковий годинник';

  @override
  String get catalogPresetTwoAndHalfRelief => 'Рельєф «Два з половиною»';

  @override
  String get catalogPresetUndefinedRelief => 'Невизначений рельєф';

  @override
  String get catalogPresetVaseRelief => 'Рельєф вази';

  @override
  String get catalogPresetVeil => 'Серпанок';

  @override
  String get catalogPresetVioletCathedral => 'Фіолетовий собор';

  @override
  String get catalogPresetVioletShell => 'Фіолетова мушля';

  @override
  String get catalogPresetVirialRelief => 'Віріальний рельєф';

  @override
  String get catalogPresetVolcanicAsh => 'Вулканічний попіл';

  @override
  String get catalogPresetWeierstrassRelief => 'Рельєф Weierstrass';

  @override
  String get catalogPresetWhiteCore => 'Біле ядро';

  @override
  String get catalogPresetWovenShell => 'Плетена мушля';

  @override
  String get catalogPresetZetaRelief => 'Рельєф дзета-функції';

  @override
  String get catalogPresetZirconZityRelief => 'Рельєф Zircon Zity';

  @override
  String get catalogTitle34LifeB34S34 => 'Життя на 3/4 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'Просторове пакування сфер Apollonius';

  @override
  String get catalogTitleAbelianSandpile => 'Абелева піщана купа';

  @override
  String get catalogTitleAirplaneJulia => 'Julia: літак';

  @override
  String get catalogTitleAizawaAttractor => 'Атрактор Aizawa';

  @override
  String get catalogTitleAlternatedIteration => 'Почергові ітерації';

  @override
  String get catalogTitleAmazingBox => 'Дивовижна скриня';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Мозаїка Ammann-Beenker';

  @override
  String get catalogTitleAnnealB4678S35678 => 'Відпал B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'Анти-Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Сітка кіл Apollonius';

  @override
  String get catalogTitleArneodoAttractor => 'Атрактор Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'Відображення кота Arnold';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'Язики Arnold / відображення кола';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Фрактал Arnoux-Rauzy';

  @override
  String get catalogTitleAstralSigilLoom => 'Верстат астральних знаків';

  @override
  String get catalogTitleAstroidFractal => 'Фрактал астроїди';

  @override
  String get moduleDla3d => 'Тривимірна агрегація, обмежена дифузією';

  @override
  String get dlaSites => 'Вузли';

  @override
  String get dlaBudget => 'Межа кроків';

  @override
  String get dlaTruncated => 'Досягнуто межі кроків';

  @override
  String get mathDla3d =>
      'На скінченній ґратці частинки рухаються випадково і прилипають до сусідніх граней.';

  @override
  String get moduleCubicQuaternionJulia =>
      'Кубічна множина Жуліа на кватерніонах';

  @override
  String get mathFiniteConstruction =>
      'Скінченна побудова, а не нескінченний фрактал.';

  @override
  String get mathOrbitSample =>
      'Показано лише скінченну вибірку точок однієї орбіти.';

  @override
  String get mathSeparatedCircles =>
      'Сусідні кола розділені проміжком і не дотикаються.';

  @override
  String get mathPixelOrbitLimits =>
      'З кожного пікселя починається скінченна орбіта. Зображення не показує весь атрактор.';

  @override
  String get mathSteffensen => 'Метод Стеффенсена';

  @override
  String get mathElementaryLimits =>
      'Лише правила 90 і 150 використовують формули в замкненому вигляді. Решта використовують текстури.';

  @override
  String get mathRuleTexture =>
      'Шейдер малює процедурну текстуру, а не еволюцію за цим правилом.';

  @override
  String get mathZetaNewtonLimits =>
      'Наближення дзета-функції скінченною кількістю членів ряду; колір не доводить збіжності';

  @override
  String get mathAizawaLimits =>
      'На площину проєктуються шість коротких траєкторій, обчислених чисельно.';

  @override
  String get mathRayMarching => 'Покрокове просування променя';

  @override
  String get mathRayMarchingLimits =>
      'Під час покрокового просування променя відстань оцінюють із фіксованим обмеженням кількості ітерацій.';

  @override
  String get mathCubicQuaternionLimits =>
      'Роздільність обмежена. Деталі, тонші за один крок променя, можуть зникати.';

  @override
  String get moduleMengerSection => 'Переріз чотиривимірної губки Менгера';

  @override
  String get paramMengerSlice => 'Переріз k';

  @override
  String get mathMengerSection =>
      'На кожному рівні не більше однієї трійкової цифри може дорівнювати 1. Кути завжди залишаються. Якщо нічого не видно, скиньте вигляд.';

  @override
  String get moduleBakerMap => 'Відображення пекаря (одиничний квадрат)';

  @override
  String get mathBakerLimits =>
      'Розтягування й укладання шарами. Червоний і зелений показують кінцеві координати. Точки поза квадратом не відображаються.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'Відображення пекаря / блукаючої області';

  @override
  String get catalogTitleBarnsleyFern => 'Папороть Barnsley';

  @override
  String get catalogTitleBasilicaJulia => 'Julia: базиліка';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'Ентропія басейнів / карта невизначеності';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Килим Bedford-McMullen';

  @override
  String get catalogTitleBenesiFractal => 'Фрактал Benesi';

  @override
  String get catalogTitleBesselZeroField => 'Поле нулів функції Bessel';

  @override
  String get catalogTitleBicomplexMandelbrot => 'Бікомплексний Mandelbrot';

  @override
  String get catalogTitleBifurcationDiagramExplorer =>
      'Перегляд біфуркаційної діаграми';

  @override
  String get catalogTitleBiomorph => 'Біоморф';

  @override
  String get catalogTitleBlaschkeProduct => 'Добуток Blaschke';

  @override
  String get catalogTitleBogdanovMap => 'Відображення Bogdanov';

  @override
  String get catalogTitleBoualiAttractor => 'Атрактор Bouali';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'Степінь із вибором гілки z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'Степінь із вибором гілки z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'Степінь із вибором гілки z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'Степінь із вибором гілки z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'Степінь із вибором гілки z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'Степінь із вибором гілки z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'Степінь із вибором гілки z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'Степінь із вибором гілки z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'Степінь із вибором гілки z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => 'Гіллясте 3D-дерево';

  @override
  String get catalogTitleBrianSBrain => 'Мозок Brian';

  @override
  String get catalogTitleBroccoliJulia => 'Julia: броколі';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot (наближення)';

  @override
  String get catalogTitleBuddhabrotFull => 'Повний Buddhabrot';

  @override
  String get catalogTitleBuffaloCubic => 'Кубічний Buffalo';

  @override
  String get catalogTitleBuffaloCubicJulia => 'Кубічна Julia Buffalo';

  @override
  String get catalogTitleBuffaloPower7 => 'Buffalo сьомого степеня';

  @override
  String get catalogTitleBugsB3567S15678 => 'Жуки B3567/S15678';

  @override
  String get catalogTitleBulbils => 'Цибулинки';

  @override
  String get catalogTitleBulletShot => 'Постріл';

  @override
  String get catalogTitleBurkeShawAttractor => 'Атрактор Burke-Shaw';

  @override
  String get catalogTitleBurningShip4 => 'Палаючий корабель ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'Палаючий корабель⁴ Julia';

  @override
  String get catalogTitleBurningShip5 => 'Палаючий корабель ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'Палаючий корабель⁵ Julia';

  @override
  String get catalogTitleBurningShip6 => 'Палаючий корабель⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'Палаючий корабель⁶ Julia';

  @override
  String get catalogTitleBurningShipCubicJulia =>
      'Кубічна Julia «Палаючий корабель»';

  @override
  String get catalogTitleBurningShipD10 => 'Палаючий корабель d=10';

  @override
  String get catalogTitleBurningShipD11 => 'Палаючий корабель d=11';

  @override
  String get catalogTitleBurningShipD12 => 'Палаючий корабель d=12';

  @override
  String get catalogTitleBurningShipD7 => 'Палаючий корабель d=7';

  @override
  String get catalogTitleBurningShipD8 => 'Палаючий корабель d=8';

  @override
  String get catalogTitleBurningShipD9 => 'Палаючий корабель d=9';

  @override
  String get catalogTitleBurningShipJulia => 'Палаючий корабель Julia';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'Логарифмічно-полярна мозаїка «Палаючий корабель»';

  @override
  String get catalogTitleBurningShipPower7 =>
      'Палаючий корабель сьомого степеня';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'Julia «Палаючий корабель» сьомого степеня';

  @override
  String get catalogTitleBurningShipZ15 => 'Палаючий корабель z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Палаючий корабель z^2.5';

  @override
  String get catalogTitleCactusFractal => 'Фрактал кактуса';

  @override
  String get catalogTitleCactusJulia => 'Julia: кактус';

  @override
  String get catalogTitleCantorCrossCrystal => 'Хрестоподібний кристал Cantor';

  @override
  String get catalogTitleCantorDust => 'Пил Cantor';

  @override
  String get catalogTitleCantorDust3D => 'Пил Cantor у 3D';

  @override
  String get catalogTitleCantorSet => 'Множина Cantor';

  @override
  String get catalogTitleCarRoad => 'Автошлях';

  @override
  String get catalogTitleCauliflowerBulbJulia =>
      'Julia: головка цвітної капусти';

  @override
  String get catalogTitleCayleyGraphFractal => 'Фрактал графа Cayley';

  @override
  String get catalogTitleCelticCubic => 'Кубічний кельтський фрактал';

  @override
  String get catalogTitleCelticCubicJulia => 'Кубічна кельтська Julia';

  @override
  String get catalogTitleCelticHeart => 'Кельтське серце';

  @override
  String get catalogTitleCelticPower7 => 'Кельтський фрактал сьомого степеня';

  @override
  String get catalogTitleCentrallySymmetricJulia =>
      'Центрально-симетрична Julia';

  @override
  String get catalogTitleCesaroFractal => 'Фрактал Cesàro';

  @override
  String get catalogTitleChairTiling => 'Мозаїка зі стільців';

  @override
  String get catalogTitleChebyshevFractal => 'Фрактал Chebyshev';

  @override
  String get catalogTitleChebyshevHalleyParam => 'Параметр Chebyshev Halley';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Вузловий ліхтар Chebyshev';

  @override
  String get catalogTitleChenAttractor => 'Атрактор Chen';

  @override
  String get catalogTitleChenLeeAttractor => 'Атрактор Chen-Lee';

  @override
  String get catalogTitleChladniNodalField => 'Вузлове поле Chladni';

  @override
  String get catalogTitleChromaticArachnidLattice =>
      'Барвиста павутинна ґратка';

  @override
  String get catalogTitleChuaSCircuit => 'Електричне коло Chua';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'Подвійний завиток кола Chua';

  @override
  String get catalogTitleCircleInversionGasket => 'Сітка інверсій кіл';

  @override
  String get catalogTitleCircleMapLyapunov =>
      'Показник Lyapunov для відображення кола';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'Конформне відображення пакування кіл';

  @override
  String get catalogTitleCliffordArms => 'Рукави Clifford';

  @override
  String get catalogTitleCliffordAttractor => 'Атрактор Clifford';

  @override
  String get catalogTitleCliffordButterfly => 'Метелик Clifford';

  @override
  String get catalogTitleCliffordCoral => 'Корал Clifford';

  @override
  String get catalogTitleCliffordCrystal => 'Кристал Clifford';

  @override
  String get catalogTitleCliffordDisk => 'Диск Clifford';

  @override
  String get catalogTitleCliffordDunes => 'Дюни Clifford';

  @override
  String get catalogTitleCliffordFan => 'Віяло Clifford';

  @override
  String get catalogTitleCliffordFlame => 'Полум’я Clifford';

  @override
  String get catalogTitleCliffordFlower => 'Квітка Clifford';

  @override
  String get catalogTitleCliffordGalaxy => 'Галактика Clifford';

  @override
  String get catalogTitleCliffordHearts => 'Серця Clifford';

  @override
  String get catalogTitleCliffordInfinity => 'Нескінченність Clifford';

  @override
  String get catalogTitleCliffordKnot => 'Вузол Clifford';

  @override
  String get catalogTitleCliffordLace => 'Мереживо Clifford';

  @override
  String get catalogTitleCliffordMist => 'Туман Clifford';

  @override
  String get catalogTitleCliffordMoth => 'Нічний метелик Clifford';

  @override
  String get catalogTitleCliffordNebula => 'Туманність Clifford';

  @override
  String get catalogTitleCliffordOcean => 'Океан Clifford';

  @override
  String get catalogTitleCliffordRibbon => 'Стрічка Clifford';

  @override
  String get catalogTitleCliffordRose => 'Троянда Clifford';

  @override
  String get catalogTitleCliffordScroll => 'Завиток Clifford';

  @override
  String get catalogTitleCliffordShell => 'Мушля Clifford';

  @override
  String get catalogTitleCliffordSpirals => 'Спіралі Clifford';

  @override
  String get catalogTitleCliffordStar => 'Зірка Clifford';

  @override
  String get catalogTitleCliffordSwirl => 'Вихор Clifford';

  @override
  String get catalogTitleCliffordTendrils => 'Вусики Clifford';

  @override
  String get catalogTitleCliffordTornado => 'Смерч Clifford';

  @override
  String get catalogTitleCliffordTorus => 'Тор Clifford';

  @override
  String get catalogTitleCliffordVeil => 'Серпанок Clifford';

  @override
  String get catalogTitleCliffordVortex => 'Вир Clifford';

  @override
  String get catalogTitleCliffordWeb => 'Павутина Clifford';

  @override
  String get catalogTitleCliffordWhirl => 'Коловерть Clifford';

  @override
  String get catalogTitleCoagulationsB378S => 'Згустки B378/S';

  @override
  String get catalogTitleCoiledCoil => 'Спіраль зі спіралей';

  @override
  String get catalogTitleCollatzFractal => 'Фрактал Collatz';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'Зріз комплексної Julia Hénon';

  @override
  String get catalogTitleContusedFields => 'Зранені поля';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 => 'Гра «Життя» Conway B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'Ріст коралів (2D)';

  @override
  String get catalogTitleCoralGrowth3D => 'Ріст коралів (3D)';

  @override
  String get catalogTitleCosecantJulia => 'Косекансна Julia';

  @override
  String get catalogTitleCosecantMandelbrot => 'Косекансний Mandelbrot';

  @override
  String get catalogTitleCoshJulia => 'Julia з гіперболічним косинусом';

  @override
  String get catalogTitleCoshMandelbrot =>
      'Mandelbrot з гіперболічним косинусом';

  @override
  String get catalogTitleCosineJulia => 'Косинусна Julia';

  @override
  String get catalogTitleCosineMandelbrot => 'Косинусний Mandelbrot';

  @override
  String get catalogTitleCotangentJulia => 'Котангенсна Julia';

  @override
  String get catalogTitleCotangentMandelbrot => 'Котангенсний Mandelbrot';

  @override
  String get catalogTitleCoulletAttractor => 'Атрактор Coullet';

  @override
  String get catalogTitleCoulletSystem => 'Система Coullet';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'Ґратка зв’язаних логістичних відображень';

  @override
  String get catalogTitleCubeFlake => 'Сніжинка з кубів';

  @override
  String get catalogTitleCubicBurningShip => 'Кубічний палаючий корабель';

  @override
  String get catalogTitleCubicConnectednessLocus =>
      'Множина зв’язності кубічних відображень';

  @override
  String get catalogTitleCurvatureChaosGame => 'Гра хаосу з кривиною';

  @override
  String get catalogTitleCyclicCA => 'Циклічний КА';

  @override
  String get catalogTitleCyclicCAN16 => 'Циклічний КА (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'Циклічний КА (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton =>
      'Циклічний клітинний автомат';

  @override
  String get catalogTitleCyclosorusFern => 'Папороть Cyclosorus';

  @override
  String get catalogTitleDLAApproximation => 'DLA (наближення)';

  @override
  String get catalogTitleDadrasAttractor => 'Атрактор Dadras';

  @override
  String get catalogTitleDamagedDoubleBrot => 'Пошкоджений DoubleBrot';

  @override
  String get catalogTitleDampedNewton => 'Метод Newton із демпфуванням';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'День і ніч B3678/S34678';

  @override
  String get catalogTitleDayNight => 'День і ніч';

  @override
  String get catalogTitleDeJongButterfly => 'Метелик de Jong';

  @override
  String get catalogTitleDeJongCascade => 'Каскад de Jong';

  @override
  String get catalogTitleDeJongClassic => 'Класика de Jong';

  @override
  String get catalogTitleDeJongCloud => 'Хмара de Jong';

  @override
  String get catalogTitleDeJongCoral => 'Корал de Jong';

  @override
  String get catalogTitleDeJongCrescent => 'Півмісяць de Jong';

  @override
  String get catalogTitleDeJongDouble => 'Двійник de Jong';

  @override
  String get catalogTitleDeJongEye => 'Око de Jong';

  @override
  String get catalogTitleDeJongFiligree => 'Філігрань de Jong';

  @override
  String get catalogTitleDeJongFlame => 'Полум’я de Jong';

  @override
  String get catalogTitleDeJongFlow => 'Потік de Jong';

  @override
  String get catalogTitleDeJongHurricane => 'Ураган de Jong';

  @override
  String get catalogTitleDeJongLeaf => 'Листок de Jong';

  @override
  String get catalogTitleDeJongMaze => 'Лабіринт de Jong';

  @override
  String get catalogTitleDeJongMesh => 'Сітка de Jong';

  @override
  String get catalogTitleDeJongPeacock => 'Павич de Jong';

  @override
  String get catalogTitleDeJongPetals => 'Пелюстки de Jong';

  @override
  String get catalogTitleDeJongRibbon => 'Стрічка de Jong';

  @override
  String get catalogTitleDeJongSpirals => 'Спіралі de Jong';

  @override
  String get catalogTitleDeJongStorm => 'Буря de Jong';

  @override
  String get catalogTitleDeJongWeb => 'Павутина de Jong';

  @override
  String get catalogTitleDeJongWhirlpool => 'Вир de Jong';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'Сімейство самоафінних кривих de Rham';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'Фрактальне поле ета-функції Dedekind';

  @override
  String get catalogTitleDeltoidFractal => 'Фрактал дельтоїди';

  @override
  String get catalogTitleDendriteJulia => 'Julia: дендрит';

  @override
  String get catalogTitleDendriticTreeJulia => 'Julia: дендритне дерево';

  @override
  String get catalogTitleDequanLiAttractor => 'Атрактор Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'Пробій діелектрика';

  @override
  String get catalogTitleDirichletEta => 'Ета-функція Dirichlet';

  @override
  String get catalogTitleDodecahedralKIFS => 'Додекаедрична KIFS';

  @override
  String get catalogTitleDomainColoring => 'Розфарбування області';

  @override
  String get catalogTitleDomainWarpNebula =>
      'Туманність із викривленням області';

  @override
  String get catalogTitleDotLifeB3S023 => 'Життя точок B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Спіральне пакування Doyle';

  @override
  String get catalogTitleDragonCurve => 'Крива дракона';

  @override
  String get catalogTitleDragonJulia => 'Julia: дракон';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Життя Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'Фрактал свердла';

  @override
  String get catalogTitleDrosteSpiral => 'Спіраль Droste';

  @override
  String get catalogTitleDruidFractal => 'Фрактал друїда';

  @override
  String get catalogTitleDualComplexFractal => 'Дуально-комплексний фрактал';

  @override
  String get catalogTitleDualQuaternionJulia => 'Дуально-кватерніонна Julia';

  @override
  String get catalogTitleDualSubstitutionTiling =>
      'Мозаїка подвійних підстановок';

  @override
  String get catalogTitleDuckyFractal => 'Фрактал каченяти';

  @override
  String get catalogTitleDuffingMap => 'Відображення Duffing';

  @override
  String get catalogTitleDuffingOscillatorForced =>
      'Вимушені коливання осцилятора Duffing';

  @override
  String get catalogTitleEaten => 'Над’їдений';

  @override
  String get catalogTitleEdenGrowthModel => 'Модель росту Eden';

  @override
  String get catalogTitleEightLifeB3S238 => 'Життя вісімок B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Фрактал Eisenstein';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'Модулярне поле рядів Eisenstein';

  @override
  String get catalogTitleElephantValleyJulia => 'Julia: долина слонів';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'Mandelbrot з додаванням експоненти';

  @override
  String get catalogTitleExponentialFractal => 'Експоненційний фрактал';

  @override
  String get catalogTitleExponentialJulia => 'Експоненційна Julia';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'Накладка зовнішніх променів та еквіпотенціалей';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'Стандартне відображення Chirikov';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'Орбітальна пастка: хрест';

  @override
  String get catalogTitleFareyDiagram => 'Діаграма Farey';

  @override
  String get catalogTitleFatouDustJulia => 'Julia: пил Fatou';

  @override
  String get catalogTitleFatouExponential => 'Експонента Fatou';

  @override
  String get catalogTitleFatouSet => 'Множина Fatou';

  @override
  String get catalogTitleFeatherFractal => 'Фрактал пера';

  @override
  String get catalogTitleFeatherJulia => 'Julia: перо';

  @override
  String get catalogTitleFeigenbaumLogisticMap =>
      'Логістичне відображення Feigenbaum';

  @override
  String get catalogTitleFibonacciConeBloom => 'Цвітіння конуса Fibonacci';

  @override
  String get catalogTitleFibonacciSpiralFractal => 'Фрактал спіралі Fibonacci';

  @override
  String get catalogTitleFibonacciWordFractal => 'Фрактал слова Fibonacci';

  @override
  String get catalogTitleFiligreeJulia => 'Філігранна Julia';

  @override
  String get catalogTitleFishFractal => 'Фрактал риби';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'Фрактал ітерацій нерухомої точки';

  @override
  String get catalogTitleFlockB3S12 => 'Зграя B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'Julia: квітка';

  @override
  String get catalogTitleFlyingBirdJulia => 'Julia: птах у польоті';

  @override
  String get catalogTitleFordCircles => 'Кола Ford';

  @override
  String get catalogTitleFordCirclesCayleyDisc => 'Кола Ford (диск Cayley)';

  @override
  String get catalogTitleForestFireCA => 'КА «Лісова пожежа»';

  @override
  String get catalogTitleForestFireModel => 'Модель лісової пожежі';

  @override
  String get catalogTitleFourWingAttractor => 'Чотирикрилий атрактор';

  @override
  String get catalogTitleFourWingChaotic => 'Чотирикрилий хаос';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'Метаморфоза чотирикратного мотиву';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'Фрактальна антена / Minkowski / H-дерево';

  @override
  String get catalogTitleFractalCanopy => 'Фрактальна крона';

  @override
  String get catalogTitleFractalDream => 'Фрактальний сон';

  @override
  String get catalogTitleFractalFlame => 'Фрактальне полум’я';

  @override
  String get catalogTitleFractalFlameV0Linear =>
      'Фрактальне полум’я V0: лінійне';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic =>
      'Фрактальне полум’я V10: гіперболічне';

  @override
  String get catalogTitleFractalFlameV11Diamond =>
      'Фрактальне полум’я V11: діамант';

  @override
  String get catalogTitleFractalFlameV12Ex => 'Фрактальне полум’я V12: Ex';

  @override
  String get catalogTitleFractalFlameV13Julia =>
      'Фрактальне полум’я V13: Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'Фрактальне полум’я V14: вигин';

  @override
  String get catalogTitleFractalFlameV15Waves =>
      'Фрактальне полум’я V15: хвилі';

  @override
  String get catalogTitleFractalFlameV16Fisheye =>
      'Фрактальне полум’я V16: риб’яче око';

  @override
  String get catalogTitleFractalFlameV17Popcorn =>
      'Фрактальне полум’я V17: попкорн';

  @override
  String get catalogTitleFractalFlameV18Exponential =>
      'Фрактальне полум’я V18: експоненційне';

  @override
  String get catalogTitleFractalFlameV19Power =>
      'Фрактальне полум’я V19: степеневе';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal =>
      'Фрактальне полум’я V1: синусоїдне';

  @override
  String get catalogTitleFractalFlameV20Cosine =>
      'Фрактальне полум’я V20: косинус';

  @override
  String get catalogTitleFractalFlameV21Rings =>
      'Фрактальне полум’я V21: кільця';

  @override
  String get catalogTitleFractalFlameV22Fan => 'Фрактальне полум’я V22: віяло';

  @override
  String get catalogTitleFractalFlameV23Blob =>
      'Фрактальне полум’я V23: крапля';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'Фрактальне полум’я V24: PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 =>
      'Фрактальне полум’я V25: віяло 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 =>
      'Фрактальне полум’я V26: кільця 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish =>
      'Фрактальне полум’я V27: око риби';

  @override
  String get catalogTitleFractalFlameV28Bubble =>
      'Фрактальне полум’я V28: бульбашка';

  @override
  String get catalogTitleFractalFlameV29Cylinder =>
      'Фрактальне полум’я V29: циліндр';

  @override
  String get catalogTitleFractalFlameV2Spherical =>
      'Фрактальне полум’я V2: сферичне';

  @override
  String get catalogTitleFractalFlameV30Perspective =>
      'Фрактальне полум’я V30: перспектива';

  @override
  String get catalogTitleFractalFlameV31Noise => 'Фрактальне полум’я V31: шум';

  @override
  String get catalogTitleFractalFlameV32JuliaN =>
      'Фрактальне полум’я V32: JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'Фрактальне полум’я V33: JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur =>
      'Фрактальне полум’я V34: розмиття';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'Фрактальне полум’я V35: гаусове розмиття';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'Фрактальне полум’я V36: радіальне розмиття';

  @override
  String get catalogTitleFractalFlameV37Pie => 'Фрактальне полум’я V37: пиріг';

  @override
  String get catalogTitleFractalFlameV38Ngon =>
      'Фрактальне полум’я V38: n-кутник';

  @override
  String get catalogTitleFractalFlameV39Curl =>
      'Фрактальне полум’я V39: завиток';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'Фрактальне полум’я V3: вихор';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'Фрактальне полум’я V40: прямокутники';

  @override
  String get catalogTitleFractalFlameV4Horseshoe =>
      'Фрактальне полум’я V4: підкова';

  @override
  String get catalogTitleFractalFlameV5Polar =>
      'Фрактальне полум’я V5: полярне';

  @override
  String get catalogTitleFractalFlameV6Handkerchief =>
      'Фрактальне полум’я V6: хустинка';

  @override
  String get catalogTitleFractalFlameV7Heart => 'Фрактальне полум’я V7: серце';

  @override
  String get catalogTitleFractalFlameV8Disc => 'Фрактальне полум’я V8: диск';

  @override
  String get catalogTitleFractalFlameV9Spiral =>
      'Фрактальне полум’я V9: спіраль';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'Криві фрактальної інтерполяції';

  @override
  String get catalogTitleFractalInterpolationRelief =>
      'Рельєф фрактальної інтерполяції';

  @override
  String get catalogTitleFractalSpirograph => 'Фрактальний спірограф';

  @override
  String get catalogTitleFractalTalbotCarpet => 'Фрактальний килим Talbot';

  @override
  String get catalogTitleFractalTerrainNoise => 'Фрактальний шум рельєфу';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'Дробове комплексне косинусне відображення';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Реплікатор Fredkin B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Гранична множина фуксової / квазіфуксової групи';

  @override
  String get catalogTitleGalaxyJulia => 'Julia: галактика';

  @override
  String get catalogTitleGammaFractal => 'Фрактал гамма-функції';

  @override
  String get catalogTitleGaussMap => 'Відображення Gauss';

  @override
  String get catalogTitleGaussianPrimeLattice =>
      'Ґратка гаусових простих чисел';

  @override
  String get catalogTitleGeneralizedMcMullen => 'Узагальнений McMullen';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Атрактор Genesio-Tesi';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'КА Gerhardt-Schuster-Tyson';

  @override
  String get catalogTitleGingerbreadmanMap =>
      'Відображення пряникового чоловічка';

  @override
  String get catalogTitleGloboToroidAttractor =>
      'Сферично-тороїдальний атрактор';

  @override
  String get catalogTitleGlynnFractal => 'Фрактал Glynn';

  @override
  String get catalogTitleGnarlB1S1 => 'Наріст B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'Золотий дракон';

  @override
  String get catalogTitleGosperCurve => 'Крива Gosper';

  @override
  String get catalogTitleGossamerJulia => 'Павутинна Julia';

  @override
  String get catalogTitleGrainyJulia => 'Зерниста Julia';

  @override
  String get catalogTitleGrayScottRd => 'Реакція-дифузія Gray Scott';

  @override
  String get catalogTitleGreekCrossFractal => 'Фрактал грецького хреста';

  @override
  String get catalogTitleGreenbergHastingsCA => 'КА Greenberg-Hastings';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Метелик Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCoralReef => 'Кораловий риф Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Корона Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Квіти Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Галактика Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Медуза Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLace => 'Мереживо Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Лампа Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraMap => 'Відображення Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Восьминіг Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Павич Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Пропелер Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Морський їжак Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraShell => 'Мушля Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Черепи Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Спіралі Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Буря Gumowski-Mira';

  @override
  String get catalogTitleGyroidEchoReliquary => 'Релікварій відлуння гіроїда';

  @override
  String get catalogTitleHTree => 'H-дерево';

  @override
  String get catalogTitleHadleyCirculation => 'Циркуляція Hadley';

  @override
  String get catalogTitleHalfMix23 => 'Суміш порівну 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Фрактал Halley';

  @override
  String get catalogTitleHalvorsenAttractor => 'Атрактор Halvorsen';

  @override
  String get catalogTitleHeartFractal => 'Фрактал серця';

  @override
  String get catalogTitleHeartJulia => 'Julia: серце';

  @override
  String get catalogTitleHenonHeilesEscapeBasins =>
      'Басейни виходу Hénon–Heiles';

  @override
  String get catalogTitleThreeplyMap => 'Відображення Threeply';

  @override
  String get catalogTitleHenonMap => 'Відображення Hénon';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Кільце Herman / тороїдальна смуга Fatou';

  @override
  String get catalogTitleHermiteFractal => 'Фрактал Hermite';

  @override
  String get catalogTitleHexaflake => 'Шестикутна сніжинка';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor =>
      'Прихований гіперхаотичний атрактор';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'Сімейство басейнів коренів вищого порядку';

  @override
  String get catalogTitleHilbertCurve => 'Крива Hilbert';

  @override
  String get catalogTitleHitomezashiStitching => 'Вишивка Hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'Машина сумішей';

  @override
  String get catalogTitleHodgepodgeMachineSpiral => 'Машина сумішей (спіраль)';

  @override
  String get catalogTitleHofstadterButterfly => 'Метелик Hofstadter';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'Медове життя B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Атрактор Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'Фрактал Householder';

  @override
  String get catalogTitleHydrogenOrbital => 'Орбіталь водню';

  @override
  String get catalogTitleHyperbolicChaosGame => 'Гіперболічна гра хаосу';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'Гіперболічний косинус Mandelbrot';

  @override
  String get catalogTitleHyperbolicJulia => 'Гіперболічна Julia';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'Гіперболічний синус Mandelbrot';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'Гіперболічний тангенс Mandelbrot';

  @override
  String get catalogTitleHyperbolicTiling => 'Гіперболічна мозаїка';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'Гіперкомплексний метод Newton (кватерніон z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'Крижані кулі B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'Ікосаедрична KIFS';

  @override
  String get catalogTitleIcosidodecahedralKIFS => 'Ікосододекаедрична KIFS';

  @override
  String get catalogTitleIkedaMap => 'Відображення Ikeda';

  @override
  String get catalogTitleImplicitAffineFractalSurface =>
      'Неявна афінна фрактальна поверхня';

  @override
  String get catalogTitleInfinityJulia => 'Julia: нескінченність';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'Обернене життя B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'Обернений Mandelbrot';

  @override
  String get catalogTitleInverseQuadratic =>
      'Обернене квадратичне відображення';

  @override
  String get catalogTitleInversionFoldLattice => 'Ґратка інверсійних згинів';

  @override
  String get catalogTitleInversiveLimitSet3D =>
      'Інверсійна гранична множина у 3D';

  @override
  String get catalogTitleInvertedMengerSponge => 'Обернена губка Menger';

  @override
  String get catalogTitleJacobiSn => 'Функція Jacobi Sn';

  @override
  String get catalogTitleJacobiThetaFunctionField => 'Поле тета-функції Jacobi';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'Єрусалимський куб (плоский переріз)';

  @override
  String get catalogTitleJerusalemCube3D => 'Єрусалимський куб у 3D';

  @override
  String get catalogTitleJuliaDEGlow => 'Сяйво DE Julia';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'Логарифмічно-полярна мозаїка Julia';

  @override
  String get catalogTitleJumpingJackJulia => 'Julia: стрибунець';

  @override
  String get catalogTitleKIFSMengerSponge => 'Губка Menger KIFS';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'Тетраедр Sierpinski KIFS';

  @override
  String get catalogTitleKIFSSnowflake3D => 'Сніжинка KIFS у 3D';

  @override
  String get catalogTitleKaleidoscopeBasic => 'Калейдоскоп: базовий';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'Калейдоскоп: кристал';

  @override
  String get catalogTitleKaleidoscopeFlower => 'Калейдоскоп: квітка';

  @override
  String get catalogTitleKaleidoscopeFractal => 'Калейдоскоп: фрактал';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'Калейдоскоп: геометрія';

  @override
  String get catalogTitleKaleidoscopeJewel => 'Калейдоскоп: самоцвіт';

  @override
  String get catalogTitleKaleidoscopeJulia => 'Калейдоскоп: Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => 'Калейдоскоп: мандала';

  @override
  String get catalogTitleKaleidoscopeNebula => 'Калейдоскоп: туманність';

  @override
  String get catalogTitleKaleidoscopeRays => 'Калейдоскоп: промені';

  @override
  String get catalogTitleKaleidoscopeRing => 'Калейдоскоп: кільце';

  @override
  String get catalogTitleKaleidoscopeRosette => 'Калейдоскоп: розетка';

  @override
  String get catalogTitleKaleidoscopeSnowflake => 'Калейдоскоп: сніжинка';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'Калейдоскоп: спіраль';

  @override
  String get catalogTitleKaleidoscopeStar => 'Калейдоскоп: зірка';

  @override
  String get catalogTitleKaleidoscopeWave => 'Калейдоскоп: хвиля';

  @override
  String get catalogTitleKaliMandala => 'Мандала Kali';

  @override
  String get catalogTitleKickedHarperResonanceWeb =>
      'Резонансна павутина імпульсної моделі Harper';

  @override
  String get catalogTitleKickedRotator => 'Імпульсний ротатор';

  @override
  String get catalogTitleKlausmeierVegetation => 'Рослинність Klausmeier';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'Модулярне поле j-інваріанта Klein';

  @override
  String get catalogTitleKleinianLimitSet => 'Гранична множина групи Klein';

  @override
  String get catalogTitleKleinianSchottkyNecklace => 'Намисто Klein / Schottky';

  @override
  String get catalogTitleKochAntiSnowflake => 'Антисніжинка Koch';

  @override
  String get catalogTitleKochSnowflake => 'Сніжинка Koch';

  @override
  String get catalogTitleLSystemPlantsTrees => 'Рослини й дерева L-систем';

  @override
  String get catalogTitleLaceworkJulia => 'Мереживна Julia';

  @override
  String get catalogTitleLacunaryNaturalBoundary => 'Лакунарна природна межа';

  @override
  String get catalogTitleLaguerreFractal => 'Фрактал Laguerre';

  @override
  String get catalogTitleLambdaFractal => 'Лямбда-фрактал';

  @override
  String get catalogTitleLambdaWFractal => 'Фрактал Lambda W';

  @override
  String get catalogTitleLandRushB35S234578 => 'Земельна лихоманка B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Мураха Langton';

  @override
  String get catalogTitleLattesMapJuliaSet =>
      'Множина Julia відображення Lattès';

  @override
  String get catalogTitleLegendreFractal => 'Фрактал Legendre';

  @override
  String get catalogTitleLevyCCurve => 'C-крива Lévy';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'Політ Lévy / траєкторії броунівського руху';

  @override
  String get catalogTitleLevyTapestry => 'Гобелен Lévy';

  @override
  String get catalogTitleLichtenbergGrowth => 'Ріст фігур Lichtenberg';

  @override
  String get catalogTitleLifeLikeB0123S => 'Варіант «Життя» B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'Варіант «Життя» B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'Варіант «Життя» B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'Варіант «Життя» B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'Варіант «Життя» B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'Варіант «Життя» B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'Варіант «Життя» B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'Варіант «Життя» B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'Варіант «Життя» B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'Варіант «Життя» B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'Варіант «Життя» B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'Варіант «Життя» B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'Варіант «Життя» B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'Варіант «Життя» B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'Варіант «Життя» B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'Варіант «Життя» B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'Варіант «Життя» B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'Варіант «Життя» B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'Життя без смерті B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'Julia: блискавка';

  @override
  String get catalogTitleLiuChaoticSystem => 'Хаотична система Liu';

  @override
  String get catalogTitleLiuChenAttractor => 'Атрактор Liu-Chen';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'Свобода або смерть B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => 'Фрактал логарифмічної спіралі';

  @override
  String get catalogTitleLogisticLyapunov =>
      'Показник Lyapunov логістичного відображення';

  @override
  String get catalogTitleLongLifeB345S5 => 'Довге життя B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Атрактор Lorenz (2D)';

  @override
  String get catalogTitleLorenzSystem => 'Система Lorenz';

  @override
  String get catalogTitleLoziClassic => 'Класичний Lozi';

  @override
  String get catalogTitleLoziCompact => 'Компактний Lozi';

  @override
  String get catalogTitleLoziEdge => 'Край Lozi';

  @override
  String get catalogTitleLoziMap => 'Відображення Lozi';

  @override
  String get catalogTitleLoziSaddle => 'Сідло Lozi';

  @override
  String get catalogTitleLoziStrange => 'Дивний Lozi';

  @override
  String get catalogTitleLoziWide => 'Широкий Lozi';

  @override
  String get catalogTitleLuChenAttractor => 'Атрактор Lu-Chen';

  @override
  String get catalogTitleLuSystem => 'Система Lü';

  @override
  String get catalogTitleLuminousFoldLattice => 'Сяйна ґратка згинів';

  @override
  String get catalogTitleLyapunovFractal => 'Фрактал Lyapunov';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Фрактал Magnet (тип I)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Фрактал Magnet (тип II)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Фрактал Magnet (тип III)';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet типу I';

  @override
  String get catalogTitleMagneticPendulum => 'Магнітний маятник';

  @override
  String get catalogTitleManAirFire => 'Людина, повітря, вогонь';

  @override
  String get catalogTitleMandelJuliaDual => 'Подвійний Mandel Julia';

  @override
  String get catalogTitleMandelStepEscape => 'Покроковий вихід Mandel';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'Кубічний Mandelbar (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion => 'Інверсія форми Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg => 'Середня кривина Mandelbrot';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Сяйво DE Mandelbrot';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot з різким градієнтом';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Логарифмічно-полярна мозаїка Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix152 => 'Суміш Mandelbrot 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Суміш Mandelbrot 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Суміш Mandelbrot 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Суміш Mandelbrot 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Суміш Mandelbrot 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 => 'Потрійна суміш Mandelbrot 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 => 'Потрійна суміш Mandelbrot 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 => 'Потрійна суміш Mandelbrot 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Суміш Mandelbrot 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'Збалансована потрійна суміш Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'Дробова потрійна суміш Mandelbrot';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'Потрійна суміш Mandelbrot зі зворотним хвостом';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'Суміш Mandelbrot і Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Суміш Mandelbrot і Julia: дендрит';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Орбітальна пастка Mandelbrot';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'Перколяційний килим Mandelbrot';

  @override
  String get catalogTitleMandelbrotSimple => 'Простий Mandelbrot';

  @override
  String get catalogTitleMandelbrotStripeAverage =>
      'Усереднення смуг Mandelbrot';

  @override
  String get catalogTitleMandelbrotTex => 'Текстура Mandelbrot';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Намиста Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'Фрактал Manowar';

  @override
  String get catalogTitleMartinHopalongClassic => 'Класика Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCloud => 'Хмара Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Кристал Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Діамант Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Галактика Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Мозаїка Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongRosette => 'Розетка Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpider => 'Павук Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Спіраль Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongStorm => 'Буря Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongTight =>
      'Щільний візерунок Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongVortex => 'Вир Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongWide =>
      'Широкий візерунок Martin Hopalong';

  @override
  String get catalogTitleMatrixLogisticSpectrum =>
      'Матричний логістичний спектр';

  @override
  String get catalogTitleMazeB3S12345 => 'Лабіринт B3/S12345';

  @override
  String get catalogTitleMazeCA => 'КА «Лабіринт»';

  @override
  String get catalogTitleMazeJulia => 'Julia: лабіринт';

  @override
  String get catalogTitleMazeWithMiceB37S12345 =>
      'Лабіринт із мишами B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'Відображення McMullen';

  @override
  String get catalogTitleMcWorterSPentigree => 'П’ятикутний візерунок McWorter';

  @override
  String get catalogTitleMedusaJulia => 'Julia: медуза';

  @override
  String get catalogTitleMengerCross3D => 'Хрест Menger у 3D';

  @override
  String get catalogTitleMengerGeode => 'Жеода Menger';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'Губка Menger (плоский переріз)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Губка Menger (3D-зріз)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'Мероморфна синусна Julia (z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'Модель «хижак — жертва» Mimura-Murray';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Знак питання Minkowski / Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot =>
      'Вироджена суміш (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Гніздо відлунь Möbius';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'Кут повороту Möbius 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'Julia з перетворенням Möbius';

  @override
  String get catalogTitleModularTimesTable => 'Таблиця множення за модулем';

  @override
  String get catalogTitleMondrianSubdivision => 'Поділ Mondrian';

  @override
  String get catalogTitleMooreCurve => 'Крива Moore';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Атрактор Moore-Spiegel';

  @override
  String get catalogTitleMoselySnowflake => 'Сніжинка Mosely';

  @override
  String get catalogTitleMoselySnowflakeHeavier =>
      'Сніжинка Mosely (масивніша)';

  @override
  String get catalogTitleMoveB368S245 => 'Рух B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'Мультифрактальний каскад плазми';

  @override
  String get catalogTitleMultiminSlice00 => 'Зріз Multimin 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Зріз Multimin 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Зріз Multimin 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Зріз Multimin 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Кубічний зріз Multirot';

  @override
  String get catalogTitleMultirotSixPlaneCut =>
      'Зріз Multirot шістьма площинами';

  @override
  String get catalogTitleNearBoundaryJulia => 'Julia біля межі';

  @override
  String get catalogTitleNearElephantJulia => 'Julia біля долини слонів';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot (наближення)';

  @override
  String get catalogTitleNewtonCosineEscape =>
      'Вихід за методом Newton для косинуса';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'Лінії потоку Newton';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Фрактал Newton (z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Фрактал Newton (z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Атрактор Newton-Leipnik';

  @override
  String get catalogTitleNewtonParameterPlane => 'Площина параметрів Newton';

  @override
  String get catalogTitleNorthernLightJulia => 'Julia: північне сяйво';

  @override
  String get catalogTitleNoseHooverAttractor => 'Атрактор Nosé-Hoover';

  @override
  String get catalogTitleNovaCubic => 'Кубічна Nova';

  @override
  String get catalogTitleNovaCubicJulia => 'Кубічна Julia Nova';

  @override
  String get catalogTitleNovaDegree5 => 'Nova п’ятого степеня';

  @override
  String get catalogTitleNovaDegree5Julia => 'Julia Nova п’ятого степеня';

  @override
  String get catalogTitleOctahedralCrystalBloom =>
      'Цвітіння октаедричного кристала';

  @override
  String get catalogTitleOctahedronFlake => 'Сніжинка з октаедрів';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'Орбітальна пастка: тривершинна гіпоциклоїда';

  @override
  String get catalogTitleOrbitTrap5PointStar =>
      'Орбітальна пастка: п’ятикутна зірка';

  @override
  String get catalogTitleOrbitTrapAstroid => 'Орбітальна пастка: астроїда';

  @override
  String get catalogTitleOrbitTrapCardioid => 'Орбітальна пастка: кардіоїда';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'Орбітальна пастка: колові стебла Pickover';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'Орбітальна пастка: поєднання фігур';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'Орбітальна пастка: концентричні кільця';

  @override
  String get catalogTitleOrbitTrapCross => 'Орбітальна пастка: хрест';

  @override
  String get catalogTitleOrbitTrapEpicycloid =>
      'Орбітальна пастка: епіциклоїда';

  @override
  String get catalogTitleOrbitTrapFieldLines =>
      'Орбітальна пастка: силові лінії';

  @override
  String get catalogTitleOrbitTrapHeartCurve =>
      'Орбітальна пастка: крива серця';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'Орбітальна пастка: шестикутна ґратка';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'Орбітальна пастка: уявна вісь';

  @override
  String get catalogTitleOrbitTrapLemniscate => 'Орбітальна пастка: лемніската';

  @override
  String get catalogTitleOrbitTrapLimacon =>
      'Орбітальна пастка: равлик Паскаля';

  @override
  String get catalogTitleOrbitTrapPoint => 'Орбітальна пастка: точка';

  @override
  String get catalogTitleOrbitTrapPointCustom =>
      'Орбітальна пастка: довільна точка';

  @override
  String get catalogTitleOrbitTrapPointOrigin =>
      'Орбітальна пастка: початок координат';

  @override
  String get catalogTitleOrbitTrapRealAxisLine =>
      'Орбітальна пастка: дійсна вісь';

  @override
  String get catalogTitleOrbitTrapRing => 'Орбітальна пастка: кільце';

  @override
  String get catalogTitleOrbitTrapRoseCurve => 'Орбітальна пастка: троянда';

  @override
  String get catalogTitleOrbitTrapSpiral => 'Орбітальна пастка: спіраль';

  @override
  String get catalogTitleOrbitTrapSquare => 'Орбітальна пастка: квадрат';

  @override
  String get catalogTitleOrbitTrapSquareLattice =>
      'Орбітальна пастка: квадратна ґратка';

  @override
  String get catalogTitleOrbitTrapTextA => 'Орбітальна пастка: літера A';

  @override
  String get catalogTitleOrbitTrapTextM => 'Орбітальна пастка: літера M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'Квадрат методу Ostrowski (порядок 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli => 'p-адичні кільця Mandelbrot';

  @override
  String get catalogTitlePaperfoldingCurveAtlas =>
      'Атлас кривих згинання паперу';

  @override
  String get catalogTitlePappusChain => 'Ланцюг Pappus';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'Julia: параболічна пелюстка (Leau-Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'Числові фрактали Pascal / Ulam';

  @override
  String get catalogTitlePeanoCurve => 'Крива Peano';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'Життя пішоходів B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Мозаїка Penrose (P3)';

  @override
  String get catalogTitlePentaflake => 'П’ятикутна сніжинка';

  @override
  String get catalogTitlePercolationCluster => 'Перколяційний кластер';

  @override
  String get catalogTitlePeriod3Julia => 'Julia періоду 3';

  @override
  String get catalogTitlePeriod4Julia => 'Julia періоду 4';

  @override
  String get catalogTitlePeriod5Julia => 'Julia періоду 5';

  @override
  String get catalogTitlePeriod6Julia => 'Julia періоду 6';

  @override
  String get catalogTitlePeriod7Julia => 'Julia періоду 7';

  @override
  String get catalogTitlePeriod8Julia => 'Julia періоду 8';

  @override
  String get catalogTitlePeriod9Julia => 'Julia періоду 9';

  @override
  String get catalogTitlePerpBSCubicJulia => 'Перп. кубічна Julia BS';

  @override
  String get catalogTitlePerpendicularBS4 => 'Перпендикулярний BS⁴';

  @override
  String get catalogTitlePerpendicularBS5 => 'Перпендикулярний BS⁵';

  @override
  String get catalogTitlePerpendicularBSCubic => 'Перпендикулярний кубічний BS';

  @override
  String get catalogTitlePerpendicularBSJulia => 'Перпендикулярна Julia BS';

  @override
  String get catalogTitlePerpendicularBuffalo => 'Перпендикулярний Buffalo';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'Перпендикулярний палаючий корабель';

  @override
  String get catalogTitlePerpendicularCeltic =>
      'Перпендикулярний кельтський фрактал';

  @override
  String get catalogTitlePerpendicularCelticCubic =>
      'Перпендикулярний кубічний кельтський фрактал';

  @override
  String get catalogTitlePerpendicularJulia => 'Перпендикулярна Julia';

  @override
  String get catalogTitlePerpendicularMandelbrot =>
      'Перпендикулярний Mandelbrot';

  @override
  String get catalogTitlePerpendicularShipJulia =>
      'Перпендикулярна Julia «Корабель»';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Атрактор Peter de Jong';

  @override
  String get catalogTitlePhasePortrait => 'Фазовий портрет';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Phoenix Julia';

  @override
  String get catalogTitlePickoverBiomorph => 'Біоморф Pickover';

  @override
  String get catalogTitlePinwheelTiling => 'Мозаїка «Вітрячок»';

  @override
  String get catalogTitlePlowWorldB378S012345678 =>
      'Світ плуга B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Мозаїка диска Poincaré';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Гібрид Pola-Sierpinski';

  @override
  String get catalogTitlePolarCowlick => 'Полярний вихор волосся';

  @override
  String get catalogTitlePolygonWhirlPentagon =>
      'Вихор багатокутників (п’ятикутник)';

  @override
  String get catalogTitlePolygonWhirlSquare => 'Вихор багатокутників (квадрат)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'Полілогарифмічне поле Julia';

  @override
  String get catalogTitlePopcornFractal => 'Фрактал попкорну';

  @override
  String get catalogTitlePowerSumFractal => 'Фрактал суми степенів';

  @override
  String get catalogTitlePrison => 'В’язниця';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Трійкова ковдра Prouhet';

  @override
  String get catalogTitlePseudoKleinian => 'Псевдоклейнова група';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'Псевдожиття B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'Куля-головоломка';

  @override
  String get catalogTitlePythagorasCubeTree => 'Дерево Pythagoras з кубів';

  @override
  String get catalogTitlePythagoreanTree => 'Дерево Pythagoras';

  @override
  String get catalogTitleQExponentialJuliaField => 'q-експоненційне поле Julia';

  @override
  String get catalogTitleQiChaoticSystem => 'Хаотична система Qi';

  @override
  String get catalogTitleQiChenAttractor => 'Атрактор Qi-Chen';

  @override
  String get catalogTitleQuadraticKochIsland => 'Квадратичний острів Koch';

  @override
  String get catalogTitleQuasicrystalInterference =>
      'Інтерференція квазікристала';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'Кватерніонна Julia (2D-зріз)';

  @override
  String get catalogTitleQuaternionJulia3D => 'Кватерніонна Julia у 3D';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'Кватерніонний Mandelbrot у 3D';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Атрактор Rabinovich-Fabrikant';

  @override
  String get catalogTitleRadialCubicMap => 'Радіальне кубічне відображення';

  @override
  String get catalogTitleRationalMapFractal =>
      'Фрактал раціонального відображення';

  @override
  String get catalogTitleRationalMapZ3C => 'Раціональне відображення z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => 'Раціональне відображення z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => 'Раціональне відображення z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes =>
      'Спиці раціонального філотаксису';

  @override
  String get catalogTitleRauzyFractal => 'Фрактал Rauzy';

  @override
  String get catalogTitleRayleighBenardAttractor => 'Атрактор Rayleigh-Bénard';

  @override
  String get catalogTitleRecursiveAqueduct => 'Рекурсивний акведук';

  @override
  String get catalogTitleRecursiveArcanaFrames => 'Рекурсивні рамки арканів';

  @override
  String get catalogTitleRecursiveCubeFrame => 'Рекурсивний каркас куба';

  @override
  String get catalogTitleRecursiveOctagramField => 'Рекурсивне поле октаграм';

  @override
  String get catalogTitleRecursivePagoda => 'Рекурсивна пагода';

  @override
  String get catalogTitleRecursiveRingCircles => 'Рекурсивні кола кільця';

  @override
  String get catalogTitleRecursiveStarRosette => 'Рекурсивна зоряна розетка';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'Релятивістське лінзування чорною дірою';

  @override
  String get catalogTitleRepTileExplorer => 'Дослідження самоподібних плиток';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'Реплікатор 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'Реплікатор B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'КА «Реплікатор»';

  @override
  String get catalogTitleRidgedFractalMountains => 'Фрактальні гірські хребти';

  @override
  String get catalogTitleRiemannZetaFractal => 'Фрактал дзета-функції Riemann';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Басейни Newton для дзета-функції Riemann';

  @override
  String get catalogTitleRikitakeDynamo => 'Динамо Rikitake';

  @override
  String get catalogTitleRingOfRings => 'Кільце кілець';

  @override
  String get catalogTitleRobinsonAttractor => 'Атрактор Robinson';

  @override
  String get catalogTitleRosslerAttractor => 'Атрактор Rössler';

  @override
  String get catalogTitleRosslerAttractor2D => 'Атрактор Rossler (2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Атрактор Rucklidge';

  @override
  String get catalogTitleRule150LinearCA => 'Лінійний КА: правило 150';

  @override
  String get catalogTitleRule90LinearCA => 'Лінійний КА: правило 90';

  @override
  String get catalogTitleSakaryaAttractor => 'Атрактор Sakarya';

  @override
  String get catalogTitleSchottkyLimitSet => 'Гранична множина Schottky';

  @override
  String get catalogTitleSchroderSFractal => 'Фрактал Schröder';

  @override
  String get catalogTitleScrollWavesAttractor => 'Атрактор спіральних хвиль';

  @override
  String get catalogTitleSeahorseValleyJulia =>
      'Julia: долина морських коників';

  @override
  String get catalogTitleSeashellHorn => 'Ріг морської мушлі';

  @override
  String get catalogTitleSecantCosecantMap =>
      'Секансне / косекансне відображення';

  @override
  String get catalogTitleSecantFractal => 'Секансний фрактал';

  @override
  String get catalogTitleSecantJulia => 'Секансна Julia';

  @override
  String get catalogTitleSecantMandelbrot => 'Секансний Mandelbrot';

  @override
  String get catalogTitleSeedsCA => 'КА «Насіння»';

  @override
  String get catalogTitleSeedsCAB2S => 'КА «Насіння» B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'Самоафінний фрактал скінченного типу';

  @override
  String get catalogTitleServiettesB234S => 'Серветки B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'Julia з модулем форми';

  @override
  String get catalogTitleSharkFin => 'Акулячий плавець';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'Атрактор Shimizu-Morioka';

  @override
  String get catalogTitleSiegelDiskJulia => 'Julia: диск Siegel';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Наконечник стріли Sierpinski';

  @override
  String get catalogTitleSierpinskiCarpet => 'Килим Sierpinski';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Julia з кривою Sierpiński';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'Раціональна Julia Sierpinski';

  @override
  String get catalogTitleSierpinskiOctahedron3D => 'Октаедр Sierpinski у 3D';

  @override
  String get catalogTitleSierpinskiPentagon => 'П’ятикутник Sierpinski';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Тетраедр Sierpinski (2D-проєкція)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Трикутник Sierpinski';

  @override
  String get catalogTitleSineJulia => 'Синусна Julia';

  @override
  String get catalogTitleSineMandelbrot => 'Синусний Mandelbrot';

  @override
  String get catalogTitleSineMapLyapunov =>
      'Показник Lyapunov синусного відображення';

  @override
  String get catalogTitleSingularity => 'Сингулярність';

  @override
  String get catalogTitleSinhFractal => 'Фрактал гіперболічного синуса';

  @override
  String get catalogTitleSinhJulia => 'Julia з гіперболічним синусом';

  @override
  String get catalogTitleSinhMandelbrot => 'Mandelbrot з гіперболічним синусом';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'Повільна крапля B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'Повільні плями B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'Сніговий кристал';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'Сніжинки B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'Просторовий фрактал';

  @override
  String get catalogTitleSparseDustJulia => 'Julia: розріджений пил';

  @override
  String get catalogTitleSphereflake => 'Сніжинка зі сфер';

  @override
  String get catalogTitleSphericalChaosGame => 'Сферична гра хаосу';

  @override
  String get catalogTitleSphinxTiling => 'Мозаїка «Сфінкс»';

  @override
  String get catalogTitleSpiderFractal => 'Фрактал павука';

  @override
  String get catalogTitleSpiderJulia => 'Julia: павук';

  @override
  String get catalogTitleSpiralJulia => 'Спіральна Julia';

  @override
  String get catalogTitleSplitComplexFractal => 'Подвійно-комплексний фрактал';

  @override
  String get catalogTitleSpringJulia => 'Julia: пружина';

  @override
  String get catalogTitleSprottCaseA => 'Система Sprott: випадок A';

  @override
  String get catalogTitleSprottCaseB => 'Система Sprott: випадок B';

  @override
  String get catalogTitleSprottCaseC => 'Система Sprott: випадок C';

  @override
  String get catalogTitleSprottCaseD => 'Система Sprott: випадок D';

  @override
  String get catalogTitleSprottCaseE => 'Система Sprott: випадок E';

  @override
  String get catalogTitleSprottCaseF => 'Система Sprott: випадок F';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'Модель Turing зі стійкими квадратами';

  @override
  String get catalogTitleStainsB3678S235678 => 'Плями B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov =>
      'Стандартне відображення (Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'Стандартне відображення (Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'Стандартне відображення K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'Стандартне відображення K=6.0';

  @override
  String get catalogTitleStarJulia => 'Julia: зірка';

  @override
  String get catalogTitleSteffensenOrder8 =>
      'Метод Steffensen восьмого порядку';

  @override
  String get catalogTitleSteinerChain => 'Ланцюг Steiner';

  @override
  String get catalogTitleStrangeNonchaoticAttractor =>
      'Дивний нехаотичний атрактор';

  @override
  String get catalogTitleSubstitutionDiffractionField =>
      'Дифракційне поле підстановок';

  @override
  String get catalogTitleSuperexponential => 'Суперекспонента';

  @override
  String get catalogTitleSuperformulaBloom => 'Цвітіння суперформули';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'Перетворення суперфрактала (випадкова IFS)';

  @override
  String get catalogTitleSvenssonArc => 'Дуга Svensson';

  @override
  String get catalogTitleSvenssonAttractor => 'Атрактор Svensson';

  @override
  String get catalogTitleSvenssonBay => 'Затока Svensson';

  @override
  String get catalogTitleSvenssonBloom => 'Цвітіння Svensson';

  @override
  String get catalogTitleSvenssonClassic => 'Класика Svensson';

  @override
  String get catalogTitleSvenssonCoral => 'Корал Svensson';

  @override
  String get catalogTitleSvenssonCyclone => 'Циклон Svensson';

  @override
  String get catalogTitleSvenssonDisk => 'Диск Svensson';

  @override
  String get catalogTitleSvenssonEye => 'Око Svensson';

  @override
  String get catalogTitleSvenssonFan => 'Віяло Svensson';

  @override
  String get catalogTitleSvenssonHalo => 'Ореол Svensson';

  @override
  String get catalogTitleSvenssonIris => 'Райдужка Svensson';

  @override
  String get catalogTitleSvenssonLace => 'Мереживо Svensson';

  @override
  String get catalogTitleSvenssonMandala => 'Мандала Svensson';

  @override
  String get catalogTitleSvenssonMist => 'Туман Svensson';

  @override
  String get catalogTitleSvenssonNet => 'Сітка Svensson';

  @override
  String get catalogTitleSvenssonPetals => 'Пелюстки Svensson';

  @override
  String get catalogTitleSvenssonStorm => 'Буря Svensson';

  @override
  String get catalogTitleSvenssonTornado => 'Смерч Svensson';

  @override
  String get catalogTitleSvenssonTwist => 'Скручення Svensson';

  @override
  String get catalogTitleSvenssonWave => 'Хвиля Svensson';

  @override
  String get catalogTitleSwirlJulia => 'Julia: вихор';

  @override
  String get catalogTitleSymmetricIcon => 'Симетричний символ';

  @override
  String get catalogTitleTORTOISEToroidalFractal =>
      'Тороїдальний фрактал TORTOISE';

  @override
  String get catalogTitleTSUCSAttractor => 'Атрактор TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'Фрактал T-квадрата';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Takagi / бланманже / диявольські сходи';

  @override
  String get catalogTitleTalisFractal => 'Фрактал Talis';

  @override
  String get catalogTitleTamariAttractor => 'Атрактор Tamari';

  @override
  String get catalogTitleTangentFractal => 'Тангенсний фрактал';

  @override
  String get catalogTitleTangentJulia => 'Тангенсна Julia';

  @override
  String get catalogTitleTangentMandelbrot => 'Тангенсний Mandelbrot';

  @override
  String get catalogTitleTanhJulia => 'Julia з гіперболічним тангенсом';

  @override
  String get catalogTitleTanhMandelbrot =>
      'Mandelbrot з гіперболічним тангенсом';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Фрактал ряду Taylor';

  @override
  String get catalogTitleTempestAuroraTides =>
      'Бурхливі припливи полярного сяйва';

  @override
  String get catalogTitleTentMap => 'Наметове відображення';

  @override
  String get catalogTitleTerdragon => 'Потрійний дракон';

  @override
  String get catalogTitleTernaryCayleyLumen => 'Потрійне світло Cayley';

  @override
  String get catalogTitleTessarineJulia => 'Тесаринна Julia';

  @override
  String get catalogTitleTetrahedralOrbitLantern =>
      'Ліхтар тетраедричної орбіти';

  @override
  String get catalogTitleTetrationFractal => 'Фрактал тетрації';

  @override
  String get catalogTitleTgladSFormula => 'Формула Tglad';

  @override
  String get catalogTitleTheHatMonotile => 'Моноплитка «Капелюх»';

  @override
  String get catalogTitleTheSpectreMonotile => 'Моноплитка «Привид»';

  @override
  String get catalogTitleThistleJulia => 'Julia: будяк';

  @override
  String get catalogTitleThomaePopcornFunction => 'Функція попкорну Thomae';

  @override
  String get catalogTitleThomasAttractor => 'Атрактор Thomas';

  @override
  String get catalogTitleThueMorseQuilt => 'Ковдра Thue-Morse';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'Mandelbulb із часовою модуляцією';

  @override
  String get catalogTitleTinkerbellClassic => 'Класичний Tinkerbell';

  @override
  String get catalogTitleTinkerbellDistorted => 'Викривлений Tinkerbell';

  @override
  String get catalogTitleTinkerbellMap => 'Відображення Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'Кільце Tinkerbell';

  @override
  String get catalogTitleTinkerbellWing => 'Крило Tinkerbell';

  @override
  String get catalogTitleTranscendentalSin => 'Трансцендентний синус';

  @override
  String get catalogTitleTricornCubic => 'Кубічний Tricorn';

  @override
  String get catalogTitleTricornCubicJulia => 'Кубічна Julia Tricorn';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'Логарифмічно-полярна мозаїка Tricorn';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Фрактальна мозаїка Truchet';

  @override
  String get catalogTitleTurmite => 'Мураха-автомат';

  @override
  String get catalogTitleTwinDragon => 'Подвійний дракон';

  @override
  String get catalogTitleTwinSpiralJulia => 'Julia: подвійна спіраль';

  @override
  String get catalogTitleTwistedRingCircles => 'Кола скрученого кільця';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Автомати Ulam-Warburton / із зубочисток';

  @override
  String get catalogTitleUndefinedFractal => 'Невизначений фрактал';

  @override
  String get catalogTitleVase => 'Ваза';

  @override
  String get catalogTitleVicsekFractal => 'Фрактал Vicsek';

  @override
  String get catalogTitleVirialFractal => 'Віріальний фрактал';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Філотаксис Vogel';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'Фрактальні тріщини Voronoi';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'Перегляд басейнів Wada / зрешечених басейнів';

  @override
  String get catalogTitleWalledCitiesB45678S2345 =>
      'Міста за мурами B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Атрактор Wang-Sun';

  @override
  String get catalogTitleWangSunCangAttractor => 'Атрактор Wang-Sun-Cang';

  @override
  String get catalogTitleWashedAway => 'Змито водою';

  @override
  String get catalogTitleWeierstrassElliptic => 'Еліптична функція Weierstrass';

  @override
  String get catalogTitleWeierstrassFunction => 'Функція Weierstrass';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Функція Weierstrass (a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Корені Weierstrass';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'Гранична множина перлин дикого вузла';

  @override
  String get catalogTitleWolframRule30 => 'Правило 30 Wolfram';

  @override
  String get catalogTitleXORMunchingSquares =>
      'Квадрати, що поглинають один одного (XOR)';

  @override
  String get catalogTitleYuWangAttractor => 'Атрактор Yu-Wang';

  @override
  String get catalogTitleZOrderCurveMorton => 'Крива Z-порядку (Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'Відображення Zaslavskii';

  @override
  String get catalogTitleZaslavskyMap => 'Відображення Zaslavsky';

  @override
  String get catalogTitleZhouChenAttractor => 'Атрактор Zhou-Chen';

  @override
  String get catalogTitleZigZagJulia => 'Julia: зигзаг';

  @override
  String get catalogTitleZonePlateMoire => 'Муар зонної пластинки';

  @override
  String get tabExplore => 'Огляд';

  @override
  String get gaussianWalk => 'Блукання';

  @override
  String get gaussianZoomIn => 'Збільшити';

  @override
  String get gaussianZoomOut => 'Зменшити';

  @override
  String get gaussianMapOnly =>
      'Точна карта обмеженої області. Блукання й пошук компонентів поки недоступні.';

  @override
  String gaussianDomain(int bound) {
    return 'Обчислена область B=$bound: −B ≤ a,b ≤ B; поза нею обчислень немає';
  }

  @override
  String get gaussianComputing => 'Точне обчислення простих чисел…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count простих чисел',
      many: '$count простих чисел',
      few: '$count прості числа',
      one: '$count просте число',
    );
    return 'Точно визначено: $_temp0';
  }

  @override
  String get gaussianError =>
      'Не вдалося виконати обчислення. Повторіть спробу або зменште область.';

  @override
  String get gaussianBound => 'Півширина області B (1–128)';

  @override
  String get gaussianInvalidBound => 'Введіть ціле число від 1 до 128.';

  @override
  String get gaussianCoordinates => 'Введіть цілі координати a та b.';

  @override
  String get gaussianSelect => 'Вибрати кандидата';

  @override
  String get gaussianSetStart => 'Задати початок';

  @override
  String get gaussianStepLimit => 'Максимальний квадрат кроку';

  @override
  String get gaussianPlay => 'Запустити збільшення радіуса';

  @override
  String get gaussianPause => 'Призупинити збільшення радіуса';

  @override
  String get gaussianStep => 'Крок до кандидата';

  @override
  String get gaussianUndo => 'Скасувати крок';

  @override
  String get gaussianResetPath => 'Скинути шлях';

  @override
  String get gaussianBoundaryUnknown => ' · можливе продовження за межею';

  @override
  String get gaussianBoundaryContained => ' · дотику до межі не виявлено';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps кроків',
      many: '$steps кроків',
      few: '$steps кроки',
      one: '$steps крок',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size простих чисел',
      many: '$size простих чисел',
      few: '$size прості числа',
      one: '$size просте число',
    );
    return 'Шлях: $_temp0 · компонента: $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps кроків',
      many: '$steps кроків',
      few: '$steps кроки',
      one: '$steps крок',
    );
    return 'Початок: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'Кандидат: ($a, $b) · норма $norm · $state';
  }

  @override
  String get gaussianPrime => 'Гаусове просте число';

  @override
  String get gaussianComposite => 'не є гаусовим простим числом';

  @override
  String get gaussianUncomputed => 'не обчислено — поза областю';

  @override
  String get gaussianUnavailable =>
      'Ефекти, порівняння й аналіз Fourier доступні лише в режимі «Огляд».';

  @override
  String get gaussianAbout => 'Математичні основи';

  @override
  String get gaussianMath =>
      'Поза осями число a+bi просте, якщо a²+b² — звичайне просте число. На осі модуль ненульової координати має бути простим числом і давати остачу 3 за модулем 4. Початок координат і одиниці кільця виключено. Ця скінченна карта не доводить теореми про нескінченний рів.';

  @override
  String get quaternionBack => 'До карти гаусових чисел';

  @override
  String get quaternionTitle => 'Зріз кватерніонів із простою нормою';

  @override
  String quaternionDisclosure(int slice) {
    return 'Цілочислові точки (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² — звичайне просте число; лише зріз зі сталим d.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'Вибрано ($a, $b, $c, $d) · норма $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps кроків',
      many: '$steps кроків',
      few: '$steps кроки',
      one: '$steps крок',
    );
    return 'Блукання: $_temp0 · компонента $size · лише для сталого d=$slice · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => 'можливе продовження за межею';

  @override
  String get quaternionBoundaryContained => 'у межах області';

  @override
  String quaternionStepLimit(int limit) {
    return 'Межа квадрата кроку: $limit';
  }

  @override
  String get quaternionStep => 'Крок';

  @override
  String get quaternionUndo => 'Скасувати крок';

  @override
  String get quaternionResetPath => 'Скинути шлях';

  @override
  String get quaternionCapture => 'Знімок PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'Щоб зберегти графік у PNG, перейдіть до 3D-вигляду.';

  @override
  String get quaternionCaptured => 'Вигляд зі сталим d збережено у форматі PNG';

  @override
  String get quaternionDecreaseSlice => 'Зменшити стале d';

  @override
  String get quaternionIncreaseSlice => 'Збільшити стале d';

  @override
  String get quaternionCoordinateList => 'Список координат';

  @override
  String get quaternionView3d => '3D-вигляд';

  @override
  String get quaternionResetView => 'Скинути вигляд';

  @override
  String get quaternionNormLegend =>
      'Позначення норм: показано норми, що є звичайними простими числами. Поворот камери змінює проєкцію, а не склад множини.';

  @override
  String get quaternionPointsSemantic =>
      'Точки кватерніонів із простою нормою. Повертайте клавішами зі стрілками. Щоб вибрати точки, які перекриваються, відкрийте список координат.';

  @override
  String get quaternionListSemantic =>
      'Координати кватерніонів із простою нормою. Активуйте рядок, щоб переглянути точку.';

  @override
  String get tabFavorites => 'Обране';

  @override
  String get tabSettings => 'Налаштування';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageSystem => 'Системна';

  @override
  String get settingsLanguageSaveFailed =>
      'Не вдалося зберегти мову. Спробуйте ще раз.';

  @override
  String get settingsPreferenceSaveFailed =>
      'Не вдалося зберегти цю зміну. Спробуйте ще раз.';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get catalogTitle => 'Каталог фракталів';

  @override
  String get semanticExploreCatalog => 'Оглянути каталог';

  @override
  String get viewerBackToCatalog => 'До каталогу';

  @override
  String get viewerAddToFavorites => 'Додати до обраного';

  @override
  String get viewerRemoveFromFavorites => 'Вилучити з обраного';

  @override
  String get autoExploreSaveView => 'Зберегти цей вигляд';

  @override
  String get viewerAddedToFavorites => 'Додано до обраного';

  @override
  String get viewerRemovedFromFavorites => 'Вилучено з обраного';

  @override
  String get catalogFavoriteSaveFailed =>
      'Не вдалося зберегти зміни в обраному. Спробуйте ще раз.';

  @override
  String get catalogStartHere => 'Почніть тут';

  @override
  String get catalogRecent => 'Нещодавні';

  @override
  String get catalogAllDimensions => 'Усі виміри';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'Фільтр за вимірністю: $value';
  }

  @override
  String get catalogDimensionFilterHint => 'Відкриває меню';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'Пошук за назвою, формулою або сімейством';

  @override
  String get catalogNameFormulaOrFamily => 'Назва, формула або сімейство';

  @override
  String get catalogSearchHint => 'Пошук фракталів';

  @override
  String get catalogFavoritesEmpty =>
      'В обраному ще нічого немає. Торкніться зірочки на фракталі, щоб додати його сюди.';

  @override
  String get catalogRecentEmpty =>
      'Ви ще нічого не відкривали. Тут з’являться відкриті фрактали.';

  @override
  String get catalogGoToExplore => 'До огляду';

  @override
  String get catalogSearchEmpty => 'За вашим запитом фракталів не знайдено.';

  @override
  String get catalogSearchSuggestion =>
      'Введіть назву сімейства, наприклад Julia або Lyapunov.';

  @override
  String get catalogApproximatePreview =>
      'Наближений перегляд зі зниженою якістю';

  @override
  String get catalogApproximatePreviewShort => 'Наближено';

  @override
  String get catalogMathDetails => 'Формула й обмеження';

  @override
  String get actionClearSearch => 'Очистити пошук';

  @override
  String get catalogClearFilters => 'Очистити все';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результатів',
      many: '$count результатів',
      few: '$count результати',
      one: '$count результат',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'Перегляд фракталів';

  @override
  String get semanticFractalCanvas => 'Інтерактивне полотно фрактала';

  @override
  String get controlsTitle => 'Керування';

  @override
  String get presetsTitle => 'Набори';

  @override
  String get batchExportTitle => 'Пакетний експорт';

  @override
  String get batchExportAllPresets => 'Експортувати всі набори';

  @override
  String get batchExportPreparing => 'Підготовка…';

  @override
  String get batchExportCancelling => 'Скасування…';

  @override
  String get batchExportCancelled => 'Скасовано';

  @override
  String get batchExportDone => 'Готово';

  @override
  String batchExportPartial(int exported, int total) {
    return 'Експортовано $exported із $total';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До галереї не скопійовано $count зображень',
      many: 'До галереї не скопійовано $count зображень',
      few: 'До галереї не скопійовано $count зображення',
      one: 'До галереї не скопійовано $count зображення',
    );
    return '$_temp0 (збережено лише в папці застосунку).';
  }

  @override
  String get batchExportNoPresets => 'Немає наборів для експорту.';

  @override
  String get batchExportSavedTo => 'Збережено в:';

  @override
  String get batchExportContactSheet => 'Аркуш мініатюр';

  @override
  String get batchExportCancel => 'Скасувати';

  @override
  String get actionClose => 'Закрити';

  @override
  String get actionDismiss => 'Приховати';

  @override
  String get actionCancel => 'Скасувати';

  @override
  String get actionApply => 'Застосувати';

  @override
  String get builtInPresets => 'Вбудовані';

  @override
  String get userPresets => 'Ваші набори';

  @override
  String get loadingPresets => 'Завантаження наборів…';

  @override
  String get noUserPresets => 'Ще немає збережених наборів.';

  @override
  String get presetsLoadFailed => 'Не вдалося завантажити набори.';

  @override
  String get savePreset => 'Зберегти набір';

  @override
  String get presetNameHint => 'Назва набору';

  @override
  String get presetSaved => 'Набір збережено';

  @override
  String get presetNameRequired => 'Введіть назву набору.';

  @override
  String presetSaveFailed(String error) {
    return 'Не вдалося зберегти набір: $error';
  }

  @override
  String get sectionActions => 'Дії';

  @override
  String get sectionParameters => 'Параметри';

  @override
  String get sectionGlow => 'Сяйво';

  @override
  String get glowEnable => 'Увімкнути';

  @override
  String get glowStrength => 'Сила';

  @override
  String get glowSoftness => 'М’якість';

  @override
  String get resetView => 'Скинути вигляд';

  @override
  String get resetParams => 'Скинути параметри';

  @override
  String get randomize => 'Випадково';

  @override
  String get kaleidoscopeEnable => 'Увімкнути';

  @override
  String get kaleidoscopeSectors => 'Сектори';

  @override
  String get kaleidoscopeRotation => 'Повернути';

  @override
  String get kaleidoscopeMirror => 'Віддзеркалення';

  @override
  String get kaleidoscopeMirrorAlternate => 'Почергове';

  @override
  String get kaleidoscopeMirrorDouble => 'Подвійне';

  @override
  String get kaleidoscopeMirrorTriple => 'Потрійне';

  @override
  String get kaleidoscopeMirrorNone => 'Немає';

  @override
  String get exportTitle => 'Експорт';

  @override
  String get exportQuickPresets => 'Швидкі набори';

  @override
  String get exportPresetSocial => 'Соцмережі';

  @override
  String get exportPresetHighQuality => 'Висока якість';

  @override
  String get exportPresetWeb => 'Для вебу';

  @override
  String get exportPresetTransparent => 'Прозорість';

  @override
  String get exportFormat => 'Формат';

  @override
  String get exportFormatHintPng =>
      'Без втрат якості, з підтримкою прозорості. Найкраще для редагування.';

  @override
  String get exportFormatHintJpg =>
      'Менший файл, зручно ділитися. Без прозорості.';

  @override
  String get exportFormatHintWebp =>
      'Кодування WebP ще недоступне. Натомість експорт виконується у PNG.';

  @override
  String get exportResolution => 'Роздільність';

  @override
  String get exportWidth => 'Ширина';

  @override
  String get exportHeight => 'Висота';

  @override
  String get exportQuality => 'Якість';

  @override
  String get exportAdvancedOptions => 'Додаткові опції';

  @override
  String get exportTransparentBg => 'Прозоре тло';

  @override
  String get exportTransparentBgHint => 'Прибрати тло для накладання';

  @override
  String get exportEmbedMetadata => 'Вбудувати метадані';

  @override
  String get exportEmbedMetadataHint =>
      'Додати параметри фрактала до файлу зображення';

  @override
  String get exportWatermark => 'Водяний знак';

  @override
  String get exportWatermarkHint =>
      'Додати в кутку невелику позначку @FractalForge';

  @override
  String get exportQuoteOverlay => 'Накласти цитату';

  @override
  String get exportQuoteOverlayHint =>
      'Під час експорту колір кожного пікселя літери інвертується відносно фрактала.';

  @override
  String get exportQuoteOverlayPlaceholder =>
      'Введіть цитату для розміщення в центрі';

  @override
  String get textOverlayTitle => 'Текст поверх зображення';

  @override
  String get textOverlaySubtitle =>
      'Додайте короткий підпис поверх готового зображення.';

  @override
  String get tooltipTextOverlayOn => 'Текст увімкнено. Утримуйте, щоб змінити.';

  @override
  String get tooltipTextOverlayOff =>
      'Текст вимкнено. Торкніться, щоб додати текст.';

  @override
  String get exportScreenResolution => 'Розмір екрана';

  @override
  String get exportSummary => 'Підсумок експорту';

  @override
  String get exportNow => 'Експортувати';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'Прозорий PNG';

  @override
  String exportFailed(String error) {
    return 'Не вдалося експортувати: $error';
  }

  @override
  String get exportSaved => 'Експортований файл збережено';

  @override
  String get exportSavedAppFolderOnly => 'Збережено лише в папці застосунку.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'Збережено лише в папці застосунку. Меню поширення не відкрилося.';

  @override
  String get exporting => 'Експорт…';

  @override
  String get actionRetry => 'Повторити';

  @override
  String get actionOpenSettings => 'Відкрити налаштування';

  @override
  String get share => 'Поділитися';

  @override
  String get loadingShaders => 'Завантаження шейдерів…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia =>
      'Julia з простими степенями Fibonacci';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), c стале; спочатку (z,w) = (p,p). Простір C² має чотири дійсні координати. Цей початковий 2D-зріз не є інваріантним. Після k оновлень степінь першої координати дорівнює F(k+2). Золотий: вихід на простому степені (k=1: 2; k=2: 3; k=3: 5; k=5: 13). Синій: решта кроків виходу. Темний: за N кроків виходу немає, але обмеженість не доведено. Пурпуровий: чисельно визначити не вдалося, завжди непрозорий. Обидва модулі мають перевищувати R=max(2+|c|, bailout); порівняння з рухомою комою не є доказом. Простого індексу недостатньо: F19 = 4181 = 37 × 113. Прості степені завжди виділено. Ці фіксовані дискретні смуги не використовують квадратичного згладжування.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'Для прозорого PNG Fibonacci потрібен справний графічний процесор. ЦП виводить лише RGB. Виберіть непрозорий експорт або перейдіть на ГП.';

  @override
  String get moduleBurningShip => 'Палаючий корабель';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'Числові стіни';

  @override
  String get numberWallSource => 'Послідовність';

  @override
  String get numberWallPrime => 'Простий модуль';

  @override
  String get numberWallColumns => 'Стовпці';

  @override
  String get numberWallRows => 'Рядки';

  @override
  String get numberWallOrigin => 'Початковий номер стовпця';

  @override
  String get numberWallColorMode => 'Розфарбування клітин';

  @override
  String get numberWallWindows => 'Двійкові вікна';

  @override
  String get numberWallPrimeHint =>
      'Введіть десяткові цифри й натисніть «Застосувати», щоб перевірити простоту числа.';

  @override
  String get numberWallApplyPrime => 'Застосувати перевірене просте число';

  @override
  String get numberWallCheckingPrime => 'Точна перевірка на простоту…';

  @override
  String get numberWallPrimeApplied => 'Перевірене просте число застосовано.';

  @override
  String get numberWallPrimeUnverified =>
      'Не перевірено. Залишено попереднє значення.';

  @override
  String get numberWallPrimeInvalid =>
      'Некоректне просте число. Залишено попереднє значення.';

  @override
  String get numberWallVerifying => 'Перевірка модуля…';

  @override
  String get numberWallComputing =>
      'Точне обчислення стіни над скінченним полем…';

  @override
  String get numberWallVerificationFailed =>
      'Не вдалося перевірити налаштування числової стіни.';

  @override
  String get numberWallRetainedUnverified =>
      'Модуль не перевірено. Залишено попередню точну стіну.';

  @override
  String get numberWallRetainedInvalid =>
      'Некоректний простий модуль. Залишено попередню точну стіну.';

  @override
  String get numberWallRetainedOrigin =>
      'Замалий початковий номер стовпця. Залишено попередню стіну.';

  @override
  String get numberWallCancelled =>
      'Перевірку скасовано. Залишено попередню стіну.';

  @override
  String get numberWallContinue => 'Продовжити перевірку';

  @override
  String get numberWallExactCanvas =>
      'Точне цілочислове поле · показ на полотні';

  @override
  String get numberWallExactSampler =>
      'Точне цілочислове поле · показ через ГП';

  @override
  String get numberWallGpuUnavailable =>
      'Показ через ГП недоступний. Виберіть «Авто» або ЦП.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'Клітина m=$row, n=$column, p=$prime, остача=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'Ділиться на p';

  @override
  String get numberWallNonzero => 'Не ділиться на p';

  @override
  String get numberWallForeground => 'Колір ненульових значень';

  @override
  String get numberWallZero => 'Колір нуля';

  @override
  String get numberWallBackground => 'Колір тла';

  @override
  String get numberWallGrid => 'Лінії сітки';

  @override
  String get numberWallRandomizeModulus =>
      'Випадковий модуль (лише з перевірених варіантів)';

  @override
  String get numberWallSeed => 'Зерно генератора';

  @override
  String get numberWallUndo => 'Скасувати випадковий вибір';

  @override
  String get numberWallReplay => 'Повторити із цим зерном';

  @override
  String get numberWallColorHex => 'Шістнадцятковий RGB (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'Точна статична стіна: анімація, цикл камери й візуальні ефекти недоступні.';

  @override
  String get numberWallResidues => 'Остачі';

  @override
  String get numberWallSignedPagoda => 'Пагода зі знаками';

  @override
  String get numberWallRook => 'Тура';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'Квадрати';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'Глибоке збільшення';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'Калейдоскоп';

  @override
  String get paramIterations => 'Ітерації';

  @override
  String get moduleFeedbackLoop => 'Петля зворотного зв’язку';

  @override
  String get feedbackRotation => 'Поворот за кадр (°)';

  @override
  String get feedbackScale => 'Масштаб за кадр';

  @override
  String get feedbackOffsetX => 'Зсув по горизонталі (частка ширини)';

  @override
  String get feedbackOffsetY => 'Зсув по вертикалі (частка висоти)';

  @override
  String get feedbackHue => 'Зсув відтінку за кадр (°)';

  @override
  String get feedbackDecay => 'Згасання за кадр';

  @override
  String get feedbackSeed => 'Початкова форма';

  @override
  String get feedbackDot => 'Точка';

  @override
  String get feedbackRing => 'Кільце';

  @override
  String get feedbackLine => 'Лінія';

  @override
  String get feedbackTunnel => 'Тунель';

  @override
  String get feedbackBloom => 'Сяйво';

  @override
  String get feedbackStep => 'Крок';

  @override
  String get feedbackReset => 'Скинути зворотний зв’язок';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Кадр $countString';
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

    return 'Поворот $rotationString°, масштаб $scaleString, згасання $decayString, зсув по горизонталі $offsetXString, по вертикалі $offsetYString, зсув відтінку $hueString°, початкова форма: $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'Увімкнено зменшення руху. Натисніть «Крок», щоб перейти на один кадр уперед.';

  @override
  String get feedbackRenderFailed =>
      'Не вдалося намалювати кадр зі зворотним зв’язком. Скиньте зворотний зв’язок і натисніть «Крок».';

  @override
  String get langtonAntRule => 'Правило поворотів (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'Введіть від 2 до 20 літер, лише L або R.';

  @override
  String get langtonAntComputing => 'Обчислення сітки мурахи…';

  @override
  String langtonAntBoundary(int steps) {
    return 'Зупинка на кроці $steps: досягнуто межі сітки.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'Поточний крок: $steps';
  }

  @override
  String get paramSteps => 'Кроки';

  @override
  String get paramBailout => 'Поріг виходу';

  @override
  String get paramPower => 'Степінь';

  @override
  String get paramColorScheme => 'Колірна схема';

  @override
  String get paramFractalType => 'Тип фрактала';

  @override
  String get paramJuliaCReal => 'Julia C (дійсна частина)';

  @override
  String get paramJuliaCImag => 'Julia C (уявна частина)';

  @override
  String get paramPhoenixCReal => 'Phoenix C (дійсна частина)';

  @override
  String get paramPhoenixCImag => 'Phoenix C (уявна частина)';

  @override
  String get paramPhoenixP => 'Phoenix P (пам’ять)';

  @override
  String get paramOpacity => 'Непрозорість';

  @override
  String get paramLockOverlay => 'Зафіксувати накладку';

  @override
  String get paramTransparentBg => 'Прозоре тло';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'Скульптура';

  @override
  String get colorFire => 'Вогонь';

  @override
  String get colorOcean => 'Океан';

  @override
  String get colorPsychedelic => 'Психоделія';

  @override
  String get colorGrayscale => 'Відтінки сірого';

  @override
  String get colorPhoenix => 'Phoenix';

  @override
  String get fractalTypeMandelbulb => 'Mandelbulb';

  @override
  String get fractalTypeMandelbox => 'Mandelbox';

  @override
  String get fractalTypeJulia => 'Julia';

  @override
  String get fractalTypeSierpinski => 'Sierpinski';

  @override
  String get tooltipOpenControls => 'Керування';

  @override
  String get tooltipOpenPresets => 'Набори';

  @override
  String get tooltipExport => 'Експорт';

  @override
  String get viewerActionsMenu => 'Дії перегляду';

  @override
  String get tooltipWallpaper => 'Зробити шпалерами';

  @override
  String get tooltipResetViewWithParams =>
      'Скинути вигляд. Утримуйте, щоб скинути параметри.';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'Ітерації +. Утримуйте для −.';

  @override
  String get tooltipColorSchemeWithPalette =>
      'Колірна схема. Утримуйте, щоб відкрити палітру.';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'Випадкові параметри. Утримуйте, щоб відкрити керування.';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'Випадкова палітра. Утримуйте, щоб налаштувати палітру.';

  @override
  String get tooltipQuickSaveWithOptions =>
      'Зберегти зображення. Утримуйте, щоб вибрати спосіб збереження й поширення.';

  @override
  String get tooltipKaleidoscopeOn => 'Калейдоскоп увімкнено';

  @override
  String get tooltipKaleidoscopeOff => 'Калейдоскоп вимкнено';

  @override
  String get tooltipCameraLooper => 'Цикл камери';

  @override
  String get tooltipPlayLooper => 'Відтворити цикл камери';

  @override
  String get tooltipPauseLooper => 'Призупинити цикл камери';

  @override
  String get tooltipFourierOn => 'Перегляд Fourier увімкнено';

  @override
  String get tooltipFourierOff => 'Перегляд Fourier вимкнено';

  @override
  String get fourierOptionsDescription =>
      'Перегляньте поточний фрактал у просторовій і частотній областях.';

  @override
  String get fourierSettingsTitle => 'Перегляд Fourier';

  @override
  String get fourierDisplay => 'Показ';

  @override
  String get fourierSplit => 'Поруч';

  @override
  String get fourierSpectrum => 'Спектр';

  @override
  String get fourierResolution => 'Роздільність';

  @override
  String get fourierResolutionAuto => 'Авто';

  @override
  String get fourierWindowHann => 'Застосувати до зображення вікно Hann';

  @override
  String get fourierRemoveDc => 'Вилучити середній рівень (DC)';

  @override
  String get fourierOpenLab =>
      'Відкрити лабораторію фрактальної невизначеності';

  @override
  String get fourierSpatialUnitsNote =>
      'Просторові частоти вимірюються в циклах на область перегляду, а не в герцах.';

  @override
  String get fourierFiniteDisclaimer =>
      'Скінченний чисельний експеримент, а не математичний доказ.';

  @override
  String get fourierRequiresApp =>
      'Для аналізу Fourier потрібно встановити застосунок.';

  @override
  String get fourierUnavailable => 'Не вдалося запустити аналіз Fourier.';

  @override
  String get fourierUpdatingSpectrum => 'Оновлення спектра…';

  @override
  String get fourierFrameUnavailable => 'Спектр цього кадру недоступний';

  @override
  String get fourierFrameUnavailableRetained =>
      'Спектр поточного кадру недоступний. Показано останній доступний результат.';

  @override
  String get fourierSpectrumSemantic => 'Спектр Fourier';

  @override
  String get fourierLowPower => 'потужність низьких частот';

  @override
  String get fourierMidPower => 'потужність середніх частот';

  @override
  String get fourierHighPower => 'потужність високих частот';

  @override
  String get fourierDominantVariation =>
      'Переважна вісь енергії спектра Fourier';

  @override
  String get fourierNoStrongDirectionalAxis => 'Виразного напрямку не виявлено';

  @override
  String get fourierOrientationHorizontal => 'горизонтальна';

  @override
  String get fourierOrientationVertical => 'вертикальна';

  @override
  String get fourierOrientationDiagonal => 'діагональна';

  @override
  String get fourierDegrees => 'градусів';

  @override
  String get fourierAt => 'під кутом';

  @override
  String get fourierPercent => 'відсотків';

  @override
  String get fourierEntropy => 'спектральна ентропія';

  @override
  String get fourierFlatness => 'пласкість спектра';

  @override
  String get fourierAnisotropy => 'анізотропія';

  @override
  String get fourierFlux => 'спектральний потік';

  @override
  String get fourierViewportAnalysis =>
      'Скінченний чисельний аналіз базового поля поточної області перегляду.';

  @override
  String get fourierBaseFieldNote =>
      'Для аналізу відтворюється фактичне базове поле, яке будує активний рендерер. Ефекти рідини, морфінгу, святкові ефекти й накладки інтерфейсу не враховуються.';

  @override
  String get compareDivider => 'Роздільник порівняння';

  @override
  String get fourierSpatialPane => 'Зображення базового просторового поля';

  @override
  String get fourierSpectrumPane => 'Вибірка модулів перетворення Fourier';

  @override
  String get uncertaintyLabTitle => 'Лабораторія фрактальної невизначеності';

  @override
  String get uncertaintyLabIntro =>
      'Оцініть, наскільки скінченний сигнал може залишатися зосередженим одночасно у вибраній просторовій масці й масці Fourier. Координати спектра — частоти скінченної сітки, а не чутні частоти в герцах.';

  @override
  String get uncertaintyExperiment => 'Експеримент';

  @override
  String get uncertaintyProductDust =>
      'Пил із добутку множин без середніх третин';

  @override
  String get uncertaintySierpinski => 'Килим Sierpiński';

  @override
  String get uncertaintyOrthogonalLines => 'Пара перпендикулярних прямих';

  @override
  String get uncertaintyLineObstruction =>
      'Відома перешкода для перпендикулярних прямих';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'Самої пористості за кулями недостатньо, щоб виключити прямі частотні коридори. Багатовимірна теорема Cohen передбачає пористість за кулями у фізичному просторі та за прямими в частотному просторі на всіх відповідних масштабах.';

  @override
  String get uncertaintyRecursionDepth => 'Глибина рекурсії';

  @override
  String get uncertaintyBaseGrid => 'Сітка з основою 3';

  @override
  String get uncertaintySpatialMask => 'Просторова маска X';

  @override
  String get uncertaintyFourierMask => 'Маска Fourier Y';

  @override
  String get uncertaintyOccupiedCells => 'зайнятих клітин';

  @override
  String get uncertaintyTotalCells => 'усього клітин';

  @override
  String get uncertaintyEstimating => 'Оцінювання…';

  @override
  String get uncertaintyRun => 'Запустити скінченний експеримент';

  @override
  String get uncertaintyUnavailable => 'Експеримент недоступний';

  @override
  String get uncertaintyEstimatedNorm =>
      'Оцінка норми обмеженого перетворення Fourier';

  @override
  String get uncertaintyRetainedEnergy =>
      'Оцінка максимальної збереженої енергії';

  @override
  String get uncertaintyWorstLeakage => 'Оцінка мінімального витоку';

  @override
  String get uncertaintyHilbertSchmidt => 'Оцінка Hilbert–Schmidt';

  @override
  String get uncertaintyConvergenceResidual => 'Нев’язка збіжності';

  @override
  String get uncertaintyAfterIterations => 'після ітерацій';

  @override
  String get uncertaintyConverged => 'збіжності досягнуто';

  @override
  String get uncertaintyNotConverged => 'збіжності не досягнуто';

  @override
  String get uncertaintyFiniteEstimate => 'Скінченна емпірична оцінка.';

  @override
  String get shareToSocialTargets => 'Поділитися в X / Reddit';

  @override
  String get tooltipShareImage => 'Поділитися зображенням';

  @override
  String get wallpaperTitle => 'Шпалери';

  @override
  String get wallpaperAndroidNote =>
      'Експортує зображення в рідній роздільності пристрою та встановлює його як шпалери.';

  @override
  String get wallpaperIosNote =>
      'iOS не дозволяє застосункам установлювати шпалери напряму. Ми збережемо зображення у «Фото», щоб ви могли встановити його звідти.';

  @override
  String get wallpaperTarget => 'Екран';

  @override
  String get wallpaperTargetHome => 'Головний';

  @override
  String get wallpaperTargetLock => 'Блокування';

  @override
  String get wallpaperTargetBoth => 'Обидва';

  @override
  String get wallpaperPresets => 'Набори';

  @override
  String get wallpaperPresetPlain => 'Без змін';

  @override
  String get wallpaperPresetHome => 'Для головного екрана';

  @override
  String get wallpaperPresetLock => 'Для екрана блокування';

  @override
  String get wallpaperSaveCopy => 'Зберегти копію';

  @override
  String get wallpaperSaveCopySubtitle => 'Також зберігає копію в галереї.';

  @override
  String get wallpaperApply => 'Застосувати';

  @override
  String get wallpaperApplied => 'Шпалери готові';

  @override
  String get wallpaperSavedToPhotos => 'Збережено у «Фото»';

  @override
  String get wallpaperFailed => 'Не вдалося встановити шпалери';

  @override
  String get wallpaperAppliedCopyFailed =>
      'Шпалери готові, але не вдалося зберегти копію';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'Копію збережено лише в папці застосунку.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'Не вдалося встановити шпалери: $error';
  }

  @override
  String get presetDefault => 'Типовий';

  @override
  String get presetClassic => 'Класика';

  @override
  String get presetSoftGlow => 'М’яке сяйво';

  @override
  String get presetPsychedelic => 'Психоделія';

  @override
  String get presetDeepBloom => 'Глибоке світіння';

  @override
  String get tooltipExpand => 'Розгорнути';

  @override
  String get tooltipCollapse => 'Згорнути';

  @override
  String get tooltipPreviousParameter => 'Попередній параметр';

  @override
  String get tooltipNextParameter => 'Наступний параметр';

  @override
  String get errorOverlayNotReady => 'Накладка ще не готова';

  @override
  String get errorCameraNotReady => 'Камера ще не готова';

  @override
  String get shaderLoadFailed => 'Не вдалося завантажити шейдер';

  @override
  String get contextMenuResetView => 'Скинути вигляд';

  @override
  String get contextMenuOpenControls => 'Відкрити керування';

  @override
  String get contextMenuOpenPresets => 'Відкрити набори';

  @override
  String get contextMenuRandomize => 'Випадково';

  @override
  String get contextMenuExport => 'Експорт';

  @override
  String get gestureDoubleTapReset => 'Вигляд скинуто';

  @override
  String get exportActionSaveImage => 'Зберегти зображення';

  @override
  String get exportActionSaveAndShare => 'Зберегти й поділитися';

  @override
  String get exportSaveLocationHint =>
      'Зберігає в Pictures/FractalForge без запиту дозволу на доступ до сховища.';

  @override
  String exportSaveFolderHint(String path) {
    return 'Папка збереження: $path';
  }

  @override
  String get exportChooseFolderHint =>
      'Під час збереження виберіть або підтвердьте папку.';

  @override
  String get exportFormatFallbackPng => 'Заміна на PNG';

  @override
  String get exportSavedShareFailed =>
      'Файл збережено. Меню поширення не відкрилося. Спробуйте поділитися збереженим зображенням через «Фото».';

  @override
  String get accessibilityTitle => 'Доступність';

  @override
  String get accessibilityHighContrast => 'Високий контраст';

  @override
  String get accessibilityHighContrastHint =>
      'Яскраві кольори з максимальним контрастом';

  @override
  String get accessibilityReducedMotion => 'Менше руху';

  @override
  String get accessibilityReducedMotionHint => 'Мінімум анімацій і переходів';

  @override
  String get accessibilityLargeTargets => 'Великі зони дотику';

  @override
  String get accessibilityLargeTargetsHint =>
      'Збільшити розмір інтерактивних елементів';

  @override
  String get accessibilityZoomButtons => 'Кнопки масштабу';

  @override
  String get accessibilityZoomButtonsHint =>
      'Показувати кнопки збільшення й зменшення під час перегляду фрактала';

  @override
  String get accessibilityZoomSizeComparison => 'Порівняння розмірів';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'Порівнювати 2D-вигляд зі знайомими розмірами, вважаючи початкову ширину рівною одному метру.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'Збільшення приблизно в десять у степені $exponent разів.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'одному метру',
      'tenCentimetres': 'десяти сантиметрам на лінійці',
      'centimetre': 'одному сантиметру на лінійці',
      'millimetre': 'відстані між міліметровими поділками лінійки',
      'hair': 'товщині людської волосини',
      'redBloodCell': 'ширині еритроцита',
      'bacterium': 'ширині бактерії',
      'influenzaVirus': 'ширині вірусу грипу',
      'antibody': 'ширині антитіла',
      'glucoseMolecule': 'ширині молекули глюкози',
      'hydrogenAtom': 'ширині атома водню',
      'tenthOfAtom': 'десятій частині ширини атома водню',
      'other': 'сотій частині ширини атома водню',
    });
    return 'Якби початкова ширина зображення становила 1 метр, то тепер вона приблизно дорівнювала б $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive => 'Озвучення екрана активне';

  @override
  String get accessibilitySystemReducedMotion =>
      'У системі ввімкнено зменшення руху';

  @override
  String get accessibilitySystemHighContrast =>
      'У системі ввімкнено високий контраст';

  @override
  String get soundEffectsTitle => 'Звукові ефекти';

  @override
  String get soundEffectsEnabled => 'Звуки інтерфейсу';

  @override
  String get soundEffectsEnabledHint =>
      'Тихі звуки під час натискання кнопок і переходів';

  @override
  String get soundEffectsVolume => 'Гучність';

  @override
  String get semanticFractalViewer =>
      'Інтерактивний перегляд фрактала. Зводьте й розводьте пальці для зміни масштабу, перетягуйте для переміщення.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'Фрактал $name, $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'Фрактал $name, $dimension, у розділі «Почніть тут»';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'Повзунок «$label». Поточне значення: $value. Мінімум: $min, максимум: $max';
  }

  @override
  String get semanticNavExplore =>
      'Вкладка «Огляд». Перегляд каталогу фракталів.';

  @override
  String get semanticBackButton => 'Повернутися на попередній екран';

  @override
  String get semanticCloseButton => 'Закрити це діалогове вікно';

  @override
  String get semanticSearchField => 'Шукати фрактали за назвою';

  @override
  String get semanticExportButton =>
      'Експортувати поточний фрактал як зображення';

  @override
  String get semanticControlsButton =>
      'Відкрити керування параметрами фрактала';

  @override
  String get semanticPresetsButton => 'Відкрити збережені набори';

  @override
  String get semanticRandomizeButton =>
      'Вибрати всі параметри фрактала випадково';

  @override
  String get semanticResetViewButton =>
      'Повернути вигляд у початкове положення';

  @override
  String get semanticResetParamsButton =>
      'Відновити типові значення всіх параметрів';

  @override
  String semanticZoomLevel(Object percent) {
    return 'Масштаб у відсотках: $percent';
  }

  @override
  String get semanticLoadingShaders =>
      'Завантаження шейдерів фрактала. Зачекайте';

  @override
  String semanticExportProgress(Object percent) {
    return 'Експорт зображення. Виконано у відсотках: $percent';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'Фрактал $name завантажено';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'Набір «$name» застосовано';
  }

  @override
  String get announceExportComplete => 'Експорт завершено';

  @override
  String get announceViewReset => 'Початковий вигляд відновлено';

  @override
  String get announceParamsRandomized => 'Параметри вибрано випадково';

  @override
  String get semanticSplashScreen => 'Заставка Fractal Forge';

  @override
  String get splashTagline => 'Досліджуйте нескінченні математичні візерунки';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'Знайомство із застосунком, крок $step із $total';
  }

  @override
  String get tooltipExitFullscreen => 'Вийти з повноекранного режиму';

  @override
  String get announceEnteredFullscreen => 'Увімкнено повноекранний режим';

  @override
  String get announceExitedFullscreen => 'Вимкнено повноекранний режим';

  @override
  String get shareViewLinkTitle => 'Поділитися посиланням на вигляд';

  @override
  String get shareViewLinkDescription =>
      'Надішліть інтерактивний вигляд, який інші зможуть відкрити й дослідити. Щоб поділитися зображенням, виберіть «Експортувати зображення».';

  @override
  String get shareViewLinkCopy => 'Копіювати посилання';

  @override
  String get shareViewLinkShare => 'Поділитися посиланням';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'Не вдалося виконати дію «$action»: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable =>
      'Попередній перегляд недоступний';

  @override
  String get shareFullLinkShow => 'Показати повне посилання';

  @override
  String get shareFullLinkHide => 'Сховати повне посилання';

  @override
  String get shareTitle => 'Поділитися фракталом';

  @override
  String shareSubtitle(Object fractalName) {
    return 'Погляньте на мій фрактал $fractalName!';
  }

  @override
  String get tooltipShare => 'Поділитися';

  @override
  String get shareExportTitle => 'Поширення й експорт';

  @override
  String get shareLinkAction => 'Копіювати посилання на вигляд';

  @override
  String get actionCopy => 'Копіювати';

  @override
  String get actionShare => 'Поділитися';

  @override
  String get linkCopied => 'Посилання скопійовано в буфер обміну';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'Погляньте на цей фрактал $fractalName! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'Фрактал $fractalName — Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'Експорт відео';

  @override
  String get videoPresetQuickGif => 'Швидкий GIF';

  @override
  String get videoPresetSocial => 'Соцмережі';

  @override
  String get videoPresetHighQuality => 'Висока якість';

  @override
  String get videoPresetLoop => 'Циклічний GIF';

  @override
  String get videoTabAnimation => 'Анімація';

  @override
  String get videoTabQuality => 'Якість';

  @override
  String get videoTabAdvanced => 'Додатково';

  @override
  String get videoAnimationType => 'Тип анімації';

  @override
  String get videoDuration => 'Тривалість';

  @override
  String get videoFrames => 'кадрів';

  @override
  String get videoZoomFactor => 'Коефіцієнт збільшення';

  @override
  String get videoEasing => 'Плавність';

  @override
  String get videoParameterSweep => 'Зміна параметра';

  @override
  String get videoSelectParameter => 'Виберіть параметр';

  @override
  String get videoSweepStart => 'Початкове значення';

  @override
  String get videoSweepEnd => 'Кінцеве значення';

  @override
  String get videoPingPong => 'Туди й назад';

  @override
  String get videoPingPongHint =>
      'Анімувати повернення до початкового значення';

  @override
  String get videoFormat => 'Формат';

  @override
  String get videoResolution => 'Роздільність';

  @override
  String get videoFrameRate => 'Частота кадрів';

  @override
  String get videoQualityPreset => 'Якість';

  @override
  String get videoLoop => 'Зациклити';

  @override
  String get videoLoopHint => 'Безперервно повторювати анімацію';

  @override
  String get videoWatermark => 'Додати водяний знак';

  @override
  String get videoWatermarkHint => 'Додати напис «Flutter Fractals»';

  @override
  String get videoEstimatedOutput => 'Очікуваний результат';

  @override
  String get videoTotalFrames => 'Усього кадрів';

  @override
  String get videoEstimatedSize => 'Орієнтовний розмір файлу';

  @override
  String get videoExportNow => 'Експортувати відео';

  @override
  String get videoExporting => 'Експорт відео…';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'Побудова кадру $current із $total';
  }

  @override
  String get videoExportComplete => 'Відео успішно експортовано';

  @override
  String videoExportFailed(String error) {
    return 'Не вдалося експортувати відео: $error';
  }

  @override
  String get tooltipExportVideo => 'Експортувати відео';

  @override
  String get tooltipOpenHistory => 'Історія';

  @override
  String get autoPilotAlignmentLabel =>
      'Автопілот призупинено. Сумістіть точку збільшення з перехрестям у центрі.';

  @override
  String get autoExploreTitle => 'Автоогляд';

  @override
  String get autoExploreSubtitle => 'Автоматично знаходити цікаві ділянки';

  @override
  String get autoExplorePausedUserCorrection =>
      'Автопілот призупинено, поки ви коригуєте вигляд.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'У 2D-фракталах автоогляд зміщується до деталей. У 3D він лише змінює масштаб.';

  @override
  String get autoExploreMiniCopyTitle => 'Занурення до мінікопії';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'Не вдалося спланувати занурення до мінікопії. Зменште масштаб і повторіть спробу або вимкніть такі занурення.';

  @override
  String get autoExploreContinueTitle => 'Перейти до наступного фрактала';

  @override
  String get autoExploreContinueSubtitle =>
      'Після кожного занурення досліджувати випадковий фрактал.';

  @override
  String get autoExploreTourLength => 'Тривалість подорожі';

  @override
  String get autoExploreEndlessTour => 'Без кінця';

  @override
  String get autoExploreTourFinished => 'Подорож завершено';

  @override
  String get autoExploreContinueTour => 'Продовжити';

  @override
  String get actionResume => 'Відновити';

  @override
  String get tooltipStartExplore => 'Почати автоогляд';

  @override
  String get tooltipPauseExplore => 'Призупинити автоогляд';

  @override
  String get statusIdle => 'Усе готово до огляду';

  @override
  String get statusPaused => 'Призупинено';

  @override
  String get statusExploring => 'Триває огляд…';

  @override
  String get speedLabel => 'Швидкість';

  @override
  String get speedSlow => 'Повільно';

  @override
  String get speedFast => 'Швидко';

  @override
  String get actionPlay => 'Пуск';

  @override
  String get actionPause => 'Пауза';

  @override
  String get actionStop => 'Зупинити';

  @override
  String get historyTitle => 'Історія';

  @override
  String historyPosition(Object current, Object total) {
    return '$current із $total';
  }

  @override
  String get historyGoBack => 'Назад';

  @override
  String get historyGoForward => 'Уперед';

  @override
  String get historyTabHistory => 'Історія';

  @override
  String get historyTabFavorites => 'Обране';

  @override
  String get historyEmptyTitle => 'Історія поки порожня';

  @override
  String get historyEmptySubtitle =>
      'Почніть досліджувати фрактали, щоб наповнити історію';

  @override
  String get favoritesEmptyTitle => 'В обраному ще нічого немає';

  @override
  String get favoritesEmptySubtitle =>
      'Зберігайте улюблені вигляди для швидкого доступу';

  @override
  String get saveFavoriteTitle => 'Зберегти в обраному';

  @override
  String get favoritePlaceholder => 'Введіть назву цього вигляду';

  @override
  String get buttonCancel => 'Скасувати';

  @override
  String get buttonSave => 'Зберегти';

  @override
  String get renameFavoriteTitle => 'Перейменувати в обраному';

  @override
  String get deleteFavoriteTitle => 'Видалити з обраного';

  @override
  String deleteFavoriteMessage(Object name) {
    return 'Видалити «$name»? Цю дію не можна скасувати.';
  }

  @override
  String get buttonDelete => 'Видалити';

  @override
  String get alreadyFavorite => 'Уже збережено';

  @override
  String get saveAsFavorite => 'Додати до обраного';

  @override
  String get disable3dMessage =>
      'На цьому пристрої 3D-фрактали вимкнено.\n(Завантаження шейдера Mandelbulb зависає.)';

  @override
  String get deepZoomCpuFallback =>
      'Глибоке збільшення — торкніться для точності ЦП';

  @override
  String get rendererAuto => 'Рендерер: авто';

  @override
  String get rendererCpu => 'Рендерер: лише ЦП';

  @override
  String get rendererGpu => 'Рендерер: лише ГП (налагодження)';

  @override
  String get tooltipGpuDebug => 'Звіт налагодження ГП';

  @override
  String get tooltipRandomFractal => 'Випадковий фрактал';

  @override
  String get deletePresetTitle => 'Видалити набір';

  @override
  String deletePresetMessage(Object name) {
    return 'Видалити «$name»? Цю дію не можна скасувати.';
  }

  @override
  String get presetDeleted => 'Набір видалено';

  @override
  String get presetDeleteFailed => 'Не вдалося видалити набір';

  @override
  String get renamePresetTitle => 'Перейменувати набір';

  @override
  String get renamePresetHint => 'Нова назва набору';

  @override
  String get presetRenamed => 'Набір перейменовано';

  @override
  String get presetRenameFailed => 'Не вдалося перейменувати набір';

  @override
  String get tooltipDeletePreset => 'Видалити набір';

  @override
  String get tooltipRenamePreset => 'Перейменувати набір';

  @override
  String get quickActionSaveLocation => 'Зберегти позицію';

  @override
  String get quickActionOpenPresets => 'Відкрити набори';

  @override
  String get quickActionRandomFractal => 'Випадковий фрактал';

  @override
  String get quickActionBackInHistory => 'Назад в історії переглядів';

  @override
  String get quickActionForwardInHistory => 'Уперед в історії переглядів';

  @override
  String get quickActionRendererMode => 'Режим рендерера';

  @override
  String get quickActionViewLogs => 'Переглянути журнали';

  @override
  String get quickActionGpuDebugReport => 'Звіт налагодження ГП';

  @override
  String get debugReportOpenShaderLab => 'Відкрити лабораторію шейдерів';

  @override
  String get debugReportCopyJson => 'Копіювати JSON';

  @override
  String get rendererBackendTitle => 'Спосіб побудови';

  @override
  String get rendererBackendSubtitle =>
      'Виберіть спосіб побудови фракталів. Рекомендовано «Авто».';

  @override
  String get rendererBackendAuto => 'Авто';

  @override
  String get rendererBackendAutoSubtitle =>
      'Використовувати справний ГП, за потреби переходити на ЦП.';

  @override
  String get rendererBackendCpuOnly => 'Лише ЦП (стабільно)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'Завжди використовувати стабільний рендерер на ЦП.';

  @override
  String get rendererBackendGpuOnly => 'Лише ГП (налагодження)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'Завжди намагатися будувати на ГП. На деяких пристроях зображення може бути чорним або некоректним.';

  @override
  String get cpuFallbackTryGpu => 'Спробувати ГП';

  @override
  String get cpuFallbackReport => 'Повідомити';

  @override
  String get cpuFallbackBannerMessage =>
      'Увімкнено резервний режим на ЦП (зображення з ГП виглядало чорним).';

  @override
  String get looperTitle => 'Цикл камери';

  @override
  String get looperKeyframeLoop => 'Цикл A/B';

  @override
  String get looperSeamlessZoom => 'Безшовне збільшення';

  @override
  String get looperSuggestMiniCopy => 'Взяти мінікопію для B';

  @override
  String get looperMiniCopyUnavailable =>
      'Глибшої мінікопії не знайдено. Задайте B вручну або виберіть ширший огляд для A.';

  @override
  String get looperSeamlessDeeperB => 'Збільште масштаб і знову задайте B.';

  @override
  String get looperSeamlessUnsupported =>
      'Для безшовного збільшення потрібен 2D-вигляд із шейдером. Для цього вигляду виберіть цикл A/B.';

  @override
  String get looperCrossfade => 'Плавний перехід на стику';

  @override
  String get looperCloseMatch => 'Майже повний збіг';

  @override
  String get looperPartialMatch => 'Частковий збіг';

  @override
  String get looperPoorMatch => 'Слабкий збіг';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. Середня різниця у відтінках сірого: $differenceString із 255.';
  }

  @override
  String get looperSimilarityPending => 'Перевірка збігу…';

  @override
  String get looperSimilarityUnavailable => 'Оцінка збігу недоступна.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · Безперервне повторення';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'Цей масштаб потребує рендерера на ЦП. Зменште збільшення в ключових кадрах або виберіть цикл A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle =>
      'Збережіть ключові кадри з положенням камери й параметрами, а потім перегляньте або експортуйте циклічний GIF. До 15 с.';

  @override
  String get looperSetStartHint =>
      'Перейдіть до початкового вигляду й задайте A.';

  @override
  String get looperSetEndHint => 'Перейдіть до наступного вигляду й задайте B.';

  @override
  String get looperIdenticalKeyframes =>
      'Усі ключові кадри однакові. Змініть вигляд або параметр і знову задайте B.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ключових кадрів',
      many: '$count ключових кадрів',
      few: '$count ключові кадри',
      one: '$count ключовий кадр',
    );
    return 'Готово: $_temp0. Перегляньте цикл або експортуйте його.';
  }

  @override
  String get looperSetA => 'Задати A';

  @override
  String get looperSetB => 'Задати B';

  @override
  String looperRandomizePoint(Object label) {
    return 'Випадкова точка $label';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'Точку камери $label вибрано випадково. Перегляд зупинено.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Точка камери $label не змінилася: вона недоступна, некоректна або на межі діапазону.';
  }

  @override
  String get looperAddRandomPoint => 'Додати випадкову точку';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Випадкові точки камери недоступні, поки діють налаштування траєкторії.';

  @override
  String looperUpdatePoint(Object label) {
    return 'Оновити $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'Додати $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'Вилучити ключовий кадр $label';
  }

  @override
  String get looperDuration => 'Тривалість';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds с / до 15 с';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds с';
  }

  @override
  String get looperPreview => 'Перегляд';

  @override
  String get looperStop => 'Зупинити';

  @override
  String get looperExportGif => 'Експорт GIF';

  @override
  String get looperShareLoopTooLarge => 'Цикл завеликий для посилання.';

  @override
  String get looperExportSuccess => 'Циклічний GIF експортовано';

  @override
  String looperExportFailed(String error) {
    return 'Не вдалося експортувати циклічний GIF: $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'Циклічний GIF збережено. Меню поширення не відкрилося. Поділіться збереженим файлом вручну.';

  @override
  String get shaderErrorTryAgain => 'Спробувати ще раз';

  @override
  String get shaderErrorGoBack => 'Назад';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return 'Журнал ($filtered/$total)';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записів',
      many: '$count записів',
      few: '$count записи',
      one: '$count запис',
    );
    return 'Експорт журналу ($_temp0)';
  }

  @override
  String get logCopyText => 'Копіювати текст';

  @override
  String get logShareText => 'Поділитися текстом';

  @override
  String get logShareJson => 'Поділитися JSON';

  @override
  String get logCopied => 'Журнал скопійовано в буфер обміну';

  @override
  String logShareFailed(String error) {
    return 'Не вдалося поділитися: $error';
  }

  @override
  String get logFilterTooltip => 'Рівень фільтрації';

  @override
  String get logFilterAll => 'Усі';

  @override
  String get logFilterDebug => 'Налагодження+';

  @override
  String get logFilterInfo => 'Інформація+';

  @override
  String get logFilterWarn => 'Попередження+';

  @override
  String get logFilterError => 'Помилка';

  @override
  String get logNoEntries => 'Журнал порожній';

  @override
  String get logTooltipExport => 'Експорт';

  @override
  String get logTooltipClear => 'Очистити';

  @override
  String get exportSimpleModeHint =>
      'Простий режим: виберіть швидкий набір і натисніть «Зберегти зображення» або «Зберегти й поділитися».';

  @override
  String get exportCustomizeModeHint =>
      'Налаштування ввімкнено. Видно всі параметри експорту.';

  @override
  String get exportButtonSimple => 'Простий';

  @override
  String get exportButtonCustomize => 'Налаштувати';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy =>
      'Завершіть поточну операцію й відкрийте посилання знову.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'Побудова в попередньому вікні перегляду не завершилася, тому посилання не відкрито.';

  @override
  String get homeOpenLinkAnyway => 'Усе одно відкрити посилання';

  @override
  String homeUnknownFractalType(Object type) {
    return 'Невідомий тип фрактала: $type';
  }

  @override
  String get homeFractalCountBadge => '1113 фракталів';

  @override
  String get catalogAllFractals => 'Усі фрактали';

  @override
  String get catalogCategoriesScrollForward => 'Інші категорії';

  @override
  String get catalogCategoriesScrollBack => 'Попередні категорії';

  @override
  String get catalogFilterAll => 'Усі';

  @override
  String get catalogFilterSortOrder => 'Порядок сортування';

  @override
  String get catalogSortByCategory => 'За категоріями';

  @override
  String get catalogSortAlphabetical => 'За абеткою А–Я';

  @override
  String get catalogSortAlphabeticalShort => 'А–Я';

  @override
  String get catalogSwitchToList => 'Перейти до списку';

  @override
  String get catalogSwitchToMiniatures => 'Перейти до мініатюр';

  @override
  String get catalogSwitchToGrid => 'Перейти до сітки';

  @override
  String get catalogListView => 'Список';

  @override
  String get catalogGridView => 'Сітка';

  @override
  String get catalogFeatured => 'РЕКОМЕНДОВАНІ';

  @override
  String get catalogFilterCategories => 'Категорії';

  @override
  String get catalogResults => 'Результати';

  @override
  String get catalogCategories => 'Категорії';

  @override
  String get actionClearFilters => 'Очистити фільтри';

  @override
  String get historyCurrentLocation => 'ТУТ';

  @override
  String get historySaveAsFavorite => 'Додати до обраного';

  @override
  String get historyUnnamed => 'Без назви';

  @override
  String get historyRename => 'Перейменувати';

  @override
  String get historyDelete => 'Видалити';

  @override
  String get navBack => 'Назад';

  @override
  String get navDockZoomOutTooltip => 'Зменшити';

  @override
  String get navDockZoomInTooltip => 'Збільшити';

  @override
  String get viewerSecondaryActionHint =>
      'Утримуйте або натисніть Shift+Enter, щоб відкрити додаткову дію.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'Утримуйте, щоб відкрити додаткову дію.';

  @override
  String get viewerRandomizeShape => 'Випадкова форма';

  @override
  String get viewerRandomizeColors => 'Випадкові кольори';

  @override
  String get viewerRandomizeHint =>
      'Торкніться для випадкового вибору. Утримуйте для зміни.';

  @override
  String get viewerDismissRandomHint => 'Сховати підказку';

  @override
  String get tooltipFullscreen => 'На весь екран';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'Змінити від $min до $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фракталів',
      many: '$count фракталів',
      few: '$count фрактали',
      one: '$count фрактал',
    );
    return 'Розділ «$name», $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фракталів',
      many: '$count фракталів',
      few: '$count фрактали',
      one: '$count фрактал',
    );
    return 'Фільтр «$label», $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'Розділ керування «$title»';
  }

  @override
  String get tooltipReportFractal => 'Повідомити про фрактал';

  @override
  String get randomOptionsTitle => 'Випадковий вибір';

  @override
  String get randomOptionsSubtitle =>
      'Вибирайте фрактали, параметри чи кольори навмання. Укажіть категорії.';

  @override
  String get randomCategoriesTitle => 'Категорії для випадкового вибору';

  @override
  String get randomCategoriesSubtitle =>
      'Виберіть категорії для випадкового добору фракталів.';

  @override
  String get randomCategoriesAll => 'Усі категорії';

  @override
  String get randomCategoriesRequired =>
      'Залиште вибраною хоча б одну категорію.';

  @override
  String get randomOptionsCatalogDescription =>
      'Перейти до іншого фрактала з каталогу.';

  @override
  String get randomOptionsParamsDescription =>
      'Залишити цей фрактал і випадково змінити його параметри.';

  @override
  String get randomOptionsColors => 'Випадкові кольори';

  @override
  String get randomOptionsColorsDescription =>
      'Залишити цей фрактал і вибрати іншу палітру.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'Збережіть поточне зображення, поділіться ним або припасуйте його до екрана пристрою.';

  @override
  String get exportOptionsSubtitle =>
      'Збережіть поточне зображення або поділіться ним.';

  @override
  String get exportOptionsExportDescription =>
      'Виберіть роздільність і прозорість тла.';

  @override
  String get exportOptionsLinkDescription =>
      'Скопіюйте посилання, щоб відтворити саме цей вигляд.';

  @override
  String get exportOptionsImageDescription =>
      'Побудуйте зображення й надішліть його до встановлених застосунків.';

  @override
  String get exportOptionsWallpaperDescription =>
      'Зробіть цей вигляд шпалерами головного екрана або екрана блокування.';

  @override
  String get kaleidoscopeOptionsTitle => 'Сектори калейдоскопа';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'Виберіть порядок симетрії та спосіб віддзеркалення для цього вигляду.';

  @override
  String get kaleidoscopeWedgeCount => 'Кількість клинів';

  @override
  String get kaleidoscopeMirrorWedges => 'Віддзеркалити клини';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'Віддзеркалити кожен клин для чіткішої радіальної симетрії.';

  @override
  String get hudPalette => 'Палітра';

  @override
  String get hudKaleidoscope => 'Калейдоскоп';

  @override
  String get hudRotation => 'Поворот';

  @override
  String get hudResetViewLabel => 'Скинути вигляд';

  @override
  String get hudResetParamsLabel => 'Скинути параметри';

  @override
  String get hudRandomizeTooltip => 'Випадкові параметри';

  @override
  String get hudSemanticKaleidoscopeSectors => 'Сектори калейдоскопа';

  @override
  String get hudSemanticKaleidoscopeRotation => 'Поворот калейдоскопа';

  @override
  String get paletteChoicesUnavailable =>
      'Для цього фрактала немає палітр на вибір.';

  @override
  String get paletteOffset => 'Зсув';

  @override
  String get settingsAccessibilitySubtitle =>
      'Високий контраст, менше руху, великі зони дотику';

  @override
  String get settingsControlsSubtitle =>
      'Налаштуйте жести й інструменти перегляду';

  @override
  String get controlsDragSensitivity => 'Чутливість перетягування';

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
  String get controlsDoubleTapZoom => 'Збільшення подвійним дотиком';

  @override
  String get controlsViewerToolbar => 'Панель інструментів перегляду';

  @override
  String get controlsRestoreToolbar => 'Відновити панель інструментів';

  @override
  String get controlsRestoreToolbarConfirm =>
      'Показати всі шість інструментів у початковому порядку?';

  @override
  String controlsMoveToolUp(String tool) {
    return 'Перемістити «$tool» вгору';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'Перемістити «$tool» вниз';
  }

  @override
  String get settingsPaletteSubtitle => 'Налаштуйте палітри кольорів';

  @override
  String get settingsFormulaLab => 'Лабораторія формул';

  @override
  String get settingsFormulaLabSubtitle =>
      'Створюйте й переглядайте власні формули FRM';

  @override
  String get settingsDebugMode => 'Режим налагодження';

  @override
  String get settingsDebugModeSubtitle =>
      'Показувати кнопку «Повідомити про фрактал» під час перегляду';

  @override
  String get ambientSound => 'Фоновий звук';

  @override
  String get ambientSoundVolume => 'Гучність фонового звуку';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'Гучність фонового звуку: $percent%';
  }

  @override
  String get ambientSoundUnavailable =>
      'Фоновий звук недоступний. Увімкніть його знову, щоб повторити спробу.';

  @override
  String get settingsExplorationReminder => 'Нагадування про час огляду';

  @override
  String get settingsExplorationReminderInterval => 'Інтервал нагадувань';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилин',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилина',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилин',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилина',
    );
    return 'Тривалість огляду: $_temp0.';
  }

  @override
  String get settingsAbout => 'Про застосунок';

  @override
  String settingsVersion(Object version) {
    return 'Версія $version';
  }

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsThemeDarkDescription =>
      'Космічна фіолетова тема на темно-сірому тлі';

  @override
  String get settingsThemeOled => 'Чорна OLED';

  @override
  String get settingsThemeOledDescription => 'Чисто чорне тло для OLED-екранів';

  @override
  String get settingsThemeHighContrast => 'Високий контраст';

  @override
  String get settingsThemeHighContrastDescription =>
      'Максимальний контраст для кращої доступності';

  @override
  String get exportResolutionScreen => 'Екран';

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
  String get exportResolutionInstagramStory => 'Історія Instagram (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'Власна';

  @override
  String get settingsColorTheme => 'Колірна тема';

  @override
  String get settingsColorThemeSubtitle =>
      'Виберіть контрастність і стиль поверхонь.';

  @override
  String get settingsAboutBlurb =>
      'Досліджуйте 1113 готових фракталів із прискоренням на ГП, глибоким збільшенням і побудовою в реальному часі.';

  @override
  String get settingsSourceCode => 'Вихідний код';

  @override
  String get settingsSourceCodeSubtitle =>
      'Переглянути Fractal Forge на GitHub';

  @override
  String get settingsSourceCodeOpenFailed =>
      'Не вдалося відкрити вихідний код.';

  @override
  String get settingsLicencesAndCredits => 'Ліцензії та подяки';

  @override
  String get settingsLicencesLoadFailed =>
      'Не вдалося завантажити ліцензії та подяки. Спробуйте ще раз.';

  @override
  String get frmFormulaFieldLabel => 'Формула FRM';

  @override
  String get frmRender => 'Побудувати';

  @override
  String get frmTapRenderToPreview => 'Натисніть «Побудувати» для перегляду';

  @override
  String get frmSyntaxHelp =>
      'Доступні + - * / ^, функції (sqr, conj, exp, sin, …) і літерали (re, im) зі змінними pixel / z / c. Типова умова виходу: |z|² > 4. Щоб задати власну, додайте рядок на зразок cabs2(z) <= 4.';

  @override
  String get debugReportTitle => 'Звіт налагодження ГП';

  @override
  String debugReportSavedReport(Object path) {
    return 'Звіт збережено: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'Знімок екрана збережено: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'JSON із даними налагодження ГП скопійовано в буфер обміну. Вставте його в Telegram.';

  @override
  String fractalReportSaved(Object path) {
    return 'Звіт збережено: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'Не вдалося створити звіт: $error';
  }

  @override
  String get reportDialogTitle => 'Повідомити про проблему з побудовою';

  @override
  String get reportDialogSymptoms => 'Виберіть усі помічені ознаки';

  @override
  String get reportDialogSymptomsHint =>
      'Буде збережено поточний вигляд, параметри й мітки.';

  @override
  String get reportDialogNotes => 'Примітки';

  @override
  String get reportDialogNotesHint => 'Додаткові відомості для виправлення';

  @override
  String get reportDialogCopyHint =>
      'Виберіть мітки й додайте примітки, потім скопіюйте звіт для ШІ-агента з програмування. Автоматично нічого не надсилається.';

  @override
  String get reportDialogPreview => 'Перегляд звіту';

  @override
  String get reportDialogCopiedText => 'Звіт скопійовано';

  @override
  String get reportDialogAiInstructions =>
      'Дослідіть і виправте або поліпште цей фрактал у Flutter Fractal Forge за вибраними мітками й примітками нижче. Для відтворення скористайтеся посиланням і зафіксованими параметрами та виглядом. Стан рендерера вказує на вибраний механізм побудови, а не на виміряну продуктивність. Знайдіть причину, внесіть цільову зміну й перевірте її відповідними тестами та перевірками зображення.';

  @override
  String get reportDialogPublish => 'Опублікувати на GitHub';

  @override
  String get reportDialogPublishHint =>
      'Pi Bolt отримає ваш звіт. Запис на GitHub буде загальнодоступним разом із нотатками й налаштуваннями вигляду.';

  @override
  String get reportPublishing =>
      'Звіт збережено на пристрої. Публікація на GitHub…';

  @override
  String get reportPublicationUnconfirmed =>
      'Публікацію на GitHub не підтверджено. Звіт збережено локально.';

  @override
  String get reportDialogSave => 'Зберегти звіт';

  @override
  String get reportDialogCopyJsonTitle => 'Копіювати JSON звіту';

  @override
  String get reportDialogCopiedJson => 'JSON звіту скопійовано';

  @override
  String get reportGroupRendering => 'Зображення та швидкодія';

  @override
  String get reportGroupNavigation => 'Рух і масштаб';

  @override
  String get reportGroupControls => 'Керування й налаштування';

  @override
  String get reportGroupCatalog => 'Каталог, експорт і посилання';

  @override
  String get reportTagFreezes => 'Застосунок зависає';

  @override
  String get reportTagCrashes => 'Застосунок сам закривається';

  @override
  String get reportTagFlicker => 'Зображення мерехтить';

  @override
  String get reportTagArtifacts => 'Зайві лінії або блоки';

  @override
  String get reportTagColors => 'Кольори виглядають неправильно';

  @override
  String get reportTagRotationReversed => 'Обертання у зворотний бік';

  @override
  String get reportTagPanReversed => 'Зсув у зворотний бік';

  @override
  String get reportTagZoomDrift => 'Під час наближення зміщується центр';

  @override
  String get reportTagUnresponsive => 'Елементи керування не реагують';

  @override
  String get reportTagOverlap => 'Кнопки перекривають одна одну';

  @override
  String get reportTagExportMismatch =>
      'Експорт відрізняється від попереднього перегляду';

  @override
  String get reportTagLinkMismatch => 'Посилання відкриває інший вигляд';

  @override
  String get reportTagLowPerformance => 'Низька продуктивність';

  @override
  String get reportTagWeakDeepZoom => 'Недостатня глибина збільшення';

  @override
  String get reportTagNeedsDeepZoomImplementation =>
      'Потрібно реалізувати глибоке збільшення';

  @override
  String get reportTagLowDetail => 'Мало деталей';

  @override
  String get reportTagNoImage => 'Немає зображення';

  @override
  String get reportTagBadInitialView => 'Невдалий початковий вигляд';

  @override
  String get reportTagBadDefaultParams => 'Невдалі типові параметри';

  @override
  String get reportTagNeedsMoreControlParams => 'Бракує параметрів керування';

  @override
  String get reportTagRandomizeBreaks => 'Збій випадкового вибору';

  @override
  String get reportTagRemoveCandidate => 'Кандидат на вилучення';

  @override
  String get reportTagBadThumbnail => 'Невдала мініатюра';

  @override
  String get reportTagWrongFractal => 'Не той фрактал';

  @override
  String get reportTagMissingShader => 'Немає шейдера';

  @override
  String get reportTagOther => 'Інше';

  @override
  String get moduleZetaCriticalStrip => 'Критична смуга дзета-функції Riemann';

  @override
  String get zetaContours => 'Колірні контури';

  @override
  String get zetaPhaseOnly => 'Лише фаза';

  @override
  String get zetaPhaseAndModulus => 'Фаза та смуги модуля';

  @override
  String get zetaGpuOnly =>
      'Для цього графіка дзета-функції потрібен відповідний шейдер. Перейдіть на ГП для перегляду. Заміни на ЦП немає.';

  @override
  String get zetaGuides => 'Напрямні смуги й вікна';

  @override
  String get moduleRecamanArcs => 'Послідовність Recamán';

  @override
  String get moduleSacksSpiral => 'Спіраль Sacks';

  @override
  String get sacksMarks => 'Позначки';

  @override
  String get sacksPrimes => 'Прості числа';

  @override
  String get sacksPrimesAndSquares => 'Прості числа й квадрати';

  @override
  String get moduleUlamSpiral => 'Спіраль Ulam';

  @override
  String get ulamStartValue => 'Значення в центрі';

  @override
  String get ulamPattern => 'Візерунок';

  @override
  String get ulamPrimes => 'Прості числа';

  @override
  String get ulamRandom => 'Випадково зі щільністю простих чисел';

  @override
  String get recamanTerms => 'Члени послідовності';

  @override
  String get recamanLineWidth => 'Товщина лінії (пікс.)';

  @override
  String get recamanLayout => 'Розташування дуг';

  @override
  String get recamanAlternating => 'Почергово';

  @override
  String get recamanAllAbove => 'Усі вгорі';

  @override
  String get modulePerronTree => 'Besicovitch — дерево Perron (скінченне)';

  @override
  String get perronDepth => 'Глибина побудови';

  @override
  String get perronOverlap => 'Масштаб серцевини';

  @override
  String get perronAngle => 'Поворот (градуси)';

  @override
  String get perronGlow => 'Сила сяйва';

  @override
  String get perronStyle => 'Стиль побудови';

  @override
  String get perronGeometric => 'Геометричний';

  @override
  String get perronLuminous => 'Сяйний';

  @override
  String get perronHue => 'Відтінок';

  @override
  String get perronGpuOnly =>
      'Для цієї скінченної візуалізації дерева Perron потрібен шейдерний рендерер. Побудова на ЦП недоступна. Інше зображення натомість не показується.';

  @override
  String get recursiveSineSphereName =>
      'Сфера з рекурсивним синусним викривленням';

  @override
  String get recursiveSineSphereDepth => 'Глибина викривлення';

  @override
  String get recursiveSineSphereStrength => 'Сила викривлення';

  @override
  String get recursiveSineSphereRadius => 'Радіус сфери';

  @override
  String get recursiveSineSpherePhase => 'Фаза (радіани)';

  @override
  String get recursiveSineSphereRaySteps => 'Ліміт кроків променя';

  @override
  String get recursiveSineSphereAnimate => 'Анімувати фазу';

  @override
  String get viewerFormulaDetails => 'Докладніше про формулу';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. Показати формулу й обмеження.';
  }

  @override
  String get viewerUndo => 'Скасувати';

  @override
  String get viewerRedo => 'Повторити дію';

  @override
  String get viewerPlayCompact => 'Пуск';

  @override
  String get viewerEditCompact => 'Зміна';

  @override
  String get viewerEditHint =>
      'Торкніться «Зміна» для випадкового вибору. Утримуйте для керування.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label — $value';
  }

  @override
  String get viewerEditHintOn => 'Увімк.';

  @override
  String get viewerEditHintOff => 'Вимк.';

  @override
  String get viewerColorCompact => 'Колір';

  @override
  String get viewerMixCompact => 'Навмання';

  @override
  String get viewerSaveCompact => 'Зберегти';

  @override
  String get viewerEditTools => 'Змінити фрактал';

  @override
  String get viewerChooseColors =>
      'Виберіть кольори. Утримуйте для випадкового вибору.';

  @override
  String get viewerToolsCompact => 'Ще';

  @override
  String get viewerMoreTools => 'Інструменти';

  @override
  String get viewerToolOptions => 'Опції';

  @override
  String get viewerCopyLinkAction => 'Копіювати посилання';

  @override
  String get viewerActionSectionSaveShare => 'Зберегти й поділитися';

  @override
  String get viewerActionSectionExploreAnimate => 'Огляд і анімація';

  @override
  String get viewerActionSectionVisualEffects => 'Візуальні ефекти';

  @override
  String get viewerActionSectionViewReport => 'Перегляд і звіт';

  @override
  String get viewerActionSettingsPalette => 'Налаштування палітри';

  @override
  String get viewerActionSettingsExplore => 'Налаштування огляду';

  @override
  String get viewerActionSettingsKaleidoscope => 'Налаштування калейдоскопа';

  @override
  String get viewerActionSettingsFourier => 'Налаштування Fourier';

  @override
  String get viewerActionSettingsText => 'Змінити накладений текст';

  @override
  String get viewerActionSettingsCyclePalette => 'Наступна палітра';

  @override
  String get viewerActionSettingsExploreCompact => 'Опції огляду';

  @override
  String get viewerActionSettingsPaletteCompact => 'Змінити палітру';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'Наступна палітра';

  @override
  String get viewerActionSettingsFourierCompact => 'Опції Fourier';

  @override
  String get viewerActionSettingsTextCompact => 'Змінити текст';

  @override
  String get viewerActionSettingsTextCompactTitle => 'Текст';

  @override
  String get viewerActionSettingsReportCompact => 'Звіт';

  @override
  String get viewerActionSettingsRandomCompact => 'Випадковий вибір';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'Веселка';

  @override
  String paletteReliefName(String base, int number) {
    return '$base — рельєф $number';
  }

  @override
  String get paletteHueRed => 'Червоний';

  @override
  String get paletteHueOrange => 'Помаранчевий';

  @override
  String get paletteHueYellow => 'Жовтий';

  @override
  String get paletteHueLime => 'Лаймовий';

  @override
  String get paletteHueGreen => 'Зелений';

  @override
  String get paletteHueTeal => 'Синьо-зелений';

  @override
  String get paletteHueCyan => 'Блакитний';

  @override
  String get paletteHueBlue => 'Синій';

  @override
  String get paletteHueViolet => 'Фіолетовий';

  @override
  String get paletteHueMagenta => 'Пурпуровий';

  @override
  String get paletteHuePink => 'Рожевий';

  @override
  String get paletteCyclic => 'Циклічна';

  @override
  String get paletteNonCyclic => 'Нециклічна';

  @override
  String get palettePreviewUnavailable => 'Перегляд палітри недоступний';

  @override
  String get mathMilnorLimits =>
      'Художня інтерпретація, не екзотична сфера. Відсутність виходу за N кроків не доводить обмеженості. Лише орбіта 0, а не вся множина зв’язності';

  @override
  String get mathTriangleUnion =>
      'Об’єднання паралельно перенесених трикутників';

  @override
  String get mathPerronLimits =>
      'Скінченне наближення, а не множина нульової площі чи неперервний рух голки';

  @override
  String get mathImplicitSurface => 'Неявно задана 3D-поверхня';

  @override
  String get mathLevelSetIntersection =>
      'Консервативний пошук перетину променя з поверхнею рівня';

  @override
  String get mathSineSphereLimits =>
      'Скінченна сфера із синусним викривленням, а не SDF чи нескінченний фрактал';

  @override
  String get mathDomainWarping =>
      'За мотивами викривлення області від Íñigo Quílez';

  @override
  String get mathNumberWalls => 'Числові стіни';

  @override
  String get mathFiniteField => 'Скінченне поле';

  @override
  String get mathDiscreteField => 'Дискретне поле';

  @override
  String get mathToeplitzDeterminants => 'Точні визначники матриць Toeplitz';

  @override
  String get mathWallSimilarity =>
      'Самоподібність залежить від послідовності й модуля';

  @override
  String get mathWallVariants =>
      'Варіанти послідовності для однієї числової стіни';

  @override
  String get mathComplexDynamics => 'Комплексна динаміка';

  @override
  String get mathRootFinding => 'Пошук коренів';

  @override
  String get mathGeometricConstructions =>
      'Системи ітерованих функцій (IFS) і геометричні побудови';

  @override
  String get mathMapsAndFlows => 'Відображення, потоки й атрактори';

  @override
  String get mathTilings => 'Мозаїки, підстановки й L-системи';

  @override
  String get mathAutomata => 'Клітинні автомати й ріст';

  @override
  String get mathScientificFields => 'Поля, спектри та наукова візуалізація';

  @override
  String get mathArtisticSystems => 'Процедурні й художні системи';

  @override
  String get mathUnclassified => 'Без класифікації';

  @override
  String get mathReviewedRecurrence =>
      'Рекурентне співвідношення перевірено за кодом';

  @override
  String get mathNamedConfiguration => 'Іменована конфігурація';

  @override
  String get mathUnverifiedIdentity => 'Тотожність не перевірено';

  @override
  String get mathFormulaNotReviewed => 'Формулу не перевірено';

  @override
  String get mathInspiredTiling => 'Візуалізація за мотивами мозаїки';

  @override
  String get mathInspiredPacking => 'Побудова за мотивами пакування';

  @override
  String get mathParameters => 'Конфігурація параметрів';

  @override
  String get mathExponentFamily => 'Представник степеневого сімейства';

  @override
  String get mathColoringVariant => 'Варіант розфарбування';

  @override
  String get mathMeasurementVariant => 'Варіант розфарбування або вимірювання';

  @override
  String get mathRelatedMethod => 'Споріднений метод';

  @override
  String get mathDifferentRecurrence => 'Інше рекурентне співвідношення';

  @override
  String get mathParameterPlane => 'Площина параметрів';

  @override
  String get mathDynamicalPlane => 'Динамічна площина';

  @override
  String get mathRootBasins => 'Басейни коренів';

  @override
  String get mathEscapeView => 'Перегляд виходу й обмеженості';

  @override
  String get mathSlice2d => '2D-зріз';

  @override
  String get mathVolume3d => '3D-об’єм';

  @override
  String get mathComplex => 'Комплексні числа';

  @override
  String get mathReal => 'Дійсні числа';

  @override
  String get mathQuaternion => 'Кватерніони';

  @override
  String get mathBicomplex => 'Бікомплексні числа';

  @override
  String get mathUnverified => 'Не перевірено';

  @override
  String get mathDiscrete => 'Дискретні значення';

  @override
  String get mathView2d => '2D-вигляд';

  @override
  String get mathView3d => '3D-вигляд';

  @override
  String get mathReviewedConfiguration =>
      'Рекурентне співвідношення перевірено за кодом; іменована початкова конфігурація';

  @override
  String get mathNumericalRegularization =>
      'Рекурентне співвідношення перевірено за кодом; можлива чисельна регуляризація';

  @override
  String get mathConvergenceCaution =>
      'Правило оновлення перевірено за кодом; колір не доводить збіжності';

  @override
  String get mathUnboundUpdate =>
      'Фактичне оновлення не перевірено: параметру релаксації шейдера не передано значення';

  @override
  String get mathTilingLimits =>
      'За мотивами мозаїки; точність мозаїки підстановок не перевірено';

  @override
  String get mathPackingLimits =>
      'За мотивами пакування; канонічний дотик не перевірено';

  @override
  String get mathInspiredRule => 'Процедурна візуалізація за мотивами правила';

  @override
  String get mathRuleView => 'Процедурний показ правила';

  @override
  String get mathRuleVisualization => 'Процедурна візуалізація правила';

  @override
  String get mathNearestRoot => 'Розфарбування басейнів за найближчим коренем';

  @override
  String get mathInitialConditions =>
      'Вихід або обмеженість для початкових умов, а не густина орбіт';

  @override
  String get mathTimeSlice => 'Змінний у часі 2D-зріз чотиривимірного стану';

  @override
  String get mathEscapeTime => 'Час виходу';

  @override
  String get mathOrbitTrap => 'Розфарбування за орбітальною пасткою';

  @override
  String get mathHouseholder => 'Поправка Householder';

  @override
  String get mathNoRelationship => 'Зв’язок не підтверджено';

  @override
  String get mathJuliaParameters =>
      'Налаштування параметрів квадратичної Julia';

  @override
  String get mathExponentLimits =>
      'Представник степеневого сімейства; не обов’язково многочлен';

  @override
  String get mathPhoenixMemory =>
      'Інше рекурентне співвідношення: член із пам’яттю, а не розфарбування Julia';

  @override
  String get mathMandelbrotColoring =>
      'Варіант розфарбування або вимірювання для квадратичної множини Mandelbrot';

  @override
  String get mathConjugatePower =>
      'Інше рекурентне співвідношення: спряження перед піднесенням до степеня';

  @override
  String get mathAbsolutePower =>
      'Інше рекурентне співвідношення: модуль кожної компоненти перед піднесенням до степеня';

  @override
  String get mathProceduralRule =>
      'Конфігурація правила; процедурна візуалізація, а не перевірена еволюція клітинного автомата';

  @override
  String get mathRootMethods =>
      'Споріднені методи пошуку коренів, а не різні назви одного методу';

  @override
  String get mathAperiodicTilings =>
      'Споріднені аперіодичні мозаїки, а не різні назви однієї мозаїки';

  @override
  String get mathInversiveConstructions =>
      'Споріднені інверсійні побудови різної вимірності; зріз чи проєкцію не перевірено';

  @override
  String get mathAlgebraDimension =>
      'Вимірність базової алгебри відрізняється від вимірності зображення';

  @override
  String get mathDifferentAlgebra =>
      'Споріднений метод в іншій алгебрі, а не інша назва комплексного методу';

  @override
  String get mathUnverifiedFormula =>
      'Неперевірена формула: цей рендерер не пройшов математичної перевірки';

  @override
  String get mathPerformance => 'Фрактали для виступів';

  @override
  String get mathProjectionXZ => 'Проєкція скінченної 3D-орбіти на площину x-z';

  @override
  String get mathProjectionOblique =>
      'Проєкція скінченної 3D-орбіти на похилу площину з ортонормованим базисом';

  @override
  String get mathFixedStep => 'Траєкторія RK4 зі сталим кроком';

  @override
  String get mathTrajectoryLimits =>
      'Скінченне чисельне наближення (зберігаються зерно, розмір кроку, кількість відкинутих кроків і вибірок); у старих виглядах збережено попередній портрет';

  @override
  String get mathNumberTheory => 'Теорія чисел';

  @override
  String get mathDomainColoring => 'Розфарбування області';

  @override
  String get mathBorwein =>
      'Ета-ряд із прискоренням за методом Borwein і функціональним рівнянням';

  @override
  String get mathZetaLimits =>
      'Чисельне обчислення ζ для −10 ≤ Re(s) ≤ 10 і |Im(s)| ≤ 50. Кольори сходяться в нулях: тривіальні нулі розташовані у від’ємних парних цілих точках дійсної осі. Показані на Re(s) = ½ нетривіальні нулі ілюструють гіпотезу Riemann, але не доводять її.';

  @override
  String get mathSquareGrid => 'Квадратна сітка';

  @override
  String get mathAntWalk => 'Точне багатоколірне блукання мурахи';

  @override
  String get mathAntLimits => 'Скінченне блукання на обмеженій сітці';

  @override
  String get mathAntRules => 'Варіанти правил повороту однієї мурахи';

  @override
  String get mathIntegers => 'Цілі числа';

  @override
  String get mathSquareSpiral => 'Квадратна спіраль цілих чисел';

  @override
  String get mathUlam => 'Спіраль простих чисел Ulam';

  @override
  String get mathUlamLimits =>
      'Розподіл простих чисел на скінченній квадратній спіралі, а не самоподібний фрактал';

  @override
  String get mathArchimedeanSpiral => 'Архімедова спіраль цілих чисел';

  @override
  String get mathSacks => 'Числова спіраль Sacks';

  @override
  String get mathSacksLimits =>
      'Розподіл простих чисел на скінченній спіралі, а не самоподібний фрактал';

  @override
  String get mathNumberLine => 'Півкола на числовій прямій';

  @override
  String get mathRecaman => 'Дугова діаграма OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'Діаграма скінченної послідовності цілих чисел, а не самоподібний фрактал';

  @override
  String mathStartingName(String name) {
    return 'Початкова конфігурація: $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation; лише скінченна орбіта 0';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, із відбиттям для Re(s) < ½. Відтінок показує arg ζ(s), додаткові смуги — log|ζ(s)|. Яскрава напрямна позначає Re(s) = ½, тьмяні — Re(s) = 0 та 1.';
  }

  @override
  String get mathLatticeLimits =>
      '256 вузлів на кільці, до 160 поколінь. Кожен вузол використовує обох сусідів із попереднього рядка.';

  @override
  String mathAntRule(String turn) {
    return 'Повернути за правилом $turn, задати колір (k + 1) mod довжина правила, потім перейти на одну клітину';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation; k = 1 у центрі, далі праворуч, угору, ліворуч і вниз квадратними кільцями, що розширюються. У кільцях 0–500 простоту точно перевірено пробним діленням.';
  }

  @override
  String get mathSacksRule =>
      'n на відстані √n від центра, кут 2π√n; квадрати на додатній півосі x';

  @override
  String get mathRecamanRule =>
      'a(0) = 0; a(n) = a(n−1) − n, якщо результат додатний і ще не траплявся, інакше a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations; скінченне наближення RK4 від $seed, dt=$step, відкинуто кроків=$burnIn, вибірок=$samples; проєкція=$projection; у раніше збережених виглядах залишено портрет початкових умов';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation; дійсний степінь із вибором гілки (atan); $initial; нижня межа радіуса 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation; варіант раціонального відображення, а не обернена ітерація; $initial; нижня межа радіуса 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation; многочлен цілого степеня; $initial; нижня межа радіуса 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation; квадратичний Tricorn';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation; представник степеневого сімейства';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation; представник степеневого сімейства; дійсний степінь із вибором гілки';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation; режим орбітальної пастки $mode змінює вимірювання й розфарбування, а не рекурентне співвідношення';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation; трансцендентні компоненти обмежено до +/-20; захищене логарифмування й ділення';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation; вхідні компоненти обмежено до +/-12; захищене логарифмування й ділення';
  }

  @override
  String mathLifeRule(String rule) {
    return 'Варіант «Життя» $rule; процедурна візуалізація правила, а не перевірена еволюція клітинного автомата';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation; регуляризоване ділення; колір не доводить збіжності';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'Фактичну формулу не перевірено: шейдер $equation; параметру релаксації не передано значення';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation; регуляризоване ділення';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; У радіанах. Від (0.1, 0) пропускаємо 50 кроків. Колір пікселя показує відстань до найближчої з решти точок орбіти, а не кількість відвідувань.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations; початковий стан = 4*pixel; перегляд виходу й обмеженості';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation; кватерніон; $initial';
  }

  @override
  String get mathStartingConfiguration => 'Початкова конфігурація';

  @override
  String get mathCurrentRule => 'Поточне правило / формула';

  @override
  String get mathFibonacciStatus =>
      'Початковий 2D-зріз C² не є інваріантним. Темний колір: за N кроків виходу немає, але обмеженість не доведено. Порівняння з рухомою комою не є доказами.';

  @override
  String get moduleUniformSpanningTree =>
      'Рівномірно випадкове кістякове дерево';

  @override
  String get treeDescription =>
      'Блукання зі стиранням петель за алгоритмом Wilson на скінченній квадратній сітці. Межові вершини з’єднані лише із сусідами в межах сітки. Торкніться вершини, щоб побачити шлях до кореня. Скиньте блукання для покрокового відтворення.';

  @override
  String get treeSide => 'Сторона сітки';

  @override
  String get treeRoot => 'Корінь';

  @override
  String get treeTopLeft => 'Угорі ліворуч';

  @override
  String get treeTopRight => 'Угорі праворуч';

  @override
  String get treeBottomLeft => 'Унизу ліворуч';

  @override
  String get treeBottomRight => 'Унизу праворуч';

  @override
  String get treeCenter => 'Центр';

  @override
  String get treeSeed => 'Зерно';

  @override
  String get treeBudget => 'Ліміт блукання (кроки)';

  @override
  String get treeReset => 'Скинути блукання';

  @override
  String get treeFinish => 'Завершити блукання';

  @override
  String get treeStep => 'Крок';

  @override
  String treeStatus(int vertex, int root) {
    return 'Вершина $vertex · Корінь $root';
  }

  @override
  String treeWalking(int step) {
    return 'Крок блукання $step';
  }

  @override
  String get treeCapped =>
      'Досягнуто ліміту кроків. Збільште ліміт блукання або змініть зерно.';

  @override
  String get moduleSleTrace => 'Слід Schramm–Loewner (SLE)';

  @override
  String get sleDescription =>
      'Простежте скінченне наближення хордової SLE у верхній півплощині. Розріз рухається під дією броунівського процесу із заданим зерном і дисперсією κt. Теоретична вимірність описує граничну криву.';

  @override
  String get sleKappa => 'Коефіцієнт дифузії κ';

  @override
  String get sleSteps => 'Кроки';

  @override
  String get sleMillis => 'Крок часу (× 0,001)';

  @override
  String get sleSeed => 'Зерно';

  @override
  String get sleReseed => 'Змінити зерно';

  @override
  String sleSettings(int seed, int steps) {
    return 'Зерно $seed · кроків: $steps';
  }

  @override
  String sleTheory(String dimension) {
    return 'Теоретична вимірність 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'Випадкові кластери FK';

  @override
  String get fkDescription =>
      'Кольори об’єднують зв’язані вузли. Золотим обведено найдовший контур розділу. З’єднання межових вузлів проходить через зовнішню рамку. За q = 1 зв’язки відкриваються незалежно з імовірністю p. За більшого q навіть після 12 проходів оновлення зв’язків вибірка може не досягти рівноваги.';

  @override
  String get fkSize => 'Вузлів на сторону';

  @override
  String get fkP => 'Параметр зв’язку p';

  @override
  String get fkQ => 'Вага кластера q';

  @override
  String get fkSeed => 'Зерно';

  @override
  String get fkWired => 'З’єднати межові вузли';

  @override
  String get fkFreeLabel => 'Вільні';

  @override
  String get fkWiredLabel => 'З’єднані';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'кластерів',
      many: 'кластерів',
      few: 'кластери',
      one: 'кластер',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => 'Самоподібна міра';

  @override
  String get measureDescription =>
      'Порівняйте, як зважені відображення fᵢ(x) = rᵢx + tᵢ розподіляють масу. Відрізки показують межі інтервалів, смуга — скінченну гістограму. Формула використовує ймовірності різних композицій відображень і дає оцінку навіть за перекриття відображень.';

  @override
  String measureRate(int index) {
    return 'Коефіцієнт $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return 'Зсув $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return 'Вага $index';
  }

  @override
  String measureDimension(String value) {
    return 'Наближена вимірність · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => 'Однакові відображення об’єднано';

  @override
  String get measureRebuild => 'Перебудувати';

  @override
  String get modulePoissonVoronoiCrossing => 'Перетин Poisson–Voronoi';

  @override
  String get vorDescription =>
      'Збільште p, щоб зайняти більше клітин, не змінюючи їхніх позначок. Колір об’єднує клітини зі спільними ребрами. Золотий позначає наскрізний шлях. Це скінченне наближення процесу Poisson вибирає до 180 точок усередині квадрата й не враховує зовнішніх точок.';

  @override
  String get vorProbability => 'Імовірність заповнення p';

  @override
  String get vorSeed => 'Зерно';

  @override
  String get vorBudget => 'Ліміт пошуку (клітини)';

  @override
  String get vorFound => 'Наскрізний шлях знайдено';

  @override
  String get vorAbsent => 'У цьому скінченному вікні немає наскрізного шляху';

  @override
  String get vorCapped => 'Пошук зупинено через ліміт обчислень';

  @override
  String get mathProjectionCamera => '3D-орбіта, яку можна обертати';

  @override
  String get moduleLorenz3D => 'Атрактор Lorenz (3D)';

  @override
  String get moduleRossler3D => 'Атрактор Rössler (3D)';

  @override
  String get moduleHenonRecurrence => 'Повернення Ено';

  @override
  String get henonRecurrenceRate => 'Частка повернень';

  @override
  String get mathHenonRecurrence =>
      'Порівняйте 256 точок після 100 кроків від початку координат. Світла клітинка позначає два відвідування, відстань між якими не перевищує поріг.';

  @override
  String get moduleDoubleDimer => 'Петлі подвійної димерної моделі';

  @override
  String get dimerDescription =>
      'Порівняйте два незалежні досконалі паросполучення скінченної квадратної сітки. Спільні ребра показано один раз сірим кольором. Решту петель розфарбовано за глибиною вкладеності. Ця скінченна модель не відображає масштабної границі в півплощині.';

  @override
  String get dimerLayer => 'Шар';

  @override
  String get dimerGrid => 'Розмір сітки';

  @override
  String get dimerSeed => 'Зерно';

  @override
  String get dimerBudget => 'Ліміт підрахунку (стани)';

  @override
  String get dimerOverlay => 'Накладання';

  @override
  String get dimerA => 'Паросполучення A';

  @override
  String get dimerB => 'Паросполучення B';

  @override
  String get dimerLoops => 'Лише петлі';

  @override
  String get dimerCapped =>
      'Вибірки немає: досягнуто ліміту підрахунку. Збільште ліміт або зменште сітку.';

  @override
  String get moduleEpicycles => 'Епіцикли';

  @override
  String get epicyclesPath => 'Шлях';

  @override
  String get epicyclesStar => 'Зірка';

  @override
  String get epicyclesSquare => 'Квадрат';

  @override
  String get epicyclesKoch => 'Сніжинка Koch';

  @override
  String get epicyclesHilbert => 'Петля Hilbert';

  @override
  String get epicyclesCustom => 'Власний шлях';

  @override
  String get epicyclesTerms => 'Члени ряду';

  @override
  String get epicyclesSpeed => 'Швидкість';

  @override
  String get epicyclesShowCircles => 'Показати кола';

  @override
  String get epicyclesShowTrace => 'Показати слід';

  @override
  String get epicyclesWave => 'Коло й хвиля';

  @override
  String get epicyclesDrawing => 'Малювання колами';

  @override
  String get epicyclesDraw => 'Малювати';

  @override
  String get epicyclesTime => 'Час';

  @override
  String get epicyclesReadyToDraw =>
      'Проведіть одну лінію на графіку. Коли відпустите, вона замкнеться.';

  @override
  String get epicyclesShortStroke =>
      'Проведіть довшу лінію (принаймні 8 точок). Попередній шлях збережено.';

  @override
  String get epicyclesEmptyStroke =>
      'Проведіть лінію вздовж графіка. Попередній шлях збережено.';

  @override
  String get epicyclesUnavailable =>
      'Не вдалося завантажити епіцикли. Відкрийте модуль знову, щоб повторити спробу.';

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
      other: '$count кіл',
      many: '$count кіл',
      few: '$count кола',
      one: '$count коло',
    );
    return 'Епіцикли: $path, $_temp0, похибка $errorString% від розміру шляху.';
  }

  @override
  String get epicyclesWaveValue =>
      'Коло й хвиля: зміна висоти точки, що обертається, утворює синусоїду.';

  @override
  String get param4DSlice => '4D-зріз';

  @override
  String get moduleTesseract => 'Тесеракт';

  @override
  String get tesseractView => '4D-вигляд';

  @override
  String get tesseractWireframe => 'Каркас тесеракта';

  @override
  String get tesseractHypersphere => 'Зріз гіперсфери';

  @override
  String get tesseractSlicePosition => 'Положення зрізу (w)';

  @override
  String tesseractAngle(String plane) {
    return 'Поворот у площині $plane';
  }

  @override
  String get tesseractProjectionDistance => 'Відстань проєкції (w)';

  @override
  String tesseractAxis(String axis) {
    return 'Вісь $axis';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return 'Поворот: $angles.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Зріз за w = $wString: порожній. Щоб побачити зріз, виберіть w між −1 і 1.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Зріз за w = $wString: точка.';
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

    return 'Зріз за w = $wString: куля радіуса $radiusString.';
  }

  @override
  String get tesseractLoading => 'Завантаження 4D-геометрії…';

  @override
  String get tesseractUnavailable =>
      'Не вдалося завантажити 4D-геометрію. Перезапустіть застосунок або оновіть сторінку, щоб повторити спробу.';

  @override
  String get coastlineMeasure => 'Виміряти';

  @override
  String get coastlineTitle => 'Лінійка берегової лінії';

  @override
  String get coastlineShape => 'Еталонна фігура';

  @override
  String get coastlineSnowflake => 'Сніжинка Koch';

  @override
  String get coastlineOpenCurve => 'Незамкнена крива Koch';

  @override
  String get coastlineReference =>
      'Кроки циркуля вздовж еталонної кривої. Одиниця довжини — одна базова сторона.';

  @override
  String get coastlineRuler => 'Довжина лінійки';

  @override
  String coastlineRulerValue(String ruler) {
    return 'Довжина лінійки: $ruler';
  }

  @override
  String get coastlineLength => 'Виміряна довжина';

  @override
  String coastlineLengthValue(String length) {
    return 'Виміряна довжина: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'Оцінка вимірності: $estimate. Відоме значення: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'Глибина $depth · Діапазон лінійки: від $small до $large';
  }

  @override
  String get coastlineChart =>
      'Апроксимація в подвійній логарифмічній шкалі · Вимірність = 1 − кутовий коефіцієнт';

  @override
  String get coastlineLogRuler => 'ln(довжина лінійки)';

  @override
  String get coastlineLogLength => 'ln(виміряна довжина)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'Довжина лінійки $ruler; виміряна довжина $length.';
  }

  @override
  String get coastlineLoading => 'Вимірювання еталонної кривої…';

  @override
  String get coastlineUnavailable =>
      'Не вдалося завантажити вимірювання. Закрийте «Виміряти» й відкрийте знову. Якщо проблема не зникне, перезапустіть застосунок.';

  @override
  String get startupLoading => 'Завантаження…';

  @override
  String get startupFailed => 'Збій запуску';

  @override
  String get startupRecovery =>
      'Не вдалося завершити завантаження застосунку. Спробуйте ще раз або запустіть із SAFE_MODE=1 для діагностики.';

  @override
  String get safeModeBanner =>
      'БЕЗПЕЧНИЙ РЕЖИМ: побудову шейдерами вимкнено для діагностики збоїв пристрою.';

  @override
  String get catalogListPreviewApproximate => 'Наближено';

  @override
  String get gaussianQuaternionSlice => 'Зріз кватерніонів';

  @override
  String gaussianStepValue(int limit) {
    return 'Максимальний квадрат кроку: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'Зерно генератора: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'Час: $percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'Колірна схема $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'Плавний перехід на стику · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'Набір експорту «$name», $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'Набір експорту «$name», $details, вибрано';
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
      'Інтерфейс експорту відео ще в розробці. Натисніть «Експорт», щоб запустити його з типовими параметрами.';

  @override
  String shareFractalCaption(String name) {
    return '$name у Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog => 'Діагностичний журнал Flutter Fractal Forge';

  @override
  String get failureRetry => 'Спробуйте ще раз.';

  @override
  String get failureStorage =>
      'Перевірте наявність вільного місця й дозволи на запис, потім повторіть спробу.';

  @override
  String get failureDirectory =>
      'Не вдалося відкрити цільову папку. Перевірте доступ і повторіть спробу.';

  @override
  String get failureUnsupported => 'Ця дія недоступна на вашій платформі.';

  @override
  String get failureSize =>
      'Виберіть менший розмір зображення й повторіть спробу.';

  @override
  String get failureBusy =>
      'Дочекайтеся завершення поточного експорту й повторіть спробу.';

  @override
  String get batchRestoreFailed =>
      'Не вдалося відновити початковий вигляд. Відкрийте фрактал знову.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'Експорт $index/$total: $name';
  }

  @override
  String get batchBuildingSheet => 'Створення аркуша мініатюр…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'Скасовано після $count/$total';
  }

  @override
  String batchExportLocation(String path) {
    return 'Збережено в: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'Аркуш мініатюр: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'Не вдалося встановити шпалери: $error Копію збережено лише в папці застосунку.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'Синтаксична помилка FRM у позиції $position. Звіртеся з прикладом нижче.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'Невідома змінна: $name';
  }

  @override
  String get frmEvaluationFailed =>
      'Не вдалося обчислити формулу. Перевірте змінні й операції.';

  @override
  String get cpuFallbackTitle => 'Активний стабільний рендерер';

  @override
  String get trajectoryRenderFailed =>
      'Не вдалося побудувати траєкторію. Скиньте вигляд або виберіть інший фрактал.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'Перевірка ЦП: успішно, частка=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'Перевірка ЦП: попередження, частка=$ratio';
  }

  @override
  String get cpuRenderFailed =>
      'Не вдалося побудувати зображення на ЦП. Спробуйте інший фрактал.';

  @override
  String get cpuHighResolution => 'Висока роздільність ✦';

  @override
  String get rendererHighPrecision => 'Висока точність (ЦП)';

  @override
  String get rendererFiniteTrajectory => 'Скінченна траєкторія RK4';

  @override
  String get rendererPrecisionPending => 'Очікування уточнення';

  @override
  String get rendererDeepPreview => 'Перегляд на ГП із глибоким збільшенням';

  @override
  String get rendererCpuPrecision => 'Точність ЦП';

  @override
  String get fourierSpatialView => 'Просторовий вигляд';

  @override
  String get fourierMagnitude => 'Модуль перетворення Fourier';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees градусів',
      many: '$degrees градусів',
      few: '$degrees градуси',
      one: '$degrees градус',
    );
    return 'Переважна вісь енергії спектра Fourier: $orientation, кут — $_temp0';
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
    return 'Спектр Fourier. Потужність у відсотках: низькі частоти — $low, середні — $mid, високі — $high. $axis. Спектральна ентропія $entropy, пласкість спектра $flatness, анізотропія $anisotropy, спектральний потік $flux. Скінченний чисельний аналіз базового поля поточної області перегляду.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'Спектр поточного кадру недоступний. Показано останній доступний результат. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'Глибина рекурсії: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'Сітка з основою 3: $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied зайнятих клітин',
      many: '$occupied зайнятих клітин',
      few: '$occupied зайняті клітини',
      one: '$occupied зайнята клітина',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total клітин',
      many: '$total клітин',
      few: '$total клітини',
      one: '$total клітина',
    );
    return '$name, $_temp0, усього $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'Оцінка норми обмеженого перетворення Fourier: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'Оцінка максимальної збереженої енергії: $value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'Оцінка мінімального витоку: $value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Оцінка Hilbert–Schmidt: $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations ітерацій',
      many: '$iterations ітерацій',
      few: '$iterations ітерацій',
      one: '$iterations ітерації',
    );
    return 'Нев’язка збіжності: $value після $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'Помилка шейдера';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'Спроба $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'Не вдалося скомпілювати шейдер. Можливо, цей фрактал несумісний із вашим пристроєм.';

  @override
  String get shaderMissing =>
      'Файл шейдера не знайдено. Перевстановіть застосунок.';

  @override
  String get shaderMemory =>
      'Бракує пам’яті ГП. Спробуйте закрити інші застосунки.';

  @override
  String get shaderUnsupported =>
      'Ваш ГП не підтримує функцій, потрібних шейдеру цього фрактала.';

  @override
  String get shaderCompilationTip =>
      'Шейдер цього фрактала може бути несумісним із вашим ГП. Спробуйте простіший тип фрактала.';

  @override
  String get shaderMissingTip =>
      'Схоже, немає файлу шейдера. Може допомогти перевстановлення застосунку.';

  @override
  String get shaderMemoryTip =>
      'Закрийте інші застосунки, щоб звільнити пам’ять ГП, і повторіть спробу.';

  @override
  String get shaderUnsupportedTip =>
      'ГП вашого пристрою може не підтримувати функцій, потрібних для цього фрактала.';

  @override
  String get shaderRestartTip =>
      'Якщо проблема не зникне, спробуйте перезапустити застосунок або пристрій.';

  @override
  String get errorShowDetails => 'Показати подробиці';

  @override
  String get errorHideDetails => 'Сховати подробиці';

  @override
  String get errorStackTrace => 'Стек викликів';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рядків',
      many: '$count рядків',
      few: '$count рядки',
      one: '$count рядок',
    );
    return '$trace\n… і ще $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'Не вдалося скомпілювати або завантажити шейдер. Спробуйте інший фрактал або перезапустіть застосунок.';

  @override
  String get errorNetworkTitle => 'Помилка з’єднання';

  @override
  String get errorNetworkRecovery =>
      'Не вдалося підключитися. Перевірте з’єднання з інтернетом.';

  @override
  String get errorCriticalTitle => 'Щось пішло не так';

  @override
  String get errorCriticalRecovery =>
      'Сталася неочікувана помилка. Перезапустіть застосунок.';

  @override
  String get errorGenericTitle => 'Сталася помилка';

  @override
  String get errorGenericRecovery => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get errorShaderPermanent => 'Шейдер не завантажено';

  @override
  String get errorShaderIncompatible =>
      'Цей фрактал несумісний із вашим пристроєм. Спробуйте інший фрактал.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'Не вдалося скомпілювати шейдер. Спроба $attempt із $total.';
  }

  @override
  String get errorSwitchFractal => 'Змінити фрактал';

  @override
  String get shaderLabTitle => 'Лабораторія шейдерів';

  @override
  String get shaderLabFailed => 'Помилка завантаження FragmentProgram';

  @override
  String get shaderLabLoading => 'FragmentProgram: завантаження…';

  @override
  String get shaderLabLoaded => 'FragmentProgram: завантажено';

  @override
  String get shaderLabRun => 'Запустити тест';

  @override
  String get shaderLabRunning => 'Виконання…';

  @override
  String get shaderLabSolid => '1) Суцільний колір (Container)';

  @override
  String get shaderLabGradient => '2) Вбудований LinearGradient';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title (частка темних пікселів: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'Завантаження шейдера…';

  @override
  String viewerFourierHint(String action) {
    return 'Перегляньте поточний фрактал у просторовій і частотній областях. $action';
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
    return 'Завеликий розмір експорту: $width×$height перевищує ліміт у $limit пікселів. Виберіть менший розмір.';
  }

  @override
  String get performanceTitle => 'ПРОДУКТИВНІСТЬ';

  @override
  String get performanceShort => 'ПРОД.';

  @override
  String get performanceUnavailable => 'Недоступно';

  @override
  String get performanceBuild => 'ПОБУДОВА';

  @override
  String get performanceRaster => 'РАСТР';

  @override
  String get performanceTotal => 'РАЗОМ';

  @override
  String get performanceLong => 'ДОВГІ';

  @override
  String get performanceMemory => 'ПАМ’ЯТЬ';

  @override
  String get performanceExcellent => 'ВІДМІННО';

  @override
  String get performanceGood => 'ДОБРЕ';

  @override
  String get performanceFair => 'ЗАДОВІЛЬНО';

  @override
  String get performancePoor => 'ПОГАНО';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count компіляцій шейдера',
      many: '$count компіляцій шейдера',
      few: '$count компіляції шейдера',
      one: '$count компіляція шейдера',
    );
    return 'Виявлено: $_temp0';
  }
}
