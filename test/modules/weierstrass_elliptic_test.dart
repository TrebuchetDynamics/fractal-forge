import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/auto_explore/auto_explore_zoom_planner.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _id = 'f0534_weierstrass_elliptic';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=$_id&z=0.9609527&x=-0.284821&y=0.353986&p.colorScheme=5';
const _params = {
  'g2': 4.0,
  'iterations': 215,
  'bailout': 4.0,
  'colorScheme': 5,
};
const _saved = {
  'panX': -0.2848206042514833,
  'panY': 0.35398639446051894,
  'zoom': 0.9609526790570018,
  'rotX': 0.0,
  'rotY': 0.0,
  'rotZ': 0.0,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId(_id);
  final preset = module.defaultPreset;
  late ui.FragmentProgram program;
  setUpAll(() async {
    program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  });

  test('f0534 control contract and opening frame', () {
    final en = lookupAppLocalizations(const ui.Locale('en'));
    expect(
      {
        for (final p in module.parameters)
          p.id: (
            p.label(en),
            p.type,
            p.min,
            p.max,
            p.step,
            p.defaultValue,
            p.showInControls,
          ),
      },
      {
        'g2': ('g₂', FractalParamType.float, -8, 8, .1, 4, true),
        'iterations': (
          'Iterations',
          FractalParamType.integer,
          20,
          500,
          1,
          215,
          true,
        ),
        'bailout': ('Bailout', FractalParamType.float, 2, 8, .1, 4, true),
        'colorScheme': (
          'Color Scheme',
          FractalParamType.enumeration,
          0,
          63,
          1,
          0,
          true,
        ),
      },
    );
    expect(preset.params, {..._params, 'colorScheme': 0});
    expect(preset.view.pan, Vector2(-1.2, 0));
    expect(preset.view.zoom, .2);
  });

  test('Mix and Tour open the same frame as the catalog', () {
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    controller.selectModule(module, animate: false, resetView: true);
    expect(encodeSavedView(controller.view), encodeSavedView(preset.view));
  });

  test(
    'full save and compact link each round-trip at their own precision',
    () async {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      final link = DeepLinkService.parseIncomingLink(_url)!;
      expect(link.type, _id);
      expect(link.toParams(), {'colorScheme': 5});
      final compact = {
        ..._saved,
        'panX': -.284821,
        'panY': .353986,
        'zoom': .9609527,
      };
      for (final (view, params, expected) in [
        (decodeSavedView(_id, _saved), _params, _saved),
        (link.toViewState(), link.toParams(), compact),
      ]) {
        expect(
          await controller.loadState(moduleId: _id, params: params, view: view),
          isTrue,
        );
        expect(controller.params, _params);
        expect(encodeSavedView(controller.view), expected);
        expect(
          DeepLinkService.buildWebUri(
            moduleId: controller.module.id,
            params: controller.params,
            view: controller.view,
          ).toString(),
          _url,
        );
      }
    },
  );

  test(
    'invalid control values fail before replacing the current state',
    () async {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(module, animate: false);
      for (final (key, value) in [
        ('g2', 9),
        ('g2', double.nan),
        ('bailout', 'bad'),
        ('bailout', 1),
        ('iterations', 501),
        ('iterations', 20.5),
        ('colorScheme', 64),
        ('colorScheme', 1.5),
      ]) {
        final error = isA<FormatException>().having(
          (e) => e.message,
          'message',
          allOf(contains(_id), contains(key)),
        );
        await expectLater(
          controller.loadState(
            moduleId: _id,
            params: {key: value},
            view: decodeSavedView(_id, _saved),
          ),
          throwsA(error),
        );
        expect(() => controller.updateParam(key, value), throwsA(error));
        expect(controller.params, preset.params);
        expect(controller.view.pan, preset.view.pan);
      }
    },
  );

  test(
    'bad share controls reach validation instead of vanishing or rounding',
    () async {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      final original = controller.module;
      for (final (query, key) in [
        ('p.g2=NaN', 'g2'),
        ('p.g2=1e999', 'g2'),
        ('param.bailout=null', 'bailout'),
        ('p.iterations=bad', 'iterations'),
        ('iterations=20.5', 'iterations'),
        ('colorScheme=-1', 'colorScheme'),
        ('bailout=bad', 'bailout'),
      ]) {
        final link = DeepLinkService.parseIncomingLink('$_url&$query')!;
        await expectLater(
          controller.loadState(
            moduleId: link.type,
            params: link.toParams(),
            view: link.toViewState(),
          ),
          throwsA(
            isA<FormatException>().having(
              (e) => e.message,
              'message',
              contains('$_id: $key'),
            ),
          ),
          reason: query,
        );
        expect(controller.module, same(original));
      }
      final sibling = DeepLinkService.parseIncomingLink(
        'fractalforge://view?type=weierstrass_elliptic&p.g2=NaN&iterations=20.5',
      )!;
      expect(sibling.toParams(), {'iterations': 21});
    },
  );

  test('float ceiling limits exploration, not stored cameras', () async {
    const policy = PrecisionLadderPolicy();
    expect(policy.gpuRenderableCeilingZoom(_id), 1e7);
    const planner = AutoExploreZoomPlanner(
      config: AutoExploreConfig(precisionHeadroom: 1),
      deepZoomBackend: true,
    );
    final peak = planner.peakZoomCandidates(baseZoom: 2e7, moduleId: _id);
    expect(peak.precisionLimited, isTrue);
    expect(peak.hardMaxZoom, 1e7);
    expect(
      FractalViewInputBounds.maxZoomFor(
        moduleId: _id,
        params: preset.params,
        deepZoomBackend: true,
      ),
      1e12,
    );
    expect(
      policy
          .decide(moduleId: _id, dimension: module.dimension, zoom: 2e7)
          .renderPath,
      PrecisionLadderRenderPath.gpuFloat,
    );
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    final view = preset.view.copyWith(
      zoom: 2e7,
      rotation: Vector3(.1, -.2, .3),
    );
    await controller.loadState(moduleId: _id, params: _params, view: view);
    expect(encodeSavedView(controller.view), encodeSavedView(view));
  });

  Future<Uint8List> render(
    FractalModule target,
    FractalViewState view, {
    Map<String, Object>? params,
    int side = 96,
    double time = 0,
    bool transparent = false,
    ui.FragmentProgram? baseline,
  }) async {
    final shader = (baseline ?? program).fragmentShader();
    ui.Picture? picture;
    ui.Image? image;
    try {
      final size = ui.Size.square(side.toDouble());
      if (baseline == null) {
        target.setUniforms(
          shader,
          FractalRenderState(
            params: params ?? target.defaultPreset.params,
            view: view,
            transparentBackground: transparent,
          ),
          size,
          time,
        );
      } else {
        // Freeze the baseline camera and controls independently of the module.
        const floats = <double>[0, 192, 192, -1.2, 0, .2, 215, 4, 0, 2, 4];
        for (var i = 0; i < floats.length; i++) {
          shader.setFloat(i, floats[i]);
        }
      }
      final recorder = ui.PictureRecorder();
      ui.Canvas(
        recorder,
      ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
      picture = recorder.endRecording();
      image = await picture.toImage(side, side);
      return (await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!.buffer.asUint8List();
    } finally {
      image?.dispose();
      picture?.dispose();
      shader.dispose();
    }
  }

  // Mean RGB in 4x4 spatial bins. Allow minor float variation along chaotic
  // boundaries across CPUs, but require byte-identical replays on one backend.
  void checkFingerprint(Uint8List rgba, List<List<int>> expected) {
    final sums = List.filled(16, 0);
    for (var i = 0; i < 96 * 96; i++) {
      final bin = (i ~/ 96 ~/ 24) * 4 + (i % 96 ~/ 24);
      sums[bin] += rgba[4 * i] + rgba[4 * i + 1] + rgba[4 * i + 2];
    }
    for (var i = 0; i < sums.length; i++) {
      expect(
        sums[i] / (24 * 24 * 3),
        closeTo(expected[i ~/ 4][i % 4], 4),
        reason: 'bin $i',
      );
    }
    expect(rgba.buffer.asUint32List().toSet().length, greaterThan(300));
  }

  test('static Laurent boundary at opening and 10x magnification', () async {
    for (final (view, fingerprint) in [
      (
        preset.view,
        [
          [189, 190, 162, 152],
          [163, 166, 154, 145],
          [163, 166, 154, 145],
          [189, 190, 162, 152],
        ],
      ),
      (
        preset.view.copyWith(zoom: 2, pan: Vector2(-.25, .35)),
        [
          [175, 179, 166, 75],
          [171, 174, 177, 158],
          [180, 171, 176, 171],
          [171, 190, 190, 183],
        ],
      ),
    ]) {
      final pixels = await render(module, view);
      checkFingerprint(pixels, fingerprint);
      expect(await render(module, view, time: 12345), pixels);
    }
  });

  test(
    'controls change the orbit or palette; zero g2 is not a default sentinel',
    () async {
      final pixels = await render(module, preset.view);
      for (final entry in {
        'g2': 0,
        'iterations': 20,
        'bailout': 8,
        'colorScheme': 5,
      }.entries) {
        expect(
          await render(
            module,
            preset.view,
            params: {...preset.params, entry.key: entry.value},
          ),
          isNot(equals(pixels)),
          reason: entry.key,
        );
      }
      final transparent = await render(module, preset.view, transparent: true);
      expect(
        transparent.buffer.asUint32List().where((p) => p == 0).length,
        inInclusiveRange(950, 1060),
      );
    },
  );

  test('the unprefixed shader sibling keeps its pre-fix image', () async {
    final sibling = registry.byId('weierstrass_elliptic');
    expect(sibling.shaderAsset, module.shaderAsset);
    checkFingerprint(await render(sibling, sibling.defaultPreset.view), [
      [165, 167, 166, 162],
      [165, 173, 158, 159],
      [168, 163, 157, 161],
      [176, 155, 166, 177],
    ]);
  });

  if (const bool.fromEnvironment('BENCHMARK_WEIERSTRASS')) {
    test('default 192px render median stays within 10% of baseline', () async {
      // ubuntu-24.04 hosts differ in CPU speed. Compile the checked-in
      // reference with flutter_tester's compiler, outside the timed region.
      final engine = File(Platform.resolvedExecutable).parent.path;
      const asset = 'weierstrass_elliptic_baseline.frag';
      final build = await Process.run('timeout', [
        '15',
        '$engine/impellerc',
        '--sksl',
        '--runtime-stage-vulkan',
        '--iplr',
        '--input=test/modules/fixtures/$asset',
        '--include=$engine/shader_lib',
        '--sl=build/unit_test_assets/$asset',
        '--spirv=build/$asset.spirv',
      ]);
      expect(build.exitCode, 0, reason: '${build.stdout}${build.stderr}');
      final baseline = await ui.FragmentProgram.fromAsset(asset);
      final reference = <int>[];
      final samples = <int>[];
      for (var i = 0; i < 14; i++) {
        final timer = Stopwatch()..start();
        await render(module, preset.view, side: 192, baseline: baseline);
        if (i >= 3) reference.add(timer.elapsedMicroseconds);
        timer.reset();
        await render(module, preset.view, side: 192);
        if (i >= 3) samples.add(timer.elapsedMicroseconds);
      }
      reference.sort();
      samples.sort();
      final baselineUs = reference[reference.length ~/ 2];
      final median = samples[samples.length ~/ 2];
      debugPrint('f0534 baseline µs: $reference, median $baselineUs');
      debugPrint('f0534 render µs: $samples, median $median');
      expect(median, lessThanOrEqualTo(baselineUs * 1.10));
    });
  }
}
