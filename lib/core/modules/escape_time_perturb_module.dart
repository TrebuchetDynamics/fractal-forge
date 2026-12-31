import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ChangeNotifier, Listenable;
import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/modules/common_params.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_fractals/core/services/rendering/deep_reference_orbit.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/param_reader.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_shader_adapter.dart';
import 'package:flutter_fractals/core/services/rendering/perturb_orbit_texture.dart';

/// Formula IDs matching `uFormula` in escape_time_perturb_gpu.frag
const _kFormulaMandelbrot = 0;
const _kFormulaBurningShip = 2;
const _kFormulaBuffalo = 3;
const _kFormulaTricorn = 4;
const _kFormulaCeltic = 5;
const _kFormulaMultibrot3 = 6;
const _kFormulaMultibrot4 = 7;
const _kFormulaMultibrot5 = 8;
const _kFormulaPhoenix = 9; // p = uExtra0
const _kFormulaMandelbrotProcedural = 10;
const _kFormulaMultibrot = 11; // degree = uExtra0

/// GPU and reference iteration limit (matches MAX_ITERS in the shader).
const kPerturbationMaxIterations = 10000;
const kMandelbrotPerturbationLowerZoom = 1e10;

/// Opening powers in the signed-power builder (6–12) and locked shared
/// catalog (13–20). Never infer eligibility from a module name or shader.
const multibrotOpeningDegrees = {
  'multibrot6': 6,
  'multibrot7': 7,
  'multibrot8': 8,
  'multibrot9': 9,
  'multibrot10': 10,
  'multibrot11': 11,
  'multibrot12': 12,
  'f0088_multibrot_z_13': 13,
  'f0089_multibrot_z_14': 14,
  'f0090_multibrot_z_15': 15,
  'f0091_multibrot_z_16': 16,
  'f0092_multibrot_z_17': 17,
  'f0093_multibrot_z_18': 18,
  'f0094_multibrot_z_19': 19,
  'f0095_multibrot_z_20': 20,
};

/// The actual integer recurrence, or null for an unsupported ID or power.
int? multibrotDegree(String id, Object? power) {
  final opening = multibrotOpeningDegrees[id];
  if (opening == null || opening >= 13 || power == null) return opening;
  if (power is! num ||
      !power.isFinite ||
      power < 6 ||
      power > 20 ||
      power != power.truncate())
    return null;
  return power.toInt();
}

/// Supported fractal IDs for generic escape-time perturbation.
final kPerturbableEscapeTimeIds = Set<String>.unmodifiable({
  'mandelbrot',
  'burning_ship',
  'buffalo',
  'tricorn',
  'celtic',
  'phoenix',
  'multibrot3',
  'multibrot4',
  'multibrot5',
  ...multibrotOpeningDegrees.keys,
});

/// Deep-zoom perturbation spec for a Julia-variant catalog ID.
///
/// [baseId] selects the delta formula family (see [formulaForId]).
/// [cReal]/[cImag] are the fixed Julia constant; when null the wrapper reads
/// the module's 'juliaCReal'/'juliaCImag' params instead (f-series presets
/// and core julia expose them).
class JuliaVariantSpec {
  final String baseId;
  final double? cReal;
  final double? cImag;
  final bool binary64Opening;
  const JuliaVariantSpec(this.baseId, [this.cReal, this.cImag])
    : binary64Opening = false;

  /// Preserve the binary64 seed and procedural palette of julia_gpu.frag.
  const JuliaVariantSpec.binary64Opening()
    : baseId = 'mandelbrot',
      cReal = null,
      cImag = null,
      binary64Opening = true;
}

