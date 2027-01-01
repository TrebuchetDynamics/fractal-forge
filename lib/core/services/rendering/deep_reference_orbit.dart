import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show compute;
import 'package:flutter_fractals/core/models/deep_point.dart';

/// Recurrence to use for a deep reference orbit.
enum DeepOrbitFormula {
  /// `Z² + c`, with a nonzero initial value for Julia.
  mandelbrot,
  burningShip,
  buffalo,
  tricorn,
  celtic,
  multibrot3,
  multibrot4,
  multibrot5,
  multibrot,
  phoenix,
}

/// The binary32 samples of a fixed-point reference orbit.
final class DeepReferenceOrbit {
  /// Packed real/imaginary pairs `Z0 ... Zn`, rounded once, ties to even.
  final Float32List zs;

  /// Texture components, including scale and Julia rounding corrections.
  /// Buffalo and Celtic interleave each Z with its pre-fold square: computing
  /// x²-y² from rounded x,y would erase which side of the diagonal we're on.
  final Float32List gpuZs;

  /// Powers of 2^-96 per sample, real in the low nibble, imaginary in the high.
  final Uint8List? scales;

  /// Number of complex samples, including `Z0` and the final state.
  int get length => zs.length ~/ 2;

  /// Whether the final sample exceeded the reference escape radius.
  final bool escaped;

  DeepReferenceOrbit._(this.zs, this.escaped, this.gpuZs, this.scales);
}

/// Computes a reference orbit asynchronously on the grid at [c].bits.
/// Flutter runs the computation on a worker isolate on native targets.
///
/// [z0] defaults to the critical point (zero); it is rescaled to the same
/// grid for Julia. The result includes the first state with `|Z| > 2*bailout`,
/// or ends after [maxIterations] applications of the recurrence.
Future<DeepReferenceOrbit> computeDeepReferenceOrbit({
  required DeepPoint c,
  DeepPoint? z0,
  required int maxIterations,
  required DeepOrbitFormula formula,
  double bailout = 4,
  double phoenixP = 0,
  int? degree,
}) => compute(_computeOrbit, (
  c,
  z0,
  maxIterations,
  formula,
  bailout,
  phoenixP,
  degree,
));

DeepReferenceOrbit _computeOrbit(
  (DeepPoint, DeepPoint?, int, DeepOrbitFormula, double, double, int?) request,
) {
  final (c, z0, maxIterations, formula, bailout, phoenixP, degree) = request;
  final samples = <double>[];
  // Keep the ordinary binary32 stream intact. For tiny components, round
  // directly from the integer on a shifted grid, before binary32 underflow.
  final julia = z0 != null && formula == DeepOrbitFormula.mandelbrot;
  final residual = [0.0, 0.0];
  final rounded = Float32List(1);
  final fold =
      formula == DeepOrbitFormula.buffalo || formula == DeepOrbitFormula.celtic;
  List<double>? gpu = fold ? <double>[] : null;
  Uint8List? scales;
  void append(BigInt value, {bool square = false}) {
    final bits = square ? 2 * c.bits : c.bits;
    final index = gpu?.length ?? samples.length;
    final depth = bits - value.abs().bitLength;
    final sample = roundDeepOrbitComponent(value, bits);
    var texture = sample;
    if (depth >= 64 && value != BigInt.zero) {
      final blocks = math.min(15, (depth + 32) ~/ 96);
      scales ??= Uint8List((maxIterations + 1) * (fold ? 2 : 1));
      scales![index ~/ 2] |= blocks << (index.isOdd ? 4 : 0);
      texture = roundDeepOrbitComponent(value, bits - blocks * 96);
    }
    if (julia) {
      // A repelling fixed point multiplies the same rounding bias into dz
      // thousands of times. Feed back the last rounding error within each
      // run of equal binary32 components, never across a zero or scale change.
      final axis = index % 2;
      if (index >= 2 &&
          sample != 0 &&
          depth < 64 &&
          samples[index - 2] == sample) {
        final exact = roundDeepOrbitComponent(value, c.bits, binary32: false);
        final corrected = exact + residual[axis];
        rounded[0] = corrected;
        texture = rounded[0];
        residual[axis] = corrected - texture;
      } else {
        residual[axis] = 0;
      }
    }
    if (texture != sample) gpu ??= List.of(samples);
    gpu?.add(texture);
    if (!square) samples.add(sample);
  }

  var escaped = false;
  for (final (x, y, outside) in _fixedOrbit(
    c,
    z0,
    maxIterations,
    formula,
    bailout,
    phoenixP: phoenixP,
    degree: degree,
  )) {
    append(x);
    append(y);
    if (fold) {
      append(x * x - y * y, square: true);
      append((x * y) << 1, square: true);
    }
    escaped = outside;
  }
  final zs = Float32List.fromList(samples);
  final gpuZs = gpu == null ? zs : Float32List.fromList(gpu!);
  return DeepReferenceOrbit._(zs, escaped, gpuZs, scales);
}

