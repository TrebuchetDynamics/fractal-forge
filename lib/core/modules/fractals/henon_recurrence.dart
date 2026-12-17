// Third-party: henon-recurrence, see THIRD_PARTY_NOTICES.md
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/built_in_preset_contract.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';

/// A recurrence plot is a diagnostic of the map, not a new attractor.
FractalModule buildHenonRecurrenceModule() {
  const id = 'henon_recurrence';
  return FractalModule(
    id: id,
    displayName: (l) => l.moduleHenonRecurrence,
    dimension: FractalDimension.twoD,
    shaderAsset: '',
    hidesEffectControls: true,
    parameters: [
      FractalParameter(
        id: 'epsilon',
        label: (l) => l.catalogParamThreshold,
        type: FractalParamType.float,
        min: 0,
        max: 2,
        step: .01,
        defaultValue: .1,
      ),
    ],
    defaultPreset: catalogPreset(
      id: '$id-default',
      moduleId: id,
      name: 'Default',
      params: const {'epsilon': .1},
      view: FractalViewState.initial(),
    ),
    builtInPresets: const [],
    setUniforms: (_, _, _, _) =>
        throw UnsupportedError('Use the recurrence grid.'),
  );
}

/// Immutable, row-major Euclidean recurrence mask including self-pairs.
class HenonRecurrence {
  /// Retain steps 101–356 once, independently of the threshold and camera.
  static final List<Offset> orbit = _sample();

  static List<Offset> _sample() {
    var x = 0.0, y = 0.0;
    final points = <Offset>[];
    for (var step = 1; step <= 356; step++) {
      (x, y) = (1 - 1.4 * x * x + y, .3 * x);
      if (step > 100) points.add(Offset(x, y));
    }
    return List.unmodifiable(points);
  }

  /// Maximum distance between a recurrent pair.
  final double epsilon;
  final Uint8List _mask = Uint8List(orbit.length * orbit.length);

  /// Fraction of all ordered pairs that recur at [epsilon].
  late final double fraction;

  static HenonRecurrence? _last;

  /// Keep just the most recent mask for repaints, pan, zoom and capture.
  factory HenonRecurrence(num threshold) {
    final epsilon = threshold.clamp(0, 2).toDouble();
    final last = _last;
    if (last != null && last.epsilon == epsilon) return last;
    return _last = HenonRecurrence._(epsilon);
  }

  HenonRecurrence._(this.epsilon) {
    final n = orbit.length;
    var hits = 0;
    for (var i = 0; i < n; i++) {
      for (var j = 0; j <= i; j++) {
        if ((orbit[i] - orbit[j]).distance <= epsilon) {
          _mask[i * n + j] = _mask[j * n + i] = 1;
          hits += i == j ? 1 : 2;
        }
      }
    }
    fraction = hits / _mask.length;
  }

  /// Whether the two sample indices form a recurrent pair.
  bool at(int i, int j) => _mask[i * orbit.length + j] != 0;
}
