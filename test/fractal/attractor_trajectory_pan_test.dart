import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/attractor_trajectory.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart';

import '../helpers/fractal_controller_widget_harness.dart';

void main() {
  const size = Size(400, 300);
  final center = size.center(Offset.zero);
  final initial = FractalViewState.initial();
  final trajectory = AttractorTrajectoryModel.generate(
    OrbitTrajectorySettings.defaultsForOrNull('lorenz_2d')!,
  );

  Rect paintBounds(FractalViewState view) {
    final canvas = _PathRecordingCanvas();
    AttractorTrajectoryPainter(
      trajectory: trajectory,
      view: view,
      colorScheme: 0,
      transparentBackground: false,
      glowEnabled: false,
      glowSigma: 1,
      glowIntensity: 0,
      kaleidoscopeEnabled: false,
      kaleidoscopeSectors: 8,
      kaleidoscopeMirror: true,
      kaleidoscopeRotation: 0,
      kaleidoscopeMirrorMode: 0,
    ).paint(canvas, size);
    return canvas.paths
        .map((path) => path.getBounds())
        .reduce((extent, bounds) => extent.expandToInclude(bounds));
  }

  for (final (direction, drag) in [
    ('right', const Offset(100, 0)),
    ('down', const Offset(0, 100)),
  ]) {
    test('dragging $direction moves the trajectory by 100 screen pixels', () {
      final view = initial.copyWith(zoom: 2);
      final pixelsPerUnit = size.shortestSide * view.zoom;
      final dragged = view.copyWith(
        pan: Vector2(-drag.dx / pixelsPerUnit, -drag.dy / pixelsPerUnit),
      );
      _expectBounds(paintBounds(dragged), paintBounds(view).shift(drag));
    });
  }

  test('zooming to 2x scales the trajectory around an off-center focal point',
      () {
    const focal = Offset(275, 100);
    const targetZoom = 2.0;
    final delta = focal - center;
    final n = Vector2(delta.dx, delta.dy) / size.shortestSide;
    final zoomed = initial.copyWith(
      zoom: targetZoom,
      pan: initial.pan + n / initial.zoom - n / targetZoom,
    );
    final before = paintBounds(initial);
    _expectBounds(
      paintBounds(zoomed),
      Rect.fromPoints(
        focal + (before.topLeft - focal) * 2,
        focal + (before.bottomRight - focal) * 2,
      ),
    );
  });

  testWidgets(
    'Bouali follows a scroll sample through 1x, 4x, 16x, pan and Reset',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final c = h.controller
        ..selectModule(h.registry.byId('bouali'), animate: false);
      await tester.pumpWidget(
        h.wrapScaffold(
          Center(
            child: SizedBox.fromSize(
              size: size,
              child: FractalRenderer(
                animationEnabled: false,
                showRendererIndicator: false,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final surface = find.byKey(const Key('attractorTrajectoryRendered'));
      final origin = tester.getTopLeft(surface);
      AttractorTrajectoryPainter painter() =>
          tester.widget<CustomPaint>(surface).painter!
              as AttractorTrajectoryPainter;
      final cached = painter().trajectory;
      // Each contour is one sampled segment. Inspect the actual paths emitted
      // to Canvas rather than a second implementation of the projection.
      Iterable<PathMetric> segments() {
        final canvas = _PathRecordingCanvas();
        expect(painter().trajectory, same(cached));
        painter().paint(canvas, size);
        return canvas.paths.expand((path) => path.computeMetrics());
      }

      Offset start(PathMetric m) => m.getTangentForOffset(0)!.position;
      final (index, segment) = segments().indexed.firstWhere((entry) {
        final m = entry.$2;
        return start(m).dx > 210 &&
            start(m).dy < 110 &&
            m.length > .5 &&
            m.length < 3;
      });
      final anchor = start(segment);
      final length = segment.length;
      for (final zoom in [4, 16]) {
        await tester.sendEventToBinding(
          PointerScrollEvent(
            position: origin + anchor,
            scrollDelta: Offset(0, -1000 * math.log(4)),
          ),
        );
        await tester.pump();
        expect(c.view.zoom, closeTo(zoom, 1e-6));
        final scaled = segments().elementAt(index);
        expect((start(scaled) - anchor).distance, lessThanOrEqualTo(1));
        expect(scaled.length, closeTo(length * zoom, 1));
        expect(
          size.contains(scaled.getTangentForOffset(scaled.length)!.position),
          isTrue,
        );
      }
      c.updatePan(c.view.pan + Vector2(10 / (size.shortestSide * 16), 0));
      await tester.pump();
      expect(start(segments().elementAt(index)).dx, closeTo(anchor.dx - 10, 1));
      c.resetView(viewport: size);
      await tester.pump();
      final reset = segments().elementAt(index);
      expect((start(reset) - anchor).distance, lessThanOrEqualTo(1));
      expect(reset.length, closeTo(length, 1e-4));
    },
  );

  test('the default trajectory is centered and fits at 84 percent', () {
    final bounds = paintBounds(initial);
    expect(bounds.center.dx, closeTo(center.dx, 1));
    expect(bounds.center.dy, closeTo(center.dy, 1));
    expect(bounds.height, closeTo(size.height * 0.84, 1));
    expect(bounds.width, lessThanOrEqualTo(size.width * 0.84 + 1));
  });
}

void _expectBounds(Rect actual, Rect expected) {
  expect(actual.left, closeTo(expected.left, 1), reason: 'left edge');
  expect(actual.top, closeTo(expected.top, 1), reason: 'top edge');
  expect(actual.right, closeTo(expected.right, 1), reason: 'right edge');
  expect(actual.bottom, closeTo(expected.bottom, 1), reason: 'bottom edge');
}

class _PathRecordingCanvas implements Canvas {
  final paths = <Path>[];

  @override
  void drawPath(Path path, Paint paint) => paths.add(path);

  @override
  dynamic noSuchMethod(Invocation invocation) {}
}
