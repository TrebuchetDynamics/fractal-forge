// Third-party: openai-voronoi-224, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractals/poisson_voronoi_crossing_model.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

class PoissonVoronoiCrossingView extends StatefulWidget {
  const PoissonVoronoiCrossingView({
    super.key,
    required this.indicatorOffset,
    required this.params,
    required this.boundaryKey,
    required this.view,
    required this.transparent,
    required this.interactive,
  });

  final Offset? indicatorOffset;
  final Map<String, Object> params;
  final GlobalKey? boundaryKey;
  final FractalViewState view;
  final bool transparent;
  final bool interactive;

  @override
  State<PoissonVoronoiCrossingView> createState() => _WindowState();
}

class _WindowState extends State<PoissonVoronoiCrossingView> {
  int? _seed;
  late VoronoiWindow _window;

  @override
  Widget build(BuildContext context) {
    num read(String key, num fallback) {
      final raw = widget.params[key];
      return raw is num && raw.isFinite ? raw : fallback;
    }

    final seed = read('seed', 17).round().clamp(0, 9999);
    if (_seed != seed) {
      _window = VoronoiWindow.seeded(seed);
      _seed = seed;
    }
    final p = read('probability', .6).toDouble().clamp(0.0, 1.0);
    final result = _window.explore(
      p,
      budget: read('budget', 180).round().clamp(1, 180),
    );
    final l = AppLocalizations.of(context)!;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: widget.boundaryKey,
          child: CustomPaint(
            painter: _Cells(_window, result, widget.view, widget.transparent),
          ),
        ),
        if (widget.interactive)
          Align(
            // Use the viewer's status slot above the open parameter sliders.
            alignment: AlignmentDirectional.topStart,
            child: Semantics(
              liveRegion: true,
              child: Container(
                margin: EdgeInsetsDirectional.fromSTEB(
                  widget.indicatorOffset?.dx ?? 12,
                  widget.indicatorOffset?.dy ?? 12,
                  12,
                  0,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xf2121931),
                ),
                child: Text(
                  switch (result.status) {
                    CrossingStatus.found => l.vorFound,
                    CrossingStatus.capped => l.vorCapped,
                    CrossingStatus.absent => l.vorAbsent,
                  },
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Cells extends CustomPainter {
  const _Cells(this.window, this.result, this.view, this.transparent);

  final VoronoiWindow window;
  final Crossing result;
  final FractalViewState view;
  final bool transparent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final bounds = Offset.zero & size;
    if (!transparent) {
      canvas.drawRect(bounds, Paint()..color = const Color(0xff080e1c));
    }
    final side = math.min(size.width * .90, size.height * .56) * view.zoom;
    final pan = view.pan;
    final center =
        Offset(size.width / 2, size.height * .46) -
        Offset(pan.x, pan.y) * (size.shortestSide * view.zoom);
    final rect = Rect.fromCenter(center: center, width: side, height: side);
    Offset screen(Offset p) => rect.topLeft + p * side;
    final route = result.path.toSet();
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..color = const Color(0xff081024);
    final fill = Paint();
    for (var i = 0; i < window.cells.length; i++) {
      final cell = Path()
        ..addPolygon(window.cells[i].map(screen).toList(), true);
      final cluster = result.clusters[i];
      final highlighted = route.contains(i);
      fill.color = highlighted
          ? const Color(0xffffcf70)
          : cluster == null
          ? const Color(0xff222f49)
          : HSVColor.fromAHSV(
              1,
              156 + (cluster * 53 % 126).toDouble(),
              .63,
              .90,
            ).toColor();
      canvas.drawPath(cell, fill);
      canvas.drawPath(cell, edge);
      if (highlighted) {
        canvas.drawCircle(
          screen(window.sites[i].site),
          2.2,
          fill..color = const Color(0xff613916),
        );
      }
    }
    canvas.drawRect(rect, edge..color = const Color(0xffacc6de));
  }

  @override
  bool shouldRepaint(_Cells old) =>
      old.window != window ||
      old.result != result ||
      old.view != view ||
      old.transparent != transparent;
}