/// Samples the same fixed-point recurrence in binary64 for the synchronous
/// host oracle, which must not inherit binary32 texture quantization error.
/// [includeSquares] appends the unfolded square after each pair for diffabs.
Float64List sampleDeepReferenceOrbit({
  required DeepPoint c,
  DeepPoint? z0,
  required int maxIterations,
  required DeepOrbitFormula formula,
  double phoenixP = 0,
  int? degree,
  bool includeSquares = false,
}) {
  final samples = <double>[];
  for (final (x, y, _) in _fixedOrbit(
    c,
    z0,
    maxIterations,
    formula,
    4,
    phoenixP: phoenixP,
    degree: degree,
  )) {
    samples.add(roundDeepOrbitComponent(x, c.bits, binary32: false));
    samples.add(roundDeepOrbitComponent(y, c.bits, binary32: false));
    if (includeSquares) {
      samples.add(
        roundDeepOrbitComponent(x * x - y * y, 2 * c.bits, binary32: false),
      );
      samples.add(
        roundDeepOrbitComponent((x * y) << 1, 2 * c.bits, binary32: false),
      );
    }
  }
  return Float64List.fromList(samples);
}

Iterable<(BigInt, BigInt, bool)> _fixedOrbit(
  DeepPoint c,
  DeepPoint? z0,
  int maxIterations,
  DeepOrbitFormula formula,
  double bailout, {
  double phoenixP = 0,
  int? degree,
}) sync* {
  if (formula == DeepOrbitFormula.multibrot) {
    RangeError.checkValueInInterval(degree ?? 0, 6, 20, 'degree');
  }
  RangeError.checkNotNegative(maxIterations, 'maxIterations');
  if (!bailout.isFinite || bailout <= 0) {
    throw ArgumentError.value(
      bailout,
      'bailout',
      'Expected a finite positive radius',
    );
  }
  final radius = DeepPoint.fromDouble(bailout, 0, 0);
  // Compare squared magnitudes without rounding either side to the orbit grid.
  final commonBits = math.max(radius.bits, c.bits);
  final threshold = radius.mx.pow(2) << (2 * (commonBits - radius.bits) + 2);
  final magShift = 2 * (commonBits - c.bits);
  final start = z0?.withBits(c.bits);
  var x = start?.mx ?? BigInt.zero;
  var y = start?.my ?? BigInt.zero;
  var prevX = BigInt.zero, prevY = BigInt.zero;
  // Phoenix memory is a decimal control just like the fixed c. A binary64
  // import can move a periodic point out of the viewport before 1e20.
  final p = formula == DeepOrbitFormula.phoenix
      ? DeepPoint.parse('$phoenixP', '0', bits: c.bits).mx
      : BigInt.zero;
  for (var n = 0; ; n++) {
    final xx = x * x, yy = y * y;
    final escaped = ((xx + yy) << magShift) > threshold;
    yield (x, y, escaped);
    if (escaped || n == maxIterations) return;
    // Evaluate the full polynomial before flooring to the orbit grid.
    final re = xx - yy, im = (x * y) << 1;
    final (nx, ny, shift) = switch (formula) {
      DeepOrbitFormula.mandelbrot => (re, im, c.bits),
      DeepOrbitFormula.burningShip => (re, im.abs(), c.bits),
      DeepOrbitFormula.buffalo => (re.abs(), im.abs(), c.bits),
      DeepOrbitFormula.tricorn => (re, -im, c.bits),
      DeepOrbitFormula.celtic => (re.abs(), im, c.bits),
      DeepOrbitFormula.multibrot3 => (
        re * x - im * y,
        re * y + im * x,
        2 * c.bits,
      ),
      DeepOrbitFormula.multibrot4 => (
        re * re - im * im,
        (re * im) << 1,
        3 * c.bits,
      ),
      DeepOrbitFormula.multibrot5 => (
        (re * re - im * im) * x - ((re * im * y) << 1),
        (re * re - im * im) * y + ((re * im * x) << 1),
        4 * c.bits,
      ),
      DeepOrbitFormula.multibrot => _power(x, y, degree!, c.bits),
      DeepOrbitFormula.phoenix => (re + p * prevX, im + p * prevY, c.bits),
    };
    (prevX, prevY) = (x, y);
    (x, y) = (c.mx + (nx >> shift), c.my + (ny >> shift));
  }
}

// Keep every product on its full grid until the single shift in _fixedOrbit.
(BigInt, BigInt, int) _power(BigInt x, BigInt y, int degree, int bits) {
  var a = BigInt.one, b = BigInt.zero;
  for (var n = degree; n > 0; n >>= 1) {
    if (n.isOdd) (a, b) = (a * x - b * y, a * y + b * x);
    if (n > 1) (x, y) = (x * x - y * y, (x * y) << 1);
  }
  return (a, b, (degree - 1) * bits);
}

/// Rounds a fixed-point orbit component or reference delta directly to the
/// target IEEE grid (binary32 for GPU uniforms, binary64 for host math).
double roundDeepOrbitComponent(BigInt m, int bits, {bool binary32 = true}) {
  final precision = binary32 ? 24 : 53;
  final minPower = binary32 ? -149 : -1074;
  if (m == BigInt.zero) return 0;
  final mag = m.abs();
  // Round the integer on the destination grid before converting to double,
  // avoiding binary64 -> binary32 double rounding (even on very wide grids).
  final power = math.max(minPower, mag.bitLength - bits - precision);
  final shift = power + bits;
  final BigInt significand;
  if (shift <= 0) {
    significand = mag << -shift;
  } else {
    final truncated = mag >> shift;
    final remainder = mag - (truncated << shift);
    final half = BigInt.one << (shift - 1);
    significand = remainder > half || (remainder == half && truncated.isOdd)
        ? truncated + BigInt.one
        : truncated;
  }
  final value = significand.toDouble() * math.pow(2.0, power);
  return m.isNegative ? -value : value;
}
