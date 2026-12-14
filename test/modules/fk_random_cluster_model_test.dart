import 'dart:math' as math;

import 'package:flutter_fractals/core/modules/fractals/fk_random_cluster_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // A 2×2 grid of vertices has four bonds forming a single cycle.
  const p = .4;
  const q = 2.5;
  for (final wired in [false, true]) {
    test('all 16 square weights, counts and partition sum, wired=$wired', () {
      const r = 1 - p;
      final z = wired
          ? q
          : r * r * r * r * q * q * q * q +
                4 * p * r * r * r * q * q * q +
                6 * p * p * r * r * q * q +
                (4 * p * p * p * r + p * p * p * p) * q;
      var mass = 0.0;
      for (var mask = 0; mask < 16; mask++) {
        final bonds = List.generate(4, (i) => mask & (1 << i) != 0);
        final sample = FkSample(2, bonds, wired: wired);
        // Every proper subset is a forest. Wiring identifies all four sites.
        final open = mask.toRadixString(2).split('1').length - 1;
        final count = wired ? 1 : math.max(1, 4 - open);
        expect(sample.count, count, reason: 'mask $mask');
        final weight = sample.weight(p, q);
        expect(
          weight,
          closeTo(
            math.pow(p, open) * math.pow(r, 4 - open) * math.pow(q, count),
            1e-12,
          ),
        );
        mass += weight / z;
        for (var i = 0; i < 4; i++) {
          final otherThreeOpen = (mask | (1 << i)) == 15;
          expect(
            sample.conditional(i, p, q),
            closeTo(wired || otherThreeOpen ? p : p / (p + r * q), 1e-12),
          );
        }
      }
      expect(mass, closeTo(1, 1e-12));
    });
    test('q=1 uses one independent draw per bond, wired=$wired', () {
      final frequencies = List.filled(16, 0);
      const trials = 4096;
      for (var seed = 0; seed < trials; seed++) {
        final sample = FkSample.draw(2, p, 1, seed, wired: wired);
        final random = math.Random(seed);
        expect(sample.open, List.generate(4, (_) => random.nextDouble() < p));
        frequencies[sample.open.fold<int>(
          0,
          (mask, b) => 2 * mask + (b ? 1 : 0),
        )]++;
      }
      for (var i = 0; i < 16; i++) {
        final k = i.toRadixString(2).split('1').length - 1;
        expect(
          frequencies[i] / trials,
          closeTo(math.pow(p, k) * math.pow(1 - p, 4 - k), .02),
        );
      }
    });
    test('bounded sampler replays and counts isolated sites, wired=$wired', () {
      FkSample draw(double p) => FkSample.draw(10, p, q, 41, wired: wired);
      final a = draw(.57);
      expect(a.open, hasLength(180));
      expect(a.open, draw(.57).open);
      expect(draw(0).count, wired ? 65 : 100);
      expect(draw(1).count, 1);
    });
  }
  test('interfaces surround separated sites and internal faces', () {
    FkSample square(bool open, bool wired) =>
        FkSample(2, List.filled(4, open), wired: wired);
    expect(square(false, false).loops, hasLength(4));
    expect(square(true, false).loops, hasLength(2));
    // Exclude the outside of the wiring ring.
    expect(square(false, true).loops, hasLength(1));
    expect(square(true, true).loops, hasLength(5));
    for (final wired in [false, true]) {
      for (var mask = 0; mask < 16; mask++) {
        final sample = FkSample(
          2,
          List.generate(4, (i) => mask & (1 << i) != 0),
          wired: wired,
        );
        final vertices = <Object>{};
        for (final loop in sample.loops) {
          expect(loop.length, greaterThanOrEqualTo(4));
          for (var i = 0; i < loop.length; i++) {
            expect(vertices.add(loop[i]), isTrue);
            final (x, y) = loop[i];
            final (u, v) = loop[(i + 1) % loop.length];
            expect((x - u).abs() + (y - v).abs(), 2);
          }
        }
      }
    }
  });
}
