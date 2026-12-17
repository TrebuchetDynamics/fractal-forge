// Third-party: baker-map, see THIRD_PARTY_NOTICES.md
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/built_in_preset_contract.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

/// Finite stretch-and-stack iterates on the half-open unit square.
FractalModule buildBakerMapModule() {
  const id = 'baker_map';
  const steps = 3;
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleBakerMap,
    dimension: FractalDimension.twoD,
    shaderAsset: 'shaders/strange_attractors/baker_map_gpu.frag',
    animationCapability: FractalAnimationCapability.static,
    parameters: [
      FractalParameter(
        id: 'steps',
        label: (l) => l.paramSteps,
        type: FractalParamType.integer,
        min: 0,
        max: 12,
        step: 1,
        defaultValue: steps,
      ),
    ],
    defaultPreset: catalogPreset(
      id: '$id-default',
      moduleId: id,
      name: 'Default',
      params: const {'steps': steps},
      view: FractalViewState.initial(),
    ),
    builtInPresets: const [],
    setUniforms: (shader, state, size, _) {
      final raw = state.params['steps'];
      final count = raw is num && raw.isFinite
          ? raw.clamp(0, 12).roundToDouble()
          : steps.toDouble();
      final pan = state.view.pan;
      shader
        ..setFloat(0, size.width)
        ..setFloat(1, size.height)
        ..setFloat(2, pan.x)
        ..setFloat(3, pan.y)
        ..setFloat(4, state.view.zoom)
        ..setFloat(5, count)
        ..setFloat(6, state.transparentBackground ? 1 : 0);
    },
  );
}
