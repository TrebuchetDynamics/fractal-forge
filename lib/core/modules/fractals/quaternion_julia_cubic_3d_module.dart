// Third-party: norton-quaternion-julia, see THIRD_PARTY_NOTICES.md
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/built_in_preset_contract.dart';
import 'package:flutter_fractals/core/modules/builders/uniform_layout.dart';
import 'package:flutter_fractals/core/modules/common_params.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/param_reader.dart';
import 'package:vector_math/vector_math_64.dart';

FractalModule buildQuaternionJuliaCubic3DModule() {
  const coordinates = [-.19, .32, -.12, .21];
  final preset = catalogPreset(
    id: 'quaternion_julia_cubic_3d-default',
    moduleId: 'quaternion_julia_cubic_3d',
    name: 'Classic',
    params: {
      'sliceW': 0.0,
      'iterations': 14,
      'steps': 160,
      'colorScheme': 0,
      for (var i = 0; i < 4; i++) 'c$i': coordinates[i],
    },
    view: FractalViewState(
      pan: Vector2.zero(),
      zoom: 1.0,
      rotation: Vector3(.3, -.4, 0),
    ),
  );

  return FractalModule(
    id: 'quaternion_julia_cubic_3d',
    displayName: (l10n) => l10n.moduleCubicQuaternionJulia,
    dimension: FractalDimension.threeD,
    horizontalOrbitSign: 1,
    shaderAsset:
        'shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_cubic_3d_gpu.frag',
    parameters: [
      // Outer slices and large combined constants can miss the set entirely.
      FractalParameter(
        id: 'sliceW',
        label: (l10n) => l10n.param4DSlice,
        type: FractalParamType.float,
        min: -1,
        max: 1,
        randomMin: -0.45,
        randomMax: 0.45,
        step: 0.01,
        defaultValue: 0.0,
      ),
      for (var i = 0; i < 4; i++)
        CommonFractalParams.constantCoordinate(
          id: 'c$i',
          label: 'C$i',
          defaultValue: coordinates[i],
          randomMin: -0.35,
          randomMax: 0.35,
        ),
      CommonFractalParams.iterations(defaultValue: 14, min: 4, max: 20),
      CommonFractalParams.raySteps(defaultValue: 160),
      CommonFractalParams.colorScheme4(defaultValue: 0),
    ],
    defaultPreset: preset,
    builtInPresets: [preset],
    setUniforms: (shader, state, size, time) {
      setRaymarched3DFrameUniforms(
        setFloat: shader.setFloat,
        time: time,
        width: size.width,
        height: size.height,
        view: state.view,
      );
      setRaymarched3DParameterUniforms(
        setFloat: shader.setFloat,
        power: 3,
        iterations: readDouble(state.params, 'iterations', 14),
        steps: readDouble(state.params, 'steps', 160),
        bailout: 4,
        colorScheme: readDouble(state.params, 'colorScheme', 0),
        fractalType: -1,
        transparentBackground: state.transparentBackground,
      );
      for (var i = 0; i < 4; i++) {
        shader.setFloat(
          16 + i,
          readDouble(state.params, 'c$i', coordinates[i]).clamp(-1.0, 1.0),
        );
      }
      shader.setFloat(
        20,
        readDouble(state.params, 'sliceW', 0.0).clamp(-1.0, 1.0),
      );
    },
  );
}
