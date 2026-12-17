import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/dla_3d_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/henon_recurrence_view.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';

/// Replays an effective visible-renderer base-field snapshot offscreen.
///
/// The snapshot already contains precision/module routing, runtime iteration
/// policy, palette interpolation, time, glow, and kaleidoscope state. Widget-level
/// fluid, morph, celebration, and chrome layers are deliberately excluded.
final class FourierOffscreenRenderer {
  String? _asset;
  ui.FragmentProgram? _program;

  Future<ui.Image> render({
    required FractalRenderSnapshot snapshot,
    required int width,
    required int height,
  }) async {
    if (width <= 0 || height <= 0) {
      throw ArgumentError.value('$width x $height', 'dimensions');
    }
    if (snapshot.module.id == 'dla_3d') {
      return DlaFrame(snapshot.state).image(width, height);
    }
    if (snapshot.module.id == 'coupled_logistic_map_lattice') {
      return latticeFrameFor(snapshot.state).image(width, height);
    }
    if (snapshot.module.id == 'henon_recurrence') {
      return HenonRecurrenceFrame(snapshot.state).image(width, height);
    }
    if (snapshot.state.view.trajectory != null) {
      return AttractorTrajectoryPainter.frozen(snapshot).image(width, height);
    }
    final asset = snapshot.module.shaderAsset;
    if (_program == null || _asset != asset) {
      final loaded = await ui.FragmentProgram.fromAsset(asset);
      _asset = asset;
      _program = loaded;
    }
    final program = _program!;
    final module = snapshot.module;
    if (module is EscapeTimePerturbModule) {
      await module.exactOrbitReady(snapshot.state);
      if (!module.hasExactOrbit(snapshot.state)) {
        throw StateError(
          'Exact perturbation reference was superseded; retry capture',
        );
      }
    }
    final shader = program.fragmentShader();
    final recorder = ui.PictureRecorder();
    final size = Size(width.toDouble(), height.toDouble());
    final canvas = Canvas(recorder, Offset.zero & size);
    final picture = (() {
      try {
        FractalCanvas(
          module: snapshot.module,
          state: snapshot.state,
          time: snapshot.time,
          shader: shader,
          glowEnabled: snapshot.glowEnabled,
          glowSigma: snapshot.glowSigma,
          glowIntensity: snapshot.glowIntensity,
          kaleidoscopeEnabled: snapshot.kaleidoscopeEnabled,
          kaleidoscopeSectors: snapshot.kaleidoscopeSectors,
          kaleidoscopeMirror: snapshot.kaleidoscopeMirror,
          kaleidoscopeRotation: snapshot.kaleidoscopeRotation,
          kaleidoscopeMirrorMode: snapshot.kaleidoscopeMirrorMode,
        ).paint(canvas, size);
        return recorder.endRecording();
      } catch (_) {
        shader.dispose();
        rethrow;
      }
    })();
    try {
      return await picture.toImage(width, height);
    } finally {
      picture.dispose();
      // CanvasKit defers the recorded draw until toImage. Disposing earlier
      // clears its uniform buffer and turns valid Fibonacci captures into
      // numerical-diagnostic frames (the native raster path copies eagerly).
      shader.dispose();
    }
  }
}
