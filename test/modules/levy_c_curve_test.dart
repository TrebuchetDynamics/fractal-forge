import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _id = 'levy_c_curve';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=levy_c_curve&z=1.504118&x=-0.64902&y=-0.135686&p.colorScheme=0';

// Draw the repository's +F--F+ rule in order. The shader visits only
// branches close to each fragment, so the two constructions are independent.
List<ui.Offset> _path(int depth, double zoom) {
  final span = .28 * 480 * zoom;
  final step = span / math.pow(math.sqrt2, depth);
  final points = [ui.Offset(240 - span / 2, 240 + span * .375)];
  void draw(int n, int turn) {
    if (n == 0) {
      final angle = turn * math.pi / 4;
      points.add(
        points.last + ui.Offset(math.cos(angle), math.sin(angle)) * step,
      );
      return;
    }
    draw(n - 1, turn - 1);
    draw(n - 1, turn + 1);
  }

  draw(depth, 0);
  return points;
}

void _checkCurve(Set<int> ink, ui.Size size, List<ui.Offset> path) {
  final w = size.width.toInt();
  final h = size.height.toInt();
  expect(ink, isNotEmpty);
  final rows = List.filled(h, 0), cols = List.filled(w, 0);
  for (final i in ink) {
    rows[i ~/ w]++;
    cols[i % w]++;
  }
  final fullRows = rows.where((n) => n == w).length;
  final fullCols = cols.where((n) => n == h).length;
  debugPrint(
    'Levy: ${ink.length} lit, $fullRows full rows, $fullCols full columns',
  );
  expect([fullRows, fullCols], [0, 0]);
  final expected = <int>{};
  final xs = ink.map((p) => p % w);
  final ys = ink.map((p) => p ~/ w);
  expect(xs.reduce(math.min), greaterThanOrEqualTo(.05 * w));
  expect(xs.reduce(math.max), lessThan(.95 * w));
  expect(ys.reduce(math.min), greaterThanOrEqualTo(.05 * h));
  expect(ys.reduce(math.max), lessThan(.95 * h));
  // Sample every segment at subpixel spacing, including each join.
  for (var i = 1; i < path.length; i++) {
    final a = path[i - 1], b = path[i], delta = b - a;
    expect(delta.distance.isFinite, isTrue);
    expect(delta.dx.abs(), lessThan(.9 * w));
    expect(delta.dy.abs(), lessThan(.9 * h));
    final steps = (delta.distance * 2).ceil();
    for (var j = 0; j <= steps; j++) {
      final p = a + delta * (j / steps);
      final pixel = p.dy.floor() * w + p.dx.floor();
      for (var dy = -2; dy <= 2; dy++) {
        for (var dx = -2; dx <= 2; dx++) {
          expected.add(pixel + dy * w + dx);
        }
      }
      if (!ink.contains(pixel)) {
        fail('Missing segment $i at $p');
      }
    }
  }
  expect(ink.difference(expected).length, 0, reason: 'ink outside the curve');
  // Eight-neighbour flood fill rejects a detached cluster or a broken join.
  final todo = [ink.first];
  ink.remove(todo.first);
  while (todo.isNotEmpty) {
    final p = todo.removeLast();
    for (final d in [-w - 1, -w, -w + 1, -1, 1, w - 1, w, w + 1]) {
      if (ink.remove(p + d)) todo.add(p + d);
    }
  }
  expect(ink.length, 0, reason: 'detached foreground pixels');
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
      final saved = decodeSavedView(_id, encodeSavedView(preset.view));
      expect(
        [saved.pan.x, saved.pan.y, saved.zoom],
        [-0.6490196078431373, -0.13568627450980394, 1.5041176470588236],
      );
      expect(saved.rotation.length, 0);
      expect(preset.params['iterations'], 180);
      expect(preset.params['bailout'], 6.0);
      expect(preset.params['colorScheme'], 0);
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
    bool fromLink = false,
  }) async {
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          params: {...preset.params, 'iterations': iterations.toDouble()},
          view: fromLink
              ? link.toViewState()
              : preset.view.copyWith(zoom: preset.view.zoom * factor),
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

  const size = ui.Size.square(480);
  for (final (iterations, depth) in [
    (1, 1),
    (32, 3),
    (96, 7),
    (180, 10),
    (500, 10),
  ]) {
    for (final factor in [1.0, .75]) {
      test('Levy C at $iterations iterations and $factor scale', () async {
        final ink = await render(size, iterations, factor: factor);
        _checkCurve(ink, size, _path(depth, preset.view.zoom * factor));
      });
    }
  }
  test('the reported link keeps the connected path', () async {
    _checkCurve(
      await render(size, 180, fromLink: true),
      size,
      _path(10, link.toViewState().zoom),
    );
  });
}