/// Catalog IDs routed to GPU perturbation in julia mode. Constants are the
/// cSeed values hardcoded in each variant's standalone shader (locked for
/// burning_ship_julia by burning_ship_julia_visual_contract_test).
const Map<String, JuliaVariantSpec> kJuliaVariantSpecs = {
  'julia': JuliaVariantSpec('mandelbrot'),
  'celtic_julia': JuliaVariantSpec('celtic', -0.70176, -0.3842),
  'buffalo_julia': JuliaVariantSpec('buffalo', -0.45, 0.1428),
  'burning_ship_julia': JuliaVariantSpec('burning_ship', -0.52, -0.42),
  'tricorn_julia': JuliaVariantSpec('tricorn', -0.12, 0.74),
  // Preset-c z^2 julias (c comes from juliaCReal/juliaCImag params).
  'f0143_dendrite_julia': JuliaVariantSpec('mandelbrot'),
  'f0144_airplane_julia': JuliaVariantSpec('mandelbrot'),
  'f0145_seahorse_valley_julia': JuliaVariantSpec('mandelbrot'),
  'f0146_basilica_julia': JuliaVariantSpec('mandelbrot'),
  'f0147_san_marco_julia': JuliaVariantSpec('mandelbrot'),
  'f0148_kaleidoscope_julia': JuliaVariantSpec('mandelbrot'),
  'f0149_cactus_julia': JuliaVariantSpec('mandelbrot'),
  'f0150_fatou_dust_julia': JuliaVariantSpec('mandelbrot'),
  'f0151_siegel_disk_julia': JuliaVariantSpec('mandelbrot'),
  'f0152_galaxy_julia': JuliaVariantSpec('mandelbrot'),
  'f0153_dragon_julia': JuliaVariantSpec('mandelbrot'),
  'f0154_period_3_julia': JuliaVariantSpec('mandelbrot'),
  'f0155_period_4_julia': JuliaVariantSpec('mandelbrot'),
  'f0156_period_5_julia': JuliaVariantSpec('mandelbrot'),
  'f0157_period_6_julia': JuliaVariantSpec('mandelbrot'),
  'f0158_period_7_julia': JuliaVariantSpec('mandelbrot'),
  'f0161_swirl_julia': JuliaVariantSpec('mandelbrot'),
  'f0162_lightning_julia': JuliaVariantSpec('mandelbrot'),
  'f0163_filigree_julia': JuliaVariantSpec('mandelbrot'),
  'f0164_spiral_julia': JuliaVariantSpec('mandelbrot'),
  'f0166_chebyshev_julia': JuliaVariantSpec('mandelbrot'),
  'f0167_cauliflower_bulb_julia': JuliaVariantSpec('mandelbrot'),
  'f0173_mini_brot_julia': JuliaVariantSpec('mandelbrot'),
  'f0174_elephant_valley_julia': JuliaVariantSpec('mandelbrot'),
  'f0175_near_elephant_julia': JuliaVariantSpec('mandelbrot'),
  'f0176_dendritic_tree_julia': JuliaVariantSpec('mandelbrot'),
  'f0177_mink_julia': JuliaVariantSpec.binary64Opening(),
  'f0178_star_julia': JuliaVariantSpec.binary64Opening(),
  'f0180_jumping_jack_julia': JuliaVariantSpec.binary64Opening(),
  'f0181_twin_spiral_julia': JuliaVariantSpec.binary64Opening(),
  'f0182_hyperbolic_julia': JuliaVariantSpec.binary64Opening(),
  'f0184_centrally_symmetric_julia': JuliaVariantSpec.binary64Opening(),
  'f0185_thistle_julia': JuliaVariantSpec.binary64Opening(),
  'f0186_zig_zag_julia': JuliaVariantSpec.binary64Opening(),
  'f0187_spider_julia': JuliaVariantSpec.binary64Opening(),
  'f0188_flower_julia': JuliaVariantSpec.binary64Opening(),
  'f0189_medusa_julia': JuliaVariantSpec.binary64Opening(),
  'f0190_broccoli_julia': JuliaVariantSpec.binary64Opening(),
  'f0191_spring_julia': JuliaVariantSpec.binary64Opening(),
  'f0192_maze_julia': JuliaVariantSpec.binary64Opening(),
  'f0193_gossamer_julia': JuliaVariantSpec.binary64Opening(),
  'f0194_sparse_dust_julia': JuliaVariantSpec.binary64Opening(),
  'f0195_period_8_julia': JuliaVariantSpec.binary64Opening(),
  'f0196_period_9_julia': JuliaVariantSpec.binary64Opening(),
  'f0197_near_boundary_julia': JuliaVariantSpec.binary64Opening(),
  'f0198_grainy_julia': JuliaVariantSpec.binary64Opening(),
  'f0199_flying_bird_julia': JuliaVariantSpec.binary64Opening(),
  'f0200_infinity_julia': JuliaVariantSpec.binary64Opening(),
  'f0201_northern_light_julia': JuliaVariantSpec.binary64Opening(),
  'f0202_lacework_julia': JuliaVariantSpec.binary64Opening(),
  'yinfinite_julia': JuliaVariantSpec.binary64Opening(),
};

