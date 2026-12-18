// Third-party: mathworld-terdragon, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _id = 'terdragon';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=terdragon&z=0.7347059&x=-0.778431&y=0.093333&p.colorScheme=0';

// Independent CPU construction in screen space. Break each segment at its
// midpoint displaced to opposite sides, forming two 120° turns.
void _compare(Set<int> ink, ui.Size size, int depth, double zoom) {
  final w = size.width.toInt(), h = size.height.toInt();
  final rows = List<int>.filled(h, 0);
  var clipped = 0;
  for (final i in ink) {
    final x = i % w, y = i ~/ w;
    rows[y]++;
    if (x == 0 || y == 0 || x == w - 1 || y == h - 1) clipped++;
  }
  final full = rows.where((n) => n == w).length;
  expect(full, 0);
  expect(clipped, 0);
  expect(ink, isNotEmpty);
  final remaining = ink.toSet();
  final todo = [remaining.first];
  remaining.remove(todo.first);
  while (todo.isNotEmpty) {
    final i = todo.removeLast();
    for (final d in [-w - 1, -w, -w + 1, -1, 1, w - 1, w, w + 1]) {
      if (remaining.remove(i + d)) todo.add(i + d);
    }
  }
  expect(remaining, isEmpty, reason: 'the stroke must be 8-connected');
  final half = ui.Offset(size.shortestSide * zoom / 2, 0);
  final center = size.center(ui.Offset.zero);
  final core = <int>{}, envelope = <int>{};
  void fold(ui.Offset a, ui.Offset b, int n) {
    final v = b - a;
    if (n > 0) {
      final mid = (a + b) / 2;
      final normal = ui.Offset(-v.dy, v.dx) / (2 * math.sqrt(3));
      fold(a, mid - normal, n - 1);
      fold(mid - normal, mid + normal, n - 1);
      fold(mid + normal, b, n - 1);
      return;
    }
    // Compare pixel centers to the CPU polyline. Only the antialiased
    // fringe between the solid core and outer radius may differ.
    final endX = math.max(a.dx, b.dx) + 2, endY = math.max(a.dy, b.dy) + 2;
    for (var y = math.min(a.dy, b.dy).floor() - 2; y <= endY; y++) {
      for (var x = math.min(a.dx, b.dx).floor() - 2; x <= endX; x++) {
        final p = ui.Offset(x + .5, y + .5) - a;
        final t = ((p.dx * v.dx + p.dy * v.dy) / v.distanceSquared).clamp(
          0.0,
          1.0,
        );
        final d = (p - v * t).distance;
        if (d <= 1.2) core.add(y * w + x);
        if (d <= 1.8) envelope.add(y * w + x);
      }
    }
  }

  fold(center - half, center + half, depth);
  expect(core.difference(ink).length, 0, reason: 'missing stroke pixels');
  expect(
    ink.difference(envelope).length,
    0,
    reason: 'pixels outside the curve',
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final module = ModuleRegistry().byId(_id);
  final preset = module.defaultPreset;
  final link = DeepLinkService.parseIncomingLink(_url)!;
  late ui.FragmentProgram program;
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });

  test(
    'the saved camera and the rounded public link retain their precision',
    () {
      final fixture = {
        ...preset.toJson(),
        'view': const {
          'panX': -.7784313725490196,
          'panY': .09333333333333332,
          'zoom': .7347058823529412,
          'rotX': 0.0,
          'rotY': 0.0,
          'rotZ': 0.0,
        },
        'params': const {'iterations': 170, 'colorScheme': 0, 'bailout': 8.0},
      };
      final restored = FractalPreset.fromJson(fixture);
      expect(restored.toJson(), fixture);
      expect(preset.params, restored.params);
      final saved = restored.view;
      expect(preset.view.pan, saved.pan);
      expect(preset.view.zoom, saved.zoom);
      expect(saved.rotation.length, 0);
      final shared = DeepLinkService.buildUri(
        moduleId: _id,
        params: preset.params,
        view: saved,
      );
      for (final d in [
        link,
        DeepLinkService.parseIncomingLink(shared.toString())!,
      ]) {
        expect(d.type, _id);
        final view = d.toViewState();
        expect(view.pan.x, closeTo(saved.pan.x, 5e-7));
        expect(view.pan.y, closeTo(saved.pan.y, 5e-7));
        expect(view.zoom, closeTo(saved.zoom, 5e-7));
        expect(view.rotation.length, 0);
        expect(d.extraParams['colorScheme'] ?? d.colorScheme, 0);
        expect(
          [
            d.glowEnabled ?? DeepLinkCodec.defaultGlowEnabled,
            d.glowIntensity ?? DeepLinkCodec.defaultGlowIntensity,
            d.glowSigma ?? DeepLinkCodec.defaultGlowSigma,
          ],
          [false, .35, 1.0],
        );
        expect(
          [
            d.kaleidoscopeEnabled ?? DeepLinkCodec.defaultKaleidoscopeEnabled,
            d.kaleidoscopeMirror ?? DeepLinkCodec.defaultKaleidoscopeMirror,
            d.kaleidoscopeMirrorMode ??
                DeepLinkCodec.defaultKaleidoscopeMirrorMode,
            d.kaleidoscopeRotation ?? DeepLinkCodec.defaultKaleidoscopeRotation,
            d.kaleidoscopeSectors ?? DeepLinkCodec.defaultKaleidoscopeSectors,
          ],
          [false, true, 0, 0.0, 8],
        );
        expect(
          d.rotationLocked ?? DeepLinkCodec.defaultRotationLocked,
          isFalse,
        );
        expect(
          d.transparentBackground ?? DeepLinkCodec.defaultTransparentBackground,
          isFalse,
        );
      }
    },
  );

  Future<Set<int>> render(
    ui.Size size,
    int iterations, {
    double factor = 1,
  }) async {
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          params: {...preset.params, 'iterations': iterations.toDouble()},
          view: preset.view.copyWith(zoom: preset.view.zoom * factor),
          transparentBackground: false,
        ),
        size,
        0,
      );
      final recorder = ui.PictureRecorder();
      ui.Canvas(
        recorder,
      ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
      picture = recorder.endRecording();
      frame = await picture.toImage(size.width.toInt(), size.height.toInt());
      final data = (await frame.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!;
      return {
        for (var i = 0; i < data.lengthInBytes; i += 4)
          if (data.getUint8(i) > 8 ||
              data.getUint8(i + 1) > 8 ||
              data.getUint8(i + 2) > 8)
            i ~/ 4,
      };
    } finally {
      frame?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  for (final (size, factor) in const [
    (ui.Size.square(480), 1.0),
    (ui.Size.square(480), .75),
    (ui.Size(1024, 720), 1.0),
    (ui.Size(1024, 720), .75),
  ]) {
    for (final i
        in size.width == 480 && factor == 1 ? [1, 2, 3, 4, 5, 170] : [1, 170]) {
      test(
        'one bounded Terdragon at $i iterations, $size, zoom ×$factor',
        () async {
          _compare(
            await render(size, i, factor: factor),
            size,
            math.min(i, 6),
            preset.view.zoom * factor,
          );
        },
      );
    }
  }
}
