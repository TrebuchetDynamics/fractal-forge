import 'dart:io';
import 'dart:math';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

// CPU references of the constructions in the four curve shaders. Each one
// follows the shader's function of the same name step for step.

/// `hilbertCell` in hilbert_curve_gpu.frag.
Point<int> hilbertCell(int d, int order) {
  var x = 0, y = 0, s = 1;
  for (var i = 0; i < order; i++) {
    final q = d % 4;
    final rx = q ~/ 2;
    final ry = (q == 1 || q == 2) ? 1 : 0;
    if (ry == 0) {
      if (rx == 1) {
        x = s - 1 - x;
        y = s - 1 - y;
      }
      (x, y) = (y, x);
    }
    x += s * rx;
    y += s * ry;
    d ~/= 4;
    s *= 2;
  }
  return Point(x, y);
}

/// `hilbertIndex` in hilbert_curve_gpu.frag.
int hilbertIndex(Point<int> cell, int order) {
  var x = cell.x, y = cell.y, d = 0;
  for (var s = 1 << (order - 1); s >= 1; s ~/= 2) {
    final rx = x >= s ? 1 : 0;
    final ry = y >= s ? 1 : 0;
    d += s * s * (ry == 0 ? 3 * rx : 1 + rx);
    x -= s * rx;
    y -= s * ry;
    if (ry == 0) {
      if (rx == 1) {
        x = s - 1 - x;
        y = s - 1 - y;
      }
      (x, y) = (y, x);
    }
  }
  return d;
}

/// `peanoCell` in peano_curve_gpu.frag.
Point<int> peanoCell(int d, int order) {
  var x = 0, y = 0, flipX = 0, flipY = 0;
  var place = pow(9, order - 1).toInt();
  for (var i = 0; i < order; i++) {
    final pair = (d ~/ place) % 9;
    final tx = pair ~/ 3;
    final ty = pair % 3;
    final xd = flipX == 1 ? 2 - tx : tx;
    flipY = (flipY + tx) % 2;
    final yd = flipY == 1 ? 2 - ty : ty;
    flipX = (flipX + ty) % 2;
    x = 3 * x + xd;
    y = 3 * y + yd;
    place ~/= 9;
  }
  return Point(x, y);
}

/// `peanoIndex` in peano_curve_gpu.frag.
int peanoIndex(Point<int> cell, int order) {
  var d = 0, flipX = 0, flipY = 0;
  var place = pow(3, order - 1).toInt();
  for (var i = 0; i < order; i++) {
    final dx = (cell.x ~/ place) % 3;
    final dy = (cell.y ~/ place) % 3;
    final tx = flipX == 1 ? 2 - dx : dx;
    flipY = (flipY + tx) % 2;
    final ty = flipY == 1 ? 2 - dy : dy;
    flipX = (flipX + ty) % 2;
    d = 9 * d + 3 * tx + ty;
    place ~/= 3;
  }
  return d;
}

/// The Heighway dragon by its turns: after segment k, turn left when the bit
/// above the lowest set bit of k is 0, and right when it is 1.
List<Point<int>> dragonVertices(int order) {
  var position = const Point(0, 0);
  var step = const Point(1, 0);
  final vertices = [position];
  for (var k = 1; k <= 1 << order; k++) {
    position += step;
    vertices.add(position);
    final low = k & -k;
    step = (k & (low << 1)) == 0
        ? Point(-step.y, step.x)
        : Point(step.y, -step.x);
  }
  return vertices;
}

/// `dragonEdge` in dragon_curve_gpu.frag: the index of the unit edge a-b on
/// the curve of the given order, or null when the edge is not on it.
int? dragonEdge(Point<int> a, Point<int> b, int order) {
  var index = 0;
  for (var i = 0; i < order; i++) {
    final aEven = (a.x + a.y) % 2 == 0;
    final p = aEven ? a : b;
    final q = aEven ? b : a;
    final v = q - p;
    final u = Point((p.x + p.y) ~/ 2, (p.y - p.x) ~/ 2);
    (Point<int>, Point<int>, int)? next;
    for (final sign in const [1, -1]) {
      final p2 = Point(q.x - sign * v.y, q.y + sign * v.x);
      final w = Point((p2.x + p2.y) ~/ 2, (p2.y - p2.x) ~/ 2);
      final odd = u.y == w.y ? 0 : 1;
      final startsAtU = (u.x + u.y) % 2 == odd;
      final s = startsAtU ? p : p2;
      final e = startsAtU ? p2 : p;
      final cross = (e.x - s.x) * (q.y - s.y) - (e.y - s.y) * (q.x - s.x);
      if ((cross < 0) == (odd == 0)) next = (u, w, startsAtU ? 0 : 1);
    }
    if (next == null) return null;
    index += next.$3 << i;
    a = next.$1;
    b = next.$2;
  }
  return {a, b}.containsAll(const [Point(0, 0), Point(1, 0)]) ? index : null;
}

/// The Tribonacci digits of n, lowest place first (greedy sum of 1, 2, 4, 7…).
List<int> tribonacciDigits(int n) {
  final places = [1, 2, 4];
  while (places.last <= n) {
    places.add(places[places.length - 1] +
        places[places.length - 2] +
        places[places.length - 3]);
  }
  final digits = List.filled(places.length, 0);
  for (var k = places.length - 1; k >= 0; k--) {
    if (n >= places[k]) {
      digits[k] = 1;
      n -= places[k];
    }
  }
  return digits;
}

