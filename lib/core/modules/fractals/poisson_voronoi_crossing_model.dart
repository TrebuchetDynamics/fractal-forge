// Third-party: openai-voronoi-224, voronoi-half-spaces, poisson-arrivals, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui';

typedef MarkedSite = ({Offset site, double mark});
typedef _Vertex = ({Offset point, int incoming});
typedef Crossing = ({
  CrossingStatus status,
  List<int?> clusters,
  List<int> path,
});

enum CrossingStatus { found, absent, capped }

/// Voronoi cells restricted to the unit square. The mark belongs to the
/// nucleus, so changing p never resamples a site, edge or threshold.
final class VoronoiWindow {
  final List<MarkedSite> sites;
  final cells = <List<Offset>>[];
  final neighbors = <Set<int>>[];
  final left = <int>{};
  final right = <int>{};

  factory VoronoiWindow.seeded(int seed) {
    final random = math.Random(seed);
    // Count exponential arrivals with mean 110 sites per window. Ignore
    // external nuclei and truncate the count to bound the clipping work.
    var time = 0.0;
    var count = 0;
    while (count < 180) {
      time -= math.log(1 - random.nextDouble());
      if (time > 110) break;
      count++;
    }
    return VoronoiWindow([
      for (var i = 0; i < count; i++)
        (
          site: Offset(random.nextDouble(), random.nextDouble()),
          mark: random.nextDouble(),
        ),
    ]);
  }

  VoronoiWindow(this.sites) {
    for (var i = 0; i < sites.length; i++) {
      // Each vertex labels the edge ending there. Negative labels are
      // window boundaries, never graph neighbors.
      var polygon = const <_Vertex>[
        (point: Offset.zero, incoming: -1),
        (point: Offset(1, 0), incoming: -3),
        (point: Offset(1, 1), incoming: -2),
        (point: Offset(0, 1), incoming: -4),
      ];
      for (var j = 0; j < sites.length; j++) {
        if (i == j) continue;
        polygon = _clip(polygon, sites[i].site, sites[j].site, j);
      }
      cells.add([for (final v in polygon) v.point]);
      final adjacent = <int>{};
      var previous = polygon.last.point;
      for (final v in polygon) {
        // Reject vertex-only contact, including roundoff at a common corner.
        if ((v.point - previous).distanceSquared > 1e-24) {
          if (v.incoming == -1) left.add(i);
          if (v.incoming == -2) right.add(i);
          if (v.incoming >= 0) adjacent.add(v.incoming);
        }
        previous = v.point;
      }
      neighbors.add(adjacent);
    }
  }

  // Retain the half-plane closer to a than b. A new entering vertex
  // closes the segment along their shared perpendicular bisector.
  static List<_Vertex> _clip(
    List<_Vertex> input,
    Offset a,
    Offset b,
    int owner,
  ) {
    final midpoint = (a + b) / 2;
    final normal = b - a;
    double side(Offset p) =>
        (p.dx - midpoint.dx) * normal.dx + (p.dy - midpoint.dy) * normal.dy;
    final output = <_Vertex>[];
    var prev = input.last.point;
    var from = side(prev);
    for (final v in input) {
      final to = side(v.point);
      if ((from <= 0) != (to <= 0)) {
        output.add((
          point: prev + (v.point - prev) * (from / (from - to)),
          incoming: from > 0 ? owner : v.incoming,
        ));
      }
      if (to <= 0) output.add(v);
      prev = v.point;
      from = to;
    }
    return output;
  }

  Crossing explore(double probability, {int budget = 180}) {
    // Label every component independently of the path-search budget.
    final clusters = List<int?>.filled(sites.length, null);
    for (var i = 0; i < sites.length; i++) {
      if (sites[i].mark > probability || clusters[i] != null) continue;
      final stack = [i];
      clusters[i] = i;
      while (stack.isNotEmpty) {
        for (final j in neighbors[stack.removeLast()]) {
          if (clusters[j] != null || sites[j].mark > probability) continue;
          clusters[j] = i;
          stack.add(j);
        }
      }
    }

    final queue = [
      for (final i in left)
        if (clusters[i] != null) i,
    ];
    final parent = {for (final i in queue) i: -1};
    for (var head = 0; head < queue.length; head++) {
      if (head >= budget) {
        return (
          status: CrossingStatus.capped,
          clusters: clusters,
          path: <int>[],
        );
      }
      final i = queue[head];
      if (right.contains(i)) {
        final path = <int>[];
        for (var v = i; v != -1; v = parent[v]!) {
          path.add(v);
        }
        return (
          status: CrossingStatus.found,
          clusters: clusters,
          path: path.reversed.toList(),
        );
      }
      for (final j in neighbors[i]) {
        if (clusters[j] == null || parent.containsKey(j)) continue;
        queue.add(j);
        parent[j] = i;
      }
    }
    return (status: CrossingStatus.absent, clusters: clusters, path: <int>[]);
  }
}
