// Third-party: openai-ust-231, wilson-tree-walk, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

/// Wilson's algorithm on the finite square grid with free boundaries.
/// A committed parent points one edge closer to the root. Uncommitted
/// vertices stay at -1 even while they are on the loop-erased trail.
final class WilsonWalk {
  final int side;
  final int root;
  final int budget;
  final math.Random _random;
  final List<int> _parent;
  final trail = <int>[];
  int steps = 0;
  int _start = 0;

  WilsonWalk({
    required this.side,
    required this.root,
    required int seed,
    this.budget = 50000,
  }) : _random = math.Random(seed),
       _parent = List.filled(side * side, -1) {
    _parent[root] = root;
    _startWalk();
  }

  bool get complete => _start == _parent.length;
  bool get capped => !complete && steps >= budget;

  Iterable<(int, int)> get edges sync* {
    for (var i = 0; i < _parent.length; i++) {
      if (_parent[i] >= 0 && i != root) yield (i, _parent[i]);
    }
  }

  List<int> path(int vertex) {
    if (_parent[vertex] == -1) return [];
    return [for (var v = vertex; v != root; v = _parent[v]) v, root];
  }

  void _startWalk() {
    while (!complete && _parent[_start] >= 0) {
      _start++;
    }
    if (!complete) trail.add(_start);
  }

  /// Exactly one random neighbor choice. A cap preserves the partial state
  /// instead of drawing a replacement sample conditioned on quick completion.
  void step() {
    if (complete || capped) return;
    final v = trail.last;
    final choices = [
      if (v >= side) v - side,
      if (v % side < side - 1) v + 1,
      if (v + side < _parent.length) v + side,
      if (v % side > 0) v - 1,
    ];
    final next = choices[_random.nextInt(choices.length)];
    steps++;
    if (_parent[next] != -1) {
      var parent = next;
      for (final child in trail.reversed) {
        _parent[child] = parent;
        parent = child;
      }
      trail.clear();
      _startWalk();
      return;
    }
    final index = trail.indexOf(next);
    if (index == -1) {
      trail.add(next);
    } else {
      trail.removeRange(index + 1, trail.length);
    }
  }

  void finish() {
    while (!complete && !capped) {
      step();
    }
  }
}
