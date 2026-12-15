// Third-party: openai-fk-223, fk-heat-bath, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

/// Row-major vertices, with the right bond before the down bond at each.
class FkSample {
  FkSample(this.size, List<bool> bonds, {required this.wired})
    : open = List.unmodifiable(bonds) {
    if (size < 2 || size > 10 || open.length != 2 * size * (size - 1)) {
      throw ArgumentError('Expected a square of 2 to 10 sites per side.');
    }
  }

  final int size;
  final bool wired;
  final List<bool> open;
  late final edges = <(int, int)>[
    for (var i = 0; i < size * size; i++) ...[
      if (i % size != size - 1) (i, i + 1),
      if (i + size < size * size) (i, i + size),
    ],
  ];
  late final clusters = _labels(open);
  int get count => clusters.toSet().length;

  double weight(double p, double q) {
    final k = open.where((b) => b).length;
    return (math.pow(p, k) *
            math.pow(1 - p, open.length - k) *
            math.pow(q, count))
        .toDouble();
  }

  List<int> _labels(List<bool> bonds, [int? omit]) {
    final parent = List.generate(size * size, (i) => i);
    int root(int i) {
      while (i != parent[i]) {
        parent[i] = parent[parent[i]];
        i = parent[i];
      }
      return i;
    }

    if (wired) {
      for (var i = 0; i < size; i++) {
        parent[i] = parent[parent.length - 1 - i] = parent[i * size] =
            parent[(i + 1) * size - 1] = 0;
      }
    }
    for (var i = 0; i < edges.length; i++) {
      if (i == omit || !bonds[i]) continue;
      final (a, b) = edges[i];
      parent[root(b)] = root(a);
    }
    return List.generate(parent.length, root);
  }

  double conditional(int i, double p, double q) => _probability(open, i, p, q);

  // Opening a bridge costs a factor of q because it removes one component.
  double _probability(List<bool> bonds, int i, double p, double q) {
    final labels = _labels(bonds, i);
    final (a, b) = edges[i];
    return labels[a] == labels[b] ? p : p / (p + q * (1 - p));
  }

  factory FkSample.draw(
    int size,
    double p,
    double q,
    int seed, {
    required bool wired,
  }) {
    if (size < 2 || size > 10 || !(0 <= p && p <= 1 && 1 <= q && q <= 4)) {
      throw ArgumentError('Invalid lattice size, bond parameter or weight.');
    }
    final rng = math.Random(seed);
    final bonds = List.generate(
      2 * size * (size - 1),
      (_) => rng.nextDouble() < p,
    );
    final start = FkSample(size, bonds, wired: wired);
    if (q == 1 || p == 0 || p == 1) return start;
    // A bounded heat bath. Twelve systematic sweeps do not guarantee mixing.
    for (var sweep = 0; sweep < 12; sweep++) {
      for (var i = 0; i < bonds.length; i++) {
        bonds[i] = rng.nextDouble() < start._probability(bonds, i, p, q);
      }
    }
    return FkSample(size, bonds, wired: wired);
  }

  /// Trace closed medial interfaces between primal sites and dual faces.
  /// In quarter-spacing units, each site and each open bond midpoint owns
  /// a 2×2 tile. Exposed sides pair along open bonds and across closed ones.
  late final List<List<(int, int)>> loops = _trace();

  List<List<(int, int)>> _trace() {
    final tiles = <(int, int)>{
      for (var y = 0; y < size; y++)
        for (var x = 0; x < size; x++) (4 * x, 4 * y),
    };
    for (var i = 0; i < edges.length; i++) {
      if (!open[i]) continue;
      final (a, b) = edges[i];
      tiles.add((2 * (a % size + b % size), 2 * (a ~/ size + b ~/ size)));
    }
    final end = 4 * size;
    if (wired) {
      // A collar joins all boundary vertices outside the sampled bonds.
      for (var i = -4; i <= end; i += 2) {
        tiles.addAll([(i, -4), (i, end), (-4, i), (end, i)]);
        // Leave one dual face between each perimeter bond and the frame.
        if (i % 4 == 0 || i == -2 || i == end - 2) {
          tiles.addAll([(i, -2), (i, end - 2), (-2, i), (end - 2, i)]);
        }
      }
    }
    final next = <(int, int), (int, int)>{};
    for (final (x, y) in tiles) {
      if (!tiles.contains((x, y - 2))) next[(x - 1, y - 1)] = (x + 1, y - 1);
      if (!tiles.contains((x + 2, y))) next[(x + 1, y - 1)] = (x + 1, y + 1);
      if (!tiles.contains((x, y + 2))) next[(x + 1, y + 1)] = (x - 1, y + 1);
      if (!tiles.contains((x - 2, y))) next[(x - 1, y + 1)] = (x - 1, y - 1);
    }
    final result = <List<(int, int)>>[];
    while (next.isNotEmpty) {
      final start = next.keys.first;
      var point = start;
      final loop = <(int, int)>[];
      do {
        loop.add(point);
        point = next.remove(point)!;
      } while (point != start);
      if (!wired || !loop.contains((-5, -5))) result.add(loop);
    }
    return result..sort((a, b) => b.length.compareTo(a.length));
  }
}
