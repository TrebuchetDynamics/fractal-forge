import 'dart:math';

import 'package:flutter/foundation.dart' show mapEquals;

import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/controllers/params/fractal_param_value_normalizer.dart';

// With one live seed many elementary rules die out or fill the frame.
// Keep every rule available to the slider and saved presets.
const _patternRules = [
  18, 22, 30, 45, 54, 60, 86, 90, 102, 105, 110, 124, 126, 129, 135, 149,
  150, 182,
];

/// Generates one randomized value for a fractal parameter schema.
///
/// This pure helper keeps the controller's randomization data flow visible and
/// replayable in tests without depending on FractalController state. Returned
/// values are normalized through the same schema contract used for presets,
/// replayed state, and direct UI updates.
Object randomFractalParamValue(FractalParameter param, Random random) {
  final lower = param.randomMin ?? param.min;
  final upper = param.randomMax ?? param.max;
  final hasRandomRange = param.randomMin != null || param.randomMax != null;
  switch (param.type) {
    case FractalParamType.float:
      if (param.id == 'rule' && lower == 0 && upper == 255 && param.step == 1) {
        return _patternRules[random.nextInt(_patternRules.length)].toDouble();
      }
      // A random range replaces the near-default rule of a Julia seed.
      final raw = _isJuliaSeedParam(param.id) && !hasRandomRange
          ? _randomNearDefault(param, random, radius: 0.35)
          : lower + random.nextDouble() * (upper - lower);
      final snapped = roundFractalParamValueToStep(raw, param.step);
      // Random endpoints need not be multiples of the slider step.
      return normalizeFractalParamValue(
        param,
        hasRandomRange ? snapped.clamp(lower, upper) : snapped,
      );
    case FractalParamType.integer:
      final bounds = FractalNumericParamBounds(min: lower, max: upper);
      assert(
        bounds.containsInteger,
        'integer parameter bounds must include at least one integer value',
      );
      if (!bounds.containsInteger) {
        return normalizeFractalParamValue(param, param.defaultValue);
      }
      final min = bounds.min.ceil();
      final max = bounds.max.floor();
      return normalizeFractalParamValue(
        param,
        min + random.nextInt(max - min + 1),
      );
    case FractalParamType.enumeration:
      if (param.options.isNotEmpty) {
        final choice = param.options[random.nextInt(param.options.length)];
        return choice.value;
      }
      return param.defaultValue;
    case FractalParamType.decimalInteger:
    case FractalParamType.turnRule:
      return param.defaultValue;
    case FractalParamType.boolean:
      return random.nextBool();
  }
}

bool _isJuliaSeedParam(String id) => id == 'juliaCReal' || id == 'juliaCImag';

double _randomNearDefault(
  FractalParameter param,
  Random random, {
  required double radius,
}) {
  final defaultValue = param.defaultValue;
  final center = defaultValue is num
      ? defaultValue.toDouble()
      : (param.min + param.max) * 0.5;
  return (center + (random.nextDouble() * 2.0 - 1.0) * radius)
      .clamp(param.min, param.max)
      .toDouble();
}

/// Replayable decision for snapping a randomized float to slider precision.
///
/// Parameter schemas are hand-authored across a large catalog. A malformed
/// non-finite step or raw value must not crash randomization before the shared
/// schema normalizer gets a chance to clamp/fallback the value.
final class FractalParamStepSnapPlan {
  final double inputValue;
  final double step;
  final double value;
  final bool appliedStep;

  const FractalParamStepSnapPlan._({
    required this.inputValue,
    required this.step,
    required this.value,
    required this.appliedStep,
  });

  factory FractalParamStepSnapPlan.fromValue({
    required double value,
    required double step,
  }) {
    if (!value.isFinite || !step.isFinite || step <= 0.0) {
      return FractalParamStepSnapPlan._(
        inputValue: value,
        step: step,
        value: value,
        appliedStep: false,
      );
    }

    final snapped = (value / step).round() * step;
    if (!snapped.isFinite) {
      return FractalParamStepSnapPlan._(
        inputValue: value,
        step: step,
        value: value,
        appliedStep: false,
      );
    }

    return FractalParamStepSnapPlan._(
      inputValue: value,
      step: step,
      value: double.parse(snapped.toStringAsFixed(6)),
      appliedStep: true,
    );
  }
}

/// Snaps float randomization to slider step precision while avoiding typical
/// binary floating-point display noise.
double roundFractalParamValueToStep(double value, double step) {
  return FractalParamStepSnapPlan.fromValue(value: value, step: step).value;
}

/// Draws a new parameter map as a quick press on Edit would, without changing
/// [current]. [keep] selects the settings that stay fixed for this module.
/// Returns null when no parameter varies; only Edit switches presets.
Map<String, Object>? randomFractalParams(
  List<FractalParameter> parameters,
  Map<String, Object> current,
  Random source, {
  bool Function(FractalParameter) keep = preserveOnRandomize,
}) {
  (String, Object)? alternative;
  for (final param in parameters) {
    if (keep(param)) continue;
    final value = _alternateRandomValue(param, current[param.id]);
    if (value != null) {
      alternative = (param.id, value);
      break;
    }
  }
  if (alternative == null) return null;
  final target = {
    for (final param in parameters)
      param.id: keep(param)
          ? (current[param.id] ?? param.defaultValue)
          : randomFractalParamValue(param, source),
  };
// A draw can land back on the current state (for example, a rounded
// Julia seed). Use a known alternative rather than retry indefinitely.
  if (mapEquals(target, current)) {
    target[alternative.$1] = alternative.$2;
  }
  return target;
}

/// Whether Edit keeps this setting during draws, preset changes and animation.
bool preserveOnRandomize(FractalParameter param) =>
    param.preserveOnRandomize ||
    param.id == 'colorScheme' ||
    param.id == 'colorCycleSpeed' ||
    param.id == 'iterations' ||
    param.id == 'bailout' ||
    // Neither type has a random draw. Keep edits even on preset fallback.
    param.type == FractalParamType.decimalInteger ||
    param.type == FractalParamType.turnRule;

Object? _alternateRandomValue(FractalParameter param, Object? current) {
  if (param.type == FractalParamType.enumeration) {
    if (param.options.isEmpty) return null;
    final first = param.options.first.value;
    for (final option in param.options.skip(1)) {
      if (option.value != first) {
        return current == first ? option.value : first;
      }
    }
    return null;
  }
  // Numeric draws are monotone after rounding and normalization. Compare
  // the actual outputs: even a nonzero range can snap to one value.
  final low = randomFractalParamValue(param, _RandomEndpoint.low);
  final high = randomFractalParamValue(param, _RandomEndpoint.high);
  if (low == high) return null;
  return current == low ? high : low;
}

/// Exercises the edges of the existing draw and normalization rules without
/// consuming the caller's random stream.
enum _RandomEndpoint implements Random {
  low,
  high;

  @override
  bool nextBool() => this == high;

  @override
  double nextDouble() => this == low ? 0.0 : 0.9999999999999999;

  @override
  int nextInt(int max) => this == low ? 0 : max - 1;
}
