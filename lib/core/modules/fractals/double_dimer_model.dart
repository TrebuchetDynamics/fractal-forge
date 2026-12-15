// Third-party: openai-dimer-226, see THIRD_PARTY_NOTICES.md
import 'dart:math';

/// Two perfect matchings, represented by the partner of each row-major
/// vertex. Shared edges are stored once and excluded from the simple cycles.
final class DoubleDimer {
  final int side;
  final List<int> a;
  final List<int> b;
  final doubled = <(int, int)>[];
  final loops = <({List<int> vertices, int depth})>[];

  DoubleDimer(this.side, this.a, this.b) {
    final seen = <int>{};
    final cycles = <List<int>>[];
    for (var i = 0; i < a.length; i++) {
      if (a[i] == b[i]) {
        if (i < a[i]) doubled.add((i, a[i]));
        continue;
      }
      if (seen.contains(i)) continue;
      var v = i;
      final cycle = <int>[];
      do {
        seen.add(v);
        cycle.add(v);
        v = cycle.length.isOdd ? a[v] : b[v];
      } while (v != i);
      cycles.add(cycle);
    }
    for (final cycle in cycles) {
      final depth = cycles
          .where((other) => other != cycle && _contains(other, cycle.first))
          .length;
      loops.add((vertices: cycle, depth: depth));
    }
  }

  // Disjoint grid cycles cannot share a vertex. Count vertical sides hit
  // by a rightward ray, including only the lower end of each y interval.
  bool _contains(List<int> cycle, int vertex) {
    final x = vertex % side, y = vertex ~/ side;
    var inside = false;
    var prev = cycle.last;
    for (final v in cycle) {
      if ((v ~/ side > y) != (prev ~/ side > y) && v % side > x) {
        inside = !inside;
      }
      prev = v;
    }
    return inside;
  }

  /// Exact counting on even grids through 8×8. A bit denotes a vertex
  /// already covered by an earlier domino, relative to the current index.
  /// Stop before drawing either rank if the state budget is insufficient.
  static DoubleDimer? sample(int side, int seed, {int budget = 10000}) {
    if (side < 2 || side > 8 || side.isOdd) throw ArgumentError.value(side);
    final n = side * side;
    final counts = <(int, int), int>{};
    int? count(int i, int mask) {
      while (mask.isOdd) {
        i++;
        mask >>= 1;
      }
      if (i == n) return 1;
      final key = (i, mask);
      if (counts.containsKey(key)) return counts[key];
      if (counts.length >= budget) return null;
      counts[key] = 0;
      var sum = 0;
      if (i % side != side - 1 && mask & 2 == 0) {
        final right = count(i + 1, (mask | 2) >> 1);
        if (right == null) return null;
        sum += right;
      }
      if (i + side < n) {
        final down = count(i + 1, (mask | (1 << side)) >> 1);
        if (down == null) return null;
        sum += down;
      }
      return counts[key] = sum;
    }

    final total = count(0, 0);
    if (total == null) return null;
    // Each possible matching occurs exactly once, with horizontal
    // completions ordered before vertical ones at the first uncovered site.
    List<int> unrank(int rank) {
      final partner = List.filled(n, -1);
      var mask = 0;
      for (var i = 0; i < n; i++) {
        if (mask.isEven) {
          final right = i % side != side - 1 && mask & 2 == 0
              ? count(i + 1, (mask | 2) >> 1)!
              : 0;
          final delta = rank < right ? 1 : side;
          if (delta == side) rank -= right;
          partner[i] = i + delta;
          partner[i + delta] = i;
          mask |= 1 << delta;
        }
        mask >>= 1;
      }
      return partner;
    }

    final random = Random(seed);
    return DoubleDimer(
      side,
      unrank(random.nextInt(total)),
      unrank(random.nextInt(total)),
    );
  }
}
