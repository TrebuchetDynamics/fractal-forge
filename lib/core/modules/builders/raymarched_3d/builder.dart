import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/built_in_preset_contract.dart';
import 'package:flutter_fractals/core/modules/builders/uniform_layout.dart';
import 'package:flutter_fractals/core/modules/common_params.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/param_reader.dart';
import 'package:flutter_fractals/core/modules/fractals/mandelbulb_module.dart';
import 'package:vector_math/vector_math_64.dart';

/// Declarative config for a standard 3D ray-marched fractal.
///
/// Adding a new ray-marched 3D fractal = one [Raymarched3DConfig] + one .frag shader.
/// No separate Dart module file needed.
///
/// All 3D ray-marched fractals share this uniform layout (matching mandelbulb.frag):
///   float 0:  uTime
///   float 1-2: uResolution (vec2)
///   float 3-4: uMousePos (vec2 camera target/pan)
///   float 5:  uZoom
///   float 6-8: uRotation (vec3)
///   float 9:  uPower
///   float 10: uIterations
///   float 11: uSteps
///   float 12: uBailout
///   float 13: uColorScheme
///   float 14: uFractalType
///   float 15: uTransparentBg
class Raymarched3DConfig {
  final String id;
  final String name;
  final ModuleNameBuilder? displayName;
  final String shaderAsset;
  final String category;
  final FractalAnimationCapability animationCapability;

  // Default parameter values
  final double defaultPower;
  final double minPower;
  final double maxPower;

  /// Optional lower bound for Edit draws, independent of the power slider.
  final double? randomMinPower;

  /// Optional upper bound for Edit draws, independent of the power slider.
  final double? randomMaxPower;
  final String powerLabel;
  final bool exposePower;
  final double defaultIterations;
  final double minIterations;
  final double maxIterations;
  final double defaultSteps;
  final double defaultBailout;
  final int defaultColorScheme;
  final int maxColorScheme;
  final int defaultFractalType;
  final int maxFractalType;
  final double defaultZoom;
  final double defaultRotationX;
  final double defaultRotationY;
  final double defaultRotationZ;
  final List<FractalParamOption> fractalTypeOptions;

  /// Whether the shader builds its camera without the mirrored look-at frame
  /// of the shared raymarch shaders. Drags then need the opposite yaw sign and
  /// a pitch sign that follows the facing side, or the picture moves against
  /// the finger.
  final bool directOrbitCamera;

  /// Whether Randomize parameters leaves the selected formula variant alone.
  final bool preserveFractalTypeOnRandomize;

  /// Whether Randomize parameters leaves the ray-march step budget alone.
  /// Set it where more steps give the same picture and fewer steps break it.
  final bool preserveStepsOnRandomize;

  /// Keep `power` when changing it rarely produces a distinct picture,
  /// so Edit can use a different preset or camera instead.
  final bool preservePowerOnRandomize;
  final List<FractalPreset> extraPresets;
  final List<FractalParameter> extraParams;

  const Raymarched3DConfig({
    required this.id,
    required this.name,
    required this.shaderAsset,
    this.displayName,
    this.category = '3D Fractals',
    this.animationCapability = FractalAnimationCapability.static,
    this.defaultPower = 8.0,
    this.minPower = 2.0,
    this.maxPower = 12.0,
    this.randomMinPower,
    this.randomMaxPower,
    this.powerLabel = 'Power',
    this.exposePower = true,
    this.defaultIterations = 50,
    this.minIterations = 5,
    this.maxIterations = 100,
    this.defaultSteps = 120,
    this.defaultBailout = 2.0,
    this.defaultColorScheme = 0,
    this.maxColorScheme = 3,
    this.defaultFractalType = 0,
    this.maxFractalType = 0,
    this.defaultZoom = 1.0,
    this.defaultRotationX = 0.3,
    this.defaultRotationY = -0.4,
    this.defaultRotationZ = 0.0,
    this.fractalTypeOptions = const [],
    this.directOrbitCamera = false,
    this.preserveFractalTypeOnRandomize = false,
    this.preserveStepsOnRandomize = false,
    this.preservePowerOnRandomize = false,
    this.extraPresets = const [],
    this.extraParams = const [],
  });
}

