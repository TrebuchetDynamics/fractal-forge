import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_session.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

import '../helpers/fractal_controller_widget_harness.dart';

const _id = 'tricorn_power8_julia';
const _asset =
    'shaders/escape_time_family/families/tricorn/julia_sets/tricorn_power_julia_gpu.frag';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=tricorn_power8_julia'
    '&z=0.3557596&x=0.116176&y=-0.093953&p.colorScheme=57'
    '&p.juliaImag=-0.39&p.juliaRe=0.17&p.power=3.4';
const _params = {
  'iterations': 200,
  'bailout': 4.0,
  'colorScheme': 57,
  'power': 3.4,
  'juliaRe': 0.17,
  'juliaImag': -0.39,
};
final _saved = FractalViewState(
  pan: Vector2(0.11617645491523906, -0.09395336236576296),
  zoom: 0.35575962032590736,
  rotation: Vector3.zero(),
);

Future<Uint32List> _render(
  FractalController controller,
  ui.FragmentProgram program,
  int side,
) async {
  final size = Size.square(side.toDouble());
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? image;
  try {
    controller.module.setUniforms(
      shader,
      FractalRenderState(
        params: controller.params,
        view: controller.view,
        transparentBackground: controller.transparentBackground,
      ),
      size,
      0,
    );
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(Offset.zero & size, Paint()..shader = shader);
    picture = recorder.endRecording();
    image = await picture.toImage(side, side);
    final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    return Uint32List.sublistView(bytes);
  } finally {
    image?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FractalControllerWidgetHarness harness;
  late FractalController controller;
  late FractalModule module;
  setUp(() {
    harness = FractalControllerWidgetHarness();
    controller = harness.controller;
    module = harness.registry.byId(_id);
    controller.selectModule(module, animate: false);
  });
  tearDown(() => harness.dispose());

  testWidgets('Tricorn⁸ Julia controls, saved preset and compact viewer link', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    expect(module.shaderAsset, _asset);
    expect(module.animationCapability, FractalAnimationCapability.static);
    expect(
      {for (final p in module.parameters) p.id: (p.min, p.max, p.step)},
      {
        'iterations': (20, 500, 1),
        'bailout': (2, 8, .1),
        'colorScheme': (0, 63, 1),
        'power': (1, 24, .05),
        'juliaRe': (-2, 2, .01),
        'juliaImag': (-2, 2, .01),
      },
    );
    controller.updateView(_saved);
    await tester.pumpWidget(harness.wrapScaffold(const FractalControlsHud()));
    await tester.pumpAndSettle();
    final l10n = AppLocalizations.of(
      tester.element(find.byType(FractalControlsHud)),
    )!;
    for (final p in module.parameters) {
      if (p.id == 'colorScheme') {
        // The viewer's palette picker lives outside the parameter HUD.
        expect(p.options.map((o) => o.value), contains(57));
        controller.updateParam(p.id, 57);
        continue;
      }
      final slider = find.descendant(
        of: find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == p.label(l10n),
        ),
        matching: find.byType(Slider),
      );
      tester.widget<Slider>(slider).onChanged!(_params[p.id]!.toDouble());
      await tester.pump();
    }
    expect(controller.params, _params);
    final store = await PresetStore.create();
    await store.saveUserPreset(
      module.defaultPreset.copyWith(
        id: 'saved',
        isBuiltIn: false,
        view: controller.view,
        params: controller.params,
      ),
    );
    controller.resetSession();
    await controller.applyPreset((await store.loadUserPresets(_id)).single);
    expect(controller.params, _params);
    expect(encodeSavedView(controller.view), encodeSavedView(_saved));
    final uri = buildViewerShareUri(
      moduleId: _id,
      params: controller.params,
      view: controller.view,
      controller: controller,
    ).uri;
    expect(uri.toString(), _url);
    final link = DeepLinkService.parseIncomingLink(_url)!;
    expect(link.type, _id);
    expect(
      await controller.loadState(
        moduleId: link.type,
        params: link.toParams(),
        view: link.toViewState(),
      ),
      isTrue,
    );
    expect(controller.params, _params);
    expect(controller.view.pan, Vector2(.116176, -.093953));
    expect(controller.view.zoom, .3557596);
  });

  test(
    'Tricorn⁸ Julia opens and resets with the full boundary in frame',
    () async {
      final preset = module.defaultPreset;
      expect(preset.params, {
        ..._params,
        'colorScheme': 0,
        'power': 8,
        'juliaRe': -.2,
        'juliaImag': .5,
      });
      await controller.applyPreset(preset);
      const side = 96;
      final pixels = await _render(
        controller,
        await ui.FragmentProgram.fromAsset(module.shaderAsset),
        side,
      );
      final interior = pixels[side * (side ~/ 2) + side ~/ 2];
      expect(
        pixels.where((p) => p == interior).length / pixels.length,
        inInclusiveRange(.2, .65),
      );
      // The 960×640 viewer's bottom toolbar covers the last 89 logical px.
      // Allow 14 of the 96 rows for it, not just the outermost row.
      expect(
        pixels.skip(side * (side - 14)),
        isNot(contains(interior)),
        reason: 'lower lobes hidden by the toolbar',
      );
      expect(controller.view.pan, Vector2.zero());
      expect(controller.view.zoom, .3);
      controller.resetView(viewport: const Size(800, 480));
      expect(encodeSavedView(controller.view), encodeSavedView(preset.view));
    },
  );

  test(
    '100 seeded Tricorn⁸ Julia draws stay renderable at the saved camera',
    () async {
      await controller.loadState(module: module, params: _params, view: _saved);
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      // Transparent interior distinguishes bounded pixels from black relief shadows.
      controller.setTransparentBackground(true);
      final random = Random(1058);
      for (var i = 0; i < 100; i++) {
        final previous = controller.params;
        controller.randomizeParams(random: random, animate: false);
        final params = controller.params;
        expect(params, isNot(previous));
        expect(controller.module.shaderAsset, _asset);
        expect(encodeSavedView(controller.view), encodeSavedView(_saved));
        for (final p in module.parameters) {
          final value = params[p.id]! as num;
          expect(value.isFinite, isTrue);
          expect(value, inInclusiveRange(p.min, p.max));
          expect(value / p.step, closeTo((value / p.step).round(), 1e-8));
        }
        expect(
          [params['iterations'], params['bailout'], params['colorScheme']],
          [200, 4, 57],
        );
        final pixels = await _render(controller, program, 48);
        expect(
          pixels.where((pixel) => pixel == 0).length / pixels.length,
          inInclusiveRange(.1, .65),
          reason: 'bounded area for draw $i: $params',
        );
        expect(
          pixels.toSet().length,
          greaterThan(20),
          reason: 'draw $i: $params',
        );
      }
    },
  );

  test('Tricorn⁸ Julia shallow frame', () async {
    await controller.loadState(module: module, params: _params, view: _saved);
    final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
    final frame = await _render(controller, program, 160);
    expect(frame.toSet().length, greaterThan(20));
    expect(encodeSavedView(controller.view), encodeSavedView(_saved));
    expect(controller.params, _params);

    // Run this test alone (--plain-name 'Tricorn⁸ Julia shallow frame') with
    // TRICORN_BASELINE_US=record on the base, then pass the printed median on
    // the candidate. Flutter 3.47.9, Linux x64 flutter_tester, Ryzen 9 5900X,
    // taskset -c 2, including RGBA readback: 317f613d6 107358 µs → 110230 µs
    // (+2.68%). Compare on the same machine, not against a CI-wide budget.
    final baseline = Platform.environment['TRICORN_BASELINE_US'];
    if (baseline == null) return;
    final times = <int>[];
    for (var i = -5; i < 31; i++) {
      final watch = Stopwatch()..start();
      await _render(controller, program, 160);
      if (i >= 0) times.add(watch.elapsedMicroseconds);
    }
    times.sort();
    final median = times[times.length ~/ 2];
    debugPrint('Tricorn⁸ Julia 160px n=${times.length} median_us=$median');
    if (baseline != 'record') {
      expect(median, lessThanOrEqualTo(int.parse(baseline) * 1.10));
    }
  });
}
