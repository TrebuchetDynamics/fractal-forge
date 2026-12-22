import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _id = 'f0500_exp_z_c';

// The reported view of issue #1050.
const _link = 'https://fractal.trebuchetdynamics.com/view'
    '?t=f0500_exp_z_c&z=0.1739478&x=-0.16891&y=-0.59507'
    '&p.colorScheme=11&p.iterations=500&p.variant=8';

FractalModule _module() =>
    ModuleRegistry().modules.singleWhere((module) => module.id == _id);

/// Share of horizontal neighbour pairs with a clear colour step.
Future<double> _colourSteps(
  FractalModule module,
  Map<String, Object> params,
  FractalViewState view,
  int side,
) async {
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    final size = Size.square(side.toDouble());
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
    Canvas(recorder).drawRect(Offset.zero & size, Paint()..shader = shader);
    picture = recorder.endRecording();
    frame = await picture.toImage(side, side);
    final data = (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    var steps = 0;
    for (var y = 0; y < side; y++) {
      for (var x = 0; x < side - 1; x++) {
        final i = (y * side + x) * 4;
        var difference = 0;
        for (var channel = 0; channel < 3; channel++) {
          difference +=
              (data.getUint8(i + channel) - data.getUint8(i + 4 + channel))
                  .abs();
        }
        if (difference > 48) steps++;
      }
    }
    return steps / (side * (side - 1));
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  test('exp(z²)+c opens on the framed set with its own formula', () {
    final module = _module();
    final preset = module.defaultPreset;
    expect(preset.view.pan, Vector2(-0.4, 0));
    expect(preset.view.zoom, 0.5);
    expect(preset.view.rotation, Vector3.zero());
    expect(preset.params['variant'], 10);
    expect(preset.params['iterations'], 220.0);
    expect(preset.params['bailout'], 10.0);

    final variant =
        module.parameters.singleWhere((parameter) => parameter.id == 'variant');
    expect(variant.type, FractalParamType.integer);
    expect(variant.min, 0);
    expect(variant.max, 16);
    expect(variant.defaultValue, 10);
  });

  test('the opening and thumbnail frame of exp(z²)+c shows structure',
      () async {
    final module = _module();
    final preset = module.defaultPreset;
    // The generic opening zoom gave one smooth blob: 0.27 at 96 px and 0.17 at
    // 256 px. A frame that is too wide gives noise at thumbnail size: 0.73.
    final thumbnail =
        await _colourSteps(module, preset.params, preset.view, 96);
    final viewer = await _colourSteps(module, preset.params, preset.view, 256);
    debugPrint('exp(z²)+c colour steps: 96 px $thumbnail, 256 px $viewer');
    expect(thumbnail, inExclusiveRange(.35, .7));
    expect(viewer, inExclusiveRange(.22, .5));
  });

  test('the reported exp(z²)+c share link keeps its view and parameters',
      () {
    final data = DeepLinkService.parseIncomingLink(_link)!;
    final view = data.toViewState();
    expect(data.type, _id);
    expect(view.zoom, 0.1739478);
    expect(view.pan, Vector2(-0.16891, -0.59507));
    expect(view.rotation, Vector3.zero());
    final params = data.toParams();
    expect(params['colorScheme'], 11);
    expect(params['iterations'], 500);
    expect(params['variant'], 8);

    final rebuilt = DeepLinkService.buildWebUri(
      moduleId: data.type,
      params: params,
      view: view,
      transparentBackground: data.transparentBackground ?? false,
      rotationLocked: data.rotationLocked ?? false,
      glowEnabled: data.glowEnabled ?? false,
      glowSigma: data.glowSigma ?? 1.0,
      glowIntensity: data.glowIntensity ?? 0.35,
      kaleidoscopeEnabled: data.kaleidoscopeEnabled ?? false,
      kaleidoscopeSectors: data.kaleidoscopeSectors ?? 8,
      kaleidoscopeMirror: data.kaleidoscopeMirror ?? true,
      kaleidoscopeRotation: data.kaleidoscopeRotation ?? 0.0,
      kaleidoscopeMirrorMode: data.kaleidoscopeMirrorMode ?? 0,
    );
    // Saving again gives the same link.
    expect(rebuilt.toString(), _link);
  });

  test('exp(z²)+c has no deep-zoom path and keeps the general zoom limit', () {
    for (final deepZoomBackend in [false, true]) {
      expect(
        FractalViewInputBounds.maxZoomFor(
          moduleId: _id,
          params: _module().defaultPreset.params,
          deepZoomBackend: deepZoomBackend,
        ),
        FractalViewInputBounds.legacyMaxZoom,
      );
    }
    expect(FractalViewInputBounds.legacyMaxZoom, 1e12);
    // A request past the limit stops at the limit; the reported zoom is far
    // inside it and stays as it is.
    expect(
      FractalViewInputBounds.normalizeZoom(
        candidate: 1e20,
        currentZoom: 1,
        moduleId: _id,
      ),
      1e12,
    );
    expect(
      FractalViewInputBounds.normalizeZoom(
        candidate: 0.17394780430983822,
        currentZoom: 1,
        moduleId: _id,
      ),
      0.17394780430983822,
    );
  });
}