/// Builds a [FractalModule] from a declarative [Raymarched3DConfig].
FractalModule buildRaymarched3DModule(Raymarched3DConfig config) {
  final sculpturalBulb = config.id == 'mandelbulb';
  // A finite voxel grid determines its own traversal bound and extent.
  final voxels = config.id == 'menger_4d_slice';
  // The live renderer scales 'iterations' with zoom and clamps it to >= 4.
  // Voxel depth is geometry, not a work budget, even though it uses slot 10.
  final iterationKey = voxels ? 'depth' : 'iterations';
  final parameters = [
    if (config.exposePower)
      FractalParameter(
        id: 'power',
        label: (_) => config.powerLabel,
        type: FractalParamType.float,
        min: config.minPower,
        max: config.maxPower,
        randomMin: config.randomMinPower,
        randomMax: config.randomMaxPower,
        step: 0.1,
        defaultValue: config.defaultPower,
        preserveOnRandomize: config.preservePowerOnRandomize,
      ),
    if (voxels)
      FractalParameter(
        id: iterationKey,
        label: (l10n) => l10n.catalogParamDepth,
        type: FractalParamType.integer,
        min: config.minIterations,
        max: config.maxIterations,
        step: 1,
        defaultValue: config.defaultIterations,
      )
    else
      CommonFractalParams.iterations(
        defaultValue: config.defaultIterations,
        min: config.minIterations,
        max: config.maxIterations,
      ),
    if (!voxels)
      CommonFractalParams.raySteps(
        defaultValue: config.defaultSteps,
        preserveOnRandomize: config.preserveStepsOnRandomize,
      ),
    if (!voxels)
      CommonFractalParams.bailout(
        defaultValue: config.defaultBailout,
        min: 1.0,
        max: 8.0,
      ),
    if (sculpturalBulb)
      mandelbulbColorScheme(defaultValue: config.defaultColorScheme.toDouble())
    else
      CommonFractalParams.colorScheme4(
        defaultValue: config.defaultColorScheme.toDouble(),
        max: config.maxColorScheme,
      ),
    if (config.maxFractalType > 0)
      FractalParameter(
        id: 'fractalType',
        label: (_) => 'Variant',
        type: FractalParamType.enumeration,
        min: 0,
        max: config.maxFractalType.toDouble(),
        step: 1,
        defaultValue: config.defaultFractalType.toDouble(),
        options: config.fractalTypeOptions,
        preserveOnRandomize: config.preserveFractalTypeOnRandomize,
      ),
    ...config.extraParams,
  ];

  final defaultParams = <String, Object>{
    if (config.exposePower) 'power': config.defaultPower,
    iterationKey: config.defaultIterations,
    if (!voxels) 'steps': config.defaultSteps,
    if (!voxels) 'bailout': config.defaultBailout,
    'colorScheme': config.defaultColorScheme,
    if (config.maxFractalType > 0 || config.defaultFractalType != 0)
      'fractalType': config.defaultFractalType,
    for (final parameter in config.extraParams)
      parameter.id: parameter.defaultValue,
  };

  final defaultPreset = catalogPreset(
    id: '${config.id}-default',
    moduleId: config.id,
    name: 'Default',
    params: defaultParams,
    view: FractalViewState(
      pan: Vector2.zero(),
      zoom: config.defaultZoom,
      rotation: Vector3(
        config.defaultRotationX,
        config.defaultRotationY,
        config.defaultRotationZ,
      ),
    ),
  );

  return FractalModule(
    id: config.id,
    displayName: config.displayName ?? ((_) => config.name),
    dimension: FractalDimension.threeD,
    horizontalOrbitSign: config.directOrbitCamera ? 1 : -1,
    directOrbitCamera: config.directOrbitCamera,
    animationCapability: config.animationCapability,
    shaderAsset: config.shaderAsset,
    parameters: parameters,
    defaultPreset: switch (config.id) {
      'mandelbulb' => defaultPreset.copyWith(
        params: {...defaultParams, 'colorScheme': 4},
        view: mandelbulbSculpturalView(),
      ),
      // Look up into the forks. Keep schema defaults for old compact links.
      'sculpture_branching_tree' => defaultPreset.copyWith(
        params: {...defaultParams, 'power': 28.0, 'iterations': 9, 'steps': 96},
        view: FractalViewState(
          pan: Vector2(0, 0.12),
          zoom: 0.96,
          rotation: Vector3(-0.38, -0.36, 0),
        ),
      ),
      _ => defaultPreset,
    },
    // Keep the generated Classic and named presets on their historical state.
    builtInPresets: buildBuiltInPresetList(
      moduleId: config.id,
      defaultPreset: defaultPreset,
      extraPresets: config.extraPresets,
    ),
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
        power: readDouble(state.params, 'power', config.defaultPower),
        iterations: readDouble(
          state.params,
          iterationKey,
          config.defaultIterations,
        ),
        steps: readDouble(state.params, 'steps', config.defaultSteps),
        bailout: readDouble(state.params, 'bailout', config.defaultBailout),
        colorScheme: readDouble(
          state.params,
          'colorScheme',
          config.defaultColorScheme.toDouble(),
        ),
        fractalType: readDouble(
          state.params,
          'fractalType',
          config.defaultFractalType.toDouble(),
        ),
        transparentBackground: state.transparentBackground,
      );
      setRaymarched3DExtraParamUniforms(
        setFloat: shader.setFloat,
        parameters: config.extraParams,
        values: state.params,
      );
    },
  );
}
