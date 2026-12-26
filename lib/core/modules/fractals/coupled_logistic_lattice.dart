// Third-party: coupled-logistic-lattice, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:typed_data';

import '../param_reader.dart';

/// Stable catalog and stored-preset identity.
const coupledLogisticId = 'coupled_logistic_map_lattice';

/// One site, with all three inputs taken from the same generation.
double coupledLogisticStep({
  required double left,
  required double center,
  required double right,
  required double r,
  required double coupling,
}) {
  double f(double x) => r * x * (1 - x);
  return (1 - coupling) * f(center) + 0.5 * coupling * (f(left) + f(right));
}

/// Immutable history of a synchronous periodic ring, including seed row zero.
final class CoupledLogisticGrid {
  CoupledLogisticGrid._(this.sites, this.steps, this._values);

  final int sites;
  final int steps;
  final Float64List _values;

  // The original site hash, evaluated once for the fundamental period, not
  // independently on either side of the seam. Dart % 1 is GLSL fract.
  static final _seed = List<double>.generate(
    256,
    (i) => (math.sin(i * 17.17) * 43758.5453) % 1,
    growable: false,
  );
  static final _cache =
      <(List<double>, double, double, int), CoupledLogisticGrid>{};

  /// Keep both Compare panes hot. Otherwise every divider drag evicts the
  /// other grid, retiring both image owners even when no pixels changed.
  static CoupledLogisticGrid forParams(
    Map<String, Object> params, {
    int? iterations,
  }) {
    final r = readDouble(params, 'r', 3.9).clamp(0.0, 4.0);
    final coupling = readDouble(params, 'coupling', .18).clamp(0.0, 1.0);
    final steps = (iterations ?? readInt(params, 'iterations', 160)).clamp(
      1,
      160,
    );
    final key = (_seed, r, coupling, steps);
    final grid =
        _cache.remove(key) ??
        CoupledLogisticGrid.simulate(
          _seed,
          r: r,
          coupling: coupling,
          steps: steps,
        );
    if (_cache.length == 2) _cache.remove(_cache.keys.first);
    _cache[key] = grid;
    return grid;
  }

  /// Small rings use exactly the same double-buffered evolution as the viewer.
  factory CoupledLogisticGrid.simulate(
    List<double> seed, {
    required double r,
    required double coupling,
    required int steps,
  }) {
    final count = RangeError.checkValueInInterval(seed.length, 1, 256);
    RangeError.checkValueInInterval(steps, 0, 160);
    final history = Float64List((steps + 1) * count)..setAll(0, seed);
    var row = Float64List.fromList(seed);
    var next = Float64List(count);
    for (var n = 1; n <= steps; n++) {
      for (var i = 0; i < count; i++) {
        next[i] = coupledLogisticStep(
          left: row[(i - 1) % count],
          center: row[i],
          right: row[(i + 1) % count],
          r: r,
          coupling: coupling,
        );
      }
      history.setAll(n * count, next);
      (row, next) = (next, row);
    }
    return CoupledLogisticGrid._(count, steps, history);
  }

  /// Scalar before any palette or display transform.
  double at(int generation, int site) =>
      _values[generation * sites + site % sites];
}

/// Immutable inputs shared by the two finite-grid viewers and PNG captures.
abstract interface class LatticeRaster {
  /// Identity of the pixels before choosing a viewport size.
  Object get renderKey;

  /// RGBA bytes for a full viewport or a rectangle within it.
  Uint8List rgba(
    int width,
    int height, {
    int x0 = 0,
    int y0 = 0,
    int? w,
    int? h,
  });
}

/// Frozen pixel-center mapping shared by tiles, preview and offscreen captures.
final class LatticeFrame implements LatticeRaster {
  LatticeFrame(
    Map<String, Object> params,
    this.panX,
    this.panY,
    this.zoom, {
    int? iterations,
  }) : grid = CoupledLogisticGrid.forParams(params, iterations: iterations),
       scheme = readInt(params, 'colorScheme', 0).clamp(0, 63);

