import 'dart:io';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

/// `tentStep` in tent_map_gpu.frag.
double tentStep(double x, double mu) => mu * (x < 1.0 - x ? x : 1.0 - x);

/// The two loops in `main`: 64 warm-up steps from the critical point 0.5,
/// then the drawn orbit of twice the iteration count.
List<double> drawnOrbit(double mu, {int iterations = 220}) {
  var x = 0.5;
  for (var i = 0; i < 64; i++) {
    x = tentStep(x, mu);
  }
  return [
    for (var i = 0; i < 2 * iterations; i++) x = tentStep(x, mu),
  ];
}

void main() {
  test('below slope 1 the orbit goes to zero', () {
    expect(drawnOrbit(0.5).every((x) => x < 0.001), isTrue);
  });

  test('between slope 1 and the square root of 2 the orbit has two bands', () {
    const mu = 1.2;
    const x1 = mu / 2;
    const x2 = mu * (1 - x1);
    const x3 = mu * x2;
    const x4 = mu * (1 - x3);
    expect(x2, closeTo(0.48, 1e-12));
    expect(x4, closeTo(0.5088, 1e-12));
    expect(x3, closeTo(0.576, 1e-12));
    final orbit = drawnOrbit(mu);
    const slack = 1e-9;
    bool inBands(double x) =>
        (x >= x2 - slack && x <= x4 + slack) ||
        (x >= x3 - slack && x <= x1 + slack);
    expect(orbit.every(inBands), isTrue);
    // Both bands are visited, and the gap holds the fixed point.
    expect(orbit.any((x) => x <= x4 + slack), isTrue);
    expect(orbit.any((x) => x >= x3 - slack), isTrue);
    expect(mu / (1 + mu), allOf(greaterThan(x4), lessThan(x3)));
  });

  test('above the square root of 2 the orbit fills one band', () {
    const mu = 1.8;
    final orbit = drawnOrbit(mu);
    final low = mu * (1 - mu / 2), high = mu / 2;
    expect(orbit.every((x) => x >= low - 1e-9 && x <= high + 1e-9), isTrue);
    // No gap: each tenth of the band holds an orbit point.
    for (var k = 0; k < 10; k++) {
      final a = low + (high - low) * k / 10, b = low + (high - low) * (k + 1) / 10;
      expect(orbit.any((x) => x >= a && x <= b), isTrue, reason: 'tenth $k');
    }
  });

  test('the shader pins the orbit, its range and a plain backdrop', () {
    final source = File('shaders/lyapunov_and_stability/tent_map_gpu.frag')
        .readAsStringSync();
    expect(source, contains('return mu * min(x, 1.0 - x);'));
    expect(source, contains('float x = 0.5;'));
    expect(source, contains('const int WARMUP = 64;'));
    expect(source, contains('int orbit = 2 * target;'));
    expect(source, contains('mu >= 0.0 && mu <= 2.0'));
    expect(source, contains('vec3 backdrop = vec3(0.012, 0.014, 0.022);'));
    // The old picture: clamped axes and a colour from the orbit mean.
    expect(source, isNot(contains('clamp(p.x, 0.0, 2.0)')));
    expect(source, isNot(contains('0.60 * mean')));
  });

  test('the default view frames slopes 0 to 2 and Classic keeps the old view',
      () {
    final module = ModuleRegistry().byId('tent_map');
    final view = module.defaultPreset.view;
    expect((view.pan.x, view.pan.y, view.zoom), (1.0, 0.56, 0.75));
    // In a 16:9 window the view is 16 / 9 / zoom wide: more than 2.
    expect(16 / 9 / view.zoom, greaterThan(2.0));
    final classic = module.builtInPresets.first;
    expect(classic.name, 'Classic');
    expect(
      (classic.view.pan.x, classic.view.pan.y, classic.view.zoom),
      (1.0, 0.5, 0.8158823529411765),
    );
    expect(classic.params, module.defaultPreset.params);
  });
}
