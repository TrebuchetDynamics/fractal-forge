import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

const _id = 'tanh_julia';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=tanh_julia&z=1.854465&x=-0.733333&y=-0.065098&p.colorScheme=0&p.iterations=183';
const _zoom = 1.8544652760551452;
const _x = -0.7333333333333334;
const _y = -0.06509803921568627;
const _params = <String, Object>{
  'iterations': 183,
  'bailout': 20.0,
  'colorScheme': 0,
};

int _changes(Uint32List a, Uint32List b) {
  var count = 0;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) count++;
  }
  return count;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final module = ModuleRegistry().byId(_id);
  final origin = module.defaultPreset.view.copyWith(
    pan: Vector2(_x, _y),
    zoom: 1,
  );
  late ui.FragmentProgram program;
  Future<Uint32List> render(
    FractalViewState view, {
    Map<String, Object> params = _params,
  }) async {
    const size = ui.Size(560, 480);
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          params: params,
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
      return (await frame.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!.buffer.asUint32List();
    } finally {
      frame?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  late List<Uint32List> frames;
  const zooms = [.736, .982, 1.964];
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
    frames = [
      for (final zoom in zooms) await render(origin.copyWith(zoom: zoom)),
    ];
  });
  test('paused frames at the three reported zooms differ visibly', () {
    for (var i = 0; i < frames.length; i++) {
      final a = frames[i], b = frames[(i + 1) % frames.length];
      expect(_changes(a, b), greaterThan(560 * 480 ~/ 10));
      expect(Object.hashAll(a), isNot(Object.hashAll(b)));
    }
  });
  test('the bands grow twofold around the reported center', () {
    // On the middle row, track the first red-channel crossing of 170
    // on each side of the center. Interpolate between sample centers.
    double edge(Uint32List frame, int direction) {
      int red(int x) => frame[240 * 560 + x] & 255;
      for (var i = 0; i < 279; i++) {
        final x = direction == 1 ? 280 + i : 279 - i;
        final a = red(x), b = red(x + direction);
        if ((a < 170) != (b < 170))
          return direction * (i + .5 + (170 - a) / (b - a));
      }
      fail('No band edge on side $direction');
    }

    final left = edge(frames[1], -1), right = edge(frames[1], 1);
    final newLeft = edge(frames[2], -1), newRight = edge(frames[2], 1);
    expect(newRight - newLeft, greaterThan(1.9 * (right - left)));
    // For a 2× scale, twice the original position minus the new
    // position is the inferred zoom center, in pixels from mid-screen.
    expect(2 * left - newLeft, closeTo(0, 1));
    expect(2 * right - newRight, closeTo(0, 1));
  });
  test(
    'preset and shared camera retain parameters and paused output',
    () async {
      final data = module.defaultPreset
          .copyWith(
            params: _params,
            view: origin.copyWith(zoom: _zoom),
          )
          .toJson();
      final restored = FractalPreset.fromJson(data);
      expect(restored.toJson(), data);
      expect(restored.view.zoom, _zoom);
      expect(restored.view.pan, Vector2(_x, _y));
      expect(restored.view.rotation.length, 0);
      expect(restored.params, _params);
      final shared = DeepLinkService.buildUri(
        moduleId: _id,
        params: restored.params,
        view: restored.view,
      );
      for (final url in [_url, shared.toString()]) {
        final link = DeepLinkService.parseIncomingLink(url)!;
        expect(link.type, _id);
        final view = link.toViewState();
        expect(view.zoom, closeTo(_zoom, 5e-7));
        expect(view.pan.x, closeTo(_x, 5e-7));
        expect(view.pan.y, closeTo(_y, 5e-7));
        expect(view.rotation.length, 0);
        expect(link.extraParams['iterations'] ?? link.iterations, 183);
        expect(link.extraParams['colorScheme'] ?? link.colorScheme, 0);
      }
      final a = await render(restored.view, params: restored.params);
      expect(
        _changes(a, await render(restored.view, params: restored.params)),
        0,
      );
      expect(_changes(a, await render(origin)), greaterThan(0));
    },
  );
  test('the ordinary renderer retains its existing minimum divisor', () async {
    expect(FractalViewInputBounds.minZoomForModule(_id), 1e-9);
    expect(
      FractalViewInputBounds.maxZoomFor(
        moduleId: _id,
        params: _params,
        deepZoomBackend: true,
      ),
      1e12,
    );
    // Input can go below the shader's existing 1e-6 divisor floor.
    // A high input ceiling does not imply deep zoom precision.
    final floor = await render(origin.copyWith(zoom: 1e-6));
    expect(_changes(floor, await render(origin.copyWith(zoom: 1e-9))), 0);
  });
}
