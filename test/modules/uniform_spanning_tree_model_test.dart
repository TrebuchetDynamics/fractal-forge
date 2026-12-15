import 'package:flutter_fractals/core/modules/fractals/uniform_spanning_tree_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every supported grid forms one acyclic nearest-neighbor tree', () {
    for (var side = 2; side <= 20; side++) {
      final n = side * side;
      for (final seed in [0, 17, 4096, 9999]) {
        final root = seed % n;
        final tree = WilsonWalk(side: side, root: root, seed: seed)..finish();
        expect(tree.complete, isTrue, reason: 'side $side, seed $seed');
        final graph = List.generate(n, (_) => <int>{});
        var edges = 0;
        for (final (child, parent) in tree.edges) {
          final dx = (child % side - parent % side).abs();
          final dy = (child ~/ side - parent ~/ side).abs();
          expect(dx + dy, 1);
          graph[child].add(parent);
          graph[parent].add(child);
          edges++;
        }
        expect(edges, n - 1);
        // Traverse the undirected edges independently of the parent links.
        final queue = [root];
        final previous = {root: -1};
        for (var i = 0; i < queue.length; i++) {
          final v = queue[i];
          for (final w in graph[v]) {
            if (w == previous[v]) continue;
            expect(previous.containsKey(w), isFalse);
            previous[w] = v;
            queue.add(w);
          }
        }
        expect(queue.length, n);
        final start = (root + n ~/ 2) % n;
        final path = <int>[];
        for (var v = start; v != -1; v = previous[v]!) {
          path.add(v);
        }
        expect(tree.path(start), path);
      }
    }
  });

  test(
    'a cap stops the same walk and never labels a partial tree complete',
    () {
      final walk = WilsonWalk(side: 4, root: 0, seed: 7, budget: 1)..finish();
      expect(walk.capped, isTrue);
      expect(walk.complete, isFalse);
      expect(walk.steps, 1);
      walk.finish();
      expect(walk.steps, 1);
      expect(walk.edges.length, lessThan(15));
    },
  );

  test('single moves erase loops and replay the same completed tree', () {
    final walk = WilsonWalk(side: 8, root: 0, seed: 31);
    var erased = false;
    while (!walk.complete && !walk.capped) {
      final length = walk.trail.length;
      final edges = walk.edges.length;
      final steps = walk.steps;
      walk.step();
      expect(walk.steps, steps + 1);
      expect(walk.trail.toSet().length, walk.trail.length);
      if (walk.edges.length == edges && walk.trail.length < length)
        erased = true;
    }
    expect(erased, isTrue);
    final direct = WilsonWalk(side: 8, root: 0, seed: 31)..finish();
    expect(walk.edges.toList(), direct.edges.toList());
  });

  test(
    '2×2 grid omits each of the four cycle edges with frequency near 1/4',
    () {
      final omitted = {1: 0, 2: 0, 13: 0, 23: 0};
      for (var seed = 0; seed < 4096; seed++) {
        final tree = WilsonWalk(side: 2, root: 0, seed: seed)..finish();
        final edges = {
          for (final (i, j) in tree.edges) i < j ? 10 * i + j : 10 * j + i,
        };
        final absent = omitted.keys.where((e) => !edges.contains(e)).single;
        expect(edges.length, 3);
        omitted[absent] = omitted[absent]! + 1;
      }
      for (final count in omitted.values) {
        expect(count / 4096, closeTo(.25, .04));
      }
    },
  );
}
