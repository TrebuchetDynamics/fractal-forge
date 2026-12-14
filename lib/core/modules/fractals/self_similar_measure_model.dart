// Third-party: openai-measure-148, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

/// The affine map (rate * x + shift) / 12 with a relative branch weight.
typedef MeasureBranch = ({int rate, int shift, int weight});

/// Finite convolution of affine maps. Integer keys distinguish genuine
/// coincidences from nearby atoms that merely land in the same screen bin.
final class SelfSimilarMeasure {
  late final Map<(int, int), int> masses;
  late final int total;
  late final int denominator;
  late final double dimension;
  late final bool hasCoincidences;
  late final double lower;
  late final double upper;

  /// Images of the invariant hull for the first four generations.
  final intervals = <List<(double, double)>>[];

  SelfSimilarMeasure(List<MeasureBranch> branches, {int depth = 7}) {
    if (branches.length > 3 ||
        depth < 1 ||
        depth > 8 ||
        branches.any(
          (b) =>
              b.rate.abs() >= 12 ||
              b.shift.abs() > 12 ||
              b.weight < 0 ||
              b.weight > 10,
        )) {
      throw ArgumentError('Invalid affine measure or depth');
    }
    final active = branches.where((b) => b.weight > 0).toList();
    if (active.isEmpty) throw ArgumentError('A positive weight is required');

    // Each extreme is the image of an extreme. Following those choices
    // either fixes an endpoint or alternates between the two endpoints.
    final endpoints = <double>[];
    for (final a in active) {
      final fixed = a.shift / (12 - a.rate);
      endpoints.add(fixed);
      for (final b in active) {
        // A shared fixed point already accounts for both images. Compare
        // exactly so roundoff cannot widen a singleton hull.
        if (a.shift * (12 - b.rate) == b.shift * (12 - a.rate)) continue;
        endpoints.add((b.rate * fixed + b.shift) / 12);
        endpoints.add(
          (12 * a.shift + a.rate * b.shift) / (144 - a.rate * b.rate),
        );
      }
    }
    lower = endpoints.reduce(math.min);
    upper = endpoints.reduce(math.max);

    // At most 3^8 words and total mass 30^8, exact even on the web.
    var level = {(1, 0): 1};
    var scale = 1;
    var words = 1;
    for (var i = 0; i < depth; i++) {
      final next = <(int, int), int>{};
      for (final entry in level.entries) {
        final (r, t) = entry.key;
        for (final b in active) {
          final key = (b.rate * r, b.rate * t + b.shift * scale);
          next[key] = (next[key] ?? 0) + entry.value * b.weight;
        }
      }
      level = next;
      scale *= 12;
      words *= active.length;
      if (i < 4) {
        intervals.add([
          for (final (r, t) in level.keys)
            (
              ((r < 0 ? upper : lower) * r + t) / scale,
              ((r < 0 ? lower : upper) * r + t) / scale,
            ),
        ]);
      }
    }
    masses = Map.unmodifiable(level);
    total = level.values.reduce((a, b) => a + b);
    denominator = scale;
    hasCoincidences = level.length < words;

    // Maps fixing the same point commute: only the counts of each branch
    // matter, so entropy grows sublinearly even with distinct slopes.
    if (lower == upper) {
      dimension = 0;
      return;
    }

    final sum = active.fold(0, (s, b) => s + b.weight);
    var chi = 0.0;
    for (final b in active) {
      chi -= b.weight / sum * math.log(b.rate.abs() / 12);
    }
    var entropy = 0.0;
    for (final mass in level.values) {
      final p = mass / total;
      entropy -= p * math.log(p);
    }
    // A positive probability of a constant map gives an atomic measure.
    dimension = chi.isInfinite ? 0 : math.min(1.0, entropy / (depth * chi));
  }

  /// Project the midpoint of each cylinder onto the visible interval.
  /// The final bin includes the right endpoint. Divide by total for mass.
  List<int> histogram(int bins, {double start = 0, double end = 1}) {
    final counts = List.filled(bins, 0);
    final center = (lower + upper) / 2;
    for (final entry in masses.entries) {
      final (r, t) = entry.key;
      final x = lower == upper ? center : (r * center + t) / denominator;
      if (x < start || x > end) continue;
      final i = ((x - start) * bins / (end - start)).floor();
      counts[math.min(i, bins - 1)] += entry.value;
    }
    return counts;
  }
}
