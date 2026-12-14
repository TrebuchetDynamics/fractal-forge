import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

FractalModule buildFkRandomClusterModule() {
  const id = 'fk_random_cluster';
  final parameters = [
    FractalParameter(
      id: 'size',
      label: (l) => l.fkSize,
      type: FractalParamType.integer,
      min: 2,
      max: 10,
      step: 1,
      defaultValue: 8,
    ),
    FractalParameter(
      id: 'p',
      label: (l) => l.fkP,
      type: FractalParamType.float,
      min: 0,
      max: 1,
      step: .01,
      defaultValue: .58,
    ),
    FractalParameter(
      id: 'q',
      label: (l) => l.fkQ,
      type: FractalParamType.float,
      min: 1,
      max: 4,
      step: .1,
      defaultValue: 2.0,
    ),
    FractalParameter(
      id: 'wired',
      label: (l) => l.fkWired,
      type: FractalParamType.boolean,
      min: 0,
      max: 1,
      step: 1,
      defaultValue: false,
    ),
    FractalParameter(
      id: 'seed',
      label: (l) => l.fkSeed,
      type: FractalParamType.integer,
      min: 0,
      max: 9999,
      step: 1,
      defaultValue: 17,
    ),
  ];
  final presets = [
    for (final weight in [2, 1, 3, 4])
      FractalPreset(
        id: 'fk-q-$weight',
        moduleId: id,
        name: 'q = $weight',
        params: {
          for (final p in parameters) p.id: p.defaultValue,
          'q': weight.toDouble(),
          'wired': weight > 2,
        },
        view: FractalViewState.initial(),
        createdAt: DateTime.utc(2026),
        isBuiltIn: true,
      ),
  ];
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleFkRandomCluster,
    dimension: FractalDimension.twoD,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: presets.first,
    builtInPresets: presets,
    setUniforms: (_, _, _, _) {},
  );
}
