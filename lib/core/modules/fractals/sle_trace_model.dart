// Third-party: openai-sle-230, kennedy-sle-slits, box-muller-normal, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui';

/// Left-endpoint samples of √κ B(t), starting at the origin. The time
/// increment is in thousandths, so every increment has variance κ Δt.
List<Offset> seededSleTrace({
  required int kappa,
  required int steps,
  required int millis,
  required int seed,
}) {
  final dt = millis.clamp(1, 10) / 1000;
  final sigma = math.sqrt(kappa.clamp(1, 7) * dt);
  final random = math.Random(seed);
  final driver = <double>[0];
  for (var i = 1; i < steps.clamp(64, 320); i++) {
    // nextDouble excludes 1, keeping the logarithm finite.
    final radius = math.sqrt(-2 * math.log(1 - random.nextDouble()));
    final normal = radius * math.cos(2 * math.pi * random.nextDouble());
    driver.add(driver.last + sigma * normal);
  }
  return recoverSleTrace(driver, dt);
}

/// Recover the tips for piecewise constant driving. Each new tip goes
/// through the previous inverse slit maps in reverse chronological order.
/// The viewer uses at most 320 * 321 / 2 inverse maps per rebuild.
List<Offset> recoverSleTrace(List<double> driver, double dt) {
  final tips = <Offset>[Offset.zero];
  for (var n = 0; n < driver.length; n++) {
    var x = driver[n];
    var y = 0.0;
    for (var i = n; i >= 0; i--) {
      final u = driver[i];
      // u + sqrt((z-u)^2 - 4Δt). Take the root in the upper half-plane,
      // computing the larger component first to avoid cancellation.
      final dx = x - u;
      final re = dx * dx - y * y - 4 * dt;
      final im = 2 * dx * y;
      final magnitude = math.sqrt(re * re + im * im);
      if (re <= 0) {
        y = math.sqrt((magnitude - re) / 2);
        x = u + im / (2 * y);
      } else {
        final root = math.sqrt((magnitude + re) / 2);
        x = u + (im < 0 ? -root : root);
        y = im.abs() / (2 * root);
      }
    }
    tips.add(Offset(x, y));
  }
  return tips;
}
