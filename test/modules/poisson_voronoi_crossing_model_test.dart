import 'package:flutter_fractals/core/modules/fractals/poisson_voronoi_crossing_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final strips = VoronoiWindow(const [
    (site: Offset(.1, .5), mark: .1),
    (site: Offset(.5, .5), mark: .75),
    (site: Offset(.9, .5), mark: .4),
  ]);

  test(
    'shared bisectors at x=.3 and .7 give a three-cell crossing at equality',
    () {
      expect(strips.neighbors, [
        {1},
        {0, 2},
        {1},
      ]);
      final crossing = strips.explore(.75);
      expect(crossing.status, CrossingStatus.found);
      expect(crossing.path, [0, 1, 2]);
      expect(strips.left, {0});
      expect(strips.right, {2});
      expect(crossing.clusters.toSet(), hasLength(1));
    },
  );

  test('separate occupied intervals along the border cannot jump a gap', () {
    final state = strips.explore(.5);
    expect(state.status, CrossingStatus.absent);
    expect(state.path, isEmpty);
    expect(state.clusters[0], isNot(state.clusters[2]));
    expect(state.clusters[1], isNull);
  });

  test(
    'four cells meeting at one central vertex are not diagonal neighbors',
    () {
      final square = VoronoiWindow(const [
        (site: Offset(.25, .25), mark: .1),
        (site: Offset(.75, .25), mark: .9),
        (site: Offset(.25, .75), mark: .9),
        (site: Offset(.75, .75), mark: .1),
      ]);
      expect(square.neighbors[0], {1, 2});
      expect(square.explore(.5).status, CrossingStatus.absent);
    },
  );

  test('cutoff and exhaustion are distinct even on the last budgeted step', () {
    expect(strips.explore(1, budget: 2).status, CrossingStatus.capped);
    expect(strips.explore(1, budget: 3).status, CrossingStatus.found);
    expect(strips.explore(.1, budget: 1).status, CrossingStatus.absent);
  });

  test(
    'one seeded window retains geometry and marks throughout the p sweep',
    () {
      final window = VoronoiWindow.seeded(17);
      final replay = VoronoiWindow.seeded(17);
      expect(window.cells, isNotEmpty);
      expect(window.cells, replay.cells);
      expect(window.sites, replay.sites);
      expect(window.sites, isNot(VoronoiWindow.seeded(18).sites));
      var previous = <int>{};
      for (var i = 0; i <= 100; i++) {
        final state = window.explore(i / 100);
        final occupied = {
          for (var j = 0; j < state.clusters.length; j++)
            if (state.clusters[j] != null) j,
        };
        expect(occupied.containsAll(previous), isTrue);
        previous = occupied;
      }
      expect(previous.length, window.cells.length);
      expect(window.cells, isNotEmpty);
      expect(window.cells, replay.cells);
      expect(window.sites, replay.sites);
    },
  );
}