/// Maps a fractal module ID to its perturbation formula integer.
int formulaForId(String id) {
  if (multibrotOpeningDegrees.containsKey(id)) return _kFormulaMultibrot;
  switch (id) {
    case 'mandelbrot':
      return _kFormulaMandelbrot;
    case 'burning_ship':
      return _kFormulaBurningShip;
    case 'buffalo':
      return _kFormulaBuffalo;
    case 'tricorn':
      return _kFormulaTricorn;
    case 'celtic':
      return _kFormulaCeltic;
    case 'multibrot3':
      return _kFormulaMultibrot3;
    case 'multibrot4':
      return _kFormulaMultibrot4;
    case 'multibrot5':
      return _kFormulaMultibrot5;
    case 'phoenix':
      return _kFormulaPhoenix;
    default:
      throw ArgumentError.value(id, 'id', 'Unsupported perturbation formula');
  }
}

/// Wraps any supported escape-time module with the perturbation-theory GPU
/// shader. Registered frames support scaled deltas through 1e60;
/// navigation limits are owned by the precision policy.
///
/// [standardModule] must have an id present in [kPerturbableEscapeTimeIds].
EscapeTimePerturbModule buildEscapeTimePerturbModule(
  FractalModule standardModule,
) {
  final variant = kJuliaVariantSpecs[standardModule.id];
  final id = variant?.baseId ?? standardModule.id;
  if (!kPerturbableEscapeTimeIds.contains(id)) {
    throw ArgumentError.value(id, 'id', 'Unsupported perturbation formula');
  }
  final orbits = _PerturbOrbits(
    standardModule.id,
    variant,
    standardModule.defaultPreset.params,
  );
  final parameters = standardModule.parameters;
  if (standardModule.id == 'mandelbrot' ||
      multibrotOpeningDegrees.containsKey(id)) {
    return EscapeTimePerturbModule._(standardModule, orbits, parameters);
  }
  return EscapeTimePerturbModule._(standardModule, orbits, [
    ...parameters,
    if (!parameters.any((p) => p.id == 'colorCount'))
      CommonFractalParams.colorCount(),
    if (!parameters.any((p) => p.id == 'colorCycleSpeed'))
      CommonFractalParams.colorCycleSpeed(),
  ]);
}

/// A perturbation module owns its reference independently of other viewers.
final class EscapeTimePerturbModule extends FractalModule {
  /// Shared program for the perturbation rung of the precision ladder.
  static const shaderPath =
      'shaders/escape_time_family/core/escape_time_perturb_gpu.frag';

  final _PerturbOrbits _orbits;

  EscapeTimePerturbModule._(
    FractalModule standard,
    this._orbits,
    List<FractalParameter> parameters,
  ) : super(
        id: standard.id,
        displayName: standard.displayName,
        dimension: standard.dimension,
        animationCapability: standard.animationCapability,
        shaderAsset: shaderPath,
        parameters: parameters,
        defaultPreset: standard.defaultPreset,
        builtInPresets: standard.builtInPresets,
        setUniforms: _orbits.bind,
      );

  Listenable get orbitUpdates => _orbits;

  bool hasExactOrbit(FractalRenderState state) =>
      _orbits.hasExact(_orbits.request(state));

  Future<void> exactOrbitReady(FractalRenderState state) =>
      _orbits.ready(_orbits.request(state));
}

typedef _OrbitParams = ({
  int iterations,
  double bailout,
  double p,
  int? degree,
  double? cr,
  double? ci,
});

typedef _OrbitRequest = ({DeepPoint center, double zoom, _OrbitParams params});

final class _OrbitReference {
  final _OrbitRequest request;
  final int mainLength;
  final int length;
  final ui.Image image;

  _OrbitReference(
    this.request,
    Float32List main,
    Float32List? critical, {
    Uint8List? scales,
  }) : mainLength = main.length ~/ 2,
       length = (main.length + (critical?.length ?? 0)) ~/ 2,
       image = rasterizeDeepOrbitBytes(
         encodeOrbitFloat32(
           critical == null
               ? main
               : (Float32List(main.length + critical.length)
                   ..setAll(0, main)
                   ..setAll(main.length, critical)),
           scales: scales,
         ),
         (main.length + (critical?.length ?? 0)) ~/ 2,
       );

  bool fits(_OrbitRequest desired) {
    if (request.params != desired.params ||
        request.center.bits < desired.center.bits)
      return false;
    final (x, y) = _offset(desired.center, request.center);
    // Scale before squaring: absolute offsets can be tiny at deep zoom.
    final dx = x * desired.zoom, dy = y * desired.zoom;
    return dx * dx + dy * dy <= 4;
  }
}

