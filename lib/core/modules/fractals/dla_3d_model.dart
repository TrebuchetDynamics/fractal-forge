// Third-party: dla-3d, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

typedef DlaSettings = ({int seed, int sites, int budget});
typedef DlaCell = (int, int, int);

DlaSettings dlaSettings(Map<String, Object> params) {
  int read(String key, int min, int max, int fallback) {
    final v = params[key];
    return v is num && v.isFinite ? v.clamp(min, max).round() : fallback;
  }

  return (
    seed: read('seed', 0, 9999, 19),
    sites: read('sites', 1, 256, 256),
    budget: read('budget', 1, 1000000, 1000000),
  );
}

class DlaCluster {
  final List<DlaCell> cells;
  final int moves;
  final bool truncated;
  DlaCluster(Iterable<DlaCell> occupied, this.moves, int target)
    : cells = List.unmodifiable(occupied),
      truncated = occupied.length < target;
}

const _faces = [
  (1, 0, 0),
  (-1, 0, 0),
  (0, 1, 0),
  (0, -1, 0),
  (0, 0, 1),
  (0, 0, -1),
];
int _radius2(DlaCell p) => p.$1 * p.$1 + p.$2 * p.$2 + p.$3 * p.$3;
DlaCell _add(DlaCell p, DlaCell q) => (p.$1 + q.$1, p.$2 + q.$2, p.$3 + q.$3);

/// Launch on a shell beyond the furthest occupied site. Close to the
/// lattice edge, a diagonal launch stays inside the box and outside the ball.
DlaCell _launch(math.Random rng, int radius2) {
  final r = math.sqrt(radius2);
  final z = rng.nextDouble() * 2 - 1;
  final angle = rng.nextDouble() * 2 * math.pi;
  final xy = math.sqrt(1 - z * z) * (r + 3);
  final p = (
    (xy * math.cos(angle)).round(),
    (xy * math.sin(angle)).round(),
    (z * (r + 3)).round(),
  );
  if (_inside(p)) return p;
  final n = math.min(20, (r / math.sqrt(3)).floor() + 1);
  int signed() => rng.nextBool() ? n : -n;
  return (signed(), signed(), signed());
}

bool _inside(DlaCell p) =>
    p.$1.abs() <= 20 && p.$2.abs() <= 20 && p.$3.abs() <= 20;

/// Cooperatively yield between bounded batches. Only successful runs enter
/// the small geometry cache; camera, viewport and color do not affect growth.
Future<DlaCluster?> growDla(
  DlaSettings input, {
  bool Function()? cancelled,
}) async {
  final rng = math.Random(input.seed);
  final cells = <DlaCell>{(0, 0, 0)};
  final target = input.sites.clamp(1, 256);
  final limit = input.budget.clamp(1, 1000000);
  int radius2 = 0, moves = 0;
  DlaCell? walker;
  while (moves < limit && cells.length < target && radius2 < 1200) {
    if (moves % 4096 == 0) {
      await Future<void>.delayed(Duration.zero);
      if (cancelled?.call() ?? false) return null;
    }
    walker ??= _launch(rng, radius2);
    final next = _add(walker, _faces[rng.nextInt(6)]);
    moves++;
    final d2 = _radius2(next);
    if (!_inside(next) || d2 > radius2 + 16 * math.sqrt(radius2) + 64) {
      walker = null;
      continue;
    }
    if (cells.contains(next)) continue;
    if (_faces.any((face) => cells.contains(_add(next, face)))) {
      cells.add(next);
      radius2 = math.max(radius2, d2);
      walker = null;
    } else {
      walker = next;
    }
  }
  return DlaCluster(cells, moves, target);
}

final _cache = <DlaSettings, DlaCluster>{};
Future<DlaCluster?> dlaCluster(
  DlaSettings settings, {
  bool Function()? cancelled,
}) async {
  final existing = _cache[settings];
  if (existing != null) return existing;
  final result = await growDla(settings, cancelled: cancelled);
  if (result == null || (cancelled?.call() ?? false)) return null;
  if (_cache.length >= 4) _cache.remove(_cache.keys.first);
  return _cache[settings] = result;
}