bool _adjacent(Point<int> a, Point<int> b) =>
    (a.x - b.x).abs() + (a.y - b.y).abs() == 1;

String _shader(String name) =>
    File('shaders/ifs_and_geometric/$name').readAsStringSync();

void main() {
  test('Hilbert order 2 visits 16 cells by edge-adjacent steps', () {
    final cells = [for (var d = 0; d < 16; d++) hilbertCell(d, 2)];
    expect(cells.toSet(), hasLength(16));
    for (var d = 1; d < 16; d++) {
      expect(_adjacent(cells[d - 1], cells[d]), isTrue, reason: 'step $d');
    }
    for (final order in [1, 3, 6]) {
      for (var d = 0; d < 1 << (2 * order); d++) {
        expect(hilbertIndex(hilbertCell(d, order), order), d);
      }
    }
  });

  test('Peano order 1 visits 9 cells by edge-adjacent steps', () {
    final cells = [for (var d = 0; d < 9; d++) peanoCell(d, 1)];
    expect(cells.toSet(), hasLength(9));
    for (var d = 1; d < 9; d++) {
      expect(_adjacent(cells[d - 1], cells[d]), isTrue, reason: 'step $d');
    }
    for (final order in [2, 4]) {
      final count = pow(9, order).toInt();
      var previous = peanoCell(0, order);
      for (var d = 1; d < count; d++) {
        final cell = peanoCell(d, order);
        expect(_adjacent(previous, cell), isTrue, reason: 'order $order, $d');
        expect(peanoIndex(cell, order), d);
        previous = cell;
      }
    }
  });

  test('dragon order 10 has 1,024 unit segments that the fold finds', () {
    final vertices = dragonVertices(10);
    expect(vertices, hasLength(1025));
    final segments = <Set<Point<int>>>[];
    for (var k = 0; k < 1024; k++) {
      expect(_adjacent(vertices[k], vertices[k + 1]), isTrue);
      segments.add({vertices[k], vertices[k + 1]});
      expect(dragonEdge(vertices[k], vertices[k + 1], 10), k);
      expect(dragonEdge(vertices[k + 1], vertices[k], 10), k);
    }
    // No lattice edge is used two times, and no other edge is accepted.
    final keys = {
      for (final s in segments) (s.map((p) => '${p.x},${p.y}').toList()..sort()).join(' '),
    };
    expect(keys, hasLength(1024));
    var accepted = 0;
    for (var x = -14; x <= 24; x++) {
      for (var y = -14; y <= 40; y++) {
        for (final b in [Point(x + 1, y), Point(x, y + 1)]) {
          if (dragonEdge(Point(x, y), b, 10) != null) accepted++;
        }
      }
    }
    expect(accepted, 1024);
  });

  test('Rauzy carry rule counts in the Tribonacci number system', () {
    // The shader keeps the digits of n as a binary number and adds one with
    // the carry "three ones in a row become a one at the next place".
    var packed = 0;
    for (var n = 0; n < 500; n++) {
      final digits = tribonacciDigits(n);
      var expected = 0;
      for (var k = 0; k < digits.length; k++) {
        expected += digits[k] << k;
      }
      expect(packed, expected, reason: 'digits of $n');
      expect(packed.toRadixString(2), isNot(contains('111')));
      final ones = packed.isOdd ? ((packed >> 1).isOdd ? 2 : 1) : 0;
      packed += 1;
      var place = 1 << ones;
      for (var k = 0; k < 4; k++) {
        if ((packed ~/ (2 * place)) % 4 == 3) {
          packed += place;
          place *= 8;
        }
      }
    }
  });

  for (final (id, shader, zoom) in const [
    ('hilbert_curve', 'hilbert_curve_gpu.frag', 0.75),
    ('peano_curve', 'peano_curve_gpu.frag', 0.75),
    ('dragon_curve', 'dragon_curve_gpu.frag', 0.9),
    ('rauzy_fractal', 'rauzy_gpu.frag', 0.9),
  ]) {
    test('$id draws its figure on a plain backdrop, centred', () {
      final source = _shader(shader);
      // The old backdrop: diagonal stripes that hid the figure.
      expect(source, isNot(contains('sin(17.0 * p.x + 11.0 * p.y)')));
      expect(source, contains('uTransparentBg > 0.5'));

      final module = ModuleRegistry().byId(id);
      final view = module.defaultPreset.view;
      expect([view.pan.x, view.pan.y, view.zoom], [0.0, 0.0, zoom]);
      final classic = module.builtInPresets.first;
      expect(classic.id, '$id-classic');
      expect(classic.view.zoom, isNot(zoom));
    });
  }

  test('the shaders name the functions that the references follow', () {
    expect(_shader('hilbert_curve_gpu.frag'),
        allOf(contains('vec2 hilbertCell('), contains('float hilbertIndex(')));
    expect(_shader('peano_curve_gpu.frag'),
        allOf(contains('vec2 peanoCell('), contains('float peanoIndex(')));
    expect(_shader('dragon_curve_gpu.frag'), contains('bool dragonEdge('));
    expect(_shader('rauzy_gpu.frag'), contains('STEP_TWO'));
  });
}
