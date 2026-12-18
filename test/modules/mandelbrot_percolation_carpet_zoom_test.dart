import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/uniform_layout.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

const _id = 'mandelbrot_percolation_carpet';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=mandelbrot_percolation_carpet&z=2.31447&p.colorScheme=1&p.iterations=40';
const _zoom = 2.3144704433929704;
const _params = <String, Object>{
  'seed': 1.0,
  'probability': 0.7,
  'iterations': 40,
  'bailout': 4.0,
  'colorScheme': 1,
};
const _wide = ui.Size(1024, 720);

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
    pan: Vector2.zero(),
    zoom: 1,
  );
  late ui.FragmentProgram program;
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });
  Future<Uint32List> render(
    FractalViewState view, {
    ui.Size size = const ui.Size(560, 480),
    Map<String, Object> params = _params,
  }) async {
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

  test('paused zoom changes the carpet and each frame is repeatable', () async {
    final low = origin.copyWith(zoom: .919);
    final high = origin.copyWith(zoom: 2.451);
    final a = await render(low);
    final b = await render(high);
    final changed = _changes(a, b);
    expect(_changes(a, await render(low)), 0);
    expect(_changes(b, await render(high)), 0);
    expect(changed, greaterThan(0));
    expect(Object.hashAll(a), isNot(Object.hashAll(b)));
  });
  test('centered zoom changes the 1024 × 525 strip between controls', () async {
    final a = await render(origin, size: _wide);
    final b = await render(origin.copyWith(zoom: _zoom), size: _wide);
    int changed = 0;
    for (var i = 90 * 1024; i < 615 * 1024; i++) {
      if (a[i] != b[i]) changed++;
    }
    expect(changed, greaterThan(0));
  });
  test(
    'an off-center pixel anchors a 3× zoom and the same cells return',
    () async {
      const x = 633, y = 288;
      final offset = Vector2(x + .5 - 512, y + .5 - 360) / 720;
      FractalViewState zoomAt(FractalViewState from, double zoom) =>
          from.copyWith(
            pan: from.pan + offset / from.zoom - offset / zoom,
            zoom: zoom,
          );
      final near = zoomAt(origin, 3);
      final a = await render(origin, size: _wide);
      final b = await render(near, size: _wide);
      int at(int x, int y) => y * 1024 + x;
      expect(b[at(x, y)], a[at(x, y)]);
      // An odd factor maps pixel centers to pixel centers. Compare a grid
      // away from the controls, allowing for float rounding on cell edges.
      var matched = 0;
      var total = 0;
      for (var dy = -60; dy <= 100; dy++) {
        for (var dx = -200; dx <= 120; dx++) {
          total++;
          if (a[at(x + dx, y + dy)] == b[at(x + 3 * dx, y + 3 * dy)]) matched++;
        }
      }
      expect(matched / total, greaterThan(.99));
      final back = zoomAt(zoomAt(near, 1), 3);
      expect(_changes(b, await render(back, size: _wide)), 0);
    },
  );
  test(
    'the saved preset and reported link render at their stored zoom',
    () async {
      final preset = module.defaultPreset.copyWith(
        params: _params,
        view: origin.copyWith(zoom: _zoom),
      );
      final restored = FractalPreset.fromJson(preset.toJson());
      expect(restored.params, _params);
      expect(restored.view.zoom, _zoom);
      expect(restored.toJson(), preset.toJson());
      final slots = <int, double>{};
      set2DFrameUniforms(
        setFloat: (i, v) => slots[i] = v,
        time: 0,
        width: 560,
        height: 480,
        view: restored.view,
      );
      expect(slots[EscapeTimeUniformSlots.zoom], _zoom);
      final link = DeepLinkService.parseIncomingLink(_url)!;
      expect(link.type, _id);
      expect(link.toViewState().zoom, closeTo(_zoom, 5e-7));
      final params = {
        ...module.defaultPreset.params,
        ...link.extraParams,
        'iterations': link.extraParams['iterations'] ?? link.iterations!,
        'colorScheme': link.extraParams['colorScheme'] ?? link.colorScheme!,
      };
      expect(params, containsPair('seed', 1.0));
      expect(params, containsPair('probability', .7));
      expect(params, containsPair('iterations', 40));
      expect(params, containsPair('colorScheme', 1));
      final saved = await render(restored.view, params: restored.params);
      final linked = await render(link.toViewState(), params: params);
      // A rounded URL can select different fine cells. Check each camera
      // against its own encoded precision with the original parameters.
      expect(_changes(saved, await render(origin.copyWith(zoom: _zoom))), 0);
      expect(_changes(linked, await render(origin.copyWith(zoom: 2.31447))), 0);
      expect(_changes(saved, await render(origin)), greaterThan(0));
    },
  );
  test(
    'legacy input bounds and the 16-level float renderer stay separate',
    () async {
      // Input limits are not a guarantee of resolvable cells at extreme zoom.
      expect(FractalViewInputBounds.minZoomForModule(_id), 1e-9);
      for (final gpu in [false, true]) {
        expect(
          FractalViewInputBounds.maxZoomFor(
            moduleId: _id,
            params: _params,
            deepZoomBackend: gpu,
          ),
          1e12,
        );
      }
      final a = await render(origin, params: {..._params, 'iterations': 16});
      expect(_changes(a, await render(origin)), 0);
      expect(
        _changes(
          a,
          await render(origin, params: {..._params, 'iterations': 8}),
        ),
        greaterThan(0),
      );
    },
  );
}
