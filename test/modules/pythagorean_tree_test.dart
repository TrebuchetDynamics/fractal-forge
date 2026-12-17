// Third-party: pythagoras-tree, see THIRD_PARTY_NOTICES.md
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

const _id = 'pythagorean_tree';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=pythagorean_tree&z=0.1806325&x=1.14697&y=0.50602&p.colorScheme=0';

// Project the actual square vertices forward, independently of the shader's
// inverse transforms. Rasterize each child only inside its own bounding box.
Set<int> _treeMask(FractalViewState view) {
  final mask = <int>{};
  final pixels = 480 * view.zoom;
  final origin = ui.Offset(
    240 - view.pan.x * pixels,
    240 - view.pan.y * pixels,
  );
  final side = .4 * pixels;
  void square(ui.Offset a, ui.Offset u, int level) {
    final v = ui.Offset(u.dy, -u.dx);
    final center = a + (u + v) * .5;
    final r = (u.dx.abs() + u.dy.abs()) * .5;
    final half = u.distanceSquared * .5;
    for (var y = (center.dy - r).floor(); y <= center.dy + r; y++) {
      for (var x = (center.dx - r).floor(); x <= center.dx + r; x++) {
        final p = ui.Offset(x + .5, y + .5) - center;
        if ((p.dx * u.dx + p.dy * u.dy).abs() <= half &&
            (p.dx * v.dx + p.dy * v.dy).abs() <= half) {
          mask.add(y * 480 + x);
        }
      }
    }
    if (level == 6) return;
    final left = (u + v) * .5;
    square(a + v, left, level + 1);
    square(a + v + left, (u - v) * .5, level + 1);
  }

  square(origin + ui.Offset(-.5, 1.8125) * side, ui.Offset(side, 0), 0);
  return mask;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final module = ModuleRegistry().byId(_id);
  final preset = module.defaultPreset;
  final reported = preset.view.copyWith(
    pan: Vector2(1.1469720525371805, .5060170820016973),
    zoom: .18063249396903697,
  );
  final link = DeepLinkService.parseIncomingLink(_url)!;
  late ui.FragmentProgram program;
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });

  test(
    'the saved camera and the rounded public link retain their precision',
    () {
      final saved = decodeSavedView(_id, encodeSavedView(reported));
      expect(
        [saved.pan.x, saved.pan.y, saved.zoom],
        [1.1469720525371805, .5060170820016973, .18063249396903697],
      );
      expect(saved.rotation.length, 0);
      expect(preset.params['iterations'], 182);
      expect(preset.params['colorScheme'], 0);
      expect(preset.params['bailout'], 6);
      expect(preset.view.pan, Vector2.zero());
      expect(preset.view.zoom, .4);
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
        expect(view.pan.x, closeTo(saved.pan.x, 5e-6));
        expect(view.pan.y, closeTo(saved.pan.y, 5e-6));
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

  Future<Set<int>> render(FractalViewState view) async {
    const size = ui.Size.square(480);
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          params: preset.params,
          view: view,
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

  for (final (title, view) in [
    ('default', preset.view),
    ('zoom 0.3', preset.view.copyWith(zoom: .3)),
    ('reported', reported),
    ('shared', link.toViewState()),
  ]) {
    test('square trunk, forks and smaller branches at $title', () async {
      final actual = await render(view);
      final expected = _treeMask(view);
      // Allow antialiasing at the smallest squares. Both extra fill and
      // missing branches lower intersection over union.
      final overlap =
          actual.intersection(expected).length / actual.union(expected).length;
      expect(overlap, greaterThan(.90));
      bool filled(double x, double y) {
        final px = (240 + (.4 * x - view.pan.x) * 480 * view.zoom).floor();
        final py = (240 + (.4 * (1.8125 - y) - view.pan.y) * 480 * view.zoom)
            .floor();
        return actual.contains(py * 480 + px);
      }

      expect(filled(0, .5), isTrue);
      expect(filled(0, 1.25), isFalse, reason: 'triangle above the trunk');
      for (final sign in [-1.0, 1.0]) {
        expect(filled(sign * .5, 1.5), isTrue);
        expect(filled(sign * 1.25, 1.75), isTrue);
        expect(filled(sign * .75, 2.25), isTrue);
        expect(filled(sign * .93, 1.93), isFalse, reason: 'second fork');
      }
    });
  }
}
