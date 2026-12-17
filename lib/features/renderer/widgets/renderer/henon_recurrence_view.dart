// Third-party: henon-recurrence, see THIRD_PARTY_NOTICES.md
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/henon_recurrence.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

/// Live recurrence plot with its readout outside the captured pixels.
class HenonRecurrenceView extends StatelessWidget {
  const HenonRecurrenceView({
    super.key,
    required this.frame,
    this.boundaryKey,
    this.readoutClearance,
  });

  final HenonRecurrenceFrame frame;
  final GlobalKey? boundaryKey;
  final EdgeInsets? readoutClearance;

  @override
  Widget build(BuildContext context) {
    final grid = frame.grid;
    final l = AppLocalizations.of(context)!;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: boundaryKey,
          child: CustomPaint(painter: frame),
        ),
        if (readoutClearance != null)
          Padding(
            padding: readoutClearance!,
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xee182543),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'ε = ${grid.epsilon.toStringAsFixed(2)} · ${l.catalogParamSamples}: ${HenonRecurrence.orbit.length} · ${l.henonRecurrenceRate}: ${(100 * grid.fraction).toStringAsFixed(2)}%',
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

/// Frozen mask and camera shared by the viewer, thumbnails and image exports.
class HenonRecurrenceFrame extends CustomPainter {
  HenonRecurrenceFrame(FractalRenderState state)
    : grid = HenonRecurrence(state.params['epsilon'] as num? ?? .1),
      _view = state.view,
      _transparent = state.transparentBackground;

  final HenonRecurrence grid;
  final FractalViewState _view;
  final bool _transparent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    if (!_transparent) canvas.drawColor(const Color(0xff091125), BlendMode.src);
    final n = HenonRecurrence.orbit.length;
    final span = size.shortestSide * _view.zoom;
    final pan = _view.pan;
    canvas.translate(
      size.width / 2 - (pan.x + .5) * span,
      size.height / 2 - (pan.y + .5) * span,
    );
    canvas.scale(span / n);
    final paint = Paint()
      ..color = const Color(0xff52e7d4)
      ..isAntiAlias = false;
    // Draw contiguous hits in one row together, with no interpolated edges.
    for (var y = 0; y < n; y++) {
      var x = 0;
      while (x < n) {
        if (!grid.at(y, x)) {
          x++;
          continue;
        }
        final start = x++;
        while (x < n && grid.at(y, x)) {
          x++;
        }
        canvas.drawRect(
          Rect.fromLTWH(
            start.toDouble(),
            y.toDouble(),
            (x - start).toDouble(),
            1,
          ),
          paint,
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(HenonRecurrenceFrame oldDelegate) =>
      grid != oldDelegate.grid ||
      _view != oldDelegate._view ||
      _transparent != oldDelegate._transparent;

  /// Rasterize at the requested size. The caller owns the resulting image.
  Future<ui.Image> image(int width, int height) async {
    final recorder = ui.PictureRecorder();
    paint(Canvas(recorder), Size(width.toDouble(), height.toDouble()));
    final picture = recorder.endRecording();
    try {
      return await picture.toImage(width, height);
    } finally {
      picture.dispose();
    }
  }

  /// Encode the selected frame without reading the current controller again.
  Future<Uint8List> png(int width, int height) async {
    final rendered = await image(width, height);
    try {
      return Uint8List.sublistView(
        (await rendered.toByteData(format: ui.ImageByteFormat.png))!,
      );
    } finally {
      rendered.dispose();
    }
  }
}
