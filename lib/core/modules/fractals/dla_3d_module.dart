// Third-party: dla-3d, see THIRD_PARTY_NOTICES.md
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/built_in_preset_contract.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

FractalModule buildDla3DModule() {
  const id = 'dla_3d';
  FractalParameter integer(
    String key,
    String Function(AppLocalizations) label,
    int min,
    int max,
    int initial,
  ) => FractalParameter(
    id: key,
    label: label,
    type: FractalParamType.integer,
    min: min.toDouble(),
    max: max.toDouble(),
    step: 1,
    defaultValue: initial,
  );
  final parameters = [
    integer('seed', (l) => l.dimerSeed, 0, 9999, 19),
    integer('sites', (l) => l.dlaSites, 1, 256, 256),
    integer('budget', (l) => l.dlaBudget, 1, 1000000, 1000000),
  ];
  final preset = catalogPreset(
    id: '$id-default',
    moduleId: id,
    name: 'Classic',
    params: {for (final p in parameters) p.id: p.defaultValue},
    view: FractalViewState.initial(),
  );
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleDla3d,
    dimension: FractalDimension.threeD,
    horizontalOrbitSign: 1,
    hidesEffectControls: true,
    shaderAsset: '',
    parameters: parameters,
    defaultPreset: preset,
    builtInPresets: [preset],
    setUniforms: (_, _, _, _) {},
  );
}
