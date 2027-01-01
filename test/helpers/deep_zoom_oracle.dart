// Third-party: deep-orbit-perturbation, deep-orbit-rebasing,
// deep-zoom-practice, see THIRD_PARTY_NOTICES.md (methods only).
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/services/rendering/deep_reference_orbit.dart';

part 'julia_boundaries.dart';
part 'multibrot_boundaries.dart';

/// Independent analytic reference: the critical orbit is stationary after
/// step two. No worker samples, shader packing or GPU pair products are used.
final class MultibrotBoundary {
  final int degree;
  final String x, y;
  final double fixedX, fixedY;
  const MultibrotBoundary(
    this.degree,
    this.x,
    this.y,
    this.fixedX,
    this.fixedY,
  );

  DeepPoint get center => DeepPoint.parse(x, y, bits: 320);

  /// Evaluate the divided difference by successive products in binary64.
  ({int? escape, double t, double gain}) pixel(
    int col,
    int row,
    double zoom,
    int limit,
  ) {
    final dx = (col - 63.5) / 128 / zoom, dy = (row - 63.5) / 128 / zoom;
    final cx = double.parse(x), cy = double.parse(y);
    var rx = cx, ry = cy;
    var a = dx, b = dy;
    var trap = 1e9, glow = 0.0;
    for (var n = 1; n <= limit; n++) {
      final u = rx + a, v = ry + b;
      final mag2 = u * u + v * v;
      if (mag2 > 16) {
        final smooth = n - math.log(0.5 * math.log(mag2)) / math.log(degree);
        return (escape: n, t: smooth / 64 % 1, gain: 1.0);
      }
      trap = math.min(trap, (math.sqrt(mag2) - 0.75).abs());
      glow += math.exp(-4 * mag2);
      // Inside the unit disk, measure the next point from c instead of
      // the fixed point. Adding z^p to a unit-sized offset first can lose
      // the entire return near zero, then amplify that error on escape.
      if (mag2 < 1) {
        var real = u, imag = v;
        for (var k = 1; k < degree; k++) {
          (real, imag) = (real * u - imag * v, real * v + imag * u);
        }
        (a, b) = (real + dx, imag + dy);
        (rx, ry) = (cx, cy);
        continue;
      }
      // S(k+1) = (Z+d) S(k) + Z^k, so d*S(p) is the power difference.
      var sx = 1.0, sy = 0.0, px = rx, py = ry;
      for (var k = 1; k < degree; k++) {
        (sx, sy) = (u * sx - v * sy + px, u * sy + v * sx + py);
        (px, py) = (px * rx - py * ry, px * ry + py * rx);
      }
      (a, b) = (a * sx - b * sy + dx, a * sy + b * sx + dy);
      (rx, ry) = (fixedX, fixedY);
    }
    final t =
        (-math.log(math.max(1e-8, trap)) * 0.18 +
            glow * 0.07 +
            degree * 0.013) %
        1;
    return (escape: null, t: t, gain: 0.35 + 0.45 * t);
  }

  /// Render the opening procedural scheme, including interior traps.
  Uint8List render(double zoom, int iterations) {
    final rgba = Uint8List(128 * 128 * 4);
    const palette = DeepOraclePalette.scheme0();
    for (var i = 0; i < 128 * 128; i++) {
      final p = pixel(i % 128, i ~/ 128, zoom, iterations);
      palette._writePhase(rgba, 4 * i, p.t, p.gain);
      rgba[4 * i + 3] = 255;
    }
    return rgba;
  }
}

/// Qualification depths, in the same order as the generated budgets.
const juliaPresetZooms = [1e20, 1e30, 1e60];

/// Independent periodic reference: no production orbit worker, packing or
/// rebasing. For a two-cycle the second root is -1-z. The 320-bit centre's
/// rounding error is far below a pixel even at the last depth.
final class JuliaBoundary {
  final double real, imaginary;
  final String x, y;
  final int period;
  final List<int> budgets;

