// Third-party: openai-sle-230, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractals/sle_trace_model.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

class SleTraceView extends StatefulWidget {
  const SleTraceView({
    super.key,
    required this.params,
    required this.boundaryKey,
    required this.view,
    required this.transparent,
    required this.onReseed,
  });

  final Map<String, Object> params;
  final GlobalKey? boundaryKey;
  final FractalViewState view;
  final bool transparent;
  final ValueChanged<int>? onReseed;

  @override
  State<SleTraceView> createState() => _SleTraceViewState();
}

class _SleTraceViewState extends State<SleTraceView> {
  ({int kappa, int seed, int steps, int millis})? _settings;
  late List<Offset> _points;

  @override
  Widget build(BuildContext context) {
    int read(String key, int fallback, int min, int max) {
      final raw = widget.params[key];
      return raw is num && raw.isFinite
          ? raw.clamp(min, max).round()
          : fallback;
    }

    final s = (
      kappa: read('kappa', 2, 1, 7),
      seed: read('seed', 73, 0, 9999),
      steps: read('steps', 256, 64, 320),
      millis: read('millis', 8, 1, 10),
    );
    if (s != _settings) {
      _points = seededSleTrace(
        kappa: s.kappa,
        seed: s.seed,
        steps: s.steps,
        millis: s.millis,
      );
      _settings = s;
    }
    final l = AppLocalizations.of(context)!;
    final settings = l.sleSettings(s.seed, s.steps);
    final theory = l.sleTheory((1 + s.kappa / 8).toStringAsFixed(3));
    final step = (s.millis / 1000).toStringAsFixed(3);
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: widget.boundaryKey,
          child: CustomPaint(
            painter: _TracePainter(
              _points,
              widget.view,
              widget.transparent,
              s.millis,
            ),
          ),
        ),
        if (widget.onReseed != null)
          Align(
            alignment: const Alignment(0, .57),
            child: FractionallySizedBox(
              widthFactor: .82,
              child: SingleChildScrollView(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$settings\nκ = ${s.kappa} · Δt = $step\n$theory',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xffe0edff),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l.sleReseed,
                      icon: const Icon(
                        Icons.casino_outlined,
                        color: Color(0xff92efe2),
                      ),
                      onPressed: () => widget.onReseed!((s.seed + 1) % 10000),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _TracePainter extends CustomPainter {
  const _TracePainter(this.points, this.view, this.transparent, this.millis);

  final List<Offset> points;
  final FractalViewState view;
  final bool transparent;
  final int millis;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final bounds = Offset.zero & size;
    if (!transparent) {
      canvas.drawRect(
        bounds,
        Paint()
          ..shader = const RadialGradient(
            radius: .9,
            colors: [Color(0xff202351), Color(0xff080d1a)],
          ).createShader(bounds),
      );
    }
    var left = 0.0, right = 0.0, top = 0.0;
    for (final p in points) {
      left = math.min(left, p.dx);
      right = math.max(right, p.dx);
      top = math.max(top, p.dy);
    }
    // Fit at the largest Δt so changes to the time scale remain visible.
    final scale =
        math.min(size.width * .85 / (right - left), size.height * .52 / top) *
        math.sqrt(millis / 10);
    final center = bounds.center;
    final pan = view.pan;
    Offset project(Offset p) {
      final x = (p.dx - (left + right) / 2) * scale - pan.x * size.shortestSide;
      final y = size.height * .16 - p.dy * scale - pan.y * size.shortestSide;
      return center + Offset(x, y) * view.zoom;
    }

    final start = project(points.first);
    final brush = Paint()..color = const Color(0xff4a628a);
    canvas.drawLine(Offset(0, start.dy), Offset(size.width, start.dy), brush);
    brush
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.6;
    var previous = start;
    for (var i = 1; i < points.length; i++) {
      final next = project(points[i]);
      final t = i / (points.length - 1);
      brush.color = t < .5
          ? Color.lerp(const Color(0xffa77afb), const Color(0xff55e5fb), 2 * t)!
          : Color.lerp(
              const Color(0xff55e5fb),
              const Color(0xffffd58a),
              2 * t - 1,
            )!;
      canvas.drawLine(previous, next, brush);
      previous = next;
    }
    canvas.drawCircle(start, 4, brush..color = const Color(0xffb996ff));
    canvas.drawCircle(previous, 9, brush..color = const Color(0x44ffce68));
    canvas.drawCircle(previous, 4, brush..color = const Color(0xffffde87));
  }

  @override
  bool shouldRepaint(_TracePainter old) =>
      old.points != points ||
      old.view != view ||
      old.transparent != transparent;
}