(double, double) _offset(DeepPoint center, DeepPoint reference) {
  final bits = math.max(center.bits, reference.bits);
  final a = center.withBits(bits), b = reference.withBits(bits);
  // Subtract on the integer grid, before rounding the small delta. Converting
  // the two absolute coordinates to doubles first loses sub-ulp navigation.
  return (
    roundDeepOrbitComponent(a.mx - b.mx, bits, binary32: false),
    roundDeepOrbitComponent(a.my - b.my, bits, binary32: false),
  );
}

final class _PerturbOrbits extends ChangeNotifier {
  final String moduleId;
  final JuliaVariantSpec? variant;
  String get id => variant?.baseId ?? moduleId;
  _OrbitReference? _reference;
  _OrbitReference? _provisional;
  Future<void>? _pending;
  _OrbitRequest? _failed;
  _OrbitRequest? _latest;

  final Map<String, Object> defaults;
  _PerturbOrbits(this.moduleId, this.variant, this.defaults);

  _OrbitRequest request(FractalRenderState state) {
    final variant = this.variant;
    final zoom = state.view.zoom;
    final opening = multibrotOpeningDegrees[id];
    final locked = opening != null && opening >= 13;
    final degree = multibrotDegree(id, state.params['power']);
    if (opening != null && degree == null) {
      throw ArgumentError.value(
        state.params['power'],
        'power',
        'Expected an integer from 6 to 20',
      );
    }
    // Start at the DF2 shader's actual 500-iteration limit, then grow with
    // magnification. Otherwise an orbit that escapes just after 500 steps
    // changes from interior to exterior at the shader switch alone.
    const df2Limit = 500;
    final maxIterations = id == 'mandelbrot' && variant == null
        ? (df2Limit * (zoom / kMandelbrotPerturbationLowerZoom))
              .clamp(df2Limit, kPerturbationMaxIterations)
              .floor()
        : kPerturbationMaxIterations;
    final center = state.view.effectiveCenter(DeepPoint.bitsForZoom(zoom));
    // Both standalone Ship planes reflect the centre and the pixel Y.
    final uprightShip = id == 'burning_ship';
    final phoenix = id == 'phoenix';
    double control(String key) =>
        readDouble(state.params, key, (defaults[key] as num).toDouble());
    return (
      center: uprightShip ? center.conjugate : center,
      zoom: zoom,
      params: (
        degree: degree,
        iterations: degree == null
            ? readDouble(
                state.params,
                'iterations',
                160,
              ).clamp(4, maxIterations).toInt()
            : readDouble(
                state.params,
                'iterations',
                locked ? 180 : readDouble(defaults, 'iterations', 200),
              ).clamp(locked ? 20 : 4, 320).toInt(),
        bailout: readDouble(state.params, 'bailout', 4.0),
        p: phoenix ? control('phoenixP') : 0,
        cr: phoenix
            ? control('phoenixCReal')
            : variant == null
            ? null
            : variant.cReal ?? control('juliaCReal'),
        ci: phoenix
            ? control('phoenixCImag')
            : variant == null
            ? null
            : variant.cImag ?? control('juliaCImag'),
      ),
    );
  }

  bool hasExact(_OrbitRequest desired) {
    final current = _reference;
    return current != null && current.fits(desired);
  }

  Future<void> ready(_OrbitRequest desired) async {
    _latest = desired;
    // Join one build at a time. A superseded capture must not wait for
    // subsequent pans or report a replacement request's validation error.
    while (!hasExact(desired)) {
      if (_latest != desired) {
        throw StateError(
          'Exact perturbation reference was superseded; retry capture',
        );
      }
      await _start(desired);
    }
  }

  Future<void> _start(_OrbitRequest desired) =>
      _pending ??= Future<void>.microtask(() => _compute(desired));

