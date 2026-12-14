// Third-party: openai-fk-223, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractals/fk_random_cluster_model.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

class FkRandomClusterView extends StatefulWidget {
  const FkRandomClusterView({
    super.key,
    required this.params,
    required this.boundaryKey,
    required this.view,
    required this.transparent,
    required this.interactive,
  });
  final Map<String, Object> params;
  final GlobalKey? boundaryKey;
  final FractalViewState view;
  final bool transparent;
  final bool interactive;
  @override
  State<FkRandomClusterView> createState() => _FkState();
}

class _FkState extends State<FkRandomClusterView> {
  (int, double, double, int, bool)? _inputs;
  late FkSample _sample;

  @override
  Widget build(BuildContext context) {
    num read(String key, num fallback) {
      final raw = widget.params[key];
      return raw is num && raw.isFinite ? raw : fallback;
    }

    final n = read('size', 8).round().clamp(2, 10);
    final p = read('p', .58).toDouble().clamp(0.0, 1.0);
    final q = read('q', 2).toDouble().clamp(1.0, 4.0);
    final seed = read('seed', 17).round().clamp(0, 9999);
    final wired = widget.params['wired'] == true;
    final inputs = (n, p, q, seed, wired);
    if (_inputs != inputs) {
      _sample = FkSample.draw(n, p, q, seed, wired: wired);
      _inputs = inputs;
    }
    final l = AppLocalizations.of(context)!;
    final boundary = wired ? l.fkWiredLabel : l.fkFreeLabel;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: widget.boundaryKey,
          child: CustomPaint(
            painter: _Bonds(_sample, widget.view, widget.transparent),
          ),
        ),
        if (widget.interactive)
          Align(
            alignment: const Alignment(0, .62),
            child: Semantics(
              liveRegion: true,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xf2121931),
                ),
                child: Text(
                  '$boundary · ${l.fkCount(_sample.count)}\np = ${p.toStringAsFixed(2)}   q = ${q.toStringAsFixed(1)}',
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

class _Bonds extends CustomPainter {
  const _Bonds(this.sample, this.view, this.transparent);
  final FkSample sample;
  final FractalViewState view;
  final bool transparent;
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    if (!transparent)
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = const Color(0xff080e1c),
      );
    final n = sample.size;
    final pan = view.pan;
    final center =
        Offset(size.width / 2, size.height * .45) -
        Offset(pan.x, pan.y) * (size.shortestSide * view.zoom);
    final step =
        math.min(size.width * .92, size.height * .55) *
        view.zoom /
        (n + (sample.wired ? 1.25 : .25));
    final origin = center - const Offset(1, 1) * (step * (n - 1) / 2);
    Offset site(int i) =>
        origin + Offset((i % n).toDouble(), (i ~/ n).toDouble()) * step;
    Color color(int i) => HSVColor.fromAHSV(
      1,
      150 + (sample.clusters[i] * 71 % 162).toDouble(),
      .58,
      .94,
    ).toColor();
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (sample.wired) {
      line
        ..color = const Color(0xffff98ae)
        ..strokeWidth = step * .065;
      canvas.drawRect(
        Rect.fromPoints(origin, site(n * n - 1)).inflate(step),
        line,
      );
      for (var i = 0; i < n; i++) {
        for (final (index, dir) in [
          (i, const Offset(0, -1)),
          (n * (n - 1) + i, const Offset(0, 1)),
          (i * n, const Offset(-1, 0)),
          ((i + 1) * n - 1, const Offset(1, 0)),
        ]) {
          canvas.drawLine(site(index), site(index) + dir * step, line);
        }
      }
    }
    for (var i = 0; i < sample.edges.length; i++) {
      final (a, b) = sample.edges[i];
      if (!sample.open[i]) continue;
      canvas.drawLine(
        site(a),
        site(b),
        line
          ..color = color(a)
          ..strokeWidth = step * .135,
      );
    }
    final dot = Paint();
    for (var i = 0; i < n * n; i++) {
      canvas.drawCircle(site(i), step * .137, dot..color = color(i));
    }
    for (final loop in sample.loops) {
      final highlight = loop == sample.loops.first;
      final path = Path()
        ..addPolygon([
          for (final (x, y) in loop)
            origin + Offset(x.toDouble(), y.toDouble()) * (step / 4),
        ], true);
      line
        ..color = highlight ? const Color(0xffffd072) : const Color(0xff7489aa)
        ..strokeWidth = step * (highlight ? .06 : .026);
      canvas.drawPath(path, line);
    }
  }

  @override
  bool shouldRepaint(_Bonds old) =>
      old.sample != sample ||
      old.view != view ||
      old.transparent != transparent;
}
