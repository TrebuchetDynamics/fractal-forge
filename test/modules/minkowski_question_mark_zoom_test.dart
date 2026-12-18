import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

const _id = 'minkowski_question_mark';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=minkowski_question_mark&z=1.381127&p.colorScheme=2';
const _zoom = 1.3811266256060786;
const _params = <String, Object>{
  'mode': 0.0,
  'iterations': 32,
  'bailout': 4.0,
  'colorScheme': 2,
};
const _size = ui.Size(560, 480);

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
        _size,
        0,
      );
      final recorder = ui.PictureRecorder();
      ui.Canvas(
        recorder,
      ).drawRect(ui.Offset.zero & _size, ui.Paint()..shader = shader);
      picture = recorder.endRecording();
      frame = await picture.toImage(_size.width.toInt(), _size.height.toInt());
      return (await frame.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!.buffer.asUint32List();
    } finally {
      frame?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  test(
    'the curve and bars scale about the same center without rotation',
    () async {
      const zooms = [.548, .731, 1.462];
      final frames = <Uint32List>[];
      for (final zoom in zooms) {
        final view = origin.copyWith(zoom: zoom);
        frames.add(await render(view));
        expect(view.centerAsDouble, Vector2.zero());
        expect(view.rotation.length, 0);
      }
      for (var i = 0; i < frames.length; i++) {
        final next = frames[(i + 1) % frames.length];
        expect(_changes(frames[i], next), greaterThan(0));
        expect(Object.hashAll(frames[i]), isNot(Object.hashAll(next)));
      }
      // The graph passes through y = .75 near x = .5 in this shader.
      // Its distance below center is one quarter of the scaled shorter side.
      for (var i = 0; i < frames.length; i++) {
        final whites = <double>[];
        for (var y = 0; y < 480; y++) {
          final rgb = frames[i][y * 560 + 280];
          if ((rgb & 255) > 245 &&
              ((rgb >> 8) & 255) > 245 &&
              ((rgb >> 16) & 255) > 245) {
            whites.add(y + .5);
          }
        }
        expect(whites, isNotEmpty);
        expect(
          (whites.first + whites.last) / 2,
          closeTo(240 + 120 * zooms[i], 1),
        );
      }
    },
  );
  test(
    'an off-center camera keeps the colored bars aligned at double scale',
    () async {
      final view = origin.copyWith(pan: Vector2(.06, -.03), zoom: .731);
      final start = await render(view);
      final end = await render(view.copyWith(zoom: 1.462));
      // The top row is above the graph. Match each sample in the inner half
      // to the two output pixels straddling its projected center.
      var error = 0;
      var fixed = 0;
      for (var x = 140; x < 420; x++) {
        final j = (x - 140) * 2;
        for (final shift in [0, 8, 16]) {
          int channel(int value) => (value >> shift) & 255;
          final c = channel(start[x]);
          error += (2 * c - channel(end[j]) - channel(end[j + 1])).abs();
          fixed += (c - channel(end[x])).abs();
        }
      }
      expect(fixed, greaterThan(0));
      expect(error / 2, lessThan(fixed * .5));
    },
  );
  test(
    'the original saved camera and the rounded URL both render magnified',
    () async {
      final data = module.defaultPreset
          .copyWith(
            params: _params,
            view: origin.copyWith(zoom: _zoom),
          )
          .toJson();
      final restored = FractalPreset.fromJson(data);
      expect(restored.toJson(), data);
      expect(restored.params, _params);
      expect(restored.view.zoom, _zoom);
      final link = DeepLinkService.parseIncomingLink(_url)!;
      expect(link.type, _id);
      expect(link.extraParams['colorScheme'] ?? link.colorScheme, 2);
      final shared = link.toViewState();
      expect(shared.zoom, closeTo(_zoom, 5e-7));
      for (final v in [restored.view, shared]) {
        expect(v.centerAsDouble, Vector2.zero());
        expect(v.rotation.length, 0);
      }
      final saved = await render(restored.view, params: restored.params);
      expect(
        _changes(saved, await render(shared)),
        lessThan(saved.length * .01),
      );
      expect(_changes(saved, await render(origin)), greaterThan(0));
    },
  );
}
