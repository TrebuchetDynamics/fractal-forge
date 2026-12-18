import 'dart:io';
import 'dart:math';

import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

const _phi = 1.6180339887;

/// `fibWordDigit` in fibonacci_word_gpu.frag.
int fibWordDigit(int n) =>
    2 + (n * _phi).floor() - ((n + 1) * _phi).floor();

/// The loop in `main` of fibonacci_word_gpu.frag: the start of each segment,
/// then the end of the last one.
List<Point<int>> shaderPath(int segments) {
  var pos = const Point(0, 0);
  var dir = const Point(1, 0);
  var even = false;
  final path = [pos];
  for (var i = 0; i < segments; i++) {
    final n = i + 1;
    pos += dir;
    path.add(pos);
    if (fibWordDigit(n) == 0) {
      dir = even ? Point(-dir.y, dir.x) : Point(dir.y, -dir.x);
    }
    even = !even;
  }
  return path;
}

/// Reference: the word from the substitution 0 -> 01, 1 -> 0, then the
/// odd-even drawing rule with angles, not with the shader's vector swaps.
List<Point<int>> referencePath(int segments) {
  var word = '0';
  while (word.length < segments) {
    word = word.split('').map((d) => d == '0' ? '01' : '0').join();
  }
  var x = 0, y = 0, quarterTurns = 0;
  final path = [const Point(0, 0)];
  for (var position = 1; position <= segments; position++) {
    x += cos(quarterTurns * pi / 2).round();
    y += sin(quarterTurns * pi / 2).round();
    path.add(Point(x, y));
    if (word[position - 1] == '0') {
      quarterTurns += position.isEven ? 1 : -1;
    }
  }
  return path;
}

void main() {
  final source = File('shaders/ifs_and_geometric/fibonacci_word_gpu.frag')
      .readAsStringSync();

  test('the shader path is the Fibonacci word fractal', () {
    const segments = 610;
    final path = shaderPath(segments);
    expect(path, referencePath(segments));
    // The path does not cross or touch itself.
    expect(path.toSet(), hasLength(segments + 1));
    // The figure constants in the shader frame exactly this path.
    final xs = path.map((p) => p.x), ys = path.map((p) => p.y);
    expect((xs.reduce(min), xs.reduce(max)), (0, 69));
    expect((ys.reduce(min), ys.reduce(max)), (-29, 0));
  });

  test('the shader pins the rule, the figure frame and a plain backdrop', () {
    expect(source, contains('const int MAX_SEGMENTS = 610;'));
    expect(source, contains('const vec2 FIGURE_CENTRE = vec2(34.5, -14.5);'));
    expect(source, contains('const float FIGURE_UNIT = 1.2 / 69.0;'));
    expect(
      source,
      contains('return 2.0 + floor(n * PHI) - floor((n + 1.0) * PHI);'),
    );
    expect(
      source,
      contains('dir = even > 0.5 ? vec2(-dir.y, dir.x) : vec2(dir.y, -dir.x);'),
    );
    // No colour bands and no weave behind the curve.
    expect(source, isNot(contains('backgroundWeave')));
    expect(source, isNot(contains('band')));
    expect(source, contains('vec3(0.012, 0.014, 0.022)'));
  });

  test('the default view frames the whole curve and Classic keeps the old one',
      () {
    final module = ModuleRegistry().byId('fibonacci_word');
    final view = module.defaultPreset.view;
    expect((view.pan.x, view.pan.y, view.zoom), (0.0, 0.0, 0.8));
    // The figure is 1.2 units wide; the shorter window side shows 1 / zoom.
    expect(1.2, lessThan(1 / view.zoom));
    final classic = module.builtInPresets.first.view;
    expect(module.builtInPresets.first.name, 'Classic');
    expect((classic.pan.x, classic.pan.y, classic.zoom), (0.2, 0.0, 0.4));
  });
}
