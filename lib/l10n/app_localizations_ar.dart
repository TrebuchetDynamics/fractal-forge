// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get moduleMilnorBrieskorn => 'مدار مستوحى من Milnor — Brieskorn';

  @override
  String get milnorGpuOnly =>
      'يتطلب عرض هذا المدار المستوحى من Milnor وBrieskorn محرّك عرض بالمظلّلات. لا يدعم العرض بالمعالج المركزي، ولا تظهر صورة بديلة.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'أقصى تكبير لهذه الكسيرية';

  @override
  String get catalogOption3Fold => 'تناظر ثلاثي';

  @override
  String get catalogOption6Fold => 'تناظر سداسي';

  @override
  String get catalogOptionBilateral => 'تناظر جانبي';

  @override
  String get catalogOptionBlueYellowOpponent => 'تقابل الأزرق والأصفر';

  @override
  String get catalogOptionClassicBubbles => 'فقاعات تقليدية';

  @override
  String get catalogOptionCrystalline => 'بلوري';

  @override
  String get catalogOptionCube => 'مكعب';

  @override
  String get catalogOptionCubicVoids => 'فجوات مكعبة';

  @override
  String get catalogOptionCubicZZz => 'تكعيبي ⁦z(zz)⁩';

  @override
  String get catalogOptionCubicZzZ => 'تكعيبي ⁦(zz)z⁩';

  @override
  String get catalogOptionCustom => 'مخصّص';

  @override
  String get catalogOptionDensity => 'الكثافة';

  @override
  String get catalogOptionHighContrastMono => 'أحادي اللون عالي التباين';

  @override
  String get catalogOptionHorseshoe => 'حدوة حصان';

  @override
  String get catalogOptionLazySusan => 'القرص الدوّار';

  @override
  String get catalogParamRateSequence => 'تسلسل المعدلات';

  @override
  String get catalogParamRateC => 'المعدل ⁦C⁩';

  @override
  String get lyapunovGpuOnly =>
      'لا يمكن عرض متتالية ليابونوف هذه بالمعالج المركزي. انتقل إلى معالج الرسوميات.';

  @override
  String get lazySusanGpuOnly =>
      'يتطلب القرص الدوّار معالج الرسومات. بدّل إلى معالج الرسومات أو اختر تحويلاً آخر.';

  @override
  String get catalogOptionHydrogenBlue => 'أزرق الهيدروجين';

  @override
  String get catalogOptionLinear => 'خطّي';

  @override
  String get catalogOptionMagmaCore => 'لبّ الصهارة';

  @override
  String get catalogOptionNone => 'بلا';

  @override
  String get catalogOptionOctahedron => 'ثماني الأوجه';

  @override
  String get catalogOptionOrganic => 'عضوي';

  @override
  String get catalogOptionPearlDrift => 'انسياب اللؤلؤ';

  @override
  String get catalogOptionQuadratic => 'تربيعي';

  @override
  String get catalogOptionQuadraticJulia => 'مجموعة Julia التربيعية';

  @override
  String get catalogOptionSinusoidal => 'جيبي';

  @override
  String get catalogOptionSpectral => 'طيفي';

  @override
  String get catalogOptionSphere => 'كرة';

  @override
  String get catalogOptionSpherical => 'كروي';

  @override
  String get catalogOptionSpiral => 'حلزوني';

  @override
  String get catalogOptionSwirl => 'دوّامة';

  @override
  String get catalogOptionTetrahedral => 'رباعي الأوجه';

  @override
  String get catalogOptionTorus => 'طارة';

  @override
  String get catalogOptionViridisDepth => 'عمق Viridis';

  @override
  String get catalogOptionWarmCoolRelief => 'نتوءات بألوان دافئة وباردة';

  @override
  String get catalogParamAImag => 'الجزء التخيلي لـ a';

  @override
  String get catalogParamAReal => 'الجزء الحقيقي لـ a';

  @override
  String get catalogParamAdvection => 'الحمل';

  @override
  String get catalogParamAffineScale => 'مقياس التحويل التآلفي';

  @override
  String get catalogParamAffineWeight => 'وزن التحويل التآلفي';

  @override
  String get catalogParamAlpha => 'ألفا';

  @override
  String get catalogParamAlphaWeight => 'وزن ألفا';

  @override
  String get catalogParamAngularRepeats => 'التكرارات الزاوية';

  @override
  String get catalogParamArchesPerSpan => 'الأقواس في كل فتحة';

  @override
  String get catalogParamAutomatonMode => 'نمط الآلة الخلوية';

  @override
  String get catalogParamBImag => 'الجزء التخيلي لـ b';

  @override
  String get catalogParamBReal => 'الجزء الحقيقي لـ b';

  @override
  String get catalogParamBarThickness => 'سمك القضيب';

  @override
  String get catalogParamBaseFrequency => 'التردد الأساسي';

  @override
  String get catalogParamBasinCount => 'عدد أحواض الجذب';

  @override
  String get catalogParamBetaWeight => 'وزن بيتا';

  @override
  String get catalogParamBirthMask => 'قناع الولادة';

  @override
  String get catalogParamBranchAngle => 'زاوية التفرع';

  @override
  String get catalogParamBranchDensity => 'كثافة الفروع';

  @override
  String get catalogParamBranchPoint => 'نقطة التفرع';

  @override
  String get catalogParamBranchRatio => 'نسبة التفرع';

  @override
  String get catalogParamBranchScale => 'مقياس الفروع';

  @override
  String get catalogParamBranchSpread => 'انتشار الفروع';

  @override
  String get catalogParamBulbPower => 'أسّ البصلة';

  @override
  String get catalogParamC2Imag => 'الجزء التخيلي لـ C2';

  @override
  String get catalogParamC2Real => 'الجزء الحقيقي لـ C2';

  @override
  String get catalogParamCImag => 'الجزء التخيلي لـ C';

  @override
  String get catalogParamCImagLabel => 'الجزء التخيلي لـ C';

  @override
  String get catalogParamCReal => 'الجزء الحقيقي لـ C';

  @override
  String get catalogParamCRealLabel => 'الجزء الحقيقي لـ C';

  @override
  String get catalogParamCanopySpread => 'امتداد التاج';

  @override
  String get catalogParamCellJitter => 'اهتزاز الخلايا';

  @override
  String get catalogParamCellScale => 'مقياس الخلايا';

  @override
  String get catalogParamCellsPerUnit => 'الخلايا لكل وحدة';

  @override
  String get catalogParamChamberGrowth => 'نمو الحجرة';

  @override
  String get catalogParamChildDivisor => 'قاسم الفروع';

  @override
  String get catalogParamChildRatio => 'نسبة الفرع';

  @override
  String get catalogParamChildScale => 'مقياس الفرع';

  @override
  String get catalogParamChirpPeriod => 'دورة تغيّر التردد';

  @override
  String get catalogParamCircleRadius => 'نصف قطر الدائرة';

  @override
  String get catalogParamCircles => 'الدوائر';

  @override
  String get catalogParamCoefficientDecay => 'اضمحلال المعاملات';

  @override
  String get catalogParamColorCount => 'عدد الألوان';

  @override
  String get catalogParamColorMode => 'نمط التلوين';

  @override
  String get catalogParamColorSpeed => 'سرعة الألوان';

  @override
  String get catalogParamColourCycle => 'دورة الألوان';

  @override
  String get catalogParamComplexity => 'التعقيد';

  @override
  String get catalogParamConformalWarp => 'تشويه حافظ للزوايا';

  @override
  String get catalogParamConstant => 'الثابت';

  @override
  String get catalogParamConstantImag => 'الجزء التخيلي للثابت';

  @override
  String get catalogParamConstantReal => 'الجزء الحقيقي للثابت';

  @override
  String get catalogParamControlSeed => 'بذرة التحكم';

  @override
  String get catalogParamCoupling => 'الاقتران';

  @override
  String get catalogParamCriticalOrbitMode => 'نمط المدار الحرج';

  @override
  String get catalogParamCriticalPerturbation => 'الاضطراب الحرج';

  @override
  String get catalogParamCriticalPointIm => 'الجزء التخيلي للنقطة الحرجة';

  @override
  String get catalogParamCriticalPointRe => 'الجزء الحقيقي للنقطة الحرجة';

  @override
  String get catalogParamCurvature => 'الانحناء';

  @override
  String get catalogParamCurveMode => 'نمط المنحنى';

  @override
  String get catalogParamCutRadius => 'نصف قطر القطع';

  @override
  String get catalogParamDamping => 'التخميد';

  @override
  String get catalogParamDeformMode => 'نمط التشوّه';

  @override
  String get catalogParamDegree => 'الدرجة';

  @override
  String get catalogParamDensityGain => 'كسب الكثافة';

  @override
  String get catalogParamDepth => 'العمق';

  @override
  String get catalogParamDiffractionMode => 'نمط الحيود';

  @override
  String get catalogParamDiffusionU => 'انتشار U';

  @override
  String get catalogParamDiffusionV => 'انتشار V';

  @override
  String get catalogParamDigitBase => 'أساس نظام العدّ';

  @override
  String get catalogParamDiscSize => 'حجم القرص';

  @override
  String get catalogParamDiscView => 'عرض القرص';

  @override
  String get catalogParamDiskTilt => 'ميل القرص';

  @override
  String get catalogParamDispersion => 'التشتت';

  @override
  String get catalogParamDivergenceAngle => 'زاوية التباعد';

  @override
  String get catalogParamDomainWarp => 'تشويه المجال';

  @override
  String get catalogParamDrosteScale => 'مقياس Droste';

  @override
  String get catalogParamDualCoupling => 'اقتران مزدوج';

  @override
  String get catalogParamEchoScale => 'مقياس الصدى';

  @override
  String get catalogParamEdgeFraction => 'نسبة الحافة';

  @override
  String get catalogParamEdgeWeight => 'وزن الحافة';

  @override
  String get catalogParamEpsilon => 'إبسيلون';

  @override
  String get catalogParamEquipotentialBands => 'نطاقات تساوي الجهد';

  @override
  String get catalogParamExponentBase => 'أساس القوة';

  @override
  String get catalogParamExponentN1 => 'الأسّ n1';

  @override
  String get catalogParamExponentN2 => 'الأسّ n2';

  @override
  String get catalogParamFamilyMix => 'مزج العائلات';

  @override
  String get catalogParamFeedRate => 'معدل التغذية';

  @override
  String get catalogParamFiberWinding => 'التفاف الألياف';

  @override
  String get catalogParamFieldMode => 'نمط الحقل';

  @override
  String get catalogParamFiligree => 'زخرفة دقيقة';

  @override
  String get catalogParamFlowStrength => 'قوة التدفق';

  @override
  String get catalogParamFoldAxis => 'محور الطي';

  @override
  String get catalogParamFoldLimit => 'حدّ الطي';

  @override
  String get catalogParamFoldRotation => 'دوران الطي';

  @override
  String get catalogParamFoldScale => 'مقياس الطي';

  @override
  String get catalogParamFolding => 'الطي';

  @override
  String get catalogParamFoldingVariant => 'نوع الطي';

  @override
  String get catalogParamFractalFormula => 'صيغة الكسيرية';

  @override
  String get catalogParamFriction => 'الاحتكاك';

  @override
  String get catalogParamGammaWeight => 'وزن غاما';

  @override
  String get catalogParamGeneratorCount => 'عدد المولّدات';

  @override
  String get catalogParamGraphThickness => 'سمك الرسم البياني';

  @override
  String get catalogParamGratingAperture => 'فتحة محزوز الحيود';

  @override
  String get catalogParamGrowthCenter => 'مركز النمو';

  @override
  String get catalogParamGrowthSpeed => 'سرعة النمو';

  @override
  String get catalogParamGrowthWidth => 'عرض النمو';

  @override
  String get catalogParamHamiltonianEnergy => 'طاقة Hamilton';

  @override
  String get catalogParamInnerScale => 'المقياس الداخلي';

  @override
  String get catalogParamIntegrationStep => 'خطوة التكامل';

  @override
  String get catalogParamIntermittency => 'التقطّع';

  @override
  String get catalogParamInversionRadius => 'نصف قطر القلب';

  @override
  String get catalogParamInvolutionA => 'التحويل الذاتي العكسي a';

  @override
  String get catalogParamIterationScheme => 'طريقة التكرار';

  @override
  String get catalogParamJuliaCIm => 'الجزء التخيلي لـ c في Julia';

  @override
  String get catalogParamJuliaCImaginary => 'الجزء التخيلي لـ c في Julia';

  @override
  String get catalogParamJuliaCRe => 'الجزء الحقيقي لـ c في Julia';

  @override
  String get catalogParamJuliaCReal => 'الجزء الحقيقي لـ c في Julia';

  @override
  String get catalogParamJuliaImag => 'الجزء التخيلي لـ Julia';

  @override
  String get catalogParamJuliaMode => 'نمط Julia';

  @override
  String get catalogParamJuliaReal => 'الجزء الحقيقي لـ Julia';

  @override
  String get catalogParamJumpRatio => 'نسبة القفز';

  @override
  String get catalogParamJumpiness => 'شدة التقافز';

  @override
  String get catalogParamKeepProbability => 'احتمال الإبقاء';

  @override
  String get catalogParamKernelRadius => 'نصف قطر النواة';

  @override
  String get catalogParamKeyframePhase => 'طور الإطار المفتاحي';

  @override
  String get catalogParamKillRate => 'معدل الإزالة';

  @override
  String get catalogParamKnotTurns => 'لفات العقدة';

  @override
  String get catalogParamLacunarity => 'توزيع الفجوات';

  @override
  String get catalogParamLambdaIm => 'الجزء التخيلي للامبدا';

  @override
  String get catalogParamLambdaRe => 'الجزء الحقيقي للامبدا';

  @override
  String get catalogParamLatticeDensity => 'كثافة الشبكة';

  @override
  String get catalogParamLatticeMode => 'نمط الشبكة';

  @override
  String get catalogParamLatticeScale => 'مقياس الشبكة';

  @override
  String get catalogParamLensMass => 'كتلة العدسة';

  @override
  String get catalogParamLineThickness => 'سمك الخط';

  @override
  String get catalogParamLineWeight => 'وزن الخط';

  @override
  String get catalogParamLoxodromicTwist => 'التواء ثابت الاتجاه';

  @override
  String get catalogParamMapVariant => 'نوع التطبيق';

  @override
  String get catalogParamMinEscapeIterations => 'أدنى عدد تكرارات للإفلات';

  @override
  String get catalogParamMirrorFolds => 'طيّات مرآتية';

  @override
  String get catalogParamMobiusP => 'معامل Möbius p';

  @override
  String get catalogParamMobiusQ => 'معامل Möbius q';

  @override
  String get catalogParamMobiusR => 'معامل Möbius r';

  @override
  String get catalogParamMobiusS => 'معامل Möbius s';

  @override
  String get catalogParamMode => 'النمط';

  @override
  String get catalogParamModulus => 'المقياس';

  @override
  String get catalogParamModulusK => 'المعامل k';

  @override
  String get catalogParamMomentumKickL => 'دفعة الزخم L';

  @override
  String get catalogParamMortality => 'معدل الموت';

  @override
  String get catalogParamMosaicMode => 'نمط الفسيفساء';

  @override
  String get catalogParamMotifIdentityFixed => 'هوية الزخرفة (ثابتة)';

  @override
  String get catalogParamMotionRate => 'معدل الحركة';

  @override
  String get catalogParamMultiplier => 'المضاعِف';

  @override
  String get catalogParamNesting => 'التداخل';

  @override
  String get catalogParamNewtonDamping => 'تخميد Newton';

  @override
  String get catalogParamNodalSharpness => 'حدّة العُقد';

  @override
  String get catalogParamNomeQ => 'المعامل الإهليلجي q';

  @override
  String get catalogParamOffsetImag => 'الجزء التخيلي للإزاحة';

  @override
  String get catalogParamOffsetReal => 'الجزء الحقيقي للإزاحة';

  @override
  String get catalogParamOrbitDwell => 'زمن المكوث في المدار';

  @override
  String get catalogParamOrbitSeedIm => 'الجزء التخيلي لبذرة المدار';

  @override
  String get catalogParamOrbitSeedRe => 'الجزء الحقيقي لبذرة المدار';

  @override
  String get catalogParamOrbitalScale => 'مقياس المدار';

  @override
  String get catalogParamOrder => 'الرتبة';

  @override
  String get catalogParamOrderNu => 'الرتبة (nu)';

  @override
  String get catalogParamOuterNoise => 'الضجيج الخارجي';

  @override
  String get catalogParamPackingScale => 'مقياس التراص';

  @override
  String get catalogParamPaletteShift => 'إزاحة لوحة الألوان';

  @override
  String get catalogParamPathMode => 'نمط المسار';

  @override
  String get catalogParamPatternScale => 'مقياس النمط';

  @override
  String get catalogParamPearlRadius => 'نصف قطر اللؤلؤة';

  @override
  String get catalogParamPetalCount => 'عدد البتلات';

  @override
  String get catalogParamPhase => 'الطور';

  @override
  String get catalogParamPhoenixCImaginary => 'الجزء التخيلي لـ c في Phoenix';

  @override
  String get catalogParamPhoenixCReal => 'الجزء الحقيقي لـ c في Phoenix';

  @override
  String get catalogParamPhoenixDegree => 'درجة Phoenix';

  @override
  String get catalogParamPhoenixFeedback => 'التغذية الراجعة لـ Phoenix';

  @override
  String get catalogParamPlaneAngleA => 'زاوية المستوى A';

  @override
  String get catalogParamPlaneAngleB => 'زاوية المستوى B';

  @override
  String get catalogParamPlantDiffusion => 'انتشار النبات';

  @override
  String get catalogParamPoints => 'النقاط';

  @override
  String get catalogParamPolygonSides => 'أضلاع المضلع';

  @override
  String get catalogParamPolygonSidesP => 'عدد أضلاع المضلع p';

  @override
  String get catalogParamPolygonSpread => 'امتداد المضلع';

  @override
  String get catalogParamPolygonsPerVertexQ => 'عدد المضلعات عند كل رأس q';

  @override
  String get catalogParamPolylogOrder => 'رتبة متعدد اللوغاريتمات';

  @override
  String get catalogParamPolynomial => 'كثيرة الحدود';

  @override
  String get catalogParamPolynomialDegree => 'درجة كثيرة الحدود';

  @override
  String get catalogParamPolynomialOrder => 'رتبة كثيرة الحدود';

  @override
  String get catalogParamPositionKickK => 'دفعة الموضع K';

  @override
  String get catalogParamPowerD => 'الأسّ (d)';

  @override
  String get catalogParamPowerM => 'الأسّ m';

  @override
  String get catalogParamPowerN => 'الأسّ n';

  @override
  String get catalogParamPredation => 'الافتراس';

  @override
  String get catalogParamPredatorDeath => 'موت المفترسات';

  @override
  String get catalogParamPredatorDiffusion => 'انتشار المفترسات';

  @override
  String get catalogParamPresetScale => 'مقياس الإعداد المسبق';

  @override
  String get catalogParamPreyDiffusion => 'انتشار الفرائس';

  @override
  String get catalogParamPreyGrowth => 'نمو الفرائس';

  @override
  String get catalogParamPrimeP => 'العدد الأولي p';

  @override
  String get catalogParamQDeformation => 'التشوّه بمعامل q';

  @override
  String get catalogParamQuasiFuchsianBend => 'انحناء شبه فوشي';

  @override
  String get catalogParamQuasiperiodicForcing => 'تأثير قسري شبه دوري';

  @override
  String get catalogParamRadialRepeats => 'التكرارات الشعاعية';

  @override
  String get catalogParamRadialSymmetry => 'التناظر الشعاعي';

  @override
  String get catalogParamRadiusRatio => 'نسبة نصفي القطر';

  @override
  String get catalogParamRainfall => 'هطول الأمطار';

  @override
  String get catalogParamRandomSeed => 'بذرة العشوائية';

  @override
  String get catalogParamRayDensity => 'كثافة الأشعة';

  @override
  String get catalogParamRaySteps => 'خطوات تتبّع الشعاع';

  @override
  String get catalogParamRecursiveDetail => 'تفاصيل التفرع الذاتي';

  @override
  String get catalogParamRefractoryPeriod => 'فترة الجموح';

  @override
  String get catalogParamRelaxation => 'الاسترخاء';

  @override
  String get catalogParamResonanceMode => 'نمط الرنين';

  @override
  String get catalogParamRiddleScale => 'مقياس الثقوب';

  @override
  String get catalogParamRidgeMix => 'مزج الحواف الناتئة';

  @override
  String get catalogParamRingCount => 'عدد الحلقات';

  @override
  String get catalogParamRingRadius => 'نصف قطر الحلقة';

  @override
  String get catalogParamRingsPerRing => 'الحلقات في كل حلقة';

  @override
  String get catalogParamRotationPhase => 'طور الدوران';

  @override
  String get catalogParamRotationRate => 'معدل الدوران';

  @override
  String get catalogParamRotationTurns => 'الدوران (دورات كاملة)';

  @override
  String get catalogParamRoughness => 'الخشونة';

  @override
  String get catalogParamRule => 'القاعدة';

  @override
  String get catalogParamSampleRadius => 'نصف قطر العينة';

  @override
  String get catalogParamSamples => 'العينات';

  @override
  String get catalogParamScale => 'المقياس';

  @override
  String get catalogParamSectionRoll => 'دوران المقطع حول محوره';

  @override
  String get catalogParamSeed => 'البذرة';

  @override
  String get catalogParamSeedImaginary => 'الجزء التخيلي للبذرة';

  @override
  String get catalogParamSeedReal => 'الجزء الحقيقي للبذرة';

  @override
  String get catalogParamSeedSize => 'حجم البذرة';

  @override
  String get catalogParamSeeds => 'البذور';

  @override
  String get catalogParamSeriesTerms => 'حدود المتسلسلة';

  @override
  String get catalogParamSeriesWeight => 'وزن المتسلسلة';

  @override
  String get catalogParamSettleSteps => 'خطوات الاستقرار';

  @override
  String get catalogParamShading => 'التظليل';

  @override
  String get catalogParamShape => 'الشكل';

  @override
  String get catalogParamShapeScale => 'مقياس الشكل';

  @override
  String get catalogParamSharpness => 'الحدّة';

  @override
  String get catalogParamSides => 'الأضلاع';

  @override
  String get catalogParamSpeedFactor => 'معامل السرعة';

  @override
  String get catalogParamSphereRadius => 'نصف قطر الكرة';

  @override
  String get catalogParamSpin => 'الدوران المغزلي';

  @override
  String get catalogParamSpiralArmsA => 'أذرع الحلزون A';

  @override
  String get catalogParamSpiralArmsB => 'أذرع الحلزون B';

  @override
  String get catalogParamStarPoints => 'رؤوس النجمة';

  @override
  String get catalogParamStates => 'الحالات';

  @override
  String get catalogParamStopChance => 'احتمال التوقف';

  @override
  String get catalogParamSturmianSlope => 'ميل Sturm';

  @override
  String get catalogParamSubstitutionSequence => 'متتالية الاستبدال';

  @override
  String get catalogParamSurvivalMask => 'قناع البقاء';

  @override
  String get catalogParamSymmetry => 'التناظر';

  @override
  String get catalogParamSymmetryM => 'التناظر m';

  @override
  String get catalogParamSymmetryOrder => 'رتبة التناظر';

  @override
  String get catalogParamSystemVariant => 'نوع النظام';

  @override
  String get catalogParamTermAAmplitude => 'سعة الحد A';

  @override
  String get catalogParamTermAPower => 'أسّ الحد A';

  @override
  String get catalogParamTermDAmplitude => 'سعة الحد D';

  @override
  String get catalogParamTermDPower => 'أسّ الحد D';

  @override
  String get catalogParamTermGAmplitude => 'سعة الحد G';

  @override
  String get catalogParamTermGPower => 'أسّ الحد G';

  @override
  String get catalogParamThetaFamily => 'عائلة ثيتا';

  @override
  String get catalogParamThreshold => 'العتبة';

  @override
  String get catalogParamThueMorseRows => 'صفوف Thue-Morse';

  @override
  String get catalogParamTileMotif => 'زخرفة البلاطة';

  @override
  String get catalogParamTilePhase => 'طور البلاط';

  @override
  String get catalogParamTileScale => 'مقياس البلاط';

  @override
  String get catalogParamTileShape => 'شكل البلاطة';

  @override
  String get catalogParamTilesAroundVertex => 'البلاطات حول الرأس';

  @override
  String get catalogParamTilt => 'الميل';

  @override
  String get catalogParamTipScale => 'مقياس الطرف';

  @override
  String get catalogParamTongueMode => 'نمط الألسنة';

  @override
  String get catalogParamTraceImag => 'الجزء التخيلي للأثر';

  @override
  String get catalogParamTraceReal => 'الجزء الحقيقي للأثر';

  @override
  String get catalogParamTrackedRoot => 'الجذر المتتبَّع';

  @override
  String get catalogParamTrapImag => 'المصيدة (تخيلي)';

  @override
  String get catalogParamTrapMode => 'نمط المصيدة';

  @override
  String get catalogParamTrapReal => 'المصيدة (حقيقي)';

  @override
  String get catalogParamTurnsPerTurn => 'اللفات في كل لفة';

  @override
  String get catalogParamTwist => 'الالتواء';

  @override
  String get catalogParamVariant => 'النوع';

  @override
  String get catalogParamVariant0Pascal1Ulam => 'النوع (⁦0 Pascal, 1 Ulam⁩)';

  @override
  String get catalogParamVariation => 'التنويع';

  @override
  String get catalogParamVertices => 'الرؤوس';

  @override
  String get catalogParamViewMode => 'نمط العرض';

  @override
  String get catalogParamVolumeSteps => 'خطوات أخذ العينات الحجمية';

  @override
  String get catalogParamWalkerJitter => 'اهتزاز السائر';

  @override
  String get catalogParamWarpStrength => 'قوة التشويه';

  @override
  String get catalogParamWaterDiffusion => 'انتشار الماء';

  @override
  String get catalogParamWindowAngle => 'زاوية النافذة';

  @override
  String get catalogParamWireScale => 'مقياس السلك';

  @override
  String get catalogParamWireWidth => 'عرض السلك';

  @override
  String get catalogParamYScale => 'مقياس y';

  @override
  String get catalogPreset3DFractalRelief => 'نقش كسيري ثلاثي الأبعاد';

  @override
  String get catalogPresetAngryRelief => 'نقش الغضب';

  @override
  String get catalogPresetArmada => 'الأسطول';

  @override
  String get catalogPresetAshFlame => 'رماد ولهب';

  @override
  String get catalogPresetAsymmetricN5M2 => 'غير متناظر ⁦(n=5,m=2)⁩';

  @override
  String get catalogPresetAuroraBorealis => 'الشفق القطبي الشمالي';

  @override
  String get catalogPresetAxis => 'المحور';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'نقش Barnsley J1';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'نقش Barnsley J2';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'نقش Barnsley J3';

  @override
  String get catalogPresetBasReliefDawn => 'نقش بارز: الفجر';

  @override
  String get catalogPresetBasReliefDusk => 'نقش بارز: الغسق';

  @override
  String get catalogPresetBasReliefForge => 'نقش بارز: المسبك';

  @override
  String get catalogPresetBasReliefHull => 'نقش بارز: هيكل السفينة';

  @override
  String get catalogPresetBasReliefIron => 'نقش بارز: الحديد';

  @override
  String get catalogPresetBasReliefJade => 'نقش بارز: اليشم';

  @override
  String get catalogPresetBasReliefKnot => 'نقش بارز: العقدة';

  @override
  String get catalogPresetBasReliefMoonlit => 'نقش بارز: ضوء القمر';

  @override
  String get catalogPresetBasReliefPlains => 'نقش بارز: السهول';

  @override
  String get catalogPresetBasReliefQuad => 'نقش بارز: رباعي';

  @override
  String get catalogPresetBasReliefQuint => 'نقش بارز: خماسي';

  @override
  String get catalogPresetBasReliefSeahorse => 'نقش بارز: فرس البحر';

  @override
  String get catalogPresetBasReliefStampede => 'نقش بارز: تدافع';

  @override
  String get catalogPresetBasReliefStorm => 'نقش بارز: العاصفة';

  @override
  String get catalogPresetBasReliefSunrise => 'نقش بارز: الشروق';

  @override
  String get catalogPresetBasReliefTrine => 'نقش بارز: ثلاثي';

  @override
  String get catalogPresetBicomplexRelief => 'نقش الأعداد ثنائية التركيب';

  @override
  String get catalogPresetBiomorphRelief => 'نقش الشكل الحيوي';

  @override
  String get catalogPresetBlaschkeRelief => 'نقش Blaschke';

  @override
  String get catalogPresetBoundaryGlow => 'توهّج الحدود';

  @override
  String get catalogPresetBoundedSphere => 'كرة محدودة';

  @override
  String get catalogPresetBranching => 'تفرّع';

  @override
  String get catalogPresetBreathingForm => 'شكل يتنفّس';

  @override
  String get catalogPresetBulbilCluster => 'عنقود بصيلات';

  @override
  String get catalogPresetBulletShotRelief => 'نقش الطلقة';

  @override
  String get catalogPresetBurningShipD100 => 'السفينة المشتعلة d=10.0';

  @override
  String get catalogPresetBurningShipD110 => 'السفينة المشتعلة d=11.0';

  @override
  String get catalogPresetBurningShipD120 => 'السفينة المشتعلة d=12.0';

  @override
  String get catalogPresetBurningShipD15 => 'السفينة المشتعلة d=1.5';

  @override
  String get catalogPresetBurningShipD25 => 'السفينة المشتعلة d=2.5';

  @override
  String get catalogPresetBurningShipD30 => 'السفينة المشتعلة d=3.0';

  @override
  String get catalogPresetBurningShipD40 => 'السفينة المشتعلة d=4.0';

  @override
  String get catalogPresetBurningShipD50 => 'السفينة المشتعلة d=5.0';

  @override
  String get catalogPresetBurningShipD60 => 'السفينة المشتعلة d=6.0';

  @override
  String get catalogPresetBurningShipD70 => 'السفينة المشتعلة d=7.0';

  @override
  String get catalogPresetBurningShipD80 => 'السفينة المشتعلة d=8.0';

  @override
  String get catalogPresetBurningShipD90 => 'السفينة المشتعلة d=9.0';

  @override
  String get catalogPresetCactusRelief => 'نقش الصبّار';

  @override
  String get catalogPresetCantorCircles => 'دوائر Cantor';

  @override
  String get catalogPresetCarRoadRelief => 'نقش طريق السيارات';

  @override
  String get catalogPresetCathedral => 'الكاتدرائية';

  @override
  String get catalogPresetChebyshevRelief => 'نقش Chebyshev';

  @override
  String get catalogPresetClassicBulb => 'البصلة التقليدية';

  @override
  String get catalogPresetClassicM3 => 'تقليدي m=3';

  @override
  String get catalogPresetCleanY20 => 'شكل Y20 صافٍ';

  @override
  String get catalogPresetCloseUp => 'لقطة مقرّبة';

  @override
  String get catalogPresetCollatzRelief => 'نقش Collatz';

  @override
  String get catalogPresetCompactWirebox => 'صندوق سلكي مدمج';

  @override
  String get catalogPresetContusedFieldsRelief => 'نقش الحقول المنبعجة';

  @override
  String get catalogPresetCoralReef => 'شعاب مرجانية';

  @override
  String get catalogPresetCoshRelief => 'نقش جيب التمام الزائدي';

  @override
  String get catalogPresetCosineRelief => 'نقش جيب التمام';

  @override
  String get catalogPresetCosmicRebirth => 'ولادة كونية جديدة';

  @override
  String get catalogPresetCosmicWeb => 'الشبكة الكونية';

  @override
  String get catalogPresetCowlickRelief => 'نقش خصلة الشعر';

  @override
  String get catalogPresetCrazybrotRelief => 'نقش Crazybrot';

  @override
  String get catalogPresetCrossBasins => 'أحواض متقاطعة';

  @override
  String get catalogPresetCrystal => 'بلّورة';

  @override
  String get catalogPresetCrystalCathedral => 'كاتدرائية بلّورية';

  @override
  String get catalogPresetCrystalPyramid => 'هرم بلّوري';

  @override
  String get catalogPresetCubicBasins => 'أحواض تكعيبية';

  @override
  String get catalogPresetCurvatureBands => 'نطاقات الانحناء';

  @override
  String get catalogPresetCurvatureRelief => 'نقش الانحناء';

  @override
  String get catalogPresetCymbalLace => 'دانتيل الصنوج';

  @override
  String get catalogPresetDamagedDoubleBrotRelief => 'نقش DoubleBrot المتضرر';

  @override
  String get catalogPresetDecagonalBoundary => 'حدود عشرية الأضلاع';

  @override
  String get catalogPresetDeepOcean => 'المحيط العميق';

  @override
  String get catalogPresetDeepSeaWreck => 'حطام في الأعماق';

  @override
  String get catalogPresetDeepSlice => 'مقطع عميق';

  @override
  String get catalogPresetDeepSpiral => 'حلزون عميق';

  @override
  String get catalogPresetDeepTrap => 'مصيدة عميقة';

  @override
  String get catalogPresetDendrite => 'تغصّن';

  @override
  String get catalogPresetDendriteGrowth => 'نمو التغصّنات';

  @override
  String get catalogPresetDenseStripe => 'شريط كثيف';

  @override
  String get catalogPresetDouadyRabbit => 'أرنب Douady';

  @override
  String get catalogPresetDragonGlow => 'توهّج التنين';

  @override
  String get catalogPresetDragonRelief => 'نقش التنين';

  @override
  String get catalogPresetDragonSBreath => 'نَفَس التنين';

  @override
  String get catalogPresetDrillRelief => 'نقش المثقاب';

  @override
  String get catalogPresetDruidRelief => 'نقش الكاهن';

  @override
  String get catalogPresetDuckyRelief => 'نقش البطّة';

  @override
  String get catalogPresetEatenRelief => 'نقش متآكل';

  @override
  String get catalogPresetElectricStorm => 'عاصفة كهربائية';

  @override
  String get catalogPresetElephantValley => 'وادي الفيلة';

  @override
  String get catalogPresetEmberGlow => 'وهج الجمر';

  @override
  String get catalogPresetEmberKnot => 'عقدة الجمر';

  @override
  String get catalogPresetEmberVault => 'قبّة الجمر';

  @override
  String get catalogPresetEmbossedJulia => 'نقش بارز لـ Julia';

  @override
  String get catalogPresetEmbossedPhoenix => 'نقش بارز لـ Phoenix';

  @override
  String get catalogPresetEmission => 'انبعاث';

  @override
  String get catalogPresetExactOverlap => 'تطابق تام';

  @override
  String get catalogPresetExponentialRelief => 'نقش أُسّي';

  @override
  String get catalogPresetFatouRelief => 'نقش Fatou';

  @override
  String get catalogPresetFeatherRelief => 'نقش الريشة';

  @override
  String get catalogPresetFeatheredWings => 'أجنحة مكسوّة بالريش';

  @override
  String get catalogPresetFilamentJuliaRelief => 'نقش خيوط Julia';

  @override
  String get catalogPresetFilamentRelief => 'نقش الخيوط';

  @override
  String get catalogPresetFilamentStorm => 'عاصفة خيوط';

  @override
  String get catalogPresetFineDetail => 'تفاصيل دقيقة';

  @override
  String get catalogPresetFirePentagon => 'خماسي ناري';

  @override
  String get catalogPresetFirebird => 'طائر النار';

  @override
  String get catalogPresetFishRelief => 'نقش السمكة';

  @override
  String get catalogPresetFlameRelief => 'نقش اللهب';

  @override
  String get catalogPresetFoldRelief => 'نقش الطي';

  @override
  String get catalogPresetFoldedSpace => 'فضاء مطوي';

  @override
  String get catalogPresetFullSet => 'المجموعة كاملة';

  @override
  String get catalogPresetGhostShip => 'سفينة الأشباح';

  @override
  String get catalogPresetGlynnRelief => 'نقش Glynn';

  @override
  String get catalogPresetGoldenBubbles => 'فقاعات ذهبية';

  @override
  String get catalogPresetGoldenOrnaments => 'زخارف ذهبية';

  @override
  String get catalogPresetHalfPowerRelief => 'نقش الأسّ النصفي';

  @override
  String get catalogPresetHerdRelief => 'نقش القطيع';

  @override
  String get catalogPresetHornRelief => 'نقش القرن';

  @override
  String get catalogPresetHorseshoeKaleidoscope => 'مشكال حدوة الحصان';

  @override
  String get catalogPresetIceCrystal => 'بلّورة جليد';

  @override
  String get catalogPresetIceLantern => 'فانوس جليدي';

  @override
  String get catalogPresetInfernoBox => 'صندوق الجحيم';

  @override
  String get catalogPresetInfernoCore => 'قلب الجحيم';

  @override
  String get catalogPresetInverseMandelbrotRelief => 'نقش معكوس Mandelbrot';

  @override
  String get catalogPresetJuliaFilaments => 'خيوط Julia';

  @override
  String get catalogPresetLaceRosette => 'وردة من الدانتيل';

  @override
  String get catalogPresetLambdaRelief => 'نقش لامبدا';

  @override
  String get catalogPresetLambertWRelief => 'نقش Lambert W';

  @override
  String get catalogPresetLatticeCrown => 'تاج شبكي';

  @override
  String get catalogPresetLichenPattern => 'نمط الأشنات';

  @override
  String get catalogPresetLightningRelief => 'نقش البرق';

  @override
  String get catalogPresetLightningStrike => 'صاعقة';

  @override
  String get catalogPresetLightningTree => 'شجرة البرق';

  @override
  String get catalogPresetMagnetIIRelief => 'نقش المغناطيس II';

  @override
  String get catalogPresetMagnetRelief => 'نقش المغناطيس';

  @override
  String get catalogPresetMandalaFence => 'سياج الماندالا';

  @override
  String get catalogPresetManowarRelief => 'نقش Manowar';

  @override
  String get catalogPresetMastRigging => 'الصاري والحبال';

  @override
  String get catalogPresetMembraneGlow => 'توهّج الغشاء';

  @override
  String get catalogPresetMidnightPhoenix => 'طائر Phoenix عند منتصف الليل';

  @override
  String get catalogPresetMiniMandelbrot => 'مجموعة Mandelbrot مصغّرة';

  @override
  String get catalogPresetMirrorRelief => 'نقش المرآة';

  @override
  String get catalogPresetNecklaceRelief => 'نقش القلادة';

  @override
  String get catalogPresetNecklaceRing => 'حلقة القلادة';

  @override
  String get catalogPresetNeonVoyage => 'رحلة النيون';

  @override
  String get catalogPresetNovaClassic => 'نمط Nova التقليدي';

  @override
  String get catalogPresetNovaSpiral => 'حلزون Nova';

  @override
  String get catalogPresetOcticBoundary => 'حدود من الدرجة الثامنة';

  @override
  String get catalogPresetOcticCrown => 'تاج من الدرجة الثامنة';

  @override
  String get catalogPresetOpeningRosette => 'وردة متفتّحة';

  @override
  String get catalogPresetOrganicFlow => 'تدفّق عضوي';

  @override
  String get catalogPresetOverRelaxed => 'استرخاء مفرط';

  @override
  String get catalogPresetPearlNecklace => 'عقد من اللؤلؤ';

  @override
  String get catalogPresetPentagonalBasins => 'أحواض خماسية';

  @override
  String get catalogPresetPlane2070 => 'مستوى 20/70';

  @override
  String get catalogPresetPlane35115 => 'مستوى 35/115';

  @override
  String get catalogPresetPlane7020 => 'مستوى 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'صفيحة بلازما';

  @override
  String get catalogPresetPlateFigure => 'شكل الصفيحة';

  @override
  String get catalogPresetPowerSumRelief => 'نقش مجموع القوى';

  @override
  String get catalogPresetPrairieThunder => 'رعد البراري';

  @override
  String get catalogPresetPrisonRelief => 'نقش السجن';

  @override
  String get catalogPresetQuadSymmetry => 'تناظر رباعي';

  @override
  String get catalogPresetQuadraticBody => 'جسم تربيعي';

  @override
  String get catalogPresetQuantumJellyfish => 'قنديل بحر كمومي';

  @override
  String get catalogPresetQuarticAttraction => 'تجاذب من الدرجة الرابعة';

  @override
  String get catalogPresetQuarticRings => 'حلقات من الدرجة الرابعة';

  @override
  String get catalogPresetQuaternionRelief => 'نقش الرباعيات';

  @override
  String get catalogPresetRationalMapRelief => 'نقش التطبيق النسبي';

  @override
  String get catalogPresetRationalRelief => 'نقش نسبي';

  @override
  String get catalogPresetRauzyWindow => 'نافذة Rauzy';

  @override
  String get catalogPresetRelaxed => 'مع استرخاء';

  @override
  String get catalogPresetRelaxedQuartic => 'من الدرجة الرابعة مع استرخاء';

  @override
  String get catalogPresetRelief => 'نقش ℘';

  @override
  String get catalogPresetReliefGlow => 'توهّج النقش';

  @override
  String get catalogPresetRising => 'صعود';

  @override
  String get catalogPresetRookMod2 => 'القلعة بترديد 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'رباعية الأوراق الياقوتية';

  @override
  String get catalogPresetSeahorseValley => 'وادي فرس البحر';

  @override
  String get catalogPresetSharkFinRelief => 'نقش زعنفة القرش';

  @override
  String get catalogPresetSiegelDisk => 'قرص Siegel';

  @override
  String get catalogPresetSimonbrotRelief => 'نقش Simonbrot';

  @override
  String get catalogPresetSinZ2Relief => 'نقش ⁦sin(z²)⁩';

  @override
  String get catalogPresetSineMandelbrotRelief => 'نقش Mandelbrot الجيبي';

  @override
  String get catalogPresetSineRelief => 'نقش الجيب';

  @override
  String get catalogPresetSingularityRelief => 'نقش التفرّد';

  @override
  String get catalogPresetSinhRelief => 'نقش الجيب الزائدي';

  @override
  String get catalogPresetSolarFlare => 'توهّج شمسي';

  @override
  String get catalogPresetSpaceFractalRelief => 'نقش كسيرية الفضاء';

  @override
  String get catalogPresetSpiderRelief => 'نقش العنكبوت';

  @override
  String get catalogPresetSpikyVariant => 'نسخة شائكة';

  @override
  String get catalogPresetSpiralArms => 'أذرع حلزونية';

  @override
  String get catalogPresetSpiralGalaxy => 'مجرّة حلزونية';

  @override
  String get catalogPresetSpiralWeb => 'شبكة حلزونية';

  @override
  String get catalogPresetSplitComplexRelief => 'نقش الأعداد المركّبة المنشطرة';

  @override
  String get catalogPresetSquareLattice => 'شبكة مربعة';

  @override
  String get catalogPresetSquaresMod2 => 'المربعات بترديد 2';

  @override
  String get catalogPresetStoneFold => 'طيّة حجرية';

  @override
  String get catalogPresetStripeRelief => 'نقش الشرائط';

  @override
  String get catalogPresetSwirlTriad => 'ثلاثية الدوّامات';

  @override
  String get catalogPresetSymmetric => 'متناظر';

  @override
  String get catalogPresetSymmetricN3M3 => 'متناظر ⁦(n=3,m=3)⁩';

  @override
  String get catalogPresetTIARelief => 'نقش TIA';

  @override
  String get catalogPresetTalisRelief => 'نقش Talis';

  @override
  String get catalogPresetTangentRelief => 'نقش الظل';

  @override
  String get catalogPresetTanhRelief => 'نقش الظل الزائدي';

  @override
  String get catalogPresetTessarineRelief => 'نقش أعداد Tessarine';

  @override
  String get catalogPresetTetrationRelief => 'نقش تكرار الرفع إلى قوة';

  @override
  String get catalogPresetTheVessel => 'السفينة';

  @override
  String get catalogPresetThreeBasins => 'ثلاثة أحواض';

  @override
  String get catalogPresetThreeRoots => 'ثلاثة جذور';

  @override
  String get catalogPresetToroidalFold => 'طيّة طوقية';

  @override
  String get catalogPresetTrefoilBasins => 'أحواض ثلاثية الأوراق';

  @override
  String get catalogPresetTripleHorn => 'قرن ثلاثي';

  @override
  String get catalogPresetTwinHourglass => 'ساعتان رمليتان توأمان';

  @override
  String get catalogPresetTwoAndHalfRelief => 'نقش اثنين ونصف';

  @override
  String get catalogPresetUndefinedRelief => 'نقش غير معرّف';

  @override
  String get catalogPresetVaseRelief => 'نقش المزهرية';

  @override
  String get catalogPresetVeil => 'ستار';

  @override
  String get catalogPresetVioletCathedral => 'كاتدرائية بنفسجية';

  @override
  String get catalogPresetVioletShell => 'صدفة بنفسجية';

  @override
  String get catalogPresetVirialRelief => 'نقش الفيريال';

  @override
  String get catalogPresetVolcanicAsh => 'رماد بركاني';

  @override
  String get catalogPresetWeierstrassRelief => 'نقش Weierstrass';

  @override
  String get catalogPresetWhiteCore => 'لبّ أبيض';

  @override
  String get catalogPresetWovenShell => 'صدفة منسوجة';

  @override
  String get catalogPresetZetaRelief => 'نقش زيتا';

  @override
  String get catalogPresetZirconZityRelief => 'نقش Zircon Zity';

  @override
  String get catalogTitle34LifeB34S34 => 'حياة الثلاثة أرباع B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'تراص كرات Apollonius ثلاثي الأبعاد';

  @override
  String get catalogTitleAbelianSandpile => 'كومة رمل أبيلية';

  @override
  String get catalogTitleAirplaneJulia => 'مجموعة Julia على شكل طائرة';

  @override
  String get catalogTitleAizawaAttractor => 'جاذب Aizawa';

  @override
  String get catalogTitleAlternatedIteration => 'تكرار بالتناوب';

  @override
  String get catalogTitleAmazingBox => 'الصندوق العجيب';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'تبليط Ammann-Beenker';

  @override
  String get catalogTitleAnnealB4678S35678 => 'التلدين B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'عكس Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'حشوة Apollonius';

  @override
  String get catalogTitleArneodoAttractor => 'جاذب Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'تطبيق قطّة Arnold';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'ألسنة Arnold / تطبيق الدائرة';

  @override
  String get catalogTitleArnouxRauzyFractal => 'كسيرية Arnoux-Rauzy';

  @override
  String get catalogTitleAstralSigilLoom => 'نول الرموز النجمية';

  @override
  String get catalogTitleAstroidFractal => 'كسيرية المنحنى النجمي';

  @override
  String get moduleDla3d => 'تراكم ثلاثي الأبعاد محدود بالانتشار';

  @override
  String get dlaSites => 'المواقع';

  @override
  String get dlaBudget => 'حد الخطوات';

  @override
  String get dlaTruncated => 'بلوغ حد الخطوات';

  @override
  String get mathDla3d =>
      'تلتصق الجسيمات السائرة عشوائيًا عند وجه مجاور على شبكة محدودة.';

  @override
  String get moduleCubicQuaternionJulia => 'جوليا تكعيبية بالرباعيات';

  @override
  String get mathFiniteConstruction => 'بناء محدود، وليس كسيرًا لانهائيًا.';

  @override
  String get mathOrbitSample => 'تُعرض عينة محدودة فقط من مدار واحد.';

  @override
  String get mathSeparatedCircles => 'الدوائر المتجاورة منفصلة وليست متماسة.';

  @override
  String get mathPixelOrbitLimits =>
      'يبدأ من كل بكسل مدار محدود الخطوات. لا تعرض الصورة الجاذب بأكمله.';

  @override
  String get mathSteffensen => 'طريقة ستيفنسن';

  @override
  String get mathElementaryLimits =>
      'تستخدم القاعدتان 90 و150 فقط صيغًا مغلقة. وتستخدم سائر القواعد أنسجة.';

  @override
  String get mathRuleTexture =>
      'يرسم المظلّل نسيجًا إجرائيًا، لا تطوّر هذه القاعدة.';

  @override
  String get mathZetaNewtonLimits =>
      'تقريب لدالة زيتا بعدد محدود من الحدود؛ اللون لا يثبت التقارب';

  @override
  String get mathAizawaLimits =>
      'تعرض الصورة إسقاط ستة مسارات قصيرة محسوبة عدديًا على مستوى.';

  @override
  String get mathRayMarching => 'تتبّع الأشعة بخطوات';

  @override
  String get mathRayMarchingLimits =>
      'يعتمد تتبّع الأشعة بخطوات على تقدير للمسافة مع حدّ ثابت لعدد التكرارات.';

  @override
  String get mathCubicQuaternionLimits =>
      'أخذ عينات بدقة محدودة. قد تختفي التفاصيل الأرفع من خطوة الشعاع.';

  @override
  String get moduleMengerSection => 'مقطع إسفنجة منغر رباعية الأبعاد';

  @override
  String get paramMengerSlice => 'المقطع k';

  @override
  String get mathMengerSection =>
      'في كل مستوى يمكن أن يكون رقم ثلاثي واحد فقط في الوسط على الأكثر. تبقى الزوايا دائمًا. أعد ضبط المشهد إذا بدا فارغًا.';

  @override
  String get moduleBakerMap => 'تحويل الخبّاز (مربع الوحدة)';

  @override
  String get mathBakerLimits =>
      'تمديد وتكديس. يُظهر الأحمر والأخضر الإحداثيات النهائية. تُستبعد النقاط خارج المربع.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'تطبيق Baker / المجال المتجوّل';

  @override
  String get catalogTitleBarnsleyFern => 'سرخس Barnsley';

  @override
  String get catalogTitleBasilicaJulia => 'مجموعة Julia البازيليكية';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'إنتروبيا الأحواض / خريطة عدم اليقين';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'سجادة Bedford-McMullen';

  @override
  String get catalogTitleBenesiFractal => 'كسيرية Benesi';

  @override
  String get catalogTitleBesselZeroField => 'حقل أصفار دالة Bessel';

  @override
  String get catalogTitleBicomplexMandelbrot =>
      'مجموعة Mandelbrot ثنائية التركيب';

  @override
  String get catalogTitleBifurcationDiagramExplorer => 'مستكشف مخطط التشعّب';

  @override
  String get catalogTitleBiomorph => 'شكل حيوي';

  @override
  String get catalogTitleBlaschkeProduct => 'جداء Blaschke';

  @override
  String get catalogTitleBogdanovMap => 'تطبيق Bogdanov';

  @override
  String get catalogTitleBoualiAttractor => 'جاذب Bouali';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'قوة بفرع مختار ⁦z^0.5 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'قوة بفرع مختار ⁦z^1.25 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'قوة بفرع مختار ⁦z^2.7 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'قوة بفرع مختار ⁦z^3.5 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'قوة بفرع مختار ⁦z^4.5 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'قوة بفرع مختار ⁦z^5.5 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'قوة بفرع مختار ⁦z^6.5 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'قوة بفرع مختار ⁦z^7.5 + c⁩';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'قوة بفرع مختار ⁦z^8.5 + c⁩';

  @override
  String get catalogTitleBranchingTree3D => 'شجرة متفرعة ثلاثية الأبعاد';

  @override
  String get catalogTitleBrianSBrain => 'دماغ Brian';

  @override
  String get catalogTitleBroccoliJulia => 'مجموعة Julia على شكل بروكلي';

  @override
  String get catalogTitleBuddhabrotApprox => 'تقريب Buddhabrot';

  @override
  String get catalogTitleBuddhabrotFull => 'مجموعة Buddhabrot الكاملة';

  @override
  String get catalogTitleBuffaloCubic => 'الجاموس التكعيبي';

  @override
  String get catalogTitleBuffaloCubicJulia => 'مجموعة Julia للجاموس التكعيبي';

  @override
  String get catalogTitleBuffaloPower7 => 'الجاموس بالأسّ 7';

  @override
  String get catalogTitleBugsB3567S15678 => 'حشرات B3567/S15678';

  @override
  String get catalogTitleBulbils => 'بصيلات';

  @override
  String get catalogTitleBulletShot => 'طلقة';

  @override
  String get catalogTitleBurkeShawAttractor => 'جاذب Burke-Shaw';

  @override
  String get catalogTitleBurningShip4 => 'السفينة المشتعلة ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'مجموعة Julia للسفينة المشتعلة⁴';

  @override
  String get catalogTitleBurningShip5 => 'السفينة المشتعلة ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'مجموعة Julia للسفينة المشتعلة⁵';

  @override
  String get catalogTitleBurningShip6 => 'السفينة المشتعلة⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'مجموعة Julia للسفينة المشتعلة⁶';

  @override
  String get catalogTitleBurningShipCubicJulia =>
      'مجموعة Julia للسفينة المشتعلة التكعيبية';

  @override
  String get catalogTitleBurningShipD10 => 'السفينة المشتعلة d=10';

  @override
  String get catalogTitleBurningShipD11 => 'السفينة المشتعلة d=11';

  @override
  String get catalogTitleBurningShipD12 => 'السفينة المشتعلة d=12';

  @override
  String get catalogTitleBurningShipD7 => 'السفينة المشتعلة d=7';

  @override
  String get catalogTitleBurningShipD8 => 'السفينة المشتعلة d=8';

  @override
  String get catalogTitleBurningShipD9 => 'السفينة المشتعلة d=9';

  @override
  String get catalogTitleBurningShipJulia => 'مجموعة Julia للسفينة المشتعلة';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'تبليط قطبي لوغاريتمي للسفينة المشتعلة';

  @override
  String get catalogTitleBurningShipPower7 => 'السفينة المشتعلة بالأسّ 7';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'مجموعة Julia للسفينة المشتعلة بالأسّ 7';

  @override
  String get catalogTitleBurningShipZ15 => 'السفينة المشتعلة z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'السفينة المشتعلة z^2.5';

  @override
  String get catalogTitleCactusFractal => 'كسيرية الصبّار';

  @override
  String get catalogTitleCactusJulia => 'مجموعة Julia للصبّار';

  @override
  String get catalogTitleCantorCrossCrystal => 'بلّورة صليب Cantor';

  @override
  String get catalogTitleCantorDust => 'غبار Cantor';

  @override
  String get catalogTitleCantorDust3D => 'غبار Cantor ثلاثي الأبعاد';

  @override
  String get catalogTitleCantorSet => 'مجموعة Cantor';

  @override
  String get catalogTitleCarRoad => 'طريق السيارات';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'مجموعة Julia لبصلة القرنبيط';

  @override
  String get catalogTitleCayleyGraphFractal => 'كسيرية رسم Cayley البياني';

  @override
  String get catalogTitleCelticCubic => 'النمط السلتي التكعيبي';

  @override
  String get catalogTitleCelticCubicJulia => 'مجموعة Julia السلتية التكعيبية';

  @override
  String get catalogTitleCelticHeart => 'قلب سلتي';

  @override
  String get catalogTitleCelticPower7 => 'النمط السلتي بالأسّ 7';

  @override
  String get catalogTitleCentrallySymmetricJulia => 'مجموعة Julia بتناظر مركزي';

  @override
  String get catalogTitleCesaroFractal => 'كسيرية Cesàro';

  @override
  String get catalogTitleChairTiling => 'تبليط الكراسي';

  @override
  String get catalogTitleChebyshevFractal => 'كسيرية Chebyshev';

  @override
  String get catalogTitleChebyshevHalleyParam => 'معامل Chebyshev Halley';

  @override
  String get catalogTitleChebyshevNodalLantern => 'فانوس عُقد Chebyshev';

  @override
  String get catalogTitleChenAttractor => 'جاذب Chen';

  @override
  String get catalogTitleChenLeeAttractor => 'جاذب Chen-Lee';

  @override
  String get catalogTitleChladniNodalField => 'حقل عُقد Chladni';

  @override
  String get catalogTitleChromaticArachnidLattice => 'شبكة عنكبوتية ملوّنة';

  @override
  String get catalogTitleChuaSCircuit => 'دائرة Chua';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'اللفافة المزدوجة لدائرة Chua';

  @override
  String get catalogTitleCircleInversionGasket => 'حشوة قلب الدوائر';

  @override
  String get catalogTitleCircleMapLyapunov => 'أسّ Lyapunov لتطبيق الدائرة';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'تطبيق حافظ للزوايا بتراص الدوائر';

  @override
  String get catalogTitleCliffordArms => 'أذرع Clifford';

  @override
  String get catalogTitleCliffordAttractor => 'جاذب Clifford';

  @override
  String get catalogTitleCliffordButterfly => 'فراشة Clifford';

  @override
  String get catalogTitleCliffordCoral => 'مرجان Clifford';

  @override
  String get catalogTitleCliffordCrystal => 'بلّورة Clifford';

  @override
  String get catalogTitleCliffordDisk => 'قرص Clifford';

  @override
  String get catalogTitleCliffordDunes => 'كثبان Clifford';

  @override
  String get catalogTitleCliffordFan => 'مروحة Clifford';

  @override
  String get catalogTitleCliffordFlame => 'لهب Clifford';

  @override
  String get catalogTitleCliffordFlower => 'زهرة Clifford';

  @override
  String get catalogTitleCliffordGalaxy => 'مجرّة Clifford';

  @override
  String get catalogTitleCliffordHearts => 'قلوب Clifford';

  @override
  String get catalogTitleCliffordInfinity => 'لانهاية Clifford';

  @override
  String get catalogTitleCliffordKnot => 'عقدة Clifford';

  @override
  String get catalogTitleCliffordLace => 'دانتيل Clifford';

  @override
  String get catalogTitleCliffordMist => 'ضباب Clifford';

  @override
  String get catalogTitleCliffordMoth => 'عثّة Clifford';

  @override
  String get catalogTitleCliffordNebula => 'سديم Clifford';

  @override
  String get catalogTitleCliffordOcean => 'محيط Clifford';

  @override
  String get catalogTitleCliffordRibbon => 'شريط Clifford';

  @override
  String get catalogTitleCliffordRose => 'وردة Clifford';

  @override
  String get catalogTitleCliffordScroll => 'لفافة Clifford';

  @override
  String get catalogTitleCliffordShell => 'صدفة Clifford';

  @override
  String get catalogTitleCliffordSpirals => 'حلزونات Clifford';

  @override
  String get catalogTitleCliffordStar => 'نجمة Clifford';

  @override
  String get catalogTitleCliffordSwirl => 'دوّامة Clifford';

  @override
  String get catalogTitleCliffordTendrils => 'محاليق Clifford';

  @override
  String get catalogTitleCliffordTornado => 'إعصار Clifford';

  @override
  String get catalogTitleCliffordTorus => 'طارة Clifford';

  @override
  String get catalogTitleCliffordVeil => 'ستار Clifford';

  @override
  String get catalogTitleCliffordVortex => 'دوّامة مائية Clifford';

  @override
  String get catalogTitleCliffordWeb => 'شبكة Clifford';

  @override
  String get catalogTitleCliffordWhirl => 'دوّار Clifford';

  @override
  String get catalogTitleCoagulationsB378S => 'تخثّرات B378/S';

  @override
  String get catalogTitleCoiledCoil => 'لولب ملتفّ';

  @override
  String get catalogTitleCollatzFractal => 'كسيرية Collatz';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'مقطع Julia لتطبيق Hénon المركّب';

  @override
  String get catalogTitleContusedFields => 'حقول منبعجة';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 =>
      'لعبة الحياة لـ Conway B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'نمو المرجان (ثنائي الأبعاد)';

  @override
  String get catalogTitleCoralGrowth3D => 'نمو المرجان (ثلاثي الأبعاد)';

  @override
  String get catalogTitleCosecantJulia => 'مجموعة Julia بقاطع التمام';

  @override
  String get catalogTitleCosecantMandelbrot => 'مجموعة Mandelbrot بقاطع التمام';

  @override
  String get catalogTitleCoshJulia => 'مجموعة Julia بجيب التمام الزائدي';

  @override
  String get catalogTitleCoshMandelbrot =>
      'مجموعة Mandelbrot بجيب التمام الزائدي';

  @override
  String get catalogTitleCosineJulia => 'مجموعة Julia بجيب التمام';

  @override
  String get catalogTitleCosineMandelbrot => 'مجموعة Mandelbrot بجيب التمام';

  @override
  String get catalogTitleCotangentJulia => 'مجموعة Julia بظل التمام';

  @override
  String get catalogTitleCotangentMandelbrot => 'مجموعة Mandelbrot بظل التمام';

  @override
  String get catalogTitleCoulletAttractor => 'جاذب Coullet';

  @override
  String get catalogTitleCoulletSystem => 'نظام Coullet';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'شبكة تطبيقات لوجستية مقترنة';

  @override
  String get catalogTitleCubeFlake => 'ندفة مكعبة';

  @override
  String get catalogTitleCubicBurningShip => 'السفينة المشتعلة التكعيبية';

  @override
  String get catalogTitleCubicConnectednessLocus => 'موضع الاتصال التكعيبي';

  @override
  String get catalogTitleCurvatureChaosGame => 'لعبة فوضى الانحناء';

  @override
  String get catalogTitleCyclicCA => 'آلة خلوية دورية';

  @override
  String get catalogTitleCyclicCAN16 => 'آلة خلوية دورية (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'آلة خلوية دورية (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton => 'آلة خلوية دورية';

  @override
  String get catalogTitleCyclosorusFern => 'سرخس Cyclosorus';

  @override
  String get catalogTitleDLAApproximation =>
      'تقريب التجمّع المحدود بالانتشار (DLA)';

  @override
  String get catalogTitleDadrasAttractor => 'جاذب Dadras';

  @override
  String get catalogTitleDamagedDoubleBrot => 'الشكل المتضرر من DoubleBrot';

  @override
  String get catalogTitleDampedNewton => 'طريقة Newton المخمّدة';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'ليل ونهار B3678/S34678';

  @override
  String get catalogTitleDayNight => 'ليل ونهار';

  @override
  String get catalogTitleDeJongButterfly => 'فراشة de Jong';

  @override
  String get catalogTitleDeJongCascade => 'شلّال de Jong';

  @override
  String get catalogTitleDeJongClassic => 'نمط تقليدي لـ de Jong';

  @override
  String get catalogTitleDeJongCloud => 'سحابة de Jong';

  @override
  String get catalogTitleDeJongCoral => 'مرجان de Jong';

  @override
  String get catalogTitleDeJongCrescent => 'هلال de Jong';

  @override
  String get catalogTitleDeJongDouble => 'نمط مزدوج لـ de Jong';

  @override
  String get catalogTitleDeJongEye => 'عين de Jong';

  @override
  String get catalogTitleDeJongFiligree => 'زخرفة de Jong';

  @override
  String get catalogTitleDeJongFlame => 'لهب de Jong';

  @override
  String get catalogTitleDeJongFlow => 'تدفّق de Jong';

  @override
  String get catalogTitleDeJongHurricane => 'إعصار de Jong';

  @override
  String get catalogTitleDeJongLeaf => 'ورقة de Jong';

  @override
  String get catalogTitleDeJongMaze => 'متاهة de Jong';

  @override
  String get catalogTitleDeJongMesh => 'شبكة متداخلة لـ de Jong';

  @override
  String get catalogTitleDeJongPeacock => 'طاووس de Jong';

  @override
  String get catalogTitleDeJongPetals => 'بتلات de Jong';

  @override
  String get catalogTitleDeJongRibbon => 'شريط de Jong';

  @override
  String get catalogTitleDeJongSpirals => 'حلزونات de Jong';

  @override
  String get catalogTitleDeJongStorm => 'عاصفة de Jong';

  @override
  String get catalogTitleDeJongWeb => 'شبكة de Jong';

  @override
  String get catalogTitleDeJongWhirlpool => 'دوّامة de Jong';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'عائلة منحنيات de Rham ذاتية التآلف';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'حقل كسيري لدالة إيتا لـ Dedekind';

  @override
  String get catalogTitleDeltoidFractal => 'كسيرية المنحنى الدالي';

  @override
  String get catalogTitleDendriteJulia => 'مجموعة Julia المتغصّنة';

  @override
  String get catalogTitleDendriticTreeJulia => 'مجموعة Julia للشجرة المتغصّنة';

  @override
  String get catalogTitleDequanLiAttractor => 'جاذب Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'انهيار العازل';

  @override
  String get catalogTitleDirichletEta => 'دالة إيتا لـ Dirichlet';

  @override
  String get catalogTitleDodecahedralKIFS => 'نظام KIFS باثني عشر وجهًا';

  @override
  String get catalogTitleDomainColoring => 'تلوين المجال';

  @override
  String get catalogTitleDomainWarpNebula => 'سديم تشويه المجال';

  @override
  String get catalogTitleDotLifeB3S023 => 'حياة النقاط B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'تراص حلزون Doyle';

  @override
  String get catalogTitleDragonCurve => 'منحنى التنين';

  @override
  String get catalogTitleDragonJulia => 'مجموعة Julia للتنين';

  @override
  String get catalogTitleDrighLifeB367S23 => 'حياة Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'كسيرية المثقاب';

  @override
  String get catalogTitleDrosteSpiral => 'حلزون Droste';

  @override
  String get catalogTitleDruidFractal => 'كسيرية الكاهن';

  @override
  String get catalogTitleDualComplexFractal =>
      'كسيرية الأعداد المركّبة المزدوجة';

  @override
  String get catalogTitleDualQuaternionJulia =>
      'مجموعة Julia للرباعيات المزدوجة';

  @override
  String get catalogTitleDualSubstitutionTiling => 'تبليط بالاستبدال المزدوج';

  @override
  String get catalogTitleDuckyFractal => 'كسيرية البطّة';

  @override
  String get catalogTitleDuffingMap => 'تطبيق Duffing';

  @override
  String get catalogTitleDuffingOscillatorForced => 'مذبذب Duffing القسري';

  @override
  String get catalogTitleEaten => 'شكل متآكل';

  @override
  String get catalogTitleEdenGrowthModel => 'نموذج نمو Eden';

  @override
  String get catalogTitleEightLifeB3S238 => 'حياة الثمانية B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'كسيرية Eisenstein';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'حقل معياري لمتسلسلة Eisenstein';

  @override
  String get catalogTitleElephantValleyJulia => 'مجموعة Julia لوادي الفيلة';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'مجموعة Mandelbrot بالجمع الأُسّي';

  @override
  String get catalogTitleExponentialFractal => 'كسيرية أُسّية';

  @override
  String get catalogTitleExponentialJulia => 'مجموعة Julia الأُسّية';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'طبقة الأشعة الخارجية / خطوط تساوي الجهد';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'تطبيق Chirikov القياسي';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'مصيدة المدار: صليب';

  @override
  String get catalogTitleFareyDiagram => 'مخطط Farey';

  @override
  String get catalogTitleFatouDustJulia => 'مجموعة Julia لغبار Fatou';

  @override
  String get catalogTitleFatouExponential => 'دالة Fatou الأُسّية';

  @override
  String get catalogTitleFatouSet => 'مجموعة Fatou';

  @override
  String get catalogTitleFeatherFractal => 'كسيرية الريشة';

  @override
  String get catalogTitleFeatherJulia => 'مجموعة Julia للريشة';

  @override
  String get catalogTitleFeigenbaumLogisticMap => 'تطبيق Feigenbaum اللوجستي';

  @override
  String get catalogTitleFibonacciConeBloom => 'تفتّح مخروط Fibonacci';

  @override
  String get catalogTitleFibonacciSpiralFractal => 'كسيرية حلزون Fibonacci';

  @override
  String get catalogTitleFibonacciWordFractal => 'كسيرية كلمة Fibonacci';

  @override
  String get catalogTitleFiligreeJulia => 'مجموعة Julia المزخرفة';

  @override
  String get catalogTitleFishFractal => 'كسيرية السمكة';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'كسيرية تكرار النقطة الثابتة';

  @override
  String get catalogTitleFlockB3S12 => 'سرب B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'مجموعة Julia للزهرة';

  @override
  String get catalogTitleFlyingBirdJulia => 'مجموعة Julia للطائر المحلّق';

  @override
  String get catalogTitleFordCircles => 'دوائر Ford';

  @override
  String get catalogTitleFordCirclesCayleyDisc => 'دوائر Ford (قرص Cayley)';

  @override
  String get catalogTitleForestFireCA => 'آلة خلوية لحريق الغابة';

  @override
  String get catalogTitleForestFireModel => 'نموذج حريق الغابة';

  @override
  String get catalogTitleFourWingAttractor => 'جاذب رباعي الأجنحة';

  @override
  String get catalogTitleFourWingChaotic => 'نظام فوضوي رباعي الأجنحة';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'تحوّل زخرفة رباعية التناظر';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'هوائي كسيري / Minkowski / شجرة H';

  @override
  String get catalogTitleFractalCanopy => 'مظلّة كسيرية';

  @override
  String get catalogTitleFractalDream => 'حلم كسيري';

  @override
  String get catalogTitleFractalFlame => 'لهب كسيري';

  @override
  String get catalogTitleFractalFlameV0Linear => 'لهب كسيري V0 — خطّي';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic => 'لهب كسيري V10 — زائدي';

  @override
  String get catalogTitleFractalFlameV11Diamond => 'لهب كسيري V11 — ماسة';

  @override
  String get catalogTitleFractalFlameV12Ex => 'لهب كسيري V12 — Ex';

  @override
  String get catalogTitleFractalFlameV13Julia => 'لهب كسيري V13 — Julia';

  @override
  String get catalogTitleFractalFlameV14Bent => 'لهب كسيري V14 — منحني';

  @override
  String get catalogTitleFractalFlameV15Waves => 'لهب كسيري V15 — أمواج';

  @override
  String get catalogTitleFractalFlameV16Fisheye => 'لهب كسيري V16 — عين السمكة';

  @override
  String get catalogTitleFractalFlameV17Popcorn => 'لهب كسيري V17 — فشار';

  @override
  String get catalogTitleFractalFlameV18Exponential => 'لهب كسيري V18 — أُسّي';

  @override
  String get catalogTitleFractalFlameV19Power => 'لهب كسيري V19 — قوة';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal => 'لهب كسيري V1 — جيبي';

  @override
  String get catalogTitleFractalFlameV20Cosine => 'لهب كسيري V20 — جيب التمام';

  @override
  String get catalogTitleFractalFlameV21Rings => 'لهب كسيري V21 — حلقات';

  @override
  String get catalogTitleFractalFlameV22Fan => 'لهب كسيري V22 — مروحة';

  @override
  String get catalogTitleFractalFlameV23Blob => 'لهب كسيري V23 — كتلة';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'لهب كسيري V24 — PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 => 'لهب كسيري V25 — مروحة 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 => 'لهب كسيري V26 — حلقات 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish =>
      'لهب كسيري V27 — عين السمكة المعكوسة';

  @override
  String get catalogTitleFractalFlameV28Bubble => 'لهب كسيري V28 — فقاعة';

  @override
  String get catalogTitleFractalFlameV29Cylinder => 'لهب كسيري V29 — أسطوانة';

  @override
  String get catalogTitleFractalFlameV2Spherical => 'لهب كسيري V2 — كروي';

  @override
  String get catalogTitleFractalFlameV30Perspective => 'لهب كسيري V30 — منظور';

  @override
  String get catalogTitleFractalFlameV31Noise => 'لهب كسيري V31 — ضجيج';

  @override
  String get catalogTitleFractalFlameV32JuliaN => 'لهب كسيري V32 — JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'لهب كسيري V33 — JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur => 'لهب كسيري V34 — تمويه';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'لهب كسيري V35 — تمويه غاوسي';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'لهب كسيري V36 — تمويه شعاعي';

  @override
  String get catalogTitleFractalFlameV37Pie => 'لهب كسيري V37 — قطاع دائري';

  @override
  String get catalogTitleFractalFlameV38Ngon => 'لهب كسيري V38 — مضلع';

  @override
  String get catalogTitleFractalFlameV39Curl => 'لهب كسيري V39 — تجعّد';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'لهب كسيري V3 — دوّامة';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'لهب كسيري V40 — مستطيلات';

  @override
  String get catalogTitleFractalFlameV4Horseshoe => 'لهب كسيري V4 — حدوة حصان';

  @override
  String get catalogTitleFractalFlameV5Polar => 'لهب كسيري V5 — قطبي';

  @override
  String get catalogTitleFractalFlameV6Handkerchief => 'لهب كسيري V6 — منديل';

  @override
  String get catalogTitleFractalFlameV7Heart => 'لهب كسيري V7 — قلب';

  @override
  String get catalogTitleFractalFlameV8Disc => 'لهب كسيري V8 — قرص';

  @override
  String get catalogTitleFractalFlameV9Spiral => 'لهب كسيري V9 — حلزون';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'منحنيات الاستيفاء الكسيري';

  @override
  String get catalogTitleFractalInterpolationRelief => 'نقش الاستيفاء الكسيري';

  @override
  String get catalogTitleFractalSpirograph => 'رسم كسيري بالتروس';

  @override
  String get catalogTitleFractalTalbotCarpet => 'سجادة Talbot الكسيرية';

  @override
  String get catalogTitleFractalTerrainNoise => 'ضجيج التضاريس الكسيرية';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'تطبيق جيب التمام المركّب الكسري';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'ناسخ Fredkin B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'مجموعة حدّية فوشية / شبه فوشية';

  @override
  String get catalogTitleGalaxyJulia => 'مجموعة Julia للمجرّة';

  @override
  String get catalogTitleGammaFractal => 'كسيرية غاما';

  @override
  String get catalogTitleGaussMap => 'تطبيق Gauss';

  @override
  String get catalogTitleGaussianPrimeLattice => 'شبكة أعداد Gauss الأولية';

  @override
  String get catalogTitleGeneralizedMcMullen => 'مجموعة McMullen المعمّمة';

  @override
  String get catalogTitleGenesioTesiAttractor => 'جاذب Genesio-Tesi';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'آلة Gerhardt-Schuster-Tyson الخلوية';

  @override
  String get catalogTitleGingerbreadmanMap => 'تطبيق رجل الزنجبيل';

  @override
  String get catalogTitleGloboToroidAttractor => 'جاذب Globo-Toroid';

  @override
  String get catalogTitleGlynnFractal => 'كسيرية Glynn';

  @override
  String get catalogTitleGnarlB1S1 => 'عقدة خشبية B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'التنين الذهبي';

  @override
  String get catalogTitleGosperCurve => 'منحنى Gosper';

  @override
  String get catalogTitleGossamerJulia => 'مجموعة Julia بخيوط رقيقة';

  @override
  String get catalogTitleGrainyJulia => 'مجموعة Julia الحُبيبية';

  @override
  String get catalogTitleGrayScottRd => 'التفاعل والانتشار وفق Gray Scott';

  @override
  String get catalogTitleGreekCrossFractal => 'كسيرية الصليب اليوناني';

  @override
  String get catalogTitleGreenbergHastingsCA =>
      'آلة Greenberg-Hastings الخلوية';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'فراشة Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCoralReef => 'شعاب مرجان Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraCrown => 'تاج Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'زهور Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'مجرّة Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'قنديل بحر Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLace => 'دانتيل Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraLamp => 'مصباح Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraMap => 'تطبيق Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'أخطبوط Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'طاووس Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'مروحة Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'قنفذ بحر Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraShell => 'صدفة Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'جماجم Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'حلزونات Gumowski-Mira';

  @override
  String get catalogTitleGumowskiMiraStorm => 'عاصفة Gumowski-Mira';

  @override
  String get catalogTitleGyroidEchoReliquary => 'صندوق ذخائر الصدى اللولبي';

  @override
  String get catalogTitleHTree => 'شجرة H';

  @override
  String get catalogTitleHadleyCirculation => 'دوران Hadley';

  @override
  String get catalogTitleHalfMix23 => 'مزيج متساوٍ ⁦2+3⁩';

  @override
  String get catalogTitleHalleySFractal => 'كسيرية Halley';

  @override
  String get catalogTitleHalvorsenAttractor => 'جاذب Halvorsen';

  @override
  String get catalogTitleHeartFractal => 'كسيرية القلب';

  @override
  String get catalogTitleHeartJulia => 'مجموعة Julia للقلب';

  @override
  String get catalogTitleHenonHeilesEscapeBasins => 'أحواض إفلات Hénon–Heiles';

  @override
  String get catalogTitleThreeplyMap => 'تطبيق Threeply';

  @override
  String get catalogTitleHenonMap => 'تطبيق Hénon';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'حلقة Herman / نطاق Fatou الطوقي';

  @override
  String get catalogTitleHermiteFractal => 'كسيرية Hermite';

  @override
  String get catalogTitleHexaflake => 'ندفة سداسية';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor => 'جاذب خفي فائق الفوضى';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'عائلة أحواض الجذور من رتب عليا';

  @override
  String get catalogTitleHilbertCurve => 'منحنى Hilbert';

  @override
  String get catalogTitleHitomezashiStitching => 'تطريز Hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'آلة الخليط';

  @override
  String get catalogTitleHodgepodgeMachineSpiral => 'آلة الخليط (حلزونية)';

  @override
  String get catalogTitleHofstadterButterfly => 'فراشة Hofstadter';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'حياة العسل B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'جاذب Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'كسيرية Householder';

  @override
  String get catalogTitleHydrogenOrbital => 'مدار الهيدروجين';

  @override
  String get catalogTitleHyperbolicChaosGame => 'لعبة الفوضى الزائدية';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'مجموعة Mandelbrot بجيب التمام الزائدي';

  @override
  String get catalogTitleHyperbolicJulia => 'مجموعة Julia الزائدية';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'مجموعة Mandelbrot بالجيب الزائدي';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'مجموعة Mandelbrot بالظل الزائدي';

  @override
  String get catalogTitleHyperbolicTiling => 'تبليط زائدي';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'طريقة Newton للأعداد فائقة التركيب (الرباعيات ⁦z³ - 1⁩)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'كرات جليد B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'نظام KIFS بعشرين وجهًا';

  @override
  String get catalogTitleIcosidodecahedralKIFS =>
      'نظام KIFS بعشرين وجهًا مثلثًا واثني عشر خماسيًا';

  @override
  String get catalogTitleIkedaMap => 'تطبيق Ikeda';

  @override
  String get catalogTitleImplicitAffineFractalSurface => 'سطح كسيري تآلفي ضمني';

  @override
  String get catalogTitleInfinityJulia => 'مجموعة Julia للانهاية';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'الحياة المعكوسة B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'معكوس Mandelbrot';

  @override
  String get catalogTitleInverseQuadratic => 'تربيعي معكوس';

  @override
  String get catalogTitleInversionFoldLattice => 'شبكة الطي بالقلب';

  @override
  String get catalogTitleInversiveLimitSet3D =>
      'مجموعة حدّية بالقلب ثلاثية الأبعاد';

  @override
  String get catalogTitleInvertedMengerSponge => 'إسفنجة Menger المقلوبة';

  @override
  String get catalogTitleJacobiSn => 'دالة Jacobi Sn';

  @override
  String get catalogTitleJacobiThetaFunctionField => 'حقل دالة ثيتا لـ Jacobi';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'مكعب القدس (مقطع عرضي ثنائي الأبعاد)';

  @override
  String get catalogTitleJerusalemCube3D => 'مكعب القدس ثلاثي الأبعاد';

  @override
  String get catalogTitleJuliaDEGlow => 'توهّج Julia بتقدير المسافة';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'تبليط Julia القطبي اللوغاريتمي';

  @override
  String get catalogTitleJumpingJackJulia => 'مجموعة Julia للمهرّج القافز';

  @override
  String get catalogTitleKIFSMengerSponge => 'إسفنجة Menger بنظام KIFS';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'رباعي أوجه Sierpiński بنظام KIFS';

  @override
  String get catalogTitleKIFSSnowflake3D =>
      'ندفة ثلج ثلاثية الأبعاد بنظام KIFS';

  @override
  String get catalogTitleKaleidoscopeBasic => 'مشكال بسيط';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'بلّورة المشكال';

  @override
  String get catalogTitleKaleidoscopeFlower => 'زهرة المشكال';

  @override
  String get catalogTitleKaleidoscopeFractal => 'كسيرية المشكال';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'مشكال هندسي';

  @override
  String get catalogTitleKaleidoscopeJewel => 'جوهرة المشكال';

  @override
  String get catalogTitleKaleidoscopeJulia => 'مجموعة Julia المشكالية';

  @override
  String get catalogTitleKaleidoscopeMandala => 'ماندالا المشكال';

  @override
  String get catalogTitleKaleidoscopeNebula => 'سديم المشكال';

  @override
  String get catalogTitleKaleidoscopeRays => 'أشعة المشكال';

  @override
  String get catalogTitleKaleidoscopeRing => 'حلقة المشكال';

  @override
  String get catalogTitleKaleidoscopeRosette => 'وردة المشكال';

  @override
  String get catalogTitleKaleidoscopeSnowflake => 'ندفة ثلج المشكال';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'حلزون المشكال';

  @override
  String get catalogTitleKaleidoscopeStar => 'نجمة المشكال';

  @override
  String get catalogTitleKaleidoscopeWave => 'موجة المشكال';

  @override
  String get catalogTitleKaliMandala => 'ماندالا Kali';

  @override
  String get catalogTitleKickedHarperResonanceWeb => 'شبكة رنين Harper النبضي';

  @override
  String get catalogTitleKickedRotator => 'دوّار نبضي';

  @override
  String get catalogTitleKlausmeierVegetation => 'غطاء Klausmeier النباتي';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'حقل معياري لثابت Klein ‏j';

  @override
  String get catalogTitleKleinianLimitSet => 'مجموعة Klein الحدّية';

  @override
  String get catalogTitleKleinianSchottkyNecklace => 'قلادة Klein / Schottky';

  @override
  String get catalogTitleKochAntiSnowflake => 'ندفة Koch المضادّة';

  @override
  String get catalogTitleKochSnowflake => 'ندفة Koch الثلجية';

  @override
  String get catalogTitleLSystemPlantsTrees => 'نباتات وأشجار بنظام L';

  @override
  String get catalogTitleLaceworkJulia => 'مجموعة Julia الدانتيلية';

  @override
  String get catalogTitleLacunaryNaturalBoundary => 'حدّ طبيعي كثير الفجوات';

  @override
  String get catalogTitleLaguerreFractal => 'كسيرية Laguerre';

  @override
  String get catalogTitleLambdaFractal => 'كسيرية لامبدا';

  @override
  String get catalogTitleLambdaWFractal => 'كسيرية لامبدا W';

  @override
  String get catalogTitleLandRushB35S234578 => 'تهافت على الأرض B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'نملة Langton';

  @override
  String get catalogTitleLattesMapJuliaSet => 'مجموعة Julia لتطبيق Lattès';

  @override
  String get catalogTitleLegendreFractal => 'كسيرية Legendre';

  @override
  String get catalogTitleLevyCCurve => 'منحنى Lévy على شكل C';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'رحلة Lévy / مسارات براونية';

  @override
  String get catalogTitleLevyTapestry => 'نسيج Lévy';

  @override
  String get catalogTitleLichtenbergGrowth => 'نمو Lichtenberg';

  @override
  String get catalogTitleLifeLikeB0123S => 'شبيهة بلعبة الحياة B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'شبيهة بلعبة الحياة B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'شبيهة بلعبة الحياة B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'شبيهة بلعبة الحياة B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'شبيهة بلعبة الحياة B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'شبيهة بلعبة الحياة B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'شبيهة بلعبة الحياة B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'شبيهة بلعبة الحياة B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'شبيهة بلعبة الحياة B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'شبيهة بلعبة الحياة B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'شبيهة بلعبة الحياة B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'شبيهة بلعبة الحياة B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'شبيهة بلعبة الحياة B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'شبيهة بلعبة الحياة B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'شبيهة بلعبة الحياة B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'شبيهة بلعبة الحياة B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'شبيهة بلعبة الحياة B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'شبيهة بلعبة الحياة B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'حياة بلا موت B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'مجموعة Julia للبرق';

  @override
  String get catalogTitleLiuChaoticSystem => 'نظام Liu الفوضوي';

  @override
  String get catalogTitleLiuChenAttractor => 'جاذب Liu-Chen';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'عِش حرًا أو مُت B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => 'كسيرية الحلزون اللوغاريتمي';

  @override
  String get catalogTitleLogisticLyapunov => 'أسّ Lyapunov اللوجستي';

  @override
  String get catalogTitleLongLifeB345S5 => 'حياة طويلة B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'جاذب Lorenz (ثنائي الأبعاد)';

  @override
  String get catalogTitleLorenzSystem => 'نظام Lorenz';

  @override
  String get catalogTitleLoziClassic => 'نمط Lozi التقليدي';

  @override
  String get catalogTitleLoziCompact => 'نمط Lozi المدمج';

  @override
  String get catalogTitleLoziEdge => 'حافة Lozi';

  @override
  String get catalogTitleLoziMap => 'تطبيق Lozi';

  @override
  String get catalogTitleLoziSaddle => 'سرج Lozi';

  @override
  String get catalogTitleLoziStrange => 'نمط Lozi الغريب';

  @override
  String get catalogTitleLoziWide => 'نمط Lozi الواسع';

  @override
  String get catalogTitleLuChenAttractor => 'جاذب Lu-Chen';

  @override
  String get catalogTitleLuSystem => 'نظام Lü';

  @override
  String get catalogTitleLuminousFoldLattice => 'شبكة طيّات مضيئة';

  @override
  String get catalogTitleLyapunovFractal => 'كسيرية Lyapunov';

  @override
  String get catalogTitleMagnetFractalTypeI => 'كسيرية المغناطيس (النوع I)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'كسيرية المغناطيس (النوع II)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'كسيرية المغناطيس (النوع III)';

  @override
  String get catalogTitleMagnetTypeI => 'المغناطيس من النوع I';

  @override
  String get catalogTitleMagneticPendulum => 'البندول المغناطيسي';

  @override
  String get catalogTitleManAirFire => 'إنسان وهواء ونار';

  @override
  String get catalogTitleMandelJuliaDual => 'ثنائية Mandel وJulia';

  @override
  String get catalogTitleMandelStepEscape => 'إفلات Mandel المرحلي';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'مجموعة Mandelbar التكعيبية (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion => 'قلب شكل Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg => 'متوسط انحناء Mandelbrot';

  @override
  String get catalogTitleMandelbrotDEGlow => 'توهّج Mandelbrot بتقدير المسافة';

  @override
  String get catalogTitleMandelbrotHardgrad => 'تدرّج Mandelbrot الحاد';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'تبليط Mandelbrot القطبي اللوغاريتمي';

  @override
  String get catalogTitleMandelbrotMix152 => 'مزيج Mandelbrot ⁦1.5+2⁩';

  @override
  String get catalogTitleMandelbrotMix22 => 'مزيج Mandelbrot ⁦2-2⁩';

  @override
  String get catalogTitleMandelbrotMix225 => 'مزيج Mandelbrot ⁦2+2.5⁩';

  @override
  String get catalogTitleMandelbrotMix23 => 'مزيج Mandelbrot ⁦2+3⁩';

  @override
  String get catalogTitleMandelbrotMix24 => 'مزيج Mandelbrot ⁦2+4⁩';

  @override
  String get catalogTitleMandelbrotMix3234 => 'مزيج Mandelbrot الثلاثي ⁦2+3+4⁩';

  @override
  String get catalogTitleMandelbrotMix3246 => 'مزيج Mandelbrot الثلاثي ⁦2+4+6⁩';

  @override
  String get catalogTitleMandelbrotMix3357 => 'مزيج Mandelbrot الثلاثي ⁦3+5+7⁩';

  @override
  String get catalogTitleMandelbrotMix34 => 'مزيج Mandelbrot ⁦3+4⁩';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'مزيج Mandelbrot الثلاثي المتوازن';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'مزيج Mandelbrot الثلاثي الكسري';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'مزيج Mandelbrot الثلاثي بذيل معكوس';

  @override
  String get catalogTitleMandelbrotMixJulia23 => 'مزيج Mandelbrot وJulia ⁦2+3⁩';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'مزيج Mandelbrot وJulia المتغصّن';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'مصيدة مدار Mandelbrot';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'سجادة ترشيح Mandelbrot';

  @override
  String get catalogTitleMandelbrotSimple => 'مجموعة Mandelbrot البسيطة';

  @override
  String get catalogTitleMandelbrotStripeAverage => 'متوسط شرائط Mandelbrot';

  @override
  String get catalogTitleMandelbrotTex => 'نسيج Mandelbrot';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'قلائد Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'كسيرية Manowar';

  @override
  String get catalogTitleMartinHopalongClassic =>
      'نمط Martin Hopalong التقليدي';

  @override
  String get catalogTitleMartinHopalongCloud => 'سحابة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongCrystal => 'بلّورة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongDiamond => 'ماسة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'مجرّة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongMosaic => 'فسيفساء Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongRosette => 'وردة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpider => 'عنكبوت Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongSpiral => 'حلزون Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongStorm => 'عاصفة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongTight => 'نمط ضيّق لـ Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongVortex => 'دوّامة Martin Hopalong';

  @override
  String get catalogTitleMartinHopalongWide => 'نمط واسع لـ Martin Hopalong';

  @override
  String get catalogTitleMatrixLogisticSpectrum => 'الطيف اللوجستي للمصفوفة';

  @override
  String get catalogTitleMazeB3S12345 => 'متاهة B3/S12345';

  @override
  String get catalogTitleMazeCA => 'آلة المتاهة الخلوية';

  @override
  String get catalogTitleMazeJulia => 'مجموعة Julia للمتاهة';

  @override
  String get catalogTitleMazeWithMiceB37S12345 => 'متاهة بفئران B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'تطبيق McMullen';

  @override
  String get catalogTitleMcWorterSPentigree => 'زخرفة McWorter الخماسية';

  @override
  String get catalogTitleMedusaJulia => 'مجموعة Julia لـ Medusa';

  @override
  String get catalogTitleMengerCross3D => 'صليب Menger ثلاثي الأبعاد';

  @override
  String get catalogTitleMengerGeode => 'تجويف Menger البلّوري';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'إسفنجة Menger (مقطع عرضي ثنائي الأبعاد)';

  @override
  String get catalogTitleMengerSponge3DSlice =>
      'إسفنجة Menger (مقطع ثلاثي الأبعاد)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'مجموعة Julia للجيب الميرومورفي ⁦(z·sin z)⁩';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'نموذج Mimura-Murray للمفترس والفريسة';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'علامة استفهام Minkowski / ‏Stern-Brocot';

  @override
  String get catalogTitleMixDegenerateMandelbrot => 'مزيج منحلّ (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'عشّ صدى Möbius';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'زاوية دوران Möbius ‏0.7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'مجموعة Julia لتحويل Möbius';

  @override
  String get catalogTitleModularTimesTable => 'جدول ضرب بترديد عدد';

  @override
  String get catalogTitleMondrianSubdivision => 'تقسيم Mondrian';

  @override
  String get catalogTitleMooreCurve => 'منحنى Moore';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'جاذب Moore-Spiegel';

  @override
  String get catalogTitleMoselySnowflake => 'ندفة Mosely الثلجية';

  @override
  String get catalogTitleMoselySnowflakeHeavier => 'ندفة Mosely الثلجية (أثقل)';

  @override
  String get catalogTitleMoveB368S245 => 'حركة B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'شلال بلازما متعدد الكسيريات';

  @override
  String get catalogTitleMultiminSlice00 => 'مقطع Multimin ‏0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'مقطع Multimin ‏30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'مقطع Multimin ‏45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'مقطع Multimin ‏90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'مقطع Multirot التكعيبي';

  @override
  String get catalogTitleMultirotSixPlaneCut => 'مقطع Multirot بستة مستويات';

  @override
  String get catalogTitleNearBoundaryJulia => 'مجموعة Julia قرب الحدود';

  @override
  String get catalogTitleNearElephantJulia => 'مجموعة Julia قرب الفيل';

  @override
  String get catalogTitleNebulabrotApprox => 'تقريب Nebulabrot';

  @override
  String get catalogTitleNewtonCosineEscape => 'إفلات Newton بجيب التمام';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'خطوط انسياب تدفّق Newton';

  @override
  String get catalogTitleNewtonFractalZ31 => 'كسيرية Newton ⁦(z³ - 1)⁩';

  @override
  String get catalogTitleNewtonFractalZ41 => 'كسيرية Newton ⁦(z⁴ - 1)⁩';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'جاذب Newton-Leipnik';

  @override
  String get catalogTitleNewtonParameterPlane => 'مستوى معاملات Newton';

  @override
  String get catalogTitleNorthernLightJulia => 'مجموعة Julia للشفق الشمالي';

  @override
  String get catalogTitleNoseHooverAttractor => 'جاذب Nosé-Hoover';

  @override
  String get catalogTitleNovaCubic => 'مجموعة Nova التكعيبية';

  @override
  String get catalogTitleNovaCubicJulia => 'مجموعة Julia لـ Nova التكعيبية';

  @override
  String get catalogTitleNovaDegree5 => 'مجموعة Nova من الدرجة الخامسة';

  @override
  String get catalogTitleNovaDegree5Julia =>
      'مجموعة Julia لـ Nova من الدرجة الخامسة';

  @override
  String get catalogTitleOctahedralCrystalBloom => 'تفتّح بلّورة ثمانية الأوجه';

  @override
  String get catalogTitleOctahedronFlake => 'ندفة ثمانية الأوجه';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'مصيدة المدار: منحنى تدحرج داخلي بثلاث نقاط حادة';

  @override
  String get catalogTitleOrbitTrap5PointStar => 'مصيدة المدار: نجمة خماسية';

  @override
  String get catalogTitleOrbitTrapAstroid => 'مصيدة المدار: منحنى نجمي';

  @override
  String get catalogTitleOrbitTrapCardioid => 'مصيدة المدار: منحنى قلبي';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'مصيدة المدار: سيقان Pickover الدائرية';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'مصيدة المدار: تركيب متعدد الأشكال';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'مصيدة المدار: حلقات متّحدة المركز';

  @override
  String get catalogTitleOrbitTrapCross => 'مصيدة المدار: صليب';

  @override
  String get catalogTitleOrbitTrapEpicycloid =>
      'مصيدة المدار: منحنى تدحرج خارجي';

  @override
  String get catalogTitleOrbitTrapFieldLines => 'مصيدة المدار: خطوط الحقل';

  @override
  String get catalogTitleOrbitTrapHeartCurve => 'مصيدة المدار: منحنى القلب';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'مصيدة المدار: شبكة سداسية';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'مصيدة المدار: خط المحور التخيلي';

  @override
  String get catalogTitleOrbitTrapLemniscate => 'مصيدة المدار: منحنى اللانهاية';

  @override
  String get catalogTitleOrbitTrapLimacon =>
      'مصيدة المدار: منحنى الحلزون الدائري';

  @override
  String get catalogTitleOrbitTrapPoint => 'مصيدة المدار: نقطة';

  @override
  String get catalogTitleOrbitTrapPointCustom => 'مصيدة المدار: نقطة مخصّصة';

  @override
  String get catalogTitleOrbitTrapPointOrigin => 'مصيدة المدار: نقطة الأصل';

  @override
  String get catalogTitleOrbitTrapRealAxisLine =>
      'مصيدة المدار: خط المحور الحقيقي';

  @override
  String get catalogTitleOrbitTrapRing => 'مصيدة المدار: حلقة';

  @override
  String get catalogTitleOrbitTrapRoseCurve => 'مصيدة المدار: منحنى الوردة';

  @override
  String get catalogTitleOrbitTrapSpiral => 'مصيدة المدار: حلزون';

  @override
  String get catalogTitleOrbitTrapSquare => 'مصيدة المدار: مربع';

  @override
  String get catalogTitleOrbitTrapSquareLattice => 'مصيدة المدار: شبكة مربعة';

  @override
  String get catalogTitleOrbitTrapTextA => 'مصيدة المدار: الحرف A';

  @override
  String get catalogTitleOrbitTrapTextM => 'مصيدة المدار: الحرف M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'طريقة Ostrowski المربعة (الرتبة 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli =>
      'حلقات Mandelbrot بالأعداد ذات الأساس p';

  @override
  String get catalogTitlePaperfoldingCurveAtlas => 'أطلس منحنيات طيّ الورق';

  @override
  String get catalogTitlePappusChain => 'سلسلة Pappus';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'مجموعة Julia للبتلة المكافئة (Leau-Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'كسيريات الأعداد لـ Pascal وUlam';

  @override
  String get catalogTitlePeanoCurve => 'منحنى Peano';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'حياة المشاة B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'تبليط Penrose ‏(P3)';

  @override
  String get catalogTitlePentaflake => 'ندفة خماسية';

  @override
  String get catalogTitlePercolationCluster => 'عنقود الترشيح';

  @override
  String get catalogTitlePeriod3Julia => 'مجموعة Julia بدورة 3';

  @override
  String get catalogTitlePeriod4Julia => 'مجموعة Julia بدورة 4';

  @override
  String get catalogTitlePeriod5Julia => 'مجموعة Julia بدورة 5';

  @override
  String get catalogTitlePeriod6Julia => 'مجموعة Julia بدورة 6';

  @override
  String get catalogTitlePeriod7Julia => 'مجموعة Julia بدورة 7';

  @override
  String get catalogTitlePeriod8Julia => 'مجموعة Julia بدورة 8';

  @override
  String get catalogTitlePeriod9Julia => 'مجموعة Julia بدورة 9';

  @override
  String get catalogTitlePerpBSCubicJulia =>
      'مجموعة Julia للسفينة المشتعلة التكعيبية العمودية';

  @override
  String get catalogTitlePerpendicularBS4 => 'السفينة المشتعلة العمودية⁴';

  @override
  String get catalogTitlePerpendicularBS5 => 'السفينة المشتعلة العمودية⁵';

  @override
  String get catalogTitlePerpendicularBSCubic =>
      'السفينة المشتعلة التكعيبية العمودية';

  @override
  String get catalogTitlePerpendicularBSJulia =>
      'مجموعة Julia للسفينة المشتعلة العمودية';

  @override
  String get catalogTitlePerpendicularBuffalo => 'الجاموس العمودي';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'السفينة المشتعلة العمودية';

  @override
  String get catalogTitlePerpendicularCeltic => 'النمط السلتي العمودي';

  @override
  String get catalogTitlePerpendicularCelticCubic =>
      'النمط السلتي التكعيبي العمودي';

  @override
  String get catalogTitlePerpendicularJulia => 'مجموعة Julia العمودية';

  @override
  String get catalogTitlePerpendicularMandelbrot =>
      'مجموعة Mandelbrot العمودية';

  @override
  String get catalogTitlePerpendicularShipJulia =>
      'مجموعة Julia للسفينة العمودية';

  @override
  String get catalogTitlePeterDeJongAttractor => 'جاذب Peter de Jong';

  @override
  String get catalogTitlePhasePortrait => 'مخطط الطور';

  @override
  String get catalogTitlePhoenixD2 => 'مجموعة Phoenix ‏d=2';

  @override
  String get catalogTitlePhoenixD3 => 'مجموعة Phoenix ‏d=3';

  @override
  String get catalogTitlePhoenixD4 => 'مجموعة Phoenix ‏d=4';

  @override
  String get catalogTitlePhoenixJulia => 'مجموعة Julia لـ Phoenix';

  @override
  String get catalogTitlePickoverBiomorph => 'شكل Pickover الحيوي';

  @override
  String get catalogTitlePinwheelTiling => 'تبليط المروحة';

  @override
  String get catalogTitlePlowWorldB378S012345678 =>
      'عالم الحراثة B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'تبليط قرص Poincaré';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'هجين Pola-Sierpiński';

  @override
  String get catalogTitlePolarCowlick => 'خصلة قطبية';

  @override
  String get catalogTitlePolygonWhirlPentagon => 'دوّامة المضلعات (خماسي)';

  @override
  String get catalogTitlePolygonWhirlSquare => 'دوّامة المضلعات (مربع)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'حقل Julia لدالة متعدد اللوغاريتمات';

  @override
  String get catalogTitlePopcornFractal => 'كسيرية الفشار';

  @override
  String get catalogTitlePowerSumFractal => 'كسيرية مجموع القوى';

  @override
  String get catalogTitlePrison => 'السجن';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'رقعة Prouhet الثلاثية';

  @override
  String get catalogTitlePseudoKleinian => 'محاكاة مجموعة Klein';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'حياة زائفة B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'كرة الألغاز';

  @override
  String get catalogTitlePythagorasCubeTree => 'شجرة مكعبات Pythagoras';

  @override
  String get catalogTitlePythagoreanTree => 'شجرة Pythagoras';

  @override
  String get catalogTitleQExponentialJuliaField =>
      'حقل Julia للدالة الأُسّية بمعامل q';

  @override
  String get catalogTitleQiChaoticSystem => 'نظام Qi الفوضوي';

  @override
  String get catalogTitleQiChenAttractor => 'جاذب Qi-Chen';

  @override
  String get catalogTitleQuadraticKochIsland => 'جزيرة Koch التربيعية';

  @override
  String get catalogTitleQuasicrystalInterference => 'تداخل أشباه البلّورات';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'مجموعة Julia للرباعيات (مقطع ثنائي الأبعاد)';

  @override
  String get catalogTitleQuaternionJulia3D =>
      'مجموعة Julia للرباعيات ثلاثية الأبعاد';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'مجموعة Mandelbrot للرباعيات ثلاثية الأبعاد';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'جاذب Rabinovich-Fabrikant';

  @override
  String get catalogTitleRadialCubicMap => 'تطبيق تكعيبي شعاعي';

  @override
  String get catalogTitleRationalMapFractal => 'كسيرية التطبيق النسبي';

  @override
  String get catalogTitleRationalMapZ3C => 'تطبيق نسبي ⁦z^-3 + c⁩';

  @override
  String get catalogTitleRationalMapZ4C => 'تطبيق نسبي ⁦z^-4 + c⁩';

  @override
  String get catalogTitleRationalMapZ5C => 'تطبيق نسبي ⁦z^-5 + c⁩';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes =>
      'أشعة ترتيب الأوراق بنسب كسرية';

  @override
  String get catalogTitleRauzyFractal => 'كسيرية Rauzy';

  @override
  String get catalogTitleRayleighBenardAttractor => 'جاذب Rayleigh-Bénard';

  @override
  String get catalogTitleRecursiveAqueduct => 'قناة مقنطرة ذاتية التكرار';

  @override
  String get catalogTitleRecursiveArcanaFrames => 'إطارات أسرار ذاتية التكرار';

  @override
  String get catalogTitleRecursiveCubeFrame => 'إطار مكعب ذاتي التكرار';

  @override
  String get catalogTitleRecursiveOctagramField =>
      'حقل نجوم ثمانية ذاتي التكرار';

  @override
  String get catalogTitleRecursivePagoda => 'معبد مدرّج ذاتي التكرار';

  @override
  String get catalogTitleRecursiveRingCircles => 'دوائر حلقية ذاتية التكرار';

  @override
  String get catalogTitleRecursiveStarRosette => 'وردة نجمية ذاتية التكرار';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'تأثير العدسة النسبي لثقب أسود';

  @override
  String get catalogTitleRepTileExplorer => 'مستكشف البلاطات ذاتية النسخ';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'الناسخ 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'الناسخ B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'آلة النسخ الخلوية';

  @override
  String get catalogTitleRidgedFractalMountains => 'جبال كسيرية ذات حواف بارزة';

  @override
  String get catalogTitleRiemannZetaFractal => 'كسيرية دالة زيتا لـ Riemann';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'أحواض Newton لدالة زيتا لـ Riemann';

  @override
  String get catalogTitleRikitakeDynamo => 'مولّد Rikitake';

  @override
  String get catalogTitleRingOfRings => 'حلقة من الحلقات';

  @override
  String get catalogTitleRobinsonAttractor => 'جاذب Robinson';

  @override
  String get catalogTitleRosslerAttractor => 'جاذب Rössler';

  @override
  String get catalogTitleRosslerAttractor2D => 'جاذب Rossler (ثنائي الأبعاد)';

  @override
  String get catalogTitleRucklidgeAttractor => 'جاذب Rucklidge';

  @override
  String get catalogTitleRule150LinearCA => 'آلة خلوية خطية بالقاعدة 150';

  @override
  String get catalogTitleRule90LinearCA => 'آلة خلوية خطية بالقاعدة 90';

  @override
  String get catalogTitleSakaryaAttractor => 'جاذب Sakarya';

  @override
  String get catalogTitleSchottkyLimitSet => 'مجموعة Schottky الحدّية';

  @override
  String get catalogTitleSchroderSFractal => 'كسيرية Schröder';

  @override
  String get catalogTitleScrollWavesAttractor => 'جاذب الأمواج الملتفّة';

  @override
  String get catalogTitleSeahorseValleyJulia => 'مجموعة Julia لوادي فرس البحر';

  @override
  String get catalogTitleSeashellHorn => 'بوق الصدفة البحرية';

  @override
  String get catalogTitleSecantCosecantMap => 'تطبيق القاطع وقاطع التمام';

  @override
  String get catalogTitleSecantFractal => 'كسيرية القاطع';

  @override
  String get catalogTitleSecantJulia => 'مجموعة Julia بالقاطع';

  @override
  String get catalogTitleSecantMandelbrot => 'مجموعة Mandelbrot بالقاطع';

  @override
  String get catalogTitleSeedsCA => 'آلة البذور الخلوية';

  @override
  String get catalogTitleSeedsCAB2S => 'آلة البذور الخلوية B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'كسيرية ذاتية التآلف من النوع المنتهي';

  @override
  String get catalogTitleServiettesB234S => 'مناديل B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'مجموعة Julia بمقياس الشكل';

  @override
  String get catalogTitleSharkFin => 'زعنفة القرش';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'جاذب Shimizu-Morioka';

  @override
  String get catalogTitleSiegelDiskJulia => 'مجموعة Julia لقرص Siegel';

  @override
  String get catalogTitleSierpinskiArrowhead => 'رأس سهم Sierpiński';

  @override
  String get catalogTitleSierpinskiCarpet => 'سجادة Sierpiński';

  @override
  String get catalogTitleSierpinskiCurveJulia =>
      'مجموعة Julia لمنحنى Sierpiński';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'مجموعة Julia النسبية لـ Sierpiński';

  @override
  String get catalogTitleSierpinskiOctahedron3D =>
      'ثماني أوجه Sierpiński ثلاثي الأبعاد';

  @override
  String get catalogTitleSierpinskiPentagon => 'خماسي Sierpiński';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'رباعي أوجه Sierpiński (إسقاط ثنائي الأبعاد)';

  @override
  String get catalogTitleSierpinskiTriangle => 'مثلث Sierpiński';

  @override
  String get catalogTitleSineJulia => 'مجموعة Julia الجيبية';

  @override
  String get catalogTitleSineMandelbrot => 'مجموعة Mandelbrot الجيبية';

  @override
  String get catalogTitleSineMapLyapunov => 'أسّ Lyapunov لتطبيق الجيب';

  @override
  String get catalogTitleSingularity => 'تفرّد';

  @override
  String get catalogTitleSinhFractal => 'كسيرية الجيب الزائدي';

  @override
  String get catalogTitleSinhJulia => 'مجموعة Julia بالجيب الزائدي';

  @override
  String get catalogTitleSinhMandelbrot => 'مجموعة Mandelbrot بالجيب الزائدي';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'كتلة بطيئة B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'بقع بطيئة B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'بلّورة ثلج';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'ندف ثلج B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'كسيرية الفضاء';

  @override
  String get catalogTitleSparseDustJulia => 'مجموعة Julia للغبار المتناثر';

  @override
  String get catalogTitleSphereflake => 'ندفة كروية';

  @override
  String get catalogTitleSphericalChaosGame => 'لعبة الفوضى الكروية';

  @override
  String get catalogTitleSphinxTiling => 'تبليط أبي الهول';

  @override
  String get catalogTitleSpiderFractal => 'كسيرية العنكبوت';

  @override
  String get catalogTitleSpiderJulia => 'مجموعة Julia للعنكبوت';

  @override
  String get catalogTitleSpiralJulia => 'مجموعة Julia الحلزونية';

  @override
  String get catalogTitleSplitComplexFractal =>
      'كسيرية الأعداد المركّبة المنشطرة';

  @override
  String get catalogTitleSpringJulia => 'مجموعة Julia للنابض';

  @override
  String get catalogTitleSprottCaseA => 'حالة Sprott A';

  @override
  String get catalogTitleSprottCaseB => 'حالة Sprott B';

  @override
  String get catalogTitleSprottCaseC => 'حالة Sprott C';

  @override
  String get catalogTitleSprottCaseD => 'حالة Sprott D';

  @override
  String get catalogTitleSprottCaseE => 'حالة Sprott E';

  @override
  String get catalogTitleSprottCaseF => 'حالة Sprott F';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'نموذج Turing للمربع المستقر';

  @override
  String get catalogTitleStainsB3678S235678 => 'بقع B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov => 'التطبيق القياسي (Chirikov)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'التطبيق القياسي (Chirikov K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'التطبيق القياسي K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'التطبيق القياسي K=6.0';

  @override
  String get catalogTitleStarJulia => 'مجموعة Julia للنجمة';

  @override
  String get catalogTitleSteffensenOrder8 =>
      'طريقة Steffensen من الرتبة الثامنة';

  @override
  String get catalogTitleSteinerChain => 'سلسلة Steiner';

  @override
  String get catalogTitleStrangeNonchaoticAttractor => 'جاذب غريب غير فوضوي';

  @override
  String get catalogTitleSubstitutionDiffractionField => 'حقل حيود الاستبدال';

  @override
  String get catalogTitleSuperexponential => 'دالة فائقة الأُسّية';

  @override
  String get catalogTitleSuperformulaBloom => 'تفتّح الصيغة الفائقة';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'تحوّل كسيري فائق (نظام IFS عشوائي)';

  @override
  String get catalogTitleSvenssonArc => 'قوس Svensson';

  @override
  String get catalogTitleSvenssonAttractor => 'جاذب Svensson';

  @override
  String get catalogTitleSvenssonBay => 'خليج Svensson';

  @override
  String get catalogTitleSvenssonBloom => 'تفتّح Svensson';

  @override
  String get catalogTitleSvenssonClassic => 'نمط تقليدي لـ Svensson';

  @override
  String get catalogTitleSvenssonCoral => 'مرجان Svensson';

  @override
  String get catalogTitleSvenssonCyclone => 'إعصار مداري لـ Svensson';

  @override
  String get catalogTitleSvenssonDisk => 'قرص Svensson';

  @override
  String get catalogTitleSvenssonEye => 'عين Svensson';

  @override
  String get catalogTitleSvenssonFan => 'مروحة Svensson';

  @override
  String get catalogTitleSvenssonHalo => 'هالة Svensson';

  @override
  String get catalogTitleSvenssonIris => 'قزحية Svensson';

  @override
  String get catalogTitleSvenssonLace => 'دانتيل Svensson';

  @override
  String get catalogTitleSvenssonMandala => 'ماندالا Svensson';

  @override
  String get catalogTitleSvenssonMist => 'ضباب Svensson';

  @override
  String get catalogTitleSvenssonNet => 'شبكة Svensson';

  @override
  String get catalogTitleSvenssonPetals => 'بتلات Svensson';

  @override
  String get catalogTitleSvenssonStorm => 'عاصفة Svensson';

  @override
  String get catalogTitleSvenssonTornado => 'إعصار قمعي لـ Svensson';

  @override
  String get catalogTitleSvenssonTwist => 'التواء Svensson';

  @override
  String get catalogTitleSvenssonWave => 'موجة Svensson';

  @override
  String get catalogTitleSwirlJulia => 'مجموعة Julia للدوّامة';

  @override
  String get catalogTitleSymmetricIcon => 'أيقونة متناظرة';

  @override
  String get catalogTitleTORTOISEToroidalFractal => 'كسيرية TORTOISE الطوقية';

  @override
  String get catalogTitleTSUCSAttractor => 'جاذب TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'كسيرية مربع T';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'منحنى Takagi / ‏Blancmange / سلّم الشيطان';

  @override
  String get catalogTitleTalisFractal => 'كسيرية Talis';

  @override
  String get catalogTitleTamariAttractor => 'جاذب Tamari';

  @override
  String get catalogTitleTangentFractal => 'كسيرية الظل';

  @override
  String get catalogTitleTangentJulia => 'مجموعة Julia بالظل';

  @override
  String get catalogTitleTangentMandelbrot => 'مجموعة Mandelbrot بالظل';

  @override
  String get catalogTitleTanhJulia => 'مجموعة Julia بالظل الزائدي';

  @override
  String get catalogTitleTanhMandelbrot => 'مجموعة Mandelbrot بالظل الزائدي';

  @override
  String get catalogTitleTaylorSeriesFractal => 'كسيرية متسلسلة Taylor';

  @override
  String get catalogTitleTempestAuroraTides => 'مدّ وجزر الشفق العاصف';

  @override
  String get catalogTitleTentMap => 'تطبيق الخيمة';

  @override
  String get catalogTitleTerdragon => 'التنين الثلاثي';

  @override
  String get catalogTitleTernaryCayleyLumen => 'وهج Cayley الثلاثي';

  @override
  String get catalogTitleTessarineJulia => 'مجموعة Julia لأعداد Tessarine';

  @override
  String get catalogTitleTetrahedralOrbitLantern => 'فانوس مدار رباعي الأوجه';

  @override
  String get catalogTitleTetrationFractal => 'كسيرية تكرار الرفع إلى قوة';

  @override
  String get catalogTitleTgladSFormula => 'صيغة Tglad';

  @override
  String get catalogTitleTheHatMonotile => 'بلاطة القبّعة الأحادية';

  @override
  String get catalogTitleTheSpectreMonotile => 'بلاطة الطيف الأحادية';

  @override
  String get catalogTitleThistleJulia => 'مجموعة Julia للشوك';

  @override
  String get catalogTitleThomaePopcornFunction => 'دالة الفشار لـ Thomae';

  @override
  String get catalogTitleThomasAttractor => 'جاذب Thomas';

  @override
  String get catalogTitleThueMorseQuilt => 'رقعة Thue-Morse';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'مجموعة Mandelbulb بتضمين زمني';

  @override
  String get catalogTitleTinkerbellClassic => 'نمط Tinkerbell التقليدي';

  @override
  String get catalogTitleTinkerbellDistorted => 'نمط Tinkerbell المشوّه';

  @override
  String get catalogTitleTinkerbellMap => 'تطبيق Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'حلقة Tinkerbell';

  @override
  String get catalogTitleTinkerbellWing => 'جناح Tinkerbell';

  @override
  String get catalogTitleTranscendentalSin => 'دالة الجيب المتسامية';

  @override
  String get catalogTitleTricornCubic => 'مجموعة Tricorn التكعيبية';

  @override
  String get catalogTitleTricornCubicJulia =>
      'مجموعة Julia لـ Tricorn التكعيبية';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'تبليط Tricorn القطبي اللوغاريتمي';

  @override
  String get catalogTitleTruchetFractalMosaic => 'فسيفساء Truchet الكسيرية';

  @override
  String get catalogTitleTurmite => 'آلة Turmite';

  @override
  String get catalogTitleTwinDragon => 'التنين التوأم';

  @override
  String get catalogTitleTwinSpiralJulia => 'مجموعة Julia للحلزون المزدوج';

  @override
  String get catalogTitleTwistedRingCircles => 'دوائر حلقية ملتوية';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'آلات Ulam-Warburton / أعواد الأسنان الخلوية';

  @override
  String get catalogTitleUndefinedFractal => 'كسيرية غير معرّفة';

  @override
  String get catalogTitleVase => 'مزهرية';

  @override
  String get catalogTitleVicsekFractal => 'كسيرية Vicsek';

  @override
  String get catalogTitleVirialFractal => 'كسيرية الفيريال';

  @override
  String get catalogTitleVogelPhyllotaxis => 'ترتيب الأوراق وفق Vogel';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'تشقّقات Voronoi الكسيرية';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'عارض أحواض Wada والأحواض المثقّبة';

  @override
  String get catalogTitleWalledCitiesB45678S2345 => 'مدن مسوّرة B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'جاذب Wang-Sun';

  @override
  String get catalogTitleWangSunCangAttractor => 'جاذب Wang-Sun-Cang';

  @override
  String get catalogTitleWashedAway => 'جرفته المياه';

  @override
  String get catalogTitleWeierstrassElliptic => 'دالة Weierstrass الإهليلجية';

  @override
  String get catalogTitleWeierstrassFunction => 'دالة Weierstrass';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'دالة Weierstrass ⁦(a=0.3, b=7)⁩';

  @override
  String get catalogTitleWeierstrassRoots => 'جذور Weierstrass';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'مجموعة حدّية للآلئ عقدة جامحة';

  @override
  String get catalogTitleWolframRule30 => 'قاعدة Wolfram رقم 30';

  @override
  String get catalogTitleXORMunchingSquares => 'مربعات تتآكل بعملية XOR';

  @override
  String get catalogTitleYuWangAttractor => 'جاذب Yu-Wang';

  @override
  String get catalogTitleZOrderCurveMorton => 'منحنى ترتيب Z ‏(Morton)';

  @override
  String get catalogTitleZaslavskiiMap => 'تطبيق Zaslavskii';

  @override
  String get catalogTitleZaslavskyMap => 'تطبيق Zaslavsky';

  @override
  String get catalogTitleZhouChenAttractor => 'جاذب Zhou-Chen';

  @override
  String get catalogTitleZigZagJulia => 'مجموعة Julia المتعرّجة';

  @override
  String get catalogTitleZonePlateMoire => 'تموّج صفيحة المناطق';

  @override
  String get tabExplore => 'استكشاف';

  @override
  String get gaussianWalk => 'سير';

  @override
  String get gaussianZoomIn => 'تكبير';

  @override
  String get gaussianZoomOut => 'تصغير';

  @override
  String get gaussianMapOnly =>
      'خريطة دقيقة محدودة النطاق. لا يتوفر السير أو البحث عن المكوّنات بعد.';

  @override
  String gaussianDomain(int bound) {
    return 'النطاق المحسوب ⁦B=$bound⁩: ‏⁦−B ≤ a,b ≤ B⁩؛ لم يُحسب ما خارجه';
  }

  @override
  String get gaussianComputing => 'جارٍ حساب الأعداد الأولية بدقة…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عدد أولي بحساب دقيق',
      many: '$count عددًا أوليًا بحساب دقيق',
      few: '$count أعداد أولية بحساب دقيق',
      two: 'عددان أوليان بحساب دقيق',
      one: 'عدد أولي واحد بحساب دقيق',
      zero: 'لا أعداد أولية بحساب دقيق',
    );
    return 'اكتمل الحساب: $_temp0';
  }

  @override
  String get gaussianError => 'تعذّر الحساب. أعِد المحاولة أو قلّص النطاق.';

  @override
  String get gaussianBound => 'نصف عرض النطاق B ‏⁦(1–⁠128)⁩';

  @override
  String get gaussianInvalidBound => 'أدخل عددًا صحيحًا من 1 إلى 128.';

  @override
  String get gaussianCoordinates => 'أدخل عددين صحيحين للإحداثيين a وb.';

  @override
  String get gaussianSelect => 'اختيار نقطة مرشّحة';

  @override
  String get gaussianSetStart => 'تعيين البداية';

  @override
  String get gaussianStepLimit => 'الحد الأقصى لمربّع طول الخطوة';

  @override
  String get gaussianPlay => 'بدء زيادة نصف القطر';

  @override
  String get gaussianPause => 'إيقاف زيادة نصف القطر مؤقتًا';

  @override
  String get gaussianStep => 'خطوة إلى النقطة المرشّحة';

  @override
  String get gaussianUndo => 'تراجع عن خطوة';

  @override
  String get gaussianResetPath => 'إعادة ضبط المسار';

  @override
  String get gaussianBoundaryUnknown => ' · قد يمتد المكوّن إلى ما بعد الحدود';

  @override
  String get gaussianBoundaryContained => ' · لم يُرصد تماسّ مع الحدود';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps خطوة',
      many: '$steps خطوة',
      few: '$steps خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا خطوات',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size عدد أولي',
      many: '$size عددًا أوليًا',
      few: '$size أعداد أولية',
      two: 'عددان أوليان',
      one: 'عدد أولي واحد',
      zero: 'لا أعداد أولية',
    );
    return 'المسار: $_temp0 · المكوّن: $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps خطوة',
      many: '$steps خطوة',
      few: '$steps خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا خطوات',
    );
    return 'البداية: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'النقطة المرشّحة: ($a, $b) · المعيار $norm · $state';
  }

  @override
  String get gaussianPrime => 'عدد أولي غاوسي';

  @override
  String get gaussianComposite => 'ليس عددًا أوليًا غاوسيًا';

  @override
  String get gaussianUncomputed => 'خارج النطاق، لم يُحسب';

  @override
  String get gaussianUnavailable =>
      'لا تتوفر التأثيرات والمقارنة وتحليل Fourier إلا في نمط الاستكشاف.';

  @override
  String get gaussianAbout => 'الأساس الرياضي';

  @override
  String get gaussianMath =>
      'خارج المحورين، يكون ⁦a+bi⁩ أوليًا إذا كان ⁦a²+b²⁩ عددًا أوليًا عاديًا. وعلى أحد المحورين، يجب أن تكون القيمة المطلقة للإحداثي غير الصفري عددًا أوليًا باقي قسمته على 4 هو 3. يُستثنى الأصل وعناصر الوحدة. لا يمكن لهذه الخريطة المنتهية إثبات نظرية عن خندق لا نهائي.';

  @override
  String get quaternionBack => 'العودة إلى خريطة Gauss';

  @override
  String get quaternionTitle => 'مقطع رباعيات بمعيار أولي';

  @override
  String quaternionDisclosure(int slice) {
    return 'نقاط صحيحة ⁦(a,b,c,d)⁩، ‏⁦−6 ≤ a,b,c ≤ 6⁩ · ⁦d = $slice⁩ · المعيار ⁦N(q)=a²+b²+c²+d²⁩ عدد أولي عادي؛ هذا المقطع يقتصر على قيمة ثابتة لـ d.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'النقطة المختارة ($a, $b, $c, $d) · المعيار $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps خطوة',
      many: '$steps خطوة',
      few: '$steps خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا خطوات',
    );
    return 'السير: $_temp0 · حجم المكوّن $size · فقط عند تثبيت ⁦d=$slice⁩ · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue =>
      'قد يمتد المكوّن إلى ما بعد الحدود';

  @override
  String get quaternionBoundaryContained => 'المكوّن ضمن الحدود';

  @override
  String quaternionStepLimit(int limit) {
    return 'حدّ مربّع طول الخطوة: $limit';
  }

  @override
  String get quaternionStep => 'خطوة';

  @override
  String get quaternionUndo => 'تراجع عن خطوة';

  @override
  String get quaternionResetPath => 'إعادة ضبط المسار';

  @override
  String get quaternionCapture => 'التقاط صورة PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'انتقل إلى العرض الثلاثي الأبعاد لالتقاط الرسم بصيغة PNG.';

  @override
  String get quaternionCaptured => 'التُقط المشهد بقيمة ثابتة لـ d بصيغة PNG';

  @override
  String get quaternionDecreaseSlice => 'خفض قيمة d الثابتة';

  @override
  String get quaternionIncreaseSlice => 'زيادة قيمة d الثابتة';

  @override
  String get quaternionCoordinateList => 'قائمة الإحداثيات';

  @override
  String get quaternionView3d => 'عرض ثلاثي الأبعاد';

  @override
  String get quaternionResetView => 'إعادة ضبط العرض';

  @override
  String get quaternionNormLegend =>
      'مفتاح المعيار: تظهر النقاط التي معيارها عدد أولي عادي. يغيّر تدوير الكاميرا الإسقاط لا الانتماء إلى المجموعة.';

  @override
  String get quaternionPointsSemantic =>
      'نقاط رباعية بمعيار أولي. استخدم مفاتيح الأسهم للتدوير وقائمة الإحداثيات لاختيار النقاط المتداخلة.';

  @override
  String get quaternionListSemantic =>
      'إحداثيات رباعيات بمعيار أولي. فعّل صفًا لمعاينة نقطة.';

  @override
  String get tabFavorites => 'المفضلة';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get settingsLanguageSaveFailed => 'تعذّر حفظ اللغة. أعِد المحاولة.';

  @override
  String get settingsPreferenceSaveFailed =>
      'تعذّر حفظ هذا التغيير. أعِد المحاولة.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get catalogTitle => 'دليل الكسيريات';

  @override
  String get semanticExploreCatalog => 'استكشاف الدليل';

  @override
  String get viewerBackToCatalog => 'العودة إلى الدليل';

  @override
  String get viewerAddToFavorites => 'إضافة إلى المفضلة';

  @override
  String get viewerRemoveFromFavorites => 'إزالة من المفضلة';

  @override
  String get autoExploreSaveView => 'حفظ هذا المشهد';

  @override
  String get viewerAddedToFavorites => 'أُضيفت إلى المفضلة';

  @override
  String get viewerRemovedFromFavorites => 'أُزيلت من المفضلة';

  @override
  String get catalogFavoriteSaveFailed =>
      'تعذّر حفظ التغيير في المفضلة. أعِد المحاولة.';

  @override
  String get catalogStartHere => 'ابدأ هنا';

  @override
  String get catalogRecent => 'الأخيرة';

  @override
  String get catalogAllDimensions => 'كل الأبعاد';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'تصفية حسب الأبعاد: $value';
  }

  @override
  String get catalogDimensionFilterHint => 'يفتح قائمة';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'ابحث بالاسم أو الصيغة أو العائلة';

  @override
  String get catalogNameFormulaOrFamily => 'الاسم أو الصيغة أو العائلة';

  @override
  String get catalogSearchHint => 'بحث في الكسيريات';

  @override
  String get catalogFavoritesEmpty =>
      'لا شيء في المفضلة بعد. اضغط على نجمة أي كسيرية لتظهر هنا.';

  @override
  String get catalogRecentEmpty =>
      'لم تفتح أي كسيرية بعد. ستظهر هنا الكسيريات التي تفتحها.';

  @override
  String get catalogGoToExplore => 'الانتقال إلى الاستكشاف';

  @override
  String get catalogSearchEmpty => 'لا توجد كسيريات تطابق بحثك.';

  @override
  String get catalogSearchSuggestion => 'جرّب اسم عائلة مثل Julia أو Lyapunov.';

  @override
  String get catalogApproximatePreview => 'معاينة تقريبية بجودة مخفّضة';

  @override
  String get catalogApproximatePreviewShort => 'معاينة تقريبية';

  @override
  String get catalogMathDetails => 'الصيغة والحدود';

  @override
  String get actionClearSearch => 'مسح البحث';

  @override
  String get catalogClearFilters => 'مسح الكل';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'عارض الكسيريات';

  @override
  String get semanticFractalCanvas => 'لوحة كسيريات تفاعلية';

  @override
  String get controlsTitle => 'عناصر التحكم';

  @override
  String get presetsTitle => 'إعدادات مسبقة';

  @override
  String get batchExportTitle => 'تصدير دفعة';

  @override
  String get batchExportAllPresets => 'تصدير كل الإعدادات المسبقة';

  @override
  String get batchExportPreparing => 'جارٍ التحضير…';

  @override
  String get batchExportCancelling => 'جارٍ الإلغاء…';

  @override
  String get batchExportCancelled => 'أُلغي التصدير';

  @override
  String get batchExportDone => 'تمّ';

  @override
  String batchExportPartial(int exported, int total) {
    return 'صُدّر $exported من $total';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم تُنسخ $count صورة إلى المعرض. حُفظت في مجلد التطبيق فقط.',
      many: 'لم تُنسخ $count صورة إلى المعرض. حُفظت في مجلد التطبيق فقط.',
      few: 'لم تُنسخ $count صور إلى المعرض. حُفظت في مجلد التطبيق فقط.',
      two: 'لم تُنسخ صورتان إلى المعرض. حُفظتا في مجلد التطبيق فقط.',
      one:
          'عدد الصور التي لم تُنسخ إلى المعرض: $count. حُفظت الصورة في مجلد التطبيق فقط.',
      zero: 'لا صور تعذّر نسخها إلى المعرض.',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => 'لا توجد إعدادات مسبقة لتصديرها.';

  @override
  String get batchExportSavedTo => 'مكان الحفظ:';

  @override
  String get batchExportContactSheet => 'ورقة مصغّرات';

  @override
  String get batchExportCancel => 'إلغاء';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionDismiss => 'تجاهل';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionApply => 'تطبيق';

  @override
  String get builtInPresets => 'مدمجة';

  @override
  String get userPresets => 'إعداداتك المسبقة';

  @override
  String get loadingPresets => 'جارٍ تحميل الإعدادات المسبقة…';

  @override
  String get noUserPresets => 'لا توجد إعدادات مسبقة محفوظة بعد.';

  @override
  String get presetsLoadFailed => 'تعذّر تحميل الإعدادات المسبقة.';

  @override
  String get savePreset => 'حفظ إعداد مسبق';

  @override
  String get presetNameHint => 'اسم الإعداد المسبق';

  @override
  String get presetSaved => 'حُفظ الإعداد المسبق';

  @override
  String get presetNameRequired => 'أدخل اسمًا للإعداد المسبق.';

  @override
  String presetSaveFailed(String error) {
    return 'تعذّر حفظ الإعداد المسبق: $error';
  }

  @override
  String get sectionActions => 'إجراءات';

  @override
  String get sectionParameters => 'المعاملات';

  @override
  String get sectionGlow => 'التوهّج';

  @override
  String get glowEnable => 'تفعيل';

  @override
  String get glowStrength => 'الشدة';

  @override
  String get glowSoftness => 'النعومة';

  @override
  String get resetView => 'إعادة ضبط العرض';

  @override
  String get resetParams => 'إعادة ضبط المعاملات';

  @override
  String get randomize => 'اختيار عشوائي';

  @override
  String get kaleidoscopeEnable => 'تفعيل';

  @override
  String get kaleidoscopeSectors => 'القطاعات';

  @override
  String get kaleidoscopeRotation => 'تدوير';

  @override
  String get kaleidoscopeMirror => 'انعكاس';

  @override
  String get kaleidoscopeMirrorAlternate => 'متناوب';

  @override
  String get kaleidoscopeMirrorDouble => 'مزدوج';

  @override
  String get kaleidoscopeMirrorTriple => 'ثلاثي';

  @override
  String get kaleidoscopeMirrorNone => 'بلا';

  @override
  String get exportTitle => 'تصدير';

  @override
  String get exportQuickPresets => 'إعدادات سريعة';

  @override
  String get exportPresetSocial => 'شبكات التواصل';

  @override
  String get exportPresetHighQuality => 'جودة عالية';

  @override
  String get exportPresetWeb => 'للويب';

  @override
  String get exportPresetTransparent => 'شفاف';

  @override
  String get exportFormat => 'الصيغة';

  @override
  String get exportFormatHintPng =>
      'بلا فقد للجودة، مع دعم الشفافية. الأنسب للتحرير.';

  @override
  String get exportFormatHintJpg =>
      'ملف أصغر، مناسب للمشاركة. لا يدعم الشفافية.';

  @override
  String get exportFormatHintWebp =>
      'ترميز WebP غير متاح بعد. يُستخدم PNG بدلًا منه عند التصدير.';

  @override
  String get exportResolution => 'الدقة';

  @override
  String get exportWidth => 'العرض';

  @override
  String get exportHeight => 'الارتفاع';

  @override
  String get exportQuality => 'الجودة';

  @override
  String get exportAdvancedOptions => 'خيارات متقدمة';

  @override
  String get exportTransparentBg => 'خلفية شفافة';

  @override
  String get exportTransparentBgHint => 'إزالة الخلفية لوضع الصورة فوق غيرها';

  @override
  String get exportEmbedMetadata => 'تضمين البيانات الوصفية';

  @override
  String get exportEmbedMetadataHint => 'إدراج معاملات الكسيرية في ملف الصورة';

  @override
  String get exportWatermark => 'علامة مائية';

  @override
  String get exportWatermarkHint => 'إضافة وسم ⁦@FractalForge⁩ صغير في الزاوية';

  @override
  String get exportQuoteOverlay => 'اقتباس فوق الصورة';

  @override
  String get exportQuoteOverlayHint =>
      'عند التصدير يُعكس لون كل بكسل من حروف النص بالنسبة إلى لون الكسيرية تحته.';

  @override
  String get exportQuoteOverlayPlaceholder => 'اكتب اقتباسًا ليظهر في الوسط';

  @override
  String get textOverlayTitle => 'نص فوق الصورة';

  @override
  String get textOverlaySubtitle => 'أضف تعليقًا قصيرًا فوق الصورة المرسومة.';

  @override
  String get tooltipTextOverlayOn =>
      'النص ظاهر فوق الصورة. اضغط مطوّلًا لتحريره.';

  @override
  String get tooltipTextOverlayOff => 'النص مخفي. اضغط لإضافة نص.';

  @override
  String get exportScreenResolution => 'حجم الشاشة‎';

  @override
  String get exportSummary => 'ملخّص التصدير';

  @override
  String get exportNow => 'تصدير الآن';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'صورة PNG شفافة';

  @override
  String exportFailed(String error) {
    return 'تعذّر التصدير: $error';
  }

  @override
  String get exportSaved => 'حُفظ الملف المصدَّر';

  @override
  String get exportSavedAppFolderOnly => 'حُفظ في مجلد التطبيق فقط.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'حُفظ في مجلد التطبيق فقط. لم تُفتح نافذة المشاركة.';

  @override
  String get exporting => 'جارٍ التصدير…';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get actionOpenSettings => 'فتح الإعدادات';

  @override
  String get share => 'مشاركة';

  @override
  String get loadingShaders => 'جارٍ تحميل المظلّلات…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia =>
      'مجموعة Julia بدرجات Fibonacci الأولية';

  @override
  String get fibonacciComplexLegend =>
      '⁦H_c(z,w) = (zw+c,z)⁩، حيث c ثابت و⁦(z,w) = (p,p)⁩ في البداية. للفضاء ⁦C²⁩ أربعة إحداثيات حقيقية، ولا يبقى هذا المقطع الابتدائي الثنائي الأبعاد ثابتًا تحت التحويل. بعد k تحديثات تكون درجة الإحداثي الأول ⁦F(k+2)⁩. الذهبي: إفلات عند درجة أولية ⁦(k=1: 2; k=2: 3; k=3: 5; k=5: 13)⁩. الأزرق: خطوات الإفلات الأخرى. الداكن: لم يحدث إفلات خلال N من الخطوات، وهذا لا يثبت المحدودية. الأرجواني: لم يُحسم عدديًا، ويظل معتمًا دائمًا. يجب أن يتجاوز كلا المقياسين ⁦R=max(2+|c|, bailout)⁩؛ والمقارنات بالفاصلة العائمة ليست براهين. لا تكفي أولية الفهرس: ⁦F19 = 4181 = 37 × 113⁩. تمييز الدرجات الأولية مفعّل دائمًا، وهذه النطاقات الثابتة المنفصلة لا تستخدم التنعيم التربيعي.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'يتطلب تصدير Fibonacci بصيغة PNG شفافة عارضًا يعمل بمعالج الرسوميات. يقتصر إخراج المعالج المركزي على RGB. اختر تصديرًا معتمًا أو انتقل إلى معالج الرسوميات.';

  @override
  String get moduleBurningShip => 'السفينة المشتعلة';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'جدران الأعداد';

  @override
  String get numberWallSource => 'المتتالية';

  @override
  String get numberWallPrime => 'عدد أولي للترديد';

  @override
  String get numberWallColumns => 'الأعمدة';

  @override
  String get numberWallRows => 'الصفوف';

  @override
  String get numberWallOrigin => 'بداية الأعمدة';

  @override
  String get numberWallColorMode => 'تلوين الخلايا';

  @override
  String get numberWallWindows => 'نوافذ ثنائية';

  @override
  String get numberWallPrimeHint =>
      'أدخل أرقامًا عشرية ثم اضغط على تطبيق للتحقّق من أولية العدد.';

  @override
  String get numberWallApplyPrime => 'تطبيق العدد الأولي المتحقّق منه';

  @override
  String get numberWallCheckingPrime => 'جارٍ التحقّق الدقيق من الأولية…';

  @override
  String get numberWallPrimeApplied => 'طُبّق العدد الأولي بعد التحقّق منه.';

  @override
  String get numberWallPrimeUnverified =>
      'لم تُؤكّد الأولية. أُبقيت القيمة السابقة.';

  @override
  String get numberWallPrimeInvalid =>
      'العدد الأولي غير صالح. أُبقيت القيمة السابقة.';

  @override
  String get numberWallVerifying => 'جارٍ التحقّق من مقياس الترديد…';

  @override
  String get numberWallComputing => 'جارٍ حساب الجدار بدقة في حقل منتهٍ…';

  @override
  String get numberWallVerificationFailed =>
      'تعذّر التحقّق من إعدادات جدار الأعداد.';

  @override
  String get numberWallRetainedUnverified =>
      'لم يُتحقّق من مقياس الترديد. أُبقي الجدار الدقيق السابق.';

  @override
  String get numberWallRetainedInvalid =>
      'مقياس الترديد الأولي غير صالح. أُبقي الجدار الدقيق السابق.';

  @override
  String get numberWallRetainedOrigin =>
      'قيمة بداية الأعمدة صغيرة جدًا. أُبقي الجدار السابق.';

  @override
  String get numberWallCancelled => 'أُلغي التحقّق. أُبقي الجدار السابق.';

  @override
  String get numberWallContinue => 'متابعة التحقّق';

  @override
  String get numberWallExactCanvas =>
      'حقل أعداد صحيحة دقيق · عرض على لوحة الرسم';

  @override
  String get numberWallExactSampler =>
      'حقل أعداد صحيحة دقيق · عرض بمعالج الرسوميات';

  @override
  String get numberWallGpuUnavailable =>
      'العرض بمعالج الرسوميات غير متاح. اختر الوضع التلقائي أو المعالج المركزي.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'الخلية ⁦m=$row, n=$column, p=$prime⁩، الباقي $residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'يقبل القسمة على p';

  @override
  String get numberWallNonzero => 'لا يقبل القسمة على p';

  @override
  String get numberWallForeground => 'لون القيم غير الصفرية';

  @override
  String get numberWallZero => 'لون الصفر';

  @override
  String get numberWallBackground => 'لون الخلفية';

  @override
  String get numberWallGrid => 'خطوط الشبكة';

  @override
  String get numberWallRandomizeModulus =>
      'عدد ترديد عشوائي (من الخيارات السريعة المتحقّق منها فقط)';

  @override
  String get numberWallSeed => 'بذرة العشوائية';

  @override
  String get numberWallUndo => 'تراجع عن الاختيار العشوائي';

  @override
  String get numberWallReplay => 'إعادة تشغيل البذرة';

  @override
  String get numberWallColorHex => 'قيمة RGB ست عشرية (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'جدار دقيق ثابت. لا تتوفر الحركة أو حلقة الكاميرا أو التأثيرات المرئية.';

  @override
  String get numberWallResidues => 'البواقي';

  @override
  String get numberWallSignedPagoda => 'متتالية Pagoda ذات الإشارات';

  @override
  String get numberWallRook => 'القلعة';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'المربعات';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'التكبير العميق';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'المشكال';

  @override
  String get paramIterations => 'التكرارات';

  @override
  String get moduleFeedbackLoop => 'حلقة تغذية راجعة';

  @override
  String get feedbackRotation => 'الدوران لكل إطار (°)';

  @override
  String get feedbackScale => 'المقياس لكل إطار';

  @override
  String get feedbackOffsetX => 'الإزاحة الأفقية (نسبة من العرض)';

  @override
  String get feedbackOffsetY => 'الإزاحة الرأسية (نسبة من الارتفاع)';

  @override
  String get feedbackHue => 'تغيّر درجة اللون لكل إطار (°)';

  @override
  String get feedbackDecay => 'الاضمحلال لكل إطار';

  @override
  String get feedbackSeed => 'شكل البذرة';

  @override
  String get feedbackDot => 'نقطة';

  @override
  String get feedbackRing => 'حلقة';

  @override
  String get feedbackLine => 'خط';

  @override
  String get feedbackTunnel => 'نفق';

  @override
  String get feedbackBloom => 'تفتّح';

  @override
  String get feedbackStep => 'خطوة';

  @override
  String get feedbackReset => 'إعادة ضبط التغذية الراجعة';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'الإطار $countString';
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

    return 'الدوران ⁦$rotationString°⁩، المقياس $scaleString، الاضمحلال $decayString، الإزاحة $offsetXString أفقيًا و$offsetYString رأسيًا، تغيّر درجة اللون ⁦$hueString°⁩، البذرة $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'تقليل الحركة مفعّل. استخدم «خطوة» للتقدم إطارًا واحدًا.';

  @override
  String get feedbackRenderFailed =>
      'تعذّر رسم إطار التغذية الراجعة. أعِد ضبط التغذية الراجعة وجرّب «خطوة».';

  @override
  String get langtonAntRule => 'قاعدة الانعطاف (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'أدخل من حرفين إلى 20 حرفًا باستخدام L وR فقط.';

  @override
  String get langtonAntComputing => 'جارٍ حساب شبكة النملة…';

  @override
  String langtonAntBoundary(int steps) {
    return 'توقفت النملة عند الخطوة $steps لبلوغ حدّ الشبكة.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'الخطوة الحالية: $steps';
  }

  @override
  String get paramSteps => 'الخطوات';

  @override
  String get paramBailout => 'عتبة الإفلات';

  @override
  String get paramPower => 'الأسّ';

  @override
  String get paramColorScheme => 'نظام الألوان';

  @override
  String get paramFractalType => 'نوع الكسيرية';

  @override
  String get paramJuliaCReal => 'الجزء الحقيقي لـ C في Julia';

  @override
  String get paramJuliaCImag => 'الجزء التخيلي لـ C في Julia';

  @override
  String get paramPhoenixCReal => 'الجزء الحقيقي لـ C في Phoenix';

  @override
  String get paramPhoenixCImag => 'الجزء التخيلي لـ C في Phoenix';

  @override
  String get paramPhoenixP => 'المعامل P في Phoenix (الذاكرة)';

  @override
  String get paramOpacity => 'العتامة';

  @override
  String get paramLockOverlay => 'قفل الطبقة العلوية';

  @override
  String get paramTransparentBg => 'خلفية شفافة';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'نحتي';

  @override
  String get colorFire => 'نار';

  @override
  String get colorOcean => 'محيط';

  @override
  String get colorPsychedelic => 'ألوان هلوسية';

  @override
  String get colorGrayscale => 'تدرّج رمادي';

  @override
  String get colorPhoenix => 'طائر الفينيق';

  @override
  String get fractalTypeMandelbulb => 'Mandelbulb';

  @override
  String get fractalTypeMandelbox => 'Mandelbox';

  @override
  String get fractalTypeJulia => 'Julia';

  @override
  String get fractalTypeSierpinski => 'Sierpiński';

  @override
  String get tooltipOpenControls => 'عناصر التحكم';

  @override
  String get tooltipOpenPresets => 'إعدادات مسبقة';

  @override
  String get tooltipExport => 'تصدير';

  @override
  String get viewerActionsMenu => 'إجراءات العارض';

  @override
  String get tooltipWallpaper => 'تعيين كخلفية';

  @override
  String get tooltipResetViewWithParams =>
      'إعادة ضبط العرض. اضغط مطوّلًا لإعادة ضبط المعاملات';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'زيادة التكرارات. اضغط مطوّلًا لتقليلها';

  @override
  String get tooltipColorSchemeWithPalette =>
      'نظام الألوان. اضغط مطوّلًا لفتح لوحة الألوان';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'اختيار معاملات عشوائية. اضغط مطوّلًا لفتح عناصر التحكم';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'اختيار لوحة ألوان عشوائية. اضغط مطوّلًا لإعدادات اللوحة';

  @override
  String get tooltipQuickSaveWithOptions =>
      'حفظ الصورة. اضغط مطوّلًا لخيارات الحفظ والمشاركة';

  @override
  String get tooltipKaleidoscopeOn => 'المشكال مفعّل';

  @override
  String get tooltipKaleidoscopeOff => 'المشكال متوقف';

  @override
  String get tooltipCameraLooper => 'حلقة الكاميرا';

  @override
  String get tooltipPlayLooper => 'تشغيل حلقة الكاميرا';

  @override
  String get tooltipPauseLooper => 'إيقاف حلقة الكاميرا مؤقتًا';

  @override
  String get tooltipFourierOn => 'عرض Fourier مفعّل';

  @override
  String get tooltipFourierOff => 'عرض Fourier متوقف';

  @override
  String get fourierOptionsDescription =>
      'اعرض الكسيرية الحالية في المجالين المكاني والترددي.';

  @override
  String get fourierSettingsTitle => 'عرض Fourier';

  @override
  String get fourierDisplay => 'العرض';

  @override
  String get fourierSplit => 'تقسيم';

  @override
  String get fourierSpectrum => 'الطيف';

  @override
  String get fourierResolution => 'الدقة';

  @override
  String get fourierResolutionAuto => 'تلقائي';

  @override
  String get fourierWindowHann => 'تطبيق نافذة Hann على الصورة المرسومة';

  @override
  String get fourierRemoveDc => 'إزالة المستوى المتوسط (DC)';

  @override
  String get fourierOpenLab => 'فتح مختبر عدم اليقين الكسيري';

  @override
  String get fourierSpatialUnitsNote =>
      'تُقاس الترددات المكانية بالدورات لكل نافذة عرض، لا بالهرتز.';

  @override
  String get fourierFiniteDisclaimer =>
      'تجربة عددية منتهية وليست برهانًا رياضيًا.';

  @override
  String get fourierRequiresApp => 'يتطلب تحليل Fourier تثبيت التطبيق.';

  @override
  String get fourierUnavailable => 'تعذّر بدء تحليل Fourier.';

  @override
  String get fourierUpdatingSpectrum => 'جارٍ تحديث الطيف…';

  @override
  String get fourierFrameUnavailable => 'الطيف غير متاح لهذا الإطار';

  @override
  String get fourierFrameUnavailableRetained =>
      'الطيف غير متاح للإطار الحالي. تُعرض آخر نتيجة متاحة.';

  @override
  String get fourierSpectrumSemantic => 'طيف Fourier';

  @override
  String get fourierLowPower => 'قدرة الترددات المنخفضة';

  @override
  String get fourierMidPower => 'قدرة الترددات المتوسطة';

  @override
  String get fourierHighPower => 'قدرة الترددات العالية';

  @override
  String get fourierDominantVariation => 'محور طاقة Fourier السائد';

  @override
  String get fourierNoStrongDirectionalAxis => 'لم يُكتشف محور اتجاهي قوي';

  @override
  String get fourierOrientationHorizontal => 'أفقي';

  @override
  String get fourierOrientationVertical => 'رأسي';

  @override
  String get fourierOrientationDiagonal => 'قطري';

  @override
  String get fourierDegrees => 'درجات';

  @override
  String get fourierAt => 'عند';

  @override
  String get fourierPercent => 'بالمئة';

  @override
  String get fourierEntropy => 'الإنتروبيا الطيفية';

  @override
  String get fourierFlatness => 'التسطّح الطيفي';

  @override
  String get fourierAnisotropy => 'تباين الخواص حسب الاتجاه';

  @override
  String get fourierFlux => 'التدفّق الطيفي';

  @override
  String get fourierViewportAnalysis =>
      'تحليل عددي منتهٍ للحقل الأساسي في نافذة العرض الحالية.';

  @override
  String get fourierBaseFieldNote =>
      'يعيد التحليل توليد الحقل الأساسي الفعلي للعارض المرئي. ولا يشمل طبقات الموائع أو التحوّل أو الاحتفال أو الواجهة.';

  @override
  String get compareDivider => 'فاصل المقارنة';

  @override
  String get fourierSpatialPane => 'الحقل المكاني الأساسي المرسوم';

  @override
  String get fourierSpectrumPane => 'عينات مقدار تحويل Fourier';

  @override
  String get uncertaintyLabTitle => 'مختبر عدم اليقين الكسيري';

  @override
  String get uncertaintyLabIntro =>
      'قدّر مدى قدرة إشارة منتهية على البقاء مركّزة في القناع المكاني وقناع Fourier المختارين معًا. إحداثيات الطيف ترددات شبكة منتهية وليست ترددات صوتية بالهرتز.';

  @override
  String get uncertaintyExperiment => 'التجربة';

  @override
  String get uncertaintyProductDust => 'غبار جداء مجموعات حذف الثلث الأوسط';

  @override
  String get uncertaintySierpinski => 'سجادة Sierpiński';

  @override
  String get uncertaintyOrthogonalLines => 'خطّان متعامدان';

  @override
  String get uncertaintyLineObstruction => 'العائق المعروف للخطّين المتعامدين';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'المسامية بالنسبة إلى الكرات وحدها لا تستبعد وجود ممرات ترددية مستقيمة. تفترض نظرية Cohen للأبعاد العليا مسامية بالنسبة إلى الكرات في الفضاء الفيزيائي ومسامية بالنسبة إلى الخطوط في فضاء الترددات، عبر المقاييس المعنية.';

  @override
  String get uncertaintyRecursionDepth => 'عمق الاستدعاء الذاتي';

  @override
  String get uncertaintyBaseGrid => 'شبكة بالأساس 3';

  @override
  String get uncertaintySpatialMask => 'القناع المكاني X';

  @override
  String get uncertaintyFourierMask => 'قناع Fourier ‏Y';

  @override
  String get uncertaintyOccupiedCells => 'الخلايا المشغولة';

  @override
  String get uncertaintyTotalCells => 'إجمالي الخلايا';

  @override
  String get uncertaintyEstimating => 'جارٍ التقدير…';

  @override
  String get uncertaintyRun => 'تشغيل التجربة المنتهية';

  @override
  String get uncertaintyUnavailable => 'التجربة غير متاحة';

  @override
  String get uncertaintyEstimatedNorm => 'تقدير معيار تحويل Fourier المقيّد';

  @override
  String get uncertaintyRetainedEnergy => 'تقدير أقصى طاقة محتفَظ بها';

  @override
  String get uncertaintyWorstLeakage => 'تقدير أدنى تسرّب';

  @override
  String get uncertaintyHilbertSchmidt => 'حدّ Hilbert–Schmidt';

  @override
  String get uncertaintyConvergenceResidual => 'باقي التقارب';

  @override
  String get uncertaintyAfterIterations => 'بعد التكرارات';

  @override
  String get uncertaintyConverged => 'تحقّق التقارب';

  @override
  String get uncertaintyNotConverged => 'لم يتحقّق التقارب';

  @override
  String get uncertaintyFiniteEstimate => 'تقدير تجريبي منتهٍ.';

  @override
  String get shareToSocialTargets => 'مشاركة على X أو Reddit';

  @override
  String get tooltipShareImage => 'مشاركة الصورة';

  @override
  String get wallpaperTitle => 'الخلفية';

  @override
  String get wallpaperAndroidNote =>
      'يصدّر الصورة بالدقة الأصلية لجهازك ويعيّنها خلفية.';

  @override
  String get wallpaperIosNote =>
      'لا يسمح iOS للتطبيقات بتعيين الخلفية مباشرة. سنحفظ الصورة في تطبيق «الصور» لتعيّنها من هناك.';

  @override
  String get wallpaperTarget => 'الشاشة';

  @override
  String get wallpaperTargetHome => 'الرئيسية';

  @override
  String get wallpaperTargetLock => 'القفل';

  @override
  String get wallpaperTargetBoth => 'كلتاهما';

  @override
  String get wallpaperPresets => 'إعدادات مسبقة';

  @override
  String get wallpaperPresetPlain => 'بسيط';

  @override
  String get wallpaperPresetHome => 'ملائم للرئيسية';

  @override
  String get wallpaperPresetLock => 'ملائم لشاشة القفل';

  @override
  String get wallpaperSaveCopy => 'حفظ نسخة';

  @override
  String get wallpaperSaveCopySubtitle => 'يحفظ نسخة في المعرض أيضًا.';

  @override
  String get wallpaperApply => 'تطبيق';

  @override
  String get wallpaperApplied => 'الخلفية جاهزة';

  @override
  String get wallpaperSavedToPhotos => 'حُفظت في «الصور»';

  @override
  String get wallpaperFailed => 'تعذّر تعيين الخلفية';

  @override
  String get wallpaperAppliedCopyFailed =>
      'الخلفية جاهزة ولكن تعذّر حفظ النسخة';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'حُفظت النسخة في مجلد التطبيق فقط.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'تعذّر تعيين الخلفية: $error';
  }

  @override
  String get presetDefault => 'افتراضي';

  @override
  String get presetClassic => 'تقليدي';

  @override
  String get presetSoftGlow => 'وهج ناعم';

  @override
  String get presetPsychedelic => 'ألوان هلوسية';

  @override
  String get presetDeepBloom => 'توهّج عميق';

  @override
  String get tooltipExpand => 'توسيع';

  @override
  String get tooltipCollapse => 'طيّ';

  @override
  String get tooltipPreviousParameter => 'المعامل السابق';

  @override
  String get tooltipNextParameter => 'المعامل التالي';

  @override
  String get errorOverlayNotReady => 'الطبقة العلوية غير جاهزة';

  @override
  String get errorCameraNotReady => 'الكاميرا غير جاهزة';

  @override
  String get shaderLoadFailed => 'تعذّر تحميل المظلّل';

  @override
  String get contextMenuResetView => 'إعادة ضبط العرض';

  @override
  String get contextMenuOpenControls => 'فتح عناصر التحكم';

  @override
  String get contextMenuOpenPresets => 'فتح الإعدادات المسبقة';

  @override
  String get contextMenuRandomize => 'اختيار عشوائي';

  @override
  String get contextMenuExport => 'تصدير';

  @override
  String get gestureDoubleTapReset => 'أُعيد ضبط العرض';

  @override
  String get exportActionSaveImage => 'حفظ الصورة';

  @override
  String get exportActionSaveAndShare => 'حفظ ومشاركة';

  @override
  String get exportSaveLocationHint =>
      'تُحفظ الصورة في ⁦Pictures/FractalForge⁩ دون طلب إذن التخزين.';

  @override
  String exportSaveFolderHint(String path) {
    return 'مكان الحفظ: $path';
  }

  @override
  String get exportChooseFolderHint => 'اختر مجلدًا أو أكّد اختياره عند الحفظ.';

  @override
  String get exportFormatFallbackPng => 'صيغة PNG البديلة';

  @override
  String get exportSavedShareFailed =>
      'حُفظ الملف المصدَّر. لم تُفتح نافذة المشاركة. جرّب مشاركة الصورة المحفوظة من تطبيق «الصور».';

  @override
  String get accessibilityTitle => 'تسهيلات الاستخدام';

  @override
  String get accessibilityHighContrast => 'تباين عالٍ';

  @override
  String get accessibilityHighContrastHint => 'استخدام ألوان ساطعة بأقصى تباين';

  @override
  String get accessibilityReducedMotion => 'تقليل الحركة';

  @override
  String get accessibilityReducedMotionHint =>
      'تقليل الحركات والانتقالات إلى أدنى حد';

  @override
  String get accessibilityLargeTargets => 'مساحات لمس كبيرة';

  @override
  String get accessibilityLargeTargetsHint => 'تكبير العناصر التفاعلية';

  @override
  String get accessibilityZoomButtons => 'زرّا التكبير والتصغير';

  @override
  String get accessibilityZoomButtonsHint =>
      'إظهار زرّي التكبير والتصغير في عارض الكسيريات';

  @override
  String get accessibilityZoomSizeComparison => 'مقارنة الحجم عند التكبير';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'مقارنة المشهد الثنائي الأبعاد بأحجام مألوفة على افتراض أن عرض المشهد الأول متر واحد.';

  @override
  String viewerZoomPower(String exponent) {
    return '⁦10$exponent×⁩';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'مقدار التكبير يقارب عشرة مرفوعة للأسّ $exponent.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'متر واحد',
      'tenCentimetres': 'عشرة سنتيمترات على مسطرة',
      'centimetre': 'سنتيمتر واحد على مسطرة',
      'millimetre': 'المسافة بين علامتَي ملّيمتر متجاورتين على مسطرة',
      'hair': 'عرض شعرة بشرية',
      'redBloodCell': 'عرض كرية دم حمراء',
      'bacterium': 'عرض خلية بكتيرية',
      'influenzaVirus': 'عرض فيروس الإنفلونزا',
      'antibody': 'عرض جسم مضاد',
      'glucoseMolecule': 'عرض جزيء غلوكوز',
      'hydrogenAtom': 'عرض ذرّة هيدروجين',
      'tenthOfAtom': 'عُشر عرض ذرّة هيدروجين',
      'other': 'جزء من مئة من عرض ذرّة هيدروجين',
    });
    return 'لو كان عرض المشهد الأول مترًا واحدًا، لكان عرض هذا المشهد نحو $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive => 'قارئ الشاشة نشط';

  @override
  String get accessibilitySystemReducedMotion =>
      'تقليل الحركة مفعّل على مستوى النظام';

  @override
  String get accessibilitySystemHighContrast =>
      'التباين العالي مفعّل على مستوى النظام';

  @override
  String get soundEffectsTitle => 'المؤثرات الصوتية';

  @override
  String get soundEffectsEnabled => 'أصوات الواجهة';

  @override
  String get soundEffectsEnabledHint =>
      'تشغيل أصوات خفيفة عند الضغط على الأزرار والانتقال بين الشاشات';

  @override
  String get soundEffectsVolume => 'مستوى الصوت';

  @override
  String get semanticFractalViewer =>
      'عارض كسيريات تفاعلي. باعد بين إصبعين للتكبير أو قرّبهما للتصغير، واسحب لتحريك المشهد.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'كسيرية ⁨$name⁩، $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'كسيرية ⁨$name⁩، $dimension، في قسم «ابدأ هنا»';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'شريط تمرير $label. القيمة الحالية: $value. الحد الأدنى: $min، الحد الأقصى: $max';
  }

  @override
  String get semanticNavExplore =>
      'علامة تبويب الاستكشاف. تصفّح دليل الكسيريات.';

  @override
  String get semanticBackButton => 'العودة إلى الشاشة السابقة';

  @override
  String get semanticCloseButton => 'إغلاق مربع الحوار هذا';

  @override
  String get semanticSearchField => 'البحث عن الكسيريات بالاسم';

  @override
  String get semanticExportButton => 'تصدير الكسيرية الحالية كصورة';

  @override
  String get semanticControlsButton => 'فتح عناصر التحكم بمعاملات الكسيرية';

  @override
  String get semanticPresetsButton => 'فتح الإعدادات المسبقة المحفوظة';

  @override
  String get semanticRandomizeButton =>
      'اختيار قيم عشوائية لكل معاملات الكسيرية';

  @override
  String get semanticResetViewButton => 'إعادة المشهد إلى موضعه الافتراضي';

  @override
  String get semanticResetParamsButton =>
      'استعادة القيم الافتراضية لكل المعاملات';

  @override
  String semanticZoomLevel(Object percent) {
    return 'مستوى التكبير: $percent بالمئة';
  }

  @override
  String get semanticLoadingShaders =>
      'جارٍ تحميل مظلّلات الكسيرية، يُرجى الانتظار';

  @override
  String semanticExportProgress(Object percent) {
    return 'جارٍ تصدير الصورة، اكتمل $percent بالمئة';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'حُمّلت كسيرية ⁨$name⁩';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'طُبّق الإعداد المسبق ⁨$name⁩';
  }

  @override
  String get announceExportComplete => 'اكتمل التصدير';

  @override
  String get announceViewReset => 'أُعيد العرض إلى وضعه الافتراضي';

  @override
  String get announceParamsRandomized => 'اختيرت قيم عشوائية للمعاملات';

  @override
  String get semanticSplashScreen => 'شاشة بدء Fractal Forge';

  @override
  String get splashTagline => 'استكشف أنماطًا رياضية لا نهائية';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'التقدّم في الجولة التعريفية، الخطوة $step من $total';
  }

  @override
  String get tooltipExitFullscreen => 'مغادرة ملء الشاشة';

  @override
  String get announceEnteredFullscreen => 'بدأ العرض بملء الشاشة';

  @override
  String get announceExitedFullscreen => 'انتهى العرض بملء الشاشة';

  @override
  String get shareViewLinkTitle => 'مشاركة رابط المشهد';

  @override
  String get shareViewLinkDescription =>
      'أرسل مشهدًا تفاعليًا يستطيع الآخرون فتحه واستكشافه. لمشاركة صورة، استخدم «تصدير الصورة».';

  @override
  String get shareViewLinkCopy => 'نسخ الرابط';

  @override
  String get shareViewLinkShare => 'مشاركة الرابط';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'تعذّر $action: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'المعاينة غير متاحة';

  @override
  String get shareFullLinkShow => 'إظهار الرابط كاملًا';

  @override
  String get shareFullLinkHide => 'إخفاء الرابط الكامل';

  @override
  String get shareTitle => 'مشاركة الكسيرية';

  @override
  String shareSubtitle(Object fractalName) {
    return 'شاهد كسيرية ⁨$fractalName⁩ التي صمّمتها!';
  }

  @override
  String get tooltipShare => 'مشاركة';

  @override
  String get shareExportTitle => 'مشاركة وتصدير';

  @override
  String get shareLinkAction => 'نسخ رابط المشهد';

  @override
  String get actionCopy => 'نسخ';

  @override
  String get actionShare => 'مشاركة';

  @override
  String get linkCopied => 'نُسخ الرابط إلى الحافظة';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'شاهد كسيرية ⁨$fractalName⁩ هذه! ⁦$link⁩';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'كسيرية ⁨$fractalName⁩ - ‏Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'تصدير فيديو';

  @override
  String get videoPresetQuickGif => 'صورة GIF سريعة';

  @override
  String get videoPresetSocial => 'شبكات التواصل';

  @override
  String get videoPresetHighQuality => 'جودة عالية';

  @override
  String get videoPresetLoop => 'صورة GIF متكررة';

  @override
  String get videoTabAnimation => 'الحركة';

  @override
  String get videoTabQuality => 'الجودة';

  @override
  String get videoTabAdvanced => 'متقدم';

  @override
  String get videoAnimationType => 'نوع الحركة';

  @override
  String get videoDuration => 'المدة';

  @override
  String get videoFrames => 'إطار';

  @override
  String get videoZoomFactor => 'معامل التكبير';

  @override
  String get videoEasing => 'تدرّج السرعة';

  @override
  String get videoParameterSweep => 'تغيير المعامل تدريجيًا';

  @override
  String get videoSelectParameter => 'اختيار معامل';

  @override
  String get videoSweepStart => 'قيمة البداية';

  @override
  String get videoSweepEnd => 'قيمة النهاية';

  @override
  String get videoPingPong => 'ذهاب وإياب';

  @override
  String get videoPingPongHint => 'عكس الحركة حتى قيمة البداية';

  @override
  String get videoFormat => 'الصيغة';

  @override
  String get videoResolution => 'الدقة';

  @override
  String get videoFrameRate => 'معدل الإطارات';

  @override
  String get videoQualityPreset => 'الجودة';

  @override
  String get videoLoop => 'تكرار';

  @override
  String get videoLoopHint => 'تكرار الحركة باستمرار';

  @override
  String get videoWatermark => 'إضافة علامة مائية';

  @override
  String get videoWatermarkHint => 'إضافة علامة «Flutter Fractals»';

  @override
  String get videoEstimatedOutput => 'تقدير الناتج';

  @override
  String get videoTotalFrames => 'إجمالي الإطارات';

  @override
  String get videoEstimatedSize => 'حجم الملف المقدّر';

  @override
  String get videoExportNow => 'تصدير فيديو';

  @override
  String get videoExporting => 'جارٍ تصدير الفيديو…';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'جارٍ رسم الإطار $current من $total';
  }

  @override
  String get videoExportComplete => 'صُدّر الفيديو بنجاح';

  @override
  String videoExportFailed(String error) {
    return 'تعذّر تصدير الفيديو: $error';
  }

  @override
  String get tooltipExportVideo => 'تصدير فيديو';

  @override
  String get tooltipOpenHistory => 'السجل';

  @override
  String get autoPilotAlignmentLabel =>
      'توقف التوجيه الآلي مؤقتًا. حاذِ موضع التكبير مع علامة التصويب في الوسط.';

  @override
  String get autoExploreTitle => 'استكشاف تلقائي';

  @override
  String get autoExploreSubtitle => 'اكتشاف مناطق مثيرة للاهتمام تلقائيًا';

  @override
  String get autoExplorePausedUserCorrection =>
      'يتوقف التوجيه الآلي مؤقتًا أثناء ضبط المشهد.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'يتحرّك الاستكشاف التلقائي نحو التفاصيل في الكسيريات الثنائية الأبعاد، ويكتفي بالتكبير في الكسيريات الثلاثية الأبعاد.';

  @override
  String get autoExploreMiniCopyTitle => 'التعمّق حتى نسخة مصغّرة';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'تعذّر تحديد مسار إلى نسخة مصغّرة. صغّر المشهد وأعِد المحاولة، أو أوقف التعمّق نحو النسخ المصغّرة.';

  @override
  String get autoExploreContinueTitle => 'المتابعة إلى الكسيرية التالية';

  @override
  String get autoExploreContinueSubtitle =>
      'استكشاف كسيرية عشوائية بعد كل تعمّق.';

  @override
  String get autoExploreTourLength => 'طول الجولة';

  @override
  String get autoExploreEndlessTour => 'بلا نهاية';

  @override
  String get autoExploreTourFinished => 'انتهت الجولة';

  @override
  String get autoExploreContinueTour => 'متابعة';

  @override
  String get actionResume => 'استئناف';

  @override
  String get tooltipStartExplore => 'بدء الاستكشاف التلقائي';

  @override
  String get tooltipPauseExplore => 'إيقاف الاستكشاف التلقائي مؤقتًا';

  @override
  String get statusIdle => 'جاهز للاستكشاف';

  @override
  String get statusPaused => 'متوقف مؤقتًا';

  @override
  String get statusExploring => 'جارٍ الاستكشاف…';

  @override
  String get speedLabel => 'السرعة';

  @override
  String get speedSlow => 'بطيئة';

  @override
  String get speedFast => 'سريعة';

  @override
  String get actionPlay => 'تشغيل';

  @override
  String get actionPause => 'إيقاف مؤقت';

  @override
  String get actionStop => 'إيقاف';

  @override
  String get historyTitle => 'السجل';

  @override
  String historyPosition(Object current, Object total) {
    return '$current من $total';
  }

  @override
  String get historyGoBack => 'رجوع';

  @override
  String get historyGoForward => 'تقدّم';

  @override
  String get historyTabHistory => 'السجل';

  @override
  String get historyTabFavorites => 'المفضلة';

  @override
  String get historyEmptyTitle => 'السجل فارغ';

  @override
  String get historyEmptySubtitle => 'ابدأ استكشاف الكسيريات لتظهر هنا في سجلك';

  @override
  String get favoritesEmptyTitle => 'لا مفضلات بعد';

  @override
  String get favoritesEmptySubtitle => 'احفظ مشاهدك المفضلة للوصول إليها بسرعة';

  @override
  String get saveFavoriteTitle => 'حفظ في المفضلة';

  @override
  String get favoritePlaceholder => 'أدخل اسمًا لهذا المشهد';

  @override
  String get buttonCancel => 'إلغاء';

  @override
  String get buttonSave => 'حفظ';

  @override
  String get renameFavoriteTitle => 'تغيير اسم المشهد المفضّل';

  @override
  String get deleteFavoriteTitle => 'حذف من المفضلة';

  @override
  String deleteFavoriteMessage(Object name) {
    return 'هل تريد حذف «⁨$name⁩»؟ لا يمكن التراجع عن الحذف.';
  }

  @override
  String get buttonDelete => 'حذف';

  @override
  String get alreadyFavorite => 'محفوظ بالفعل';

  @override
  String get saveAsFavorite => 'حفظ في المفضلة';

  @override
  String get disable3dMessage =>
      'الكسيريات الثلاثية الأبعاد معطّلة على هذا الجهاز.\n(يتوقّف تحميل مظلّل Mandelbulb عن الاستجابة.)';

  @override
  String get deepZoomCpuFallback => 'تكبير عميق — اضغط لدقة المعالج المركزي';

  @override
  String get rendererAuto => 'العارض المفضّل: تلقائي';

  @override
  String get rendererCpu => 'العارض المفضّل: المعالج المركزي فقط';

  @override
  String get rendererGpu =>
      'العارض المفضّل: معالج الرسوميات فقط (تصحيح الأخطاء)';

  @override
  String get tooltipGpuDebug => 'تقرير تصحيح أخطاء معالج الرسوميات';

  @override
  String get tooltipRandomFractal => 'كسيرية عشوائية';

  @override
  String get deletePresetTitle => 'حذف إعداد مسبق';

  @override
  String deletePresetMessage(Object name) {
    return 'هل تريد حذف «⁨$name⁩»؟ لا يمكن التراجع عن الحذف.';
  }

  @override
  String get presetDeleted => 'حُذف الإعداد المسبق';

  @override
  String get presetDeleteFailed => 'تعذّر حذف الإعداد المسبق';

  @override
  String get renamePresetTitle => 'تغيير اسم الإعداد المسبق';

  @override
  String get renamePresetHint => 'اسم الإعداد المسبق الجديد';

  @override
  String get presetRenamed => 'تغيّر اسم الإعداد المسبق';

  @override
  String get presetRenameFailed => 'تعذّر تغيير اسم الإعداد المسبق';

  @override
  String get tooltipDeletePreset => 'حذف الإعداد المسبق';

  @override
  String get tooltipRenamePreset => 'تغيير اسم الإعداد المسبق';

  @override
  String get quickActionSaveLocation => 'حفظ الموضع';

  @override
  String get quickActionOpenPresets => 'فتح الإعدادات المسبقة';

  @override
  String get quickActionRandomFractal => 'كسيرية عشوائية';

  @override
  String get quickActionBackInHistory => 'رجوع في سجل المشاهد';

  @override
  String get quickActionForwardInHistory => 'تقدّم في سجل المشاهد';

  @override
  String get quickActionRendererMode => 'نمط العرض';

  @override
  String get quickActionViewLogs => 'عرض السجلات';

  @override
  String get quickActionGpuDebugReport => 'تقرير تصحيح أخطاء معالج الرسوميات';

  @override
  String get debugReportOpenShaderLab => 'فتح مختبر المظلّلات';

  @override
  String get debugReportCopyJson => 'نسخ JSON';

  @override
  String get rendererBackendTitle => 'محرّك العرض';

  @override
  String get rendererBackendSubtitle =>
      'اختر طريقة رسم الكسيريات. نوصي بالخيار التلقائي.';

  @override
  String get rendererBackendAuto => 'تلقائي';

  @override
  String get rendererBackendAutoSubtitle =>
      'استخدام معالج الرسوميات ما دام يعمل جيدًا، والانتقال إلى المعالج المركزي عند الحاجة.';

  @override
  String get rendererBackendCpuOnly => 'المعالج المركزي فقط (مستقر)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'استخدام العارض المستقر بالمعالج المركزي دائمًا.';

  @override
  String get rendererBackendGpuOnly => 'معالج الرسوميات فقط (تصحيح الأخطاء)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'محاولة الرسم بمعالج الرسوميات دائمًا. قد تظهر صورة سوداء أو خاطئة على بعض الأجهزة.';

  @override
  String get cpuFallbackTryGpu => 'تجربة معالج الرسوميات';

  @override
  String get cpuFallbackReport => 'إبلاغ';

  @override
  String get cpuFallbackBannerMessage =>
      'استُخدم المعالج المركزي بديلًا لأن صورة معالج الرسوميات بدت سوداء.';

  @override
  String get looperTitle => 'حلقة الكاميرا';

  @override
  String get looperKeyframeLoop => 'حلقة A/B';

  @override
  String get looperSeamlessZoom => 'تكبير متّصل';

  @override
  String get looperSuggestMiniCopy => 'استخدام نسخة مصغّرة للنقطة B';

  @override
  String get looperMiniCopyUnavailable =>
      'لم يُعثر على نسخة مصغّرة أعمق. عيّن B يدويًا أو جرّب مشهدًا أوسع للنقطة A.';

  @override
  String get looperSeamlessDeeperB => 'زد التكبير ثم عيّن B من جديد.';

  @override
  String get looperSeamlessUnsupported =>
      'يتطلب التكبير المتّصل مشهدًا ثنائي الأبعاد مرسومًا بالمظلّلات. استخدم حلقة A/B لهذا المشهد.';

  @override
  String get looperCrossfade => 'تلاشي متبادل عند الوصل';

  @override
  String get looperCloseMatch => 'تطابق وثيق';

  @override
  String get looperPartialMatch => 'تطابق جزئي';

  @override
  String get looperPoorMatch => 'تطابق ضعيف';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. متوسط الفرق في التدرّج الرمادي: $differenceString من 255.';
  }

  @override
  String get looperSimilarityPending => 'جارٍ فحص التطابق…';

  @override
  String get looperSimilarityUnavailable => 'تقدير التطابق غير متاح.';

  @override
  String looperGifSummary(String duration) {
    return 'صورة GIF · $duration · تتكرر بلا نهاية';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'يتطلب هذا التكبير عارضًا بالمعالج المركزي. اختر إطارات مفتاحية بتكبير أقل أو استخدم حلقة A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '⁦$percent%⁩';
  }

  @override
  String get looperSubtitle =>
      'احفظ إطارات مفتاحية للكاميرا والمعاملات، ثم عاين الحلقة أو صدّرها كصورة GIF متكرّرة. الحد الأقصى 15 ثانية.';

  @override
  String get looperSetStartHint => 'انتقل إلى المشهد الأول ثم عيّن A.';

  @override
  String get looperSetEndHint => 'انتقل إلى المشهد التالي ثم عيّن B.';

  @override
  String get looperIdenticalKeyframes =>
      'كل الإطارات المفتاحية متطابقة. حرّك المشهد أو غيّر أحد المعاملات ثم عيّن B من جديد.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إطار مفتاحي جاهز',
      many: '$count إطارًا مفتاحيًا جاهزًا',
      few: '$count إطارات مفتاحية جاهزة',
      two: 'إطاران مفتاحيان جاهزان',
      one: 'إطار مفتاحي واحد جاهز',
      zero: 'لا إطارات مفتاحية جاهزة',
    );
    return '$_temp0. عاين الحلقة أو صدّرها.';
  }

  @override
  String get looperSetA => 'تعيين A';

  @override
  String get looperSetB => 'تعيين B';

  @override
  String looperRandomizePoint(Object label) {
    return 'اختيار $label عشوائيًا';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'اختيرت نقطة الكاميرا $label عشوائيًا. توقّفت المعاينة.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'لم تتغيّر نقطة الكاميرا $label لأنها غير متاحة أو غير صالحة أو بلغت حدودها.';
  }

  @override
  String get looperAddRandomPoint => 'إضافة نقطة عشوائية';

  @override
  String get looperRandomUnavailableTrajectory =>
      'لا تتوفر نقاط كاميرا عشوائية أثناء تفعيل إعدادات المسار.';

  @override
  String looperUpdatePoint(Object label) {
    return 'تحديث $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'إضافة $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'إزالة الإطار المفتاحي $label';
  }

  @override
  String get looperDuration => 'المدة';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds ث من 15 ث كحد أقصى';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds ث';
  }

  @override
  String get looperPreview => 'معاينة';

  @override
  String get looperStop => 'إيقاف';

  @override
  String get looperExportGif => 'تصدير GIF';

  @override
  String get looperShareLoopTooLarge => 'حجم الحلقة أكبر مما يتّسع له الرابط.';

  @override
  String get looperExportSuccess => 'صُدّرت الحلقة بصيغة GIF';

  @override
  String looperExportFailed(String error) {
    return 'تعذّر تصدير الحلقة بصيغة GIF: $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'حُفظت الحلقة بصيغة GIF. لم تُفتح نافذة المشاركة. شارك الملف المحفوظ يدويًا.';

  @override
  String get shaderErrorTryAgain => 'إعادة المحاولة';

  @override
  String get shaderErrorGoBack => 'رجوع';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return 'السجل (⁦$filtered/$total⁩)';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيد',
      many: '$count قيدًا',
      few: '$count قيود',
      two: 'قيدان',
      one: 'قيد واحد',
      zero: 'لا قيود',
    );
    return 'تصدير السجل ($_temp0)';
  }

  @override
  String get logCopyText => 'نسخ النص';

  @override
  String get logShareText => 'مشاركة النص';

  @override
  String get logShareJson => 'مشاركة JSON';

  @override
  String get logCopied => 'نُسخ السجل إلى الحافظة';

  @override
  String logShareFailed(String error) {
    return 'تعذّرت المشاركة: $error';
  }

  @override
  String get logFilterTooltip => 'مستوى التصفية';

  @override
  String get logFilterAll => 'الكل';

  @override
  String get logFilterDebug => 'تصحيح فأعلى';

  @override
  String get logFilterInfo => 'معلومات فأعلى';

  @override
  String get logFilterWarn => 'تحذير فأعلى';

  @override
  String get logFilterError => 'خطأ';

  @override
  String get logNoEntries => 'لا قيود في السجل';

  @override
  String get logTooltipExport => 'تصدير';

  @override
  String get logTooltipClear => 'مسح';

  @override
  String get exportSimpleModeHint =>
      'الوضع البسيط: اختر إعدادًا سريعًا ثم اضغط على «حفظ الصورة» أو «حفظ ومشاركة».';

  @override
  String get exportCustomizeModeHint =>
      'التخصيص مفعّل. تظهر كل عناصر التحكم بالتصدير.';

  @override
  String get exportButtonSimple => 'بسيط';

  @override
  String get exportButtonCustomize => 'تخصيص';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy => 'أنهِ العملية الحالية ثم افتح الرابط من جديد.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'لم يكتمل الرسم في العارض السابق، لذا لم يُفتح الرابط.';

  @override
  String get homeOpenLinkAnyway => 'فتح الرابط على أي حال';

  @override
  String homeUnknownFractalType(Object type) {
    return 'نوع كسيرية غير معروف: ⁨$type⁩';
  }

  @override
  String get homeFractalCountBadge => '1113 كسيريات';

  @override
  String get catalogAllFractals => 'كل الكسيريات';

  @override
  String get catalogCategoriesScrollForward => 'مزيد من الفئات';

  @override
  String get catalogCategoriesScrollBack => 'الفئات السابقة';

  @override
  String get catalogFilterAll => 'الكل';

  @override
  String get catalogFilterSortOrder => 'ترتيب الفرز';

  @override
  String get catalogSortByCategory => 'حسب الفئة';

  @override
  String get catalogSortAlphabetical => 'أبجديًا من أ إلى ي';

  @override
  String get catalogSortAlphabeticalShort => 'أ–ي';

  @override
  String get catalogSwitchToList => 'التبديل إلى عرض القائمة';

  @override
  String get catalogSwitchToMiniatures => 'التبديل إلى المصغّرات';

  @override
  String get catalogSwitchToGrid => 'التبديل إلى عرض الشبكة';

  @override
  String get catalogListView => 'عرض القائمة';

  @override
  String get catalogGridView => 'عرض الشبكة';

  @override
  String get catalogFeatured => 'مميّزة';

  @override
  String get catalogFilterCategories => 'الفئات';

  @override
  String get catalogResults => 'النتائج';

  @override
  String get catalogCategories => 'الفئات';

  @override
  String get actionClearFilters => 'مسح عوامل التصفية';

  @override
  String get historyCurrentLocation => 'هنا';

  @override
  String get historySaveAsFavorite => 'حفظ في المفضلة';

  @override
  String get historyUnnamed => 'بلا اسم';

  @override
  String get historyRename => 'تغيير الاسم';

  @override
  String get historyDelete => 'حذف';

  @override
  String get navBack => 'رجوع';

  @override
  String get navDockZoomOutTooltip => 'تصغير';

  @override
  String get navDockZoomInTooltip => 'تكبير';

  @override
  String get viewerSecondaryActionHint =>
      'اضغط مطوّلًا أو استخدم ⁦Shift+Enter⁩ لفتح الإجراء الثانوي.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'اضغط مطوّلًا لفتح الإجراء الثانوي.';

  @override
  String get viewerRandomizeShape => 'شكل عشوائي';

  @override
  String get viewerRandomizeColors => 'ألوان عشوائية';

  @override
  String get viewerRandomizeHint =>
      'اضغط للاختيار العشوائي. اضغط مطوّلًا للتحرير.';

  @override
  String get viewerDismissRandomHint => 'إخفاء التلميح';

  @override
  String get tooltipFullscreen => 'ملء الشاشة';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'اضبط القيمة من $min إلى $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كسيرية',
      many: '$count كسيرية',
      few: '$count كسيريات',
      two: 'كسيريتان',
      one: 'كسيرية واحدة',
      zero: 'لا كسيريات',
    );
    return 'قسم ⁨$name⁩، $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كسيرية',
      many: '$count كسيرية',
      few: '$count كسيريات',
      two: 'كسيريتان',
      one: 'كسيرية واحدة',
      zero: 'لا كسيريات',
    );
    return 'مرشّح ⁨$label⁩، $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'قسم التحكم في $title';
  }

  @override
  String get tooltipReportFractal => 'الإبلاغ عن كسيرية';

  @override
  String get randomOptionsTitle => 'خيارات الاختيار العشوائي';

  @override
  String get randomOptionsSubtitle =>
      'بدّل الكسيريات أو المعاملات أو الألوان عشوائيًا وحدّد الفئات.';

  @override
  String get randomCategoriesTitle => 'فئات الاختيار العشوائي';

  @override
  String get randomCategoriesSubtitle =>
      'حدّد فئات الكسيريات التي يشملها الاختيار العشوائي.';

  @override
  String get randomCategoriesAll => 'كل الفئات';

  @override
  String get randomCategoriesRequired => 'أبقِ فئة واحدة على الأقل محدّدة.';

  @override
  String get randomOptionsCatalogDescription =>
      'انتقل إلى كسيرية أخرى في الدليل.';

  @override
  String get randomOptionsParamsDescription =>
      'ابقَ على هذه الكسيرية واختر قيمًا عشوائية لعناصر التحكم.';

  @override
  String get randomOptionsColors => 'ألوان عشوائية';

  @override
  String get randomOptionsColorsDescription =>
      'ابقَ على هذه الكسيرية واختر لوحة ألوان أخرى.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'احفظ الرسم الحالي أو شاركه أو اضبطه ليناسب جهازك.';

  @override
  String get exportOptionsSubtitle => 'احفظ الرسم الحالي أو شاركه.';

  @override
  String get exportOptionsExportDescription =>
      'اختر الدقة وخيارات الخلفية الشفافة.';

  @override
  String get exportOptionsLinkDescription =>
      'انسخ رابطًا يعيد فتح هذا المشهد بحالته الحالية تمامًا.';

  @override
  String get exportOptionsImageDescription =>
      'ارسم صورة وأرسلها إلى التطبيقات المثبّتة.';

  @override
  String get exportOptionsWallpaperDescription =>
      'عيّن هذا المشهد خلفية للشاشة الرئيسية أو شاشة القفل.';

  @override
  String get kaleidoscopeOptionsTitle => 'أقسام المشكال';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'اختر عدد محاور التناظر وطريقة الانعكاس لهذا المشهد.';

  @override
  String get kaleidoscopeWedgeCount => 'عدد القطاعات';

  @override
  String get kaleidoscopeMirrorWedges => 'عكس القطاعات';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'اعكس كل قطاع لإبراز التناظر الشعاعي.';

  @override
  String get hudPalette => 'لوحة الألوان';

  @override
  String get hudKaleidoscope => 'المشكال';

  @override
  String get hudRotation => 'الدوران';

  @override
  String get hudResetViewLabel => 'إعادة ضبط العرض';

  @override
  String get hudResetParamsLabel => 'إعادة ضبط المعاملات';

  @override
  String get hudRandomizeTooltip => 'معاملات عشوائية';

  @override
  String get hudSemanticKaleidoscopeSectors => 'قطاعات المشكال';

  @override
  String get hudSemanticKaleidoscopeRotation => 'دوران المشكال';

  @override
  String get paletteChoicesUnavailable =>
      'لا توجد لوحات ألوان متاحة لهذا الفركتال.';

  @override
  String get paletteOffset => 'الإزاحة';

  @override
  String get settingsAccessibilitySubtitle =>
      'تباين عالٍ وحركة أقل ومساحات لمس كبيرة';

  @override
  String get settingsControlsSubtitle => 'ضبط إيماءات اللمس وأدوات العارض';

  @override
  String get controlsDragSensitivity => 'حساسية السحب';

  @override
  String controlsDragSensitivityValue(double factor) {
    final intl.NumberFormat factorNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String factorString = factorNumberFormat.format(factor);

    return '⁦$factorString×⁩';
  }

  @override
  String get controlsDoubleTapZoom => 'التكبير بنقرتين';

  @override
  String get controlsViewerToolbar => 'شريط أدوات العارض';

  @override
  String get controlsRestoreToolbar => 'استعادة شريط الأدوات';

  @override
  String get controlsRestoreToolbarConfirm =>
      'هل تريد إظهار الأدوات الست كلها بترتيبها الأصلي؟';

  @override
  String controlsMoveToolUp(String tool) {
    return 'نقل $tool لأعلى';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'نقل $tool لأسفل';
  }

  @override
  String get settingsPaletteSubtitle => 'تخصيص لوحات الألوان';

  @override
  String get settingsFormulaLab => 'مختبر الصيغ';

  @override
  String get settingsFormulaLabSubtitle => 'كتابة صيغ FRM مخصّصة ومعاينتها';

  @override
  String get settingsDebugMode => 'وضع تصحيح الأخطاء';

  @override
  String get settingsDebugModeSubtitle =>
      'إظهار زر «الإبلاغ عن كسيرية» في العارض';

  @override
  String get ambientSound => 'الصوت المحيطي';

  @override
  String get ambientSoundVolume => 'مستوى الصوت المحيطي';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'مستوى الصوت المحيطي: ⁦$percent%⁩';
  }

  @override
  String get ambientSoundUnavailable =>
      'الصوت المحيطي غير متاح. فعّله مجددًا لإعادة المحاولة.';

  @override
  String get settingsExplorationReminder => 'تذكير بوقت الاستكشاف';

  @override
  String get settingsExplorationReminderInterval => 'الفاصل بين التذكيرات';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: 'صفر دقيقة',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: 'صفر دقيقة',
    );
    return 'مضى على استكشافك $_temp0.';
  }

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String settingsVersion(Object version) {
    return 'الإصدار $version';
  }

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeDarkDescription =>
      'مظهر بنفسجي كوني بخلفية رمادية داكنة';

  @override
  String get settingsThemeOled => 'أسود لشاشات OLED';

  @override
  String get settingsThemeOledDescription => 'خلفية سوداء خالصة لشاشات OLED';

  @override
  String get settingsThemeHighContrast => 'تباين عالٍ';

  @override
  String get settingsThemeHighContrastDescription =>
      'أقصى تباين لتسهيل الاستخدام';

  @override
  String get exportResolutionScreen => 'الشاشة';

  @override
  String get exportResolutionHd => 'دقة ⁦HD (1280×720)⁩';

  @override
  String get exportResolutionFullHd => 'دقة ⁦Full HD (1920×1080)⁩';

  @override
  String get exportResolutionQuadHd => 'دقة ⁦2K (2560×1440)⁩';

  @override
  String get exportResolution4k => 'دقة ⁦4K (3840×2160)⁩';

  @override
  String get exportResolutionInstagram => 'منشور ⁦Instagram (1080×1080)⁩';

  @override
  String get exportResolutionInstagramStory => 'قصة ⁦Instagram (1080×1920)⁩';

  @override
  String get exportResolutionTwitter => 'صورة ⁦Twitter (2400×1350)⁩';

  @override
  String get exportResolutionCustom => 'مخصّصة';

  @override
  String get settingsColorTheme => 'مظهر الألوان';

  @override
  String get settingsColorThemeSubtitle => 'اختر التباين ونمط الأسطح.';

  @override
  String get settingsAboutBlurb =>
      'استكشف 1113 كسيريات جاهزة بتسريع من معالج الرسوميات، مع تكبير عميق ورسم فوري.';

  @override
  String get settingsSourceCode => 'الشيفرة المصدرية';

  @override
  String get settingsSourceCodeSubtitle => 'عرض Fractal Forge على GitHub';

  @override
  String get settingsSourceCodeOpenFailed => 'تعذّر فتح الشيفرة المصدرية.';

  @override
  String get settingsLicencesAndCredits => 'التراخيص والشكر والتقدير';

  @override
  String get settingsLicencesLoadFailed =>
      'تعذّر تحميل التراخيص والشكر والتقدير. يُرجى إعادة المحاولة.';

  @override
  String get frmFormulaFieldLabel => 'صيغة FRM';

  @override
  String get frmRender => 'رسم';

  @override
  String get frmTapRenderToPreview => 'اضغط على «رسم» للمعاينة';

  @override
  String get frmSyntaxHelp =>
      'العمليات: ⁦+ - * / ^⁩\nمن الدوال المدعومة:\n⁦sqr, conj, exp, sin, …⁩\nالقيم الصريحة: ⁦(re, im)⁩\nالمتغيّرات: ⁦pixel / z / c⁩\nشرط الإفلات الافتراضي:\n⁦|z|² > 4⁩\nلتغييره، أضف سطرًا مثل:\n⁦cabs2(z) <= 4⁩';

  @override
  String get debugReportTitle => 'تقرير تصحيح أخطاء معالج الرسوميات';

  @override
  String debugReportSavedReport(Object path) {
    return 'حُفظ التقرير في: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'حُفظت لقطة الشاشة في: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'نُسخت بيانات تصحيح أخطاء معالج الرسوميات بصيغة JSON إلى الحافظة. الصقها في Telegram.';

  @override
  String fractalReportSaved(Object path) {
    return 'حُفظ التقرير في: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'تعذّر إعداد التقرير: $error';
  }

  @override
  String get reportDialogTitle => 'الإبلاغ عن مشكلة في الرسم';

  @override
  String get reportDialogSymptoms => 'حدّد كل الأعراض التي تلاحظها';

  @override
  String get reportDialogSymptomsHint =>
      'سيُحفظ المشهد الحالي والمعاملات والوسوم.';

  @override
  String get reportDialogNotes => 'ملاحظات';

  @override
  String get reportDialogNotesHint => 'تفاصيل اختيارية للمساعدة في الإصلاح';

  @override
  String get reportDialogCopyHint =>
      'حدّد الوسوم وأضف ملاحظات، ثم انسخ التقرير إلى وكيل برمجة بالذكاء الاصطناعي. لا يُرسل أي شيء تلقائيًا.';

  @override
  String get reportDialogPreview => 'معاينة التقرير';

  @override
  String get reportDialogCopiedText => 'نُسخ التقرير';

  @override
  String get reportDialogAiInstructions =>
      'يُرجى فحص هذه الكسيرية في Flutter Fractal Forge وإصلاحها أو تحسينها وفق الوسوم المحدّدة والملاحظات أدناه. استخدم الرابط والمعاملات والمشهد المسجّل لإعادة إنتاج المشكلة. تصف حالة العارض المحرّك المختار ولا تمثّل نتيجة قياس للأداء. حدّد السبب وأجرِ تعديلًا محدّدًا وتحقّق منه بالاختبارات المناسبة وفحص الرسم.';

  @override
  String get reportDialogPublish => 'النشر على GitHub';

  @override
  String get reportDialogPublishHint =>
      'يتلقى Pi Bolt بلاغك. سيكون البلاغ على GitHub علنيًا بما في ذلك ملاحظاتك وإعدادات العرض.';

  @override
  String get reportPublishing => 'حُفظ التقرير محليًا. جارٍ النشر على GitHub…';

  @override
  String get reportPublicationUnconfirmed =>
      'تعذّر تأكيد النشر على GitHub. تم حفظ البلاغ محليًا.';

  @override
  String get reportDialogSave => 'حفظ التقرير';

  @override
  String get reportDialogCopyJsonTitle => 'نسخ التقرير بصيغة JSON';

  @override
  String get reportDialogCopiedJson => 'نُسخ التقرير بصيغة JSON';

  @override
  String get reportGroupRendering => 'الصورة والأداء';

  @override
  String get reportGroupNavigation => 'الحركة والتكبير';

  @override
  String get reportGroupControls => 'عناصر التحكم والإعدادات';

  @override
  String get reportGroupCatalog => 'الكتالوج والتصدير والمشاركة';

  @override
  String get reportTagFreezes => 'يتجمد التطبيق';

  @override
  String get reportTagCrashes => 'يُغلق التطبيق فجأة';

  @override
  String get reportTagFlicker => 'تومض الصورة';

  @override
  String get reportTagArtifacts => 'تظهر خطوط أو مربعات غريبة';

  @override
  String get reportTagColors => 'الألوان غير صحيحة';

  @override
  String get reportTagRotationReversed => 'الدوران في الاتجاه المعاكس';

  @override
  String get reportTagPanReversed => 'التحريك في الاتجاه المعاكس';

  @override
  String get reportTagZoomDrift => 'يبتعد التكبير عن النقطة المحددة';

  @override
  String get reportTagUnresponsive => 'عناصر التحكم لا تستجيب';

  @override
  String get reportTagOverlap => 'الأزرار متداخلة';

  @override
  String get reportTagExportMismatch => 'تختلف الصورة المصدّرة عن المعاينة';

  @override
  String get reportTagLinkMismatch => 'يفتح الرابط المشارَك عرضًا مختلفًا';

  @override
  String get reportTagLowPerformance => 'أداء ضعيف';

  @override
  String get reportTagWeakDeepZoom => 'ضعف التكبير العميق';

  @override
  String get reportTagNeedsDeepZoomImplementation =>
      'يلزم تنفيذ التكبير العميق';

  @override
  String get reportTagLowDetail => 'تفاصيل قليلة';

  @override
  String get reportTagNoImage => 'لا تظهر صورة';

  @override
  String get reportTagBadInitialView => 'مشهد أولي غير مناسب';

  @override
  String get reportTagBadDefaultParams => 'معاملات افتراضية غير مناسبة';

  @override
  String get reportTagNeedsMoreControlParams => 'يلزم المزيد من معاملات التحكم';

  @override
  String get reportTagRandomizeBreaks => 'خلل عند الاختيار العشوائي';

  @override
  String get reportTagRemoveCandidate => 'مرشّحة للإزالة';

  @override
  String get reportTagBadThumbnail => 'صورة مصغّرة رديئة';

  @override
  String get reportTagWrongFractal => 'كسيرية خاطئة';

  @override
  String get reportTagMissingShader => 'مظلّل مفقود';

  @override
  String get reportTagOther => 'غير ذلك';

  @override
  String get moduleZetaCriticalStrip => 'الشريط الحرج لدالة زيتا لـ Riemann';

  @override
  String get zetaContours => 'خطوط التلوين';

  @override
  String get zetaPhaseOnly => 'الطور فقط';

  @override
  String get zetaPhaseAndModulus => 'الطور ونطاقات المقياس';

  @override
  String get zetaGpuOnly =>
      'يتطلب رسم دالة زيتا هذا مظلّله الخاص. انتقل إلى عارض معالج الرسوميات لرؤيته. لا يتوفر بديل بالمعالج المركزي.';

  @override
  String get zetaGuides => 'خطوط إرشاد الشريط والنافذة';

  @override
  String get moduleRecamanArcs => 'متتالية Recamán';

  @override
  String get moduleSacksSpiral => 'حلزون Sacks';

  @override
  String get sacksMarks => 'العلامات';

  @override
  String get sacksPrimes => 'الأعداد الأولية';

  @override
  String get sacksPrimesAndSquares => 'الأعداد الأولية والمربعات';

  @override
  String get moduleUlamSpiral => 'حلزون Ulam';

  @override
  String get ulamStartValue => 'قيمة المركز';

  @override
  String get ulamPattern => 'النمط';

  @override
  String get ulamPrimes => 'الأعداد الأولية';

  @override
  String get ulamRandom => 'عشوائي بكثافة الأعداد الأولية';

  @override
  String get recamanTerms => 'الحدود';

  @override
  String get recamanLineWidth => 'عرض الخط (بكسل)';

  @override
  String get recamanLayout => 'ترتيب الأقواس';

  @override
  String get recamanAlternating => 'بالتناوب';

  @override
  String get recamanAllAbove => 'كلها في الأعلى';

  @override
  String get modulePerronTree => 'شجرة Perron لـ Besicovitch (منتهية)';

  @override
  String get perronDepth => 'عمق البناء';

  @override
  String get perronOverlap => 'مقياس القلب';

  @override
  String get perronAngle => 'الدوران (بالدرجات)';

  @override
  String get perronGlow => 'شدة التوهّج';

  @override
  String get perronStyle => 'أسلوب الرسم';

  @override
  String get perronGeometric => 'هندسي';

  @override
  String get perronLuminous => 'مضيء';

  @override
  String get perronHue => 'درجة اللون';

  @override
  String get perronGpuOnly =>
      'يتطلب هذا التصوير المنتهي لشجرة Perron عارض المظلّلات. لا يتوفر الرسم بالمعالج المركزي، ولا تظهر صورة بديلة.';

  @override
  String get recursiveSineSphereName => 'كرة بتشويه جيبي ذاتي التكرار';

  @override
  String get recursiveSineSphereDepth => 'عمق التشويه';

  @override
  String get recursiveSineSphereStrength => 'قوة التشويه';

  @override
  String get recursiveSineSphereRadius => 'نصف قطر الكرة';

  @override
  String get recursiveSineSpherePhase => 'الطور (بالراديان)';

  @override
  String get recursiveSineSphereRaySteps => 'الحد الأقصى لخطوات تتبّع الشعاع';

  @override
  String get recursiveSineSphereAnimate => 'تحريك الطور';

  @override
  String get viewerFormulaDetails => 'تفاصيل الصيغة';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '⁨$name⁩. عرض الصيغة والحدود.';
  }

  @override
  String get viewerUndo => 'تراجع';

  @override
  String get viewerRedo => 'إعادة';

  @override
  String get viewerPlayCompact => 'تشغيل';

  @override
  String get viewerEditCompact => 'تحرير';

  @override
  String get viewerEditHint =>
      'اضغط على «تحرير» للاختيار العشوائي، أو اضغط عليه مطوّلًا لفتح عناصر التحكم.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get viewerEditHintOn => 'مفعّل';

  @override
  String get viewerEditHintOff => 'متوقف';

  @override
  String get viewerColorCompact => 'لون';

  @override
  String get viewerMixCompact => 'مزج';

  @override
  String get viewerSaveCompact => 'حفظ';

  @override
  String get viewerEditTools => 'تحرير الكسيرية';

  @override
  String get viewerChooseColors =>
      'اختيار الألوان. اضغط مطوّلًا للاختيار العشوائي';

  @override
  String get viewerToolsCompact => 'أدوات';

  @override
  String get viewerMoreTools => 'أدوات';

  @override
  String get viewerToolOptions => 'خيارات';

  @override
  String get viewerCopyLinkAction => 'نسخ الرابط';

  @override
  String get viewerActionSectionSaveShare => 'حفظ ومشاركة';

  @override
  String get viewerActionSectionExploreAnimate => 'استكشاف وتحريك';

  @override
  String get viewerActionSectionVisualEffects => 'تأثيرات مرئية';

  @override
  String get viewerActionSectionViewReport => 'عرض وإبلاغ';

  @override
  String get viewerActionSettingsPalette => 'إعدادات لوحة الألوان';

  @override
  String get viewerActionSettingsExplore => 'إعدادات الاستكشاف';

  @override
  String get viewerActionSettingsKaleidoscope => 'إعدادات المشكال';

  @override
  String get viewerActionSettingsFourier => 'إعدادات Fourier';

  @override
  String get viewerActionSettingsText => 'تحرير النص فوق الصورة';

  @override
  String get viewerActionSettingsCyclePalette => 'اللوحة التالية';

  @override
  String get viewerActionSettingsExploreCompact => 'ضبط الاستكشاف';

  @override
  String get viewerActionSettingsPaletteCompact => 'تحرير اللوحة';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'اللوحة التالية';

  @override
  String get viewerActionSettingsFourierCompact => 'ضبط Fourier';

  @override
  String get viewerActionSettingsTextCompact => 'تحرير النص';

  @override
  String get viewerActionSettingsTextCompactTitle => 'نص';

  @override
  String get viewerActionSettingsReportCompact => 'إبلاغ';

  @override
  String get viewerActionSettingsRandomCompact => 'خيارات عشوائية';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'قوس قزح';

  @override
  String paletteReliefName(String base, int number) {
    return 'نقش ⁨$base⁩ رقم $number';
  }

  @override
  String get paletteHueRed => 'أحمر';

  @override
  String get paletteHueOrange => 'برتقالي';

  @override
  String get paletteHueYellow => 'أصفر';

  @override
  String get paletteHueLime => 'أخضر ليموني';

  @override
  String get paletteHueGreen => 'أخضر';

  @override
  String get paletteHueTeal => 'أخضر مزرق';

  @override
  String get paletteHueCyan => 'سماوي';

  @override
  String get paletteHueBlue => 'أزرق';

  @override
  String get paletteHueViolet => 'بنفسجي';

  @override
  String get paletteHueMagenta => 'أرجواني';

  @override
  String get paletteHuePink => 'وردي';

  @override
  String get paletteCyclic => 'دورية';

  @override
  String get paletteNonCyclic => 'غير دورية';

  @override
  String get palettePreviewUnavailable => 'معاينة لوحة الألوان غير متاحة';

  @override
  String get mathMilnorLimits =>
      'تصوير مستوحى من الفكرة وليس كرة شاذّة. عدم الإفلات خلال N من الخطوات لا يثبت المحدودية. يُفحص مدار 0 فقط، لا موضع الاتصال بأكمله';

  @override
  String get mathTriangleUnion => 'اتحاد مثلثات مُزاحة';

  @override
  String get mathPerronLimits =>
      'تقريب منتهٍ، لا مجموعة مساحتها صفر ولا حركة إبرة متصلة';

  @override
  String get mathImplicitSurface => 'سطح ضمني ثلاثي الأبعاد';

  @override
  String get mathLevelSetIntersection => 'تقاطع محافظ لمجموعة مستوى';

  @override
  String get mathSineSphereLimits =>
      'كرة بتشويه جيبي منتهٍ، وليست دالة مسافة موقّعة (SDF) ولا كسيرية لا نهائية';

  @override
  String get mathDomainWarping => 'مستوحى من تشويه المجال لدى Íñigo Quílez';

  @override
  String get mathNumberWalls => 'جدران الأعداد';

  @override
  String get mathFiniteField => 'حقل منتهٍ';

  @override
  String get mathDiscreteField => 'حقل متقطّع';

  @override
  String get mathToeplitzDeterminants => 'محدّدات Toeplitz دقيقة';

  @override
  String get mathWallSimilarity =>
      'يعتمد التشابه الذاتي على المتتالية ومقياس الترديد';

  @override
  String get mathWallVariants => 'متتاليات مختلفة لجدار أعداد واحد';

  @override
  String get mathComplexDynamics => 'ديناميكيات الأعداد المركّبة';

  @override
  String get mathRootFinding => 'إيجاد الجذور';

  @override
  String get mathGeometricConstructions =>
      'أنظمة الدوال المتكرّرة (IFS) والإنشاءات الهندسية';

  @override
  String get mathMapsAndFlows => 'التطبيقات والتدفّقات والجاذبات';

  @override
  String get mathTilings => 'التبليطات والاستبدالات وأنظمة L';

  @override
  String get mathAutomata => 'الآلات الخلوية والنمو';

  @override
  String get mathScientificFields => 'الحقول والأطياف والتصوير العلمي';

  @override
  String get mathArtisticSystems => 'الأنظمة الإجرائية والفنية';

  @override
  String get mathUnclassified => 'غير مصنّف';

  @override
  String get mathReviewedRecurrence =>
      'علاقة تكرارية روجعت في الشيفرة المصدرية';

  @override
  String get mathNamedConfiguration => 'تهيئة ذات اسم';

  @override
  String get mathUnverifiedIdentity => 'هوية لم يُتحقّق منها';

  @override
  String get mathFormulaNotReviewed => 'لم تُراجَع الصيغة';

  @override
  String get mathInspiredTiling => 'تصوير مستوحى من التبليط';

  @override
  String get mathInspiredPacking => 'بناء مستوحى من التراص';

  @override
  String get mathParameters => 'ضبط المعاملات';

  @override
  String get mathExponentFamily => 'فرد من عائلة الأسس';

  @override
  String get mathColoringVariant => 'نوع آخر من التلوين';

  @override
  String get mathMeasurementVariant => 'نوع آخر من التلوين أو القياس';

  @override
  String get mathRelatedMethod => 'طريقة ذات صلة';

  @override
  String get mathDifferentRecurrence => 'علاقة تكرارية مختلفة';

  @override
  String get mathParameterPlane => 'مستوى المعاملات';

  @override
  String get mathDynamicalPlane => 'المستوى الديناميكي';

  @override
  String get mathRootBasins => 'أحواض الجذور';

  @override
  String get mathEscapeView => 'عرض الإفلات والمحدودية';

  @override
  String get mathSlice2d => 'مقطع ثنائي الأبعاد';

  @override
  String get mathVolume3d => 'حجم ثلاثي الأبعاد';

  @override
  String get mathComplex => 'أعداد مركّبة';

  @override
  String get mathReal => 'أعداد حقيقية';

  @override
  String get mathQuaternion => 'رباعيات';

  @override
  String get mathBicomplex => 'أعداد ثنائية التركيب';

  @override
  String get mathUnverified => 'لم يُتحقّق منه';

  @override
  String get mathDiscrete => 'متقطّع';

  @override
  String get mathView2d => 'عرض ثنائي الأبعاد';

  @override
  String get mathView3d => 'عرض ثلاثي الأبعاد';

  @override
  String get mathReviewedConfiguration =>
      'علاقة تكرارية روجعت في المصدر، مع تهيئة ابتدائية ذات اسم';

  @override
  String get mathNumericalRegularization =>
      'علاقة تكرارية روجعت في المصدر، وقد يُطبَّق تنظيم عددي';

  @override
  String get mathConvergenceCaution =>
      'روجعت قاعدة التحديث في المصدر، لكن اللون لا يثبت التقارب';

  @override
  String get mathUnboundUpdate =>
      'لم يُتحقّق من التحديث الفعلي لعدم ربط قيمة بمدخل الاسترخاء في المظلّل';

  @override
  String get mathTilingLimits =>
      'مستوحى من التبليط، ولم يُتحقّق من دقة التبليط بالاستبدال';

  @override
  String get mathPackingLimits =>
      'مستوحى من التراص، ولم يُتحقّق من التماسّ المعياري';

  @override
  String get mathInspiredRule => 'تصوير إجرائي مستوحى من قاعدة';

  @override
  String get mathRuleView => 'عرض قاعدة إجرائية';

  @override
  String get mathRuleVisualization => 'تصوير لقاعدة إجرائية';

  @override
  String get mathNearestRoot => 'تلوين الأحواض بحسب أقرب جذر';

  @override
  String get mathInitialConditions =>
      'إفلات الشروط الابتدائية أو محدوديتها، لا كثافة المدار';

  @override
  String get mathTimeSlice =>
      'مقطع ثنائي الأبعاد يتغيّر مع الزمن لحالة رباعية الأبعاد';

  @override
  String get mathEscapeTime => 'زمن الإفلات';

  @override
  String get mathOrbitTrap => 'تلوين بمصيدة المدار';

  @override
  String get mathHouseholder => 'تصحيح Householder';

  @override
  String get mathNoRelationship => 'لا علاقة مؤكّدة';

  @override
  String get mathJuliaParameters => 'ضبط معاملات مجموعة Julia التربيعية';

  @override
  String get mathExponentLimits =>
      'فرد من عائلة الأسس، وليس بالضرورة كثيرة حدود';

  @override
  String get mathPhoenixMemory =>
      'علاقة تكرارية مختلفة فيها حدّ للذاكرة، وليست تلوينًا لمجموعة Julia';

  @override
  String get mathMandelbrotColoring =>
      'نوع آخر من التلوين أو القياس لمجموعة Mandelbrot التربيعية';

  @override
  String get mathConjugatePower =>
      'علاقة تكرارية مختلفة: أخذ المرافق قبل الرفع إلى قوة';

  @override
  String get mathAbsolutePower =>
      'علاقة تكرارية مختلفة: أخذ القيمة المطلقة لكل مركّبة قبل الرفع إلى قوة';

  @override
  String get mathProceduralRule =>
      'إعداد قاعدة وتصوير إجرائي، لا تطوّر آلة خلوية جرى التحقّق منه';

  @override
  String get mathRootMethods =>
      'طرق مترابطة لإيجاد الجذور، وليست أسماء لطريقة واحدة';

  @override
  String get mathAperiodicTilings =>
      'تبليطات لادورية مترابطة، وليست أسماء لتبليط واحد';

  @override
  String get mathInversiveConstructions =>
      'إنشاءات بالقلب مترابطة ومختلفة الأبعاد، ولم يُتحقّق من المقطع أو الإسقاط';

  @override
  String get mathAlgebraDimension => 'بُعد البنية الجبرية يختلف عن بُعد الرسم';

  @override
  String get mathDifferentAlgebra =>
      'طريقة ذات صلة في جبر مختلف، وليست اسمًا آخر لنظيرتها في الأعداد المركّبة';

  @override
  String get mathUnverifiedFormula =>
      'صيغة لم يُتحقّق منها: لم يخضع هذا العارض لمراجعة رياضية';

  @override
  String get mathPerformance => 'كسيريات العروض الفنية';

  @override
  String get mathProjectionXZ =>
      'مدار منتهٍ ثلاثي الأبعاد مُسقط على المستوى ⁦x-z⁩';

  @override
  String get mathProjectionOblique =>
      'مدار منتهٍ ثلاثي الأبعاد مُسقط على مستوى مائل بمحورين متعامدين معياريين';

  @override
  String get mathFixedStep => 'مسار بطريقة RK4 بخطوة ثابتة';

  @override
  String get mathTrajectoryLimits =>
      'تقريب عددي منتهٍ (تُحفظ البذرة وحجم الخطوة وفترة التهيئة وعدد العينات). تحتفظ المشاهد القديمة بالمخطط السابق';

  @override
  String get mathNumberTheory => 'نظرية الأعداد';

  @override
  String get mathDomainColoring => 'تلوين المجال';

  @override
  String get mathBorwein => 'متسلسلة إيتا بتسريع Borwein مع المعادلة الدالية';

  @override
  String get mathZetaLimits =>
      'تقدير عددي لـ ζ ضمن ⁦−10 ≤ Re(s) ≤ 10⁩ و⁦|Im(s)| ≤ 50⁩. تلتقي الألوان عند الأصفار. تقع الأصفار البديهية عند الأعداد الصحيحة السالبة الزوجية على المحور الحقيقي. توضح الأصفار غير البديهية الظاهرة على ⁦Re(s) = ½⁩ فرضية Riemann، ولا يُعدّ هذا برهانًا.';

  @override
  String get mathSquareGrid => 'شبكة مربعة';

  @override
  String get mathAntWalk => 'سير دقيق لنملة متعددة الألوان';

  @override
  String get mathAntLimits => 'سير منتهٍ على شبكة محدودة';

  @override
  String get mathAntRules => 'قواعد انعطاف مختلفة لنملة واحدة';

  @override
  String get mathIntegers => 'الأعداد الصحيحة';

  @override
  String get mathSquareSpiral => 'حلزون مربّع للأعداد الصحيحة';

  @override
  String get mathUlam => 'حلزون Ulam للأعداد الأولية';

  @override
  String get mathUlamLimits =>
      'توزيع الأعداد الأولية على حلزون مربّع منتهٍ، لا كسيرية ذاتية التشابه';

  @override
  String get mathArchimedeanSpiral => 'حلزون أرخميدي للأعداد الصحيحة';

  @override
  String get mathSacks => 'حلزون Sacks للأعداد';

  @override
  String get mathSacksLimits =>
      'توزيع الأعداد الأولية على حلزون منتهٍ، لا كسيرية ذاتية التشابه';

  @override
  String get mathNumberLine => 'أنصاف دوائر على خط الأعداد';

  @override
  String get mathRecaman => 'مخطط أقواس المتتالية OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'مخطط منتهٍ لمتتالية أعداد صحيحة، لا كسيرية ذاتية التشابه';

  @override
  String mathStartingName(String name) {
    return 'التهيئة الابتدائية: ⁨$name⁩';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '⁦$equation⁩؛ مدار منتهٍ للعدد 0 فقط';
  }

  @override
  String mathZetaRule(String equation) {
    return '⁦$equation⁩، مع الانعكاس عند ⁦Re(s) < ½⁩. تبيّن درجة اللون ⁦arg ζ(s)⁩، وتبيّن النطاقات الاختيارية ⁦log|ζ(s)|⁩. يحدّد الخط الساطع ⁦Re(s) = ½⁩، ويحدّد الخطّان الخافتان ⁦Re(s) = 0⁩ و⁦Re(s) = 1⁩.';
  }

  @override
  String get mathLatticeLimits =>
      '256 موقعًا على حلقة، حتى 160 جيلًا. يستخدم كل موقع جارَيه من الصف السابق.';

  @override
  String mathAntRule(String turn) {
    return 'انعطف وفق ⁦$turn⁩، واضبط اللون على ⁦(k + 1) mod⁩ طول القاعدة، ثم تقدّم خلية واحدة';
  }

  @override
  String mathUlamRule(String equation) {
    return '⁦$equation⁩؛ عند المركز ⁦k = 1⁩، ثم يمينًا فأعلى فيسارًا فأسفل في حلقات مربّعة تتّسع تدريجيًا. يُتحقّق من الأولية بدقة بالقسمة التجريبية في الحلقات ⁦0–500⁩.';
  }

  @override
  String get mathSacksRule =>
      'العدد n عند نصف القطر ⁦√n⁩ والزاوية ⁦2π√n⁩؛ تقع المربعات على الجزء الموجب من محور x';

  @override
  String get mathRecamanRule =>
      '⁦a(0) = 0⁩؛ ‏⁦a(n) = a(n−1) − n⁩ إذا كان الناتج موجبًا ولم يُستخدم من قبل، وإلا فهو ⁦a(n−1) + n⁩';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '⁦$equations⁩؛ تقريب منتهٍ بطريقة RK4 بدءًا من ⁦$seed⁩، ‏⁦dt=$step⁩، خطوات التهيئة المستبعدة: $burnIn، العينات: $samples؛ الإسقاط: ⁦$projection⁩؛ تحتفظ المشاهد المحفوظة القديمة بمخطط الشروط الابتدائية';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '⁦$equation⁩؛ قوة بأسّ حقيقي وفرع مختار (atan)؛ ⁦$initial⁩؛ الحد الأدنى لنصف القطر ⁦1e-8⁩';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '⁦$equation⁩؛ نوع من التطبيقات النسبية، لا تكرار عكسي؛ ⁦$initial⁩؛ الحد الأدنى لنصف القطر ⁦1e-8⁩';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '⁦$equation⁩؛ كثيرة حدود من درجة صحيحة؛ ⁦$initial⁩؛ الحد الأدنى لنصف القطر ⁦1e-8⁩';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '⁦$equation⁩؛ مجموعة Tricorn التربيعية';
  }

  @override
  String mathPowerMember(String equation) {
    return '⁦$equation⁩؛ فرد من عائلة القوى';
  }

  @override
  String mathPowerBranch(String equation) {
    return '⁦$equation⁩؛ فرد من عائلة القوى؛ قوة بأسّ حقيقي وفرع مختار';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '⁦$equation⁩؛ يغيّر نمط مصيدة المدار $mode القياس والتلوين لا العلاقة التكرارية';
  }

  @override
  String mathSineClamp(String equation) {
    return '⁦$equation⁩؛ تُحصر المركّبات المتسامية ضمن ⁦+/-20⁩ مع حساب آمن للوغاريتم والقسمة';
  }

  @override
  String mathCosineClamp(String equation) {
    return '⁦$equation⁩؛ تُحصر مركّبات المدخلات ضمن ⁦+/-12⁩ مع حساب آمن للوغاريتم والقسمة';
  }

  @override
  String mathLifeRule(String rule) {
    return 'قاعدة شبيهة بلعبة الحياة ⁦$rule⁩؛ تصوير إجرائي للقاعدة، لا تطوّر آلة خلوية جرى التحقّق منه';
  }

  @override
  String mathNewtonRule(String equation) {
    return '⁦$equation⁩؛ قسمة مع تنظيم عددي؛ اللون لا يثبت التقارب';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'لم يُتحقّق من الصيغة الفعلية: صيغة المظلّل ⁦$equation⁩؛ لم تُربط قيمة بمدخل الاسترخاء';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '⁦$equation⁩؛ قسمة مع تنظيم عددي';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '⁦$equations⁩; بالراديان. نبدأ من ⁦(0.1, 0)⁩ ونتخطى أول 50 خطوة. يتحدد لون كل بكسل بالمسافة إلى أقرب نقطة متبقية في المدار، لا بعدد الزيارات.';
  }

  @override
  String mathHenonRule(String equations) {
    return '⁦$equations⁩؛ الحالة الابتدائية = ⁦4*pixel⁩؛ عرض الإفلات والمحدودية';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '⁦$equation⁩؛ رباعيات؛ ⁦$initial⁩';
  }

  @override
  String get mathStartingConfiguration => 'التهيئة الابتدائية';

  @override
  String get mathCurrentRule => 'القاعدة أو الصيغة الحالية';

  @override
  String get mathFibonacciStatus =>
      'مقطع ابتدائي ثنائي الأبعاد من ⁦C²⁩ لا يبقى ثابتًا تحت التحويل. الداكن: لم يحدث إفلات خلال N من الخطوات، وهذا لا يثبت المحدودية. المقارنات بالفاصلة العائمة ليست براهين.';

  @override
  String get moduleUniformSpanningTree => 'شجرة ممتدّة بتوزيع منتظم';

  @override
  String get treeDescription =>
      'مسارات سير وفق خوارزمية Wilson مع محو الحلقات على شبكة مربّعة منتهية. لا تتصل رؤوس الحدود إلا بجيرانها داخل الشبكة. اضغط على رأس لرؤية مساره إلى الجذر. أعِد ضبط السير لتكراره خطوة بخطوة.';

  @override
  String get treeSide => 'طول ضلع الشبكة';

  @override
  String get treeRoot => 'الجذر';

  @override
  String get treeTopLeft => 'أعلى اليسار';

  @override
  String get treeTopRight => 'أعلى اليمين';

  @override
  String get treeBottomLeft => 'أسفل اليسار';

  @override
  String get treeBottomRight => 'أسفل اليمين';

  @override
  String get treeCenter => 'الوسط';

  @override
  String get treeSeed => 'البذرة';

  @override
  String get treeBudget => 'حدّ السير (خطوات)';

  @override
  String get treeReset => 'إعادة ضبط السير';

  @override
  String get treeFinish => 'إنهاء السير';

  @override
  String get treeStep => 'خطوة';

  @override
  String treeStatus(int vertex, int root) {
    return 'الرأس $vertex · الجذر $root';
  }

  @override
  String treeWalking(int step) {
    return 'خطوة السير $step';
  }

  @override
  String get treeCapped => 'بلغ السير حدّ الخطوات. ارفع الحدّ أو غيّر البذرة.';

  @override
  String get moduleSleTrace => 'أثر Schramm–Loewner ‏(SLE)';

  @override
  String get sleDescription =>
      'تتبّع تقريبًا منتهيًا لمسار SLE الوتري في نصف المستوى العلوي. يحرّك الشقَّ دافع براوني ذو بذرة وتباين ⁦κt⁩. يصف البُعد النظري المنحنى الحدّي.';

  @override
  String get sleKappa => 'معامل الانتشار κ';

  @override
  String get sleSteps => 'الخطوات';

  @override
  String get sleMillis => 'الخطوة الزمنية ⁦(× 0.001)⁩';

  @override
  String get sleSeed => 'البذرة';

  @override
  String get sleReseed => 'تغيير البذرة';

  @override
  String sleSettings(int seed, int steps) {
    return 'البذرة $seed · عدد الخطوات: $steps';
  }

  @override
  String sleTheory(String dimension) {
    return 'البُعد النظري ⁦1 + κ/8 = $dimension⁩';
  }

  @override
  String get moduleFkRandomCluster => 'عناقيد FK العشوائية';

  @override
  String get fkDescription =>
      'تجمع الألوان المواقع المتصلة. يتتبّع الذهبي أطول حلقة فاصلة. يصل الربط مواقع الحدود عبر الإطار الخارجي. عند ⁦q = 1⁩ تنفتح الروابط بصورة مستقلة باحتمال p. عند قيم q الأعلى، قد تنتهي جولات تحديث الروابط الاثنتا عشرة قبل بلوغ العيّنة حالة التوازن.';

  @override
  String get fkSize => 'المواقع على كل ضلع';

  @override
  String get fkP => 'معامل الرابط p';

  @override
  String get fkQ => 'وزن العنقود q';

  @override
  String get fkSeed => 'البذرة';

  @override
  String get fkWired => 'ربط مواقع الحدود';

  @override
  String get fkFreeLabel => 'حرّة';

  @override
  String get fkWiredLabel => 'مربوطة';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عدد العناقيد',
      many: 'عدد العناقيد',
      few: 'عناقيد',
      two: 'عنقودان',
      one: 'عنقود واحد',
      zero: 'لا عناقيد',
    );
    return '$_temp0: $count';
  }

  @override
  String get moduleSelfSimilarMeasure => 'قياس ذاتي التشابه';

  @override
  String get measureDescription =>
      'قارن كيفية توزيع التطبيقات الموزونة ⁦fᵢ(x) = rᵢx + tᵢ⁩ للكتلة. تبيّن الأعمدة المجالات الحاصرة، ويعرض الشريط مدرّجًا تكراريًا منتهيًا. تستخدم الصيغة احتمالات التطبيقات المركّبة المتمايزة وتعطي تقديرًا حتى عند تداخل التطبيقات.';

  @override
  String measureRate(int index) {
    return 'المعدل $index ‏⁦(÷12)⁩';
  }

  @override
  String measureShift(int index) {
    return 'الإزاحة $index ‏⁦(÷12)⁩';
  }

  @override
  String measureWeight(int index) {
    return 'الوزن $index';
  }

  @override
  String measureDimension(String value) {
    return 'البُعد التقريبي · ⁦min(1, h/χ) ≈ $value⁩';
  }

  @override
  String get measureOverlap => 'دُمجت التطبيقات المتطابقة';

  @override
  String get measureRebuild => 'إعادة البناء';

  @override
  String get modulePoissonVoronoiCrossing => 'عبور Poisson–Voronoi';

  @override
  String get vorDescription =>
      'ارفع قيمة p لشغل مزيد من الخلايا دون تغيير علاماتها. تجمع الألوان الخلايا التي تتشارك حوافّ. يدلّ الذهبي على وجود عبور. يأخذ تقريب Poisson المنتهي هذا عيّنة تصل إلى 180 موقعًا داخل المربّع ويتجاهل المواقع خارجه.';

  @override
  String get vorProbability => 'احتمال الإشغال p';

  @override
  String get vorSeed => 'البذرة';

  @override
  String get vorBudget => 'حدّ البحث (خلايا)';

  @override
  String get vorFound => 'عُثر على عبور';

  @override
  String get vorAbsent => 'لا عبور في هذه النافذة المنتهية';

  @override
  String get vorCapped => 'توقّف البحث عند بلوغ حدّ العمليات';

  @override
  String get mathProjectionCamera => 'مدار ثلاثي الأبعاد قابل للدوران';

  @override
  String get moduleLorenz3D => 'جاذب Lorenz (ثلاثي الأبعاد)';

  @override
  String get moduleRossler3D => 'جاذب Rössler (ثلاثي الأبعاد)';

  @override
  String get moduleHenonRecurrence => 'تكرار هينون';

  @override
  String get henonRecurrenceRate => 'نسبة التكرار';

  @override
  String get mathHenonRecurrence =>
      'قارن 256 نقطة بعد 100 خطوة من نقطة الأصل. تشير الخلية المضيئة إلى زيارتين لا تتجاوز المسافة بينهما العتبة.';

  @override
  String get moduleDoubleDimer => 'حلقات المطابقة المزدوجة';

  @override
  String get dimerDescription =>
      'قارن بين مطابقتين تامّتين مستقلّتين لشبكة مربّعة منتهية. تظهر الحواف المشتركة مرة واحدة بالرمادي. تُلوّن الحلقات المتبقية بحسب عمق التداخل. لا يمثّل هذا النموذج المنتهي حدّ تغيير المقياس في نصف المستوى.';

  @override
  String get dimerLayer => 'الطبقة';

  @override
  String get dimerGrid => 'حجم الشبكة';

  @override
  String get dimerSeed => 'البذرة';

  @override
  String get dimerBudget => 'حدّ العدّ (حالات)';

  @override
  String get dimerOverlay => 'تراكب';

  @override
  String get dimerA => 'المطابقة A';

  @override
  String get dimerB => 'المطابقة B';

  @override
  String get dimerLoops => 'الحلقات فقط';

  @override
  String get dimerCapped =>
      'لا عيّنة لبلوغ حدّ العدّ. ارفع الحدّ أو استخدم شبكة أصغر.';

  @override
  String get moduleEpicycles => 'أفلاك التدوير';

  @override
  String get epicyclesPath => 'المسار';

  @override
  String get epicyclesStar => 'نجمة';

  @override
  String get epicyclesSquare => 'مربّع';

  @override
  String get epicyclesKoch => 'ندفة Koch الثلجية';

  @override
  String get epicyclesHilbert => 'حلقة Hilbert';

  @override
  String get epicyclesCustom => 'مسار مخصّص';

  @override
  String get epicyclesTerms => 'الحدود';

  @override
  String get epicyclesSpeed => 'السرعة';

  @override
  String get epicyclesShowCircles => 'إظهار الدوائر';

  @override
  String get epicyclesShowTrace => 'إظهار الأثر';

  @override
  String get epicyclesWave => 'دائرة وموجة';

  @override
  String get epicyclesDrawing => 'الرسم بالدوائر';

  @override
  String get epicyclesDraw => 'رسم';

  @override
  String get epicyclesTime => 'الزمن';

  @override
  String get epicyclesReadyToDraw =>
      'ارسم خطًا واحدًا على المخطط. سيُغلق عند رفع إصبعك.';

  @override
  String get epicyclesShortStroke =>
      'ارسم خطًا أطول (8 نقاط على الأقل). أُبقي المسار السابق.';

  @override
  String get epicyclesEmptyStroke =>
      'ارسم خطًا يمتد عبر المخطط. أُبقي المسار السابق.';

  @override
  String get epicyclesUnavailable =>
      'تعذّر تحميل أفلاك التدوير. أعِد فتح الوحدة للمحاولة مجددًا.';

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
      other: '$count دائرة',
      many: '$count دائرة',
      few: '$count دوائر',
      two: 'دائرتان',
      one: 'دائرة واحدة',
      zero: 'لا دوائر',
    );
    return 'أفلاك التدوير: $path، $_temp0، الخطأ ⁦$errorString%⁩ من حجم المسار.';
  }

  @override
  String get epicyclesWaveValue =>
      'دائرة وموجة: يرسم ارتفاع النقطة أثناء دورانها موجة جيبية.';

  @override
  String get param4DSlice => 'مقطع رباعي الأبعاد';

  @override
  String get moduleTesseract => 'مكعّب رباعي الأبعاد';

  @override
  String get tesseractView => 'عرض رباعي الأبعاد';

  @override
  String get tesseractWireframe => 'الهيكل السلكي للمكعّب الرباعي الأبعاد';

  @override
  String get tesseractHypersphere => 'مقطع كرة فائقة';

  @override
  String get tesseractSlicePosition => 'موضع المقطع (w)';

  @override
  String tesseractAngle(String plane) {
    return 'الدوران في المستوى ⁦$plane⁩';
  }

  @override
  String get tesseractProjectionDistance => 'مسافة الإسقاط (w)';

  @override
  String tesseractAxis(String axis) {
    return 'المحور ⁦$axis⁩';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return 'الدوران: ⁦$angles⁩.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'المقطع عند ⁦w = $wString⁩ فارغ. حرّك w بين ⁦−1⁩ و1 لرؤية مقطع.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'المقطع عند ⁦w = $wString⁩ نقطة.';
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

    return 'المقطع عند ⁦w = $wString⁩ كرة نصف قطرها $radiusString.';
  }

  @override
  String get tesseractLoading => 'جارٍ تحميل الأشكال الرباعية الأبعاد…';

  @override
  String get tesseractUnavailable =>
      'تعذّر تحميل الأشكال الرباعية الأبعاد. أعِد تشغيل التطبيق أو تحميل الصفحة للمحاولة مجددًا.';

  @override
  String get coastlineMeasure => 'قياس';

  @override
  String get coastlineTitle => 'مسطرة الساحل';

  @override
  String get coastlineShape => 'الشكل المرجعي';

  @override
  String get coastlineSnowflake => 'ندفة Koch الثلجية';

  @override
  String get coastlineOpenCurve => 'منحنى Koch المفتوح';

  @override
  String get coastlineReference =>
      'خطوات الفرجار على المنحنى المرجعي. وحدة الطول هي طول ضلع واحد من الشكل الأساسي.';

  @override
  String get coastlineRuler => 'طول المسطرة';

  @override
  String coastlineRulerValue(String ruler) {
    return 'طول المسطرة: $ruler';
  }

  @override
  String get coastlineLength => 'الطول المقاس';

  @override
  String coastlineLengthValue(String length) {
    return 'الطول المقاس: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'البُعد المقدّر: $estimate. المعروف: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'العمق $depth · نطاق المسطرة: من $small إلى $large';
  }

  @override
  String get coastlineChart =>
      'ملاءمة بمقياس لوغاريتمي للمحورين · ⁦البُعد‎ = 1 − ‎الميل⁩';

  @override
  String get coastlineLogRuler => 'اللوغاريتم الطبيعي لطول المسطرة';

  @override
  String get coastlineLogLength => 'اللوغاريتم الطبيعي للطول المقاس';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'طول المسطرة $ruler؛ الطول المقاس $length.';
  }

  @override
  String get coastlineLoading => 'جارٍ قياس المنحنى المرجعي…';

  @override
  String get coastlineUnavailable =>
      'تعذّر تحميل القياس. أغلق «قياس» وأعِد فتحه للمحاولة من جديد، أو أعِد تحميل التطبيق إذا استمرت المشكلة.';

  @override
  String get startupLoading => 'جارٍ التحميل…';

  @override
  String get startupFailed => 'تعذّر بدء التشغيل';

  @override
  String get startupRecovery =>
      'لم يكتمل تحميل التطبيق. أعِد المحاولة أو شغّل التطبيق بالخيار ⁦SAFE_MODE=1⁩ للتشخيص.';

  @override
  String get safeModeBanner =>
      'الوضع الآمن: عُطّل الرسم بالمظلّلات لتشخيص أسباب تعطّل الجهاز.';

  @override
  String get catalogListPreviewApproximate => 'معاينة تقريبية';

  @override
  String get gaussianQuaternionSlice => 'مقطع الرباعيات';

  @override
  String gaussianStepValue(int limit) {
    return 'الحدّ الأقصى لمربّع طول الخطوة: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'بذرة العشوائية: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'الزمن: ⁦$percent%⁩';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'نظام الألوان $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'تلاشي متبادل عند الوصل · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'إعداد التصدير المسبق ⁨$name⁩، $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'إعداد التصدير المسبق ⁨$name⁩، $details، محدّد';
  }

  @override
  String exportPlan(String format, String resolution) {
    return '⁦$format • $resolution⁩';
  }

  @override
  String exportFormatWithFallback(String format, String fallback) {
    return '⁦$format⁩ ($fallback)';
  }

  @override
  String exportFileDetail(String resolution, String format, String size) {
    return '⁦$resolution • $format • $size⁩';
  }

  @override
  String get exportVideoDefaults =>
      'واجهة تصدير الفيديو أولية. اضغط على «تصدير» لاستخدام الخيارات الافتراضية.';

  @override
  String shareFractalCaption(String name) {
    return '⁨$name⁩ في Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog => 'سجل تشخيص Flutter Fractal Forge';

  @override
  String get failureRetry => 'يُرجى إعادة المحاولة.';

  @override
  String get failureStorage =>
      'تحقّق من المساحة المتاحة وأذونات الكتابة ثم أعِد المحاولة.';

  @override
  String get failureDirectory =>
      'تعذّر فتح مجلد الوجهة. تحقّق من صلاحية الوصول ثم أعِد المحاولة.';

  @override
  String get failureUnsupported => 'هذه العملية غير متاحة على هذه المنصة.';

  @override
  String get failureSize => 'اختر حجمًا أصغر للصورة ثم أعِد المحاولة.';

  @override
  String get failureBusy => 'انتظر اكتمال التصدير الحالي ثم أعِد المحاولة.';

  @override
  String get batchRestoreFailed =>
      'تعذّرت استعادة المشهد الأصلي. أعِد فتح الكسيرية.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'جارٍ تصدير ⁦$index/$total⁩: ⁨$name⁩';
  }

  @override
  String get batchBuildingSheet => 'جارٍ إنشاء ورقة المصغّرات…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'أُلغي التصدير بعد ⁦$count/$total⁩';
  }

  @override
  String batchExportLocation(String path) {
    return 'حُفظ في: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'ورقة المصغّرات: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status؛ $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'تعذّر تعيين الخلفية: $error حُفظت النسخة في مجلد التطبيق فقط.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status؛ $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'خطأ في صياغة FRM عند الحرف رقم $position. راجع المثال أدناه.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'متغيّر غير معروف: ⁦$name⁩';
  }

  @override
  String get frmEvaluationFailed =>
      'تعذّر حساب قيمة الصيغة. تحقّق من المتغيّرات والعمليات.';

  @override
  String get cpuFallbackTitle => 'العارض المستقر نشط';

  @override
  String get trajectoryRenderFailed =>
      'تعذّر رسم المسار. أعِد ضبط العرض أو جرّب كسيرية أخرى.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'فحص المعالج المركزي: نجاح، النسبة=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'فحص المعالج المركزي: تحذير، النسبة=$ratio';
  }

  @override
  String get cpuRenderFailed =>
      'تعذّر الرسم بالمعالج المركزي. جرّب كسيرية أخرى.';

  @override
  String get cpuHighResolution => 'دقة عالية ✦';

  @override
  String get rendererHighPrecision => 'دقة حسابية عالية (المعالج المركزي)';

  @override
  String get rendererFiniteTrajectory => 'مسار منتهٍ بطريقة RK4';

  @override
  String get rendererPrecisionPending => 'بانتظار الدقة الأعلى';

  @override
  String get rendererDeepPreview => 'معاينة عميقة بمعالج الرسوميات';

  @override
  String get rendererCpuPrecision => 'دقة المعالج المركزي';

  @override
  String get fourierSpatialView => 'العرض المكاني';

  @override
  String get fourierMagnitude => 'مقدار تحويل Fourier';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees درجة',
      many: '$degrees درجة',
      few: '$degrees درجات',
      two: 'درجتين',
      one: 'درجة واحدة',
      zero: 'صفر درجة',
    );
    return 'محور طاقة Fourier السائد: $orientation بزاوية $_temp0';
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
    return 'طيف Fourier. قدرة الترددات المنخفضة $low بالمئة، والمتوسطة $mid بالمئة، والعالية $high بالمئة. $axis. الإنتروبيا الطيفية $entropy، والتسطّح الطيفي $flatness، وتباين الخواص حسب الاتجاه $anisotropy، والتدفّق الطيفي $flux. تحليل عددي منتهٍ للحقل الأساسي في نافذة العرض الحالية.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'الطيف غير متاح للإطار الحالي. تُعرض آخر نتيجة متاحة. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'عمق الاستدعاء الذاتي: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'شبكة بالأساس 3: ⁦$side × $side⁩';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied خلية مشغولة',
      many: '$occupied خلية مشغولة',
      few: '$occupied خلايا مشغولة',
      two: 'خليتان مشغولتان',
      one: 'خلية واحدة مشغولة',
      zero: 'لا خلايا مشغولة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total خلية',
      many: '$total خلية',
      few: '$total خلايا',
      two: 'خليتان',
      one: 'خلية واحدة',
      zero: 'صفر خلية',
    );
    return '$name، $_temp0، والمجموع $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'تقدير معيار تحويل Fourier المقيّد: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'تقدير أقصى طاقة محتفَظ بها: ⁦$value%⁩';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'تقدير أدنى تسرّب: ⁦$value%⁩';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'حدّ Hilbert–Schmidt: $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations تكرار',
      many: '$iterations تكرارًا',
      few: '$iterations تكرارات',
      two: 'تكرارين',
      one: 'تكرار واحد',
      zero: 'صفر تكرار',
    );
    return 'باقي التقارب: ⁦$value⁩، بعد $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'خطأ في المظلّل';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'المحاولة ⁦$attempt/$total⁩';
  }

  @override
  String get shaderCompilationFailed =>
      'تعذّرت ترجمة برنامج المظلّل. قد لا تتوافق هذه الكسيرية مع جهازك.';

  @override
  String get shaderMissing =>
      'ملف المظلّل غير موجود. يُرجى إعادة تثبيت التطبيق.';

  @override
  String get shaderMemory =>
      'ذاكرة معالج الرسوميات غير كافية. جرّب إغلاق تطبيقات أخرى.';

  @override
  String get shaderUnsupported =>
      'لا يدعم معالج الرسوميات متطلّبات مظلّل هذه الكسيرية.';

  @override
  String get shaderCompilationTip =>
      'قد لا يتوافق مظلّل هذه الكسيرية مع معالج الرسوميات لديك. جرّب نوعًا أبسط من الكسيريات.';

  @override
  String get shaderMissingTip =>
      'يبدو أن ملف المظلّل مفقود. قد تحلّ إعادة تثبيت التطبيق المشكلة.';

  @override
  String get shaderMemoryTip =>
      'أغلق تطبيقات أخرى لتحرير مساحة في ذاكرة معالج الرسوميات، ثم أعِد المحاولة.';

  @override
  String get shaderUnsupportedTip =>
      'قد لا يدعم معالج الرسوميات في جهازك الميزات التي تتطلبها هذه الكسيرية.';

  @override
  String get shaderRestartTip =>
      'إذا استمرت المشكلة، جرّب إعادة تشغيل التطبيق أو الجهاز.';

  @override
  String get errorShowDetails => 'إظهار التفاصيل';

  @override
  String get errorHideDetails => 'إخفاء التفاصيل';

  @override
  String get errorStackTrace => 'تتبّع مكدّس الاستدعاءات';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count سطر إضافي',
      many: 'و$count سطرًا إضافيًا',
      few: 'و$count أسطر إضافية',
      two: 'وسطران إضافيان',
      one: 'وسطر إضافي واحد',
      zero: 'لا أسطر إضافية',
    );
    return '⁦$trace⁩\n… $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'تعذّرت ترجمة برنامج المظلّل أو تحميله. جرّب كسيرية أخرى أو أعِد تشغيل التطبيق.';

  @override
  String get errorNetworkTitle => 'خطأ في الاتصال';

  @override
  String get errorNetworkRecovery =>
      'تعذّر الاتصال. تحقّق من اتصالك بالإنترنت.';

  @override
  String get errorCriticalTitle => 'حدث خلل';

  @override
  String get errorCriticalRecovery =>
      'حدث خطأ غير متوقّع. يُرجى إعادة تشغيل التطبيق.';

  @override
  String get errorGenericTitle => 'حدث خطأ';

  @override
  String get errorGenericRecovery => 'حدث خلل. يُرجى إعادة المحاولة.';

  @override
  String get errorShaderPermanent => 'تعذّر تحميل المظلّل';

  @override
  String get errorShaderIncompatible =>
      'هذه الكسيرية غير متوافقة مع جهازك. جرّب كسيرية أخرى.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'تعذّرت ترجمة برنامج المظلّل. المحاولة $attempt من $total.';
  }

  @override
  String get errorSwitchFractal => 'تغيير الكسيرية';

  @override
  String get shaderLabTitle => 'مختبر المظلّلات';

  @override
  String get shaderLabFailed => 'خطأ في تحميل FragmentProgram';

  @override
  String get shaderLabLoading => 'جارٍ تحميل FragmentProgram…';

  @override
  String get shaderLabLoaded => 'اكتمل تحميل FragmentProgram';

  @override
  String get shaderLabRun => 'تشغيل الاختبار';

  @override
  String get shaderLabRunning => 'جارٍ التشغيل…';

  @override
  String get shaderLabSolid => '1) لون موحّد (Container)';

  @override
  String get shaderLabGradient => '2) تدرّج LinearGradient المدمج';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title (نسبة البكسلات الداكنة: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'جارٍ تحميل المظلّل…';

  @override
  String viewerFourierHint(String action) {
    return 'اعرض الكسيرية الحالية في المجالين المكاني والترددي. $action';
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
    return '⁦$value ($percent%)⁩';
  }

  @override
  String exportTooLarge(int width, int height, int limit) {
    return 'حجم التصدير كبير جدًا: ⁦$width×$height⁩ يتجاوز حدّ البكسلات البالغ $limit. اختر حجمًا أصغر.';
  }

  @override
  String get performanceTitle => 'الأداء';

  @override
  String get performanceShort => 'أداء';

  @override
  String get performanceUnavailable => 'غير متاح';

  @override
  String get performanceBuild => 'البناء';

  @override
  String get performanceRaster => 'التنقيط';

  @override
  String get performanceTotal => 'المجموع';

  @override
  String get performanceLong => 'متأخرة';

  @override
  String get performanceMemory => 'الذاكرة';

  @override
  String get performanceExcellent => 'ممتاز';

  @override
  String get performanceGood => 'جيد';

  @override
  String get performanceFair => 'مقبول';

  @override
  String get performancePoor => 'ضعيف';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رُصدت $count عملية ترجمة للمظلّلات',
      many: 'رُصدت $count عملية ترجمة للمظلّلات',
      few: 'رُصدت $count عمليات ترجمة للمظلّلات',
      two: 'رُصدت عمليتا ترجمة للمظلّلات',
      one: 'رُصدت عملية ترجمة واحدة للمظلّلات',
      zero: 'لم تُرصد أي عملية ترجمة للمظلّلات',
    );
    return '$_temp0';
  }
}
