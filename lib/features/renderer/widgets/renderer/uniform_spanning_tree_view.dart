// Third-party: openai-ust-231, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractals/uniform_spanning_tree_model.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

class UniformSpanningTreeView extends StatefulWidget {
  const UniformSpanningTreeView({
    super.key,
    required this.clearance,
    required this.params,
    required this.boundaryKey,
    this.showControls = true,
    required this.view,
    required this.transparent,
    required this.wrapCanvas,
  });

  final EdgeInsets clearance;
  final Map<String, Object> params;
  final GlobalKey? boundaryKey;

  /// Hide module chrome without changing the underlying canvas or playback.
  final bool showControls;
  final FractalViewState view;
  final bool transparent;
  final Widget Function(Widget, GestureTapUpCallback)? wrapCanvas;

  @override
  State<UniformSpanningTreeView> createState() => _TreeState();
}

class _TreeState extends State<UniformSpanningTreeView> {
  ({int side, int root, int seed, int budget})? _settings;
  late WilsonWalk _walk;
  late int _vertex;

  void _reset() {
    final s = _settings!;
    _walk = WilsonWalk(
      side: s.side,
      root: s.root,
      seed: s.seed,
      budget: s.budget,
    );
  }

  @override
  Widget build(BuildContext context) {
    int read(String key, int fallback, int min, int max) {
      final raw = widget.params[key];
      return raw is num && raw.isFinite
          ? raw.clamp(min, max).round()
          : fallback;
    }

    final n = read('side', 12, 2, 20);
    final root = [
      0,
      n - 1,
      n * n - n,
      n * n - 1,
      (n ~/ 2) * (n + 1),
    ][read('root', 0, 0, 4)];
    final settings = (
      side: n,
      root: root,
      seed: read('seed', 31, 0, 9999),
      budget: read('budget', 50000, 1, 50000),
    );
    if (_settings != settings) {
      _settings = settings;
      _vertex = root == n * n - 1 ? 0 : n * n - 1;
      _reset();
      _walk.finish();
    }
    final l = AppLocalizations.of(context)!;
    final status = _walk.capped
        ? l.treeCapped
        : _walk.complete
        ? l.treeStatus(_vertex, root)
        : l.treeWalking(_walk.steps);
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final view = widget.view;
        // Keep the grid and walk controls between the viewer header and tools.
        final area = widget.clearance.deflateRect(Offset.zero & size);
        if (area.isEmpty) return const SizedBox.shrink();
        final controlsHeight = math.min(96.0, area.height * .4);
        final plotHeight = area.height - controlsHeight;
        final span = math.min(
          area.width * .82,
          math.min(size.height * .56, plotHeight),
        );
        final centerY = math.max(
          area.top + span / 2,
          math.min(size.height * .44, area.bottom - controlsHeight - span / 2),
        );
        final stride = span * view.zoom / (n - 1);
        final pan = view.pan;
        final origin =
            Offset(area.center.dx, centerY) -
            Offset(pan.x, pan.y) * (size.shortestSide * view.zoom) -
            Offset(1, 1) * (stride * (n - 1) / 2);
        void select(TapUpDetails tap) {
          final cell = (tap.localPosition - origin) / stride;
          final col = cell.dx.round(), row = cell.dy.round();
          if (col >= 0 && col < n && row >= 0 && row < n) {
            setState(() => _vertex = row * n + col);
          }
        }

        final canvas = RepaintBoundary(
          key: widget.boundaryKey,
          child: CustomPaint(
            painter: _TreePainter(
              _walk,
              _vertex,
              origin,
              stride,
              widget.transparent,
            ),
          ),
        );
        return Stack(
          fit: StackFit.expand,
          children: [
            widget.wrapCanvas?.call(canvas, select) ?? canvas,
            if (widget.wrapCanvas != null && widget.showControls)
              Positioned.fill(
                left: widget.clearance.left,
                right: widget.clearance.right,
                top: centerY + span / 2 + 8,
                bottom: widget.clearance.bottom,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xf2121931),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              status,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          Wrap(
                            children: [
                              IconButton(
                                tooltip: l.treeReset,
                                icon: const Icon(Icons.replay),
                                color: Colors.white,
                                onPressed: () => setState(_reset),
                              ),
                              IconButton(
                                tooltip: l.treeStep,
                                disabledColor: const Color(0xff8390ab),
                                icon: const Icon(Icons.skip_next),
                                color: const Color(0xff75f5de),
                                onPressed: _walk.capped
                                    ? null
                                    : () => setState(() {
                                        if (_walk.complete) _reset();
                                        _walk.step();
                                      }),
                              ),
                              IconButton(
                                tooltip: l.treeFinish,
                                disabledColor: const Color(0xff8390ab),
                                icon: const Icon(Icons.fast_forward),
                                color: Colors.white,
                                onPressed: _walk.complete || _walk.capped
                                    ? null
                                    : () => setState(_walk.finish),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _TreePainter extends CustomPainter {
  _TreePainter(
    this.walk,
    this.vertex,
    this.origin,
    this.stride,
    this.transparent,
  ) : steps = walk.steps;

  final WilsonWalk walk;
  final int vertex;
  final Offset origin;
  final double stride;
  final bool transparent;
  final int steps;

  @override
  void paint(Canvas canvas, Size size) {
    if (!transparent) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = const Color(0xff091125),
      );
    }
    Offset point(int v) =>
        origin +
        Offset((v % walk.side).toDouble(), (v ~/ walk.side).toDouble()) *
            stride;
    final brush = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = (stride / 7).clamp(1.0, 4.0);
    for (final (v, parent) in walk.edges) {
      brush.color = Color.lerp(
        const Color(0xff9182ff),
        const Color(0xff49cfcc),
        v / (walk.side * walk.side),
      )!;
      canvas.drawLine(point(v), point(parent), brush);
    }
    final route = walk.complete ? walk.path(vertex) : walk.trail;
    brush.color = const Color(0xffffcb64);
    brush.strokeWidth *= 1.55;
    for (var i = 1; i < route.length; i++) {
      canvas.drawLine(point(route[i - 1]), point(route[i]), brush);
    }
    for (var i = 0; i < walk.side * walk.side; i++) {
      canvas.drawCircle(
        point(i),
        (stride / 9).clamp(1.3, 3.6),
        brush..color = const Color(0xffc5dafa),
      );
    }
    canvas.drawCircle(
      point(walk.complete ? vertex : walk.trail.last),
      5,
      brush..color = const Color(0xffffcb64),
    );
    canvas.drawCircle(
      point(walk.root),
      6,
      brush..color = const Color(0xffff709f),
    );
  }

  @override
  bool shouldRepaint(_TreePainter old) =>
      old.walk != walk ||
      old.steps != steps ||
      old.vertex != vertex ||
      old.stride != stride ||
      old.origin != origin ||
      old.transparent != transparent;
}
