import 'package:flutter_fractals/core/modules/fractals/double_dimer_model.dart';
import 'package:flutter_test/flutter_test.dart';

(int, int) edge(int a, int b) => a < b ? (a, b) : (b, a);

void main() {
  test(
    'every matching is perfect and loops exhaust all single edges exactly once',
    () {
      for (final side in [2, 4, 6, 8]) {
        for (final seed in [0, 1, 21, 89, 9999]) {
          final pair = DoubleDimer.sample(side, seed)!;
          final multiplicity = <(int, int), int>{};
          final degree = List.filled(side * side, 0);
          for (final partner in [pair.a, pair.b]) {
            expect(partner, hasLength(side * side));
            expect(partner.toSet(), hasLength(side * side));
            for (var i = 0; i < partner.length; i++) {
              final j = partner[i];
              expect(partner[j], i);
              expect(
                (i % side - j % side).abs() + (i ~/ side - j ~/ side).abs(),
                1,
              );
              if (i < j) {
                degree[i]++;
                degree[j]++;
                multiplicity.update((i, j), (v) => v + 1, ifAbsent: () => 1);
              }
            }
          }
          expect(degree, everyElement(2));
          expect(
            pair.doubled,
            unorderedEquals(
              multiplicity.keys.where((e) => multiplicity[e] == 2),
            ),
          );
          final singles = multiplicity.keys
              .where((e) => multiplicity[e] == 1)
              .toSet();
          for (final loop in pair.loops) {
            final vertices = loop.vertices;
            expect(vertices.length.isEven, isTrue);
            expect(vertices.length, greaterThanOrEqualTo(4));
            for (var i = 0; i < vertices.length; i++) {
              expect(
                singles.remove(
                  edge(vertices[i], vertices[(i + 1) % vertices.length]),
                ),
                isTrue,
              );
            }
          }
          expect(singles, isEmpty);
        }
      }
    },
  );

  test('the 4×4 perimeter surrounds the interior 2×2 cycle', () {
    final pair = DoubleDimer(
      4,
      [1, 0, 3, 2, 8, 6, 5, 11, 4, 10, 9, 7, 13, 12, 15, 14],
      [4, 2, 1, 7, 0, 9, 10, 3, 12, 5, 6, 15, 8, 14, 13, 11],
    );
    expect(pair.loops.map((l) => l.vertices.length), [12, 4]);
    expect(pair.loops.map((l) => l.depth), [0, 1]);
  });

  test(
    '2×2 has only horizontal and vertical matchings, with four ordered pairs',
    () {
      final counts = List.filled(4, 0);
      int code(List<int> p) {
        if (p[0] == 1) {
          expect(p, [1, 0, 3, 2]);
          return 0;
        }
        expect(p, [2, 3, 0, 1]);
        return 1;
      }

      for (var seed = 0; seed < 4096; seed++) {
        final pair = DoubleDimer.sample(2, seed)!;
        counts[2 * code(pair.a) + code(pair.b)]++;
      }
      for (final count in counts) {
        expect(count / 4096, closeTo(.25, .04));
      }
    },
  );

  test('insufficient counting budget returns no sample', () {
    expect(DoubleDimer.sample(8, 17, budget: 1), isNull);
  });
}