  const JuliaBoundary(
    this.real,
    this.imaginary,
    this.x,
    this.y,
    this.period,
    this.budgets,
  );

  DeepPoint get center => DeepPoint.parse(x, y, bits: 320);
  int iterations(double zoom) => budgets[juliaPresetZooms.indexOf(zoom)];

  /// Evaluate z = periodic point + delta. Track both interior traps as in
  /// julia_gpu.frag, including the angle at the iteration limit.
  ({int? escape, double mag2, double glow, double angle}) pixel(
    int column,
    int row,
    double zoom,
  ) {
    var a = double.parse(x), b = double.parse(y);
    var dx = (column - 63.5) / 128 / zoom, dy = (row - 63.5) / 128 / zoom;
    var minSq = 1e9, cross = 1e9;
    final limit = iterations(zoom);
    for (var n = 1; n <= limit; n++) {
      (dx, dy) = (
        dx * (2 * a + dx) - dy * (2 * b + dy),
        2 * (a * dy + b * dx + dx * dy),
      );
      if (period == 2) (a, b) = (-1 - a, -b);
      final zx = a + dx, zy = b + dy;
      final mag2 = zx * zx + zy * zy;
      if (mag2 > 16) return (escape: n, mag2: mag2, glow: 0.0, angle: 0.0);
      minSq = math.min(minSq, mag2);
      cross = math.min(cross, math.min(zx.abs(), zy.abs()));
    }
    return (
      escape: null,
      mag2: 0.0,
      glow: math.exp(-8 * math.sqrt(minSq)) + math.exp(-10 * cross),
      angle: math.atan2(b + dy, a + dx),
    );
  }

  /// Opening palettes: Fire (0) and YinFinite's relief (50). At these
  /// magnifications the inverse derivative is below the 1e-6 normal cutoff.
  Uint8List render(double zoom, int scheme) {
    final rgba = Uint8List(128 * 128 * 4);
    for (var i = 0; i < 128 * 128; i++) {
      final p = pixel(i % 128, i ~/ 128, zoom);
      final step = p.escape;
      final t = step == null
          ? (0.20 * p.glow + 0.05 * p.angle) % 1
          : ((step + 3 - math.log(math.log(p.mag2) / math.ln2) / math.ln2) /
                    64) %
                1;
      final gain = step == null
          ? 0.45 + 0.35 * math.min(1.0, p.glow)
          : scheme == 50
          ? math.pow(1 / 3, 1 / 1.8).toDouble()
          : 1.0;
      for (var k = 0; k < 3; k++) {
        final color = step == null && scheme == 50
            ? _yinInterior(t, k)
            : 0.5 + 0.5 * math.cos(6.28318 * (t + const [0.0, 0.4, 0.7][k]));
        final linear = color * gain;
        final srgb = linear < 0.0031308
            ? 12.92 * linear
            : 1.055 * math.pow(linear, 1 / 2.4) - 0.055;
        rgba[4 * i + k] = (255 * srgb).round();
      }
      rgba[4 * i + 3] = 255;
    }
    return rgba;
  }
}

// The procedural palette's fract(sin(...)*43758.5453) hash is binary32.
double _yinInterior(double t, int k) {
  final a = 0.55 + 0.15 * math.sin((1 + k) * 18.6);
  final b = 0.45 + 0.25 * math.cos(const [1.7, 2.3, 2.9][k] * 14.7);
  final c = 1 + 0.80 * math.sin(const [0.8, 1.3, 1.7][k] * 5.8);
  double f(double x) => Float32List.fromList([x]).first;
  // Radeon folds the constant vector into cycles before multiplying
  // by the live scheme. Preserve binary32 rounding at each operation:
  // even a one-ulp shift in the phase changes the hash.
  final frequency = f(const [12.9898, 78.233, 37.719][k]);
  final turns = f(f(frequency * f(1 / (2 * math.pi))) * 50.5);
  final d = f(f(math.sin(2 * math.pi * (turns % 1))) * f(43758.5453)) % 1;
  return (a + b * math.cos(6.28318 * (c * t + d))).clamp(0, 1);
}