  Future<void> _compute(_OrbitRequest desired) async {
    try {
      final (:center, :params, zoom: _) = desired;
      final formula = switch (id) {
        'burning_ship' => DeepOrbitFormula.burningShip,
        'buffalo' => DeepOrbitFormula.buffalo,
        'tricorn' => DeepOrbitFormula.tricorn,
        'celtic' => DeepOrbitFormula.celtic,
        'multibrot3' => DeepOrbitFormula.multibrot3,
        'multibrot4' => DeepOrbitFormula.multibrot4,
        'multibrot5' => DeepOrbitFormula.multibrot5,
        'phoenix' => DeepOrbitFormula.phoenix,
        'mandelbrot' => DeepOrbitFormula.mandelbrot,
        _ when params.degree != null => DeepOrbitFormula.multibrot,
        _ => throw ArgumentError.value(id, 'id'),
      };
      final julia = params.cr != null; // Phoenix also starts at the pixel.
      // The new openings store binary64 c. Parsing its shortest decimal as
      // exact moves the boundary by many pixels. Keep legacy decimal grids.
      final c = !julia
          ? center
          : variant?.binary64Opening == true
          ? DeepPoint.fromDouble(params.cr!, params.ci!, center.bits)
          : DeepPoint.parse('${params.cr}', '${params.ci}', bits: center.bits);
      Future<DeepReferenceOrbit> sample(DeepPoint? start) =>
          computeDeepReferenceOrbit(
            c: c,
            z0: start,
            maxIterations: params.iterations,
            formula: formula,
            bailout: params.bailout,
            phoenixP: params.p,
            degree: params.degree,
          );
      final samples = await Future.wait([
        sample(julia ? center : null),
        if (julia) sample(null),
      ]);
      // Never publish an obsolete orbit (including its critical segment).
      if (_latest != desired) return;
      final main = samples.first;
      final critical = julia ? samples.last : null;
      Uint8List? scales = main.scales;
      if (critical != null && (scales != null || critical.scales != null)) {
        final offset = main.gpuZs.length ~/ 2;
        scales = Uint8List(offset + critical.gpuZs.length ~/ 2);
        if (main.scales != null) scales.setRange(0, offset, main.scales!);
        if (critical.scales != null) {
          scales.setRange(offset, scales.length, critical.scales!);
        }
      }
      final next = _OrbitReference(
        desired,
        main.gpuZs,
        critical?.gpuZs,
        scales: scales,
      );
      _reference?.image.dispose();
      _reference = next;
      _provisional?.image.dispose();
      _provisional = null;
      _failed = null;
      notifyListeners();
    } catch (error) {
      if (_latest == desired) {
        _failed = desired;
        rethrow;
      }
    } finally {
      _pending = null;
      final latest = _latest!;
      if (latest != desired && !hasExact(latest)) _startPreviewUpdate(latest);
    }
  }

  void _startPreviewUpdate(_OrbitRequest desired) {
    unawaited(
      _start(desired).catchError((Object error) {
        AppLogger.instance.error(
          'renderer',
          'Exact perturbation orbit failed',
          data: {'error': error.toString(), 'module': id},
        );
      }),
    );
  }

  void bind(
    ui.FragmentShader shader,
    FractalRenderState state,
    ui.Size size,
    double time,
  ) {
    final desired = request(state);
    _latest = desired;
    final params = desired.params;
    if (!hasExact(desired) && _pending == null && _failed != desired) {
      _startPreviewUpdate(desired);
    }
    var current = _reference;
    // A far-away old reference could overflow even a viewport-unit offset.
    if (current == null || !current.fits(desired)) current = _provisional;
    if (current == null || !current.fits(desired)) {
      // A different recurrence/iteration budget needs a preview, but that
      // must not evict the exact reference while its replacement is pending.
      final (x, y) = desired.center.toDouble();
      final cr = params.cr, ci = params.ci;
      current = _OrbitReference(
        desired,
        _provisionalOrbit(
          id,
          cr == null ? 0 : x,
          ci == null ? 0 : y,
          cr ?? x,
          ci ?? y,
          params,
        ),
        cr == null ? null : _provisionalOrbit(id, 0, 0, cr, ci!, params),
      );
      _provisional?.image.dispose();
      _provisional = current;
    }
    final (dx, dy) = _offset(desired.center, current.request.center);
    final procedural = id == 'mandelbrot' && variant == null;
    final binary64Opening = variant?.binary64Opening == true;
    final colorScheme = readDouble(
      state.params,
      'colorScheme',
      binary64Opening ? readDouble(defaults, 'colorScheme', 0) : 0,
    );
    final paletteTex = PaletteShaderAdapter.instance.samplerPaletteTexture(
      colorScheme,
      colorCount: readDouble(state.params, 'colorCount', 64).round(),
    );
    shader.setFloat(0, time);
    shader.setFloat(1, size.width);
    shader.setFloat(2, size.height);
    final (x, y) = desired.center.toDouble();
    shader.setFloat(3, x);
    shader.setFloat(4, y);
    // Split 1/zoom on the host; neither zoom nor its reciprocal has to fit
    // in a shader float. bitsForZoom computes the exact ceil(log2(zoom)).
    final exponent = 64 - DeepPoint.bitsForZoom(desired.zoom);
    final mantissa = math.pow(2.0, -exponent) / desired.zoom;
    shader.setFloat(5, mantissa);
    shader.setFloat(6, params.iterations.toDouble());
    shader.setFloat(7, params.bailout);
    shader.setFloat(8, state.transparentBackground ? 1.0 : 0.0);
    shader.setFloat(
      9,
      (procedural ? _kFormulaMandelbrotProcedural : formulaForId(id))
          .toDouble(),
    );
    shader.setFloat(10, params.degree?.toDouble() ?? params.p); // uExtra0
    shader.setFloat(
      11,
      readDouble(state.params, 'colorCycleSpeed', 0),
    ); // uExtra1
    // uExtra2: distinguish core Julia from other fixed-c modules sharing
    // the same quadratic recurrence. This does not change the seed grid.
    shader.setFloat(12, switch (moduleId) {
      'julia' => 3,
      _ when binary64Opening => 2,
      _ when params.cr != null => 1,
      _ => 0,
    });
    shader.setFloat(13, current.length.toDouble()); // uOrbitLength
    shader.setFloat(
      14,
      params.cr != null ? current.mainLength.toDouble() : 0,
    ); // uCritOffset
    shader.setFloat(15, dx * desired.zoom); // uRefDelta.x
    shader.setFloat(16, dy * desired.zoom); // uRefDelta.y
    final (centerX, centerY) = procedural
        ? desired.center.toDouble()
        : (0.0, 0.0);
    shader.setFloat(17, colorScheme); // uColorScheme
    shader.setFloat(18, centerX); // uAbsoluteCenter.x
    shader.setFloat(19, centerY); // uAbsoluteCenter.y
    shader.setFloat(20, exponent.toDouble()); // uInvZoomExponent
    shader.setImageSampler(0, paletteTex);
    shader.setImageSampler(1, current.image);
  }
}

