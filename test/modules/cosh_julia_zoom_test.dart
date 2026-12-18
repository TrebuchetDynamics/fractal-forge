import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

const _id = 'cosh_julia';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=cosh_julia&z=2.84781&x=-0.3176471&y=0.1168627&p.colorScheme=0&p.iterations=290';
const _zoom = 2.847809767842622;
const _x = -0.31764705882352945;
const _y = 0.1168627450980392;
const _width = 560;
const _height = 480;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final module = ModuleRegistry().byId(_id);
  final preset = module.defaultPreset;
  final link = DeepLinkService.parseIncomingLink(_url)!;
  late ui.FragmentProgram program;
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });
  final reported = preset.view.copyWith(zoom: _zoom, pan: Vector2(_x, _y));
  const params = <String, Object>{
    'iterations': 290,
    'colorScheme': 0,
    'bailout': 20.0,
  };
  test('the link and saved view keep the paused camera and effects', () {
    final saved = decodeSavedView(_id, encodeSavedView(reported));
    expect(saved.zoom, _zoom);
    expect(saved.centerAsDouble, Vector2(_x, _y));
    expect(saved.rotation.length, 0);
    final shared = DeepLinkService.buildUri(
      moduleId: _id,
      params: params,
      view: saved,
    );
    for (final d in [
      link,
      DeepLinkService.parseIncomingLink(shared.toString())!,
    ]) {
      expect(d.type, _id);
      final view = d.toViewState();
      expect(view.centerAsDouble.x, closeTo(_x, 5e-7));
      expect(view.centerAsDouble.y, closeTo(_y, 5e-7));
      expect(view.rotation.length, 0);
      expect(view.zoom, closeTo(_zoom, 5e-7));
      expect(d.extraParams['iterations'] ?? d.iterations, 290);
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
      expect(d.rotationLocked ?? DeepLinkCodec.defaultRotationLocked, isFalse);
      expect(
        d.transparentBackground ?? DeepLinkCodec.defaultTransparentBackground,
        isFalse,
      );
    }
  });

  Future<ByteData> render(FractalViewState view) async {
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
      frame = await picture.toImage(_width, _height);
      return (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    } finally {
      frame?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  test('interior colors follow zoom around the reported center', () async {
    const openingZoom = 1.508;
    final start = await render(reported.copyWith(zoom: openingZoom));
    final end = await render(reported);
    // Map each magnified pixel center back to the nearest source pixel.
    // Allow small differences from sampling between pixels on a gradient.
    const ratio = openingZoom / _zoom;
    int source(int pixel, int size) =>
        (size / 2 + (pixel + .5 - size / 2) * ratio).floor();
    var stationaryError = 0;
    var projectedError = 0;
    for (var y = 0; y < _height; y++) {
      for (var x = 0; x < _width; x++) {
        final i = 4 * (y * _width + x);
        final j = 4 * (source(y, _height) * _width + source(x, _width));
        for (var channel = 0; channel < 3; channel++) {
          final value = end.getUint8(i + channel);
          stationaryError += (value - start.getUint8(i + channel)).abs();
          projectedError += (value - start.getUint8(j + channel)).abs();
        }
      }
    }
    const samples = 3 * _width * _height;
    expect(stationaryError / samples, greaterThan(5));
    expect(projectedError / samples, lessThan(3));
  });
}
