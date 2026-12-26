// Third-party: wolfram-rule-30, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:typed_data';

import '../fractal_module.dart';
import '../param_reader.dart';
import 'coupled_logistic_lattice.dart';

/// Shared shader retained for the two closed forms.
const elementaryCaShader =
    'shaders/cellular_and_stochastic/wolfram_rule30_gpu.frag';

// CPU requests carry only the catalog ID, not the shader or preset.
const _defaults = {
  'wolfram_rule30': 30,
  'rule90_linear_ca': 90,
  'rule150_linear_ca': 150,
};

/// Resolve the selected rule for a CPU request, which has no module object.
int? elementaryCaRule(String moduleId, Map<String, Object> params) {
  final fallback = _defaults[moduleId];
  return fallback == null
      ? null
      : readInt(params, 'rule', fallback).clamp(0, 255);
}

/// Select the finite raster for a live rule, including edits to linear presets.
bool usesElementaryCaGrid(
  String moduleId,
  Map<String, Object> params, {
  String? shaderAsset,
}) {
  if (shaderAsset != null && shaderAsset != elementaryCaShader) return false;
  final rule = elementaryCaRule(moduleId, params);
  return rule != null && rule != 90 && rule != 150;
}

/// Finite history of a single seed with a spatially uniform exterior.
final class ElementaryCaGrid {
  static final _cache = <(int, int), ElementaryCaGrid>{};

  /// Retain both compare panes across changes of camera and palette.
  static ElementaryCaGrid forParams(
    Map<String, Object> params, {
    int? iterations,
  }) {
    return forRule(
      readInt(params, 'rule', 30),
      iterations ?? readInt(params, 'iterations', 240),
    );
  }

  /// Also serve the linear CPU point fallback without a map per sample.
  static ElementaryCaGrid forRule(int rule, int rows) {
    rule = rule.clamp(0, 255);
    rows = rows.clamp(1, 500);
    final key = (rule, rows);
    final grid = _cache.remove(key) ?? ElementaryCaGrid._(rule, rows);
    if (_cache.length == 2) _cache.remove(_cache.keys.first);
    return _cache[key] = grid;
  }

  /// Number of rows, including the seed.
  final int rows;
  final Uint8List _cells, _outside;

  // Row n has 2n+1 cells and starts at n². Outside it, the only possible
  // neighbourhoods are 000 and 111, even when the background alternates.
  ElementaryCaGrid._(int rule, this.rows)
    : _cells = Uint8List(rows * rows),
      _outside = Uint8List(rows) {
    _cells[0] = 1;
    for (var n = 1; n < rows; n++) {
      _outside[n] = (rule >> (7 * _outside[n - 1])) & 1;
      for (var x = -n; x <= n; x++) {
        final index =
            4 * at(n - 1, x - 1) + 2 * at(n - 1, x) + at(n - 1, x + 1);
        _cells[n * n + n + x] = (rule >> index) & 1;
      }
    }
  }

  /// State at signed cell [x] in row [n].
  int at(int n, int x) => x.abs() > n ? _outside[n] : _cells[n * n + n + x];
}

/// Time-zero elementary CA raster in the shader's pixel-centre coordinates.
final class ElementaryCaFrame implements LatticeRaster {
  ElementaryCaFrame(
    Map<String, Object> params,
    this.panX,
    this.panY,
    this.zoom, {
    int? iterations,
    this.transparent = false,
  }) : grid = ElementaryCaGrid.forParams(params, iterations: iterations),
       scheme = readInt(params, 'colorScheme', 0).clamp(0, 63);

  /// Freeze the live camera and export transparency before asynchronous work.
  factory ElementaryCaFrame.fromState(FractalRenderState state) =>
      ElementaryCaFrame(
        state.params,
        state.view.pan.x,
        state.view.pan.y,
        state.view.zoom,
        transparent: state.transparentBackground,
      );

  final ElementaryCaGrid grid;
  final double panX, panY, zoom;
  final int scheme;
  final bool transparent;

  @override
  Object get renderKey => (grid, scheme, panX, panY, zoom, transparent);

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
    final pixels = Uint32List(cols * rows);
    final scale = math.min(width, height);
    double position(int pixel, int extent, double pan) =>
        (pixel + .5 - extent / 2) / scale / math.max(1e-6, zoom) + pan + .5;
    final xs = List.generate(
      cols,
      (x) => position(x + x0, width, panX) * grid.rows,
    );
    final palette = LatticePalette(scheme);
    final dead = transparent ? 0 : palette.background;
    for (var y = 0; y < rows; y++) {
      final row = (position(y + y0, height, panY) % 1) * grid.rows;
      final n = row.floor().clamp(0, grid.rows - 1);
      final yEdge = (row - n - .5).abs();
      for (var x = 0; x < cols; x++) {
        final cell = xs[x].floor();
        if (grid.at(n, cell) == 0) {
          pixels[y * cols + x] = dead;
          continue;
        }
        final edge = math.max(yEdge, (xs[x] - cell - .5).abs());
        final u = ((edge - .42) / .08).clamp(0.0, 1.0);
        final detail = 1 - u * u * (3 - 2 * u);
        pixels[y * cols + x] = palette.color(
          n / grid.rows + cell * .001 + .06 * detail,
          detail: detail,
        );
      }
    }
    return pixels.buffer.asUint8List();
  }
}