  final CoupledLogisticGrid grid;
  final double panX, panY, zoom;
  final int scheme;

  int _index(int pixel, int extent, int shortSide, double pan, int count) =>
      (((pixel + .5 - extent / 2) / shortSide / math.max(1e-6, zoom) +
                  pan +
                  .5) *
              count)
          .floor();

  int _site(int x, int w, int h) =>
      _index(x, w, math.min(w, h), panX, grid.sites) % grid.sites;
  int _generation(int y, int w, int h) =>
      _index(y, h, math.min(w, h), panY, grid.steps).clamp(1, grid.steps);

  /// Raw site value at a viewport pixel.
  double sample(int x, int y, int width, int height) =>
      grid.at(_generation(y, width, height), _site(x, width, height));

  @override
  Object get renderKey => (grid, scheme, panX, panY, zoom);

  /// Opaque RGBA: the periodic field covers the full viewport, with no background.
  @override
  Uint8List rgba(
    int width,
    int height, {
    int x0 = 0,
    int y0 = 0,
    int? w,
    int? h,
  }) {
    final cols = w ?? width, rows = h ?? height;
    final sites = List.generate(cols, (x) => _site(x + x0, width, height));
    final pixels = Uint32List(cols * rows);
    final palette = LatticePalette(scheme);
    final colors = Uint32List(grid.sites);
    var last = -1;
    for (var y = 0; y < rows; y++) {
      final row = _generation(y + y0, width, height);
      if (last != row) {
        colors.fillRange(0, colors.length, 0);
        last = row;
      }
      for (var x = 0; x < cols; x++) {
        final i = sites[x];
        if (colors[i] == 0) colors[i] = palette.color(grid.at(row, i));
        pixels[y * cols + x] = colors[i];
      }
    }
    return pixels.buffer.asUint8List();
  }
}

/// Shader cosine palette with optional elementary-cell lighting in linear RGB.
final class LatticePalette {
  LatticePalette(int scheme)
    : _channels = List.generate(3, (i) {
        double a = .5, b = .5, c = 1;
        double d;
        if (scheme < 4) {
          d = const [
            [0.0, .33, .67],
            [.5, .30, 0.0],
            [0.0, .15, .20],
            [0.0, 0.0, 0.0],
          ][scheme][i];
          if (scheme == 2) c = const [1.0, .7, .4][i];
        } else {
          a = .55 + .15 * math.sin((i + 1) * (.37 * scheme + .1));
          b =
              .45 +
              .25 * math.cos(const [1.7, 2.3, 2.9][i] * (.29 * scheme + .2));
          c = 1 + .80 * math.sin(const [.8, 1.3, 1.7][i] * (.11 * scheme + .3));
          d =
              (math.sin(const [12.9898, 78.233, 37.719][i] * (scheme + .5)) *
                  43758.5453) %
              1;
        }
        return (a, b, c, d);
      });

  final List<(double, double, double, double)> _channels;
  static const _dark = [.02, .02, .04];

  static int _srgb(double linear) {
    final x = linear.clamp(0.0, 1.0);
    return (255 *
            (x <= .0031308 ? x * 12.92 : 1.055 * math.pow(x, 1 / 2.4) - .055))
        .round();
  }

  /// Packed opaque background for dead cells.
  int get background =>
      0xff000000 |
      _srgb(_dark[2]) << 16 |
      _srgb(_dark[1]) << 8 |
      _srgb(_dark[0]);

  /// Packed RGBA at palette position [t], with optional cell-edge [detail].
  int color(double t, {double? detail}) {
    int channel(int i) {
      final (a, b, c, d) = _channels[i];
      final x = (a + b * math.cos(6.28318 * (c * (t % 1) + d))).clamp(0.0, 1.0);
      if (detail == null) return _srgb(x);
      final alive = .72 + .28 * detail;
      return _srgb(
        _dark[i] * (1 - alive) + x * alive + const [.06, .07, .10][i] * detail,
      );
    }

    return 0xff000000 | channel(2) << 16 | channel(1) << 8 | channel(0);
  }
}
