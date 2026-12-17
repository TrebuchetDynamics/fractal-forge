// Third-party: dla-3d, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/dla_3d_model.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:vector_math/vector_math_64.dart' show Matrix3, Vector3;

/// A numeric snapshot is independent of subsequent controller changes.
class DlaFrame {
  DlaFrame(FractalRenderState state)
    : settings = dlaSettings(state.params),
      view = state.view,
      transparent = state.transparentBackground;
  final DlaSettings settings;
  final FractalViewState view;
  final bool transparent;

  Future<ui.Image> image(int width, int height) async {
    final cluster = (await dlaCluster(settings))!;
    final recorder = ui.PictureRecorder();
    DlaPainter(
      cluster,
      view,
      transparent,
    ).paint(Canvas(recorder), Size(width.toDouble(), height.toDouble()));
    final picture = recorder.endRecording();
    try {
      return await picture.toImage(width, height);
    } finally {
      picture.dispose();
    }
  }

  Future<Uint8List> png(int width, int height) async {
    final img = await image(width, height);
    try {
      return Uint8List.sublistView(
        (await img.toByteData(format: ui.ImageByteFormat.png))!,
      );
    } finally {
      img.dispose();
    }
  }
}

class Dla3DView extends StatefulWidget {
  const Dla3DView({
    super.key,
    required this.frame,
    required this.boundaryKey,
    this.readoutClearance,
  });
  final DlaFrame frame;
  final GlobalKey? boundaryKey;
  final EdgeInsets? readoutClearance;
  @override
  State<Dla3DView> createState() => _DlaState();
}

class _DlaState extends State<Dla3DView> {
  DlaCluster? cluster;
  int _generation = 0;
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(Dla3DView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.frame.settings != widget.frame.settings) _load();
  }

  Future<void> _load() async {
    cluster = null;
    final generation = ++_generation;
    bool stale() => !mounted || generation != _generation;
    final result = await dlaCluster(widget.frame.settings, cancelled: stale);
    if (!stale() && result != null) setState(() => cluster = result);
  }

  @override
  Widget build(BuildContext context) {
    final sample = cluster;
    if (sample == null) return const Center(child: CircularProgressIndicator());
    final f = widget.frame;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          key: widget.boundaryKey,
          child: CustomPaint(
            painter: DlaPainter(sample, f.view, f.transparent),
          ),
        ),
        if (widget.readoutClearance case final clearance?)
          Padding(
            padding: clearance,
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xed122135),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Text(
                  '${sample.cells.length} / ${f.settings.sites} · ${sample.truncated ? AppLocalizations.of(context)!.dlaTruncated : AppLocalizations.of(context)!.dlaSites}',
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

/// Orthographic projection with a fixed scale for all orientations of a cluster.
class DlaPainter extends CustomPainter {
  const DlaPainter(this.cluster, this.view, this.transparent);
  final DlaCluster cluster;
  final FractalViewState view;
  final bool transparent;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    if (!transparent) canvas.drawColor(const Color(0xff081226), BlendMode.src);
    final a = view.rotation;
    final rotation = Matrix3.rotationZ(a.z)
      ..multiply(Matrix3.rotationY(a.y))
      ..multiply(Matrix3.rotationX(a.x));
    final points = <Vector3>[];
    double extent = 1;
    for (final (x, y, z) in cluster.cells) {
      final p = Vector3(x.toDouble(), y.toDouble(), z.toDouble());
      extent = math.max(extent, p.length);
      points.add(rotation.transform(p));
    }
    points.sort((a, b) => a.z.compareTo(b.z));
    final step = .46 * size.shortestSide * view.zoom / (extent + .55);
    // The shared 3D gesture handler pans a world XY target, six units high.
    final pan = view.pan;
    final target = rotation.transform(Vector3(pan.x, pan.y, 0));
    final center =
        size.center(Offset.zero) -
        Offset(target.x, -target.y) * (size.height * view.zoom / 6);

    final paint = Paint();
    for (final p in points) {
      final position = center + Offset(p.x, -p.y) * step;
      final depth = .5 + .5 * p.z / extent;
      paint.color = Color.lerp(
        const Color(0xff3558af),
        const Color(0xff70ffe3),
        depth,
      )!;
      canvas.drawCircle(position, step * .55, paint);
      paint.color = const Color(0x70ffffff);
      canvas.drawCircle(
        position - Offset(step * .14, step * .14),
        step * .22,
        paint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(DlaPainter old) =>
      cluster != old.cluster ||
      view != old.view ||
      transparent != old.transparent;
}