// Synchronous f64 preview only, using the same recurrence as the old cache.
Float32List _provisionalOrbit(
  String id,
  double x,
  double y,
  double cx,
  double cy,
  _OrbitParams params,
) {
  final samples = <double>[];
  var prevX = 0.0, prevY = 0.0;
  for (var i = 0; i <= params.iterations; i++) {
    samples.addAll([x, y]);
    if (id == 'buffalo' || id == 'celtic')
      samples.addAll([x * x - y * y, 2 * x * y]);
    if (x * x + y * y > 4 * params.bailout * params.bailout) break;
    final next = _iterateEscapeTime(
      moduleId: id,
      zr: x,
      zi: y,
      prevZr: prevX,
      prevZi: prevY,
      cx: cx,
      cy: cy,
      phoenixP: params.p,
      degree: params.degree,
    );
    (prevX, prevY) = (x, y);
    (x, y) = next;
  }
  return Float32List.fromList(samples);
}

/// Encode a double value in [-4, 4) into three uint8 channels (RGB).
void _encodeToRgb(double value, Uint8List out, int offset) {
  final (high, mid, low) = packPerturbOrbitComponent(value);
  out[offset + 0] = high;
  out[offset + 1] = mid;
  out[offset + 2] = low;
  out[offset + 3] = 255;
}

/// Result of a reference-orbit computation.
///
/// [computedIterations] is how many orbit entries were produced by actual
/// formula iteration; when [detectedPeriod] > 0 the remaining entries were
/// filled by repeating the detected cycle instead of iterating.
typedef PerturbOrbitResult = ({
  Uint8List bytes,
  int computedIterations,
  int detectedPeriod,
});

/// Two orbit points closer than this are treated as the same cycle point.
/// Well below the 24-bit texture quantum (~4.8e-7), so cycle-filled entries
/// differ from fully-iterated ones by at most one blue-channel LSB.
const double _kPeriodEpsilon = 1e-9;

/// Longest cycle the detector searches for. Reference orbits at deep zoom
/// attract to short cycles (TODO P1-1c: common periods 1, 2, 3, 5, 6, 7...).
const int _kMaxDetectablePeriod = 64;