/// Scaled perturbation fixtures, including the anchored viewer endpoint.
const scaledZooms = [1e30, 1e40, 1e60];

/// Quadratic Ship critical orbit lands on a repelling fixed point at Z6.
DeepPoint shipBoundary(int bits) => DeepPoint.parse(
  '0.6716934933489540604199445907990651195844246888919515863869447514084736962394593004141',
  '-0.9045312000506884715516903599308937389253366559101426730760744212141747493902584211635',
  bits: bits,
);

/// Repelling fixed point (1 - sqrt(1 - 4c)) / 2 for c = -0.8 + 0.156i.
DeepPoint juliaBoundary(int bits) => DeepPoint.parse(
  '-0.52750311864353461078974640244491533756674594781170816033987519700320301109745138718922408418720970362853',
  '0.0759121783522878670718141948263480463664221948479780225397325934491868915030789599073183885536208357915215',
  bits: bits,
);

/// Allow roughly 105 further steps after amplification by |2Z|^n ≈ zoom.
int juliaBoundaryIterations(double zoom) => switch (zoom) {
  1e20 => 840,
  1e30 => 1186,
  1e40 => 1550,
  1e60 => 2270,
  _ => 1150,
};

/// Escape recurrence and whether to vary the parameter or initial point.
enum DeepOracleFormula {
  mandelbrot,
  julia,
  burningShip,
  buffalo,
  celtic,
  tricorn,
  multibrot3,
  multibrot4,
  multibrot5,
  phoenix,
}

/// Mathematical coordinates (before the Ship screen reflection). The seed is
/// null for a parameter plane. Fixed Julia points solve F(z) = z; Multibrot
/// uses c^(d-1) = exp(2πi/d) - 1, so Z2 = Z3. Phoenix returns to (Z0,0)
/// via (-.84,-.28), (0,-.84); the expanding multiplier exceeds 1.38.
class DeepBoundary {
  final String id;
  final DeepOracleFormula formula;
  final String x, y;
  final (double, double)? seed;
  final double memory;
  const DeepBoundary(
    this.id,
    this.formula,
    this.x,
    this.y, {
    this.seed,
    this.memory = 0,
  });

  DeepPoint center(int bits) => DeepPoint.parse(x, y, bits: bits);
  DeepPoint? constant(int bits) => switch (seed) {
    (final a, final b) => DeepPoint.parse('$a', '$b', bits: bits),
    null => null,
  };
  int iterations(double zoom) =>
      memory == 0 ? 256 : (math.log(zoom) / 0.108).ceil() + 100;
}

/// Z1 straddles the imaginary fold en route to the repelling Z2 = 2.
const buffaloFold = DeepBoundary(
  'buffalo',
  DeepOracleFormula.buffalo,
  '-2',
  '-1.25e-61',
);

