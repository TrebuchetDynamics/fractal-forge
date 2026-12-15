import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

String dimerLayerName(AppLocalizations l, int layer) => switch (layer) {
  1 => l.dimerA,
  2 => l.dimerB,
  3 => l.dimerLoops,
  _ => l.dimerOverlay,
};

FractalModule buildDoubleDimerModule() {
  const id = 'double_dimer';
  final parameters = [
    FractalParameter(
      id: 'layer',
      label: (l) => l.dimerLayer,
      type: FractalParamType.enumeration,
      min: 0,
      max: 3,
      step: 1,
      defaultValue: 0,
      options: [
        for (var i = 0; i < 4; i++)
          FractalParamOption(value: i, label: (l) => dimerLayerName(l, i)),
      ],
    ),
    FractalParameter(
      id: 'side',
      label: (l) => l.dimerGrid,
      type: FractalParamType.enumeration,
      min: 2,
      max: 8,
      step: 2,
      defaultValue: 8,
      options: [
        for (final n in [2, 4, 6, 8])
          FractalParamOption(value: n, label: (_) => '$n × $n'),
      ],
    ),
    FractalParameter(
      id: 'seed',
      label: (l) => l.dimerSeed,
      type: FractalParamType.integer,
      min: 0,
      max: 9999,
      step: 1,
      defaultValue: 199,
    ),
    FractalParameter(
      id: 'budget',
      label: (l) => l.dimerBudget,
      type: FractalParamType.integer,
      min: 1,
      max: 10000,
      step: 1,
      defaultValue: 10000,
    ),
  ];
  final presets = [
    for (final seed in [199, 76, 12])
      FractalPreset(
        id: 'double-dimer-$seed',
        moduleId: id,
        name: '8 × 8 · #$seed',
        params: {
          for (final p in parameters) p.id: p.defaultValue,
          'seed': seed,
        },
        view: FractalViewState.initial(),
        createdAt: DateTime.utc(2026),
        isBuiltIn: true,
      ),
  ];
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleDoubleDimer,
    dimension: FractalDimension.twoD,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: presets.first,
    builtInPresets: presets,
    setUniforms: (_, _, _, _) {},
  );
}
