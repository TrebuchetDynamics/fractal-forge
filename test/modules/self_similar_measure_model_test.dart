import 'dart:math' as math;

import 'package:flutter_fractals/core/modules/fractals/self_similar_measure_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Rates and translations are exact twelfths. Weights are relative masses.
  const left = (rate: 4, shift: 0, weight: 1);
  const right = (rate: 4, shift: 8, weight: 1);

  test('two Cantor levels put equal mass in the four surviving ninths', () {
    final m = SelfSimilarMeasure([left, right], depth: 2);
    expect(m.histogram(9), [1, 0, 1, 0, 0, 0, 1, 0, 1]);
    expect(m.total, 4);
    expect(m.dimension, closeTo(math.log(2) / math.log(3), 1e-12));
  });

  test('relative weights 1 and 3 split mass in the ratio 1:3', () {
    final m = SelfSimilarMeasure([
      left,
      (rate: 4, shift: 8, weight: 3),
    ], depth: 2);
    expect(m.histogram(3), [4, 0, 12]);
    expect(m.total, 16);
  });

  test('identical generators have one atom and zero entropy', () {
    final m = SelfSimilarMeasure([left, left], depth: 3);
    expect(m.masses.values.single, m.total);
    expect(m.dimension, 0);
    expect(m.hasCoincidences, isTrue);
    expect(m.lower, 0);
    expect(m.upper, 0);
  });

  test('different contractions fixing 1/11 still give a single atom', () {
    final m = SelfSimilarMeasure([
      (rate: -10, shift: 2, weight: 1),
      (rate: 1, shift: 1, weight: 1),
    ]);
    expect(m.masses.length, greaterThan(1));
    expect(m.dimension, 0);
    expect(m.lower, 1 / 11);
    expect(m.upper, 1 / 11);
    expect(m.histogram(11)[1], m.total);
  });

  test('a negative rate reflects the heavier half inside the right branch', () {
    final m = SelfSimilarMeasure([
      (rate: 6, shift: 0, weight: 1),
      (rate: -6, shift: 12, weight: 3),
    ], depth: 2);
    expect(m.histogram(4), [1, 3, 9, 3]);
    expect(m.total, 16);
  });

  test(
    'distinct words with identical affine maps share exact integer mass',
    () {
      final m = SelfSimilarMeasure([
        (rate: 6, shift: 0, weight: 1),
        (rate: 6, shift: 3, weight: 2),
        (rate: 6, shift: 6, weight: 3),
      ], depth: 2);
      // f0(f2(x)) = f1(f0(x)) = x/4 + 1/4. Mass is (1*3 + 2*1)/36.
      expect(m.masses[(36, 36)], 5);
      expect(m.masses.length, 7);
      expect(m.total, 36);
      expect(m.hasCoincidences, isTrue);
    },
  );

  test('entropy uses composed probabilities even below the dimension cap', () {
    final m = SelfSimilarMeasure([
      left,
      (rate: 4, shift: 2, weight: 1),
      (rate: 4, shift: 6, weight: 1),
    ], depth: 2);
    // Seven singletons and one doubleton among nine words.
    final entropy = math.log(9) - 2 / 9 * math.log(2);
    expect(m.dimension, closeTo(entropy / (2 * math.log(3)), 1e-12));
  });
}