/// Native qualification matrix for the remaining distinct maps and fixed c.
const familyZooms = [1e20, 1e30, 1e60];
const familyBoundaries = [
  DeepBoundary('tricorn', DeepOracleFormula.tricorn, '-2', '0'),
  DeepBoundary(
    'multibrot3',
    DeepOracleFormula.multibrot3,
    '0.340625019316606640194394244037830888977210102549125303119702632614517377348795234363098894929',
    '1.271229878418706239135612991021064976728414328226777678213679143693480791344744196914676716028',
  ),
  DeepBoundary(
    'multibrot4',
    DeepOracleFormula.multibrot4,
    '0.793700525984099737375852819636154130195746663949926504904142880912608252812109586636772106631',
    '0.793700525984099737375852819636154130195746663949926504904142880912608252812109586636772106631',
  ),
  DeepBoundary(
    'multibrot5',
    DeepOracleFormula.multibrot5,
    '0.887826199632931252074933435849640258600100570819578936507355371471820132338344965286095423581',
    '0.544060594866340874808016663435373936434552876174175138103925368892560204789084092694191586814',
  ),
  // Repelling fixed points reached at Z3 and Z5 respectively.
  DeepBoundary(
    'buffalo',
    DeepOracleFormula.buffalo,
    '-1.862803966286588861580567403410708490275552301334465071055770417586203336238767280999',
    '0.09923353901189049229978999909666672990813209336946403938454961301875475486958323005201',
  ),
  DeepBoundary(
    'celtic',
    DeepOracleFormula.celtic,
    '-0.6836793679873203656391369448597650384994842038339887736541200338616497135873090863068',
    '1.513658688657060247238820610664909600485220623592921490336603986916747705200312632993',
  ),
  DeepBoundary(
    'phoenix',
    DeepOracleFormula.phoenix,
    '-0.28',
    '0',
    seed: (-0.9184, 0),
    memory: -0.76,
  ),
  DeepBoundary(
    'tricorn_julia',
    DeepOracleFormula.tricorn,
    '-0.816808590085206916767315209774736598390361309670802537730277185455523384180704696741482599590',
    '-1.167897625189036207186720210162043016270612705464698118096172869033030349741989861308701461616',
    seed: (-0.12, 0.74),
  ),
  DeepBoundary(
    'celtic_julia',
    DeepOracleFormula.celtic,
    '1.494520086748496537720401401286617295177127991826890816963172594371548773590072539194763594786',
    '0.193158491778738732957394929885618415503444159887278316938851234154600859262222573436601981880',
    seed: (-0.70176, -0.3842),
  ),
  DeepBoundary(
    'buffalo_julia',
    DeepOracleFormula.buffalo,
    '0.430861975882943294092563533812245476769058626183134314019743450521906430235845896430622271600',
    '1.032716814109607350147972964625062741166588640995659098053043295551015830518908508088050714063',
    seed: (-0.45, 0.1428),
  ),
  DeepBoundary(
    'burning_ship_julia',
    DeepOracleFormula.burningShip,
    '1.384543539489578517683770619433715953828005714219918211452188016880060501484337520686502170707',
    '-0.111432819459760375123690515268235528464635488618156620614010910705364952098917279082667444253',
    seed: (-0.52, -0.42),
  ),
  DeepBoundary(
    'f0143_dendrite_julia',
    DeepOracleFormula.julia,
    '1.75',
    '0',
    seed: (-1.3125, 0),
  ),
];

/// Static palette for a host oracle render; interiors are always opaque black.
final class DeepOraclePalette {
  final Uint8List? _rgba;
  final double _phase;

  /// Mandelbrot's procedural cosine palette (scheme 0).
  /// [phase] is the DF2 contour phase at the effective centre, when used.
  const DeepOraclePalette.scheme0({double phase = 0})
    : _rgba = null,
      _phase = phase;

  /// A one-row RGBA8 texture, sampled with the shader's nearest/clamp sampler.
  DeepOraclePalette.texture(Uint8List rgba) : _rgba = rgba, _phase = 0 {
    if (rgba.isEmpty || rgba.length % 4 != 0) {
      throw ArgumentError('Expected one row of RGBA palette texels');
    }
  }

  void _write(Uint8List out, int offset, int iteration, double mag2) {
    final smooth =
        iteration - 1 - math.log(math.log(mag2) / math.ln2) / math.ln2 + 4;
    _writePhase(out, offset, (smooth / 64 + _phase) % 1, 1);
  }

  void _writePhase(Uint8List out, int offset, double t, double gain) {
    final rgba = _rgba;
    final width = (rgba?.length ?? 0) ~/ 4;
    final texel = math.min((t * width).floor(), width - 1) * 4;
    const phase = [0.0, 0.4, 0.7];
    for (var channel = 0; channel < 3; channel++) {
      final linear = rgba == null
          ? gain * (0.5 + 0.5 * math.cos(6.28318 * (t + phase[channel])))
          : rgba[texel + channel] / 255;
      final srgb = linear < 0.0031308
          ? 12.92 * linear
          : 1.055 * math.pow(linear, 1 / 2.4) - 0.055;
      out[offset + channel] = (255 * srgb).round();
    }
  }
}

