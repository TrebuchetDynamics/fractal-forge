// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'Орбита по мотивам Milnor — Brieskorn';

  @override
  String get milnorGpuOnly =>
      'Для этой интерпретации орбиты нужен шейдерный рендерер. Просмотр на CPU не поддерживается. Другое изображение вместо него не показывается.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'Максимальное увеличение этого фрактала';

  @override
  String get catalogOption3Fold => 'Тройная';

  @override
  String get catalogOption6Fold => 'Шестикратная';

  @override
  String get catalogOptionBilateral => 'Двусторонняя';

  @override
  String get catalogOptionBlueYellowOpponent => 'Сине-жёлтый контраст';

  @override
  String get catalogOptionClassicBubbles => 'Классические пузырьки';

  @override
  String get catalogOptionCrystalline => 'Кристаллическая';

  @override
  String get catalogOptionCube => 'Куб';

  @override
  String get catalogOptionCubicVoids => 'Кубические пустоты';

  @override
  String get catalogOptionCubicZZz => 'Кубическая z(zz)';

  @override
  String get catalogOptionCubicZzZ => 'Кубическая (zz)z';

  @override
  String get catalogOptionCustom => 'Свой вариант';

  @override
  String get catalogOptionDensity => 'Плотность';

  @override
  String get catalogOptionHighContrastMono => 'Контрастный монохром';

  @override
  String get catalogOptionHorseshoe => 'Подкова';

  @override
  String get catalogOptionLazySusan => 'Вращающийся диск';

  @override
  String get catalogParamRateSequence => 'Последовательность коэффициентов';

  @override
  String get catalogParamRateC => 'Коэффициент C';

  @override
  String get lyapunovGpuOnly =>
      'Эта последовательность Ляпунова недоступна на ЦП. Переключитесь на ГП.';

  @override
  String get lazySusanGpuOnly =>
      'Для вращающегося диска нужен графический процессор. Переключитесь на GPU или выберите другую вариацию.';

  @override
  String get catalogOptionHydrogenBlue => 'Водородная синева';

  @override
  String get catalogOptionLinear => 'Линейная';

  @override
  String get catalogOptionMagmaCore => 'Ядро магмы';

  @override
  String get catalogOptionNone => 'Нет';

  @override
  String get catalogOptionOctahedron => 'Октаэдр';

  @override
  String get catalogOptionOrganic => 'Органическая';

  @override
  String get catalogOptionPearlDrift => 'Дрейф жемчужин';

  @override
  String get catalogOptionQuadratic => 'Квадратичная';

  @override
  String get catalogOptionQuadraticJulia => 'Квадратичное множество Julia';

  @override
  String get catalogOptionSinusoidal => 'Синусоидальная';

  @override
  String get catalogOptionSpectral => 'Спектральная';

  @override
  String get catalogOptionSphere => 'Сфера';

  @override
  String get catalogOptionSpherical => 'Сферическая';

  @override
  String get catalogOptionSpiral => 'Спираль';

  @override
  String get catalogOptionSwirl => 'Вихрь';

  @override
  String get catalogOptionTetrahedral => 'Тетраэдрическая';

  @override
  String get catalogOptionTorus => 'Тор';

  @override
  String get catalogOptionViridisDepth => 'Глубина Viridis';

  @override
  String get catalogOptionWarmCoolRelief => 'Тёплый и холодный рельеф';

  @override
  String get catalogParamAImag => 'a (мним. часть)';

  @override
  String get catalogParamAReal => 'a (действ. часть)';

  @override
  String get catalogParamAdvection => 'Адвекция';

  @override
  String get catalogParamAffineScale => 'Масштаб аффинного преобразования';

  @override
  String get catalogParamAffineWeight => 'Вес аффинного преобразования';

  @override
  String get catalogParamAlpha => 'Альфа';

  @override
  String get catalogParamAlphaWeight => 'Вес альфа';

  @override
  String get catalogParamAngularRepeats => 'Повторы по углу';

  @override
  String get catalogParamArchesPerSpan => 'Арок на пролёт';

  @override
  String get catalogParamAutomatonMode => 'Режим автомата';

  @override
  String get catalogParamBImag => 'b (мним. часть)';

  @override
  String get catalogParamBReal => 'b (действ. часть)';

  @override
  String get catalogParamBarThickness => 'Толщина стержня';

  @override
  String get catalogParamBaseFrequency => 'Основная частота';

  @override
  String get catalogParamBasinCount => 'Число бассейнов притяжения';

  @override
  String get catalogParamBetaWeight => 'Вес бета';

  @override
  String get catalogParamBirthMask => 'Маска рождения';

  @override
  String get catalogParamBranchAngle => 'Угол ветвления';

  @override
  String get catalogParamBranchDensity => 'Густота ветвей';

  @override
  String get catalogParamBranchPoint => 'Точка ветвления';

  @override
  String get catalogParamBranchRatio => 'Отношение длин ветвей';

  @override
  String get catalogParamBranchScale => 'Масштаб ветвей';

  @override
  String get catalogParamBranchSpread => 'Размах ветвей';

  @override
  String get catalogParamBulbPower => 'Степень луковицы';

  @override
  String get catalogParamC2Imag => 'Мнимая часть C2';

  @override
  String get catalogParamC2Real => 'Действительная часть C2';

  @override
  String get catalogParamCImag => 'Мнимая часть C';

  @override
  String get catalogParamCImagLabel => 'Мнимая часть C';

  @override
  String get catalogParamCReal => 'Действительная часть C';

  @override
  String get catalogParamCRealLabel => 'Действительная часть C';

  @override
  String get catalogParamCanopySpread => 'Размах кроны';

  @override
  String get catalogParamCellJitter => 'Разброс ячеек';

  @override
  String get catalogParamCellScale => 'Масштаб ячеек';

  @override
  String get catalogParamCellsPerUnit => 'Ячеек на единицу';

  @override
  String get catalogParamChamberGrowth => 'Рост камер';

  @override
  String get catalogParamChildDivisor => 'Делитель для потомков';

  @override
  String get catalogParamChildRatio => 'Доля потомка';

  @override
  String get catalogParamChildScale => 'Масштаб потомка';

  @override
  String get catalogParamChirpPeriod => 'Период частотной модуляции';

  @override
  String get catalogParamCircleRadius => 'Радиус окружности';

  @override
  String get catalogParamCircles => 'Окружности';

  @override
  String get catalogParamCoefficientDecay => 'Затухание коэффициентов';

  @override
  String get catalogParamColorCount => 'Число цветов';

  @override
  String get catalogParamColorMode => 'Цветовой режим';

  @override
  String get catalogParamColorSpeed => 'Скорость смены цвета';

  @override
  String get catalogParamColourCycle => 'Цветовой цикл';

  @override
  String get catalogParamComplexity => 'Сложность';

  @override
  String get catalogParamConformalWarp => 'Конформная деформация';

  @override
  String get catalogParamConstant => 'Константа';

  @override
  String get catalogParamConstantImag => 'Мнимая часть константы';

  @override
  String get catalogParamConstantReal => 'Действительная часть константы';

  @override
  String get catalogParamControlSeed => 'Начальное значение управления';

  @override
  String get catalogParamCoupling => 'Связь';

  @override
  String get catalogParamCriticalOrbitMode => 'Режим критической орбиты';

  @override
  String get catalogParamCriticalPerturbation => 'Критическое возмущение';

  @override
  String get catalogParamCriticalPointIm => 'Мнимая часть критической точки';

  @override
  String get catalogParamCriticalPointRe =>
      'Действительная часть критической точки';

  @override
  String get catalogParamCurvature => 'Кривизна';

  @override
  String get catalogParamCurveMode => 'Режим кривой';

  @override
  String get catalogParamCutRadius => 'Радиус среза';

  @override
  String get catalogParamDamping => 'Затухание';

  @override
  String get catalogParamDeformMode => 'Режим деформации';

  @override
  String get catalogParamDegree => 'Степень';

  @override
  String get catalogParamDensityGain => 'Усиление плотности';

  @override
  String get catalogParamDepth => 'Глубина';

  @override
  String get catalogParamDiffractionMode => 'Режим дифракции';

  @override
  String get catalogParamDiffusionU => 'Диффузия U';

  @override
  String get catalogParamDiffusionV => 'Диффузия V';

  @override
  String get catalogParamDigitBase => 'Основание системы счисления';

  @override
  String get catalogParamDiscSize => 'Размер диска';

  @override
  String get catalogParamDiscView => 'Вид диска';

  @override
  String get catalogParamDiskTilt => 'Наклон диска';

  @override
  String get catalogParamDispersion => 'Дисперсия';

  @override
  String get catalogParamDivergenceAngle => 'Угол расхождения';

  @override
  String get catalogParamDomainWarp => 'Деформация области';

  @override
  String get catalogParamDrosteScale => 'Масштаб Droste';

  @override
  String get catalogParamDualCoupling => 'Двойная связь';

  @override
  String get catalogParamEchoScale => 'Масштаб эха';

  @override
  String get catalogParamEdgeFraction => 'Доля ребра';

  @override
  String get catalogParamEdgeWeight => 'Вес ребра';

  @override
  String get catalogParamEpsilon => 'Эпсилон';

  @override
  String get catalogParamEquipotentialBands => 'Эквипотенциальные полосы';

  @override
  String get catalogParamExponentBase => 'Основание степени';

  @override
  String get catalogParamExponentN1 => 'Показатель n1';

  @override
  String get catalogParamExponentN2 => 'Показатель n2';

  @override
  String get catalogParamFamilyMix => 'Смешение семейств';

  @override
  String get catalogParamFeedRate => 'Скорость подачи';

  @override
  String get catalogParamFiberWinding => 'Намотка волокна';

  @override
  String get catalogParamFieldMode => 'Режим поля';

  @override
  String get catalogParamFiligree => 'Филигрань';

  @override
  String get catalogParamFlowStrength => 'Сила потока';

  @override
  String get catalogParamFoldAxis => 'Ось сгиба';

  @override
  String get catalogParamFoldLimit => 'Граница отражения';

  @override
  String get catalogParamFoldRotation => 'Поворот сгиба';

  @override
  String get catalogParamFoldScale => 'Масштаб сгиба';

  @override
  String get catalogParamFolding => 'Складывание';

  @override
  String get catalogParamFoldingVariant => 'Способ складывания';

  @override
  String get catalogParamFractalFormula => 'Формула фрактала';

  @override
  String get catalogParamFriction => 'Трение';

  @override
  String get catalogParamGammaWeight => 'Вес гамма';

  @override
  String get catalogParamGeneratorCount => 'Число генераторов';

  @override
  String get catalogParamGraphThickness => 'Толщина графика';

  @override
  String get catalogParamGratingAperture => 'Апертура решётки';

  @override
  String get catalogParamGrowthCenter => 'Центр роста';

  @override
  String get catalogParamGrowthSpeed => 'Скорость роста';

  @override
  String get catalogParamGrowthWidth => 'Ширина зоны роста';

  @override
  String get catalogParamHamiltonianEnergy => 'Энергия гамильтоновой системы';

  @override
  String get catalogParamInnerScale => 'Внутренний масштаб';

  @override
  String get catalogParamIntegrationStep => 'Шаг интегрирования';

  @override
  String get catalogParamIntermittency => 'Перемежаемость';

  @override
  String get catalogParamInversionRadius => 'Радиус инверсии';

  @override
  String get catalogParamInvolutionA => 'Инволюция a';

  @override
  String get catalogParamIterationScheme => 'Схема итераций';

  @override
  String get catalogParamJuliaCIm => 'Julia: мним. часть c';

  @override
  String get catalogParamJuliaCImaginary => 'Julia: мнимая часть c';

  @override
  String get catalogParamJuliaCRe => 'Julia: действ. часть c';

  @override
  String get catalogParamJuliaCReal => 'Julia: действительная часть c';

  @override
  String get catalogParamJuliaImag => 'Julia: мнимая часть';

  @override
  String get catalogParamJuliaMode => 'Режим Julia';

  @override
  String get catalogParamJuliaReal => 'Julia: действительная часть';

  @override
  String get catalogParamJumpRatio => 'Относительная длина скачка';

  @override
  String get catalogParamJumpiness => 'Резкость скачков';

  @override
  String get catalogParamKeepProbability => 'Вероятность сохранения';

  @override
  String get catalogParamKernelRadius => 'Радиус ядра';

  @override
  String get catalogParamKeyframePhase => 'Фаза ключевого кадра';

  @override
  String get catalogParamKillRate => 'Скорость удаления';

  @override
  String get catalogParamKnotTurns => 'Витки узла';

  @override
  String get catalogParamLacunarity => 'Лакунарность';

  @override
  String get catalogParamLambdaIm => 'Мнимая часть лямбда';

  @override
  String get catalogParamLambdaRe => 'Действительная часть лямбда';

  @override
  String get catalogParamLatticeDensity => 'Плотность решётки';

  @override
  String get catalogParamLatticeMode => 'Режим решётки';

  @override
  String get catalogParamLatticeScale => 'Масштаб решётки';

  @override
  String get catalogParamLensMass => 'Масса линзы';

  @override
  String get catalogParamLineThickness => 'Толщина линии';

  @override
  String get catalogParamLineWeight => 'Вес линии';

  @override
  String get catalogParamLoxodromicTwist => 'Локсодромическое закручивание';

  @override
  String get catalogParamMapVariant => 'Вариант отображения';

  @override
  String get catalogParamMinEscapeIterations => 'Мин. итераций до выхода';

  @override
  String get catalogParamMirrorFolds => 'Зеркальные сгибы';

  @override
  String get catalogParamMobiusP => 'Möbius: параметр p';

  @override
  String get catalogParamMobiusQ => 'Möbius: параметр q';

  @override
  String get catalogParamMobiusR => 'Möbius: параметр r';

  @override
  String get catalogParamMobiusS => 'Möbius: параметр s';

  @override
  String get catalogParamMode => 'Режим';

  @override
  String get catalogParamModulus => 'Модуль';

  @override
  String get catalogParamModulusK => 'Модуль k';

  @override
  String get catalogParamMomentumKickL => 'Скачок импульса L';

  @override
  String get catalogParamMortality => 'Смертность';

  @override
  String get catalogParamMosaicMode => 'Режим мозаики';

  @override
  String get catalogParamMotifIdentityFixed => 'Мотив (фиксирован)';

  @override
  String get catalogParamMotionRate => 'Скорость движения';

  @override
  String get catalogParamMultiplier => 'Множитель';

  @override
  String get catalogParamNesting => 'Вложенность';

  @override
  String get catalogParamNewtonDamping => 'Демпфирование в методе Newton';

  @override
  String get catalogParamNodalSharpness => 'Резкость узлов';

  @override
  String get catalogParamNomeQ => 'Эллиптический ном q';

  @override
  String get catalogParamOffsetImag => 'Мнимая часть смещения';

  @override
  String get catalogParamOffsetReal => 'Действительная часть смещения';

  @override
  String get catalogParamOrbitDwell => 'Время пребывания на орбите';

  @override
  String get catalogParamOrbitSeedIm => 'Мнимая часть начала орбиты';

  @override
  String get catalogParamOrbitSeedRe => 'Действительная часть начала орбиты';

  @override
  String get catalogParamOrbitalScale => 'Масштаб орбиты';

  @override
  String get catalogParamOrder => 'Порядок';

  @override
  String get catalogParamOrderNu => 'Порядок (nu)';

  @override
  String get catalogParamOuterNoise => 'Внешний шум';

  @override
  String get catalogParamPackingScale => 'Масштаб упаковки';

  @override
  String get catalogParamPaletteShift => 'Сдвиг палитры';

  @override
  String get catalogParamPathMode => 'Режим траектории';

  @override
  String get catalogParamPatternScale => 'Масштаб узора';

  @override
  String get catalogParamPearlRadius => 'Радиус жемчужины';

  @override
  String get catalogParamPetalCount => 'Число лепестков';

  @override
  String get catalogParamPhase => 'Фаза';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix: мнимая часть c';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix: действительная часть c';

  @override
  String get catalogParamPhoenixDegree => 'Степень Phoenix';

  @override
  String get catalogParamPhoenixFeedback => 'Обратная связь Phoenix';

  @override
  String get catalogParamPlaneAngleA => 'Угол плоскости A';

  @override
  String get catalogParamPlaneAngleB => 'Угол плоскости B';

  @override
  String get catalogParamPlantDiffusion => 'Диффузия растительности';

  @override
  String get catalogParamPoints => 'Точки';

  @override
  String get catalogParamPolygonSides => 'Стороны многоугольника';

  @override
  String get catalogParamPolygonSidesP => 'Число сторон p';

  @override
  String get catalogParamPolygonSpread => 'Размах многоугольника';

  @override
  String get catalogParamPolygonsPerVertexQ => 'Многоугольников при вершине q';

  @override
  String get catalogParamPolylogOrder => 'Порядок полилогарифма';

  @override
  String get catalogParamPolynomial => 'Многочлен';

  @override
  String get catalogParamPolynomialDegree => 'Степень многочлена';

  @override
  String get catalogParamPolynomialOrder => 'Порядок многочлена';

  @override
  String get catalogParamPositionKickK => 'Скачок координаты K';

  @override
  String get catalogParamPowerD => 'Степень (d)';

  @override
  String get catalogParamPowerM => 'Степень m';

  @override
  String get catalogParamPowerN => 'Степень n';

  @override
  String get catalogParamPredation => 'Хищничество';

  @override
  String get catalogParamPredatorDeath => 'Смертность хищников';

  @override
  String get catalogParamPredatorDiffusion => 'Диффузия хищников';

  @override
  String get catalogParamPresetScale => 'Масштаб набора';

  @override
  String get catalogParamPreyDiffusion => 'Диффузия жертв';

  @override
  String get catalogParamPreyGrowth => 'Прирост жертв';

  @override
  String get catalogParamPrimeP => 'Простое число p';

  @override
  String get catalogParamQDeformation => 'q-деформация';

  @override
  String get catalogParamQuasiFuchsianBend => 'Квазифуксов изгиб';

  @override
  String get catalogParamQuasiperiodicForcing =>
      'Квазипериодическое воздействие';

  @override
  String get catalogParamRadialRepeats => 'Радиальные повторы';

  @override
  String get catalogParamRadialSymmetry => 'Радиальная симметрия';

  @override
  String get catalogParamRadiusRatio => 'Отношение радиусов';

  @override
  String get catalogParamRainfall => 'Количество осадков';

  @override
  String get catalogParamRandomSeed => 'Начальное число генератора';

  @override
  String get catalogParamRayDensity => 'Плотность лучей';

  @override
  String get catalogParamRaySteps => 'Шаги вдоль луча';

  @override
  String get catalogParamRecursiveDetail => 'Детализация рекурсии';

  @override
  String get catalogParamRefractoryPeriod => 'Рефрактерный период';

  @override
  String get catalogParamRelaxation => 'Релаксация';

  @override
  String get catalogParamResonanceMode => 'Режим резонанса';

  @override
  String get catalogParamRiddleScale => 'Масштаб изрешечённости';

  @override
  String get catalogParamRidgeMix => 'Смешение гребней';

  @override
  String get catalogParamRingCount => 'Число колец';

  @override
  String get catalogParamRingRadius => 'Радиус кольца';

  @override
  String get catalogParamRingsPerRing => 'Колец на кольцо';

  @override
  String get catalogParamRotationPhase => 'Фаза вращения';

  @override
  String get catalogParamRotationRate => 'Скорость вращения';

  @override
  String get catalogParamRotationTurns => 'Поворот (обороты)';

  @override
  String get catalogParamRoughness => 'Шероховатость';

  @override
  String get catalogParamRule => 'Правило';

  @override
  String get catalogParamSampleRadius => 'Радиус выборки';

  @override
  String get catalogParamSamples => 'Отсчёты';

  @override
  String get catalogParamScale => 'Масштаб';

  @override
  String get catalogParamSectionRoll => 'Поворот сечения';

  @override
  String get catalogParamSeed => 'Начальное значение';

  @override
  String get catalogParamSeedImaginary => 'Мнимая часть начального значения';

  @override
  String get catalogParamSeedReal => 'Действительная часть начального значения';

  @override
  String get catalogParamSeedSize => 'Размер затравки';

  @override
  String get catalogParamSeeds => 'Затравки';

  @override
  String get catalogParamSeriesTerms => 'Члены ряда';

  @override
  String get catalogParamSeriesWeight => 'Вес ряда';

  @override
  String get catalogParamSettleSteps => 'Шаги до установления режима';

  @override
  String get catalogParamShading => 'Затенение';

  @override
  String get catalogParamShape => 'Форма';

  @override
  String get catalogParamShapeScale => 'Масштаб фигуры';

  @override
  String get catalogParamSharpness => 'Резкость';

  @override
  String get catalogParamSides => 'Стороны';

  @override
  String get catalogParamSpeedFactor => 'Множитель скорости';

  @override
  String get catalogParamSphereRadius => 'Радиус сферы';

  @override
  String get catalogParamSpin => 'Вращение';

  @override
  String get catalogParamSpiralArmsA => 'Рукава спирали A';

  @override
  String get catalogParamSpiralArmsB => 'Рукава спирали B';

  @override
  String get catalogParamStarPoints => 'Лучи звезды';

  @override
  String get catalogParamStates => 'Состояния';

  @override
  String get catalogParamStopChance => 'Вероятность остановки';

  @override
  String get catalogParamSturmianSlope => 'Наклон слова Штурма';

  @override
  String get catalogParamSubstitutionSequence =>
      'Последовательность подстановок';

  @override
  String get catalogParamSurvivalMask => 'Маска выживания';

  @override
  String get catalogParamSymmetry => 'Симметрия';

  @override
  String get catalogParamSymmetryM => 'Симметрия m';

  @override
  String get catalogParamSymmetryOrder => 'Порядок симметрии';

  @override
  String get catalogParamSystemVariant => 'Вариант системы';

  @override
  String get catalogParamTermAAmplitude => 'Амплитуда члена A';

  @override
  String get catalogParamTermAPower => 'Степень члена A';

  @override
  String get catalogParamTermDAmplitude => 'Амплитуда члена D';

  @override
  String get catalogParamTermDPower => 'Степень члена D';

  @override
  String get catalogParamTermGAmplitude => 'Амплитуда члена G';

  @override
  String get catalogParamTermGPower => 'Степень члена G';

  @override
  String get catalogParamThetaFamily => 'Семейство тета-функций';

  @override
  String get catalogParamThreshold => 'Порог';

  @override
  String get catalogParamThueMorseRows => 'Строки Thue-Morse';

  @override
  String get catalogParamTileMotif => 'Мотив плитки';

  @override
  String get catalogParamTilePhase => 'Фаза плитки';

  @override
  String get catalogParamTileScale => 'Масштаб плитки';

  @override
  String get catalogParamTileShape => 'Форма плитки';

  @override
  String get catalogParamTilesAroundVertex => 'Плиток вокруг вершины';

  @override
  String get catalogParamTilt => 'Наклон';

  @override
  String get catalogParamTipScale => 'Масштаб кончика';

  @override
  String get catalogParamTongueMode => 'Режим языков';

  @override
  String get catalogParamTraceImag => 'Мнимая часть следа';

  @override
  String get catalogParamTraceReal => 'Действительная часть следа';

  @override
  String get catalogParamTrackedRoot => 'Отслеживаемый корень';

  @override
  String get catalogParamTrapImag => 'Ловушка (мним. часть)';

  @override
  String get catalogParamTrapMode => 'Режим ловушки';

  @override
  String get catalogParamTrapReal => 'Ловушка (действ. часть)';

  @override
  String get catalogParamTurnsPerTurn => 'Витков на оборот';

  @override
  String get catalogParamTwist => 'Закручивание';

  @override
  String get catalogParamVariant => 'Вариант';

  @override
  String get catalogParamVariant0Pascal1Ulam =>
      'Вариант (0 — Pascal, 1 — Ulam)';

  @override
  String get catalogParamVariation => 'Вариация';

  @override
  String get catalogParamVertices => 'Вершины';

  @override
  String get catalogParamViewMode => 'Режим просмотра';

  @override
  String get catalogParamVolumeSteps => 'Шаги в объёме';

  @override
  String get catalogParamWalkerJitter => 'Разброс шагов частицы';

  @override
  String get catalogParamWarpStrength => 'Сила деформации';

  @override
  String get catalogParamWaterDiffusion => 'Диффузия воды';

  @override
  String get catalogParamWindowAngle => 'Угол окна';

  @override
  String get catalogParamWireScale => 'Масштаб проволоки';

  @override
  String get catalogParamWireWidth => 'Толщина проволоки';

  @override
  String get catalogParamYScale => 'Масштаб по y';

  @override
  String get catalogPreset3DFractalRelief => 'Фрактальный рельеф 3D';

  @override
  String get catalogPresetAngryRelief => 'Гневный рельеф';

  @override
  String get catalogPresetArmada => 'Армада';

  @override
  String get catalogPresetAshFlame => 'Пепел и пламя';

  @override
  String get catalogPresetAsymmetricN5M2 => 'Асимметрия (n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => 'Северное сияние';

  @override
  String get catalogPresetAxis => 'Ось';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Рельеф Barnsley J1';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Рельеф Barnsley J2';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Рельеф Barnsley J3';

  @override
  String get catalogPresetBasReliefDawn => 'Барельеф: рассвет';

  @override
  String get catalogPresetBasReliefDusk => 'Барельеф: сумерки';

  @override
  String get catalogPresetBasReliefForge => 'Барельеф: кузница';

  @override
  String get catalogPresetBasReliefHull => 'Барельеф: корпус';

  @override
  String get catalogPresetBasReliefIron => 'Барельеф: железо';

  @override
  String get catalogPresetBasReliefJade => 'Барельеф: нефрит';

  @override
  String get catalogPresetBasReliefKnot => 'Барельеф: узел';

  @override
  String get catalogPresetBasReliefMoonlit => 'Барельеф: лунный свет';

  @override
  String get catalogPresetBasReliefPlains => 'Барельеф: равнины';

  @override
  String get catalogPresetBasReliefQuad => 'Барельеф: четвёрка';

  @override
  String get catalogPresetBasReliefQuint => 'Барельеф: пятёрка';

  @override
  String get catalogPresetBasReliefSeahorse => 'Барельеф: морской конёк';

  @override
  String get catalogPresetBasReliefStampede => 'Барельеф: бегство стада';

  @override
  String get catalogPresetBasReliefStorm => 'Барельеф: буря';

  @override
  String get catalogPresetBasReliefSunrise => 'Барельеф: восход';

  @override
  String get catalogPresetBasReliefTrine => 'Барельеф: тригон';

  @override
  String get catalogPresetBicomplexRelief => 'Бикомплексный рельеф';

  @override
  String get catalogPresetBiomorphRelief => 'Рельеф биоморфа';

  @override
  String get catalogPresetBlaschkeRelief => 'Рельеф Blaschke';

  @override
  String get catalogPresetBoundaryGlow => 'Свечение границы';

  @override
  String get catalogPresetBoundedSphere => 'Ограниченная сфера';

  @override
  String get catalogPresetBranching => 'Ветвление';

  @override
  String get catalogPresetBreathingForm => 'Дышащая форма';

  @override
  String get catalogPresetBulbilCluster => 'Гроздь луковичек';

  @override
  String get catalogPresetBulletShotRelief => 'Рельеф «Выстрел»';

  @override
  String get catalogPresetBurningShipD100 => 'Горящий корабль d=10.0';

  @override
  String get catalogPresetBurningShipD110 => 'Горящий корабль d=11.0';

  @override
  String get catalogPresetBurningShipD120 => 'Горящий корабль d=12.0';

  @override
  String get catalogPresetBurningShipD15 => 'Горящий корабль d=1.5';

  @override
  String get catalogPresetBurningShipD25 => 'Горящий корабль d=2.5';

  @override
  String get catalogPresetBurningShipD30 => 'Горящий корабль d=3.0';

  @override
  String get catalogPresetBurningShipD40 => 'Горящий корабль d=4.0';

  @override
  String get catalogPresetBurningShipD50 => 'Горящий корабль d=5.0';

  @override
  String get catalogPresetBurningShipD60 => 'Горящий корабль d=6.0';

  @override
  String get catalogPresetBurningShipD70 => 'Горящий корабль d=7.0';

  @override
  String get catalogPresetBurningShipD80 => 'Горящий корабль d=8.0';

  @override
  String get catalogPresetBurningShipD90 => 'Горящий корабль d=9.0';

  @override
  String get catalogPresetCactusRelief => 'Рельеф «Кактус»';

  @override
  String get catalogPresetCantorCircles => 'Окружности Cantor';

  @override
  String get catalogPresetCarRoadRelief => 'Рельеф «Дорога»';

  @override
  String get catalogPresetCathedral => 'Собор';

  @override
  String get catalogPresetChebyshevRelief => 'Рельеф Chebyshev';

  @override
  String get catalogPresetClassicBulb => 'Классическая луковица';

  @override
  String get catalogPresetClassicM3 => 'Классика m=3';

  @override
  String get catalogPresetCleanY20 => 'Чистая Y20';

  @override
  String get catalogPresetCloseUp => 'Крупный план';

  @override
  String get catalogPresetCollatzRelief => 'Рельеф Collatz';

  @override
  String get catalogPresetCompactWirebox => 'Компактный каркас';

  @override
  String get catalogPresetContusedFieldsRelief => 'Рельеф «Израненные поля»';

  @override
  String get catalogPresetCoralReef => 'Коралловый риф';

  @override
  String get catalogPresetCoshRelief => 'Рельеф гиперболического косинуса';

  @override
  String get catalogPresetCosineRelief => 'Косинусный рельеф';

  @override
  String get catalogPresetCosmicRebirth => 'Возрождение космоса';

  @override
  String get catalogPresetCosmicWeb => 'Космическая паутина';

  @override
  String get catalogPresetCowlickRelief => 'Рельеф «Вихор»';

  @override
  String get catalogPresetCrazybrotRelief => 'Рельеф Crazybrot';

  @override
  String get catalogPresetCrossBasins => 'Крестообразные бассейны';

  @override
  String get catalogPresetCrystal => 'Кристалл';

  @override
  String get catalogPresetCrystalCathedral => 'Хрустальный собор';

  @override
  String get catalogPresetCrystalPyramid => 'Хрустальная пирамида';

  @override
  String get catalogPresetCubicBasins => 'Кубические бассейны';

  @override
  String get catalogPresetCurvatureBands => 'Полосы кривизны';

  @override
  String get catalogPresetCurvatureRelief => 'Рельеф кривизны';

  @override
  String get catalogPresetCymbalLace => 'Кружево тарелок';

  @override
  String get catalogPresetDamagedDoubleBrotRelief =>
      'Рельеф «Повреждённый DoubleBrot»';

  @override
  String get catalogPresetDecagonalBoundary => 'Десятиугольная граница';

  @override
  String get catalogPresetDeepOcean => 'Глубины океана';

  @override
  String get catalogPresetDeepSeaWreck => 'Обломки на дне моря';

  @override
  String get catalogPresetDeepSlice => 'Глубокий срез';

  @override
  String get catalogPresetDeepSpiral => 'Глубокая спираль';

  @override
  String get catalogPresetDeepTrap => 'Глубокая ловушка';

  @override
  String get catalogPresetDendrite => 'Дендрит';

  @override
  String get catalogPresetDendriteGrowth => 'Рост дендрита';

  @override
  String get catalogPresetDenseStripe => 'Плотная полоса';

  @override
  String get catalogPresetDouadyRabbit => 'Кролик Douady';

  @override
  String get catalogPresetDragonGlow => 'Сияние дракона';

  @override
  String get catalogPresetDragonRelief => 'Рельеф «Дракон»';

  @override
  String get catalogPresetDragonSBreath => 'Дыхание дракона';

  @override
  String get catalogPresetDrillRelief => 'Рельеф «Сверло»';

  @override
  String get catalogPresetDruidRelief => 'Рельеф «Друид»';

  @override
  String get catalogPresetDuckyRelief => 'Рельеф «Утёнок»';

  @override
  String get catalogPresetEatenRelief => 'Изъеденный рельеф';

  @override
  String get catalogPresetElectricStorm => 'Гроза';

  @override
  String get catalogPresetElephantValley => 'Долина слонов';

  @override
  String get catalogPresetEmberGlow => 'Сияние углей';

  @override
  String get catalogPresetEmberKnot => 'Тлеющий узел';

  @override
  String get catalogPresetEmberVault => 'Тлеющий свод';

  @override
  String get catalogPresetEmbossedJulia => 'Рельефное множество Julia';

  @override
  String get catalogPresetEmbossedPhoenix => 'Рельефный Phoenix';

  @override
  String get catalogPresetEmission => 'Излучение';

  @override
  String get catalogPresetExactOverlap => 'Точное перекрытие';

  @override
  String get catalogPresetExponentialRelief => 'Экспоненциальный рельеф';

  @override
  String get catalogPresetFatouRelief => 'Рельеф Fatou';

  @override
  String get catalogPresetFeatherRelief => 'Рельеф «Перо»';

  @override
  String get catalogPresetFeatheredWings => 'Перистые крылья';

  @override
  String get catalogPresetFilamentJuliaRelief => 'Нитевидный рельеф Julia';

  @override
  String get catalogPresetFilamentRelief => 'Нитевидный рельеф';

  @override
  String get catalogPresetFilamentStorm => 'Буря нитей';

  @override
  String get catalogPresetFineDetail => 'Мелкие детали';

  @override
  String get catalogPresetFirePentagon => 'Огненный пятиугольник';

  @override
  String get catalogPresetFirebird => 'Жар-птица';

  @override
  String get catalogPresetFishRelief => 'Рельеф «Рыба»';

  @override
  String get catalogPresetFlameRelief => 'Рельеф «Пламя»';

  @override
  String get catalogPresetFoldRelief => 'Складчатый рельеф';

  @override
  String get catalogPresetFoldedSpace => 'Складки пространства';

  @override
  String get catalogPresetFullSet => 'Всё множество';

  @override
  String get catalogPresetGhostShip => 'Корабль-призрак';

  @override
  String get catalogPresetGlynnRelief => 'Рельеф Glynn';

  @override
  String get catalogPresetGoldenBubbles => 'Золотые пузыри';

  @override
  String get catalogPresetGoldenOrnaments => 'Золотые узоры';

  @override
  String get catalogPresetHalfPowerRelief => 'Рельеф со степенью ½';

  @override
  String get catalogPresetHerdRelief => 'Рельеф «Стадо»';

  @override
  String get catalogPresetHornRelief => 'Рельеф «Рог»';

  @override
  String get catalogPresetHorseshoeKaleidoscope => 'Калейдоскоп подков';

  @override
  String get catalogPresetIceCrystal => 'Ледяной кристалл';

  @override
  String get catalogPresetIceLantern => 'Ледяной фонарь';

  @override
  String get catalogPresetInfernoBox => 'Огненный куб';

  @override
  String get catalogPresetInfernoCore => 'Огненное ядро';

  @override
  String get catalogPresetInverseMandelbrotRelief =>
      'Обратный рельеф Mandelbrot';

  @override
  String get catalogPresetJuliaFilaments => 'Нити Julia';

  @override
  String get catalogPresetLaceRosette => 'Кружевная розетка';

  @override
  String get catalogPresetLambdaRelief => 'Рельеф «Лямбда»';

  @override
  String get catalogPresetLambertWRelief => 'Рельеф Lambert W';

  @override
  String get catalogPresetLatticeCrown => 'Решётчатая корона';

  @override
  String get catalogPresetLichenPattern => 'Узор лишайника';

  @override
  String get catalogPresetLightningRelief => 'Рельеф «Молния»';

  @override
  String get catalogPresetLightningStrike => 'Удар молнии';

  @override
  String get catalogPresetLightningTree => 'Дерево молний';

  @override
  String get catalogPresetMagnetIIRelief => 'Рельеф Magnet II';

  @override
  String get catalogPresetMagnetRelief => 'Рельеф Magnet';

  @override
  String get catalogPresetMandalaFence => 'Ограда из мандал';

  @override
  String get catalogPresetManowarRelief => 'Рельеф Manowar';

  @override
  String get catalogPresetMastRigging => 'Мачта и снасти';

  @override
  String get catalogPresetMembraneGlow => 'Свечение мембраны';

  @override
  String get catalogPresetMidnightPhoenix => 'Полуночный Phoenix';

  @override
  String get catalogPresetMiniMandelbrot => 'Миниатюра Mandelbrot';

  @override
  String get catalogPresetMirrorRelief => 'Зеркальный рельеф';

  @override
  String get catalogPresetNecklaceRelief => 'Рельеф «Ожерелье»';

  @override
  String get catalogPresetNecklaceRing => 'Кольцо ожерелья';

  @override
  String get catalogPresetNeonVoyage => 'Неоновое путешествие';

  @override
  String get catalogPresetNovaClassic => 'Классическая Nova';

  @override
  String get catalogPresetNovaSpiral => 'Спираль Nova';

  @override
  String get catalogPresetOcticBoundary => 'Граница восьмой степени';

  @override
  String get catalogPresetOcticCrown => 'Корона восьмой степени';

  @override
  String get catalogPresetOpeningRosette => 'Раскрывающаяся розетка';

  @override
  String get catalogPresetOrganicFlow => 'Органический поток';

  @override
  String get catalogPresetOverRelaxed => 'Сверхрелаксация';

  @override
  String get catalogPresetPearlNecklace => 'Жемчужное ожерелье';

  @override
  String get catalogPresetPentagonalBasins => 'Пятиугольные бассейны';

  @override
  String get catalogPresetPlane2070 => 'Плоскость 20/70';

  @override
  String get catalogPresetPlane35115 => 'Плоскость 35/115';

  @override
  String get catalogPresetPlane7020 => 'Плоскость 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'Плазменный слой';

  @override
  String get catalogPresetPlateFigure => 'Фигура на пластине';

  @override
  String get catalogPresetPowerSumRelief => 'Рельеф суммы степеней';

  @override
  String get catalogPresetPrairieThunder => 'Гром прерий';

  @override
  String get catalogPresetPrisonRelief => 'Рельеф «Тюрьма»';

  @override
  String get catalogPresetQuadSymmetry => 'Четверная симметрия';

  @override
  String get catalogPresetQuadraticBody => 'Квадратичное тело';

  @override
  String get catalogPresetQuantumJellyfish => 'Квантовая медуза';

  @override
  String get catalogPresetQuarticAttraction => 'Притяжение четвёртой степени';

  @override
  String get catalogPresetQuarticRings => 'Кольца четвёртой степени';

  @override
  String get catalogPresetQuaternionRelief => 'Кватернионный рельеф';

  @override
  String get catalogPresetRationalMapRelief =>
      'Рельеф рационального отображения';

  @override
  String get catalogPresetRationalRelief => 'Рациональный рельеф';

  @override
  String get catalogPresetRauzyWindow => 'Окно Rauzy';

  @override
  String get catalogPresetRelaxed => 'С релаксацией';

  @override
  String get catalogPresetRelaxedQuartic => 'Четвёртая степень с релаксацией';

  @override
  String get catalogPresetRelief => 'Рельеф ℘';

  @override
  String get catalogPresetReliefGlow => 'Сияние рельефа';

  @override
  String get catalogPresetRising => 'Подъём';

  @override
  String get catalogPresetRookMod2 => 'Ладья по модулю 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'Сапфировый четырёхлистник';

  @override
  String get catalogPresetSeahorseValley => 'Долина морских коньков';

  @override
  String get catalogPresetSharkFinRelief => 'Рельеф «Акулий плавник»';

  @override
  String get catalogPresetSiegelDisk => 'Диск Siegel';

  @override
  String get catalogPresetSimonbrotRelief => 'Рельеф Simonbrot';

  @override
  String get catalogPresetSinZ2Relief => 'Рельеф sin(z²)';

  @override
  String get catalogPresetSineMandelbrotRelief => 'Синусный рельеф Mandelbrot';

  @override
  String get catalogPresetSineRelief => 'Синусный рельеф';

  @override
  String get catalogPresetSingularityRelief => 'Рельеф особенности';

  @override
  String get catalogPresetSinhRelief => 'Рельеф гиперболического синуса';

  @override
  String get catalogPresetSolarFlare => 'Солнечная вспышка';

  @override
  String get catalogPresetSpaceFractalRelief => 'Рельеф «Космический фрактал»';

  @override
  String get catalogPresetSpiderRelief => 'Рельеф «Паук»';

  @override
  String get catalogPresetSpikyVariant => 'Шипастый вариант';

  @override
  String get catalogPresetSpiralArms => 'Рукава спирали';

  @override
  String get catalogPresetSpiralGalaxy => 'Спиральная галактика';

  @override
  String get catalogPresetSpiralWeb => 'Спиральная паутина';

  @override
  String get catalogPresetSplitComplexRelief => 'Рельеф двойных чисел';

  @override
  String get catalogPresetSquareLattice => 'Квадратная решётка';

  @override
  String get catalogPresetSquaresMod2 => 'Квадраты по модулю 2';

  @override
  String get catalogPresetStoneFold => 'Каменная складка';

  @override
  String get catalogPresetStripeRelief => 'Полосатый рельеф';

  @override
  String get catalogPresetSwirlTriad => 'Тройка вихрей';

  @override
  String get catalogPresetSymmetric => 'Симметрия';

  @override
  String get catalogPresetSymmetricN3M3 => 'Симметрия (n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'Рельеф TIA';

  @override
  String get catalogPresetTalisRelief => 'Рельеф Talis';

  @override
  String get catalogPresetTangentRelief => 'Тангенсный рельеф';

  @override
  String get catalogPresetTanhRelief => 'Рельеф гиперболического тангенса';

  @override
  String get catalogPresetTessarineRelief => 'Тессаринный рельеф';

  @override
  String get catalogPresetTetrationRelief => 'Рельеф тетрации';

  @override
  String get catalogPresetTheVessel => 'Судно';

  @override
  String get catalogPresetThreeBasins => 'Три бассейна';

  @override
  String get catalogPresetThreeRoots => 'Три корня';

  @override
  String get catalogPresetToroidalFold => 'Тороидальная складка';

  @override
  String get catalogPresetTrefoilBasins => 'Бассейны в форме трилистника';

  @override
  String get catalogPresetTripleHorn => 'Тройной рог';

  @override
  String get catalogPresetTwinHourglass => 'Двойные песочные часы';

  @override
  String get catalogPresetTwoAndHalfRelief => 'Рельеф «Два с половиной»';

  @override
  String get catalogPresetUndefinedRelief => 'Неопределённый рельеф';

  @override
  String get catalogPresetVaseRelief => 'Рельеф «Ваза»';

  @override
  String get catalogPresetVeil => 'Вуаль';

  @override
  String get catalogPresetVioletCathedral => 'Фиолетовый собор';

  @override
  String get catalogPresetVioletShell => 'Фиолетовая раковина';

  @override
  String get catalogPresetVirialRelief => 'Вириальный рельеф';

  @override
  String get catalogPresetVolcanicAsh => 'Вулканический пепел';

  @override
  String get catalogPresetWeierstrassRelief => 'Рельеф Weierstrass';

  @override
  String get catalogPresetWhiteCore => 'Белое ядро';

  @override
  String get catalogPresetWovenShell => 'Плетёная раковина';

  @override
  String get catalogPresetZetaRelief => 'Дзета-рельеф';

  @override
  String get catalogPresetZirconZityRelief => 'Рельеф Zircon Zity';

  @override
  String get catalogTitle34LifeB34S34 => 'Жизнь на 3/4 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'Аполлониева упаковка сфер в 3D';

  @override
  String get catalogTitleAbelianSandpile => 'Абелева песчаная куча';

  @override
  String get catalogTitleAirplaneJulia => 'Julia: самолёт';

  @override
  String get catalogTitleAizawaAttractor => 'Аттрактор Aizawa';

  @override
  String get catalogTitleAlternatedIteration => 'Чередование итераций';

  @override
  String get catalogTitleAmazingBox => 'Удивительная коробка';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Замощение Ammann-Beenker';

  @override
  String get catalogTitleAnnealB4678S35678 => 'Отжиг B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'Анти-Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Аполлониева сетка';

  @override
  String get catalogTitleArneodoAttractor => 'Аттрактор Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'Кошачье отображение Arnold';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'Языки Arnold / отображение окружности';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Фрактал Arnoux-Rauzy';

  @override
  String get catalogTitleAstralSigilLoom => 'Ткацкий станок астральных знаков';

  @override
  String get catalogTitleAstroidFractal => 'Фрактал-астроида';

  @override
  String get moduleDla3d => 'Трёхмерная агрегация, ограниченная диффузией';

  @override
  String get dlaSites => 'Узлы';

  @override
  String get dlaBudget => 'Предел шагов';

  @override
  String get dlaTruncated => 'Достигнут предел шагов';

  @override
  String get mathDla3d =>
      'На конечной решётке случайно блуждающие частицы прилипают к соседним граням.';

  @override
  String get moduleCubicQuaternionJulia =>
      'Кубическое множество Жюлиа на кватернионах';

  @override
  String get mathFiniteConstruction =>
      'Конечное построение, а не бесконечный фрактал.';

  @override
  String get mathOrbitSample =>
      'Показана лишь конечная выборка точек одной орбиты.';

  @override
  String get mathSeparatedCircles =>
      'Соседние окружности разделены промежутком и не касаются друг друга.';

  @override
  String get mathPixelOrbitLimits =>
      'Из каждого пикселя начинается конечная орбита. Изображение не показывает весь аттрактор.';

  @override
  String get mathSteffensen => 'Метод Стеффенсена';

  @override
  String get mathElementaryLimits =>
      'Только правила 90 и 150 используют формулы в замкнутом виде. Остальные используют текстуры.';

  @override
  String get mathRuleTexture =>
      'Шейдер рисует процедурную текстуру, а не эволюцию по этому правилу.';

  @override
  String get mathZetaNewtonLimits =>
      'Приближение дзета-функции конечным числом членов ряда; цвет не доказывает сходимость';

  @override
  String get mathAizawaLimits =>
      'На плоскость проецируются шесть коротких траекторий, рассчитанных численно.';

  @override
  String get mathRayMarching => 'Пошаговое продвижение луча';

  @override
  String get mathRayMarchingLimits =>
      'При пошаговом продвижении луча расстояние оценивается с фиксированным пределом числа итераций.';

  @override
  String get mathCubicQuaternionLimits =>
      'Разрешение ограничено. Детали тоньше одного шага луча могут исчезать.';

  @override
  String get moduleMengerSection => 'Сечение четырёхмерной губки Менгера';

  @override
  String get paramMengerSlice => 'Сечение k';

  @override
  String get mathMengerSection =>
      'На каждом уровне не более одной троичной цифры может быть равна 1. Углы всегда остаются. Если ничего не видно, сбросьте вид.';

  @override
  String get moduleBakerMap => 'Отображение пекаря (единичный квадрат)';

  @override
  String get mathBakerLimits =>
      'Растяжение и укладка слоями. Красный и зелёный показывают конечные координаты. Точки за пределами квадрата не отображаются.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'Отображение Baker / блуждающая область';

  @override
  String get catalogTitleBarnsleyFern => 'Папоротник Barnsley';

  @override
  String get catalogTitleBasilicaJulia => 'Julia: базилика';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'Энтропия бассейнов / карта неопределённости';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Ковёр Bedford-McMullen';

  @override
  String get catalogTitleBenesiFractal => 'Фрактал Benesi';

  @override
  String get catalogTitleBesselZeroField => 'Поле нулей функции Bessel';

  @override
  String get catalogTitleBicomplexMandelbrot =>
      'Бикомплексное множество Mandelbrot';

  @override
  String get catalogTitleBifurcationDiagramExplorer =>
      'Исследование бифуркационной диаграммы';

  @override
  String get catalogTitleBiomorph => 'Биоморф';

  @override
  String get catalogTitleBlaschkeProduct => 'Произведение Blaschke';

  @override
  String get catalogTitleBogdanovMap => 'Отображение Bogdanov';

  @override
  String get catalogTitleBoualiAttractor => 'Аттрактор Bouali';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'Степень с выбором ветви: z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'Степень с выбором ветви: z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'Степень с выбором ветви: z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'Степень с выбором ветви: z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'Степень с выбором ветви: z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'Степень с выбором ветви: z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'Степень с выбором ветви: z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'Степень с выбором ветви: z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'Степень с выбором ветви: z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => 'Ветвящееся дерево 3D';

  @override
  String get catalogTitleBrianSBrain => 'Мозг Brian';

  @override
  String get catalogTitleBroccoliJulia => 'Julia: брокколи';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot (приближение)';

  @override
  String get catalogTitleBuddhabrotFull => 'Полный Buddhabrot';

  @override
  String get catalogTitleBuffaloCubic => 'Кубический буйвол';

  @override
  String get catalogTitleBuffaloCubicJulia => 'Julia: кубический буйвол';

  @override
  String get catalogTitleBuffaloPower7 => 'Буйвол в седьмой степени';

  @override
  String get catalogTitleBugsB3567S15678 => 'Жуки B3567/S15678';

  @override
  String get catalogTitleBulbils => 'Луковички';

  @override
  String get catalogTitleBulletShot => 'Выстрел';

  @override
  String get catalogTitleBurkeShawAttractor => 'Аттрактор Burke-Shaw';

  @override
  String get catalogTitleBurningShip4 => 'Горящий корабль ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'Julia: горящий корабль⁴';

  @override
  String get catalogTitleBurningShip5 => 'Горящий корабль ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'Julia: горящий корабль⁵';

  @override
  String get catalogTitleBurningShip6 => 'Горящий корабль⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'Julia: горящий корабль⁶';

  @override
  String get catalogTitleBurningShipCubicJulia =>
      'Julia: кубический горящий корабль';

  @override
  String get catalogTitleBurningShipD10 => 'Горящий корабль d=10';

  @override
  String get catalogTitleBurningShipD11 => 'Горящий корабль d=11';

  @override
  String get catalogTitleBurningShipD12 => 'Горящий корабль d=12';

  @override
  String get catalogTitleBurningShipD7 => 'Горящий корабль d=7';

  @override
  String get catalogTitleBurningShipD8 => 'Горящий корабль d=8';

  @override
  String get catalogTitleBurningShipD9 => 'Горящий корабль d=9';

  @override
  String get catalogTitleBurningShipJulia => 'Julia: горящий корабль';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'Горящий корабль: логарифмически-полярное замощение';

  @override
  String get catalogTitleBurningShipPower7 =>
      'Горящий корабль в седьмой степени';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'Julia: горящий корабль в седьмой степени';

  @override
  String get catalogTitleBurningShipZ15 => 'Горящий корабль z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Горящий корабль z^2.5';

  @override
  String get catalogTitleCactusFractal => 'Фрактал «Кактус»';

  @override
  String get catalogTitleCactusJulia => 'Julia: кактус';

  @override
  String get catalogTitleCantorCrossCrystal => 'Крестообразный кристалл Cantor';

  @override
  String get catalogTitleCantorDust => 'Пыль Cantor';

  @override
  String get catalogTitleCantorDust3D => 'Пыль Cantor в 3D';

  @override
  String get catalogTitleCantorSet => 'Множество Cantor';

  @override
  String get catalogTitleCarRoad => 'Автодорога';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'Julia: цветная капуста';

  @override
  String get catalogTitleCayleyGraphFractal => 'Фрактал графа Cayley';

  @override
  String get catalogTitleCelticCubic => 'Кельтский кубический фрактал';

  @override
  String get catalogTitleCelticCubicJulia =>
      'Julia: кельтский кубический фрактал';

  @override
  String get catalogTitleCelticHeart => 'Кельтское сердце';

  @override
  String get catalogTitleCelticPower7 => 'Кельтский фрактал седьмой степени';

  @override
  String get catalogTitleCentrallySymmetricJulia =>
      'Центрально-симметричное множество Julia';

  @override
  String get catalogTitleCesaroFractal => 'Фрактал Cesàro';

  @override
  String get catalogTitleChairTiling => 'Замощение стульями';

  @override
  String get catalogTitleChebyshevFractal => 'Фрактал Chebyshev';

  @override
  String get catalogTitleChebyshevHalleyParam => 'Параметр Chebyshev — Halley';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Узловой фонарь Chebyshev';

  @override
  String get catalogTitleChenAttractor => 'Аттрактор Chen';

  @override
  String get catalogTitleChenLeeAttractor => 'Аттрактор Chen-Lee';

  @override
  String get catalogTitleChladniNodalField => 'Поле узлов Chladni';

  @override
  String get catalogTitleChromaticArachnidLattice => 'Цветная паучья решётка';

  @override
  String get catalogTitleChuaSCircuit => 'Цепь Chua';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'Двойной завиток цепи Chua';

  @override
  String get catalogTitleCircleInversionGasket => 'Сетка инверсий окружностей';

  @override
  String get catalogTitleCircleMapLyapunov =>
      'Показатель Lyapunov для отображения окружности';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'Конформное отображение упаковки кругов';

  @override
  String get catalogTitleCliffordArms => 'Рукава Clifford';

  @override
  String get catalogTitleCliffordAttractor => 'Аттрактор Clifford';

  @override
  String get catalogTitleCliffordButterfly => 'Бабочка Clifford';

  @override
  String get catalogTitleCliffordCoral => 'Коралл Clifford';

  @override
  String get catalogTitleCliffordCrystal => 'Кристалл Clifford';

  @override
  String get catalogTitleCliffordDisk => 'Диск Clifford';

  @override
  String get catalogTitleCliffordDunes => 'Дюны Clifford';

  @override
  String get catalogTitleCliffordFan => 'Веер Clifford';

  @override
  String get catalogTitleCliffordFlame => 'Пламя Clifford';

  @override
  String get catalogTitleCliffordFlower => 'Цветок Clifford';

  @override
  String get catalogTitleCliffordGalaxy => 'Галактика Clifford';

  @override
  String get catalogTitleCliffordHearts => 'Сердца Clifford';

  @override
  String get catalogTitleCliffordInfinity => 'Бесконечность Clifford';

  @override
  String get catalogTitleCliffordKnot => 'Узел Clifford';

  @override
  String get catalogTitleCliffordLace => 'Кружево Clifford';

  @override
  String get catalogTitleCliffordMist => 'Туман Clifford';

  @override
  String get catalogTitleCliffordMoth => 'Мотылёк Clifford';

  @override
  String get catalogTitleCliffordNebula => 'Туманность Clifford';

  @override
  String get catalogTitleCliffordOcean => 'Океан Clifford';

  @override
  String get catalogTitleCliffordRibbon => 'Лента Clifford';

  @override
  String get catalogTitleCliffordRose => 'Роза Clifford';

  @override
  String get catalogTitleCliffordScroll => 'Завиток Clifford';

  @override
  String get catalogTitleCliffordShell => 'Раковина Clifford';

  @override
  String get catalogTitleCliffordSpirals => 'Спирали Clifford';

  @override
  String get catalogTitleCliffordStar => 'Звезда Clifford';

  @override
  String get catalogTitleCliffordSwirl => 'Вихрь Clifford';

  @override
  String get catalogTitleCliffordTendrils => 'Усики Clifford';

  @override
  String get catalogTitleCliffordTornado => 'Смерч Clifford';

  @override
  String get catalogTitleCliffordTorus => 'Тор Clifford';

  @override
  String get catalogTitleCliffordVeil => 'Вуаль Clifford';

  @override
  String get catalogTitleCliffordVortex => 'Воронка Clifford';

  @override
  String get catalogTitleCliffordWeb => 'Паутина Clifford';

  @override
  String get catalogTitleCliffordWhirl => 'Водоворот Clifford';

  @override
  String get catalogTitleCoagulationsB378S => 'Сгустки B378/S';

  @override
  String get catalogTitleCoiledCoil => 'Двойная спираль';

  @override
  String get catalogTitleCollatzFractal => 'Фрактал Collatz';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'Срез Julia комплексного отображения Hénon';

  @override
  String get catalogTitleContusedFields => 'Израненные поля';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 => 'Игра «Жизнь» Conway B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'Рост коралла (2D)';

  @override
  String get catalogTitleCoralGrowth3D => 'Рост коралла (3D)';

  @override
  String get catalogTitleCosecantJulia => 'Julia: косеканс';

  @override
  String get catalogTitleCosecantMandelbrot => 'Mandelbrot: косеканс';

  @override
  String get catalogTitleCoshJulia => 'Julia: гиперболический косинус';

  @override
  String get catalogTitleCoshMandelbrot =>
      'Mandelbrot: гиперболический косинус';

  @override
  String get catalogTitleCosineJulia => 'Julia: косинус';

  @override
  String get catalogTitleCosineMandelbrot => 'Mandelbrot: косинус';

  @override
  String get catalogTitleCotangentJulia => 'Julia: котангенс';

  @override
  String get catalogTitleCotangentMandelbrot => 'Mandelbrot: котангенс';

  @override
  String get catalogTitleCoulletAttractor => 'Аттрактор Coullet';

  @override
  String get catalogTitleCoulletSystem => 'Система Coullet';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'Решётка связанных логистических отображений';

  @override
  String get catalogTitleCubeFlake => 'Снежинка из кубов';

  @override
  String get catalogTitleCubicBurningShip => 'Кубический горящий корабль';

  @override
  String get catalogTitleCubicConnectednessLocus =>
      'Множество связности кубических многочленов';

  @override
  String get catalogTitleCurvatureChaosGame => 'Игра в хаос с кривизной';

  @override
  String get catalogTitleCyclicCA => 'Циклический КА';

  @override
  String get catalogTitleCyclicCAN16 => 'Циклический КА (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'Циклический КА (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton =>
      'Циклический клеточный автомат';

  @override
  String get catalogTitleCyclosorusFern => 'Папоротник Cyclosorus';

  @override
  String get catalogTitleDLAApproximation => 'DLA (приближение)';

  @override
  String get catalogTitleDadrasAttractor => 'Аттрактор Dadras';

  @override
  String get catalogTitleDamagedDoubleBrot => 'Повреждённый DoubleBrot';

  @override
  String get catalogTitleDampedNewton => 'Метод Newton с демпфированием';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'День и ночь B3678/S34678';

  @override
  String get catalogTitleDayNight => 'День и ночь';

  @override
  String get catalogTitleDeJongButterfly => 'Бабочка de Jong';

  @override
  String get catalogTitleDeJongCascade => 'Каскад de Jong';

  @override
  String get catalogTitleDeJongClassic => 'Классика de Jong';

  @override
  String get catalogTitleDeJongCloud => 'Облако de Jong';

  @override
  String get catalogTitleDeJongCoral => 'Коралл de Jong';

  @override
  String get catalogTitleDeJongCrescent => 'Полумесяц de Jong';

  @override
  String get catalogTitleDeJongDouble => 'Двойник de Jong';

  @override
  String get catalogTitleDeJongEye => 'Глаз de Jong';

  @override
  String get catalogTitleDeJongFiligree => 'Филигрань de Jong';

  @override
  String get catalogTitleDeJongFlame => 'Пламя de Jong';

  @override
  String get catalogTitleDeJongFlow => 'Поток de Jong';

  @override
  String get catalogTitleDeJongHurricane => 'Ураган de Jong';

  @override
  String get catalogTitleDeJongLeaf => 'Лист de Jong';

  @override
  String get catalogTitleDeJongMaze => 'Лабиринт de Jong';

  @override
  String get catalogTitleDeJongMesh => 'Сетка de Jong';

  @override
  String get catalogTitleDeJongPeacock => 'Павлин de Jong';

  @override
  String get catalogTitleDeJongPetals => 'Лепестки de Jong';

  @override
  String get catalogTitleDeJongRibbon => 'Лента de Jong';

  @override
  String get catalogTitleDeJongSpirals => 'Спирали de Jong';

  @override
  String get catalogTitleDeJongStorm => 'Буря de Jong';

  @override
  String get catalogTitleDeJongWeb => 'Паутина de Jong';

  @override
  String get catalogTitleDeJongWhirlpool => 'Водоворот de Jong';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'Семейство самоаффинных кривых de Rham';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'Фрактальное поле эта-функции Dedekind';

  @override
  String get catalogTitleDeltoidFractal => 'Фрактал-дельтоида';

  @override
  String get catalogTitleDendriteJulia => 'Julia: дендрит';

  @override
  String get catalogTitleDendriticTreeJulia => 'Julia: дендритное дерево';

  @override
  String get catalogTitleDequanLiAttractor => 'Аттрактор Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'Пробой диэлектрика';

  @override
  String get catalogTitleDirichletEta => 'Эта-функция Dirichlet';

  @override
  String get catalogTitleDodecahedralKIFS => 'Додекаэдрическая KIFS';

  @override
  String get catalogTitleDomainColoring => 'Раскраска области';

  @override
  String get catalogTitleDomainWarpNebula => 'Туманность с деформацией области';

  @override
  String get catalogTitleDotLifeB3S023 => 'Точечная жизнь B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Спиральная упаковка Doyle';

  @override
  String get catalogTitleDragonCurve => 'Кривая дракона';

  @override
  String get catalogTitleDragonJulia => 'Julia: дракон';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Жизнь Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'Фрактал «Сверло»';

  @override
  String get catalogTitleDrosteSpiral => 'Спираль Droste';

  @override
  String get catalogTitleDruidFractal => 'Фрактал «Друид»';

  @override
  String get catalogTitleDualComplexFractal =>
      'Фрактал дуальных комплексных чисел';

  @override
  String get catalogTitleDualQuaternionJulia =>
      'Множество Julia на дуальных кватернионах';

  @override
  String get catalogTitleDualSubstitutionTiling =>
      'Замощение двойственной подстановкой';

  @override
  String get catalogTitleDuckyFractal => 'Фрактал «Утёнок»';

  @override
  String get catalogTitleDuffingMap => 'Отображение Duffing';

  @override
  String get catalogTitleDuffingOscillatorForced =>
      'Вынужденные колебания осциллятора Duffing';

  @override
  String get catalogTitleEaten => 'Изъеденная фигура';

  @override
  String get catalogTitleEdenGrowthModel => 'Модель роста Eden';

  @override
  String get catalogTitleEightLifeB3S238 => 'Жизнь с восьмёркой B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Фрактал Eisenstein';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'Модулярное поле рядов Eisenstein';

  @override
  String get catalogTitleElephantValleyJulia => 'Julia: долина слонов';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'Mandelbrot с добавлением экспоненты';

  @override
  String get catalogTitleExponentialFractal => 'Экспоненциальный фрактал';

  @override
  String get catalogTitleExponentialJulia => 'Julia: экспонента';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'Наложение внешних лучей и эквипотенциалей';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'Стандартное отображение Chirikov';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'Ловушка орбиты: крест';

  @override
  String get catalogTitleFareyDiagram => 'Диаграмма Farey';

  @override
  String get catalogTitleFatouDustJulia => 'Julia: пыль Fatou';

  @override
  String get catalogTitleFatouExponential => 'Экспонента Fatou';

  @override
  String get catalogTitleFatouSet => 'Множество Fatou';

  @override
  String get catalogTitleFeatherFractal => 'Фрактал «Перо»';

  @override
  String get catalogTitleFeatherJulia => 'Julia: перо';

  @override
  String get catalogTitleFeigenbaumLogisticMap =>
      'Логистическое отображение Feigenbaum';

  @override
  String get catalogTitleFibonacciConeBloom => 'Цветение шишки Fibonacci';

  @override
  String get catalogTitleFibonacciSpiralFractal => 'Фрактал спирали Fibonacci';

  @override
  String get catalogTitleFibonacciWordFractal => 'Фрактал слова Fibonacci';

  @override
  String get catalogTitleFiligreeJulia => 'Julia: филигрань';

  @override
  String get catalogTitleFishFractal => 'Фрактал «Рыба»';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'Фрактал итераций к неподвижной точке';

  @override
  String get catalogTitleFlockB3S12 => 'Стая B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'Julia: цветок';

  @override
  String get catalogTitleFlyingBirdJulia => 'Julia: летящая птица';

  @override
  String get catalogTitleFordCircles => 'Окружности Ford';

  @override
  String get catalogTitleFordCirclesCayleyDisc =>
      'Окружности Ford (диск Cayley)';

  @override
  String get catalogTitleForestFireCA => 'КА «Лесной пожар»';

  @override
  String get catalogTitleForestFireModel => 'Модель лесного пожара';

  @override
  String get catalogTitleFourWingAttractor => 'Четырёхкрылый аттрактор';

  @override
  String get catalogTitleFourWingChaotic => 'Четырёхкрылый хаос';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'Превращение четверного мотива';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'Фрактальная антенна / Minkowski / H-дерево';

  @override
  String get catalogTitleFractalCanopy => 'Фрактальная крона';

  @override
  String get catalogTitleFractalDream => 'Фрактальный сон';

  @override
  String get catalogTitleFractalFlame => 'Фрактальное пламя';

  @override
  String get catalogTitleFractalFlameV0Linear =>
      'Фрактальное пламя V0: линейное';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic =>
      'Фрактальное пламя V10: гиперболическое';

  @override
  String get catalogTitleFractalFlameV11Diamond =>
      'Фрактальное пламя V11: ромб';

  @override
  String get catalogTitleFractalFlameV12Ex => 'Фрактальное пламя V12: Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => 'Фрактальное пламя V13: Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'Фрактальное пламя V14: изгиб';

  @override
  String get catalogTitleFractalFlameV15Waves => 'Фрактальное пламя V15: волны';

  @override
  String get catalogTitleFractalFlameV16Fisheye =>
      'Фрактальное пламя V16: рыбий глаз';

  @override
  String get catalogTitleFractalFlameV17Popcorn =>
      'Фрактальное пламя V17: попкорн';

  @override
  String get catalogTitleFractalFlameV18Exponential =>
      'Фрактальное пламя V18: экспонента';

  @override
  String get catalogTitleFractalFlameV19Power =>
      'Фрактальное пламя V19: степень';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal =>
      'Фрактальное пламя V1: синусоида';

  @override
  String get catalogTitleFractalFlameV20Cosine =>
      'Фрактальное пламя V20: косинус';

  @override
  String get catalogTitleFractalFlameV21Rings =>
      'Фрактальное пламя V21: кольца';

  @override
  String get catalogTitleFractalFlameV22Fan => 'Фрактальное пламя V22: веер';

  @override
  String get catalogTitleFractalFlameV23Blob => 'Фрактальное пламя V23: капля';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'Фрактальное пламя V24: PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => 'Фрактальное пламя V25: веер 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 =>
      'Фрактальное пламя V26: кольца 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish =>
      'Фрактальное пламя V27: глаз рыбы';

  @override
  String get catalogTitleFractalFlameV28Bubble =>
      'Фрактальное пламя V28: пузырь';

  @override
  String get catalogTitleFractalFlameV29Cylinder =>
      'Фрактальное пламя V29: цилиндр';

  @override
  String get catalogTitleFractalFlameV2Spherical =>
      'Фрактальное пламя V2: сфера';

  @override
  String get catalogTitleFractalFlameV30Perspective =>
      'Фрактальное пламя V30: перспектива';

  @override
  String get catalogTitleFractalFlameV31Noise => 'Фрактальное пламя V31: шум';

  @override
  String get catalogTitleFractalFlameV32JuliaN =>
      'Фрактальное пламя V32: JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'Фрактальное пламя V33: JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur =>
      'Фрактальное пламя V34: размытие';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'Фрактальное пламя V35: гауссово размытие';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'Фрактальное пламя V36: радиальное размытие';

  @override
  String get catalogTitleFractalFlameV37Pie => 'Фрактальное пламя V37: пирог';

  @override
  String get catalogTitleFractalFlameV38Ngon =>
      'Фрактальное пламя V38: многоугольник';

  @override
  String get catalogTitleFractalFlameV39Curl =>
      'Фрактальное пламя V39: завиток';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'Фрактальное пламя V3: вихрь';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'Фрактальное пламя V40: прямоугольники';

  @override
  String get catalogTitleFractalFlameV4Horseshoe =>
      'Фрактальное пламя V4: подкова';

  @override
  String get catalogTitleFractalFlameV5Polar =>
      'Фрактальное пламя V5: полярное';

  @override
  String get catalogTitleFractalFlameV6Handkerchief =>
      'Фрактальное пламя V6: платок';

  @override
  String get catalogTitleFractalFlameV7Heart => 'Фрактальное пламя V7: сердце';

  @override
  String get catalogTitleFractalFlameV8Disc => 'Фрактальное пламя V8: диск';

  @override
  String get catalogTitleFractalFlameV9Spiral =>
      'Фрактальное пламя V9: спираль';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'Кривые фрактальной интерполяции';

  @override
  String get catalogTitleFractalInterpolationRelief =>
      'Рельеф фрактальной интерполяции';

  @override
  String get catalogTitleFractalSpirograph => 'Фрактальный спирограф';

  @override
  String get catalogTitleFractalTalbotCarpet => 'Фрактальный ковёр Talbot';

  @override
  String get catalogTitleFractalTerrainNoise => 'Фрактальный шум рельефа';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'Дробное отображение комплексного косинуса';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Репликатор Fredkin B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Предельное множество фуксовой / квазифуксовой группы';

  @override
  String get catalogTitleGalaxyJulia => 'Julia: галактика';

  @override
  String get catalogTitleGammaFractal => 'Гамма-фрактал';

  @override
  String get catalogTitleGaussMap => 'Отображение Gauss';

  @override
  String get catalogTitleGaussianPrimeLattice =>
      'Решётка гауссовых простых чисел';

  @override
  String get catalogTitleGeneralizedMcMullen =>
      'Обобщённое отображение McMullen';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Аттрактор Genesio-Tesi';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'КА Gerhardt-Schuster-Tyson';

  @override
  String get catalogTitleGingerbreadmanMap =>
      'Отображение «Пряничный человечек»';

  @override
  String get catalogTitleGloboToroidAttractor => 'Шаротороидальный аттрактор';

  @override
  String get catalogTitleGlynnFractal => 'Фрактал Glynn';

  @override
  String get catalogTitleGnarlB1S1 => 'Нарост B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'Золотой дракон';

  @override
  String get catalogTitleGosperCurve => 'Кривая Gosper';

  @override
  String get catalogTitleGossamerJulia => 'Julia: паутинка';

  @override
  String get catalogTitleGrainyJulia => 'Julia: зернистость';

  @override
  String get catalogTitleGrayScottRd => 'Реакция и диффузия Gray Scott';

  @override
  String get catalogTitleGreekCrossFractal => 'Фрактал «Греческий крест»';

  @override
  String get catalogTitleGreenbergHastingsCA => 'КА Greenberg-Hastings';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Бабочка Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCoralReef =>
      'Коралловый риф Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Корона Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Цветы Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Галактика Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Медуза Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLace => 'Кружево Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Лампа Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraMap => 'Отображение Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Осьминог Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Павлин Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Пропеллер Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Морской ёж Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraShell => 'Раковина Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Черепа Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Спирали Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Буря Gumowski-Mira';

  @override
  String get catalogTitleGyroidEchoReliquary => 'Реликварий эха гироида';

  @override
  String get catalogTitleHTree => 'H-дерево';

  @override
  String get catalogTitleHadleyCirculation => 'Циркуляция Hadley';

  @override
  String get catalogTitleHalfMix23 => 'Смесь поровну 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Фрактал Halley';

  @override
  String get catalogTitleHalvorsenAttractor => 'Аттрактор Halvorsen';

  @override
  String get catalogTitleHeartFractal => 'Фрактал «Сердце»';

  @override
  String get catalogTitleHeartJulia => 'Julia: сердце';

  @override
  String get catalogTitleHenonHeilesEscapeBasins =>
      'Бассейны выхода Hénon–Heiles';

  @override
  String get catalogTitleThreeplyMap => 'Отображение Threeply';

  @override
  String get catalogTitleHenonMap => 'Отображение Hénon';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Кольцо Herman / тороидальная полоса Fatou';

  @override
  String get catalogTitleHermiteFractal => 'Фрактал Hermite';

  @override
  String get catalogTitleHexaflake => 'Шестиугольная снежинка';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor =>
      'Скрытый гиперхаотический аттрактор';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'Семейство бассейнов корней для методов высоких порядков';

  @override
  String get catalogTitleHilbertCurve => 'Кривая Hilbert';

  @override
  String get catalogTitleHitomezashiStitching => 'Вышивка Hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'Автомат «Мешанина»';

  @override
  String get catalogTitleHodgepodgeMachineSpiral =>
      'Автомат «Мешанина» (спираль)';

  @override
  String get catalogTitleHofstadterButterfly => 'Бабочка Hofstadter';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'Медовая жизнь B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Аттрактор Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'Фрактал Householder';

  @override
  String get catalogTitleHydrogenOrbital => 'Орбиталь водорода';

  @override
  String get catalogTitleHyperbolicChaosGame => 'Гиперболическая игра в хаос';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'Mandelbrot: гиперболический косинус';

  @override
  String get catalogTitleHyperbolicJulia => 'Гиперболическое множество Julia';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'Mandelbrot: гиперболический синус';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'Mandelbrot: гиперболический тангенс';

  @override
  String get catalogTitleHyperbolicTiling => 'Гиперболическое замощение';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'Гиперкомплексный метод Newton (кватернионы, z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'Ледяные шары B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'Икосаэдрическая KIFS';

  @override
  String get catalogTitleIcosidodecahedralKIFS => 'Икосододекаэдрическая KIFS';

  @override
  String get catalogTitleIkedaMap => 'Отображение Ikeda';

  @override
  String get catalogTitleImplicitAffineFractalSurface =>
      'Неявная аффинная фрактальная поверхность';

  @override
  String get catalogTitleInfinityJulia => 'Julia: бесконечность';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'Обратная жизнь B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'Обратное множество Mandelbrot';

  @override
  String get catalogTitleInverseQuadratic =>
      'Обратное квадратичное отображение';

  @override
  String get catalogTitleInversionFoldLattice => 'Решётка инверсионных сгибов';

  @override
  String get catalogTitleInversiveLimitSet3D =>
      'Инверсивное предельное множество 3D';

  @override
  String get catalogTitleInvertedMengerSponge => 'Обращённая губка Menger';

  @override
  String get catalogTitleJacobiSn => 'Функция Sn Jacobi';

  @override
  String get catalogTitleJacobiThetaFunctionField => 'Поле тета-функции Jacobi';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'Иерусалимский куб (сечение 2D)';

  @override
  String get catalogTitleJerusalemCube3D => 'Иерусалимский куб в 3D';

  @override
  String get catalogTitleJuliaDEGlow =>
      'Julia: свечение по оценке расстояния DE';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'Julia: логарифмически-полярное замощение';

  @override
  String get catalogTitleJumpingJackJulia => 'Julia: попрыгунчик';

  @override
  String get catalogTitleKIFSMengerSponge => 'KIFS: губка Menger';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'KIFS: тетраэдр Sierpiński';

  @override
  String get catalogTitleKIFSSnowflake3D => 'KIFS: снежинка 3D';

  @override
  String get catalogTitleKaleidoscopeBasic => 'Простой калейдоскоп';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'Калейдоскоп: кристалл';

  @override
  String get catalogTitleKaleidoscopeFlower => 'Калейдоскоп: цветок';

  @override
  String get catalogTitleKaleidoscopeFractal => 'Фрактальный калейдоскоп';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'Геометрический калейдоскоп';

  @override
  String get catalogTitleKaleidoscopeJewel => 'Калейдоскоп: самоцвет';

  @override
  String get catalogTitleKaleidoscopeJulia => 'Калейдоскоп Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => 'Калейдоскоп: мандала';

  @override
  String get catalogTitleKaleidoscopeNebula => 'Калейдоскоп: туманность';

  @override
  String get catalogTitleKaleidoscopeRays => 'Калейдоскоп: лучи';

  @override
  String get catalogTitleKaleidoscopeRing => 'Калейдоскоп: кольцо';

  @override
  String get catalogTitleKaleidoscopeRosette => 'Калейдоскоп: розетка';

  @override
  String get catalogTitleKaleidoscopeSnowflake => 'Калейдоскоп: снежинка';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'Калейдоскоп: спираль';

  @override
  String get catalogTitleKaleidoscopeStar => 'Калейдоскоп: звезда';

  @override
  String get catalogTitleKaleidoscopeWave => 'Калейдоскоп: волна';

  @override
  String get catalogTitleKaliMandala => 'Мандала Kali';

  @override
  String get catalogTitleKickedHarperResonanceWeb =>
      'Резонансная паутина импульсной модели Harper';

  @override
  String get catalogTitleKickedRotator => 'Импульсный ротатор';

  @override
  String get catalogTitleKlausmeierVegetation =>
      'Растительность по модели Klausmeier';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'Модулярное поле j-инварианта Klein';

  @override
  String get catalogTitleKleinianLimitSet =>
      'Предельное множество клейновой группы';

  @override
  String get catalogTitleKleinianSchottkyNecklace =>
      'Ожерелье Klein / Schottky';

  @override
  String get catalogTitleKochAntiSnowflake => 'Антиснежинка Koch';

  @override
  String get catalogTitleKochSnowflake => 'Снежинка Koch';

  @override
  String get catalogTitleLSystemPlantsTrees => 'Растения и деревья L-систем';

  @override
  String get catalogTitleLaceworkJulia => 'Julia: кружево';

  @override
  String get catalogTitleLacunaryNaturalBoundary =>
      'Естественная граница лакунарного ряда';

  @override
  String get catalogTitleLaguerreFractal => 'Фрактал Laguerre';

  @override
  String get catalogTitleLambdaFractal => 'Лямбда-фрактал';

  @override
  String get catalogTitleLambdaWFractal => 'Фрактал Lambda W';

  @override
  String get catalogTitleLandRushB35S234578 =>
      'Земельная лихорадка B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Муравей Langton';

  @override
  String get catalogTitleLattesMapJuliaSet =>
      'Множество Julia отображения Lattès';

  @override
  String get catalogTitleLegendreFractal => 'Фрактал Legendre';

  @override
  String get catalogTitleLevyCCurve => 'C-кривая Lévy';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'Полёт Lévy / броуновские траектории';

  @override
  String get catalogTitleLevyTapestry => 'Гобелен Lévy';

  @override
  String get catalogTitleLichtenbergGrowth => 'Рост фигур Lichtenberg';

  @override
  String get catalogTitleLifeLikeB0123S => 'По типу «Жизни» B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'По типу «Жизни» B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'По типу «Жизни» B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'По типу «Жизни» B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'По типу «Жизни» B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'По типу «Жизни» B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'По типу «Жизни» B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'По типу «Жизни» B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'По типу «Жизни» B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'По типу «Жизни» B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'По типу «Жизни» B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'По типу «Жизни» B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'По типу «Жизни» B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'По типу «Жизни» B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'По типу «Жизни» B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'По типу «Жизни» B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'По типу «Жизни» B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'По типу «Жизни» B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'Жизнь без смерти B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'Julia: молния';

  @override
  String get catalogTitleLiuChaoticSystem => 'Хаотическая система Liu';

  @override
  String get catalogTitleLiuChenAttractor => 'Аттрактор Liu-Chen';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'Свобода или смерть B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => 'Фрактал логарифмической спирали';

  @override
  String get catalogTitleLogisticLyapunov =>
      'Показатель Lyapunov логистического отображения';

  @override
  String get catalogTitleLongLifeB345S5 => 'Долгая жизнь B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Аттрактор Lorenz (2D)';

  @override
  String get catalogTitleLorenzSystem => 'Система Lorenz';

  @override
  String get catalogTitleLoziClassic => 'Lozi: классика';

  @override
  String get catalogTitleLoziCompact => 'Lozi: компактный вид';

  @override
  String get catalogTitleLoziEdge => 'Lozi: край';

  @override
  String get catalogTitleLoziMap => 'Отображение Lozi';

  @override
  String get catalogTitleLoziSaddle => 'Lozi: седло';

  @override
  String get catalogTitleLoziStrange => 'Lozi: странный аттрактор';

  @override
  String get catalogTitleLoziWide => 'Lozi: широкий вид';

  @override
  String get catalogTitleLuChenAttractor => 'Аттрактор Lu-Chen';

  @override
  String get catalogTitleLuSystem => 'Система Lü';

  @override
  String get catalogTitleLuminousFoldLattice => 'Светящаяся решётка сгибов';

  @override
  String get catalogTitleLyapunovFractal => 'Фрактал Lyapunov';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Фрактал Magnet (тип I)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Фрактал Magnet (тип II)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Фрактал Magnet (тип III)';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet типа I';

  @override
  String get catalogTitleMagneticPendulum => 'Магнитный маятник';

  @override
  String get catalogTitleManAirFire => 'Человек, воздух, огонь';

  @override
  String get catalogTitleMandelJuliaDual => 'Двойное множество Mandel — Julia';

  @override
  String get catalogTitleMandelStepEscape => 'Mandel: пошаговый выход';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'Кубический Mandelbar (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion => 'Инверсия формы Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg =>
      'Mandelbrot: средняя кривизна';

  @override
  String get catalogTitleMandelbrotDEGlow =>
      'Mandelbrot: свечение по оценке расстояния DE';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot: резкий градиент';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Mandelbrot: логарифмически-полярное замощение';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mandelbrot: смесь 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mandelbrot: смесь 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mandelbrot: смесь 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mandelbrot: смесь 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mandelbrot: смесь 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 => 'Mandelbrot: тройная смесь 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 => 'Mandelbrot: тройная смесь 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 => 'Mandelbrot: тройная смесь 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mandelbrot: смесь 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'Mandelbrot: сбалансированная тройная смесь';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'Mandelbrot: дробная тройная смесь';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'Mandelbrot: тройная смесь с обратным хвостом';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'Mandelbrot: смесь Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mandelbrot: смесь Julia, дендрит';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Mandelbrot: ловушка орбиты';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'Перколяционный ковёр Mandelbrot';

  @override
  String get catalogTitleMandelbrotSimple => 'Простое множество Mandelbrot';

  @override
  String get catalogTitleMandelbrotStripeAverage =>
      'Mandelbrot: усреднение полос';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot: текстура';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Ожерелья Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'Фрактал Manowar';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong (классика)';

  @override
  String get catalogTitleMartinHopalongCloud => 'Martin Hopalong: облако';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Martin Hopalong: кристалл';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Martin Hopalong: ромб';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Martin Hopalong: галактика';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Martin Hopalong: мозаика';

  @override
  String get catalogTitleMartinHopalongRosette => 'Martin Hopalong: розетка';

  @override
  String get catalogTitleMartinHopalongSpider => 'Martin Hopalong: паук';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Martin Hopalong: спираль';

  @override
  String get catalogTitleMartinHopalongStorm => 'Martin Hopalong: буря';

  @override
  String get catalogTitleMartinHopalongTight => 'Martin Hopalong: плотный вид';

  @override
  String get catalogTitleMartinHopalongVortex => 'Martin Hopalong: вихрь';

  @override
  String get catalogTitleMartinHopalongWide => 'Martin Hopalong: широкий вид';

  @override
  String get catalogTitleMatrixLogisticSpectrum =>
      'Логистический спектр матрицы';

  @override
  String get catalogTitleMazeB3S12345 => 'Лабиринт B3/S12345';

  @override
  String get catalogTitleMazeCA => 'КА «Лабиринт»';

  @override
  String get catalogTitleMazeJulia => 'Julia: лабиринт';

  @override
  String get catalogTitleMazeWithMiceB37S12345 =>
      'Лабиринт с мышами B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'Отображение McMullen';

  @override
  String get catalogTitleMcWorterSPentigree => 'Пятиугольное кружево McWorter';

  @override
  String get catalogTitleMedusaJulia => 'Julia: медуза';

  @override
  String get catalogTitleMengerCross3D => 'Крест Menger в 3D';

  @override
  String get catalogTitleMengerGeode => 'Жеода Menger';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'Губка Menger (сечение 2D)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Губка Menger (срез 3D)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'Julia: мероморфный синус (z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'Модель «хищник — жертва» Mimura-Murray';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Функция «вопросительный знак» Minkowski / Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot =>
      'Вырожденная смесь (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Гнездо эха Möbius';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'Möbius: угол поворота 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'Julia: преобразование Möbius';

  @override
  String get catalogTitleModularTimesTable => 'Таблица умножения по модулю';

  @override
  String get catalogTitleMondrianSubdivision => 'Разбиение Mondrian';

  @override
  String get catalogTitleMooreCurve => 'Кривая Moore';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Аттрактор Moore-Spiegel';

  @override
  String get catalogTitleMoselySnowflake => 'Снежинка Mosely';

  @override
  String get catalogTitleMoselySnowflakeHeavier =>
      'Снежинка Mosely (утяжелённая)';

  @override
  String get catalogTitleMoveB368S245 => 'Движение B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'Мультифрактальный плазменный каскад';

  @override
  String get catalogTitleMultiminSlice00 => 'Срез Multimin 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Срез Multimin 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Срез Multimin 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Срез Multimin 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Кубический срез Multirot';

  @override
  String get catalogTitleMultirotSixPlaneCut =>
      'Срез Multirot шестью плоскостями';

  @override
  String get catalogTitleNearBoundaryJulia => 'Julia: у границы';

  @override
  String get catalogTitleNearElephantJulia => 'Julia: у долины слонов';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot (приближение)';

  @override
  String get catalogTitleNewtonCosineEscape => 'Newton: выход для косинуса';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'Линии потока Newton';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Фрактал Newton (z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Фрактал Newton (z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Аттрактор Newton-Leipnik';

  @override
  String get catalogTitleNewtonParameterPlane =>
      'Плоскость параметров метода Newton';

  @override
  String get catalogTitleNorthernLightJulia => 'Julia: северное сияние';

  @override
  String get catalogTitleNoseHooverAttractor => 'Аттрактор Nosé-Hoover';

  @override
  String get catalogTitleNovaCubic => 'Кубическая Nova';

  @override
  String get catalogTitleNovaCubicJulia => 'Julia: кубическая Nova';

  @override
  String get catalogTitleNovaDegree5 => 'Nova пятой степени';

  @override
  String get catalogTitleNovaDegree5Julia => 'Julia: Nova пятой степени';

  @override
  String get catalogTitleOctahedralCrystalBloom =>
      'Цветение октаэдрического кристалла';

  @override
  String get catalogTitleOctahedronFlake => 'Снежинка из октаэдров';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'Ловушка орбиты: гипоциклоида с тремя остриями';

  @override
  String get catalogTitleOrbitTrap5PointStar =>
      'Ловушка орбиты: пятиконечная звезда';

  @override
  String get catalogTitleOrbitTrapAstroid => 'Ловушка орбиты: астроида';

  @override
  String get catalogTitleOrbitTrapCardioid => 'Ловушка орбиты: кардиоида';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'Ловушка орбиты: круговые стебли Pickover';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'Ловушка орбиты: сочетание фигур';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'Ловушка орбиты: концентрические кольца';

  @override
  String get catalogTitleOrbitTrapCross => 'Ловушка орбиты: крест';

  @override
  String get catalogTitleOrbitTrapEpicycloid => 'Ловушка орбиты: эпициклоида';

  @override
  String get catalogTitleOrbitTrapFieldLines => 'Ловушка орбиты: силовые линии';

  @override
  String get catalogTitleOrbitTrapHeartCurve =>
      'Ловушка орбиты: кривая в форме сердца';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'Ловушка орбиты: шестиугольная решётка';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'Ловушка орбиты: мнимая ось';

  @override
  String get catalogTitleOrbitTrapLemniscate => 'Ловушка орбиты: лемниската';

  @override
  String get catalogTitleOrbitTrapLimacon => 'Ловушка орбиты: улитка Pascal';

  @override
  String get catalogTitleOrbitTrapPoint => 'Ловушка орбиты: точка';

  @override
  String get catalogTitleOrbitTrapPointCustom =>
      'Ловушка орбиты: заданная точка';

  @override
  String get catalogTitleOrbitTrapPointOrigin =>
      'Ловушка орбиты: начало координат';

  @override
  String get catalogTitleOrbitTrapRealAxisLine =>
      'Ловушка орбиты: действительная ось';

  @override
  String get catalogTitleOrbitTrapRing => 'Ловушка орбиты: кольцо';

  @override
  String get catalogTitleOrbitTrapRoseCurve => 'Ловушка орбиты: роза';

  @override
  String get catalogTitleOrbitTrapSpiral => 'Ловушка орбиты: спираль';

  @override
  String get catalogTitleOrbitTrapSquare => 'Ловушка орбиты: квадрат';

  @override
  String get catalogTitleOrbitTrapSquareLattice =>
      'Ловушка орбиты: квадратная решётка';

  @override
  String get catalogTitleOrbitTrapTextA => 'Ловушка орбиты: буква A';

  @override
  String get catalogTitleOrbitTrapTextM => 'Ловушка орбиты: буква M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'Удвоенный метод Ostrowski (порядок 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli =>
      'p-адические кольца Mandelbrot';

  @override
  String get catalogTitlePaperfoldingCurveAtlas =>
      'Атлас кривых складывания бумаги';

  @override
  String get catalogTitlePappusChain => 'Цепочка Pappus';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'Julia: параболический лепесток (Leau-Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'Числовые фракталы Pascal / Ulam';

  @override
  String get catalogTitlePeanoCurve => 'Кривая Peano';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'Жизнь пешеходов B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Замощение Penrose (P3)';

  @override
  String get catalogTitlePentaflake => 'Пятиугольная снежинка';

  @override
  String get catalogTitlePercolationCluster => 'Перколяционный кластер';

  @override
  String get catalogTitlePeriod3Julia => 'Julia: период 3';

  @override
  String get catalogTitlePeriod4Julia => 'Julia: период 4';

  @override
  String get catalogTitlePeriod5Julia => 'Julia: период 5';

  @override
  String get catalogTitlePeriod6Julia => 'Julia: период 6';

  @override
  String get catalogTitlePeriod7Julia => 'Julia: период 7';

  @override
  String get catalogTitlePeriod8Julia => 'Julia: период 8';

  @override
  String get catalogTitlePeriod9Julia => 'Julia: период 9';

  @override
  String get catalogTitlePerpBSCubicJulia =>
      'Julia: перпендикулярный кубический BS';

  @override
  String get catalogTitlePerpendicularBS4 => 'Перпендикулярный BS⁴';

  @override
  String get catalogTitlePerpendicularBS5 => 'Перпендикулярный BS⁵';

  @override
  String get catalogTitlePerpendicularBSCubic =>
      'Перпендикулярный кубический BS';

  @override
  String get catalogTitlePerpendicularBSJulia => 'Julia: перпендикулярный BS';

  @override
  String get catalogTitlePerpendicularBuffalo => 'Перпендикулярный буйвол';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'Перпендикулярный горящий корабль';

  @override
  String get catalogTitlePerpendicularCeltic =>
      'Перпендикулярный кельтский фрактал';

  @override
  String get catalogTitlePerpendicularCelticCubic =>
      'Перпендикулярный кельтский кубический фрактал';

  @override
  String get catalogTitlePerpendicularJulia =>
      'Перпендикулярное множество Julia';

  @override
  String get catalogTitlePerpendicularMandelbrot =>
      'Перпендикулярное множество Mandelbrot';

  @override
  String get catalogTitlePerpendicularShipJulia =>
      'Julia: перпендикулярный корабль';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Аттрактор Peter de Jong';

  @override
  String get catalogTitlePhasePortrait => 'Фазовый портрет';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Julia: семейство Phoenix';

  @override
  String get catalogTitlePickoverBiomorph => 'Биоморф Pickover';

  @override
  String get catalogTitlePinwheelTiling => 'Замощение «Вертушка»';

  @override
  String get catalogTitlePlowWorldB378S012345678 => 'Мир плуга B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Замощение диска Poincaré';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Гибрид Pola-Sierpiński';

  @override
  String get catalogTitlePolarCowlick => 'Полярный вихор';

  @override
  String get catalogTitlePolygonWhirlPentagon =>
      'Вихрь многоугольников (пятиугольник)';

  @override
  String get catalogTitlePolygonWhirlSquare =>
      'Вихрь многоугольников (квадрат)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'Поле Julia для полилогарифма';

  @override
  String get catalogTitlePopcornFractal => 'Фрактал «Попкорн»';

  @override
  String get catalogTitlePowerSumFractal => 'Фрактал суммы степеней';

  @override
  String get catalogTitlePrison => 'Тюрьма';

  @override
  String get catalogTitleProuhetTernaryQuilt =>
      'Троичное лоскутное одеяло Prouhet';

  @override
  String get catalogTitlePseudoKleinian => 'Псевдоклейнов фрактал';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'Псевдожизнь B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'Шар-головоломка';

  @override
  String get catalogTitlePythagorasCubeTree => 'Дерево Pythagoras из кубов';

  @override
  String get catalogTitlePythagoreanTree => 'Пифагорово дерево';

  @override
  String get catalogTitleQExponentialJuliaField =>
      'Поле Julia для q-экспоненты';

  @override
  String get catalogTitleQiChaoticSystem => 'Хаотическая система Qi';

  @override
  String get catalogTitleQiChenAttractor => 'Аттрактор Qi-Chen';

  @override
  String get catalogTitleQuadraticKochIsland => 'Квадратичный остров Koch';

  @override
  String get catalogTitleQuasicrystalInterference =>
      'Интерференция квазикристаллов';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'Кватернионное множество Julia (срез 2D)';

  @override
  String get catalogTitleQuaternionJulia3D =>
      'Кватернионное множество Julia в 3D';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'Кватернионное множество Mandelbrot в 3D';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Аттрактор Rabinovich-Fabrikant';

  @override
  String get catalogTitleRadialCubicMap => 'Радиальное кубическое отображение';

  @override
  String get catalogTitleRationalMapFractal =>
      'Фрактал рационального отображения';

  @override
  String get catalogTitleRationalMapZ3C => 'Рациональное отображение z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => 'Рациональное отображение z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => 'Рациональное отображение z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes =>
      'Спицы рационального филлотаксиса';

  @override
  String get catalogTitleRauzyFractal => 'Фрактал Rauzy';

  @override
  String get catalogTitleRayleighBenardAttractor => 'Аттрактор Rayleigh-Bénard';

  @override
  String get catalogTitleRecursiveAqueduct => 'Рекурсивный акведук';

  @override
  String get catalogTitleRecursiveArcanaFrames => 'Рекурсивные рамки арканов';

  @override
  String get catalogTitleRecursiveCubeFrame => 'Рекурсивный каркас куба';

  @override
  String get catalogTitleRecursiveOctagramField => 'Рекурсивное поле октаграмм';

  @override
  String get catalogTitleRecursivePagoda => 'Рекурсивная пагода';

  @override
  String get catalogTitleRecursiveRingCircles =>
      'Рекурсивные кольца окружностей';

  @override
  String get catalogTitleRecursiveStarRosette => 'Рекурсивная звёздная розетка';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'Релятивистское линзирование чёрной дырой';

  @override
  String get catalogTitleRepTileExplorer => 'Исследование самоподобных плиток';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'Репликатор 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'Репликатор B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'КА «Репликатор»';

  @override
  String get catalogTitleRidgedFractalMountains => 'Фрактальные горные хребты';

  @override
  String get catalogTitleRiemannZetaFractal => 'Фрактал дзета-функции Riemann';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Бассейны метода Newton для дзета-функции Riemann';

  @override
  String get catalogTitleRikitakeDynamo => 'Динамо Rikitake';

  @override
  String get catalogTitleRingOfRings => 'Кольцо из колец';

  @override
  String get catalogTitleRobinsonAttractor => 'Аттрактор Robinson';

  @override
  String get catalogTitleRosslerAttractor => 'Аттрактор Rössler';

  @override
  String get catalogTitleRosslerAttractor2D => 'Аттрактор Rossler (2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Аттрактор Rucklidge';

  @override
  String get catalogTitleRule150LinearCA => 'Линейный КА: правило 150';

  @override
  String get catalogTitleRule90LinearCA => 'Линейный КА: правило 90';

  @override
  String get catalogTitleSakaryaAttractor => 'Аттрактор Sakarya';

  @override
  String get catalogTitleSchottkyLimitSet => 'Предельное множество Schottky';

  @override
  String get catalogTitleSchroderSFractal => 'Фрактал Schröder';

  @override
  String get catalogTitleScrollWavesAttractor => 'Аттрактор спиральных волн';

  @override
  String get catalogTitleSeahorseValleyJulia => 'Julia: долина морских коньков';

  @override
  String get catalogTitleSeashellHorn => 'Рог морской раковины';

  @override
  String get catalogTitleSecantCosecantMap => 'Отображение секанса / косеканса';

  @override
  String get catalogTitleSecantFractal => 'Фрактал секущих';

  @override
  String get catalogTitleSecantJulia => 'Julia: секанс';

  @override
  String get catalogTitleSecantMandelbrot => 'Mandelbrot: секанс';

  @override
  String get catalogTitleSeedsCA => 'КА «Семена»';

  @override
  String get catalogTitleSeedsCAB2S => 'КА «Семена» B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'Самоаффинный фрактал конечного типа';

  @override
  String get catalogTitleServiettesB234S => 'Салфетки B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'Julia: модуль формы';

  @override
  String get catalogTitleSharkFin => 'Акулий плавник';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'Аттрактор Shimizu-Morioka';

  @override
  String get catalogTitleSiegelDiskJulia => 'Julia: диск Siegel';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Стрела Sierpiński';

  @override
  String get catalogTitleSierpinskiCarpet => 'Ковёр Sierpiński';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Julia: кривая Sierpiński';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'Рациональное множество Julia — Sierpiński';

  @override
  String get catalogTitleSierpinskiOctahedron3D => 'Октаэдр Sierpiński в 3D';

  @override
  String get catalogTitleSierpinskiPentagon => 'Пятиугольник Sierpiński';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Тетраэдр Sierpiński (проекция 2D)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Треугольник Sierpiński';

  @override
  String get catalogTitleSineJulia => 'Julia: синус';

  @override
  String get catalogTitleSineMandelbrot => 'Mandelbrot: синус';

  @override
  String get catalogTitleSineMapLyapunov =>
      'Показатель Lyapunov синусного отображения';

  @override
  String get catalogTitleSingularity => 'Особая точка';

  @override
  String get catalogTitleSinhFractal => 'Фрактал гиперболического синуса';

  @override
  String get catalogTitleSinhJulia => 'Julia: гиперболический синус';

  @override
  String get catalogTitleSinhMandelbrot => 'Mandelbrot: гиперболический синус';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'Медленная капля B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'Медленные пятна B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'Снежный кристалл';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'Снежинки B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'Космический фрактал';

  @override
  String get catalogTitleSparseDustJulia => 'Julia: разреженная пыль';

  @override
  String get catalogTitleSphereflake => 'Снежинка из сфер';

  @override
  String get catalogTitleSphericalChaosGame => 'Сферическая игра в хаос';

  @override
  String get catalogTitleSphinxTiling => 'Замощение «Сфинкс»';

  @override
  String get catalogTitleSpiderFractal => 'Фрактал «Паук»';

  @override
  String get catalogTitleSpiderJulia => 'Julia: паук';

  @override
  String get catalogTitleSpiralJulia => 'Julia: спираль';

  @override
  String get catalogTitleSplitComplexFractal => 'Фрактал двойных чисел';

  @override
  String get catalogTitleSpringJulia => 'Julia: пружина';

  @override
  String get catalogTitleSprottCaseA => 'Sprott: случай A';

  @override
  String get catalogTitleSprottCaseB => 'Sprott: случай B';

  @override
  String get catalogTitleSprottCaseC => 'Sprott: случай C';

  @override
  String get catalogTitleSprottCaseD => 'Sprott: случай D';

  @override
  String get catalogTitleSprottCaseE => 'Sprott: случай E';

  @override
  String get catalogTitleSprottCaseF => 'Sprott: случай F';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'Модель Turing с устойчивыми квадратами';

  @override
  String get catalogTitleStainsB3678S235678 => 'Пятна B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov =>
      'Стандартное отображение (Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'Стандартное отображение (Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'Стандартное отображение K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'Стандартное отображение K=6.0';

  @override
  String get catalogTitleStarJulia => 'Julia: звезда';

  @override
  String get catalogTitleSteffensenOrder8 =>
      'Метод Steffensen восьмого порядка';

  @override
  String get catalogTitleSteinerChain => 'Цепочка Steiner';

  @override
  String get catalogTitleStrangeNonchaoticAttractor =>
      'Странный нехаотический аттрактор';

  @override
  String get catalogTitleSubstitutionDiffractionField =>
      'Дифракционное поле подстановки';

  @override
  String get catalogTitleSuperexponential => 'Суперэкспонента';

  @override
  String get catalogTitleSuperformulaBloom => 'Цветок суперформулы';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'Преображение суперфрактала (случайная IFS)';

  @override
  String get catalogTitleSvenssonArc => 'Дуга Svensson';

  @override
  String get catalogTitleSvenssonAttractor => 'Аттрактор Svensson';

  @override
  String get catalogTitleSvenssonBay => 'Залив Svensson';

  @override
  String get catalogTitleSvenssonBloom => 'Цветение Svensson';

  @override
  String get catalogTitleSvenssonClassic => 'Классика Svensson';

  @override
  String get catalogTitleSvenssonCoral => 'Коралл Svensson';

  @override
  String get catalogTitleSvenssonCyclone => 'Циклон Svensson';

  @override
  String get catalogTitleSvenssonDisk => 'Диск Svensson';

  @override
  String get catalogTitleSvenssonEye => 'Глаз Svensson';

  @override
  String get catalogTitleSvenssonFan => 'Веер Svensson';

  @override
  String get catalogTitleSvenssonHalo => 'Ореол Svensson';

  @override
  String get catalogTitleSvenssonIris => 'Радужка Svensson';

  @override
  String get catalogTitleSvenssonLace => 'Кружево Svensson';

  @override
  String get catalogTitleSvenssonMandala => 'Мандала Svensson';

  @override
  String get catalogTitleSvenssonMist => 'Туман Svensson';

  @override
  String get catalogTitleSvenssonNet => 'Сеть Svensson';

  @override
  String get catalogTitleSvenssonPetals => 'Лепестки Svensson';

  @override
  String get catalogTitleSvenssonStorm => 'Буря Svensson';

  @override
  String get catalogTitleSvenssonTornado => 'Смерч Svensson';

  @override
  String get catalogTitleSvenssonTwist => 'Закручивание Svensson';

  @override
  String get catalogTitleSvenssonWave => 'Волна Svensson';

  @override
  String get catalogTitleSwirlJulia => 'Julia: вихрь';

  @override
  String get catalogTitleSymmetricIcon => 'Симметричный знак';

  @override
  String get catalogTitleTORTOISEToroidalFractal =>
      'Тороидальный фрактал TORTOISE';

  @override
  String get catalogTitleTSUCSAttractor => 'Аттрактор TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'Фрактал «Т-квадрат»';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Функция Takagi / бланманже / чёртова лестница';

  @override
  String get catalogTitleTalisFractal => 'Фрактал Talis';

  @override
  String get catalogTitleTamariAttractor => 'Аттрактор Tamari';

  @override
  String get catalogTitleTangentFractal => 'Фрактал тангенса';

  @override
  String get catalogTitleTangentJulia => 'Julia: тангенс';

  @override
  String get catalogTitleTangentMandelbrot => 'Mandelbrot: тангенс';

  @override
  String get catalogTitleTanhJulia => 'Julia: гиперболический тангенс';

  @override
  String get catalogTitleTanhMandelbrot =>
      'Mandelbrot: гиперболический тангенс';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Фрактал ряда Taylor';

  @override
  String get catalogTitleTempestAuroraTides =>
      'Бурные приливы полярного сияния';

  @override
  String get catalogTitleTentMap => 'Палаточное отображение';

  @override
  String get catalogTitleTerdragon => 'Тройной дракон';

  @override
  String get catalogTitleTernaryCayleyLumen => 'Троичное свечение Cayley';

  @override
  String get catalogTitleTessarineJulia => 'Множество Julia на тессаринах';

  @override
  String get catalogTitleTetrahedralOrbitLantern =>
      'Фонарь тетраэдрической орбиты';

  @override
  String get catalogTitleTetrationFractal => 'Фрактал тетрации';

  @override
  String get catalogTitleTgladSFormula => 'Формула Tglad';

  @override
  String get catalogTitleTheHatMonotile => 'Моноплитка «Шляпа»';

  @override
  String get catalogTitleTheSpectreMonotile => 'Моноплитка «Призрак»';

  @override
  String get catalogTitleThistleJulia => 'Julia: чертополох';

  @override
  String get catalogTitleThomaePopcornFunction => 'Функция Thomae «Попкорн»';

  @override
  String get catalogTitleThomasAttractor => 'Аттрактор Thomas';

  @override
  String get catalogTitleThueMorseQuilt => 'Лоскутное одеяло Thue-Morse';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'Mandelbulb с временной модуляцией';

  @override
  String get catalogTitleTinkerbellClassic => 'Tinkerbell: классика';

  @override
  String get catalogTitleTinkerbellDistorted => 'Tinkerbell: искажение';

  @override
  String get catalogTitleTinkerbellMap => 'Отображение Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'Кольцо Tinkerbell';

  @override
  String get catalogTitleTinkerbellWing => 'Крыло Tinkerbell';

  @override
  String get catalogTitleTranscendentalSin => 'Трансцендентный синус';

  @override
  String get catalogTitleTricornCubic => 'Кубический Tricorn';

  @override
  String get catalogTitleTricornCubicJulia => 'Julia: кубический Tricorn';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'Tricorn: логарифмически-полярное замощение';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Фрактальная мозаика Truchet';

  @override
  String get catalogTitleTurmite => 'Автомат-турмит';

  @override
  String get catalogTitleTwinDragon => 'Двойной дракон';

  @override
  String get catalogTitleTwinSpiralJulia => 'Julia: двойная спираль';

  @override
  String get catalogTitleTwistedRingCircles => 'Скрученные кольца окружностей';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Автоматы Ulam-Warburton / «Зубочистки»';

  @override
  String get catalogTitleUndefinedFractal => 'Неопределённый фрактал';

  @override
  String get catalogTitleVase => 'Ваза';

  @override
  String get catalogTitleVicsekFractal => 'Фрактал Vicsek';

  @override
  String get catalogTitleVirialFractal => 'Вириальный фрактал';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Филлотаксис Vogel';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'Фрактальные трещины Voronoi';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'Визуализация бассейнов Wada и изрешечённых бассейнов';

  @override
  String get catalogTitleWalledCitiesB45678S2345 =>
      'Города-крепости B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Аттрактор Wang-Sun';

  @override
  String get catalogTitleWangSunCangAttractor => 'Аттрактор Wang-Sun-Cang';

  @override
  String get catalogTitleWashedAway => 'Размытый узор';

  @override
  String get catalogTitleWeierstrassElliptic =>
      'Эллиптическая функция Weierstrass';

  @override
  String get catalogTitleWeierstrassFunction => 'Функция Weierstrass';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Функция Weierstrass (a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Корни функции Weierstrass';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'Предельное множество жемчужин дикого узла';

  @override
  String get catalogTitleWolframRule30 => 'Правило 30 Wolfram';

  @override
  String get catalogTitleXORMunchingSquares => 'Поедающие квадраты XOR';

  @override
  String get catalogTitleYuWangAttractor => 'Аттрактор Yu-Wang';

  @override
  String get catalogTitleZOrderCurveMorton => 'Кривая Z-порядка (Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'Отображение Zaslavskii';

  @override
  String get catalogTitleZaslavskyMap => 'Отображение Zaslavsky';

  @override
  String get catalogTitleZhouChenAttractor => 'Аттрактор Zhou-Chen';

  @override
  String get catalogTitleZigZagJulia => 'Julia: зигзаг';

  @override
  String get catalogTitleZonePlateMoire => 'Муар зонной пластинки';

  @override
  String get tabExplore => 'Обзор';

  @override
  String get gaussianWalk => 'Прогулка';

  @override
  String get gaussianZoomIn => 'Приблизить';

  @override
  String get gaussianZoomOut => 'Отдалить';

  @override
  String get gaussianMapOnly =>
      'Точная карта в заданных границах. Прогулка и поиск компонент пока недоступны.';

  @override
  String gaussianDomain(int bound) {
    return 'Область расчёта B=$bound: −B ≤ a,b ≤ B; за её пределами расчёт не проводился';
  }

  @override
  String get gaussianComputing => 'Точный поиск простых чисел…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count простого числа',
      many: '$count простых чисел',
      few: '$count простых числа',
      one: '$count простое число',
    );
    return 'Готово: $_temp0 (точный расчёт)';
  }

  @override
  String get gaussianError =>
      'Ошибка вычисления. Повторите попытку или уменьшите область.';

  @override
  String get gaussianBound => 'Полуширина области B (1–128)';

  @override
  String get gaussianInvalidBound => 'Введите целое число от 1 до 128.';

  @override
  String get gaussianCoordinates => 'Введите целые координаты a и b.';

  @override
  String get gaussianSelect => 'Выбрать кандидата';

  @override
  String get gaussianSetStart => 'Задать начало';

  @override
  String get gaussianStepLimit => 'Максимальный квадрат длины шага';

  @override
  String get gaussianPlay => 'Запустить рост радиуса';

  @override
  String get gaussianPause => 'Приостановить рост радиуса';

  @override
  String get gaussianStep => 'Шаг к кандидату';

  @override
  String get gaussianUndo => 'Отменить шаг';

  @override
  String get gaussianResetPath => 'Сбросить путь';

  @override
  String get gaussianBoundaryUnknown => ' · возможно продолжение за границей';

  @override
  String get gaussianBoundaryContained => ' · касаний границы не найдено';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps шага',
      many: '$steps шагов',
      few: '$steps шага',
      one: '$steps шаг',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size простого числа',
      many: '$size простых чисел',
      few: '$size простых числа',
      one: '$size простое число',
    );
    return 'Путь: $_temp0 · компонента: $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps шага',
      many: '$steps шагов',
      few: '$steps шага',
      one: '$steps шаг',
    );
    return 'Начало: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'Кандидат: ($a, $b) · норма $norm · $state';
  }

  @override
  String get gaussianPrime => 'Гауссово простое число';

  @override
  String get gaussianComposite => 'не является гауссовым простым числом';

  @override
  String get gaussianUncomputed => 'не вычислено — вне области';

  @override
  String get gaussianUnavailable =>
      'Эффекты, сравнение и анализ Fourier доступны только в режиме «Обзор».';

  @override
  String get gaussianAbout => 'Математические основы';

  @override
  String get gaussianMath =>
      'Вне осей a+bi — гауссово простое число, если a²+b² — обычное простое число. На оси модуль ненулевой координаты должен быть простым числом с остатком 3 при делении на 4. Начало координат и обратимые элементы исключены. По этой конечной карте нельзя доказать теорему о бесконечном рве.';

  @override
  String get quaternionBack => 'К карте гауссовых чисел';

  @override
  String get quaternionTitle => 'Срез кватернионов с простой нормой';

  @override
  String quaternionDisclosure(int slice) {
    return 'Целочисленные точки (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² — обычное простое число. Только срез при фиксированном d.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'Выбрано: ($a, $b, $c, $d) · норма $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps шага',
      many: '$steps шагов',
      few: '$steps шага',
      one: '$steps шаг',
    );
    return 'Прогулка: $_temp0 · компонента $size · только при фиксированном d=$slice · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue =>
      'возможно продолжение за границей';

  @override
  String get quaternionBoundaryContained => 'граница внутри области';

  @override
  String quaternionStepLimit(int limit) {
    return 'Предел квадрата длины шага: $limit';
  }

  @override
  String get quaternionStep => 'Шаг';

  @override
  String get quaternionUndo => 'Отменить шаг';

  @override
  String get quaternionResetPath => 'Сбросить путь';

  @override
  String get quaternionCapture => 'Снимок в PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'Чтобы сохранить график в PNG, перейдите в режим 3D.';

  @override
  String get quaternionCaptured => 'Вид при фиксированном d сохранён в PNG';

  @override
  String get quaternionDecreaseSlice => 'Уменьшить фиксированное d';

  @override
  String get quaternionIncreaseSlice => 'Увеличить фиксированное d';

  @override
  String get quaternionCoordinateList => 'Список координат';

  @override
  String get quaternionView3d => 'Вид в 3D';

  @override
  String get quaternionResetView => 'Сбросить вид';

  @override
  String get quaternionNormLegend =>
      'Обозначения: показаны нормы, равные обычным простым числам. Поворот камеры меняет проекцию, но не состав множества.';

  @override
  String get quaternionPointsSemantic =>
      'Точки кватернионов с простой нормой. Для поворота нажимайте стрелки. Для выбора перекрывающихся точек откройте список координат.';

  @override
  String get quaternionListSemantic =>
      'Координаты кватернионов с простой нормой. Активируйте строку для просмотра точки.';

  @override
  String get tabFavorites => 'Избранное';

  @override
  String get tabSettings => 'Настройки';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Системный';

  @override
  String get settingsLanguageSaveFailed =>
      'Не удалось сохранить язык. Повторите попытку.';

  @override
  String get settingsPreferenceSaveFailed =>
      'Не удалось сохранить это изменение. Повторите попытку.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get catalogTitle => 'Каталог фракталов';

  @override
  String get semanticExploreCatalog => 'Обзор каталога';

  @override
  String get viewerBackToCatalog => 'Назад в каталог';

  @override
  String get viewerAddToFavorites => 'В избранное';

  @override
  String get viewerRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get autoExploreSaveView => 'Сохранить этот вид';

  @override
  String get viewerAddedToFavorites => 'Добавлено в избранное';

  @override
  String get viewerRemovedFromFavorites => 'Удалено из избранного';

  @override
  String get catalogFavoriteSaveFailed =>
      'Не удалось обновить избранное. Повторите попытку.';

  @override
  String get catalogStartHere => 'Начните здесь';

  @override
  String get catalogRecent => 'Недавние';

  @override
  String get catalogAllDimensions => 'Все размерности';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'Фильтр по размерности: $value';
  }

  @override
  String get catalogDimensionFilterHint => 'Открывает меню';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'Поиск по названию, формуле или семейству';

  @override
  String get catalogNameFormulaOrFamily => 'Название, формула или семейство';

  @override
  String get catalogSearchHint => 'Поиск фракталов';

  @override
  String get catalogFavoritesEmpty =>
      'В избранном пока пусто. Нажмите на звезду у фрактала, чтобы добавить его сюда.';

  @override
  String get catalogRecentEmpty =>
      'Вы ещё не открывали фракталы. Они появятся здесь после просмотра.';

  @override
  String get catalogGoToExplore => 'Перейти в «Обзор»';

  @override
  String get catalogSearchEmpty => 'По запросу ничего не найдено.';

  @override
  String get catalogSearchSuggestion =>
      'Попробуйте название семейства, например Julia или Lyapunov.';

  @override
  String get catalogApproximatePreview =>
      'Приблизительный вид в пониженном качестве';

  @override
  String get catalogApproximatePreviewShort => 'Примерный вид';

  @override
  String get catalogMathDetails => 'Формула и ограничения';

  @override
  String get actionClearSearch => 'Очистить поиск';

  @override
  String get catalogClearFilters => 'Сбросить всё';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результата',
      many: '$count результатов',
      few: '$count результата',
      one: '$count результат',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'Просмотр фрактала';

  @override
  String get semanticFractalCanvas => 'Интерактивный холст с фракталом';

  @override
  String get controlsTitle => 'Управление';

  @override
  String get presetsTitle => 'Наборы параметров';

  @override
  String get batchExportTitle => 'Пакетный экспорт';

  @override
  String get batchExportAllPresets => 'Экспорт всех наборов';

  @override
  String get batchExportPreparing => 'Подготовка…';

  @override
  String get batchExportCancelling => 'Отмена…';

  @override
  String get batchExportCancelled => 'Отменено';

  @override
  String get batchExportDone => 'Готово';

  @override
  String batchExportPartial(int exported, int total) {
    return 'Экспортировано: $exported из $total';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count изображения не скопировано в галерею и сохранено только в папке приложения.',
      many:
          '$count изображений не скопировано в галерею и сохранено только в папке приложения.',
      few:
          '$count изображения не скопированы в галерею и сохранены только в папке приложения.',
      one:
          '$count изображение не скопировано в галерею и сохранено только в папке приложения.',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => 'Нет наборов для экспорта.';

  @override
  String get batchExportSavedTo => 'Сохранено в:';

  @override
  String get batchExportContactSheet => 'Лист миниатюр';

  @override
  String get batchExportCancel => 'Отмена';

  @override
  String get actionClose => 'Закрыть';

  @override
  String get actionDismiss => 'Скрыть';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionApply => 'Применить';

  @override
  String get builtInPresets => 'Встроенные';

  @override
  String get userPresets => 'Ваши наборы';

  @override
  String get loadingPresets => 'Загрузка наборов…';

  @override
  String get noUserPresets => 'Сохранённых наборов пока нет.';

  @override
  String get presetsLoadFailed => 'Не удалось загрузить наборы.';

  @override
  String get savePreset => 'Сохранить набор';

  @override
  String get presetNameHint => 'Название набора';

  @override
  String get presetSaved => 'Набор сохранён';

  @override
  String get presetNameRequired => 'Введите название набора.';

  @override
  String presetSaveFailed(String error) {
    return 'Не удалось сохранить набор: $error';
  }

  @override
  String get sectionActions => 'Действия';

  @override
  String get sectionParameters => 'Параметры';

  @override
  String get sectionGlow => 'Свечение';

  @override
  String get glowEnable => 'Включить';

  @override
  String get glowStrength => 'Сила';

  @override
  String get glowSoftness => 'Мягкость';

  @override
  String get resetView => 'Сбросить вид';

  @override
  String get resetParams => 'Сбросить параметры';

  @override
  String get randomize => 'Случайные значения';

  @override
  String get kaleidoscopeEnable => 'Включить';

  @override
  String get kaleidoscopeSectors => 'Секторы';

  @override
  String get kaleidoscopeRotation => 'Поворот';

  @override
  String get kaleidoscopeMirror => 'Отражение';

  @override
  String get kaleidoscopeMirrorAlternate => 'Поочерёдное';

  @override
  String get kaleidoscopeMirrorDouble => 'Двойное';

  @override
  String get kaleidoscopeMirrorTriple => 'Тройное';

  @override
  String get kaleidoscopeMirrorNone => 'Нет';

  @override
  String get exportTitle => 'Экспорт';

  @override
  String get exportQuickPresets => 'Готовые настройки';

  @override
  String get exportPresetSocial => 'Соцсети';

  @override
  String get exportPresetHighQuality => 'Высокое качество';

  @override
  String get exportPresetWeb => 'Для сайта';

  @override
  String get exportPresetTransparent => 'Прозрачный фон';

  @override
  String get exportFormat => 'Формат';

  @override
  String get exportFormatHintPng =>
      'Без потерь, с поддержкой прозрачности. Лучше всего для редактирования.';

  @override
  String get exportFormatHintJpg =>
      'Файл меньше, удобно делиться. Без прозрачности.';

  @override
  String get exportFormatHintWebp =>
      'Кодирование WebP пока недоступно. Для экспорта используется PNG.';

  @override
  String get exportResolution => 'Разрешение';

  @override
  String get exportWidth => 'Ширина';

  @override
  String get exportHeight => 'Высота';

  @override
  String get exportQuality => 'Качество';

  @override
  String get exportAdvancedOptions => 'Дополнительно';

  @override
  String get exportTransparentBg => 'Прозрачный фон';

  @override
  String get exportTransparentBgHint =>
      'Убрать фон для наложения на другое изображение';

  @override
  String get exportEmbedMetadata => 'Встроить метаданные';

  @override
  String get exportEmbedMetadataHint =>
      'Записать параметры фрактала в файл изображения';

  @override
  String get exportWatermark => 'Водяной знак';

  @override
  String get exportWatermarkHint =>
      'Добавить небольшую метку @FractalForge в углу';

  @override
  String get exportQuoteOverlay => 'Цитата поверх изображения';

  @override
  String get exportQuoteOverlayHint =>
      'При экспорте под каждым пикселем букв цвет фрактала инвертируется.';

  @override
  String get exportQuoteOverlayPlaceholder =>
      'Введите цитату для размещения по центру';

  @override
  String get textOverlayTitle => 'Текст поверх изображения';

  @override
  String get textOverlaySubtitle =>
      'Добавьте короткую подпись поверх готового изображения.';

  @override
  String get tooltipTextOverlayOn =>
      'Текст включён. Нажмите и удерживайте для правки.';

  @override
  String get tooltipTextOverlayOff =>
      'Текст выключен. Нажмите, чтобы добавить текст.';

  @override
  String get exportScreenResolution => 'Размер экрана';

  @override
  String get exportSummary => 'Итоги экспорта';

  @override
  String get exportNow => 'Экспортировать';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'PNG с прозрачностью';

  @override
  String exportFailed(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String get exportSaved => 'Результат экспорта сохранён';

  @override
  String get exportSavedAppFolderOnly => 'Сохранено только в папке приложения.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'Сохранено только в папке приложения. Не удалось открыть меню «Поделиться».';

  @override
  String get exporting => 'Экспорт…';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionOpenSettings => 'Открыть настройки';

  @override
  String get share => 'Поделиться';

  @override
  String get loadingShaders => 'Загрузка шейдеров…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia => 'Julia: простые степени Fibonacci';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), c фиксировано; в начале (z,w) = (p,p). В C² четыре действительные координаты; этот двумерный начальный срез не инвариантен. После k шагов степень первой координаты равна F(k+2). Золотой цвет — выход при простой степени (k=1: 2; k=2: 3; k=3: 5; k=5: 13). Синий — выход на других шагах. Тёмный — за N шагов выхода не было, но ограниченность не доказана. Пурпурный — численно определить результат не удалось; всегда непрозрачный. Оба модуля должны превышать R=max(2+|c|, bailout); сравнение чисел с плавающей точкой не служит доказательством. Простоты индекса недостаточно: F19 = 4181 = 37 × 113. Простые степени выделяются всегда. Для этих фиксированных дискретных полос квадратичное сглаживание не используется.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'Для прозрачного PNG фрактала Fibonacci нужен рабочий рендерер GPU. На CPU доступен только RGB. Выберите непрозрачный фон или переключитесь на GPU.';

  @override
  String get moduleBurningShip => 'Горящий корабль';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'Числовые стены';

  @override
  String get numberWallSource => 'Последовательность';

  @override
  String get numberWallPrime => 'Простой модуль';

  @override
  String get numberWallColumns => 'Столбцы';

  @override
  String get numberWallRows => 'Строки';

  @override
  String get numberWallOrigin => 'Начальный столбец';

  @override
  String get numberWallColorMode => 'Окраска ячеек';

  @override
  String get numberWallWindows => 'Двоичные окна';

  @override
  String get numberWallPrimeHint =>
      'Введите десятичные цифры и нажмите «Применить» для проверки на простоту.';

  @override
  String get numberWallApplyPrime => 'Применить проверенное простое число';

  @override
  String get numberWallCheckingPrime => 'Точная проверка на простоту…';

  @override
  String get numberWallPrimeApplied => 'Проверенное простое число применено.';

  @override
  String get numberWallPrimeUnverified =>
      'Число не проверено. Сохранено прежнее значение.';

  @override
  String get numberWallPrimeInvalid =>
      'Некорректное простое число. Сохранено прежнее значение.';

  @override
  String get numberWallVerifying => 'Проверка модуля…';

  @override
  String get numberWallComputing => 'Точный расчёт стены над конечным полем…';

  @override
  String get numberWallVerificationFailed =>
      'Не удалось проверить настройки числовой стены.';

  @override
  String get numberWallRetainedUnverified =>
      'Модуль не проверен. Сохранена прежняя точно вычисленная стена.';

  @override
  String get numberWallRetainedInvalid =>
      'Недопустимый простой модуль. Сохранена прежняя точно вычисленная стена.';

  @override
  String get numberWallRetainedOrigin =>
      'Номер начального столбца слишком мал. Сохранена прежняя стена.';

  @override
  String get numberWallCancelled =>
      'Проверка отменена. Сохранена прежняя стена.';

  @override
  String get numberWallContinue => 'Продолжить проверку';

  @override
  String get numberWallExactCanvas =>
      'Точное целочисленное поле · вывод на Canvas';

  @override
  String get numberWallExactSampler =>
      'Точное целочисленное поле · вывод на GPU';

  @override
  String get numberWallGpuUnavailable =>
      'Вывод на GPU недоступен. Выберите «Авто» или CPU.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'Ячейка m=$row, n=$column, p=$prime, остаток=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'Делится на p';

  @override
  String get numberWallNonzero => 'Не делится на p';

  @override
  String get numberWallForeground => 'Цвет ненулевых значений';

  @override
  String get numberWallZero => 'Цвет нуля';

  @override
  String get numberWallBackground => 'Цвет фона';

  @override
  String get numberWallGrid => 'Линии сетки';

  @override
  String get numberWallRandomizeModulus =>
      'Случайный модуль (только из проверенных вариантов)';

  @override
  String get numberWallSeed => 'Начальное число генератора';

  @override
  String get numberWallUndo => 'Отменить случайный выбор';

  @override
  String get numberWallReplay => 'Повторить с тем же начальным числом';

  @override
  String get numberWallColorHex => 'Шестнадцатеричный код RGB (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'Точная статичная стена: анимация, зацикливание и визуальные эффекты недоступны.';

  @override
  String get numberWallResidues => 'Остатки';

  @override
  String get numberWallSignedPagoda => 'Пагода со знаками';

  @override
  String get numberWallRook => 'Ладья';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'Квадраты';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'Глубокое увеличение';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'Калейдоскоп';

  @override
  String get paramIterations => 'Итерации';

  @override
  String get moduleFeedbackLoop => 'Петля обратной связи';

  @override
  String get feedbackRotation => 'Поворот за кадр (°)';

  @override
  String get feedbackScale => 'Масштаб за кадр';

  @override
  String get feedbackOffsetX => 'Сдвиг по горизонтали (доля ширины)';

  @override
  String get feedbackOffsetY => 'Сдвиг по вертикали (доля высоты)';

  @override
  String get feedbackHue => 'Сдвиг тона за кадр (°)';

  @override
  String get feedbackDecay => 'Затухание за кадр';

  @override
  String get feedbackSeed => 'Начальная фигура';

  @override
  String get feedbackDot => 'Точка';

  @override
  String get feedbackRing => 'Кольцо';

  @override
  String get feedbackLine => 'Линия';

  @override
  String get feedbackTunnel => 'Туннель';

  @override
  String get feedbackBloom => 'Сияние';

  @override
  String get feedbackStep => 'Шаг';

  @override
  String get feedbackReset => 'Сбросить обратную связь';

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

    return 'Поворот $rotationString°, масштаб $scaleString, затухание $decayString, сдвиг по горизонтали $offsetXString и по вертикали $offsetYString, сдвиг тона $hueString°, начальная фигура: $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'Движение ограничено. Нажмите «Шаг», чтобы перейти на один кадр вперёд.';

  @override
  String get feedbackRenderFailed =>
      'Не удалось отрисовать кадр обратной связи. Сбросьте обратную связь и нажмите «Шаг».';

  @override
  String get langtonAntRule => 'Правило поворота (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'Введите от 2 до 20 букв. Допустимы только L и R.';

  @override
  String get langtonAntComputing => 'Расчёт сетки муравья…';

  @override
  String langtonAntBoundary(int steps) {
    return 'Остановка на шаге $steps: достигнута граница сетки.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'Текущий шаг: $steps';
  }

  @override
  String get paramSteps => 'Шаги';

  @override
  String get paramBailout => 'Порог выхода';

  @override
  String get paramPower => 'Степень';

  @override
  String get paramColorScheme => 'Цветовая схема';

  @override
  String get paramFractalType => 'Тип фрактала';

  @override
  String get paramJuliaCReal => 'Julia: C (действ. часть)';

  @override
  String get paramJuliaCImag => 'Julia: C (мним. часть)';

  @override
  String get paramPhoenixCReal => 'Phoenix: C (действ. часть)';

  @override
  String get paramPhoenixCImag => 'Phoenix: C (мним. часть)';

  @override
  String get paramPhoenixP => 'Phoenix: P (память)';

  @override
  String get paramOpacity => 'Непрозрачность';

  @override
  String get paramLockOverlay => 'Закрепить слой';

  @override
  String get paramTransparentBg => 'Прозрачный фон';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'Скульптура';

  @override
  String get colorFire => 'Огонь';

  @override
  String get colorOcean => 'Океан';

  @override
  String get colorPsychedelic => 'Психоделика';

  @override
  String get colorGrayscale => 'Оттенки серого';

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
  String get tooltipOpenControls => 'Управление';

  @override
  String get tooltipOpenPresets => 'Наборы параметров';

  @override
  String get tooltipExport => 'Экспорт';

  @override
  String get viewerActionsMenu => 'Действия при просмотре';

  @override
  String get tooltipWallpaper => 'Сделать обоями';

  @override
  String get tooltipResetViewWithParams =>
      'Сбросить вид. Удерживайте для сброса параметров';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'Больше итераций. Удерживайте, чтобы уменьшить число итераций';

  @override
  String get tooltipColorSchemeWithPalette =>
      'Цветовая схема. Удерживайте для выбора палитры';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'Случайные параметры. Удерживайте, чтобы открыть управление';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'Случайная палитра. Удерживайте, чтобы настроить палитру';

  @override
  String get tooltipQuickSaveWithOptions =>
      'Сохранить изображение. Удерживайте для выбора способа сохранения и отправки';

  @override
  String get tooltipKaleidoscopeOn => 'Калейдоскоп включён';

  @override
  String get tooltipKaleidoscopeOff => 'Калейдоскоп выключен';

  @override
  String get tooltipCameraLooper => 'Цикл камеры';

  @override
  String get tooltipPlayLooper => 'Запустить цикл камеры';

  @override
  String get tooltipPauseLooper => 'Приостановить цикл камеры';

  @override
  String get tooltipFourierOn => 'Режим Fourier включён';

  @override
  String get tooltipFourierOff => 'Режим Fourier выключен';

  @override
  String get fourierOptionsDescription =>
      'Просмотр текущего фрактала в пространственной и частотной областях.';

  @override
  String get fourierSettingsTitle => 'Режим Fourier';

  @override
  String get fourierDisplay => 'Отображение';

  @override
  String get fourierSplit => 'Рядом';

  @override
  String get fourierSpectrum => 'Спектр';

  @override
  String get fourierResolution => 'Разрешение';

  @override
  String get fourierResolutionAuto => 'Авто';

  @override
  String get fourierWindowHann => 'Применить окно Hann к изображению';

  @override
  String get fourierRemoveDc => 'Убрать средний уровень (DC)';

  @override
  String get fourierOpenLab =>
      'Открыть лабораторию фрактальной неопределённости';

  @override
  String get fourierSpatialUnitsNote =>
      'Пространственные частоты измеряются в циклах на область просмотра, а не в герцах.';

  @override
  String get fourierFiniteDisclaimer =>
      'Конечный численный эксперимент, а не математическое доказательство.';

  @override
  String get fourierRequiresApp =>
      'Для анализа Fourier нужно установить приложение.';

  @override
  String get fourierUnavailable => 'Не удалось запустить анализ Fourier.';

  @override
  String get fourierUpdatingSpectrum => 'Обновление спектра…';

  @override
  String get fourierFrameUnavailable => 'Спектр этого кадра недоступен';

  @override
  String get fourierFrameUnavailableRetained =>
      'Спектр текущего кадра недоступен. Показан последний доступный результат.';

  @override
  String get fourierSpectrumSemantic => 'Спектр Fourier';

  @override
  String get fourierLowPower => 'мощность низких частот';

  @override
  String get fourierMidPower => 'мощность средних частот';

  @override
  String get fourierHighPower => 'мощность высоких частот';

  @override
  String get fourierDominantVariation => 'Основная ось энергии спектра Fourier';

  @override
  String get fourierNoStrongDirectionalAxis =>
      'Явно выраженной оси не обнаружено';

  @override
  String get fourierOrientationHorizontal => 'горизонтальная';

  @override
  String get fourierOrientationVertical => 'вертикальная';

  @override
  String get fourierOrientationDiagonal => 'диагональная';

  @override
  String get fourierDegrees => 'градусы';

  @override
  String get fourierAt => 'под углом';

  @override
  String get fourierPercent => 'проценты';

  @override
  String get fourierEntropy => 'спектральная энтропия';

  @override
  String get fourierFlatness => 'спектральная плоскостность';

  @override
  String get fourierAnisotropy => 'анизотропия';

  @override
  String get fourierFlux => 'спектральный поток';

  @override
  String get fourierViewportAnalysis =>
      'Конечный численный анализ базового поля в текущей области просмотра.';

  @override
  String get fourierBaseFieldNote =>
      'Для анализа воспроизводится фактическое базовое поле текущего рендерера. Слои жидкости, трансформации, праздничных эффектов и интерфейса не учитываются.';

  @override
  String get compareDivider => 'Разделитель сравнения';

  @override
  String get fourierSpatialPane =>
      'Изображение базового поля в пространственной области';

  @override
  String get fourierSpectrumPane => 'Отсчёты модуля преобразования Fourier';

  @override
  String get uncertaintyLabTitle => 'Лаборатория фрактальной неопределённости';

  @override
  String get uncertaintyLabIntro =>
      'Оцените, насколько сильно конечный сигнал может оставаться сосредоточенным одновременно в выбранной пространственной маске и маске Fourier. Координаты спектра — частоты конечной сетки, а не частоты звука в герцах.';

  @override
  String get uncertaintyExperiment => 'Эксперимент';

  @override
  String get uncertaintyProductDust =>
      'Пыль из произведения множеств с удалёнными средними третями';

  @override
  String get uncertaintySierpinski => 'Ковёр Sierpiński';

  @override
  String get uncertaintyOrthogonalLines => 'Пара перпендикулярных прямых';

  @override
  String get uncertaintyLineObstruction =>
      'Известное препятствие: перпендикулярные прямые';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'Одной лишь пористости по шарам недостаточно, чтобы исключить прямые коридоры в частотной области. Многомерная теорема Cohen предполагает пористость по шарам в физическом пространстве и по прямым в частотном пространстве на всех рассматриваемых масштабах.';

  @override
  String get uncertaintyRecursionDepth => 'Глубина рекурсии';

  @override
  String get uncertaintyBaseGrid => 'Троичная сетка';

  @override
  String get uncertaintySpatialMask => 'Пространственная маска X';

  @override
  String get uncertaintyFourierMask => 'Маска Fourier Y';

  @override
  String get uncertaintyOccupiedCells => 'занято ячеек';

  @override
  String get uncertaintyTotalCells => 'всего ячеек';

  @override
  String get uncertaintyEstimating => 'Оценка…';

  @override
  String get uncertaintyRun => 'Запустить конечный эксперимент';

  @override
  String get uncertaintyUnavailable => 'Эксперимент недоступен';

  @override
  String get uncertaintyEstimatedNorm =>
      'Оценка нормы ограниченного преобразования Fourier';

  @override
  String get uncertaintyRetainedEnergy =>
      'Оценка максимума сохранённой энергии';

  @override
  String get uncertaintyWorstLeakage => 'Оценка минимальной утечки';

  @override
  String get uncertaintyHilbertSchmidt => 'Оценка Hilbert–Schmidt';

  @override
  String get uncertaintyConvergenceResidual => 'Невязка сходимости';

  @override
  String get uncertaintyAfterIterations => 'после итераций';

  @override
  String get uncertaintyConverged => 'есть сходимость';

  @override
  String get uncertaintyNotConverged => 'сходимость не достигнута';

  @override
  String get uncertaintyFiniteEstimate =>
      'Эмпирическая оценка на конечной сетке.';

  @override
  String get shareToSocialTargets => 'Поделиться в X / Reddit';

  @override
  String get tooltipShareImage => 'Поделиться изображением';

  @override
  String get wallpaperTitle => 'Обои';

  @override
  String get wallpaperAndroidNote =>
      'Изображение будет экспортировано в исходном разрешении экрана и установлено как обои.';

  @override
  String get wallpaperIosNote =>
      'В iOS приложения не могут устанавливать обои напрямую. Мы сохраним изображение в «Фото», откуда вы сможете установить его как обои.';

  @override
  String get wallpaperTarget => 'Экран';

  @override
  String get wallpaperTargetHome => 'Домашний';

  @override
  String get wallpaperTargetLock => 'Блокировки';

  @override
  String get wallpaperTargetBoth => 'Оба';

  @override
  String get wallpaperPresets => 'Наборы параметров';

  @override
  String get wallpaperPresetPlain => 'Без изменений';

  @override
  String get wallpaperPresetHome => 'Для домашнего экрана';

  @override
  String get wallpaperPresetLock => 'Для экрана блокировки';

  @override
  String get wallpaperSaveCopy => 'Сохранить копию';

  @override
  String get wallpaperSaveCopySubtitle => 'Копия также сохранится в галерее.';

  @override
  String get wallpaperApply => 'Применить';

  @override
  String get wallpaperApplied => 'Обои готовы';

  @override
  String get wallpaperSavedToPhotos => 'Сохранено в «Фото»';

  @override
  String get wallpaperFailed => 'Не удалось установить обои';

  @override
  String get wallpaperAppliedCopyFailed =>
      'Обои готовы, но сохранить копию не удалось';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'Копия сохранена только в папке приложения.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'Не удалось установить обои: $error';
  }

  @override
  String get presetDefault => 'По умолчанию';

  @override
  String get presetClassic => 'Классика';

  @override
  String get presetSoftGlow => 'Мягкое свечение';

  @override
  String get presetPsychedelic => 'Психоделика';

  @override
  String get presetDeepBloom => 'Глубокое сияние';

  @override
  String get tooltipExpand => 'Развернуть';

  @override
  String get tooltipCollapse => 'Свернуть';

  @override
  String get tooltipPreviousParameter => 'Предыдущий параметр';

  @override
  String get tooltipNextParameter => 'Следующий параметр';

  @override
  String get errorOverlayNotReady => 'Слой не готов';

  @override
  String get errorCameraNotReady => 'Камера не готова';

  @override
  String get shaderLoadFailed => 'Не удалось загрузить шейдер';

  @override
  String get contextMenuResetView => 'Сбросить вид';

  @override
  String get contextMenuOpenControls => 'Открыть управление';

  @override
  String get contextMenuOpenPresets => 'Открыть наборы';

  @override
  String get contextMenuRandomize => 'Случайные значения';

  @override
  String get contextMenuExport => 'Экспорт';

  @override
  String get gestureDoubleTapReset => 'Вид сброшен';

  @override
  String get exportActionSaveImage => 'Сохранить изображение';

  @override
  String get exportActionSaveAndShare => 'Сохранить и поделиться';

  @override
  String get exportSaveLocationHint =>
      'Сохранение в Pictures/FractalForge без запроса доступа к хранилищу.';

  @override
  String exportSaveFolderHint(String path) {
    return 'Папка сохранения: $path';
  }

  @override
  String get exportChooseFolderHint =>
      'При сохранении выберите или подтвердите папку.';

  @override
  String get exportFormatFallbackPng => 'Замена на PNG';

  @override
  String get exportSavedShareFailed =>
      'Изображение сохранено. Меню отправки не открылось. Попробуйте поделиться изображением из «Фото».';

  @override
  String get accessibilityTitle => 'Специальные возможности';

  @override
  String get accessibilityHighContrast => 'Высокая контрастность';

  @override
  String get accessibilityHighContrastHint =>
      'Яркие цвета с максимальным контрастом';

  @override
  String get accessibilityReducedMotion => 'Меньше движения';

  @override
  String get accessibilityReducedMotionHint =>
      'Свести анимацию и переходы к минимуму';

  @override
  String get accessibilityLargeTargets => 'Крупные области нажатия';

  @override
  String get accessibilityLargeTargetsHint =>
      'Увеличить интерактивные элементы';

  @override
  String get accessibilityZoomButtons => 'Кнопки масштаба';

  @override
  String get accessibilityZoomButtonsHint =>
      'Показывать кнопки приближения и отдаления при просмотре фрактала';

  @override
  String get accessibilityZoomSizeComparison => 'Сравнение размеров';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'Сравнивать видимую область в 2D со знакомыми предметами, приняв исходную ширину за один метр.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'Кратность увеличения — примерно десять в степени $exponent.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'одному метру',
      'tenCentimetres': 'десяти сантиметрам на линейке',
      'centimetre': 'одному сантиметру на линейке',
      'millimetre': 'расстоянию между миллиметровыми делениями линейки',
      'hair': 'толщине человеческого волоса',
      'redBloodCell': 'диаметру эритроцита',
      'bacterium': 'ширине бактерии',
      'influenzaVirus': 'размеру вируса гриппа',
      'antibody': 'размеру антитела',
      'glucoseMolecule': 'размеру молекулы глюкозы',
      'hydrogenAtom': 'диаметру атома водорода',
      'tenthOfAtom': 'одной десятой диаметра атома водорода',
      'other': 'одной сотой диаметра атома водорода',
    });
    return 'Если принять исходную ширину за 1 метр, то ширина видимой области сейчас примерно равна $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive => 'Включено чтение с экрана';

  @override
  String get accessibilitySystemReducedMotion =>
      'В системе включено ограничение движения';

  @override
  String get accessibilitySystemHighContrast =>
      'В системе включена высокая контрастность';

  @override
  String get soundEffectsTitle => 'Звуковые эффекты';

  @override
  String get soundEffectsEnabled => 'Звуки интерфейса';

  @override
  String get soundEffectsEnabledHint =>
      'Тихие звуки при нажатии кнопок и переходах';

  @override
  String get soundEffectsVolume => 'Громкость';

  @override
  String get semanticFractalViewer =>
      'Интерактивный просмотр фрактала. Сводите или разводите пальцы для изменения масштаба. Перетаскивайте для перемещения.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'Фрактал «$name», $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'Фрактал «$name», $dimension, раздел «Начните здесь»';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'Ползунок «$label». Текущее значение: $value. Минимум: $min, максимум: $max';
  }

  @override
  String get semanticNavExplore =>
      'Вкладка «Обзор». Просмотр каталога фракталов.';

  @override
  String get semanticBackButton => 'Вернуться на предыдущий экран';

  @override
  String get semanticCloseButton => 'Закрыть это окно';

  @override
  String get semanticSearchField => 'Поиск фракталов по названию';

  @override
  String get semanticExportButton =>
      'Экспортировать текущий фрактал как изображение';

  @override
  String get semanticControlsButton =>
      'Открыть управление параметрами фрактала';

  @override
  String get semanticPresetsButton => 'Открыть сохранённые наборы';

  @override
  String get semanticRandomizeButton =>
      'Случайно выбрать все параметры фрактала';

  @override
  String get semanticResetViewButton => 'Вернуть вид в исходное положение';

  @override
  String get semanticResetParamsButton =>
      'Вернуть исходные значения всех параметров';

  @override
  String semanticZoomLevel(Object percent) {
    return 'Масштаб в процентах: $percent';
  }

  @override
  String get semanticLoadingShaders =>
      'Загружаются шейдеры фрактала. Подождите.';

  @override
  String semanticExportProgress(Object percent) {
    return 'Экспорт изображения. Выполнено в процентах: $percent';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'Фрактал «$name» загружен';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'Применён набор «$name»';
  }

  @override
  String get announceExportComplete => 'Экспорт завершён';

  @override
  String get announceViewReset => 'Восстановлен исходный вид';

  @override
  String get announceParamsRandomized => 'Выбраны случайные параметры';

  @override
  String get semanticSplashScreen => 'Заставка Fractal Forge';

  @override
  String get splashTagline => 'Исследуйте бесконечные математические узоры';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'Знакомство с приложением, шаг $step из $total';
  }

  @override
  String get tooltipExitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get announceEnteredFullscreen => 'Полноэкранный режим включён';

  @override
  String get announceExitedFullscreen => 'Полноэкранный режим выключен';

  @override
  String get shareViewLinkTitle => 'Поделиться ссылкой на вид';

  @override
  String get shareViewLinkDescription =>
      'Отправьте интерактивный вид, который другие смогут открыть и исследовать. Чтобы поделиться изображением, выберите «Экспорт».';

  @override
  String get shareViewLinkCopy => 'Копировать ссылку';

  @override
  String get shareViewLinkShare => 'Поделиться ссылкой';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'Не удалось выполнить действие «$action»: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'Предпросмотр недоступен';

  @override
  String get shareFullLinkShow => 'Показать ссылку целиком';

  @override
  String get shareFullLinkHide => 'Скрыть полную ссылку';

  @override
  String get shareTitle => 'Поделиться фракталом';

  @override
  String shareSubtitle(Object fractalName) {
    return 'Посмотрите на мой фрактал «$fractalName»!';
  }

  @override
  String get tooltipShare => 'Поделиться';

  @override
  String get shareExportTitle => 'Отправка и экспорт';

  @override
  String get shareLinkAction => 'Копировать ссылку на вид';

  @override
  String get actionCopy => 'Копировать';

  @override
  String get actionShare => 'Поделиться';

  @override
  String get linkCopied => 'Ссылка скопирована в буфер обмена';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'Посмотрите на фрактал «$fractalName»! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'Фрактал «$fractalName» — Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'Экспорт видео';

  @override
  String get videoPresetQuickGif => 'Быстрый GIF';

  @override
  String get videoPresetSocial => 'Соцсети';

  @override
  String get videoPresetHighQuality => 'Высокое качество';

  @override
  String get videoPresetLoop => 'Зацикленный GIF';

  @override
  String get videoTabAnimation => 'Анимация';

  @override
  String get videoTabQuality => 'Качество';

  @override
  String get videoTabAdvanced => 'Дополнительно';

  @override
  String get videoAnimationType => 'Тип анимации';

  @override
  String get videoDuration => 'Длительность';

  @override
  String get videoFrames => 'кадр.';

  @override
  String get videoZoomFactor => 'Кратность увеличения';

  @override
  String get videoEasing => 'Плавность';

  @override
  String get videoParameterSweep => 'Изменение параметра';

  @override
  String get videoSelectParameter => 'Выберите параметр';

  @override
  String get videoSweepStart => 'Начальное значение';

  @override
  String get videoSweepEnd => 'Конечное значение';

  @override
  String get videoPingPong => 'Туда и обратно';

  @override
  String get videoPingPongHint => 'Плавно вернуться к начальному значению';

  @override
  String get videoFormat => 'Формат';

  @override
  String get videoResolution => 'Разрешение';

  @override
  String get videoFrameRate => 'Частота кадров';

  @override
  String get videoQualityPreset => 'Качество';

  @override
  String get videoLoop => 'Зациклить';

  @override
  String get videoLoopHint => 'Непрерывно повторять анимацию';

  @override
  String get videoWatermark => 'Добавить водяной знак';

  @override
  String get videoWatermarkHint => 'Добавить подпись «Flutter Fractals»';

  @override
  String get videoEstimatedOutput => 'Ожидаемый результат';

  @override
  String get videoTotalFrames => 'Всего кадров';

  @override
  String get videoEstimatedSize => 'Примерный размер файла';

  @override
  String get videoExportNow => 'Экспорт видео';

  @override
  String get videoExporting => 'Экспорт видео…';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'Отрисовка кадра $current из $total';
  }

  @override
  String get videoExportComplete => 'Видео экспортировано';

  @override
  String videoExportFailed(String error) {
    return 'Ошибка экспорта видео: $error';
  }

  @override
  String get tooltipExportVideo => 'Экспорт видео';

  @override
  String get tooltipOpenHistory => 'История';

  @override
  String get autoPilotAlignmentLabel =>
      'Автопилот на паузе. Совместите центр увеличения с перекрестием.';

  @override
  String get autoExploreTitle => 'Автообзор';

  @override
  String get autoExploreSubtitle => 'Автоматический поиск интересных участков';

  @override
  String get autoExplorePausedUserCorrection =>
      'Автопилот на паузе, пока вы настраиваете вид.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'В 2D автообзор смещает вид к участкам с деталями. В 3D меняется только масштаб.';

  @override
  String get autoExploreMiniCopyTitle => 'Погружение к мини-копии';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'Не удалось построить путь к мини-копии. Уменьшите масштаб и повторите попытку или отключите погружения к мини-копиям.';

  @override
  String get autoExploreContinueTitle => 'Перейти к следующему фракталу';

  @override
  String get autoExploreContinueSubtitle =>
      'После каждого погружения исследовать случайный фрактал.';

  @override
  String get autoExploreTourLength => 'Длина тура';

  @override
  String get autoExploreEndlessTour => 'Без конца';

  @override
  String get autoExploreTourFinished => 'Тур завершён';

  @override
  String get autoExploreContinueTour => 'Продолжить';

  @override
  String get actionResume => 'Возобновить';

  @override
  String get tooltipStartExplore => 'Запустить автообзор';

  @override
  String get tooltipPauseExplore => 'Приостановить автообзор';

  @override
  String get statusIdle => 'Всё готово к обзору';

  @override
  String get statusPaused => 'На паузе';

  @override
  String get statusExploring => 'Идёт обзор…';

  @override
  String get speedLabel => 'Скорость';

  @override
  String get speedSlow => 'Медленно';

  @override
  String get speedFast => 'Быстро';

  @override
  String get actionPlay => 'Пуск';

  @override
  String get actionPause => 'Пауза';

  @override
  String get actionStop => 'Стоп';

  @override
  String get historyTitle => 'История';

  @override
  String historyPosition(Object current, Object total) {
    return '$current из $total';
  }

  @override
  String get historyGoBack => 'Назад';

  @override
  String get historyGoForward => 'Вперёд';

  @override
  String get historyTabHistory => 'История';

  @override
  String get historyTabFavorites => 'Избранное';

  @override
  String get historyEmptyTitle => 'История пока пуста';

  @override
  String get historyEmptySubtitle =>
      'Откройте фракталы, чтобы они появились в истории';

  @override
  String get favoritesEmptyTitle => 'В избранном пока пусто';

  @override
  String get favoritesEmptySubtitle =>
      'Сохраняйте понравившиеся виды для быстрого доступа';

  @override
  String get saveFavoriteTitle => 'Сохранить в избранном';

  @override
  String get favoritePlaceholder => 'Введите название вида';

  @override
  String get buttonCancel => 'Отмена';

  @override
  String get buttonSave => 'Сохранить';

  @override
  String get renameFavoriteTitle => 'Переименовать в избранном';

  @override
  String get deleteFavoriteTitle => 'Удалить из избранного';

  @override
  String deleteFavoriteMessage(Object name) {
    return 'Удалить «$name»? Это действие нельзя отменить.';
  }

  @override
  String get buttonDelete => 'Удалить';

  @override
  String get alreadyFavorite => 'Уже сохранено';

  @override
  String get saveAsFavorite => 'В избранное';

  @override
  String get disable3dMessage =>
      'На этом устройстве 3D-фракталы отключены.\n(Загрузка шейдера Mandelbulb зависает.)';

  @override
  String get deepZoomCpuFallback =>
      'Глубокое увеличение — нажмите для точного расчёта на CPU';

  @override
  String get rendererAuto => 'Рендерер: авто';

  @override
  String get rendererCpu => 'Рендерер: только CPU';

  @override
  String get rendererGpu => 'Рендерер: только GPU (отладка)';

  @override
  String get tooltipGpuDebug => 'Отчёт об отладке GPU';

  @override
  String get tooltipRandomFractal => 'Случайный фрактал';

  @override
  String get deletePresetTitle => 'Удалить набор';

  @override
  String deletePresetMessage(Object name) {
    return 'Удалить «$name»? Это действие нельзя отменить.';
  }

  @override
  String get presetDeleted => 'Набор удалён';

  @override
  String get presetDeleteFailed => 'Не удалось удалить набор';

  @override
  String get renamePresetTitle => 'Переименовать набор';

  @override
  String get renamePresetHint => 'Новое название набора';

  @override
  String get presetRenamed => 'Набор переименован';

  @override
  String get presetRenameFailed => 'Не удалось переименовать набор';

  @override
  String get tooltipDeletePreset => 'Удалить набор';

  @override
  String get tooltipRenamePreset => 'Переименовать набор';

  @override
  String get quickActionSaveLocation => 'Сохранить позицию';

  @override
  String get quickActionOpenPresets => 'Открыть наборы';

  @override
  String get quickActionRandomFractal => 'Случайный фрактал';

  @override
  String get quickActionBackInHistory => 'Назад по истории просмотров';

  @override
  String get quickActionForwardInHistory => 'Вперёд по истории просмотров';

  @override
  String get quickActionRendererMode => 'Режим отрисовки';

  @override
  String get quickActionViewLogs => 'Открыть журнал';

  @override
  String get quickActionGpuDebugReport => 'Отчёт об отладке GPU';

  @override
  String get debugReportOpenShaderLab => 'Открыть лабораторию шейдеров';

  @override
  String get debugReportCopyJson => 'Копировать JSON';

  @override
  String get rendererBackendTitle => 'Способ отрисовки';

  @override
  String get rendererBackendSubtitle =>
      'Выберите, как отрисовывать фракталы. Рекомендуем «Авто».';

  @override
  String get rendererBackendAuto => 'Авто';

  @override
  String get rendererBackendAutoSubtitle =>
      'Использовать исправный GPU, при необходимости переходить на CPU.';

  @override
  String get rendererBackendCpuOnly => 'Только CPU (стабильно)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'Всегда использовать стабильную отрисовку на CPU.';

  @override
  String get rendererBackendGpuOnly => 'Только GPU (отладка)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'Всегда пробовать отрисовку на GPU. На некоторых устройствах изображение может быть чёрным или искажённым.';

  @override
  String get cpuFallbackTryGpu => 'Попробовать GPU';

  @override
  String get cpuFallbackReport => 'Отчёт';

  @override
  String get cpuFallbackBannerMessage =>
      'Включена отрисовка на CPU: изображение с GPU выглядело чёрным.';

  @override
  String get looperTitle => 'Цикл камеры';

  @override
  String get looperKeyframeLoop => 'Цикл A/B';

  @override
  String get looperSeamlessZoom => 'Бесшовное увеличение';

  @override
  String get looperSuggestMiniCopy => 'Взять мини-копию за B';

  @override
  String get looperMiniCopyUnavailable =>
      'Не удалось найти мини-копию при большем увеличении. Задайте B вручную или уменьшите масштаб для A.';

  @override
  String get looperSeamlessDeeperB =>
      'Ещё увеличьте масштаб и снова задайте B.';

  @override
  String get looperSeamlessUnsupported =>
      'Для бесшовного увеличения нужен вид 2D на шейдерах. Для этого вида используйте цикл A/B.';

  @override
  String get looperCrossfade => 'Плавный переход на стыке';

  @override
  String get looperCloseMatch => 'Почти полное совпадение';

  @override
  String get looperPartialMatch => 'Частичное совпадение';

  @override
  String get looperPoorMatch => 'Слабое совпадение';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. Средняя разница в оттенках серого: $differenceString из 255.';
  }

  @override
  String get looperSimilarityPending => 'Проверка совпадения…';

  @override
  String get looperSimilarityUnavailable => 'Оценка совпадения недоступна.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · Бесконечный повтор';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'Для такого увеличения нужен рендерер CPU. Задайте меньший масштаб в ключевых кадрах или используйте цикл A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle =>
      'Сохраните ключевые кадры с положением камеры и параметрами. Просмотрите цикл или экспортируйте его в GIF. До 15 с.';

  @override
  String get looperSetStartHint => 'Выберите начальный вид и задайте A.';

  @override
  String get looperSetEndHint => 'Перейдите к следующему виду и задайте B.';

  @override
  String get looperIdenticalKeyframes =>
      'Все ключевые кадры одинаковы. Сдвиньте вид или измените параметр и снова задайте B.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово $count ключевого кадра',
      many: 'Готово $count ключевых кадров',
      few: 'Готовы $count ключевых кадра',
      one: 'Готов $count ключевой кадр',
    );
    return '$_temp0. Просмотрите цикл или экспортируйте его.';
  }

  @override
  String get looperSetA => 'Задать A';

  @override
  String get looperSetB => 'Задать B';

  @override
  String looperRandomizePoint(Object label) {
    return 'Случайная точка $label';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'Точка камеры $label выбрана случайно. Предпросмотр остановлен.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Точка камеры $label не изменена: она недоступна, недопустима или достигла предела.';
  }

  @override
  String get looperAddRandomPoint => 'Добавить случайную точку';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Пока активны настройки траектории, случайный выбор точек камеры недоступен.';

  @override
  String looperUpdatePoint(Object label) {
    return 'Обновить $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'Добавить $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'Удалить ключевой кадр $label';
  }

  @override
  String get looperDuration => 'Длительность';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds с из 15 с';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds с';
  }

  @override
  String get looperPreview => 'Предпросмотр';

  @override
  String get looperStop => 'Стоп';

  @override
  String get looperExportGif => 'Экспорт GIF';

  @override
  String get looperShareLoopTooLarge => 'Цикл слишком велик для ссылки.';

  @override
  String get looperExportSuccess => 'Цикл экспортирован в GIF';

  @override
  String looperExportFailed(String error) {
    return 'Ошибка экспорта цикла в GIF: $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'Цикл сохранён в GIF. Меню отправки не открылось. Отправьте файл вручную.';

  @override
  String get shaderErrorTryAgain => 'Повторить';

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
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return 'Экспорт журнала ($_temp0)';
  }

  @override
  String get logCopyText => 'Копировать текст';

  @override
  String get logShareText => 'Поделиться текстом';

  @override
  String get logShareJson => 'Поделиться JSON';

  @override
  String get logCopied => 'Журнал скопирован в буфер обмена';

  @override
  String logShareFailed(String error) {
    return 'Не удалось поделиться: $error';
  }

  @override
  String get logFilterTooltip => 'Фильтр по уровню';

  @override
  String get logFilterAll => 'Все';

  @override
  String get logFilterDebug => 'Отладка+';

  @override
  String get logFilterInfo => 'Сведения+';

  @override
  String get logFilterWarn => 'Предупреждения+';

  @override
  String get logFilterError => 'Ошибки';

  @override
  String get logNoEntries => 'Журнал пуст';

  @override
  String get logTooltipExport => 'Экспорт';

  @override
  String get logTooltipClear => 'Очистить';

  @override
  String get exportSimpleModeHint =>
      'Простой режим: выберите готовые настройки и нажмите «Сохранить изображение» или «Сохранить и поделиться».';

  @override
  String get exportCustomizeModeHint =>
      'Включена настройка. Доступны все параметры экспорта.';

  @override
  String get exportButtonSimple => 'Простой';

  @override
  String get exportButtonCustomize => 'Настроить';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy =>
      'Завершите текущее действие и снова откройте ссылку.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'Предыдущая отрисовка не завершилась, поэтому ссылка не открылась.';

  @override
  String get homeOpenLinkAnyway => 'Всё равно открыть ссылку';

  @override
  String homeUnknownFractalType(Object type) {
    return 'Неизвестный тип фрактала: $type';
  }

  @override
  String get homeFractalCountBadge => '1113 фракталов';

  @override
  String get catalogAllFractals => 'Все фракталы';

  @override
  String get catalogCategoriesScrollForward => 'Другие категории';

  @override
  String get catalogCategoriesScrollBack => 'Предыдущие категории';

  @override
  String get catalogFilterAll => 'Все';

  @override
  String get catalogFilterSortOrder => 'Порядок сортировки';

  @override
  String get catalogSortByCategory => 'По категориям';

  @override
  String get catalogSortAlphabetical => 'По алфавиту А–Я';

  @override
  String get catalogSortAlphabeticalShort => 'А–Я';

  @override
  String get catalogSwitchToList => 'Показать списком';

  @override
  String get catalogSwitchToMiniatures => 'Показать миниатюры';

  @override
  String get catalogSwitchToGrid => 'Показать сеткой';

  @override
  String get catalogListView => 'Список';

  @override
  String get catalogGridView => 'Сетка';

  @override
  String get catalogFeatured => 'ПОДБОРКА';

  @override
  String get catalogFilterCategories => 'Категории';

  @override
  String get catalogResults => 'Результаты';

  @override
  String get catalogCategories => 'Категории';

  @override
  String get actionClearFilters => 'Сбросить фильтры';

  @override
  String get historyCurrentLocation => 'ЗДЕСЬ';

  @override
  String get historySaveAsFavorite => 'В избранное';

  @override
  String get historyUnnamed => 'Без названия';

  @override
  String get historyRename => 'Переименовать';

  @override
  String get historyDelete => 'Удалить';

  @override
  String get navBack => 'Назад';

  @override
  String get navDockZoomOutTooltip => 'Отдалить';

  @override
  String get navDockZoomInTooltip => 'Приблизить';

  @override
  String get viewerSecondaryActionHint =>
      'Удерживайте или нажмите Shift+Enter для дополнительного действия.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'Удерживайте для дополнительного действия.';

  @override
  String get viewerRandomizeShape => 'Случайная форма';

  @override
  String get viewerRandomizeColors => 'Случайные цвета';

  @override
  String get viewerRandomizeHint =>
      'Нажмите для случайного выбора. Удерживайте для правки.';

  @override
  String get viewerDismissRandomHint => 'Скрыть совет';

  @override
  String get tooltipFullscreen => 'Во весь экран';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'Диапазон регулировки: от $min до $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фрактала',
      many: '$count фракталов',
      few: '$count фрактала',
      one: '$count фрактал',
    );
    return 'Раздел «$name», $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фрактала',
      many: '$count фракталов',
      few: '$count фрактала',
      one: '$count фрактал',
    );
    return 'Фильтр «$label», $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'Раздел управления «$title»';
  }

  @override
  String get tooltipReportFractal => 'Сообщить о проблеме с фракталом';

  @override
  String get randomOptionsTitle => 'Случайный выбор';

  @override
  String get randomOptionsSubtitle =>
      'Меняйте фракталы, параметры или цвета случайным образом. Выберите категории.';

  @override
  String get randomCategoriesTitle => 'Категории для случайного выбора';

  @override
  String get randomCategoriesSubtitle =>
      'Укажите, из каких категорий выбирать случайный фрактал.';

  @override
  String get randomCategoriesAll => 'Все категории';

  @override
  String get randomCategoriesRequired => 'Оставьте хотя бы одну категорию.';

  @override
  String get randomOptionsCatalogDescription =>
      'Перейти к другому фракталу из каталога.';

  @override
  String get randomOptionsParamsDescription =>
      'Случайно изменить параметры текущего фрактала.';

  @override
  String get randomOptionsColors => 'Случайные цвета';

  @override
  String get randomOptionsColorsDescription =>
      'Выбрать другую палитру для текущего фрактала.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'Сохраните изображение, поделитесь им или подгоните под экран устройства.';

  @override
  String get exportOptionsSubtitle =>
      'Сохраните текущее изображение или поделитесь им.';

  @override
  String get exportOptionsExportDescription =>
      'Выберите разрешение и настройки прозрачности фона.';

  @override
  String get exportOptionsLinkDescription =>
      'Скопируйте ссылку, по которой откроется именно этот вид.';

  @override
  String get exportOptionsImageDescription =>
      'Создайте изображение и отправьте его в установленные приложения.';

  @override
  String get exportOptionsWallpaperDescription =>
      'Установите этот вид как обои домашнего экрана или экрана блокировки.';

  @override
  String get kaleidoscopeOptionsTitle => 'Секторы калейдоскопа';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'Выберите порядок симметрии и способ отражения для этого вида.';

  @override
  String get kaleidoscopeWedgeCount => 'Число секторов';

  @override
  String get kaleidoscopeMirrorWedges => 'Отражать секторы';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'Зеркально отразить каждый сектор для более чёткой радиальной симметрии.';

  @override
  String get hudPalette => 'Палитра';

  @override
  String get hudKaleidoscope => 'Калейдоскоп';

  @override
  String get hudRotation => 'Поворот';

  @override
  String get hudResetViewLabel => 'Сбросить вид';

  @override
  String get hudResetParamsLabel => 'Сбросить параметры';

  @override
  String get hudRandomizeTooltip => 'Случайные параметры';

  @override
  String get hudSemanticKaleidoscopeSectors => 'Секторы калейдоскопа';

  @override
  String get hudSemanticKaleidoscopeRotation => 'Поворот калейдоскопа';

  @override
  String get paletteChoicesUnavailable =>
      'Для этого фрактала нет палитр на выбор.';

  @override
  String get paletteOffset => 'Смещение';

  @override
  String get settingsAccessibilitySubtitle =>
      'Высокая контрастность, меньше движения, крупные области нажатия';

  @override
  String get settingsControlsSubtitle =>
      'Настройка жестов и инструментов просмотра';

  @override
  String get controlsDragSensitivity => 'Чувствительность к перетаскиванию';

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
  String get controlsDoubleTapZoom => 'Увеличение двойным касанием';

  @override
  String get controlsViewerToolbar => 'Панель просмотра';

  @override
  String get controlsRestoreToolbar => 'Восстановить панель инструментов';

  @override
  String get controlsRestoreToolbarConfirm =>
      'Показать все шесть инструментов в исходном порядке?';

  @override
  String controlsMoveToolUp(String tool) {
    return 'Переместить «$tool» вверх';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'Переместить «$tool» вниз';
  }

  @override
  String get settingsPaletteSubtitle => 'Настройка цветовых палитр';

  @override
  String get settingsFormulaLab => 'Лаборатория формул';

  @override
  String get settingsFormulaLabSubtitle =>
      'Создание и просмотр своих формул FRM';

  @override
  String get settingsDebugMode => 'Режим отладки';

  @override
  String get settingsDebugModeSubtitle =>
      'Показывать при просмотре кнопку «Сообщить о проблеме с фракталом»';

  @override
  String get ambientSound => 'Фоновый звук';

  @override
  String get ambientSoundVolume => 'Громкость фонового звука';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'Громкость фонового звука: $percent%';
  }

  @override
  String get ambientSoundUnavailable =>
      'Фоновый звук недоступен. Включите его снова для повторной попытки.';

  @override
  String get settingsExplorationReminder => 'Напоминание о времени просмотра';

  @override
  String get settingsExplorationReminderInterval => 'Интервал напоминаний';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минуту',
    );
    return 'Вы исследуете фракталы уже $_temp0.';
  }

  @override
  String get settingsAbout => 'О приложении';

  @override
  String settingsVersion(Object version) {
    return 'Версия $version';
  }

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsThemeDarkDescription =>
      'Космическая фиолетовая тема на тёмно-сером фоне';

  @override
  String get settingsThemeOled => 'Чёрная OLED';

  @override
  String get settingsThemeOledDescription =>
      'Чистый чёрный фон для экранов OLED';

  @override
  String get settingsThemeHighContrast => 'Высокая контрастность';

  @override
  String get settingsThemeHighContrastDescription =>
      'Максимальный контраст для удобства восприятия';

  @override
  String get exportResolutionScreen => 'Экран';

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
  String get exportResolutionInstagramStory => 'История Instagram (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'Свой размер';

  @override
  String get settingsColorTheme => 'Цветовая тема';

  @override
  String get settingsColorThemeSubtitle =>
      'Выберите контрастность и оформление фона.';

  @override
  String get settingsAboutBlurb =>
      'Исследуйте 1113 готовых фракталов с ускорением на GPU, глубоким увеличением и отрисовкой в реальном времени.';

  @override
  String get settingsSourceCode => 'Исходный код';

  @override
  String get settingsSourceCodeSubtitle => 'Открыть Fractal Forge на GitHub';

  @override
  String get settingsSourceCodeOpenFailed => 'Не удалось открыть исходный код.';

  @override
  String get settingsLicencesAndCredits => 'Лицензии и авторы';

  @override
  String get settingsLicencesLoadFailed =>
      'Не удалось загрузить лицензии и сведения об авторах. Повторите попытку.';

  @override
  String get frmFormulaFieldLabel => 'Формула FRM';

  @override
  String get frmRender => 'Построить';

  @override
  String get frmTapRenderToPreview => 'Для просмотра нажмите «Построить»';

  @override
  String get frmSyntaxHelp =>
      'Поддерживаются операции + - * / ^, функции (sqr, conj, exp, sin, …), литералы (re, im) и переменные pixel / z / c. По умолчанию выход при |z|² > 4. Чтобы задать своё условие, добавьте строку вида cabs2(z) <= 4.';

  @override
  String get debugReportTitle => 'Отчёт об отладке GPU';

  @override
  String debugReportSavedReport(Object path) {
    return 'Отчёт сохранён: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'Снимок экрана сохранён: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'Данные отладки GPU в формате JSON скопированы в буфер обмена. Вставьте их в Telegram.';

  @override
  String fractalReportSaved(Object path) {
    return 'Отчёт сохранён: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'Ошибка создания отчёта: $error';
  }

  @override
  String get reportDialogTitle => 'Сообщить о проблеме отрисовки';

  @override
  String get reportDialogSymptoms => 'Отметьте все замеченные проблемы';

  @override
  String get reportDialogSymptomsHint =>
      'Текущий вид, параметры и метки будут сохранены.';

  @override
  String get reportDialogNotes => 'Примечания';

  @override
  String get reportDialogNotesHint =>
      'Дополнительные сведения для исправления (необязательно)';

  @override
  String get reportDialogCopyHint =>
      'Выберите метки, добавьте примечания и скопируйте отчёт для ИИ-помощника по программированию. Ничего не отправляется автоматически.';

  @override
  String get reportDialogPreview => 'Предпросмотр отчёта';

  @override
  String get reportDialogCopiedText => 'Отчёт скопирован';

  @override
  String get reportDialogAiInstructions =>
      'Исследуйте и исправьте или улучшите этот фрактал в Flutter Fractal Forge с учётом выбранных меток и примечаний ниже. Воспроизведите проблему по ссылке, используя сохранённые параметры и вид. Статус рендерера указывает на выбранный способ отрисовки, а не на измеренную производительность. Найдите причину, внесите точечное изменение и проверьте его подходящими тестами и проверками отрисовки.';

  @override
  String get reportDialogPublish => 'Опубликовать на GitHub';

  @override
  String get reportDialogPublishHint =>
      'Отчёт будет отправлен в Pi Bolt. Задача на GitHub будет общедоступной, включая заметки и настройки вида.';

  @override
  String get reportPublishing =>
      'Отчёт сохранён на устройстве. Публикация на GitHub…';

  @override
  String get reportPublicationUnconfirmed =>
      'Публикация на GitHub не подтверждена. Отчёт сохранён локально.';

  @override
  String get reportDialogSave => 'Сохранить отчёт';

  @override
  String get reportDialogCopyJsonTitle => 'Копировать отчёт в JSON';

  @override
  String get reportDialogCopiedJson => 'Отчёт в JSON скопирован';

  @override
  String get reportGroupRendering => 'Изображение и скорость';

  @override
  String get reportGroupNavigation => 'Движение и масштаб';

  @override
  String get reportGroupControls => 'Управление и настройки';

  @override
  String get reportGroupCatalog => 'Каталог, экспорт и ссылки';

  @override
  String get reportTagFreezes => 'Приложение зависает';

  @override
  String get reportTagCrashes => 'Приложение само закрывается';

  @override
  String get reportTagFlicker => 'Изображение мерцает';

  @override
  String get reportTagArtifacts => 'Лишние линии или блоки';

  @override
  String get reportTagColors => 'Цвета выглядят неверно';

  @override
  String get reportTagRotationReversed => 'Вращение в обратную сторону';

  @override
  String get reportTagPanReversed => 'Сдвиг в обратную сторону';

  @override
  String get reportTagZoomDrift => 'При увеличении смещается центр';

  @override
  String get reportTagUnresponsive => 'Элементы управления не реагируют';

  @override
  String get reportTagOverlap => 'Кнопки перекрывают друг друга';

  @override
  String get reportTagExportMismatch =>
      'Результат экспорта отличается от предпросмотра';

  @override
  String get reportTagLinkMismatch => 'Ссылка открывает другой вид';

  @override
  String get reportTagLowPerformance => 'Низкая производительность';

  @override
  String get reportTagWeakDeepZoom => 'Проблемы при сильном увеличении';

  @override
  String get reportTagNeedsDeepZoomImplementation =>
      'Нужно реализовать глубокое увеличение';

  @override
  String get reportTagLowDetail => 'Мало деталей';

  @override
  String get reportTagNoImage => 'Нет изображения';

  @override
  String get reportTagBadInitialView => 'Неудачный начальный вид';

  @override
  String get reportTagBadDefaultParams => 'Неудачные исходные параметры';

  @override
  String get reportTagNeedsMoreControlParams => 'Нужно больше настроек';

  @override
  String get reportTagRandomizeBreaks => 'Сбой при случайном выборе';

  @override
  String get reportTagRemoveCandidate => 'Кандидат на удаление';

  @override
  String get reportTagBadThumbnail => 'Неудачная миниатюра';

  @override
  String get reportTagWrongFractal => 'Не тот фрактал';

  @override
  String get reportTagMissingShader => 'Нет шейдера';

  @override
  String get reportTagOther => 'Другое';

  @override
  String get moduleZetaCriticalStrip =>
      'Критическая полоса дзета-функции Riemann';

  @override
  String get zetaContours => 'Цветовые контуры';

  @override
  String get zetaPhaseOnly => 'Только фаза';

  @override
  String get zetaPhaseAndModulus => 'Фаза и полосы модуля';

  @override
  String get zetaGpuOnly =>
      'Для этого графика дзета-функции нужен его шейдер. Включите отрисовку на GPU. Замены на CPU нет.';

  @override
  String get zetaGuides => 'Направляющие полосы и окна';

  @override
  String get moduleRecamanArcs => 'Последовательность Recamán';

  @override
  String get moduleSacksSpiral => 'Спираль Sacks';

  @override
  String get sacksMarks => 'Метки';

  @override
  String get sacksPrimes => 'Простые числа';

  @override
  String get sacksPrimesAndSquares => 'Простые числа и квадраты';

  @override
  String get moduleUlamSpiral => 'Спираль Ulam';

  @override
  String get ulamStartValue => 'Значение в центре';

  @override
  String get ulamPattern => 'Узор';

  @override
  String get ulamPrimes => 'Простые числа';

  @override
  String get ulamRandom => 'Случайные точки с плотностью простых чисел';

  @override
  String get recamanTerms => 'Члены последовательности';

  @override
  String get recamanLineWidth => 'Толщина линии (пикс.)';

  @override
  String get recamanLayout => 'Расположение дуг';

  @override
  String get recamanAlternating => 'Поочерёдно';

  @override
  String get recamanAllAbove => 'Все сверху';

  @override
  String get modulePerronTree => 'Дерево Besicovitch — Perron (конечное)';

  @override
  String get perronDepth => 'Глубина построения';

  @override
  String get perronOverlap => 'Масштаб сердцевины';

  @override
  String get perronAngle => 'Поворот (градусы)';

  @override
  String get perronGlow => 'Сила свечения';

  @override
  String get perronStyle => 'Стиль отрисовки';

  @override
  String get perronGeometric => 'Геометрический';

  @override
  String get perronLuminous => 'Светящийся';

  @override
  String get perronHue => 'Цветовой тон';

  @override
  String get perronGpuOnly =>
      'Для визуализации конечного дерева Perron нужен шейдерный рендерер. Отрисовка на CPU недоступна. Другое изображение вместо него не показывается.';

  @override
  String get recursiveSineSphereName =>
      'Сфера с рекурсивной синусоидальной деформацией';

  @override
  String get recursiveSineSphereDepth => 'Глубина деформации';

  @override
  String get recursiveSineSphereStrength => 'Сила деформации';

  @override
  String get recursiveSineSphereRadius => 'Радиус сферы';

  @override
  String get recursiveSineSpherePhase => 'Фаза (радианы)';

  @override
  String get recursiveSineSphereRaySteps => 'Лимит шагов вдоль луча';

  @override
  String get recursiveSineSphereAnimate => 'Анимировать фазу';

  @override
  String get viewerFormulaDetails => 'Подробнее о формуле';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. Показать формулу и ограничения.';
  }

  @override
  String get viewerUndo => 'Отменить';

  @override
  String get viewerRedo => 'Повторить';

  @override
  String get viewerPlayCompact => 'Пуск';

  @override
  String get viewerEditCompact => 'Правка';

  @override
  String get viewerEditHint =>
      'Нажмите «Правка» для случайного выбора. Удерживайте для доступа к управлению.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get viewerEditHintOn => 'Вкл.';

  @override
  String get viewerEditHintOff => 'Выкл.';

  @override
  String get viewerColorCompact => 'Цвет';

  @override
  String get viewerMixCompact => 'Смесь';

  @override
  String get viewerSaveCompact => 'Сохранить';

  @override
  String get viewerEditTools => 'Изменить фрактал';

  @override
  String get viewerChooseColors =>
      'Выбрать цвета. Удерживайте для случайного выбора';

  @override
  String get viewerToolsCompact => 'Ещё';

  @override
  String get viewerMoreTools => 'Другие инструменты';

  @override
  String get viewerToolOptions => 'Параметры';

  @override
  String get viewerCopyLinkAction => 'Копировать ссылку';

  @override
  String get viewerActionSectionSaveShare => 'Сохранить и поделиться';

  @override
  String get viewerActionSectionExploreAnimate => 'Обзор и анимация';

  @override
  String get viewerActionSectionVisualEffects => 'Визуальные эффекты';

  @override
  String get viewerActionSectionViewReport => 'Вид и отчёт';

  @override
  String get viewerActionSettingsPalette => 'Настройки палитры';

  @override
  String get viewerActionSettingsExplore => 'Настройки обзора';

  @override
  String get viewerActionSettingsKaleidoscope => 'Настройки калейдоскопа';

  @override
  String get viewerActionSettingsFourier => 'Настройки Fourier';

  @override
  String get viewerActionSettingsText => 'Изменить текст на изображении';

  @override
  String get viewerActionSettingsCyclePalette => 'Следующая палитра';

  @override
  String get viewerActionSettingsExploreCompact => 'Настроить обзор';

  @override
  String get viewerActionSettingsPaletteCompact => 'Изменить палитру';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'Следующая палитра';

  @override
  String get viewerActionSettingsFourierCompact => 'Настроить Fourier';

  @override
  String get viewerActionSettingsTextCompact => 'Изменить текст';

  @override
  String get viewerActionSettingsTextCompactTitle => 'Текст';

  @override
  String get viewerActionSettingsReportCompact => 'Отчёт';

  @override
  String get viewerActionSettingsRandomCompact => 'Случайный выбор';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'Радуга';

  @override
  String paletteReliefName(String base, int number) {
    return '$base: рельеф $number';
  }

  @override
  String get paletteHueRed => 'Красный';

  @override
  String get paletteHueOrange => 'Оранжевый';

  @override
  String get paletteHueYellow => 'Жёлтый';

  @override
  String get paletteHueLime => 'Лаймовый';

  @override
  String get paletteHueGreen => 'Зелёный';

  @override
  String get paletteHueTeal => 'Бирюзовый';

  @override
  String get paletteHueCyan => 'Голубой';

  @override
  String get paletteHueBlue => 'Синий';

  @override
  String get paletteHueViolet => 'Фиолетовый';

  @override
  String get paletteHueMagenta => 'Пурпурный';

  @override
  String get paletteHuePink => 'Розовый';

  @override
  String get paletteCyclic => 'Циклическая';

  @override
  String get paletteNonCyclic => 'Нециклическая';

  @override
  String get palettePreviewUnavailable => 'Предпросмотр палитры недоступен';

  @override
  String get mathMilnorLimits =>
      'Вольная интерпретация, а не экзотическая сфера. Отсутствие выхода за N шагов не доказывает ограниченность. Исследуется лишь орбита 0, а не всё множество связности';

  @override
  String get mathTriangleUnion => 'Объединение сдвинутых треугольников';

  @override
  String get mathPerronLimits =>
      'Конечное приближение, а не множество нулевой площади или непрерывное движение иглы';

  @override
  String get mathImplicitSurface => 'Неявно заданная поверхность в 3D';

  @override
  String get mathLevelSetIntersection =>
      'Консервативная оценка пересечения с множеством уровня';

  @override
  String get mathSineSphereLimits =>
      'Конечная сфера с синусоидальной деформацией, а не функция знакового расстояния (SDF) или бесконечный фрактал';

  @override
  String get mathDomainWarping =>
      'По мотивам метода деформации области Íñigo Quílez';

  @override
  String get mathNumberWalls => 'Числовые стены';

  @override
  String get mathFiniteField => 'Конечное поле';

  @override
  String get mathDiscreteField => 'Дискретное поле';

  @override
  String get mathToeplitzDeterminants => 'Точные определители матриц Toeplitz';

  @override
  String get mathWallSimilarity =>
      'Самоподобие зависит от последовательности и модуля';

  @override
  String get mathWallVariants =>
      'Варианты одной числовой стены для разных последовательностей';

  @override
  String get mathComplexDynamics => 'Комплексная динамика';

  @override
  String get mathRootFinding => 'Поиск корней';

  @override
  String get mathGeometricConstructions =>
      'Системы итерируемых функций (IFS) и геометрические построения';

  @override
  String get mathMapsAndFlows => 'Отображения, потоки и аттракторы';

  @override
  String get mathTilings => 'Замощения, подстановки и L-системы';

  @override
  String get mathAutomata => 'Клеточные автоматы и рост';

  @override
  String get mathScientificFields => 'Поля, спектры и научная визуализация';

  @override
  String get mathArtisticSystems => 'Процедурные и художественные системы';

  @override
  String get mathUnclassified => 'Без категории';

  @override
  String get mathReviewedRecurrence =>
      'Рекуррентное соотношение сверено с источником';

  @override
  String get mathNamedConfiguration => 'Именованная конфигурация';

  @override
  String get mathUnverifiedIdentity => 'Соответствие не проверено';

  @override
  String get mathFormulaNotReviewed => 'Формула не проверена';

  @override
  String get mathInspiredTiling => 'Визуализация по мотивам замощения';

  @override
  String get mathInspiredPacking => 'Построение по мотивам упаковки';

  @override
  String get mathParameters => 'Конфигурация параметров';

  @override
  String get mathExponentFamily => 'Представитель семейства степеней';

  @override
  String get mathColoringVariant => 'Вариант раскраски';

  @override
  String get mathMeasurementVariant => 'Вариант раскраски или измерения';

  @override
  String get mathRelatedMethod => 'Родственный метод';

  @override
  String get mathDifferentRecurrence => 'Другое рекуррентное соотношение';

  @override
  String get mathParameterPlane => 'Плоскость параметров';

  @override
  String get mathDynamicalPlane => 'Динамическая плоскость';

  @override
  String get mathRootBasins => 'Бассейны притяжения корней';

  @override
  String get mathEscapeView => 'Выход и ограниченность';

  @override
  String get mathSlice2d => 'Срез 2D';

  @override
  String get mathVolume3d => 'Объём 3D';

  @override
  String get mathComplex => 'Комплексные числа';

  @override
  String get mathReal => 'Действительные числа';

  @override
  String get mathQuaternion => 'Кватернионы';

  @override
  String get mathBicomplex => 'Бикомплексные числа';

  @override
  String get mathUnverified => 'Не проверено';

  @override
  String get mathDiscrete => 'Дискретное пространство';

  @override
  String get mathView2d => 'Вид в 2D';

  @override
  String get mathView3d => 'Вид в 3D';

  @override
  String get mathReviewedConfiguration =>
      'Рекуррентное соотношение сверено с источником; именованная начальная конфигурация';

  @override
  String get mathNumericalRegularization =>
      'Рекуррентное соотношение сверено с источником; возможна численная регуляризация';

  @override
  String get mathConvergenceCaution =>
      'Правило обновления сверено с источником; цвет не доказывает сходимость';

  @override
  String get mathUnboundUpdate =>
      'Фактическое правило обновления не проверено: значение параметра релаксации не передаётся в шейдер';

  @override
  String get mathTilingLimits =>
      'По мотивам замощения; точность замощения подстановкой не проверена';

  @override
  String get mathPackingLimits =>
      'По мотивам упаковки; каноническое касание не проверено';

  @override
  String get mathInspiredRule => 'Процедурная визуализация по мотивам правила';

  @override
  String get mathRuleView => 'Вид процедурного правила';

  @override
  String get mathRuleVisualization => 'Процедурная визуализация правила';

  @override
  String get mathNearestRoot => 'Раскраска бассейнов по ближайшему корню';

  @override
  String get mathInitialConditions =>
      'Выход или ограниченность при заданных начальных условиях, а не плотность орбит';

  @override
  String get mathTimeSlice =>
      'Меняющийся со временем двумерный срез четырёхмерного состояния';

  @override
  String get mathEscapeTime => 'Время до выхода';

  @override
  String get mathOrbitTrap => 'Раскраска по ловушке орбиты';

  @override
  String get mathHouseholder => 'Поправка Householder';

  @override
  String get mathNoRelationship => 'Подтверждённой связи нет';

  @override
  String get mathJuliaParameters => 'Параметры квадратичного множества Julia';

  @override
  String get mathExponentLimits =>
      'Представитель семейства степеней, не обязательно многочлен';

  @override
  String get mathPhoenixMemory =>
      'Другое рекуррентное соотношение: член с памятью, а не раскраска Julia';

  @override
  String get mathMandelbrotColoring =>
      'Вариант раскраски или измерения для квадратичного множества Mandelbrot';

  @override
  String get mathConjugatePower =>
      'Другое рекуррентное соотношение: сопряжение перед возведением в степень';

  @override
  String get mathAbsolutePower =>
      'Другое рекуррентное соотношение: модули компонент берутся до возведения в степень';

  @override
  String get mathProceduralRule =>
      'Настройка правила; процедурная визуализация, а не проверенная эволюция клеточного автомата';

  @override
  String get mathRootMethods =>
      'Родственные методы поиска корней, а не разные названия одного метода';

  @override
  String get mathAperiodicTilings =>
      'Родственные апериодические замощения, а не разные названия одного замощения';

  @override
  String get mathInversiveConstructions =>
      'Родственные инверсивные построения разной размерности; срез или проекция не проверены';

  @override
  String get mathAlgebraDimension =>
      'Размерность исходной алгебры отличается от размерности изображения';

  @override
  String get mathDifferentAlgebra =>
      'Родственный метод в другой алгебре, а не другое название комплексного варианта';

  @override
  String get mathUnverifiedFormula =>
      'Формула не проверена: математическая корректность этого рендерера не оценивалась';

  @override
  String get mathPerformance => 'Фракталы для выступлений';

  @override
  String get mathProjectionXZ =>
      'Проекция конечной трёхмерной орбиты на плоскость x-z';

  @override
  String get mathProjectionOblique =>
      'Проекция конечной трёхмерной орбиты на наклонную плоскость с ортонормированным базисом';

  @override
  String get mathFixedStep => 'Траектория RK4 с постоянным шагом';

  @override
  String get mathTrajectoryLimits =>
      'Конечное численное приближение (сохраняются начальная точка, размер шага, число отброшенных шагов и отсчётов). В старых видах сохранён прежний портрет начальных условий';

  @override
  String get mathNumberTheory => 'Теория чисел';

  @override
  String get mathDomainColoring => 'Раскраска области';

  @override
  String get mathBorwein =>
      'Эта-ряд с ускорением Borwein и функциональным уравнением';

  @override
  String get mathZetaLimits =>
      'Численный расчёт ζ при −10 ≤ Re(s) ≤ 10 и |Im(s)| ≤ 50. Цвета сходятся в нулях. Тривиальные нули находятся в отрицательных чётных целых точках действительной оси. Показанные нетривиальные нули на прямой Re(s) = ½ иллюстрируют гипотезу Riemann, но не доказывают её.';

  @override
  String get mathSquareGrid => 'Квадратная сетка';

  @override
  String get mathAntWalk => 'Точное многоцветное блуждание муравья';

  @override
  String get mathAntLimits => 'Конечное блуждание на ограниченной сетке';

  @override
  String get mathAntRules => 'Варианты правила поворота одного муравья';

  @override
  String get mathIntegers => 'Целые числа';

  @override
  String get mathSquareSpiral => 'Квадратная спираль целых чисел';

  @override
  String get mathUlam => 'Спираль простых чисел Ulam';

  @override
  String get mathUlamLimits =>
      'Распределение простых чисел на конечной квадратной спирали, а не самоподобный фрактал';

  @override
  String get mathArchimedeanSpiral => 'Архимедова спираль целых чисел';

  @override
  String get mathSacks => 'Числовая спираль Sacks';

  @override
  String get mathSacksLimits =>
      'Распределение простых чисел на конечной спирали, а не самоподобный фрактал';

  @override
  String get mathNumberLine => 'Полуокружности на числовой прямой';

  @override
  String get mathRecaman => 'Дуговая диаграмма OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'Конечная диаграмма целочисленной последовательности, а не самоподобный фрактал';

  @override
  String mathStartingName(String name) {
    return 'Начальная конфигурация: $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation; только конечная орбита 0';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, с отражением при Re(s) < ½. Цветовой тон показывает arg ζ(s), дополнительные полосы — log|ζ(s)|. Яркая линия отмечает Re(s) = ½, тусклые — Re(s) = 0 и 1.';
  }

  @override
  String get mathLatticeLimits =>
      '256 узлов на кольце, до 160 поколений. Каждый узел использует обоих соседей из предыдущей строки.';

  @override
  String mathAntRule(String turn) {
    return 'Повернуть по правилу $turn, задать цвет (k + 1) mod длина правила, затем перейти на одну клетку';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation; в центре k = 1, далее вправо, вверх, влево и вниз по расширяющимся квадратным кольцам. В кольцах 0–500 простота точно определяется пробным делением.';
  }

  @override
  String get mathSacksRule =>
      'Число n на радиусе √n под углом 2π√n; квадраты лежат на положительной полуоси x';

  @override
  String get mathRecamanRule =>
      'a(0) = 0; a(n) = a(n−1) − n, если результат положителен и ещё не встречался, иначе a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations; конечное приближение RK4 из точки $seed, dt=$step, отброшено шагов: $burnIn, отсчётов: $samples; проекция: $projection; в старых сохранённых видах остаётся портрет начальных условий';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation; действительная степень с выбором ветви (atan); $initial; минимальный радиус 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation; вариант рационального отображения, а не обратные итерации; $initial; минимальный радиус 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation; многочлен целой степени; $initial; минимальный радиус 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation; квадратичный Tricorn';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation; представитель степенного семейства';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation; представитель степенного семейства; действительная степень с выбором ветви';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation; режим ловушки орбиты $mode меняет измерение или раскраску, но не рекуррентное соотношение';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation; трансцендентные компоненты ограничены значениями +/-20; защищённые логарифмирование и деление';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation; входные компоненты ограничены значениями +/-12; защищённые логарифмирование и деление';
  }

  @override
  String mathLifeRule(String rule) {
    return 'По типу «Жизни» $rule; процедурная визуализация правила, а не проверенная эволюция клеточного автомата';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation; деление с регуляризацией; цвет не доказывает сходимость';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'Фактическая формула не проверена: шейдер $equation; значение параметра релаксации не передаётся';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation; деление с регуляризацией';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; В радианах. От (0.1, 0) пропускаем 50 шагов. Цвет пикселя показывает расстояние до ближайшей из оставшихся точек орбиты, а не число посещений.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations; начальное состояние = 4*pixel; выход и ограниченность';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation; кватернион; $initial';
  }

  @override
  String get mathStartingConfiguration => 'Начальная конфигурация';

  @override
  String get mathCurrentRule => 'Текущее правило или формула';

  @override
  String get mathFibonacciStatus =>
      'Начальный двумерный срез C² не инвариантен. Тёмный цвет: за N шагов выхода не было, но ограниченность не доказана. Сравнения чисел с плавающей точкой не служат доказательством.';

  @override
  String get moduleUniformSpanningTree =>
      'Равномерное случайное остовное дерево';

  @override
  String get treeDescription =>
      'Блуждания со стиранием петель по алгоритму Wilson на конечной квадратной сетке. Граничные вершины связаны только с соседями в сетке. Нажмите на вершину, чтобы увидеть путь к корню. Сбросьте блуждание, чтобы повторить его по шагам.';

  @override
  String get treeSide => 'Сторона сетки';

  @override
  String get treeRoot => 'Корень';

  @override
  String get treeTopLeft => 'Слева вверху';

  @override
  String get treeTopRight => 'Справа вверху';

  @override
  String get treeBottomLeft => 'Слева внизу';

  @override
  String get treeBottomRight => 'Справа внизу';

  @override
  String get treeCenter => 'Центр';

  @override
  String get treeSeed => 'Начальное число';

  @override
  String get treeBudget => 'Лимит блуждания (шаги)';

  @override
  String get treeReset => 'Сбросить блуждание';

  @override
  String get treeFinish => 'Завершить блуждание';

  @override
  String get treeStep => 'Шаг';

  @override
  String treeStatus(int vertex, int root) {
    return 'Вершина $vertex · Корень $root';
  }

  @override
  String treeWalking(int step) {
    return 'Шаг блуждания $step';
  }

  @override
  String get treeCapped =>
      'Достигнут предел шагов. Увеличьте лимит блуждания или измените начальное число.';

  @override
  String get moduleSleTrace => 'След Schramm–Loewner (SLE)';

  @override
  String get sleDescription =>
      'Проследите за конечным приближением хордальной SLE в верхней полуплоскости. Разрез движется под действием броуновского процесса с заданным начальным числом и дисперсией κt. Теоретическая размерность относится к предельной кривой.';

  @override
  String get sleKappa => 'Коэффициент диффузии κ';

  @override
  String get sleSteps => 'Шаги';

  @override
  String get sleMillis => 'Шаг по времени (× 0.001)';

  @override
  String get sleSeed => 'Начальное число';

  @override
  String get sleReseed => 'Новое начальное число';

  @override
  String sleSettings(int seed, int steps) {
    return 'Начальное число: $seed · шагов: $steps';
  }

  @override
  String sleTheory(String dimension) {
    return 'Теоретическая размерность 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'Случайные кластеры FK';

  @override
  String get fkDescription =>
      'Цвет объединяет связанные узлы. Самая длинная петля на границе раздела выделена золотым. При связывании граничные узлы соединяются через внешнюю рамку. При q = 1 связи открываются независимо с вероятностью p. При большем q за 12 проходов обновления связей система может не достичь равновесия.';

  @override
  String get fkSize => 'Узлов на сторону';

  @override
  String get fkP => 'Параметр связи p';

  @override
  String get fkQ => 'Вес кластера q';

  @override
  String get fkSeed => 'Начальное число';

  @override
  String get fkWired => 'Связать граничные узлы';

  @override
  String get fkFreeLabel => 'Свободные';

  @override
  String get fkWiredLabel => 'Связанные';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'кластера',
      many: 'кластеров',
      few: 'кластера',
      one: 'кластер',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => 'Самоподобная мера';

  @override
  String get measureDescription =>
      'Сравните, как взвешенные отображения fᵢ(x) = rᵢx + tᵢ распределяют массу. Отрезки показывают границы интервалов, полоса — конечную гистограмму. Формула использует вероятности различных композиций отображений и даёт оценку даже при перекрытиях.';

  @override
  String measureRate(int index) {
    return 'Коэффициент $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return 'Сдвиг $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return 'Вес $index';
  }

  @override
  String measureDimension(String value) {
    return 'Приближённая размерность · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => 'Совпадающие отображения объединены';

  @override
  String get measureRebuild => 'Перестроить';

  @override
  String get modulePoissonVoronoiCrossing => 'Пересечение Poisson–Voronoi';

  @override
  String get vorDescription =>
      'Увеличьте p, чтобы занять больше ячеек, не меняя их меток. Цвет объединяет ячейки с общими рёбрами. Пересечение выделено золотым. Это конечное приближение процесса Poisson использует до 180 точек внутри квадрата и не учитывает внешние точки.';

  @override
  String get vorProbability => 'Вероятность заполнения p';

  @override
  String get vorSeed => 'Начальное число';

  @override
  String get vorBudget => 'Предел поиска (ячейки)';

  @override
  String get vorFound => 'Пересечение найдено';

  @override
  String get vorAbsent => 'В этом конечном окне пересечения нет';

  @override
  String get vorCapped => 'Поиск остановлен: исчерпан лимит вычислений';

  @override
  String get mathProjectionCamera => 'Вращаемая 3D-орбита';

  @override
  String get moduleLorenz3D => 'Аттрактор Lorenz (3D)';

  @override
  String get moduleRossler3D => 'Аттрактор Rössler (3D)';

  @override
  String get moduleHenonRecurrence => 'Возвраты Эно';

  @override
  String get henonRecurrenceRate => 'Доля возвратов';

  @override
  String get mathHenonRecurrence =>
      'Сравните 256 точек после 100 шагов от начала координат. Светлая ячейка отмечает два посещения, расстояние между которыми не превышает порог.';

  @override
  String get moduleDoubleDimer => 'Петли двойной димерной модели';

  @override
  String get dimerDescription =>
      'Сравните два независимых совершенных паросочетания на конечной квадратной сетке. Общие рёбра показаны один раз серым цветом. Остальные петли окрашены по глубине вложенности. Эта конечная модель не описывает масштабный предел в полуплоскости.';

  @override
  String get dimerLayer => 'Слой';

  @override
  String get dimerGrid => 'Размер сетки';

  @override
  String get dimerSeed => 'Начальное число';

  @override
  String get dimerBudget => 'Предел подсчёта (состояния)';

  @override
  String get dimerOverlay => 'Наложение';

  @override
  String get dimerA => 'Паросочетание A';

  @override
  String get dimerB => 'Паросочетание B';

  @override
  String get dimerLoops => 'Только петли';

  @override
  String get dimerCapped =>
      'Нет выборки: достигнут предел подсчёта. Увеличьте лимит или уменьшите сетку.';

  @override
  String get moduleEpicycles => 'Эпициклы';

  @override
  String get epicyclesPath => 'Траектория';

  @override
  String get epicyclesStar => 'Звезда';

  @override
  String get epicyclesSquare => 'Квадрат';

  @override
  String get epicyclesKoch => 'Снежинка Koch';

  @override
  String get epicyclesHilbert => 'Петля Hilbert';

  @override
  String get epicyclesCustom => 'Своя траектория';

  @override
  String get epicyclesTerms => 'Члены ряда';

  @override
  String get epicyclesSpeed => 'Скорость';

  @override
  String get epicyclesShowCircles => 'Показать окружности';

  @override
  String get epicyclesShowTrace => 'Показать след';

  @override
  String get epicyclesWave => 'Окружность и волна';

  @override
  String get epicyclesDrawing => 'Рисование окружностями';

  @override
  String get epicyclesDraw => 'Рисовать';

  @override
  String get epicyclesTime => 'Время';

  @override
  String get epicyclesReadyToDraw =>
      'Проведите на графике одну линию. Когда вы её отпустите, она замкнётся.';

  @override
  String get epicyclesShortStroke =>
      'Проведите более длинную линию (не менее 8 точек). Прежняя траектория сохранена.';

  @override
  String get epicyclesEmptyStroke =>
      'Проведите линию по графику. Прежняя траектория сохранена.';

  @override
  String get epicyclesUnavailable =>
      'Не удалось загрузить эпициклы. Откройте модуль заново.';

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
      other: '$count окружности',
      many: '$count окружностей',
      few: '$count окружности',
      one: '$count окружность',
    );
    return 'Эпициклы: $path, $_temp0, погрешность $errorString% от размера траектории.';
  }

  @override
  String get epicyclesWaveValue =>
      'Окружность и волна: высота вращающейся точки описывает синусоиду.';

  @override
  String get param4DSlice => 'Срез 4D';

  @override
  String get moduleTesseract => 'Тессеракт';

  @override
  String get tesseractView => 'Вид в 4D';

  @override
  String get tesseractWireframe => 'Каркас тессеракта';

  @override
  String get tesseractHypersphere => 'Срез гиперсферы';

  @override
  String get tesseractSlicePosition => 'Положение среза (w)';

  @override
  String tesseractAngle(String plane) {
    return 'Поворот в плоскости $plane';
  }

  @override
  String get tesseractProjectionDistance => 'Расстояние проекции (w)';

  @override
  String tesseractAxis(String axis) {
    return 'Ось $axis';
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

    return 'Срез при w = $wString пуст. Чтобы увидеть срез, задайте w между −1 и 1.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Срез при w = $wString: точка.';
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

    return 'Срез при w = $wString: шар радиуса $radiusString.';
  }

  @override
  String get tesseractLoading => 'Загрузка геометрии 4D…';

  @override
  String get tesseractUnavailable =>
      'Не удалось загрузить геометрию 4D. Перезапустите приложение или обновите страницу.';

  @override
  String get coastlineMeasure => 'Измерить';

  @override
  String get coastlineTitle => 'Линейка береговой линии';

  @override
  String get coastlineShape => 'Эталонная фигура';

  @override
  String get coastlineSnowflake => 'Снежинка Koch';

  @override
  String get coastlineOpenCurve => 'Незамкнутая кривая Koch';

  @override
  String get coastlineReference =>
      'Шаги циркулем по эталонной кривой. За единицу длины принята одна сторона исходной фигуры.';

  @override
  String get coastlineRuler => 'Длина линейки';

  @override
  String coastlineRulerValue(String ruler) {
    return 'Длина линейки: $ruler';
  }

  @override
  String get coastlineLength => 'Измеренная длина';

  @override
  String coastlineLengthValue(String length) {
    return 'Измеренная длина: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'Оценка размерности: $estimate. Известное значение: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'Глубина: $depth · Длины линейки: от $small до $large';
  }

  @override
  String get coastlineChart =>
      'Аппроксимация в двойном логарифмическом масштабе · Размерность = 1 − угловой коэффициент';

  @override
  String get coastlineLogRuler => 'ln(длина линейки)';

  @override
  String get coastlineLogLength => 'ln(измеренная длина)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'Длина линейки: $ruler; измеренная длина: $length.';
  }

  @override
  String get coastlineLoading => 'Измерение эталонной кривой…';

  @override
  String get coastlineUnavailable =>
      'Не удалось загрузить измерение. Закройте окно и снова нажмите «Измерить». Если проблема останется, перезапустите приложение.';

  @override
  String get startupLoading => 'Загрузка…';

  @override
  String get startupFailed => 'Ошибка запуска';

  @override
  String get startupRecovery =>
      'Не удалось загрузить приложение. Повторите попытку или запустите с флагом SAFE_MODE=1 для диагностики.';

  @override
  String get safeModeBanner =>
      'БЕЗОПАСНЫЙ РЕЖИМ: шейдеры отключены для диагностики сбоев устройства.';

  @override
  String get catalogListPreviewApproximate => 'Примерный вид';

  @override
  String get gaussianQuaternionSlice => 'Срез кватернионов';

  @override
  String gaussianStepValue(int limit) {
    return 'Максимальный квадрат длины шага: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'Начальное число генератора: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'Время: $percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'Цветовая схема $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'Плавный переход на стыке · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'Набор настроек экспорта «$name», $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'Выбран набор настроек экспорта «$name», $details';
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
      'Интерфейс экспорта видео пока предварительный. Нажмите «Экспорт», чтобы запустить его с настройками по умолчанию.';

  @override
  String shareFractalCaption(String name) {
    return '«$name» в Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog => 'Журнал диагностики Flutter Fractal Forge';

  @override
  String get failureRetry => 'Повторите попытку.';

  @override
  String get failureStorage =>
      'Проверьте свободное место и права на запись, затем повторите попытку.';

  @override
  String get failureDirectory =>
      'Не удалось открыть папку назначения. Проверьте права доступа и повторите попытку.';

  @override
  String get failureUnsupported =>
      'Эта операция недоступна на данной платформе.';

  @override
  String get failureSize =>
      'Выберите меньший размер изображения и повторите попытку.';

  @override
  String get failureBusy =>
      'Дождитесь завершения текущего экспорта и повторите попытку.';

  @override
  String get batchRestoreFailed =>
      'Не удалось восстановить исходный вид. Откройте фрактал заново.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'Экспорт $index/$total: $name';
  }

  @override
  String get batchBuildingSheet => 'Создание листа миниатюр…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'Отменено после $count из $total';
  }

  @override
  String batchExportLocation(String path) {
    return 'Сохранено в: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'Лист миниатюр: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'Не удалось установить обои: $error Копия сохранена только в папке приложения.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'Ошибка синтаксиса FRM в позиции $position. Сверьтесь с примером ниже.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'Неизвестная переменная: $name';
  }

  @override
  String get frmEvaluationFailed =>
      'Не удалось вычислить формулу. Проверьте переменные и операции.';

  @override
  String get cpuFallbackTitle => 'Включён стабильный рендерер';

  @override
  String get trajectoryRenderFailed =>
      'Не удалось отрисовать траекторию. Сбросьте вид или выберите другой фрактал.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'Проверка CPU пройдена: доля нечёрных пикселей — $ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'Предупреждение при проверке CPU: доля нечёрных пикселей — $ratio';
  }

  @override
  String get cpuRenderFailed =>
      'Сбой отрисовки на CPU. Попробуйте другой фрактал.';

  @override
  String get cpuHighResolution => 'Высокое разрешение ✦';

  @override
  String get rendererHighPrecision => 'Высокая точность (CPU)';

  @override
  String get rendererFiniteTrajectory => 'Конечная траектория RK4';

  @override
  String get rendererPrecisionPending => 'Ожидание точного расчёта';

  @override
  String get rendererDeepPreview =>
      'Предпросмотр на GPU при сильном увеличении';

  @override
  String get rendererCpuPrecision => 'Точность CPU';

  @override
  String get fourierSpatialView => 'Пространственное представление';

  @override
  String get fourierMagnitude => 'Модуль преобразования Fourier';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees градуса',
      many: '$degrees градусов',
      few: '$degrees градуса',
      one: '$degrees градус',
    );
    return 'Основная ось энергии спектра Fourier: $orientation, угол — $_temp0';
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
    return 'Спектр Fourier. Мощность по диапазонам в процентах: низкие частоты — $low, средние — $mid, высокие — $high. $axis. Спектральная энтропия — $entropy, спектральная плоскостность — $flatness, анизотропия — $anisotropy, спектральный поток — $flux. Конечный численный анализ базового поля в текущей области просмотра.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'Спектр текущего кадра недоступен. Показан последний доступный результат. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'Глубина рекурсии: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'Троичная сетка: $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: 'занято $occupied ячейки',
      many: 'занято $occupied ячеек',
      few: 'заняты $occupied ячейки',
      one: 'занята $occupied ячейка',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'всего $total ячейки',
      many: 'всего $total ячеек',
      few: 'всего $total ячейки',
      one: 'всего $total ячейка',
    );
    return '$name, $_temp0, $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'Оценка нормы ограниченного преобразования Fourier: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'Оценка максимума сохранённой энергии: $value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'Оценка минимальной утечки: $value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Оценка Hilbert–Schmidt: $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations итерации',
      many: '$iterations итераций',
      few: '$iterations итераций',
      one: '$iterations итерации',
    );
    return 'Невязка сходимости: $value после $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'Ошибка шейдера';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'Попытка $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'Не удалось скомпилировать шейдер. Возможно, этот фрактал несовместим с вашим устройством.';

  @override
  String get shaderMissing =>
      'Файл шейдера не найден. Переустановите приложение.';

  @override
  String get shaderMemory =>
      'Недостаточно памяти GPU. Попробуйте закрыть другие приложения.';

  @override
  String get shaderUnsupported =>
      'Ваш GPU не поддерживает функции, необходимые шейдеру этого фрактала.';

  @override
  String get shaderCompilationTip =>
      'Шейдер этого фрактала может быть несовместим с вашим GPU. Попробуйте более простой тип фрактала.';

  @override
  String get shaderMissingTip =>
      'Похоже, файл шейдера отсутствует. Попробуйте переустановить приложение.';

  @override
  String get shaderMemoryTip =>
      'Закройте другие приложения, чтобы освободить память GPU, и повторите попытку.';

  @override
  String get shaderUnsupportedTip =>
      'Возможно, GPU вашего устройства не поддерживает функции, необходимые для этого фрактала.';

  @override
  String get shaderRestartTip =>
      'Если проблема останется, попробуйте перезапустить приложение или перезагрузить устройство.';

  @override
  String get errorShowDetails => 'Показать подробности';

  @override
  String get errorHideDetails => 'Скрыть подробности';

  @override
  String get errorStackTrace => 'Стек вызовов';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count строки',
      many: '$count строк',
      few: '$count строки',
      one: '$count строка',
    );
    return '$trace\n… и ещё $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'Не удалось скомпилировать или загрузить шейдер. Выберите другой фрактал или перезапустите приложение.';

  @override
  String get errorNetworkTitle => 'Ошибка подключения';

  @override
  String get errorNetworkRecovery =>
      'Не удалось подключиться. Проверьте подключение к интернету.';

  @override
  String get errorCriticalTitle => 'Что-то пошло не так';

  @override
  String get errorCriticalRecovery =>
      'Произошла непредвиденная ошибка. Перезапустите приложение.';

  @override
  String get errorGenericTitle => 'Произошла ошибка';

  @override
  String get errorGenericRecovery => 'Что-то пошло не так. Повторите попытку.';

  @override
  String get errorShaderPermanent => 'Не удалось загрузить шейдер';

  @override
  String get errorShaderIncompatible =>
      'Этот фрактал несовместим с вашим устройством. Попробуйте другой фрактал.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'Не удалось скомпилировать шейдер. Попытка $attempt из $total.';
  }

  @override
  String get errorSwitchFractal => 'Сменить фрактал';

  @override
  String get shaderLabTitle => 'Лаборатория шейдеров';

  @override
  String get shaderLabFailed => 'Ошибка загрузки FragmentProgram';

  @override
  String get shaderLabLoading => 'FragmentProgram: загрузка…';

  @override
  String get shaderLabLoaded => 'FragmentProgram: загружено';

  @override
  String get shaderLabRun => 'Запустить тест';

  @override
  String get shaderLabRunning => 'Выполняется…';

  @override
  String get shaderLabSolid => '1) Сплошной цвет (Container)';

  @override
  String get shaderLabGradient => '2) Встроенный LinearGradient';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title (доля тёмных пикселей: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'Загрузка шейдера…';

  @override
  String viewerFourierHint(String action) {
    return 'Просмотр текущего фрактала в пространственной и частотной областях. $action';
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
    return 'Слишком большой размер для экспорта: $width×$height превышает лимит в $limit пикселей. Выберите меньший размер.';
  }

  @override
  String get performanceTitle => 'ПРОИЗВОДИТЕЛЬНОСТЬ';

  @override
  String get performanceShort => 'ПРОИЗВ.';

  @override
  String get performanceUnavailable => 'Недоступно';

  @override
  String get performanceBuild => 'СБОРКА';

  @override
  String get performanceRaster => 'РАСТР';

  @override
  String get performanceTotal => 'ИТОГО';

  @override
  String get performanceLong => 'ДОЛГИХ';

  @override
  String get performanceMemory => 'ПАМЯТЬ';

  @override
  String get performanceExcellent => 'ОТЛИЧНО';

  @override
  String get performanceGood => 'ХОРОШО';

  @override
  String get performanceFair => 'СРЕДНЕ';

  @override
  String get performancePoor => 'ПЛОХО';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Обнаружено $count компиляции шейдера',
      many: 'Обнаружено $count компиляций шейдеров',
      few: 'Обнаружены $count компиляции шейдеров',
      one: 'Обнаружена $count компиляция шейдера',
    );
    return '$_temp0';
  }
}
