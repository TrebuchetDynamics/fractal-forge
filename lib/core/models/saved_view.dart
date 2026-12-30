import 'package:vector_math/vector_math_64.dart';

import 'attractor_trajectory_settings.dart';
import 'fractal_view_state.dart';

/// Fold local pan exactly once. All saved cameras carry the same binary grid,
/// round-trippable decimals and nearest-double fallback, including compact URLs.
({double x, double y, int? bits, (String, String)? exact}) savedCenter(
  FractalViewState view,
) {
  final center = view.deepAnchor == null ? null : view.effectiveCenter(0);
  final pan = view.pan;
  final (x, y) = center?.toDouble() ?? (pan.x, pan.y);
  return (
    x: x,
    y: y,
    bits: view.isDeepZoom ? center!.bits : null,
    exact: center?.toDecimalStrings(preserveDouble: true),
  );
}

/// The ordered scalar fields persisted by presets and history. Viewer sessions
/// use a different vector representation and validation policy.
Map<String, Object?> encodeSavedView(FractalViewState view) {
  final center = savedCenter(view);
  final rotation = view.rotation;
  return {
    'panX': center.x,
    'panY': center.y,
    'zoom': view.zoom,
    if (center.bits case final bits?) 'deepBits': bits,
    if (center.exact case (final deepX, final deepY)) ...{
      'deepX': deepX,
      'deepY': deepY,
    },
    'rotX': rotation.x,
    'rotY': rotation.y,
    'rotZ': rotation.z,
    if (view.trajectory case final trajectory?)
      'trajectory': trajectory.toJson(),
  };
}

FractalViewState decodeSavedView(String moduleId, Map<String, Object?> view) {
  return restoreSavedView(
    moduleId: moduleId,
    panX: (view['panX'] as num? ?? 0).toDouble(),
    panY: (view['panY'] as num? ?? 0).toDouble(),
    zoom: (view['zoom'] as num? ?? 1).toDouble(),
    deepZoomBackend: null,
    deepBits: view['deepBits'],
    deepX: view['deepX'],
    deepY: view['deepY'],
  ).copyWith(
    rotation: Vector3(
      (view['rotX'] as num? ?? 0).toDouble(),
      (view['rotY'] as num? ?? 0).toDouble(),
      (view['rotZ'] as num? ?? 0).toDouble(),
    ),
    trajectory: decodeOrbitTrajectorySettings(view['trajectory']),
  );
}

/// Normalize only the outer keys. The record constructor takes the single
/// recursive snapshot after stale nulls and duplicate keys have been resolved.
Map<String, Object> normalizeSavedParams(Map params) {
  final result = <String, Object>{};
  for (final entry in params.entries) {
    final key = entry.key;
    final value = entry.value;
    if (key != null && value != null) result[key.toString()] = value as Object;
  }
  return result;
}

Map<String, Object> snapshotSavedParams(Map<String, Object> params) {
  return Map<String, Object>.unmodifiable({
    for (final entry in params.entries)
      entry.key: snapshotSavedParamValue(entry.value),
  });
}

/// Preserve nested nulls and convert map keys to JSON object keys.
Object snapshotSavedParamValue(Object value) {
  if (value is List) {
    return List<Object?>.unmodifiable([
      for (final item in value)
        item is Object ? snapshotSavedParamValue(item) : null,
    ]);
  }
  if (value is Map) {
    return Map<String, Object?>.unmodifiable({
      for (final entry in value.entries)
        entry.key.toString(): entry.value is Object
            ? snapshotSavedParamValue(entry.value as Object)
            : null,
    });
  }
  return value;
}
