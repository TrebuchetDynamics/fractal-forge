import 'dart:math' as math;

import 'package:flutter_fractals/core/modules/fractals/sle_trace_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('zero driving gives the vertical slit to 1e-10 at every tip', () {
    // A numerical limit check only, outside the paper's positive-κ theorem.
    const dt = .003;
    final path = recoverSleTrace(List.filled(320, 0), dt);
    expect(path, hasLength(321));
    for (var i = 0; i < path.length; i++) {
      expect(path[i].dx, closeTo(0, 1e-10));
      expect(path[i].dy, closeTo(2 * math.sqrt(i * dt), 1e-10));
    }
  });

  test(
    'composing the first two slits sends the second tip through the first',
    () {
      // sqrt((1+2i)^2 - 4) = sqrt(-7+4i), on the upper branch.
      final tip = recoverSleTrace([0, 1], 1).last;
      expect(tip.dx, closeTo(math.sqrt((math.sqrt(65) - 7) / 2), 1e-12));
      expect(tip.dy, closeTo(math.sqrt((math.sqrt(65) + 7) / 2), 1e-12));
      final mirrored = recoverSleTrace([0, -1], 1).last;
      expect(mirrored.dx, closeTo(-tip.dx, 1e-12));
      expect(mirrored.dy, closeTo(tip.dy, 1e-12));
    },
  );

  test(
    'all κ and time steps give finite upper-half-plane prefixes through the limit',
    () {
      for (var k = 1; k <= 7; k++) {
        for (var dt = 1; dt <= 10; dt++) {
          for (final seed in [0, 73, 9999]) {
            final trace = seededSleTrace(
              kappa: k,
              steps: 320,
              millis: dt,
              seed: seed,
            );
            expect(trace.length, 321);
            expect(trace.first, Offset.zero);
            expect(trace.skip(1).every((p) => p.isFinite && p.dy > 0), isTrue);
          }
        }
      }
    },
  );

  test('replaying a seed restores the path and a new seed changes it', () {
    List<Offset> run(int seed) =>
        seededSleTrace(kappa: 4, steps: 128, millis: 4, seed: seed);
    expect(run(23), run(23));
    expect(run(23), isNot(run(24)));
  });

  test('halving the time step improves the tip for a shared smooth driver', () {
    Offset endpoint(int n) =>
        recoverSleTrace(List.generate(n, (i) => i / n), 1 / n).last;
    final reference = endpoint(320);
    expect(
      (endpoint(160) - reference).distance,
      lessThan((endpoint(80) - reference).distance),
    );
  });
}
