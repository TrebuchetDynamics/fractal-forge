import 'package:flutter_fractals/core/models/attractor_trajectory_settings.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/built_in_preset_contract.dart';
import 'package:flutter_fractals/core/modules/common_params.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:vector_math/vector_math_64.dart';

/// Finite Canvas trajectory with a camera independent of the integration.
FractalModule buildTrajectory3DModule(String id) {
  final lorenz = id == 'lorenz_3d';
  final preset = catalogPreset(
    id: '$id-default',
    moduleId: id,
    name: 'Classic',
    params: const {'colorScheme': 0, 'traceBands': 64},
    view: FractalViewState(
      pan: Vector2.zero(),
      zoom: 1,
      rotation: Vector3(lorenz ? -1.05 : -.45, -.2, 0),
      trajectory: OrbitTrajectorySettings.defaultsFor(id),
    ),
  );
  return FractalModule(
    id: id,
    displayName: (l) => lorenz ? l.moduleLorenz3D : l.moduleRossler3D,
    dimension: FractalDimension.threeD,
    shaderAsset: '',
    parameters: [
      CommonFractalParams.colorScheme4(),
      CommonFractalParams.traceBands(),
    ],
    defaultPreset: preset,
    builtInPresets: [preset],
    setUniforms: (_, _, _, _) =>
        throw UnsupportedError('Use the trajectory Canvas.'),
  );
}
