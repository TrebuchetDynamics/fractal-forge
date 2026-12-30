import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';

/// Detach the view before a delayed history write or replay.
FractalViewState snapshotHistoryView(FractalViewState view) => view.copyWith();

Map<String, Object> snapshotHistoryParams(Map<String, Object> params) =>
    snapshotSavedParams(params);

/// Standalone callers still receive a deep, immutable snapshot.
Map<String, Object> decodeHistoryParams(Map? params) => params == null
    ? const <String, Object>{}
    : snapshotSavedParams(normalizeSavedParams(params));

Object snapshotHistoryParamValue(Object value) => snapshotSavedParamValue(value);

/// Pure location-equivalence contract for history de-duplication.
///
/// A history location is the restorable fractal state: module, view, and
/// parameters. Metadata such as entry id, favorite name, and timestamp is not
/// part of location identity.
bool isSameHistoryLocation({
  required String moduleId,
  required FractalViewState view,
  required Map<String, Object> params,
  required String otherModuleId,
  required FractalViewState otherView,
  required Map<String, Object> otherParams,
}) {
  if (moduleId != otherModuleId) {
    return false;
  }
  if (view.zoom != otherView.zoom) return false;
  if (view.isDeepZoom && otherView.isDeepZoom) {
    // Saved views fold local pan into the grid; that is still one location.
    if (view.effectiveCenter(0) != otherView.effectiveCenter(0)) return false;
  } else if (view.deepAnchor != otherView.deepAnchor || view.pan != otherView.pan) {
    return false;
  }
  final rotation = view.rotation;
  final otherRotation = otherView.rotation;
  if (rotation.x != otherRotation.x ||
      rotation.y != otherRotation.y ||
      rotation.z != otherRotation.z) {
    return false;
  }
  if (view.trajectory != otherView.trajectory) return false;
  return haveSameHistoryParams(params, otherParams);
}

/// Compares history parameter snapshots without relying on map iteration order.
bool haveSameHistoryParams(
  Map<String, Object> params,
  Map<String, Object> otherParams,
) {
  if (params.length != otherParams.length) {
    return false;
  }

  for (final entry in params.entries) {
    if (!otherParams.containsKey(entry.key)) {
      return false;
    }
    if (!areSameHistoryParamValue(entry.value, otherParams[entry.key])) {
      return false;
    }
  }

  return true;
}

/// Compares JSON-like history parameter values by value rather than identity.
///
/// Persisted params can contain nested lists/maps after JSON decode. Dart's
/// collection equality is identity-based, which would make two replayed
/// locations look different even when their serialized parameter values match.
bool areSameHistoryParamValue(Object? value, Object? otherValue) {
  if (identical(value, otherValue)) return true;

  if (value is List && otherValue is List) {
    if (value.length != otherValue.length) return false;
    for (var i = 0; i < value.length; i++) {
      if (!areSameHistoryParamValue(
          value[i] as Object?, otherValue[i] as Object?)) {
        return false;
      }
    }
    return true;
  }

  if (value is Map && otherValue is Map) {
    if (value.length != otherValue.length) return false;
    for (final entry in value.entries) {
      if (!otherValue.containsKey(entry.key)) return false;
      if (!areSameHistoryParamValue(
        entry.value as Object?,
        otherValue[entry.key] as Object?,
      )) {
        return false;
      }
    }
    return true;
  }

  return value == otherValue;
}
