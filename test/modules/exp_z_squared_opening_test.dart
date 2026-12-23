import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_thumbnail_cache.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _id = 'f0500_exp_z_c';

// The reported view of issue #1050.
const _link =
    'https://fractal.trebuchetdynamics.com/view'
    '?t=f0500_exp_z_c&z=0.1739478&x=-0.16891&y=-0.59507'
    '&p.colorScheme=11&p.iterations=500&p.variant=8';

FractalModule _module() =>
    ModuleRegistry().modules.singleWhere((module) => module.id == _id);

Future<ByteData> _render(
  FractalModule module,
  Map<String, Object> params,
  FractalViewState view,
  int side, {
  List<int>? timings,
}) async {
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    final watch = Stopwatch()..start();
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
    timings?.add(watch.elapsedMicroseconds);
    return data;
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

/// Share of horizontal neighbour pairs with a clear colour step.
double _colourSteps(ByteData data, int side) {
  var steps = 0;
  for (var y = 0; y < side; y++) {
    for (var x = 0; x < side - 1; x++) {
      final i = (y * side + x) * 4;
      var difference = 0;
      for (var channel = 0; channel < 3; channel++) {
        difference +=
            (data.getUint8(i + channel) - data.getUint8(i + 4 + channel)).abs();
      }
      if (difference > 48) steps++;
    }
  }
  return steps / (side * (side - 1));
}

int _distinctColours(ByteData pixels) => {
  for (var i = 0; i < pixels.lengthInBytes; i += 4) pixels.getUint32(i),
}.length;

// Compare the thumbnail with a 2x2 box-filtered viewer render. Noise can
// score well on colour diversity alone but won't survive downsampling.
double _thumbnailError(ByteData thumb, ByteData viewer, int side) {
  var error = 0.0;
  final stride = 2 * side * 4;
  for (var y = 0; y < side; y++) {
    for (var x = 0; x < side; x++) {
      for (var channel = 0; channel < 3; channel++) {
        final i = 2 * y * stride + 8 * x + channel;
        final average =
            (viewer.getUint8(i) +
                viewer.getUint8(i + 4) +
                viewer.getUint8(i + stride) +
                viewer.getUint8(i + stride + 4)) /
            4;
        error += (thumb.getUint8((y * side + x) * 4 + channel) - average).abs();
      }
    }
  }
  return error / (side * side * 3);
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

    final variant = module.parameters.singleWhere(
      (parameter) => parameter.id == 'variant',
    );
    expect(variant.type, FractalParamType.integer);
    expect(variant.min, 0);
    expect(variant.max, 16);
    expect(variant.defaultValue, 10);
  });

  test('the opening and thumbnail frame of exp(z²)+c shows structure', () async {
    final module = _module();
    final preset = module.defaultPreset;
    // The generic opening zoom gave one smooth blob: 0.27 at 96 px and 0.17 at
    // 256 px. A frame that is too wide gives noise at thumbnail size: 0.73.
    final thumbnail = _colourSteps(
      await _render(
        module,
        {
          ...preset.params,
          'iterations': CatalogThumbnailCache.maxIterationsFor('core.$_id'),
        },
        preset.view,
        96,
      ),
      96,
    );
    final viewer = _colourSteps(
      await _render(module, preset.params, preset.view, 256),
      256,
    );
    debugPrint('exp(z²)+c colour steps: 96 px $thumbnail, 256 px $viewer');
    expect(thumbnail, inExclusiveRange(.35, .7));
    expect(viewer, inExclusiveRange(.22, .5));
  });

  test('the reported exp(z²)+c share link keeps its view and parameters', () {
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

  test('reported view renders at thumbnail and viewer sizes', () async {
    final data = DeepLinkService.parseIncomingLink(_link)!;
    final controller = FractalController(ModuleRegistry());
    addTearDown(controller.dispose);
    expect(
      await controller.loadState(
        moduleId: data.type,
        params: data.toParams(),
        view: data.toViewState(),
      ),
      isTrue,
    );
    final params = controller.params;
    final view = controller.view;
    expect(controller.module.id, _id);
    expect(params, {
      'iterations': 500,
      'colorScheme': 11,
      'variant': 8,
      'bailout': 10.0,
    });
    expect(view.pan, Vector2(-0.16891, -0.59507));
    expect(view.zoom, 0.1739478);
    // The 1e12 input clamp is not a precision guarantee. Neither DF2 nor
    // perturbation nor a native CPU formula exists for this recurrence.
    const policy = PrecisionLadderPolicy();
    expect(policy.gpuRenderableCeilingZoom(_id), 1e7);
    expect(view.zoom, lessThan(policy.gpuRenderableCeilingZoom(_id)));
    expect(
      policy
          .decide(
            moduleId: _id,
            dimension: controller.module.dimension,
            zoom: view.zoom,
          )
          .renderPath,
      PrecisionLadderRenderPath.gpuFloat,
    );
    final module = controller.module;
    final thumb = await _render(module, params, view, 96);
    final viewer = await _render(module, params, view, 192);
    // Before #1050 (Flutter 3.47.9 Linux flutter_tester, time=0): 3213
    // and 7371 colours, mean thumbnail error 16.79 levels/channel.
    final thumbnailColours = _distinctColours(thumb);
    final viewerColours = _distinctColours(viewer);
    final error = _thumbnailError(thumb, viewer, 96);
    debugPrint(
      'Saved exp(z²)+c: $thumbnailColours / $viewerColours colours, '
      'thumbnail error $error',
    );
    expect(thumbnailColours, greaterThan(3213));
    expect(viewerColours, greaterThan(7371));
    expect(error, lessThan(10));

    // Same backend, same link. One warm-up above, then five 192px frames
    // from uniform setup through RGBA readback. Pre-change microseconds:
    // 1552227, 1637691, 1765311, 1651845, 1717324. No device FPS claim.
    const baselineMedianUs = 1651845;
    const tolerance = 0.20;
    const budgetUs = baselineMedianUs * (1 + tolerance);
    final timings = <int>[];
    for (var i = 0; i < 5; i++) {
      await _render(module, params, view, 192, timings: timings);
    }
    timings.sort();
    final late = timings.where((us) => us > budgetUs).length;
    debugPrint('Saved exp(z²)+c: frames (µs) $timings, over budget $late/5');
    expect(
      timings[2],
      lessThanOrEqualTo(budgetUs),
      reason: 'median render time',
    );
    expect(late, lessThanOrEqualTo(1), reason: 'repeated slow frames');
  });

  test('the same variant outside f0500 retains the original shading', () async {
    final data = DeepLinkService.parseIncomingLink(_link)!;
    final sibling = ModuleRegistry().byId('f0528_exp_z_sin_z_c');
    expect(sibling.shaderAsset, _module().shaderAsset);
    final thumb = await _render(
      sibling,
      data.toParams(),
      data.toViewState(),
      96,
    );
    // Pre-change fraction at the exact same view, variant 8 and palette 11.
    expect(_colourSteps(thumb, 96), closeTo(.7298, .02));
  });

  test('full precision saved view keeps its camera and variant', () async {
    final controller = FractalController(ModuleRegistry());
    addTearDown(controller.dispose);
    final view = FractalViewState(
      pan: Vector2(-0.1689104875600984, -0.5950657770004413),
      zoom: 0.17394780430983822,
      rotation: Vector3.zero(),
    );
    const params = {
      'iterations': 500,
      'colorScheme': 11,
      'variant': 8,
      'bailout': 10.0,
    };
    expect(
      await controller.loadState(moduleId: _id, params: params, view: view),
      isTrue,
    );
    expect(controller.view.zoom, view.zoom);
    expect(controller.view.pan, view.pan);
    expect(controller.params, params);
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