/// Renders a square, row-major RGBA8 deep view at bailout radius 4.
Uint8List renderDeepOracle({
  required DeepPoint center,
  required double zoom,
  required int size,
  required int iterations,
  required DeepOracleFormula formula,
  DeepPoint? juliaC,
  double phoenixP = 0,
  required DeepOraclePalette palette,
}) {
  final oracle = DeepOracle(
    center: center,
    zoom: zoom,
    size: size,
    iterations: iterations,
    formula: formula,
    juliaC: juliaC,
    phoenixP: phoenixP,
  );
  final rgba = Uint8List(size * size * 4);
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final offset = (y * size + x) * 4;
      rgba[offset + 3] = 255;
      final escape = oracle.escapeAt(x, y);
      if (escape != null)
        palette._write(rgba, offset, escape.iteration, escape.mag2);
    }
  }
  return rgba;
}

/// Prepared references for evaluating pixel escapes in a single deep view.
final class DeepOracle {
  final double _zoom;
  final int _size;
  final int _iterations;
  final bool _julia;
  final double _memory;
  final DeepOrbitFormula _formula;
  final Float64List _critical;
  final Float64List _initial;

  DeepOracle._(
    this._zoom,
    this._size,
    this._iterations,
    this._julia,
    this._memory,
    this._formula,
    this._critical,
    this._initial,
  );

  /// Samples the same exact recurrence as the isolate worker, but converts
  /// to binary64 so the oracle is independent of float32 packing error.
  factory DeepOracle({
    required DeepPoint center,
    required double zoom,
    required int size,
    required int iterations,
    required DeepOracleFormula formula,
    DeepPoint? juliaC,
    double phoenixP = 0,
  }) {
    final julia =
        juliaC != null ||
        formula == DeepOracleFormula.julia ||
        formula == DeepOracleFormula.phoenix;
    if (julia && juliaC == null) throw ArgumentError.notNull('juliaC');
    final c = julia
        ? juliaC!.withBits(math.max(juliaC.bits, center.bits))
        : center;
    final recurrence = switch (formula) {
      DeepOracleFormula.mandelbrot ||
      DeepOracleFormula.julia => DeepOrbitFormula.mandelbrot,
      DeepOracleFormula.burningShip => DeepOrbitFormula.burningShip,
      DeepOracleFormula.buffalo => DeepOrbitFormula.buffalo,
      DeepOracleFormula.celtic => DeepOrbitFormula.celtic,
      DeepOracleFormula.tricorn => DeepOrbitFormula.tricorn,
      DeepOracleFormula.multibrot3 => DeepOrbitFormula.multibrot3,
      DeepOracleFormula.multibrot4 => DeepOrbitFormula.multibrot4,
      DeepOracleFormula.multibrot5 => DeepOrbitFormula.multibrot5,
      DeepOracleFormula.phoenix => DeepOrbitFormula.phoenix,
    };
    final fold =
        recurrence == DeepOrbitFormula.buffalo ||
        recurrence == DeepOrbitFormula.celtic;
    final critical = sampleDeepReferenceOrbit(
      c: c,
      maxIterations: iterations,
      formula: recurrence,
      includeSquares: fold,
      phoenixP: phoenixP,
    );
    final initial = julia
        ? sampleDeepReferenceOrbit(
            c: c,
            z0: center,
            maxIterations: iterations,
            formula: recurrence,
            includeSquares: fold,
            phoenixP: phoenixP,
          )
        : critical;
    return DeepOracle._(
      zoom,
      size,
      iterations,
      julia,
      phoenixP,
      recurrence,
      critical,
      initial,
    );
  }

