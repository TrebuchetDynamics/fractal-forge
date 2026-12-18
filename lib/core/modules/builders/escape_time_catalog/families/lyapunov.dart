// Third-party: lyapunov-slices, see THIRD_PARTY_NOTICES.md
part of '../../escape_time_catalog.dart';

final List<EscapeTimeConfig> _lyapunovCatalog = [
// ── IX. Lyapunov ────────────────────────────────────────
  EscapeTimeConfig(
    id: 'lyapunov',
    name: 'Lyapunov Fractal',
    shaderAsset: 'shaders/lyapunov_and_stability/lyapunov_gpu.frag',
    defaultIterations: 200,
    defaultCenterX: 3.0,
    defaultCenterY: 3.0,
    extraParams: [
      FractalParameter(
        id: 'sequence',
        label: (l10n) => l10n.catalogParamRateSequence,
        type: FractalParamType.enumeration,
        min: 0,
        max: 4,
        step: 1,
        defaultValue: 0,
        options: [
          for (final (id, word) in const ['AB', 'AAB', 'ABB', 'ABC', 'ABAC'].indexed)
            FractalParamOption(value: id, label: (_) => word),
        ],
      ),
      FractalParameter(
        id: 'rateC',
        label: (l10n) => l10n.catalogParamRateC,
        type: FractalParamType.float,
        min: 0,
        max: 4,
        step: 0.01,
        defaultValue: 3.5,
      ),
    ],
  ),
  EscapeTimeConfig(
    id: 'logistic_lyapunov',
    name: 'Logistic Lyapunov',
    shaderAsset: 'shaders/lyapunov_and_stability/logistic_lyapunov_gpu.frag',
    defaultIterations: 220,
    defaultCenterX: 3.0,
    defaultCenterY: 0.5,
  ),
  EscapeTimeConfig(
    id: 'circle_map_lyapunov',
    name: 'Circle Map Lyapunov',
    shaderAsset: 'shaders/lyapunov_and_stability/circle_map_lyapunov_gpu.frag',
    defaultIterations: 220,
    defaultCenterX: 0.0,
    defaultCenterY: 1.0,
  ),
  EscapeTimeConfig(
    id: 'sine_map_lyapunov',
    name: 'Sine Map Lyapunov',
    shaderAsset: 'shaders/lyapunov_and_stability/sine_map_lyapunov_gpu.frag',
    defaultIterations: 220,
    defaultCenterX: 0.85,
    defaultCenterY: 0.5,
  ),
  EscapeTimeConfig(
    id: 'tent_map',
    name: 'Tent Map',
    shaderAsset: 'shaders/lyapunov_and_stability/tent_map_gpu.frag',
    defaultIterations: 220,
    // Frame the slopes 0 to 2 above the toolbar. Classic keeps the view
    // from before.
    defaultCenterX: 1.0,
    defaultCenterY: 0.56,
    defaultZoom: 0.75,
    classicPreset: buildEscapeTimeModule(const EscapeTimeConfig(
      id: 'tent_map',
      name: 'Tent Map',
      shaderAsset: 'shaders/lyapunov_and_stability/tent_map_gpu.frag',
      defaultIterations: 220,
      defaultCenterX: 1.0,
      defaultCenterY: 0.5,
    )).builtInPresets.single,
  ),
  EscapeTimeConfig(
    id: 'hopalong',
    name: 'Hopalong Attractor',
    shaderAsset: 'shaders/strange_attractors/hopalong_gpu.frag',
    defaultIterations: 180,
    defaultBailout: 32.0,
    extraParams: [
      _floatParam(
        id: 'a',
        label: 'a',
        min: -250,
        max: 250,
        step: 0.01,
        defaultValue: 2.0,
      ),
      _floatParam(
        id: 'b',
        label: 'b',
        min: -20,
        max: 20,
        step: 0.01,
        defaultValue: 1.0,
      ),
      _floatParam(
        id: 'c',
        label: 'c',
        min: -100,
        max: 100,
        step: 0.01,
        defaultValue: 7.5,
      ),
    ],
  ),
  EscapeTimeConfig(
    id: 'pickover_biomorph',
    name: 'Pickover Biomorph',
    shaderAsset: 'shaders/strange_attractors/pickover_gpu.frag',
    defaultIterations: 220,
    defaultBailout: 64.0,
  ),
  EscapeTimeConfig(
    id: 'feigenbaum',
    name: 'Feigenbaum Logistic Map',
    shaderAsset: 'shaders/lyapunov_and_stability/feigenbaum_gpu.frag',
    defaultIterations: 260,
    defaultCenterX: 0.25,
    defaultCenterY: 0.0,
  ),
  EscapeTimeConfig(
    id: 'gauss_map',
    name: 'Gauss Map',
    shaderAsset: 'shaders/lyapunov_and_stability/gauss_map_gpu.frag',
    animationCapability: FractalAnimationCapability.timeDriven,
    defaultIterations: 220,
    defaultCenterX: 0.0,
    defaultCenterY: 0.0,
    defaultBailout: 8.0,
  ),
  EscapeTimeConfig(
    id: 'buddhabrot_approx',
    name: 'Buddhabrot (Approx)',
    shaderAsset:
        'shaders/escape_time_family/families/buddhabrot/buddhabrot_gpu.frag',
    defaultIterations: 260,
    defaultCenterX: -0.5,
    defaultCenterY: 0.0,
    defaultBailout: 8.0,
  ),
  EscapeTimeConfig(
    id: 'anti_buddhabrot',
    name: 'Anti-Buddhabrot',
    shaderAsset:
        'shaders/escape_time_family/families/buddhabrot/anti_buddhabrot_gpu.frag',
    defaultIterations: 260,
    defaultCenterX: -0.5,
    defaultCenterY: 0.0,
    defaultBailout: 8.0,
  ),
  EscapeTimeConfig(
    id: 'nebulabrot',
    name: 'Nebulabrot (Approx)',
    shaderAsset:
        'shaders/escape_time_family/families/buddhabrot/nebulabrot_gpu.frag',
    defaultIterations: 280,
    defaultCenterX: -0.5,
    defaultCenterY: 0.0,
    defaultBailout: 8.0,
  ),
];
