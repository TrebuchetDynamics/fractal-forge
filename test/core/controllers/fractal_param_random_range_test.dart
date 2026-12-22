import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/controllers/params/fractal_param_randomizer.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

FractalParameter _float({double? randomMin, double? randomMax}) =>
    FractalParameter(
      id: 'value',
      label: (_) => 'Value',
      type: FractalParamType.float,
      min: 0,
      max: 10,
      step: 0.01,
      defaultValue: 5.0,
      randomMin: randomMin,
      randomMax: randomMax,
    );

// Same measurement as test/catalog/edit_randomize_audit_test.dart.
const _side = 48;
const _size = ui.Size.square(_side * 1.0);

Future<Uint8List> _render(
  FractalModule module,
  Map<String, Object> params,
) async {
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    module.setUniforms(
      shader,
      FractalRenderState(
        params: params,
        view: module.defaultPreset.view,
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
    frame = await picture.toImage(_side, _side);
    final bytes = (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    return Uint8List.fromList(Uint8List.sublistView(bytes));
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

({double changed, double dominant}) _pixels(Uint8List base, Uint8List draw) {
  var changed = 0;
  final colors = <int, int>{};
  for (var i = 0; i < draw.length; i += 4) {
    final delta =
        (base[i] - draw[i]).abs() +
        (base[i + 1] - draw[i + 1]).abs() +
        (base[i + 2] - draw[i + 2]).abs();
    if (delta > 24) changed++;
    final color =
        (draw[i] >> 3) << 10 | (draw[i + 1] >> 3) << 5 | (draw[i + 2] >> 3);
    colors[color] = (colors[color] ?? 0) + 1;
  }
  final count = draw.length ~/ 4;
  return (
    changed: changed / count,
    dominant: colors.values.reduce(max) / count,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('random range narrows draws but not the slider', () {
    final narrowed = _float(randomMin: 2, randomMax: 3);
    final plain = _float();
    final source = Random(1021);
    final original = Random(1021);
    final restricted = Random(1021);
    for (var draw = 0; draw < 100; draw++) {
      final value = randomFractalParamValue(narrowed, restricted);
      expect(value, inInclusiveRange(2.0, 3.0), reason: 'draw $draw');
      // Null fields keep the existing draw: same source use, same value.
      final raw = original.nextDouble() * 10;
      expect(
        randomFractalParamValue(plain, source),
        roundFractalParamValueToStep(raw, 0.01),
        reason: 'draw $draw',
      );
    }
    expect(narrowed.min, 0);
    expect(narrowed.max, 10);
  });

  test('step rounding cannot move a draw outside the random range', () {
    final param = _float(randomMin: 2.004, randomMax: 2.006);
    for (var seed = 0; seed < 10; seed++) {
      expect(
        randomFractalParamValue(param, Random(seed)),
        inInclusiveRange(2.004, 2.006),
      );
    }
  });

  test('random range narrows integer draws', () {
    final param = FractalParameter(
      id: 'count',
      label: (_) => 'Count',
      type: FractalParamType.integer,
      min: 0,
      max: 10,
      step: 1,
      defaultValue: 5,
      randomMin: 2,
      randomMax: 3,
    );
    final values = {
      for (var seed = 0; seed < 100; seed++)
        randomFractalParamValue(param, Random(seed)),
    };
    expect(values, {2, 3});
  });

  test('Edit keeps the ray-step budget where it does not change the picture',
      () {
    for (final id in [
      'sculpture_mosely_snowflake',
      'sculpture_recursive_aqueduct',
      'f0597_sierpinski_carpet_3d_menger_cross',
      'inversive_limit_set_3d',
    ]) {
      final module = ModuleRegistry().byId(id);
      final params = <String, Object>{
        for (final p in module.parameters) p.id: p.defaultValue,
        ...module.defaultPreset.params,
      };
      // No parameter is left to draw, so Edit uses its preset or camera rule.
      for (var seed = 0; seed < 5; seed++) {
        expect(
          randomFractalParams(module.parameters, params, Random(seed)),
          isNull,
          reason: '$id seed $seed',
        );
      }
    }
    final menger = ModuleRegistry().byId('kifs_menger');
    final params = <String, Object>{
      for (final p in menger.parameters) p.id: p.defaultValue,
      ...menger.defaultPreset.params,
    };
    for (var seed = 0; seed < 20; seed++) {
      final target = randomFractalParams(
        menger.parameters,
        params,
        Random(seed),
      )!;
      expect(target['steps'], params['steps'], reason: 'seed $seed');
      expect(target['power'], isNot(params['power']), reason: 'seed $seed');
    }
  });

  for (final id in [
    'buffalo_cubic',
    'buffalo_power6_julia',
    'celtic_power6_julia',
    'burning_ship',
    'perpendicular_burning_ship',
    'perpendicular_burning_ship_julia',
    'tricorn_cubic',
    'tricorn_power4_julia',
    'tricorn_cubic_julia',
    'tricorn_power6_julia',
    'f0138_tricorn_z_1_5',
    'f0139_tricorn_z_2_5',
    'mandelbar_power7',
    'coral_growth_3d',
    'quaternion_julia_cubic_3d',
    'recursive_sine_sphere',
    'kifs_menger',
    'kifs_sierpinski_tetra',
    'kifs_koch_fold',
  ]) {
    test(
      '$id: each random draw is visible and differs from the default',
      () async {
        final module = ModuleRegistry().byId(id);
        final params = <String, Object>{
          for (final p in module.parameters) p.id: p.defaultValue,
          ...module.defaultPreset.params,
        };
        final base = await _render(module, params);
        for (var seed = 0; seed < 5; seed++) {
          final target = randomFractalParams(
            module.parameters,
            params,
            Random(seed),
          )!;
          final draw = _pixels(base, await _render(module, target));
          expect(draw.changed, greaterThan(0.01), reason: 'seed $seed $target');
          expect(
            draw.dominant,
            lessThanOrEqualTo(0.97),
            reason: 'seed $seed $target',
          );
        }
      },
    );
  }
}
