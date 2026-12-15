// Third-party: openai-dimer-226, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractals/double_dimer_model.dart';
import 'package:flutter_fractals/core/modules/fractals/double_dimer_module.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

class DoubleDimerView extends StatefulWidget {
  const DoubleDimerView({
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
  State<DoubleDimerView> createState() => _DimerState();
}

class _DimerState extends State<DoubleDimerView> {
  ({int side, int seed, int budget})? _settings;
  DoubleDimer? _sample;

  @override
  Widget build(BuildContext context) {
    int read(String key, int fallback, int min, int max) {
      final raw = widget.params[key];
      return raw is num && raw.isFinite
          ? raw.clamp(min, max).round()
          : fallback;
    }

    final s = (
      side: read('side', 8, 2, 8) ~/ 2 * 2,
      seed: read('seed', 199, 0, 9999),
      budget: read('budget', 10000, 1, 10000),
    );
    // Layer and camera changes inspect the existing pair.
    if (s != _settings) {
      _sample = DoubleDimer.sample(s.side, s.seed, budget: s.budget);
      _settings = s;
    }
    final sample = _sample;
    final layer = read('layer', 0, 0, 3);
    final l = AppLocalizations.of(context)!;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: widget.boundaryKey,
          child: sample == null
              ? const ColoredBox(color: Color(0xff091125))
              : CustomPaint(
                  painter: _DimerPainter(
                    sample,
                    layer,
                    widget.view,
                    widget.transparent,
                  ),
                ),
        ),
        if (widget.interactive || sample == null)
          Align(
            alignment: sample == null
                ? Alignment.center
                : const Alignment(0, .62),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xf2182543),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                sample == null ? l.dimerCapped : dimerLayerName(l, layer),
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ),
      ],
    );
  }
}

class _DimerPainter extends CustomPainter {
  const _DimerPainter(this.sample, this.layer, this.view, this.transparent);

  final DoubleDimer sample;
  final int layer;
  final FractalViewState view;
  final bool transparent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    if (!transparent) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = const Color(0xff091125),
      );
    }
    final n = sample.side;
    final step =
        math.min(.8 * size.width, .55 * size.height) * view.zoom / (n - 1);
    final pan = view.pan;
    final origin =
        Offset(size.width / 2, size.height * .45) -
        Offset(pan.x, pan.y) * (view.zoom * size.shortestSide) -
        const Offset(1, 1) * (step * (n - 1) / 2);
    Offset point(int i) =>
        origin + Offset((i % n).toDouble(), (i ~/ n).toDouble()) * step;
    final width = (step * .18).clamp(1.5, 10.0);
    final brush = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = width;
    if (layer == 1 || layer == 2) {
      final partner = layer == 1 ? sample.a : sample.b;
      brush.color = layer == 1
          ? const Color(0xff52e7d4)
          : const Color(0xffbe8aff);
      for (var i = 0; i < partner.length; i++) {
        if (i < partner[i]) canvas.drawLine(point(i), point(partner[i]), brush);
      }
    } else {
      if (layer == 0) {
        brush.color = const Color(0xff8694aa);
        for (final (i, j) in sample.doubled) {
          canvas.drawLine(point(i), point(j), brush);
        }
      }
      const colors = [
        Color(0xff58dbda),
        Color(0xffffc75e),
        Color(0xffed80ba),
        Color(0xffb69aff),
      ];
      for (final loop in sample.loops) {
        brush.color = colors[loop.depth];
        final path = Path()
          ..addPolygon(loop.vertices.map(point).toList(), true);
        canvas.drawPath(
          path,
          brush
            ..style = PaintingStyle.stroke
            ..strokeJoin = StrokeJoin.round,
        );
      }
    }
    if (layer != 3) {
      brush.style = PaintingStyle.fill;
      for (var i = 0; i < n * n; i++) {
        brush.color = (i % n + i ~/ n).isEven
            ? Colors.white
            : const Color(0xff141f42);
        canvas.drawCircle(point(i), width * .38, brush);
      }
    }
  }

  @override
  bool shouldRepaint(_DimerPainter old) =>
      old.sample != sample ||
      old.layer != layer ||
      old.view != view ||
      old.transparent != transparent;
}
