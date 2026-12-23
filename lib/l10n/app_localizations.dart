// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @moduleMilnorBrieskorn.
  ///
  /// In en, this message translates to:
  /// **'Milnor — Brieskorn Orbit (Inspired)'**
  String get moduleMilnorBrieskorn;

  /// No description provided for @milnorGpuOnly.
  ///
  /// In en, this message translates to:
  /// **'This inspired orbit requires the shader renderer. CPU viewing is not supported; no substitute image is shown.'**
  String get milnorGpuOnly;

  /// Product name. Keep Fractal Forge unchanged.
  ///
  /// In en, this message translates to:
  /// **'Fractal Forge'**
  String get appTitle;

  /// No description provided for @deepestZoom.
  ///
  /// In en, this message translates to:
  /// **'Deepest zoom for this fractal'**
  String get deepestZoom;

  /// No description provided for @catalogOption3Fold.
  ///
  /// In en, this message translates to:
  /// **'3-fold'**
  String get catalogOption3Fold;

  /// No description provided for @catalogOption6Fold.
  ///
  /// In en, this message translates to:
  /// **'6-fold'**
  String get catalogOption6Fold;

  /// No description provided for @catalogOptionBilateral.
  ///
  /// In en, this message translates to:
  /// **'Bilateral'**
  String get catalogOptionBilateral;

  /// No description provided for @catalogOptionBlueYellowOpponent.
  ///
  /// In en, this message translates to:
  /// **'Blue Yellow Opponent'**
  String get catalogOptionBlueYellowOpponent;

  /// No description provided for @catalogOptionClassicBubbles.
  ///
  /// In en, this message translates to:
  /// **'Classic Bubbles'**
  String get catalogOptionClassicBubbles;

  /// No description provided for @catalogOptionCrystalline.
  ///
  /// In en, this message translates to:
  /// **'Crystalline'**
  String get catalogOptionCrystalline;

  /// No description provided for @catalogOptionCube.
  ///
  /// In en, this message translates to:
  /// **'Cube'**
  String get catalogOptionCube;

  /// No description provided for @catalogOptionCubicVoids.
  ///
  /// In en, this message translates to:
  /// **'Cubic Voids'**
  String get catalogOptionCubicVoids;

  /// No description provided for @catalogOptionCubicZZz.
  ///
  /// In en, this message translates to:
  /// **'Cubic z(zz)'**
  String get catalogOptionCubicZZz;

  /// No description provided for @catalogOptionCubicZzZ.
  ///
  /// In en, this message translates to:
  /// **'Cubic (zz)z'**
  String get catalogOptionCubicZzZ;

  /// No description provided for @catalogOptionCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get catalogOptionCustom;

  /// No description provided for @catalogOptionDensity.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get catalogOptionDensity;

  /// No description provided for @catalogOptionHighContrastMono.
  ///
  /// In en, this message translates to:
  /// **'High Contrast Mono'**
  String get catalogOptionHighContrastMono;

  /// No description provided for @catalogOptionHorseshoe.
  ///
  /// In en, this message translates to:
  /// **'Horseshoe'**
  String get catalogOptionHorseshoe;

  /// Short Fractal Flame variation chip for the Lazy Susan (rotating tray) twist inside a disk.
  ///
  /// In en, this message translates to:
  /// **'Lazy Susan'**
  String get catalogOptionLazySusan;

  /// Lyapunov editor: short heading for chips choosing the repeating rate order.
  ///
  /// In en, this message translates to:
  /// **'Rate sequence'**
  String get catalogParamRateSequence;

  /// Lyapunov editor slider for the third rate, 0–4. Keep the symbol C.
  ///
  /// In en, this message translates to:
  /// **'Rate C'**
  String get catalogParamRateC;

  /// Viewer and export error for longer Lyapunov words on CPU. Direct the user to GPU rendering; a CPU preview is not available on every platform.
  ///
  /// In en, this message translates to:
  /// **'This Lyapunov sequence is unavailable on CPU. Switch to GPU.'**
  String get lyapunovGpuOnly;

  /// Viewer and export error when the selected Lazy Susan variation cannot be rendered on CPU. Include both recovery choices.
  ///
  /// In en, this message translates to:
  /// **'Lazy Susan requires the GPU renderer. Switch to GPU or choose another variation.'**
  String get lazySusanGpuOnly;

  /// No description provided for @catalogOptionHydrogenBlue.
  ///
  /// In en, this message translates to:
  /// **'Hydrogen blue'**
  String get catalogOptionHydrogenBlue;

  /// No description provided for @catalogOptionLinear.
  ///
  /// In en, this message translates to:
  /// **'Linear'**
  String get catalogOptionLinear;

  /// No description provided for @catalogOptionMagmaCore.
  ///
  /// In en, this message translates to:
  /// **'Magma Core'**
  String get catalogOptionMagmaCore;

  /// No description provided for @catalogOptionNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get catalogOptionNone;

  /// No description provided for @catalogOptionOctahedron.
  ///
  /// In en, this message translates to:
  /// **'Octahedron'**
  String get catalogOptionOctahedron;

  /// No description provided for @catalogOptionOrganic.
  ///
  /// In en, this message translates to:
  /// **'Organic'**
  String get catalogOptionOrganic;

  /// No description provided for @catalogOptionPearlDrift.
  ///
  /// In en, this message translates to:
  /// **'Pearl Drift'**
  String get catalogOptionPearlDrift;

  /// No description provided for @catalogOptionQuadratic.
  ///
  /// In en, this message translates to:
  /// **'Quadratic'**
  String get catalogOptionQuadratic;

  /// No description provided for @catalogOptionQuadraticJulia.
  ///
  /// In en, this message translates to:
  /// **'Quadratic Julia'**
  String get catalogOptionQuadraticJulia;

  /// No description provided for @catalogOptionSinusoidal.
  ///
  /// In en, this message translates to:
  /// **'Sinusoidal'**
  String get catalogOptionSinusoidal;

  /// No description provided for @catalogOptionSpectral.
  ///
  /// In en, this message translates to:
  /// **'Spectral'**
  String get catalogOptionSpectral;

  /// No description provided for @catalogOptionSphere.
  ///
  /// In en, this message translates to:
  /// **'Sphere'**
  String get catalogOptionSphere;

  /// No description provided for @catalogOptionSpherical.
  ///
  /// In en, this message translates to:
  /// **'Spherical'**
  String get catalogOptionSpherical;

  /// No description provided for @catalogOptionSpiral.
  ///
  /// In en, this message translates to:
  /// **'Spiral'**
  String get catalogOptionSpiral;

  /// No description provided for @catalogOptionSwirl.
  ///
  /// In en, this message translates to:
  /// **'Swirl'**
  String get catalogOptionSwirl;

  /// No description provided for @catalogOptionTetrahedral.
  ///
  /// In en, this message translates to:
  /// **'Tetrahedral'**
  String get catalogOptionTetrahedral;

  /// No description provided for @catalogOptionTorus.
  ///
  /// In en, this message translates to:
  /// **'Torus'**
  String get catalogOptionTorus;

  /// No description provided for @catalogOptionViridisDepth.
  ///
  /// In en, this message translates to:
  /// **'Viridis Depth'**
  String get catalogOptionViridisDepth;

  /// No description provided for @catalogOptionWarmCoolRelief.
  ///
  /// In en, this message translates to:
  /// **'Warm Cool Relief'**
  String get catalogOptionWarmCoolRelief;

  /// No description provided for @catalogParamAImag.
  ///
  /// In en, this message translates to:
  /// **'a (imag)'**
  String get catalogParamAImag;

  /// No description provided for @catalogParamAReal.
  ///
  /// In en, this message translates to:
  /// **'a (real)'**
  String get catalogParamAReal;

  /// No description provided for @catalogParamAdvection.
  ///
  /// In en, this message translates to:
  /// **'Advection'**
  String get catalogParamAdvection;

  /// No description provided for @catalogParamAffineScale.
  ///
  /// In en, this message translates to:
  /// **'Affine Scale'**
  String get catalogParamAffineScale;

  /// No description provided for @catalogParamAffineWeight.
  ///
  /// In en, this message translates to:
  /// **'Affine Weight'**
  String get catalogParamAffineWeight;

  /// No description provided for @catalogParamAlpha.
  ///
  /// In en, this message translates to:
  /// **'Alpha'**
  String get catalogParamAlpha;

  /// No description provided for @catalogParamAlphaWeight.
  ///
  /// In en, this message translates to:
  /// **'Alpha Weight'**
  String get catalogParamAlphaWeight;

  /// No description provided for @catalogParamAngularRepeats.
  ///
  /// In en, this message translates to:
  /// **'Angular Repeats'**
  String get catalogParamAngularRepeats;

  /// No description provided for @catalogParamArchesPerSpan.
  ///
  /// In en, this message translates to:
  /// **'Arches per Span'**
  String get catalogParamArchesPerSpan;

  /// No description provided for @catalogParamAutomatonMode.
  ///
  /// In en, this message translates to:
  /// **'Automaton Mode'**
  String get catalogParamAutomatonMode;

  /// No description provided for @catalogParamBImag.
  ///
  /// In en, this message translates to:
  /// **'b (imag)'**
  String get catalogParamBImag;

  /// No description provided for @catalogParamBReal.
  ///
  /// In en, this message translates to:
  /// **'b (real)'**
  String get catalogParamBReal;

  /// No description provided for @catalogParamBarThickness.
  ///
  /// In en, this message translates to:
  /// **'Bar Thickness'**
  String get catalogParamBarThickness;

  /// No description provided for @catalogParamBaseFrequency.
  ///
  /// In en, this message translates to:
  /// **'Base Frequency'**
  String get catalogParamBaseFrequency;

  /// Number of basins of attraction.
  ///
  /// In en, this message translates to:
  /// **'Basin Count'**
  String get catalogParamBasinCount;

  /// No description provided for @catalogParamBetaWeight.
  ///
  /// In en, this message translates to:
  /// **'Beta Weight'**
  String get catalogParamBetaWeight;

  /// Cellular automata bit mask for the neighbour counts that create a cell.
  ///
  /// In en, this message translates to:
  /// **'Birth mask'**
  String get catalogParamBirthMask;

  /// Angle between recursive branches.
  ///
  /// In en, this message translates to:
  /// **'Branch Angle'**
  String get catalogParamBranchAngle;

  /// No description provided for @catalogParamBranchDensity.
  ///
  /// In en, this message translates to:
  /// **'Branch Density'**
  String get catalogParamBranchDensity;

  /// No description provided for @catalogParamBranchPoint.
  ///
  /// In en, this message translates to:
  /// **'Branch Point'**
  String get catalogParamBranchPoint;

  /// No description provided for @catalogParamBranchRatio.
  ///
  /// In en, this message translates to:
  /// **'Branch Ratio'**
  String get catalogParamBranchRatio;

  /// No description provided for @catalogParamBranchScale.
  ///
  /// In en, this message translates to:
  /// **'Branch Scale'**
  String get catalogParamBranchScale;

  /// No description provided for @catalogParamBranchSpread.
  ///
  /// In en, this message translates to:
  /// **'Branch Spread'**
  String get catalogParamBranchSpread;

  /// No description provided for @catalogParamBulbPower.
  ///
  /// In en, this message translates to:
  /// **'Bulb Power'**
  String get catalogParamBulbPower;

  /// No description provided for @catalogParamC2Imag.
  ///
  /// In en, this message translates to:
  /// **'C2 imag'**
  String get catalogParamC2Imag;

  /// No description provided for @catalogParamC2Real.
  ///
  /// In en, this message translates to:
  /// **'C2 real'**
  String get catalogParamC2Real;

  /// No description provided for @catalogParamCImag.
  ///
  /// In en, this message translates to:
  /// **'C Imag'**
  String get catalogParamCImag;

  /// No description provided for @catalogParamCImagLabel.
  ///
  /// In en, this message translates to:
  /// **'C imag'**
  String get catalogParamCImagLabel;

  /// No description provided for @catalogParamCReal.
  ///
  /// In en, this message translates to:
  /// **'C Real'**
  String get catalogParamCReal;

  /// No description provided for @catalogParamCRealLabel.
  ///
  /// In en, this message translates to:
  /// **'C real'**
  String get catalogParamCRealLabel;

  /// No description provided for @catalogParamCanopySpread.
  ///
  /// In en, this message translates to:
  /// **'Canopy Spread'**
  String get catalogParamCanopySpread;

  /// No description provided for @catalogParamCellJitter.
  ///
  /// In en, this message translates to:
  /// **'Cell Jitter'**
  String get catalogParamCellJitter;

  /// No description provided for @catalogParamCellScale.
  ///
  /// In en, this message translates to:
  /// **'Cell Scale'**
  String get catalogParamCellScale;

  /// No description provided for @catalogParamCellsPerUnit.
  ///
  /// In en, this message translates to:
  /// **'Cells per Unit'**
  String get catalogParamCellsPerUnit;

  /// No description provided for @catalogParamChamberGrowth.
  ///
  /// In en, this message translates to:
  /// **'Chamber Growth'**
  String get catalogParamChamberGrowth;

  /// No description provided for @catalogParamChildDivisor.
  ///
  /// In en, this message translates to:
  /// **'Child Divisor'**
  String get catalogParamChildDivisor;

  /// No description provided for @catalogParamChildRatio.
  ///
  /// In en, this message translates to:
  /// **'Child Ratio'**
  String get catalogParamChildRatio;

  /// No description provided for @catalogParamChildScale.
  ///
  /// In en, this message translates to:
  /// **'Child Scale'**
  String get catalogParamChildScale;

  /// No description provided for @catalogParamChirpPeriod.
  ///
  /// In en, this message translates to:
  /// **'Chirp Period'**
  String get catalogParamChirpPeriod;

  /// No description provided for @catalogParamCircleRadius.
  ///
  /// In en, this message translates to:
  /// **'Circle Radius'**
  String get catalogParamCircleRadius;

  /// No description provided for @catalogParamCircles.
  ///
  /// In en, this message translates to:
  /// **'Circles'**
  String get catalogParamCircles;

  /// No description provided for @catalogParamCoefficientDecay.
  ///
  /// In en, this message translates to:
  /// **'Coefficient Decay'**
  String get catalogParamCoefficientDecay;

  /// No description provided for @catalogParamColorCount.
  ///
  /// In en, this message translates to:
  /// **'Color count'**
  String get catalogParamColorCount;

  /// No description provided for @catalogParamColorMode.
  ///
  /// In en, this message translates to:
  /// **'Color Mode'**
  String get catalogParamColorMode;

  /// No description provided for @catalogParamColorSpeed.
  ///
  /// In en, this message translates to:
  /// **'Color speed'**
  String get catalogParamColorSpeed;

  /// No description provided for @catalogParamColourCycle.
  ///
  /// In en, this message translates to:
  /// **'Colour Cycle'**
  String get catalogParamColourCycle;

  /// No description provided for @catalogParamComplexity.
  ///
  /// In en, this message translates to:
  /// **'Complexity'**
  String get catalogParamComplexity;

  /// No description provided for @catalogParamConformalWarp.
  ///
  /// In en, this message translates to:
  /// **'Conformal Warp'**
  String get catalogParamConformalWarp;

  /// No description provided for @catalogParamConstant.
  ///
  /// In en, this message translates to:
  /// **'Constant'**
  String get catalogParamConstant;

  /// No description provided for @catalogParamConstantImag.
  ///
  /// In en, this message translates to:
  /// **'Constant Imag'**
  String get catalogParamConstantImag;

  /// No description provided for @catalogParamConstantReal.
  ///
  /// In en, this message translates to:
  /// **'Constant Real'**
  String get catalogParamConstantReal;

  /// No description provided for @catalogParamControlSeed.
  ///
  /// In en, this message translates to:
  /// **'Control Seed'**
  String get catalogParamControlSeed;

  /// No description provided for @catalogParamCoupling.
  ///
  /// In en, this message translates to:
  /// **'Coupling'**
  String get catalogParamCoupling;

  /// No description provided for @catalogParamCriticalOrbitMode.
  ///
  /// In en, this message translates to:
  /// **'Critical Orbit Mode'**
  String get catalogParamCriticalOrbitMode;

  /// No description provided for @catalogParamCriticalPerturbation.
  ///
  /// In en, this message translates to:
  /// **'Critical Perturbation'**
  String get catalogParamCriticalPerturbation;

  /// No description provided for @catalogParamCriticalPointIm.
  ///
  /// In en, this message translates to:
  /// **'Critical Point Im'**
  String get catalogParamCriticalPointIm;

  /// No description provided for @catalogParamCriticalPointRe.
  ///
  /// In en, this message translates to:
  /// **'Critical Point Re'**
  String get catalogParamCriticalPointRe;

  /// No description provided for @catalogParamCurvature.
  ///
  /// In en, this message translates to:
  /// **'Curvature'**
  String get catalogParamCurvature;

  /// No description provided for @catalogParamCurveMode.
  ///
  /// In en, this message translates to:
  /// **'Curve Mode'**
  String get catalogParamCurveMode;

  /// No description provided for @catalogParamCutRadius.
  ///
  /// In en, this message translates to:
  /// **'Cut Radius'**
  String get catalogParamCutRadius;

  /// No description provided for @catalogParamDamping.
  ///
  /// In en, this message translates to:
  /// **'Damping'**
  String get catalogParamDamping;

  /// No description provided for @catalogParamDeformMode.
  ///
  /// In en, this message translates to:
  /// **'Deform Mode'**
  String get catalogParamDeformMode;

  /// No description provided for @catalogParamDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get catalogParamDegree;

  /// No description provided for @catalogParamDensityGain.
  ///
  /// In en, this message translates to:
  /// **'Density Gain'**
  String get catalogParamDensityGain;

  /// No description provided for @catalogParamDepth.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get catalogParamDepth;

  /// No description provided for @catalogParamDiffractionMode.
  ///
  /// In en, this message translates to:
  /// **'Diffraction Mode'**
  String get catalogParamDiffractionMode;

  /// No description provided for @catalogParamDiffusionU.
  ///
  /// In en, this message translates to:
  /// **'Diffusion U'**
  String get catalogParamDiffusionU;

  /// No description provided for @catalogParamDiffusionV.
  ///
  /// In en, this message translates to:
  /// **'Diffusion V'**
  String get catalogParamDiffusionV;

  /// No description provided for @catalogParamDigitBase.
  ///
  /// In en, this message translates to:
  /// **'Digit Base'**
  String get catalogParamDigitBase;

  /// No description provided for @catalogParamDiscSize.
  ///
  /// In en, this message translates to:
  /// **'Disc Size'**
  String get catalogParamDiscSize;

  /// No description provided for @catalogParamDiscView.
  ///
  /// In en, this message translates to:
  /// **'Disc View'**
  String get catalogParamDiscView;

  /// No description provided for @catalogParamDiskTilt.
  ///
  /// In en, this message translates to:
  /// **'Disk Tilt'**
  String get catalogParamDiskTilt;

  /// No description provided for @catalogParamDispersion.
  ///
  /// In en, this message translates to:
  /// **'Dispersion'**
  String get catalogParamDispersion;

  /// No description provided for @catalogParamDivergenceAngle.
  ///
  /// In en, this message translates to:
  /// **'Divergence Angle'**
  String get catalogParamDivergenceAngle;

  /// No description provided for @catalogParamDomainWarp.
  ///
  /// In en, this message translates to:
  /// **'Domain Warp'**
  String get catalogParamDomainWarp;

  /// No description provided for @catalogParamDrosteScale.
  ///
  /// In en, this message translates to:
  /// **'Droste Scale'**
  String get catalogParamDrosteScale;

  /// No description provided for @catalogParamDualCoupling.
  ///
  /// In en, this message translates to:
  /// **'Dual Coupling'**
  String get catalogParamDualCoupling;

  /// No description provided for @catalogParamEchoScale.
  ///
  /// In en, this message translates to:
  /// **'Echo Scale'**
  String get catalogParamEchoScale;

  /// No description provided for @catalogParamEdgeFraction.
  ///
  /// In en, this message translates to:
  /// **'Edge Fraction'**
  String get catalogParamEdgeFraction;

  /// No description provided for @catalogParamEdgeWeight.
  ///
  /// In en, this message translates to:
  /// **'Edge Weight'**
  String get catalogParamEdgeWeight;

  /// No description provided for @catalogParamEpsilon.
  ///
  /// In en, this message translates to:
  /// **'Epsilon'**
  String get catalogParamEpsilon;

  /// No description provided for @catalogParamEquipotentialBands.
  ///
  /// In en, this message translates to:
  /// **'Equipotential Bands'**
  String get catalogParamEquipotentialBands;

  /// No description provided for @catalogParamExponentBase.
  ///
  /// In en, this message translates to:
  /// **'Exponent Base'**
  String get catalogParamExponentBase;

  /// No description provided for @catalogParamExponentN1.
  ///
  /// In en, this message translates to:
  /// **'Exponent n1'**
  String get catalogParamExponentN1;

  /// No description provided for @catalogParamExponentN2.
  ///
  /// In en, this message translates to:
  /// **'Exponent n2'**
  String get catalogParamExponentN2;

  /// No description provided for @catalogParamFamilyMix.
  ///
  /// In en, this message translates to:
  /// **'Family Mix'**
  String get catalogParamFamilyMix;

  /// Rate at which the reaction-diffusion system receives fresh reactant.
  ///
  /// In en, this message translates to:
  /// **'Feed Rate'**
  String get catalogParamFeedRate;

  /// No description provided for @catalogParamFiberWinding.
  ///
  /// In en, this message translates to:
  /// **'Fiber Winding'**
  String get catalogParamFiberWinding;

  /// No description provided for @catalogParamFieldMode.
  ///
  /// In en, this message translates to:
  /// **'Field Mode'**
  String get catalogParamFieldMode;

  /// No description provided for @catalogParamFiligree.
  ///
  /// In en, this message translates to:
  /// **'Filigree'**
  String get catalogParamFiligree;

  /// No description provided for @catalogParamFlowStrength.
  ///
  /// In en, this message translates to:
  /// **'Flow Strength'**
  String get catalogParamFlowStrength;

  /// No description provided for @catalogParamFoldAxis.
  ///
  /// In en, this message translates to:
  /// **'Fold Axis'**
  String get catalogParamFoldAxis;

  /// Boundary at which the Mandelbox reflection applies.
  ///
  /// In en, this message translates to:
  /// **'Fold Limit'**
  String get catalogParamFoldLimit;

  /// No description provided for @catalogParamFoldRotation.
  ///
  /// In en, this message translates to:
  /// **'Fold Rotation'**
  String get catalogParamFoldRotation;

  /// No description provided for @catalogParamFoldScale.
  ///
  /// In en, this message translates to:
  /// **'Fold Scale'**
  String get catalogParamFoldScale;

  /// No description provided for @catalogParamFolding.
  ///
  /// In en, this message translates to:
  /// **'Folding'**
  String get catalogParamFolding;

  /// No description provided for @catalogParamFoldingVariant.
  ///
  /// In en, this message translates to:
  /// **'Folding Variant'**
  String get catalogParamFoldingVariant;

  /// No description provided for @catalogParamFractalFormula.
  ///
  /// In en, this message translates to:
  /// **'Fractal Formula'**
  String get catalogParamFractalFormula;

  /// No description provided for @catalogParamFriction.
  ///
  /// In en, this message translates to:
  /// **'Friction'**
  String get catalogParamFriction;

  /// No description provided for @catalogParamGammaWeight.
  ///
  /// In en, this message translates to:
  /// **'Gamma Weight'**
  String get catalogParamGammaWeight;

  /// No description provided for @catalogParamGeneratorCount.
  ///
  /// In en, this message translates to:
  /// **'Generator Count'**
  String get catalogParamGeneratorCount;

  /// No description provided for @catalogParamGraphThickness.
  ///
  /// In en, this message translates to:
  /// **'Graph Thickness'**
  String get catalogParamGraphThickness;

  /// No description provided for @catalogParamGratingAperture.
  ///
  /// In en, this message translates to:
  /// **'Grating Aperture'**
  String get catalogParamGratingAperture;

  /// No description provided for @catalogParamGrowthCenter.
  ///
  /// In en, this message translates to:
  /// **'Growth Center'**
  String get catalogParamGrowthCenter;

  /// No description provided for @catalogParamGrowthSpeed.
  ///
  /// In en, this message translates to:
  /// **'Growth Speed'**
  String get catalogParamGrowthSpeed;

  /// No description provided for @catalogParamGrowthWidth.
  ///
  /// In en, this message translates to:
  /// **'Growth Width'**
  String get catalogParamGrowthWidth;

  /// No description provided for @catalogParamHamiltonianEnergy.
  ///
  /// In en, this message translates to:
  /// **'Hamiltonian Energy'**
  String get catalogParamHamiltonianEnergy;

  /// No description provided for @catalogParamInnerScale.
  ///
  /// In en, this message translates to:
  /// **'Inner Scale'**
  String get catalogParamInnerScale;

  /// No description provided for @catalogParamIntegrationStep.
  ///
  /// In en, this message translates to:
  /// **'Integration Step'**
  String get catalogParamIntegrationStep;

  /// No description provided for @catalogParamIntermittency.
  ///
  /// In en, this message translates to:
  /// **'Intermittency'**
  String get catalogParamIntermittency;

  /// No description provided for @catalogParamInversionRadius.
  ///
  /// In en, this message translates to:
  /// **'Inversion Radius'**
  String get catalogParamInversionRadius;

  /// No description provided for @catalogParamInvolutionA.
  ///
  /// In en, this message translates to:
  /// **'Involution a'**
  String get catalogParamInvolutionA;

  /// No description provided for @catalogParamIterationScheme.
  ///
  /// In en, this message translates to:
  /// **'Iteration Scheme'**
  String get catalogParamIterationScheme;

  /// No description provided for @catalogParamJuliaCIm.
  ///
  /// In en, this message translates to:
  /// **'Julia c Im'**
  String get catalogParamJuliaCIm;

  /// No description provided for @catalogParamJuliaCImaginary.
  ///
  /// In en, this message translates to:
  /// **'Julia c imaginary'**
  String get catalogParamJuliaCImaginary;

  /// No description provided for @catalogParamJuliaCRe.
  ///
  /// In en, this message translates to:
  /// **'Julia c Re'**
  String get catalogParamJuliaCRe;

  /// No description provided for @catalogParamJuliaCReal.
  ///
  /// In en, this message translates to:
  /// **'Julia c real'**
  String get catalogParamJuliaCReal;

  /// No description provided for @catalogParamJuliaImag.
  ///
  /// In en, this message translates to:
  /// **'Julia Imag'**
  String get catalogParamJuliaImag;

  /// No description provided for @catalogParamJuliaMode.
  ///
  /// In en, this message translates to:
  /// **'Julia Mode'**
  String get catalogParamJuliaMode;

  /// No description provided for @catalogParamJuliaReal.
  ///
  /// In en, this message translates to:
  /// **'Julia Real'**
  String get catalogParamJuliaReal;

  /// No description provided for @catalogParamJumpRatio.
  ///
  /// In en, this message translates to:
  /// **'Jump Ratio'**
  String get catalogParamJumpRatio;

  /// No description provided for @catalogParamJumpiness.
  ///
  /// In en, this message translates to:
  /// **'Jumpiness'**
  String get catalogParamJumpiness;

  /// Probability of retaining a subcell, from 0 to 1.
  ///
  /// In en, this message translates to:
  /// **'Keep Probability'**
  String get catalogParamKeepProbability;

  /// No description provided for @catalogParamKernelRadius.
  ///
  /// In en, this message translates to:
  /// **'Kernel Radius'**
  String get catalogParamKernelRadius;

  /// No description provided for @catalogParamKeyframePhase.
  ///
  /// In en, this message translates to:
  /// **'Keyframe Phase'**
  String get catalogParamKeyframePhase;

  /// Removal rate in the reaction-diffusion system.
  ///
  /// In en, this message translates to:
  /// **'Kill Rate'**
  String get catalogParamKillRate;

  /// No description provided for @catalogParamKnotTurns.
  ///
  /// In en, this message translates to:
  /// **'Knot Turns'**
  String get catalogParamKnotTurns;

  /// A measure of the distribution of gaps in a fractal.
  ///
  /// In en, this message translates to:
  /// **'Lacunarity'**
  String get catalogParamLacunarity;

  /// No description provided for @catalogParamLambdaIm.
  ///
  /// In en, this message translates to:
  /// **'Lambda Im'**
  String get catalogParamLambdaIm;

  /// No description provided for @catalogParamLambdaRe.
  ///
  /// In en, this message translates to:
  /// **'Lambda Re'**
  String get catalogParamLambdaRe;

  /// No description provided for @catalogParamLatticeDensity.
  ///
  /// In en, this message translates to:
  /// **'Lattice Density'**
  String get catalogParamLatticeDensity;

  /// No description provided for @catalogParamLatticeMode.
  ///
  /// In en, this message translates to:
  /// **'Lattice Mode'**
  String get catalogParamLatticeMode;

  /// Scale of a regular mathematical lattice.
  ///
  /// In en, this message translates to:
  /// **'Lattice Scale'**
  String get catalogParamLatticeScale;

  /// No description provided for @catalogParamLensMass.
  ///
  /// In en, this message translates to:
  /// **'Lens Mass'**
  String get catalogParamLensMass;

  /// No description provided for @catalogParamLineThickness.
  ///
  /// In en, this message translates to:
  /// **'Line Thickness'**
  String get catalogParamLineThickness;

  /// No description provided for @catalogParamLineWeight.
  ///
  /// In en, this message translates to:
  /// **'Line Weight'**
  String get catalogParamLineWeight;

  /// No description provided for @catalogParamLoxodromicTwist.
  ///
  /// In en, this message translates to:
  /// **'Loxodromic Twist'**
  String get catalogParamLoxodromicTwist;

  /// No description provided for @catalogParamMapVariant.
  ///
  /// In en, this message translates to:
  /// **'Map Variant'**
  String get catalogParamMapVariant;

  /// Minimum iteration count before escape can be reported.
  ///
  /// In en, this message translates to:
  /// **'Min escape iterations'**
  String get catalogParamMinEscapeIterations;

  /// No description provided for @catalogParamMirrorFolds.
  ///
  /// In en, this message translates to:
  /// **'Mirror Folds'**
  String get catalogParamMirrorFolds;

  /// No description provided for @catalogParamMobiusP.
  ///
  /// In en, this message translates to:
  /// **'Möbius p'**
  String get catalogParamMobiusP;

  /// No description provided for @catalogParamMobiusQ.
  ///
  /// In en, this message translates to:
  /// **'Möbius q'**
  String get catalogParamMobiusQ;

  /// No description provided for @catalogParamMobiusR.
  ///
  /// In en, this message translates to:
  /// **'Möbius r'**
  String get catalogParamMobiusR;

  /// No description provided for @catalogParamMobiusS.
  ///
  /// In en, this message translates to:
  /// **'Möbius s'**
  String get catalogParamMobiusS;

  /// No description provided for @catalogParamMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get catalogParamMode;

  /// No description provided for @catalogParamModulus.
  ///
  /// In en, this message translates to:
  /// **'Modulus'**
  String get catalogParamModulus;

  /// No description provided for @catalogParamModulusK.
  ///
  /// In en, this message translates to:
  /// **'Modulus k'**
  String get catalogParamModulusK;

  /// No description provided for @catalogParamMomentumKickL.
  ///
  /// In en, this message translates to:
  /// **'Momentum Kick L'**
  String get catalogParamMomentumKickL;

  /// No description provided for @catalogParamMortality.
  ///
  /// In en, this message translates to:
  /// **'Mortality'**
  String get catalogParamMortality;

  /// No description provided for @catalogParamMosaicMode.
  ///
  /// In en, this message translates to:
  /// **'Mosaic Mode'**
  String get catalogParamMosaicMode;

  /// No description provided for @catalogParamMotifIdentityFixed.
  ///
  /// In en, this message translates to:
  /// **'Motif Identity (fixed)'**
  String get catalogParamMotifIdentityFixed;

  /// No description provided for @catalogParamMotionRate.
  ///
  /// In en, this message translates to:
  /// **'Motion Rate'**
  String get catalogParamMotionRate;

  /// No description provided for @catalogParamMultiplier.
  ///
  /// In en, this message translates to:
  /// **'Multiplier'**
  String get catalogParamMultiplier;

  /// No description provided for @catalogParamNesting.
  ///
  /// In en, this message translates to:
  /// **'Nesting'**
  String get catalogParamNesting;

  /// No description provided for @catalogParamNewtonDamping.
  ///
  /// In en, this message translates to:
  /// **'Newton Damping'**
  String get catalogParamNewtonDamping;

  /// No description provided for @catalogParamNodalSharpness.
  ///
  /// In en, this message translates to:
  /// **'Nodal Sharpness'**
  String get catalogParamNodalSharpness;

  /// Elliptic nome. Leave the mathematical symbol q unchanged.
  ///
  /// In en, this message translates to:
  /// **'Nome q'**
  String get catalogParamNomeQ;

  /// No description provided for @catalogParamOffsetImag.
  ///
  /// In en, this message translates to:
  /// **'Offset Imag'**
  String get catalogParamOffsetImag;

  /// No description provided for @catalogParamOffsetReal.
  ///
  /// In en, this message translates to:
  /// **'Offset Real'**
  String get catalogParamOffsetReal;

  /// No description provided for @catalogParamOrbitDwell.
  ///
  /// In en, this message translates to:
  /// **'Orbit Dwell'**
  String get catalogParamOrbitDwell;

  /// Imaginary component of the initial orbit value.
  ///
  /// In en, this message translates to:
  /// **'Orbit Seed Im'**
  String get catalogParamOrbitSeedIm;

  /// Real component of the initial orbit value.
  ///
  /// In en, this message translates to:
  /// **'Orbit Seed Re'**
  String get catalogParamOrbitSeedRe;

  /// No description provided for @catalogParamOrbitalScale.
  ///
  /// In en, this message translates to:
  /// **'Orbital Scale'**
  String get catalogParamOrbitalScale;

  /// No description provided for @catalogParamOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get catalogParamOrder;

  /// No description provided for @catalogParamOrderNu.
  ///
  /// In en, this message translates to:
  /// **'Order (nu)'**
  String get catalogParamOrderNu;

  /// No description provided for @catalogParamOuterNoise.
  ///
  /// In en, this message translates to:
  /// **'Outer Noise'**
  String get catalogParamOuterNoise;

  /// No description provided for @catalogParamPackingScale.
  ///
  /// In en, this message translates to:
  /// **'Packing Scale'**
  String get catalogParamPackingScale;

  /// No description provided for @catalogParamPaletteShift.
  ///
  /// In en, this message translates to:
  /// **'Palette Shift'**
  String get catalogParamPaletteShift;

  /// No description provided for @catalogParamPathMode.
  ///
  /// In en, this message translates to:
  /// **'Path Mode'**
  String get catalogParamPathMode;

  /// No description provided for @catalogParamPatternScale.
  ///
  /// In en, this message translates to:
  /// **'Pattern Scale'**
  String get catalogParamPatternScale;

  /// No description provided for @catalogParamPearlRadius.
  ///
  /// In en, this message translates to:
  /// **'Pearl Radius'**
  String get catalogParamPearlRadius;

  /// No description provided for @catalogParamPetalCount.
  ///
  /// In en, this message translates to:
  /// **'Petal Count'**
  String get catalogParamPetalCount;

  /// No description provided for @catalogParamPhase.
  ///
  /// In en, this message translates to:
  /// **'Phase'**
  String get catalogParamPhase;

  /// No description provided for @catalogParamPhoenixCImaginary.
  ///
  /// In en, this message translates to:
  /// **'Phoenix c imaginary'**
  String get catalogParamPhoenixCImaginary;

  /// No description provided for @catalogParamPhoenixCReal.
  ///
  /// In en, this message translates to:
  /// **'Phoenix c real'**
  String get catalogParamPhoenixCReal;

  /// No description provided for @catalogParamPhoenixDegree.
  ///
  /// In en, this message translates to:
  /// **'Phoenix degree'**
  String get catalogParamPhoenixDegree;

  /// No description provided for @catalogParamPhoenixFeedback.
  ///
  /// In en, this message translates to:
  /// **'Phoenix feedback'**
  String get catalogParamPhoenixFeedback;

  /// No description provided for @catalogParamPlaneAngleA.
  ///
  /// In en, this message translates to:
  /// **'Plane Angle A'**
  String get catalogParamPlaneAngleA;

  /// No description provided for @catalogParamPlaneAngleB.
  ///
  /// In en, this message translates to:
  /// **'Plane Angle B'**
  String get catalogParamPlaneAngleB;

  /// No description provided for @catalogParamPlantDiffusion.
  ///
  /// In en, this message translates to:
  /// **'Plant Diffusion'**
  String get catalogParamPlantDiffusion;

  /// No description provided for @catalogParamPoints.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get catalogParamPoints;

  /// No description provided for @catalogParamPolygonSides.
  ///
  /// In en, this message translates to:
  /// **'Polygon Sides'**
  String get catalogParamPolygonSides;

  /// No description provided for @catalogParamPolygonSidesP.
  ///
  /// In en, this message translates to:
  /// **'Polygon Sides p'**
  String get catalogParamPolygonSidesP;

  /// No description provided for @catalogParamPolygonSpread.
  ///
  /// In en, this message translates to:
  /// **'Polygon Spread'**
  String get catalogParamPolygonSpread;

  /// No description provided for @catalogParamPolygonsPerVertexQ.
  ///
  /// In en, this message translates to:
  /// **'Polygons per Vertex q'**
  String get catalogParamPolygonsPerVertexQ;

  /// No description provided for @catalogParamPolylogOrder.
  ///
  /// In en, this message translates to:
  /// **'Polylog Order'**
  String get catalogParamPolylogOrder;

  /// No description provided for @catalogParamPolynomial.
  ///
  /// In en, this message translates to:
  /// **'Polynomial'**
  String get catalogParamPolynomial;

  /// No description provided for @catalogParamPolynomialDegree.
  ///
  /// In en, this message translates to:
  /// **'Polynomial Degree'**
  String get catalogParamPolynomialDegree;

  /// No description provided for @catalogParamPolynomialOrder.
  ///
  /// In en, this message translates to:
  /// **'Polynomial Order'**
  String get catalogParamPolynomialOrder;

  /// No description provided for @catalogParamPositionKickK.
  ///
  /// In en, this message translates to:
  /// **'Position Kick K'**
  String get catalogParamPositionKickK;

  /// No description provided for @catalogParamPowerD.
  ///
  /// In en, this message translates to:
  /// **'Power (d)'**
  String get catalogParamPowerD;

  /// No description provided for @catalogParamPowerM.
  ///
  /// In en, this message translates to:
  /// **'Power m'**
  String get catalogParamPowerM;

  /// No description provided for @catalogParamPowerN.
  ///
  /// In en, this message translates to:
  /// **'Power n'**
  String get catalogParamPowerN;

  /// No description provided for @catalogParamPredation.
  ///
  /// In en, this message translates to:
  /// **'Predation'**
  String get catalogParamPredation;

  /// No description provided for @catalogParamPredatorDeath.
  ///
  /// In en, this message translates to:
  /// **'Predator Death'**
  String get catalogParamPredatorDeath;

  /// No description provided for @catalogParamPredatorDiffusion.
  ///
  /// In en, this message translates to:
  /// **'Predator Diffusion'**
  String get catalogParamPredatorDiffusion;

  /// No description provided for @catalogParamPresetScale.
  ///
  /// In en, this message translates to:
  /// **'Preset Scale'**
  String get catalogParamPresetScale;

  /// No description provided for @catalogParamPreyDiffusion.
  ///
  /// In en, this message translates to:
  /// **'Prey Diffusion'**
  String get catalogParamPreyDiffusion;

  /// No description provided for @catalogParamPreyGrowth.
  ///
  /// In en, this message translates to:
  /// **'Prey Growth'**
  String get catalogParamPreyGrowth;

  /// No description provided for @catalogParamPrimeP.
  ///
  /// In en, this message translates to:
  /// **'Prime p'**
  String get catalogParamPrimeP;

  /// No description provided for @catalogParamQDeformation.
  ///
  /// In en, this message translates to:
  /// **'q Deformation'**
  String get catalogParamQDeformation;

  /// No description provided for @catalogParamQuasiFuchsianBend.
  ///
  /// In en, this message translates to:
  /// **'Quasi-Fuchsian Bend'**
  String get catalogParamQuasiFuchsianBend;

  /// No description provided for @catalogParamQuasiperiodicForcing.
  ///
  /// In en, this message translates to:
  /// **'Quasiperiodic Forcing'**
  String get catalogParamQuasiperiodicForcing;

  /// No description provided for @catalogParamRadialRepeats.
  ///
  /// In en, this message translates to:
  /// **'Radial Repeats'**
  String get catalogParamRadialRepeats;

  /// No description provided for @catalogParamRadialSymmetry.
  ///
  /// In en, this message translates to:
  /// **'Radial Symmetry'**
  String get catalogParamRadialSymmetry;

  /// No description provided for @catalogParamRadiusRatio.
  ///
  /// In en, this message translates to:
  /// **'Radius Ratio'**
  String get catalogParamRadiusRatio;

  /// No description provided for @catalogParamRainfall.
  ///
  /// In en, this message translates to:
  /// **'Rainfall'**
  String get catalogParamRainfall;

  /// No description provided for @catalogParamRandomSeed.
  ///
  /// In en, this message translates to:
  /// **'Random Seed'**
  String get catalogParamRandomSeed;

  /// No description provided for @catalogParamRayDensity.
  ///
  /// In en, this message translates to:
  /// **'Ray Density'**
  String get catalogParamRayDensity;

  /// Maximum number of ray marching steps.
  ///
  /// In en, this message translates to:
  /// **'Ray Steps'**
  String get catalogParamRaySteps;

  /// No description provided for @catalogParamRecursiveDetail.
  ///
  /// In en, this message translates to:
  /// **'Recursive Detail'**
  String get catalogParamRecursiveDetail;

  /// Duration of the inactive phase of a cell after excitation.
  ///
  /// In en, this message translates to:
  /// **'Refractory Period'**
  String get catalogParamRefractoryPeriod;

  /// No description provided for @catalogParamRelaxation.
  ///
  /// In en, this message translates to:
  /// **'Relaxation'**
  String get catalogParamRelaxation;

  /// No description provided for @catalogParamResonanceMode.
  ///
  /// In en, this message translates to:
  /// **'Resonance Mode'**
  String get catalogParamResonanceMode;

  /// No description provided for @catalogParamRiddleScale.
  ///
  /// In en, this message translates to:
  /// **'Riddle Scale'**
  String get catalogParamRiddleScale;

  /// No description provided for @catalogParamRidgeMix.
  ///
  /// In en, this message translates to:
  /// **'Ridge Mix'**
  String get catalogParamRidgeMix;

  /// No description provided for @catalogParamRingCount.
  ///
  /// In en, this message translates to:
  /// **'Ring Count'**
  String get catalogParamRingCount;

  /// No description provided for @catalogParamRingRadius.
  ///
  /// In en, this message translates to:
  /// **'Ring Radius'**
  String get catalogParamRingRadius;

  /// No description provided for @catalogParamRingsPerRing.
  ///
  /// In en, this message translates to:
  /// **'Rings per Ring'**
  String get catalogParamRingsPerRing;

  /// No description provided for @catalogParamRotationPhase.
  ///
  /// In en, this message translates to:
  /// **'Rotation Phase'**
  String get catalogParamRotationPhase;

  /// No description provided for @catalogParamRotationRate.
  ///
  /// In en, this message translates to:
  /// **'Rotation Rate'**
  String get catalogParamRotationRate;

  /// Rotation measured in complete revolutions, not degrees.
  ///
  /// In en, this message translates to:
  /// **'Rotation (turns)'**
  String get catalogParamRotationTurns;

  /// No description provided for @catalogParamRoughness.
  ///
  /// In en, this message translates to:
  /// **'Roughness'**
  String get catalogParamRoughness;

  /// No description provided for @catalogParamRule.
  ///
  /// In en, this message translates to:
  /// **'Rule'**
  String get catalogParamRule;

  /// No description provided for @catalogParamSampleRadius.
  ///
  /// In en, this message translates to:
  /// **'Sample Radius'**
  String get catalogParamSampleRadius;

  /// No description provided for @catalogParamSamples.
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get catalogParamSamples;

  /// No description provided for @catalogParamScale.
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get catalogParamScale;

  /// No description provided for @catalogParamSectionRoll.
  ///
  /// In en, this message translates to:
  /// **'Section Roll'**
  String get catalogParamSectionRoll;

  /// No description provided for @catalogParamSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get catalogParamSeed;

  /// No description provided for @catalogParamSeedImaginary.
  ///
  /// In en, this message translates to:
  /// **'Seed Imaginary'**
  String get catalogParamSeedImaginary;

  /// No description provided for @catalogParamSeedReal.
  ///
  /// In en, this message translates to:
  /// **'Seed Real'**
  String get catalogParamSeedReal;

  /// No description provided for @catalogParamSeedSize.
  ///
  /// In en, this message translates to:
  /// **'Seed Size'**
  String get catalogParamSeedSize;

  /// No description provided for @catalogParamSeeds.
  ///
  /// In en, this message translates to:
  /// **'Seeds'**
  String get catalogParamSeeds;

  /// No description provided for @catalogParamSeriesTerms.
  ///
  /// In en, this message translates to:
  /// **'Series Terms'**
  String get catalogParamSeriesTerms;

  /// No description provided for @catalogParamSeriesWeight.
  ///
  /// In en, this message translates to:
  /// **'Series Weight'**
  String get catalogParamSeriesWeight;

  /// No description provided for @catalogParamSettleSteps.
  ///
  /// In en, this message translates to:
  /// **'Settle Steps'**
  String get catalogParamSettleSteps;

  /// No description provided for @catalogParamShading.
  ///
  /// In en, this message translates to:
  /// **'Shading'**
  String get catalogParamShading;

  /// No description provided for @catalogParamShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get catalogParamShape;

  /// No description provided for @catalogParamShapeScale.
  ///
  /// In en, this message translates to:
  /// **'Shape Scale'**
  String get catalogParamShapeScale;

  /// No description provided for @catalogParamSharpness.
  ///
  /// In en, this message translates to:
  /// **'Sharpness'**
  String get catalogParamSharpness;

  /// No description provided for @catalogParamSides.
  ///
  /// In en, this message translates to:
  /// **'Sides'**
  String get catalogParamSides;

  /// No description provided for @catalogParamSpeedFactor.
  ///
  /// In en, this message translates to:
  /// **'Speed Factor'**
  String get catalogParamSpeedFactor;

  /// No description provided for @catalogParamSphereRadius.
  ///
  /// In en, this message translates to:
  /// **'Sphere Radius'**
  String get catalogParamSphereRadius;

  /// No description provided for @catalogParamSpin.
  ///
  /// In en, this message translates to:
  /// **'Spin'**
  String get catalogParamSpin;

  /// No description provided for @catalogParamSpiralArmsA.
  ///
  /// In en, this message translates to:
  /// **'Spiral Arms A'**
  String get catalogParamSpiralArmsA;

  /// No description provided for @catalogParamSpiralArmsB.
  ///
  /// In en, this message translates to:
  /// **'Spiral Arms B'**
  String get catalogParamSpiralArmsB;

  /// No description provided for @catalogParamStarPoints.
  ///
  /// In en, this message translates to:
  /// **'Star Points'**
  String get catalogParamStarPoints;

  /// No description provided for @catalogParamStates.
  ///
  /// In en, this message translates to:
  /// **'States'**
  String get catalogParamStates;

  /// No description provided for @catalogParamStopChance.
  ///
  /// In en, this message translates to:
  /// **'Stop Chance'**
  String get catalogParamStopChance;

  /// No description provided for @catalogParamSturmianSlope.
  ///
  /// In en, this message translates to:
  /// **'Sturmian Slope'**
  String get catalogParamSturmianSlope;

  /// No description provided for @catalogParamSubstitutionSequence.
  ///
  /// In en, this message translates to:
  /// **'Substitution Sequence'**
  String get catalogParamSubstitutionSequence;

  /// Cellular automata bit mask for the neighbour counts that keep a cell alive.
  ///
  /// In en, this message translates to:
  /// **'Survival mask'**
  String get catalogParamSurvivalMask;

  /// No description provided for @catalogParamSymmetry.
  ///
  /// In en, this message translates to:
  /// **'Symmetry'**
  String get catalogParamSymmetry;

  /// No description provided for @catalogParamSymmetryM.
  ///
  /// In en, this message translates to:
  /// **'Symmetry m'**
  String get catalogParamSymmetryM;

  /// No description provided for @catalogParamSymmetryOrder.
  ///
  /// In en, this message translates to:
  /// **'Symmetry Order'**
  String get catalogParamSymmetryOrder;

  /// No description provided for @catalogParamSystemVariant.
  ///
  /// In en, this message translates to:
  /// **'System Variant'**
  String get catalogParamSystemVariant;

  /// No description provided for @catalogParamTermAAmplitude.
  ///
  /// In en, this message translates to:
  /// **'Term A Amplitude'**
  String get catalogParamTermAAmplitude;

  /// No description provided for @catalogParamTermAPower.
  ///
  /// In en, this message translates to:
  /// **'Term A Power'**
  String get catalogParamTermAPower;

  /// No description provided for @catalogParamTermDAmplitude.
  ///
  /// In en, this message translates to:
  /// **'Term D Amplitude'**
  String get catalogParamTermDAmplitude;

  /// No description provided for @catalogParamTermDPower.
  ///
  /// In en, this message translates to:
  /// **'Term D Power'**
  String get catalogParamTermDPower;

  /// No description provided for @catalogParamTermGAmplitude.
  ///
  /// In en, this message translates to:
  /// **'Term G Amplitude'**
  String get catalogParamTermGAmplitude;

  /// No description provided for @catalogParamTermGPower.
  ///
  /// In en, this message translates to:
  /// **'Term G Power'**
  String get catalogParamTermGPower;

  /// No description provided for @catalogParamThetaFamily.
  ///
  /// In en, this message translates to:
  /// **'Theta Family'**
  String get catalogParamThetaFamily;

  /// No description provided for @catalogParamThreshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold'**
  String get catalogParamThreshold;

  /// No description provided for @catalogParamThueMorseRows.
  ///
  /// In en, this message translates to:
  /// **'Thue-Morse Rows'**
  String get catalogParamThueMorseRows;

  /// No description provided for @catalogParamTileMotif.
  ///
  /// In en, this message translates to:
  /// **'Tile Motif'**
  String get catalogParamTileMotif;

  /// No description provided for @catalogParamTilePhase.
  ///
  /// In en, this message translates to:
  /// **'Tile Phase'**
  String get catalogParamTilePhase;

  /// No description provided for @catalogParamTileScale.
  ///
  /// In en, this message translates to:
  /// **'Tile Scale'**
  String get catalogParamTileScale;

  /// No description provided for @catalogParamTileShape.
  ///
  /// In en, this message translates to:
  /// **'Tile Shape'**
  String get catalogParamTileShape;

  /// No description provided for @catalogParamTilesAroundVertex.
  ///
  /// In en, this message translates to:
  /// **'Tiles Around Vertex'**
  String get catalogParamTilesAroundVertex;

  /// No description provided for @catalogParamTilt.
  ///
  /// In en, this message translates to:
  /// **'Tilt'**
  String get catalogParamTilt;

  /// No description provided for @catalogParamTipScale.
  ///
  /// In en, this message translates to:
  /// **'Tip Scale'**
  String get catalogParamTipScale;

  /// No description provided for @catalogParamTongueMode.
  ///
  /// In en, this message translates to:
  /// **'Tongue Mode'**
  String get catalogParamTongueMode;

  /// No description provided for @catalogParamTraceImag.
  ///
  /// In en, this message translates to:
  /// **'Trace imag'**
  String get catalogParamTraceImag;

  /// No description provided for @catalogParamTraceReal.
  ///
  /// In en, this message translates to:
  /// **'Trace real'**
  String get catalogParamTraceReal;

  /// No description provided for @catalogParamTrackedRoot.
  ///
  /// In en, this message translates to:
  /// **'Tracked Root'**
  String get catalogParamTrackedRoot;

  /// No description provided for @catalogParamTrapImag.
  ///
  /// In en, this message translates to:
  /// **'Trap (Imag)'**
  String get catalogParamTrapImag;

  /// No description provided for @catalogParamTrapMode.
  ///
  /// In en, this message translates to:
  /// **'Trap Mode'**
  String get catalogParamTrapMode;

  /// No description provided for @catalogParamTrapReal.
  ///
  /// In en, this message translates to:
  /// **'Trap (Real)'**
  String get catalogParamTrapReal;

  /// No description provided for @catalogParamTurnsPerTurn.
  ///
  /// In en, this message translates to:
  /// **'Turns per Turn'**
  String get catalogParamTurnsPerTurn;

  /// No description provided for @catalogParamTwist.
  ///
  /// In en, this message translates to:
  /// **'Twist'**
  String get catalogParamTwist;

  /// No description provided for @catalogParamVariant.
  ///
  /// In en, this message translates to:
  /// **'Variant'**
  String get catalogParamVariant;

  /// No description provided for @catalogParamVariant0Pascal1Ulam.
  ///
  /// In en, this message translates to:
  /// **'Variant (0 Pascal, 1 Ulam)'**
  String get catalogParamVariant0Pascal1Ulam;

  /// No description provided for @catalogParamVariation.
  ///
  /// In en, this message translates to:
  /// **'Variation'**
  String get catalogParamVariation;

  /// No description provided for @catalogParamVertices.
  ///
  /// In en, this message translates to:
  /// **'Vertices'**
  String get catalogParamVertices;

  /// No description provided for @catalogParamViewMode.
  ///
  /// In en, this message translates to:
  /// **'View Mode'**
  String get catalogParamViewMode;

  /// No description provided for @catalogParamVolumeSteps.
  ///
  /// In en, this message translates to:
  /// **'Volume Steps'**
  String get catalogParamVolumeSteps;

  /// No description provided for @catalogParamWalkerJitter.
  ///
  /// In en, this message translates to:
  /// **'Walker Jitter'**
  String get catalogParamWalkerJitter;

  /// No description provided for @catalogParamWarpStrength.
  ///
  /// In en, this message translates to:
  /// **'Warp Strength'**
  String get catalogParamWarpStrength;

  /// No description provided for @catalogParamWaterDiffusion.
  ///
  /// In en, this message translates to:
  /// **'Water Diffusion'**
  String get catalogParamWaterDiffusion;

  /// No description provided for @catalogParamWindowAngle.
  ///
  /// In en, this message translates to:
  /// **'Window Angle'**
  String get catalogParamWindowAngle;

  /// No description provided for @catalogParamWireScale.
  ///
  /// In en, this message translates to:
  /// **'Wire Scale'**
  String get catalogParamWireScale;

  /// No description provided for @catalogParamWireWidth.
  ///
  /// In en, this message translates to:
  /// **'Wire Width'**
  String get catalogParamWireWidth;

  /// No description provided for @catalogParamYScale.
  ///
  /// In en, this message translates to:
  /// **'y scale'**
  String get catalogParamYScale;

  /// No description provided for @catalogPreset3DFractalRelief.
  ///
  /// In en, this message translates to:
  /// **'3D Fractal Relief'**
  String get catalogPreset3DFractalRelief;

  /// No description provided for @catalogPresetAngryRelief.
  ///
  /// In en, this message translates to:
  /// **'Angry Relief'**
  String get catalogPresetAngryRelief;

  /// No description provided for @catalogPresetArmada.
  ///
  /// In en, this message translates to:
  /// **'Armada'**
  String get catalogPresetArmada;

  /// No description provided for @catalogPresetAshFlame.
  ///
  /// In en, this message translates to:
  /// **'Ash & Flame'**
  String get catalogPresetAshFlame;

  /// No description provided for @catalogPresetAsymmetricN5M2.
  ///
  /// In en, this message translates to:
  /// **'Asymmetric (n=5,m=2)'**
  String get catalogPresetAsymmetricN5M2;

  /// No description provided for @catalogPresetAuroraBorealis.
  ///
  /// In en, this message translates to:
  /// **'Aurora Borealis'**
  String get catalogPresetAuroraBorealis;

  /// No description provided for @catalogPresetAxis.
  ///
  /// In en, this message translates to:
  /// **'Axis'**
  String get catalogPresetAxis;

  /// No description provided for @catalogPresetBarnsleyJ1Relief.
  ///
  /// In en, this message translates to:
  /// **'Barnsley J1 Relief'**
  String get catalogPresetBarnsleyJ1Relief;

  /// No description provided for @catalogPresetBarnsleyJ2Relief.
  ///
  /// In en, this message translates to:
  /// **'Barnsley J2 Relief'**
  String get catalogPresetBarnsleyJ2Relief;

  /// No description provided for @catalogPresetBarnsleyJ3Relief.
  ///
  /// In en, this message translates to:
  /// **'Barnsley J3 Relief'**
  String get catalogPresetBarnsleyJ3Relief;

  /// No description provided for @catalogPresetBasReliefDawn.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Dawn'**
  String get catalogPresetBasReliefDawn;

  /// No description provided for @catalogPresetBasReliefDusk.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Dusk'**
  String get catalogPresetBasReliefDusk;

  /// No description provided for @catalogPresetBasReliefForge.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Forge'**
  String get catalogPresetBasReliefForge;

  /// No description provided for @catalogPresetBasReliefHull.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Hull'**
  String get catalogPresetBasReliefHull;

  /// No description provided for @catalogPresetBasReliefIron.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Iron'**
  String get catalogPresetBasReliefIron;

  /// No description provided for @catalogPresetBasReliefJade.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Jade'**
  String get catalogPresetBasReliefJade;

  /// No description provided for @catalogPresetBasReliefKnot.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Knot'**
  String get catalogPresetBasReliefKnot;

  /// No description provided for @catalogPresetBasReliefMoonlit.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Moonlit'**
  String get catalogPresetBasReliefMoonlit;

  /// No description provided for @catalogPresetBasReliefPlains.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Plains'**
  String get catalogPresetBasReliefPlains;

  /// No description provided for @catalogPresetBasReliefQuad.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Quad'**
  String get catalogPresetBasReliefQuad;

  /// No description provided for @catalogPresetBasReliefQuint.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Quint'**
  String get catalogPresetBasReliefQuint;

  /// No description provided for @catalogPresetBasReliefSeahorse.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Seahorse'**
  String get catalogPresetBasReliefSeahorse;

  /// No description provided for @catalogPresetBasReliefStampede.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Stampede'**
  String get catalogPresetBasReliefStampede;

  /// No description provided for @catalogPresetBasReliefStorm.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Storm'**
  String get catalogPresetBasReliefStorm;

  /// No description provided for @catalogPresetBasReliefSunrise.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Sunrise'**
  String get catalogPresetBasReliefSunrise;

  /// No description provided for @catalogPresetBasReliefTrine.
  ///
  /// In en, this message translates to:
  /// **'Bas-Relief: Trine'**
  String get catalogPresetBasReliefTrine;

  /// No description provided for @catalogPresetBicomplexRelief.
  ///
  /// In en, this message translates to:
  /// **'Bicomplex Relief'**
  String get catalogPresetBicomplexRelief;

  /// No description provided for @catalogPresetBiomorphRelief.
  ///
  /// In en, this message translates to:
  /// **'Biomorph Relief'**
  String get catalogPresetBiomorphRelief;

  /// No description provided for @catalogPresetBlaschkeRelief.
  ///
  /// In en, this message translates to:
  /// **'Blaschke Relief'**
  String get catalogPresetBlaschkeRelief;

  /// No description provided for @catalogPresetBoundaryGlow.
  ///
  /// In en, this message translates to:
  /// **'Boundary Glow'**
  String get catalogPresetBoundaryGlow;

  /// No description provided for @catalogPresetBoundedSphere.
  ///
  /// In en, this message translates to:
  /// **'Bounded sphere'**
  String get catalogPresetBoundedSphere;

  /// No description provided for @catalogPresetBranching.
  ///
  /// In en, this message translates to:
  /// **'Branching'**
  String get catalogPresetBranching;

  /// No description provided for @catalogPresetBreathingForm.
  ///
  /// In en, this message translates to:
  /// **'Breathing Form'**
  String get catalogPresetBreathingForm;

  /// No description provided for @catalogPresetBulbilCluster.
  ///
  /// In en, this message translates to:
  /// **'Bulbil Cluster'**
  String get catalogPresetBulbilCluster;

  /// No description provided for @catalogPresetBulletShotRelief.
  ///
  /// In en, this message translates to:
  /// **'Bullet Shot Relief'**
  String get catalogPresetBulletShotRelief;

  /// No description provided for @catalogPresetBurningShipD100.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=10.0'**
  String get catalogPresetBurningShipD100;

  /// No description provided for @catalogPresetBurningShipD110.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=11.0'**
  String get catalogPresetBurningShipD110;

  /// No description provided for @catalogPresetBurningShipD120.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=12.0'**
  String get catalogPresetBurningShipD120;

  /// No description provided for @catalogPresetBurningShipD15.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=1.5'**
  String get catalogPresetBurningShipD15;

  /// No description provided for @catalogPresetBurningShipD25.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=2.5'**
  String get catalogPresetBurningShipD25;

  /// No description provided for @catalogPresetBurningShipD30.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=3.0'**
  String get catalogPresetBurningShipD30;

  /// No description provided for @catalogPresetBurningShipD40.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=4.0'**
  String get catalogPresetBurningShipD40;

  /// No description provided for @catalogPresetBurningShipD50.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=5.0'**
  String get catalogPresetBurningShipD50;

  /// No description provided for @catalogPresetBurningShipD60.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=6.0'**
  String get catalogPresetBurningShipD60;

  /// No description provided for @catalogPresetBurningShipD70.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=7.0'**
  String get catalogPresetBurningShipD70;

  /// No description provided for @catalogPresetBurningShipD80.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=8.0'**
  String get catalogPresetBurningShipD80;

  /// No description provided for @catalogPresetBurningShipD90.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=9.0'**
  String get catalogPresetBurningShipD90;

  /// No description provided for @catalogPresetCactusRelief.
  ///
  /// In en, this message translates to:
  /// **'Cactus Relief'**
  String get catalogPresetCactusRelief;

  /// No description provided for @catalogPresetCantorCircles.
  ///
  /// In en, this message translates to:
  /// **'Cantor Circles'**
  String get catalogPresetCantorCircles;

  /// No description provided for @catalogPresetCarRoadRelief.
  ///
  /// In en, this message translates to:
  /// **'Car Road Relief'**
  String get catalogPresetCarRoadRelief;

  /// No description provided for @catalogPresetCathedral.
  ///
  /// In en, this message translates to:
  /// **'Cathedral'**
  String get catalogPresetCathedral;

  /// No description provided for @catalogPresetChebyshevRelief.
  ///
  /// In en, this message translates to:
  /// **'Chebyshev Relief'**
  String get catalogPresetChebyshevRelief;

  /// No description provided for @catalogPresetClassicBulb.
  ///
  /// In en, this message translates to:
  /// **'Classic Bulb'**
  String get catalogPresetClassicBulb;

  /// No description provided for @catalogPresetClassicM3.
  ///
  /// In en, this message translates to:
  /// **'Classic m=3'**
  String get catalogPresetClassicM3;

  /// No description provided for @catalogPresetCleanY20.
  ///
  /// In en, this message translates to:
  /// **'Clean Y20'**
  String get catalogPresetCleanY20;

  /// No description provided for @catalogPresetCloseUp.
  ///
  /// In en, this message translates to:
  /// **'Close-up'**
  String get catalogPresetCloseUp;

  /// No description provided for @catalogPresetCollatzRelief.
  ///
  /// In en, this message translates to:
  /// **'Collatz Relief'**
  String get catalogPresetCollatzRelief;

  /// No description provided for @catalogPresetCompactWirebox.
  ///
  /// In en, this message translates to:
  /// **'Compact Wirebox'**
  String get catalogPresetCompactWirebox;

  /// No description provided for @catalogPresetContusedFieldsRelief.
  ///
  /// In en, this message translates to:
  /// **'Contused Fields Relief'**
  String get catalogPresetContusedFieldsRelief;

  /// No description provided for @catalogPresetCoralReef.
  ///
  /// In en, this message translates to:
  /// **'Coral Reef'**
  String get catalogPresetCoralReef;

  /// No description provided for @catalogPresetCoshRelief.
  ///
  /// In en, this message translates to:
  /// **'Cosh Relief'**
  String get catalogPresetCoshRelief;

  /// No description provided for @catalogPresetCosineRelief.
  ///
  /// In en, this message translates to:
  /// **'Cosine Relief'**
  String get catalogPresetCosineRelief;

  /// No description provided for @catalogPresetCosmicRebirth.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Rebirth'**
  String get catalogPresetCosmicRebirth;

  /// No description provided for @catalogPresetCosmicWeb.
  ///
  /// In en, this message translates to:
  /// **'Cosmic Web'**
  String get catalogPresetCosmicWeb;

  /// No description provided for @catalogPresetCowlickRelief.
  ///
  /// In en, this message translates to:
  /// **'Cowlick Relief'**
  String get catalogPresetCowlickRelief;

  /// No description provided for @catalogPresetCrazybrotRelief.
  ///
  /// In en, this message translates to:
  /// **'Crazybrot Relief'**
  String get catalogPresetCrazybrotRelief;

  /// No description provided for @catalogPresetCrossBasins.
  ///
  /// In en, this message translates to:
  /// **'Cross Basins'**
  String get catalogPresetCrossBasins;

  /// No description provided for @catalogPresetCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal'**
  String get catalogPresetCrystal;

  /// No description provided for @catalogPresetCrystalCathedral.
  ///
  /// In en, this message translates to:
  /// **'Crystal Cathedral'**
  String get catalogPresetCrystalCathedral;

  /// No description provided for @catalogPresetCrystalPyramid.
  ///
  /// In en, this message translates to:
  /// **'Crystal Pyramid'**
  String get catalogPresetCrystalPyramid;

  /// No description provided for @catalogPresetCubicBasins.
  ///
  /// In en, this message translates to:
  /// **'Cubic Basins'**
  String get catalogPresetCubicBasins;

  /// No description provided for @catalogPresetCurvatureBands.
  ///
  /// In en, this message translates to:
  /// **'Curvature Bands'**
  String get catalogPresetCurvatureBands;

  /// No description provided for @catalogPresetCurvatureRelief.
  ///
  /// In en, this message translates to:
  /// **'Curvature Relief'**
  String get catalogPresetCurvatureRelief;

  /// No description provided for @catalogPresetCymbalLace.
  ///
  /// In en, this message translates to:
  /// **'Cymbal Lace'**
  String get catalogPresetCymbalLace;

  /// No description provided for @catalogPresetDamagedDoubleBrotRelief.
  ///
  /// In en, this message translates to:
  /// **'Damaged DoubleBrot Relief'**
  String get catalogPresetDamagedDoubleBrotRelief;

  /// No description provided for @catalogPresetDecagonalBoundary.
  ///
  /// In en, this message translates to:
  /// **'Decagonal Boundary'**
  String get catalogPresetDecagonalBoundary;

  /// No description provided for @catalogPresetDeepOcean.
  ///
  /// In en, this message translates to:
  /// **'Deep Ocean'**
  String get catalogPresetDeepOcean;

  /// No description provided for @catalogPresetDeepSeaWreck.
  ///
  /// In en, this message translates to:
  /// **'Deep Sea Wreck'**
  String get catalogPresetDeepSeaWreck;

  /// No description provided for @catalogPresetDeepSlice.
  ///
  /// In en, this message translates to:
  /// **'Deep Slice'**
  String get catalogPresetDeepSlice;

  /// No description provided for @catalogPresetDeepSpiral.
  ///
  /// In en, this message translates to:
  /// **'Deep Spiral'**
  String get catalogPresetDeepSpiral;

  /// No description provided for @catalogPresetDeepTrap.
  ///
  /// In en, this message translates to:
  /// **'Deep Trap'**
  String get catalogPresetDeepTrap;

  /// No description provided for @catalogPresetDendrite.
  ///
  /// In en, this message translates to:
  /// **'Dendrite'**
  String get catalogPresetDendrite;

  /// No description provided for @catalogPresetDendriteGrowth.
  ///
  /// In en, this message translates to:
  /// **'Dendrite Growth'**
  String get catalogPresetDendriteGrowth;

  /// No description provided for @catalogPresetDenseStripe.
  ///
  /// In en, this message translates to:
  /// **'Dense Stripe'**
  String get catalogPresetDenseStripe;

  /// No description provided for @catalogPresetDouadyRabbit.
  ///
  /// In en, this message translates to:
  /// **'Douady Rabbit'**
  String get catalogPresetDouadyRabbit;

  /// No description provided for @catalogPresetDragonGlow.
  ///
  /// In en, this message translates to:
  /// **'Dragon Glow'**
  String get catalogPresetDragonGlow;

  /// No description provided for @catalogPresetDragonRelief.
  ///
  /// In en, this message translates to:
  /// **'Dragon Relief'**
  String get catalogPresetDragonRelief;

  /// No description provided for @catalogPresetDragonSBreath.
  ///
  /// In en, this message translates to:
  /// **'Dragon\'s Breath'**
  String get catalogPresetDragonSBreath;

  /// No description provided for @catalogPresetDrillRelief.
  ///
  /// In en, this message translates to:
  /// **'Drill Relief'**
  String get catalogPresetDrillRelief;

  /// No description provided for @catalogPresetDruidRelief.
  ///
  /// In en, this message translates to:
  /// **'Druid Relief'**
  String get catalogPresetDruidRelief;

  /// No description provided for @catalogPresetDuckyRelief.
  ///
  /// In en, this message translates to:
  /// **'Ducky Relief'**
  String get catalogPresetDuckyRelief;

  /// No description provided for @catalogPresetEatenRelief.
  ///
  /// In en, this message translates to:
  /// **'Eaten Relief'**
  String get catalogPresetEatenRelief;

  /// No description provided for @catalogPresetElectricStorm.
  ///
  /// In en, this message translates to:
  /// **'Electric Storm'**
  String get catalogPresetElectricStorm;

  /// No description provided for @catalogPresetElephantValley.
  ///
  /// In en, this message translates to:
  /// **'Elephant Valley'**
  String get catalogPresetElephantValley;

  /// No description provided for @catalogPresetEmberGlow.
  ///
  /// In en, this message translates to:
  /// **'Ember Glow'**
  String get catalogPresetEmberGlow;

  /// No description provided for @catalogPresetEmberKnot.
  ///
  /// In en, this message translates to:
  /// **'Ember Knot'**
  String get catalogPresetEmberKnot;

  /// No description provided for @catalogPresetEmberVault.
  ///
  /// In en, this message translates to:
  /// **'Ember Vault'**
  String get catalogPresetEmberVault;

  /// No description provided for @catalogPresetEmbossedJulia.
  ///
  /// In en, this message translates to:
  /// **'Embossed Julia'**
  String get catalogPresetEmbossedJulia;

  /// No description provided for @catalogPresetEmbossedPhoenix.
  ///
  /// In en, this message translates to:
  /// **'Embossed Phoenix'**
  String get catalogPresetEmbossedPhoenix;

  /// No description provided for @catalogPresetEmission.
  ///
  /// In en, this message translates to:
  /// **'Emission'**
  String get catalogPresetEmission;

  /// Preset where two different compositions of the self-similar maps coincide exactly.
  ///
  /// In en, this message translates to:
  /// **'Exact overlap'**
  String get catalogPresetExactOverlap;

  /// No description provided for @catalogPresetExponentialRelief.
  ///
  /// In en, this message translates to:
  /// **'Exponential Relief'**
  String get catalogPresetExponentialRelief;

  /// No description provided for @catalogPresetFatouRelief.
  ///
  /// In en, this message translates to:
  /// **'Fatou Relief'**
  String get catalogPresetFatouRelief;

  /// No description provided for @catalogPresetFeatherRelief.
  ///
  /// In en, this message translates to:
  /// **'Feather Relief'**
  String get catalogPresetFeatherRelief;

  /// No description provided for @catalogPresetFeatheredWings.
  ///
  /// In en, this message translates to:
  /// **'Feathered Wings'**
  String get catalogPresetFeatheredWings;

  /// No description provided for @catalogPresetFilamentJuliaRelief.
  ///
  /// In en, this message translates to:
  /// **'Filament Julia Relief'**
  String get catalogPresetFilamentJuliaRelief;

  /// No description provided for @catalogPresetFilamentRelief.
  ///
  /// In en, this message translates to:
  /// **'Filament Relief'**
  String get catalogPresetFilamentRelief;

  /// No description provided for @catalogPresetFilamentStorm.
  ///
  /// In en, this message translates to:
  /// **'Filament Storm'**
  String get catalogPresetFilamentStorm;

  /// No description provided for @catalogPresetFineDetail.
  ///
  /// In en, this message translates to:
  /// **'Fine detail'**
  String get catalogPresetFineDetail;

  /// No description provided for @catalogPresetFirePentagon.
  ///
  /// In en, this message translates to:
  /// **'Fire Pentagon'**
  String get catalogPresetFirePentagon;

  /// No description provided for @catalogPresetFirebird.
  ///
  /// In en, this message translates to:
  /// **'Firebird'**
  String get catalogPresetFirebird;

  /// No description provided for @catalogPresetFishRelief.
  ///
  /// In en, this message translates to:
  /// **'Fish Relief'**
  String get catalogPresetFishRelief;

  /// No description provided for @catalogPresetFlameRelief.
  ///
  /// In en, this message translates to:
  /// **'Flame Relief'**
  String get catalogPresetFlameRelief;

  /// No description provided for @catalogPresetFoldRelief.
  ///
  /// In en, this message translates to:
  /// **'Fold Relief'**
  String get catalogPresetFoldRelief;

  /// No description provided for @catalogPresetFoldedSpace.
  ///
  /// In en, this message translates to:
  /// **'Folded Space'**
  String get catalogPresetFoldedSpace;

  /// No description provided for @catalogPresetFullSet.
  ///
  /// In en, this message translates to:
  /// **'Full Set'**
  String get catalogPresetFullSet;

  /// No description provided for @catalogPresetGhostShip.
  ///
  /// In en, this message translates to:
  /// **'Ghost Ship'**
  String get catalogPresetGhostShip;

  /// No description provided for @catalogPresetGlynnRelief.
  ///
  /// In en, this message translates to:
  /// **'Glynn Relief'**
  String get catalogPresetGlynnRelief;

  /// No description provided for @catalogPresetGoldenBubbles.
  ///
  /// In en, this message translates to:
  /// **'Golden Bubbles'**
  String get catalogPresetGoldenBubbles;

  /// No description provided for @catalogPresetGoldenOrnaments.
  ///
  /// In en, this message translates to:
  /// **'Golden Ornaments'**
  String get catalogPresetGoldenOrnaments;

  /// No description provided for @catalogPresetHalfPowerRelief.
  ///
  /// In en, this message translates to:
  /// **'Half-Power Relief'**
  String get catalogPresetHalfPowerRelief;

  /// No description provided for @catalogPresetHerdRelief.
  ///
  /// In en, this message translates to:
  /// **'Herd Relief'**
  String get catalogPresetHerdRelief;

  /// No description provided for @catalogPresetHornRelief.
  ///
  /// In en, this message translates to:
  /// **'Horn Relief'**
  String get catalogPresetHornRelief;

  /// No description provided for @catalogPresetHorseshoeKaleidoscope.
  ///
  /// In en, this message translates to:
  /// **'Horseshoe Kaleidoscope'**
  String get catalogPresetHorseshoeKaleidoscope;

  /// No description provided for @catalogPresetIceCrystal.
  ///
  /// In en, this message translates to:
  /// **'Ice Crystal'**
  String get catalogPresetIceCrystal;

  /// No description provided for @catalogPresetIceLantern.
  ///
  /// In en, this message translates to:
  /// **'Ice Lantern'**
  String get catalogPresetIceLantern;

  /// No description provided for @catalogPresetInfernoBox.
  ///
  /// In en, this message translates to:
  /// **'Inferno Box'**
  String get catalogPresetInfernoBox;

  /// No description provided for @catalogPresetInfernoCore.
  ///
  /// In en, this message translates to:
  /// **'Inferno Core'**
  String get catalogPresetInfernoCore;

  /// No description provided for @catalogPresetInverseMandelbrotRelief.
  ///
  /// In en, this message translates to:
  /// **'Inverse Mandelbrot Relief'**
  String get catalogPresetInverseMandelbrotRelief;

  /// No description provided for @catalogPresetJuliaFilaments.
  ///
  /// In en, this message translates to:
  /// **'Julia Filaments'**
  String get catalogPresetJuliaFilaments;

  /// No description provided for @catalogPresetLaceRosette.
  ///
  /// In en, this message translates to:
  /// **'Lace Rosette'**
  String get catalogPresetLaceRosette;

  /// No description provided for @catalogPresetLambdaRelief.
  ///
  /// In en, this message translates to:
  /// **'Lambda Relief'**
  String get catalogPresetLambdaRelief;

  /// No description provided for @catalogPresetLambertWRelief.
  ///
  /// In en, this message translates to:
  /// **'Lambert W Relief'**
  String get catalogPresetLambertWRelief;

  /// No description provided for @catalogPresetLatticeCrown.
  ///
  /// In en, this message translates to:
  /// **'Lattice Crown'**
  String get catalogPresetLatticeCrown;

  /// No description provided for @catalogPresetLichenPattern.
  ///
  /// In en, this message translates to:
  /// **'Lichen Pattern'**
  String get catalogPresetLichenPattern;

  /// No description provided for @catalogPresetLightningRelief.
  ///
  /// In en, this message translates to:
  /// **'Lightning Relief'**
  String get catalogPresetLightningRelief;

  /// No description provided for @catalogPresetLightningStrike.
  ///
  /// In en, this message translates to:
  /// **'Lightning Strike'**
  String get catalogPresetLightningStrike;

  /// No description provided for @catalogPresetLightningTree.
  ///
  /// In en, this message translates to:
  /// **'Lightning Tree'**
  String get catalogPresetLightningTree;

  /// No description provided for @catalogPresetMagnetIIRelief.
  ///
  /// In en, this message translates to:
  /// **'Magnet II Relief'**
  String get catalogPresetMagnetIIRelief;

  /// No description provided for @catalogPresetMagnetRelief.
  ///
  /// In en, this message translates to:
  /// **'Magnet Relief'**
  String get catalogPresetMagnetRelief;

  /// No description provided for @catalogPresetMandalaFence.
  ///
  /// In en, this message translates to:
  /// **'Mandala Fence'**
  String get catalogPresetMandalaFence;

  /// No description provided for @catalogPresetManowarRelief.
  ///
  /// In en, this message translates to:
  /// **'Manowar Relief'**
  String get catalogPresetManowarRelief;

  /// No description provided for @catalogPresetMastRigging.
  ///
  /// In en, this message translates to:
  /// **'Mast & Rigging'**
  String get catalogPresetMastRigging;

  /// No description provided for @catalogPresetMembraneGlow.
  ///
  /// In en, this message translates to:
  /// **'Membrane Glow'**
  String get catalogPresetMembraneGlow;

  /// No description provided for @catalogPresetMidnightPhoenix.
  ///
  /// In en, this message translates to:
  /// **'Midnight Phoenix'**
  String get catalogPresetMidnightPhoenix;

  /// No description provided for @catalogPresetMiniMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Mini Mandelbrot'**
  String get catalogPresetMiniMandelbrot;

  /// No description provided for @catalogPresetMirrorRelief.
  ///
  /// In en, this message translates to:
  /// **'Mirror Relief'**
  String get catalogPresetMirrorRelief;

  /// No description provided for @catalogPresetNecklaceRelief.
  ///
  /// In en, this message translates to:
  /// **'Necklace Relief'**
  String get catalogPresetNecklaceRelief;

  /// No description provided for @catalogPresetNecklaceRing.
  ///
  /// In en, this message translates to:
  /// **'Necklace Ring'**
  String get catalogPresetNecklaceRing;

  /// No description provided for @catalogPresetNeonVoyage.
  ///
  /// In en, this message translates to:
  /// **'Neon Voyage'**
  String get catalogPresetNeonVoyage;

  /// No description provided for @catalogPresetNovaClassic.
  ///
  /// In en, this message translates to:
  /// **'Nova Classic'**
  String get catalogPresetNovaClassic;

  /// No description provided for @catalogPresetNovaSpiral.
  ///
  /// In en, this message translates to:
  /// **'Nova Spiral'**
  String get catalogPresetNovaSpiral;

  /// No description provided for @catalogPresetOcticBoundary.
  ///
  /// In en, this message translates to:
  /// **'Octic Boundary'**
  String get catalogPresetOcticBoundary;

  /// No description provided for @catalogPresetOcticCrown.
  ///
  /// In en, this message translates to:
  /// **'Octic Crown'**
  String get catalogPresetOcticCrown;

  /// No description provided for @catalogPresetOpeningRosette.
  ///
  /// In en, this message translates to:
  /// **'Opening Rosette'**
  String get catalogPresetOpeningRosette;

  /// No description provided for @catalogPresetOrganicFlow.
  ///
  /// In en, this message translates to:
  /// **'Organic Flow'**
  String get catalogPresetOrganicFlow;

  /// No description provided for @catalogPresetOverRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Over-Relaxed'**
  String get catalogPresetOverRelaxed;

  /// No description provided for @catalogPresetPearlNecklace.
  ///
  /// In en, this message translates to:
  /// **'Pearl Necklace'**
  String get catalogPresetPearlNecklace;

  /// No description provided for @catalogPresetPentagonalBasins.
  ///
  /// In en, this message translates to:
  /// **'Pentagonal Basins'**
  String get catalogPresetPentagonalBasins;

  /// No description provided for @catalogPresetPlane2070.
  ///
  /// In en, this message translates to:
  /// **'Plane 20/70'**
  String get catalogPresetPlane2070;

  /// No description provided for @catalogPresetPlane35115.
  ///
  /// In en, this message translates to:
  /// **'Plane 35/115'**
  String get catalogPresetPlane35115;

  /// No description provided for @catalogPresetPlane7020.
  ///
  /// In en, this message translates to:
  /// **'Plane 70/20'**
  String get catalogPresetPlane7020;

  /// No description provided for @catalogPresetPlasmaSheet.
  ///
  /// In en, this message translates to:
  /// **'Plasma Sheet'**
  String get catalogPresetPlasmaSheet;

  /// No description provided for @catalogPresetPlateFigure.
  ///
  /// In en, this message translates to:
  /// **'Plate Figure'**
  String get catalogPresetPlateFigure;

  /// No description provided for @catalogPresetPowerSumRelief.
  ///
  /// In en, this message translates to:
  /// **'Power Sum Relief'**
  String get catalogPresetPowerSumRelief;

  /// No description provided for @catalogPresetPrairieThunder.
  ///
  /// In en, this message translates to:
  /// **'Prairie Thunder'**
  String get catalogPresetPrairieThunder;

  /// No description provided for @catalogPresetPrisonRelief.
  ///
  /// In en, this message translates to:
  /// **'Prison Relief'**
  String get catalogPresetPrisonRelief;

  /// No description provided for @catalogPresetQuadSymmetry.
  ///
  /// In en, this message translates to:
  /// **'Quad Symmetry'**
  String get catalogPresetQuadSymmetry;

  /// No description provided for @catalogPresetQuadraticBody.
  ///
  /// In en, this message translates to:
  /// **'Quadratic Body'**
  String get catalogPresetQuadraticBody;

  /// No description provided for @catalogPresetQuantumJellyfish.
  ///
  /// In en, this message translates to:
  /// **'Quantum Jellyfish'**
  String get catalogPresetQuantumJellyfish;

  /// No description provided for @catalogPresetQuarticAttraction.
  ///
  /// In en, this message translates to:
  /// **'Quartic Attraction'**
  String get catalogPresetQuarticAttraction;

  /// No description provided for @catalogPresetQuarticRings.
  ///
  /// In en, this message translates to:
  /// **'Quartic Rings'**
  String get catalogPresetQuarticRings;

  /// No description provided for @catalogPresetQuaternionRelief.
  ///
  /// In en, this message translates to:
  /// **'Quaternion Relief'**
  String get catalogPresetQuaternionRelief;

  /// No description provided for @catalogPresetRationalMapRelief.
  ///
  /// In en, this message translates to:
  /// **'Rational Map Relief'**
  String get catalogPresetRationalMapRelief;

  /// No description provided for @catalogPresetRationalRelief.
  ///
  /// In en, this message translates to:
  /// **'Rational Relief'**
  String get catalogPresetRationalRelief;

  /// No description provided for @catalogPresetRauzyWindow.
  ///
  /// In en, this message translates to:
  /// **'Rauzy Window'**
  String get catalogPresetRauzyWindow;

  /// No description provided for @catalogPresetRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get catalogPresetRelaxed;

  /// No description provided for @catalogPresetRelaxedQuartic.
  ///
  /// In en, this message translates to:
  /// **'Relaxed Quartic'**
  String get catalogPresetRelaxedQuartic;

  /// No description provided for @catalogPresetRelief.
  ///
  /// In en, this message translates to:
  /// **'℘ Relief'**
  String get catalogPresetRelief;

  /// No description provided for @catalogPresetReliefGlow.
  ///
  /// In en, this message translates to:
  /// **'Relief Glow'**
  String get catalogPresetReliefGlow;

  /// No description provided for @catalogPresetRising.
  ///
  /// In en, this message translates to:
  /// **'Rising'**
  String get catalogPresetRising;

  /// No description provided for @catalogPresetRookMod2.
  ///
  /// In en, this message translates to:
  /// **'Rook mod 2'**
  String get catalogPresetRookMod2;

  /// No description provided for @catalogPresetSapphireQuatrefoil.
  ///
  /// In en, this message translates to:
  /// **'Sapphire Quatrefoil'**
  String get catalogPresetSapphireQuatrefoil;

  /// No description provided for @catalogPresetSeahorseValley.
  ///
  /// In en, this message translates to:
  /// **'Seahorse Valley'**
  String get catalogPresetSeahorseValley;

  /// No description provided for @catalogPresetSharkFinRelief.
  ///
  /// In en, this message translates to:
  /// **'Shark Fin Relief'**
  String get catalogPresetSharkFinRelief;

  /// No description provided for @catalogPresetSiegelDisk.
  ///
  /// In en, this message translates to:
  /// **'Siegel Disk'**
  String get catalogPresetSiegelDisk;

  /// No description provided for @catalogPresetSimonbrotRelief.
  ///
  /// In en, this message translates to:
  /// **'Simonbrot Relief'**
  String get catalogPresetSimonbrotRelief;

  /// No description provided for @catalogPresetSinZ2Relief.
  ///
  /// In en, this message translates to:
  /// **'sin(z²) Relief'**
  String get catalogPresetSinZ2Relief;

  /// No description provided for @catalogPresetSineMandelbrotRelief.
  ///
  /// In en, this message translates to:
  /// **'Sine Mandelbrot Relief'**
  String get catalogPresetSineMandelbrotRelief;

  /// No description provided for @catalogPresetSineRelief.
  ///
  /// In en, this message translates to:
  /// **'Sine Relief'**
  String get catalogPresetSineRelief;

  /// No description provided for @catalogPresetSingularityRelief.
  ///
  /// In en, this message translates to:
  /// **'Singularity Relief'**
  String get catalogPresetSingularityRelief;

  /// No description provided for @catalogPresetSinhRelief.
  ///
  /// In en, this message translates to:
  /// **'Sinh Relief'**
  String get catalogPresetSinhRelief;

  /// No description provided for @catalogPresetSolarFlare.
  ///
  /// In en, this message translates to:
  /// **'Solar Flare'**
  String get catalogPresetSolarFlare;

  /// No description provided for @catalogPresetSpaceFractalRelief.
  ///
  /// In en, this message translates to:
  /// **'Space Fractal Relief'**
  String get catalogPresetSpaceFractalRelief;

  /// No description provided for @catalogPresetSpiderRelief.
  ///
  /// In en, this message translates to:
  /// **'Spider Relief'**
  String get catalogPresetSpiderRelief;

  /// No description provided for @catalogPresetSpikyVariant.
  ///
  /// In en, this message translates to:
  /// **'Spiky Variant'**
  String get catalogPresetSpikyVariant;

  /// No description provided for @catalogPresetSpiralArms.
  ///
  /// In en, this message translates to:
  /// **'Spiral Arms'**
  String get catalogPresetSpiralArms;

  /// No description provided for @catalogPresetSpiralGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Spiral Galaxy'**
  String get catalogPresetSpiralGalaxy;

  /// No description provided for @catalogPresetSpiralWeb.
  ///
  /// In en, this message translates to:
  /// **'Spiral Web'**
  String get catalogPresetSpiralWeb;

  /// No description provided for @catalogPresetSplitComplexRelief.
  ///
  /// In en, this message translates to:
  /// **'Split-Complex Relief'**
  String get catalogPresetSplitComplexRelief;

  /// No description provided for @catalogPresetSquareLattice.
  ///
  /// In en, this message translates to:
  /// **'Square Lattice'**
  String get catalogPresetSquareLattice;

  /// No description provided for @catalogPresetSquaresMod2.
  ///
  /// In en, this message translates to:
  /// **'Squares mod 2'**
  String get catalogPresetSquaresMod2;

  /// No description provided for @catalogPresetStoneFold.
  ///
  /// In en, this message translates to:
  /// **'Stone Fold'**
  String get catalogPresetStoneFold;

  /// No description provided for @catalogPresetStripeRelief.
  ///
  /// In en, this message translates to:
  /// **'Stripe Relief'**
  String get catalogPresetStripeRelief;

  /// No description provided for @catalogPresetSwirlTriad.
  ///
  /// In en, this message translates to:
  /// **'Swirl Triad'**
  String get catalogPresetSwirlTriad;

  /// No description provided for @catalogPresetSymmetric.
  ///
  /// In en, this message translates to:
  /// **'Symmetric'**
  String get catalogPresetSymmetric;

  /// No description provided for @catalogPresetSymmetricN3M3.
  ///
  /// In en, this message translates to:
  /// **'Symmetric (n=3,m=3)'**
  String get catalogPresetSymmetricN3M3;

  /// No description provided for @catalogPresetTIARelief.
  ///
  /// In en, this message translates to:
  /// **'TIA Relief'**
  String get catalogPresetTIARelief;

  /// No description provided for @catalogPresetTalisRelief.
  ///
  /// In en, this message translates to:
  /// **'Talis Relief'**
  String get catalogPresetTalisRelief;

  /// No description provided for @catalogPresetTangentRelief.
  ///
  /// In en, this message translates to:
  /// **'Tangent Relief'**
  String get catalogPresetTangentRelief;

  /// No description provided for @catalogPresetTanhRelief.
  ///
  /// In en, this message translates to:
  /// **'Tanh Relief'**
  String get catalogPresetTanhRelief;

  /// No description provided for @catalogPresetTessarineRelief.
  ///
  /// In en, this message translates to:
  /// **'Tessarine Relief'**
  String get catalogPresetTessarineRelief;

  /// No description provided for @catalogPresetTetrationRelief.
  ///
  /// In en, this message translates to:
  /// **'Tetration Relief'**
  String get catalogPresetTetrationRelief;

  /// No description provided for @catalogPresetTheVessel.
  ///
  /// In en, this message translates to:
  /// **'The Vessel'**
  String get catalogPresetTheVessel;

  /// No description provided for @catalogPresetThreeBasins.
  ///
  /// In en, this message translates to:
  /// **'Three Basins'**
  String get catalogPresetThreeBasins;

  /// No description provided for @catalogPresetThreeRoots.
  ///
  /// In en, this message translates to:
  /// **'Three Roots'**
  String get catalogPresetThreeRoots;

  /// No description provided for @catalogPresetToroidalFold.
  ///
  /// In en, this message translates to:
  /// **'Toroidal Fold'**
  String get catalogPresetToroidalFold;

  /// No description provided for @catalogPresetTrefoilBasins.
  ///
  /// In en, this message translates to:
  /// **'Trefoil Basins'**
  String get catalogPresetTrefoilBasins;

  /// No description provided for @catalogPresetTripleHorn.
  ///
  /// In en, this message translates to:
  /// **'Triple Horn'**
  String get catalogPresetTripleHorn;

  /// No description provided for @catalogPresetTwinHourglass.
  ///
  /// In en, this message translates to:
  /// **'Twin Hourglass'**
  String get catalogPresetTwinHourglass;

  /// No description provided for @catalogPresetTwoAndHalfRelief.
  ///
  /// In en, this message translates to:
  /// **'Two-and-Half Relief'**
  String get catalogPresetTwoAndHalfRelief;

  /// No description provided for @catalogPresetUndefinedRelief.
  ///
  /// In en, this message translates to:
  /// **'Undefined Relief'**
  String get catalogPresetUndefinedRelief;

  /// No description provided for @catalogPresetVaseRelief.
  ///
  /// In en, this message translates to:
  /// **'Vase Relief'**
  String get catalogPresetVaseRelief;

  /// No description provided for @catalogPresetVeil.
  ///
  /// In en, this message translates to:
  /// **'Veil'**
  String get catalogPresetVeil;

  /// No description provided for @catalogPresetVioletCathedral.
  ///
  /// In en, this message translates to:
  /// **'Violet Cathedral'**
  String get catalogPresetVioletCathedral;

  /// No description provided for @catalogPresetVioletShell.
  ///
  /// In en, this message translates to:
  /// **'Violet Shell'**
  String get catalogPresetVioletShell;

  /// No description provided for @catalogPresetVirialRelief.
  ///
  /// In en, this message translates to:
  /// **'Virial Relief'**
  String get catalogPresetVirialRelief;

  /// No description provided for @catalogPresetVolcanicAsh.
  ///
  /// In en, this message translates to:
  /// **'Volcanic Ash'**
  String get catalogPresetVolcanicAsh;

  /// No description provided for @catalogPresetWeierstrassRelief.
  ///
  /// In en, this message translates to:
  /// **'Weierstrass Relief'**
  String get catalogPresetWeierstrassRelief;

  /// No description provided for @catalogPresetWhiteCore.
  ///
  /// In en, this message translates to:
  /// **'White Core'**
  String get catalogPresetWhiteCore;

  /// No description provided for @catalogPresetWovenShell.
  ///
  /// In en, this message translates to:
  /// **'Woven Shell'**
  String get catalogPresetWovenShell;

  /// No description provided for @catalogPresetZetaRelief.
  ///
  /// In en, this message translates to:
  /// **'Zeta Relief'**
  String get catalogPresetZetaRelief;

  /// No description provided for @catalogPresetZirconZityRelief.
  ///
  /// In en, this message translates to:
  /// **'Zircon Zity Relief'**
  String get catalogPresetZirconZityRelief;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'3/4 Life B34/S34'**
  String get catalogTitle34LifeB34S34;

  /// No description provided for @catalogTitle3DApollonianSpherePacking.
  ///
  /// In en, this message translates to:
  /// **'3D Apollonian Sphere Packing'**
  String get catalogTitle3DApollonianSpherePacking;

  /// No description provided for @catalogTitleAbelianSandpile.
  ///
  /// In en, this message translates to:
  /// **'Abelian Sandpile'**
  String get catalogTitleAbelianSandpile;

  /// No description provided for @catalogTitleAirplaneJulia.
  ///
  /// In en, this message translates to:
  /// **'Airplane Julia'**
  String get catalogTitleAirplaneJulia;

  /// No description provided for @catalogTitleAizawaAttractor.
  ///
  /// In en, this message translates to:
  /// **'Aizawa Attractor'**
  String get catalogTitleAizawaAttractor;

  /// No description provided for @catalogTitleAlternatedIteration.
  ///
  /// In en, this message translates to:
  /// **'Alternated Iteration'**
  String get catalogTitleAlternatedIteration;

  /// No description provided for @catalogTitleAmazingBox.
  ///
  /// In en, this message translates to:
  /// **'Amazing Box'**
  String get catalogTitleAmazingBox;

  /// No description provided for @catalogTitleAmmannBeenkerTiling.
  ///
  /// In en, this message translates to:
  /// **'Ammann-Beenker Tiling'**
  String get catalogTitleAmmannBeenkerTiling;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Anneal B4678/S35678'**
  String get catalogTitleAnnealB4678S35678;

  /// No description provided for @catalogTitleAntiBuddhabrot.
  ///
  /// In en, this message translates to:
  /// **'Anti-Buddhabrot'**
  String get catalogTitleAntiBuddhabrot;

  /// No description provided for @catalogTitleApollonianGasket.
  ///
  /// In en, this message translates to:
  /// **'Apollonian Gasket'**
  String get catalogTitleApollonianGasket;

  /// No description provided for @catalogTitleArneodoAttractor.
  ///
  /// In en, this message translates to:
  /// **'Arneodo Attractor'**
  String get catalogTitleArneodoAttractor;

  /// No description provided for @catalogTitleArnoldSCatMap.
  ///
  /// In en, this message translates to:
  /// **'Arnold\'s Cat Map'**
  String get catalogTitleArnoldSCatMap;

  /// No description provided for @catalogTitleArnoldTonguesCircleMap.
  ///
  /// In en, this message translates to:
  /// **'Arnold Tongues / Circle Map'**
  String get catalogTitleArnoldTonguesCircleMap;

  /// No description provided for @catalogTitleArnouxRauzyFractal.
  ///
  /// In en, this message translates to:
  /// **'Arnoux-Rauzy Fractal'**
  String get catalogTitleArnouxRauzyFractal;

  /// No description provided for @catalogTitleAstralSigilLoom.
  ///
  /// In en, this message translates to:
  /// **'Astral Sigil Loom'**
  String get catalogTitleAstralSigilLoom;

  /// No description provided for @catalogTitleAstroidFractal.
  ///
  /// In en, this message translates to:
  /// **'Astroid Fractal'**
  String get catalogTitleAstroidFractal;

  /// No description provided for @moduleDla3d.
  ///
  /// In en, this message translates to:
  /// **'3D Diffusion-Limited Aggregation'**
  String get moduleDla3d;

  /// No description provided for @dlaSites.
  ///
  /// In en, this message translates to:
  /// **'Sites'**
  String get dlaSites;

  /// No description provided for @dlaBudget.
  ///
  /// In en, this message translates to:
  /// **'Move limit'**
  String get dlaBudget;

  /// No description provided for @dlaTruncated.
  ///
  /// In en, this message translates to:
  /// **'Move limit reached'**
  String get dlaTruncated;

  /// No description provided for @mathDla3d.
  ///
  /// In en, this message translates to:
  /// **'Random walkers stick to neighboring faces on a finite lattice.'**
  String get mathDla3d;

  /// No description provided for @moduleCubicQuaternionJulia.
  ///
  /// In en, this message translates to:
  /// **'Cubic Quaternion Julia'**
  String get moduleCubicQuaternionJulia;

  /// Formula and limits: the geometric shader stops after finitely many steps. Keep short for the viewer.
  ///
  /// In en, this message translates to:
  /// **'Finite construction, not an infinite fractal.'**
  String get mathFiniteConstruction;

  /// Formula and limits: the fern draws points from a single finite orbit. Keep short for the viewer.
  ///
  /// In en, this message translates to:
  /// **'Only a finite sample of one orbit is shown.'**
  String get mathOrbitSample;

  /// Formula and limits: the smaller circles in the Steiner pattern do not touch each other. Keep short for the viewer.
  ///
  /// In en, this message translates to:
  /// **'Neighboring circles are separated, not tangent.'**
  String get mathSeparatedCircles;

  /// Formula and limits: each pixel seeds a finite map iteration, not the whole attractor. Keep short for the viewer.
  ///
  /// In en, this message translates to:
  /// **'Each pixel starts a finite orbit. The image does not show the full attractor.'**
  String get mathPixelOrbitLimits;

  /// Short method label for the derivative-free root update in Formula and limits.
  ///
  /// In en, this message translates to:
  /// **'Steffensen’s method'**
  String get mathSteffensen;

  /// Formula and limits: distinguish the two closed-form elementary rules from textures. Keep short for the viewer.
  ///
  /// In en, this message translates to:
  /// **'Only rules 90 and 150 use closed forms. All other rules use textures.'**
  String get mathElementaryLimits;

  /// Formula and limits: after the selected rule number, explain that the shader draws a texture instead of evolving cells. Keep short.
  ///
  /// In en, this message translates to:
  /// **'The shader draws a procedural texture, not the evolution of this rule.'**
  String get mathRuleTexture;

  /// Formula and limits: the Newton shader uses a finite series for zeta. Keep the convergence warning short.
  ///
  /// In en, this message translates to:
  /// **'Finite zeta approximation; color does not prove convergence'**
  String get mathZetaNewtonLimits;

  /// Formula and limits: explain the finite 3D sample and its 2D projection. Keep short for the viewer.
  ///
  /// In en, this message translates to:
  /// **'The image projects six short numerical trajectories onto a plane.'**
  String get mathAizawaLimits;

  /// Short method label in Formula and limits for 3D surfaces sampled along a ray.
  ///
  /// In en, this message translates to:
  /// **'Ray marching'**
  String get mathRayMarching;

  /// Formula and limits: explain why the 3D surface is approximate. Keep this readable at large text sizes.
  ///
  /// In en, this message translates to:
  /// **'Ray marching uses a distance estimate with a fixed iteration limit.'**
  String get mathRayMarchingLimits;

  /// No description provided for @mathCubicQuaternionLimits.
  ///
  /// In en, this message translates to:
  /// **'Finite resolution. Ray samples can miss details thinner than one step.'**
  String get mathCubicQuaternionLimits;

  /// No description provided for @moduleMengerSection.
  ///
  /// In en, this message translates to:
  /// **'4D Menger Sponge Section'**
  String get moduleMengerSection;

  /// No description provided for @paramMengerSlice.
  ///
  /// In en, this message translates to:
  /// **'Slice k'**
  String get paramMengerSlice;

  /// No description provided for @mathMengerSection.
  ///
  /// In en, this message translates to:
  /// **'At each level at most one base-three digit may be 1. Every slice keeps the corners. Reset the view if it looks empty.'**
  String get mathMengerSection;

  /// Explore and viewer title. Distinguish the unit-square map from the complex Baker domain.
  ///
  /// In en, this message translates to:
  /// **'Baker’s Map (Unit Square)'**
  String get moduleBakerMap;

  /// Formula details: explain the two coordinate colors and clipping of points outside the domain.
  ///
  /// In en, this message translates to:
  /// **'Stretch and stack. Red and green show the final coordinates. Points outside the square are clipped.'**
  String get mathBakerLimits;

  /// No description provided for @catalogTitleBakerWanderingDomainMap.
  ///
  /// In en, this message translates to:
  /// **'Baker / Wandering-Domain Map'**
  String get catalogTitleBakerWanderingDomainMap;

  /// No description provided for @catalogTitleBarnsleyFern.
  ///
  /// In en, this message translates to:
  /// **'Barnsley Fern'**
  String get catalogTitleBarnsleyFern;

  /// No description provided for @catalogTitleBasilicaJulia.
  ///
  /// In en, this message translates to:
  /// **'Basilica Julia'**
  String get catalogTitleBasilicaJulia;

  /// No description provided for @catalogTitleBasinEntropyUncertaintyMap.
  ///
  /// In en, this message translates to:
  /// **'Basin Entropy / Uncertainty Map'**
  String get catalogTitleBasinEntropyUncertaintyMap;

  /// No description provided for @catalogTitleBedfordMcMullenCarpet.
  ///
  /// In en, this message translates to:
  /// **'Bedford-McMullen Carpet'**
  String get catalogTitleBedfordMcMullenCarpet;

  /// No description provided for @catalogTitleBenesiFractal.
  ///
  /// In en, this message translates to:
  /// **'Benesi Fractal'**
  String get catalogTitleBenesiFractal;

  /// No description provided for @catalogTitleBesselZeroField.
  ///
  /// In en, this message translates to:
  /// **'Bessel Zero Field'**
  String get catalogTitleBesselZeroField;

  /// No description provided for @catalogTitleBicomplexMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Bicomplex Mandelbrot'**
  String get catalogTitleBicomplexMandelbrot;

  /// No description provided for @catalogTitleBifurcationDiagramExplorer.
  ///
  /// In en, this message translates to:
  /// **'Bifurcation Diagram Explorer'**
  String get catalogTitleBifurcationDiagramExplorer;

  /// No description provided for @catalogTitleBiomorph.
  ///
  /// In en, this message translates to:
  /// **'Biomorph'**
  String get catalogTitleBiomorph;

  /// No description provided for @catalogTitleBlaschkeProduct.
  ///
  /// In en, this message translates to:
  /// **'Blaschke Product'**
  String get catalogTitleBlaschkeProduct;

  /// No description provided for @catalogTitleBogdanovMap.
  ///
  /// In en, this message translates to:
  /// **'Bogdanov Map'**
  String get catalogTitleBogdanovMap;

  /// No description provided for @catalogTitleBoualiAttractor.
  ///
  /// In en, this message translates to:
  /// **'Bouali Attractor'**
  String get catalogTitleBoualiAttractor;

  /// No description provided for @catalogTitleBranchSelectedPowerZ05C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^0.5 + c'**
  String get catalogTitleBranchSelectedPowerZ05C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ125C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^1.25 + c'**
  String get catalogTitleBranchSelectedPowerZ125C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ27C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^2.7 + c'**
  String get catalogTitleBranchSelectedPowerZ27C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ35C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^3.5 + c'**
  String get catalogTitleBranchSelectedPowerZ35C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ45C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^4.5 + c'**
  String get catalogTitleBranchSelectedPowerZ45C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ55C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^5.5 + c'**
  String get catalogTitleBranchSelectedPowerZ55C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ65C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^6.5 + c'**
  String get catalogTitleBranchSelectedPowerZ65C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ75C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^7.5 + c'**
  String get catalogTitleBranchSelectedPowerZ75C;

  /// No description provided for @catalogTitleBranchSelectedPowerZ85C.
  ///
  /// In en, this message translates to:
  /// **'Branch-selected power z^8.5 + c'**
  String get catalogTitleBranchSelectedPowerZ85C;

  /// No description provided for @catalogTitleBranchingTree3D.
  ///
  /// In en, this message translates to:
  /// **'Branching Tree 3D'**
  String get catalogTitleBranchingTree3D;

  /// No description provided for @catalogTitleBrianSBrain.
  ///
  /// In en, this message translates to:
  /// **'Brian\'s Brain'**
  String get catalogTitleBrianSBrain;

  /// No description provided for @catalogTitleBroccoliJulia.
  ///
  /// In en, this message translates to:
  /// **'Broccoli Julia'**
  String get catalogTitleBroccoliJulia;

  /// No description provided for @catalogTitleBuddhabrotApprox.
  ///
  /// In en, this message translates to:
  /// **'Buddhabrot (Approx)'**
  String get catalogTitleBuddhabrotApprox;

  /// No description provided for @catalogTitleBuddhabrotFull.
  ///
  /// In en, this message translates to:
  /// **'Buddhabrot Full'**
  String get catalogTitleBuddhabrotFull;

  /// No description provided for @catalogTitleBuffaloCubic.
  ///
  /// In en, this message translates to:
  /// **'Buffalo Cubic'**
  String get catalogTitleBuffaloCubic;

  /// No description provided for @catalogTitleBuffaloCubicJulia.
  ///
  /// In en, this message translates to:
  /// **'Buffalo Cubic Julia'**
  String get catalogTitleBuffaloCubicJulia;

  /// No description provided for @catalogTitleBuffaloPower7.
  ///
  /// In en, this message translates to:
  /// **'Buffalo Power7'**
  String get catalogTitleBuffaloPower7;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Bugs B3567/S15678'**
  String get catalogTitleBugsB3567S15678;

  /// No description provided for @catalogTitleBulbils.
  ///
  /// In en, this message translates to:
  /// **'Bulbils'**
  String get catalogTitleBulbils;

  /// No description provided for @catalogTitleBulletShot.
  ///
  /// In en, this message translates to:
  /// **'Bullet Shot'**
  String get catalogTitleBulletShot;

  /// No description provided for @catalogTitleBurkeShawAttractor.
  ///
  /// In en, this message translates to:
  /// **'Burke-Shaw Attractor'**
  String get catalogTitleBurkeShawAttractor;

  /// No description provided for @catalogTitleBurningShip4.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship ⁴'**
  String get catalogTitleBurningShip4;

  /// No description provided for @catalogTitleBurningShip4Julia.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship⁴ Julia'**
  String get catalogTitleBurningShip4Julia;

  /// No description provided for @catalogTitleBurningShip5.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship ⁵'**
  String get catalogTitleBurningShip5;

  /// No description provided for @catalogTitleBurningShip5Julia.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship⁵ Julia'**
  String get catalogTitleBurningShip5Julia;

  /// No description provided for @catalogTitleBurningShip6.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship⁶'**
  String get catalogTitleBurningShip6;

  /// No description provided for @catalogTitleBurningShip6Julia.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship⁶ Julia'**
  String get catalogTitleBurningShip6Julia;

  /// No description provided for @catalogTitleBurningShipCubicJulia.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship Cubic Julia'**
  String get catalogTitleBurningShipCubicJulia;

  /// No description provided for @catalogTitleBurningShipD10.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=10'**
  String get catalogTitleBurningShipD10;

  /// No description provided for @catalogTitleBurningShipD11.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=11'**
  String get catalogTitleBurningShipD11;

  /// No description provided for @catalogTitleBurningShipD12.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=12'**
  String get catalogTitleBurningShipD12;

  /// No description provided for @catalogTitleBurningShipD7.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=7'**
  String get catalogTitleBurningShipD7;

  /// No description provided for @catalogTitleBurningShipD8.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=8'**
  String get catalogTitleBurningShipD8;

  /// No description provided for @catalogTitleBurningShipD9.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship d=9'**
  String get catalogTitleBurningShipD9;

  /// No description provided for @catalogTitleBurningShipJulia.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship Julia'**
  String get catalogTitleBurningShipJulia;

  /// No description provided for @catalogTitleBurningShipLogPolarTessellation.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship Log-Polar Tessellation'**
  String get catalogTitleBurningShipLogPolarTessellation;

  /// No description provided for @catalogTitleBurningShipPower7.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship Power7'**
  String get catalogTitleBurningShipPower7;

  /// No description provided for @catalogTitleBurningShipPower7Julia.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship Power7 Julia'**
  String get catalogTitleBurningShipPower7Julia;

  /// No description provided for @catalogTitleBurningShipZ15.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship z^1.5'**
  String get catalogTitleBurningShipZ15;

  /// No description provided for @catalogTitleBurningShipZ25.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship z^2.5'**
  String get catalogTitleBurningShipZ25;

  /// No description provided for @catalogTitleCactusFractal.
  ///
  /// In en, this message translates to:
  /// **'Cactus Fractal'**
  String get catalogTitleCactusFractal;

  /// No description provided for @catalogTitleCactusJulia.
  ///
  /// In en, this message translates to:
  /// **'Cactus Julia'**
  String get catalogTitleCactusJulia;

  /// No description provided for @catalogTitleCantorCrossCrystal.
  ///
  /// In en, this message translates to:
  /// **'Cantor Cross Crystal'**
  String get catalogTitleCantorCrossCrystal;

  /// No description provided for @catalogTitleCantorDust.
  ///
  /// In en, this message translates to:
  /// **'Cantor Dust'**
  String get catalogTitleCantorDust;

  /// No description provided for @catalogTitleCantorDust3D.
  ///
  /// In en, this message translates to:
  /// **'Cantor Dust 3D'**
  String get catalogTitleCantorDust3D;

  /// No description provided for @catalogTitleCantorSet.
  ///
  /// In en, this message translates to:
  /// **'Cantor Set'**
  String get catalogTitleCantorSet;

  /// No description provided for @catalogTitleCarRoad.
  ///
  /// In en, this message translates to:
  /// **'Car Road'**
  String get catalogTitleCarRoad;

  /// No description provided for @catalogTitleCauliflowerBulbJulia.
  ///
  /// In en, this message translates to:
  /// **'Cauliflower Bulb Julia'**
  String get catalogTitleCauliflowerBulbJulia;

  /// No description provided for @catalogTitleCayleyGraphFractal.
  ///
  /// In en, this message translates to:
  /// **'Cayley Graph Fractal'**
  String get catalogTitleCayleyGraphFractal;

  /// No description provided for @catalogTitleCelticCubic.
  ///
  /// In en, this message translates to:
  /// **'Celtic Cubic'**
  String get catalogTitleCelticCubic;

  /// No description provided for @catalogTitleCelticCubicJulia.
  ///
  /// In en, this message translates to:
  /// **'Celtic Cubic Julia'**
  String get catalogTitleCelticCubicJulia;

  /// No description provided for @catalogTitleCelticHeart.
  ///
  /// In en, this message translates to:
  /// **'Celtic Heart'**
  String get catalogTitleCelticHeart;

  /// No description provided for @catalogTitleCelticPower7.
  ///
  /// In en, this message translates to:
  /// **'Celtic Power7'**
  String get catalogTitleCelticPower7;

  /// No description provided for @catalogTitleCentrallySymmetricJulia.
  ///
  /// In en, this message translates to:
  /// **'Centrally Symmetric Julia'**
  String get catalogTitleCentrallySymmetricJulia;

  /// No description provided for @catalogTitleCesaroFractal.
  ///
  /// In en, this message translates to:
  /// **'Cesàro Fractal'**
  String get catalogTitleCesaroFractal;

  /// No description provided for @catalogTitleChairTiling.
  ///
  /// In en, this message translates to:
  /// **'Chair Tiling'**
  String get catalogTitleChairTiling;

  /// No description provided for @catalogTitleChebyshevFractal.
  ///
  /// In en, this message translates to:
  /// **'Chebyshev Fractal'**
  String get catalogTitleChebyshevFractal;

  /// No description provided for @catalogTitleChebyshevHalleyParam.
  ///
  /// In en, this message translates to:
  /// **'Chebyshev Halley Param'**
  String get catalogTitleChebyshevHalleyParam;

  /// No description provided for @catalogTitleChebyshevNodalLantern.
  ///
  /// In en, this message translates to:
  /// **'Chebyshev Nodal Lantern'**
  String get catalogTitleChebyshevNodalLantern;

  /// No description provided for @catalogTitleChenAttractor.
  ///
  /// In en, this message translates to:
  /// **'Chen Attractor'**
  String get catalogTitleChenAttractor;

  /// No description provided for @catalogTitleChenLeeAttractor.
  ///
  /// In en, this message translates to:
  /// **'Chen-Lee Attractor'**
  String get catalogTitleChenLeeAttractor;

  /// No description provided for @catalogTitleChladniNodalField.
  ///
  /// In en, this message translates to:
  /// **'Chladni Nodal Field'**
  String get catalogTitleChladniNodalField;

  /// No description provided for @catalogTitleChromaticArachnidLattice.
  ///
  /// In en, this message translates to:
  /// **'Chromatic Arachnid Lattice'**
  String get catalogTitleChromaticArachnidLattice;

  /// No description provided for @catalogTitleChuaSCircuit.
  ///
  /// In en, this message translates to:
  /// **'Chua\'s Circuit'**
  String get catalogTitleChuaSCircuit;

  /// No description provided for @catalogTitleChuaSCircuitDoubleScroll.
  ///
  /// In en, this message translates to:
  /// **'Chua\'s Circuit Double Scroll'**
  String get catalogTitleChuaSCircuitDoubleScroll;

  /// No description provided for @catalogTitleCircleInversionGasket.
  ///
  /// In en, this message translates to:
  /// **'Circle Inversion Gasket'**
  String get catalogTitleCircleInversionGasket;

  /// No description provided for @catalogTitleCircleMapLyapunov.
  ///
  /// In en, this message translates to:
  /// **'Circle Map Lyapunov'**
  String get catalogTitleCircleMapLyapunov;

  /// No description provided for @catalogTitleCirclePackingConformalMap.
  ///
  /// In en, this message translates to:
  /// **'Circle-Packing Conformal Map'**
  String get catalogTitleCirclePackingConformalMap;

  /// No description provided for @catalogTitleCliffordArms.
  ///
  /// In en, this message translates to:
  /// **'Clifford Arms'**
  String get catalogTitleCliffordArms;

  /// No description provided for @catalogTitleCliffordAttractor.
  ///
  /// In en, this message translates to:
  /// **'Clifford Attractor'**
  String get catalogTitleCliffordAttractor;

  /// No description provided for @catalogTitleCliffordButterfly.
  ///
  /// In en, this message translates to:
  /// **'Clifford Butterfly'**
  String get catalogTitleCliffordButterfly;

  /// No description provided for @catalogTitleCliffordCoral.
  ///
  /// In en, this message translates to:
  /// **'Clifford Coral'**
  String get catalogTitleCliffordCoral;

  /// No description provided for @catalogTitleCliffordCrystal.
  ///
  /// In en, this message translates to:
  /// **'Clifford Crystal'**
  String get catalogTitleCliffordCrystal;

  /// No description provided for @catalogTitleCliffordDisk.
  ///
  /// In en, this message translates to:
  /// **'Clifford Disk'**
  String get catalogTitleCliffordDisk;

  /// No description provided for @catalogTitleCliffordDunes.
  ///
  /// In en, this message translates to:
  /// **'Clifford Dunes'**
  String get catalogTitleCliffordDunes;

  /// No description provided for @catalogTitleCliffordFan.
  ///
  /// In en, this message translates to:
  /// **'Clifford Fan'**
  String get catalogTitleCliffordFan;

  /// No description provided for @catalogTitleCliffordFlame.
  ///
  /// In en, this message translates to:
  /// **'Clifford Flame'**
  String get catalogTitleCliffordFlame;

  /// No description provided for @catalogTitleCliffordFlower.
  ///
  /// In en, this message translates to:
  /// **'Clifford Flower'**
  String get catalogTitleCliffordFlower;

  /// No description provided for @catalogTitleCliffordGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Clifford Galaxy'**
  String get catalogTitleCliffordGalaxy;

  /// No description provided for @catalogTitleCliffordHearts.
  ///
  /// In en, this message translates to:
  /// **'Clifford Hearts'**
  String get catalogTitleCliffordHearts;

  /// No description provided for @catalogTitleCliffordInfinity.
  ///
  /// In en, this message translates to:
  /// **'Clifford Infinity'**
  String get catalogTitleCliffordInfinity;

  /// No description provided for @catalogTitleCliffordKnot.
  ///
  /// In en, this message translates to:
  /// **'Clifford Knot'**
  String get catalogTitleCliffordKnot;

  /// No description provided for @catalogTitleCliffordLace.
  ///
  /// In en, this message translates to:
  /// **'Clifford Lace'**
  String get catalogTitleCliffordLace;

  /// No description provided for @catalogTitleCliffordMist.
  ///
  /// In en, this message translates to:
  /// **'Clifford Mist'**
  String get catalogTitleCliffordMist;

  /// No description provided for @catalogTitleCliffordMoth.
  ///
  /// In en, this message translates to:
  /// **'Clifford Moth'**
  String get catalogTitleCliffordMoth;

  /// No description provided for @catalogTitleCliffordNebula.
  ///
  /// In en, this message translates to:
  /// **'Clifford Nebula'**
  String get catalogTitleCliffordNebula;

  /// No description provided for @catalogTitleCliffordOcean.
  ///
  /// In en, this message translates to:
  /// **'Clifford Ocean'**
  String get catalogTitleCliffordOcean;

  /// No description provided for @catalogTitleCliffordRibbon.
  ///
  /// In en, this message translates to:
  /// **'Clifford Ribbon'**
  String get catalogTitleCliffordRibbon;

  /// No description provided for @catalogTitleCliffordRose.
  ///
  /// In en, this message translates to:
  /// **'Clifford Rose'**
  String get catalogTitleCliffordRose;

  /// No description provided for @catalogTitleCliffordScroll.
  ///
  /// In en, this message translates to:
  /// **'Clifford Scroll'**
  String get catalogTitleCliffordScroll;

  /// No description provided for @catalogTitleCliffordShell.
  ///
  /// In en, this message translates to:
  /// **'Clifford Shell'**
  String get catalogTitleCliffordShell;

  /// No description provided for @catalogTitleCliffordSpirals.
  ///
  /// In en, this message translates to:
  /// **'Clifford Spirals'**
  String get catalogTitleCliffordSpirals;

  /// No description provided for @catalogTitleCliffordStar.
  ///
  /// In en, this message translates to:
  /// **'Clifford Star'**
  String get catalogTitleCliffordStar;

  /// No description provided for @catalogTitleCliffordSwirl.
  ///
  /// In en, this message translates to:
  /// **'Clifford Swirl'**
  String get catalogTitleCliffordSwirl;

  /// No description provided for @catalogTitleCliffordTendrils.
  ///
  /// In en, this message translates to:
  /// **'Clifford Tendrils'**
  String get catalogTitleCliffordTendrils;

  /// No description provided for @catalogTitleCliffordTornado.
  ///
  /// In en, this message translates to:
  /// **'Clifford Tornado'**
  String get catalogTitleCliffordTornado;

  /// No description provided for @catalogTitleCliffordTorus.
  ///
  /// In en, this message translates to:
  /// **'Clifford Torus'**
  String get catalogTitleCliffordTorus;

  /// No description provided for @catalogTitleCliffordVeil.
  ///
  /// In en, this message translates to:
  /// **'Clifford Veil'**
  String get catalogTitleCliffordVeil;

  /// No description provided for @catalogTitleCliffordVortex.
  ///
  /// In en, this message translates to:
  /// **'Clifford Vortex'**
  String get catalogTitleCliffordVortex;

  /// No description provided for @catalogTitleCliffordWeb.
  ///
  /// In en, this message translates to:
  /// **'Clifford Web'**
  String get catalogTitleCliffordWeb;

  /// No description provided for @catalogTitleCliffordWhirl.
  ///
  /// In en, this message translates to:
  /// **'Clifford Whirl'**
  String get catalogTitleCliffordWhirl;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Coagulations B378/S'**
  String get catalogTitleCoagulationsB378S;

  /// No description provided for @catalogTitleCoiledCoil.
  ///
  /// In en, this message translates to:
  /// **'Coiled Coil'**
  String get catalogTitleCoiledCoil;

  /// No description provided for @catalogTitleCollatzFractal.
  ///
  /// In en, this message translates to:
  /// **'Collatz Fractal'**
  String get catalogTitleCollatzFractal;

  /// No description provided for @catalogTitleComplexHenonJuliaSlice.
  ///
  /// In en, this message translates to:
  /// **'Complex Hénon Julia Slice'**
  String get catalogTitleComplexHenonJuliaSlice;

  /// No description provided for @catalogTitleContusedFields.
  ///
  /// In en, this message translates to:
  /// **'Contused Fields'**
  String get catalogTitleContusedFields;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Conway\'s Game of Life B3/S23'**
  String get catalogTitleConwaySGameOfLifeB3S23;

  /// No description provided for @catalogTitleCoralGrowth2D.
  ///
  /// In en, this message translates to:
  /// **'Coral Growth (2D)'**
  String get catalogTitleCoralGrowth2D;

  /// No description provided for @catalogTitleCoralGrowth3D.
  ///
  /// In en, this message translates to:
  /// **'Coral Growth (3D)'**
  String get catalogTitleCoralGrowth3D;

  /// No description provided for @catalogTitleCosecantJulia.
  ///
  /// In en, this message translates to:
  /// **'Cosecant Julia'**
  String get catalogTitleCosecantJulia;

  /// No description provided for @catalogTitleCosecantMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Cosecant Mandelbrot'**
  String get catalogTitleCosecantMandelbrot;

  /// No description provided for @catalogTitleCoshJulia.
  ///
  /// In en, this message translates to:
  /// **'Cosh Julia'**
  String get catalogTitleCoshJulia;

  /// No description provided for @catalogTitleCoshMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Cosh Mandelbrot'**
  String get catalogTitleCoshMandelbrot;

  /// No description provided for @catalogTitleCosineJulia.
  ///
  /// In en, this message translates to:
  /// **'Cosine Julia'**
  String get catalogTitleCosineJulia;

  /// No description provided for @catalogTitleCosineMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Cosine Mandelbrot'**
  String get catalogTitleCosineMandelbrot;

  /// No description provided for @catalogTitleCotangentJulia.
  ///
  /// In en, this message translates to:
  /// **'Cotangent Julia'**
  String get catalogTitleCotangentJulia;

  /// No description provided for @catalogTitleCotangentMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Cotangent Mandelbrot'**
  String get catalogTitleCotangentMandelbrot;

  /// No description provided for @catalogTitleCoulletAttractor.
  ///
  /// In en, this message translates to:
  /// **'Coullet Attractor'**
  String get catalogTitleCoulletAttractor;

  /// No description provided for @catalogTitleCoulletSystem.
  ///
  /// In en, this message translates to:
  /// **'Coullet System'**
  String get catalogTitleCoulletSystem;

  /// No description provided for @catalogTitleCoupledLogisticMapLattice.
  ///
  /// In en, this message translates to:
  /// **'Coupled Logistic Map Lattice'**
  String get catalogTitleCoupledLogisticMapLattice;

  /// No description provided for @catalogTitleCubeFlake.
  ///
  /// In en, this message translates to:
  /// **'Cube Flake'**
  String get catalogTitleCubeFlake;

  /// No description provided for @catalogTitleCubicBurningShip.
  ///
  /// In en, this message translates to:
  /// **'Cubic Burning Ship'**
  String get catalogTitleCubicBurningShip;

  /// No description provided for @catalogTitleCubicConnectednessLocus.
  ///
  /// In en, this message translates to:
  /// **'Cubic Connectedness Locus'**
  String get catalogTitleCubicConnectednessLocus;

  /// No description provided for @catalogTitleCurvatureChaosGame.
  ///
  /// In en, this message translates to:
  /// **'Curvature Chaos Game'**
  String get catalogTitleCurvatureChaosGame;

  /// No description provided for @catalogTitleCyclicCA.
  ///
  /// In en, this message translates to:
  /// **'Cyclic CA'**
  String get catalogTitleCyclicCA;

  /// No description provided for @catalogTitleCyclicCAN16.
  ///
  /// In en, this message translates to:
  /// **'Cyclic CA (n=16)'**
  String get catalogTitleCyclicCAN16;

  /// No description provided for @catalogTitleCyclicCAN4.
  ///
  /// In en, this message translates to:
  /// **'Cyclic CA (n=4)'**
  String get catalogTitleCyclicCAN4;

  /// No description provided for @catalogTitleCyclicCellularAutomaton.
  ///
  /// In en, this message translates to:
  /// **'Cyclic Cellular Automaton'**
  String get catalogTitleCyclicCellularAutomaton;

  /// No description provided for @catalogTitleCyclosorusFern.
  ///
  /// In en, this message translates to:
  /// **'Cyclosorus Fern'**
  String get catalogTitleCyclosorusFern;

  /// No description provided for @catalogTitleDLAApproximation.
  ///
  /// In en, this message translates to:
  /// **'DLA (Approximation)'**
  String get catalogTitleDLAApproximation;

  /// No description provided for @catalogTitleDadrasAttractor.
  ///
  /// In en, this message translates to:
  /// **'Dadras Attractor'**
  String get catalogTitleDadrasAttractor;

  /// No description provided for @catalogTitleDamagedDoubleBrot.
  ///
  /// In en, this message translates to:
  /// **'Damaged DoubleBrot'**
  String get catalogTitleDamagedDoubleBrot;

  /// No description provided for @catalogTitleDampedNewton.
  ///
  /// In en, this message translates to:
  /// **'Damped Newton'**
  String get catalogTitleDampedNewton;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Day and Night B3678/S34678'**
  String get catalogTitleDayAndNightB3678S34678;

  /// No description provided for @catalogTitleDayNight.
  ///
  /// In en, this message translates to:
  /// **'Day & Night'**
  String get catalogTitleDayNight;

  /// No description provided for @catalogTitleDeJongButterfly.
  ///
  /// In en, this message translates to:
  /// **'de Jong Butterfly'**
  String get catalogTitleDeJongButterfly;

  /// No description provided for @catalogTitleDeJongCascade.
  ///
  /// In en, this message translates to:
  /// **'de Jong Cascade'**
  String get catalogTitleDeJongCascade;

  /// No description provided for @catalogTitleDeJongClassic.
  ///
  /// In en, this message translates to:
  /// **'de Jong Classic'**
  String get catalogTitleDeJongClassic;

  /// No description provided for @catalogTitleDeJongCloud.
  ///
  /// In en, this message translates to:
  /// **'de Jong Cloud'**
  String get catalogTitleDeJongCloud;

  /// No description provided for @catalogTitleDeJongCoral.
  ///
  /// In en, this message translates to:
  /// **'de Jong Coral'**
  String get catalogTitleDeJongCoral;

  /// No description provided for @catalogTitleDeJongCrescent.
  ///
  /// In en, this message translates to:
  /// **'de Jong Crescent'**
  String get catalogTitleDeJongCrescent;

  /// No description provided for @catalogTitleDeJongDouble.
  ///
  /// In en, this message translates to:
  /// **'de Jong Double'**
  String get catalogTitleDeJongDouble;

  /// No description provided for @catalogTitleDeJongEye.
  ///
  /// In en, this message translates to:
  /// **'de Jong Eye'**
  String get catalogTitleDeJongEye;

  /// No description provided for @catalogTitleDeJongFiligree.
  ///
  /// In en, this message translates to:
  /// **'de Jong Filigree'**
  String get catalogTitleDeJongFiligree;

  /// No description provided for @catalogTitleDeJongFlame.
  ///
  /// In en, this message translates to:
  /// **'de Jong Flame'**
  String get catalogTitleDeJongFlame;

  /// No description provided for @catalogTitleDeJongFlow.
  ///
  /// In en, this message translates to:
  /// **'de Jong Flow'**
  String get catalogTitleDeJongFlow;

  /// No description provided for @catalogTitleDeJongHurricane.
  ///
  /// In en, this message translates to:
  /// **'de Jong Hurricane'**
  String get catalogTitleDeJongHurricane;

  /// No description provided for @catalogTitleDeJongLeaf.
  ///
  /// In en, this message translates to:
  /// **'de Jong Leaf'**
  String get catalogTitleDeJongLeaf;

  /// No description provided for @catalogTitleDeJongMaze.
  ///
  /// In en, this message translates to:
  /// **'de Jong Maze'**
  String get catalogTitleDeJongMaze;

  /// No description provided for @catalogTitleDeJongMesh.
  ///
  /// In en, this message translates to:
  /// **'de Jong Mesh'**
  String get catalogTitleDeJongMesh;

  /// No description provided for @catalogTitleDeJongPeacock.
  ///
  /// In en, this message translates to:
  /// **'de Jong Peacock'**
  String get catalogTitleDeJongPeacock;

  /// No description provided for @catalogTitleDeJongPetals.
  ///
  /// In en, this message translates to:
  /// **'de Jong Petals'**
  String get catalogTitleDeJongPetals;

  /// No description provided for @catalogTitleDeJongRibbon.
  ///
  /// In en, this message translates to:
  /// **'de Jong Ribbon'**
  String get catalogTitleDeJongRibbon;

  /// No description provided for @catalogTitleDeJongSpirals.
  ///
  /// In en, this message translates to:
  /// **'de Jong Spirals'**
  String get catalogTitleDeJongSpirals;

  /// No description provided for @catalogTitleDeJongStorm.
  ///
  /// In en, this message translates to:
  /// **'de Jong Storm'**
  String get catalogTitleDeJongStorm;

  /// No description provided for @catalogTitleDeJongWeb.
  ///
  /// In en, this message translates to:
  /// **'de Jong Web'**
  String get catalogTitleDeJongWeb;

  /// No description provided for @catalogTitleDeJongWhirlpool.
  ///
  /// In en, this message translates to:
  /// **'de Jong Whirlpool'**
  String get catalogTitleDeJongWhirlpool;

  /// No description provided for @catalogTitleDeRhamSelfAffineCurveFamily.
  ///
  /// In en, this message translates to:
  /// **'de Rham Self-Affine Curve Family'**
  String get catalogTitleDeRhamSelfAffineCurveFamily;

  /// No description provided for @catalogTitleDedekindEtaFractalField.
  ///
  /// In en, this message translates to:
  /// **'Dedekind Eta Fractal Field'**
  String get catalogTitleDedekindEtaFractalField;

  /// No description provided for @catalogTitleDeltoidFractal.
  ///
  /// In en, this message translates to:
  /// **'Deltoid Fractal'**
  String get catalogTitleDeltoidFractal;

  /// No description provided for @catalogTitleDendriteJulia.
  ///
  /// In en, this message translates to:
  /// **'Dendrite Julia'**
  String get catalogTitleDendriteJulia;

  /// No description provided for @catalogTitleDendriticTreeJulia.
  ///
  /// In en, this message translates to:
  /// **'Dendritic Tree Julia'**
  String get catalogTitleDendriticTreeJulia;

  /// No description provided for @catalogTitleDequanLiAttractor.
  ///
  /// In en, this message translates to:
  /// **'Dequan Li Attractor'**
  String get catalogTitleDequanLiAttractor;

  /// No description provided for @catalogTitleDielectricBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Dielectric Breakdown'**
  String get catalogTitleDielectricBreakdown;

  /// No description provided for @catalogTitleDirichletEta.
  ///
  /// In en, this message translates to:
  /// **'Dirichlet Eta'**
  String get catalogTitleDirichletEta;

  /// No description provided for @catalogTitleDodecahedralKIFS.
  ///
  /// In en, this message translates to:
  /// **'Dodecahedral KIFS'**
  String get catalogTitleDodecahedralKIFS;

  /// No description provided for @catalogTitleDomainColoring.
  ///
  /// In en, this message translates to:
  /// **'Domain Coloring'**
  String get catalogTitleDomainColoring;

  /// No description provided for @catalogTitleDomainWarpNebula.
  ///
  /// In en, this message translates to:
  /// **'Domain Warp Nebula'**
  String get catalogTitleDomainWarpNebula;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Dot Life B3/S023'**
  String get catalogTitleDotLifeB3S023;

  /// No description provided for @catalogTitleDoyleSpiralPacking.
  ///
  /// In en, this message translates to:
  /// **'Doyle Spiral Packing'**
  String get catalogTitleDoyleSpiralPacking;

  /// No description provided for @catalogTitleDragonCurve.
  ///
  /// In en, this message translates to:
  /// **'Dragon Curve'**
  String get catalogTitleDragonCurve;

  /// No description provided for @catalogTitleDragonJulia.
  ///
  /// In en, this message translates to:
  /// **'Dragon Julia'**
  String get catalogTitleDragonJulia;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Drigh Life B367/S23'**
  String get catalogTitleDrighLifeB367S23;

  /// No description provided for @catalogTitleDrillFractal.
  ///
  /// In en, this message translates to:
  /// **'Drill Fractal'**
  String get catalogTitleDrillFractal;

  /// No description provided for @catalogTitleDrosteSpiral.
  ///
  /// In en, this message translates to:
  /// **'Droste Spiral'**
  String get catalogTitleDrosteSpiral;

  /// No description provided for @catalogTitleDruidFractal.
  ///
  /// In en, this message translates to:
  /// **'Druid Fractal'**
  String get catalogTitleDruidFractal;

  /// No description provided for @catalogTitleDualComplexFractal.
  ///
  /// In en, this message translates to:
  /// **'Dual-Complex Fractal'**
  String get catalogTitleDualComplexFractal;

  /// No description provided for @catalogTitleDualQuaternionJulia.
  ///
  /// In en, this message translates to:
  /// **'Dual-Quaternion Julia'**
  String get catalogTitleDualQuaternionJulia;

  /// No description provided for @catalogTitleDualSubstitutionTiling.
  ///
  /// In en, this message translates to:
  /// **'Dual Substitution Tiling'**
  String get catalogTitleDualSubstitutionTiling;

  /// No description provided for @catalogTitleDuckyFractal.
  ///
  /// In en, this message translates to:
  /// **'Ducky Fractal'**
  String get catalogTitleDuckyFractal;

  /// No description provided for @catalogTitleDuffingMap.
  ///
  /// In en, this message translates to:
  /// **'Duffing Map'**
  String get catalogTitleDuffingMap;

  /// No description provided for @catalogTitleDuffingOscillatorForced.
  ///
  /// In en, this message translates to:
  /// **'Duffing Oscillator Forced'**
  String get catalogTitleDuffingOscillatorForced;

  /// No description provided for @catalogTitleEaten.
  ///
  /// In en, this message translates to:
  /// **'Eaten'**
  String get catalogTitleEaten;

  /// No description provided for @catalogTitleEdenGrowthModel.
  ///
  /// In en, this message translates to:
  /// **'Eden Growth Model'**
  String get catalogTitleEdenGrowthModel;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'EightLife B3/S238'**
  String get catalogTitleEightLifeB3S238;

  /// No description provided for @catalogTitleEisensteinFractal.
  ///
  /// In en, this message translates to:
  /// **'Eisenstein Fractal'**
  String get catalogTitleEisensteinFractal;

  /// No description provided for @catalogTitleEisensteinSeriesModularField.
  ///
  /// In en, this message translates to:
  /// **'Eisenstein Series Modular Field'**
  String get catalogTitleEisensteinSeriesModularField;

  /// No description provided for @catalogTitleElephantValleyJulia.
  ///
  /// In en, this message translates to:
  /// **'Elephant Valley Julia'**
  String get catalogTitleElephantValleyJulia;

  /// No description provided for @catalogTitleExpAdditiveMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Exp Additive Mandelbrot'**
  String get catalogTitleExpAdditiveMandelbrot;

  /// No description provided for @catalogTitleExponentialFractal.
  ///
  /// In en, this message translates to:
  /// **'Exponential Fractal'**
  String get catalogTitleExponentialFractal;

  /// No description provided for @catalogTitleExponentialJulia.
  ///
  /// In en, this message translates to:
  /// **'Exponential Julia'**
  String get catalogTitleExponentialJulia;

  /// No description provided for @catalogTitleExternalRaysEquipotentialOverlay.
  ///
  /// In en, this message translates to:
  /// **'External Rays / Equipotential Overlay'**
  String get catalogTitleExternalRaysEquipotentialOverlay;

  /// No description provided for @catalogTitleF0212StandardMapChirikovLabel.
  ///
  /// In en, this message translates to:
  /// **'Standard Map Chirikov'**
  String get catalogTitleF0212StandardMapChirikovLabel;

  /// No description provided for @catalogTitleF1162OrbitTrapMultiLinesCrossLabel.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Cross'**
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel;

  /// No description provided for @catalogTitleFareyDiagram.
  ///
  /// In en, this message translates to:
  /// **'Farey Diagram'**
  String get catalogTitleFareyDiagram;

  /// No description provided for @catalogTitleFatouDustJulia.
  ///
  /// In en, this message translates to:
  /// **'Fatou Dust Julia'**
  String get catalogTitleFatouDustJulia;

  /// No description provided for @catalogTitleFatouExponential.
  ///
  /// In en, this message translates to:
  /// **'Fatou Exponential'**
  String get catalogTitleFatouExponential;

  /// No description provided for @catalogTitleFatouSet.
  ///
  /// In en, this message translates to:
  /// **'Fatou Set'**
  String get catalogTitleFatouSet;

  /// No description provided for @catalogTitleFeatherFractal.
  ///
  /// In en, this message translates to:
  /// **'Feather Fractal'**
  String get catalogTitleFeatherFractal;

  /// No description provided for @catalogTitleFeatherJulia.
  ///
  /// In en, this message translates to:
  /// **'Feather Julia'**
  String get catalogTitleFeatherJulia;

  /// No description provided for @catalogTitleFeigenbaumLogisticMap.
  ///
  /// In en, this message translates to:
  /// **'Feigenbaum Logistic Map'**
  String get catalogTitleFeigenbaumLogisticMap;

  /// No description provided for @catalogTitleFibonacciConeBloom.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci Cone Bloom'**
  String get catalogTitleFibonacciConeBloom;

  /// No description provided for @catalogTitleFibonacciSpiralFractal.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci Spiral Fractal'**
  String get catalogTitleFibonacciSpiralFractal;

  /// No description provided for @catalogTitleFibonacciWordFractal.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci Word Fractal'**
  String get catalogTitleFibonacciWordFractal;

  /// No description provided for @catalogTitleFiligreeJulia.
  ///
  /// In en, this message translates to:
  /// **'Filigree Julia'**
  String get catalogTitleFiligreeJulia;

  /// No description provided for @catalogTitleFishFractal.
  ///
  /// In en, this message translates to:
  /// **'Fish Fractal'**
  String get catalogTitleFishFractal;

  /// No description provided for @catalogTitleFixedPointIterationFractal.
  ///
  /// In en, this message translates to:
  /// **'Fixed-Point Iteration Fractal'**
  String get catalogTitleFixedPointIterationFractal;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Flock B3/S12'**
  String get catalogTitleFlockB3S12;

  /// No description provided for @catalogTitleFlowerJulia.
  ///
  /// In en, this message translates to:
  /// **'Flower Julia'**
  String get catalogTitleFlowerJulia;

  /// No description provided for @catalogTitleFlyingBirdJulia.
  ///
  /// In en, this message translates to:
  /// **'Flying Bird Julia'**
  String get catalogTitleFlyingBirdJulia;

  /// No description provided for @catalogTitleFordCircles.
  ///
  /// In en, this message translates to:
  /// **'Ford Circles'**
  String get catalogTitleFordCircles;

  /// No description provided for @catalogTitleFordCirclesCayleyDisc.
  ///
  /// In en, this message translates to:
  /// **'Ford Circles (Cayley Disc)'**
  String get catalogTitleFordCirclesCayleyDisc;

  /// No description provided for @catalogTitleForestFireCA.
  ///
  /// In en, this message translates to:
  /// **'Forest Fire CA'**
  String get catalogTitleForestFireCA;

  /// No description provided for @catalogTitleForestFireModel.
  ///
  /// In en, this message translates to:
  /// **'Forest Fire Model'**
  String get catalogTitleForestFireModel;

  /// No description provided for @catalogTitleFourWingAttractor.
  ///
  /// In en, this message translates to:
  /// **'Four-Wing Attractor'**
  String get catalogTitleFourWingAttractor;

  /// No description provided for @catalogTitleFourWingChaotic.
  ///
  /// In en, this message translates to:
  /// **'Four-Wing Chaotic'**
  String get catalogTitleFourWingChaotic;

  /// No description provided for @catalogTitleFourfoldMotifMetamorphosis.
  ///
  /// In en, this message translates to:
  /// **'Fourfold Motif Metamorphosis'**
  String get catalogTitleFourfoldMotifMetamorphosis;

  /// No description provided for @catalogTitleFractalAntennaMinkowskiHTree.
  ///
  /// In en, this message translates to:
  /// **'Fractal Antenna / Minkowski / H-Tree'**
  String get catalogTitleFractalAntennaMinkowskiHTree;

  /// No description provided for @catalogTitleFractalCanopy.
  ///
  /// In en, this message translates to:
  /// **'Fractal Canopy'**
  String get catalogTitleFractalCanopy;

  /// No description provided for @catalogTitleFractalDream.
  ///
  /// In en, this message translates to:
  /// **'Fractal Dream'**
  String get catalogTitleFractalDream;

  /// No description provided for @catalogTitleFractalFlame.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame'**
  String get catalogTitleFractalFlame;

  /// No description provided for @catalogTitleFractalFlameV0Linear.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V0 Linear'**
  String get catalogTitleFractalFlameV0Linear;

  /// No description provided for @catalogTitleFractalFlameV10Hyperbolic.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V10 Hyperbolic'**
  String get catalogTitleFractalFlameV10Hyperbolic;

  /// No description provided for @catalogTitleFractalFlameV11Diamond.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V11 Diamond'**
  String get catalogTitleFractalFlameV11Diamond;

  /// No description provided for @catalogTitleFractalFlameV12Ex.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V12 Ex'**
  String get catalogTitleFractalFlameV12Ex;

  /// No description provided for @catalogTitleFractalFlameV13Julia.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V13 Julia'**
  String get catalogTitleFractalFlameV13Julia;

  /// No description provided for @catalogTitleFractalFlameV14Bent.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V14 Bent'**
  String get catalogTitleFractalFlameV14Bent;

  /// No description provided for @catalogTitleFractalFlameV15Waves.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V15 Waves'**
  String get catalogTitleFractalFlameV15Waves;

  /// No description provided for @catalogTitleFractalFlameV16Fisheye.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V16 Fisheye'**
  String get catalogTitleFractalFlameV16Fisheye;

  /// No description provided for @catalogTitleFractalFlameV17Popcorn.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V17 Popcorn'**
  String get catalogTitleFractalFlameV17Popcorn;

  /// No description provided for @catalogTitleFractalFlameV18Exponential.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V18 Exponential'**
  String get catalogTitleFractalFlameV18Exponential;

  /// No description provided for @catalogTitleFractalFlameV19Power.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V19 Power'**
  String get catalogTitleFractalFlameV19Power;

  /// No description provided for @catalogTitleFractalFlameV1Sinusoidal.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V1 Sinusoidal'**
  String get catalogTitleFractalFlameV1Sinusoidal;

  /// No description provided for @catalogTitleFractalFlameV20Cosine.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V20 Cosine'**
  String get catalogTitleFractalFlameV20Cosine;

  /// No description provided for @catalogTitleFractalFlameV21Rings.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V21 Rings'**
  String get catalogTitleFractalFlameV21Rings;

  /// No description provided for @catalogTitleFractalFlameV22Fan.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V22 Fan'**
  String get catalogTitleFractalFlameV22Fan;

  /// No description provided for @catalogTitleFractalFlameV23Blob.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V23 Blob'**
  String get catalogTitleFractalFlameV23Blob;

  /// No description provided for @catalogTitleFractalFlameV24PDJ.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V24 PDJ'**
  String get catalogTitleFractalFlameV24PDJ;

  /// No description provided for @catalogTitleFractalFlameV25Fan2.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V25 Fan2'**
  String get catalogTitleFractalFlameV25Fan2;

  /// No description provided for @catalogTitleFractalFlameV26Rings2.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V26 Rings2'**
  String get catalogTitleFractalFlameV26Rings2;

  /// No description provided for @catalogTitleFractalFlameV27Eyefish.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V27 Eyefish'**
  String get catalogTitleFractalFlameV27Eyefish;

  /// No description provided for @catalogTitleFractalFlameV28Bubble.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V28 Bubble'**
  String get catalogTitleFractalFlameV28Bubble;

  /// No description provided for @catalogTitleFractalFlameV29Cylinder.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V29 Cylinder'**
  String get catalogTitleFractalFlameV29Cylinder;

  /// No description provided for @catalogTitleFractalFlameV2Spherical.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V2 Spherical'**
  String get catalogTitleFractalFlameV2Spherical;

  /// No description provided for @catalogTitleFractalFlameV30Perspective.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V30 Perspective'**
  String get catalogTitleFractalFlameV30Perspective;

  /// No description provided for @catalogTitleFractalFlameV31Noise.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V31 Noise'**
  String get catalogTitleFractalFlameV31Noise;

  /// No description provided for @catalogTitleFractalFlameV32JuliaN.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V32 JuliaN'**
  String get catalogTitleFractalFlameV32JuliaN;

  /// No description provided for @catalogTitleFractalFlameV33JuliaScope.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V33 JuliaScope'**
  String get catalogTitleFractalFlameV33JuliaScope;

  /// No description provided for @catalogTitleFractalFlameV34Blur.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V34 Blur'**
  String get catalogTitleFractalFlameV34Blur;

  /// No description provided for @catalogTitleFractalFlameV35GaussianBlur.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V35 Gaussian Blur'**
  String get catalogTitleFractalFlameV35GaussianBlur;

  /// No description provided for @catalogTitleFractalFlameV36RadialBlur.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V36 Radial Blur'**
  String get catalogTitleFractalFlameV36RadialBlur;

  /// No description provided for @catalogTitleFractalFlameV37Pie.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V37 Pie'**
  String get catalogTitleFractalFlameV37Pie;

  /// No description provided for @catalogTitleFractalFlameV38Ngon.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V38 Ngon'**
  String get catalogTitleFractalFlameV38Ngon;

  /// No description provided for @catalogTitleFractalFlameV39Curl.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V39 Curl'**
  String get catalogTitleFractalFlameV39Curl;

  /// No description provided for @catalogTitleFractalFlameV3Swirl.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V3 Swirl'**
  String get catalogTitleFractalFlameV3Swirl;

  /// No description provided for @catalogTitleFractalFlameV40Rectangles.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V40 Rectangles'**
  String get catalogTitleFractalFlameV40Rectangles;

  /// No description provided for @catalogTitleFractalFlameV4Horseshoe.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V4 Horseshoe'**
  String get catalogTitleFractalFlameV4Horseshoe;

  /// No description provided for @catalogTitleFractalFlameV5Polar.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V5 Polar'**
  String get catalogTitleFractalFlameV5Polar;

  /// No description provided for @catalogTitleFractalFlameV6Handkerchief.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V6 Handkerchief'**
  String get catalogTitleFractalFlameV6Handkerchief;

  /// No description provided for @catalogTitleFractalFlameV7Heart.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V7 Heart'**
  String get catalogTitleFractalFlameV7Heart;

  /// No description provided for @catalogTitleFractalFlameV8Disc.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V8 Disc'**
  String get catalogTitleFractalFlameV8Disc;

  /// No description provided for @catalogTitleFractalFlameV9Spiral.
  ///
  /// In en, this message translates to:
  /// **'Fractal Flame V9 Spiral'**
  String get catalogTitleFractalFlameV9Spiral;

  /// No description provided for @catalogTitleFractalInterpolationCurves.
  ///
  /// In en, this message translates to:
  /// **'Fractal Interpolation Curves'**
  String get catalogTitleFractalInterpolationCurves;

  /// No description provided for @catalogTitleFractalInterpolationRelief.
  ///
  /// In en, this message translates to:
  /// **'Fractal Interpolation Relief'**
  String get catalogTitleFractalInterpolationRelief;

  /// No description provided for @catalogTitleFractalSpirograph.
  ///
  /// In en, this message translates to:
  /// **'Fractal Spirograph'**
  String get catalogTitleFractalSpirograph;

  /// No description provided for @catalogTitleFractalTalbotCarpet.
  ///
  /// In en, this message translates to:
  /// **'Fractal Talbot Carpet'**
  String get catalogTitleFractalTalbotCarpet;

  /// No description provided for @catalogTitleFractalTerrainNoise.
  ///
  /// In en, this message translates to:
  /// **'Fractal Terrain Noise'**
  String get catalogTitleFractalTerrainNoise;

  /// No description provided for @catalogTitleFractionalComplexCosineMap.
  ///
  /// In en, this message translates to:
  /// **'Fractional Complex Cosine Map'**
  String get catalogTitleFractionalComplexCosineMap;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Fredkin\'s Replicator B1357/S02468'**
  String get catalogTitleFredkinSReplicatorB1357S02468;

  /// No description provided for @catalogTitleFuchsianQuasiFuchsianLimitSet.
  ///
  /// In en, this message translates to:
  /// **'Fuchsian / Quasi-Fuchsian Limit Set'**
  String get catalogTitleFuchsianQuasiFuchsianLimitSet;

  /// No description provided for @catalogTitleGalaxyJulia.
  ///
  /// In en, this message translates to:
  /// **'Galaxy Julia'**
  String get catalogTitleGalaxyJulia;

  /// No description provided for @catalogTitleGammaFractal.
  ///
  /// In en, this message translates to:
  /// **'Gamma Fractal'**
  String get catalogTitleGammaFractal;

  /// No description provided for @catalogTitleGaussMap.
  ///
  /// In en, this message translates to:
  /// **'Gauss Map'**
  String get catalogTitleGaussMap;

  /// No description provided for @catalogTitleGaussianPrimeLattice.
  ///
  /// In en, this message translates to:
  /// **'Gaussian Prime Lattice'**
  String get catalogTitleGaussianPrimeLattice;

  /// No description provided for @catalogTitleGeneralizedMcMullen.
  ///
  /// In en, this message translates to:
  /// **'Generalized McMullen'**
  String get catalogTitleGeneralizedMcMullen;

  /// No description provided for @catalogTitleGenesioTesiAttractor.
  ///
  /// In en, this message translates to:
  /// **'Genesio-Tesi Attractor'**
  String get catalogTitleGenesioTesiAttractor;

  /// No description provided for @catalogTitleGerhardtSchusterTysonCA.
  ///
  /// In en, this message translates to:
  /// **'Gerhardt-Schuster-Tyson CA'**
  String get catalogTitleGerhardtSchusterTysonCA;

  /// No description provided for @catalogTitleGingerbreadmanMap.
  ///
  /// In en, this message translates to:
  /// **'Gingerbreadman Map'**
  String get catalogTitleGingerbreadmanMap;

  /// No description provided for @catalogTitleGloboToroidAttractor.
  ///
  /// In en, this message translates to:
  /// **'Globo-Toroid Attractor'**
  String get catalogTitleGloboToroidAttractor;

  /// No description provided for @catalogTitleGlynnFractal.
  ///
  /// In en, this message translates to:
  /// **'Glynn Fractal'**
  String get catalogTitleGlynnFractal;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Gnarl B1/S1'**
  String get catalogTitleGnarlB1S1;

  /// No description provided for @catalogTitleGoldenDragon.
  ///
  /// In en, this message translates to:
  /// **'Golden Dragon'**
  String get catalogTitleGoldenDragon;

  /// No description provided for @catalogTitleGosperCurve.
  ///
  /// In en, this message translates to:
  /// **'Gosper Curve'**
  String get catalogTitleGosperCurve;

  /// No description provided for @catalogTitleGossamerJulia.
  ///
  /// In en, this message translates to:
  /// **'Gossamer Julia'**
  String get catalogTitleGossamerJulia;

  /// No description provided for @catalogTitleGrainyJulia.
  ///
  /// In en, this message translates to:
  /// **'Grainy Julia'**
  String get catalogTitleGrainyJulia;

  /// No description provided for @catalogTitleGrayScottRd.
  ///
  /// In en, this message translates to:
  /// **'Gray Scott Rd'**
  String get catalogTitleGrayScottRd;

  /// No description provided for @catalogTitleGreekCrossFractal.
  ///
  /// In en, this message translates to:
  /// **'Greek Cross Fractal'**
  String get catalogTitleGreekCrossFractal;

  /// No description provided for @catalogTitleGreenbergHastingsCA.
  ///
  /// In en, this message translates to:
  /// **'Greenberg-Hastings CA'**
  String get catalogTitleGreenbergHastingsCA;

  /// No description provided for @catalogTitleGumowskiMiraButterfly.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Butterfly'**
  String get catalogTitleGumowskiMiraButterfly;

  /// No description provided for @catalogTitleGumowskiMiraCoralReef.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Coral Reef'**
  String get catalogTitleGumowskiMiraCoralReef;

  /// No description provided for @catalogTitleGumowskiMiraCrown.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Crown'**
  String get catalogTitleGumowskiMiraCrown;

  /// No description provided for @catalogTitleGumowskiMiraFlowers.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Flowers'**
  String get catalogTitleGumowskiMiraFlowers;

  /// No description provided for @catalogTitleGumowskiMiraGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Galaxy'**
  String get catalogTitleGumowskiMiraGalaxy;

  /// No description provided for @catalogTitleGumowskiMiraJellyfish.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Jellyfish'**
  String get catalogTitleGumowskiMiraJellyfish;

  /// No description provided for @catalogTitleGumowskiMiraLace.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Lace'**
  String get catalogTitleGumowskiMiraLace;

  /// No description provided for @catalogTitleGumowskiMiraLamp.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Lamp'**
  String get catalogTitleGumowskiMiraLamp;

  /// No description provided for @catalogTitleGumowskiMiraMap.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Map'**
  String get catalogTitleGumowskiMiraMap;

  /// No description provided for @catalogTitleGumowskiMiraOctopus.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Octopus'**
  String get catalogTitleGumowskiMiraOctopus;

  /// No description provided for @catalogTitleGumowskiMiraPeacock.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Peacock'**
  String get catalogTitleGumowskiMiraPeacock;

  /// No description provided for @catalogTitleGumowskiMiraPropeller.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Propeller'**
  String get catalogTitleGumowskiMiraPropeller;

  /// No description provided for @catalogTitleGumowskiMiraSeaUrchin.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Sea Urchin'**
  String get catalogTitleGumowskiMiraSeaUrchin;

  /// No description provided for @catalogTitleGumowskiMiraShell.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Shell'**
  String get catalogTitleGumowskiMiraShell;

  /// No description provided for @catalogTitleGumowskiMiraSkulls.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Skulls'**
  String get catalogTitleGumowskiMiraSkulls;

  /// No description provided for @catalogTitleGumowskiMiraSpirals.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Spirals'**
  String get catalogTitleGumowskiMiraSpirals;

  /// No description provided for @catalogTitleGumowskiMiraStorm.
  ///
  /// In en, this message translates to:
  /// **'Gumowski-Mira Storm'**
  String get catalogTitleGumowskiMiraStorm;

  /// No description provided for @catalogTitleGyroidEchoReliquary.
  ///
  /// In en, this message translates to:
  /// **'Gyroid Echo Reliquary'**
  String get catalogTitleGyroidEchoReliquary;

  /// No description provided for @catalogTitleHTree.
  ///
  /// In en, this message translates to:
  /// **'H-Tree'**
  String get catalogTitleHTree;

  /// No description provided for @catalogTitleHadleyCirculation.
  ///
  /// In en, this message translates to:
  /// **'Hadley Circulation'**
  String get catalogTitleHadleyCirculation;

  /// No description provided for @catalogTitleHalfMix23.
  ///
  /// In en, this message translates to:
  /// **'Half Mix 2+3'**
  String get catalogTitleHalfMix23;

  /// No description provided for @catalogTitleHalleySFractal.
  ///
  /// In en, this message translates to:
  /// **'Halley\'s Fractal'**
  String get catalogTitleHalleySFractal;

  /// No description provided for @catalogTitleHalvorsenAttractor.
  ///
  /// In en, this message translates to:
  /// **'Halvorsen Attractor'**
  String get catalogTitleHalvorsenAttractor;

  /// No description provided for @catalogTitleHeartFractal.
  ///
  /// In en, this message translates to:
  /// **'Heart Fractal'**
  String get catalogTitleHeartFractal;

  /// No description provided for @catalogTitleHeartJulia.
  ///
  /// In en, this message translates to:
  /// **'Heart Julia'**
  String get catalogTitleHeartJulia;

  /// No description provided for @catalogTitleHenonHeilesEscapeBasins.
  ///
  /// In en, this message translates to:
  /// **'Hénon–Heiles Escape Basins'**
  String get catalogTitleHenonHeilesEscapeBasins;

  /// Short name of the Threeply map in Explore and the viewer title.
  ///
  /// In en, this message translates to:
  /// **'Threeply Map'**
  String get catalogTitleThreeplyMap;

  /// No description provided for @catalogTitleHenonMap.
  ///
  /// In en, this message translates to:
  /// **'Hénon Map'**
  String get catalogTitleHenonMap;

  /// No description provided for @catalogTitleHermanRingToralBandFatou.
  ///
  /// In en, this message translates to:
  /// **'Herman Ring / Toral-Band Fatou'**
  String get catalogTitleHermanRingToralBandFatou;

  /// No description provided for @catalogTitleHermiteFractal.
  ///
  /// In en, this message translates to:
  /// **'Hermite Fractal'**
  String get catalogTitleHermiteFractal;

  /// No description provided for @catalogTitleHexaflake.
  ///
  /// In en, this message translates to:
  /// **'Hexaflake'**
  String get catalogTitleHexaflake;

  /// No description provided for @catalogTitleHiddenHyperchaoticAttractor.
  ///
  /// In en, this message translates to:
  /// **'Hidden Hyperchaotic Attractor'**
  String get catalogTitleHiddenHyperchaoticAttractor;

  /// No description provided for @catalogTitleHigherOrderRootBasinFamily.
  ///
  /// In en, this message translates to:
  /// **'Higher-Order Root Basin Family'**
  String get catalogTitleHigherOrderRootBasinFamily;

  /// No description provided for @catalogTitleHilbertCurve.
  ///
  /// In en, this message translates to:
  /// **'Hilbert Curve'**
  String get catalogTitleHilbertCurve;

  /// No description provided for @catalogTitleHitomezashiStitching.
  ///
  /// In en, this message translates to:
  /// **'Hitomezashi Stitching'**
  String get catalogTitleHitomezashiStitching;

  /// No description provided for @catalogTitleHodgepodgeMachine.
  ///
  /// In en, this message translates to:
  /// **'Hodgepodge Machine'**
  String get catalogTitleHodgepodgeMachine;

  /// No description provided for @catalogTitleHodgepodgeMachineSpiral.
  ///
  /// In en, this message translates to:
  /// **'Hodgepodge Machine (Spiral)'**
  String get catalogTitleHodgepodgeMachineSpiral;

  /// No description provided for @catalogTitleHofstadterButterfly.
  ///
  /// In en, this message translates to:
  /// **'Hofstadter Butterfly'**
  String get catalogTitleHofstadterButterfly;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Honey Life B38/S238'**
  String get catalogTitleHoneyLifeB38S238;

  /// No description provided for @catalogTitleHopalongAttractor.
  ///
  /// In en, this message translates to:
  /// **'Hopalong Attractor'**
  String get catalogTitleHopalongAttractor;

  /// No description provided for @catalogTitleHouseholderFractal.
  ///
  /// In en, this message translates to:
  /// **'Householder Fractal'**
  String get catalogTitleHouseholderFractal;

  /// No description provided for @catalogTitleHydrogenOrbital.
  ///
  /// In en, this message translates to:
  /// **'Hydrogen Orbital'**
  String get catalogTitleHydrogenOrbital;

  /// No description provided for @catalogTitleHyperbolicChaosGame.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic Chaos Game'**
  String get catalogTitleHyperbolicChaosGame;

  /// No description provided for @catalogTitleHyperbolicCosineMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic Cosine Mandelbrot'**
  String get catalogTitleHyperbolicCosineMandelbrot;

  /// No description provided for @catalogTitleHyperbolicJulia.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic Julia'**
  String get catalogTitleHyperbolicJulia;

  /// No description provided for @catalogTitleHyperbolicSineMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic Sine Mandelbrot'**
  String get catalogTitleHyperbolicSineMandelbrot;

  /// No description provided for @catalogTitleHyperbolicTangentMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic Tangent Mandelbrot'**
  String get catalogTitleHyperbolicTangentMandelbrot;

  /// No description provided for @catalogTitleHyperbolicTiling.
  ///
  /// In en, this message translates to:
  /// **'Hyperbolic Tiling'**
  String get catalogTitleHyperbolicTiling;

  /// No description provided for @catalogTitleHypercomplexNewtonQuaternionZ31.
  ///
  /// In en, this message translates to:
  /// **'Hypercomplex Newton (Quaternion z³ - 1)'**
  String get catalogTitleHypercomplexNewtonQuaternionZ31;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Iceballs B25678/S5678'**
  String get catalogTitleIceballsB25678S5678;

  /// No description provided for @catalogTitleIcosahedralKIFS.
  ///
  /// In en, this message translates to:
  /// **'Icosahedral KIFS'**
  String get catalogTitleIcosahedralKIFS;

  /// No description provided for @catalogTitleIcosidodecahedralKIFS.
  ///
  /// In en, this message translates to:
  /// **'Icosidodecahedral KIFS'**
  String get catalogTitleIcosidodecahedralKIFS;

  /// No description provided for @catalogTitleIkedaMap.
  ///
  /// In en, this message translates to:
  /// **'Ikeda Map'**
  String get catalogTitleIkedaMap;

  /// No description provided for @catalogTitleImplicitAffineFractalSurface.
  ///
  /// In en, this message translates to:
  /// **'Implicit Affine Fractal Surface'**
  String get catalogTitleImplicitAffineFractalSurface;

  /// No description provided for @catalogTitleInfinityJulia.
  ///
  /// In en, this message translates to:
  /// **'Infinity Julia'**
  String get catalogTitleInfinityJulia;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Inverse Life B0123478/S34678'**
  String get catalogTitleInverseLifeB0123478S34678;

  /// No description provided for @catalogTitleInverseMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Inverse Mandelbrot'**
  String get catalogTitleInverseMandelbrot;

  /// No description provided for @catalogTitleInverseQuadratic.
  ///
  /// In en, this message translates to:
  /// **'Inverse Quadratic'**
  String get catalogTitleInverseQuadratic;

  /// No description provided for @catalogTitleInversionFoldLattice.
  ///
  /// In en, this message translates to:
  /// **'Inversion Fold Lattice'**
  String get catalogTitleInversionFoldLattice;

  /// No description provided for @catalogTitleInversiveLimitSet3D.
  ///
  /// In en, this message translates to:
  /// **'Inversive Limit Set 3D'**
  String get catalogTitleInversiveLimitSet3D;

  /// No description provided for @catalogTitleInvertedMengerSponge.
  ///
  /// In en, this message translates to:
  /// **'Inverted Menger Sponge'**
  String get catalogTitleInvertedMengerSponge;

  /// No description provided for @catalogTitleJacobiSn.
  ///
  /// In en, this message translates to:
  /// **'Jacobi Sn'**
  String get catalogTitleJacobiSn;

  /// No description provided for @catalogTitleJacobiThetaFunctionField.
  ///
  /// In en, this message translates to:
  /// **'Jacobi Theta Function Field'**
  String get catalogTitleJacobiThetaFunctionField;

  /// No description provided for @catalogTitleJerusalemCube2DCrossSection.
  ///
  /// In en, this message translates to:
  /// **'Jerusalem Cube (2D Cross-Section)'**
  String get catalogTitleJerusalemCube2DCrossSection;

  /// No description provided for @catalogTitleJerusalemCube3D.
  ///
  /// In en, this message translates to:
  /// **'Jerusalem Cube 3D'**
  String get catalogTitleJerusalemCube3D;

  /// No description provided for @catalogTitleJuliaDEGlow.
  ///
  /// In en, this message translates to:
  /// **'Julia DE Glow'**
  String get catalogTitleJuliaDEGlow;

  /// No description provided for @catalogTitleJuliaLogPolarTessellation.
  ///
  /// In en, this message translates to:
  /// **'Julia Log-Polar Tessellation'**
  String get catalogTitleJuliaLogPolarTessellation;

  /// No description provided for @catalogTitleJumpingJackJulia.
  ///
  /// In en, this message translates to:
  /// **'Jumping Jack Julia'**
  String get catalogTitleJumpingJackJulia;

  /// No description provided for @catalogTitleKIFSMengerSponge.
  ///
  /// In en, this message translates to:
  /// **'KIFS Menger Sponge'**
  String get catalogTitleKIFSMengerSponge;

  /// No description provided for @catalogTitleKIFSSierpinskiTetrahedron.
  ///
  /// In en, this message translates to:
  /// **'KIFS Sierpinski Tetrahedron'**
  String get catalogTitleKIFSSierpinskiTetrahedron;

  /// No description provided for @catalogTitleKIFSSnowflake3D.
  ///
  /// In en, this message translates to:
  /// **'KIFS Snowflake 3D'**
  String get catalogTitleKIFSSnowflake3D;

  /// No description provided for @catalogTitleKaleidoscopeBasic.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Basic'**
  String get catalogTitleKaleidoscopeBasic;

  /// No description provided for @catalogTitleKaleidoscopeCrystal.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Crystal'**
  String get catalogTitleKaleidoscopeCrystal;

  /// No description provided for @catalogTitleKaleidoscopeFlower.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Flower'**
  String get catalogTitleKaleidoscopeFlower;

  /// No description provided for @catalogTitleKaleidoscopeFractal.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Fractal'**
  String get catalogTitleKaleidoscopeFractal;

  /// No description provided for @catalogTitleKaleidoscopeGeometric.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Geometric'**
  String get catalogTitleKaleidoscopeGeometric;

  /// No description provided for @catalogTitleKaleidoscopeJewel.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Jewel'**
  String get catalogTitleKaleidoscopeJewel;

  /// No description provided for @catalogTitleKaleidoscopeJulia.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Julia'**
  String get catalogTitleKaleidoscopeJulia;

  /// No description provided for @catalogTitleKaleidoscopeMandala.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Mandala'**
  String get catalogTitleKaleidoscopeMandala;

  /// No description provided for @catalogTitleKaleidoscopeNebula.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Nebula'**
  String get catalogTitleKaleidoscopeNebula;

  /// No description provided for @catalogTitleKaleidoscopeRays.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Rays'**
  String get catalogTitleKaleidoscopeRays;

  /// No description provided for @catalogTitleKaleidoscopeRing.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Ring'**
  String get catalogTitleKaleidoscopeRing;

  /// No description provided for @catalogTitleKaleidoscopeRosette.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Rosette'**
  String get catalogTitleKaleidoscopeRosette;

  /// No description provided for @catalogTitleKaleidoscopeSnowflake.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Snowflake'**
  String get catalogTitleKaleidoscopeSnowflake;

  /// No description provided for @catalogTitleKaleidoscopeSpiral.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Spiral'**
  String get catalogTitleKaleidoscopeSpiral;

  /// No description provided for @catalogTitleKaleidoscopeStar.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Star'**
  String get catalogTitleKaleidoscopeStar;

  /// No description provided for @catalogTitleKaleidoscopeWave.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope Wave'**
  String get catalogTitleKaleidoscopeWave;

  /// No description provided for @catalogTitleKaliMandala.
  ///
  /// In en, this message translates to:
  /// **'Kali Mandala'**
  String get catalogTitleKaliMandala;

  /// No description provided for @catalogTitleKickedHarperResonanceWeb.
  ///
  /// In en, this message translates to:
  /// **'Kicked Harper Resonance Web'**
  String get catalogTitleKickedHarperResonanceWeb;

  /// No description provided for @catalogTitleKickedRotator.
  ///
  /// In en, this message translates to:
  /// **'Kicked Rotator'**
  String get catalogTitleKickedRotator;

  /// No description provided for @catalogTitleKlausmeierVegetation.
  ///
  /// In en, this message translates to:
  /// **'Klausmeier Vegetation'**
  String get catalogTitleKlausmeierVegetation;

  /// No description provided for @catalogTitleKleinJInvariantModularField.
  ///
  /// In en, this message translates to:
  /// **'Klein j-Invariant Modular Field'**
  String get catalogTitleKleinJInvariantModularField;

  /// No description provided for @catalogTitleKleinianLimitSet.
  ///
  /// In en, this message translates to:
  /// **'Kleinian Limit Set'**
  String get catalogTitleKleinianLimitSet;

  /// No description provided for @catalogTitleKleinianSchottkyNecklace.
  ///
  /// In en, this message translates to:
  /// **'Kleinian / Schottky Necklace'**
  String get catalogTitleKleinianSchottkyNecklace;

  /// No description provided for @catalogTitleKochAntiSnowflake.
  ///
  /// In en, this message translates to:
  /// **'Koch Anti-Snowflake'**
  String get catalogTitleKochAntiSnowflake;

  /// No description provided for @catalogTitleKochSnowflake.
  ///
  /// In en, this message translates to:
  /// **'Koch Snowflake'**
  String get catalogTitleKochSnowflake;

  /// No description provided for @catalogTitleLSystemPlantsTrees.
  ///
  /// In en, this message translates to:
  /// **'L-System Plants / Trees'**
  String get catalogTitleLSystemPlantsTrees;

  /// No description provided for @catalogTitleLaceworkJulia.
  ///
  /// In en, this message translates to:
  /// **'Lacework Julia'**
  String get catalogTitleLaceworkJulia;

  /// No description provided for @catalogTitleLacunaryNaturalBoundary.
  ///
  /// In en, this message translates to:
  /// **'Lacunary Natural Boundary'**
  String get catalogTitleLacunaryNaturalBoundary;

  /// No description provided for @catalogTitleLaguerreFractal.
  ///
  /// In en, this message translates to:
  /// **'Laguerre Fractal'**
  String get catalogTitleLaguerreFractal;

  /// No description provided for @catalogTitleLambdaFractal.
  ///
  /// In en, this message translates to:
  /// **'Lambda Fractal'**
  String get catalogTitleLambdaFractal;

  /// No description provided for @catalogTitleLambdaWFractal.
  ///
  /// In en, this message translates to:
  /// **'Lambda W Fractal'**
  String get catalogTitleLambdaWFractal;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Land Rush B35/S234578'**
  String get catalogTitleLandRushB35S234578;

  /// No description provided for @catalogTitleLangtonSAnt.
  ///
  /// In en, this message translates to:
  /// **'Langton\'s Ant'**
  String get catalogTitleLangtonSAnt;

  /// No description provided for @catalogTitleLattesMapJuliaSet.
  ///
  /// In en, this message translates to:
  /// **'Lattès Map Julia Set'**
  String get catalogTitleLattesMapJuliaSet;

  /// No description provided for @catalogTitleLegendreFractal.
  ///
  /// In en, this message translates to:
  /// **'Legendre Fractal'**
  String get catalogTitleLegendreFractal;

  /// No description provided for @catalogTitleLevyCCurve.
  ///
  /// In en, this message translates to:
  /// **'Lévy C Curve'**
  String get catalogTitleLevyCCurve;

  /// No description provided for @catalogTitleLevyFlightBrownianPaths.
  ///
  /// In en, this message translates to:
  /// **'Lévy Flight / Brownian Paths'**
  String get catalogTitleLevyFlightBrownianPaths;

  /// No description provided for @catalogTitleLevyTapestry.
  ///
  /// In en, this message translates to:
  /// **'Lévy Tapestry'**
  String get catalogTitleLevyTapestry;

  /// No description provided for @catalogTitleLichtenbergGrowth.
  ///
  /// In en, this message translates to:
  /// **'Lichtenberg Growth'**
  String get catalogTitleLichtenbergGrowth;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B0123/S'**
  String get catalogTitleLifeLikeB0123S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B012/S'**
  String get catalogTitleLifeLikeB012S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B013/S'**
  String get catalogTitleLifeLikeB013S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B01/S'**
  String get catalogTitleLifeLikeB01S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B023/S'**
  String get catalogTitleLifeLikeB023S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B02/S'**
  String get catalogTitleLifeLikeB02S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B03/S'**
  String get catalogTitleLifeLikeB03S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B04/S'**
  String get catalogTitleLifeLikeB04S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B0/S'**
  String get catalogTitleLifeLikeB0S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B123/S'**
  String get catalogTitleLifeLikeB123S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B12/S'**
  String get catalogTitleLifeLikeB12S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B13/S'**
  String get catalogTitleLifeLikeB13S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B1/S'**
  String get catalogTitleLifeLikeB1S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B23/S'**
  String get catalogTitleLifeLikeB23S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B2/S'**
  String get catalogTitleLifeLikeB2S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B3/S'**
  String get catalogTitleLifeLikeB3S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B4/S'**
  String get catalogTitleLifeLikeB4S;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life-like B/S'**
  String get catalogTitleLifeLikeBS;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Life without Death B3/S012345678'**
  String get catalogTitleLifeWithoutDeathB3S012345678;

  /// No description provided for @catalogTitleLightningJulia.
  ///
  /// In en, this message translates to:
  /// **'Lightning Julia'**
  String get catalogTitleLightningJulia;

  /// No description provided for @catalogTitleLiuChaoticSystem.
  ///
  /// In en, this message translates to:
  /// **'Liu Chaotic System'**
  String get catalogTitleLiuChaoticSystem;

  /// No description provided for @catalogTitleLiuChenAttractor.
  ///
  /// In en, this message translates to:
  /// **'Liu-Chen Attractor'**
  String get catalogTitleLiuChenAttractor;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Live Free or Die B2/S0'**
  String get catalogTitleLiveFreeOrDieB2S0;

  /// No description provided for @catalogTitleLogSpiralFractal.
  ///
  /// In en, this message translates to:
  /// **'Log Spiral Fractal'**
  String get catalogTitleLogSpiralFractal;

  /// No description provided for @catalogTitleLogisticLyapunov.
  ///
  /// In en, this message translates to:
  /// **'Logistic Lyapunov'**
  String get catalogTitleLogisticLyapunov;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Long Life B345/S5'**
  String get catalogTitleLongLifeB345S5;

  /// No description provided for @catalogTitleLorenzAttractor2D.
  ///
  /// In en, this message translates to:
  /// **'Lorenz Attractor (2D)'**
  String get catalogTitleLorenzAttractor2D;

  /// No description provided for @catalogTitleLorenzSystem.
  ///
  /// In en, this message translates to:
  /// **'Lorenz System'**
  String get catalogTitleLorenzSystem;

  /// No description provided for @catalogTitleLoziClassic.
  ///
  /// In en, this message translates to:
  /// **'Lozi Classic'**
  String get catalogTitleLoziClassic;

  /// No description provided for @catalogTitleLoziCompact.
  ///
  /// In en, this message translates to:
  /// **'Lozi Compact'**
  String get catalogTitleLoziCompact;

  /// No description provided for @catalogTitleLoziEdge.
  ///
  /// In en, this message translates to:
  /// **'Lozi Edge'**
  String get catalogTitleLoziEdge;

  /// No description provided for @catalogTitleLoziMap.
  ///
  /// In en, this message translates to:
  /// **'Lozi Map'**
  String get catalogTitleLoziMap;

  /// No description provided for @catalogTitleLoziSaddle.
  ///
  /// In en, this message translates to:
  /// **'Lozi Saddle'**
  String get catalogTitleLoziSaddle;

  /// No description provided for @catalogTitleLoziStrange.
  ///
  /// In en, this message translates to:
  /// **'Lozi Strange'**
  String get catalogTitleLoziStrange;

  /// No description provided for @catalogTitleLoziWide.
  ///
  /// In en, this message translates to:
  /// **'Lozi Wide'**
  String get catalogTitleLoziWide;

  /// No description provided for @catalogTitleLuChenAttractor.
  ///
  /// In en, this message translates to:
  /// **'Lu-Chen Attractor'**
  String get catalogTitleLuChenAttractor;

  /// No description provided for @catalogTitleLuSystem.
  ///
  /// In en, this message translates to:
  /// **'Lü System'**
  String get catalogTitleLuSystem;

  /// No description provided for @catalogTitleLuminousFoldLattice.
  ///
  /// In en, this message translates to:
  /// **'Luminous Fold Lattice'**
  String get catalogTitleLuminousFoldLattice;

  /// No description provided for @catalogTitleLyapunovFractal.
  ///
  /// In en, this message translates to:
  /// **'Lyapunov Fractal'**
  String get catalogTitleLyapunovFractal;

  /// No description provided for @catalogTitleMagnetFractalTypeI.
  ///
  /// In en, this message translates to:
  /// **'Magnet Fractal (Type I)'**
  String get catalogTitleMagnetFractalTypeI;

  /// No description provided for @catalogTitleMagnetFractalTypeII.
  ///
  /// In en, this message translates to:
  /// **'Magnet Fractal (Type II)'**
  String get catalogTitleMagnetFractalTypeII;

  /// No description provided for @catalogTitleMagnetFractalTypeIII.
  ///
  /// In en, this message translates to:
  /// **'Magnet Fractal (Type III)'**
  String get catalogTitleMagnetFractalTypeIII;

  /// No description provided for @catalogTitleMagnetTypeI.
  ///
  /// In en, this message translates to:
  /// **'Magnet Type I'**
  String get catalogTitleMagnetTypeI;

  /// No description provided for @catalogTitleMagneticPendulum.
  ///
  /// In en, this message translates to:
  /// **'Magnetic Pendulum'**
  String get catalogTitleMagneticPendulum;

  /// No description provided for @catalogTitleManAirFire.
  ///
  /// In en, this message translates to:
  /// **'Man-Air-Fire'**
  String get catalogTitleManAirFire;

  /// No description provided for @catalogTitleMandelJuliaDual.
  ///
  /// In en, this message translates to:
  /// **'Mandel Julia Dual'**
  String get catalogTitleMandelJuliaDual;

  /// No description provided for @catalogTitleMandelStepEscape.
  ///
  /// In en, this message translates to:
  /// **'Mandel Step Escape'**
  String get catalogTitleMandelStepEscape;

  /// No description provided for @catalogTitleMandelbarCubicTricorn3.
  ///
  /// In en, this message translates to:
  /// **'Mandelbar Cubic (Tricorn ³)'**
  String get catalogTitleMandelbarCubicTricorn3;

  /// No description provided for @catalogTitleMandelboxShapeInversion.
  ///
  /// In en, this message translates to:
  /// **'Mandelbox Shape Inversion'**
  String get catalogTitleMandelboxShapeInversion;

  /// No description provided for @catalogTitleMandelbrotCurvatureAvg.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Curvature Avg'**
  String get catalogTitleMandelbrotCurvatureAvg;

  /// No description provided for @catalogTitleMandelbrotDEGlow.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot DE Glow'**
  String get catalogTitleMandelbrotDEGlow;

  /// No description provided for @catalogTitleMandelbrotHardgrad.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Hardgrad'**
  String get catalogTitleMandelbrotHardgrad;

  /// No description provided for @catalogTitleMandelbrotLogPolarTessellation.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Log-Polar Tessellation'**
  String get catalogTitleMandelbrotLogPolarTessellation;

  /// No description provided for @catalogTitleMandelbrotMix152.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix 1.5+2'**
  String get catalogTitleMandelbrotMix152;

  /// No description provided for @catalogTitleMandelbrotMix22.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix 2-2'**
  String get catalogTitleMandelbrotMix22;

  /// No description provided for @catalogTitleMandelbrotMix225.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix 2+2.5'**
  String get catalogTitleMandelbrotMix225;

  /// No description provided for @catalogTitleMandelbrotMix23.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix 2+3'**
  String get catalogTitleMandelbrotMix23;

  /// No description provided for @catalogTitleMandelbrotMix24.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix 2+4'**
  String get catalogTitleMandelbrotMix24;

  /// No description provided for @catalogTitleMandelbrotMix3234.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix3 2+3+4'**
  String get catalogTitleMandelbrotMix3234;

  /// No description provided for @catalogTitleMandelbrotMix3246.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix3 2+4+6'**
  String get catalogTitleMandelbrotMix3246;

  /// No description provided for @catalogTitleMandelbrotMix3357.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix3 3+5+7'**
  String get catalogTitleMandelbrotMix3357;

  /// No description provided for @catalogTitleMandelbrotMix34.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix 3+4'**
  String get catalogTitleMandelbrotMix34;

  /// No description provided for @catalogTitleMandelbrotMix3Balanced.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix3 Balanced'**
  String get catalogTitleMandelbrotMix3Balanced;

  /// No description provided for @catalogTitleMandelbrotMix3Fractional.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix3 Fractional'**
  String get catalogTitleMandelbrotMix3Fractional;

  /// No description provided for @catalogTitleMandelbrotMix3InverseTail.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix3 Inverse Tail'**
  String get catalogTitleMandelbrotMix3InverseTail;

  /// No description provided for @catalogTitleMandelbrotMixJulia23.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix Julia 2+3'**
  String get catalogTitleMandelbrotMixJulia23;

  /// No description provided for @catalogTitleMandelbrotMixJuliaDendrite.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Mix Julia Dendrite'**
  String get catalogTitleMandelbrotMixJuliaDendrite;

  /// No description provided for @catalogTitleMandelbrotOrbitTrap.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Orbit Trap'**
  String get catalogTitleMandelbrotOrbitTrap;

  /// No description provided for @catalogTitleMandelbrotPercolationCarpet.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Percolation Carpet'**
  String get catalogTitleMandelbrotPercolationCarpet;

  /// No description provided for @catalogTitleMandelbrotSimple.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Simple'**
  String get catalogTitleMandelbrotSimple;

  /// No description provided for @catalogTitleMandelbrotStripeAverage.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Stripe Average'**
  String get catalogTitleMandelbrotStripeAverage;

  /// No description provided for @catalogTitleMandelbrotTex.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot Tex'**
  String get catalogTitleMandelbrotTex;

  /// No description provided for @catalogTitleMandelpinskiNecklaces.
  ///
  /// In en, this message translates to:
  /// **'Mandelpinski Necklaces'**
  String get catalogTitleMandelpinskiNecklaces;

  /// No description provided for @catalogTitleManowarFractal.
  ///
  /// In en, this message translates to:
  /// **'Manowar Fractal'**
  String get catalogTitleManowarFractal;

  /// No description provided for @catalogTitleMartinHopalongClassic.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong (Classic)'**
  String get catalogTitleMartinHopalongClassic;

  /// No description provided for @catalogTitleMartinHopalongCloud.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Cloud'**
  String get catalogTitleMartinHopalongCloud;

  /// No description provided for @catalogTitleMartinHopalongCrystal.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Crystal'**
  String get catalogTitleMartinHopalongCrystal;

  /// No description provided for @catalogTitleMartinHopalongDiamond.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Diamond'**
  String get catalogTitleMartinHopalongDiamond;

  /// No description provided for @catalogTitleMartinHopalongGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Galaxy'**
  String get catalogTitleMartinHopalongGalaxy;

  /// No description provided for @catalogTitleMartinHopalongMosaic.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Mosaic'**
  String get catalogTitleMartinHopalongMosaic;

  /// No description provided for @catalogTitleMartinHopalongRosette.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Rosette'**
  String get catalogTitleMartinHopalongRosette;

  /// No description provided for @catalogTitleMartinHopalongSpider.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Spider'**
  String get catalogTitleMartinHopalongSpider;

  /// No description provided for @catalogTitleMartinHopalongSpiral.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Spiral'**
  String get catalogTitleMartinHopalongSpiral;

  /// No description provided for @catalogTitleMartinHopalongStorm.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Storm'**
  String get catalogTitleMartinHopalongStorm;

  /// No description provided for @catalogTitleMartinHopalongTight.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Tight'**
  String get catalogTitleMartinHopalongTight;

  /// No description provided for @catalogTitleMartinHopalongVortex.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Vortex'**
  String get catalogTitleMartinHopalongVortex;

  /// No description provided for @catalogTitleMartinHopalongWide.
  ///
  /// In en, this message translates to:
  /// **'Martin Hopalong Wide'**
  String get catalogTitleMartinHopalongWide;

  /// No description provided for @catalogTitleMatrixLogisticSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Matrix Logistic Spectrum'**
  String get catalogTitleMatrixLogisticSpectrum;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Maze B3/S12345'**
  String get catalogTitleMazeB3S12345;

  /// No description provided for @catalogTitleMazeCA.
  ///
  /// In en, this message translates to:
  /// **'Maze CA'**
  String get catalogTitleMazeCA;

  /// No description provided for @catalogTitleMazeJulia.
  ///
  /// In en, this message translates to:
  /// **'Maze Julia'**
  String get catalogTitleMazeJulia;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Maze with Mice B37/S12345'**
  String get catalogTitleMazeWithMiceB37S12345;

  /// No description provided for @catalogTitleMcMullenMap.
  ///
  /// In en, this message translates to:
  /// **'McMullen Map'**
  String get catalogTitleMcMullenMap;

  /// No description provided for @catalogTitleMcWorterSPentigree.
  ///
  /// In en, this message translates to:
  /// **'McWorter\'s Pentigree'**
  String get catalogTitleMcWorterSPentigree;

  /// No description provided for @catalogTitleMedusaJulia.
  ///
  /// In en, this message translates to:
  /// **'Medusa Julia'**
  String get catalogTitleMedusaJulia;

  /// No description provided for @catalogTitleMengerCross3D.
  ///
  /// In en, this message translates to:
  /// **'Menger Cross 3D'**
  String get catalogTitleMengerCross3D;

  /// No description provided for @catalogTitleMengerGeode.
  ///
  /// In en, this message translates to:
  /// **'Menger Geode'**
  String get catalogTitleMengerGeode;

  /// No description provided for @catalogTitleMengerSponge2DCrossSection.
  ///
  /// In en, this message translates to:
  /// **'Menger Sponge (2D Cross-Section)'**
  String get catalogTitleMengerSponge2DCrossSection;

  /// No description provided for @catalogTitleMengerSponge3DSlice.
  ///
  /// In en, this message translates to:
  /// **'Menger Sponge (3D Slice)'**
  String get catalogTitleMengerSponge3DSlice;

  /// No description provided for @catalogTitleMeromorphicSineJuliaZsinZ.
  ///
  /// In en, this message translates to:
  /// **'Meromorphic Sine Julia (z·sin z)'**
  String get catalogTitleMeromorphicSineJuliaZsinZ;

  /// No description provided for @catalogTitleMimuraMurrayPredatorPrey.
  ///
  /// In en, this message translates to:
  /// **'Mimura-Murray Predator-Prey'**
  String get catalogTitleMimuraMurrayPredatorPrey;

  /// No description provided for @catalogTitleMinkowskiQuestionMarkSternBrocot.
  ///
  /// In en, this message translates to:
  /// **'Minkowski Question-Mark / Stern-Brocot'**
  String get catalogTitleMinkowskiQuestionMarkSternBrocot;

  /// No description provided for @catalogTitleMixDegenerateMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Mix Degenerate (Mandelbrot)'**
  String get catalogTitleMixDegenerateMandelbrot;

  /// No description provided for @catalogTitleMobiusEchoNest.
  ///
  /// In en, this message translates to:
  /// **'Möbius Echo Nest'**
  String get catalogTitleMobiusEchoNest;

  /// No description provided for @catalogTitleMobiusRotationAngle07.
  ///
  /// In en, this message translates to:
  /// **'Möbius rotation angle 0.7'**
  String get catalogTitleMobiusRotationAngle07;

  /// No description provided for @catalogTitleMobiusTransformationJulia.
  ///
  /// In en, this message translates to:
  /// **'Möbius Transformation Julia'**
  String get catalogTitleMobiusTransformationJulia;

  /// No description provided for @catalogTitleModularTimesTable.
  ///
  /// In en, this message translates to:
  /// **'Modular Times Table'**
  String get catalogTitleModularTimesTable;

  /// No description provided for @catalogTitleMondrianSubdivision.
  ///
  /// In en, this message translates to:
  /// **'Mondrian Subdivision'**
  String get catalogTitleMondrianSubdivision;

  /// No description provided for @catalogTitleMooreCurve.
  ///
  /// In en, this message translates to:
  /// **'Moore Curve'**
  String get catalogTitleMooreCurve;

  /// No description provided for @catalogTitleMooreSpiegelAttractor.
  ///
  /// In en, this message translates to:
  /// **'Moore-Spiegel Attractor'**
  String get catalogTitleMooreSpiegelAttractor;

  /// No description provided for @catalogTitleMoselySnowflake.
  ///
  /// In en, this message translates to:
  /// **'Mosely Snowflake'**
  String get catalogTitleMoselySnowflake;

  /// No description provided for @catalogTitleMoselySnowflakeHeavier.
  ///
  /// In en, this message translates to:
  /// **'Mosely Snowflake (Heavier)'**
  String get catalogTitleMoselySnowflakeHeavier;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Move B368/S245'**
  String get catalogTitleMoveB368S245;

  /// No description provided for @catalogTitleMultifractalPlasmaCascade.
  ///
  /// In en, this message translates to:
  /// **'Multifractal Plasma Cascade'**
  String get catalogTitleMultifractalPlasmaCascade;

  /// No description provided for @catalogTitleMultiminSlice00.
  ///
  /// In en, this message translates to:
  /// **'Multimin Slice 0/0'**
  String get catalogTitleMultiminSlice00;

  /// No description provided for @catalogTitleMultiminSlice3060.
  ///
  /// In en, this message translates to:
  /// **'Multimin Slice 30/60'**
  String get catalogTitleMultiminSlice3060;

  /// No description provided for @catalogTitleMultiminSlice4545.
  ///
  /// In en, this message translates to:
  /// **'Multimin Slice 45/45'**
  String get catalogTitleMultiminSlice4545;

  /// No description provided for @catalogTitleMultiminSlice9045.
  ///
  /// In en, this message translates to:
  /// **'Multimin Slice 90/45'**
  String get catalogTitleMultiminSlice9045;

  /// No description provided for @catalogTitleMultirotCubicCut.
  ///
  /// In en, this message translates to:
  /// **'Multirot Cubic Cut'**
  String get catalogTitleMultirotCubicCut;

  /// No description provided for @catalogTitleMultirotSixPlaneCut.
  ///
  /// In en, this message translates to:
  /// **'Multirot Six-Plane Cut'**
  String get catalogTitleMultirotSixPlaneCut;

  /// No description provided for @catalogTitleNearBoundaryJulia.
  ///
  /// In en, this message translates to:
  /// **'Near-Boundary Julia'**
  String get catalogTitleNearBoundaryJulia;

  /// No description provided for @catalogTitleNearElephantJulia.
  ///
  /// In en, this message translates to:
  /// **'Near-Elephant Julia'**
  String get catalogTitleNearElephantJulia;

  /// No description provided for @catalogTitleNebulabrotApprox.
  ///
  /// In en, this message translates to:
  /// **'Nebulabrot (Approx)'**
  String get catalogTitleNebulabrotApprox;

  /// No description provided for @catalogTitleNewtonCosineEscape.
  ///
  /// In en, this message translates to:
  /// **'Newton cosine escape'**
  String get catalogTitleNewtonCosineEscape;

  /// No description provided for @catalogTitleNewtonFlowStreamlines.
  ///
  /// In en, this message translates to:
  /// **'Newton-Flow Streamlines'**
  String get catalogTitleNewtonFlowStreamlines;

  /// No description provided for @catalogTitleNewtonFractalZ31.
  ///
  /// In en, this message translates to:
  /// **'Newton Fractal (z³ - 1)'**
  String get catalogTitleNewtonFractalZ31;

  /// No description provided for @catalogTitleNewtonFractalZ41.
  ///
  /// In en, this message translates to:
  /// **'Newton Fractal (z⁴ - 1)'**
  String get catalogTitleNewtonFractalZ41;

  /// No description provided for @catalogTitleNewtonLeipnikAttractor.
  ///
  /// In en, this message translates to:
  /// **'Newton-Leipnik Attractor'**
  String get catalogTitleNewtonLeipnikAttractor;

  /// No description provided for @catalogTitleNewtonParameterPlane.
  ///
  /// In en, this message translates to:
  /// **'Newton Parameter Plane'**
  String get catalogTitleNewtonParameterPlane;

  /// No description provided for @catalogTitleNorthernLightJulia.
  ///
  /// In en, this message translates to:
  /// **'Northern Light Julia'**
  String get catalogTitleNorthernLightJulia;

  /// No description provided for @catalogTitleNoseHooverAttractor.
  ///
  /// In en, this message translates to:
  /// **'Nosé-Hoover Attractor'**
  String get catalogTitleNoseHooverAttractor;

  /// No description provided for @catalogTitleNovaCubic.
  ///
  /// In en, this message translates to:
  /// **'Nova Cubic'**
  String get catalogTitleNovaCubic;

  /// No description provided for @catalogTitleNovaCubicJulia.
  ///
  /// In en, this message translates to:
  /// **'Nova Cubic Julia'**
  String get catalogTitleNovaCubicJulia;

  /// No description provided for @catalogTitleNovaDegree5.
  ///
  /// In en, this message translates to:
  /// **'Nova Degree5'**
  String get catalogTitleNovaDegree5;

  /// No description provided for @catalogTitleNovaDegree5Julia.
  ///
  /// In en, this message translates to:
  /// **'Nova Degree5 Julia'**
  String get catalogTitleNovaDegree5Julia;

  /// No description provided for @catalogTitleOctahedralCrystalBloom.
  ///
  /// In en, this message translates to:
  /// **'Octahedral Crystal Bloom'**
  String get catalogTitleOctahedralCrystalBloom;

  /// No description provided for @catalogTitleOctahedronFlake.
  ///
  /// In en, this message translates to:
  /// **'Octahedron Flake'**
  String get catalogTitleOctahedronFlake;

  /// No description provided for @catalogTitleOrbitTrap3CuspHypocycloid.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: 3-Cusp Hypocycloid'**
  String get catalogTitleOrbitTrap3CuspHypocycloid;

  /// No description provided for @catalogTitleOrbitTrap5PointStar.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: 5-Point Star'**
  String get catalogTitleOrbitTrap5PointStar;

  /// No description provided for @catalogTitleOrbitTrapAstroid.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Astroid'**
  String get catalogTitleOrbitTrapAstroid;

  /// No description provided for @catalogTitleOrbitTrapCardioid.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Cardioid'**
  String get catalogTitleOrbitTrapCardioid;

  /// No description provided for @catalogTitleOrbitTrapCirclePickoverStalks.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Circle Pickover Stalks'**
  String get catalogTitleOrbitTrapCirclePickoverStalks;

  /// No description provided for @catalogTitleOrbitTrapCompositeMultiShape.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Composite Multi-Shape'**
  String get catalogTitleOrbitTrapCompositeMultiShape;

  /// No description provided for @catalogTitleOrbitTrapConcentricRings.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Concentric Rings'**
  String get catalogTitleOrbitTrapConcentricRings;

  /// No description provided for @catalogTitleOrbitTrapCross.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap Cross'**
  String get catalogTitleOrbitTrapCross;

  /// No description provided for @catalogTitleOrbitTrapEpicycloid.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Epicycloid'**
  String get catalogTitleOrbitTrapEpicycloid;

  /// No description provided for @catalogTitleOrbitTrapFieldLines.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Field Lines'**
  String get catalogTitleOrbitTrapFieldLines;

  /// No description provided for @catalogTitleOrbitTrapHeartCurve.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Heart Curve'**
  String get catalogTitleOrbitTrapHeartCurve;

  /// No description provided for @catalogTitleOrbitTrapHexagonalLattice.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Hexagonal Lattice'**
  String get catalogTitleOrbitTrapHexagonalLattice;

  /// No description provided for @catalogTitleOrbitTrapImaginaryAxisLine.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Imaginary Axis Line'**
  String get catalogTitleOrbitTrapImaginaryAxisLine;

  /// No description provided for @catalogTitleOrbitTrapLemniscate.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Lemniscate'**
  String get catalogTitleOrbitTrapLemniscate;

  /// No description provided for @catalogTitleOrbitTrapLimacon.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Limaçon'**
  String get catalogTitleOrbitTrapLimacon;

  /// No description provided for @catalogTitleOrbitTrapPoint.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap Point'**
  String get catalogTitleOrbitTrapPoint;

  /// No description provided for @catalogTitleOrbitTrapPointCustom.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Point Custom'**
  String get catalogTitleOrbitTrapPointCustom;

  /// No description provided for @catalogTitleOrbitTrapPointOrigin.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Point Origin'**
  String get catalogTitleOrbitTrapPointOrigin;

  /// No description provided for @catalogTitleOrbitTrapRealAxisLine.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Real Axis Line'**
  String get catalogTitleOrbitTrapRealAxisLine;

  /// No description provided for @catalogTitleOrbitTrapRing.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap Ring'**
  String get catalogTitleOrbitTrapRing;

  /// No description provided for @catalogTitleOrbitTrapRoseCurve.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Rose Curve'**
  String get catalogTitleOrbitTrapRoseCurve;

  /// No description provided for @catalogTitleOrbitTrapSpiral.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Spiral'**
  String get catalogTitleOrbitTrapSpiral;

  /// No description provided for @catalogTitleOrbitTrapSquare.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Square'**
  String get catalogTitleOrbitTrapSquare;

  /// No description provided for @catalogTitleOrbitTrapSquareLattice.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Square Lattice'**
  String get catalogTitleOrbitTrapSquareLattice;

  /// No description provided for @catalogTitleOrbitTrapTextA.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Text A'**
  String get catalogTitleOrbitTrapTextA;

  /// No description provided for @catalogTitleOrbitTrapTextM.
  ///
  /// In en, this message translates to:
  /// **'Orbit Trap: Text M'**
  String get catalogTitleOrbitTrapTextM;

  /// No description provided for @catalogTitleOstrowskiSquaredOrder16.
  ///
  /// In en, this message translates to:
  /// **'Ostrowski Squared (Order 16)'**
  String get catalogTitleOstrowskiSquaredOrder16;

  /// No description provided for @catalogTitlePAdicMandelbrotAnnuli.
  ///
  /// In en, this message translates to:
  /// **'p-adic Mandelbrot Annuli'**
  String get catalogTitlePAdicMandelbrotAnnuli;

  /// No description provided for @catalogTitlePaperfoldingCurveAtlas.
  ///
  /// In en, this message translates to:
  /// **'Paperfolding Curve Atlas'**
  String get catalogTitlePaperfoldingCurveAtlas;

  /// No description provided for @catalogTitlePappusChain.
  ///
  /// In en, this message translates to:
  /// **'Pappus Chain'**
  String get catalogTitlePappusChain;

  /// No description provided for @catalogTitleParabolicPetalLeauFatouJulia.
  ///
  /// In en, this message translates to:
  /// **'Parabolic Petal (Leau-Fatou) Julia'**
  String get catalogTitleParabolicPetalLeauFatouJulia;

  /// No description provided for @catalogTitlePascalUlamNumberFractals.
  ///
  /// In en, this message translates to:
  /// **'Pascal / Ulam Number Fractals'**
  String get catalogTitlePascalUlamNumberFractals;

  /// No description provided for @catalogTitlePeanoCurve.
  ///
  /// In en, this message translates to:
  /// **'Peano Curve'**
  String get catalogTitlePeanoCurve;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Pedestrian Life B38/S23'**
  String get catalogTitlePedestrianLifeB38S23;

  /// No description provided for @catalogTitlePenroseTilingP3.
  ///
  /// In en, this message translates to:
  /// **'Penrose Tiling (P3)'**
  String get catalogTitlePenroseTilingP3;

  /// No description provided for @catalogTitlePentaflake.
  ///
  /// In en, this message translates to:
  /// **'Pentaflake'**
  String get catalogTitlePentaflake;

  /// No description provided for @catalogTitlePercolationCluster.
  ///
  /// In en, this message translates to:
  /// **'Percolation Cluster'**
  String get catalogTitlePercolationCluster;

  /// No description provided for @catalogTitlePeriod3Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-3 Julia'**
  String get catalogTitlePeriod3Julia;

  /// No description provided for @catalogTitlePeriod4Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-4 Julia'**
  String get catalogTitlePeriod4Julia;

  /// No description provided for @catalogTitlePeriod5Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-5 Julia'**
  String get catalogTitlePeriod5Julia;

  /// No description provided for @catalogTitlePeriod6Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-6 Julia'**
  String get catalogTitlePeriod6Julia;

  /// No description provided for @catalogTitlePeriod7Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-7 Julia'**
  String get catalogTitlePeriod7Julia;

  /// No description provided for @catalogTitlePeriod8Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-8 Julia'**
  String get catalogTitlePeriod8Julia;

  /// No description provided for @catalogTitlePeriod9Julia.
  ///
  /// In en, this message translates to:
  /// **'Period-9 Julia'**
  String get catalogTitlePeriod9Julia;

  /// No description provided for @catalogTitlePerpBSCubicJulia.
  ///
  /// In en, this message translates to:
  /// **'Perp. BS Cubic Julia'**
  String get catalogTitlePerpBSCubicJulia;

  /// No description provided for @catalogTitlePerpendicularBS4.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular BS⁴'**
  String get catalogTitlePerpendicularBS4;

  /// No description provided for @catalogTitlePerpendicularBS5.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular BS⁵'**
  String get catalogTitlePerpendicularBS5;

  /// No description provided for @catalogTitlePerpendicularBSCubic.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular BS Cubic'**
  String get catalogTitlePerpendicularBSCubic;

  /// No description provided for @catalogTitlePerpendicularBSJulia.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular BS Julia'**
  String get catalogTitlePerpendicularBSJulia;

  /// No description provided for @catalogTitlePerpendicularBuffalo.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Buffalo'**
  String get catalogTitlePerpendicularBuffalo;

  /// No description provided for @catalogTitlePerpendicularBurningShip.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Burning Ship'**
  String get catalogTitlePerpendicularBurningShip;

  /// No description provided for @catalogTitlePerpendicularCeltic.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Celtic'**
  String get catalogTitlePerpendicularCeltic;

  /// No description provided for @catalogTitlePerpendicularCelticCubic.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Celtic Cubic'**
  String get catalogTitlePerpendicularCelticCubic;

  /// No description provided for @catalogTitlePerpendicularJulia.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Julia'**
  String get catalogTitlePerpendicularJulia;

  /// No description provided for @catalogTitlePerpendicularMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Mandelbrot'**
  String get catalogTitlePerpendicularMandelbrot;

  /// No description provided for @catalogTitlePerpendicularShipJulia.
  ///
  /// In en, this message translates to:
  /// **'Perpendicular Ship Julia'**
  String get catalogTitlePerpendicularShipJulia;

  /// No description provided for @catalogTitlePeterDeJongAttractor.
  ///
  /// In en, this message translates to:
  /// **'Peter de Jong Attractor'**
  String get catalogTitlePeterDeJongAttractor;

  /// No description provided for @catalogTitlePhasePortrait.
  ///
  /// In en, this message translates to:
  /// **'Phase Portrait'**
  String get catalogTitlePhasePortrait;

  /// No description provided for @catalogTitlePhoenixD2.
  ///
  /// In en, this message translates to:
  /// **'Phoenix d=2'**
  String get catalogTitlePhoenixD2;

  /// No description provided for @catalogTitlePhoenixD3.
  ///
  /// In en, this message translates to:
  /// **'Phoenix d=3'**
  String get catalogTitlePhoenixD3;

  /// No description provided for @catalogTitlePhoenixD4.
  ///
  /// In en, this message translates to:
  /// **'Phoenix d=4'**
  String get catalogTitlePhoenixD4;

  /// No description provided for @catalogTitlePhoenixJulia.
  ///
  /// In en, this message translates to:
  /// **'Phoenix Julia'**
  String get catalogTitlePhoenixJulia;

  /// No description provided for @catalogTitlePickoverBiomorph.
  ///
  /// In en, this message translates to:
  /// **'Pickover Biomorph'**
  String get catalogTitlePickoverBiomorph;

  /// No description provided for @catalogTitlePinwheelTiling.
  ///
  /// In en, this message translates to:
  /// **'Pinwheel Tiling'**
  String get catalogTitlePinwheelTiling;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Plow World B378/S012345678'**
  String get catalogTitlePlowWorldB378S012345678;

  /// No description provided for @catalogTitlePoincareDiskTiling.
  ///
  /// In en, this message translates to:
  /// **'Poincaré Disk Tiling'**
  String get catalogTitlePoincareDiskTiling;

  /// No description provided for @catalogTitlePolaSierpinskiHybrid.
  ///
  /// In en, this message translates to:
  /// **'Pola-Sierpinski Hybrid'**
  String get catalogTitlePolaSierpinskiHybrid;

  /// No description provided for @catalogTitlePolarCowlick.
  ///
  /// In en, this message translates to:
  /// **'Polar Cowlick'**
  String get catalogTitlePolarCowlick;

  /// No description provided for @catalogTitlePolygonWhirlPentagon.
  ///
  /// In en, this message translates to:
  /// **'Polygon Whirl (Pentagon)'**
  String get catalogTitlePolygonWhirlPentagon;

  /// No description provided for @catalogTitlePolygonWhirlSquare.
  ///
  /// In en, this message translates to:
  /// **'Polygon Whirl (Square)'**
  String get catalogTitlePolygonWhirlSquare;

  /// No description provided for @catalogTitlePolylogarithmJuliaField.
  ///
  /// In en, this message translates to:
  /// **'Polylogarithm Julia Field'**
  String get catalogTitlePolylogarithmJuliaField;

  /// No description provided for @catalogTitlePopcornFractal.
  ///
  /// In en, this message translates to:
  /// **'Popcorn Fractal'**
  String get catalogTitlePopcornFractal;

  /// No description provided for @catalogTitlePowerSumFractal.
  ///
  /// In en, this message translates to:
  /// **'Power Sum Fractal'**
  String get catalogTitlePowerSumFractal;

  /// No description provided for @catalogTitlePrison.
  ///
  /// In en, this message translates to:
  /// **'Prison'**
  String get catalogTitlePrison;

  /// No description provided for @catalogTitleProuhetTernaryQuilt.
  ///
  /// In en, this message translates to:
  /// **'Prouhet Ternary Quilt'**
  String get catalogTitleProuhetTernaryQuilt;

  /// No description provided for @catalogTitlePseudoKleinian.
  ///
  /// In en, this message translates to:
  /// **'Pseudo-Kleinian'**
  String get catalogTitlePseudoKleinian;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Pseudo Life B357/S238'**
  String get catalogTitlePseudoLifeB357S238;

  /// No description provided for @catalogTitlePuzzleBall.
  ///
  /// In en, this message translates to:
  /// **'Puzzle Ball'**
  String get catalogTitlePuzzleBall;

  /// No description provided for @catalogTitlePythagorasCubeTree.
  ///
  /// In en, this message translates to:
  /// **'Pythagoras Cube Tree'**
  String get catalogTitlePythagorasCubeTree;

  /// No description provided for @catalogTitlePythagoreanTree.
  ///
  /// In en, this message translates to:
  /// **'Pythagorean Tree'**
  String get catalogTitlePythagoreanTree;

  /// No description provided for @catalogTitleQExponentialJuliaField.
  ///
  /// In en, this message translates to:
  /// **'q-Exponential Julia Field'**
  String get catalogTitleQExponentialJuliaField;

  /// No description provided for @catalogTitleQiChaoticSystem.
  ///
  /// In en, this message translates to:
  /// **'Qi Chaotic System'**
  String get catalogTitleQiChaoticSystem;

  /// No description provided for @catalogTitleQiChenAttractor.
  ///
  /// In en, this message translates to:
  /// **'Qi-Chen Attractor'**
  String get catalogTitleQiChenAttractor;

  /// No description provided for @catalogTitleQuadraticKochIsland.
  ///
  /// In en, this message translates to:
  /// **'Quadratic Koch Island'**
  String get catalogTitleQuadraticKochIsland;

  /// No description provided for @catalogTitleQuasicrystalInterference.
  ///
  /// In en, this message translates to:
  /// **'Quasicrystal Interference'**
  String get catalogTitleQuasicrystalInterference;

  /// No description provided for @catalogTitleQuaternionJulia2DSlice.
  ///
  /// In en, this message translates to:
  /// **'Quaternion Julia (2D Slice)'**
  String get catalogTitleQuaternionJulia2DSlice;

  /// No description provided for @catalogTitleQuaternionJulia3D.
  ///
  /// In en, this message translates to:
  /// **'Quaternion Julia 3D'**
  String get catalogTitleQuaternionJulia3D;

  /// No description provided for @catalogTitleQuaternionMandelbrot3D.
  ///
  /// In en, this message translates to:
  /// **'Quaternion Mandelbrot 3D'**
  String get catalogTitleQuaternionMandelbrot3D;

  /// No description provided for @catalogTitleRabinovichFabrikantAttractor.
  ///
  /// In en, this message translates to:
  /// **'Rabinovich-Fabrikant Attractor'**
  String get catalogTitleRabinovichFabrikantAttractor;

  /// No description provided for @catalogTitleRadialCubicMap.
  ///
  /// In en, this message translates to:
  /// **'Radial Cubic Map'**
  String get catalogTitleRadialCubicMap;

  /// No description provided for @catalogTitleRationalMapFractal.
  ///
  /// In en, this message translates to:
  /// **'Rational Map Fractal'**
  String get catalogTitleRationalMapFractal;

  /// No description provided for @catalogTitleRationalMapZ3C.
  ///
  /// In en, this message translates to:
  /// **'Rational map z^-3 + c'**
  String get catalogTitleRationalMapZ3C;

  /// No description provided for @catalogTitleRationalMapZ4C.
  ///
  /// In en, this message translates to:
  /// **'Rational map z^-4 + c'**
  String get catalogTitleRationalMapZ4C;

  /// No description provided for @catalogTitleRationalMapZ5C.
  ///
  /// In en, this message translates to:
  /// **'Rational map z^-5 + c'**
  String get catalogTitleRationalMapZ5C;

  /// No description provided for @catalogTitleRationalPhyllotaxisSpokes.
  ///
  /// In en, this message translates to:
  /// **'Rational Phyllotaxis Spokes'**
  String get catalogTitleRationalPhyllotaxisSpokes;

  /// No description provided for @catalogTitleRauzyFractal.
  ///
  /// In en, this message translates to:
  /// **'Rauzy Fractal'**
  String get catalogTitleRauzyFractal;

  /// No description provided for @catalogTitleRayleighBenardAttractor.
  ///
  /// In en, this message translates to:
  /// **'Rayleigh-Bénard Attractor'**
  String get catalogTitleRayleighBenardAttractor;

  /// No description provided for @catalogTitleRecursiveAqueduct.
  ///
  /// In en, this message translates to:
  /// **'Recursive Aqueduct'**
  String get catalogTitleRecursiveAqueduct;

  /// No description provided for @catalogTitleRecursiveArcanaFrames.
  ///
  /// In en, this message translates to:
  /// **'Recursive Arcana Frames'**
  String get catalogTitleRecursiveArcanaFrames;

  /// No description provided for @catalogTitleRecursiveCubeFrame.
  ///
  /// In en, this message translates to:
  /// **'Recursive Cube Frame'**
  String get catalogTitleRecursiveCubeFrame;

  /// No description provided for @catalogTitleRecursiveOctagramField.
  ///
  /// In en, this message translates to:
  /// **'Recursive Octagram Field'**
  String get catalogTitleRecursiveOctagramField;

  /// No description provided for @catalogTitleRecursivePagoda.
  ///
  /// In en, this message translates to:
  /// **'Recursive Pagoda'**
  String get catalogTitleRecursivePagoda;

  /// No description provided for @catalogTitleRecursiveRingCircles.
  ///
  /// In en, this message translates to:
  /// **'Recursive Ring Circles'**
  String get catalogTitleRecursiveRingCircles;

  /// No description provided for @catalogTitleRecursiveStarRosette.
  ///
  /// In en, this message translates to:
  /// **'Recursive Star Rosette'**
  String get catalogTitleRecursiveStarRosette;

  /// No description provided for @catalogTitleRelativisticBlackHoleLensing.
  ///
  /// In en, this message translates to:
  /// **'Relativistic Black Hole Lensing'**
  String get catalogTitleRelativisticBlackHoleLensing;

  /// No description provided for @catalogTitleRepTileExplorer.
  ///
  /// In en, this message translates to:
  /// **'Rep-Tile Explorer'**
  String get catalogTitleRepTileExplorer;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Replicator 4 B1357/S03567'**
  String get catalogTitleReplicator4B1357S03567;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Replicator B1357/S1357'**
  String get catalogTitleReplicatorB1357S1357;

  /// No description provided for @catalogTitleReplicatorCA.
  ///
  /// In en, this message translates to:
  /// **'Replicator CA'**
  String get catalogTitleReplicatorCA;

  /// No description provided for @catalogTitleRidgedFractalMountains.
  ///
  /// In en, this message translates to:
  /// **'Ridged Fractal Mountains'**
  String get catalogTitleRidgedFractalMountains;

  /// No description provided for @catalogTitleRiemannZetaFractal.
  ///
  /// In en, this message translates to:
  /// **'Riemann Zeta Fractal'**
  String get catalogTitleRiemannZetaFractal;

  /// No description provided for @catalogTitleRiemannZetaNewtonBasins.
  ///
  /// In en, this message translates to:
  /// **'Riemann Zeta Newton Basins'**
  String get catalogTitleRiemannZetaNewtonBasins;

  /// No description provided for @catalogTitleRikitakeDynamo.
  ///
  /// In en, this message translates to:
  /// **'Rikitake Dynamo'**
  String get catalogTitleRikitakeDynamo;

  /// No description provided for @catalogTitleRingOfRings.
  ///
  /// In en, this message translates to:
  /// **'Ring of Rings'**
  String get catalogTitleRingOfRings;

  /// No description provided for @catalogTitleRobinsonAttractor.
  ///
  /// In en, this message translates to:
  /// **'Robinson Attractor'**
  String get catalogTitleRobinsonAttractor;

  /// No description provided for @catalogTitleRosslerAttractor.
  ///
  /// In en, this message translates to:
  /// **'Rössler Attractor'**
  String get catalogTitleRosslerAttractor;

  /// No description provided for @catalogTitleRosslerAttractor2D.
  ///
  /// In en, this message translates to:
  /// **'Rossler Attractor (2D)'**
  String get catalogTitleRosslerAttractor2D;

  /// No description provided for @catalogTitleRucklidgeAttractor.
  ///
  /// In en, this message translates to:
  /// **'Rucklidge Attractor'**
  String get catalogTitleRucklidgeAttractor;

  /// No description provided for @catalogTitleRule150LinearCA.
  ///
  /// In en, this message translates to:
  /// **'Rule 150 Linear CA'**
  String get catalogTitleRule150LinearCA;

  /// No description provided for @catalogTitleRule90LinearCA.
  ///
  /// In en, this message translates to:
  /// **'Rule 90 Linear CA'**
  String get catalogTitleRule90LinearCA;

  /// No description provided for @catalogTitleSakaryaAttractor.
  ///
  /// In en, this message translates to:
  /// **'Sakarya Attractor'**
  String get catalogTitleSakaryaAttractor;

  /// No description provided for @catalogTitleSchottkyLimitSet.
  ///
  /// In en, this message translates to:
  /// **'Schottky Limit Set'**
  String get catalogTitleSchottkyLimitSet;

  /// No description provided for @catalogTitleSchroderSFractal.
  ///
  /// In en, this message translates to:
  /// **'Schröder\'s Fractal'**
  String get catalogTitleSchroderSFractal;

  /// No description provided for @catalogTitleScrollWavesAttractor.
  ///
  /// In en, this message translates to:
  /// **'Scroll Waves Attractor'**
  String get catalogTitleScrollWavesAttractor;

  /// No description provided for @catalogTitleSeahorseValleyJulia.
  ///
  /// In en, this message translates to:
  /// **'Seahorse Valley Julia'**
  String get catalogTitleSeahorseValleyJulia;

  /// No description provided for @catalogTitleSeashellHorn.
  ///
  /// In en, this message translates to:
  /// **'Seashell Horn'**
  String get catalogTitleSeashellHorn;

  /// No description provided for @catalogTitleSecantCosecantMap.
  ///
  /// In en, this message translates to:
  /// **'Secant/Cosecant Map'**
  String get catalogTitleSecantCosecantMap;

  /// No description provided for @catalogTitleSecantFractal.
  ///
  /// In en, this message translates to:
  /// **'Secant Fractal'**
  String get catalogTitleSecantFractal;

  /// No description provided for @catalogTitleSecantJulia.
  ///
  /// In en, this message translates to:
  /// **'Secant Julia'**
  String get catalogTitleSecantJulia;

  /// No description provided for @catalogTitleSecantMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Secant Mandelbrot'**
  String get catalogTitleSecantMandelbrot;

  /// No description provided for @catalogTitleSeedsCA.
  ///
  /// In en, this message translates to:
  /// **'Seeds CA'**
  String get catalogTitleSeedsCA;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Seeds CA B2/S'**
  String get catalogTitleSeedsCAB2S;

  /// No description provided for @catalogTitleSelfAffineFiniteTypeFractal.
  ///
  /// In en, this message translates to:
  /// **'Self-Affine Finite-Type Fractal'**
  String get catalogTitleSelfAffineFiniteTypeFractal;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Serviettes B234/S'**
  String get catalogTitleServiettesB234S;

  /// No description provided for @catalogTitleShapeModulusJulia.
  ///
  /// In en, this message translates to:
  /// **'Shape Modulus Julia'**
  String get catalogTitleShapeModulusJulia;

  /// No description provided for @catalogTitleSharkFin.
  ///
  /// In en, this message translates to:
  /// **'Shark Fin'**
  String get catalogTitleSharkFin;

  /// No description provided for @catalogTitleShimizuMoriokaAttractor.
  ///
  /// In en, this message translates to:
  /// **'Shimizu-Morioka Attractor'**
  String get catalogTitleShimizuMoriokaAttractor;

  /// No description provided for @catalogTitleSiegelDiskJulia.
  ///
  /// In en, this message translates to:
  /// **'Siegel Disk Julia'**
  String get catalogTitleSiegelDiskJulia;

  /// No description provided for @catalogTitleSierpinskiArrowhead.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Arrowhead'**
  String get catalogTitleSierpinskiArrowhead;

  /// No description provided for @catalogTitleSierpinskiCarpet.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Carpet'**
  String get catalogTitleSierpinskiCarpet;

  /// No description provided for @catalogTitleSierpinskiCurveJulia.
  ///
  /// In en, this message translates to:
  /// **'Sierpiński-Curve Julia'**
  String get catalogTitleSierpinskiCurveJulia;

  /// No description provided for @catalogTitleSierpinskiJuliaRational.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Julia Rational'**
  String get catalogTitleSierpinskiJuliaRational;

  /// No description provided for @catalogTitleSierpinskiOctahedron3D.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Octahedron 3D'**
  String get catalogTitleSierpinskiOctahedron3D;

  /// No description provided for @catalogTitleSierpinskiPentagon.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Pentagon'**
  String get catalogTitleSierpinskiPentagon;

  /// No description provided for @catalogTitleSierpinskiTetrahedron2DProjection.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Tetrahedron (2D Projection)'**
  String get catalogTitleSierpinskiTetrahedron2DProjection;

  /// Preserve the proper name Sierpiński in the translated title.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski Triangle'**
  String get catalogTitleSierpinskiTriangle;

  /// No description provided for @catalogTitleSineJulia.
  ///
  /// In en, this message translates to:
  /// **'Sine Julia'**
  String get catalogTitleSineJulia;

  /// No description provided for @catalogTitleSineMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Sine Mandelbrot'**
  String get catalogTitleSineMandelbrot;

  /// No description provided for @catalogTitleSineMapLyapunov.
  ///
  /// In en, this message translates to:
  /// **'Sine Map Lyapunov'**
  String get catalogTitleSineMapLyapunov;

  /// No description provided for @catalogTitleSingularity.
  ///
  /// In en, this message translates to:
  /// **'Singularity'**
  String get catalogTitleSingularity;

  /// No description provided for @catalogTitleSinhFractal.
  ///
  /// In en, this message translates to:
  /// **'Sinh Fractal'**
  String get catalogTitleSinhFractal;

  /// No description provided for @catalogTitleSinhJulia.
  ///
  /// In en, this message translates to:
  /// **'Sinh Julia'**
  String get catalogTitleSinhJulia;

  /// No description provided for @catalogTitleSinhMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Sinh Mandelbrot'**
  String get catalogTitleSinhMandelbrot;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Slow Blob B367/S23478'**
  String get catalogTitleSlowBlobB367S23478;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Slow Stains B36/S378'**
  String get catalogTitleSlowStainsB36S378;

  /// No description provided for @catalogTitleSnowCrystal.
  ///
  /// In en, this message translates to:
  /// **'Snow Crystal'**
  String get catalogTitleSnowCrystal;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Snowflakes B1/S12345678'**
  String get catalogTitleSnowflakesB1S12345678;

  /// No description provided for @catalogTitleSpaceFractal.
  ///
  /// In en, this message translates to:
  /// **'Space Fractal'**
  String get catalogTitleSpaceFractal;

  /// No description provided for @catalogTitleSparseDustJulia.
  ///
  /// In en, this message translates to:
  /// **'Sparse Dust Julia'**
  String get catalogTitleSparseDustJulia;

  /// No description provided for @catalogTitleSphereflake.
  ///
  /// In en, this message translates to:
  /// **'Sphereflake'**
  String get catalogTitleSphereflake;

  /// No description provided for @catalogTitleSphericalChaosGame.
  ///
  /// In en, this message translates to:
  /// **'Spherical Chaos Game'**
  String get catalogTitleSphericalChaosGame;

  /// No description provided for @catalogTitleSphinxTiling.
  ///
  /// In en, this message translates to:
  /// **'Sphinx Tiling'**
  String get catalogTitleSphinxTiling;

  /// No description provided for @catalogTitleSpiderFractal.
  ///
  /// In en, this message translates to:
  /// **'Spider Fractal'**
  String get catalogTitleSpiderFractal;

  /// No description provided for @catalogTitleSpiderJulia.
  ///
  /// In en, this message translates to:
  /// **'Spider Julia'**
  String get catalogTitleSpiderJulia;

  /// No description provided for @catalogTitleSpiralJulia.
  ///
  /// In en, this message translates to:
  /// **'Spiral Julia'**
  String get catalogTitleSpiralJulia;

  /// No description provided for @catalogTitleSplitComplexFractal.
  ///
  /// In en, this message translates to:
  /// **'Split-Complex Fractal'**
  String get catalogTitleSplitComplexFractal;

  /// No description provided for @catalogTitleSpringJulia.
  ///
  /// In en, this message translates to:
  /// **'Spring Julia'**
  String get catalogTitleSpringJulia;

  /// No description provided for @catalogTitleSprottCaseA.
  ///
  /// In en, this message translates to:
  /// **'Sprott Case A'**
  String get catalogTitleSprottCaseA;

  /// No description provided for @catalogTitleSprottCaseB.
  ///
  /// In en, this message translates to:
  /// **'Sprott Case B'**
  String get catalogTitleSprottCaseB;

  /// No description provided for @catalogTitleSprottCaseC.
  ///
  /// In en, this message translates to:
  /// **'Sprott Case C'**
  String get catalogTitleSprottCaseC;

  /// No description provided for @catalogTitleSprottCaseD.
  ///
  /// In en, this message translates to:
  /// **'Sprott Case D'**
  String get catalogTitleSprottCaseD;

  /// No description provided for @catalogTitleSprottCaseE.
  ///
  /// In en, this message translates to:
  /// **'Sprott Case E'**
  String get catalogTitleSprottCaseE;

  /// No description provided for @catalogTitleSprottCaseF.
  ///
  /// In en, this message translates to:
  /// **'Sprott Case F'**
  String get catalogTitleSprottCaseF;

  /// No description provided for @catalogTitleStableSquareTuringModel.
  ///
  /// In en, this message translates to:
  /// **'Stable-Square Turing Model'**
  String get catalogTitleStableSquareTuringModel;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Stains B3678/S235678'**
  String get catalogTitleStainsB3678S235678;

  /// No description provided for @catalogTitleStandardMapChirikov.
  ///
  /// In en, this message translates to:
  /// **'Standard Map (Chirikov)'**
  String get catalogTitleStandardMapChirikov;

  /// No description provided for @catalogTitleStandardMapChirikovK097.
  ///
  /// In en, this message translates to:
  /// **'Standard Map (Chirikov K=0.97)'**
  String get catalogTitleStandardMapChirikovK097;

  /// No description provided for @catalogTitleStandardMapK20.
  ///
  /// In en, this message translates to:
  /// **'Standard Map K=2.0'**
  String get catalogTitleStandardMapK20;

  /// No description provided for @catalogTitleStandardMapK60.
  ///
  /// In en, this message translates to:
  /// **'Standard Map K=6.0'**
  String get catalogTitleStandardMapK60;

  /// No description provided for @catalogTitleStarJulia.
  ///
  /// In en, this message translates to:
  /// **'Star Julia'**
  String get catalogTitleStarJulia;

  /// No description provided for @catalogTitleSteffensenOrder8.
  ///
  /// In en, this message translates to:
  /// **'Steffensen Order8'**
  String get catalogTitleSteffensenOrder8;

  /// No description provided for @catalogTitleSteinerChain.
  ///
  /// In en, this message translates to:
  /// **'Steiner Chain'**
  String get catalogTitleSteinerChain;

  /// No description provided for @catalogTitleStrangeNonchaoticAttractor.
  ///
  /// In en, this message translates to:
  /// **'Strange Nonchaotic Attractor'**
  String get catalogTitleStrangeNonchaoticAttractor;

  /// No description provided for @catalogTitleSubstitutionDiffractionField.
  ///
  /// In en, this message translates to:
  /// **'Substitution Diffraction Field'**
  String get catalogTitleSubstitutionDiffractionField;

  /// No description provided for @catalogTitleSuperexponential.
  ///
  /// In en, this message translates to:
  /// **'Superexponential'**
  String get catalogTitleSuperexponential;

  /// No description provided for @catalogTitleSuperformulaBloom.
  ///
  /// In en, this message translates to:
  /// **'Superformula Bloom'**
  String get catalogTitleSuperformulaBloom;

  /// No description provided for @catalogTitleSuperfractalMorphRandomIFS.
  ///
  /// In en, this message translates to:
  /// **'Superfractal Morph (Random IFS)'**
  String get catalogTitleSuperfractalMorphRandomIFS;

  /// No description provided for @catalogTitleSvenssonArc.
  ///
  /// In en, this message translates to:
  /// **'Svensson Arc'**
  String get catalogTitleSvenssonArc;

  /// No description provided for @catalogTitleSvenssonAttractor.
  ///
  /// In en, this message translates to:
  /// **'Svensson Attractor'**
  String get catalogTitleSvenssonAttractor;

  /// No description provided for @catalogTitleSvenssonBay.
  ///
  /// In en, this message translates to:
  /// **'Svensson Bay'**
  String get catalogTitleSvenssonBay;

  /// No description provided for @catalogTitleSvenssonBloom.
  ///
  /// In en, this message translates to:
  /// **'Svensson Bloom'**
  String get catalogTitleSvenssonBloom;

  /// No description provided for @catalogTitleSvenssonClassic.
  ///
  /// In en, this message translates to:
  /// **'Svensson Classic'**
  String get catalogTitleSvenssonClassic;

  /// No description provided for @catalogTitleSvenssonCoral.
  ///
  /// In en, this message translates to:
  /// **'Svensson Coral'**
  String get catalogTitleSvenssonCoral;

  /// No description provided for @catalogTitleSvenssonCyclone.
  ///
  /// In en, this message translates to:
  /// **'Svensson Cyclone'**
  String get catalogTitleSvenssonCyclone;

  /// No description provided for @catalogTitleSvenssonDisk.
  ///
  /// In en, this message translates to:
  /// **'Svensson Disk'**
  String get catalogTitleSvenssonDisk;

  /// No description provided for @catalogTitleSvenssonEye.
  ///
  /// In en, this message translates to:
  /// **'Svensson Eye'**
  String get catalogTitleSvenssonEye;

  /// No description provided for @catalogTitleSvenssonFan.
  ///
  /// In en, this message translates to:
  /// **'Svensson Fan'**
  String get catalogTitleSvenssonFan;

  /// No description provided for @catalogTitleSvenssonHalo.
  ///
  /// In en, this message translates to:
  /// **'Svensson Halo'**
  String get catalogTitleSvenssonHalo;

  /// No description provided for @catalogTitleSvenssonIris.
  ///
  /// In en, this message translates to:
  /// **'Svensson Iris'**
  String get catalogTitleSvenssonIris;

  /// No description provided for @catalogTitleSvenssonLace.
  ///
  /// In en, this message translates to:
  /// **'Svensson Lace'**
  String get catalogTitleSvenssonLace;

  /// No description provided for @catalogTitleSvenssonMandala.
  ///
  /// In en, this message translates to:
  /// **'Svensson Mandala'**
  String get catalogTitleSvenssonMandala;

  /// No description provided for @catalogTitleSvenssonMist.
  ///
  /// In en, this message translates to:
  /// **'Svensson Mist'**
  String get catalogTitleSvenssonMist;

  /// No description provided for @catalogTitleSvenssonNet.
  ///
  /// In en, this message translates to:
  /// **'Svensson Net'**
  String get catalogTitleSvenssonNet;

  /// No description provided for @catalogTitleSvenssonPetals.
  ///
  /// In en, this message translates to:
  /// **'Svensson Petals'**
  String get catalogTitleSvenssonPetals;

  /// No description provided for @catalogTitleSvenssonStorm.
  ///
  /// In en, this message translates to:
  /// **'Svensson Storm'**
  String get catalogTitleSvenssonStorm;

  /// No description provided for @catalogTitleSvenssonTornado.
  ///
  /// In en, this message translates to:
  /// **'Svensson Tornado'**
  String get catalogTitleSvenssonTornado;

  /// No description provided for @catalogTitleSvenssonTwist.
  ///
  /// In en, this message translates to:
  /// **'Svensson Twist'**
  String get catalogTitleSvenssonTwist;

  /// No description provided for @catalogTitleSvenssonWave.
  ///
  /// In en, this message translates to:
  /// **'Svensson Wave'**
  String get catalogTitleSvenssonWave;

  /// No description provided for @catalogTitleSwirlJulia.
  ///
  /// In en, this message translates to:
  /// **'Swirl Julia'**
  String get catalogTitleSwirlJulia;

  /// No description provided for @catalogTitleSymmetricIcon.
  ///
  /// In en, this message translates to:
  /// **'Symmetric Icon'**
  String get catalogTitleSymmetricIcon;

  /// No description provided for @catalogTitleTORTOISEToroidalFractal.
  ///
  /// In en, this message translates to:
  /// **'TORTOISE Toroidal Fractal'**
  String get catalogTitleTORTOISEToroidalFractal;

  /// No description provided for @catalogTitleTSUCSAttractor.
  ///
  /// In en, this message translates to:
  /// **'TSUCS Attractor'**
  String get catalogTitleTSUCSAttractor;

  /// No description provided for @catalogTitleTSquareFractal.
  ///
  /// In en, this message translates to:
  /// **'T-Square Fractal'**
  String get catalogTitleTSquareFractal;

  /// No description provided for @catalogTitleTakagiBlancmangeDevilStaircase.
  ///
  /// In en, this message translates to:
  /// **'Takagi / Blancmange / Devil Staircase'**
  String get catalogTitleTakagiBlancmangeDevilStaircase;

  /// No description provided for @catalogTitleTalisFractal.
  ///
  /// In en, this message translates to:
  /// **'Talis Fractal'**
  String get catalogTitleTalisFractal;

  /// No description provided for @catalogTitleTamariAttractor.
  ///
  /// In en, this message translates to:
  /// **'Tamari Attractor'**
  String get catalogTitleTamariAttractor;

  /// No description provided for @catalogTitleTangentFractal.
  ///
  /// In en, this message translates to:
  /// **'Tangent Fractal'**
  String get catalogTitleTangentFractal;

  /// No description provided for @catalogTitleTangentJulia.
  ///
  /// In en, this message translates to:
  /// **'Tangent Julia'**
  String get catalogTitleTangentJulia;

  /// No description provided for @catalogTitleTangentMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Tangent Mandelbrot'**
  String get catalogTitleTangentMandelbrot;

  /// No description provided for @catalogTitleTanhJulia.
  ///
  /// In en, this message translates to:
  /// **'Tanh Julia'**
  String get catalogTitleTanhJulia;

  /// No description provided for @catalogTitleTanhMandelbrot.
  ///
  /// In en, this message translates to:
  /// **'Tanh Mandelbrot'**
  String get catalogTitleTanhMandelbrot;

  /// No description provided for @catalogTitleTaylorSeriesFractal.
  ///
  /// In en, this message translates to:
  /// **'Taylor Series Fractal'**
  String get catalogTitleTaylorSeriesFractal;

  /// No description provided for @catalogTitleTempestAuroraTides.
  ///
  /// In en, this message translates to:
  /// **'Tempest Aurora Tides'**
  String get catalogTitleTempestAuroraTides;

  /// No description provided for @catalogTitleTentMap.
  ///
  /// In en, this message translates to:
  /// **'Tent Map'**
  String get catalogTitleTentMap;

  /// No description provided for @catalogTitleTerdragon.
  ///
  /// In en, this message translates to:
  /// **'Terdragon'**
  String get catalogTitleTerdragon;

  /// No description provided for @catalogTitleTernaryCayleyLumen.
  ///
  /// In en, this message translates to:
  /// **'Ternary Cayley Lumen'**
  String get catalogTitleTernaryCayleyLumen;

  /// No description provided for @catalogTitleTessarineJulia.
  ///
  /// In en, this message translates to:
  /// **'Tessarine Julia'**
  String get catalogTitleTessarineJulia;

  /// No description provided for @catalogTitleTetrahedralOrbitLantern.
  ///
  /// In en, this message translates to:
  /// **'Tetrahedral Orbit Lantern'**
  String get catalogTitleTetrahedralOrbitLantern;

  /// No description provided for @catalogTitleTetrationFractal.
  ///
  /// In en, this message translates to:
  /// **'Tetration Fractal'**
  String get catalogTitleTetrationFractal;

  /// No description provided for @catalogTitleTgladSFormula.
  ///
  /// In en, this message translates to:
  /// **'Tglad\'s Formula'**
  String get catalogTitleTgladSFormula;

  /// No description provided for @catalogTitleTheHatMonotile.
  ///
  /// In en, this message translates to:
  /// **'The Hat Monotile'**
  String get catalogTitleTheHatMonotile;

  /// No description provided for @catalogTitleTheSpectreMonotile.
  ///
  /// In en, this message translates to:
  /// **'The Spectre Monotile'**
  String get catalogTitleTheSpectreMonotile;

  /// No description provided for @catalogTitleThistleJulia.
  ///
  /// In en, this message translates to:
  /// **'Thistle Julia'**
  String get catalogTitleThistleJulia;

  /// No description provided for @catalogTitleThomaePopcornFunction.
  ///
  /// In en, this message translates to:
  /// **'Thomae Popcorn Function'**
  String get catalogTitleThomaePopcornFunction;

  /// No description provided for @catalogTitleThomasAttractor.
  ///
  /// In en, this message translates to:
  /// **'Thomas Attractor'**
  String get catalogTitleThomasAttractor;

  /// No description provided for @catalogTitleThueMorseQuilt.
  ///
  /// In en, this message translates to:
  /// **'Thue-Morse Quilt'**
  String get catalogTitleThueMorseQuilt;

  /// No description provided for @catalogTitleTimeModulatedMandelbulb.
  ///
  /// In en, this message translates to:
  /// **'Time-Modulated Mandelbulb'**
  String get catalogTitleTimeModulatedMandelbulb;

  /// No description provided for @catalogTitleTinkerbellClassic.
  ///
  /// In en, this message translates to:
  /// **'Tinkerbell Classic'**
  String get catalogTitleTinkerbellClassic;

  /// No description provided for @catalogTitleTinkerbellDistorted.
  ///
  /// In en, this message translates to:
  /// **'Tinkerbell Distorted'**
  String get catalogTitleTinkerbellDistorted;

  /// No description provided for @catalogTitleTinkerbellMap.
  ///
  /// In en, this message translates to:
  /// **'Tinkerbell Map'**
  String get catalogTitleTinkerbellMap;

  /// No description provided for @catalogTitleTinkerbellRing.
  ///
  /// In en, this message translates to:
  /// **'Tinkerbell Ring'**
  String get catalogTitleTinkerbellRing;

  /// No description provided for @catalogTitleTinkerbellWing.
  ///
  /// In en, this message translates to:
  /// **'Tinkerbell Wing'**
  String get catalogTitleTinkerbellWing;

  /// No description provided for @catalogTitleTranscendentalSin.
  ///
  /// In en, this message translates to:
  /// **'Transcendental Sin'**
  String get catalogTitleTranscendentalSin;

  /// No description provided for @catalogTitleTricornCubic.
  ///
  /// In en, this message translates to:
  /// **'Tricorn Cubic'**
  String get catalogTitleTricornCubic;

  /// No description provided for @catalogTitleTricornCubicJulia.
  ///
  /// In en, this message translates to:
  /// **'Tricorn Cubic Julia'**
  String get catalogTitleTricornCubicJulia;

  /// No description provided for @catalogTitleTricornLogPolarTessellation.
  ///
  /// In en, this message translates to:
  /// **'Tricorn Log-Polar Tessellation'**
  String get catalogTitleTricornLogPolarTessellation;

  /// No description provided for @catalogTitleTruchetFractalMosaic.
  ///
  /// In en, this message translates to:
  /// **'Truchet Fractal Mosaic'**
  String get catalogTitleTruchetFractalMosaic;

  /// No description provided for @catalogTitleTurmite.
  ///
  /// In en, this message translates to:
  /// **'Turmite'**
  String get catalogTitleTurmite;

  /// No description provided for @catalogTitleTwinDragon.
  ///
  /// In en, this message translates to:
  /// **'Twin Dragon'**
  String get catalogTitleTwinDragon;

  /// No description provided for @catalogTitleTwinSpiralJulia.
  ///
  /// In en, this message translates to:
  /// **'Twin Spiral Julia'**
  String get catalogTitleTwinSpiralJulia;

  /// No description provided for @catalogTitleTwistedRingCircles.
  ///
  /// In en, this message translates to:
  /// **'Twisted Ring Circles'**
  String get catalogTitleTwistedRingCircles;

  /// No description provided for @catalogTitleUlamWarburtonToothpickAutomata.
  ///
  /// In en, this message translates to:
  /// **'Ulam-Warburton / Toothpick Automata'**
  String get catalogTitleUlamWarburtonToothpickAutomata;

  /// No description provided for @catalogTitleUndefinedFractal.
  ///
  /// In en, this message translates to:
  /// **'Undefined Fractal'**
  String get catalogTitleUndefinedFractal;

  /// No description provided for @catalogTitleVase.
  ///
  /// In en, this message translates to:
  /// **'Vase'**
  String get catalogTitleVase;

  /// No description provided for @catalogTitleVicsekFractal.
  ///
  /// In en, this message translates to:
  /// **'Vicsek Fractal'**
  String get catalogTitleVicsekFractal;

  /// No description provided for @catalogTitleVirialFractal.
  ///
  /// In en, this message translates to:
  /// **'Virial Fractal'**
  String get catalogTitleVirialFractal;

  /// No description provided for @catalogTitleVogelPhyllotaxis.
  ///
  /// In en, this message translates to:
  /// **'Vogel Phyllotaxis'**
  String get catalogTitleVogelPhyllotaxis;

  /// No description provided for @catalogTitleVoronoiFractalCrackle.
  ///
  /// In en, this message translates to:
  /// **'Voronoi Fractal Crackle'**
  String get catalogTitleVoronoiFractalCrackle;

  /// No description provided for @catalogTitleWadaRiddledBasinVisualizer.
  ///
  /// In en, this message translates to:
  /// **'Wada / Riddled Basin Visualizer'**
  String get catalogTitleWadaRiddledBasinVisualizer;

  /// Automaton name. Preserve the B/S birth and survival rule verbatim.
  ///
  /// In en, this message translates to:
  /// **'Walled Cities B45678/S2345'**
  String get catalogTitleWalledCitiesB45678S2345;

  /// No description provided for @catalogTitleWangSunAttractor.
  ///
  /// In en, this message translates to:
  /// **'Wang-Sun Attractor'**
  String get catalogTitleWangSunAttractor;

  /// No description provided for @catalogTitleWangSunCangAttractor.
  ///
  /// In en, this message translates to:
  /// **'Wang-Sun-Cang Attractor'**
  String get catalogTitleWangSunCangAttractor;

  /// No description provided for @catalogTitleWashedAway.
  ///
  /// In en, this message translates to:
  /// **'Washed Away'**
  String get catalogTitleWashedAway;

  /// No description provided for @catalogTitleWeierstrassElliptic.
  ///
  /// In en, this message translates to:
  /// **'Weierstrass Elliptic'**
  String get catalogTitleWeierstrassElliptic;

  /// No description provided for @catalogTitleWeierstrassFunction.
  ///
  /// In en, this message translates to:
  /// **'Weierstrass Function'**
  String get catalogTitleWeierstrassFunction;

  /// No description provided for @catalogTitleWeierstrassFunctionA03B7.
  ///
  /// In en, this message translates to:
  /// **'Weierstrass Function (a=0.3, b=7)'**
  String get catalogTitleWeierstrassFunctionA03B7;

  /// No description provided for @catalogTitleWeierstrassRoots.
  ///
  /// In en, this message translates to:
  /// **'Weierstrass Roots'**
  String get catalogTitleWeierstrassRoots;

  /// No description provided for @catalogTitleWildKnotPearlLimitSet.
  ///
  /// In en, this message translates to:
  /// **'Wild-Knot Pearl Limit Set'**
  String get catalogTitleWildKnotPearlLimitSet;

  /// No description provided for @catalogTitleWolframRule30.
  ///
  /// In en, this message translates to:
  /// **'Wolfram Rule 30'**
  String get catalogTitleWolframRule30;

  /// No description provided for @catalogTitleXORMunchingSquares.
  ///
  /// In en, this message translates to:
  /// **'XOR Munching Squares'**
  String get catalogTitleXORMunchingSquares;

  /// No description provided for @catalogTitleYuWangAttractor.
  ///
  /// In en, this message translates to:
  /// **'Yu-Wang Attractor'**
  String get catalogTitleYuWangAttractor;

  /// No description provided for @catalogTitleZOrderCurveMorton.
  ///
  /// In en, this message translates to:
  /// **'Z-Order Curve (Morton)'**
  String get catalogTitleZOrderCurveMorton;

  /// No description provided for @catalogTitleZaslavskiiMap.
  ///
  /// In en, this message translates to:
  /// **'Zaslavskii Map'**
  String get catalogTitleZaslavskiiMap;

  /// No description provided for @catalogTitleZaslavskyMap.
  ///
  /// In en, this message translates to:
  /// **'Zaslavsky Map'**
  String get catalogTitleZaslavskyMap;

  /// No description provided for @catalogTitleZhouChenAttractor.
  ///
  /// In en, this message translates to:
  /// **'Zhou-Chen Attractor'**
  String get catalogTitleZhouChenAttractor;

  /// No description provided for @catalogTitleZigZagJulia.
  ///
  /// In en, this message translates to:
  /// **'Zig-Zag Julia'**
  String get catalogTitleZigZagJulia;

  /// No description provided for @catalogTitleZonePlateMoire.
  ///
  /// In en, this message translates to:
  /// **'Zone Plate Moire'**
  String get catalogTitleZonePlateMoire;

  /// No description provided for @tabExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get tabExplore;

  /// No description provided for @gaussianWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get gaussianWalk;

  /// No description provided for @gaussianZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get gaussianZoomIn;

  /// No description provided for @gaussianZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get gaussianZoomOut;

  /// No description provided for @gaussianMapOnly.
  ///
  /// In en, this message translates to:
  /// **'Exact bounded map — walking and component search are not available yet.'**
  String get gaussianMapOnly;

  /// No description provided for @gaussianDomain.
  ///
  /// In en, this message translates to:
  /// **'Computed domain B={bound}: −B ≤ a,b ≤ B; outside is uncomputed'**
  String gaussianDomain(int bound);

  /// No description provided for @gaussianComputing.
  ///
  /// In en, this message translates to:
  /// **'Computing exact primes…'**
  String get gaussianComputing;

  /// No description provided for @gaussianReady.
  ///
  /// In en, this message translates to:
  /// **'Ready: {count, plural, one{1 exact prime} other{{count} exact primes}}'**
  String gaussianReady(int count);

  /// No description provided for @gaussianError.
  ///
  /// In en, this message translates to:
  /// **'Computation failed. Retry or reduce the domain.'**
  String get gaussianError;

  /// No description provided for @gaussianBound.
  ///
  /// In en, this message translates to:
  /// **'Domain half-width B (1–128)'**
  String get gaussianBound;

  /// No description provided for @gaussianInvalidBound.
  ///
  /// In en, this message translates to:
  /// **'Enter an integer from 1 to 128.'**
  String get gaussianInvalidBound;

  /// No description provided for @gaussianCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Enter integer coordinates a and b.'**
  String get gaussianCoordinates;

  /// No description provided for @gaussianSelect.
  ///
  /// In en, this message translates to:
  /// **'Select candidate'**
  String get gaussianSelect;

  /// No description provided for @gaussianSetStart.
  ///
  /// In en, this message translates to:
  /// **'Set start'**
  String get gaussianSetStart;

  /// No description provided for @gaussianStepLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum squared step'**
  String get gaussianStepLimit;

  /// No description provided for @gaussianPlay.
  ///
  /// In en, this message translates to:
  /// **'Play radius growth'**
  String get gaussianPlay;

  /// No description provided for @gaussianPause.
  ///
  /// In en, this message translates to:
  /// **'Pause radius growth'**
  String get gaussianPause;

  /// No description provided for @gaussianStep.
  ///
  /// In en, this message translates to:
  /// **'Step to candidate'**
  String get gaussianStep;

  /// No description provided for @gaussianUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo step'**
  String get gaussianUndo;

  /// No description provided for @gaussianResetPath.
  ///
  /// In en, this message translates to:
  /// **'Reset path'**
  String get gaussianResetPath;

  /// No description provided for @gaussianBoundaryUnknown.
  ///
  /// In en, this message translates to:
  /// **' · boundary may continue'**
  String get gaussianBoundaryUnknown;

  /// No description provided for @gaussianBoundaryContained.
  ///
  /// In en, this message translates to:
  /// **' · no boundary contact found'**
  String get gaussianBoundaryContained;

  /// No description provided for @gaussianPathState.
  ///
  /// In en, this message translates to:
  /// **'Path: {steps, plural, one{1 step} other{{steps} steps}} · component: {size, plural, one{1 prime} other{{size} primes}}{truncated}'**
  String gaussianPathState(int steps, int size, String truncated);

  /// No description provided for @gaussianRoot.
  ///
  /// In en, this message translates to:
  /// **'Start: ({a}, {b}) · {steps, plural, one{1 step} other{{steps} steps}}'**
  String gaussianRoot(int a, int b, int steps);

  /// No description provided for @gaussianCandidate.
  ///
  /// In en, this message translates to:
  /// **'Candidate: ({a}, {b}) · norm {norm} · {state}'**
  String gaussianCandidate(int a, int b, int norm, String state);

  /// No description provided for @gaussianPrime.
  ///
  /// In en, this message translates to:
  /// **'Gaussian prime'**
  String get gaussianPrime;

  /// No description provided for @gaussianComposite.
  ///
  /// In en, this message translates to:
  /// **'not a Gaussian prime'**
  String get gaussianComposite;

  /// No description provided for @gaussianUncomputed.
  ///
  /// In en, this message translates to:
  /// **'uncomputed — outside domain'**
  String get gaussianUncomputed;

  /// No description provided for @gaussianUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Effects, compare and Fourier are available only in Explore mode.'**
  String get gaussianUnavailable;

  /// No description provided for @gaussianAbout.
  ///
  /// In en, this message translates to:
  /// **'About the math'**
  String get gaussianAbout;

  /// No description provided for @gaussianMath.
  ///
  /// In en, this message translates to:
  /// **'Off-axis a+bi is prime when a²+b² is an ordinary prime. On an axis, the absolute coordinate must be prime and 3 modulo 4. Origin and units are excluded. This finite map cannot certify an infinite moat theorem.'**
  String get gaussianMath;

  /// No description provided for @quaternionBack.
  ///
  /// In en, this message translates to:
  /// **'Back to Gaussian map'**
  String get quaternionBack;

  /// No description provided for @quaternionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prime-norm quaternion slice'**
  String get quaternionTitle;

  /// No description provided for @quaternionDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Integer points (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = {slice} · N(q)=a²+b²+c²+d² is ordinary prime; fixed-d slice only.'**
  String quaternionDisclosure(int slice);

  /// No description provided for @quaternionSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected ({a}, {b}, {c}, {d}) · norm {norm}'**
  String quaternionSelected(int a, int b, int c, int d, int norm);

  /// No description provided for @quaternionWalkState.
  ///
  /// In en, this message translates to:
  /// **'Walk: {steps, plural, one{1 step} other{{steps} steps}} · component {size} · fixed d={slice} only · {boundary}'**
  String quaternionWalkState(int steps, int size, int slice, String boundary);

  /// No description provided for @quaternionBoundaryMayContinue.
  ///
  /// In en, this message translates to:
  /// **'boundary may continue'**
  String get quaternionBoundaryMayContinue;

  /// No description provided for @quaternionBoundaryContained.
  ///
  /// In en, this message translates to:
  /// **'boundary contained'**
  String get quaternionBoundaryContained;

  /// No description provided for @quaternionStepLimit.
  ///
  /// In en, this message translates to:
  /// **'Squared step limit: {limit}'**
  String quaternionStepLimit(int limit);

  /// No description provided for @quaternionStep.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get quaternionStep;

  /// No description provided for @quaternionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo step'**
  String get quaternionUndo;

  /// No description provided for @quaternionResetPath.
  ///
  /// In en, this message translates to:
  /// **'Reset path'**
  String get quaternionResetPath;

  /// No description provided for @quaternionCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture PNG'**
  String get quaternionCapture;

  /// No description provided for @quaternionCaptureRequires3d.
  ///
  /// In en, this message translates to:
  /// **'Switch to 3D view to capture a plot PNG.'**
  String get quaternionCaptureRequires3d;

  /// No description provided for @quaternionCaptured.
  ///
  /// In en, this message translates to:
  /// **'Captured fixed-d view as PNG'**
  String get quaternionCaptured;

  /// No description provided for @quaternionDecreaseSlice.
  ///
  /// In en, this message translates to:
  /// **'Decrease fixed d'**
  String get quaternionDecreaseSlice;

  /// No description provided for @quaternionIncreaseSlice.
  ///
  /// In en, this message translates to:
  /// **'Increase fixed d'**
  String get quaternionIncreaseSlice;

  /// No description provided for @quaternionCoordinateList.
  ///
  /// In en, this message translates to:
  /// **'Coordinate list'**
  String get quaternionCoordinateList;

  /// No description provided for @quaternionView3d.
  ///
  /// In en, this message translates to:
  /// **'3D view'**
  String get quaternionView3d;

  /// No description provided for @quaternionResetView.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get quaternionResetView;

  /// No description provided for @quaternionNormLegend.
  ///
  /// In en, this message translates to:
  /// **'Norm legend: ordinary prime norms are shown · camera rotation changes projection, not membership'**
  String get quaternionNormLegend;

  /// No description provided for @quaternionPointsSemantic.
  ///
  /// In en, this message translates to:
  /// **'Prime-norm quaternion points; use arrow keys to rotate and Coordinate list to select overlapping points'**
  String get quaternionPointsSemantic;

  /// No description provided for @quaternionListSemantic.
  ///
  /// In en, this message translates to:
  /// **'Prime-norm quaternion coordinates; activate a row to preview a point'**
  String get quaternionListSemantic;

  /// No description provided for @tabFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get tabFavorites;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the language. Try again.'**
  String get settingsLanguageSaveFailed;

  /// Brief Settings snack bar after a Debug mode or Controls edit is reverted. Invite the user to try the same control again.
  ///
  /// In en, this message translates to:
  /// **'Could not save this change. Try again.'**
  String get settingsPreferenceSaveFailed;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @catalogTitle.
  ///
  /// In en, this message translates to:
  /// **'Fractal Catalog'**
  String get catalogTitle;

  /// No description provided for @semanticExploreCatalog.
  ///
  /// In en, this message translates to:
  /// **'Explore catalog'**
  String get semanticExploreCatalog;

  /// No description provided for @viewerBackToCatalog.
  ///
  /// In en, this message translates to:
  /// **'Back to catalog'**
  String get viewerBackToCatalog;

  /// No description provided for @viewerAddToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get viewerAddToFavorites;

  /// No description provided for @viewerRemoveFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get viewerRemoveFromFavorites;

  /// No description provided for @autoExploreSaveView.
  ///
  /// In en, this message translates to:
  /// **'Save this view'**
  String get autoExploreSaveView;

  /// No description provided for @viewerAddedToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Added to favorites'**
  String get viewerAddedToFavorites;

  /// No description provided for @viewerRemovedFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites'**
  String get viewerRemovedFromFavorites;

  /// No description provided for @catalogFavoriteSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save the favorite change. Try again.'**
  String get catalogFavoriteSaveFailed;

  /// No description provided for @catalogStartHere.
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get catalogStartHere;

  /// No description provided for @catalogRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get catalogRecent;

  /// No description provided for @catalogAllDimensions.
  ///
  /// In en, this message translates to:
  /// **'All dimensions'**
  String get catalogAllDimensions;

  /// Accessible name and tooltip of the catalog dimension filter.
  ///
  /// In en, this message translates to:
  /// **'Dimension filter: {value}'**
  String catalogDimensionFilterLabel(String value);

  /// No description provided for @catalogDimensionFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Opens a menu'**
  String get catalogDimensionFilterHint;

  /// No description provided for @catalogSearchByNameFormulaOrFamily.
  ///
  /// In en, this message translates to:
  /// **'Search by name, formula or family'**
  String get catalogSearchByNameFormulaOrFamily;

  /// No description provided for @catalogNameFormulaOrFamily.
  ///
  /// In en, this message translates to:
  /// **'Name, formula or family'**
  String get catalogNameFormulaOrFamily;

  /// No description provided for @catalogSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search fractals'**
  String get catalogSearchHint;

  /// No description provided for @catalogFavoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet. Tap the star on a fractal to keep it here.'**
  String get catalogFavoritesEmpty;

  /// No description provided for @catalogRecentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing opened yet. Fractals you open appear here.'**
  String get catalogRecentEmpty;

  /// No description provided for @catalogGoToExplore.
  ///
  /// In en, this message translates to:
  /// **'Go to Explore'**
  String get catalogGoToExplore;

  /// No description provided for @catalogSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No fractals match your search.'**
  String get catalogSearchEmpty;

  /// Shown under the empty search result when the user searched for text; both names must stay searchable catalog families.
  ///
  /// In en, this message translates to:
  /// **'Try a family name such as Julia or Lyapunov.'**
  String get catalogSearchSuggestion;

  /// No description provided for @catalogApproximatePreview.
  ///
  /// In en, this message translates to:
  /// **'Approximate preview; reduced quality'**
  String get catalogApproximatePreview;

  /// Short badge on an approximate catalog thumbnail.
  ///
  /// In en, this message translates to:
  /// **'Approximate preview'**
  String get catalogApproximatePreviewShort;

  /// No description provided for @catalogMathDetails.
  ///
  /// In en, this message translates to:
  /// **'Formula and limits'**
  String get catalogMathDetails;

  /// No description provided for @actionClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get actionClearSearch;

  /// No description provided for @catalogClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get catalogClearFilters;

  /// No description provided for @catalogResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 result} other{{count} results}}'**
  String catalogResultsCount(int count);

  /// No description provided for @viewerTitle.
  ///
  /// In en, this message translates to:
  /// **'Fractal Viewer'**
  String get viewerTitle;

  /// No description provided for @semanticFractalCanvas.
  ///
  /// In en, this message translates to:
  /// **'Interactive fractal canvas'**
  String get semanticFractalCanvas;

  /// No description provided for @controlsTitle.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get controlsTitle;

  /// Saved parameter configurations, not factory defaults only.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get presetsTitle;

  /// No description provided for @batchExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Batch Export'**
  String get batchExportTitle;

  /// No description provided for @batchExportAllPresets.
  ///
  /// In en, this message translates to:
  /// **'Export all presets'**
  String get batchExportAllPresets;

  /// No description provided for @batchExportPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get batchExportPreparing;

  /// No description provided for @batchExportCancelling.
  ///
  /// In en, this message translates to:
  /// **'Cancelling…'**
  String get batchExportCancelling;

  /// No description provided for @batchExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get batchExportCancelled;

  /// No description provided for @batchExportDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get batchExportDone;

  /// No description provided for @batchExportPartial.
  ///
  /// In en, this message translates to:
  /// **'{exported} of {total} exported'**
  String batchExportPartial(int exported, int total);

  /// No description provided for @batchExportGalleryCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} image not copied to the gallery (saved in the app folder only).} other{{count} images not copied to the gallery (saved in the app folder only).}}'**
  String batchExportGalleryCopyFailed(int count);

  /// No description provided for @batchExportNoPresets.
  ///
  /// In en, this message translates to:
  /// **'No presets to export.'**
  String get batchExportNoPresets;

  /// No description provided for @batchExportSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to:'**
  String get batchExportSavedTo;

  /// No description provided for @batchExportContactSheet.
  ///
  /// In en, this message translates to:
  /// **'Contact sheet'**
  String get batchExportContactSheet;

  /// No description provided for @batchExportCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get batchExportCancel;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get actionDismiss;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get actionApply;

  /// No description provided for @builtInPresets.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get builtInPresets;

  /// No description provided for @userPresets.
  ///
  /// In en, this message translates to:
  /// **'Your Presets'**
  String get userPresets;

  /// No description provided for @loadingPresets.
  ///
  /// In en, this message translates to:
  /// **'Loading presets…'**
  String get loadingPresets;

  /// No description provided for @noUserPresets.
  ///
  /// In en, this message translates to:
  /// **'No saved presets yet.'**
  String get noUserPresets;

  /// No description provided for @presetsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load presets.'**
  String get presetsLoadFailed;

  /// No description provided for @savePreset.
  ///
  /// In en, this message translates to:
  /// **'Save Preset'**
  String get savePreset;

  /// No description provided for @presetNameHint.
  ///
  /// In en, this message translates to:
  /// **'Preset name'**
  String get presetNameHint;

  /// No description provided for @presetSaved.
  ///
  /// In en, this message translates to:
  /// **'Preset saved'**
  String get presetSaved;

  /// No description provided for @presetNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a preset name.'**
  String get presetNameRequired;

  /// The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save preset: {error}'**
  String presetSaveFailed(String error);

  /// No description provided for @sectionActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get sectionActions;

  /// No description provided for @sectionParameters.
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get sectionParameters;

  /// No description provided for @sectionGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get sectionGlow;

  /// No description provided for @glowEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get glowEnable;

  /// No description provided for @glowStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get glowStrength;

  /// No description provided for @glowSoftness.
  ///
  /// In en, this message translates to:
  /// **'Softness'**
  String get glowSoftness;

  /// No description provided for @resetView.
  ///
  /// In en, this message translates to:
  /// **'Reset View'**
  String get resetView;

  /// No description provided for @resetParams.
  ///
  /// In en, this message translates to:
  /// **'Reset Params'**
  String get resetParams;

  /// No description provided for @randomize.
  ///
  /// In en, this message translates to:
  /// **'Randomize'**
  String get randomize;

  /// No description provided for @kaleidoscopeEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get kaleidoscopeEnable;

  /// No description provided for @kaleidoscopeSectors.
  ///
  /// In en, this message translates to:
  /// **'Sectors'**
  String get kaleidoscopeSectors;

  /// No description provided for @kaleidoscopeRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get kaleidoscopeRotation;

  /// No description provided for @kaleidoscopeMirror.
  ///
  /// In en, this message translates to:
  /// **'Mirror'**
  String get kaleidoscopeMirror;

  /// No description provided for @kaleidoscopeMirrorAlternate.
  ///
  /// In en, this message translates to:
  /// **'Alternate'**
  String get kaleidoscopeMirrorAlternate;

  /// No description provided for @kaleidoscopeMirrorDouble.
  ///
  /// In en, this message translates to:
  /// **'Double'**
  String get kaleidoscopeMirrorDouble;

  /// A kaleidoscope mirror mode using three reflections.
  ///
  /// In en, this message translates to:
  /// **'Triple'**
  String get kaleidoscopeMirrorTriple;

  /// No description provided for @kaleidoscopeMirrorNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get kaleidoscopeMirrorNone;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportTitle;

  /// No description provided for @exportQuickPresets.
  ///
  /// In en, this message translates to:
  /// **'Quick Presets'**
  String get exportQuickPresets;

  /// Image dimensions optimized for social networks.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get exportPresetSocial;

  /// No description provided for @exportPresetHighQuality.
  ///
  /// In en, this message translates to:
  /// **'High Quality'**
  String get exportPresetHighQuality;

  /// Small image for use on the web.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get exportPresetWeb;

  /// No description provided for @exportPresetTransparent.
  ///
  /// In en, this message translates to:
  /// **'Transparent'**
  String get exportPresetTransparent;

  /// No description provided for @exportFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get exportFormat;

  /// No description provided for @exportFormatHintPng.
  ///
  /// In en, this message translates to:
  /// **'Lossless quality, supports transparency. Best for editing.'**
  String get exportFormatHintPng;

  /// No description provided for @exportFormatHintJpg.
  ///
  /// In en, this message translates to:
  /// **'Smaller file size, great for sharing. No transparency.'**
  String get exportFormatHintJpg;

  /// No description provided for @exportFormatHintWebp.
  ///
  /// In en, this message translates to:
  /// **'WebP is not encoded yet; exports use PNG fallback.'**
  String get exportFormatHintWebp;

  /// No description provided for @exportResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get exportResolution;

  /// No description provided for @exportWidth.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get exportWidth;

  /// No description provided for @exportHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get exportHeight;

  /// No description provided for @exportQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get exportQuality;

  /// No description provided for @exportAdvancedOptions.
  ///
  /// In en, this message translates to:
  /// **'Advanced Options'**
  String get exportAdvancedOptions;

  /// No description provided for @exportTransparentBg.
  ///
  /// In en, this message translates to:
  /// **'Transparent Background'**
  String get exportTransparentBg;

  /// No description provided for @exportTransparentBgHint.
  ///
  /// In en, this message translates to:
  /// **'Remove the background for overlay use'**
  String get exportTransparentBgHint;

  /// No description provided for @exportEmbedMetadata.
  ///
  /// In en, this message translates to:
  /// **'Embed Metadata'**
  String get exportEmbedMetadata;

  /// No description provided for @exportEmbedMetadataHint.
  ///
  /// In en, this message translates to:
  /// **'Include fractal parameters in the image file'**
  String get exportEmbedMetadataHint;

  /// No description provided for @exportWatermark.
  ///
  /// In en, this message translates to:
  /// **'Watermark'**
  String get exportWatermark;

  /// No description provided for @exportWatermarkHint.
  ///
  /// In en, this message translates to:
  /// **'Add a small @FractalForge tag in the corner'**
  String get exportWatermarkHint;

  /// No description provided for @exportQuoteOverlay.
  ///
  /// In en, this message translates to:
  /// **'Quote overlay'**
  String get exportQuoteOverlay;

  /// No description provided for @exportQuoteOverlayHint.
  ///
  /// In en, this message translates to:
  /// **'Text exports with each glyph pixel inverted against the fractal.'**
  String get exportQuoteOverlayHint;

  /// No description provided for @exportQuoteOverlayPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type a quote to place in the center'**
  String get exportQuoteOverlayPlaceholder;

  /// No description provided for @textOverlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Text overlay'**
  String get textOverlayTitle;

  /// No description provided for @textOverlaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a short caption over the rendered image.'**
  String get textOverlaySubtitle;

  /// No description provided for @tooltipTextOverlayOn.
  ///
  /// In en, this message translates to:
  /// **'Text overlay on. Long press to edit.'**
  String get tooltipTextOverlayOn;

  /// No description provided for @tooltipTextOverlayOff.
  ///
  /// In en, this message translates to:
  /// **'Text overlay off. Tap to add text.'**
  String get tooltipTextOverlayOff;

  /// No description provided for @exportScreenResolution.
  ///
  /// In en, this message translates to:
  /// **'Screen size'**
  String get exportScreenResolution;

  /// No description provided for @exportSummary.
  ///
  /// In en, this message translates to:
  /// **'Export Summary'**
  String get exportSummary;

  /// No description provided for @exportNow.
  ///
  /// In en, this message translates to:
  /// **'Export Now'**
  String get exportNow;

  /// Image file format. Keep the format name unchanged.
  ///
  /// In en, this message translates to:
  /// **'PNG'**
  String get exportPng;

  /// No description provided for @exportTransparentPng.
  ///
  /// In en, this message translates to:
  /// **'Transparent PNG'**
  String get exportTransparentPng;

  /// The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailed(String error);

  /// No description provided for @exportSaved.
  ///
  /// In en, this message translates to:
  /// **'Export saved'**
  String get exportSaved;

  /// No description provided for @exportSavedAppFolderOnly.
  ///
  /// In en, this message translates to:
  /// **'Saved in the app folder only.'**
  String get exportSavedAppFolderOnly;

  /// No description provided for @exportSavedAppFolderOnlyShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Saved in the app folder only. Sharing did not open.'**
  String get exportSavedAppFolderOnlyShareFailed;

  /// No description provided for @exporting.
  ///
  /// In en, this message translates to:
  /// **'Exporting...'**
  String get exporting;

  /// Retry the failed operation, including startup.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get actionOpenSettings;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @loadingShaders.
  ///
  /// In en, this message translates to:
  /// **'Loading shaders...'**
  String get loadingShaders;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Mandelbrot'**
  String get moduleMandelbrot;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Julia'**
  String get moduleJulia;

  /// No description provided for @moduleFibonacciComplexJulia.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci prime-degree Julia'**
  String get moduleFibonacciComplexJulia;

  /// No description provided for @fibonacciComplexLegend.
  ///
  /// In en, this message translates to:
  /// **'H_c(z,w) = (zw+c,z), fixed c; initial (z,w) = (p,p). C² has four real coordinates; this 2D initial slice is not invariant. After k updates the first coordinate has degree F(k+2). Gold: escape at a prime degree (k=1: 2; k=2: 3; k=3: 5; k=5: 13). Blue: other escape steps. Dark: not escaped within N, not proven bounded. Magenta: numerically unresolved, always opaque. Both moduli must exceed R=max(2+|c|, bailout); floating comparisons are not proofs. Prime index is insufficient: F19 = 4181 = 37 × 113. Prime accents are always on; these fixed discrete bands do not use quadratic smoothing.'**
  String get fibonacciComplexLegend;

  /// No description provided for @fibonacciComplexCpuTransparencyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Transparent Fibonacci PNG requires a working GPU renderer. CPU output is RGB only. Choose an opaque export or switch to GPU.'**
  String get fibonacciComplexCpuTransparencyUnavailable;

  /// No description provided for @moduleBurningShip.
  ///
  /// In en, this message translates to:
  /// **'Burning Ship'**
  String get moduleBurningShip;

  /// No description provided for @modulePhoenix.
  ///
  /// In en, this message translates to:
  /// **'Phoenix'**
  String get modulePhoenix;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Mandelbulb'**
  String get moduleMandelbulb;

  /// No description provided for @numberWalls.
  ///
  /// In en, this message translates to:
  /// **'Number Walls'**
  String get numberWalls;

  /// No description provided for @numberWallSource.
  ///
  /// In en, this message translates to:
  /// **'Sequence'**
  String get numberWallSource;

  /// No description provided for @numberWallPrime.
  ///
  /// In en, this message translates to:
  /// **'Prime modulus'**
  String get numberWallPrime;

  /// No description provided for @numberWallColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get numberWallColumns;

  /// No description provided for @numberWallRows.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get numberWallRows;

  /// No description provided for @numberWallOrigin.
  ///
  /// In en, this message translates to:
  /// **'Column origin'**
  String get numberWallOrigin;

  /// No description provided for @numberWallColorMode.
  ///
  /// In en, this message translates to:
  /// **'Cell coloring'**
  String get numberWallColorMode;

  /// No description provided for @numberWallWindows.
  ///
  /// In en, this message translates to:
  /// **'Binary windows'**
  String get numberWallWindows;

  /// No description provided for @numberWallPrimeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter decimal digits, then apply to verify primality.'**
  String get numberWallPrimeHint;

  /// No description provided for @numberWallApplyPrime.
  ///
  /// In en, this message translates to:
  /// **'Apply verified prime'**
  String get numberWallApplyPrime;

  /// No description provided for @numberWallCheckingPrime.
  ///
  /// In en, this message translates to:
  /// **'Checking exact primality…'**
  String get numberWallCheckingPrime;

  /// No description provided for @numberWallPrimeApplied.
  ///
  /// In en, this message translates to:
  /// **'Verified prime applied.'**
  String get numberWallPrimeApplied;

  /// No description provided for @numberWallPrimeUnverified.
  ///
  /// In en, this message translates to:
  /// **'Not verified; previous value retained.'**
  String get numberWallPrimeUnverified;

  /// No description provided for @numberWallPrimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid prime; previous value retained.'**
  String get numberWallPrimeInvalid;

  /// No description provided for @numberWallVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying modulus…'**
  String get numberWallVerifying;

  /// No description provided for @numberWallComputing.
  ///
  /// In en, this message translates to:
  /// **'Computing exact finite-field wall…'**
  String get numberWallComputing;

  /// No description provided for @numberWallVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Number Wall settings could not be verified.'**
  String get numberWallVerificationFailed;

  /// No description provided for @numberWallRetainedUnverified.
  ///
  /// In en, this message translates to:
  /// **'Modulus unverified; previous exact wall retained.'**
  String get numberWallRetainedUnverified;

  /// No description provided for @numberWallRetainedInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid prime modulus; previous exact wall retained.'**
  String get numberWallRetainedInvalid;

  /// No description provided for @numberWallRetainedOrigin.
  ///
  /// In en, this message translates to:
  /// **'Column origin is too small; previous wall retained.'**
  String get numberWallRetainedOrigin;

  /// No description provided for @numberWallCancelled.
  ///
  /// In en, this message translates to:
  /// **'Check cancelled; previous wall retained.'**
  String get numberWallCancelled;

  /// No description provided for @numberWallContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue checking'**
  String get numberWallContinue;

  /// No description provided for @numberWallExactCanvas.
  ///
  /// In en, this message translates to:
  /// **'Exact integer field · Canvas display'**
  String get numberWallExactCanvas;

  /// No description provided for @numberWallExactSampler.
  ///
  /// In en, this message translates to:
  /// **'Exact integer field · GPU display'**
  String get numberWallExactSampler;

  /// No description provided for @numberWallGpuUnavailable.
  ///
  /// In en, this message translates to:
  /// **'GPU display unavailable; choose Auto or CPU.'**
  String get numberWallGpuUnavailable;

  /// No description provided for @numberWallCell.
  ///
  /// In en, this message translates to:
  /// **'Cell m={row}, n={column}, p={prime}, residue={residue}. {divisibility}'**
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  );

  /// No description provided for @numberWallDivisible.
  ///
  /// In en, this message translates to:
  /// **'Divisible by p'**
  String get numberWallDivisible;

  /// No description provided for @numberWallNonzero.
  ///
  /// In en, this message translates to:
  /// **'Not divisible by p'**
  String get numberWallNonzero;

  /// No description provided for @numberWallForeground.
  ///
  /// In en, this message translates to:
  /// **'Nonzero colour'**
  String get numberWallForeground;

  /// No description provided for @numberWallZero.
  ///
  /// In en, this message translates to:
  /// **'Zero colour'**
  String get numberWallZero;

  /// No description provided for @numberWallBackground.
  ///
  /// In en, this message translates to:
  /// **'Background colour'**
  String get numberWallBackground;

  /// No description provided for @numberWallGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid lines'**
  String get numberWallGrid;

  /// No description provided for @numberWallRandomizeModulus.
  ///
  /// In en, this message translates to:
  /// **'Randomize modulus (verified quick picks only)'**
  String get numberWallRandomizeModulus;

  /// No description provided for @numberWallSeed.
  ///
  /// In en, this message translates to:
  /// **'Random seed'**
  String get numberWallSeed;

  /// No description provided for @numberWallUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo randomization'**
  String get numberWallUndo;

  /// No description provided for @numberWallReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay seed'**
  String get numberWallReplay;

  /// No description provided for @numberWallColorHex.
  ///
  /// In en, this message translates to:
  /// **'RGB hex (RRGGBB)'**
  String get numberWallColorHex;

  /// No description provided for @numberWallUnsupportedTools.
  ///
  /// In en, this message translates to:
  /// **'Exact static wall: animation, looper and visual effects are unavailable.'**
  String get numberWallUnsupportedTools;

  /// No description provided for @numberWallResidues.
  ///
  /// In en, this message translates to:
  /// **'Residues'**
  String get numberWallResidues;

  /// No description provided for @numberWallSignedPagoda.
  ///
  /// In en, this message translates to:
  /// **'Signed Pagoda'**
  String get numberWallSignedPagoda;

  /// No description provided for @numberWallRook.
  ///
  /// In en, this message translates to:
  /// **'Rook'**
  String get numberWallRook;

  /// Mathematical sequence named after its authors.
  ///
  /// In en, this message translates to:
  /// **'Thue–Morse'**
  String get numberWallThueMorse;

  /// Mathematical sequence named after its authors.
  ///
  /// In en, this message translates to:
  /// **'Rudin–Shapiro'**
  String get numberWallRudinShapiro;

  /// Mathematical sequence named after its authors.
  ///
  /// In en, this message translates to:
  /// **'Fibonacci'**
  String get numberWallFibonacci;

  /// No description provided for @numberWallSquares.
  ///
  /// In en, this message translates to:
  /// **'Squares'**
  String get numberWallSquares;

  /// Compact abbreviation for spatial dimension.
  ///
  /// In en, this message translates to:
  /// **'2D'**
  String get dimension2d;

  /// No description provided for @catalogDeepZoom.
  ///
  /// In en, this message translates to:
  /// **'Deep zoom'**
  String get catalogDeepZoom;

  /// Compact abbreviation for spatial dimension.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get dimension3d;

  /// No description provided for @dimensionKaleidoscope.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope'**
  String get dimensionKaleidoscope;

  /// No description provided for @paramIterations.
  ///
  /// In en, this message translates to:
  /// **'Iterations'**
  String get paramIterations;

  /// No description provided for @moduleFeedbackLoop.
  ///
  /// In en, this message translates to:
  /// **'Feedback Loop'**
  String get moduleFeedbackLoop;

  /// No description provided for @feedbackRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation per frame (°)'**
  String get feedbackRotation;

  /// No description provided for @feedbackScale.
  ///
  /// In en, this message translates to:
  /// **'Scale per frame'**
  String get feedbackScale;

  /// No description provided for @feedbackOffsetX.
  ///
  /// In en, this message translates to:
  /// **'Horizontal offset (fraction of width)'**
  String get feedbackOffsetX;

  /// No description provided for @feedbackOffsetY.
  ///
  /// In en, this message translates to:
  /// **'Vertical offset (fraction of height)'**
  String get feedbackOffsetY;

  /// No description provided for @feedbackHue.
  ///
  /// In en, this message translates to:
  /// **'Hue shift per frame (°)'**
  String get feedbackHue;

  /// No description provided for @feedbackDecay.
  ///
  /// In en, this message translates to:
  /// **'Decay per frame'**
  String get feedbackDecay;

  /// No description provided for @feedbackSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed shape'**
  String get feedbackSeed;

  /// No description provided for @feedbackDot.
  ///
  /// In en, this message translates to:
  /// **'Dot'**
  String get feedbackDot;

  /// No description provided for @feedbackRing.
  ///
  /// In en, this message translates to:
  /// **'Ring'**
  String get feedbackRing;

  /// No description provided for @feedbackLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get feedbackLine;

  /// No description provided for @feedbackTunnel.
  ///
  /// In en, this message translates to:
  /// **'Tunnel'**
  String get feedbackTunnel;

  /// No description provided for @feedbackBloom.
  ///
  /// In en, this message translates to:
  /// **'Bloom'**
  String get feedbackBloom;

  /// No description provided for @feedbackStep.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get feedbackStep;

  /// No description provided for @feedbackReset.
  ///
  /// In en, this message translates to:
  /// **'Reset feedback'**
  String get feedbackReset;

  /// No description provided for @feedbackFrame.
  ///
  /// In en, this message translates to:
  /// **'Frame {count}'**
  String feedbackFrame(int count);

  /// No description provided for @feedbackSettings.
  ///
  /// In en, this message translates to:
  /// **'Rotate {rotation}°, scale {scale}, decay {decay}, offset {offsetX} horizontal and {offsetY} vertical, hue shift {hue}°, seed {seed}'**
  String feedbackSettings(
    double rotation,
    double scale,
    double decay,
    double offsetX,
    double offsetY,
    int hue,
    String seed,
  );

  /// No description provided for @feedbackReducedMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduced motion is on. Use Step to advance one frame.'**
  String get feedbackReducedMotion;

  /// No description provided for @feedbackRenderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not draw the feedback frame. Reset feedback and try Step.'**
  String get feedbackRenderFailed;

  /// No description provided for @langtonAntRule.
  ///
  /// In en, this message translates to:
  /// **'Turn rule (L/R)'**
  String get langtonAntRule;

  /// No description provided for @langtonAntInvalidRule.
  ///
  /// In en, this message translates to:
  /// **'Enter 2–20 letters, using only L or R.'**
  String get langtonAntInvalidRule;

  /// No description provided for @langtonAntComputing.
  ///
  /// In en, this message translates to:
  /// **'Computing ant grid…'**
  String get langtonAntComputing;

  /// No description provided for @langtonAntBoundary.
  ///
  /// In en, this message translates to:
  /// **'Stopped at step {steps}: grid boundary reached.'**
  String langtonAntBoundary(int steps);

  /// No description provided for @langtonAntCurrentStep.
  ///
  /// In en, this message translates to:
  /// **'Current step: {steps}'**
  String langtonAntCurrentStep(int steps);

  /// No description provided for @paramSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get paramSteps;

  /// No description provided for @paramBailout.
  ///
  /// In en, this message translates to:
  /// **'Bailout'**
  String get paramBailout;

  /// No description provided for @paramPower.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get paramPower;

  /// No description provided for @paramColorScheme.
  ///
  /// In en, this message translates to:
  /// **'Color Scheme'**
  String get paramColorScheme;

  /// No description provided for @paramFractalType.
  ///
  /// In en, this message translates to:
  /// **'Fractal Type'**
  String get paramFractalType;

  /// Real part of the complex constant C in the Julia formula.
  ///
  /// In en, this message translates to:
  /// **'Julia C (Real)'**
  String get paramJuliaCReal;

  /// Imaginary part of the complex constant C in the Julia formula.
  ///
  /// In en, this message translates to:
  /// **'Julia C (Imag)'**
  String get paramJuliaCImag;

  /// No description provided for @paramPhoenixCReal.
  ///
  /// In en, this message translates to:
  /// **'Phoenix C (Real)'**
  String get paramPhoenixCReal;

  /// No description provided for @paramPhoenixCImag.
  ///
  /// In en, this message translates to:
  /// **'Phoenix C (Imag)'**
  String get paramPhoenixCImag;

  /// No description provided for @paramPhoenixP.
  ///
  /// In en, this message translates to:
  /// **'Phoenix P (Memory)'**
  String get paramPhoenixP;

  /// No description provided for @paramOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get paramOpacity;

  /// No description provided for @paramLockOverlay.
  ///
  /// In en, this message translates to:
  /// **'Lock Overlay'**
  String get paramLockOverlay;

  /// No description provided for @paramTransparentBg.
  ///
  /// In en, this message translates to:
  /// **'Transparent Background'**
  String get paramTransparentBg;

  /// Compact abbreviation for spatial dimension.
  ///
  /// In en, this message translates to:
  /// **'2D'**
  String get fractalSection2d;

  /// Compact abbreviation for spatial dimension.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get fractalSection3d;

  /// No description provided for @colorSculptural.
  ///
  /// In en, this message translates to:
  /// **'Sculptural'**
  String get colorSculptural;

  /// No description provided for @colorFire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get colorFire;

  /// No description provided for @colorOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get colorOcean;

  /// No description provided for @colorPsychedelic.
  ///
  /// In en, this message translates to:
  /// **'Psychedelic'**
  String get colorPsychedelic;

  /// No description provided for @colorGrayscale.
  ///
  /// In en, this message translates to:
  /// **'Grayscale'**
  String get colorGrayscale;

  /// No description provided for @colorPhoenix.
  ///
  /// In en, this message translates to:
  /// **'Phoenix'**
  String get colorPhoenix;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Mandelbulb'**
  String get fractalTypeMandelbulb;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Mandelbox'**
  String get fractalTypeMandelbox;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Julia'**
  String get fractalTypeJulia;

  /// Name of a fractal. Preserve the proper name.
  ///
  /// In en, this message translates to:
  /// **'Sierpinski'**
  String get fractalTypeSierpinski;

  /// No description provided for @tooltipOpenControls.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get tooltipOpenControls;

  /// No description provided for @tooltipOpenPresets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get tooltipOpenPresets;

  /// No description provided for @tooltipExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get tooltipExport;

  /// No description provided for @viewerActionsMenu.
  ///
  /// In en, this message translates to:
  /// **'Viewer actions'**
  String get viewerActionsMenu;

  /// No description provided for @tooltipWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Set as Wallpaper'**
  String get tooltipWallpaper;

  /// No description provided for @tooltipResetViewWithParams.
  ///
  /// In en, this message translates to:
  /// **'Reset View. Long press for Reset Params'**
  String get tooltipResetViewWithParams;

  /// No description provided for @tooltipIncreaseIterationsWithDecrease.
  ///
  /// In en, this message translates to:
  /// **'Iterations +. Long press for −'**
  String get tooltipIncreaseIterationsWithDecrease;

  /// No description provided for @tooltipColorSchemeWithPalette.
  ///
  /// In en, this message translates to:
  /// **'Color Scheme. Long press for palette'**
  String get tooltipColorSchemeWithPalette;

  /// No description provided for @tooltipRandomizeParamsWithControls.
  ///
  /// In en, this message translates to:
  /// **'Randomize parameters. Long press for controls'**
  String get tooltipRandomizeParamsWithControls;

  /// No description provided for @tooltipRandomizePaletteWithSettings.
  ///
  /// In en, this message translates to:
  /// **'Randomize palette. Long press for palette settings'**
  String get tooltipRandomizePaletteWithSettings;

  /// No description provided for @tooltipQuickSaveWithOptions.
  ///
  /// In en, this message translates to:
  /// **'Save image. Long press for save and share options'**
  String get tooltipQuickSaveWithOptions;

  /// No description provided for @tooltipKaleidoscopeOn.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope on'**
  String get tooltipKaleidoscopeOn;

  /// No description provided for @tooltipKaleidoscopeOff.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope off'**
  String get tooltipKaleidoscopeOff;

  /// No description provided for @tooltipCameraLooper.
  ///
  /// In en, this message translates to:
  /// **'Camera looper'**
  String get tooltipCameraLooper;

  /// No description provided for @tooltipPlayLooper.
  ///
  /// In en, this message translates to:
  /// **'Play camera loop'**
  String get tooltipPlayLooper;

  /// No description provided for @tooltipPauseLooper.
  ///
  /// In en, this message translates to:
  /// **'Pause camera loop'**
  String get tooltipPauseLooper;

  /// No description provided for @tooltipFourierOn.
  ///
  /// In en, this message translates to:
  /// **'Fourier view on'**
  String get tooltipFourierOn;

  /// No description provided for @tooltipFourierOff.
  ///
  /// In en, this message translates to:
  /// **'Fourier view off'**
  String get tooltipFourierOff;

  /// No description provided for @fourierOptionsDescription.
  ///
  /// In en, this message translates to:
  /// **'View the current fractal in spatial and frequency domains.'**
  String get fourierOptionsDescription;

  /// No description provided for @fourierSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Fourier view'**
  String get fourierSettingsTitle;

  /// No description provided for @fourierDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get fourierDisplay;

  /// No description provided for @fourierSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get fourierSplit;

  /// No description provided for @fourierSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Spectrum'**
  String get fourierSpectrum;

  /// No description provided for @fourierResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get fourierResolution;

  /// No description provided for @fourierResolutionAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get fourierResolutionAuto;

  /// No description provided for @fourierWindowHann.
  ///
  /// In en, this message translates to:
  /// **'Window rendered image (Hann)'**
  String get fourierWindowHann;

  /// No description provided for @fourierRemoveDc.
  ///
  /// In en, this message translates to:
  /// **'Remove average level (DC)'**
  String get fourierRemoveDc;

  /// No description provided for @fourierOpenLab.
  ///
  /// In en, this message translates to:
  /// **'Open Fractal Uncertainty Lab'**
  String get fourierOpenLab;

  /// No description provided for @fourierSpatialUnitsNote.
  ///
  /// In en, this message translates to:
  /// **'Spatial frequencies are cycles per viewport, not Hertz.'**
  String get fourierSpatialUnitsNote;

  /// No description provided for @fourierFiniteDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Finite numerical experiment—not a mathematical proof.'**
  String get fourierFiniteDisclaimer;

  /// No description provided for @fourierRequiresApp.
  ///
  /// In en, this message translates to:
  /// **'Fourier analysis requires an installed app.'**
  String get fourierRequiresApp;

  /// No description provided for @fourierUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Fourier analysis could not start.'**
  String get fourierUnavailable;

  /// No description provided for @fourierUpdatingSpectrum.
  ///
  /// In en, this message translates to:
  /// **'Updating spectrum…'**
  String get fourierUpdatingSpectrum;

  /// No description provided for @fourierFrameUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Spectrum unavailable for this frame'**
  String get fourierFrameUnavailable;

  /// No description provided for @fourierFrameUnavailableRetained.
  ///
  /// In en, this message translates to:
  /// **'Spectrum unavailable for the current frame. Showing the last available result.'**
  String get fourierFrameUnavailableRetained;

  /// No description provided for @fourierSpectrumSemantic.
  ///
  /// In en, this message translates to:
  /// **'Fourier spectrum'**
  String get fourierSpectrumSemantic;

  /// No description provided for @fourierLowPower.
  ///
  /// In en, this message translates to:
  /// **'low-frequency power'**
  String get fourierLowPower;

  /// No description provided for @fourierMidPower.
  ///
  /// In en, this message translates to:
  /// **'mid-frequency power'**
  String get fourierMidPower;

  /// No description provided for @fourierHighPower.
  ///
  /// In en, this message translates to:
  /// **'high-frequency power'**
  String get fourierHighPower;

  /// No description provided for @fourierDominantVariation.
  ///
  /// In en, this message translates to:
  /// **'Dominant Fourier-energy axis'**
  String get fourierDominantVariation;

  /// No description provided for @fourierNoStrongDirectionalAxis.
  ///
  /// In en, this message translates to:
  /// **'No strong directional axis detected'**
  String get fourierNoStrongDirectionalAxis;

  /// No description provided for @fourierOrientationHorizontal.
  ///
  /// In en, this message translates to:
  /// **'horizontal'**
  String get fourierOrientationHorizontal;

  /// No description provided for @fourierOrientationVertical.
  ///
  /// In en, this message translates to:
  /// **'vertical'**
  String get fourierOrientationVertical;

  /// No description provided for @fourierOrientationDiagonal.
  ///
  /// In en, this message translates to:
  /// **'diagonal'**
  String get fourierOrientationDiagonal;

  /// No description provided for @fourierDegrees.
  ///
  /// In en, this message translates to:
  /// **'degrees'**
  String get fourierDegrees;

  /// No description provided for @fourierAt.
  ///
  /// In en, this message translates to:
  /// **'at'**
  String get fourierAt;

  /// No description provided for @fourierPercent.
  ///
  /// In en, this message translates to:
  /// **'percent'**
  String get fourierPercent;

  /// No description provided for @fourierEntropy.
  ///
  /// In en, this message translates to:
  /// **'spectral entropy'**
  String get fourierEntropy;

  /// No description provided for @fourierFlatness.
  ///
  /// In en, this message translates to:
  /// **'spectral flatness'**
  String get fourierFlatness;

  /// No description provided for @fourierAnisotropy.
  ///
  /// In en, this message translates to:
  /// **'anisotropy'**
  String get fourierAnisotropy;

  /// No description provided for @fourierFlux.
  ///
  /// In en, this message translates to:
  /// **'spectral flux'**
  String get fourierFlux;

  /// No description provided for @fourierViewportAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Finite numerical base-field analysis of the current viewport.'**
  String get fourierViewportAnalysis;

  /// No description provided for @fourierBaseFieldNote.
  ///
  /// In en, this message translates to:
  /// **'Analysis replays the visible renderer\'s effective base field. Fluid, morph, celebration, and interface overlays are excluded.'**
  String get fourierBaseFieldNote;

  /// No description provided for @compareDivider.
  ///
  /// In en, this message translates to:
  /// **'Comparison divider'**
  String get compareDivider;

  /// No description provided for @fourierSpatialPane.
  ///
  /// In en, this message translates to:
  /// **'Rendered spatial base field'**
  String get fourierSpatialPane;

  /// No description provided for @fourierSpectrumPane.
  ///
  /// In en, this message translates to:
  /// **'Sampled Fourier magnitude'**
  String get fourierSpectrumPane;

  /// No description provided for @uncertaintyLabTitle.
  ///
  /// In en, this message translates to:
  /// **'Fractal Uncertainty Lab'**
  String get uncertaintyLabTitle;

  /// No description provided for @uncertaintyLabIntro.
  ///
  /// In en, this message translates to:
  /// **'Estimate how strongly a finite signal can remain concentrated in both selected spatial and Fourier masks. Spectrum coordinates are finite grid frequencies, not audible Hertz.'**
  String get uncertaintyLabIntro;

  /// No description provided for @uncertaintyExperiment.
  ///
  /// In en, this message translates to:
  /// **'Experiment'**
  String get uncertaintyExperiment;

  /// No description provided for @uncertaintyProductDust.
  ///
  /// In en, this message translates to:
  /// **'Middle-thirds product dust'**
  String get uncertaintyProductDust;

  /// No description provided for @uncertaintySierpinski.
  ///
  /// In en, this message translates to:
  /// **'Sierpiński carpet'**
  String get uncertaintySierpinski;

  /// No description provided for @uncertaintyOrthogonalLines.
  ///
  /// In en, this message translates to:
  /// **'Orthogonal line pair'**
  String get uncertaintyOrthogonalLines;

  /// No description provided for @uncertaintyLineObstruction.
  ///
  /// In en, this message translates to:
  /// **'Known orthogonal-line obstruction'**
  String get uncertaintyLineObstruction;

  /// No description provided for @uncertaintyLineObstructionExplanation.
  ///
  /// In en, this message translates to:
  /// **'Ball porosity alone does not exclude straight frequency highways. Cohen’s higher-dimensional theorem assumes physical-space ball porosity and frequency-space line porosity across the relevant scales.'**
  String get uncertaintyLineObstructionExplanation;

  /// No description provided for @uncertaintyRecursionDepth.
  ///
  /// In en, this message translates to:
  /// **'Recursion depth'**
  String get uncertaintyRecursionDepth;

  /// No description provided for @uncertaintyBaseGrid.
  ///
  /// In en, this message translates to:
  /// **'Base 3 grid'**
  String get uncertaintyBaseGrid;

  /// No description provided for @uncertaintySpatialMask.
  ///
  /// In en, this message translates to:
  /// **'Spatial mask X'**
  String get uncertaintySpatialMask;

  /// No description provided for @uncertaintyFourierMask.
  ///
  /// In en, this message translates to:
  /// **'Fourier mask Y'**
  String get uncertaintyFourierMask;

  /// No description provided for @uncertaintyOccupiedCells.
  ///
  /// In en, this message translates to:
  /// **'occupied cells'**
  String get uncertaintyOccupiedCells;

  /// No description provided for @uncertaintyTotalCells.
  ///
  /// In en, this message translates to:
  /// **'total cells'**
  String get uncertaintyTotalCells;

  /// No description provided for @uncertaintyEstimating.
  ///
  /// In en, this message translates to:
  /// **'Estimating…'**
  String get uncertaintyEstimating;

  /// No description provided for @uncertaintyRun.
  ///
  /// In en, this message translates to:
  /// **'Run finite experiment'**
  String get uncertaintyRun;

  /// No description provided for @uncertaintyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Experiment unavailable'**
  String get uncertaintyUnavailable;

  /// No description provided for @uncertaintyEstimatedNorm.
  ///
  /// In en, this message translates to:
  /// **'Estimated restricted Fourier norm'**
  String get uncertaintyEstimatedNorm;

  /// No description provided for @uncertaintyRetainedEnergy.
  ///
  /// In en, this message translates to:
  /// **'Estimated maximum retained energy'**
  String get uncertaintyRetainedEnergy;

  /// No description provided for @uncertaintyWorstLeakage.
  ///
  /// In en, this message translates to:
  /// **'Estimated minimum leakage'**
  String get uncertaintyWorstLeakage;

  /// No description provided for @uncertaintyHilbertSchmidt.
  ///
  /// In en, this message translates to:
  /// **'Hilbert–Schmidt bound'**
  String get uncertaintyHilbertSchmidt;

  /// No description provided for @uncertaintyConvergenceResidual.
  ///
  /// In en, this message translates to:
  /// **'Convergence residual'**
  String get uncertaintyConvergenceResidual;

  /// No description provided for @uncertaintyAfterIterations.
  ///
  /// In en, this message translates to:
  /// **'after iterations'**
  String get uncertaintyAfterIterations;

  /// No description provided for @uncertaintyConverged.
  ///
  /// In en, this message translates to:
  /// **'converged'**
  String get uncertaintyConverged;

  /// No description provided for @uncertaintyNotConverged.
  ///
  /// In en, this message translates to:
  /// **'not converged'**
  String get uncertaintyNotConverged;

  /// No description provided for @uncertaintyFiniteEstimate.
  ///
  /// In en, this message translates to:
  /// **'Finite empirical estimate.'**
  String get uncertaintyFiniteEstimate;

  /// No description provided for @shareToSocialTargets.
  ///
  /// In en, this message translates to:
  /// **'Share to X / Reddit'**
  String get shareToSocialTargets;

  /// No description provided for @tooltipShareImage.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get tooltipShareImage;

  /// No description provided for @wallpaperTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get wallpaperTitle;

  /// No description provided for @wallpaperAndroidNote.
  ///
  /// In en, this message translates to:
  /// **'Exports at your device’s native resolution and sets it as wallpaper.'**
  String get wallpaperAndroidNote;

  /// No description provided for @wallpaperIosNote.
  ///
  /// In en, this message translates to:
  /// **'iOS doesn’t allow apps to set wallpapers directly. We’ll save the image to Photos so you can set it from there.'**
  String get wallpaperIosNote;

  /// No description provided for @wallpaperTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get wallpaperTarget;

  /// No description provided for @wallpaperTargetHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get wallpaperTargetHome;

  /// No description provided for @wallpaperTargetLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get wallpaperTargetLock;

  /// No description provided for @wallpaperTargetBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get wallpaperTargetBoth;

  /// No description provided for @wallpaperPresets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get wallpaperPresets;

  /// No description provided for @wallpaperPresetPlain.
  ///
  /// In en, this message translates to:
  /// **'Plain'**
  String get wallpaperPresetPlain;

  /// No description provided for @wallpaperPresetHome.
  ///
  /// In en, this message translates to:
  /// **'Home optimized'**
  String get wallpaperPresetHome;

  /// No description provided for @wallpaperPresetLock.
  ///
  /// In en, this message translates to:
  /// **'Lock optimized'**
  String get wallpaperPresetLock;

  /// No description provided for @wallpaperSaveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get wallpaperSaveCopy;

  /// No description provided for @wallpaperSaveCopySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Also saves a copy to your gallery.'**
  String get wallpaperSaveCopySubtitle;

  /// No description provided for @wallpaperApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get wallpaperApply;

  /// No description provided for @wallpaperApplied.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper ready'**
  String get wallpaperApplied;

  /// No description provided for @wallpaperSavedToPhotos.
  ///
  /// In en, this message translates to:
  /// **'Saved to Photos'**
  String get wallpaperSavedToPhotos;

  /// No description provided for @wallpaperFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t apply wallpaper'**
  String get wallpaperFailed;

  /// No description provided for @wallpaperAppliedCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper ready, but the copy couldn’t be saved'**
  String get wallpaperAppliedCopyFailed;

  /// No description provided for @wallpaperCopySavedAppFolderOnly.
  ///
  /// In en, this message translates to:
  /// **'The copy was saved in the app folder only.'**
  String get wallpaperCopySavedAppFolderOnly;

  /// The error is a localized recovery instruction.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t apply wallpaper: {error}'**
  String wallpaperFailedWithError(String error);

  /// No description provided for @presetDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get presetDefault;

  /// No description provided for @presetClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get presetClassic;

  /// No description provided for @presetSoftGlow.
  ///
  /// In en, this message translates to:
  /// **'Soft Glow'**
  String get presetSoftGlow;

  /// No description provided for @presetPsychedelic.
  ///
  /// In en, this message translates to:
  /// **'Psychedelic'**
  String get presetPsychedelic;

  /// No description provided for @presetDeepBloom.
  ///
  /// In en, this message translates to:
  /// **'Deep Bloom'**
  String get presetDeepBloom;

  /// No description provided for @tooltipExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get tooltipExpand;

  /// No description provided for @tooltipCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get tooltipCollapse;

  /// No description provided for @tooltipPreviousParameter.
  ///
  /// In en, this message translates to:
  /// **'Previous parameter'**
  String get tooltipPreviousParameter;

  /// No description provided for @tooltipNextParameter.
  ///
  /// In en, this message translates to:
  /// **'Next parameter'**
  String get tooltipNextParameter;

  /// No description provided for @errorOverlayNotReady.
  ///
  /// In en, this message translates to:
  /// **'Overlay not ready'**
  String get errorOverlayNotReady;

  /// No description provided for @errorCameraNotReady.
  ///
  /// In en, this message translates to:
  /// **'Camera not ready'**
  String get errorCameraNotReady;

  /// No description provided for @shaderLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load shader'**
  String get shaderLoadFailed;

  /// No description provided for @contextMenuResetView.
  ///
  /// In en, this message translates to:
  /// **'Reset View'**
  String get contextMenuResetView;

  /// No description provided for @contextMenuOpenControls.
  ///
  /// In en, this message translates to:
  /// **'Open Controls'**
  String get contextMenuOpenControls;

  /// No description provided for @contextMenuOpenPresets.
  ///
  /// In en, this message translates to:
  /// **'Open Presets'**
  String get contextMenuOpenPresets;

  /// No description provided for @contextMenuRandomize.
  ///
  /// In en, this message translates to:
  /// **'Randomize'**
  String get contextMenuRandomize;

  /// No description provided for @contextMenuExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get contextMenuExport;

  /// No description provided for @gestureDoubleTapReset.
  ///
  /// In en, this message translates to:
  /// **'View reset'**
  String get gestureDoubleTapReset;

  /// No description provided for @exportActionSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get exportActionSaveImage;

  /// No description provided for @exportActionSaveAndShare.
  ///
  /// In en, this message translates to:
  /// **'Save & share'**
  String get exportActionSaveAndShare;

  /// No description provided for @exportSaveLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Saves to Pictures/FractalForge. No storage permission prompt.'**
  String get exportSaveLocationHint;

  /// No description provided for @exportSaveFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Saves to {path}'**
  String exportSaveFolderHint(String path);

  /// No description provided for @exportChooseFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Choose or confirm a folder when saving.'**
  String get exportChooseFolderHint;

  /// No description provided for @exportFormatFallbackPng.
  ///
  /// In en, this message translates to:
  /// **'PNG fallback'**
  String get exportFormatFallbackPng;

  /// No description provided for @exportSavedShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Export saved. Sharing did not open; try sharing the saved image from Photos.'**
  String get exportSavedShareFailed;

  /// No description provided for @accessibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get accessibilityTitle;

  /// No description provided for @accessibilityHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High Contrast'**
  String get accessibilityHighContrast;

  /// No description provided for @accessibilityHighContrastHint.
  ///
  /// In en, this message translates to:
  /// **'Use bright colors with maximum contrast'**
  String get accessibilityHighContrastHint;

  /// No description provided for @accessibilityReducedMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduced Motion'**
  String get accessibilityReducedMotion;

  /// No description provided for @accessibilityReducedMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Minimize animations and transitions'**
  String get accessibilityReducedMotionHint;

  /// No description provided for @accessibilityLargeTargets.
  ///
  /// In en, this message translates to:
  /// **'Large Touch Targets'**
  String get accessibilityLargeTargets;

  /// No description provided for @accessibilityLargeTargetsHint.
  ///
  /// In en, this message translates to:
  /// **'Increase size of interactive elements'**
  String get accessibilityLargeTargetsHint;

  /// No description provided for @accessibilityZoomButtons.
  ///
  /// In en, this message translates to:
  /// **'Zoom Buttons'**
  String get accessibilityZoomButtons;

  /// No description provided for @accessibilityZoomButtonsHint.
  ///
  /// In en, this message translates to:
  /// **'Show zoom in and zoom out buttons in the fractal viewer'**
  String get accessibilityZoomButtonsHint;

  /// No description provided for @accessibilityZoomSizeComparison.
  ///
  /// In en, this message translates to:
  /// **'Zoom Size Comparison'**
  String get accessibilityZoomSizeComparison;

  /// No description provided for @accessibilityZoomSizeComparisonHint.
  ///
  /// In en, this message translates to:
  /// **'Compare the 2D view with familiar sizes, assuming the starting view is one metre wide.'**
  String get accessibilityZoomSizeComparisonHint;

  /// Compact power-of-ten zoom. The exponent contains superscript digits.
  ///
  /// In en, this message translates to:
  /// **'10{exponent}×'**
  String viewerZoomPower(String exponent);

  /// Spoken power-of-ten zoom. The exponent is an ordinary number.
  ///
  /// In en, this message translates to:
  /// **'Zoom about 10 to the power of {exponent}.'**
  String viewerZoomPowerSpoken(int exponent);

  /// Hypothetical width for a 2D zoom decade, using a one-metre opening view.
  ///
  /// In en, this message translates to:
  /// **'If the starting view were 1 metre wide, this view would be about {size, select, metre{one metre wide} tenCentimetres{as wide as ten centimetres on a ruler} centimetre{as wide as one centimetre on a ruler} millimetre{as wide as the gap between millimetre marks on a ruler} hair{the width of a human hair} redBloodCell{the width of a red blood cell} bacterium{the width of a bacterium} influenzaVirus{the width of a flu virus} antibody{the width of an antibody} glucoseMolecule{the width of a glucose molecule} hydrogenAtom{the width of a hydrogen atom} tenthOfAtom{a tenth of the width of a hydrogen atom} other{a hundredth of the width of a hydrogen atom}}.'**
  String viewerZoomSizeComparison(String size);

  /// No description provided for @accessibilityScreenReaderActive.
  ///
  /// In en, this message translates to:
  /// **'Screen reader is active'**
  String get accessibilityScreenReaderActive;

  /// No description provided for @accessibilitySystemReducedMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduced motion is enabled at system level'**
  String get accessibilitySystemReducedMotion;

  /// No description provided for @accessibilitySystemHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast is enabled at system level'**
  String get accessibilitySystemHighContrast;

  /// No description provided for @soundEffectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects'**
  String get soundEffectsTitle;

  /// No description provided for @soundEffectsEnabled.
  ///
  /// In en, this message translates to:
  /// **'UI Sounds'**
  String get soundEffectsEnabled;

  /// No description provided for @soundEffectsEnabledHint.
  ///
  /// In en, this message translates to:
  /// **'Play subtle sounds for button taps and transitions'**
  String get soundEffectsEnabledHint;

  /// No description provided for @soundEffectsVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get soundEffectsVolume;

  /// No description provided for @semanticFractalViewer.
  ///
  /// In en, this message translates to:
  /// **'Interactive fractal viewer. Pinch to zoom, drag to pan.'**
  String get semanticFractalViewer;

  /// No description provided for @semanticFractalCard.
  ///
  /// In en, this message translates to:
  /// **'{name} fractal, {dimension}'**
  String semanticFractalCard(Object name, Object dimension);

  /// Accessible label for the copy of a catalog card in the Start here section; the same fractal also appears in its family section.
  ///
  /// In en, this message translates to:
  /// **'{name} fractal, {dimension}, in Start here'**
  String semanticFractalCardStartHere(String name, String dimension);

  /// No description provided for @semanticSlider.
  ///
  /// In en, this message translates to:
  /// **'{label} slider. Current value: {value}. Minimum: {min}, Maximum: {max}'**
  String semanticSlider(Object label, Object value, Object min, Object max);

  /// No description provided for @semanticNavExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore tab. Browse fractal catalog.'**
  String get semanticNavExplore;

  /// No description provided for @semanticBackButton.
  ///
  /// In en, this message translates to:
  /// **'Go back to previous screen'**
  String get semanticBackButton;

  /// No description provided for @semanticCloseButton.
  ///
  /// In en, this message translates to:
  /// **'Close this dialog'**
  String get semanticCloseButton;

  /// No description provided for @semanticSearchField.
  ///
  /// In en, this message translates to:
  /// **'Search fractals by name'**
  String get semanticSearchField;

  /// No description provided for @semanticExportButton.
  ///
  /// In en, this message translates to:
  /// **'Export current fractal as image'**
  String get semanticExportButton;

  /// No description provided for @semanticControlsButton.
  ///
  /// In en, this message translates to:
  /// **'Open fractal parameter controls'**
  String get semanticControlsButton;

  /// No description provided for @semanticPresetsButton.
  ///
  /// In en, this message translates to:
  /// **'Open saved presets'**
  String get semanticPresetsButton;

  /// No description provided for @semanticRandomizeButton.
  ///
  /// In en, this message translates to:
  /// **'Randomize all fractal parameters'**
  String get semanticRandomizeButton;

  /// No description provided for @semanticResetViewButton.
  ///
  /// In en, this message translates to:
  /// **'Reset view to default position'**
  String get semanticResetViewButton;

  /// No description provided for @semanticResetParamsButton.
  ///
  /// In en, this message translates to:
  /// **'Reset all parameters to defaults'**
  String get semanticResetParamsButton;

  /// No description provided for @semanticZoomLevel.
  ///
  /// In en, this message translates to:
  /// **'Zoom level: {percent} percent'**
  String semanticZoomLevel(Object percent);

  /// No description provided for @semanticLoadingShaders.
  ///
  /// In en, this message translates to:
  /// **'Loading fractal shaders, please wait'**
  String get semanticLoadingShaders;

  /// No description provided for @semanticExportProgress.
  ///
  /// In en, this message translates to:
  /// **'Exporting image, {percent} percent complete'**
  String semanticExportProgress(Object percent);

  /// No description provided for @announceFractalLoaded.
  ///
  /// In en, this message translates to:
  /// **'{name} fractal loaded'**
  String announceFractalLoaded(Object name);

  /// No description provided for @announcePresetApplied.
  ///
  /// In en, this message translates to:
  /// **'Preset {name} applied'**
  String announcePresetApplied(Object name);

  /// No description provided for @announceExportComplete.
  ///
  /// In en, this message translates to:
  /// **'Export complete'**
  String get announceExportComplete;

  /// No description provided for @announceViewReset.
  ///
  /// In en, this message translates to:
  /// **'View reset to default'**
  String get announceViewReset;

  /// No description provided for @announceParamsRandomized.
  ///
  /// In en, this message translates to:
  /// **'Parameters randomized'**
  String get announceParamsRandomized;

  /// Screen reader heading on first launch. Fractal Forge is the app name.
  ///
  /// In en, this message translates to:
  /// **'Fractal Forge splash screen'**
  String get semanticSplashScreen;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Explore infinite mathematical patterns'**
  String get splashTagline;

  /// No description provided for @semanticOnboardingProgress.
  ///
  /// In en, this message translates to:
  /// **'Onboarding progress, step {step} of {total}'**
  String semanticOnboardingProgress(Object step, Object total);

  /// No description provided for @tooltipExitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen view'**
  String get tooltipExitFullscreen;

  /// No description provided for @announceEnteredFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Entered fullscreen view'**
  String get announceEnteredFullscreen;

  /// No description provided for @announceExitedFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exited fullscreen view'**
  String get announceExitedFullscreen;

  /// No description provided for @shareViewLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Share view link'**
  String get shareViewLinkTitle;

  /// No description provided for @shareViewLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Send an interactive view that others can open and explore. To share an image, use Export image.'**
  String get shareViewLinkDescription;

  /// No description provided for @shareViewLinkCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get shareViewLinkCopy;

  /// No description provided for @shareViewLinkShare.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get shareViewLinkShare;

  /// The action is the localized copy or share button label. The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'{action} failed: {error}'**
  String shareViewLinkFailed(String action, String error);

  /// No description provided for @shareViewLinkPreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Preview unavailable'**
  String get shareViewLinkPreviewUnavailable;

  /// No description provided for @shareFullLinkShow.
  ///
  /// In en, this message translates to:
  /// **'Show full link'**
  String get shareFullLinkShow;

  /// No description provided for @shareFullLinkHide.
  ///
  /// In en, this message translates to:
  /// **'Hide full link'**
  String get shareFullLinkHide;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Fractal'**
  String get shareTitle;

  /// No description provided for @shareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check out this {fractalName} fractal I created!'**
  String shareSubtitle(Object fractalName);

  /// No description provided for @tooltipShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get tooltipShare;

  /// No description provided for @shareExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Share & export'**
  String get shareExportTitle;

  /// No description provided for @shareLinkAction.
  ///
  /// In en, this message translates to:
  /// **'Copy view link'**
  String get shareLinkAction;

  /// No description provided for @actionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get actionCopy;

  /// No description provided for @actionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get actionShare;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get linkCopied;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'Check out this {fractalName} fractal! {link}'**
  String shareMessage(Object fractalName, Object link);

  /// No description provided for @shareSubject.
  ///
  /// In en, this message translates to:
  /// **'{fractalName} Fractal - Flutter Fractals'**
  String shareSubject(Object fractalName);

  /// No description provided for @videoExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Video'**
  String get videoExportTitle;

  /// No description provided for @videoPresetQuickGif.
  ///
  /// In en, this message translates to:
  /// **'Quick GIF'**
  String get videoPresetQuickGif;

  /// No description provided for @videoPresetSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get videoPresetSocial;

  /// No description provided for @videoPresetHighQuality.
  ///
  /// In en, this message translates to:
  /// **'High Quality'**
  String get videoPresetHighQuality;

  /// No description provided for @videoPresetLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop GIF'**
  String get videoPresetLoop;

  /// No description provided for @videoTabAnimation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get videoTabAnimation;

  /// No description provided for @videoTabQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get videoTabQuality;

  /// No description provided for @videoTabAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get videoTabAdvanced;

  /// No description provided for @videoAnimationType.
  ///
  /// In en, this message translates to:
  /// **'Animation Type'**
  String get videoAnimationType;

  /// No description provided for @videoDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get videoDuration;

  /// No description provided for @videoFrames.
  ///
  /// In en, this message translates to:
  /// **'frames'**
  String get videoFrames;

  /// No description provided for @videoZoomFactor.
  ///
  /// In en, this message translates to:
  /// **'Zoom Factor'**
  String get videoZoomFactor;

  /// No description provided for @videoEasing.
  ///
  /// In en, this message translates to:
  /// **'Easing'**
  String get videoEasing;

  /// No description provided for @videoParameterSweep.
  ///
  /// In en, this message translates to:
  /// **'Parameter Sweep'**
  String get videoParameterSweep;

  /// No description provided for @videoSelectParameter.
  ///
  /// In en, this message translates to:
  /// **'Select Parameter'**
  String get videoSelectParameter;

  /// No description provided for @videoSweepStart.
  ///
  /// In en, this message translates to:
  /// **'Start Value'**
  String get videoSweepStart;

  /// No description provided for @videoSweepEnd.
  ///
  /// In en, this message translates to:
  /// **'End Value'**
  String get videoSweepEnd;

  /// Playback alternates between forward and reverse.
  ///
  /// In en, this message translates to:
  /// **'Ping-Pong'**
  String get videoPingPong;

  /// No description provided for @videoPingPongHint.
  ///
  /// In en, this message translates to:
  /// **'Animate back to start value'**
  String get videoPingPongHint;

  /// No description provided for @videoFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get videoFormat;

  /// No description provided for @videoResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get videoResolution;

  /// No description provided for @videoFrameRate.
  ///
  /// In en, this message translates to:
  /// **'Frame Rate'**
  String get videoFrameRate;

  /// No description provided for @videoQualityPreset.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get videoQualityPreset;

  /// No description provided for @videoLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop'**
  String get videoLoop;

  /// No description provided for @videoLoopHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat animation continuously'**
  String get videoLoopHint;

  /// No description provided for @videoWatermark.
  ///
  /// In en, this message translates to:
  /// **'Add Watermark'**
  String get videoWatermark;

  /// No description provided for @videoWatermarkHint.
  ///
  /// In en, this message translates to:
  /// **'Add \'Flutter Fractals\' branding'**
  String get videoWatermarkHint;

  /// No description provided for @videoEstimatedOutput.
  ///
  /// In en, this message translates to:
  /// **'Estimated Output'**
  String get videoEstimatedOutput;

  /// No description provided for @videoTotalFrames.
  ///
  /// In en, this message translates to:
  /// **'Total Frames'**
  String get videoTotalFrames;

  /// No description provided for @videoEstimatedSize.
  ///
  /// In en, this message translates to:
  /// **'Est. File Size'**
  String get videoEstimatedSize;

  /// No description provided for @videoExportNow.
  ///
  /// In en, this message translates to:
  /// **'Export Video'**
  String get videoExportNow;

  /// No description provided for @videoExporting.
  ///
  /// In en, this message translates to:
  /// **'Exporting video...'**
  String get videoExporting;

  /// No description provided for @videoExportProgress.
  ///
  /// In en, this message translates to:
  /// **'Rendering frame {current} of {total}'**
  String videoExportProgress(Object current, Object total);

  /// No description provided for @videoExportComplete.
  ///
  /// In en, this message translates to:
  /// **'Video exported successfully'**
  String get videoExportComplete;

  /// The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'Video export failed: {error}'**
  String videoExportFailed(String error);

  /// No description provided for @tooltipExportVideo.
  ///
  /// In en, this message translates to:
  /// **'Export Video'**
  String get tooltipExportVideo;

  /// No description provided for @tooltipOpenHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tooltipOpenHistory;

  /// Live semantics announcement while auto-pilot yields to manual zoom alignment
  ///
  /// In en, this message translates to:
  /// **'Auto-pilot paused. Align zoom with the center crosshair.'**
  String get autoPilotAlignmentLabel;

  /// No description provided for @autoExploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Explore'**
  String get autoExploreTitle;

  /// No description provided for @autoExploreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically discover interesting areas'**
  String get autoExploreSubtitle;

  /// No description provided for @autoExplorePausedUserCorrection.
  ///
  /// In en, this message translates to:
  /// **'Auto-pilot paused while you adjust the view.'**
  String get autoExplorePausedUserCorrection;

  /// No description provided for @autoExploreZoomOnlyDescription.
  ///
  /// In en, this message translates to:
  /// **'Auto Explore pans toward detail in 2D fractals. In 3D, it only zooms.'**
  String get autoExploreZoomOnlyDescription;

  /// No description provided for @autoExploreMiniCopyTitle.
  ///
  /// In en, this message translates to:
  /// **'Dive to a mini copy'**
  String get autoExploreMiniCopyTitle;

  /// No description provided for @autoExploreMiniCopyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not plan a mini copy dive. Zoom out and try again, or turn off mini copy dives.'**
  String get autoExploreMiniCopyUnavailable;

  /// No description provided for @autoExploreContinueTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue to next fractal'**
  String get autoExploreContinueTitle;

  /// No description provided for @autoExploreContinueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore a random fractal after each dive.'**
  String get autoExploreContinueSubtitle;

  /// No description provided for @autoExploreTourLength.
  ///
  /// In en, this message translates to:
  /// **'Tour length'**
  String get autoExploreTourLength;

  /// No description provided for @autoExploreEndlessTour.
  ///
  /// In en, this message translates to:
  /// **'Endless'**
  String get autoExploreEndlessTour;

  /// No description provided for @autoExploreTourFinished.
  ///
  /// In en, this message translates to:
  /// **'Tour finished'**
  String get autoExploreTourFinished;

  /// No description provided for @autoExploreContinueTour.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get autoExploreContinueTour;

  /// No description provided for @actionResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get actionResume;

  /// No description provided for @tooltipStartExplore.
  ///
  /// In en, this message translates to:
  /// **'Start auto-explore'**
  String get tooltipStartExplore;

  /// No description provided for @tooltipPauseExplore.
  ///
  /// In en, this message translates to:
  /// **'Pause auto-explore'**
  String get tooltipPauseExplore;

  /// No description provided for @statusIdle.
  ///
  /// In en, this message translates to:
  /// **'Ready to explore'**
  String get statusIdle;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusExploring.
  ///
  /// In en, this message translates to:
  /// **'Exploring...'**
  String get statusExploring;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedLabel;

  /// No description provided for @speedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get speedSlow;

  /// No description provided for @speedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get speedFast;

  /// No description provided for @actionPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get actionPlay;

  /// No description provided for @actionPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get actionPause;

  /// No description provided for @actionStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get actionStop;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historyPosition.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String historyPosition(Object current, Object total);

  /// No description provided for @historyGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get historyGoBack;

  /// No description provided for @historyGoForward.
  ///
  /// In en, this message translates to:
  /// **'Go forward'**
  String get historyGoForward;

  /// No description provided for @historyTabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTabHistory;

  /// No description provided for @historyTabFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get historyTabFavorites;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start exploring fractals to build your history'**
  String get historyEmptySubtitle;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save your favorite views to access them quickly'**
  String get favoritesEmptySubtitle;

  /// No description provided for @saveFavoriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Favorite'**
  String get saveFavoriteTitle;

  /// No description provided for @favoritePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for this view'**
  String get favoritePlaceholder;

  /// No description provided for @buttonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get buttonCancel;

  /// No description provided for @buttonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get buttonSave;

  /// No description provided for @renameFavoriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Favorite'**
  String get renameFavoriteTitle;

  /// No description provided for @deleteFavoriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Favorite'**
  String get deleteFavoriteTitle;

  /// No description provided for @deleteFavoriteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This cannot be undone.'**
  String deleteFavoriteMessage(Object name);

  /// No description provided for @buttonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get buttonDelete;

  /// No description provided for @alreadyFavorite.
  ///
  /// In en, this message translates to:
  /// **'Already saved'**
  String get alreadyFavorite;

  /// No description provided for @saveAsFavorite.
  ///
  /// In en, this message translates to:
  /// **'Save as favorite'**
  String get saveAsFavorite;

  /// No description provided for @disable3dMessage.
  ///
  /// In en, this message translates to:
  /// **'3D fractals are disabled on this device.\n(Mandelbulb shader load stalls.)'**
  String get disable3dMessage;

  /// No description provided for @deepZoomCpuFallback.
  ///
  /// In en, this message translates to:
  /// **'Deep Zoom — tap for CPU precision'**
  String get deepZoomCpuFallback;

  /// No description provided for @rendererAuto.
  ///
  /// In en, this message translates to:
  /// **'Renderer preference: Auto'**
  String get rendererAuto;

  /// No description provided for @rendererCpu.
  ///
  /// In en, this message translates to:
  /// **'Renderer preference: CPU only'**
  String get rendererCpu;

  /// No description provided for @rendererGpu.
  ///
  /// In en, this message translates to:
  /// **'Renderer preference: GPU only (debug)'**
  String get rendererGpu;

  /// No description provided for @tooltipGpuDebug.
  ///
  /// In en, this message translates to:
  /// **'GPU debug report'**
  String get tooltipGpuDebug;

  /// No description provided for @tooltipRandomFractal.
  ///
  /// In en, this message translates to:
  /// **'Random Fractal'**
  String get tooltipRandomFractal;

  /// No description provided for @deletePresetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Preset'**
  String get deletePresetTitle;

  /// No description provided for @deletePresetMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This cannot be undone.'**
  String deletePresetMessage(Object name);

  /// No description provided for @presetDeleted.
  ///
  /// In en, this message translates to:
  /// **'Preset deleted'**
  String get presetDeleted;

  /// No description provided for @presetDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete preset'**
  String get presetDeleteFailed;

  /// No description provided for @renamePresetTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Preset'**
  String get renamePresetTitle;

  /// No description provided for @renamePresetHint.
  ///
  /// In en, this message translates to:
  /// **'New preset name'**
  String get renamePresetHint;

  /// No description provided for @presetRenamed.
  ///
  /// In en, this message translates to:
  /// **'Preset renamed'**
  String get presetRenamed;

  /// No description provided for @presetRenameFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t rename preset'**
  String get presetRenameFailed;

  /// No description provided for @tooltipDeletePreset.
  ///
  /// In en, this message translates to:
  /// **'Delete preset'**
  String get tooltipDeletePreset;

  /// No description provided for @tooltipRenamePreset.
  ///
  /// In en, this message translates to:
  /// **'Rename preset'**
  String get tooltipRenamePreset;

  /// No description provided for @quickActionSaveLocation.
  ///
  /// In en, this message translates to:
  /// **'Save location'**
  String get quickActionSaveLocation;

  /// No description provided for @quickActionOpenPresets.
  ///
  /// In en, this message translates to:
  /// **'Open presets'**
  String get quickActionOpenPresets;

  /// No description provided for @quickActionRandomFractal.
  ///
  /// In en, this message translates to:
  /// **'Random fractal'**
  String get quickActionRandomFractal;

  /// No description provided for @quickActionBackInHistory.
  ///
  /// In en, this message translates to:
  /// **'Back in view history'**
  String get quickActionBackInHistory;

  /// No description provided for @quickActionForwardInHistory.
  ///
  /// In en, this message translates to:
  /// **'Forward in view history'**
  String get quickActionForwardInHistory;

  /// No description provided for @quickActionRendererMode.
  ///
  /// In en, this message translates to:
  /// **'Renderer mode'**
  String get quickActionRendererMode;

  /// No description provided for @quickActionViewLogs.
  ///
  /// In en, this message translates to:
  /// **'View logs'**
  String get quickActionViewLogs;

  /// No description provided for @quickActionGpuDebugReport.
  ///
  /// In en, this message translates to:
  /// **'GPU debug report'**
  String get quickActionGpuDebugReport;

  /// No description provided for @debugReportOpenShaderLab.
  ///
  /// In en, this message translates to:
  /// **'Open Shader Lab'**
  String get debugReportOpenShaderLab;

  /// No description provided for @debugReportCopyJson.
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get debugReportCopyJson;

  /// No description provided for @rendererBackendTitle.
  ///
  /// In en, this message translates to:
  /// **'Renderer Backend'**
  String get rendererBackendTitle;

  /// No description provided for @rendererBackendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how fractals are rendered. Auto is recommended.'**
  String get rendererBackendSubtitle;

  /// No description provided for @rendererBackendAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get rendererBackendAuto;

  /// No description provided for @rendererBackendAutoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use GPU when healthy; fall back to CPU when needed.'**
  String get rendererBackendAutoSubtitle;

  /// No description provided for @rendererBackendCpuOnly.
  ///
  /// In en, this message translates to:
  /// **'CPU only (stable)'**
  String get rendererBackendCpuOnly;

  /// No description provided for @rendererBackendCpuOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Always use the stable CPU renderer.'**
  String get rendererBackendCpuOnlySubtitle;

  /// No description provided for @rendererBackendGpuOnly.
  ///
  /// In en, this message translates to:
  /// **'GPU only (debug)'**
  String get rendererBackendGpuOnly;

  /// No description provided for @rendererBackendGpuOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Always try GPU rendering. May show black/invalid output on some devices.'**
  String get rendererBackendGpuOnlySubtitle;

  /// No description provided for @cpuFallbackTryGpu.
  ///
  /// In en, this message translates to:
  /// **'Try GPU'**
  String get cpuFallbackTryGpu;

  /// No description provided for @cpuFallbackReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get cpuFallbackReport;

  /// No description provided for @cpuFallbackBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'CPU fallback enabled (GPU output appeared black).'**
  String get cpuFallbackBannerMessage;

  /// No description provided for @looperTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera looper'**
  String get looperTitle;

  /// No description provided for @looperKeyframeLoop.
  ///
  /// In en, this message translates to:
  /// **'A/B loop'**
  String get looperKeyframeLoop;

  /// No description provided for @looperSeamlessZoom.
  ///
  /// In en, this message translates to:
  /// **'Seamless zoom'**
  String get looperSeamlessZoom;

  /// No description provided for @looperSuggestMiniCopy.
  ///
  /// In en, this message translates to:
  /// **'Use a mini copy for B'**
  String get looperSuggestMiniCopy;

  /// No description provided for @looperMiniCopyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No deeper mini copy found. Set B manually or try a wider view for A.'**
  String get looperMiniCopyUnavailable;

  /// No description provided for @looperSeamlessDeeperB.
  ///
  /// In en, this message translates to:
  /// **'Zoom in farther, then set B again.'**
  String get looperSeamlessDeeperB;

  /// No description provided for @looperSeamlessUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Seamless zoom needs a shader-based 2D view. Use the A/B loop for this view.'**
  String get looperSeamlessUnsupported;

  /// No description provided for @looperCrossfade.
  ///
  /// In en, this message translates to:
  /// **'Seam crossfade'**
  String get looperCrossfade;

  /// No description provided for @looperCloseMatch.
  ///
  /// In en, this message translates to:
  /// **'Close match'**
  String get looperCloseMatch;

  /// No description provided for @looperPartialMatch.
  ///
  /// In en, this message translates to:
  /// **'Partial match'**
  String get looperPartialMatch;

  /// No description provided for @looperPoorMatch.
  ///
  /// In en, this message translates to:
  /// **'Poor match'**
  String get looperPoorMatch;

  /// No description provided for @looperSimilaritySemantics.
  ///
  /// In en, this message translates to:
  /// **'{match}. Mean greyscale difference: {difference} out of 255.'**
  String looperSimilaritySemantics(String match, double difference);

  /// No description provided for @looperSimilarityPending.
  ///
  /// In en, this message translates to:
  /// **'Checking the match…'**
  String get looperSimilarityPending;

  /// No description provided for @looperSimilarityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Match estimate unavailable.'**
  String get looperSimilarityUnavailable;

  /// No description provided for @looperGifSummary.
  ///
  /// In en, this message translates to:
  /// **'GIF · {duration} · Repeats forever'**
  String looperGifSummary(String duration);

  /// No description provided for @looperSeamlessCpuPrecision.
  ///
  /// In en, this message translates to:
  /// **'This zoom needs a CPU renderer. Choose shallower keyframes or use the A/B loop.'**
  String get looperSeamlessCpuPrecision;

  /// No description provided for @looperCrossfadeValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String looperCrossfadeValue(int percent);

  /// No description provided for @looperSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save camera + parameter keyframes, then preview or export a looping GIF. Max 15s.'**
  String get looperSubtitle;

  /// No description provided for @looperSetStartHint.
  ///
  /// In en, this message translates to:
  /// **'Move to a starting view, then set A.'**
  String get looperSetStartHint;

  /// No description provided for @looperSetEndHint.
  ///
  /// In en, this message translates to:
  /// **'Move to the next view, then set B.'**
  String get looperSetEndHint;

  /// No description provided for @looperIdenticalKeyframes.
  ///
  /// In en, this message translates to:
  /// **'All keyframes are the same. Move the view or change a parameter, then set B again.'**
  String get looperIdenticalKeyframes;

  /// No description provided for @looperReadyStatus.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 keyframe ready} other{{count} keyframes ready}}. Preview the loop or export it.'**
  String looperReadyStatus(int count);

  /// No description provided for @looperSetA.
  ///
  /// In en, this message translates to:
  /// **'Set A'**
  String get looperSetA;

  /// No description provided for @looperSetB.
  ///
  /// In en, this message translates to:
  /// **'Set B'**
  String get looperSetB;

  /// No description provided for @looperRandomizePoint.
  ///
  /// In en, this message translates to:
  /// **'Randomize {label}'**
  String looperRandomizePoint(Object label);

  /// No description provided for @looperPointRandomized.
  ///
  /// In en, this message translates to:
  /// **'Keyframe {label}: randomized position, zoom and parameters. Preview is stopped.'**
  String looperPointRandomized(Object label);

  /// No description provided for @looperPointUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Keyframe {label} unchanged: unavailable, invalid, or at its bounds.'**
  String looperPointUnchanged(Object label);

  /// No description provided for @looperAddRandomPoint.
  ///
  /// In en, this message translates to:
  /// **'Add random point'**
  String get looperAddRandomPoint;

  /// No description provided for @looperRandomUnavailableTrajectory.
  ///
  /// In en, this message translates to:
  /// **'Random keyframes are unavailable while trajectory settings are active.'**
  String get looperRandomUnavailableTrajectory;

  /// No description provided for @looperUpdatePoint.
  ///
  /// In en, this message translates to:
  /// **'Update {label}'**
  String looperUpdatePoint(Object label);

  /// No description provided for @looperAddPoint.
  ///
  /// In en, this message translates to:
  /// **'Add {label}'**
  String looperAddPoint(Object label);

  /// No description provided for @looperRemovePoint.
  ///
  /// In en, this message translates to:
  /// **'Remove keyframe {label}'**
  String looperRemovePoint(Object label);

  /// No description provided for @looperDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get looperDuration;

  /// No description provided for @looperDurationValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s / 15s max'**
  String looperDurationValue(Object seconds);

  /// No description provided for @looperSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String looperSeconds(Object seconds);

  /// No description provided for @looperPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get looperPreview;

  /// No description provided for @looperStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get looperStop;

  /// No description provided for @looperExportGif.
  ///
  /// In en, this message translates to:
  /// **'Export GIF'**
  String get looperExportGif;

  /// No description provided for @looperShareLoopTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The loop was too large for the link.'**
  String get looperShareLoopTooLarge;

  /// No description provided for @looperExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Looper GIF exported'**
  String get looperExportSuccess;

  /// The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'Looper GIF export failed: {error}'**
  String looperExportFailed(String error);

  /// No description provided for @looperExportSavedShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Looper GIF saved. Sharing did not open; share the saved file manually.'**
  String get looperExportSavedShareFailed;

  /// No description provided for @shaderErrorTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get shaderErrorTryAgain;

  /// No description provided for @shaderErrorGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get shaderErrorGoBack;

  /// No description provided for @logViewerTitle.
  ///
  /// In en, this message translates to:
  /// **'Log ({filtered}/{total})'**
  String logViewerTitle(Object filtered, Object total);

  /// No description provided for @logExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Log ({count, plural, one{1 entry} other{{count} entries}})'**
  String logExportTitle(int count);

  /// No description provided for @logCopyText.
  ///
  /// In en, this message translates to:
  /// **'Copy Text'**
  String get logCopyText;

  /// No description provided for @logShareText.
  ///
  /// In en, this message translates to:
  /// **'Share Text'**
  String get logShareText;

  /// No description provided for @logShareJson.
  ///
  /// In en, this message translates to:
  /// **'Share JSON'**
  String get logShareJson;

  /// No description provided for @logCopied.
  ///
  /// In en, this message translates to:
  /// **'Log copied to clipboard'**
  String get logCopied;

  /// The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'Share failed: {error}'**
  String logShareFailed(String error);

  /// No description provided for @logFilterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter level'**
  String get logFilterTooltip;

  /// No description provided for @logFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get logFilterAll;

  /// No description provided for @logFilterDebug.
  ///
  /// In en, this message translates to:
  /// **'Debug+'**
  String get logFilterDebug;

  /// No description provided for @logFilterInfo.
  ///
  /// In en, this message translates to:
  /// **'Info+'**
  String get logFilterInfo;

  /// No description provided for @logFilterWarn.
  ///
  /// In en, this message translates to:
  /// **'Warn+'**
  String get logFilterWarn;

  /// Minimum diagnostic severity, not an error notification.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get logFilterError;

  /// No description provided for @logNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No log entries'**
  String get logNoEntries;

  /// No description provided for @logTooltipExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get logTooltipExport;

  /// No description provided for @logTooltipClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get logTooltipClear;

  /// No description provided for @exportSimpleModeHint.
  ///
  /// In en, this message translates to:
  /// **'Simple mode — choose a quick preset, then tap Save image or Save & share.'**
  String get exportSimpleModeHint;

  /// No description provided for @exportCustomizeModeHint.
  ///
  /// In en, this message translates to:
  /// **'Customization enabled — full export controls visible.'**
  String get exportCustomizeModeHint;

  /// The basic export mode, in contrast to advanced options.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get exportButtonSimple;

  /// No description provided for @exportButtonCustomize.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get exportButtonCustomize;

  /// Image file format. Keep the format name unchanged.
  ///
  /// In en, this message translates to:
  /// **'PNG'**
  String get exportFormatPng;

  /// Image file format. Keep the format name unchanged.
  ///
  /// In en, this message translates to:
  /// **'JPG'**
  String get exportFormatJpg;

  /// Image file format. Keep the format name unchanged.
  ///
  /// In en, this message translates to:
  /// **'WebP'**
  String get exportFormatWebp;

  /// No description provided for @homeLinkBusy.
  ///
  /// In en, this message translates to:
  /// **'Finish the current operation, then open the link again.'**
  String get homeLinkBusy;

  /// No description provided for @homeLinkRenderUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'The previous viewer did not finish rendering, so the link was not opened.'**
  String get homeLinkRenderUnconfirmed;

  /// No description provided for @homeOpenLinkAnyway.
  ///
  /// In en, this message translates to:
  /// **'Open link anyway'**
  String get homeOpenLinkAnyway;

  /// No description provided for @homeUnknownFractalType.
  ///
  /// In en, this message translates to:
  /// **'Unknown fractal type: {type}'**
  String homeUnknownFractalType(Object type);

  /// No description provided for @homeFractalCountBadge.
  ///
  /// In en, this message translates to:
  /// **'1113 fractals'**
  String get homeFractalCountBadge;

  /// No description provided for @catalogAllFractals.
  ///
  /// In en, this message translates to:
  /// **'All Fractals'**
  String get catalogAllFractals;

  /// No description provided for @catalogCategoriesScrollForward.
  ///
  /// In en, this message translates to:
  /// **'More categories'**
  String get catalogCategoriesScrollForward;

  /// No description provided for @catalogCategoriesScrollBack.
  ///
  /// In en, this message translates to:
  /// **'Previous categories'**
  String get catalogCategoriesScrollBack;

  /// No description provided for @catalogFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get catalogFilterAll;

  /// No description provided for @catalogFilterSortOrder.
  ///
  /// In en, this message translates to:
  /// **'Sort order'**
  String get catalogFilterSortOrder;

  /// No description provided for @catalogSortByCategory.
  ///
  /// In en, this message translates to:
  /// **'By Category'**
  String get catalogSortByCategory;

  /// No description provided for @catalogSortAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical A-Z'**
  String get catalogSortAlphabetical;

  /// Compact indicator for ascending alphabetical order.
  ///
  /// In en, this message translates to:
  /// **'A-Z'**
  String get catalogSortAlphabeticalShort;

  /// No description provided for @catalogSwitchToList.
  ///
  /// In en, this message translates to:
  /// **'Switch to list view'**
  String get catalogSwitchToList;

  /// No description provided for @catalogSwitchToMiniatures.
  ///
  /// In en, this message translates to:
  /// **'Switch to miniatures'**
  String get catalogSwitchToMiniatures;

  /// No description provided for @catalogSwitchToGrid.
  ///
  /// In en, this message translates to:
  /// **'Switch to grid view'**
  String get catalogSwitchToGrid;

  /// No description provided for @catalogListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get catalogListView;

  /// No description provided for @catalogGridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get catalogGridView;

  /// No description provided for @catalogFeatured.
  ///
  /// In en, this message translates to:
  /// **'FEATURED'**
  String get catalogFeatured;

  /// No description provided for @catalogFilterCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get catalogFilterCategories;

  /// No description provided for @catalogResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get catalogResults;

  /// No description provided for @catalogCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get catalogCategories;

  /// No description provided for @actionClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get actionClearFilters;

  /// No description provided for @historyCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'HERE'**
  String get historyCurrentLocation;

  /// No description provided for @historySaveAsFavorite.
  ///
  /// In en, this message translates to:
  /// **'Save as favorite'**
  String get historySaveAsFavorite;

  /// No description provided for @historyUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get historyUnnamed;

  /// No description provided for @historyRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get historyRename;

  /// No description provided for @historyDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get historyDelete;

  /// No description provided for @navBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get navBack;

  /// No description provided for @navDockZoomOutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get navDockZoomOutTooltip;

  /// No description provided for @navDockZoomInTooltip.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get navDockZoomInTooltip;

  /// No description provided for @viewerSecondaryActionHint.
  ///
  /// In en, this message translates to:
  /// **'Long press or Shift+Enter opens the secondary action.'**
  String get viewerSecondaryActionHint;

  /// No description provided for @viewerSecondaryActionTouchHint.
  ///
  /// In en, this message translates to:
  /// **'Long press opens the secondary action.'**
  String get viewerSecondaryActionTouchHint;

  /// No description provided for @viewerRandomizeShape.
  ///
  /// In en, this message translates to:
  /// **'Randomize shape'**
  String get viewerRandomizeShape;

  /// No description provided for @viewerRandomizeColors.
  ///
  /// In en, this message translates to:
  /// **'Randomize colors'**
  String get viewerRandomizeColors;

  /// No description provided for @viewerRandomizeHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to randomize. Hold to edit.'**
  String get viewerRandomizeHint;

  /// No description provided for @viewerDismissRandomHint.
  ///
  /// In en, this message translates to:
  /// **'Dismiss tip'**
  String get viewerDismissRandomHint;

  /// No description provided for @tooltipFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen view'**
  String get tooltipFullscreen;

  /// No description provided for @semanticSliderAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust from {min} to {max}'**
  String semanticSliderAdjust(Object min, Object max);

  /// No description provided for @semanticSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'{name} section, {count, plural, =1{1 fractal} other{{count} fractals}}'**
  String semanticSectionHeader(Object name, int count);

  /// Accessible label for a catalog filter chip; selection is exposed separately.
  ///
  /// In en, this message translates to:
  /// **'{label} filter, {count, plural, one{1 fractal} other{{count} fractals}}'**
  String semanticCatalogFilterChip(String label, int count);

  /// No description provided for @semanticControlsSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'{title} controls section'**
  String semanticControlsSectionHeader(Object title);

  /// No description provided for @tooltipReportFractal.
  ///
  /// In en, this message translates to:
  /// **'Report fractal'**
  String get tooltipReportFractal;

  /// No description provided for @randomOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Random options'**
  String get randomOptionsTitle;

  /// No description provided for @randomOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle fractals, parameters, or colors. Pick categories.'**
  String get randomOptionsSubtitle;

  /// No description provided for @randomCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Random categories'**
  String get randomCategoriesTitle;

  /// No description provided for @randomCategoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the fractal categories random can pick from.'**
  String get randomCategoriesSubtitle;

  /// No description provided for @randomCategoriesAll.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get randomCategoriesAll;

  /// No description provided for @randomCategoriesRequired.
  ///
  /// In en, this message translates to:
  /// **'Keep at least one category selected.'**
  String get randomCategoriesRequired;

  /// No description provided for @randomOptionsCatalogDescription.
  ///
  /// In en, this message translates to:
  /// **'Switch to another catalog entry.'**
  String get randomOptionsCatalogDescription;

  /// No description provided for @randomOptionsParamsDescription.
  ///
  /// In en, this message translates to:
  /// **'Stay on this fractal and randomize its controls.'**
  String get randomOptionsParamsDescription;

  /// No description provided for @randomOptionsColors.
  ///
  /// In en, this message translates to:
  /// **'Random colors'**
  String get randomOptionsColors;

  /// No description provided for @randomOptionsColorsDescription.
  ///
  /// In en, this message translates to:
  /// **'Stay on this fractal and pick another palette.'**
  String get randomOptionsColorsDescription;

  /// No description provided for @exportOptionsSubtitleWithWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Save, share, or fit the current render to your device.'**
  String get exportOptionsSubtitleWithWallpaper;

  /// No description provided for @exportOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save or share the current render.'**
  String get exportOptionsSubtitle;

  /// No description provided for @exportOptionsExportDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose resolution and transparent-background options.'**
  String get exportOptionsExportDescription;

  /// No description provided for @exportOptionsLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Copy a replayable link to this exact view.'**
  String get exportOptionsLinkDescription;

  /// No description provided for @exportOptionsImageDescription.
  ///
  /// In en, this message translates to:
  /// **'Render an image and send it to installed apps.'**
  String get exportOptionsImageDescription;

  /// No description provided for @exportOptionsWallpaperDescription.
  ///
  /// In en, this message translates to:
  /// **'Set this view as your home or lock screen wallpaper.'**
  String get exportOptionsWallpaperDescription;

  /// No description provided for @kaleidoscopeOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope sections'**
  String get kaleidoscopeOptionsTitle;

  /// No description provided for @kaleidoscopeOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a symmetry count and mirror behavior for this view.'**
  String get kaleidoscopeOptionsSubtitle;

  /// No description provided for @kaleidoscopeWedgeCount.
  ///
  /// In en, this message translates to:
  /// **'Wedge count'**
  String get kaleidoscopeWedgeCount;

  /// No description provided for @kaleidoscopeMirrorWedges.
  ///
  /// In en, this message translates to:
  /// **'Mirror wedges'**
  String get kaleidoscopeMirrorWedges;

  /// No description provided for @kaleidoscopeMirrorWedgesDescription.
  ///
  /// In en, this message translates to:
  /// **'Reflect each wedge for sharper radial symmetry.'**
  String get kaleidoscopeMirrorWedgesDescription;

  /// No description provided for @hudPalette.
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get hudPalette;

  /// No description provided for @hudKaleidoscope.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope'**
  String get hudKaleidoscope;

  /// No description provided for @hudRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation'**
  String get hudRotation;

  /// No description provided for @hudResetViewLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get hudResetViewLabel;

  /// No description provided for @hudResetParamsLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset parameters'**
  String get hudResetParamsLabel;

  /// No description provided for @hudRandomizeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Randomize parameters'**
  String get hudRandomizeTooltip;

  /// No description provided for @hudSemanticKaleidoscopeSectors.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope sectors'**
  String get hudSemanticKaleidoscopeSectors;

  /// No description provided for @hudSemanticKaleidoscopeRotation.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope rotation'**
  String get hudSemanticKaleidoscopeRotation;

  /// Empty Color panel when the fractal offers no named palettes. Keep short for phones.
  ///
  /// In en, this message translates to:
  /// **'No palette choices for this fractal.'**
  String get paletteChoicesUnavailable;

  /// Short label and spoken name of the Color panel slider that shifts the palette.
  ///
  /// In en, this message translates to:
  /// **'Offset'**
  String get paletteOffset;

  /// No description provided for @settingsAccessibilitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'High contrast, reduced motion, large targets'**
  String get settingsAccessibilitySubtitle;

  /// No description provided for @settingsControlsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust touch gestures and viewer tools'**
  String get settingsControlsSubtitle;

  /// No description provided for @controlsDragSensitivity.
  ///
  /// In en, this message translates to:
  /// **'Drag sensitivity'**
  String get controlsDragSensitivity;

  /// No description provided for @controlsDragSensitivityValue.
  ///
  /// In en, this message translates to:
  /// **'{factor}×'**
  String controlsDragSensitivityValue(double factor);

  /// No description provided for @controlsDoubleTapZoom.
  ///
  /// In en, this message translates to:
  /// **'Double-tap zoom'**
  String get controlsDoubleTapZoom;

  /// No description provided for @controlsViewerToolbar.
  ///
  /// In en, this message translates to:
  /// **'Viewer toolbar'**
  String get controlsViewerToolbar;

  /// Short action beside Viewer toolbar in Settings > Controls and in its confirmation dialog. Restores only tool visibility and order; may wrap.
  ///
  /// In en, this message translates to:
  /// **'Restore toolbar'**
  String get controlsRestoreToolbar;

  /// Confirmation question in Settings > Controls before replacing the viewer toolbar layout. Explain that all six tools will be visible in their original order.
  ///
  /// In en, this message translates to:
  /// **'Show all six tools in their original order?'**
  String get controlsRestoreToolbarConfirm;

  /// No description provided for @controlsMoveToolUp.
  ///
  /// In en, this message translates to:
  /// **'Move {tool} up'**
  String controlsMoveToolUp(String tool);

  /// No description provided for @controlsMoveToolDown.
  ///
  /// In en, this message translates to:
  /// **'Move {tool} down'**
  String controlsMoveToolDown(String tool);

  /// No description provided for @settingsPaletteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize color palettes'**
  String get settingsPaletteSubtitle;

  /// No description provided for @settingsFormulaLab.
  ///
  /// In en, this message translates to:
  /// **'Formula Lab'**
  String get settingsFormulaLab;

  /// No description provided for @settingsFormulaLabSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Write & preview custom FRM formulas'**
  String get settingsFormulaLabSubtitle;

  /// No description provided for @settingsDebugMode.
  ///
  /// In en, this message translates to:
  /// **'Debug mode'**
  String get settingsDebugMode;

  /// No description provided for @settingsDebugModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the Report fractal button in the viewer'**
  String get settingsDebugModeSubtitle;

  /// No description provided for @ambientSound.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound'**
  String get ambientSound;

  /// No description provided for @ambientSoundVolume.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound volume'**
  String get ambientSoundVolume;

  /// No description provided for @ambientSoundVolumePercent.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound volume: {percent}%'**
  String ambientSoundVolumePercent(int percent);

  /// No description provided for @ambientSoundUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Ambient sound unavailable. Turn it on again to retry.'**
  String get ambientSoundUnavailable;

  /// No description provided for @settingsExplorationReminder.
  ///
  /// In en, this message translates to:
  /// **'Exploration time reminder'**
  String get settingsExplorationReminder;

  /// No description provided for @settingsExplorationReminderInterval.
  ///
  /// In en, this message translates to:
  /// **'Reminder interval'**
  String get settingsExplorationReminderInterval;

  /// No description provided for @settingsExplorationReminderMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, one{1 minute} other{{minutes} minutes}}'**
  String settingsExplorationReminderMinutes(int minutes);

  /// No description provided for @viewerExplorationReminder.
  ///
  /// In en, this message translates to:
  /// **'You have been exploring for {minutes, plural, one{1 minute} other{{minutes} minutes}}.'**
  String viewerExplorationReminder(int minutes);

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(Object version);

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeDarkDescription.
  ///
  /// In en, this message translates to:
  /// **'Cosmic purple theme with dark gray background'**
  String get settingsThemeDarkDescription;

  /// No description provided for @settingsThemeOled.
  ///
  /// In en, this message translates to:
  /// **'OLED Black'**
  String get settingsThemeOled;

  /// No description provided for @settingsThemeOledDescription.
  ///
  /// In en, this message translates to:
  /// **'Pure black background for OLED displays'**
  String get settingsThemeOledDescription;

  /// No description provided for @settingsThemeHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High Contrast'**
  String get settingsThemeHighContrast;

  /// No description provided for @settingsThemeHighContrastDescription.
  ///
  /// In en, this message translates to:
  /// **'Maximum contrast for accessibility'**
  String get settingsThemeHighContrastDescription;

  /// No description provided for @exportResolutionScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get exportResolutionScreen;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'HD (1280×720)'**
  String get exportResolutionHd;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'Full HD (1920×1080)'**
  String get exportResolutionFullHd;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'2K (2560×1440)'**
  String get exportResolutionQuadHd;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'4K (3840×2160)'**
  String get exportResolution4k;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'Instagram (1080×1080)'**
  String get exportResolutionInstagram;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'Instagram Story (1080×1920)'**
  String get exportResolutionInstagramStory;

  /// Export size in pixels, width × height. Preserve brand names and dimensions.
  ///
  /// In en, this message translates to:
  /// **'Twitter (2400×1350)'**
  String get exportResolutionTwitter;

  /// No description provided for @exportResolutionCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get exportResolutionCustom;

  /// No description provided for @settingsColorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color Theme'**
  String get settingsColorTheme;

  /// No description provided for @settingsColorThemeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a contrast and surface style.'**
  String get settingsColorThemeSubtitle;

  /// No description provided for @settingsAboutBlurb.
  ///
  /// In en, this message translates to:
  /// **'GPU-accelerated exploration of 1113 production fractals, with deep zoom and real-time rendering.'**
  String get settingsAboutBlurb;

  /// No description provided for @settingsSourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get settingsSourceCode;

  /// No description provided for @settingsSourceCodeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View Fractal Forge on GitHub'**
  String get settingsSourceCodeSubtitle;

  /// No description provided for @settingsSourceCodeOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open source code.'**
  String get settingsSourceCodeOpenFailed;

  /// No description provided for @settingsLicencesAndCredits.
  ///
  /// In en, this message translates to:
  /// **'Licences and credits'**
  String get settingsLicencesAndCredits;

  /// No description provided for @settingsLicencesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load licences and credits. Please try again.'**
  String get settingsLicencesLoadFailed;

  /// No description provided for @frmFormulaFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'FRM formula'**
  String get frmFormulaFieldLabel;

  /// No description provided for @frmRender.
  ///
  /// In en, this message translates to:
  /// **'Render'**
  String get frmRender;

  /// No description provided for @frmTapRenderToPreview.
  ///
  /// In en, this message translates to:
  /// **'Tap Render to preview'**
  String get frmTapRenderToPreview;

  /// No description provided for @frmSyntaxHelp.
  ///
  /// In en, this message translates to:
  /// **'Supports + - * / ^, functions (sqr, conj, exp, sin, …) and (re, im) literals with variables pixel / z / c. Escape defaults to |z|² > 4; add a line like cabs2(z) <= 4 to set your own.'**
  String get frmSyntaxHelp;

  /// No description provided for @debugReportTitle.
  ///
  /// In en, this message translates to:
  /// **'GPU Debug Report'**
  String get debugReportTitle;

  /// No description provided for @debugReportSavedReport.
  ///
  /// In en, this message translates to:
  /// **'Saved report: {path}'**
  String debugReportSavedReport(Object path);

  /// No description provided for @debugReportSavedScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Saved screenshot: {path}'**
  String debugReportSavedScreenshot(Object path);

  /// No description provided for @debugReportCopiedJson.
  ///
  /// In en, this message translates to:
  /// **'Copied GPU debug JSON to clipboard. Paste it into Telegram.'**
  String get debugReportCopiedJson;

  /// No description provided for @fractalReportSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved report: {path}'**
  String fractalReportSaved(Object path);

  /// The error is a localized reason or recovery instruction, never an exception.
  ///
  /// In en, this message translates to:
  /// **'Report failed: {error}'**
  String fractalReportFailed(String error);

  /// No description provided for @reportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a fractal problem'**
  String get reportDialogTitle;

  /// No description provided for @reportDialogSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Select all that apply'**
  String get reportDialogSymptoms;

  /// No description provided for @reportDialogSymptomsHint.
  ///
  /// In en, this message translates to:
  /// **'Your report includes the current view, settings and selected symptoms.'**
  String get reportDialogSymptomsHint;

  /// No description provided for @reportDialogNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get reportDialogNotes;

  /// No description provided for @reportDialogNotesHint.
  ///
  /// In en, this message translates to:
  /// **'What did you expect? What happened instead? (Optional)'**
  String get reportDialogNotesHint;

  /// No description provided for @reportDialogCopyHint.
  ///
  /// In en, this message translates to:
  /// **'Choose symptoms and add notes. You can copy the report to an AI coding assistant. Nothing is sent automatically.'**
  String get reportDialogCopyHint;

  /// No description provided for @reportDialogPreview.
  ///
  /// In en, this message translates to:
  /// **'Report preview'**
  String get reportDialogPreview;

  /// No description provided for @reportDialogCopiedText.
  ///
  /// In en, this message translates to:
  /// **'Report copied'**
  String get reportDialogCopiedText;

  /// No description provided for @reportDialogAiInstructions.
  ///
  /// In en, this message translates to:
  /// **'Please investigate and fix or improve this fractal in Flutter Fractal Forge based on the selected labels and notes below. Use the reproduction link and captured parameters/view to reproduce it. Renderer status describes the selected backend, not a measured performance result. Identify the cause, make a focused change, and verify it with relevant tests and rendering checks.'**
  String get reportDialogAiInstructions;

  /// No description provided for @reportDialogPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish on GitHub'**
  String get reportDialogPublish;

  /// No description provided for @reportDialogPublishHint.
  ///
  /// In en, this message translates to:
  /// **'Pi Bolt receives your report. The GitHub issue will be public, including your notes and view settings.'**
  String get reportDialogPublishHint;

  /// No description provided for @reportPublishing.
  ///
  /// In en, this message translates to:
  /// **'Saved locally. Publishing on GitHub…'**
  String get reportPublishing;

  /// No description provided for @reportPublicationUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'GitHub publication unconfirmed. Your report is saved locally.'**
  String get reportPublicationUnconfirmed;

  /// No description provided for @reportDialogSave.
  ///
  /// In en, this message translates to:
  /// **'Save report'**
  String get reportDialogSave;

  /// No description provided for @reportDialogCopyJsonTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy report JSON'**
  String get reportDialogCopyJsonTitle;

  /// No description provided for @reportDialogCopiedJson.
  ///
  /// In en, this message translates to:
  /// **'Report JSON copied'**
  String get reportDialogCopiedJson;

  /// No description provided for @reportGroupRendering.
  ///
  /// In en, this message translates to:
  /// **'Image and performance'**
  String get reportGroupRendering;

  /// No description provided for @reportGroupNavigation.
  ///
  /// In en, this message translates to:
  /// **'Movement and zoom'**
  String get reportGroupNavigation;

  /// No description provided for @reportGroupControls.
  ///
  /// In en, this message translates to:
  /// **'Controls and settings'**
  String get reportGroupControls;

  /// No description provided for @reportGroupCatalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog, export and sharing'**
  String get reportGroupCatalog;

  /// No description provided for @reportTagFreezes.
  ///
  /// In en, this message translates to:
  /// **'App freezes'**
  String get reportTagFreezes;

  /// No description provided for @reportTagCrashes.
  ///
  /// In en, this message translates to:
  /// **'App closes unexpectedly'**
  String get reportTagCrashes;

  /// No description provided for @reportTagFlicker.
  ///
  /// In en, this message translates to:
  /// **'Image flickers'**
  String get reportTagFlicker;

  /// No description provided for @reportTagArtifacts.
  ///
  /// In en, this message translates to:
  /// **'Stray lines or blocks appear'**
  String get reportTagArtifacts;

  /// No description provided for @reportTagColors.
  ///
  /// In en, this message translates to:
  /// **'Colors look wrong'**
  String get reportTagColors;

  /// No description provided for @reportTagRotationReversed.
  ///
  /// In en, this message translates to:
  /// **'Rotation goes the wrong way'**
  String get reportTagRotationReversed;

  /// No description provided for @reportTagPanReversed.
  ///
  /// In en, this message translates to:
  /// **'Panning goes the wrong way'**
  String get reportTagPanReversed;

  /// No description provided for @reportTagZoomDrift.
  ///
  /// In en, this message translates to:
  /// **'Zoom moves off target'**
  String get reportTagZoomDrift;

  /// No description provided for @reportTagUnresponsive.
  ///
  /// In en, this message translates to:
  /// **'Controls don’t respond'**
  String get reportTagUnresponsive;

  /// No description provided for @reportTagOverlap.
  ///
  /// In en, this message translates to:
  /// **'Buttons overlap'**
  String get reportTagOverlap;

  /// No description provided for @reportTagExportMismatch.
  ///
  /// In en, this message translates to:
  /// **'Export looks different from preview'**
  String get reportTagExportMismatch;

  /// No description provided for @reportTagLinkMismatch.
  ///
  /// In en, this message translates to:
  /// **'Shared link opens a different view'**
  String get reportTagLinkMismatch;

  /// No description provided for @reportTagLowPerformance.
  ///
  /// In en, this message translates to:
  /// **'Rendering is slow'**
  String get reportTagLowPerformance;

  /// No description provided for @reportTagWeakDeepZoom.
  ///
  /// In en, this message translates to:
  /// **'Details break up at high zoom'**
  String get reportTagWeakDeepZoom;

  /// No description provided for @reportTagNeedsDeepZoomImplementation.
  ///
  /// In en, this message translates to:
  /// **'Deep zoom is unavailable'**
  String get reportTagNeedsDeepZoomImplementation;

  /// No description provided for @reportTagLowDetail.
  ///
  /// In en, this message translates to:
  /// **'Fine details are missing'**
  String get reportTagLowDetail;

  /// No description provided for @reportTagNoImage.
  ///
  /// In en, this message translates to:
  /// **'Nothing appears'**
  String get reportTagNoImage;

  /// No description provided for @reportTagBadInitialView.
  ///
  /// In en, this message translates to:
  /// **'Starting view looks wrong'**
  String get reportTagBadInitialView;

  /// No description provided for @reportTagBadDefaultParams.
  ///
  /// In en, this message translates to:
  /// **'Default settings look wrong'**
  String get reportTagBadDefaultParams;

  /// No description provided for @reportTagNeedsMoreControlParams.
  ///
  /// In en, this message translates to:
  /// **'A setting I need is missing'**
  String get reportTagNeedsMoreControlParams;

  /// No description provided for @reportTagRandomizeBreaks.
  ///
  /// In en, this message translates to:
  /// **'Randomize breaks the image'**
  String get reportTagRandomizeBreaks;

  /// No description provided for @reportTagRemoveCandidate.
  ///
  /// In en, this message translates to:
  /// **'Suggest removing this fractal'**
  String get reportTagRemoveCandidate;

  /// No description provided for @reportTagBadThumbnail.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail doesn’t match'**
  String get reportTagBadThumbnail;

  /// No description provided for @reportTagWrongFractal.
  ///
  /// In en, this message translates to:
  /// **'A different fractal opens'**
  String get reportTagWrongFractal;

  /// No description provided for @reportTagMissingShader.
  ///
  /// In en, this message translates to:
  /// **'Shader is missing'**
  String get reportTagMissingShader;

  /// No description provided for @reportTagOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportTagOther;

  /// No description provided for @moduleZetaCriticalStrip.
  ///
  /// In en, this message translates to:
  /// **'Riemann Zeta Critical Strip'**
  String get moduleZetaCriticalStrip;

  /// No description provided for @zetaContours.
  ///
  /// In en, this message translates to:
  /// **'Colour contours'**
  String get zetaContours;

  /// No description provided for @zetaPhaseOnly.
  ///
  /// In en, this message translates to:
  /// **'Phase only'**
  String get zetaPhaseOnly;

  /// No description provided for @zetaPhaseAndModulus.
  ///
  /// In en, this message translates to:
  /// **'Phase + modulus bands'**
  String get zetaPhaseAndModulus;

  /// No description provided for @zetaGpuOnly.
  ///
  /// In en, this message translates to:
  /// **'This zeta plot requires its shader. Switch to the GPU renderer to view it; no CPU substitute is available.'**
  String get zetaGpuOnly;

  /// No description provided for @zetaGuides.
  ///
  /// In en, this message translates to:
  /// **'Strip and window guides'**
  String get zetaGuides;

  /// No description provided for @moduleRecamanArcs.
  ///
  /// In en, this message translates to:
  /// **'Recamán\'s Sequence'**
  String get moduleRecamanArcs;

  /// No description provided for @moduleSacksSpiral.
  ///
  /// In en, this message translates to:
  /// **'Sacks Spiral'**
  String get moduleSacksSpiral;

  /// No description provided for @sacksMarks.
  ///
  /// In en, this message translates to:
  /// **'Marks'**
  String get sacksMarks;

  /// No description provided for @sacksPrimes.
  ///
  /// In en, this message translates to:
  /// **'Primes'**
  String get sacksPrimes;

  /// No description provided for @sacksPrimesAndSquares.
  ///
  /// In en, this message translates to:
  /// **'Primes and squares'**
  String get sacksPrimesAndSquares;

  /// No description provided for @moduleUlamSpiral.
  ///
  /// In en, this message translates to:
  /// **'Ulam Spiral'**
  String get moduleUlamSpiral;

  /// No description provided for @ulamStartValue.
  ///
  /// In en, this message translates to:
  /// **'Centre value'**
  String get ulamStartValue;

  /// No description provided for @ulamPattern.
  ///
  /// In en, this message translates to:
  /// **'Pattern'**
  String get ulamPattern;

  /// No description provided for @ulamPrimes.
  ///
  /// In en, this message translates to:
  /// **'Primes'**
  String get ulamPrimes;

  /// No description provided for @ulamRandom.
  ///
  /// In en, this message translates to:
  /// **'Random with prime density'**
  String get ulamRandom;

  /// No description provided for @recamanTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get recamanTerms;

  /// No description provided for @recamanLineWidth.
  ///
  /// In en, this message translates to:
  /// **'Line width (px)'**
  String get recamanLineWidth;

  /// No description provided for @recamanLayout.
  ///
  /// In en, this message translates to:
  /// **'Arc layout'**
  String get recamanLayout;

  /// No description provided for @recamanAlternating.
  ///
  /// In en, this message translates to:
  /// **'Alternating'**
  String get recamanAlternating;

  /// No description provided for @recamanAllAbove.
  ///
  /// In en, this message translates to:
  /// **'All above'**
  String get recamanAllAbove;

  /// No description provided for @modulePerronTree.
  ///
  /// In en, this message translates to:
  /// **'Besicovitch — Perron Tree (Finite)'**
  String get modulePerronTree;

  /// No description provided for @perronDepth.
  ///
  /// In en, this message translates to:
  /// **'Construction depth'**
  String get perronDepth;

  /// No description provided for @perronOverlap.
  ///
  /// In en, this message translates to:
  /// **'Heart scale'**
  String get perronOverlap;

  /// No description provided for @perronAngle.
  ///
  /// In en, this message translates to:
  /// **'Rotation (degrees)'**
  String get perronAngle;

  /// No description provided for @perronGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow strength'**
  String get perronGlow;

  /// No description provided for @perronStyle.
  ///
  /// In en, this message translates to:
  /// **'Render style'**
  String get perronStyle;

  /// No description provided for @perronGeometric.
  ///
  /// In en, this message translates to:
  /// **'Geometric'**
  String get perronGeometric;

  /// No description provided for @perronLuminous.
  ///
  /// In en, this message translates to:
  /// **'Luminous'**
  String get perronLuminous;

  /// No description provided for @perronHue.
  ///
  /// In en, this message translates to:
  /// **'Hue'**
  String get perronHue;

  /// No description provided for @perronGpuOnly.
  ///
  /// In en, this message translates to:
  /// **'This finite Perron-tree visualization requires the shader renderer. CPU rendering is not available; no substitute image is shown.'**
  String get perronGpuOnly;

  /// No description provided for @recursiveSineSphereName.
  ///
  /// In en, this message translates to:
  /// **'Recursive Sine-Warped Sphere'**
  String get recursiveSineSphereName;

  /// No description provided for @recursiveSineSphereDepth.
  ///
  /// In en, this message translates to:
  /// **'Warp depth'**
  String get recursiveSineSphereDepth;

  /// No description provided for @recursiveSineSphereStrength.
  ///
  /// In en, this message translates to:
  /// **'Warp strength'**
  String get recursiveSineSphereStrength;

  /// No description provided for @recursiveSineSphereRadius.
  ///
  /// In en, this message translates to:
  /// **'Sphere radius'**
  String get recursiveSineSphereRadius;

  /// No description provided for @recursiveSineSpherePhase.
  ///
  /// In en, this message translates to:
  /// **'Phase (radians)'**
  String get recursiveSineSpherePhase;

  /// No description provided for @recursiveSineSphereRaySteps.
  ///
  /// In en, this message translates to:
  /// **'Ray step budget'**
  String get recursiveSineSphereRaySteps;

  /// No description provided for @recursiveSineSphereAnimate.
  ///
  /// In en, this message translates to:
  /// **'Animate phase'**
  String get recursiveSineSphereAnimate;

  /// No description provided for @viewerFormulaDetails.
  ///
  /// In en, this message translates to:
  /// **'Formula details'**
  String get viewerFormulaDetails;

  /// Accessible label for the viewer title button that opens the formula and limits sheet.
  ///
  /// In en, this message translates to:
  /// **'{name}. Show formula and limits.'**
  String viewerShowFormulaAndLimits(String name);

  /// No description provided for @viewerUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get viewerUndo;

  /// No description provided for @viewerRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get viewerRedo;

  /// No description provided for @viewerPlayCompact.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get viewerPlayCompact;

  /// No description provided for @viewerEditCompact.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get viewerEditCompact;

  /// No description provided for @viewerEditHint.
  ///
  /// In en, this message translates to:
  /// **'Tap Edit to shuffle. Hold Edit for Controls.'**
  String get viewerEditHint;

  /// No description provided for @viewerEditHintValue.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String viewerEditHintValue(Object label, Object value);

  /// No description provided for @viewerEditHintOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get viewerEditHintOn;

  /// No description provided for @viewerEditHintOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get viewerEditHintOff;

  /// Short toolbar label for the color tool.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get viewerColorCompact;

  /// No description provided for @viewerMixCompact.
  ///
  /// In en, this message translates to:
  /// **'Mix'**
  String get viewerMixCompact;

  /// No description provided for @viewerSaveCompact.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get viewerSaveCompact;

  /// No description provided for @viewerEditTools.
  ///
  /// In en, this message translates to:
  /// **'Edit fractal'**
  String get viewerEditTools;

  /// No description provided for @viewerChooseColors.
  ///
  /// In en, this message translates to:
  /// **'Choose colors. Long press to randomize'**
  String get viewerChooseColors;

  /// No description provided for @viewerToolsCompact.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get viewerToolsCompact;

  /// No description provided for @viewerMoreTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get viewerMoreTools;

  /// No description provided for @viewerToolOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get viewerToolOptions;

  /// No description provided for @viewerCopyLinkAction.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get viewerCopyLinkAction;

  /// No description provided for @viewerActionSectionSaveShare.
  ///
  /// In en, this message translates to:
  /// **'Save & share'**
  String get viewerActionSectionSaveShare;

  /// No description provided for @viewerActionSectionExploreAnimate.
  ///
  /// In en, this message translates to:
  /// **'Explore & animate'**
  String get viewerActionSectionExploreAnimate;

  /// No description provided for @viewerActionSectionVisualEffects.
  ///
  /// In en, this message translates to:
  /// **'Visual effects'**
  String get viewerActionSectionVisualEffects;

  /// No description provided for @viewerActionSectionViewReport.
  ///
  /// In en, this message translates to:
  /// **'View & report'**
  String get viewerActionSectionViewReport;

  /// No description provided for @viewerActionSettingsPalette.
  ///
  /// In en, this message translates to:
  /// **'Palette settings'**
  String get viewerActionSettingsPalette;

  /// No description provided for @viewerActionSettingsExplore.
  ///
  /// In en, this message translates to:
  /// **'Exploration settings'**
  String get viewerActionSettingsExplore;

  /// No description provided for @viewerActionSettingsKaleidoscope.
  ///
  /// In en, this message translates to:
  /// **'Kaleidoscope settings'**
  String get viewerActionSettingsKaleidoscope;

  /// No description provided for @viewerActionSettingsFourier.
  ///
  /// In en, this message translates to:
  /// **'Fourier settings'**
  String get viewerActionSettingsFourier;

  /// No description provided for @viewerActionSettingsText.
  ///
  /// In en, this message translates to:
  /// **'Edit text overlay'**
  String get viewerActionSettingsText;

  /// No description provided for @viewerActionSettingsCyclePalette.
  ///
  /// In en, this message translates to:
  /// **'Next palette'**
  String get viewerActionSettingsCyclePalette;

  /// No description provided for @viewerActionSettingsExploreCompact.
  ///
  /// In en, this message translates to:
  /// **'Explore setup'**
  String get viewerActionSettingsExploreCompact;

  /// No description provided for @viewerActionSettingsPaletteCompact.
  ///
  /// In en, this message translates to:
  /// **'Edit palette'**
  String get viewerActionSettingsPaletteCompact;

  /// No description provided for @viewerActionSettingsCyclePaletteCompact.
  ///
  /// In en, this message translates to:
  /// **'Next palette'**
  String get viewerActionSettingsCyclePaletteCompact;

  /// No description provided for @viewerActionSettingsFourierCompact.
  ///
  /// In en, this message translates to:
  /// **'Fourier setup'**
  String get viewerActionSettingsFourierCompact;

  /// No description provided for @viewerActionSettingsTextCompact.
  ///
  /// In en, this message translates to:
  /// **'Edit text'**
  String get viewerActionSettingsTextCompact;

  /// No description provided for @viewerActionSettingsTextCompactTitle.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get viewerActionSettingsTextCompactTitle;

  /// No description provided for @viewerActionSettingsReportCompact.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get viewerActionSettingsReportCompact;

  /// No description provided for @viewerActionSettingsRandomCompact.
  ///
  /// In en, this message translates to:
  /// **'Random choices'**
  String get viewerActionSettingsRandomCompact;

  /// Fourier is a surname; compact heading for spectrum options.
  ///
  /// In en, this message translates to:
  /// **'Fourier'**
  String get viewerActionSettingsFourierCompactTitle;

  /// No description provided for @paletteRainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow'**
  String get paletteRainbow;

  /// No description provided for @paletteReliefName.
  ///
  /// In en, this message translates to:
  /// **'{base} relief {number}'**
  String paletteReliefName(String base, int number);

  /// No description provided for @paletteHueRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get paletteHueRed;

  /// No description provided for @paletteHueOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get paletteHueOrange;

  /// No description provided for @paletteHueYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get paletteHueYellow;

  /// No description provided for @paletteHueLime.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get paletteHueLime;

  /// No description provided for @paletteHueGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get paletteHueGreen;

  /// No description provided for @paletteHueTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get paletteHueTeal;

  /// No description provided for @paletteHueCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get paletteHueCyan;

  /// No description provided for @paletteHueBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get paletteHueBlue;

  /// No description provided for @paletteHueViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get paletteHueViolet;

  /// Name of a hue in the color palette.
  ///
  /// In en, this message translates to:
  /// **'Magenta'**
  String get paletteHueMagenta;

  /// No description provided for @paletteHuePink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get paletteHuePink;

  /// No description provided for @paletteCyclic.
  ///
  /// In en, this message translates to:
  /// **'Cyclic'**
  String get paletteCyclic;

  /// No description provided for @paletteNonCyclic.
  ///
  /// In en, this message translates to:
  /// **'Non-cyclic'**
  String get paletteNonCyclic;

  /// No description provided for @palettePreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Palette preview unavailable'**
  String get palettePreviewUnavailable;

  /// Limits of a finite orbit test. Preserve the distinction between failure to escape and proof of boundedness.
  ///
  /// In en, this message translates to:
  /// **'Inspired; not an exotic sphere. Not escaped within N is not proven boundedness; orbit of 0 only, not complete connectedness locus'**
  String get mathMilnorLimits;

  /// No description provided for @mathTriangleUnion.
  ///
  /// In en, this message translates to:
  /// **'Translated-triangle union'**
  String get mathTriangleUnion;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Finite approximation; not a zero-area set or continuous needle motion'**
  String get mathPerronLimits;

  /// No description provided for @mathImplicitSurface.
  ///
  /// In en, this message translates to:
  /// **'3D implicit surface'**
  String get mathImplicitSurface;

  /// No description provided for @mathLevelSetIntersection.
  ///
  /// In en, this message translates to:
  /// **'Conservative level-set intersection'**
  String get mathLevelSetIntersection;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Finite sine-warped sphere; not an SDF or an infinite fractal'**
  String get mathSineSphereLimits;

  /// Keep the name and attribution to Íñigo Quílez.
  ///
  /// In en, this message translates to:
  /// **'Inspired by Íñigo Quílez\'s domain warping'**
  String get mathDomainWarping;

  /// No description provided for @mathNumberWalls.
  ///
  /// In en, this message translates to:
  /// **'Number Walls'**
  String get mathNumberWalls;

  /// No description provided for @mathFiniteField.
  ///
  /// In en, this message translates to:
  /// **'Finite field'**
  String get mathFiniteField;

  /// No description provided for @mathDiscreteField.
  ///
  /// In en, this message translates to:
  /// **'Discrete field'**
  String get mathDiscreteField;

  /// No description provided for @mathToeplitzDeterminants.
  ///
  /// In en, this message translates to:
  /// **'Exact Toeplitz determinants'**
  String get mathToeplitzDeterminants;

  /// No description provided for @mathWallSimilarity.
  ///
  /// In en, this message translates to:
  /// **'Self-similarity depends on sequence and modulus'**
  String get mathWallSimilarity;

  /// No description provided for @mathWallVariants.
  ///
  /// In en, this message translates to:
  /// **'Sequence variants of one number wall'**
  String get mathWallVariants;

  /// Iteration of functions of a complex variable.
  ///
  /// In en, this message translates to:
  /// **'Complex dynamics'**
  String get mathComplexDynamics;

  /// Mathematical methods for finding zeros of functions.
  ///
  /// In en, this message translates to:
  /// **'Root finding'**
  String get mathRootFinding;

  /// IFS stands for iterated function systems.
  ///
  /// In en, this message translates to:
  /// **'IFS and geometric constructions'**
  String get mathGeometricConstructions;

  /// Catalog filter and section title for a family of fractals. Maps are mathematical transformations, not geographic maps.
  ///
  /// In en, this message translates to:
  /// **'Maps, flows and attractors'**
  String get mathMapsAndFlows;

  /// Catalog filter and section title for a family of fractals.
  ///
  /// In en, this message translates to:
  /// **'Tilings, substitutions and L-systems'**
  String get mathTilings;

  /// Catalog filter and section title for a family of fractals.
  ///
  /// In en, this message translates to:
  /// **'Cellular automata and growth'**
  String get mathAutomata;

  /// Catalog filter and section title for a family of fractals.
  ///
  /// In en, this message translates to:
  /// **'Fields, spectra and scientific visualization'**
  String get mathScientificFields;

  /// Catalog filter and section title for a family of fractals.
  ///
  /// In en, this message translates to:
  /// **'Procedural and artistic systems'**
  String get mathArtisticSystems;

  /// Catalog filter and section title for a family of fractals.
  ///
  /// In en, this message translates to:
  /// **'Unclassified'**
  String get mathUnclassified;

  /// No description provided for @mathReviewedRecurrence.
  ///
  /// In en, this message translates to:
  /// **'Source-reviewed recurrence'**
  String get mathReviewedRecurrence;

  /// No description provided for @mathNamedConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Named configuration'**
  String get mathNamedConfiguration;

  /// No description provided for @mathUnverifiedIdentity.
  ///
  /// In en, this message translates to:
  /// **'Unverified identity'**
  String get mathUnverifiedIdentity;

  /// No description provided for @mathFormulaNotReviewed.
  ///
  /// In en, this message translates to:
  /// **'Formula not reviewed'**
  String get mathFormulaNotReviewed;

  /// No description provided for @mathInspiredTiling.
  ///
  /// In en, this message translates to:
  /// **'Tiling-inspired visualization'**
  String get mathInspiredTiling;

  /// No description provided for @mathInspiredPacking.
  ///
  /// In en, this message translates to:
  /// **'Packing-inspired construction'**
  String get mathInspiredPacking;

  /// No description provided for @mathParameters.
  ///
  /// In en, this message translates to:
  /// **'Parameter configuration'**
  String get mathParameters;

  /// No description provided for @mathExponentFamily.
  ///
  /// In en, this message translates to:
  /// **'Exponent-family member'**
  String get mathExponentFamily;

  /// No description provided for @mathColoringVariant.
  ///
  /// In en, this message translates to:
  /// **'Coloring variant'**
  String get mathColoringVariant;

  /// No description provided for @mathMeasurementVariant.
  ///
  /// In en, this message translates to:
  /// **'Coloring/measurement variant'**
  String get mathMeasurementVariant;

  /// No description provided for @mathRelatedMethod.
  ///
  /// In en, this message translates to:
  /// **'Related method'**
  String get mathRelatedMethod;

  /// No description provided for @mathDifferentRecurrence.
  ///
  /// In en, this message translates to:
  /// **'Different recurrence'**
  String get mathDifferentRecurrence;

  /// No description provided for @mathParameterPlane.
  ///
  /// In en, this message translates to:
  /// **'Parameter plane'**
  String get mathParameterPlane;

  /// No description provided for @mathDynamicalPlane.
  ///
  /// In en, this message translates to:
  /// **'Dynamical plane'**
  String get mathDynamicalPlane;

  /// No description provided for @mathRootBasins.
  ///
  /// In en, this message translates to:
  /// **'Root basins'**
  String get mathRootBasins;

  /// No description provided for @mathEscapeView.
  ///
  /// In en, this message translates to:
  /// **'Escape/boundedness view'**
  String get mathEscapeView;

  /// No description provided for @mathSlice2d.
  ///
  /// In en, this message translates to:
  /// **'2D slice'**
  String get mathSlice2d;

  /// No description provided for @mathVolume3d.
  ///
  /// In en, this message translates to:
  /// **'3D volume'**
  String get mathVolume3d;

  /// No description provided for @mathComplex.
  ///
  /// In en, this message translates to:
  /// **'Complex'**
  String get mathComplex;

  /// The field of real numbers.
  ///
  /// In en, this message translates to:
  /// **'Real'**
  String get mathReal;

  /// No description provided for @mathQuaternion.
  ///
  /// In en, this message translates to:
  /// **'Quaternion'**
  String get mathQuaternion;

  /// No description provided for @mathBicomplex.
  ///
  /// In en, this message translates to:
  /// **'Bicomplex'**
  String get mathBicomplex;

  /// No description provided for @mathUnverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get mathUnverified;

  /// No description provided for @mathDiscrete.
  ///
  /// In en, this message translates to:
  /// **'Discrete'**
  String get mathDiscrete;

  /// No description provided for @mathView2d.
  ///
  /// In en, this message translates to:
  /// **'2D view'**
  String get mathView2d;

  /// No description provided for @mathView3d.
  ///
  /// In en, this message translates to:
  /// **'3D view'**
  String get mathView3d;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Source-reviewed recurrence; named starting configuration'**
  String get mathReviewedConfiguration;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Source-reviewed recurrence; numerical regularization may apply'**
  String get mathNumericalRegularization;

  /// Source inspection verifies the update rule only. A pixel color cannot establish mathematical convergence.
  ///
  /// In en, this message translates to:
  /// **'Source-reviewed update; color does not prove convergence'**
  String get mathConvergenceCaution;

  /// The shader input for relaxation has no bound value. The effective update cannot be verified.
  ///
  /// In en, this message translates to:
  /// **'Unverified effective update: relaxation uniform is not bound'**
  String get mathUnboundUpdate;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Tiling-inspired; exact substitution tiling unverified'**
  String get mathTilingLimits;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Packing-inspired; canonical tangency unverified'**
  String get mathPackingLimits;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Rule-inspired procedural visualization'**
  String get mathInspiredRule;

  /// No description provided for @mathRuleView.
  ///
  /// In en, this message translates to:
  /// **'Procedural rule view'**
  String get mathRuleView;

  /// No description provided for @mathRuleVisualization.
  ///
  /// In en, this message translates to:
  /// **'Procedural rule visualization'**
  String get mathRuleVisualization;

  /// No description provided for @mathNearestRoot.
  ///
  /// In en, this message translates to:
  /// **'Nearest-root basin coloring'**
  String get mathNearestRoot;

  /// No description provided for @mathInitialConditions.
  ///
  /// In en, this message translates to:
  /// **'Escape/boundedness of initial conditions, not orbit density'**
  String get mathInitialConditions;

  /// No description provided for @mathTimeSlice.
  ///
  /// In en, this message translates to:
  /// **'2D time-varying slice of 4D state'**
  String get mathTimeSlice;

  /// No description provided for @mathEscapeTime.
  ///
  /// In en, this message translates to:
  /// **'Escape-time'**
  String get mathEscapeTime;

  /// No description provided for @mathOrbitTrap.
  ///
  /// In en, this message translates to:
  /// **'Orbit-trap coloring'**
  String get mathOrbitTrap;

  /// No description provided for @mathHouseholder.
  ///
  /// In en, this message translates to:
  /// **'Householder correction'**
  String get mathHouseholder;

  /// No description provided for @mathNoRelationship.
  ///
  /// In en, this message translates to:
  /// **'No verified relationship'**
  String get mathNoRelationship;

  /// No description provided for @mathJuliaParameters.
  ///
  /// In en, this message translates to:
  /// **'Parameter configuration of quadratic Julia'**
  String get mathJuliaParameters;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Exponent-family member; not necessarily polynomial'**
  String get mathExponentLimits;

  /// No description provided for @mathPhoenixMemory.
  ///
  /// In en, this message translates to:
  /// **'Different recurrence: memory term, not Julia coloring'**
  String get mathPhoenixMemory;

  /// No description provided for @mathMandelbrotColoring.
  ///
  /// In en, this message translates to:
  /// **'Coloring/measurement variant of quadratic Mandelbrot'**
  String get mathMandelbrotColoring;

  /// No description provided for @mathConjugatePower.
  ///
  /// In en, this message translates to:
  /// **'Different recurrence: conjugate before powering'**
  String get mathConjugatePower;

  /// No description provided for @mathAbsolutePower.
  ///
  /// In en, this message translates to:
  /// **'Different recurrence: componentwise absolute value before powering'**
  String get mathAbsolutePower;

  /// No description provided for @mathProceduralRule.
  ///
  /// In en, this message translates to:
  /// **'Rule configuration; procedural visualization, not verified CA evolution'**
  String get mathProceduralRule;

  /// No description provided for @mathRootMethods.
  ///
  /// In en, this message translates to:
  /// **'Related root-finding methods; not aliases'**
  String get mathRootMethods;

  /// No description provided for @mathAperiodicTilings.
  ///
  /// In en, this message translates to:
  /// **'Related aperiodic tilings; not aliases'**
  String get mathAperiodicTilings;

  /// No description provided for @mathInversiveConstructions.
  ///
  /// In en, this message translates to:
  /// **'Related inversive constructions, different dimension; slice/projection unverified'**
  String get mathInversiveConstructions;

  /// No description provided for @mathAlgebraDimension.
  ///
  /// In en, this message translates to:
  /// **'Underlying algebra differs from rendered dimension'**
  String get mathAlgebraDimension;

  /// No description provided for @mathDifferentAlgebra.
  ///
  /// In en, this message translates to:
  /// **'Related method in a different algebra; not a complex alias'**
  String get mathDifferentAlgebra;

  /// No description provided for @mathUnverifiedFormula.
  ///
  /// In en, this message translates to:
  /// **'Unverified formula: this renderer has not been mathematically reviewed'**
  String get mathUnverifiedFormula;

  /// Catalog family for interactive audiovisual performance, not computational speed.
  ///
  /// In en, this message translates to:
  /// **'Performance Fractals'**
  String get mathPerformance;

  /// No description provided for @mathProjectionXZ.
  ///
  /// In en, this message translates to:
  /// **'Finite 3D orbit projected to x-z'**
  String get mathProjectionXZ;

  /// No description provided for @mathProjectionOblique.
  ///
  /// In en, this message translates to:
  /// **'Finite 3D orbit projected to an orthonormal oblique plane'**
  String get mathProjectionOblique;

  /// No description provided for @mathFixedStep.
  ///
  /// In en, this message translates to:
  /// **'Fixed-step RK4 trajectory'**
  String get mathFixedStep;

  /// This is a finite numerical approximation. Previously saved portraits represent initial conditions.
  ///
  /// In en, this message translates to:
  /// **'Finite numerical approximation (seed, step size, burn-in and sample count are saved); legacy views retain the prior portrait'**
  String get mathTrajectoryLimits;

  /// Catalog filter and section title for a family of fractals. The mathematical study of integers.
  ///
  /// In en, this message translates to:
  /// **'Number Theory'**
  String get mathNumberTheory;

  /// No description provided for @mathDomainColoring.
  ///
  /// In en, this message translates to:
  /// **'Domain colouring'**
  String get mathDomainColoring;

  /// No description provided for @mathBorwein.
  ///
  /// In en, this message translates to:
  /// **'Borwein accelerated eta series with functional equation'**
  String get mathBorwein;

  /// Preserve the domain bounds and distinguish a visual illustration of the Riemann hypothesis from proof.
  ///
  /// In en, this message translates to:
  /// **'Numerical ζ for −10 ≤ Re(s) ≤ 10 and |Im(s)| ≤ 50. Colours meet at zeros: the trivial zeros lie at negative even integers on the real axis. The non-trivial zeros shown on Re(s) = ½ illustrate the Riemann hypothesis; this is not a proof.'**
  String get mathZetaLimits;

  /// No description provided for @mathSquareGrid.
  ///
  /// In en, this message translates to:
  /// **'Square grid'**
  String get mathSquareGrid;

  /// No description provided for @mathAntWalk.
  ///
  /// In en, this message translates to:
  /// **'Exact multicolour ant walk'**
  String get mathAntWalk;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Finite walk on a bounded grid'**
  String get mathAntLimits;

  /// No description provided for @mathAntRules.
  ///
  /// In en, this message translates to:
  /// **'Turn-rule variants of one ant'**
  String get mathAntRules;

  /// No description provided for @mathIntegers.
  ///
  /// In en, this message translates to:
  /// **'Integers'**
  String get mathIntegers;

  /// No description provided for @mathSquareSpiral.
  ///
  /// In en, this message translates to:
  /// **'Square spiral of integers'**
  String get mathSquareSpiral;

  /// No description provided for @mathUlam.
  ///
  /// In en, this message translates to:
  /// **'Ulam prime spiral'**
  String get mathUlam;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Prime distribution on a finite square spiral, not a self-similar fractal'**
  String get mathUlamLimits;

  /// No description provided for @mathArchimedeanSpiral.
  ///
  /// In en, this message translates to:
  /// **'Archimedean spiral of integers'**
  String get mathArchimedeanSpiral;

  /// No description provided for @mathSacks.
  ///
  /// In en, this message translates to:
  /// **'Sacks number spiral'**
  String get mathSacks;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Prime distribution on a finite spiral, not a self-similar fractal'**
  String get mathSacksLimits;

  /// No description provided for @mathNumberLine.
  ///
  /// In en, this message translates to:
  /// **'Semicircles on the number line'**
  String get mathNumberLine;

  /// Sequence identifier OEIS A005132 must remain unchanged.
  ///
  /// In en, this message translates to:
  /// **'Arc diagram of OEIS A005132'**
  String get mathRecaman;

  /// Mathematical qualification. Preserve the stated limits on what the visualization establishes.
  ///
  /// In en, this message translates to:
  /// **'Finite integer-sequence diagram, not a self-similar fractal'**
  String get mathRecamanLimits;

  /// The initial preset name may differ from the current edited mathematical rule.
  ///
  /// In en, this message translates to:
  /// **'Starting configuration: {name}'**
  String mathStartingName(String name);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; finite orbit of 0 only'**
  String mathMilnorOrbit(String equation);

  /// Hue encodes phase. Keep ζ, η, Re(s), arg, log and all numerical limits unchanged.
  ///
  /// In en, this message translates to:
  /// **'{equation}, reflected for Re(s) < ½. Hue shows arg ζ(s); optional bands show log|ζ(s)|. The bright guide marks Re(s) = ½, the dim guides mark Re(s) = 0 and 1.'**
  String mathZetaRule(String equation);

  /// Catalog and viewer formula caption. Explain the periodic boundary, row limit and simultaneous update in a short spoken sentence.
  ///
  /// In en, this message translates to:
  /// **'256 sites on a ring, up to 160 generations. Each site uses both neighbors from the previous row.'**
  String get mathLatticeLimits;

  /// The turn placeholder includes the rule letters and the index [k]. Preserve the operator and expression (k + 1) mod.
  ///
  /// In en, this message translates to:
  /// **'Turn by {turn}, set colour to (k + 1) mod rule length, then move one cell'**
  String mathAntRule(String turn);

  /// The equation includes the chosen first number. Keep the range 0–500 and k = 1 unchanged.
  ///
  /// In en, this message translates to:
  /// **'{equation}; k = 1 at the centre, then right, up, left, and down in expanding square rings. Primality is exact by trial division in rings 0–500.'**
  String mathUlamRule(String equation);

  /// Preserve n, √n and the angle 2π√n.
  ///
  /// In en, this message translates to:
  /// **'n at radius √n, angle 2π√n; squares on the positive x-axis'**
  String get mathSacksRule;

  /// Keep signs and subscripts. Subtract only when the resulting positive integer has not occurred yet.
  ///
  /// In en, this message translates to:
  /// **'a(0) = 0; a(n) = a(n−1) − n if positive and unused, otherwise a(n−1) + n'**
  String get mathRecamanRule;

  /// Numerical RK4 integration. Keep equation, seed coordinates, time step, discarded steps, retained samples and projection ID verbatim.
  ///
  /// In en, this message translates to:
  /// **'{equations}; finite RK4 approximation from {seed}, dt={step}, burn-in={burnIn}, samples={samples}; projection={projection}; legacy saved views retain the initial-condition portrait'**
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  );

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; branch-selected real power (atan); {initial}; radius floor 1e-8'**
  String mathFractionalPower(String equation, String initial);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; rational-map variant, not inverse iteration; {initial}; radius floor 1e-8'**
  String mathNegativeDegree(String equation, String initial);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; integer-degree polynomial; {initial}; radius floor 1e-8'**
  String mathIntegerDegree(String equation, String initial);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; quadratic Tricorn'**
  String mathQuadraticTricorn(String equation);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; power-family member'**
  String mathPowerMember(String equation);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; power-family member; branch-selected real power'**
  String mathPowerBranch(String equation);

  /// A mode number selects a display measurement. It leaves the underlying iteration unchanged.
  ///
  /// In en, this message translates to:
  /// **'{equation}; orbit-trap mode {mode} changes measurement/coloring, not recurrence'**
  String mathTrapMode(String equation, String mode);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; transcendental components clamped to +/-20; safe log/division'**
  String mathSineClamp(String equation);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; input components clamped to +/-12; safe log/division'**
  String mathCosineClamp(String equation);

  /// The rule is a literal birth/survival mask. The visual effect does not certify cellular evolution.
  ///
  /// In en, this message translates to:
  /// **'Life-like {rule}; procedural rule visualization, not verified CA evolution'**
  String mathLifeRule(String rule);

  /// Keep the equation unchanged. Regularization affects division and displayed colors do not establish convergence.
  ///
  /// In en, this message translates to:
  /// **'{equation}; regularized division; color does not prove convergence'**
  String mathNewtonRule(String equation);

  /// The displayed shader formula is unverified because the relaxation uniform receives no value. Keep all symbols unchanged.
  ///
  /// In en, this message translates to:
  /// **'Unverified effective formula: shader {equation}; relaxation uniform not bound'**
  String mathUnboundFormula(String equation);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; regularized division'**
  String mathRegularizedRule(String equation);

  /// Viewer formula details: explain how pixel colors measure a finite orbit. Preserve the seed coordinates.
  ///
  /// In en, this message translates to:
  /// **'{equations}; Radians. From (0.1, 0), skip 50 steps. Color each pixel by its distance to the nearest remaining orbit point, not by visit count.'**
  String mathThreeplyRule(String equations);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equations}; initial state = 4*pixel; escape/boundedness view'**
  String mathHenonRule(String equations);

  /// Formula disclosure. Preserve all mathematical notation and technical parameters.
  ///
  /// In en, this message translates to:
  /// **'{equation}; quaternion; {initial}'**
  String mathQuaternionRule(String equation, String initial);

  /// No description provided for @mathStartingConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Starting configuration'**
  String get mathStartingConfiguration;

  /// No description provided for @mathCurrentRule.
  ///
  /// In en, this message translates to:
  /// **'Current rule / formula'**
  String get mathCurrentRule;

  /// No description provided for @mathFibonacciStatus.
  ///
  /// In en, this message translates to:
  /// **'2D initial slice of C², not invariant. Dark: not escaped within N, not proven bounded. Floating comparisons are not proofs.'**
  String get mathFibonacciStatus;

  /// No description provided for @moduleUniformSpanningTree.
  ///
  /// In en, this message translates to:
  /// **'Uniform spanning tree'**
  String get moduleUniformSpanningTree;

  /// No description provided for @treeDescription.
  ///
  /// In en, this message translates to:
  /// **'Wilson’s loop-erased walks on a finite square grid. Boundary vertices connect only to neighbors inside the grid. Tap a vertex for its path to the root. Reset to replay one move at a time.'**
  String get treeDescription;

  /// No description provided for @treeSide.
  ///
  /// In en, this message translates to:
  /// **'Grid side'**
  String get treeSide;

  /// No description provided for @treeRoot.
  ///
  /// In en, this message translates to:
  /// **'Root'**
  String get treeRoot;

  /// No description provided for @treeTopLeft.
  ///
  /// In en, this message translates to:
  /// **'Top left'**
  String get treeTopLeft;

  /// No description provided for @treeTopRight.
  ///
  /// In en, this message translates to:
  /// **'Top right'**
  String get treeTopRight;

  /// No description provided for @treeBottomLeft.
  ///
  /// In en, this message translates to:
  /// **'Bottom left'**
  String get treeBottomLeft;

  /// No description provided for @treeBottomRight.
  ///
  /// In en, this message translates to:
  /// **'Bottom right'**
  String get treeBottomRight;

  /// No description provided for @treeCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get treeCenter;

  /// No description provided for @treeSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get treeSeed;

  /// No description provided for @treeBudget.
  ///
  /// In en, this message translates to:
  /// **'Walk limit (steps)'**
  String get treeBudget;

  /// No description provided for @treeReset.
  ///
  /// In en, this message translates to:
  /// **'Reset walk'**
  String get treeReset;

  /// No description provided for @treeFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish walk'**
  String get treeFinish;

  /// No description provided for @treeStep.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get treeStep;

  /// No description provided for @treeStatus.
  ///
  /// In en, this message translates to:
  /// **'Vertex {vertex} · Root {root}'**
  String treeStatus(int vertex, int root);

  /// No description provided for @treeWalking.
  ///
  /// In en, this message translates to:
  /// **'Walk step {step}'**
  String treeWalking(int step);

  /// No description provided for @treeCapped.
  ///
  /// In en, this message translates to:
  /// **'Step limit reached. Raise the walk limit or change the seed.'**
  String get treeCapped;

  /// No description provided for @moduleSleTrace.
  ///
  /// In en, this message translates to:
  /// **'Schramm–Loewner trace (SLE)'**
  String get moduleSleTrace;

  /// No description provided for @sleDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow a finite approximation to chordal SLE in the upper half-plane. A seeded Brownian driver with variance κt moves the slit. The theoretical dimension describes the limiting curve.'**
  String get sleDescription;

  /// No description provided for @sleKappa.
  ///
  /// In en, this message translates to:
  /// **'Diffusivity κ'**
  String get sleKappa;

  /// No description provided for @sleSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get sleSteps;

  /// No description provided for @sleMillis.
  ///
  /// In en, this message translates to:
  /// **'Time step (× 0.001)'**
  String get sleMillis;

  /// No description provided for @sleSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get sleSeed;

  /// No description provided for @sleReseed.
  ///
  /// In en, this message translates to:
  /// **'Reseed'**
  String get sleReseed;

  /// No description provided for @sleSettings.
  ///
  /// In en, this message translates to:
  /// **'Seed {seed} · {steps} steps'**
  String sleSettings(int seed, int steps);

  /// No description provided for @sleTheory.
  ///
  /// In en, this message translates to:
  /// **'Theoretical dimension 1 + κ/8 = {dimension}'**
  String sleTheory(String dimension);

  /// No description provided for @moduleFkRandomCluster.
  ///
  /// In en, this message translates to:
  /// **'FK random clusters'**
  String get moduleFkRandomCluster;

  /// No description provided for @fkDescription.
  ///
  /// In en, this message translates to:
  /// **'Colors group connected sites. Gold traces the longest interface loop. Wiring joins the boundary sites through the outer frame. At q = 1, bonds open independently with probability p. At higher q, 12 sweeps of bond updates may end before the sample reaches equilibrium.'**
  String get fkDescription;

  /// No description provided for @fkSize.
  ///
  /// In en, this message translates to:
  /// **'Sites per side'**
  String get fkSize;

  /// No description provided for @fkP.
  ///
  /// In en, this message translates to:
  /// **'Bond parameter p'**
  String get fkP;

  /// No description provided for @fkQ.
  ///
  /// In en, this message translates to:
  /// **'Cluster weight q'**
  String get fkQ;

  /// No description provided for @fkSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get fkSeed;

  /// No description provided for @fkWired.
  ///
  /// In en, this message translates to:
  /// **'Wire boundary sites'**
  String get fkWired;

  /// No description provided for @fkFreeLabel.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get fkFreeLabel;

  /// No description provided for @fkWiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Wired'**
  String get fkWiredLabel;

  /// No description provided for @fkCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{cluster} other{clusters}}'**
  String fkCount(int count);

  /// No description provided for @moduleSelfSimilarMeasure.
  ///
  /// In en, this message translates to:
  /// **'Self-similar measure'**
  String get moduleSelfSimilarMeasure;

  /// No description provided for @measureDescription.
  ///
  /// In en, this message translates to:
  /// **'Compare how weighted maps fᵢ(x) = rᵢx + tᵢ distribute mass. The bars show bounding intervals. The strip shows a finite histogram. The formula uses probabilities of distinct composed maps and gives an estimate, even when maps overlap.'**
  String get measureDescription;

  /// No description provided for @measureRate.
  ///
  /// In en, this message translates to:
  /// **'Rate {index} (÷12)'**
  String measureRate(int index);

  /// No description provided for @measureShift.
  ///
  /// In en, this message translates to:
  /// **'Translation {index} (÷12)'**
  String measureShift(int index);

  /// No description provided for @measureWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight {index}'**
  String measureWeight(int index);

  /// No description provided for @measureDimension.
  ///
  /// In en, this message translates to:
  /// **'Approximate dimension · min(1, h/χ) ≈ {value}'**
  String measureDimension(String value);

  /// No description provided for @measureOverlap.
  ///
  /// In en, this message translates to:
  /// **'Coincident maps combined'**
  String get measureOverlap;

  /// No description provided for @measureRebuild.
  ///
  /// In en, this message translates to:
  /// **'Rebuild'**
  String get measureRebuild;

  /// No description provided for @modulePoissonVoronoiCrossing.
  ///
  /// In en, this message translates to:
  /// **'Poisson–Voronoi crossing'**
  String get modulePoissonVoronoiCrossing;

  /// No description provided for @vorDescription.
  ///
  /// In en, this message translates to:
  /// **'Raise p to occupy more cells without changing their marks. Colors group cells that share edges. Gold marks a crossing. This finite Poisson approximation samples up to 180 sites inside the square and ignores outside sites.'**
  String get vorDescription;

  /// No description provided for @vorProbability.
  ///
  /// In en, this message translates to:
  /// **'Occupation probability p'**
  String get vorProbability;

  /// No description provided for @vorSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get vorSeed;

  /// No description provided for @vorBudget.
  ///
  /// In en, this message translates to:
  /// **'Search limit (cells)'**
  String get vorBudget;

  /// No description provided for @vorFound.
  ///
  /// In en, this message translates to:
  /// **'Crossing found'**
  String get vorFound;

  /// No description provided for @vorAbsent.
  ///
  /// In en, this message translates to:
  /// **'No crossing in this finite window'**
  String get vorAbsent;

  /// No description provided for @vorCapped.
  ///
  /// In en, this message translates to:
  /// **'Search stopped at the work cap'**
  String get vorCapped;

  /// Short math summary and formula label for the 3D trajectory camera projection.
  ///
  /// In en, this message translates to:
  /// **'Rotatable 3D orbit'**
  String get mathProjectionCamera;

  /// Explore title for the rotatable Lorenz trajectory, distinct from the planar entry.
  ///
  /// In en, this message translates to:
  /// **'Lorenz Attractor (3D)'**
  String get moduleLorenz3D;

  /// Explore title for the rotatable Rossler trajectory, distinct from the planar entry.
  ///
  /// In en, this message translates to:
  /// **'Rössler Attractor (3D)'**
  String get moduleRossler3D;

  /// Explore title for the Hénon recurrence plot, distinct from the map.
  ///
  /// In en, this message translates to:
  /// **'Hénon recurrence'**
  String get moduleHenonRecurrence;

  /// Short viewer label for the percentage of recurrent pairs, including the diagonal.
  ///
  /// In en, this message translates to:
  /// **'Recurrence'**
  String get henonRecurrenceRate;

  /// Catalog and viewer explanation of the sampling window and distance threshold.
  ///
  /// In en, this message translates to:
  /// **'Compare 256 points after 100 steps from the origin. A lit cell marks two visits within the threshold.'**
  String get mathHenonRecurrence;

  /// No description provided for @moduleDoubleDimer.
  ///
  /// In en, this message translates to:
  /// **'Double-dimer loops'**
  String get moduleDoubleDimer;

  /// No description provided for @dimerDescription.
  ///
  /// In en, this message translates to:
  /// **'Compare two independent perfect matchings of a finite square grid. Shared edges appear once in gray. The remaining loops are colored by nesting depth. This finite model does not represent the half-plane scaling limit.'**
  String get dimerDescription;

  /// No description provided for @dimerLayer.
  ///
  /// In en, this message translates to:
  /// **'Layer'**
  String get dimerLayer;

  /// No description provided for @dimerGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid size'**
  String get dimerGrid;

  /// No description provided for @dimerSeed.
  ///
  /// In en, this message translates to:
  /// **'Seed'**
  String get dimerSeed;

  /// No description provided for @dimerBudget.
  ///
  /// In en, this message translates to:
  /// **'Counting limit (states)'**
  String get dimerBudget;

  /// No description provided for @dimerOverlay.
  ///
  /// In en, this message translates to:
  /// **'Superposition'**
  String get dimerOverlay;

  /// No description provided for @dimerA.
  ///
  /// In en, this message translates to:
  /// **'Matching A'**
  String get dimerA;

  /// No description provided for @dimerB.
  ///
  /// In en, this message translates to:
  /// **'Matching B'**
  String get dimerB;

  /// No description provided for @dimerLoops.
  ///
  /// In en, this message translates to:
  /// **'Loops only'**
  String get dimerLoops;

  /// No description provided for @dimerCapped.
  ///
  /// In en, this message translates to:
  /// **'No sample: counting limit reached. Raise the limit or use a smaller grid.'**
  String get dimerCapped;

  /// No description provided for @moduleEpicycles.
  ///
  /// In en, this message translates to:
  /// **'Epicycles'**
  String get moduleEpicycles;

  /// No description provided for @epicyclesPath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get epicyclesPath;

  /// No description provided for @epicyclesStar.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get epicyclesStar;

  /// No description provided for @epicyclesSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get epicyclesSquare;

  /// No description provided for @epicyclesKoch.
  ///
  /// In en, this message translates to:
  /// **'Koch snowflake'**
  String get epicyclesKoch;

  /// No description provided for @epicyclesHilbert.
  ///
  /// In en, this message translates to:
  /// **'Hilbert loop'**
  String get epicyclesHilbert;

  /// No description provided for @epicyclesCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom path'**
  String get epicyclesCustom;

  /// No description provided for @epicyclesTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get epicyclesTerms;

  /// No description provided for @epicyclesSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get epicyclesSpeed;

  /// No description provided for @epicyclesShowCircles.
  ///
  /// In en, this message translates to:
  /// **'Show circles'**
  String get epicyclesShowCircles;

  /// No description provided for @epicyclesShowTrace.
  ///
  /// In en, this message translates to:
  /// **'Show trace'**
  String get epicyclesShowTrace;

  /// No description provided for @epicyclesWave.
  ///
  /// In en, this message translates to:
  /// **'Circle and wave'**
  String get epicyclesWave;

  /// No description provided for @epicyclesDrawing.
  ///
  /// In en, this message translates to:
  /// **'Drawing with circles'**
  String get epicyclesDrawing;

  /// No description provided for @epicyclesDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get epicyclesDraw;

  /// No description provided for @epicyclesTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get epicyclesTime;

  /// No description provided for @epicyclesReadyToDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw one stroke on the plot. It will close when you release.'**
  String get epicyclesReadyToDraw;

  /// No description provided for @epicyclesShortStroke.
  ///
  /// In en, this message translates to:
  /// **'Draw a longer stroke (at least 8 points). The previous path was kept.'**
  String get epicyclesShortStroke;

  /// No description provided for @epicyclesEmptyStroke.
  ///
  /// In en, this message translates to:
  /// **'Draw a stroke that moves across the plot. The previous path was kept.'**
  String get epicyclesEmptyStroke;

  /// No description provided for @epicyclesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Epicycles could not load. Reopen the module to try again.'**
  String get epicyclesUnavailable;

  /// Screen reader summary of the closed path, Fourier terms and mean reconstruction error.
  ///
  /// In en, this message translates to:
  /// **'Epicycles: {path}, {count, plural, one{1 circle} other{{count} circles}}, error {error}% of path size.'**
  String epicyclesPlotValue(String path, int count, double error);

  /// No description provided for @epicyclesWaveValue.
  ///
  /// In en, this message translates to:
  /// **'Circle and wave: the rotating point’s height traces a sine wave.'**
  String get epicyclesWaveValue;

  /// No description provided for @param4DSlice.
  ///
  /// In en, this message translates to:
  /// **'4D Slice'**
  String get param4DSlice;

  /// No description provided for @moduleTesseract.
  ///
  /// In en, this message translates to:
  /// **'Tesseract'**
  String get moduleTesseract;

  /// No description provided for @tesseractView.
  ///
  /// In en, this message translates to:
  /// **'4D view'**
  String get tesseractView;

  /// No description provided for @tesseractWireframe.
  ///
  /// In en, this message translates to:
  /// **'Tesseract wireframe'**
  String get tesseractWireframe;

  /// No description provided for @tesseractHypersphere.
  ///
  /// In en, this message translates to:
  /// **'Hypersphere slice'**
  String get tesseractHypersphere;

  /// No description provided for @tesseractSlicePosition.
  ///
  /// In en, this message translates to:
  /// **'Slice position (w)'**
  String get tesseractSlicePosition;

  /// No description provided for @tesseractAngle.
  ///
  /// In en, this message translates to:
  /// **'{plane} rotation'**
  String tesseractAngle(String plane);

  /// No description provided for @tesseractProjectionDistance.
  ///
  /// In en, this message translates to:
  /// **'Projection distance (w)'**
  String get tesseractProjectionDistance;

  /// No description provided for @tesseractAxis.
  ///
  /// In en, this message translates to:
  /// **'{axis} axis'**
  String tesseractAxis(String axis);

  /// No description provided for @tesseractRotationSummary.
  ///
  /// In en, this message translates to:
  /// **'Rotation: {angles}.'**
  String tesseractRotationSummary(String angles);

  /// No description provided for @tesseractEmpty.
  ///
  /// In en, this message translates to:
  /// **'Slice at w = {w}: empty. Move w between −1 and 1 to see a slice.'**
  String tesseractEmpty(double w);

  /// No description provided for @tesseractPoint.
  ///
  /// In en, this message translates to:
  /// **'Slice at w = {w}: a point.'**
  String tesseractPoint(double w);

  /// No description provided for @tesseractBall.
  ///
  /// In en, this message translates to:
  /// **'Slice at w = {w}: a ball of radius {radius}.'**
  String tesseractBall(double w, double radius);

  /// No description provided for @tesseractLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading 4D geometry…'**
  String get tesseractLoading;

  /// No description provided for @tesseractUnavailable.
  ///
  /// In en, this message translates to:
  /// **'4D geometry could not load. Restart the app or reload the page to try again.'**
  String get tesseractUnavailable;

  /// No description provided for @coastlineMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measure'**
  String get coastlineMeasure;

  /// No description provided for @coastlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Coastline ruler'**
  String get coastlineTitle;

  /// No description provided for @coastlineShape.
  ///
  /// In en, this message translates to:
  /// **'Reference shape'**
  String get coastlineShape;

  /// No description provided for @coastlineSnowflake.
  ///
  /// In en, this message translates to:
  /// **'Koch snowflake'**
  String get coastlineSnowflake;

  /// No description provided for @coastlineOpenCurve.
  ///
  /// In en, this message translates to:
  /// **'Open Koch curve'**
  String get coastlineOpenCurve;

  /// No description provided for @coastlineReference.
  ///
  /// In en, this message translates to:
  /// **'Compass steps on the reference curve. Lengths are in units of one base side.'**
  String get coastlineReference;

  /// No description provided for @coastlineRuler.
  ///
  /// In en, this message translates to:
  /// **'Ruler length'**
  String get coastlineRuler;

  /// No description provided for @coastlineRulerValue.
  ///
  /// In en, this message translates to:
  /// **'Ruler length: {ruler}'**
  String coastlineRulerValue(String ruler);

  /// No description provided for @coastlineLength.
  ///
  /// In en, this message translates to:
  /// **'Measured length'**
  String get coastlineLength;

  /// No description provided for @coastlineLengthValue.
  ///
  /// In en, this message translates to:
  /// **'Measured length: {length}'**
  String coastlineLengthValue(String length);

  /// No description provided for @coastlineEstimate.
  ///
  /// In en, this message translates to:
  /// **'Dimension estimate: {estimate}. Known: {known}.'**
  String coastlineEstimate(String estimate, String known);

  /// No description provided for @coastlineRange.
  ///
  /// In en, this message translates to:
  /// **'Depth {depth} · Ruler range: {small} to {large}'**
  String coastlineRange(int depth, String small, String large);

  /// No description provided for @coastlineChart.
  ///
  /// In en, this message translates to:
  /// **'Log-log fit · Dimension = 1 − slope'**
  String get coastlineChart;

  /// No description provided for @coastlineLogRuler.
  ///
  /// In en, this message translates to:
  /// **'ln(ruler length)'**
  String get coastlineLogRuler;

  /// No description provided for @coastlineLogLength.
  ///
  /// In en, this message translates to:
  /// **'ln(measured length)'**
  String get coastlineLogLength;

  /// No description provided for @coastlineTableRow.
  ///
  /// In en, this message translates to:
  /// **'Ruler length {ruler}; measured length {length}.'**
  String coastlineTableRow(String ruler, String length);

  /// No description provided for @coastlineLoading.
  ///
  /// In en, this message translates to:
  /// **'Measuring the reference curve…'**
  String get coastlineLoading;

  /// No description provided for @coastlineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not load the measurement. Close Measure and reopen it to try again, or reload the app if the problem persists.'**
  String get coastlineUnavailable;

  /// Shown while preferences and services load before Home.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get startupLoading;

  /// No description provided for @startupFailed.
  ///
  /// In en, this message translates to:
  /// **'Startup failed'**
  String get startupFailed;

  /// Keep the launch flag SAFE_MODE=1 exactly as written.
  ///
  /// In en, this message translates to:
  /// **'The app could not finish loading. Try again, or launch with SAFE_MODE=1 for diagnostics.'**
  String get startupRecovery;

  /// No description provided for @safeModeBanner.
  ///
  /// In en, this message translates to:
  /// **'SAFE MODE: Shader rendering disabled for device crash triage.'**
  String get safeModeBanner;

  /// Short label on a lower quality thumbnail in the list.
  ///
  /// In en, this message translates to:
  /// **'Preview approximate'**
  String get catalogListPreviewApproximate;

  /// Open a cross section of quaternion points, not a section of the menu.
  ///
  /// In en, this message translates to:
  /// **'Quaternion slice'**
  String get gaussianQuaternionSlice;

  /// Squared length of one step on the Gaussian prime map.
  ///
  /// In en, this message translates to:
  /// **'Maximum squared step: {limit}'**
  String gaussianStepValue(int limit);

  /// Seed integer used to reproduce a random sequence.
  ///
  /// In en, this message translates to:
  /// **'Random seed: {seed}'**
  String numberWallSeedValue(int seed);

  /// Position in the animation as a whole percentage.
  ///
  /// In en, this message translates to:
  /// **'Time: {percent}%'**
  String epicyclesTimeValue(int percent);

  /// Numeric index of an unnamed color scheme.
  ///
  /// In en, this message translates to:
  /// **'Color Scheme {index}'**
  String viewerColorSchemeNumber(int index);

  /// Crossfade value including the percent sign.
  ///
  /// In en, this message translates to:
  /// **'Seam crossfade · {percent}'**
  String looperCrossfadeLabel(String percent);

  /// Spoken export setting name followed by file format and pixel dimensions.
  ///
  /// In en, this message translates to:
  /// **'{name} export preset, {details}'**
  String exportPresetLabel(String name, String details);

  /// Spoken selected export setting name followed by file format and pixel dimensions.
  ///
  /// In en, this message translates to:
  /// **'{name} export preset, {details}, selected'**
  String exportPresetSelected(String name, String details);

  /// File format and resolution in pixels, displayed on an export option.
  ///
  /// In en, this message translates to:
  /// **'{format} • {resolution}'**
  String exportPlan(String format, String resolution);

  /// File format and localized explanation of PNG fallback.
  ///
  /// In en, this message translates to:
  /// **'{format} ({fallback})'**
  String exportFormatWithFallback(String format, String fallback);

  /// Image dimensions in pixels, format name and file size including unit (B, KB or MB).
  ///
  /// In en, this message translates to:
  /// **'{resolution} • {format} • {size}'**
  String exportFileDetail(String resolution, String format, String size);

  /// No description provided for @exportVideoDefaults.
  ///
  /// In en, this message translates to:
  /// **'Video export UI is scaffolded. Tap Export to run with default options.'**
  String get exportVideoDefaults;

  /// Name of the selected fractal. Fractal Forge is the product name.
  ///
  /// In en, this message translates to:
  /// **'{name} in Fractal Forge.'**
  String shareFractalCaption(String name);

  /// Keep the product name Flutter Fractal Forge.
  ///
  /// In en, this message translates to:
  /// **'Flutter Fractal Forge diagnostic log'**
  String get shareDiagnosticLog;

  /// Recovery advice used as the reason in a failed operation message when the cause is unknown.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get failureRetry;

  /// No description provided for @failureStorage.
  ///
  /// In en, this message translates to:
  /// **'Check free space and write permissions, then try again.'**
  String get failureStorage;

  /// No description provided for @failureDirectory.
  ///
  /// In en, this message translates to:
  /// **'Could not open the destination folder. Check access and try again.'**
  String get failureDirectory;

  /// No description provided for @failureUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This operation is unavailable on this platform.'**
  String get failureUnsupported;

  /// No description provided for @failureSize.
  ///
  /// In en, this message translates to:
  /// **'Choose a smaller image size and try again.'**
  String get failureSize;

  /// No description provided for @failureBusy.
  ///
  /// In en, this message translates to:
  /// **'Wait for the current export to finish and try again.'**
  String get failureBusy;

  /// No description provided for @batchRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restore the original view. Reopen the fractal.'**
  String get batchRestoreFailed;

  /// One-based index and total number of presets; name may be user text.
  ///
  /// In en, this message translates to:
  /// **'Exporting {index}/{total}: {name}'**
  String batchExportItem(int index, int total, String name);

  /// A sheet of exported image thumbnails.
  ///
  /// In en, this message translates to:
  /// **'Building contact sheet…'**
  String get batchBuildingSheet;

  /// Completed and planned item counts at cancellation.
  ///
  /// In en, this message translates to:
  /// **'Cancelled after {count}/{total}'**
  String batchCancelledAfter(int count, int total);

  /// The local folder path is user data.
  ///
  /// In en, this message translates to:
  /// **'Saved to: {path}'**
  String batchExportLocation(String path);

  /// Path of the file showing all exported thumbnails.
  ///
  /// In en, this message translates to:
  /// **'Contact sheet: {path}'**
  String batchSheetLocation(String path);

  /// Batch outcome and a warning about images not copied to the gallery.
  ///
  /// In en, this message translates to:
  /// **'{status}. {warning}'**
  String batchGalleryStatus(String status, String warning);

  /// Applying the wallpaper failed after an app-only save. The localized recovery sentence includes final punctuation.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t apply wallpaper: {error} The copy was saved in the app folder only.'**
  String wallpaperFailedWithCopy(String error);

  /// Wallpaper outcome and a warning that a copy is only in the app folder.
  ///
  /// In en, this message translates to:
  /// **'{status}. {warning}'**
  String wallpaperCopyStatus(String status, String warning);

  /// One-based position of a parser error in the entered formula. Keep FRM.
  ///
  /// In en, this message translates to:
  /// **'Expected valid FRM syntax at character {position}. Check the example below.'**
  String frmSyntaxError(int position);

  /// Variable name typed into the formula editor; do not translate the name.
  ///
  /// In en, this message translates to:
  /// **'Unknown var: {name}'**
  String frmUnknownVariable(String name);

  /// No description provided for @frmEvaluationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not evaluate the formula. Check the variables and operations.'**
  String get frmEvaluationFailed;

  /// The CPU fallback renderer is active.
  ///
  /// In en, this message translates to:
  /// **'Stable renderer active'**
  String get cpuFallbackTitle;

  /// Shown when an attractor orbit cannot be computed safely.
  ///
  /// In en, this message translates to:
  /// **'Could not render the trajectory. Reset the view or try another fractal.'**
  String get trajectoryRenderFailed;

  /// Debug overlay: fraction of non-black pixels in a valid CPU frame, from zero to one.
  ///
  /// In en, this message translates to:
  /// **'CPU check: PASS ratio={ratio}'**
  String cpuCheckPassed(String ratio);

  /// Debug overlay: fraction of non-black pixels in a suspect CPU frame, from zero to one.
  ///
  /// In en, this message translates to:
  /// **'CPU check: WARN ratio={ratio}'**
  String cpuCheckWarning(String ratio);

  /// No description provided for @cpuRenderFailed.
  ///
  /// In en, this message translates to:
  /// **'CPU rendering failed. Try another fractal.'**
  String get cpuRenderFailed;

  /// No description provided for @cpuHighResolution.
  ///
  /// In en, this message translates to:
  /// **'High Res ✦'**
  String get cpuHighResolution;

  /// No description provided for @rendererHighPrecision.
  ///
  /// In en, this message translates to:
  /// **'High precision (CPU)'**
  String get rendererHighPrecision;

  /// RK4 is the Runge–Kutta method; retain the abbreviation.
  ///
  /// In en, this message translates to:
  /// **'Finite RK4 trajectory'**
  String get rendererFiniteTrajectory;

  /// No description provided for @rendererPrecisionPending.
  ///
  /// In en, this message translates to:
  /// **'Precision pending'**
  String get rendererPrecisionPending;

  /// No description provided for @rendererDeepPreview.
  ///
  /// In en, this message translates to:
  /// **'Deep GPU preview'**
  String get rendererDeepPreview;

  /// No description provided for @rendererCpuPrecision.
  ///
  /// In en, this message translates to:
  /// **'CPU Precision'**
  String get rendererCpuPrecision;

  /// The image before the Fourier transform.
  ///
  /// In en, this message translates to:
  /// **'Spatial view'**
  String get fourierSpatialView;

  /// Magnitude spectrum, not a physical size. Fourier is a surname.
  ///
  /// In en, this message translates to:
  /// **'Fourier magnitude'**
  String get fourierMagnitude;

  /// Localized orientation and axis angle in whole degrees.
  ///
  /// In en, this message translates to:
  /// **'Dominant Fourier-energy axis: {orientation} at {degrees, plural, one{1 degree} other{{degrees} degrees}}'**
  String fourierAxis(String orientation, int degrees);

  /// Spoken spectrum. Low, mid and high are percentages. Axis is a localized statement without final punctuation. Remaining statistics are dimensionless decimal values.
  ///
  /// In en, this message translates to:
  /// **'Fourier spectrum. Low-frequency power {low} percent, mid-frequency power {mid} percent, high-frequency power {high} percent. {axis}. Spectral entropy {entropy}, spectral flatness {flatness}, anisotropy {anisotropy}, spectral flux {flux}. Finite numerical base-field analysis of the current viewport.'**
  String fourierSummary(
    int low,
    int mid,
    int high,
    String axis,
    String entropy,
    String flatness,
    String anisotropy,
    String flux,
  );

  /// Summary describes the retained spectrum, not a new sample.
  ///
  /// In en, this message translates to:
  /// **'Spectrum unavailable for the current frame. Showing the last available result. {summary}'**
  String fourierRetainedSummary(String summary);

  /// Number of recursive subdivisions.
  ///
  /// In en, this message translates to:
  /// **'Recursion depth: {depth}'**
  String uncertaintyDepthValue(int depth);

  /// Grid side length measured in cells.
  ///
  /// In en, this message translates to:
  /// **'Base 3 grid: {side} × {side}'**
  String uncertaintyGridValue(int side);

  /// Spoken mask name and counts on the finite grid.
  ///
  /// In en, this message translates to:
  /// **'{name}, {occupied, plural, one{1 occupied cell} other{{occupied} occupied cells}}, {total, plural, one{1 total cell} other{{total} total cells}}'**
  String uncertaintyMaskValue(String name, int occupied, int total);

  /// Estimated norm, a dimensionless decimal.
  ///
  /// In en, this message translates to:
  /// **'Estimated restricted Fourier norm: {value}'**
  String uncertaintyNormValue(String value);

  /// Percentage with one decimal place.
  ///
  /// In en, this message translates to:
  /// **'Estimated maximum retained energy: {value}%'**
  String uncertaintyEnergyValue(String value);

  /// Percentage with one decimal place.
  ///
  /// In en, this message translates to:
  /// **'Estimated minimum leakage: {value}%'**
  String uncertaintyLeakageValue(String value);

  /// Numeric upper bound; preserve both surnames.
  ///
  /// In en, this message translates to:
  /// **'Hilbert–Schmidt bound: {value}'**
  String uncertaintyBoundValue(String value);

  /// Residual in scientific notation, iteration count and convergence status.
  ///
  /// In en, this message translates to:
  /// **'Convergence residual: {value}, after {iterations, plural, one{1 iteration} other{{iterations} iterations}} ({status})'**
  String uncertaintyResidualValue(String value, int iterations, String status);

  /// GPU program used to render the fractal.
  ///
  /// In en, this message translates to:
  /// **'Shader Error'**
  String get shaderErrorTitle;

  /// Current shader load attempt and retry limit.
  ///
  /// In en, this message translates to:
  /// **'Attempt {attempt}/{total}'**
  String shaderAttempt(int attempt, int total);

  /// No description provided for @shaderCompilationFailed.
  ///
  /// In en, this message translates to:
  /// **'Shader compilation failed. This fractal may not be compatible with your device.'**
  String get shaderCompilationFailed;

  /// No description provided for @shaderMissing.
  ///
  /// In en, this message translates to:
  /// **'Shader file not found. Please reinstall the app.'**
  String get shaderMissing;

  /// No description provided for @shaderMemory.
  ///
  /// In en, this message translates to:
  /// **'Not enough GPU memory. Try closing other apps.'**
  String get shaderMemory;

  /// No description provided for @shaderUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Your GPU does not support this fractal\'s shader requirements.'**
  String get shaderUnsupported;

  /// No description provided for @shaderCompilationTip.
  ///
  /// In en, this message translates to:
  /// **'This fractal\'s shader may not be compatible with your GPU. Try a simpler fractal type.'**
  String get shaderCompilationTip;

  /// No description provided for @shaderMissingTip.
  ///
  /// In en, this message translates to:
  /// **'The shader file appears to be missing. Reinstalling the app may fix this issue.'**
  String get shaderMissingTip;

  /// No description provided for @shaderMemoryTip.
  ///
  /// In en, this message translates to:
  /// **'Close other apps to free up GPU memory, then try again.'**
  String get shaderMemoryTip;

  /// No description provided for @shaderUnsupportedTip.
  ///
  /// In en, this message translates to:
  /// **'Your device\'s GPU may not support the features required by this fractal.'**
  String get shaderUnsupportedTip;

  /// No description provided for @shaderRestartTip.
  ///
  /// In en, this message translates to:
  /// **'If this problem persists, try restarting the app or your device.'**
  String get shaderRestartTip;

  /// No description provided for @errorShowDetails.
  ///
  /// In en, this message translates to:
  /// **'Show Details'**
  String get errorShowDetails;

  /// No description provided for @errorHideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide Details'**
  String get errorHideDetails;

  /// Diagnostic call stack, not a drawing trace.
  ///
  /// In en, this message translates to:
  /// **'Stack Trace'**
  String get errorStackTrace;

  /// First lines of a diagnostic stack trace and number of omitted lines.
  ///
  /// In en, this message translates to:
  /// **'{trace}\n... and {count, plural, one{1 more line} other{{count} more lines}}'**
  String errorTruncatedTrace(String trace, int count);

  /// No description provided for @errorShaderRecovery.
  ///
  /// In en, this message translates to:
  /// **'Failed to compile or load the shader. Try a different fractal or restart the app.'**
  String get errorShaderRecovery;

  /// No description provided for @errorNetworkTitle.
  ///
  /// In en, this message translates to:
  /// **'Connection Error'**
  String get errorNetworkTitle;

  /// No description provided for @errorNetworkRecovery.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect. Check your internet connection.'**
  String get errorNetworkRecovery;

  /// No description provided for @errorCriticalTitle.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong'**
  String get errorCriticalTitle;

  /// No description provided for @errorCriticalRecovery.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please restart the app.'**
  String get errorCriticalRecovery;

  /// No description provided for @errorGenericTitle.
  ///
  /// In en, this message translates to:
  /// **'An Error Occurred'**
  String get errorGenericTitle;

  /// No description provided for @errorGenericRecovery.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGenericRecovery;

  /// No description provided for @errorShaderPermanent.
  ///
  /// In en, this message translates to:
  /// **'Shader Failed to Load'**
  String get errorShaderPermanent;

  /// No description provided for @errorShaderIncompatible.
  ///
  /// In en, this message translates to:
  /// **'This fractal is not compatible with your device. Try a different fractal.'**
  String get errorShaderIncompatible;

  /// Current attempt number and total allowed attempts.
  ///
  /// In en, this message translates to:
  /// **'Failed to compile the shader. Attempt {attempt} of {total}.'**
  String errorShaderAttempt(int attempt, int total);

  /// No description provided for @errorSwitchFractal.
  ///
  /// In en, this message translates to:
  /// **'Switch Fractal'**
  String get errorSwitchFractal;

  /// No description provided for @shaderLabTitle.
  ///
  /// In en, this message translates to:
  /// **'Shader Lab'**
  String get shaderLabTitle;

  /// Keep the Flutter class name FragmentProgram.
  ///
  /// In en, this message translates to:
  /// **'FragmentProgram load error'**
  String get shaderLabFailed;

  /// Keep the Flutter class name FragmentProgram.
  ///
  /// In en, this message translates to:
  /// **'FragmentProgram: loading…'**
  String get shaderLabLoading;

  /// Keep the Flutter class name FragmentProgram.
  ///
  /// In en, this message translates to:
  /// **'FragmentProgram: loaded'**
  String get shaderLabLoaded;

  /// No description provided for @shaderLabRun.
  ///
  /// In en, this message translates to:
  /// **'Run test'**
  String get shaderLabRun;

  /// No description provided for @shaderLabRunning.
  ///
  /// In en, this message translates to:
  /// **'Running…'**
  String get shaderLabRunning;

  /// Container is a Flutter class.
  ///
  /// In en, this message translates to:
  /// **'1) Solid color (Container)'**
  String get shaderLabSolid;

  /// LinearGradient is a Flutter class.
  ///
  /// In en, this message translates to:
  /// **'2) Built-in LinearGradient'**
  String get shaderLabGradient;

  /// Shader test title and proportion of dark pixels or a dash.
  ///
  /// In en, this message translates to:
  /// **'{title}  (darkRatio: {ratio})'**
  String shaderLabRatio(String title, String ratio);

  /// No description provided for @shaderLabLoadingShader.
  ///
  /// In en, this message translates to:
  /// **'Loading shader…'**
  String get shaderLabLoadingShader;

  /// Screen reader hint followed by the platform-specific action for opening settings.
  ///
  /// In en, this message translates to:
  /// **'View the current fractal in spatial and frequency domains. {action}'**
  String viewerFourierHint(String action);

  /// Spoken zoom power and a localized comparison of physical widths.
  ///
  /// In en, this message translates to:
  /// **'{zoom} {comparison}'**
  String viewerZoomComparisonSpoken(String zoom, String comparison);

  /// Rotation of the 4D object and the status of the current cross section.
  ///
  /// In en, this message translates to:
  /// **'{rotation} {slice}'**
  String tesseractRotationAndSlice(String rotation, String slice);

  /// Current numeric value and position within the slider range.
  ///
  /// In en, this message translates to:
  /// **'{value} ({percent}%)'**
  String screenReaderSliderValue(String value, int percent);

  /// Requested image width and height in pixels and maximum total pixel count.
  ///
  /// In en, this message translates to:
  /// **'Export is too large: {width}×{height} exceeds {limit} pixels. Choose a smaller size.'**
  String exportTooLarge(int width, int height, int limit);

  /// Heading on the frame timing overlay.
  ///
  /// In en, this message translates to:
  /// **'PERFORMANCE'**
  String get performanceTitle;

  /// Abbreviation for rendering performance.
  ///
  /// In en, this message translates to:
  /// **'PERF'**
  String get performanceShort;

  /// No process memory measurement is available.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get performanceUnavailable;

  /// Frame build time in milliseconds.
  ///
  /// In en, this message translates to:
  /// **'BUILD'**
  String get performanceBuild;

  /// Rasterization time in milliseconds.
  ///
  /// In en, this message translates to:
  /// **'RASTER'**
  String get performanceRaster;

  /// Total frame duration in milliseconds.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get performanceTotal;

  /// Number of frames that took too long.
  ///
  /// In en, this message translates to:
  /// **'LONG'**
  String get performanceLong;

  /// Process memory in MB.
  ///
  /// In en, this message translates to:
  /// **'MEMORY'**
  String get performanceMemory;

  /// Frame rate rating.
  ///
  /// In en, this message translates to:
  /// **'EXCELLENT'**
  String get performanceExcellent;

  /// Frame rate rating.
  ///
  /// In en, this message translates to:
  /// **'GOOD'**
  String get performanceGood;

  /// Frame rate rating.
  ///
  /// In en, this message translates to:
  /// **'FAIR'**
  String get performanceFair;

  /// Frame rate rating.
  ///
  /// In en, this message translates to:
  /// **'POOR'**
  String get performancePoor;

  /// Number of shader compilations detected during rendering.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 shader compilation detected} other{{count} shader compilations detected}}'**
  String performanceShaders(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
