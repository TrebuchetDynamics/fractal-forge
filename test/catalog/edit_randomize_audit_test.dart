import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/controllers/params/fractal_param_randomizer.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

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
const _minPresets = 2;
const _baselinePath = 'test/catalog/edit_randomize_audit_baseline.json';
const _update = 'UPDATE_EDIT_RANDOMIZE_BASELINE';
const _repair =
    'After investigating, regenerate with $_update=1 flutter test '
    '--no-pub test/catalog/edit_randomize_audit_test.dart and review the diff.';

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
      _time,
    );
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

Future<String> _measure(FractalModule module) async {
  if (module.shaderAsset.isEmpty) return 'unmeasured: no fragment shader asset';
  final params = <String, Object>{
    for (final p in module.parameters) p.id: p.defaultValue,
    ...module.defaultPreset.params,
  };
  final base = await _render(module, params);
  var small = 0;
  var blank = 0;
  var total = 0.0;
  for (final seed in _seeds) {
    final target = randomFractalParams(module.parameters, params, Random(seed));
    if (target == null) {
      return module.builtInPresets.length < _minPresets ? 'nothing' : 'preset';
    }
    final draw = _pixels(base, await _render(module, target));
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
      'nothing',
      'preset',
      'neverChanges',
      'oftenUnchanged',
      'oftenBlank',
      'lowMeanChange',
    ])
      name: [],
  };
  final unmeasured = <String, String>{};
  for (final id in measured.keys.toList()..sort()) {
    final result = measured[id]!;
    if (result.startsWith('unmeasured: ')) {
      unmeasured[id] = result.substring('unmeasured: '.length);
    } else if (result != 'changes') {
      groups[result]!.add(id);
    }
  }
  return {...groups, 'unmeasured': unmeasured};
}

List<String> _differences(
  Map<String, dynamic> baseline,
  Map<String, String> measured,
) {
  final expected = <String, String>{};
  for (final entry in baseline.entries) {
    if (entry.key == 'unmeasured') {
      (entry.value as Map).forEach(
        (id, reason) => expected[id] = 'unmeasured: $reason',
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
  test('a module that is missing from the baseline is reported', () {
    const measured = {'example': 'nothing'};
    final baseline = _baseline(measured);
    (baseline['nothing'] as List).remove('example');
    expect(_differences(baseline, measured), ['example: changes → nothing']);
  });

  test('a module that improved must leave the baseline', () {
    const measured = {'julia': 'changes'};
    final baseline = _baseline(measured);
    (baseline['nothing'] as List).add('julia');
    expect(_differences(baseline, measured), [
      'julia: improved (nothing → changes)',
    ]);
  });

  test('quick Edit matches the production catalog baseline', () async {
    final stopwatch = Stopwatch()..start();
    final measured = <String, String>{};
    for (final module in ModuleRegistry().modules) {
      if (module.shaderAsset.startsWith('shaders/diagnostic/') ||
          isNonFractalModule(module.id))
        continue;
      try {
        measured[module.id] = await _measure(module);
      } catch (error) {
        measured[module.id] =
            'unmeasured: ${error.toString().split('\n').first}';
      }
    }
    final actual = _baseline(measured);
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
