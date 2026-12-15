// Third-party: openai-measure-148, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractals/self_similar_measure_model.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

class SelfSimilarMeasureView extends StatefulWidget {
  const SelfSimilarMeasureView({
    super.key,
    required this.params,
    required this.view,
    required this.boundaryKey,
    required this.transparent,
    required this.onRebuild,
  });

  final Map<String, Object> params;
  final FractalViewState view;
  final GlobalKey? boundaryKey;
  final bool transparent;
  final VoidCallback? onRebuild;

  @override
  State<SelfSimilarMeasureView> createState() => _MeasureViewState();
}

class _MeasureViewState extends State<SelfSimilarMeasureView> {
  List<MeasureBranch> _branches = [];
  late SelfSimilarMeasure _model;

  void _update({bool force = false}) {
    int read(String key, int fallback, int min, int max) {
      final value = widget.params[key];
      return value is num && value.isFinite
          ? value.clamp(min, max).round()
          : fallback;
    }

    final branches = [
      for (var i = 1; i <= 3; i++)
        (
          rate: read('rate$i', 4, -11, 11),
          shift: read('shift$i', [0, 8, 4][i - 1], -12, 12),
          weight: read('weight$i', i == 3 ? 0 : 1, i == 1 ? 1 : 0, 10),
        ),
    ];
    if (!force && listEquals(_branches, branches)) return;
    _branches = branches;
    _model = SelfSimilarMeasure(branches);
  }

  @override
  void initState() {
    super.initState();
    _update();
  }

  @override
  void didUpdateWidget(SelfSimilarMeasureView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _update();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final figure = l.measureDimension(_model.dimension.toStringAsFixed(3));
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: widget.boundaryKey,
          child: CustomPaint(
            painter: _MeasurePainter(
              _model,
              widget.view.pan.x,
              widget.view.zoom,
              widget.transparent,
            ),
          ),
        ),
        if (widget.onRebuild != null)
          Align(
            alignment: const Alignment(0, .55),
            child: FractionallySizedBox(
              widthFactor: .8,
              child: SingleChildScrollView(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _model.hasCoincidences
                            ? '$figure\n${l.measureOverlap}'
                            : figure,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xffd6e5ff),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l.measureRebuild,
                      icon: const Icon(Icons.refresh, color: Color(0xff8fede4)),
                      onPressed: () {
                        setState(() => _update(force: true));
                        widget.onRebuild!();
                      },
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

class _MeasurePainter extends CustomPainter {
  const _MeasurePainter(this.model, this.pan, this.zoom, this.transparent);

  final SelfSimilarMeasure model;
  final double pan;
  final double zoom;
  final bool transparent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final area = Offset.zero & size;
    if (!transparent) {
      canvas.drawRect(
        area,
        Paint()
          ..shader = const RadialGradient(
            radius: .85,
            colors: [Color(0xff192244), Color(0xff080e1c)],
          ).createShader(area),
      );
    }
    final w = size.width;
    final h = size.height;
    // Map the fitted hull to the same shorter-side camera as the viewer.
    final scale = math.max(.001, model.upper - model.lower) * 1.16;
    final center = (model.upper + model.lower) / 2 + scale * pan;
    final span = scale * w / (size.shortestSide * zoom.clamp(.01, 1e6));
    final start = center - span / 2;
    double px(double x) => (x - start) / span * w;
    final bins = (w / 2).ceil().clamp(1, 2048);
    final counts = model.histogram(bins, start: start, end: start + span);
    final peak = counts.reduce(math.max);
    final brush = Paint();
    final baseline = .57 * h;
    for (var i = 0; i < bins; i++) {
      if (counts[i] == 0) continue;
      final fraction = math.sqrt(counts[i] / peak);
      final x = i * w / bins;
      final bar = Rect.fromLTRB(
        x,
        baseline - h * .30 * fraction,
        x + w / bins,
        baseline,
      );
      brush.shader = const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [Color(0xff7254fe), Color(0xff288cdb), Color(0xff82ffe6)],
      ).createShader(bar);
      canvas.drawRect(bar, brush);
      brush.shader = null;
      brush.color = Color.lerp(
        const Color(0xff5255ad),
        const Color(0xffffcf69),
        fraction,
      )!;
      canvas.drawRect(
        Rect.fromLTWH(x, baseline + 2, w / bins, .035 * h),
        brush,
      );
    }
    for (final (i, level) in model.intervals.indexed) {
      brush.color = Color.lerp(
        const Color(0xff79e3d3),
        const Color(0xff8a77f6),
        i / 3,
      )!;
      for (final (lo, hi) in level) {
        final left = px(lo).clamp(0.0, w);
        final right = px(hi).clamp(0.0, w);
        if (right == 0 || left == w) continue;
        canvas.drawRect(
          Rect.fromLTWH(
            left,
            h * (.625 + .019 * i),
            math.max(1, right - left),
            .011 * h,
          ),
          brush,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_MeasurePainter old) =>
      model != old.model ||
      pan != old.pan ||
      zoom != old.zoom ||
      transparent != old.transparent;
}
