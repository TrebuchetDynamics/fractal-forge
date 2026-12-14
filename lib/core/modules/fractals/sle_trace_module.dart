import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

FractalModule buildSleTraceModule() {
  const id = 'sle_trace';
  FractalParameter control(
    String key,
    LocalizedText label,
    double min,
    double max,
    int value,
  ) => FractalParameter(
    id: key,
    label: label,
    type: FractalParamType.integer,
    min: min,
    max: max,
    step: 1,
    defaultValue: value,
  );

  final parameters = [
    control('kappa', (l) => l.sleKappa, 1, 7, 2),
    control('steps', (l) => l.sleSteps, 64, 320, 256),
    control('millis', (l) => l.sleMillis, 1, 10, 8),
    control('seed', (l) => l.sleSeed, 0, 9999, 73),
  ];
  final presets = [
    for (final k in [2, 3, 4, 6])
      FractalPreset(
        id: 'sle-kappa-$k',
        moduleId: id,
        name: 'SLE · κ = $k',
        params: {for (final p in parameters) p.id: p.defaultValue, 'kappa': k},
        view: FractalViewState.initial(),
        createdAt: DateTime.utc(2026),
        isBuiltIn: true,
      ),
  ];
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleSleTrace,
    dimension: FractalDimension.twoD,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: presets.first,
    builtInPresets: presets,
    setUniforms: (_, _, _, _) {},
  );
}
