// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get moduleMilnorBrieskorn =>
      'Milnor — orbita inspirowana konstrukcją Brieskorna';

  @override
  String get milnorGpuOnly =>
      'Ta wizualizacja orbity wymaga renderowania za pomocą shaderów. Tryb CPU nie jest obsługiwany. Obraz zastępczy nie jest wyświetlany.';

  @override
  String get appTitle => 'Fractal Forge';

  @override
  String get deepestZoom => 'Największe powiększenie tego fraktala';

  @override
  String get catalogOption3Fold => 'Trzykrotna';

  @override
  String get catalogOption6Fold => 'Sześciokrotna';

  @override
  String get catalogOptionBilateral => 'Dwustronna';

  @override
  String get catalogOptionBlueYellowOpponent => 'Kontrast błękitu i żółci';

  @override
  String get catalogOptionClassicBubbles => 'Klasyczne bańki';

  @override
  String get catalogOptionCrystalline => 'Kryształowa';

  @override
  String get catalogOptionCube => 'Sześcian';

  @override
  String get catalogOptionCubicVoids => 'Sześcienne pustki';

  @override
  String get catalogOptionCubicZZz => 'Trzeciego stopnia z(zz)';

  @override
  String get catalogOptionCubicZzZ => 'Trzeciego stopnia (zz)z';

  @override
  String get catalogOptionCustom => 'Własne';

  @override
  String get catalogOptionDensity => 'Gęstość';

  @override
  String get catalogOptionHighContrastMono =>
      'Monochromatyczny o dużym kontraście';

  @override
  String get catalogOptionHorseshoe => 'Podkowa';

  @override
  String get catalogOptionLazySusan => 'Taca obrotowa';

  @override
  String get catalogParamRateSequence => 'Kolejność współczynników';

  @override
  String get catalogParamRateC => 'Współczynnik C';

  @override
  String get lyapunovGpuOnly =>
      'Ta sekwencja Lapunowa jest niedostępna na CPU. Przełącz na GPU.';

  @override
  String get lazySusanGpuOnly =>
      'Taca obrotowa wymaga GPU. Przełącz się na GPU lub wybierz inną wariację.';

  @override
  String get catalogOptionHydrogenBlue => 'Błękit wodoru';

  @override
  String get catalogOptionLinear => 'Liniowa';

  @override
  String get catalogOptionMagmaCore => 'Jądro magmy';

  @override
  String get catalogOptionNone => 'Brak';

  @override
  String get catalogOptionOctahedron => 'Ośmiościan';

  @override
  String get catalogOptionOrganic => 'Organiczna';

  @override
  String get catalogOptionPearlDrift => 'Dryf pereł';

  @override
  String get catalogOptionQuadratic => 'Kwadratowa';

  @override
  String get catalogOptionQuadraticJulia => 'Julia kwadratowa';

  @override
  String get catalogOptionSinusoidal => 'Sinusoidalna';

  @override
  String get catalogOptionSpectral => 'Widmowa';

  @override
  String get catalogOptionSphere => 'Sfera';

  @override
  String get catalogOptionSpherical => 'Sferyczna';

  @override
  String get catalogOptionSpiral => 'Spirala';

  @override
  String get catalogOptionSwirl => 'Wir';

  @override
  String get catalogOptionTetrahedral => 'Czworościenna';

  @override
  String get catalogOptionTorus => 'Torus';

  @override
  String get catalogOptionViridisDepth => 'Głębia Viridis';

  @override
  String get catalogOptionWarmCoolRelief =>
      'Relief w ciepłych i zimnych barwach';

  @override
  String get catalogParamAImag => 'a (część urojona)';

  @override
  String get catalogParamAReal => 'a (część rzeczywista)';

  @override
  String get catalogParamAdvection => 'Adwekcja';

  @override
  String get catalogParamAffineScale => 'Skala afiniczna';

  @override
  String get catalogParamAffineWeight => 'Waga afiniczna';

  @override
  String get catalogParamAlpha => 'Alfa';

  @override
  String get catalogParamAlphaWeight => 'Waga alfa';

  @override
  String get catalogParamAngularRepeats => 'Powtórzenia kątowe';

  @override
  String get catalogParamArchesPerSpan => 'Łuki na przęsło';

  @override
  String get catalogParamAutomatonMode => 'Tryb automatu';

  @override
  String get catalogParamBImag => 'b (część urojona)';

  @override
  String get catalogParamBReal => 'b (część rzeczywista)';

  @override
  String get catalogParamBarThickness => 'Grubość pręta';

  @override
  String get catalogParamBaseFrequency => 'Częstotliwość podstawowa';

  @override
  String get catalogParamBasinCount => 'Liczba basenów przyciągania';

  @override
  String get catalogParamBetaWeight => 'Waga beta';

  @override
  String get catalogParamBirthMask => 'Maska narodzin';

  @override
  String get catalogParamBranchAngle => 'Kąt rozgałęzienia';

  @override
  String get catalogParamBranchDensity => 'Gęstość gałęzi';

  @override
  String get catalogParamBranchPoint => 'Punkt rozgałęzienia';

  @override
  String get catalogParamBranchRatio => 'Proporcja gałęzi';

  @override
  String get catalogParamBranchScale => 'Skala gałęzi';

  @override
  String get catalogParamBranchSpread => 'Rozstaw gałęzi';

  @override
  String get catalogParamBulbPower => 'Potęga cebulki';

  @override
  String get catalogParamC2Imag => 'C2 (cz. urojona)';

  @override
  String get catalogParamC2Real => 'C2 (cz. rzeczywista)';

  @override
  String get catalogParamCImag => 'C (cz. urojona)';

  @override
  String get catalogParamCImagLabel => 'C (cz. urojona)';

  @override
  String get catalogParamCReal => 'C (cz. rzeczywista)';

  @override
  String get catalogParamCRealLabel => 'C (cz. rzeczywista)';

  @override
  String get catalogParamCanopySpread => 'Rozpiętość korony';

  @override
  String get catalogParamCellJitter => 'Drgania komórek';

  @override
  String get catalogParamCellScale => 'Skala komórek';

  @override
  String get catalogParamCellsPerUnit => 'Komórki na jednostkę';

  @override
  String get catalogParamChamberGrowth => 'Wzrost komory';

  @override
  String get catalogParamChildDivisor => 'Dzielnik elementu potomnego';

  @override
  String get catalogParamChildRatio => 'Proporcja elementu potomnego';

  @override
  String get catalogParamChildScale => 'Skala elementu potomnego';

  @override
  String get catalogParamChirpPeriod =>
      'Okres sygnału o zmiennej częstotliwości';

  @override
  String get catalogParamCircleRadius => 'Promień okręgu';

  @override
  String get catalogParamCircles => 'Okręgi';

  @override
  String get catalogParamCoefficientDecay => 'Zanik współczynników';

  @override
  String get catalogParamColorCount => 'Liczba kolorów';

  @override
  String get catalogParamColorMode => 'Tryb kolorów';

  @override
  String get catalogParamColorSpeed => 'Tempo zmian kolorów';

  @override
  String get catalogParamColourCycle => 'Cykl kolorów';

  @override
  String get catalogParamComplexity => 'Złożoność';

  @override
  String get catalogParamConformalWarp => 'Odkształcenie konforemne';

  @override
  String get catalogParamConstant => 'Stała';

  @override
  String get catalogParamConstantImag => 'Część urojona stałej';

  @override
  String get catalogParamConstantReal => 'Część rzeczywista stałej';

  @override
  String get catalogParamControlSeed => 'Ziarno sterujące';

  @override
  String get catalogParamCoupling => 'Sprzężenie';

  @override
  String get catalogParamCriticalOrbitMode => 'Tryb orbity krytycznej';

  @override
  String get catalogParamCriticalPerturbation => 'Zaburzenie krytyczne';

  @override
  String get catalogParamCriticalPointIm => 'Im punktu krytycznego';

  @override
  String get catalogParamCriticalPointRe => 'Re punktu krytycznego';

  @override
  String get catalogParamCurvature => 'Krzywizna';

  @override
  String get catalogParamCurveMode => 'Tryb krzywej';

  @override
  String get catalogParamCutRadius => 'Promień cięcia';

  @override
  String get catalogParamDamping => 'Tłumienie';

  @override
  String get catalogParamDeformMode => 'Tryb deformacji';

  @override
  String get catalogParamDegree => 'Stopień';

  @override
  String get catalogParamDensityGain => 'Wzmocnienie gęstości';

  @override
  String get catalogParamDepth => 'Głębokość';

  @override
  String get catalogParamDiffractionMode => 'Tryb dyfrakcji';

  @override
  String get catalogParamDiffusionU => 'Dyfuzja U';

  @override
  String get catalogParamDiffusionV => 'Dyfuzja V';

  @override
  String get catalogParamDigitBase => 'Podstawa systemu liczbowego';

  @override
  String get catalogParamDiscSize => 'Rozmiar dysku';

  @override
  String get catalogParamDiscView => 'Widok dysku';

  @override
  String get catalogParamDiskTilt => 'Nachylenie dysku';

  @override
  String get catalogParamDispersion => 'Dyspersja';

  @override
  String get catalogParamDivergenceAngle => 'Kąt rozbieżności';

  @override
  String get catalogParamDomainWarp => 'Odkształcenie dziedziny';

  @override
  String get catalogParamDrosteScale => 'Skala efektu Droste';

  @override
  String get catalogParamDualCoupling => 'Podwójne sprzężenie';

  @override
  String get catalogParamEchoScale => 'Skala echa';

  @override
  String get catalogParamEdgeFraction => 'Ułamek długości krawędzi';

  @override
  String get catalogParamEdgeWeight => 'Waga krawędzi';

  @override
  String get catalogParamEpsilon => 'Epsilon';

  @override
  String get catalogParamEquipotentialBands => 'Pasma ekwipotencjalne';

  @override
  String get catalogParamExponentBase => 'Podstawa potęgi';

  @override
  String get catalogParamExponentN1 => 'Wykładnik n1';

  @override
  String get catalogParamExponentN2 => 'Wykładnik n2';

  @override
  String get catalogParamFamilyMix => 'Mieszanie rodzin';

  @override
  String get catalogParamFeedRate => 'Tempo zasilania';

  @override
  String get catalogParamFiberWinding => 'Nawinięcie włókna';

  @override
  String get catalogParamFieldMode => 'Tryb pola';

  @override
  String get catalogParamFiligree => 'Filigran';

  @override
  String get catalogParamFlowStrength => 'Siła przepływu';

  @override
  String get catalogParamFoldAxis => 'Oś zgięcia';

  @override
  String get catalogParamFoldLimit => 'Granica odbicia';

  @override
  String get catalogParamFoldRotation => 'Obrót zgięcia';

  @override
  String get catalogParamFoldScale => 'Skala zgięcia';

  @override
  String get catalogParamFolding => 'Składanie';

  @override
  String get catalogParamFoldingVariant => 'Wariant składania';

  @override
  String get catalogParamFractalFormula => 'Wzór fraktala';

  @override
  String get catalogParamFriction => 'Tarcie';

  @override
  String get catalogParamGammaWeight => 'Waga gamma';

  @override
  String get catalogParamGeneratorCount => 'Liczba generatorów';

  @override
  String get catalogParamGraphThickness => 'Grubość wykresu';

  @override
  String get catalogParamGratingAperture => 'Apertura siatki';

  @override
  String get catalogParamGrowthCenter => 'Środek wzrostu';

  @override
  String get catalogParamGrowthSpeed => 'Tempo wzrostu';

  @override
  String get catalogParamGrowthWidth => 'Szerokość wzrostu';

  @override
  String get catalogParamHamiltonianEnergy => 'Energia hamiltonianu';

  @override
  String get catalogParamInnerScale => 'Skala wewnętrzna';

  @override
  String get catalogParamIntegrationStep => 'Krok całkowania';

  @override
  String get catalogParamIntermittency => 'Intermitencja';

  @override
  String get catalogParamInversionRadius => 'Promień inwersji';

  @override
  String get catalogParamInvolutionA => 'Inwolucja a';

  @override
  String get catalogParamIterationScheme => 'Schemat iteracji';

  @override
  String get catalogParamJuliaCIm => 'Julia: Im c';

  @override
  String get catalogParamJuliaCImaginary => 'Julia: część urojona c';

  @override
  String get catalogParamJuliaCRe => 'Julia: Re c';

  @override
  String get catalogParamJuliaCReal => 'Julia: część rzeczywista c';

  @override
  String get catalogParamJuliaImag => 'Julia: część urojona';

  @override
  String get catalogParamJuliaMode => 'Tryb Julii';

  @override
  String get catalogParamJuliaReal => 'Julia: część rzeczywista';

  @override
  String get catalogParamJumpRatio => 'Współczynnik skoku';

  @override
  String get catalogParamJumpiness => 'Skokowość';

  @override
  String get catalogParamKeepProbability => 'Prawdopodobieństwo zachowania';

  @override
  String get catalogParamKernelRadius => 'Promień jądra';

  @override
  String get catalogParamKeyframePhase => 'Faza klatki kluczowej';

  @override
  String get catalogParamKillRate => 'Tempo usuwania';

  @override
  String get catalogParamKnotTurns => 'Obroty węzła';

  @override
  String get catalogParamLacunarity => 'Lakunarność';

  @override
  String get catalogParamLambdaIm => 'Im lambda';

  @override
  String get catalogParamLambdaRe => 'Re lambda';

  @override
  String get catalogParamLatticeDensity => 'Gęstość sieci';

  @override
  String get catalogParamLatticeMode => 'Tryb sieci';

  @override
  String get catalogParamLatticeScale => 'Skala sieci';

  @override
  String get catalogParamLensMass => 'Masa soczewki';

  @override
  String get catalogParamLineThickness => 'Grubość linii';

  @override
  String get catalogParamLineWeight => 'Waga linii';

  @override
  String get catalogParamLoxodromicTwist => 'Skręt loksodromiczny';

  @override
  String get catalogParamMapVariant => 'Wariant odwzorowania';

  @override
  String get catalogParamMinEscapeIterations =>
      'Min. liczba iteracji do ucieczki';

  @override
  String get catalogParamMirrorFolds => 'Odbicia lustrzane';

  @override
  String get catalogParamMobiusP => 'Möbius: p';

  @override
  String get catalogParamMobiusQ => 'Möbius: q';

  @override
  String get catalogParamMobiusR => 'Möbius: r';

  @override
  String get catalogParamMobiusS => 'Möbius: s';

  @override
  String get catalogParamMode => 'Tryb';

  @override
  String get catalogParamModulus => 'Moduł';

  @override
  String get catalogParamModulusK => 'Moduł k';

  @override
  String get catalogParamMomentumKickL => 'Skok pędu L';

  @override
  String get catalogParamMortality => 'Śmiertelność';

  @override
  String get catalogParamMosaicMode => 'Tryb mozaiki';

  @override
  String get catalogParamMotifIdentityFixed => 'Motyw (stały)';

  @override
  String get catalogParamMotionRate => 'Tempo ruchu';

  @override
  String get catalogParamMultiplier => 'Mnożnik';

  @override
  String get catalogParamNesting => 'Zagnieżdżenie';

  @override
  String get catalogParamNewtonDamping => 'Tłumienie metody Newtona';

  @override
  String get catalogParamNodalSharpness => 'Ostrość węzłów';

  @override
  String get catalogParamNomeQ => 'Parametr eliptyczny q';

  @override
  String get catalogParamOffsetImag => 'Przesunięcie (cz. urojona)';

  @override
  String get catalogParamOffsetReal => 'Przesunięcie (cz. rzeczywista)';

  @override
  String get catalogParamOrbitDwell => 'Czas przebywania na orbicie';

  @override
  String get catalogParamOrbitSeedIm => 'Im początku orbity';

  @override
  String get catalogParamOrbitSeedRe => 'Re początku orbity';

  @override
  String get catalogParamOrbitalScale => 'Skala orbity';

  @override
  String get catalogParamOrder => 'Rząd';

  @override
  String get catalogParamOrderNu => 'Rząd (nu)';

  @override
  String get catalogParamOuterNoise => 'Szum zewnętrzny';

  @override
  String get catalogParamPackingScale => 'Skala upakowania';

  @override
  String get catalogParamPaletteShift => 'Przesunięcie palety';

  @override
  String get catalogParamPathMode => 'Tryb ścieżki';

  @override
  String get catalogParamPatternScale => 'Skala wzoru';

  @override
  String get catalogParamPearlRadius => 'Promień perły';

  @override
  String get catalogParamPetalCount => 'Liczba płatków';

  @override
  String get catalogParamPhase => 'Faza';

  @override
  String get catalogParamPhoenixCImaginary => 'Phoenix: część urojona c';

  @override
  String get catalogParamPhoenixCReal => 'Phoenix: część rzeczywista c';

  @override
  String get catalogParamPhoenixDegree => 'Stopień Phoenix';

  @override
  String get catalogParamPhoenixFeedback => 'Sprzężenie zwrotne Phoenix';

  @override
  String get catalogParamPlaneAngleA => 'Kąt płaszczyzny A';

  @override
  String get catalogParamPlaneAngleB => 'Kąt płaszczyzny B';

  @override
  String get catalogParamPlantDiffusion => 'Dyfuzja roślin';

  @override
  String get catalogParamPoints => 'Punkty';

  @override
  String get catalogParamPolygonSides => 'Boki wielokąta';

  @override
  String get catalogParamPolygonSidesP => 'Boki wielokąta p';

  @override
  String get catalogParamPolygonSpread => 'Rozstaw wielokątów';

  @override
  String get catalogParamPolygonsPerVertexQ => 'Wielokąty przy wierzchołku q';

  @override
  String get catalogParamPolylogOrder => 'Rząd polilogarytmu';

  @override
  String get catalogParamPolynomial => 'Wielomian';

  @override
  String get catalogParamPolynomialDegree => 'Stopień wielomianu';

  @override
  String get catalogParamPolynomialOrder => 'Rząd wielomianu';

  @override
  String get catalogParamPositionKickK => 'Skok położenia K';

  @override
  String get catalogParamPowerD => 'Potęga (d)';

  @override
  String get catalogParamPowerM => 'Potęga m';

  @override
  String get catalogParamPowerN => 'Potęga n';

  @override
  String get catalogParamPredation => 'Drapieżnictwo';

  @override
  String get catalogParamPredatorDeath => 'Śmiertelność drapieżników';

  @override
  String get catalogParamPredatorDiffusion => 'Dyfuzja drapieżników';

  @override
  String get catalogParamPresetScale => 'Skala ustawienia';

  @override
  String get catalogParamPreyDiffusion => 'Dyfuzja ofiar';

  @override
  String get catalogParamPreyGrowth => 'Przyrost ofiar';

  @override
  String get catalogParamPrimeP => 'Liczba pierwsza p';

  @override
  String get catalogParamQDeformation => 'Deformacja q';

  @override
  String get catalogParamQuasiFuchsianBend => 'Zgięcie quasi-fuchsowskie';

  @override
  String get catalogParamQuasiperiodicForcing => 'Wymuszenie quasi-okresowe';

  @override
  String get catalogParamRadialRepeats => 'Powtórzenia promieniowe';

  @override
  String get catalogParamRadialSymmetry => 'Symetria promieniowa';

  @override
  String get catalogParamRadiusRatio => 'Stosunek promieni';

  @override
  String get catalogParamRainfall => 'Opady';

  @override
  String get catalogParamRandomSeed => 'Ziarno losowania';

  @override
  String get catalogParamRayDensity => 'Gęstość promieni';

  @override
  String get catalogParamRaySteps => 'Kroki wzdłuż promienia';

  @override
  String get catalogParamRecursiveDetail => 'Szczegółowość rekurencji';

  @override
  String get catalogParamRefractoryPeriod => 'Okres refrakcji';

  @override
  String get catalogParamRelaxation => 'Relaksacja';

  @override
  String get catalogParamResonanceMode => 'Tryb rezonansu';

  @override
  String get catalogParamRiddleScale => 'Skala przetkania';

  @override
  String get catalogParamRidgeMix => 'Udział grzbietów';

  @override
  String get catalogParamRingCount => 'Liczba pierścieni';

  @override
  String get catalogParamRingRadius => 'Promień pierścienia';

  @override
  String get catalogParamRingsPerRing => 'Pierścienie na pierścień';

  @override
  String get catalogParamRotationPhase => 'Faza obrotu';

  @override
  String get catalogParamRotationRate => 'Prędkość obrotowa';

  @override
  String get catalogParamRotationTurns => 'Obrót (pełne obroty)';

  @override
  String get catalogParamRoughness => 'Chropowatość';

  @override
  String get catalogParamRule => 'Reguła';

  @override
  String get catalogParamSampleRadius => 'Promień próbkowania';

  @override
  String get catalogParamSamples => 'Próbki';

  @override
  String get catalogParamScale => 'Skala';

  @override
  String get catalogParamSectionRoll => 'Przechylenie przekroju';

  @override
  String get catalogParamSeed => 'Ziarno';

  @override
  String get catalogParamSeedImaginary => 'Część urojona ziarna';

  @override
  String get catalogParamSeedReal => 'Część rzeczywista ziarna';

  @override
  String get catalogParamSeedSize => 'Wielkość ziarna';

  @override
  String get catalogParamSeeds => 'Ziarna';

  @override
  String get catalogParamSeriesTerms => 'Wyrazy szeregu';

  @override
  String get catalogParamSeriesWeight => 'Waga szeregu';

  @override
  String get catalogParamSettleSteps => 'Kroki stabilizacji';

  @override
  String get catalogParamShading => 'Cieniowanie';

  @override
  String get catalogParamShape => 'Kształt';

  @override
  String get catalogParamShapeScale => 'Skala kształtu';

  @override
  String get catalogParamSharpness => 'Ostrość';

  @override
  String get catalogParamSides => 'Boki';

  @override
  String get catalogParamSpeedFactor => 'Mnożnik prędkości';

  @override
  String get catalogParamSphereRadius => 'Promień sfery';

  @override
  String get catalogParamSpin => 'Wirowanie';

  @override
  String get catalogParamSpiralArmsA => 'Ramiona spirali A';

  @override
  String get catalogParamSpiralArmsB => 'Ramiona spirali B';

  @override
  String get catalogParamStarPoints => 'Ramiona gwiazdy';

  @override
  String get catalogParamStates => 'Stany';

  @override
  String get catalogParamStopChance => 'Szansa zatrzymania';

  @override
  String get catalogParamSturmianSlope => 'Nachylenie sturmowskie';

  @override
  String get catalogParamSubstitutionSequence => 'Ciąg podstawień';

  @override
  String get catalogParamSurvivalMask => 'Maska przeżycia';

  @override
  String get catalogParamSymmetry => 'Symetria';

  @override
  String get catalogParamSymmetryM => 'Symetria m';

  @override
  String get catalogParamSymmetryOrder => 'Rząd symetrii';

  @override
  String get catalogParamSystemVariant => 'Wariant układu';

  @override
  String get catalogParamTermAAmplitude => 'Amplituda składnika A';

  @override
  String get catalogParamTermAPower => 'Potęga składnika A';

  @override
  String get catalogParamTermDAmplitude => 'Amplituda składnika D';

  @override
  String get catalogParamTermDPower => 'Potęga składnika D';

  @override
  String get catalogParamTermGAmplitude => 'Amplituda składnika G';

  @override
  String get catalogParamTermGPower => 'Potęga składnika G';

  @override
  String get catalogParamThetaFamily => 'Rodzina theta';

  @override
  String get catalogParamThreshold => 'Próg';

  @override
  String get catalogParamThueMorseRows => 'Wiersze ciągu Thuego–Morse’a';

  @override
  String get catalogParamTileMotif => 'Motyw płytki';

  @override
  String get catalogParamTilePhase => 'Faza płytki';

  @override
  String get catalogParamTileScale => 'Skala płytki';

  @override
  String get catalogParamTileShape => 'Kształt płytki';

  @override
  String get catalogParamTilesAroundVertex => 'Płytki wokół wierzchołka';

  @override
  String get catalogParamTilt => 'Nachylenie';

  @override
  String get catalogParamTipScale => 'Skala końcówki';

  @override
  String get catalogParamTongueMode => 'Tryb języka';

  @override
  String get catalogParamTraceImag => 'Część urojona śladu';

  @override
  String get catalogParamTraceReal => 'Część rzeczywista śladu';

  @override
  String get catalogParamTrackedRoot => 'Śledzony pierwiastek';

  @override
  String get catalogParamTrapImag => 'Pułapka (cz. urojona)';

  @override
  String get catalogParamTrapMode => 'Tryb pułapki';

  @override
  String get catalogParamTrapReal => 'Pułapka (cz. rzeczywista)';

  @override
  String get catalogParamTurnsPerTurn => 'Zwoje na obrót';

  @override
  String get catalogParamTwist => 'Skręt';

  @override
  String get catalogParamVariant => 'Wariant';

  @override
  String get catalogParamVariant0Pascal1Ulam => 'Wariant (0 Pascal, 1 Ulam)';

  @override
  String get catalogParamVariation => 'Odmiana';

  @override
  String get catalogParamVertices => 'Wierzchołki';

  @override
  String get catalogParamViewMode => 'Tryb widoku';

  @override
  String get catalogParamVolumeSteps => 'Kroki w objętości';

  @override
  String get catalogParamWalkerJitter => 'Drgania wędrowca';

  @override
  String get catalogParamWarpStrength => 'Siła odkształcenia';

  @override
  String get catalogParamWaterDiffusion => 'Dyfuzja wody';

  @override
  String get catalogParamWindowAngle => 'Kąt okna';

  @override
  String get catalogParamWireScale => 'Skala drutu';

  @override
  String get catalogParamWireWidth => 'Grubość drutu';

  @override
  String get catalogParamYScale => 'Skala y';

  @override
  String get catalogPreset3DFractalRelief => 'Fraktalna płaskorzeźba 3D';

  @override
  String get catalogPresetAngryRelief => 'Gniewna płaskorzeźba';

  @override
  String get catalogPresetArmada => 'Flotylla';

  @override
  String get catalogPresetAshFlame => 'Popiół i płomień';

  @override
  String get catalogPresetAsymmetricN5M2 => 'Asymetria (n=5,m=2)';

  @override
  String get catalogPresetAuroraBorealis => 'Zorza polarna';

  @override
  String get catalogPresetAxis => 'Oś';

  @override
  String get catalogPresetBarnsleyJ1Relief => 'Płaskorzeźba Barnsley J1';

  @override
  String get catalogPresetBarnsleyJ2Relief => 'Płaskorzeźba Barnsley J2';

  @override
  String get catalogPresetBarnsleyJ3Relief => 'Płaskorzeźba Barnsley J3';

  @override
  String get catalogPresetBasReliefDawn => 'Płaskorzeźba: świt';

  @override
  String get catalogPresetBasReliefDusk => 'Płaskorzeźba: zmierzch';

  @override
  String get catalogPresetBasReliefForge => 'Płaskorzeźba: kuźnia';

  @override
  String get catalogPresetBasReliefHull => 'Płaskorzeźba: kadłub';

  @override
  String get catalogPresetBasReliefIron => 'Płaskorzeźba: żelazo';

  @override
  String get catalogPresetBasReliefJade => 'Płaskorzeźba: jadeit';

  @override
  String get catalogPresetBasReliefKnot => 'Płaskorzeźba: węzeł';

  @override
  String get catalogPresetBasReliefMoonlit => 'Płaskorzeźba: blask księżyca';

  @override
  String get catalogPresetBasReliefPlains => 'Płaskorzeźba: równiny';

  @override
  String get catalogPresetBasReliefQuad => 'Płaskorzeźba: czwórka';

  @override
  String get catalogPresetBasReliefQuint => 'Płaskorzeźba: piątka';

  @override
  String get catalogPresetBasReliefSeahorse => 'Płaskorzeźba: konik morski';

  @override
  String get catalogPresetBasReliefStampede => 'Płaskorzeźba: popłoch';

  @override
  String get catalogPresetBasReliefStorm => 'Płaskorzeźba: burza';

  @override
  String get catalogPresetBasReliefSunrise => 'Płaskorzeźba: wschód słońca';

  @override
  String get catalogPresetBasReliefTrine => 'Płaskorzeźba: trygon';

  @override
  String get catalogPresetBicomplexRelief => 'Relief podwójnie zespolony';

  @override
  String get catalogPresetBiomorphRelief => 'Relief biomorfu';

  @override
  String get catalogPresetBlaschkeRelief => 'Relief Blaschkego';

  @override
  String get catalogPresetBoundaryGlow => 'Poświata na granicy';

  @override
  String get catalogPresetBoundedSphere => 'Ograniczona sfera';

  @override
  String get catalogPresetBranching => 'Rozgałęzienie';

  @override
  String get catalogPresetBreathingForm => 'Oddychający kształt';

  @override
  String get catalogPresetBulbilCluster => 'Skupisko cebulek';

  @override
  String get catalogPresetBulletShotRelief => 'Relief pocisku';

  @override
  String get catalogPresetBurningShipD100 => 'Płonący statek d=10.0';

  @override
  String get catalogPresetBurningShipD110 => 'Płonący statek d=11.0';

  @override
  String get catalogPresetBurningShipD120 => 'Płonący statek d=12.0';

  @override
  String get catalogPresetBurningShipD15 => 'Płonący statek d=1.5';

  @override
  String get catalogPresetBurningShipD25 => 'Płonący statek d=2.5';

  @override
  String get catalogPresetBurningShipD30 => 'Płonący statek d=3.0';

  @override
  String get catalogPresetBurningShipD40 => 'Płonący statek d=4.0';

  @override
  String get catalogPresetBurningShipD50 => 'Płonący statek d=5.0';

  @override
  String get catalogPresetBurningShipD60 => 'Płonący statek d=6.0';

  @override
  String get catalogPresetBurningShipD70 => 'Płonący statek d=7.0';

  @override
  String get catalogPresetBurningShipD80 => 'Płonący statek d=8.0';

  @override
  String get catalogPresetBurningShipD90 => 'Płonący statek d=9.0';

  @override
  String get catalogPresetCactusRelief => 'Relief kaktusa';

  @override
  String get catalogPresetCantorCircles => 'Okręgi Cantora';

  @override
  String get catalogPresetCarRoadRelief => 'Relief drogi';

  @override
  String get catalogPresetCathedral => 'Katedra';

  @override
  String get catalogPresetChebyshevRelief => 'Relief Czebyszewa';

  @override
  String get catalogPresetClassicBulb => 'Klasyczny Mandelbulb';

  @override
  String get catalogPresetClassicM3 => 'Klasyczny m=3';

  @override
  String get catalogPresetCleanY20 => 'Czyste Y20';

  @override
  String get catalogPresetCloseUp => 'Zbliżenie';

  @override
  String get catalogPresetCollatzRelief => 'Relief Collatza';

  @override
  String get catalogPresetCompactWirebox => 'Zwarty szkielet pudełka';

  @override
  String get catalogPresetContusedFieldsRelief => 'Relief poobijanych pól';

  @override
  String get catalogPresetCoralReef => 'Rafa koralowa';

  @override
  String get catalogPresetCoshRelief => 'Relief cosh';

  @override
  String get catalogPresetCosineRelief => 'Relief cosinusa';

  @override
  String get catalogPresetCosmicRebirth => 'Kosmiczne odrodzenie';

  @override
  String get catalogPresetCosmicWeb => 'Kosmiczna sieć';

  @override
  String get catalogPresetCowlickRelief => 'Relief kosmyka';

  @override
  String get catalogPresetCrazybrotRelief => 'Relief Crazybrot';

  @override
  String get catalogPresetCrossBasins => 'Krzyżujące się baseny';

  @override
  String get catalogPresetCrystal => 'Kryształ';

  @override
  String get catalogPresetCrystalCathedral => 'Kryształowa katedra';

  @override
  String get catalogPresetCrystalPyramid => 'Kryształowa piramida';

  @override
  String get catalogPresetCubicBasins => 'Baseny wielomianu trzeciego stopnia';

  @override
  String get catalogPresetCurvatureBands => 'Pasma krzywizny';

  @override
  String get catalogPresetCurvatureRelief => 'Relief krzywizny';

  @override
  String get catalogPresetCymbalLace => 'Koronka z talerzy';

  @override
  String get catalogPresetDamagedDoubleBrotRelief =>
      'Relief uszkodzonego DoubleBrot';

  @override
  String get catalogPresetDecagonalBoundary => 'Dziesięciokątna granica';

  @override
  String get catalogPresetDeepOcean => 'Głębia oceanu';

  @override
  String get catalogPresetDeepSeaWreck => 'Wrak w głębinach';

  @override
  String get catalogPresetDeepSlice => 'Głęboki przekrój';

  @override
  String get catalogPresetDeepSpiral => 'Głęboka spirala';

  @override
  String get catalogPresetDeepTrap => 'Głęboka pułapka';

  @override
  String get catalogPresetDendrite => 'Dendryt';

  @override
  String get catalogPresetDendriteGrowth => 'Wzrost dendrytu';

  @override
  String get catalogPresetDenseStripe => 'Gęste prążki';

  @override
  String get catalogPresetDouadyRabbit => 'Królik Douady’ego';

  @override
  String get catalogPresetDragonGlow => 'Smocza poświata';

  @override
  String get catalogPresetDragonRelief => 'Relief smoka';

  @override
  String get catalogPresetDragonSBreath => 'Oddech smoka';

  @override
  String get catalogPresetDrillRelief => 'Relief wiertła';

  @override
  String get catalogPresetDruidRelief => 'Relief druida';

  @override
  String get catalogPresetDuckyRelief => 'Relief kaczuszki';

  @override
  String get catalogPresetEatenRelief => 'Nadgryziony relief';

  @override
  String get catalogPresetElectricStorm => 'Burza z piorunami';

  @override
  String get catalogPresetElephantValley => 'Dolina słoni';

  @override
  String get catalogPresetEmberGlow => 'Blask żaru';

  @override
  String get catalogPresetEmberKnot => 'Rozżarzony węzeł';

  @override
  String get catalogPresetEmberVault => 'Żarzące się sklepienie';

  @override
  String get catalogPresetEmbossedJulia => 'Wytłaczana Julia';

  @override
  String get catalogPresetEmbossedPhoenix => 'Wytłaczany Phoenix';

  @override
  String get catalogPresetEmission => 'Emisja';

  @override
  String get catalogPresetExactOverlap => 'Dokładne pokrycie';

  @override
  String get catalogPresetExponentialRelief => 'Relief wykładniczy';

  @override
  String get catalogPresetFatouRelief => 'Relief Fatou';

  @override
  String get catalogPresetFeatherRelief => 'Relief pióra';

  @override
  String get catalogPresetFeatheredWings => 'Pierzaste skrzydła';

  @override
  String get catalogPresetFilamentJuliaRelief => 'Relief włókien Julii';

  @override
  String get catalogPresetFilamentRelief => 'Relief włókien';

  @override
  String get catalogPresetFilamentStorm => 'Burza włókien';

  @override
  String get catalogPresetFineDetail => 'Drobne szczegóły';

  @override
  String get catalogPresetFirePentagon => 'Ognisty pięciokąt';

  @override
  String get catalogPresetFirebird => 'Żar-ptak';

  @override
  String get catalogPresetFishRelief => 'Relief ryby';

  @override
  String get catalogPresetFlameRelief => 'Relief płomienia';

  @override
  String get catalogPresetFoldRelief => 'Relief zgięcia';

  @override
  String get catalogPresetFoldedSpace => 'Złożona przestrzeń';

  @override
  String get catalogPresetFullSet => 'Cały zbiór';

  @override
  String get catalogPresetGhostShip => 'Statek widmo';

  @override
  String get catalogPresetGlynnRelief => 'Relief Glynna';

  @override
  String get catalogPresetGoldenBubbles => 'Złote bańki';

  @override
  String get catalogPresetGoldenOrnaments => 'Złote ornamenty';

  @override
  String get catalogPresetHalfPowerRelief => 'Relief potęgi ½';

  @override
  String get catalogPresetHerdRelief => 'Relief stada';

  @override
  String get catalogPresetHornRelief => 'Relief rogu';

  @override
  String get catalogPresetHorseshoeKaleidoscope => 'Kalejdoskop podków';

  @override
  String get catalogPresetIceCrystal => 'Kryształ lodu';

  @override
  String get catalogPresetIceLantern => 'Lodowa latarnia';

  @override
  String get catalogPresetInfernoBox => 'Piekielne pudełko';

  @override
  String get catalogPresetInfernoCore => 'Piekielne jądro';

  @override
  String get catalogPresetInverseMandelbrotRelief =>
      'Relief odwróconego zbioru Mandelbrota';

  @override
  String get catalogPresetJuliaFilaments => 'Włókna Julii';

  @override
  String get catalogPresetLaceRosette => 'Koronkowa rozeta';

  @override
  String get catalogPresetLambdaRelief => 'Relief lambda';

  @override
  String get catalogPresetLambertWRelief => 'Relief funkcji W Lamberta';

  @override
  String get catalogPresetLatticeCrown => 'Korona z kratki';

  @override
  String get catalogPresetLichenPattern => 'Wzór porostów';

  @override
  String get catalogPresetLightningRelief => 'Relief błyskawicy';

  @override
  String get catalogPresetLightningStrike => 'Uderzenie pioruna';

  @override
  String get catalogPresetLightningTree => 'Drzewo błyskawic';

  @override
  String get catalogPresetMagnetIIRelief => 'Relief Magnet II';

  @override
  String get catalogPresetMagnetRelief => 'Relief Magnet';

  @override
  String get catalogPresetMandalaFence => 'Ogrodzenie z mandali';

  @override
  String get catalogPresetManowarRelief => 'Relief Manowar';

  @override
  String get catalogPresetMastRigging => 'Maszt i takielunek';

  @override
  String get catalogPresetMembraneGlow => 'Blask membrany';

  @override
  String get catalogPresetMidnightPhoenix => 'Phoenix o północy';

  @override
  String get catalogPresetMiniMandelbrot => 'Miniatura zbioru Mandelbrota';

  @override
  String get catalogPresetMirrorRelief => 'Lustrzany relief';

  @override
  String get catalogPresetNecklaceRelief => 'Relief naszyjnika';

  @override
  String get catalogPresetNecklaceRing => 'Krąg naszyjnika';

  @override
  String get catalogPresetNeonVoyage => 'Neonowa podróż';

  @override
  String get catalogPresetNovaClassic => 'Klasyczna Nova';

  @override
  String get catalogPresetNovaSpiral => 'Spirala Nova';

  @override
  String get catalogPresetOcticBoundary => 'Granica ósmego stopnia';

  @override
  String get catalogPresetOcticCrown => 'Korona ósmego stopnia';

  @override
  String get catalogPresetOpeningRosette => 'Rozkwitająca rozeta';

  @override
  String get catalogPresetOrganicFlow => 'Organiczny przepływ';

  @override
  String get catalogPresetOverRelaxed => 'Z nadrelaksacją';

  @override
  String get catalogPresetPearlNecklace => 'Naszyjnik z pereł';

  @override
  String get catalogPresetPentagonalBasins => 'Pięciokątne baseny';

  @override
  String get catalogPresetPlane2070 => 'Płaszczyzna 20/70';

  @override
  String get catalogPresetPlane35115 => 'Płaszczyzna 35/115';

  @override
  String get catalogPresetPlane7020 => 'Płaszczyzna 70/20';

  @override
  String get catalogPresetPlasmaSheet => 'Arkusz plazmy';

  @override
  String get catalogPresetPlateFigure => 'Figura na płycie';

  @override
  String get catalogPresetPowerSumRelief => 'Relief sumy potęg';

  @override
  String get catalogPresetPrairieThunder => 'Grzmot na prerii';

  @override
  String get catalogPresetPrisonRelief => 'Relief więzienia';

  @override
  String get catalogPresetQuadSymmetry => 'Symetria czterokrotna';

  @override
  String get catalogPresetQuadraticBody => 'Bryła kwadratowa';

  @override
  String get catalogPresetQuantumJellyfish => 'Kwantowa meduza';

  @override
  String get catalogPresetQuarticAttraction => 'Przyciąganie czwartego stopnia';

  @override
  String get catalogPresetQuarticRings => 'Pierścienie czwartego stopnia';

  @override
  String get catalogPresetQuaternionRelief => 'Relief kwaternionowy';

  @override
  String get catalogPresetRationalMapRelief => 'Relief odwzorowania wymiernego';

  @override
  String get catalogPresetRationalRelief => 'Relief wymierny';

  @override
  String get catalogPresetRauzyWindow => 'Okno Rauzy’ego';

  @override
  String get catalogPresetRelaxed => 'Z relaksacją';

  @override
  String get catalogPresetRelaxedQuartic => 'Czwarty stopień z relaksacją';

  @override
  String get catalogPresetRelief => 'Relief ℘';

  @override
  String get catalogPresetReliefGlow => 'Blask reliefu';

  @override
  String get catalogPresetRising => 'Wznoszenie';

  @override
  String get catalogPresetRookMod2 => 'Wieża mod 2';

  @override
  String get catalogPresetSapphireQuatrefoil => 'Szafirowy czteroliść';

  @override
  String get catalogPresetSeahorseValley => 'Dolina koników morskich';

  @override
  String get catalogPresetSharkFinRelief => 'Relief płetwy rekina';

  @override
  String get catalogPresetSiegelDisk => 'Dysk Siegela';

  @override
  String get catalogPresetSimonbrotRelief => 'Relief Simonbrot';

  @override
  String get catalogPresetSinZ2Relief => 'Relief sin(z²)';

  @override
  String get catalogPresetSineMandelbrotRelief =>
      'Relief sinusoidalnego zbioru Mandelbrota';

  @override
  String get catalogPresetSineRelief => 'Relief sinusa';

  @override
  String get catalogPresetSingularityRelief => 'Relief osobliwości';

  @override
  String get catalogPresetSinhRelief => 'Relief sinh';

  @override
  String get catalogPresetSolarFlare => 'Rozbłysk słoneczny';

  @override
  String get catalogPresetSpaceFractalRelief =>
      'Relief fraktala przestrzennego';

  @override
  String get catalogPresetSpiderRelief => 'Relief pająka';

  @override
  String get catalogPresetSpikyVariant => 'Kolczasty wariant';

  @override
  String get catalogPresetSpiralArms => 'Ramiona spirali';

  @override
  String get catalogPresetSpiralGalaxy => 'Galaktyka spiralna';

  @override
  String get catalogPresetSpiralWeb => 'Spiralna sieć';

  @override
  String get catalogPresetSplitComplexRelief => 'Relief liczb podwójnych';

  @override
  String get catalogPresetSquareLattice => 'Sieć kwadratowa';

  @override
  String get catalogPresetSquaresMod2 => 'Kwadraty mod 2';

  @override
  String get catalogPresetStoneFold => 'Kamienna fałda';

  @override
  String get catalogPresetStripeRelief => 'Relief prążków';

  @override
  String get catalogPresetSwirlTriad => 'Triada wirów';

  @override
  String get catalogPresetSymmetric => 'Symetria';

  @override
  String get catalogPresetSymmetricN3M3 => 'Symetria (n=3,m=3)';

  @override
  String get catalogPresetTIARelief => 'Relief TIA';

  @override
  String get catalogPresetTalisRelief => 'Relief Talis';

  @override
  String get catalogPresetTangentRelief => 'Relief tangensa';

  @override
  String get catalogPresetTanhRelief => 'Relief tanh';

  @override
  String get catalogPresetTessarineRelief => 'Relief tessaryn';

  @override
  String get catalogPresetTetrationRelief => 'Relief tetracji';

  @override
  String get catalogPresetTheVessel => 'Okręt';

  @override
  String get catalogPresetThreeBasins => 'Trzy baseny';

  @override
  String get catalogPresetThreeRoots => 'Trzy pierwiastki';

  @override
  String get catalogPresetToroidalFold => 'Toroidalne zgięcie';

  @override
  String get catalogPresetTrefoilBasins => 'Baseny trójliścia';

  @override
  String get catalogPresetTripleHorn => 'Potrójny róg';

  @override
  String get catalogPresetTwinHourglass => 'Bliźniacze klepsydry';

  @override
  String get catalogPresetTwoAndHalfRelief => 'Relief dwa i pół';

  @override
  String get catalogPresetUndefinedRelief => 'Nieokreślony relief';

  @override
  String get catalogPresetVaseRelief => 'Relief wazy';

  @override
  String get catalogPresetVeil => 'Welon';

  @override
  String get catalogPresetVioletCathedral => 'Fioletowa katedra';

  @override
  String get catalogPresetVioletShell => 'Fioletowa muszla';

  @override
  String get catalogPresetVirialRelief => 'Relief wirialny';

  @override
  String get catalogPresetVolcanicAsh => 'Popiół wulkaniczny';

  @override
  String get catalogPresetWeierstrassRelief => 'Relief Weierstrassa';

  @override
  String get catalogPresetWhiteCore => 'Biały rdzeń';

  @override
  String get catalogPresetWovenShell => 'Pleciona muszla';

  @override
  String get catalogPresetZetaRelief => 'Relief funkcji dzeta';

  @override
  String get catalogPresetZirconZityRelief => 'Relief Zircon Zity';

  @override
  String get catalogTitle34LifeB34S34 => 'Życie 3/4 B34/S34';

  @override
  String get catalogTitle3DApollonianSpherePacking =>
      'Apolońskie upakowanie sfer 3D';

  @override
  String get catalogTitleAbelianSandpile => 'Abelowa hałda piasku';

  @override
  String get catalogTitleAirplaneJulia => 'Julia – samolot';

  @override
  String get catalogTitleAizawaAttractor => 'Atraktor Aizawy';

  @override
  String get catalogTitleAlternatedIteration => 'Iteracja naprzemienna';

  @override
  String get catalogTitleAmazingBox => 'Niezwykłe pudełko';

  @override
  String get catalogTitleAmmannBeenkerTiling => 'Parkietaż Ammanna–Beenkera';

  @override
  String get catalogTitleAnnealB4678S35678 => 'Wyżarzanie B4678/S35678';

  @override
  String get catalogTitleAntiBuddhabrot => 'Anty-Buddhabrot';

  @override
  String get catalogTitleApollonianGasket => 'Uszczelka Apoloniusza';

  @override
  String get catalogTitleArneodoAttractor => 'Atraktor Arneodo';

  @override
  String get catalogTitleArnoldSCatMap => 'Odwzorowanie kota Arnolda';

  @override
  String get catalogTitleArnoldTonguesCircleMap =>
      'Języki Arnolda / odwzorowanie okręgu';

  @override
  String get catalogTitleArnouxRauzyFractal => 'Fraktal Arnoux–Rauzy’ego';

  @override
  String get catalogTitleAstralSigilLoom => 'Krosno astralnych znaków';

  @override
  String get catalogTitleAstroidFractal => 'Fraktal astroidy';

  @override
  String get moduleDla3d => 'Agregacja ograniczona dyfuzją 3D';

  @override
  String get dlaSites => 'Węzły';

  @override
  String get dlaBudget => 'Limit kroków';

  @override
  String get dlaTruncated => 'Osiągnięto limit kroków';

  @override
  String get mathDla3d =>
      'Cząstki poruszają się losowo i przylegają do sąsiednich ścian na skończonej siatce.';

  @override
  String get moduleCubicQuaternionJulia =>
      'Sześcienny zbiór Julii kwaternionów';

  @override
  String get mathFiniteConstruction =>
      'Konstrukcja skończona, nie nieskończony fraktal.';

  @override
  String get mathOrbitSample =>
      'Pokazano tylko skończoną próbkę jednej orbity.';

  @override
  String get mathSeparatedCircles =>
      'Sąsiednie okręgi są rozdzielone, a nie styczne.';

  @override
  String get mathPixelOrbitLimits =>
      'Każdy piksel rozpoczyna skończoną orbitę. Obraz nie przedstawia całego atraktora.';

  @override
  String get mathSteffensen => 'Metoda Steffensena';

  @override
  String get mathElementaryLimits =>
      'Tylko reguły 90 i 150 korzystają ze wzorów w postaci zamkniętej. Pozostałe używają tekstur.';

  @override
  String get mathRuleTexture =>
      'Shader rysuje teksturę proceduralną, a nie ewolucję według tej reguły.';

  @override
  String get mathZetaNewtonLimits =>
      'Przybliżenie funkcji dzeta za pomocą skończonej liczby wyrazów; kolor nie dowodzi zbieżności';

  @override
  String get mathAizawaLimits =>
      'Obraz przedstawia rzut sześciu krótkich trajektorii obliczonych numerycznie na płaszczyznę.';

  @override
  String get mathRayMarching => 'Śledzenie promienia krokami';

  @override
  String get mathRayMarchingLimits =>
      'Przy śledzeniu promienia krokami odległość szacuje się ze stałym limitem iteracji.';

  @override
  String get mathCubicQuaternionLimits =>
      'Rozdzielczość jest ograniczona. Szczegóły cieńsze niż jeden krok promienia mogą zniknąć.';

  @override
  String get moduleMengerSection => 'Przekrój gąbki Mengera 4D';

  @override
  String get paramMengerSlice => 'Przekrój k';

  @override
  String get mathMengerSection =>
      'Na każdym poziomie najwyżej jedna cyfra trójkowa może być równa 1. Narożniki zawsze pozostają. Jeśli nic nie widać, zresetuj widok.';

  @override
  String get moduleBakerMap => 'Odwzorowanie piekarza (kwadrat jednostkowy)';

  @override
  String get mathBakerLimits =>
      'Rozciąganie i układanie warstw. Czerwień i zieleń wskazują końcowe współrzędne. Punkty poza kwadratem są pomijane.';

  @override
  String get catalogTitleBakerWanderingDomainMap =>
      'Odwzorowanie Bakera / obszaru wędrującego';

  @override
  String get catalogTitleBarnsleyFern => 'Paproć Barnsleya';

  @override
  String get catalogTitleBasilicaJulia => 'Julia – bazylika';

  @override
  String get catalogTitleBasinEntropyUncertaintyMap =>
      'Entropia basenów / mapa niepewności';

  @override
  String get catalogTitleBedfordMcMullenCarpet => 'Dywan Bedforda–McMullena';

  @override
  String get catalogTitleBenesiFractal => 'Fraktal Benesiego';

  @override
  String get catalogTitleBesselZeroField => 'Pole zer funkcji Bessela';

  @override
  String get catalogTitleBicomplexMandelbrot =>
      'Podwójnie zespolony zbiór Mandelbrota';

  @override
  String get catalogTitleBifurcationDiagramExplorer =>
      'Przeglądarka diagramu bifurkacji';

  @override
  String get catalogTitleBiomorph => 'Biomorf';

  @override
  String get catalogTitleBlaschkeProduct => 'Iloczyn Blaschkego';

  @override
  String get catalogTitleBogdanovMap => 'Odwzorowanie Bogdanowa';

  @override
  String get catalogTitleBoualiAttractor => 'Atraktor Boualiego';

  @override
  String get catalogTitleBranchSelectedPowerZ05C =>
      'Potęga z wyborem gałęzi: z^0.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ125C =>
      'Potęga z wyborem gałęzi: z^1.25 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ27C =>
      'Potęga z wyborem gałęzi: z^2.7 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ35C =>
      'Potęga z wyborem gałęzi: z^3.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ45C =>
      'Potęga z wyborem gałęzi: z^4.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ55C =>
      'Potęga z wyborem gałęzi: z^5.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ65C =>
      'Potęga z wyborem gałęzi: z^6.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ75C =>
      'Potęga z wyborem gałęzi: z^7.5 + c';

  @override
  String get catalogTitleBranchSelectedPowerZ85C =>
      'Potęga z wyborem gałęzi: z^8.5 + c';

  @override
  String get catalogTitleBranchingTree3D => 'Rozgałęzione drzewo 3D';

  @override
  String get catalogTitleBrianSBrain => 'Mózg Briana';

  @override
  String get catalogTitleBroccoliJulia => 'Julia – brokuł';

  @override
  String get catalogTitleBuddhabrotApprox => 'Buddhabrot (przybliżenie)';

  @override
  String get catalogTitleBuddhabrotFull => 'Pełny Buddhabrot';

  @override
  String get catalogTitleBuffaloCubic => 'Buffalo trzeciego stopnia';

  @override
  String get catalogTitleBuffaloCubicJulia =>
      'Julia – Buffalo trzeciego stopnia';

  @override
  String get catalogTitleBuffaloPower7 => 'Buffalo potęgi 7';

  @override
  String get catalogTitleBugsB3567S15678 => 'Robaki B3567/S15678';

  @override
  String get catalogTitleBulbils => 'Cebulki';

  @override
  String get catalogTitleBulletShot => 'Wystrzał';

  @override
  String get catalogTitleBurkeShawAttractor => 'Atraktor Burke’a–Shawa';

  @override
  String get catalogTitleBurningShip4 => 'Płonący statek ⁴';

  @override
  String get catalogTitleBurningShip4Julia => 'Julia – płonący statek⁴';

  @override
  String get catalogTitleBurningShip5 => 'Płonący statek ⁵';

  @override
  String get catalogTitleBurningShip5Julia => 'Julia – płonący statek⁵';

  @override
  String get catalogTitleBurningShip6 => 'Płonący statek⁶';

  @override
  String get catalogTitleBurningShip6Julia => 'Julia – płonący statek⁶';

  @override
  String get catalogTitleBurningShipCubicJulia =>
      'Julia – płonący statek trzeciego stopnia';

  @override
  String get catalogTitleBurningShipD10 => 'Płonący statek d=10';

  @override
  String get catalogTitleBurningShipD11 => 'Płonący statek d=11';

  @override
  String get catalogTitleBurningShipD12 => 'Płonący statek d=12';

  @override
  String get catalogTitleBurningShipD7 => 'Płonący statek d=7';

  @override
  String get catalogTitleBurningShipD8 => 'Płonący statek d=8';

  @override
  String get catalogTitleBurningShipD9 => 'Płonący statek d=9';

  @override
  String get catalogTitleBurningShipJulia => 'Julia – płonący statek';

  @override
  String get catalogTitleBurningShipLogPolarTessellation =>
      'Logarytmiczno-biegunowy parkietaż płonącego statku';

  @override
  String get catalogTitleBurningShipPower7 => 'Płonący statek potęgi 7';

  @override
  String get catalogTitleBurningShipPower7Julia =>
      'Julia – płonący statek potęgi 7';

  @override
  String get catalogTitleBurningShipZ15 => 'Płonący statek z^1.5';

  @override
  String get catalogTitleBurningShipZ25 => 'Płonący statek z^2.5';

  @override
  String get catalogTitleCactusFractal => 'Fraktal kaktusa';

  @override
  String get catalogTitleCactusJulia => 'Julia – kaktus';

  @override
  String get catalogTitleCantorCrossCrystal => 'Kryształ krzyża Cantora';

  @override
  String get catalogTitleCantorDust => 'Pył Cantora';

  @override
  String get catalogTitleCantorDust3D => 'Pył Cantora 3D';

  @override
  String get catalogTitleCantorSet => 'Zbiór Cantora';

  @override
  String get catalogTitleCarRoad => 'Szosa';

  @override
  String get catalogTitleCauliflowerBulbJulia => 'Julia – pąk kalafiora';

  @override
  String get catalogTitleCayleyGraphFractal => 'Fraktal grafu Cayleya';

  @override
  String get catalogTitleCelticCubic => 'Celtycki trzeciego stopnia';

  @override
  String get catalogTitleCelticCubicJulia =>
      'Julia – celtycki trzeciego stopnia';

  @override
  String get catalogTitleCelticHeart => 'Celtyckie serce';

  @override
  String get catalogTitleCelticPower7 => 'Celtycki potęgi 7';

  @override
  String get catalogTitleCentrallySymmetricJulia =>
      'Julia o symetrii środkowej';

  @override
  String get catalogTitleCesaroFractal => 'Fraktal Cesàro';

  @override
  String get catalogTitleChairTiling => 'Parkietaż krzesłami';

  @override
  String get catalogTitleChebyshevFractal => 'Fraktal Czebyszewa';

  @override
  String get catalogTitleChebyshevHalleyParam => 'Parametr Czebyszewa–Halleya';

  @override
  String get catalogTitleChebyshevNodalLantern => 'Latarnia węzłów Czebyszewa';

  @override
  String get catalogTitleChenAttractor => 'Atraktor Chena';

  @override
  String get catalogTitleChenLeeAttractor => 'Atraktor Chena–Lee';

  @override
  String get catalogTitleChladniNodalField => 'Pole węzłowe Chladniego';

  @override
  String get catalogTitleChromaticArachnidLattice => 'Barwna pajęcza sieć';

  @override
  String get catalogTitleChuaSCircuit => 'Obwód Chuy';

  @override
  String get catalogTitleChuaSCircuitDoubleScroll =>
      'Obwód Chuy – podwójny zwój';

  @override
  String get catalogTitleCircleInversionGasket =>
      'Uszczelka z inwersji względem okręgów';

  @override
  String get catalogTitleCircleMapLyapunov =>
      'Wykładnik Lapunowa dla odwzorowania okręgu';

  @override
  String get catalogTitleCirclePackingConformalMap =>
      'Odwzorowanie konforemne upakowania kół';

  @override
  String get catalogTitleCliffordArms => 'Ramiona Clifforda';

  @override
  String get catalogTitleCliffordAttractor => 'Atraktor Clifforda';

  @override
  String get catalogTitleCliffordButterfly => 'Motyl Clifforda';

  @override
  String get catalogTitleCliffordCoral => 'Koralowiec Clifforda';

  @override
  String get catalogTitleCliffordCrystal => 'Kryształ Clifforda';

  @override
  String get catalogTitleCliffordDisk => 'Dysk Clifforda';

  @override
  String get catalogTitleCliffordDunes => 'Wydmy Clifforda';

  @override
  String get catalogTitleCliffordFan => 'Wachlarz Clifforda';

  @override
  String get catalogTitleCliffordFlame => 'Płomień Clifforda';

  @override
  String get catalogTitleCliffordFlower => 'Kwiat Clifforda';

  @override
  String get catalogTitleCliffordGalaxy => 'Galaktyka Clifforda';

  @override
  String get catalogTitleCliffordHearts => 'Serca Clifforda';

  @override
  String get catalogTitleCliffordInfinity => 'Nieskończoność Clifforda';

  @override
  String get catalogTitleCliffordKnot => 'Węzeł Clifforda';

  @override
  String get catalogTitleCliffordLace => 'Koronka Clifforda';

  @override
  String get catalogTitleCliffordMist => 'Mgła Clifforda';

  @override
  String get catalogTitleCliffordMoth => 'Ćma Clifforda';

  @override
  String get catalogTitleCliffordNebula => 'Mgławica Clifforda';

  @override
  String get catalogTitleCliffordOcean => 'Ocean Clifforda';

  @override
  String get catalogTitleCliffordRibbon => 'Wstęga Clifforda';

  @override
  String get catalogTitleCliffordRose => 'Róża Clifforda';

  @override
  String get catalogTitleCliffordScroll => 'Zwój Clifforda';

  @override
  String get catalogTitleCliffordShell => 'Muszla Clifforda';

  @override
  String get catalogTitleCliffordSpirals => 'Spirale Clifforda';

  @override
  String get catalogTitleCliffordStar => 'Gwiazda Clifforda';

  @override
  String get catalogTitleCliffordSwirl => 'Zawirowanie Clifforda';

  @override
  String get catalogTitleCliffordTendrils => 'Wąsy Clifforda';

  @override
  String get catalogTitleCliffordTornado => 'Tornado Clifforda';

  @override
  String get catalogTitleCliffordTorus => 'Torus Clifforda';

  @override
  String get catalogTitleCliffordVeil => 'Welon Clifforda';

  @override
  String get catalogTitleCliffordVortex => 'Wir Clifforda';

  @override
  String get catalogTitleCliffordWeb => 'Sieć Clifforda';

  @override
  String get catalogTitleCliffordWhirl => 'Kłębowisko Clifforda';

  @override
  String get catalogTitleCoagulationsB378S => 'Koagulacje B378/S';

  @override
  String get catalogTitleCoiledCoil => 'Zwinięta spirala';

  @override
  String get catalogTitleCollatzFractal => 'Fraktal Collatza';

  @override
  String get catalogTitleComplexHenonJuliaSlice =>
      'Przekrój zespolonego zbioru Julii dla odwzorowania Hénona';

  @override
  String get catalogTitleContusedFields => 'Poobijane pola';

  @override
  String get catalogTitleConwaySGameOfLifeB3S23 => 'Gra w życie Conwaya B3/S23';

  @override
  String get catalogTitleCoralGrowth2D => 'Wzrost koralowca (2D)';

  @override
  String get catalogTitleCoralGrowth3D => 'Wzrost koralowca (3D)';

  @override
  String get catalogTitleCosecantJulia => 'Julia – cosecans';

  @override
  String get catalogTitleCosecantMandelbrot => 'Mandelbrot – cosecans';

  @override
  String get catalogTitleCoshJulia => 'Julia – cosh';

  @override
  String get catalogTitleCoshMandelbrot => 'Mandelbrot – cosh';

  @override
  String get catalogTitleCosineJulia => 'Julia – cosinus';

  @override
  String get catalogTitleCosineMandelbrot => 'Mandelbrot – cosinus';

  @override
  String get catalogTitleCotangentJulia => 'Julia – cotangens';

  @override
  String get catalogTitleCotangentMandelbrot => 'Mandelbrot – cotangens';

  @override
  String get catalogTitleCoulletAttractor => 'Atraktor Coulleta';

  @override
  String get catalogTitleCoulletSystem => 'Układ Coulleta';

  @override
  String get catalogTitleCoupledLogisticMapLattice =>
      'Sieć sprzężonych odwzorowań logistycznych';

  @override
  String get catalogTitleCubeFlake => 'Płatek z sześcianów';

  @override
  String get catalogTitleCubicBurningShip => 'Płonący statek trzeciego stopnia';

  @override
  String get catalogTitleCubicConnectednessLocus =>
      'Zbiór spójności wielomianów trzeciego stopnia';

  @override
  String get catalogTitleCurvatureChaosGame => 'Gra w chaos z krzywizną';

  @override
  String get catalogTitleCyclicCA => 'Cykliczny automat (CA)';

  @override
  String get catalogTitleCyclicCAN16 => 'Cykliczny automat komórkowy (n=16)';

  @override
  String get catalogTitleCyclicCAN4 => 'Cykliczny automat komórkowy (n=4)';

  @override
  String get catalogTitleCyclicCellularAutomaton =>
      'Cykliczny automat komórkowy';

  @override
  String get catalogTitleCyclosorusFern => 'Paproć Cyclosorus';

  @override
  String get catalogTitleDLAApproximation => 'DLA (przybliżenie)';

  @override
  String get catalogTitleDadrasAttractor => 'Atraktor Dadrasa';

  @override
  String get catalogTitleDamagedDoubleBrot => 'Uszkodzony DoubleBrot';

  @override
  String get catalogTitleDampedNewton => 'Tłumiona metoda Newtona';

  @override
  String get catalogTitleDayAndNightB3678S34678 => 'Dzień i noc B3678/S34678';

  @override
  String get catalogTitleDayNight => 'Dzień i noc';

  @override
  String get catalogTitleDeJongButterfly => 'Motyl de Jonga';

  @override
  String get catalogTitleDeJongCascade => 'Kaskada de Jonga';

  @override
  String get catalogTitleDeJongClassic => 'Klasyczny atraktor de Jonga';

  @override
  String get catalogTitleDeJongCloud => 'Chmura de Jonga';

  @override
  String get catalogTitleDeJongCoral => 'Koralowiec de Jonga';

  @override
  String get catalogTitleDeJongCrescent => 'Półksiężyc de Jonga';

  @override
  String get catalogTitleDeJongDouble => 'Podwójny atraktor de Jonga';

  @override
  String get catalogTitleDeJongEye => 'Oko de Jonga';

  @override
  String get catalogTitleDeJongFiligree => 'Filigran de Jonga';

  @override
  String get catalogTitleDeJongFlame => 'Płomień de Jonga';

  @override
  String get catalogTitleDeJongFlow => 'Przepływ de Jonga';

  @override
  String get catalogTitleDeJongHurricane => 'Huragan de Jonga';

  @override
  String get catalogTitleDeJongLeaf => 'Liść de Jonga';

  @override
  String get catalogTitleDeJongMaze => 'Labirynt de Jonga';

  @override
  String get catalogTitleDeJongMesh => 'Siatka de Jonga';

  @override
  String get catalogTitleDeJongPeacock => 'Paw de Jonga';

  @override
  String get catalogTitleDeJongPetals => 'Płatki de Jonga';

  @override
  String get catalogTitleDeJongRibbon => 'Wstęga de Jonga';

  @override
  String get catalogTitleDeJongSpirals => 'Spirale de Jonga';

  @override
  String get catalogTitleDeJongStorm => 'Burza de Jonga';

  @override
  String get catalogTitleDeJongWeb => 'Sieć de Jonga';

  @override
  String get catalogTitleDeJongWhirlpool => 'Wir wodny de Jonga';

  @override
  String get catalogTitleDeRhamSelfAffineCurveFamily =>
      'Rodzina samoafinicznych krzywych de Rhama';

  @override
  String get catalogTitleDedekindEtaFractalField =>
      'Pole fraktalne funkcji eta Dedekinda';

  @override
  String get catalogTitleDeltoidFractal => 'Fraktal deltoidy';

  @override
  String get catalogTitleDendriteJulia => 'Julia – dendryt';

  @override
  String get catalogTitleDendriticTreeJulia => 'Julia – drzewo dendrytyczne';

  @override
  String get catalogTitleDequanLiAttractor => 'Atraktor Dequan Li';

  @override
  String get catalogTitleDielectricBreakdown => 'Przebicie dielektryka';

  @override
  String get catalogTitleDirichletEta => 'Funkcja eta Dirichleta';

  @override
  String get catalogTitleDodecahedralKIFS => 'Dwunastościenny KIFS';

  @override
  String get catalogTitleDomainColoring => 'Kolorowanie dziedziny';

  @override
  String get catalogTitleDomainWarpNebula =>
      'Mgławica z odkształceniem dziedziny';

  @override
  String get catalogTitleDotLifeB3S023 => 'Życie kropek B3/S023';

  @override
  String get catalogTitleDoyleSpiralPacking => 'Spiralne upakowanie Doyle’a';

  @override
  String get catalogTitleDragonCurve => 'Krzywa smoka';

  @override
  String get catalogTitleDragonJulia => 'Julia – smok';

  @override
  String get catalogTitleDrighLifeB367S23 => 'Życie Drigh B367/S23';

  @override
  String get catalogTitleDrillFractal => 'Fraktal wiertła';

  @override
  String get catalogTitleDrosteSpiral => 'Spirala Droste';

  @override
  String get catalogTitleDruidFractal => 'Fraktal druida';

  @override
  String get catalogTitleDualComplexFractal => 'Fraktal dualno-zespolony';

  @override
  String get catalogTitleDualQuaternionJulia => 'Julia – kwaterniony dualne';

  @override
  String get catalogTitleDualSubstitutionTiling =>
      'Parkietaż przez podstawienie dualne';

  @override
  String get catalogTitleDuckyFractal => 'Fraktal kaczuszki';

  @override
  String get catalogTitleDuffingMap => 'Odwzorowanie Duffinga';

  @override
  String get catalogTitleDuffingOscillatorForced =>
      'Wymuszony oscylator Duffinga';

  @override
  String get catalogTitleEaten => 'Nadgryziony';

  @override
  String get catalogTitleEdenGrowthModel => 'Model wzrostu Edena';

  @override
  String get catalogTitleEightLifeB3S238 => 'Życie ósemek B3/S238';

  @override
  String get catalogTitleEisensteinFractal => 'Fraktal Eisensteina';

  @override
  String get catalogTitleEisensteinSeriesModularField =>
      'Pole modularne szeregu Eisensteina';

  @override
  String get catalogTitleElephantValleyJulia => 'Julia – dolina słoni';

  @override
  String get catalogTitleExpAdditiveMandelbrot =>
      'Mandelbrot z dodawaniem funkcji wykładniczej';

  @override
  String get catalogTitleExponentialFractal => 'Fraktal wykładniczy';

  @override
  String get catalogTitleExponentialJulia => 'Julia wykładnicza';

  @override
  String get catalogTitleExternalRaysEquipotentialOverlay =>
      'Promienie zewnętrzne / warstwa ekwipotencjalna';

  @override
  String get catalogTitleF0212StandardMapChirikovLabel =>
      'Odwzorowanie standardowe Czyrikowa';

  @override
  String get catalogTitleF1162OrbitTrapMultiLinesCrossLabel =>
      'Pułapka orbity: skrzyżowane linie';

  @override
  String get catalogTitleFareyDiagram => 'Diagram Fareya';

  @override
  String get catalogTitleFatouDustJulia => 'Julia – pył Fatou';

  @override
  String get catalogTitleFatouExponential => 'Odwzorowanie wykładnicze Fatou';

  @override
  String get catalogTitleFatouSet => 'Zbiór Fatou';

  @override
  String get catalogTitleFeatherFractal => 'Fraktal pióra';

  @override
  String get catalogTitleFeatherJulia => 'Julia – pióro';

  @override
  String get catalogTitleFeigenbaumLogisticMap =>
      'Odwzorowanie logistyczne Feigenbauma';

  @override
  String get catalogTitleFibonacciConeBloom => 'Kwiat na stożku Fibonacciego';

  @override
  String get catalogTitleFibonacciSpiralFractal =>
      'Fraktal spirali Fibonacciego';

  @override
  String get catalogTitleFibonacciWordFractal => 'Fraktal słowa Fibonacciego';

  @override
  String get catalogTitleFiligreeJulia => 'Julia – filigran';

  @override
  String get catalogTitleFishFractal => 'Fraktal ryby';

  @override
  String get catalogTitleFixedPointIterationFractal =>
      'Fraktal iteracji punktu stałego';

  @override
  String get catalogTitleFlockB3S12 => 'Stado B3/S12';

  @override
  String get catalogTitleFlowerJulia => 'Julia – kwiat';

  @override
  String get catalogTitleFlyingBirdJulia => 'Julia – lecący ptak';

  @override
  String get catalogTitleFordCircles => 'Okręgi Forda';

  @override
  String get catalogTitleFordCirclesCayleyDisc => 'Okręgi Forda (dysk Cayleya)';

  @override
  String get catalogTitleForestFireCA => 'Automat komórkowy pożaru lasu';

  @override
  String get catalogTitleForestFireModel => 'Model pożaru lasu';

  @override
  String get catalogTitleFourWingAttractor => 'Czteroskrzydłowy atraktor';

  @override
  String get catalogTitleFourWingChaotic => 'Czteroskrzydłowy układ chaotyczny';

  @override
  String get catalogTitleFourfoldMotifMetamorphosis =>
      'Metamorfoza czterokrotnego motywu';

  @override
  String get catalogTitleFractalAntennaMinkowskiHTree =>
      'Antena fraktalna / Minkowski / drzewo H';

  @override
  String get catalogTitleFractalCanopy => 'Korona fraktalna';

  @override
  String get catalogTitleFractalDream => 'Fraktalny sen';

  @override
  String get catalogTitleFractalFlame => 'Fraktalny płomień';

  @override
  String get catalogTitleFractalFlameV0Linear =>
      'Fraktalny płomień V0 – liniowy';

  @override
  String get catalogTitleFractalFlameV10Hyperbolic =>
      'Fraktalny płomień V10 – hiperboliczny';

  @override
  String get catalogTitleFractalFlameV11Diamond =>
      'Fraktalny płomień V11 – diament';

  @override
  String get catalogTitleFractalFlameV12Ex => 'Fraktalny płomień V12 – Ex';

  @override
  String get catalogTitleFractalFlameV13Julia =>
      'Fraktalny płomień V13 – Julia';

  @override
  String get catalogTitleFractalFlameV14Bent =>
      'Fraktalny płomień V14 – zgięcie';

  @override
  String get catalogTitleFractalFlameV15Waves => 'Fraktalny płomień V15 – fale';

  @override
  String get catalogTitleFractalFlameV16Fisheye =>
      'Fraktalny płomień V16 – rybie oko';

  @override
  String get catalogTitleFractalFlameV17Popcorn =>
      'Fraktalny płomień V17 – popcorn';

  @override
  String get catalogTitleFractalFlameV18Exponential =>
      'Fraktalny płomień V18 – wykładniczy';

  @override
  String get catalogTitleFractalFlameV19Power =>
      'Fraktalny płomień V19 – potęgowy';

  @override
  String get catalogTitleFractalFlameV1Sinusoidal =>
      'Fraktalny płomień V1 – sinusoidalny';

  @override
  String get catalogTitleFractalFlameV20Cosine =>
      'Fraktalny płomień V20 – cosinus';

  @override
  String get catalogTitleFractalFlameV21Rings =>
      'Fraktalny płomień V21 – pierścienie';

  @override
  String get catalogTitleFractalFlameV22Fan =>
      'Fraktalny płomień V22 – wachlarz';

  @override
  String get catalogTitleFractalFlameV23Blob =>
      'Fraktalny płomień V23 – kropla';

  @override
  String get catalogTitleFractalFlameV24PDJ => 'Fraktalny płomień V24 – PDJ';

  @override
  String get catalogTitleFractalFlameV25Fan2 =>
      'Fraktalny płomień V25 – wachlarz 2';

  @override
  String get catalogTitleFractalFlameV26Rings2 =>
      'Fraktalny płomień V26 – pierścienie 2';

  @override
  String get catalogTitleFractalFlameV27Eyefish =>
      'Fraktalny płomień V27 – Eyefish';

  @override
  String get catalogTitleFractalFlameV28Bubble =>
      'Fraktalny płomień V28 – bańka';

  @override
  String get catalogTitleFractalFlameV29Cylinder =>
      'Fraktalny płomień V29 – walec';

  @override
  String get catalogTitleFractalFlameV2Spherical =>
      'Fraktalny płomień V2 – sferyczny';

  @override
  String get catalogTitleFractalFlameV30Perspective =>
      'Fraktalny płomień V30 – perspektywa';

  @override
  String get catalogTitleFractalFlameV31Noise => 'Fraktalny płomień V31 – szum';

  @override
  String get catalogTitleFractalFlameV32JuliaN =>
      'Fraktalny płomień V32 – JuliaN';

  @override
  String get catalogTitleFractalFlameV33JuliaScope =>
      'Fraktalny płomień V33 – JuliaScope';

  @override
  String get catalogTitleFractalFlameV34Blur =>
      'Fraktalny płomień V34 – rozmycie';

  @override
  String get catalogTitleFractalFlameV35GaussianBlur =>
      'Fraktalny płomień V35 – rozmycie Gaussa';

  @override
  String get catalogTitleFractalFlameV36RadialBlur =>
      'Fraktalny płomień V36 – rozmycie promieniowe';

  @override
  String get catalogTitleFractalFlameV37Pie =>
      'Fraktalny płomień V37 – wycinek koła';

  @override
  String get catalogTitleFractalFlameV38Ngon => 'Fraktalny płomień V38 – n-kąt';

  @override
  String get catalogTitleFractalFlameV39Curl => 'Fraktalny płomień V39 – lok';

  @override
  String get catalogTitleFractalFlameV3Swirl => 'Fraktalny płomień V3 – wir';

  @override
  String get catalogTitleFractalFlameV40Rectangles =>
      'Fraktalny płomień V40 – prostokąty';

  @override
  String get catalogTitleFractalFlameV4Horseshoe =>
      'Fraktalny płomień V4 – podkowa';

  @override
  String get catalogTitleFractalFlameV5Polar =>
      'Fraktalny płomień V5 – biegunowy';

  @override
  String get catalogTitleFractalFlameV6Handkerchief =>
      'Fraktalny płomień V6 – chusteczka';

  @override
  String get catalogTitleFractalFlameV7Heart => 'Fraktalny płomień V7 – serce';

  @override
  String get catalogTitleFractalFlameV8Disc => 'Fraktalny płomień V8 – dysk';

  @override
  String get catalogTitleFractalFlameV9Spiral =>
      'Fraktalny płomień V9 – spirala';

  @override
  String get catalogTitleFractalInterpolationCurves =>
      'Krzywe interpolacji fraktalnej';

  @override
  String get catalogTitleFractalInterpolationRelief =>
      'Relief interpolacji fraktalnej';

  @override
  String get catalogTitleFractalSpirograph => 'Spirograf fraktalny';

  @override
  String get catalogTitleFractalTalbotCarpet => 'Fraktalny dywan Talbota';

  @override
  String get catalogTitleFractalTerrainNoise => 'Fraktalny szum terenu';

  @override
  String get catalogTitleFractionalComplexCosineMap =>
      'Ułamkowe odwzorowanie cosinusowe zespolone';

  @override
  String get catalogTitleFredkinSReplicatorB1357S02468 =>
      'Replikator Fredkina B1357/S02468';

  @override
  String get catalogTitleFuchsianQuasiFuchsianLimitSet =>
      'Zbiór graniczny grupy fuchsowskiej / quasi-fuchsowskiej';

  @override
  String get catalogTitleGalaxyJulia => 'Julia – galaktyka';

  @override
  String get catalogTitleGammaFractal => 'Fraktal gamma';

  @override
  String get catalogTitleGaussMap => 'Odwzorowanie Gaussa';

  @override
  String get catalogTitleGaussianPrimeLattice => 'Sieć liczb pierwszych Gaussa';

  @override
  String get catalogTitleGeneralizedMcMullen =>
      'Uogólnione odwzorowanie McMullena';

  @override
  String get catalogTitleGenesioTesiAttractor => 'Atraktor Genesio–Tesiego';

  @override
  String get catalogTitleGerhardtSchusterTysonCA =>
      'Automat komórkowy Gerhardta–Schustera–Tysona';

  @override
  String get catalogTitleGingerbreadmanMap =>
      'Odwzorowanie piernikowego ludzika';

  @override
  String get catalogTitleGloboToroidAttractor => 'Atraktor Globo-Toroid';

  @override
  String get catalogTitleGlynnFractal => 'Fraktal Glynna';

  @override
  String get catalogTitleGnarlB1S1 => 'Sęk B1/S1';

  @override
  String get catalogTitleGoldenDragon => 'Złoty smok';

  @override
  String get catalogTitleGosperCurve => 'Krzywa Gospera';

  @override
  String get catalogTitleGossamerJulia => 'Julia – babie lato';

  @override
  String get catalogTitleGrainyJulia => 'Ziarnista Julia';

  @override
  String get catalogTitleGrayScottRd => 'Reakcja i dyfuzja Graya–Scotta';

  @override
  String get catalogTitleGreekCrossFractal => 'Fraktal krzyża greckiego';

  @override
  String get catalogTitleGreenbergHastingsCA =>
      'Automat komórkowy Greenberga–Hastingsa';

  @override
  String get catalogTitleGumowskiMiraButterfly => 'Gumowski–Mira – motyl';

  @override
  String get catalogTitleGumowskiMiraCoralReef =>
      'Gumowski–Mira – rafa koralowa';

  @override
  String get catalogTitleGumowskiMiraCrown => 'Gumowski–Mira – korona';

  @override
  String get catalogTitleGumowskiMiraFlowers => 'Gumowski–Mira – kwiaty';

  @override
  String get catalogTitleGumowskiMiraGalaxy => 'Gumowski–Mira – galaktyka';

  @override
  String get catalogTitleGumowskiMiraJellyfish => 'Gumowski–Mira – meduza';

  @override
  String get catalogTitleGumowskiMiraLace => 'Gumowski–Mira – koronka';

  @override
  String get catalogTitleGumowskiMiraLamp => 'Gumowski–Mira – lampa';

  @override
  String get catalogTitleGumowskiMiraMap => 'Gumowski–Mira – odwzorowanie';

  @override
  String get catalogTitleGumowskiMiraOctopus => 'Gumowski–Mira – ośmiornica';

  @override
  String get catalogTitleGumowskiMiraPeacock => 'Gumowski–Mira – paw';

  @override
  String get catalogTitleGumowskiMiraPropeller => 'Gumowski–Mira – śmigło';

  @override
  String get catalogTitleGumowskiMiraSeaUrchin => 'Gumowski–Mira – jeżowiec';

  @override
  String get catalogTitleGumowskiMiraShell => 'Gumowski–Mira – muszla';

  @override
  String get catalogTitleGumowskiMiraSkulls => 'Gumowski–Mira – czaszki';

  @override
  String get catalogTitleGumowskiMiraSpirals => 'Gumowski–Mira – spirale';

  @override
  String get catalogTitleGumowskiMiraStorm => 'Gumowski–Mira – burza';

  @override
  String get catalogTitleGyroidEchoReliquary => 'Relikwiarz echa gyroidy';

  @override
  String get catalogTitleHTree => 'Drzewo H';

  @override
  String get catalogTitleHadleyCirculation => 'Cyrkulacja Hadleya';

  @override
  String get catalogTitleHalfMix23 => 'Mieszanka pół na pół 2+3';

  @override
  String get catalogTitleHalleySFractal => 'Fraktal Halleya';

  @override
  String get catalogTitleHalvorsenAttractor => 'Atraktor Halvorsena';

  @override
  String get catalogTitleHeartFractal => 'Fraktal serca';

  @override
  String get catalogTitleHeartJulia => 'Julia – serce';

  @override
  String get catalogTitleHenonHeilesEscapeBasins =>
      'Baseny ucieczki Hénona–Heilesa';

  @override
  String get catalogTitleThreeplyMap => 'Odwzorowanie Threeply';

  @override
  String get catalogTitleHenonMap => 'Odwzorowanie Hénona';

  @override
  String get catalogTitleHermanRingToralBandFatou =>
      'Pierścień Hermana / pas Fatou na torusie';

  @override
  String get catalogTitleHermiteFractal => 'Fraktal Hermite’a';

  @override
  String get catalogTitleHexaflake => 'Płatek sześciokątny';

  @override
  String get catalogTitleHiddenHyperchaoticAttractor =>
      'Ukryty atraktor hiperchaotyczny';

  @override
  String get catalogTitleHigherOrderRootBasinFamily =>
      'Rodzina basenów pierwiastków wyższego rzędu';

  @override
  String get catalogTitleHilbertCurve => 'Krzywa Hilberta';

  @override
  String get catalogTitleHitomezashiStitching => 'Haft hitomezashi';

  @override
  String get catalogTitleHodgepodgeMachine => 'Maszyna Hodgepodge';

  @override
  String get catalogTitleHodgepodgeMachineSpiral =>
      'Maszyna Hodgepodge (spirala)';

  @override
  String get catalogTitleHofstadterButterfly => 'Motyl Hofstadtera';

  @override
  String get catalogTitleHoneyLifeB38S238 => 'Miodowe życie B38/S238';

  @override
  String get catalogTitleHopalongAttractor => 'Atraktor Hopalong';

  @override
  String get catalogTitleHouseholderFractal => 'Fraktal Householdera';

  @override
  String get catalogTitleHydrogenOrbital => 'Orbital wodoru';

  @override
  String get catalogTitleHyperbolicChaosGame => 'Hiperboliczna gra w chaos';

  @override
  String get catalogTitleHyperbolicCosineMandelbrot =>
      'Mandelbrot – cosinus hiperboliczny';

  @override
  String get catalogTitleHyperbolicJulia => 'Julia hiperboliczna';

  @override
  String get catalogTitleHyperbolicSineMandelbrot =>
      'Mandelbrot – sinus hiperboliczny';

  @override
  String get catalogTitleHyperbolicTangentMandelbrot =>
      'Mandelbrot – tangens hiperboliczny';

  @override
  String get catalogTitleHyperbolicTiling => 'Parkietaż hiperboliczny';

  @override
  String get catalogTitleHypercomplexNewtonQuaternionZ31 =>
      'Hiperzespolona metoda Newtona (kwaterniony z³ - 1)';

  @override
  String get catalogTitleIceballsB25678S5678 => 'Lodowe kule B25678/S5678';

  @override
  String get catalogTitleIcosahedralKIFS => 'Dwudziestościenny KIFS';

  @override
  String get catalogTitleIcosidodecahedralKIFS =>
      'KIFS dwudziestościanu ściętego w połowie krawędzi';

  @override
  String get catalogTitleIkedaMap => 'Odwzorowanie Ikedy';

  @override
  String get catalogTitleImplicitAffineFractalSurface =>
      'Uwikłana afiniczna powierzchnia fraktalna';

  @override
  String get catalogTitleInfinityJulia => 'Julia – nieskończoność';

  @override
  String get catalogTitleInverseLifeB0123478S34678 =>
      'Odwrócone życie B0123478/S34678';

  @override
  String get catalogTitleInverseMandelbrot => 'Odwrócony zbiór Mandelbrota';

  @override
  String get catalogTitleInverseQuadratic => 'Odwrotność funkcji kwadratowej';

  @override
  String get catalogTitleInversionFoldLattice => 'Sieć zgięć inwersyjnych';

  @override
  String get catalogTitleInversiveLimitSet3D => 'Zbiór graniczny inwersji 3D';

  @override
  String get catalogTitleInvertedMengerSponge => 'Odwrócona gąbka Mengera';

  @override
  String get catalogTitleJacobiSn => 'Funkcja sn Jacobiego';

  @override
  String get catalogTitleJacobiThetaFunctionField =>
      'Pole funkcji theta Jacobiego';

  @override
  String get catalogTitleJerusalemCube2DCrossSection =>
      'Kostka jerozolimska (przekrój 2D)';

  @override
  String get catalogTitleJerusalemCube3D => 'Kostka jerozolimska 3D';

  @override
  String get catalogTitleJuliaDEGlow => 'Julia – poświata DE';

  @override
  String get catalogTitleJuliaLogPolarTessellation =>
      'Julia – parkietaż logarytmiczno-biegunowy';

  @override
  String get catalogTitleJumpingJackJulia => 'Julia – pajacyk';

  @override
  String get catalogTitleKIFSMengerSponge => 'Gąbka Mengera KIFS';

  @override
  String get catalogTitleKIFSSierpinskiTetrahedron =>
      'Czworościan Sierpińskiego KIFS';

  @override
  String get catalogTitleKIFSSnowflake3D => 'Płatek śniegu KIFS 3D';

  @override
  String get catalogTitleKaleidoscopeBasic => 'Kalejdoskop – podstawowy';

  @override
  String get catalogTitleKaleidoscopeCrystal => 'Kalejdoskop – kryształ';

  @override
  String get catalogTitleKaleidoscopeFlower => 'Kalejdoskop – kwiat';

  @override
  String get catalogTitleKaleidoscopeFractal => 'Kalejdoskop – fraktal';

  @override
  String get catalogTitleKaleidoscopeGeometric => 'Kalejdoskop – geometria';

  @override
  String get catalogTitleKaleidoscopeJewel => 'Kalejdoskop – klejnot';

  @override
  String get catalogTitleKaleidoscopeJulia => 'Kalejdoskop – Julia';

  @override
  String get catalogTitleKaleidoscopeMandala => 'Kalejdoskop – mandala';

  @override
  String get catalogTitleKaleidoscopeNebula => 'Kalejdoskop – mgławica';

  @override
  String get catalogTitleKaleidoscopeRays => 'Kalejdoskop – promienie';

  @override
  String get catalogTitleKaleidoscopeRing => 'Kalejdoskop – pierścień';

  @override
  String get catalogTitleKaleidoscopeRosette => 'Kalejdoskop – rozeta';

  @override
  String get catalogTitleKaleidoscopeSnowflake => 'Kalejdoskop – płatek śniegu';

  @override
  String get catalogTitleKaleidoscopeSpiral => 'Kalejdoskop – spirala';

  @override
  String get catalogTitleKaleidoscopeStar => 'Kalejdoskop – gwiazda';

  @override
  String get catalogTitleKaleidoscopeWave => 'Kalejdoskop – fala';

  @override
  String get catalogTitleKaliMandala => 'Mandala Kalego';

  @override
  String get catalogTitleKickedHarperResonanceWeb =>
      'Sieć rezonansów impulsowego modelu Harpera';

  @override
  String get catalogTitleKickedRotator => 'Rotator impulsowy';

  @override
  String get catalogTitleKlausmeierVegetation =>
      'Roślinność w modelu Klausmeiera';

  @override
  String get catalogTitleKleinJInvariantModularField =>
      'Pole modularne j-niezmiennika Kleina';

  @override
  String get catalogTitleKleinianLimitSet => 'Zbiór graniczny grupy Kleina';

  @override
  String get catalogTitleKleinianSchottkyNecklace =>
      'Naszyjnik Kleina / Schottky’ego';

  @override
  String get catalogTitleKochAntiSnowflake => 'Antypłatek Kocha';

  @override
  String get catalogTitleKochSnowflake => 'Płatek Kocha';

  @override
  String get catalogTitleLSystemPlantsTrees => 'Rośliny / drzewa z L-systemów';

  @override
  String get catalogTitleLaceworkJulia => 'Julia – koronka';

  @override
  String get catalogTitleLacunaryNaturalBoundary =>
      'Granica naturalna szeregu z lukami';

  @override
  String get catalogTitleLaguerreFractal => 'Fraktal Laguerre’a';

  @override
  String get catalogTitleLambdaFractal => 'Fraktal lambda';

  @override
  String get catalogTitleLambdaWFractal => 'Fraktal lambda W';

  @override
  String get catalogTitleLandRushB35S234578 => 'Gorączka ziemi B35/S234578';

  @override
  String get catalogTitleLangtonSAnt => 'Mrówka Langtona';

  @override
  String get catalogTitleLattesMapJuliaSet =>
      'Zbiór Julii dla odwzorowania Lattèsa';

  @override
  String get catalogTitleLegendreFractal => 'Fraktal Legendre’a';

  @override
  String get catalogTitleLevyCCurve => 'Krzywa C Lévy’ego';

  @override
  String get catalogTitleLevyFlightBrownianPaths =>
      'Lot Lévy’ego / trajektorie ruchu Browna';

  @override
  String get catalogTitleLevyTapestry => 'Gobelin Lévy’ego';

  @override
  String get catalogTitleLichtenbergGrowth => 'Wzrost figur Lichtenberga';

  @override
  String get catalogTitleLifeLikeB0123S => 'Wariant gry w życie B0123/S';

  @override
  String get catalogTitleLifeLikeB012S => 'Wariant gry w życie B012/S';

  @override
  String get catalogTitleLifeLikeB013S => 'Wariant gry w życie B013/S';

  @override
  String get catalogTitleLifeLikeB01S => 'Wariant gry w życie B01/S';

  @override
  String get catalogTitleLifeLikeB023S => 'Wariant gry w życie B023/S';

  @override
  String get catalogTitleLifeLikeB02S => 'Wariant gry w życie B02/S';

  @override
  String get catalogTitleLifeLikeB03S => 'Wariant gry w życie B03/S';

  @override
  String get catalogTitleLifeLikeB04S => 'Wariant gry w życie B04/S';

  @override
  String get catalogTitleLifeLikeB0S => 'Wariant gry w życie B0/S';

  @override
  String get catalogTitleLifeLikeB123S => 'Wariant gry w życie B123/S';

  @override
  String get catalogTitleLifeLikeB12S => 'Wariant gry w życie B12/S';

  @override
  String get catalogTitleLifeLikeB13S => 'Wariant gry w życie B13/S';

  @override
  String get catalogTitleLifeLikeB1S => 'Wariant gry w życie B1/S';

  @override
  String get catalogTitleLifeLikeB23S => 'Wariant gry w życie B23/S';

  @override
  String get catalogTitleLifeLikeB2S => 'Wariant gry w życie B2/S';

  @override
  String get catalogTitleLifeLikeB3S => 'Wariant gry w życie B3/S';

  @override
  String get catalogTitleLifeLikeB4S => 'Wariant gry w życie B4/S';

  @override
  String get catalogTitleLifeLikeBS => 'Wariant gry w życie B/S';

  @override
  String get catalogTitleLifeWithoutDeathB3S012345678 =>
      'Życie bez śmierci B3/S012345678';

  @override
  String get catalogTitleLightningJulia => 'Julia – błyskawica';

  @override
  String get catalogTitleLiuChaoticSystem => 'Układ chaotyczny Liu';

  @override
  String get catalogTitleLiuChenAttractor => 'Atraktor Liu–Chena';

  @override
  String get catalogTitleLiveFreeOrDieB2S0 => 'Wolność albo śmierć B2/S0';

  @override
  String get catalogTitleLogSpiralFractal => 'Fraktal spirali logarytmicznej';

  @override
  String get catalogTitleLogisticLyapunov =>
      'Wykładnik Lapunowa dla odwzorowania logistycznego';

  @override
  String get catalogTitleLongLifeB345S5 => 'Długie życie B345/S5';

  @override
  String get catalogTitleLorenzAttractor2D => 'Atraktor Lorenza (2D)';

  @override
  String get catalogTitleLorenzSystem => 'Układ Lorenza';

  @override
  String get catalogTitleLoziClassic => 'Lozi – klasyczny';

  @override
  String get catalogTitleLoziCompact => 'Lozi – zwarty';

  @override
  String get catalogTitleLoziEdge => 'Lozi – krawędź';

  @override
  String get catalogTitleLoziMap => 'Odwzorowanie Loziego';

  @override
  String get catalogTitleLoziSaddle => 'Lozi – siodło';

  @override
  String get catalogTitleLoziStrange => 'Lozi – dziwny atraktor';

  @override
  String get catalogTitleLoziWide => 'Lozi – szeroki';

  @override
  String get catalogTitleLuChenAttractor => 'Atraktor Lu–Chena';

  @override
  String get catalogTitleLuSystem => 'Układ Lü';

  @override
  String get catalogTitleLuminousFoldLattice => 'Świetlista sieć zgięć';

  @override
  String get catalogTitleLyapunovFractal => 'Lyapunov – fraktal';

  @override
  String get catalogTitleMagnetFractalTypeI => 'Fraktal Magnet (typ I)';

  @override
  String get catalogTitleMagnetFractalTypeII => 'Fraktal Magnet (typ II)';

  @override
  String get catalogTitleMagnetFractalTypeIII => 'Fraktal Magnet (typ III)';

  @override
  String get catalogTitleMagnetTypeI => 'Magnet typu I';

  @override
  String get catalogTitleMagneticPendulum => 'Wahadło magnetyczne';

  @override
  String get catalogTitleManAirFire => 'Człowiek–powietrze–ogień';

  @override
  String get catalogTitleMandelJuliaDual => 'Para Mandel–Julia';

  @override
  String get catalogTitleMandelStepEscape => 'Mandel – ucieczka krokowa';

  @override
  String get catalogTitleMandelbarCubicTricorn3 =>
      'Mandelbar trzeciego stopnia (Tricorn ³)';

  @override
  String get catalogTitleMandelboxShapeInversion =>
      'Inwersja kształtu Mandelbox';

  @override
  String get catalogTitleMandelbrotCurvatureAvg =>
      'Mandelbrot – średnia krzywizna';

  @override
  String get catalogTitleMandelbrotDEGlow => 'Mandelbrot – poświata DE';

  @override
  String get catalogTitleMandelbrotHardgrad => 'Mandelbrot – ostry gradient';

  @override
  String get catalogTitleMandelbrotLogPolarTessellation =>
      'Mandelbrot – parkietaż logarytmiczno-biegunowy';

  @override
  String get catalogTitleMandelbrotMix152 => 'Mandelbrot – mieszanka 1.5+2';

  @override
  String get catalogTitleMandelbrotMix22 => 'Mandelbrot – mieszanka 2-2';

  @override
  String get catalogTitleMandelbrotMix225 => 'Mandelbrot – mieszanka 2+2.5';

  @override
  String get catalogTitleMandelbrotMix23 => 'Mandelbrot – mieszanka 2+3';

  @override
  String get catalogTitleMandelbrotMix24 => 'Mandelbrot – mieszanka 2+4';

  @override
  String get catalogTitleMandelbrotMix3234 =>
      'Mandelbrot – mieszanka trzech potęg 2+3+4';

  @override
  String get catalogTitleMandelbrotMix3246 =>
      'Mandelbrot – mieszanka trzech potęg 2+4+6';

  @override
  String get catalogTitleMandelbrotMix3357 =>
      'Mandelbrot – mieszanka trzech potęg 3+5+7';

  @override
  String get catalogTitleMandelbrotMix34 => 'Mandelbrot – mieszanka 3+4';

  @override
  String get catalogTitleMandelbrotMix3Balanced =>
      'Mandelbrot – zrównoważona mieszanka trzech potęg';

  @override
  String get catalogTitleMandelbrotMix3Fractional =>
      'Mandelbrot – mieszanka trzech potęg ułamkowych';

  @override
  String get catalogTitleMandelbrotMix3InverseTail =>
      'Mandelbrot – mieszanka trzech potęg z odwrotnym ogonem';

  @override
  String get catalogTitleMandelbrotMixJulia23 =>
      'Mieszanka Mandelbrot–Julia 2+3';

  @override
  String get catalogTitleMandelbrotMixJuliaDendrite =>
      'Mieszanka Mandelbrot–Julia – dendryt';

  @override
  String get catalogTitleMandelbrotOrbitTrap => 'Mandelbrot – pułapka orbity';

  @override
  String get catalogTitleMandelbrotPercolationCarpet =>
      'Dywan perkolacyjny Mandelbrota';

  @override
  String get catalogTitleMandelbrotSimple => 'Prosty zbiór Mandelbrota';

  @override
  String get catalogTitleMandelbrotStripeAverage =>
      'Mandelbrot – średnia prążków';

  @override
  String get catalogTitleMandelbrotTex => 'Mandelbrot – tekstura';

  @override
  String get catalogTitleMandelpinskiNecklaces => 'Naszyjniki Mandelpinski';

  @override
  String get catalogTitleManowarFractal => 'Fraktal Manowar';

  @override
  String get catalogTitleMartinHopalongClassic => 'Martin Hopalong – klasyczny';

  @override
  String get catalogTitleMartinHopalongCloud => 'Martin Hopalong – chmura';

  @override
  String get catalogTitleMartinHopalongCrystal => 'Martin Hopalong – kryształ';

  @override
  String get catalogTitleMartinHopalongDiamond => 'Martin Hopalong – diament';

  @override
  String get catalogTitleMartinHopalongGalaxy => 'Martin Hopalong – galaktyka';

  @override
  String get catalogTitleMartinHopalongMosaic => 'Martin Hopalong – mozaika';

  @override
  String get catalogTitleMartinHopalongRosette => 'Martin Hopalong – rozeta';

  @override
  String get catalogTitleMartinHopalongSpider => 'Martin Hopalong – pająk';

  @override
  String get catalogTitleMartinHopalongSpiral => 'Martin Hopalong – spirala';

  @override
  String get catalogTitleMartinHopalongStorm => 'Martin Hopalong – burza';

  @override
  String get catalogTitleMartinHopalongTight => 'Martin Hopalong – ciasny';

  @override
  String get catalogTitleMartinHopalongVortex => 'Martin Hopalong – wir';

  @override
  String get catalogTitleMartinHopalongWide => 'Martin Hopalong – szeroki';

  @override
  String get catalogTitleMatrixLogisticSpectrum =>
      'Widmo macierzowego odwzorowania logistycznego';

  @override
  String get catalogTitleMazeB3S12345 => 'Labirynt B3/S12345';

  @override
  String get catalogTitleMazeCA => 'Automat komórkowy – labirynt';

  @override
  String get catalogTitleMazeJulia => 'Julia – labirynt';

  @override
  String get catalogTitleMazeWithMiceB37S12345 =>
      'Labirynt z myszami B37/S12345';

  @override
  String get catalogTitleMcMullenMap => 'Odwzorowanie McMullena';

  @override
  String get catalogTitleMcWorterSPentigree => 'Pentigree McWortera';

  @override
  String get catalogTitleMedusaJulia => 'Julia – meduza';

  @override
  String get catalogTitleMengerCross3D => 'Krzyż Mengera 3D';

  @override
  String get catalogTitleMengerGeode => 'Geoda Mengera';

  @override
  String get catalogTitleMengerSponge2DCrossSection =>
      'Gąbka Mengera (przekrój 2D)';

  @override
  String get catalogTitleMengerSponge3DSlice => 'Gąbka Mengera (przekrój 3D)';

  @override
  String get catalogTitleMeromorphicSineJuliaZsinZ =>
      'Julia – sinus meromorficzny (z·sin z)';

  @override
  String get catalogTitleMimuraMurrayPredatorPrey =>
      'Model drapieżnik–ofiara Mimury–Murraya';

  @override
  String get catalogTitleMinkowskiQuestionMarkSternBrocot =>
      'Funkcja pytajnik Minkowskiego / drzewo Sterna–Brocota';

  @override
  String get catalogTitleMixDegenerateMandelbrot =>
      'Mieszanka zdegenerowana (Mandelbrot)';

  @override
  String get catalogTitleMobiusEchoNest => 'Gniazdo ech Möbiusa';

  @override
  String get catalogTitleMobiusRotationAngle07 => 'Kąt obrotu Möbiusa 0.7';

  @override
  String get catalogTitleMobiusTransformationJulia =>
      'Julia – przekształcenie Möbiusa';

  @override
  String get catalogTitleModularTimesTable => 'Modularna tabliczka mnożenia';

  @override
  String get catalogTitleMondrianSubdivision => 'Podział Mondriana';

  @override
  String get catalogTitleMooreCurve => 'Krzywa Moore’a';

  @override
  String get catalogTitleMooreSpiegelAttractor => 'Atraktor Moore’a–Spiegla';

  @override
  String get catalogTitleMoselySnowflake => 'Płatek Mosely’ego';

  @override
  String get catalogTitleMoselySnowflakeHeavier =>
      'Płatek Mosely’ego (cięższy)';

  @override
  String get catalogTitleMoveB368S245 => 'Ruch B368/S245';

  @override
  String get catalogTitleMultifractalPlasmaCascade =>
      'Multifraktalna kaskada plazmy';

  @override
  String get catalogTitleMultiminSlice00 => 'Przekrój Multimin 0/0';

  @override
  String get catalogTitleMultiminSlice3060 => 'Przekrój Multimin 30/60';

  @override
  String get catalogTitleMultiminSlice4545 => 'Przekrój Multimin 45/45';

  @override
  String get catalogTitleMultiminSlice9045 => 'Przekrój Multimin 90/45';

  @override
  String get catalogTitleMultirotCubicCut => 'Multirot – cięcie sześcienne';

  @override
  String get catalogTitleMultirotSixPlaneCut =>
      'Multirot – cięcie sześcioma płaszczyznami';

  @override
  String get catalogTitleNearBoundaryJulia => 'Julia przy granicy';

  @override
  String get catalogTitleNearElephantJulia => 'Julia w pobliżu słonia';

  @override
  String get catalogTitleNebulabrotApprox => 'Nebulabrot (przybliżenie)';

  @override
  String get catalogTitleNewtonCosineEscape => 'Newton – ucieczka dla cosinusa';

  @override
  String get catalogTitleNewtonFlowStreamlines => 'Linie przepływu Newtona';

  @override
  String get catalogTitleNewtonFractalZ31 => 'Fraktal Newtona (z³ - 1)';

  @override
  String get catalogTitleNewtonFractalZ41 => 'Fraktal Newtona (z⁴ - 1)';

  @override
  String get catalogTitleNewtonLeipnikAttractor => 'Atraktor Newtona–Leipnika';

  @override
  String get catalogTitleNewtonParameterPlane =>
      'Płaszczyzna parametrów metody Newtona';

  @override
  String get catalogTitleNorthernLightJulia => 'Julia – zorza polarna';

  @override
  String get catalogTitleNoseHooverAttractor => 'Atraktor Noségo–Hoovera';

  @override
  String get catalogTitleNovaCubic => 'Nova trzeciego stopnia';

  @override
  String get catalogTitleNovaCubicJulia => 'Julia – Nova trzeciego stopnia';

  @override
  String get catalogTitleNovaDegree5 => 'Nova piątego stopnia';

  @override
  String get catalogTitleNovaDegree5Julia => 'Julia – Nova piątego stopnia';

  @override
  String get catalogTitleOctahedralCrystalBloom =>
      'Kwiat z ośmiościennych kryształów';

  @override
  String get catalogTitleOctahedronFlake => 'Płatek z ośmiościanów';

  @override
  String get catalogTitleOrbitTrap3CuspHypocycloid =>
      'Pułapka orbity: hipocykloida o 3 ostrzach';

  @override
  String get catalogTitleOrbitTrap5PointStar =>
      'Pułapka orbity: gwiazda pięcioramienna';

  @override
  String get catalogTitleOrbitTrapAstroid => 'Pułapka orbity: astroida';

  @override
  String get catalogTitleOrbitTrapCardioid => 'Pułapka orbity: kardioida';

  @override
  String get catalogTitleOrbitTrapCirclePickoverStalks =>
      'Pułapka orbity: kołowe łodygi Pickovera';

  @override
  String get catalogTitleOrbitTrapCompositeMultiShape =>
      'Pułapka orbity: złożenie wielu kształtów';

  @override
  String get catalogTitleOrbitTrapConcentricRings =>
      'Pułapka orbity: współśrodkowe pierścienie';

  @override
  String get catalogTitleOrbitTrapCross => 'Pułapka orbity: krzyż';

  @override
  String get catalogTitleOrbitTrapEpicycloid => 'Pułapka orbity: epicykloida';

  @override
  String get catalogTitleOrbitTrapFieldLines => 'Pułapka orbity: linie pola';

  @override
  String get catalogTitleOrbitTrapHeartCurve => 'Pułapka orbity: krzywa serca';

  @override
  String get catalogTitleOrbitTrapHexagonalLattice =>
      'Pułapka orbity: sieć sześciokątna';

  @override
  String get catalogTitleOrbitTrapImaginaryAxisLine =>
      'Pułapka orbity: oś urojona';

  @override
  String get catalogTitleOrbitTrapLemniscate => 'Pułapka orbity: lemniskata';

  @override
  String get catalogTitleOrbitTrapLimacon => 'Pułapka orbity: ślimak Pascala';

  @override
  String get catalogTitleOrbitTrapPoint => 'Pułapka orbity: punkt';

  @override
  String get catalogTitleOrbitTrapPointCustom =>
      'Pułapka orbity: dowolny punkt';

  @override
  String get catalogTitleOrbitTrapPointOrigin =>
      'Pułapka orbity: początek układu';

  @override
  String get catalogTitleOrbitTrapRealAxisLine =>
      'Pułapka orbity: oś rzeczywista';

  @override
  String get catalogTitleOrbitTrapRing => 'Pułapka orbity: pierścień';

  @override
  String get catalogTitleOrbitTrapRoseCurve => 'Pułapka orbity: róża';

  @override
  String get catalogTitleOrbitTrapSpiral => 'Pułapka orbity: spirala';

  @override
  String get catalogTitleOrbitTrapSquare => 'Pułapka orbity: kwadrat';

  @override
  String get catalogTitleOrbitTrapSquareLattice =>
      'Pułapka orbity: sieć kwadratowa';

  @override
  String get catalogTitleOrbitTrapTextA => 'Pułapka orbity: tekst A';

  @override
  String get catalogTitleOrbitTrapTextM => 'Pułapka orbity: tekst M';

  @override
  String get catalogTitleOstrowskiSquaredOrder16 =>
      'Podwójna metoda Ostrowskiego (rząd 16)';

  @override
  String get catalogTitlePAdicMandelbrotAnnuli =>
      'p-adyczne pierścienie Mandelbrota';

  @override
  String get catalogTitlePaperfoldingCurveAtlas =>
      'Atlas krzywych składania papieru';

  @override
  String get catalogTitlePappusChain => 'Łańcuch Pappusa';

  @override
  String get catalogTitleParabolicPetalLeauFatouJulia =>
      'Julia – płatek paraboliczny (Leau–Fatou)';

  @override
  String get catalogTitlePascalUlamNumberFractals =>
      'Fraktale liczbowe Pascala / Ulama';

  @override
  String get catalogTitlePeanoCurve => 'Krzywa Peana';

  @override
  String get catalogTitlePedestrianLifeB38S23 => 'Życie pieszych B38/S23';

  @override
  String get catalogTitlePenroseTilingP3 => 'Parkietaż Penrose’a (P3)';

  @override
  String get catalogTitlePentaflake => 'Płatek pięciokątny';

  @override
  String get catalogTitlePercolationCluster => 'Klaster perkolacyjny';

  @override
  String get catalogTitlePeriod3Julia => 'Julia o okresie 3';

  @override
  String get catalogTitlePeriod4Julia => 'Julia o okresie 4';

  @override
  String get catalogTitlePeriod5Julia => 'Julia o okresie 5';

  @override
  String get catalogTitlePeriod6Julia => 'Julia o okresie 6';

  @override
  String get catalogTitlePeriod7Julia => 'Julia o okresie 7';

  @override
  String get catalogTitlePeriod8Julia => 'Julia o okresie 8';

  @override
  String get catalogTitlePeriod9Julia => 'Julia o okresie 9';

  @override
  String get catalogTitlePerpBSCubicJulia =>
      'Julia – prostopadły BS trzeciego stopnia';

  @override
  String get catalogTitlePerpendicularBS4 => 'Prostopadły BS⁴';

  @override
  String get catalogTitlePerpendicularBS5 => 'Prostopadły BS⁵';

  @override
  String get catalogTitlePerpendicularBSCubic =>
      'Prostopadły BS trzeciego stopnia';

  @override
  String get catalogTitlePerpendicularBSJulia => 'Julia – prostopadły BS';

  @override
  String get catalogTitlePerpendicularBuffalo => 'Prostopadły Buffalo';

  @override
  String get catalogTitlePerpendicularBurningShip =>
      'Prostopadły płonący statek';

  @override
  String get catalogTitlePerpendicularCeltic => 'Prostopadły celtycki';

  @override
  String get catalogTitlePerpendicularCelticCubic =>
      'Prostopadły celtycki trzeciego stopnia';

  @override
  String get catalogTitlePerpendicularJulia => 'Prostopadła Julia';

  @override
  String get catalogTitlePerpendicularMandelbrot =>
      'Prostopadły zbiór Mandelbrota';

  @override
  String get catalogTitlePerpendicularShipJulia => 'Julia – prostopadły statek';

  @override
  String get catalogTitlePeterDeJongAttractor => 'Atraktor Petera de Jonga';

  @override
  String get catalogTitlePhasePortrait => 'Portret fazowy';

  @override
  String get catalogTitlePhoenixD2 => 'Phoenix d=2';

  @override
  String get catalogTitlePhoenixD3 => 'Phoenix d=3';

  @override
  String get catalogTitlePhoenixD4 => 'Phoenix d=4';

  @override
  String get catalogTitlePhoenixJulia => 'Julia – Phoenix';

  @override
  String get catalogTitlePickoverBiomorph => 'Biomorf Pickovera';

  @override
  String get catalogTitlePinwheelTiling => 'Parkietaż wiatraczkowy';

  @override
  String get catalogTitlePlowWorldB378S012345678 =>
      'Świat pługów B378/S012345678';

  @override
  String get catalogTitlePoincareDiskTiling => 'Parkietaż dysku Poincarégo';

  @override
  String get catalogTitlePolaSierpinskiHybrid => 'Hybryda Pola–Sierpiński';

  @override
  String get catalogTitlePolarCowlick => 'Biegunowy kosmyk';

  @override
  String get catalogTitlePolygonWhirlPentagon => 'Wir wielokątów (pięciokąt)';

  @override
  String get catalogTitlePolygonWhirlSquare => 'Wir wielokątów (kwadrat)';

  @override
  String get catalogTitlePolylogarithmJuliaField =>
      'Pole Julii dla polilogarytmu';

  @override
  String get catalogTitlePopcornFractal => 'Fraktal popcornu';

  @override
  String get catalogTitlePowerSumFractal => 'Fraktal sumy potęg';

  @override
  String get catalogTitlePrison => 'Więzienie';

  @override
  String get catalogTitleProuhetTernaryQuilt => 'Trójkowa mozaika Prouheta';

  @override
  String get catalogTitlePseudoKleinian => 'Pseudokleinowski';

  @override
  String get catalogTitlePseudoLifeB357S238 => 'Pseudożycie B357/S238';

  @override
  String get catalogTitlePuzzleBall => 'Kula układanka';

  @override
  String get catalogTitlePythagorasCubeTree => 'Drzewo Pitagorasa z sześcianów';

  @override
  String get catalogTitlePythagoreanTree => 'Drzewo Pitagorasa';

  @override
  String get catalogTitleQExponentialJuliaField =>
      'Pole Julii dla funkcji q-wykładniczej';

  @override
  String get catalogTitleQiChaoticSystem => 'Układ chaotyczny Qi';

  @override
  String get catalogTitleQiChenAttractor => 'Atraktor Qi–Chena';

  @override
  String get catalogTitleQuadraticKochIsland => 'Kwadratowa wyspa Kocha';

  @override
  String get catalogTitleQuasicrystalInterference =>
      'Interferencja kwazikryształów';

  @override
  String get catalogTitleQuaternionJulia2DSlice =>
      'Kwaternionowy zbiór Julii (przekrój 2D)';

  @override
  String get catalogTitleQuaternionJulia3D => 'Kwaternionowy zbiór Julii 3D';

  @override
  String get catalogTitleQuaternionMandelbrot3D =>
      'Kwaternionowy zbiór Mandelbrota 3D';

  @override
  String get catalogTitleRabinovichFabrikantAttractor =>
      'Atraktor Rabinowicza–Fabrikanta';

  @override
  String get catalogTitleRadialCubicMap =>
      'Radialne odwzorowanie trzeciego stopnia';

  @override
  String get catalogTitleRationalMapFractal =>
      'Fraktal odwzorowania wymiernego';

  @override
  String get catalogTitleRationalMapZ3C => 'Odwzorowanie wymierne z^-3 + c';

  @override
  String get catalogTitleRationalMapZ4C => 'Odwzorowanie wymierne z^-4 + c';

  @override
  String get catalogTitleRationalMapZ5C => 'Odwzorowanie wymierne z^-5 + c';

  @override
  String get catalogTitleRationalPhyllotaxisSpokes =>
      'Szprychy filotaksji wymiernej';

  @override
  String get catalogTitleRauzyFractal => 'Fraktal Rauzy’ego';

  @override
  String get catalogTitleRayleighBenardAttractor =>
      'Atraktor Rayleigha–Bénarda';

  @override
  String get catalogTitleRecursiveAqueduct => 'Rekurencyjny akwedukt';

  @override
  String get catalogTitleRecursiveArcanaFrames => 'Rekurencyjne ramy arkanów';

  @override
  String get catalogTitleRecursiveCubeFrame =>
      'Rekurencyjny szkielet sześcianu';

  @override
  String get catalogTitleRecursiveOctagramField =>
      'Rekurencyjne pole oktagramów';

  @override
  String get catalogTitleRecursivePagoda => 'Rekurencyjna pagoda';

  @override
  String get catalogTitleRecursiveRingCircles => 'Rekurencyjne kręgi okręgów';

  @override
  String get catalogTitleRecursiveStarRosette =>
      'Rekurencyjna rozeta gwiaździsta';

  @override
  String get catalogTitleRelativisticBlackHoleLensing =>
      'Relatywistyczne soczewkowanie przez czarną dziurę';

  @override
  String get catalogTitleRepTileExplorer => 'Przeglądarka samopodobnych płytek';

  @override
  String get catalogTitleReplicator4B1357S03567 => 'Replikator 4 B1357/S03567';

  @override
  String get catalogTitleReplicatorB1357S1357 => 'Replikator B1357/S1357';

  @override
  String get catalogTitleReplicatorCA => 'Automat komórkowy – replikator';

  @override
  String get catalogTitleRidgedFractalMountains => 'Fraktalne góry z graniami';

  @override
  String get catalogTitleRiemannZetaFractal => 'Fraktal funkcji dzeta Riemanna';

  @override
  String get catalogTitleRiemannZetaNewtonBasins =>
      'Baseny Newtona dla funkcji dzeta Riemanna';

  @override
  String get catalogTitleRikitakeDynamo => 'Dynamo Rikitakego';

  @override
  String get catalogTitleRingOfRings => 'Pierścień pierścieni';

  @override
  String get catalogTitleRobinsonAttractor => 'Atraktor Robinsona';

  @override
  String get catalogTitleRosslerAttractor => 'Atraktor Rösslera';

  @override
  String get catalogTitleRosslerAttractor2D => 'Atraktor Rösslera (2D)';

  @override
  String get catalogTitleRucklidgeAttractor => 'Atraktor Rucklidge’a';

  @override
  String get catalogTitleRule150LinearCA =>
      'Liniowy automat komórkowy – reguła 150';

  @override
  String get catalogTitleRule90LinearCA =>
      'Liniowy automat komórkowy – reguła 90';

  @override
  String get catalogTitleSakaryaAttractor => 'Atraktor Sakaryi';

  @override
  String get catalogTitleSchottkyLimitSet => 'Zbiór graniczny Schottky’ego';

  @override
  String get catalogTitleSchroderSFractal => 'Fraktal Schrödera';

  @override
  String get catalogTitleScrollWavesAttractor => 'Atraktor fal spiralnych';

  @override
  String get catalogTitleSeahorseValleyJulia =>
      'Julia – dolina koników morskich';

  @override
  String get catalogTitleSeashellHorn => 'Róg muszli';

  @override
  String get catalogTitleSecantCosecantMap => 'Odwzorowanie secans / cosecans';

  @override
  String get catalogTitleSecantFractal => 'Fraktal secansa';

  @override
  String get catalogTitleSecantJulia => 'Julia – secans';

  @override
  String get catalogTitleSecantMandelbrot => 'Mandelbrot – secans';

  @override
  String get catalogTitleSeedsCA => 'Automat komórkowy – nasiona';

  @override
  String get catalogTitleSeedsCAB2S => 'Automat komórkowy – nasiona B2/S';

  @override
  String get catalogTitleSelfAffineFiniteTypeFractal =>
      'Fraktal samoafiniczny skończonego typu';

  @override
  String get catalogTitleServiettesB234S => 'Serwetki B234/S';

  @override
  String get catalogTitleShapeModulusJulia => 'Julia – moduł kształtu';

  @override
  String get catalogTitleSharkFin => 'Płetwa rekina';

  @override
  String get catalogTitleShimizuMoriokaAttractor => 'Atraktor Shimizu–Morioki';

  @override
  String get catalogTitleSiegelDiskJulia => 'Julia – dysk Siegela';

  @override
  String get catalogTitleSierpinskiArrowhead => 'Grot Sierpińskiego';

  @override
  String get catalogTitleSierpinskiCarpet => 'Dywan Sierpińskiego';

  @override
  String get catalogTitleSierpinskiCurveJulia => 'Julia – krzywa Sierpińskiego';

  @override
  String get catalogTitleSierpinskiJuliaRational =>
      'Wymierny zbiór Julii Sierpińskiego';

  @override
  String get catalogTitleSierpinskiOctahedron3D =>
      'Ośmiościan Sierpińskiego 3D';

  @override
  String get catalogTitleSierpinskiPentagon => 'Pięciokąt Sierpińskiego';

  @override
  String get catalogTitleSierpinskiTetrahedron2DProjection =>
      'Czworościan Sierpińskiego (rzut 2D)';

  @override
  String get catalogTitleSierpinskiTriangle => 'Trójkąt Sierpińskiego';

  @override
  String get catalogTitleSineJulia => 'Julia – sinus';

  @override
  String get catalogTitleSineMandelbrot => 'Mandelbrot – sinus';

  @override
  String get catalogTitleSineMapLyapunov =>
      'Wykładnik Lapunowa dla odwzorowania sinusowego';

  @override
  String get catalogTitleSingularity => 'Osobliwość';

  @override
  String get catalogTitleSinhFractal => 'Fraktal sinh';

  @override
  String get catalogTitleSinhJulia => 'Julia – sinh';

  @override
  String get catalogTitleSinhMandelbrot => 'Mandelbrot – sinh';

  @override
  String get catalogTitleSlowBlobB367S23478 => 'Powolna kropla B367/S23478';

  @override
  String get catalogTitleSlowStainsB36S378 => 'Powolne plamy B36/S378';

  @override
  String get catalogTitleSnowCrystal => 'Kryształ śniegu';

  @override
  String get catalogTitleSnowflakesB1S12345678 => 'Płatki śniegu B1/S12345678';

  @override
  String get catalogTitleSpaceFractal => 'Fraktal przestrzenny';

  @override
  String get catalogTitleSparseDustJulia => 'Julia – rozproszony pył';

  @override
  String get catalogTitleSphereflake => 'Płatek z kul';

  @override
  String get catalogTitleSphericalChaosGame => 'Sferyczna gra w chaos';

  @override
  String get catalogTitleSphinxTiling => 'Parkietaż sfinksami';

  @override
  String get catalogTitleSpiderFractal => 'Fraktal pająka';

  @override
  String get catalogTitleSpiderJulia => 'Julia – pająk';

  @override
  String get catalogTitleSpiralJulia => 'Julia – spirala';

  @override
  String get catalogTitleSplitComplexFractal => 'Fraktal liczb podwójnych';

  @override
  String get catalogTitleSpringJulia => 'Julia – sprężyna';

  @override
  String get catalogTitleSprottCaseA => 'Sprott – przypadek A';

  @override
  String get catalogTitleSprottCaseB => 'Sprott – przypadek B';

  @override
  String get catalogTitleSprottCaseC => 'Sprott – przypadek C';

  @override
  String get catalogTitleSprottCaseD => 'Sprott – przypadek D';

  @override
  String get catalogTitleSprottCaseE => 'Sprott – przypadek E';

  @override
  String get catalogTitleSprottCaseF => 'Sprott – przypadek F';

  @override
  String get catalogTitleStableSquareTuringModel =>
      'Model Turinga ze stabilnymi kwadratami';

  @override
  String get catalogTitleStainsB3678S235678 => 'Plamy B3678/S235678';

  @override
  String get catalogTitleStandardMapChirikov =>
      'Odwzorowanie standardowe (Czyrikow)';

  @override
  String get catalogTitleStandardMapChirikovK097 =>
      'Odwzorowanie standardowe (Czyrikow K=0.97)';

  @override
  String get catalogTitleStandardMapK20 => 'Odwzorowanie standardowe K=2.0';

  @override
  String get catalogTitleStandardMapK60 => 'Odwzorowanie standardowe K=6.0';

  @override
  String get catalogTitleStarJulia => 'Julia – gwiazda';

  @override
  String get catalogTitleSteffensenOrder8 => 'Metoda Steffensena rzędu 8';

  @override
  String get catalogTitleSteinerChain => 'Łańcuch Steinera';

  @override
  String get catalogTitleStrangeNonchaoticAttractor =>
      'Dziwny atraktor niechaotyczny';

  @override
  String get catalogTitleSubstitutionDiffractionField =>
      'Pole dyfrakcji podstawień';

  @override
  String get catalogTitleSuperexponential => 'Funkcja superwykładnicza';

  @override
  String get catalogTitleSuperformulaBloom => 'Kwiat superformuły';

  @override
  String get catalogTitleSuperfractalMorphRandomIFS =>
      'Przemiana superfraktala (losowy IFS)';

  @override
  String get catalogTitleSvenssonArc => 'Łuk Svenssona';

  @override
  String get catalogTitleSvenssonAttractor => 'Atraktor Svenssona';

  @override
  String get catalogTitleSvenssonBay => 'Zatoka Svenssona';

  @override
  String get catalogTitleSvenssonBloom => 'Kwiat Svenssona';

  @override
  String get catalogTitleSvenssonClassic => 'Klasyczny atraktor Svenssona';

  @override
  String get catalogTitleSvenssonCoral => 'Koralowiec Svenssona';

  @override
  String get catalogTitleSvenssonCyclone => 'Cyklon Svenssona';

  @override
  String get catalogTitleSvenssonDisk => 'Dysk Svenssona';

  @override
  String get catalogTitleSvenssonEye => 'Oko Svenssona';

  @override
  String get catalogTitleSvenssonFan => 'Wachlarz Svenssona';

  @override
  String get catalogTitleSvenssonHalo => 'Aureola Svenssona';

  @override
  String get catalogTitleSvenssonIris => 'Tęczówka Svenssona';

  @override
  String get catalogTitleSvenssonLace => 'Koronka Svenssona';

  @override
  String get catalogTitleSvenssonMandala => 'Mandala Svenssona';

  @override
  String get catalogTitleSvenssonMist => 'Mgła Svenssona';

  @override
  String get catalogTitleSvenssonNet => 'Sieć Svenssona';

  @override
  String get catalogTitleSvenssonPetals => 'Płatki Svenssona';

  @override
  String get catalogTitleSvenssonStorm => 'Burza Svenssona';

  @override
  String get catalogTitleSvenssonTornado => 'Tornado Svenssona';

  @override
  String get catalogTitleSvenssonTwist => 'Skręt Svenssona';

  @override
  String get catalogTitleSvenssonWave => 'Fala Svenssona';

  @override
  String get catalogTitleSwirlJulia => 'Julia – wir';

  @override
  String get catalogTitleSymmetricIcon => 'Symetryczna ikona';

  @override
  String get catalogTitleTORTOISEToroidalFractal =>
      'Fraktal toroidalny TORTOISE';

  @override
  String get catalogTitleTSUCSAttractor => 'Atraktor TSUCS';

  @override
  String get catalogTitleTSquareFractal => 'Fraktal kwadratów T';

  @override
  String get catalogTitleTakagiBlancmangeDevilStaircase =>
      'Funkcja Takagiego / blancmange / diabelskie schody';

  @override
  String get catalogTitleTalisFractal => 'Fraktal Talis';

  @override
  String get catalogTitleTamariAttractor => 'Atraktor Tamariego';

  @override
  String get catalogTitleTangentFractal => 'Fraktal tangensa';

  @override
  String get catalogTitleTangentJulia => 'Julia – tangens';

  @override
  String get catalogTitleTangentMandelbrot => 'Mandelbrot – tangens';

  @override
  String get catalogTitleTanhJulia => 'Julia – tanh';

  @override
  String get catalogTitleTanhMandelbrot => 'Mandelbrot – tanh';

  @override
  String get catalogTitleTaylorSeriesFractal => 'Fraktal szeregu Taylora';

  @override
  String get catalogTitleTempestAuroraTides => 'Burzliwe przypływy zorzy';

  @override
  String get catalogTitleTentMap => 'Odwzorowanie namiotowe';

  @override
  String get catalogTitleTerdragon => 'Potrójny smok';

  @override
  String get catalogTitleTernaryCayleyLumen => 'Trójdzielne światło Cayleya';

  @override
  String get catalogTitleTessarineJulia => 'Julia – tessaryny';

  @override
  String get catalogTitleTetrahedralOrbitLantern =>
      'Latarnia orbit czworościennych';

  @override
  String get catalogTitleTetrationFractal => 'Fraktal tetracji';

  @override
  String get catalogTitleTgladSFormula => 'Wzór Tglada';

  @override
  String get catalogTitleTheHatMonotile => 'Monopłytka „Kapelusz”';

  @override
  String get catalogTitleTheSpectreMonotile => 'Monopłytka „Widmo”';

  @override
  String get catalogTitleThistleJulia => 'Julia – oset';

  @override
  String get catalogTitleThomaePopcornFunction => 'Funkcja popcornowa Thomaego';

  @override
  String get catalogTitleThomasAttractor => 'Atraktor Thomasa';

  @override
  String get catalogTitleThueMorseQuilt => 'Mozaika Thuego–Morse’a';

  @override
  String get catalogTitleTimeModulatedMandelbulb =>
      'Mandelbulb z modulacją w czasie';

  @override
  String get catalogTitleTinkerbellClassic => 'Tinkerbell – klasyczna';

  @override
  String get catalogTitleTinkerbellDistorted => 'Tinkerbell – zniekształcona';

  @override
  String get catalogTitleTinkerbellMap => 'Odwzorowanie Tinkerbell';

  @override
  String get catalogTitleTinkerbellRing => 'Tinkerbell – pierścień';

  @override
  String get catalogTitleTinkerbellWing => 'Tinkerbell – skrzydło';

  @override
  String get catalogTitleTranscendentalSin => 'Sinus przestępny';

  @override
  String get catalogTitleTricornCubic => 'Tricorn trzeciego stopnia';

  @override
  String get catalogTitleTricornCubicJulia =>
      'Julia – Tricorn trzeciego stopnia';

  @override
  String get catalogTitleTricornLogPolarTessellation =>
      'Tricorn – parkietaż logarytmiczno-biegunowy';

  @override
  String get catalogTitleTruchetFractalMosaic => 'Fraktalna mozaika Trucheta';

  @override
  String get catalogTitleTurmite => 'Turmita';

  @override
  String get catalogTitleTwinDragon => 'Bliźniaczy smok';

  @override
  String get catalogTitleTwinSpiralJulia => 'Julia – bliźniacze spirale';

  @override
  String get catalogTitleTwistedRingCircles => 'Skręcone kręgi okręgów';

  @override
  String get catalogTitleUlamWarburtonToothpickAutomata =>
      'Automaty Ulama–Warburtona / wykałaczkowe';

  @override
  String get catalogTitleUndefinedFractal => 'Fraktal nieokreślony';

  @override
  String get catalogTitleVase => 'Waza';

  @override
  String get catalogTitleVicsekFractal => 'Fraktal Vicseka';

  @override
  String get catalogTitleVirialFractal => 'Fraktal wirialny';

  @override
  String get catalogTitleVogelPhyllotaxis => 'Filotaksja Vogla';

  @override
  String get catalogTitleVoronoiFractalCrackle => 'Fraktalne spękania Woronoja';

  @override
  String get catalogTitleWadaRiddledBasinVisualizer =>
      'Wizualizacja basenów Wady / basenów przetykanych';

  @override
  String get catalogTitleWalledCitiesB45678S2345 =>
      'Miasta za murami B45678/S2345';

  @override
  String get catalogTitleWangSunAttractor => 'Atraktor Wanga–Suna';

  @override
  String get catalogTitleWangSunCangAttractor => 'Atraktor Wanga–Suna–Canga';

  @override
  String get catalogTitleWashedAway => 'Zmyte przez wodę';

  @override
  String get catalogTitleWeierstrassElliptic =>
      'Funkcja eliptyczna Weierstrassa';

  @override
  String get catalogTitleWeierstrassFunction => 'Funkcja Weierstrassa';

  @override
  String get catalogTitleWeierstrassFunctionA03B7 =>
      'Funkcja Weierstrassa (a=0.3, b=7)';

  @override
  String get catalogTitleWeierstrassRoots => 'Pierwiastki Weierstrassa';

  @override
  String get catalogTitleWildKnotPearlLimitSet =>
      'Zbiór graniczny pereł dzikiego węzła';

  @override
  String get catalogTitleWolframRule30 => 'Reguła 30 Wolframa';

  @override
  String get catalogTitleXORMunchingSquares => 'Chrupiące kwadraty XOR';

  @override
  String get catalogTitleYuWangAttractor => 'Atraktor Yu–Wanga';

  @override
  String get catalogTitleZOrderCurveMorton => 'Krzywa Z (Mortona)';

  @override
  String get catalogTitleZaslavskiiMap => 'Zaslavskii – odwzorowanie';

  @override
  String get catalogTitleZaslavskyMap => 'Zaslavsky – odwzorowanie';

  @override
  String get catalogTitleZhouChenAttractor => 'Atraktor Zhou–Chena';

  @override
  String get catalogTitleZigZagJulia => 'Julia – zygzak';

  @override
  String get catalogTitleZonePlateMoire => 'Mora płytki strefowej';

  @override
  String get tabExplore => 'Odkrywaj';

  @override
  String get gaussianWalk => 'Wędrówka';

  @override
  String get gaussianZoomIn => 'Powiększ';

  @override
  String get gaussianZoomOut => 'Pomniejsz';

  @override
  String get gaussianMapOnly =>
      'Dokładna mapa ograniczonego obszaru — wędrówka i wyszukiwanie składowych nie są jeszcze dostępne.';

  @override
  String gaussianDomain(int bound) {
    return 'Obliczony obszar B=$bound: −B ≤ a,b ≤ B; poza nim brak obliczeń';
  }

  @override
  String get gaussianComputing => 'Dokładne wyznaczanie liczb pierwszych…';

  @override
  String gaussianReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potwierdzonej liczby pierwszej',
      many: '$count potwierdzonych liczb pierwszych',
      few: '$count potwierdzone liczby pierwsze',
      one: '1 potwierdzona liczba pierwsza',
    );
    return 'Gotowe: $_temp0';
  }

  @override
  String get gaussianError =>
      'Obliczenia nie powiodły się. Spróbuj ponownie lub zmniejsz obszar.';

  @override
  String get gaussianBound => 'Połowa szerokości obszaru B (1–128)';

  @override
  String get gaussianInvalidBound => 'Wpisz liczbę całkowitą od 1 do 128.';

  @override
  String get gaussianCoordinates => 'Podaj całkowite współrzędne a i b.';

  @override
  String get gaussianSelect => 'Wybierz kandydata';

  @override
  String get gaussianSetStart => 'Ustaw początek';

  @override
  String get gaussianStepLimit => 'Maksymalny kwadrat długości kroku';

  @override
  String get gaussianPlay => 'Uruchom wzrost promienia';

  @override
  String get gaussianPause => 'Wstrzymaj wzrost promienia';

  @override
  String get gaussianStep => 'Przejdź do kandydata';

  @override
  String get gaussianUndo => 'Cofnij krok';

  @override
  String get gaussianResetPath => 'Wyzeruj ścieżkę';

  @override
  String get gaussianBoundaryUnknown => ' · możliwy ciąg dalszy za granicą';

  @override
  String get gaussianBoundaryContained => ' · nie wykryto styku z granicą';

  @override
  String gaussianPathState(int steps, int size, String truncated) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps kroku',
      many: '$steps kroków',
      few: '$steps kroki',
      one: '1 krok',
    );
    String _temp1 = intl.Intl.pluralLogic(
      size,
      locale: localeName,
      other: '$size liczby pierwszej',
      many: '$size liczb pierwszych',
      few: '$size liczby pierwsze',
      one: '1 liczba pierwsza',
    );
    return 'Ścieżka: $_temp0 · składowa: $_temp1$truncated';
  }

  @override
  String gaussianRoot(int a, int b, int steps) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps kroku',
      many: '$steps kroków',
      few: '$steps kroki',
      one: '1 krok',
    );
    return 'Początek: ($a, $b) · $_temp0';
  }

  @override
  String gaussianCandidate(int a, int b, int norm, String state) {
    return 'Kandydat: ($a, $b) · norma $norm · $state';
  }

  @override
  String get gaussianPrime => 'Liczba pierwsza Gaussa';

  @override
  String get gaussianComposite => 'nie jest liczbą pierwszą Gaussa';

  @override
  String get gaussianUncomputed => 'brak obliczeń — poza obszarem';

  @override
  String get gaussianUnavailable =>
      'Efekty, porównywanie i analiza Fouriera są dostępne tylko w trybie „Odkrywaj”.';

  @override
  String get gaussianAbout => 'Podstawy matematyczne';

  @override
  String get gaussianMath =>
      'Poza osiami a+bi jest liczbą pierwszą, gdy a²+b² jest zwykłą liczbą pierwszą. Na osi wartość bezwzględna niezerowej współrzędnej musi być liczbą pierwszą i dawać resztę 3 z dzielenia przez 4. Wykluczamy początek układu i jedności. Ta skończona mapa nie dowodzi twierdzenia o nieskończonej fosie.';

  @override
  String get quaternionBack => 'Wróć do mapy Gaussa';

  @override
  String get quaternionTitle => 'Przekrój kwaternionów o normie pierwszej';

  @override
  String quaternionDisclosure(int slice) {
    return 'Punkty całkowite (a,b,c,d), −6 ≤ a,b,c ≤ 6 · d = $slice · N(q)=a²+b²+c²+d² jest zwykłą liczbą pierwszą; tylko przekrój przy stałym d.';
  }

  @override
  String quaternionSelected(int a, int b, int c, int d, int norm) {
    return 'Wybrano ($a, $b, $c, $d) · norma $norm';
  }

  @override
  String quaternionWalkState(int steps, int size, int slice, String boundary) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps kroku',
      many: '$steps kroków',
      few: '$steps kroki',
      one: '1 krok',
    );
    return 'Wędrówka: $_temp0 · składowa $size · tylko przy stałym d=$slice · $boundary';
  }

  @override
  String get quaternionBoundaryMayContinue => 'możliwy ciąg dalszy za granicą';

  @override
  String get quaternionBoundaryContained => 'w granicach obszaru';

  @override
  String quaternionStepLimit(int limit) {
    return 'Limit kwadratu długości kroku: $limit';
  }

  @override
  String get quaternionStep => 'Krok';

  @override
  String get quaternionUndo => 'Cofnij krok';

  @override
  String get quaternionResetPath => 'Wyzeruj ścieżkę';

  @override
  String get quaternionCapture => 'Zapisz PNG';

  @override
  String get quaternionCaptureRequires3d =>
      'Przełącz na widok 3D, aby zapisać wykres w formacie PNG.';

  @override
  String get quaternionCaptured =>
      'Zapisano widok przy stałym d w formacie PNG';

  @override
  String get quaternionDecreaseSlice => 'Zmniejsz stałą d';

  @override
  String get quaternionIncreaseSlice => 'Zwiększ stałą d';

  @override
  String get quaternionCoordinateList => 'Lista współrzędnych';

  @override
  String get quaternionView3d => 'Widok 3D';

  @override
  String get quaternionResetView => 'Przywróć widok';

  @override
  String get quaternionNormLegend =>
      'Legenda norm: widać tylko normy będące zwykłymi liczbami pierwszymi · obrót kamery zmienia rzut, a nie skład zbioru';

  @override
  String get quaternionPointsSemantic =>
      'Punkty kwaternionowe o normie pierwszej. Obracaj widok strzałkami. Aby wybrać nakładające się punkty, użyj listy współrzędnych.';

  @override
  String get quaternionListSemantic =>
      'Współrzędne kwaternionów o normie pierwszej. Aktywuj wiersz, aby podejrzeć punkt.';

  @override
  String get tabFavorites => 'Ulubione';

  @override
  String get tabSettings => 'Ustawienia';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageSystem => 'Systemowy';

  @override
  String get settingsLanguageSaveFailed =>
      'Nie udało się zapisać języka. Spróbuj ponownie.';

  @override
  String get settingsPreferenceSaveFailed =>
      'Nie udało się zapisać tej zmiany. Spróbuj ponownie.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get catalogTitle => 'Katalog fraktali';

  @override
  String get semanticExploreCatalog => 'Przeglądaj katalog';

  @override
  String get viewerBackToCatalog => 'Wróć do katalogu';

  @override
  String get viewerAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get viewerRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get autoExploreSaveView => 'Zapisz ten widok';

  @override
  String get viewerAddedToFavorites => 'Dodano do ulubionych';

  @override
  String get viewerRemovedFromFavorites => 'Usunięto z ulubionych';

  @override
  String get catalogFavoriteSaveFailed =>
      'Nie udało się zapisać zmiany w ulubionych. Spróbuj ponownie.';

  @override
  String get catalogStartHere => 'Zacznij tutaj';

  @override
  String get catalogRecent => 'Ostatnie';

  @override
  String get catalogAllDimensions => 'Wszystkie wymiary';

  @override
  String catalogDimensionFilterLabel(String value) {
    return 'Filtr wymiaru: $value';
  }

  @override
  String get catalogDimensionFilterHint => 'Otwiera menu';

  @override
  String get catalogSearchByNameFormulaOrFamily =>
      'Szukaj według nazwy, wzoru lub rodziny';

  @override
  String get catalogNameFormulaOrFamily => 'Nazwa, wzór lub rodzina';

  @override
  String get catalogSearchHint => 'Szukaj fraktali';

  @override
  String get catalogFavoritesEmpty =>
      'Nie masz jeszcze ulubionych. Dotknij gwiazdki przy fraktalu, aby go tu dodać.';

  @override
  String get catalogRecentEmpty =>
      'Nie otwarto jeszcze żadnego fraktala. Tutaj zobaczysz ostatnio otwarte fraktale.';

  @override
  String get catalogGoToExplore => 'Przejdź do „Odkrywaj”';

  @override
  String get catalogSearchEmpty => 'Żaden fraktal nie pasuje do wyszukiwania.';

  @override
  String get catalogSearchSuggestion =>
      'Wpisz nazwę rodziny, np. Julia lub Lyapunov.';

  @override
  String get catalogApproximatePreview =>
      'Podgląd przybliżony, obniżona jakość';

  @override
  String get catalogApproximatePreviewShort => 'Przybliżenie';

  @override
  String get catalogMathDetails => 'Wzór i ograniczenia';

  @override
  String get actionClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get catalogClearFilters => 'Wyczyść wszystko';

  @override
  String catalogResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '1 wynik',
    );
    return '$_temp0';
  }

  @override
  String get viewerTitle => 'Przeglądarka fraktali';

  @override
  String get semanticFractalCanvas => 'Interaktywne płótno fraktala';

  @override
  String get controlsTitle => 'Sterowanie';

  @override
  String get presetsTitle => 'Zestawy';

  @override
  String get batchExportTitle => 'Eksport zbiorczy';

  @override
  String get batchExportAllPresets => 'Eksportuj wszystkie zestawy';

  @override
  String get batchExportPreparing => 'Przygotowywanie…';

  @override
  String get batchExportCancelling => 'Anulowanie…';

  @override
  String get batchExportCancelled => 'Anulowano';

  @override
  String get batchExportDone => 'Gotowe';

  @override
  String batchExportPartial(int exported, int total) {
    return 'Wyeksportowano $exported z $total';
  }

  @override
  String batchExportGalleryCopyFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count obrazu nie trafiło do galerii (zapisano tylko w folderze aplikacji).',
      many:
          '$count obrazów nie trafiło do galerii (zapisano je tylko w folderze aplikacji).',
      few:
          '$count obrazy nie trafiły do galerii (zapisano je tylko w folderze aplikacji).',
      one:
          '$count obraz nie trafił do galerii (zapisano go tylko w folderze aplikacji).',
    );
    return '$_temp0';
  }

  @override
  String get batchExportNoPresets => 'Brak zestawów do eksportu.';

  @override
  String get batchExportSavedTo => 'Zapisano w:';

  @override
  String get batchExportContactSheet => 'Arkusz miniatur';

  @override
  String get batchExportCancel => 'Anuluj';

  @override
  String get actionClose => 'Zamknij';

  @override
  String get actionDismiss => 'Ukryj';

  @override
  String get actionCancel => 'Anuluj';

  @override
  String get actionApply => 'Zastosuj';

  @override
  String get builtInPresets => 'Wbudowane';

  @override
  String get userPresets => 'Twoje zestawy';

  @override
  String get loadingPresets => 'Wczytywanie zestawów…';

  @override
  String get noUserPresets => 'Nie masz jeszcze zapisanych zestawów.';

  @override
  String get presetsLoadFailed => 'Nie udało się wczytać zestawów.';

  @override
  String get savePreset => 'Zapisz zestaw';

  @override
  String get presetNameHint => 'Nazwa zestawu';

  @override
  String get presetSaved => 'Zapisano zestaw';

  @override
  String get presetNameRequired => 'Wpisz nazwę zestawu.';

  @override
  String presetSaveFailed(String error) {
    return 'Nie udało się zapisać zestawu: $error';
  }

  @override
  String get sectionActions => 'Działania';

  @override
  String get sectionParameters => 'Parametry';

  @override
  String get sectionGlow => 'Poświata';

  @override
  String get glowEnable => 'Włącz';

  @override
  String get glowStrength => 'Siła';

  @override
  String get glowSoftness => 'Miękkość';

  @override
  String get resetView => 'Przywróć widok';

  @override
  String get resetParams => 'Przywróć parametry';

  @override
  String get randomize => 'Losuj';

  @override
  String get kaleidoscopeEnable => 'Włącz';

  @override
  String get kaleidoscopeSectors => 'Sektory';

  @override
  String get kaleidoscopeRotation => 'Obróć';

  @override
  String get kaleidoscopeMirror => 'Odbicie';

  @override
  String get kaleidoscopeMirrorAlternate => 'Naprzemienne';

  @override
  String get kaleidoscopeMirrorDouble => 'Podwójne';

  @override
  String get kaleidoscopeMirrorTriple => 'Potrójne';

  @override
  String get kaleidoscopeMirrorNone => 'Brak';

  @override
  String get exportTitle => 'Eksport';

  @override
  String get exportQuickPresets => 'Szybkie ustawienia';

  @override
  String get exportPresetSocial => 'Media społecznościowe';

  @override
  String get exportPresetHighQuality => 'Wysoka jakość';

  @override
  String get exportPresetWeb => 'Do internetu';

  @override
  String get exportPresetTransparent => 'Z przezroczystością';

  @override
  String get exportFormat => 'Format';

  @override
  String get exportFormatHintPng =>
      'Bezstratny, obsługuje przezroczystość. Najlepszy do edycji.';

  @override
  String get exportFormatHintJpg =>
      'Mniejszy plik, dobry do udostępniania. Bez przezroczystości.';

  @override
  String get exportFormatHintWebp =>
      'Kodowanie WebP nie jest jeszcze dostępne. Eksport używa formatu PNG.';

  @override
  String get exportResolution => 'Rozdzielczość';

  @override
  String get exportWidth => 'Szerokość';

  @override
  String get exportHeight => 'Wysokość';

  @override
  String get exportQuality => 'Jakość';

  @override
  String get exportAdvancedOptions => 'Opcje zaawansowane';

  @override
  String get exportTransparentBg => 'Przezroczyste tło';

  @override
  String get exportTransparentBgHint => 'Usuń tło, aby nałożyć obraz na inny';

  @override
  String get exportEmbedMetadata => 'Osadź metadane';

  @override
  String get exportEmbedMetadataHint =>
      'Zapisz parametry fraktala w pliku obrazu';

  @override
  String get exportWatermark => 'Znak wodny';

  @override
  String get exportWatermarkHint => 'Dodaj mały podpis @FractalForge w rogu';

  @override
  String get exportQuoteOverlay => 'Cytat na obrazie';

  @override
  String get exportQuoteOverlayHint =>
      'Przy eksporcie każdy piksel liter ma kolor przeciwny do koloru fraktala pod nim.';

  @override
  String get exportQuoteOverlayPlaceholder =>
      'Wpisz cytat do umieszczenia na środku';

  @override
  String get textOverlayTitle => 'Tekst na obrazie';

  @override
  String get textOverlaySubtitle =>
      'Dodaj krótki podpis na wyrenderowanym obrazie.';

  @override
  String get tooltipTextOverlayOn =>
      'Tekst na obrazie włączony. Przytrzymaj, aby edytować.';

  @override
  String get tooltipTextOverlayOff =>
      'Tekst na obrazie wyłączony. Dotknij, aby dodać tekst.';

  @override
  String get exportScreenResolution => 'Rozmiar ekranu';

  @override
  String get exportSummary => 'Podsumowanie eksportu';

  @override
  String get exportNow => 'Eksportuj teraz';

  @override
  String get exportPng => 'PNG';

  @override
  String get exportTransparentPng => 'Przezroczysty PNG';

  @override
  String exportFailed(String error) {
    return 'Eksport nie powiódł się: $error';
  }

  @override
  String get exportSaved => 'Zapisano wynik eksportu';

  @override
  String get exportSavedAppFolderOnly => 'Zapisano tylko w folderze aplikacji.';

  @override
  String get exportSavedAppFolderOnlyShareFailed =>
      'Zapisano tylko w folderze aplikacji. Nie otwarto okna udostępniania.';

  @override
  String get exporting => 'Eksportowanie…';

  @override
  String get actionRetry => 'Ponów';

  @override
  String get actionOpenSettings => 'Otwórz ustawienia';

  @override
  String get share => 'Udostępnij';

  @override
  String get loadingShaders => 'Wczytywanie shaderów…';

  @override
  String get moduleMandelbrot => 'Mandelbrot';

  @override
  String get moduleJulia => 'Julia';

  @override
  String get moduleFibonacciComplexJulia =>
      'Julia – stopnie pierwsze w ciągu Fibonacciego';

  @override
  String get fibonacciComplexLegend =>
      'H_c(z,w) = (zw+c,z), stałe c; początkowo (z,w) = (p,p). C² ma cztery współrzędne rzeczywiste. Ten początkowy przekrój 2D nie jest niezmienniczy. Po k krokach pierwsza współrzędna ma stopień F(k+2). Złoty: ucieczka przy stopniu będącym liczbą pierwszą (k=1: 2; k=2: 3; k=3: 5; k=5: 13). Niebieski: pozostałe kroki ucieczki. Ciemny: brak ucieczki w ciągu N kroków, bez dowodu ograniczoności. Magenta: wynik numerycznie nierozstrzygnięty, zawsze nieprzezroczysty. Oba moduły muszą przekroczyć R=max(2+|c|, bailout); porównania zmiennoprzecinkowe nie są dowodami. Nie wystarczy, że indeks jest liczbą pierwszą: F19 = 4181 = 37 × 113. Stopnie pierwsze są zawsze wyróżnione. Te stałe, dyskretne pasma nie korzystają z wygładzania kwadratowego.';

  @override
  String get fibonacciComplexCpuTransparencyUnavailable =>
      'Przezroczysty obraz PNG dla ciągu Fibonacciego wymaga sprawnego renderowania na GPU. CPU obsługuje tylko RGB. Wybierz eksport bez przezroczystości lub przełącz na GPU.';

  @override
  String get moduleBurningShip => 'Płonący statek';

  @override
  String get modulePhoenix => 'Phoenix';

  @override
  String get moduleMandelbulb => 'Mandelbulb';

  @override
  String get numberWalls => 'Mury liczbowe';

  @override
  String get numberWallSource => 'Ciąg';

  @override
  String get numberWallPrime => 'Moduł pierwszy';

  @override
  String get numberWallColumns => 'Kolumny';

  @override
  String get numberWallRows => 'Wiersze';

  @override
  String get numberWallOrigin => 'Początek numeracji kolumn';

  @override
  String get numberWallColorMode => 'Kolorowanie komórek';

  @override
  String get numberWallWindows => 'Okna binarne';

  @override
  String get numberWallPrimeHint =>
      'Wpisz cyfry dziesiętne i zastosuj, aby sprawdzić pierwszość.';

  @override
  String get numberWallApplyPrime => 'Zastosuj sprawdzoną liczbę pierwszą';

  @override
  String get numberWallCheckingPrime => 'Dokładne sprawdzanie pierwszości…';

  @override
  String get numberWallPrimeApplied =>
      'Zastosowano sprawdzoną liczbę pierwszą.';

  @override
  String get numberWallPrimeUnverified =>
      'Nie zweryfikowano. Zachowano poprzednią wartość.';

  @override
  String get numberWallPrimeInvalid =>
      'To nie jest liczba pierwsza. Zachowano poprzednią wartość.';

  @override
  String get numberWallVerifying => 'Sprawdzanie modułu…';

  @override
  String get numberWallComputing =>
      'Dokładne obliczanie muru nad ciałem skończonym…';

  @override
  String get numberWallVerificationFailed =>
      'Nie udało się sprawdzić ustawień muru liczbowego.';

  @override
  String get numberWallRetainedUnverified =>
      'Nie zweryfikowano modułu. Zachowano poprzedni dokładny mur.';

  @override
  String get numberWallRetainedInvalid =>
      'Moduł musi być liczbą pierwszą. Zachowano poprzedni dokładny mur.';

  @override
  String get numberWallRetainedOrigin =>
      'Zbyt mały początkowy numer kolumny. Zachowano poprzedni mur.';

  @override
  String get numberWallCancelled =>
      'Anulowano sprawdzanie. Zachowano poprzedni mur.';

  @override
  String get numberWallContinue => 'Kontynuuj sprawdzanie';

  @override
  String get numberWallExactCanvas =>
      'Dokładne pole liczb całkowitych · widok Canvas';

  @override
  String get numberWallExactSampler =>
      'Dokładne pole liczb całkowitych · widok GPU';

  @override
  String get numberWallGpuUnavailable =>
      'Widok GPU niedostępny. Wybierz tryb automatyczny lub CPU.';

  @override
  String numberWallCell(
    Object row,
    Object column,
    Object prime,
    Object residue,
    Object divisibility,
  ) {
    return 'Komórka m=$row, n=$column, p=$prime, reszta=$residue. $divisibility';
  }

  @override
  String get numberWallDivisible => 'Dzieli się przez p';

  @override
  String get numberWallNonzero => 'Nie dzieli się przez p';

  @override
  String get numberWallForeground => 'Kolor wartości niezerowych';

  @override
  String get numberWallZero => 'Kolor zera';

  @override
  String get numberWallBackground => 'Kolor tła';

  @override
  String get numberWallGrid => 'Linie siatki';

  @override
  String get numberWallRandomizeModulus =>
      'Losuj moduł (tylko ze sprawdzonych propozycji)';

  @override
  String get numberWallSeed => 'Ziarno losowania';

  @override
  String get numberWallUndo => 'Cofnij losowanie';

  @override
  String get numberWallReplay => 'Powtórz losowanie z tym ziarnem';

  @override
  String get numberWallColorHex => 'Szesnastkowy RGB (RRGGBB)';

  @override
  String get numberWallUnsupportedTools =>
      'Dokładny mur statyczny: animacja, pętla kamery i efekty wizualne są niedostępne.';

  @override
  String get numberWallResidues => 'Reszty';

  @override
  String get numberWallSignedPagoda => 'Pagoda ze znakiem';

  @override
  String get numberWallRook => 'Wieża';

  @override
  String get numberWallThueMorse => 'Thue–Morse';

  @override
  String get numberWallRudinShapiro => 'Rudin–Shapiro';

  @override
  String get numberWallFibonacci => 'Fibonacci';

  @override
  String get numberWallSquares => 'Kwadraty';

  @override
  String get dimension2d => '2D';

  @override
  String get catalogDeepZoom => 'Głębokie powiększenie';

  @override
  String get dimension3d => '3D';

  @override
  String get dimensionKaleidoscope => 'Kalejdoskop';

  @override
  String get paramIterations => 'Iteracje';

  @override
  String get moduleFeedbackLoop => 'Pętla sprzężenia zwrotnego';

  @override
  String get feedbackRotation => 'Obrót na klatkę (°)';

  @override
  String get feedbackScale => 'Skala na klatkę';

  @override
  String get feedbackOffsetX => 'Przesunięcie w poziomie (ułamek szerokości)';

  @override
  String get feedbackOffsetY => 'Przesunięcie w pionie (ułamek wysokości)';

  @override
  String get feedbackHue => 'Zmiana odcienia na klatkę (°)';

  @override
  String get feedbackDecay => 'Zanik na klatkę';

  @override
  String get feedbackSeed => 'Kształt początkowy';

  @override
  String get feedbackDot => 'Kropka';

  @override
  String get feedbackRing => 'Pierścień';

  @override
  String get feedbackLine => 'Linia';

  @override
  String get feedbackTunnel => 'Tunel';

  @override
  String get feedbackBloom => 'Rozkwit';

  @override
  String get feedbackStep => 'Krok';

  @override
  String get feedbackReset => 'Wyzeruj sprzężenie';

  @override
  String feedbackFrame(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Klatka $countString';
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

    return 'Obrót $rotationString°, skala $scaleString, zanik $decayString, przesunięcie w poziomie $offsetXString, w pionie $offsetYString, zmiana odcienia $hueString°, kształt początkowy: $seed';
  }

  @override
  String get feedbackReducedMotion =>
      'Ograniczenie ruchu jest włączone. Wybierz „Krok”, aby przejść o jedną klatkę dalej.';

  @override
  String get feedbackRenderFailed =>
      'Nie udało się narysować klatki sprzężenia. Wyzeruj sprzężenie i wybierz „Krok”.';

  @override
  String get langtonAntRule => 'Reguła skrętu (L/R)';

  @override
  String get langtonAntInvalidRule =>
      'Wpisz od 2 do 20 liter. Używaj tylko L i R.';

  @override
  String get langtonAntComputing => 'Obliczanie siatki mrówki…';

  @override
  String langtonAntBoundary(int steps) {
    return 'Zatrzymano w kroku $steps: osiągnięto granicę siatki.';
  }

  @override
  String langtonAntCurrentStep(int steps) {
    return 'Bieżący krok: $steps';
  }

  @override
  String get paramSteps => 'Kroki';

  @override
  String get paramBailout => 'Próg ucieczki';

  @override
  String get paramPower => 'Potęga';

  @override
  String get paramColorScheme => 'Schemat kolorów';

  @override
  String get paramFractalType => 'Typ fraktala';

  @override
  String get paramJuliaCReal => 'Julia: C (cz. rzeczywista)';

  @override
  String get paramJuliaCImag => 'Julia: C (cz. urojona)';

  @override
  String get paramPhoenixCReal => 'Phoenix: C (cz. rzeczywista)';

  @override
  String get paramPhoenixCImag => 'Phoenix: C (cz. urojona)';

  @override
  String get paramPhoenixP => 'Phoenix: P (pamięć)';

  @override
  String get paramOpacity => 'Krycie';

  @override
  String get paramLockOverlay => 'Zablokuj nakładkę';

  @override
  String get paramTransparentBg => 'Przezroczyste tło';

  @override
  String get fractalSection2d => '2D';

  @override
  String get fractalSection3d => '3D';

  @override
  String get colorSculptural => 'Rzeźba';

  @override
  String get colorFire => 'Ogień';

  @override
  String get colorOcean => 'Ocean';

  @override
  String get colorPsychedelic => 'Psychodelia';

  @override
  String get colorGrayscale => 'Skala szarości';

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
  String get tooltipOpenControls => 'Sterowanie';

  @override
  String get tooltipOpenPresets => 'Zestawy';

  @override
  String get tooltipExport => 'Eksport';

  @override
  String get viewerActionsMenu => 'Działania w przeglądarce';

  @override
  String get tooltipWallpaper => 'Ustaw jako tapetę';

  @override
  String get tooltipResetViewWithParams =>
      'Przywróć widok. Przytrzymaj, aby przywrócić parametry.';

  @override
  String get tooltipIncreaseIterationsWithDecrease =>
      'Zwiększ liczbę iteracji. Przytrzymaj, aby zmniejszyć.';

  @override
  String get tooltipColorSchemeWithPalette =>
      'Schemat kolorów. Przytrzymaj, aby otworzyć paletę.';

  @override
  String get tooltipRandomizeParamsWithControls =>
      'Losuj parametry. Przytrzymaj, aby otworzyć sterowanie.';

  @override
  String get tooltipRandomizePaletteWithSettings =>
      'Losuj paletę. Przytrzymaj, aby otworzyć ustawienia palety.';

  @override
  String get tooltipQuickSaveWithOptions =>
      'Zapisz obraz. Przytrzymaj, aby zobaczyć opcje zapisu i udostępniania.';

  @override
  String get tooltipKaleidoscopeOn => 'Kalejdoskop włączony';

  @override
  String get tooltipKaleidoscopeOff => 'Kalejdoskop wyłączony';

  @override
  String get tooltipCameraLooper => 'Pętla kamery';

  @override
  String get tooltipPlayLooper => 'Odtwórz pętlę kamery';

  @override
  String get tooltipPauseLooper => 'Wstrzymaj pętlę kamery';

  @override
  String get tooltipFourierOn => 'Widok Fouriera włączony';

  @override
  String get tooltipFourierOff => 'Widok Fouriera wyłączony';

  @override
  String get fourierOptionsDescription =>
      'Zobacz bieżący fraktal w dziedzinie przestrzeni i częstotliwości.';

  @override
  String get fourierSettingsTitle => 'Widok Fouriera';

  @override
  String get fourierDisplay => 'Wyświetlanie';

  @override
  String get fourierSplit => 'Podział';

  @override
  String get fourierSpectrum => 'Widmo';

  @override
  String get fourierResolution => 'Rozdzielczość';

  @override
  String get fourierResolutionAuto => 'Automatyczna';

  @override
  String get fourierWindowHann => 'Zastosuj okno Hanna do obrazu';

  @override
  String get fourierRemoveDc => 'Usuń wartość średnią (DC)';

  @override
  String get fourierOpenLab => 'Otwórz laboratorium nieoznaczoności fraktalnej';

  @override
  String get fourierSpatialUnitsNote =>
      'Częstotliwości przestrzenne podano w cyklach na obszar widoku, a nie w hercach.';

  @override
  String get fourierFiniteDisclaimer =>
      'To skończony eksperyment numeryczny, a nie dowód matematyczny.';

  @override
  String get fourierRequiresApp =>
      'Analiza Fouriera wymaga zainstalowanej aplikacji.';

  @override
  String get fourierUnavailable => 'Nie udało się uruchomić analizy Fouriera.';

  @override
  String get fourierUpdatingSpectrum => 'Aktualizowanie widma…';

  @override
  String get fourierFrameUnavailable => 'Widmo niedostępne dla tej klatki';

  @override
  String get fourierFrameUnavailableRetained =>
      'Widmo bieżącej klatki jest niedostępne. Wyświetlono ostatni dostępny wynik.';

  @override
  String get fourierSpectrumSemantic => 'Widmo Fouriera';

  @override
  String get fourierLowPower => 'moc niskich częstotliwości';

  @override
  String get fourierMidPower => 'moc średnich częstotliwości';

  @override
  String get fourierHighPower => 'moc wysokich częstotliwości';

  @override
  String get fourierDominantVariation => 'Dominująca oś energii widma Fouriera';

  @override
  String get fourierNoStrongDirectionalAxis =>
      'Nie wykryto wyraźnej osi kierunkowej';

  @override
  String get fourierOrientationHorizontal => 'pozioma';

  @override
  String get fourierOrientationVertical => 'pionowa';

  @override
  String get fourierOrientationDiagonal => 'ukośna';

  @override
  String get fourierDegrees => 'stopnie';

  @override
  String get fourierAt => 'pod kątem';

  @override
  String get fourierPercent => 'procent';

  @override
  String get fourierEntropy => 'entropia widmowa';

  @override
  String get fourierFlatness => 'płaskość widma';

  @override
  String get fourierAnisotropy => 'anizotropia';

  @override
  String get fourierFlux => 'strumień widmowy';

  @override
  String get fourierViewportAnalysis =>
      'Skończona analiza numeryczna pola bazowego w bieżącym widoku.';

  @override
  String get fourierBaseFieldNote =>
      'Analiza odtwarza rzeczywiste pole bazowe użyte do wyrenderowania widoku. Pomija nakładki płynu, przemiany, efektów świętowania i interfejsu.';

  @override
  String get compareDivider => 'Linia podziału porównania';

  @override
  String get fourierSpatialPane => 'Wyrenderowane przestrzenne pole bazowe';

  @override
  String get fourierSpectrumPane => 'Próbki modułu transformaty Fouriera';

  @override
  String get uncertaintyLabTitle => 'Laboratorium nieoznaczoności fraktalnej';

  @override
  String get uncertaintyLabIntro =>
      'Oszacuj, w jakim stopniu skończony sygnał może pozostać skupiony jednocześnie w wybranych maskach przestrzennej i Fouriera. Współrzędne widma to częstotliwości na skończonej siatce, a nie częstotliwości dźwięku w hercach.';

  @override
  String get uncertaintyExperiment => 'Eksperyment';

  @override
  String get uncertaintyProductDust =>
      'Pył z iloczynu zbiorów Cantora po usunięciu środkowych trzecich';

  @override
  String get uncertaintySierpinski => 'Dywan Sierpińskiego';

  @override
  String get uncertaintyOrthogonalLines => 'Para prostych prostopadłych';

  @override
  String get uncertaintyLineObstruction =>
      'Znana przeszkoda: proste prostopadłe';

  @override
  String get uncertaintyLineObstructionExplanation =>
      'Sama porowatość względem kul nie wyklucza prostoliniowych korytarzy w przestrzeni częstotliwości. Twierdzenie Cohena dla wyższych wymiarów zakłada w odpowiednich skalach porowatość względem kul w przestrzeni fizycznej i względem prostych w przestrzeni częstotliwości.';

  @override
  String get uncertaintyRecursionDepth => 'Głębokość rekurencji';

  @override
  String get uncertaintyBaseGrid => 'Siatka o podstawie 3';

  @override
  String get uncertaintySpatialMask => 'Maska przestrzenna X';

  @override
  String get uncertaintyFourierMask => 'Maska Fouriera Y';

  @override
  String get uncertaintyOccupiedCells => 'zajęte komórki';

  @override
  String get uncertaintyTotalCells => 'wszystkie komórki';

  @override
  String get uncertaintyEstimating => 'Szacowanie…';

  @override
  String get uncertaintyRun => 'Uruchom skończony eksperyment';

  @override
  String get uncertaintyUnavailable => 'Eksperyment niedostępny';

  @override
  String get uncertaintyEstimatedNorm =>
      'Szacowana norma ograniczonej transformaty Fouriera';

  @override
  String get uncertaintyRetainedEnergy =>
      'Szacowana maksymalna zachowana energia';

  @override
  String get uncertaintyWorstLeakage => 'Szacowany minimalny wyciek';

  @override
  String get uncertaintyHilbertSchmidt => 'Ograniczenie Hilberta–Schmidta';

  @override
  String get uncertaintyConvergenceResidual => 'Residuum zbieżności';

  @override
  String get uncertaintyAfterIterations => 'po iteracjach';

  @override
  String get uncertaintyConverged => 'osiągnięto zbieżność';

  @override
  String get uncertaintyNotConverged => 'nie osiągnięto zbieżności';

  @override
  String get uncertaintyFiniteEstimate =>
      'Oszacowanie empiryczne na skończonej siatce.';

  @override
  String get shareToSocialTargets => 'Udostępnij w serwisie X / Reddit';

  @override
  String get tooltipShareImage => 'Udostępnij obraz';

  @override
  String get wallpaperTitle => 'Tapeta';

  @override
  String get wallpaperAndroidNote =>
      'Eksportuje obraz w natywnej rozdzielczości urządzenia i ustawia go jako tapetę.';

  @override
  String get wallpaperIosNote =>
      'iOS nie pozwala aplikacjom bezpośrednio ustawiać tapety. Zapiszemy obraz w Zdjęciach. Tam możesz ustawić go jako tapetę.';

  @override
  String get wallpaperTarget => 'Ekran docelowy';

  @override
  String get wallpaperTargetHome => 'Główny';

  @override
  String get wallpaperTargetLock => 'Blokady';

  @override
  String get wallpaperTargetBoth => 'Oba';

  @override
  String get wallpaperPresets => 'Zestawy';

  @override
  String get wallpaperPresetPlain => 'Zwykła';

  @override
  String get wallpaperPresetHome => 'Na ekran główny';

  @override
  String get wallpaperPresetLock => 'Na ekran blokady';

  @override
  String get wallpaperSaveCopy => 'Zapisz kopię';

  @override
  String get wallpaperSaveCopySubtitle => 'Zapisuje też kopię w galerii.';

  @override
  String get wallpaperApply => 'Zastosuj';

  @override
  String get wallpaperApplied => 'Tapeta gotowa';

  @override
  String get wallpaperSavedToPhotos => 'Zapisano w Zdjęciach';

  @override
  String get wallpaperFailed => 'Nie udało się ustawić tapety';

  @override
  String get wallpaperAppliedCopyFailed =>
      'Tapeta gotowa, ale nie udało się zapisać kopii';

  @override
  String get wallpaperCopySavedAppFolderOnly =>
      'Kopię zapisano tylko w folderze aplikacji.';

  @override
  String wallpaperFailedWithError(String error) {
    return 'Nie udało się ustawić tapety: $error';
  }

  @override
  String get presetDefault => 'Domyślny';

  @override
  String get presetClassic => 'Klasyczny';

  @override
  String get presetSoftGlow => 'Delikatna poświata';

  @override
  String get presetPsychedelic => 'Psychodelia';

  @override
  String get presetDeepBloom => 'Głęboki rozkwit';

  @override
  String get tooltipExpand => 'Rozwiń';

  @override
  String get tooltipCollapse => 'Zwiń';

  @override
  String get tooltipPreviousParameter => 'Poprzedni parametr';

  @override
  String get tooltipNextParameter => 'Następny parametr';

  @override
  String get errorOverlayNotReady => 'Nakładka nie jest jeszcze gotowa';

  @override
  String get errorCameraNotReady => 'Kamera nie jest jeszcze gotowa';

  @override
  String get shaderLoadFailed => 'Nie udało się wczytać shadera';

  @override
  String get contextMenuResetView => 'Przywróć widok';

  @override
  String get contextMenuOpenControls => 'Otwórz sterowanie';

  @override
  String get contextMenuOpenPresets => 'Otwórz zestawy';

  @override
  String get contextMenuRandomize => 'Losuj';

  @override
  String get contextMenuExport => 'Eksportuj';

  @override
  String get gestureDoubleTapReset => 'Przywrócono widok';

  @override
  String get exportActionSaveImage => 'Zapisz obraz';

  @override
  String get exportActionSaveAndShare => 'Zapisz i udostępnij';

  @override
  String get exportSaveLocationHint =>
      'Zapis w Pictures/FractalForge bez pytania o dostęp do pamięci.';

  @override
  String exportSaveFolderHint(String path) {
    return 'Miejsce zapisu: $path';
  }

  @override
  String get exportChooseFolderHint =>
      'Przy zapisie wybierz lub potwierdź folder.';

  @override
  String get exportFormatFallbackPng => 'Zastępczo PNG';

  @override
  String get exportSavedShareFailed =>
      'Zapisano wynik eksportu. Nie otwarto okna udostępniania. Spróbuj udostępnić zapisany obraz ze Zdjęć.';

  @override
  String get accessibilityTitle => 'Ułatwienia dostępu';

  @override
  String get accessibilityHighContrast => 'Wysoki kontrast';

  @override
  String get accessibilityHighContrastHint =>
      'Używaj jasnych kolorów o maksymalnym kontraście';

  @override
  String get accessibilityReducedMotion => 'Ograniczenie ruchu';

  @override
  String get accessibilityReducedMotionHint => 'Ogranicz animacje i przejścia';

  @override
  String get accessibilityLargeTargets => 'Duże pola dotykowe';

  @override
  String get accessibilityLargeTargetsHint => 'Powiększ elementy interaktywne';

  @override
  String get accessibilityZoomButtons => 'Przyciski powiększania';

  @override
  String get accessibilityZoomButtonsHint =>
      'Pokaż przyciski powiększania i pomniejszania w przeglądarce fraktali';

  @override
  String get accessibilityZoomSizeComparison => 'Porównanie skali powiększenia';

  @override
  String get accessibilityZoomSizeComparisonHint =>
      'Porównaj widok 2D ze znanymi rozmiarami, przyjmując metr za szerokość widoku początkowego.';

  @override
  String viewerZoomPower(String exponent) {
    return '10$exponent×';
  }

  @override
  String viewerZoomPowerSpoken(int exponent) {
    return 'Powiększenie około 10 do potęgi $exponent.';
  }

  @override
  String viewerZoomSizeComparison(String size) {
    String _temp0 = intl.Intl.selectLogic(size, {
      'metre': 'jeden metr',
      'tenCentimetres': 'dziesięć centymetrów na linijce',
      'centimetre': 'jeden centymetr na linijce',
      'millimetre': 'tyle, ile odstęp między kreskami milimetrowymi na linijce',
      'hair': 'tyle, ile grubość ludzkiego włosa',
      'redBloodCell': 'tyle, ile średnica czerwonej krwinki',
      'bacterium': 'tyle, ile szerokość bakterii',
      'influenzaVirus': 'tyle, ile średnica wirusa grypy',
      'antibody': 'tyle, ile szerokość przeciwciała',
      'glucoseMolecule': 'tyle, ile szerokość cząsteczki glukozy',
      'hydrogenAtom': 'tyle, ile średnica atomu wodoru',
      'tenthOfAtom': 'jedną dziesiątą średnicy atomu wodoru',
      'other': 'jedną setną średnicy atomu wodoru',
    });
    return 'Gdyby widok początkowy miał 1 metr szerokości, szerokość tego widoku wynosiłaby w przybliżeniu $_temp0.';
  }

  @override
  String get accessibilityScreenReaderActive => 'Czytnik ekranu jest aktywny';

  @override
  String get accessibilitySystemReducedMotion =>
      'W systemie włączono ograniczenie ruchu';

  @override
  String get accessibilitySystemHighContrast =>
      'W systemie włączono wysoki kontrast';

  @override
  String get soundEffectsTitle => 'Efekty dźwiękowe';

  @override
  String get soundEffectsEnabled => 'Dźwięki interfejsu';

  @override
  String get soundEffectsEnabledHint =>
      'Odtwarzaj subtelne dźwięki przy dotykaniu przycisków i przejściach';

  @override
  String get soundEffectsVolume => 'Głośność';

  @override
  String get semanticFractalViewer =>
      'Interaktywna przeglądarka fraktali. Zbliżaj lub rozsuwaj palce, aby zmieniać powiększenie. Przeciągaj, aby przesuwać widok.';

  @override
  String semanticFractalCard(Object name, Object dimension) {
    return 'Fraktal $name, $dimension';
  }

  @override
  String semanticFractalCardStartHere(String name, String dimension) {
    return 'Fraktal $name, $dimension, w sekcji „Zacznij tutaj”';
  }

  @override
  String semanticSlider(Object label, Object value, Object min, Object max) {
    return 'Suwak: $label. Bieżąca wartość: $value. Minimum: $min, maksimum: $max';
  }

  @override
  String get semanticNavExplore =>
      'Karta „Odkrywaj”. Przeglądaj katalog fraktali.';

  @override
  String get semanticBackButton => 'Wróć do poprzedniego ekranu';

  @override
  String get semanticCloseButton => 'Zamknij to okno dialogowe';

  @override
  String get semanticSearchField => 'Szukaj fraktali według nazwy';

  @override
  String get semanticExportButton => 'Eksportuj bieżący fraktal jako obraz';

  @override
  String get semanticControlsButton => 'Otwórz panel parametrów fraktala';

  @override
  String get semanticPresetsButton => 'Otwórz zapisane zestawy';

  @override
  String get semanticRandomizeButton => 'Wylosuj wszystkie parametry fraktala';

  @override
  String get semanticResetViewButton => 'Przywróć domyślne położenie widoku';

  @override
  String get semanticResetParamsButton =>
      'Przywróć wartości domyślne wszystkich parametrów';

  @override
  String semanticZoomLevel(Object percent) {
    return 'Powiększenie: $percent procent';
  }

  @override
  String get semanticLoadingShaders =>
      'Wczytywanie shaderów fraktala, poczekaj';

  @override
  String semanticExportProgress(Object percent) {
    return 'Eksportowanie obrazu, ukończono $percent procent';
  }

  @override
  String announceFractalLoaded(Object name) {
    return 'Wczytano fraktal $name';
  }

  @override
  String announcePresetApplied(Object name) {
    return 'Zastosowano zestaw $name';
  }

  @override
  String get announceExportComplete => 'Eksport zakończony';

  @override
  String get announceViewReset => 'Przywrócono widok domyślny';

  @override
  String get announceParamsRandomized => 'Wylosowano parametry';

  @override
  String get semanticSplashScreen => 'Ekran powitalny Fractal Forge';

  @override
  String get splashTagline => 'Odkrywaj nieskończone wzory matematyczne';

  @override
  String semanticOnboardingProgress(Object step, Object total) {
    return 'Wprowadzenie, krok $step z $total';
  }

  @override
  String get tooltipExitFullscreen => 'Wyjdź z trybu pełnoekranowego';

  @override
  String get announceEnteredFullscreen => 'Włączono tryb pełnoekranowy';

  @override
  String get announceExitedFullscreen => 'Wyłączono tryb pełnoekranowy';

  @override
  String get shareViewLinkTitle => 'Udostępnij link do widoku';

  @override
  String get shareViewLinkDescription =>
      'Wyślij interaktywny widok, który inni mogą otworzyć i samodzielnie odkrywać. Aby udostępnić obraz, wybierz „Eksportuj obraz”.';

  @override
  String get shareViewLinkCopy => 'Kopiuj link';

  @override
  String get shareViewLinkShare => 'Udostępnij link';

  @override
  String shareViewLinkFailed(String action, String error) {
    return 'Nie udało się wykonać działania „$action”: $error';
  }

  @override
  String get shareViewLinkPreviewUnavailable => 'Podgląd niedostępny';

  @override
  String get shareFullLinkShow => 'Pokaż pełny link';

  @override
  String get shareFullLinkHide => 'Ukryj pełny link';

  @override
  String get shareTitle => 'Udostępnij fraktal';

  @override
  String shareSubtitle(Object fractalName) {
    return 'Zobacz mój fraktal $fractalName!';
  }

  @override
  String get tooltipShare => 'Udostępnij';

  @override
  String get shareExportTitle => 'Udostępnianie i eksport';

  @override
  String get shareLinkAction => 'Kopiuj link do widoku';

  @override
  String get actionCopy => 'Kopiuj';

  @override
  String get actionShare => 'Udostępnij';

  @override
  String get linkCopied => 'Skopiowano link do schowka';

  @override
  String shareMessage(Object fractalName, Object link) {
    return 'Zobacz fraktal $fractalName! $link';
  }

  @override
  String shareSubject(Object fractalName) {
    return 'Fraktal $fractalName – Flutter Fractals';
  }

  @override
  String get videoExportTitle => 'Eksport filmu';

  @override
  String get videoPresetQuickGif => 'Szybki GIF';

  @override
  String get videoPresetSocial => 'Media społecznościowe';

  @override
  String get videoPresetHighQuality => 'Wysoka jakość';

  @override
  String get videoPresetLoop => 'GIF w pętli';

  @override
  String get videoTabAnimation => 'Animacja';

  @override
  String get videoTabQuality => 'Jakość';

  @override
  String get videoTabAdvanced => 'Zaawansowane';

  @override
  String get videoAnimationType => 'Typ animacji';

  @override
  String get videoDuration => 'Czas trwania';

  @override
  String get videoFrames => 'klatki';

  @override
  String get videoZoomFactor => 'Współczynnik powiększenia';

  @override
  String get videoEasing => 'Krzywa tempa';

  @override
  String get videoParameterSweep => 'Płynna zmiana parametru';

  @override
  String get videoSelectParameter => 'Wybierz parametr';

  @override
  String get videoSweepStart => 'Wartość początkowa';

  @override
  String get videoSweepEnd => 'Wartość końcowa';

  @override
  String get videoPingPong => 'Tam i z powrotem';

  @override
  String get videoPingPongHint =>
      'Odtwórz animację wstecz do wartości początkowej';

  @override
  String get videoFormat => 'Format';

  @override
  String get videoResolution => 'Rozdzielczość';

  @override
  String get videoFrameRate => 'Klatki na sekundę';

  @override
  String get videoQualityPreset => 'Jakość';

  @override
  String get videoLoop => 'Pętla';

  @override
  String get videoLoopHint => 'Powtarzaj animację bez przerwy';

  @override
  String get videoWatermark => 'Dodaj znak wodny';

  @override
  String get videoWatermarkHint => 'Dodaj oznaczenie „Flutter Fractals”';

  @override
  String get videoEstimatedOutput => 'Szacowany wynik';

  @override
  String get videoTotalFrames => 'Łączna liczba klatek';

  @override
  String get videoEstimatedSize => 'Szac. rozmiar pliku';

  @override
  String get videoExportNow => 'Eksportuj film';

  @override
  String get videoExporting => 'Eksportowanie filmu…';

  @override
  String videoExportProgress(Object current, Object total) {
    return 'Renderowanie klatki $current z $total';
  }

  @override
  String get videoExportComplete => 'Wyeksportowano film';

  @override
  String videoExportFailed(String error) {
    return 'Eksport filmu nie powiódł się: $error';
  }

  @override
  String get tooltipExportVideo => 'Eksportuj film';

  @override
  String get tooltipOpenHistory => 'Historia';

  @override
  String get autoPilotAlignmentLabel =>
      'Autopilot wstrzymany. Wyrównaj punkt powiększenia z krzyżykiem na środku.';

  @override
  String get autoExploreTitle => 'Autopilot';

  @override
  String get autoExploreSubtitle => 'Automatycznie odkrywaj ciekawe obszary';

  @override
  String get autoExplorePausedUserCorrection =>
      'Autopilot wstrzymany na czas dostosowywania widoku.';

  @override
  String get autoExploreZoomOnlyDescription =>
      'W przypadku fraktali 2D autopilot przesuwa widok w stronę szczegółów. W 3D tylko powiększa.';

  @override
  String get autoExploreMiniCopyTitle => 'Zbliż się do minikopii';

  @override
  String get autoExploreMiniCopyUnavailable =>
      'Nie udało się zaplanować zbliżenia na minikopię. Oddal widok i spróbuj ponownie lub wyłącz zbliżenia na minikopie.';

  @override
  String get autoExploreContinueTitle => 'Przejdź do następnego fraktala';

  @override
  String get autoExploreContinueSubtitle =>
      'Po każdym zbliżeniu odkrywaj losowy fraktal.';

  @override
  String get autoExploreTourLength => 'Długość wycieczki';

  @override
  String get autoExploreEndlessTour => 'Bez końca';

  @override
  String get autoExploreTourFinished => 'Koniec wycieczki';

  @override
  String get autoExploreContinueTour => 'Kontynuuj';

  @override
  String get actionResume => 'Wznów';

  @override
  String get tooltipStartExplore => 'Uruchom autopilota';

  @override
  String get tooltipPauseExplore => 'Wstrzymaj autopilota';

  @override
  String get statusIdle => 'Możesz zacząć odkrywać';

  @override
  String get statusPaused => 'Wstrzymano';

  @override
  String get statusExploring => 'Odkrywanie…';

  @override
  String get speedLabel => 'Prędkość';

  @override
  String get speedSlow => 'Wolno';

  @override
  String get speedFast => 'Szybko';

  @override
  String get actionPlay => 'Odtwórz';

  @override
  String get actionPause => 'Wstrzymaj';

  @override
  String get actionStop => 'Zatrzymaj';

  @override
  String get historyTitle => 'Historia';

  @override
  String historyPosition(Object current, Object total) {
    return '$current z $total';
  }

  @override
  String get historyGoBack => 'Wstecz';

  @override
  String get historyGoForward => 'Dalej';

  @override
  String get historyTabHistory => 'Historia';

  @override
  String get historyTabFavorites => 'Ulubione';

  @override
  String get historyEmptyTitle => 'Historia jest pusta';

  @override
  String get historyEmptySubtitle =>
      'Zacznij odkrywać fraktale, aby pojawiły się w historii';

  @override
  String get favoritesEmptyTitle => 'Nie masz jeszcze ulubionych';

  @override
  String get favoritesEmptySubtitle =>
      'Zapisuj ulubione widoki, aby mieć do nich szybki dostęp';

  @override
  String get saveFavoriteTitle => 'Zapisz w ulubionych';

  @override
  String get favoritePlaceholder => 'Wpisz nazwę tego widoku';

  @override
  String get buttonCancel => 'Anuluj';

  @override
  String get buttonSave => 'Zapisz';

  @override
  String get renameFavoriteTitle => 'Zmień nazwę ulubionego widoku';

  @override
  String get deleteFavoriteTitle => 'Usuń ulubiony widok';

  @override
  String deleteFavoriteMessage(Object name) {
    return 'Usunąć „$name”? Tej operacji nie można cofnąć.';
  }

  @override
  String get buttonDelete => 'Usuń';

  @override
  String get alreadyFavorite => 'Już zapisano';

  @override
  String get saveAsFavorite => 'Zapisz w ulubionych';

  @override
  String get disable3dMessage =>
      'Fraktale 3D są wyłączone na tym urządzeniu.\n(Wczytywanie shadera Mandelbulb zawiesza się).';

  @override
  String get deepZoomCpuFallback =>
      'Duże powiększenie — dotknij, aby użyć precyzji CPU';

  @override
  String get rendererAuto => 'Preferowane renderowanie: automatyczne';

  @override
  String get rendererCpu => 'Preferowane renderowanie: tylko CPU';

  @override
  String get rendererGpu => 'Preferowane renderowanie: tylko GPU (diagnostyka)';

  @override
  String get tooltipGpuDebug => 'Raport diagnostyczny GPU';

  @override
  String get tooltipRandomFractal => 'Losowy fraktal';

  @override
  String get deletePresetTitle => 'Usuń zestaw';

  @override
  String deletePresetMessage(Object name) {
    return 'Usunąć „$name”? Tej operacji nie można cofnąć.';
  }

  @override
  String get presetDeleted => 'Usunięto zestaw';

  @override
  String get presetDeleteFailed => 'Nie udało się usunąć zestawu';

  @override
  String get renamePresetTitle => 'Zmień nazwę zestawu';

  @override
  String get renamePresetHint => 'Nowa nazwa zestawu';

  @override
  String get presetRenamed => 'Zmieniono nazwę zestawu';

  @override
  String get presetRenameFailed => 'Nie udało się zmienić nazwy zestawu';

  @override
  String get tooltipDeletePreset => 'Usuń zestaw';

  @override
  String get tooltipRenamePreset => 'Zmień nazwę zestawu';

  @override
  String get quickActionSaveLocation => 'Zapisz położenie';

  @override
  String get quickActionOpenPresets => 'Otwórz zestawy';

  @override
  String get quickActionRandomFractal => 'Losowy fraktal';

  @override
  String get quickActionBackInHistory => 'Wstecz w historii widoków';

  @override
  String get quickActionForwardInHistory => 'Dalej w historii widoków';

  @override
  String get quickActionRendererMode => 'Tryb renderowania';

  @override
  String get quickActionViewLogs => 'Pokaż dzienniki';

  @override
  String get quickActionGpuDebugReport => 'Raport diagnostyczny GPU';

  @override
  String get debugReportOpenShaderLab => 'Otwórz laboratorium shaderów';

  @override
  String get debugReportCopyJson => 'Kopiuj JSON';

  @override
  String get rendererBackendTitle => 'Silnik renderowania';

  @override
  String get rendererBackendSubtitle =>
      'Wybierz sposób renderowania fraktali. Zalecamy tryb automatyczny.';

  @override
  String get rendererBackendAuto => 'Automatyczny';

  @override
  String get rendererBackendAutoSubtitle =>
      'Używaj GPU, gdy działa prawidłowo. W razie potrzeby przełącz na CPU.';

  @override
  String get rendererBackendCpuOnly => 'Tylko CPU (stabilny)';

  @override
  String get rendererBackendCpuOnlySubtitle =>
      'Zawsze używaj stabilnego renderowania na CPU.';

  @override
  String get rendererBackendGpuOnly => 'Tylko GPU (diagnostyka)';

  @override
  String get rendererBackendGpuOnlySubtitle =>
      'Zawsze próbuj renderować na GPU. Na niektórych urządzeniach obraz może być czarny lub nieprawidłowy.';

  @override
  String get cpuFallbackTryGpu => 'Wypróbuj GPU';

  @override
  String get cpuFallbackReport => 'Zgłoś';

  @override
  String get cpuFallbackBannerMessage =>
      'Przełączono na CPU, bo obraz z GPU wyglądał na czarny.';

  @override
  String get looperTitle => 'Pętla kamery';

  @override
  String get looperKeyframeLoop => 'Pętla A/B';

  @override
  String get looperSeamlessZoom => 'Płynne powiększenie w pętli';

  @override
  String get looperSuggestMiniCopy => 'Użyj minikopii jako B';

  @override
  String get looperMiniCopyUnavailable =>
      'Nie znaleziono minikopii przy większym powiększeniu. Ustaw B ręcznie lub wybierz szerszy widok dla A.';

  @override
  String get looperSeamlessDeeperB => 'Powiększ bardziej i ponownie ustaw B.';

  @override
  String get looperSeamlessUnsupported =>
      'Płynne powiększenie wymaga widoku 2D z shaderem. W tym widoku użyj pętli A/B.';

  @override
  String get looperCrossfade => 'Przenikanie na styku';

  @override
  String get looperCloseMatch => 'Dobre dopasowanie';

  @override
  String get looperPartialMatch => 'Częściowe dopasowanie';

  @override
  String get looperPoorMatch => 'Słabe dopasowanie';

  @override
  String looperSimilaritySemantics(String match, double difference) {
    final intl.NumberFormat differenceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String differenceString = differenceNumberFormat.format(difference);

    return '$match. Średnia różnica w skali szarości: $differenceString na 255.';
  }

  @override
  String get looperSimilarityPending => 'Sprawdzanie dopasowania…';

  @override
  String get looperSimilarityUnavailable => 'Ocena dopasowania niedostępna.';

  @override
  String looperGifSummary(String duration) {
    return 'GIF · $duration · Powtarzanie bez końca';
  }

  @override
  String get looperSeamlessCpuPrecision =>
      'To powiększenie wymaga renderowania na CPU. Ustaw mniejsze powiększenie w klatkach kluczowych lub użyj pętli A/B.';

  @override
  String looperCrossfadeValue(int percent) {
    return '$percent%';
  }

  @override
  String get looperSubtitle =>
      'Zapisz klatki kluczowe z pozycją kamery i parametrami, a potem obejrzyj pętlę lub wyeksportuj ją jako GIF. Maks. 15 s.';

  @override
  String get looperSetStartHint => 'Przejdź do widoku początkowego i ustaw A.';

  @override
  String get looperSetEndHint => 'Przejdź do kolejnego widoku i ustaw B.';

  @override
  String get looperIdenticalKeyframes =>
      'Wszystkie klatki kluczowe są identyczne. Przesuń widok lub zmień parametr i ponownie ustaw B.';

  @override
  String looperReadyStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klatki kluczowej w gotowości',
      many: 'Gotowych $count klatek kluczowych',
      few: 'Gotowe $count klatki kluczowe',
      one: 'Gotowa 1 klatka kluczowa',
    );
    return '$_temp0. Obejrzyj pętlę lub ją wyeksportuj.';
  }

  @override
  String get looperSetA => 'Ustaw A';

  @override
  String get looperSetB => 'Ustaw B';

  @override
  String looperRandomizePoint(Object label) {
    return 'Losuj $label';
  }

  @override
  String looperPointRandomized(Object label) {
    return 'Wylosowano punkt kamery $label. Podgląd zatrzymany.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Punkt kamery $label bez zmian: niedostępny, nieprawidłowy lub na granicy zakresu.';
  }

  @override
  String get looperAddRandomPoint => 'Dodaj losowy punkt';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Nie można losować punktów kamery, gdy aktywne są ustawienia trajektorii.';

  @override
  String looperUpdatePoint(Object label) {
    return 'Zaktualizuj $label';
  }

  @override
  String looperAddPoint(Object label) {
    return 'Dodaj $label';
  }

  @override
  String looperRemovePoint(Object label) {
    return 'Usuń klatkę kluczową $label';
  }

  @override
  String get looperDuration => 'Czas trwania';

  @override
  String looperDurationValue(Object seconds) {
    return '$seconds s / maks. 15 s';
  }

  @override
  String looperSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get looperPreview => 'Podgląd';

  @override
  String get looperStop => 'Zatrzymaj';

  @override
  String get looperExportGif => 'Eksportuj GIF';

  @override
  String get looperShareLoopTooLarge =>
      'Pętla była za duża, by zmieścić się w linku.';

  @override
  String get looperExportSuccess => 'Wyeksportowano pętlę jako GIF';

  @override
  String looperExportFailed(String error) {
    return 'Nie udało się wyeksportować pętli jako GIF: $error';
  }

  @override
  String get looperExportSavedShareFailed =>
      'Zapisano pętlę jako GIF. Nie otwarto okna udostępniania. Udostępnij zapisany plik ręcznie.';

  @override
  String get shaderErrorTryAgain => 'Spróbuj ponownie';

  @override
  String get shaderErrorGoBack => 'Wróć';

  @override
  String logViewerTitle(Object filtered, Object total) {
    return 'Dziennik ($filtered/$total)';
  }

  @override
  String logExportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wpisu',
      many: '$count wpisów',
      few: '$count wpisy',
      one: '1 wpis',
    );
    return 'Eksport dziennika ($_temp0)';
  }

  @override
  String get logCopyText => 'Kopiuj tekst';

  @override
  String get logShareText => 'Udostępnij tekst';

  @override
  String get logShareJson => 'Udostępnij JSON';

  @override
  String get logCopied => 'Skopiowano dziennik do schowka';

  @override
  String logShareFailed(String error) {
    return 'Udostępnianie nie powiodło się: $error';
  }

  @override
  String get logFilterTooltip => 'Poziom filtrowania';

  @override
  String get logFilterAll => 'Wszystkie';

  @override
  String get logFilterDebug => 'Diagnostyka+';

  @override
  String get logFilterInfo => 'Informacje+';

  @override
  String get logFilterWarn => 'Ostrzeżenia+';

  @override
  String get logFilterError => 'Błędy';

  @override
  String get logNoEntries => 'Brak wpisów w dzienniku';

  @override
  String get logTooltipExport => 'Eksportuj';

  @override
  String get logTooltipClear => 'Wyczyść';

  @override
  String get exportSimpleModeHint =>
      'Tryb prosty — wybierz szybkie ustawienie, a następnie dotknij „Zapisz obraz” lub „Zapisz i udostępnij”.';

  @override
  String get exportCustomizeModeHint =>
      'Dostosowywanie włączone — widać wszystkie opcje eksportu.';

  @override
  String get exportButtonSimple => 'Prosty';

  @override
  String get exportButtonCustomize => 'Dostosuj';

  @override
  String get exportFormatPng => 'PNG';

  @override
  String get exportFormatJpg => 'JPG';

  @override
  String get exportFormatWebp => 'WebP';

  @override
  String get homeLinkBusy =>
      'Dokończ bieżącą operację, a następnie ponownie otwórz link.';

  @override
  String get homeLinkRenderUnconfirmed =>
      'Nie otwarto linku, bo poprzedni widok nie został w pełni wyrenderowany.';

  @override
  String get homeOpenLinkAnyway => 'Mimo to otwórz link';

  @override
  String homeUnknownFractalType(Object type) {
    return 'Nieznany typ fraktala: $type';
  }

  @override
  String get homeFractalCountBadge => '1113 fraktali';

  @override
  String get catalogAllFractals => 'Wszystkie fraktale';

  @override
  String get catalogCategoriesScrollForward => 'Więcej kategorii';

  @override
  String get catalogCategoriesScrollBack => 'Poprzednie kategorie';

  @override
  String get catalogFilterAll => 'Wszystkie';

  @override
  String get catalogFilterSortOrder => 'Kolejność sortowania';

  @override
  String get catalogSortByCategory => 'Według kategorii';

  @override
  String get catalogSortAlphabetical => 'Alfabetycznie A–Z';

  @override
  String get catalogSortAlphabeticalShort => 'A–Z';

  @override
  String get catalogSwitchToList => 'Przełącz na listę';

  @override
  String get catalogSwitchToMiniatures => 'Przełącz na miniatury';

  @override
  String get catalogSwitchToGrid => 'Przełącz na siatkę';

  @override
  String get catalogListView => 'Lista';

  @override
  String get catalogGridView => 'Siatka';

  @override
  String get catalogFeatured => 'POLECANE';

  @override
  String get catalogFilterCategories => 'Kategorie';

  @override
  String get catalogResults => 'Wyniki';

  @override
  String get catalogCategories => 'Kategorie';

  @override
  String get actionClearFilters => 'Wyczyść filtry';

  @override
  String get historyCurrentLocation => 'TUTAJ';

  @override
  String get historySaveAsFavorite => 'Zapisz w ulubionych';

  @override
  String get historyUnnamed => 'Bez nazwy';

  @override
  String get historyRename => 'Zmień nazwę';

  @override
  String get historyDelete => 'Usuń';

  @override
  String get navBack => 'Wstecz';

  @override
  String get navDockZoomOutTooltip => 'Pomniejsz';

  @override
  String get navDockZoomInTooltip => 'Powiększ';

  @override
  String get viewerSecondaryActionHint =>
      'Przytrzymaj lub naciśnij Shift+Enter, aby wywołać dodatkowe działanie.';

  @override
  String get viewerSecondaryActionTouchHint =>
      'Przytrzymaj, aby wywołać dodatkowe działanie.';

  @override
  String get viewerRandomizeShape => 'Losuj kształt';

  @override
  String get viewerRandomizeColors => 'Losuj kolory';

  @override
  String get viewerRandomizeHint =>
      'Dotknij, aby losować. Przytrzymaj, aby edytować.';

  @override
  String get viewerDismissRandomHint => 'Ukryj wskazówkę';

  @override
  String get tooltipFullscreen => 'Pełny ekran';

  @override
  String semanticSliderAdjust(Object min, Object max) {
    return 'Ustaw wartość od $min do $max';
  }

  @override
  String semanticSectionHeader(Object name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fraktala',
      many: '$count fraktali',
      few: '$count fraktale',
      one: '1 fraktal',
    );
    return 'Sekcja $name, $_temp0';
  }

  @override
  String semanticCatalogFilterChip(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fraktala',
      many: '$count fraktali',
      few: '$count fraktale',
      one: '1 fraktal',
    );
    return 'Filtr $label, $_temp0';
  }

  @override
  String semanticControlsSectionHeader(Object title) {
    return 'Sekcja sterowania: $title';
  }

  @override
  String get tooltipReportFractal => 'Zgłoś fraktal';

  @override
  String get randomOptionsTitle => 'Opcje losowania';

  @override
  String get randomOptionsSubtitle =>
      'Losuj fraktale, parametry lub kolory. Wybierz kategorie.';

  @override
  String get randomCategoriesTitle => 'Kategorie losowania';

  @override
  String get randomCategoriesSubtitle =>
      'Wybierz kategorie, z których można losować fraktale.';

  @override
  String get randomCategoriesAll => 'Wszystkie kategorie';

  @override
  String get randomCategoriesRequired =>
      'Pozostaw co najmniej jedną zaznaczoną kategorię.';

  @override
  String get randomOptionsCatalogDescription =>
      'Przejdź do innej pozycji w katalogu.';

  @override
  String get randomOptionsParamsDescription =>
      'Pozostań przy tym fraktalu i wylosuj jego parametry.';

  @override
  String get randomOptionsColors => 'Losowe kolory';

  @override
  String get randomOptionsColorsDescription =>
      'Pozostań przy tym fraktalu i wybierz inną paletę.';

  @override
  String get exportOptionsSubtitleWithWallpaper =>
      'Zapisz, udostępnij lub dopasuj bieżący obraz do urządzenia.';

  @override
  String get exportOptionsSubtitle => 'Zapisz lub udostępnij bieżący obraz.';

  @override
  String get exportOptionsExportDescription =>
      'Wybierz rozdzielczość i opcje przezroczystego tła.';

  @override
  String get exportOptionsLinkDescription =>
      'Skopiuj link, który odtworzy dokładnie ten widok.';

  @override
  String get exportOptionsImageDescription =>
      'Wyrenderuj obraz i wyślij go do zainstalowanych aplikacji.';

  @override
  String get exportOptionsWallpaperDescription =>
      'Ustaw ten widok jako tapetę ekranu głównego lub ekranu blokady.';

  @override
  String get kaleidoscopeOptionsTitle => 'Sektory kalejdoskopu';

  @override
  String get kaleidoscopeOptionsSubtitle =>
      'Wybierz krotność symetrii i sposób odbijania w tym widoku.';

  @override
  String get kaleidoscopeWedgeCount => 'Liczba wycinków';

  @override
  String get kaleidoscopeMirrorWedges => 'Odbij wycinki';

  @override
  String get kaleidoscopeMirrorWedgesDescription =>
      'Odbij każdy wycinek, aby podkreślić symetrię promieniową.';

  @override
  String get hudPalette => 'Paleta';

  @override
  String get hudKaleidoscope => 'Kalejdoskop';

  @override
  String get hudRotation => 'Obrót';

  @override
  String get hudResetViewLabel => 'Przywróć widok';

  @override
  String get hudResetParamsLabel => 'Przywróć parametry';

  @override
  String get hudRandomizeTooltip => 'Losuj parametry';

  @override
  String get hudSemanticKaleidoscopeSectors => 'Sektory kalejdoskopu';

  @override
  String get hudSemanticKaleidoscopeRotation => 'Obrót kalejdoskopu';

  @override
  String get paletteChoicesUnavailable =>
      'Dla tego fraktala nie ma palet do wyboru.';

  @override
  String get paletteOffset => 'Przesunięcie';

  @override
  String get settingsAccessibilitySubtitle =>
      'Wysoki kontrast, ograniczenie ruchu, duże pola dotykowe';

  @override
  String get settingsControlsSubtitle =>
      'Dostosuj gesty i narzędzia przeglądarki';

  @override
  String get controlsDragSensitivity => 'Czułość przeciągania';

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
  String get controlsDoubleTapZoom => 'Powiększanie podwójnym dotknięciem';

  @override
  String get controlsViewerToolbar => 'Pasek narzędzi przeglądarki';

  @override
  String get controlsRestoreToolbar => 'Przywróć pasek narzędzi';

  @override
  String get controlsRestoreToolbarConfirm =>
      'Wyświetlić wszystkie sześć narzędzi w pierwotnej kolejności?';

  @override
  String controlsMoveToolUp(String tool) {
    return 'Przenieś „$tool” w górę';
  }

  @override
  String controlsMoveToolDown(String tool) {
    return 'Przenieś „$tool” w dół';
  }

  @override
  String get settingsPaletteSubtitle => 'Dostosuj palety kolorów';

  @override
  String get settingsFormulaLab => 'Laboratorium wzorów';

  @override
  String get settingsFormulaLabSubtitle => 'Twórz i testuj własne wzory FRM';

  @override
  String get settingsDebugMode => 'Tryb diagnostyczny';

  @override
  String get settingsDebugModeSubtitle =>
      'Pokaż przycisk „Zgłoś fraktal” w przeglądarce';

  @override
  String get ambientSound => 'Dźwięk tła';

  @override
  String get ambientSoundVolume => 'Głośność dźwięku tła';

  @override
  String ambientSoundVolumePercent(int percent) {
    return 'Głośność dźwięku tła: $percent%';
  }

  @override
  String get ambientSoundUnavailable =>
      'Dźwięk tła niedostępny. Włącz go jeszcze raz, aby ponowić próbę.';

  @override
  String get settingsExplorationReminder => 'Przypomnienie o czasie odkrywania';

  @override
  String get settingsExplorationReminderInterval =>
      'Odstęp między przypomnieniami';

  @override
  String settingsExplorationReminderMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String viewerExplorationReminder(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '1 minutę',
    );
    return 'Odkrywasz fraktale już $_temp0.';
  }

  @override
  String get settingsAbout => 'O aplikacji';

  @override
  String settingsVersion(Object version) {
    return 'Wersja $version';
  }

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsThemeDarkDescription =>
      'Kosmiczny fiolet na ciemnoszarym tle';

  @override
  String get settingsThemeOled => 'Czerń OLED';

  @override
  String get settingsThemeOledDescription =>
      'Czysta czerń tła na ekranach OLED';

  @override
  String get settingsThemeHighContrast => 'Wysoki kontrast';

  @override
  String get settingsThemeHighContrastDescription =>
      'Maksymalny kontrast dla lepszej czytelności';

  @override
  String get exportResolutionScreen => 'Ekran';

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
      'Relacja na Instagramie (1080×1920)';

  @override
  String get exportResolutionTwitter => 'Twitter (2400×1350)';

  @override
  String get exportResolutionCustom => 'Własna';

  @override
  String get settingsColorTheme => 'Motyw kolorystyczny';

  @override
  String get settingsColorThemeSubtitle =>
      'Wybierz kontrast i styl powierzchni.';

  @override
  String get settingsAboutBlurb =>
      'Odkrywaj 1113 gotowych fraktali z akceleracją GPU, dużym powiększeniem i renderowaniem w czasie rzeczywistym.';

  @override
  String get settingsSourceCode => 'Kod źródłowy';

  @override
  String get settingsSourceCodeSubtitle =>
      'Zobacz Fractal Forge w serwisie GitHub';

  @override
  String get settingsSourceCodeOpenFailed =>
      'Nie udało się otworzyć kodu źródłowego.';

  @override
  String get settingsLicencesAndCredits => 'Licencje i twórcy';

  @override
  String get settingsLicencesLoadFailed =>
      'Nie udało się wczytać licencji i listy twórców. Spróbuj ponownie.';

  @override
  String get frmFormulaFieldLabel => 'Wzór FRM';

  @override
  String get frmRender => 'Renderuj';

  @override
  String get frmTapRenderToPreview =>
      'Dotknij „Renderuj”, aby zobaczyć podgląd';

  @override
  String get frmSyntaxHelp =>
      'Możesz używać operatorów + - * / ^, funkcji (sqr, conj, exp, sin, …), literałów (re, im) i zmiennych pixel / z / c. Domyślny warunek ucieczki to |z|² > 4. Aby ustawić własny, dodaj wiersz, np. cabs2(z) <= 4.';

  @override
  String get debugReportTitle => 'Raport diagnostyczny GPU';

  @override
  String debugReportSavedReport(Object path) {
    return 'Zapisano raport: $path';
  }

  @override
  String debugReportSavedScreenshot(Object path) {
    return 'Zapisano zrzut ekranu: $path';
  }

  @override
  String get debugReportCopiedJson =>
      'Skopiowano dane diagnostyczne GPU w formacie JSON do schowka. Wklej je do Telegrama.';

  @override
  String fractalReportSaved(Object path) {
    return 'Zapisano raport: $path';
  }

  @override
  String fractalReportFailed(String error) {
    return 'Nie udało się utworzyć raportu: $error';
  }

  @override
  String get reportDialogTitle => 'Zgłoś problem z renderowaniem';

  @override
  String get reportDialogSymptoms => 'Zaznacz wszystkie widoczne objawy';

  @override
  String get reportDialogSymptomsHint =>
      'Zapiszesz bieżący widok, parametry i etykiety.';

  @override
  String get reportDialogNotes => 'Uwagi';

  @override
  String get reportDialogNotesHint =>
      'Dodatkowe informacje pomocne przy naprawie (opcjonalnie)';

  @override
  String get reportDialogCopyHint =>
      'Wybierz etykiety, dodaj uwagi i skopiuj raport dla agenta AI do programowania. Nic nie zostanie wysłane automatycznie.';

  @override
  String get reportDialogPreview => 'Podgląd raportu';

  @override
  String get reportDialogCopiedText => 'Skopiowano raport';

  @override
  String get reportDialogAiInstructions =>
      'Zbadaj i napraw lub ulepsz ten fraktal w aplikacji Flutter Fractal Forge na podstawie poniższych etykiet i uwag. Aby odtworzyć problem, użyj linku oraz zapisanych parametrów i widoku. Stan renderowania wskazuje wybrany silnik, a nie wynik pomiaru wydajności. Ustal przyczynę, wprowadź zmianę ograniczoną do problemu i sprawdź ją za pomocą odpowiednich testów oraz kontroli renderowania.';

  @override
  String get reportDialogPublish => 'Opublikuj na GitHubie';

  @override
  String get reportDialogPublishHint =>
      'Pi Bolt otrzyma zgłoszenie. Zgłoszenie na GitHubie będzie publiczne wraz z notatkami i ustawieniami widoku.';

  @override
  String get reportPublishing => 'Zapisano lokalnie. Publikowanie na GitHubie…';

  @override
  String get reportPublicationUnconfirmed =>
      'Nie potwierdzono publikacji na GitHubie. Zgłoszenie zapisano lokalnie.';

  @override
  String get reportDialogSave => 'Zapisz raport';

  @override
  String get reportDialogCopyJsonTitle => 'Kopiuj raport w formacie JSON';

  @override
  String get reportDialogCopiedJson => 'Skopiowano raport w formacie JSON';

  @override
  String get reportGroupRendering => 'Obraz i wydajność';

  @override
  String get reportGroupNavigation => 'Ruch i powiększenie';

  @override
  String get reportGroupControls => 'Sterowanie i ustawienia';

  @override
  String get reportGroupCatalog => 'Katalog, eksport i udostępnianie';

  @override
  String get reportTagFreezes => 'Aplikacja się zawiesza';

  @override
  String get reportTagCrashes => 'Aplikacja sama się zamyka';

  @override
  String get reportTagFlicker => 'Obraz migocze';

  @override
  String get reportTagArtifacts => 'Pojawiają się dziwne linie lub bloki';

  @override
  String get reportTagColors => 'Kolory wyglądają źle';

  @override
  String get reportTagRotationReversed => 'Obrót w przeciwną stronę';

  @override
  String get reportTagPanReversed => 'Przesuwanie w przeciwną stronę';

  @override
  String get reportTagZoomDrift => 'Powiększenie ucieka z wybranego punktu';

  @override
  String get reportTagUnresponsive => 'Elementy sterujące nie reagują';

  @override
  String get reportTagOverlap => 'Przyciski nakładają się';

  @override
  String get reportTagExportMismatch => 'Eksport różni się od podglądu';

  @override
  String get reportTagLinkMismatch => 'Udostępniony link otwiera inny widok';

  @override
  String get reportTagLowPerformance => 'Niska wydajność';

  @override
  String get reportTagWeakDeepZoom => 'Słaba jakość przy dużym powiększeniu';

  @override
  String get reportTagNeedsDeepZoomImplementation =>
      'Trzeba wdrożyć głębokie powiększenie';

  @override
  String get reportTagLowDetail => 'Mało szczegółów';

  @override
  String get reportTagNoImage => 'Brak obrazu';

  @override
  String get reportTagBadInitialView => 'Zły widok początkowy';

  @override
  String get reportTagBadDefaultParams => 'Złe parametry domyślne';

  @override
  String get reportTagNeedsMoreControlParams =>
      'Potrzeba więcej parametrów sterowania';

  @override
  String get reportTagRandomizeBreaks => 'Losowanie powoduje błędy';

  @override
  String get reportTagRemoveCandidate => 'Kandydat do usunięcia';

  @override
  String get reportTagBadThumbnail => 'Zła miniatura';

  @override
  String get reportTagWrongFractal => 'Niewłaściwy fraktal';

  @override
  String get reportTagMissingShader => 'Brak shadera';

  @override
  String get reportTagOther => 'Inne';

  @override
  String get moduleZetaCriticalStrip => 'Pas krytyczny funkcji dzeta Riemanna';

  @override
  String get zetaContours => 'Kolorowe poziomice';

  @override
  String get zetaPhaseOnly => 'Tylko faza';

  @override
  String get zetaPhaseAndModulus => 'Faza i pasma modułu';

  @override
  String get zetaGpuOnly =>
      'Ten wykres funkcji dzeta wymaga własnego shadera. Przełącz renderowanie na GPU, aby go zobaczyć. Brak odpowiednika na CPU.';

  @override
  String get zetaGuides => 'Linie pomocnicze pasa i okna';

  @override
  String get moduleRecamanArcs => 'Ciąg Recamána';

  @override
  String get moduleSacksSpiral => 'Spirala Sacksa';

  @override
  String get sacksMarks => 'Oznaczenia';

  @override
  String get sacksPrimes => 'Liczby pierwsze';

  @override
  String get sacksPrimesAndSquares => 'Liczby pierwsze i kwadraty';

  @override
  String get moduleUlamSpiral => 'Spirala Ulama';

  @override
  String get ulamStartValue => 'Wartość w środku';

  @override
  String get ulamPattern => 'Wzór';

  @override
  String get ulamPrimes => 'Liczby pierwsze';

  @override
  String get ulamRandom => 'Losowo z gęstością liczb pierwszych';

  @override
  String get recamanTerms => 'Wyrazy';

  @override
  String get recamanLineWidth => 'Szerokość linii (px)';

  @override
  String get recamanLayout => 'Układ łuków';

  @override
  String get recamanAlternating => 'Naprzemiennie';

  @override
  String get recamanAllAbove => 'Wszystkie u góry';

  @override
  String get modulePerronTree => 'Besicovitch — drzewo Perrona (skończone)';

  @override
  String get perronDepth => 'Głębokość konstrukcji';

  @override
  String get perronOverlap => 'Skala serca';

  @override
  String get perronAngle => 'Obrót (stopnie)';

  @override
  String get perronGlow => 'Siła poświaty';

  @override
  String get perronStyle => 'Styl renderowania';

  @override
  String get perronGeometric => 'Geometryczny';

  @override
  String get perronLuminous => 'Świetlisty';

  @override
  String get perronHue => 'Odcień';

  @override
  String get perronGpuOnly =>
      'Ta skończona wizualizacja drzewa Perrona wymaga renderowania za pomocą shaderów. Renderowanie na CPU jest niedostępne. Obraz zastępczy nie jest wyświetlany.';

  @override
  String get recursiveSineSphereName =>
      'Sfera rekurencyjnie odkształcana sinusoidą';

  @override
  String get recursiveSineSphereDepth => 'Głębokość odkształcenia';

  @override
  String get recursiveSineSphereStrength => 'Siła odkształcenia';

  @override
  String get recursiveSineSphereRadius => 'Promień sfery';

  @override
  String get recursiveSineSpherePhase => 'Faza (radiany)';

  @override
  String get recursiveSineSphereRaySteps => 'Limit kroków wzdłuż promienia';

  @override
  String get recursiveSineSphereAnimate => 'Animuj fazę';

  @override
  String get viewerFormulaDetails => 'Szczegóły wzoru';

  @override
  String viewerShowFormulaAndLimits(String name) {
    return '$name. Pokaż wzór i ograniczenia.';
  }

  @override
  String get viewerUndo => 'Cofnij';

  @override
  String get viewerRedo => 'Ponów';

  @override
  String get viewerPlayCompact => 'Odtwórz';

  @override
  String get viewerEditCompact => 'Edytuj';

  @override
  String get viewerEditHint =>
      'Dotknij „Edytuj”, aby losować. Przytrzymaj, aby otworzyć sterowanie.';

  @override
  String viewerEditHintValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get viewerEditHintOn => 'Wł.';

  @override
  String get viewerEditHintOff => 'Wył.';

  @override
  String get viewerColorCompact => 'Kolor';

  @override
  String get viewerMixCompact => 'Mieszaj';

  @override
  String get viewerSaveCompact => 'Zapisz';

  @override
  String get viewerEditTools => 'Edytuj fraktal';

  @override
  String get viewerChooseColors => 'Wybierz kolory. Przytrzymaj, aby losować.';

  @override
  String get viewerToolsCompact => 'Narzędzia';

  @override
  String get viewerMoreTools => 'Narzędzia';

  @override
  String get viewerToolOptions => 'Opcje';

  @override
  String get viewerCopyLinkAction => 'Kopiuj link';

  @override
  String get viewerActionSectionSaveShare => 'Zapisz i udostępnij';

  @override
  String get viewerActionSectionExploreAnimate => 'Odkrywaj i animuj';

  @override
  String get viewerActionSectionVisualEffects => 'Efekty wizualne';

  @override
  String get viewerActionSectionViewReport => 'Widok i zgłoszenia';

  @override
  String get viewerActionSettingsPalette => 'Ustawienia palety';

  @override
  String get viewerActionSettingsExplore => 'Ustawienia odkrywania';

  @override
  String get viewerActionSettingsKaleidoscope => 'Ustawienia kalejdoskopu';

  @override
  String get viewerActionSettingsFourier => 'Ustawienia analizy Fouriera';

  @override
  String get viewerActionSettingsText => 'Edytuj tekst na obrazie';

  @override
  String get viewerActionSettingsCyclePalette => 'Następna paleta';

  @override
  String get viewerActionSettingsExploreCompact => 'Opcje odkrywania';

  @override
  String get viewerActionSettingsPaletteCompact => 'Edytuj paletę';

  @override
  String get viewerActionSettingsCyclePaletteCompact => 'Następna paleta';

  @override
  String get viewerActionSettingsFourierCompact => 'Opcje Fouriera';

  @override
  String get viewerActionSettingsTextCompact => 'Edytuj tekst';

  @override
  String get viewerActionSettingsTextCompactTitle => 'Tekst';

  @override
  String get viewerActionSettingsReportCompact => 'Zgłoś';

  @override
  String get viewerActionSettingsRandomCompact => 'Opcje losowania';

  @override
  String get viewerActionSettingsFourierCompactTitle => 'Fourier';

  @override
  String get paletteRainbow => 'Tęcza';

  @override
  String paletteReliefName(String base, int number) {
    return '$base – relief $number';
  }

  @override
  String get paletteHueRed => 'Czerwony';

  @override
  String get paletteHueOrange => 'Pomarańczowy';

  @override
  String get paletteHueYellow => 'Żółty';

  @override
  String get paletteHueLime => 'Limonkowy';

  @override
  String get paletteHueGreen => 'Zielony';

  @override
  String get paletteHueTeal => 'Morski';

  @override
  String get paletteHueCyan => 'Cyjan';

  @override
  String get paletteHueBlue => 'Niebieski';

  @override
  String get paletteHueViolet => 'Fioletowy';

  @override
  String get paletteHueMagenta => 'Magenta';

  @override
  String get paletteHuePink => 'Różowy';

  @override
  String get paletteCyclic => 'Cykliczna';

  @override
  String get paletteNonCyclic => 'Niecykliczna';

  @override
  String get palettePreviewUnavailable => 'Podgląd palety niedostępny';

  @override
  String get mathMilnorLimits =>
      'Wizualizacja inspirowana konstrukcją, nie sfera egzotyczna. Brak ucieczki w ciągu N kroków nie dowodzi ograniczoności. Badamy tylko orbitę 0, a nie cały zbiór parametrów spójności.';

  @override
  String get mathTriangleUnion => 'Suma przesuniętych trójkątów';

  @override
  String get mathPerronLimits =>
      'Przybliżenie skończone, a nie zbiór o zerowym polu ani ciągły ruch igły';

  @override
  String get mathImplicitSurface => 'Powierzchnia uwikłana 3D';

  @override
  String get mathLevelSetIntersection =>
      'Zachowawcze wyznaczanie przecięcia z poziomicą';

  @override
  String get mathSineSphereLimits =>
      'Skończona sfera odkształcona sinusoidą, a nie funkcja odległości ze znakiem (SDF) ani nieskończony fraktal';

  @override
  String get mathDomainWarping =>
      'Inspiracja: odkształcanie dziedziny, autor: Íñigo Quílez';

  @override
  String get mathNumberWalls => 'Mury liczbowe';

  @override
  String get mathFiniteField => 'Ciało skończone';

  @override
  String get mathDiscreteField => 'Pole dyskretne';

  @override
  String get mathToeplitzDeterminants =>
      'Dokładne wyznaczniki macierzy Toeplitza';

  @override
  String get mathWallSimilarity => 'Samopodobieństwo zależy od ciągu i modułu';

  @override
  String get mathWallVariants =>
      'Warianty jednego muru liczbowego dla różnych ciągów';

  @override
  String get mathComplexDynamics => 'Dynamika zespolona';

  @override
  String get mathRootFinding => 'Wyznaczanie miejsc zerowych';

  @override
  String get mathGeometricConstructions =>
      'Systemy funkcji iterowanych (IFS) i konstrukcje geometryczne';

  @override
  String get mathMapsAndFlows => 'Odwzorowania, przepływy i atraktory';

  @override
  String get mathTilings => 'Parkietaże, podstawienia i L-systemy';

  @override
  String get mathAutomata => 'Automaty komórkowe i wzrost';

  @override
  String get mathScientificFields => 'Pola, widma i wizualizacja naukowa';

  @override
  String get mathArtisticSystems => 'Systemy proceduralne i artystyczne';

  @override
  String get mathUnclassified => 'Bez kategorii';

  @override
  String get mathReviewedRecurrence =>
      'Rekurencja sprawdzona w kodzie źródłowym';

  @override
  String get mathNamedConfiguration => 'Nazwana konfiguracja';

  @override
  String get mathUnverifiedIdentity => 'Niepotwierdzona tożsamość';

  @override
  String get mathFormulaNotReviewed => 'Nie sprawdzono wzoru';

  @override
  String get mathInspiredTiling => 'Wizualizacja inspirowana parkietażem';

  @override
  String get mathInspiredPacking => 'Konstrukcja inspirowana upakowaniem';

  @override
  String get mathParameters => 'Konfiguracja parametrów';

  @override
  String get mathExponentFamily => 'Element rodziny o różnych wykładnikach';

  @override
  String get mathColoringVariant => 'Wariant kolorowania';

  @override
  String get mathMeasurementVariant => 'Wariant kolorowania lub pomiaru';

  @override
  String get mathRelatedMethod => 'Metoda pokrewna';

  @override
  String get mathDifferentRecurrence => 'Inna rekurencja';

  @override
  String get mathParameterPlane => 'Płaszczyzna parametrów';

  @override
  String get mathDynamicalPlane => 'Płaszczyzna dynamiczna';

  @override
  String get mathRootBasins => 'Baseny przyciągania pierwiastków';

  @override
  String get mathEscapeView => 'Widok ucieczki i ograniczoności';

  @override
  String get mathSlice2d => 'Przekrój 2D';

  @override
  String get mathVolume3d => 'Bryła 3D';

  @override
  String get mathComplex => 'Liczby zespolone';

  @override
  String get mathReal => 'Liczby rzeczywiste';

  @override
  String get mathQuaternion => 'Kwaterniony';

  @override
  String get mathBicomplex => 'Liczby podwójnie zespolone';

  @override
  String get mathUnverified => 'Nie zweryfikowano';

  @override
  String get mathDiscrete => 'Dyskretne';

  @override
  String get mathView2d => 'Widok 2D';

  @override
  String get mathView3d => 'Widok 3D';

  @override
  String get mathReviewedConfiguration =>
      'Rekurencja sprawdzona w kodzie źródłowym; nazwana konfiguracja początkowa';

  @override
  String get mathNumericalRegularization =>
      'Rekurencja sprawdzona w kodzie źródłowym; możliwa regularyzacja numeryczna';

  @override
  String get mathConvergenceCaution =>
      'Krok iteracji sprawdzony w kodzie źródłowym; kolor nie dowodzi zbieżności';

  @override
  String get mathUnboundUpdate =>
      'Nie zweryfikowano rzeczywistego kroku iteracji: nie przypisano wartości do parametru relaksacji typu uniform';

  @override
  String get mathTilingLimits =>
      'Inspiracja parkietażem; nie potwierdzono dokładnego parkietażu przez podstawienia';

  @override
  String get mathPackingLimits =>
      'Inspiracja upakowaniem; nie potwierdzono kanonicznej styczności';

  @override
  String get mathInspiredRule => 'Wizualizacja proceduralna inspirowana regułą';

  @override
  String get mathRuleView => 'Proceduralny widok reguły';

  @override
  String get mathRuleVisualization => 'Proceduralna wizualizacja reguły';

  @override
  String get mathNearestRoot =>
      'Kolorowanie basenów według najbliższego pierwiastka';

  @override
  String get mathInitialConditions =>
      'Ucieczka lub ograniczoność dla warunków początkowych, a nie gęstość orbit';

  @override
  String get mathTimeSlice => 'Zmienny w czasie przekrój 2D stanu 4D';

  @override
  String get mathEscapeTime => 'Czas ucieczki';

  @override
  String get mathOrbitTrap => 'Kolorowanie według pułapki orbity';

  @override
  String get mathHouseholder => 'Poprawka Householdera';

  @override
  String get mathNoRelationship => 'Brak potwierdzonego związku';

  @override
  String get mathJuliaParameters =>
      'Konfiguracja parametrów kwadratowego zbioru Julii';

  @override
  String get mathExponentLimits =>
      'Element rodziny o różnych wykładnikach; nie musi być wielomianem';

  @override
  String get mathPhoenixMemory =>
      'Inna rekurencja: składnik pamięci, a nie kolorowanie zbioru Julii';

  @override
  String get mathMandelbrotColoring =>
      'Wariant kolorowania lub pomiaru kwadratowego zbioru Mandelbrota';

  @override
  String get mathConjugatePower =>
      'Inna rekurencja: sprzężenie przed potęgowaniem';

  @override
  String get mathAbsolutePower =>
      'Inna rekurencja: wartość bezwzględna każdej składowej przed potęgowaniem';

  @override
  String get mathProceduralRule =>
      'Konfiguracja reguły; wizualizacja proceduralna, nie potwierdzona ewolucja automatu komórkowego';

  @override
  String get mathRootMethods =>
      'Pokrewne metody wyznaczania miejsc zerowych, a nie różne nazwy tej samej metody';

  @override
  String get mathAperiodicTilings =>
      'Pokrewne parkietaże aperiodyczne, a nie różne nazwy tego samego parkietażu';

  @override
  String get mathInversiveConstructions =>
      'Pokrewne konstrukcje z użyciem inwersji, różne wymiary; nie zweryfikowano przekroju ani rzutu';

  @override
  String get mathAlgebraDimension =>
      'Wymiar algebry różni się od wymiaru wizualizacji';

  @override
  String get mathDifferentAlgebra =>
      'Pokrewna metoda w innej algebrze, a nie inna nazwa wariantu zespolonego';

  @override
  String get mathUnverifiedFormula =>
      'Wzór niezweryfikowany: tego silnika renderowania nie sprawdzono pod względem matematycznym';

  @override
  String get mathPerformance => 'Fraktale do pokazów na żywo';

  @override
  String get mathProjectionXZ => 'Rzut skończonej orbity 3D na płaszczyznę x-z';

  @override
  String get mathProjectionOblique =>
      'Rzut skończonej orbity 3D na ukośną płaszczyznę o bazie ortonormalnej';

  @override
  String get mathFixedStep => 'Trajektoria RK4 ze stałym krokiem';

  @override
  String get mathTrajectoryLimits =>
      'Skończone przybliżenie numeryczne (zapisywane są ziarno, wielkość kroku, liczba pominiętych kroków i liczba próbek); starsze widoki zachowują poprzedni portret warunków początkowych';

  @override
  String get mathNumberTheory => 'Teoria liczb';

  @override
  String get mathDomainColoring => 'Kolorowanie dziedziny';

  @override
  String get mathBorwein =>
      'Szereg eta przyspieszony metodą Borweina z równaniem funkcyjnym';

  @override
  String get mathZetaLimits =>
      'Numeryczne wartości ζ dla −10 ≤ Re(s) ≤ 10 i |Im(s)| ≤ 50. Kolory zbiegają się w miejscach zerowych. Zera trywialne leżą na osi rzeczywistej w punktach odpowiadających ujemnym liczbom parzystym. Pokazane na prostej Re(s) = ½ zera nietrywialne ilustrują hipotezę Riemanna, ale jej nie dowodzą.';

  @override
  String get mathSquareGrid => 'Siatka kwadratowa';

  @override
  String get mathAntWalk => 'Dokładna wielobarwna wędrówka mrówki';

  @override
  String get mathAntLimits => 'Skończona wędrówka po ograniczonej siatce';

  @override
  String get mathAntRules => 'Warianty reguły skrętu jednej mrówki';

  @override
  String get mathIntegers => 'Liczby całkowite';

  @override
  String get mathSquareSpiral => 'Kwadratowa spirala liczb całkowitych';

  @override
  String get mathUlam => 'Spirala liczb pierwszych Ulama';

  @override
  String get mathUlamLimits =>
      'Rozkład liczb pierwszych na skończonej spirali kwadratowej, a nie samopodobny fraktal';

  @override
  String get mathArchimedeanSpiral =>
      'Spirala Archimedesa z liczbami całkowitymi';

  @override
  String get mathSacks => 'Spirala liczbowa Sacksa';

  @override
  String get mathSacksLimits =>
      'Rozkład liczb pierwszych na skończonej spirali, a nie samopodobny fraktal';

  @override
  String get mathNumberLine => 'Półokręgi na osi liczbowej';

  @override
  String get mathRecaman => 'Diagram łukowy ciągu OEIS A005132';

  @override
  String get mathRecamanLimits =>
      'Skończony diagram ciągu liczb całkowitych, a nie samopodobny fraktal';

  @override
  String mathStartingName(String name) {
    return 'Konfiguracja początkowa: $name';
  }

  @override
  String mathMilnorOrbit(String equation) {
    return '$equation; tylko skończona orbita 0';
  }

  @override
  String mathZetaRule(String equation) {
    return '$equation, z odbiciem dla Re(s) < ½. Odcień przedstawia arg ζ(s), a opcjonalne pasma — log|ζ(s)|. Jasna linia oznacza Re(s) = ½, a przyciemnione linie oznaczają Re(s) = 0 i 1.';
  }

  @override
  String get mathLatticeLimits =>
      '256 punktów na pierścieniu, do 160 pokoleń. Każdy punkt korzysta z obu sąsiadów z poprzedniego wiersza.';

  @override
  String mathAntRule(String turn) {
    return 'Skręć zgodnie z $turn, ustaw kolor na (k + 1) mod długość reguły, a następnie przejdź o jedną komórkę';
  }

  @override
  String mathUlamRule(String equation) {
    return '$equation; k = 1 w środku, potem ruch w prawo, w górę, w lewo i w dół po coraz większych kwadratowych pierścieniach. W pierścieniach 0–500 pierwszość sprawdza się dokładnie metodą próbnych dzieleń.';
  }

  @override
  String get mathSacksRule =>
      'n na promieniu √n pod kątem 2π√n; kwadraty na dodatniej półosi x';

  @override
  String get mathRecamanRule =>
      'a(0) = 0; a(n) = a(n−1) − n, jeśli wynik jest dodatni i dotąd nie wystąpił, w przeciwnym razie a(n−1) + n';

  @override
  String mathTrajectoryRule(
    String equations,
    String seed,
    String step,
    String burnIn,
    String samples,
    String projection,
  ) {
    return '$equations; skończone przybliżenie RK4 od $seed, dt=$step, pominięte kroki=$burnIn, próbki=$samples; rzut=$projection; starsze zapisane widoki zachowują portret warunków początkowych';
  }

  @override
  String mathFractionalPower(String equation, String initial) {
    return '$equation; potęga o wykładniku rzeczywistym z wyborem gałęzi (atan); $initial; minimalny promień 1e-8';
  }

  @override
  String mathNegativeDegree(String equation, String initial) {
    return '$equation; wariant odwzorowania wymiernego, a nie iteracja odwrotna; $initial; minimalny promień 1e-8';
  }

  @override
  String mathIntegerDegree(String equation, String initial) {
    return '$equation; wielomian stopnia całkowitego; $initial; minimalny promień 1e-8';
  }

  @override
  String mathQuadraticTricorn(String equation) {
    return '$equation; kwadratowy Tricorn';
  }

  @override
  String mathPowerMember(String equation) {
    return '$equation; element rodziny potęgowej';
  }

  @override
  String mathPowerBranch(String equation) {
    return '$equation; element rodziny potęgowej; potęga o wykładniku rzeczywistym z wyborem gałęzi';
  }

  @override
  String mathTrapMode(String equation, String mode) {
    return '$equation; tryb pułapki orbity $mode zmienia pomiar i kolorowanie, a nie rekurencję';
  }

  @override
  String mathSineClamp(String equation) {
    return '$equation; składowe przestępne ograniczone do +/-20; zabezpieczone logarytmowanie i dzielenie';
  }

  @override
  String mathCosineClamp(String equation) {
    return '$equation; składowe wejściowe ograniczone do +/-12; zabezpieczone logarytmowanie i dzielenie';
  }

  @override
  String mathLifeRule(String rule) {
    return 'Wariant gry w życie $rule; proceduralna wizualizacja reguły, a nie zweryfikowana ewolucja automatu komórkowego';
  }

  @override
  String mathNewtonRule(String equation) {
    return '$equation; dzielenie z regularyzacją; kolor nie dowodzi zbieżności';
  }

  @override
  String mathUnboundFormula(String equation) {
    return 'Nie zweryfikowano faktycznie stosowanego wzoru: shader $equation; nie przypisano wartości do parametru relaksacji typu uniform';
  }

  @override
  String mathRegularizedRule(String equation) {
    return '$equation; dzielenie z regularyzacją';
  }

  @override
  String mathThreeplyRule(String equations) {
    return '$equations; W radianach. Od (0.1, 0) pomijamy 50 kroków. Kolor piksela wskazuje odległość do najbliższego z pozostałych punktów orbity, a nie liczbę odwiedzin.';
  }

  @override
  String mathHenonRule(String equations) {
    return '$equations; stan początkowy = 4*pixel; widok ucieczki i ograniczoności';
  }

  @override
  String mathQuaternionRule(String equation, String initial) {
    return '$equation; kwaternion; $initial';
  }

  @override
  String get mathStartingConfiguration => 'Konfiguracja początkowa';

  @override
  String get mathCurrentRule => 'Bieżąca reguła lub wzór';

  @override
  String get mathFibonacciStatus =>
      'Początkowy przekrój 2D przestrzeni C² nie jest niezmienniczy. Ciemny kolor: brak ucieczki w ciągu N kroków, bez dowodu ograniczoności. Porównania zmiennoprzecinkowe nie są dowodami.';

  @override
  String get moduleUniformSpanningTree =>
      'Jednostajnie losowe drzewo rozpinające';

  @override
  String get treeDescription =>
      'Algorytm Wilsona: błądzenia losowe z usuwaniem pętli na skończonej siatce kwadratowej. Wierzchołki brzegowe łączą się tylko z sąsiadami w obrębie siatki. Dotknij wierzchołka, aby zobaczyć drogę do korzenia. Wyzeruj wędrówkę, aby odtworzyć ją krok po kroku.';

  @override
  String get treeSide => 'Bok siatki';

  @override
  String get treeRoot => 'Korzeń';

  @override
  String get treeTopLeft => 'Lewy górny róg';

  @override
  String get treeTopRight => 'Prawy górny róg';

  @override
  String get treeBottomLeft => 'Lewy dolny róg';

  @override
  String get treeBottomRight => 'Prawy dolny róg';

  @override
  String get treeCenter => 'Środek';

  @override
  String get treeSeed => 'Ziarno';

  @override
  String get treeBudget => 'Limit wędrówki (kroki)';

  @override
  String get treeReset => 'Wyzeruj wędrówkę';

  @override
  String get treeFinish => 'Zakończ wędrówkę';

  @override
  String get treeStep => 'Krok';

  @override
  String treeStatus(int vertex, int root) {
    return 'Wierzchołek $vertex · Korzeń $root';
  }

  @override
  String treeWalking(int step) {
    return 'Krok wędrówki: $step';
  }

  @override
  String get treeCapped =>
      'Osiągnięto limit kroków. Zwiększ limit wędrówki lub zmień ziarno.';

  @override
  String get moduleSleTrace => 'Ślad ewolucji Schramma–Loewnera (SLE)';

  @override
  String get sleDescription =>
      'Obserwuj skończone przybliżenie cięciwowej SLE na górnej półpłaszczyźnie. Szczelinę przesuwa ruch Browna o wariancji κt generowany z podanego ziarna. Wymiar teoretyczny opisuje krzywą graniczną.';

  @override
  String get sleKappa => 'Współczynnik dyfuzji κ';

  @override
  String get sleSteps => 'Kroki';

  @override
  String get sleMillis => 'Krok czasowy (× 0,001)';

  @override
  String get sleSeed => 'Ziarno';

  @override
  String get sleReseed => 'Zmień ziarno';

  @override
  String sleSettings(int seed, int steps) {
    return 'Ziarno $seed · Liczba kroków: $steps';
  }

  @override
  String sleTheory(String dimension) {
    return 'Wymiar teoretyczny 1 + κ/8 = $dimension';
  }

  @override
  String get moduleFkRandomCluster => 'Losowe klastry FK';

  @override
  String get fkDescription =>
      'Kolory grupują połączone węzły. Złota linia wyznacza najdłuższą pętlę graniczną. Połączenie brzegu spina węzły brzegowe przez zewnętrzną ramkę. Przy q = 1 wiązania otwierają się niezależnie z prawdopodobieństwem p. Przy większym q 12 przebiegów aktualizacji wiązań może nie wystarczyć, aby próbka osiągnęła równowagę.';

  @override
  String get fkSize => 'Liczba węzłów na boku';

  @override
  String get fkP => 'Parametr wiązania p';

  @override
  String get fkQ => 'Waga klastra q';

  @override
  String get fkSeed => 'Ziarno';

  @override
  String get fkWired => 'Połącz węzły brzegowe';

  @override
  String get fkFreeLabel => 'Wolne';

  @override
  String get fkWiredLabel => 'Połączone';

  @override
  String fkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'klastra',
      many: 'klastrów',
      few: 'klastry',
      one: 'klaster',
    );
    return '$count $_temp0';
  }

  @override
  String get moduleSelfSimilarMeasure => 'Miara samopodobna';

  @override
  String get measureDescription =>
      'Porównaj, jak ważone odwzorowania fᵢ(x) = rᵢx + tᵢ rozkładają masę. Słupki pokazują przedziały ograniczające, a pasek — skończony histogram. Wzór wykorzystuje prawdopodobieństwa różnych złożeń odwzorowań i daje oszacowanie nawet wtedy, gdy odwzorowania się nakładają.';

  @override
  String measureRate(int index) {
    return 'Współczynnik $index (÷12)';
  }

  @override
  String measureShift(int index) {
    return 'Przesunięcie $index (÷12)';
  }

  @override
  String measureWeight(int index) {
    return 'Waga $index';
  }

  @override
  String measureDimension(String value) {
    return 'Przybliżony wymiar · min(1, h/χ) ≈ $value';
  }

  @override
  String get measureOverlap => 'Połączono pokrywające się odwzorowania';

  @override
  String get measureRebuild => 'Przebuduj';

  @override
  String get modulePoissonVoronoiCrossing => 'Przejście Poissona–Woronoja';

  @override
  String get vorDescription =>
      'Zwiększ p, aby zająć więcej komórek bez zmiany ich oznaczeń. Kolory grupują komórki o wspólnych krawędziach. Złoty kolor oznacza przejście. To skończone przybliżenie procesu Poissona losuje do 180 punktów wewnątrz kwadratu i pomija punkty poza nim.';

  @override
  String get vorProbability => 'Prawdopodobieństwo zajęcia p';

  @override
  String get vorSeed => 'Ziarno';

  @override
  String get vorBudget => 'Limit wyszukiwania (komórki)';

  @override
  String get vorFound => 'Znaleziono przejście';

  @override
  String get vorAbsent => 'Brak przejścia w tym skończonym oknie';

  @override
  String get vorCapped => 'Przerwano wyszukiwanie po osiągnięciu limitu pracy';

  @override
  String get mathProjectionCamera => 'Obracalna orbita 3D';

  @override
  String get moduleLorenz3D => 'Atraktor Lorenza (3D)';

  @override
  String get moduleRossler3D => 'Atraktor Rösslera (3D)';

  @override
  String get moduleHenonRecurrence => 'Rekurencja Hénona';

  @override
  String get henonRecurrenceRate => 'Rekurencja';

  @override
  String get mathHenonRecurrence =>
      'Porównaj 256 punktów po 100 krokach od początku układu. Jasna komórka oznacza dwie wizyty oddalone o nie więcej niż wartość progową.';

  @override
  String get moduleDoubleDimer => 'Pętle podwójnego modelu dimerowego';

  @override
  String get dimerDescription =>
      'Porównaj dwa niezależne skojarzenia doskonałe na skończonej siatce kwadratowej. Wspólne krawędzie widać raz, na szaro. Kolory pozostałych pętli zależą od głębokości zagnieżdżenia. Ten skończony model nie przedstawia granicy skalowania na półpłaszczyźnie.';

  @override
  String get dimerLayer => 'Warstwa';

  @override
  String get dimerGrid => 'Rozmiar siatki';

  @override
  String get dimerSeed => 'Ziarno';

  @override
  String get dimerBudget => 'Limit zliczania (stany)';

  @override
  String get dimerOverlay => 'Nałożenie';

  @override
  String get dimerA => 'Skojarzenie A';

  @override
  String get dimerB => 'Skojarzenie B';

  @override
  String get dimerLoops => 'Tylko pętle';

  @override
  String get dimerCapped =>
      'Brak próbki: osiągnięto limit zliczania. Zwiększ limit lub użyj mniejszej siatki.';

  @override
  String get moduleEpicycles => 'Epicykle';

  @override
  String get epicyclesPath => 'Ścieżka';

  @override
  String get epicyclesStar => 'Gwiazda';

  @override
  String get epicyclesSquare => 'Kwadrat';

  @override
  String get epicyclesKoch => 'Płatek Kocha';

  @override
  String get epicyclesHilbert => 'Pętla Hilberta';

  @override
  String get epicyclesCustom => 'Własna ścieżka';

  @override
  String get epicyclesTerms => 'Składniki';

  @override
  String get epicyclesSpeed => 'Prędkość';

  @override
  String get epicyclesShowCircles => 'Pokaż okręgi';

  @override
  String get epicyclesShowTrace => 'Pokaż ślad';

  @override
  String get epicyclesWave => 'Okrąg i fala';

  @override
  String get epicyclesDrawing => 'Rysowanie okręgami';

  @override
  String get epicyclesDraw => 'Rysuj';

  @override
  String get epicyclesTime => 'Czas';

  @override
  String get epicyclesReadyToDraw =>
      'Narysuj jedną linię na wykresie. Gdy ją puścisz, ścieżka się zamknie.';

  @override
  String get epicyclesShortStroke =>
      'Narysuj dłuższą linię (co najmniej 8 punktów). Zachowano poprzednią ścieżkę.';

  @override
  String get epicyclesEmptyStroke =>
      'Przeciągnij po wykresie, aby narysować linię. Zachowano poprzednią ścieżkę.';

  @override
  String get epicyclesUnavailable =>
      'Nie udało się wczytać epicykli. Otwórz moduł ponownie, aby spróbować jeszcze raz.';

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
      other: '$count okręgu',
      many: '$count okręgów',
      few: '$count okręgi',
      one: '1 okrąg',
    );
    return 'Epicykle: $path, $_temp0, błąd wynosi $errorString% rozmiaru ścieżki.';
  }

  @override
  String get epicyclesWaveValue =>
      'Okrąg i fala: wysokość obracającego się punktu kreśli sinusoidę.';

  @override
  String get param4DSlice => 'Przekrój 4D';

  @override
  String get moduleTesseract => 'Tesserakt';

  @override
  String get tesseractView => 'Widok 4D';

  @override
  String get tesseractWireframe => 'Szkielet tesseraktu';

  @override
  String get tesseractHypersphere => 'Przekrój hipersfery';

  @override
  String get tesseractSlicePosition => 'Położenie przekroju (w)';

  @override
  String tesseractAngle(String plane) {
    return 'Obrót w płaszczyźnie $plane';
  }

  @override
  String get tesseractProjectionDistance => 'Odległość rzutowania (w)';

  @override
  String tesseractAxis(String axis) {
    return 'Oś $axis';
  }

  @override
  String tesseractRotationSummary(String angles) {
    return 'Obrót: $angles.';
  }

  @override
  String tesseractEmpty(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Przekrój dla w = $wString: pusty. Ustaw w między −1 a 1, aby zobaczyć przekrój.';
  }

  @override
  String tesseractPoint(double w) {
    final intl.NumberFormat wNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String wString = wNumberFormat.format(w);

    return 'Przekrój dla w = $wString: punkt.';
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

    return 'Przekrój dla w = $wString: kula o promieniu $radiusString.';
  }

  @override
  String get tesseractLoading => 'Wczytywanie geometrii 4D…';

  @override
  String get tesseractUnavailable =>
      'Nie udało się wczytać geometrii 4D. Uruchom aplikację ponownie lub odśwież stronę, aby spróbować jeszcze raz.';

  @override
  String get coastlineMeasure => 'Pomiar';

  @override
  String get coastlineTitle => 'Linijka do pomiaru wybrzeża';

  @override
  String get coastlineShape => 'Kształt odniesienia';

  @override
  String get coastlineSnowflake => 'Płatek Kocha';

  @override
  String get coastlineOpenCurve => 'Otwarta krzywa Kocha';

  @override
  String get coastlineReference =>
      'Kroki cyrkla na krzywej odniesienia. Jednostką długości jest jeden bok podstawy.';

  @override
  String get coastlineRuler => 'Długość linijki';

  @override
  String coastlineRulerValue(String ruler) {
    return 'Długość linijki: $ruler';
  }

  @override
  String get coastlineLength => 'Zmierzona długość';

  @override
  String coastlineLengthValue(String length) {
    return 'Zmierzona długość: $length';
  }

  @override
  String coastlineEstimate(String estimate, String known) {
    return 'Oszacowany wymiar: $estimate. Znany wymiar: $known.';
  }

  @override
  String coastlineRange(int depth, String small, String large) {
    return 'Głębokość $depth · Zakres długości linijki: od $small do $large';
  }

  @override
  String get coastlineChart =>
      'Dopasowanie w skali log-log · Wymiar = 1 − nachylenie';

  @override
  String get coastlineLogRuler => 'ln(długość linijki)';

  @override
  String get coastlineLogLength => 'ln(zmierzona długość)';

  @override
  String coastlineTableRow(String ruler, String length) {
    return 'Długość linijki: $ruler; zmierzona długość: $length.';
  }

  @override
  String get coastlineLoading => 'Pomiar krzywej odniesienia…';

  @override
  String get coastlineUnavailable =>
      'Nie udało się wczytać pomiaru. Zamknij i ponownie otwórz „Pomiar”. Jeśli problem nie ustąpi, uruchom aplikację ponownie.';

  @override
  String get startupLoading => 'Wczytywanie…';

  @override
  String get startupFailed => 'Nie udało się uruchomić aplikacji';

  @override
  String get startupRecovery =>
      'Aplikacja nie wczytała się do końca. Spróbuj ponownie lub uruchom ją z opcją SAFE_MODE=1, aby przeprowadzić diagnostykę.';

  @override
  String get safeModeBanner =>
      'TRYB AWARYJNY: Wyłączono renderowanie za pomocą shaderów, aby ustalić przyczynę awarii urządzenia.';

  @override
  String get catalogListPreviewApproximate => 'Przybliżenie';

  @override
  String get gaussianQuaternionSlice => 'Przekrój kwaternionowy';

  @override
  String gaussianStepValue(int limit) {
    return 'Maksymalny kwadrat długości kroku: $limit';
  }

  @override
  String numberWallSeedValue(int seed) {
    return 'Ziarno losowania: $seed';
  }

  @override
  String epicyclesTimeValue(int percent) {
    return 'Czas: $percent%';
  }

  @override
  String viewerColorSchemeNumber(int index) {
    return 'Schemat kolorów $index';
  }

  @override
  String looperCrossfadeLabel(String percent) {
    return 'Przenikanie na styku · $percent';
  }

  @override
  String exportPresetLabel(String name, String details) {
    return 'Zestaw eksportu „$name”, $details';
  }

  @override
  String exportPresetSelected(String name, String details) {
    return 'Zestaw eksportu „$name”, $details, wybrany';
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
      'Interfejs eksportu filmu jest wstępny. Dotknij „Eksport”, aby użyć ustawień domyślnych.';

  @override
  String shareFractalCaption(String name) {
    return '$name we Fractal Forge.';
  }

  @override
  String get shareDiagnosticLog =>
      'Dziennik diagnostyczny Flutter Fractal Forge';

  @override
  String get failureRetry => 'Spróbuj ponownie.';

  @override
  String get failureStorage =>
      'Sprawdź ilość wolnego miejsca i uprawnienia do zapisu, a następnie spróbuj ponownie.';

  @override
  String get failureDirectory =>
      'Nie udało się otworzyć folderu docelowego. Sprawdź dostęp i spróbuj ponownie.';

  @override
  String get failureUnsupported =>
      'Ta operacja jest niedostępna na tej platformie.';

  @override
  String get failureSize =>
      'Wybierz mniejszy rozmiar obrazu i spróbuj ponownie.';

  @override
  String get failureBusy =>
      'Poczekaj na zakończenie bieżącego eksportu i spróbuj ponownie.';

  @override
  String get batchRestoreFailed =>
      'Nie udało się przywrócić pierwotnego widoku. Otwórz fraktal ponownie.';

  @override
  String batchExportItem(int index, int total, String name) {
    return 'Eksportowanie $index/$total: $name';
  }

  @override
  String get batchBuildingSheet => 'Tworzenie arkusza miniatur…';

  @override
  String batchCancelledAfter(int count, int total) {
    return 'Anulowano po $count/$total';
  }

  @override
  String batchExportLocation(String path) {
    return 'Zapisano w: $path';
  }

  @override
  String batchSheetLocation(String path) {
    return 'Arkusz miniatur: $path';
  }

  @override
  String batchGalleryStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String wallpaperFailedWithCopy(String error) {
    return 'Nie udało się ustawić tapety: $error Kopię zapisano tylko w folderze aplikacji.';
  }

  @override
  String wallpaperCopyStatus(String status, String warning) {
    return '$status. $warning';
  }

  @override
  String frmSyntaxError(int position) {
    return 'Błąd składni FRM na pozycji $position. Sprawdź przykład poniżej.';
  }

  @override
  String frmUnknownVariable(String name) {
    return 'Nieznana zmienna: $name';
  }

  @override
  String get frmEvaluationFailed =>
      'Nie udało się obliczyć wartości wzoru. Sprawdź zmienne i działania.';

  @override
  String get cpuFallbackTitle => 'Stabilny silnik renderowania jest aktywny';

  @override
  String get trajectoryRenderFailed =>
      'Nie udało się narysować trajektorii. Przywróć widok lub wypróbuj inny fraktal.';

  @override
  String cpuCheckPassed(String ratio) {
    return 'Test CPU: wynik pozytywny, udział=$ratio';
  }

  @override
  String cpuCheckWarning(String ratio) {
    return 'Test CPU: ostrzeżenie, udział=$ratio';
  }

  @override
  String get cpuRenderFailed =>
      'Renderowanie na CPU nie powiodło się. Wypróbuj inny fraktal.';

  @override
  String get cpuHighResolution => 'Wysoka rozdz. ✦';

  @override
  String get rendererHighPrecision => 'Wysoka precyzja (CPU)';

  @override
  String get rendererFiniteTrajectory => 'Skończona trajektoria RK4';

  @override
  String get rendererPrecisionPending => 'Oczekiwanie na wyższą precyzję';

  @override
  String get rendererDeepPreview => 'Podgląd GPU w dużym powiększeniu';

  @override
  String get rendererCpuPrecision => 'Precyzja CPU';

  @override
  String get fourierSpatialView => 'Widok przestrzenny';

  @override
  String get fourierMagnitude => 'Moduł transformaty Fouriera';

  @override
  String fourierAxis(String orientation, int degrees) {
    String _temp0 = intl.Intl.pluralLogic(
      degrees,
      locale: localeName,
      other: '$degrees stopnia',
      many: '$degrees stopni',
      few: '$degrees stopnie',
      one: '1 stopień',
    );
    return 'Dominująca oś energii widma Fouriera: $orientation, kąt $_temp0';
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
    return 'Widmo Fouriera. Moc niskich częstotliwości: $low procent, średnich: $mid procent, wysokich: $high procent. $axis. Entropia widmowa: $entropy, płaskość widma: $flatness, anizotropia: $anisotropy, strumień widmowy: $flux. Skończona analiza numeryczna pola bazowego w bieżącym widoku.';
  }

  @override
  String fourierRetainedSummary(String summary) {
    return 'Widmo bieżącej klatki jest niedostępne. Wyświetlono ostatni dostępny wynik. $summary';
  }

  @override
  String uncertaintyDepthValue(int depth) {
    return 'Głębokość rekurencji: $depth';
  }

  @override
  String uncertaintyGridValue(int side) {
    return 'Siatka o podstawie 3: $side × $side';
  }

  @override
  String uncertaintyMaskValue(String name, int occupied, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      occupied,
      locale: localeName,
      other: '$occupied zajętej komórki',
      many: '$occupied zajętych komórek',
      few: '$occupied zajęte komórki',
      one: '1 zajęta komórka',
    );
    String _temp1 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'łącznie $total komórki',
      many: 'łącznie $total komórek',
      few: 'łącznie $total komórki',
      one: 'łącznie 1 komórka',
    );
    return '$name, $_temp0, $_temp1';
  }

  @override
  String uncertaintyNormValue(String value) {
    return 'Szacowana norma ograniczonej transformaty Fouriera: $value';
  }

  @override
  String uncertaintyEnergyValue(String value) {
    return 'Szacowana maksymalna zachowana energia: $value%';
  }

  @override
  String uncertaintyLeakageValue(String value) {
    return 'Szacowany minimalny wyciek: $value%';
  }

  @override
  String uncertaintyBoundValue(String value) {
    return 'Ograniczenie Hilberta–Schmidta: $value';
  }

  @override
  String uncertaintyResidualValue(String value, int iterations, String status) {
    String _temp0 = intl.Intl.pluralLogic(
      iterations,
      locale: localeName,
      other: '$iterations iteracji',
      many: '$iterations iteracjach',
      few: '$iterations iteracjach',
      one: '1 iteracji',
    );
    return 'Residuum zbieżności: $value, po $_temp0 ($status)';
  }

  @override
  String get shaderErrorTitle => 'Błąd shadera';

  @override
  String shaderAttempt(int attempt, int total) {
    return 'Próba $attempt/$total';
  }

  @override
  String get shaderCompilationFailed =>
      'Kompilacja shadera nie powiodła się. Urządzenie może nie obsługiwać tego fraktala.';

  @override
  String get shaderMissing =>
      'Nie znaleziono pliku shadera. Zainstaluj aplikację ponownie.';

  @override
  String get shaderMemory =>
      'Za mało pamięci GPU. Spróbuj zamknąć inne aplikacje.';

  @override
  String get shaderUnsupported =>
      'GPU nie spełnia wymagań shadera tego fraktala.';

  @override
  String get shaderCompilationTip =>
      'Twój GPU może nie obsługiwać shadera tego fraktala. Wypróbuj prostszy typ fraktala.';

  @override
  String get shaderMissingTip =>
      'Wygląda na to, że brakuje pliku shadera. Ponowna instalacja aplikacji może rozwiązać problem.';

  @override
  String get shaderMemoryTip =>
      'Zamknij inne aplikacje, aby zwolnić pamięć GPU, i spróbuj ponownie.';

  @override
  String get shaderUnsupportedTip =>
      'GPU urządzenia może nie obsługiwać funkcji wymaganych przez ten fraktal.';

  @override
  String get shaderRestartTip =>
      'Jeśli problem nie ustąpi, spróbuj ponownie uruchomić aplikację lub urządzenie.';

  @override
  String get errorShowDetails => 'Pokaż szczegóły';

  @override
  String get errorHideDetails => 'Ukryj szczegóły';

  @override
  String get errorStackTrace => 'Stos wywołań';

  @override
  String errorTruncatedTrace(String trace, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiersza',
      many: '$count wierszy',
      few: '$count wiersze',
      one: '1 wiersz',
    );
    return '$trace\n… i jeszcze $_temp0';
  }

  @override
  String get errorShaderRecovery =>
      'Nie udało się skompilować lub wczytać shadera. Wypróbuj inny fraktal lub uruchom aplikację ponownie.';

  @override
  String get errorNetworkTitle => 'Błąd połączenia';

  @override
  String get errorNetworkRecovery =>
      'Nie można nawiązać połączenia. Sprawdź połączenie z internetem.';

  @override
  String get errorCriticalTitle => 'Coś poszło nie tak';

  @override
  String get errorCriticalRecovery =>
      'Wystąpił nieoczekiwany błąd. Uruchom aplikację ponownie.';

  @override
  String get errorGenericTitle => 'Wystąpił błąd';

  @override
  String get errorGenericRecovery => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get errorShaderPermanent => 'Nie udało się wczytać shadera';

  @override
  String get errorShaderIncompatible =>
      'Urządzenie nie obsługuje tego fraktala. Wypróbuj inny fraktal.';

  @override
  String errorShaderAttempt(int attempt, int total) {
    return 'Nie udało się skompilować shadera. Próba $attempt z $total.';
  }

  @override
  String get errorSwitchFractal => 'Zmień fraktal';

  @override
  String get shaderLabTitle => 'Laboratorium shaderów';

  @override
  String get shaderLabFailed => 'Błąd wczytywania FragmentProgram';

  @override
  String get shaderLabLoading => 'FragmentProgram: wczytywanie…';

  @override
  String get shaderLabLoaded => 'FragmentProgram: wczytano';

  @override
  String get shaderLabRun => 'Uruchom test';

  @override
  String get shaderLabRunning => 'W toku…';

  @override
  String get shaderLabSolid => '1) Jednolity kolor (Container)';

  @override
  String get shaderLabGradient => '2) Wbudowany LinearGradient';

  @override
  String shaderLabRatio(String title, String ratio) {
    return '$title  (udział ciemnych pikseli: $ratio)';
  }

  @override
  String get shaderLabLoadingShader => 'Wczytywanie shadera…';

  @override
  String viewerFourierHint(String action) {
    return 'Zobacz bieżący fraktal w dziedzinie przestrzeni i częstotliwości. $action';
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
    return 'Eksportowany obraz jest za duży: $width×$height przekracza limit $limit pikseli. Wybierz mniejszy rozmiar.';
  }

  @override
  String get performanceTitle => 'WYDAJNOŚĆ';

  @override
  String get performanceShort => 'WYD.';

  @override
  String get performanceUnavailable => 'Niedostępne';

  @override
  String get performanceBuild => 'BUDOWA';

  @override
  String get performanceRaster => 'RASTERYZACJA';

  @override
  String get performanceTotal => 'ŁĄCZNIE';

  @override
  String get performanceLong => 'DŁUGIE';

  @override
  String get performanceMemory => 'PAMIĘĆ';

  @override
  String get performanceExcellent => 'DOSKONAŁA';

  @override
  String get performanceGood => 'DOBRA';

  @override
  String get performanceFair => 'PRZECIĘTNA';

  @override
  String get performancePoor => 'SŁABA';

  @override
  String performanceShaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wykryto $count kompilacji shadera',
      many: 'Wykryto $count kompilacji shaderów',
      few: 'Wykryto $count kompilacje shaderów',
      one: 'Wykryto 1 kompilację shadera',
    );
    return '$_temp0';
  }
}