  /// Returns the one-based escape step and squared magnitude, or null for
  /// an interior pixel (including pixels that exhaust the iteration budget).
  ({int iteration, double mag2})? escapeAt(int x, int y) {
    final dx = (x + 0.5 - _size / 2) / _size / _zoom;
    final dy = (y + 0.5 - _size / 2) / _size / _zoom;
    final dcx = _julia ? 0.0 : dx, dcy = _julia ? 0.0 : dy;
    var zx = _julia ? dx : 0.0, zy = _julia ? dy : 0.0;
    var prevX = 0.0, prevY = 0.0;
    final degree = switch (_formula) {
      DeepOrbitFormula.multibrot3 => 3,
      DeepOrbitFormula.multibrot4 => 4,
      DeepOrbitFormula.multibrot5 => 5,
      _ => 2,
    };
    final fold =
        _formula == DeepOrbitFormula.buffalo ||
        _formula == DeepOrbitFormula.celtic;
    final stride = fold ? 4 : 2;
    var reference = _initial;
    var i = 0;
    for (var step = 1; step <= _iterations; step++) {
      if (i + stride == reference.length) {
        // This also covers a Julia centre whose Z0 is already past the
        // reference bailout; there is no Z1 in its centre reference.
        if (_memory != 0 && i >= 2) {
          prevX += reference[i - 2];
          prevY += reference[i - 1];
        }
        zx += reference[i];
        zy += reference[i + 1];
        reference = _critical;
        i = 0;
      }
      var rx = reference[i], ry = reference[i + 1];
      if (_formula == DeepOrbitFormula.burningShip) {
        // Fold the input before squaring.
        (zx, zy) = (_diffabs(rx, zx), _diffabs(ry, zy));
        (rx, ry) = (rx.abs(), ry.abs());
      }
      var re = 2 * (rx * zx - ry * zy) + zx * zx - zy * zy;
      var im = 2 * (rx * zy + ry * zx) + 2 * zx * zy;
      // Raise by successive products, not the shader's binomial expansion:
      // D(k+1) = D(k) * (Z+d) + Z^k * d.
      var ax = rx, ay = ry;
      for (var k = 2; k < degree; k++) {
        (ax, ay) = (ax * rx - ay * ry, ax * ry + ay * rx);
        (re, im) = (
          re * (rx + zx) - im * (ry + zy) + ax * zx - ay * zy,
          re * (ry + zy) + im * (rx + zx) + ax * zy + ay * zx,
        );
      }
      if (_formula == DeepOrbitFormula.tricorn) im = -im;
      if (_memory != 0) {
        re += _memory * prevX;
        im += _memory * prevY;
        (prevX, prevY) = (zx, zy);
      }
      // Buffalo and Celtic fold the square, not its input.
      if (fold) re = _diffabs(reference[i + 2], re);
      if (_formula == DeepOrbitFormula.buffalo) {
        im = _diffabs(reference[i + 3], im);
      }
      (zx, zy) = (re + dcx, im + dcy);
      i += stride;
      final x = reference[i] + zx, y = reference[i + 1] + zy;
      final mag2 = x * x + y * y;
      if (mag2 > 16) return (iteration: step, mag2: mag2);
      if (mag2 < zx * zx + zy * zy &&
          (_memory == 0 ||
              (rx + prevX) * (rx + prevX) + (ry + prevY) * (ry + prevY) <=
                  prevX * prevX + prevY * prevY)) {
        if (_memory != 0) {
          prevX += rx;
          prevY += ry;
        }
        (zx, zy) = (x, y);
        reference = _critical;
        i = 0;
      }
    }
    return null;
  }
}

// |c + d| - |c|, without subtracting nearly equal magnitudes.
double _diffabs(double c, double d) =>
    c >= 0 ? (c + d >= 0 ? d : -(2 * c + d)) : (c + d > 0 ? 2 * c + d : -d);
