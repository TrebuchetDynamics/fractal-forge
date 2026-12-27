import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/controllers/params/fractal_param_randomizer.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/elementary_ca.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart'
    show isNonFractalModule;

const _side = 48;
const _size = ui.Size.square(_side * 1.0);
const _time = 0.0;
const _seeds = [0, 1, 2, 3, 4];
const _rgbThreshold = 24;
const _discardedColorBits = 3;
const _minChange = 0.01;
const _blankThreshold = 0.97;
const _minMeanChange = 0.05;
const _repeated = 2;
const _baselinePath = 'test/catalog/edit_randomize_audit_baseline.json';
const _update = 'UPDATE_EDIT_RANDOMIZE_BASELINE';
const _repair =
    'After investigating, regenerate with $_update=1 flutter test '
    '--no-pub test/catalog/edit_randomize_audit_test.dart and review the diff.';

Future<Uint8List> _render(
  FractalModule module,
  Map<String, Object> params,
  FractalViewState view,
) async {
  final state = FractalRenderState(
    params: params,
    view: view,
    transparentBackground: false,
  );
  // Edits can switch a linear preset to a rule rendered on the CPU.
  if (usesElementaryCaGrid(module.id, params, shaderAsset: module.shaderAsset)) {
    return ElementaryCaFrame.fromState(state).rgba(_side, _side);
  }
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    module.setUniforms(shader, state, _size, _time);
    final paint = ui.Paint()..shader = shader;
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder).drawRect(ui.Offset.zero & _size, paint);
    picture = recorder.endRecording();
    frame = await picture.toImage(_side, _side);
    final bytes = (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    return Uint8List.sublistView(bytes);
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

({double changed, bool blank}) _pixels(Uint8List base, Uint8List draw) {
  var changed = 0;
  final colors = <int, int>{};
  for (var i = 0; i < draw.length; i += 4) {
    final delta =
        (base[i] - draw[i]).abs() +
        (base[i + 1] - draw[i + 1]).abs() +
        (base[i + 2] - draw[i + 2]).abs();
    if (delta > _rgbThreshold) changed++;
    // Group nearly identical colors into 5-bit bins per channel, ignoring alpha.
    final color =
        (draw[i] >> _discardedColorBits) << 10 |
        (draw[i + 1] >> _discardedColorBits) << 5 |
        (draw[i + 2] >> _discardedColorBits);
    colors[color] = (colors[color] ?? 0) + 1;
  }
  final count = draw.length ~/ 4;
  return (
    changed: changed / count,
    blank: colors.values.reduce(max) / count > _blankThreshold,
  );
}

Future<String> _measure(
  FractalModule module,
  FractalController controller,
) async {
  if (module.shaderAsset.isEmpty) return 'unmeasured: no fragment shader asset';
  final params = <String, Object>{
    for (final p in module.parameters) p.id: p.defaultValue,
    ...module.defaultPreset.params,
  };
  final anchor = module.defaultPreset.view;
  Uint8List? base;
  var small = 0;
  var blank = 0;
  var total = 0.0;
  for (final seed in _seeds) {
    final random = Random(seed);
    var target = randomFractalParams(module.parameters, params, random);
    var view = anchor;
    var renderer = module;
    if (target == null) {
      // Exercise the actual preset selection and sampler, including legacy
      // IDs that open as a parameterized module in the viewer.
      controller.selectModule(module, animate: false);
      await controller.applyPreset(module.defaultPreset);
      renderer = controller.module;
      final before = controller.params;
      base ??= await _render(renderer, before, controller.view);
      final revision = controller.viewJumpRevision;
      controller.randomizeParams(animate: false, random: random);
      target = controller.params;
      view = controller.view;
      if (revision == controller.viewJumpRevision &&
          mapEquals(before, target)) {
        return anchor.trajectory != null
            ? 'nothing: trajectory camera'
            : 'nothing: no distinct preset or bounded camera';
      }
    } else {
      base ??= await _render(module, params, anchor);
    }
    final draw = _pixels(base, await _render(renderer, target, view));
    if (draw.changed < _minChange) small++;
    if (draw.blank) blank++;
    total += draw.changed;
  }
  if (small == _seeds.length) return 'neverChanges';
  if (small >= _repeated) return 'oftenUnchanged';
  if (blank >= _repeated) return 'oftenBlank';
  if (total / _seeds.length < _minMeanChange) return 'lowMeanChange';
  return 'changes';
}

Map<String, Object> _baseline(Map<String, String> measured) {
  final groups = <String, List<String>>{
    for (final name in [
      'neverChanges',
      'oftenUnchanged',
      'oftenBlank',
      'lowMeanChange',
    ])
      name: [],
  };
  final nothing = <String, String>{};
  final unmeasured = <String, String>{};
  for (final id in measured.keys.toList()..sort()) {
    final result = measured[id]!;
    if (result.startsWith('nothing: ')) {
      nothing[id] = result.substring('nothing: '.length);
    } else if (result.startsWith('unmeasured: ')) {
      unmeasured[id] = result.substring('unmeasured: '.length);
    } else if (result != 'changes') {
      groups[result]!.add(id);
    }
  }
  return {
    'nothing': nothing,
    ...groups,
    if (groups['oftenBlank']!.contains('levy_brownian_paths'))
      'oftenBlankReasons': {
        'levy_brownian_paths':
            'At the default view, every tested path mode and jumpiness setting '
            'leaves over 97% of the 48×48 pixels in one color bin.',
      },
    if (groups['lowMeanChange']!.contains('kifs_koch_fold') ||
        groups['lowMeanChange']!.contains('inversive_limit_set_3d'))
      'lowMeanChangeReasons': {
        if (groups['lowMeanChange']!.contains('inversive_limit_set_3d'))
          'inversive_limit_set_3d':
              'Sphere Radius changes under 4% of the 48×48 pixels at every '
              'tested value, and the two presets differ on under 5%.',
        if (groups['lowMeanChange']!.contains('kifs_koch_fold'))
          'kifs_koch_fold':
              'Scale is the only shape setting and changes at most 5.2% of '
              'the 48×48 pixels at the default view.',
      },
    if (groups['neverChanges']!.contains('l_system_plants_trees'))
      'neverChangesReasons': {
        'l_system_plants_trees':
            'Branch Angle and Canopy together change under 2.5% of the 48×48 '
            'pixels at every tested pair of values.',
      },
    'unmeasured': unmeasured,
  };
}

List<String> _differences(
  Map<String, dynamic> baseline,
  Map<String, String> measured,
) {
  final expected = <String, String>{};
  for (final entry in baseline.entries) {
    // Reasons are checked by the full baseline comparison, not a separate class.
    if (entry.key == 'oftenBlankReasons' ||
        entry.key == 'lowMeanChangeReasons' ||
        entry.key == 'neverChangesReasons') {
      continue;
    }
    if (entry.key == 'unmeasured' || entry.key == 'nothing') {
      (entry.value as Map).forEach(
        (id, reason) => expected[id] = '${entry.key}: $reason',
      );
    } else {
      for (final id in entry.value as List) {
        expected[id] = entry.key;
      }
    }
  }
  final differences = <String>[];
  for (final id in {...expected.keys, ...measured.keys}) {
    final before = expected[id] ?? 'changes';
    final after = measured[id] ?? 'not in production catalog';
    if (before == after) continue;
    final change = '$before → $after';
    differences.add(
      after == 'changes' ? '$id: improved ($change)' : '$id: $change',
    );
  }
  return differences;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    // The fallback sampler texture ignores Mandelbrot Tex's color count.
    SharedPreferences.setMockInitialValues({});
    final palettes = await PaletteService.create();
    addTearDown(palettes.dispose);
  });

  test('a module that is missing from the baseline is reported', () {
    const measured = {'example': 'nothing: trajectory camera'};
    final baseline = _baseline(measured);
    (baseline['nothing'] as Map).remove('example');
    expect(_differences(baseline, measured), [
      'example: changes → nothing: trajectory camera',
    ]);
  });

  test('a module that improved must leave the baseline', () {
    const measured = {'julia': 'changes'};
    final baseline = _baseline(measured);
    (baseline['nothing'] as Map)['julia'] = 'trajectory camera';
    expect(_differences(baseline, measured), [
      'julia: improved (nothing: trajectory camera → changes)',
    ]);
  });

  test('a random range replaces the near-default rule of a Julia seed', () {
    FractalParameter seed({double? randomMin, double? randomMax}) =>
        FractalParameter(
          id: 'juliaCReal',
          label: (_) => 'Julia c real',
          type: FractalParamType.float,
          min: -2,
          max: 2,
          step: 0.01,
          defaultValue: 0.25,
          randomMin: randomMin,
          randomMax: randomMax,
        );
    final ranged = seed(randomMin: 1.0, randomMax: 1.5);
    final plain = seed();
    final drawn = <double>{};
    for (var i = 0; i < 100; i++) {
      final value = randomFractalParamValue(ranged, Random(i)) as double;
      expect(value, inInclusiveRange(1.0, 1.5), reason: 'seed $i');
      drawn.add(value);
      // Without a range the draw stays within 0.35 of the default.
      final near = randomFractalParamValue(plain, Random(i)) as double;
      expect(near, inInclusiveRange(-0.1, 0.6), reason: 'seed $i');
    }
    // The draws fill the range; they are not the default clamped to one end.
    expect(drawn.length, greaterThan(20));
  });

  test('Edit keeps the ray-step budget where it does not change the picture',
      () {
    for (final id in [
      'sculpture_mosely_snowflake',
      'sculpture_mosely_heavier',
      'sculpture_inverted_menger',
      'sculpture_recursive_aqueduct',
      'f0597_sierpinski_carpet_3d_menger_cross',
      'inversive_limit_set_3d',
    ]) {
      final module = ModuleRegistry().byId(id);
      final params = <String, Object>{
        for (final p in module.parameters) p.id: p.defaultValue,
        ...module.defaultPreset.params,
      };
      // No shape parameter is left to draw. Edit must still keep ray steps.
      for (final seed in _seeds) {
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

  for (final id in ['wolfram_rule30', 'rule90_linear_ca', 'rule150_linear_ca']) {
    test('$id: Edit draws visible rules and keeps the full slider', () async {
      final module = ModuleRegistry().byId(id);
      final rule = module.parameters.singleWhere((p) => p.id == 'rule');
      expect((rule.min, rule.max), (0, 255));
      final params = <String, Object>{
        for (final p in module.parameters) p.id: p.defaultValue,
        ...module.defaultPreset.params,
      };
      final view = module.defaultPreset.view;
      final base = await _render(module, params, view);
      final rules = <Object>{};
      for (var seed = 0; seed < 256; seed++) {
        final target = randomFractalParams(module.parameters, params, Random(seed))!;
        if (!rules.add(target['rule']!)) continue;
        final draw = _pixels(base, await _render(module, target, view));
        expect(draw.blank, isFalse, reason: 'rule ${target["rule"]}');
        expect(draw.changed, greaterThan(_minChange), reason: 'rule ${target["rule"]}');
      }
      expect(rules.length, greaterThan(10));
    });
  }

  for (final id in [
    'hopalong',
    'inversion_fold_lattice',
    'yinfinite_julia',
    'f0980_replicator_b1357_s1357',
    'f0981_fredkin_s_replicator_b1357_s02468',
    'f0995_replicator_4_b1357_s03567',
    'klausmeier_vegetation',
    'kifs_menger',
    'kifs_sierpinski_tetra',
    'kifs_koch_fold',
    'celtic_power5',
    'celtic_power7',
    'mandelbrot_tex',
    'ternary_cayley_lumen',
  ]) {
    test(
      '$id: each random draw is visible and differs from the default',
      () async {
        final module = ModuleRegistry().byId(id);
        final params = <String, Object>{
          for (final p in module.parameters) p.id: p.defaultValue,
          ...module.defaultPreset.params,
        };
        final view = module.defaultPreset.view;
        final base = await _render(module, params, view);
        for (final seed in _seeds) {
          final target = randomFractalParams(
            module.parameters,
            params,
            Random(seed),
          )!;
          final draw = _pixels(base, await _render(module, target, view));
          expect(
            draw.changed,
            greaterThan(_minChange),
            reason: 'seed $seed $target',
          );
          expect(draw.blank, isFalse, reason: 'seed $seed $target');
        }
      },
    );
  }

  test('quick Edit keeps every catalog camera fixed', () {
    final registry = ModuleRegistry();
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    for (final module in registry.modules) {
      // Number Wall has its own asynchronous grid and undo tests.
      if (module.id == 'number_wall' || isNonFractalModule(module.id)) continue;
      controller.selectModule(module, animate: false);
      final camera = controller.view;
      final revision = controller.viewJumpRevision;
      for (final seed in _seeds) {
        final before = controller.params;
        controller.randomizeEditParams(animate: false, random: Random(seed));
        final view = controller.view;
        final reason = '${module.id} seed $seed';
        expect(controller.viewJumpRevision, revision, reason: reason);
        expect(view.pan, camera.pan, reason: reason);
        expect(view.zoom, camera.zoom, reason: reason);
        expect(view.rotation, camera.rotation, reason: reason);
        expect(view.deepAnchor, camera.deepAnchor, reason: reason);
        expect(view.trajectory, camera.trajectory, reason: reason);
        expect(controller.params['colorScheme'], before['colorScheme'],
            reason: reason);
      }
    }
  });

  test('general randomization matches the production catalog baseline', () async {
    final stopwatch = Stopwatch()..start();
    final measured = <String, String>{};
    final registry = ModuleRegistry();
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    for (final module in registry.modules) {
      if (module.shaderAsset.startsWith('shaders/diagnostic/') ||
          isNonFractalModule(module.id))
        continue;
      try {
        measured[module.id] = await _measure(module, controller);
      } catch (error) {
        measured[module.id] =
            'unmeasured: ${error.toString().split('\n').first}';
      }
    }
    final actual = _baseline(measured);
    expect(
      (actual['nothing'] as Map).length,
      lessThanOrEqualTo(12),
      reason: '${actual['nothing']}',
    );
    final counts = <String, int>{};
    for (final result in measured.values) {
      final name = result.split(':').first;
      counts[name] = (counts[name] ?? 0) + 1;
    }
    print('Edit: ${measured.length} modules in ${stopwatch.elapsed}, $counts');
    final file = File(_baselinePath);
    if (Platform.environment[_update] == '1') {
      file.writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(actual)}\n',
      );
      return;
    }
    if (!file.existsSync()) fail('Missing $_baselinePath. $_repair');
    final baseline =
        jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final differences = _differences(baseline, measured);
    if (differences.isNotEmpty) fail('${differences.join('\n')}\n$_repair');
    expect(baseline, actual, reason: 'Keep IDs sorted and unique. $_repair');
  }, timeout: const Timeout(Duration(minutes: 10)));
}
