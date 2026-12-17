import 'package:vector_math/vector_math_64.dart';

import '../../models/fractal_parameter.dart';
import '../../models/fractal_view_state.dart';
import '../builders/built_in_preset_contract.dart';
import '../common_params.dart';
import '../fractal_module.dart';
import 'coupled_logistic_lattice.dart';

/// Preserve the original catalog camera, parameter keys and Classic ID.
FractalModule buildCoupledLogisticLatticeModule() {
  const id = coupledLogisticId;
  final parameters = [
    CommonFractalParams.iterations(defaultValue: 160.0, min: 1, max: 160),
    CommonFractalParams.bailout(defaultValue: 4, showInControls: false),
    CommonFractalParams.colorScheme64(),
    FractalParameter(
      id: 'r',
      label: (_) => 'R',
      type: FractalParamType.float,
      min: 0,
      max: 4,
      step: .05,
      defaultValue: 3.9,
    ),
    FractalParameter(
      id: 'coupling',
      label: (l) => l.catalogParamCoupling,
      type: FractalParamType.float,
      min: 0,
      max: 1,
      step: .01,
      defaultValue: .18,
    ),
  ];
  final preset = catalogPreset(
    id: '$id-default',
    moduleId: id,
    name: 'Default',
    params: {for (final p in parameters) p.id: p.defaultValue},
    view: FractalViewState(
      pan: Vector2(-0.6941176470588235, -0.039999999999999994),
      zoom: 1.0805882352941176,
      rotation: Vector3.zero(),
    ),
  );
  return FractalModule(
    id: id,
    displayName: (l) => l.catalogTitleCoupledLogisticMapLattice,
    dimension: FractalDimension.twoD,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: preset,
    builtInPresets: buildBuiltInPresetList(
      moduleId: id,
      defaultPreset: preset,
      extraPresets: const [],
    ),
    setUniforms: (_, _, _, _) => throw UnsupportedError(
      'Use the coupled logistic grid, not shader uniforms.',
    ),
  );
}