/// Compute the reference orbit (from the exact center point) for the
/// requested fractal formula and encode each z component into RGB bytes.
///
/// Layout: pixel[2n] = Re(Zn) encoded, pixel[2n+1] = Im(Zn) encoded.
///
/// Period detection (TODO P1-1c): once the orbit revisits a point it can
/// never leave the cycle, so iteration stops and the remaining texture
/// entries repeat the cycle. Detection requires two consecutive orbit points
/// to match the cycle, which also validates Phoenix's (z, z_prev) state.
/// Pure (no dart:ui) so it is testable without a GPU.
/// When [juliaCReal] is non-null the orbit is a Julia reference orbit:
/// z0 = (centerX, centerY) and the iteration constant is the fixed
/// (juliaCReal, juliaCImag) instead of the center (Mandelbrot form).
PerturbOrbitResult computeEscapeTimePerturbOrbitBytes({
  required String moduleId,
  required double centerX,
  required double centerY,
  required int iterations,
  double phoenixP = 0.0,
  double? juliaCReal,
  double? juliaCImag,
}) {
  final totalPx = iterations * 2;
  final bytes = Uint8List(totalPx * 4);
  // Raw orbit history for cycle comparison (bytes are too coarse for it).
  final orbit = Float64List(iterations * 2);

  // Note: `juliaCReal ?? centerX` (not a ternary on the nullable) so the
  // result type is non-nullable double.
  final juliaMode = juliaCReal != null;
  final cx = juliaCReal ?? centerX;
  final cy = juliaMode ? (juliaCImag ?? 0.0) : centerY;
  double zr = juliaMode ? centerX : 0.0;
  double zi = juliaMode ? centerY : 0.0;
  double prevZr = 0.0;
  double prevZi = 0.0;
  int computed = 0;
  int period = 0;

  for (int n = 0; n < iterations; n++) {
    // Store current Z before iterating
    orbit[n * 2] = zr;
    orbit[n * 2 + 1] = zi;
    _encodeToRgb(zr, bytes, n * 8);
    _encodeToRgb(zi, bytes, n * 8 + 4);
    computed = n + 1;

    // Detect an (approximate) cycle: Z(n) ≈ Z(n-p) and Z(n-1) ≈ Z(n-p-1).
    if (n >= 2) {
      final maxP = n - 1 < _kMaxDetectablePeriod
          ? n - 1
          : _kMaxDetectablePeriod;
      for (int p = 1; p <= maxP; p++) {
        final base = (n - p) * 2;
        if ((zr - orbit[base]).abs() < _kPeriodEpsilon &&
            (zi - orbit[base + 1]).abs() < _kPeriodEpsilon &&
            (orbit[(n - 1) * 2] - orbit[base - 2]).abs() < _kPeriodEpsilon &&
            (orbit[(n - 1) * 2 + 1] - orbit[base - 1]).abs() <
                _kPeriodEpsilon) {
          period = p;
          break;
        }
      }
    }
    if (period > 0) {
      // Fill the tail by repeating the cycle's already-encoded bytes.
      final stride = period * 8;
      for (int i = (n + 1) * 8; i < iterations * 8; i++) {
        bytes[i] = bytes[i - stride];
      }
      break;
    }

    // Compute Z(n+1) = f(Z(n), c)
    final nextZ = _iterateEscapeTime(
      moduleId: moduleId,
      zr: zr,
      zi: zi,
      prevZr: prevZr,
      prevZi: prevZi,
      cx: cx,
      cy: cy,
      phoenixP: phoenixP,
    );

    prevZr = zr;
    prevZi = zi;
    zr = nextZ.$1;
    zi = nextZ.$2;

    // Early exit if escaped (shouldn't happen at deep zoom center, but safe)
    if (zr * zr + zi * zi > 1e6) break;
  }

  return (bytes: bytes, computedIterations: computed, detectedPeriod: period);
}

