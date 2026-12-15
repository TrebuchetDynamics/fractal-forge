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
  String get paramJuliaCReal => 'Julia C (real)';

  @override
  String get paramJuliaCImag => 'Julia C (imag.)';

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
    return 'Punto de cámara $label aleatorizado. Previsualización detenida.';
  }

  @override
  String looperPointUnchanged(Object label) {
    return 'Punto de cámara $label sin cambios: no disponible, no válido o en sus límites.';
  }

  @override
  String get looperAddRandomPoint => 'Añadir punto aleatorio';

  @override
  String get looperRandomUnavailableTrajectory =>
      'Los puntos de cámara aleatorios no están disponibles con ajustes de trayectoria activos.';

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
  String get homeFractalCountBadge => '1106 fractales';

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
  String get palettePickerSubtitle => 'Elige una paleta para este render.';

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
      'Exploración acelerada por GPU de 1106 fractales de producción, con zoom profundo y renderizado en tiempo real.';

  @override
  String get settingsSourceCode => 'Código fuente';

  @override
  String get settingsSourceCodeSubtitle => 'Ver Fractal Forge en GitHub ↗';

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
  String get reportDialogTitle => 'Informar de un problema de renderizado';

  @override
  String get reportDialogSymptoms => 'Elige todos los síntomas que veas';

  @override
  String get reportDialogSymptomsHint =>
      'Se guardan la vista actual, los parámetros y las etiquetas.';

  @override
  String get reportDialogNotes => 'Notas';

  @override
  String get reportDialogNotesHint => 'Detalles opcionales para la corrección';

  @override
  String get reportDialogCopyHint =>
      'Selecciona etiquetas y añade notas; después copia el informe para un agente de programación con IA. No se envía nada automáticamente.';

  @override
  String get reportDialogPreview => 'Vista previa del informe';

  @override
  String get reportDialogCopiedText => 'Informe copiado';

  @override
  String get reportDialogAiInstructions =>
      'Investiga y corrige o mejora este fractal en Flutter Fractal Forge según las etiquetas y notas seleccionadas. Usa el enlace de reproducción y los parámetros y la vista capturados para reproducirlo. El estado del renderizador describe el motor seleccionado, no una medición de rendimiento. Identifica la causa, realiza un cambio acotado y verifícalo con pruebas y comprobaciones de renderizado pertinentes.';

  @override
  String get reportDialogSave => 'Guardar informe';

  @override
  String get reportDialogCopyJsonTitle => 'Copiar el JSON del informe';

  @override
  String get reportDialogCopiedJson => 'Se copió el JSON del informe';

  @override
  String get reportTagLowPerformance => 'Rendimiento bajo';

  @override
  String get reportTagWeakDeepZoom => 'Zoom profundo deficiente';

  @override
  String get reportTagLowDetail => 'Poco detalle';

  @override
  String get reportTagNoImage => 'Sin imagen';

  @override
  String get reportTagBadInitialView => 'Vista inicial incorrecta';

  @override
  String get reportTagBadDefaultParams =>
      'Parámetros predeterminados incorrectos';

  @override
  String get reportTagNeedsMoreControlParams => 'Faltan parámetros de control';

  @override
  String get reportTagRandomizeBreaks => 'La aleatorización falla';

  @override
  String get reportTagRemoveCandidate => 'Candidato a eliminar';

  @override
  String get reportTagBadThumbnail => 'Miniatura incorrecta';

  @override
  String get reportTagWrongFractal => 'Fractal incorrecto';

  @override
  String get reportTagMissingShader => 'Falta el sombreador';

  @override
  String get reportTagOther => 'Otro';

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
