// Third-party: openai-bernoulli-153, see THIRD_PARTY_NOTICES.md
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

FractalModule buildSelfSimilarMeasureModule() {
  const id = 'self_similar_measure';
  final controls = <FractalParameter>[];
  void add(String key, LocalizedText label, double min, double max, int value) {
    controls.add(
      FractalParameter(
        id: key,
        label: label,
        type: FractalParamType.integer,
        min: min,
        max: max,
        step: 1,
        defaultValue: value,
      ),
    );
  }

  for (var i = 1; i <= 3; i++) {
    add('rate$i', (l) => l.measureRate(i), -11, 11, 4);
    add('shift$i', (l) => l.measureShift(i), -12, 12, [0, 8, 4][i - 1]);
    // Keeping one positive weight makes normalization well-defined.
    add(
      'weight$i',
      (l) => l.measureWeight(i),
      i == 1 ? 1 : 0,
      10,
      i == 3 ? 0 : 1,
    );
  }

  FractalPreset preset(
    String key,
    String name, [
    Map<String, int> edits = const {},
  ]) => FractalPreset(
    id: '$id-$key',
    moduleId: id,
    name: name,
    params: {
      for (final control in controls) control.id: control.defaultValue,
      ...edits,
    },
    view: FractalViewState.initial(),
    createdAt: DateTime.utc(2026),
    isBuiltIn: true,
  );

  final presets = [
    preset('cantor', 'Cantor · 1:1'),
    preset('weighted', 'Cantor · 1:3', {'weight2': 3}),
    // f1 ∘ f3 and f2 ∘ f1 coincide, despite three distinct generators.
    preset('overlap', 'Exact overlap', {
      'shift2': 2,
      'shift3': 6,
      'weight3': 1,
    }),
    for (final n in [5, 6, 7])
      preset('bernoulli-$n', 'Bernoulli · λ = $n/12', {
        'rate1': n,
        'rate2': n,
        'shift2': 12 - n,
      }),
  ];
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleSelfSimilarMeasure,
    dimension: FractalDimension.twoD,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: controls,
    defaultPreset: presets.first,
    builtInPresets: presets,
    setUniforms: (_, _, _, _) {},
  );
}