/// One iteration of the escape-time formula at the reference center.
(double, double) _iterateEscapeTime({
  required String moduleId,
  required double zr,
  required double zi,
  required double prevZr,
  required double prevZi,
  required double cx,
  required double cy,
  double phoenixP = 0.0,
  int? degree,
}) {
  final power = degree ?? multibrotOpeningDegrees[moduleId];
  if (power != null) {
    var x = zr, y = zi;
    for (var n = 1; n < power; n++) {
      (x, y) = (x * zr - y * zi, x * zi + y * zr);
    }
    return (x + cx, y + cy);
  }
  switch (moduleId) {
    case 'burning_ship':
      // Z(n+1) = (|Re(z)| + i|Im(z)|)^2 + c
      final wr = zr.abs();
      final wi = zi.abs();
      return (wr * wr - wi * wi + cx, 2.0 * wr * wi + cy);

    case 'buffalo':
      // Z(n+1) = (|Re(z^2)|, |Im(z^2)|) + c
      final re2 = zr * zr - zi * zi;
      final im2 = 2.0 * zr * zi;
      return (re2.abs() + cx, im2.abs() + cy);

    case 'tricorn':
      // Z(n+1) = conj(z)^2 + c
      return (zr * zr - zi * zi + cx, -2.0 * zr * zi + cy);

    case 'celtic':
      // Z(n+1) = (|Re(z^2)|, Im(z^2)) + c
      final re2 = zr * zr - zi * zi;
      final im2 = 2.0 * zr * zi;
      return (re2.abs() + cx, im2 + cy);

    case 'multibrot3':
      // Z(n+1) = z^3 + c
      // Re: zr^3 - 3*zr*zi^2
      // Im: 3*zr^2*zi - zi^3
      final nr3 = zr * zr * zr - 3.0 * zr * zi * zi + cx;
      final ni3 = 3.0 * zr * zr * zi - zi * zi * zi + cy;
      return (nr3, ni3);

    case 'multibrot4':
      // Z(n+1) = z^4 + c
      final zr2 = zr * zr - zi * zi;
      final zi2 = 2.0 * zr * zi;
      final nr = zr2 * zr2 - zi2 * zi2 + cx;
      final ni = 2.0 * zr2 * zi2 + cy;
      return (nr, ni);

    case 'multibrot5':
      // Z(n+1) = z^5 + c
      final zr2 = zr * zr;
      final zi2 = zi * zi;
      final nr = zr * (zr2 * zr2 - 10.0 * zr2 * zi2 + 5.0 * zi2 * zi2) + cx;
      final ni = zi * (5.0 * zr2 * zr2 - 10.0 * zr2 * zi2 + zi2 * zi2) + cy;
      return (nr, ni);

    case 'phoenix':
      // Z(n+1) = z^2 + c + p * z_prev
      final nr = zr * zr - zi * zi + cx + phoenixP * prevZr;
      final ni = 2.0 * zr * zi + cy + phoenixP * prevZi;
      return (nr, ni);

    case 'mandelbrot':
      return (zr * zr - zi * zi + cx, 2.0 * zr * zi + cy);
    default:
      throw ArgumentError.value(moduleId, 'moduleId');
  }
}

/// Packs an orbit component in `[-4, 4)` in the legacy RGB24 format.
/// The live perturbation shader now uses [encodeOrbitFloat32].
///
/// The legacy decode interprets the three channels — sampled as `r, g, b`
/// in `[0, 1]` (= byte / 255) — as:
///   value = (r + g/256 + b/65536) * 8 - 4
/// i.e. `r` is the coarse value and `g`, `b` refine it by successive `1/256`
/// steps. This is a 24-bit fixed point over the [-4, 4) range (~7.2 decimal
/// digits, resolution ~5e-7).
///
/// Alpha is deliberately left at 255: the orbit image is built with
/// `toImageSync`, which premultiplies, so orbit data in the alpha channel would
/// scale RGB. The packing MUST match the decode — see the round-trip
/// characterization test.
///
/// History: an earlier 16-bit integer packing (`scaled >> 8 / scaled & 0xFF`)
/// did not match the `r + g/256` decode and degraded the reference orbit to ~8
/// effective bits; this 3-channel fixed point fixes that and adds a byte of
/// precision (the B channel was previously unused).
(int high, int mid, int low) packPerturbOrbitComponent(double value) {
  final clamped = value.clamp(-4.0, 3.999999).toDouble();
  final normalized = ((clamped + 4.0) / 8.0).clamp(0.0, 1.0);
  final s0 = normalized * 255.0; // value in coarse-channel (high-byte) units
  var high = s0.floor();
  final s1 = (s0 - high) * 256.0;
  var mid = s1.floor();
  var low = ((s1 - mid) * 256.0).round();
  // Propagate rounding carries upward.
  if (low > 255) {
    low -= 256;
    mid += 1;
  }
  if (mid > 255) {
    mid -= 256;
    high += 1;
  }
  high = high.clamp(0, 255).toInt();
  mid = mid.clamp(0, 255).toInt();
  low = low.clamp(0, 255).toInt();
  return (high, mid, low);
}

/// Inverse of [packPerturbOrbitComponent], mirroring the shader decode exactly
/// (`r, g, b` are the sampled channels in `[0, 1]`). Exposed so the round-trip
/// contract can be tested against the GPU's formula without a GPU.
double decodePerturbOrbitComponent(int high, int mid, int low) {
  final r = high / 255.0;
  final g = mid / 255.0;
  final b = low / 255.0;
  return r * 8.0 - 4.0 + g / 256.0 * 8.0 + b / 65536.0 * 8.0;
}
