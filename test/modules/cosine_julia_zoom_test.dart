import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _id = 'cosine_julia';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=cosine_julia&z=1.88891&p.colorScheme=0&p.iterations=198';
const _zoom = 1.8889101074258514;
const _width = 560;
const _height = 480;

// Interpolate the half-contrast crossings of the middle column so that
// rounding two edge positions to whole pixels does not bias the zoom ratio.
List<double> _edges(ByteData frame) {
  final levels = <double>[];
  for (var y = 0; y < _height; y++) {
    final j = 4 * (y * _width + _width ~/ 2);
    levels.add(
      .2126 * frame.getUint8(j) +
          .7152 * frame.getUint8(j + 1) +
          .0722 * frame.getUint8(j + 2),
    );
  }
  final sorted = levels.toList()..sort();
  final mid = (sorted.first + sorted.last) / 2;
  final edges = <double>[];
  for (var y = 1; y < _height; y++) {
    final a = levels[y - 1], b = levels[y];
    if ((a < mid) != (b < mid)) {
      edges.add(y - .5 + (mid - a) / (b - a) - _height / 2);
    }
  }
  return edges;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId(_id);
  final preset = module.defaultPreset;
  final link = DeepLinkService.parseIncomingLink(_url)!;
  late ui.FragmentProgram program;
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });
  late FractalController controller;
  setUp(() {
    controller = FractalController(registry);
    addTearDown(controller.dispose);
  });
  const params = <String, Object>{
    'iterations': 198,
    'colorScheme': 0,
    'bailout': 4.0,
  };
  test('the link and saved view keep the paused camera and effects', () async {
    final saved = decodeSavedView(
      _id,
      encodeSavedView(preset.view.copyWith(zoom: _zoom)),
    );
    expect(saved.zoom, _zoom);
    expect(saved.pan.length, 0);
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
      expect(
        await controller.loadState(
          moduleId: d.type,
          params: d.toParams(),
          view: d.toViewState(),
          transparentBackground:
              d.transparentBackground ??
              DeepLinkCodec.defaultTransparentBackground,
        ),
        isTrue,
      );
      expect(controller.view.pan.length, 0);
      expect(controller.view.rotation.length, 0);
      expect(controller.view.zoom, closeTo(_zoom, 5e-7));
      expect(controller.params, params);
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
      expect(controller.transparentBackground, isFalse);
    }
  });

  Future<ByteData> render(
    FractalViewState view,
    Map<String, Object> values,
  ) async {
    const size = ui.Size(560, 480);
    final shader = program.fragmentShader();
    ui.Picture? picture;
    ui.Image? frame;
    try {
      module.setUniforms(
        shader,
        FractalRenderState(
          params: values,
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

  for (final (title, values) in [
    ('reported', params),
    ('opening', preset.params),
  ]) {
    test('$title bands follow centered zoom at 560 × 480', () async {
      controller.selectModule(module, animate: false);
      expect(controller.view.zoom, 1);
      expect(controller.view.centerAsDouble.length, lessThan(1e-12));
      final start = await render(controller.view, values);
      controller.updateZoom(_zoom);
      expect(controller.view.zoom, _zoom);
      expect(controller.view.centerAsDouble.length, lessThan(1e-12));
      // Keep iterations fixed even when the controller adapts them on zoom.
      final end = await render(controller.view, values);
      var changed = 0;
      for (var j = 0; j < start.lengthInBytes; j += 4) {
        // One channel level of rounding noise is not motion.
        if ((start.getUint8(j) - end.getUint8(j)).abs() > 1 ||
            (start.getUint8(j + 1) - end.getUint8(j + 1)).abs() > 1 ||
            (start.getUint8(j + 2) - end.getUint8(j + 2)).abs() > 1) {
          changed++;
        }
      }
      final source = _edges(
        start,
      ).where((e) => e.abs() * _zoom < _height / 2 - 1).toList();
      final target = _edges(end);
      // ignore: avoid_print
      print('$title pixels $changed edges $source to $target');
      expect(changed, greaterThan(0));
      expect(source.length, greaterThanOrEqualTo(2));
      expect(target.length, source.length);
      // Anchor the opening capture too: a constant complex offset could
      // otherwise move both frames while preserving their magnification.
      expect(source, contains(closeTo(-3.61, 1)));
      for (var i = 0; i < source.length; i++) {
        expect(
          target[i],
          closeTo(source[i] * _zoom, 1),
          reason: 'band edge $i',
        );
      }
    });
  }
}
