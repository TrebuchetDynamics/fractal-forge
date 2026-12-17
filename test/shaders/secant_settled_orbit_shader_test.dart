import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

const _settle = 0.001;

double _cosh(double x) => (exp(x) + exp(-x)) / 2;
double _sinh(double x) => (exp(x) - exp(-x)) / 2;

/// The orbit loop in `main` of secant_julia_gpu.frag for one start point.
/// Returns null when the orbit escapes or does not settle, else the smooth
/// count of steps until one step is shorter than SETTLE.
double? settleAt(double x, double y, {int target = 120, double bailout = 4}) {
  const cr = -0.4, ci = 0.6;
  var prevStep = 1.0;
  for (var j = 0; j < target; j++) {
    // z^2, then cos, then 1 / cos, as cx_mul, cx_cos and cx_div do.
    final ar = x * x - y * y, ai = 2 * x * y;
    final cosR = cos(ar) * _cosh(ai), cosI = -sin(ar) * _sinh(ai);
    final d = max(1e-20, cosR * cosR + cosI * cosI);
    final nx = cosR / d + cr, ny = -cosI / d + ci;
    final stepLen = sqrt((nx - x) * (nx - x) + (ny - y) * (ny - y));
    x = nx;
    y = ny;
    if (x * x + y * y > bailout * bailout) return null;
    if (stepLen < _settle) {
      final prev = max(prevStep, _settle);
      final part =
          log(_settle / prev) / min(log(max(stepLen, 1e-20) / prev), -1e-6);
      return j + part.clamp(0.0, 1.0);
    }
    prevStep = stepLen;
  }
  return null;
}

void main() {
  const dir = 'shaders/trigonometric_and_transcendental/elementary_trig';

  test('most Secant Julia orbits settle, after different step counts', () {
    final counts = <double>[];
    var total = 0;
    for (var i = 0; i < 64; i++) {
      for (var j = 0; j < 36; j++) {
        total++;
        final s = settleAt(-1.78 + 3.56 * (i + 0.5) / 64, -1 + 2 * (j + 0.5) / 36);
        if (s != null) counts.add(s);
      }
    }
    // Before this colouring all of these pixels were black.
    expect(counts.length / total, greaterThan(0.9));
    expect(counts.reduce(max) - counts.reduce(min), greaterThan(5));
  });

  test('the smooth count has no jump between two step counts', () {
    // Along a line, neighbours 0.0005 apart differ by much less than 1 step.
    double? before;
    var compared = 0;
    for (var k = 0; k < 400; k++) {
      final s = settleAt(1.2 + 0.0005 * k, 0.3);
      if (s != null && before != null) {
        expect((s - before).abs(), lessThan(0.5), reason: 'sample $k');
        compared++;
      }
      before = s;
    }
    expect(compared, greaterThan(300));
  });

  test('secant_julia colours settled orbits and keeps the loop bound', () {
    final source = File('$dir/secant_julia_gpu.frag').readAsStringSync();
    expect(source, contains('const float SETTLE = 0.001;'));
    expect(source, contains('if (stepLen < SETTLE) {'));
    expect(source, contains('palette(tSettled, settledPal) * shade'));
    expect(source, contains('const int MAX_ITERS = 500;'));
    // An orbit that neither escapes nor settles stays black.
    expect(source, contains('if (!settled) {'));
    // The iteration formula is not changed.
    expect(source, contains('cx_div(vec2(1.0, 0.0), cz) + c;'));
  });

  test('the shader that sec(z^2)+c shares is not changed', () {
    // secant_mandelbrot_gpu.frag also draws f0513_sec_z_c, which #779 owns.
    final source = File('$dir/secant_mandelbrot_gpu.frag').readAsStringSync();
    expect(source, isNot(contains('SETTLE')));
  });
}
