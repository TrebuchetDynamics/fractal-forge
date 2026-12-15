import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

FractalModule buildUniformSpanningTreeModule() {
  const id = 'uniform_spanning_tree';
  final parameters = [
    FractalParameter(
      id: 'side',
      label: (l) => l.treeSide,
      type: FractalParamType.integer,
      min: 2,
      max: 20,
      step: 1,
      defaultValue: 12,
    ),
    FractalParameter(
      id: 'root',
      label: (l) => l.treeRoot,
      type: FractalParamType.enumeration,
      min: 0,
      max: 4,
      step: 1,
      defaultValue: 0,
      options: [
        FractalParamOption(value: 0, label: (l) => l.treeTopLeft),
        FractalParamOption(value: 1, label: (l) => l.treeTopRight),
        FractalParamOption(value: 2, label: (l) => l.treeBottomLeft),
        FractalParamOption(value: 3, label: (l) => l.treeBottomRight),
        FractalParamOption(value: 4, label: (l) => l.treeCenter),
      ],
    ),
    FractalParameter(
      id: 'seed',
      label: (l) => l.treeSeed,
      type: FractalParamType.integer,
      min: 0,
      max: 9999,
      step: 1,
      defaultValue: 31,
    ),
    FractalParameter(
      id: 'budget',
      label: (l) => l.treeBudget,
      type: FractalParamType.integer,
      min: 1,
      max: 50000,
      step: 1,
      defaultValue: 50000,
    ),
  ];
  final presets = [
    for (final side in [12, 6, 20])
      FractalPreset(
        id: 'ust-grid-$side',
        moduleId: id,
        name: '$side × $side',
        params: {
          for (final p in parameters) p.id: p.defaultValue,
          'side': side,
        },
        view: FractalViewState.initial(),
        createdAt: DateTime.utc(2026),
        isBuiltIn: true,
      ),
  ];
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleUniformSpanningTree,
    dimension: FractalDimension.twoD,
    animationCapability: FractalAnimationCapability.stepDriven,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: presets.first,
    builtInPresets: presets,
    setUniforms: (_, _, _, _) {},
  );
}
