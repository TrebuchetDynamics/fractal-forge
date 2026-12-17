// Third-party: mathworld-sierpinski-arrowhead, see THIRD_PARTY_NOTICES.md
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _id = 'sierpinski_arrowhead';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=sierpinski_arrowhead&z=0.8511765&x=-0.427451&y=-0.080784&p.colorScheme=0';

// Independent turtle construction. The shader descends spatially, while this
// visits all 3^depth segments in drawing order with alternating 60° turns.
List<ui.Offset> _path(ui.Size size, int depth, double zoom) {
  final side = .96 * size.shortestSide * zoom;
  final step = side / (1 << depth);
  final start =
      size.center(ui.Offset.zero) +
      ui.Offset(-side / 2, side * math.sqrt(3) / 4);
  final points = [start];
  var heading = depth.isEven ? 0 : -1;
  void draw(int n, int turn) {
    if (n == 0) {
      final angle = heading * math.pi / 3;
      points.add(
        points.last + ui.Offset(math.cos(angle), math.sin(angle)) * step,
      );
      return;
    }
    draw(n - 1, -turn);
    heading += turn;
    draw(n - 1, turn);
    heading += turn;
    draw(n - 1, -turn);
  }

  draw(depth, 1);
  return points;
}

ui.Rect _checkCurve(Set<int> ink, ui.Size size, List<ui.Offset> path) {
  final w = size.width.toInt();
  final h = size.height.toInt();
  expect(ink, isNotEmpty);
  final xs = ink.map((p) => p % w);
  final ys = ink.map((p) => p ~/ w);
  final bounds = ui.Rect.fromLTRB(
    xs.reduce(math.min).toDouble(),
    ys.reduce(math.min).toDouble(),
    xs.reduce(math.max) + 1.0,
    ys.reduce(math.max) + 1.0,
  );
  expect(bounds.left, greaterThanOrEqualTo(.05 * w));
  expect(bounds.right, lessThanOrEqualTo(.95 * w));
  expect(bounds.top, greaterThanOrEqualTo(.05 * h));
  expect(bounds.bottom, lessThanOrEqualTo(.95 * h));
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
      if (!ink.contains(pixel)) {
        fail('Missing segment $i at $p');
      }
    }
  }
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
  return bounds.shift(-size.center(ui.Offset.zero));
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
        [-0.4274509803921569, -0.0807843137254902, 0.8511764705882353],
      );
      expect(saved.rotation.length, 0);
      expect(preset.params['iterations'], 180);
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
        expect(d.toParams()['colorScheme'], 0);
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
    bool fromLink = false,
  }) async {
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          params: {
            ...preset.params,
            'iterations': iterations.toDouble(),
            if (fromLink) ...link.toParams(),
          },
          view: fromLink ? link.toViewState() : preset.view,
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
          if (data.getUint8(i) > 32 ||
              data.getUint8(i + 1) > 32 ||
              data.getUint8(i + 2) > 32)
            i ~/ 4,
      };
    } finally {
      frame?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  for (final (iterations, depth) in [(25, 4), (180, 6)]) {
    test(
      'one framed curve across aspect ratios at $iterations iterations',
      () async {
        Future<ui.Rect> capture(ui.Size size) async {
          final path = _path(size, depth, preset.view.zoom);
          expect(path.length, math.pow(3, depth) + 1);
          return _checkCurve(await render(size, iterations), size, path);
        }

        final square = await capture(const ui.Size.square(720));
        expect(await capture(const ui.Size(1024, 720)), square);
      },
    );
  }
  test('the shared view and the depth cap keep the same detail', () async {
    const size = ui.Size.square(720);
    final ink = await render(size, 180);
    expect(ink.length, greaterThan((await render(size, 25)).length));
    final shared = await render(size, 180, fromLink: true);
    expect(ink.difference(shared).length, lessThan(10));
    expect(shared.difference(ink).length, lessThan(10));
    for (final iterations in [50, 500]) {
      final capped = await render(size, iterations);
      expect(capped.length, ink.length);
      expect(ink.difference(capped), isEmpty);
    }
  });
}
