import 'dart:io';
import 'dart:math';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

typedef Vec = ({double x, double y});

const _r = 0.38196601;

/// `pentagonVertex` in sierpinski_pentagon_gpu.frag.
Vec pentagonVertex(int i) {
  final a = (i / 5.0) * 6.28318530718 + 3.14159265359 * 0.5;
  return (x: cos(a), y: sin(a));
}

/// `inPentagon` in sierpinski_pentagon_gpu.frag.
bool inPentagon(Vec z) {
  final ax = z.x.abs();
  final e1 = ax * 0.58778525 + z.y * 0.80901699;
  final e2 = ax * 0.95105652 + z.y * -0.30901699;
  return max(max(e1, e2), -z.y) <= 0.80901699;
}

/// The membership loop in `main`: the count of levels that hold [z].
int survived(Vec z, int depth) {
  if (!inPentagon(z)) return -1;
  var count = 0;
  for (var i = 0; i < depth; i++) {
    Vec? w;
    for (var k = 0; k < 5 && w == null; k++) {
      final v = pentagonVertex(k);
      final c = (x: 2.618034 * z.x - 1.618034 * v.x, y: 2.618034 * z.y - 1.618034 * v.y);
      if (inPentagon(c)) w = c;
    }
    if (w == null) break;
    count++;
    z = w;
  }
  return count;
}

/// Copy k of the figure: f(z) = R * z + (1 - R) * v.
Vec copy(Vec z, int k) {
  final v = pentagonVertex(k);
  return (x: _r * z.x + (1 - _r) * v.x, y: _r * z.y + (1 - _r) * v.y);
}

void main() {
  const depth = 5;
  // Points of the set, moved 0.1% towards the centre so that rounding at the
  // boundary cannot decide the result.
  final corners = [
    for (var k = 0; k < 5; k++)
      (x: 0.999 * pentagonVertex(k).x, y: 0.999 * pentagonVertex(k).y),
  ];

  test('the corners are in the set and the centre is not', () {
    for (final corner in corners) {
      expect(survived(corner, depth), depth);
    }
    expect(survived((x: 0, y: 0), depth), 0);
    // Midpoint of an edge of the outer pentagon: between two copies.
    final a = pentagonVertex(0), b = pentagonVertex(1);
    expect(survived((x: 0.4995 * (a.x + b.x), y: 0.4995 * (a.y + b.y)), depth), 0);
  });

  test('each of the five maps sends the set into the set', () {
    for (final corner in corners) {
      for (var k = 0; k < 5; k++) {
        final image = copy(corner, k);
        expect(survived(image, depth), depth, reason: 'copy $k of $corner');
        for (var j = 0; j < 5; j++) {
          expect(survived(copy(image, j), depth), depth);
        }
      }
    }
  });

  test('the set has the area of five copies at each level', () {
    // Level n keeps (5 * R^2)^n of the pentagon: 0.7295 at each level.
    var inside = 0, kept = 0;
    const n = 400;
    for (var i = 0; i < n; i++) {
      for (var j = 0; j < n; j++) {
        final z = (x: -1 + 2 * (i + 0.5) / n, y: -1 + 2 * (j + 0.5) / n);
        final s = survived(z, 2);
        if (s >= 0) inside++;
        if (s == 2) kept++;
      }
    }
    expect(kept / inside, closeTo(pow(5 * _r * _r, 2), 0.01));
  });

  test('the shader pins the inverse map and a plain backdrop', () {
    final source = File(
      'shaders/ifs_and_geometric/sierpinski_pentagon_gpu.frag',
    ).readAsStringSync();
    expect(
      source,
      contains('w = 2.618034 * z - 1.618034 * pentagonVertex(k);'),
    );
    // The old inverse subtracted one vertex too many.
    expect(source, isNot(contains('(z - nearest) * 2.618')));
    // The old backdrop: concentric pentagon rings and vertex glows.
    expect(source, isNot(contains('pentagonField')));
    expect(source, contains('3.0 * px'));
    expect(source, contains('vec3(0.012, 0.014, 0.022)'));
    // Five copies only: Pentaflake has a sixth copy in the middle.
    expect(source, isNot(contains('-z / R')));
  });

  test('the default view is centred and Classic keeps the earlier view', () {
    final module = ModuleRegistry().byId('sierpinski_pentagon');
    final view = module.defaultPreset.view;
    expect((view.pan.x, view.pan.y, view.zoom), (0.0, 0.0, 0.8));
    final classic = module.builtInPresets.first;
    expect(classic.name, 'Classic');
    expect(
      (classic.view.pan.x, classic.view.pan.y, classic.view.zoom),
      (-0.6058823529411765, 0.14352941176470588, 0.7594117647058823),
    );
    expect(classic.params, module.defaultPreset.params);
  });
}
