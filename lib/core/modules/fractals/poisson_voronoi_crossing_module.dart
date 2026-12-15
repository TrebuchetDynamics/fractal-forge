import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

FractalModule buildPoissonVoronoiCrossingModule() {
  const id = 'poisson_voronoi_crossing';
  final parameters = [
    FractalParameter(
      id: 'probability',
      label: (l) => l.vorProbability,
      type: FractalParamType.float,
      min: 0,
      max: 1,
      step: .01,
      defaultValue: .60,
    ),
    FractalParameter(
      id: 'seed',
      label: (l) => l.vorSeed,
      type: FractalParamType.integer,
      min: 0,
      max: 9999,
      step: 1,
      defaultValue: 17,
    ),
    FractalParameter(
      id: 'budget',
      label: (l) => l.vorBudget,
      type: FractalParamType.integer,
      min: 1,
      max: 180,
      step: 1,
      defaultValue: 180,
    ),
  ];
  final presets = [
    for (final percent in [60, 35, 50, 75])
      FractalPreset(
        id: 'voronoi-p-$percent',
        moduleId: id,
        name: 'p = ${(percent / 100).toStringAsFixed(2)}',
        params: {
          for (final p in parameters) p.id: p.defaultValue,
          'probability': percent / 100,
        },
        view: FractalViewState.initial(),
        createdAt: DateTime.utc(2026),
        isBuiltIn: true,
      ),
  ];
  return FractalModule(
    id: id,
    displayName: (l) => l.modulePoissonVoronoiCrossing,
    dimension: FractalDimension.twoD,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: presets.first,
    builtInPresets: presets,
    setUniforms: (_, _, _, _) {},
  );
}
