import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:vector_math/vector_math_64.dart';

/// Pure bounds for gesture/view input accepted by FractalController.
///
/// Dart's [double.clamp] treats NaN as the upper bound. Gesture telemetry and
/// replayed state can occasionally contain NaN, and promoting that to max zoom
/// or max pan makes failures hard to replay. Preserve the last known-good value
/// for NaN while still clamping infinities to the explicit viewport limits.
/// Rotation has no explicit UI bounds, but shader uniforms still require finite
/// values; non-finite rotation components fall back to last known-good angles.
final class FractalViewInputBounds {
  /// Upper bound for unanchored input, including looper cameras.
  static const double legacyMaxZoom = 1e12;
  static const double maxZoom = legacyMaxZoom;

  /// Optical limit of the finite, float32 Branching Tree ray marcher.
  static const double branchingTreeMaxZoom = 64;

  /// Julia DE keeps the original camera even when it cannot be rendered.
  static const double juliaDeMaxZoom = 1e7;

  /// Switch to split coordinates before the reported 79× view.
  static const double juliaDePrecisionZoom = 64;

  /// Inclusive endpoint for scaled, anchored GPU frames.
  static const double anchoredMaxZoom = 1e60;

  /// Qualified shared Julia openings with editable binary64 seeds.
  static const anchoredJuliaPresets = {
    'f0177_mink_julia',
    'f0178_star_julia',
    'f0180_jumping_jack_julia',
    'f0181_twin_spiral_julia',
    'f0182_hyperbolic_julia',
    'f0184_centrally_symmetric_julia',
    'f0185_thistle_julia',
    'f0186_zig_zag_julia',
    'f0187_spider_julia',
    'f0188_flower_julia',
    'f0189_medusa_julia',
    'f0190_broccoli_julia',
    'f0191_spring_julia',
    'f0192_maze_julia',
    'f0193_gossamer_julia',
    'f0194_sparse_dust_julia',
    'f0195_period_8_julia',
    'f0196_period_9_julia',
    'f0197_near_boundary_julia',
    'f0198_grainy_julia',
    'f0199_flying_bird_julia',
    'f0200_infinity_julia',
    'f0201_northern_light_julia',
    'f0202_lacework_julia',
    'yinfinite_julia',
  };

  /// Only these recurrences support scaled perturbation deltas.
  static bool supportsDeepZoom(String moduleId, Object? power) =>
      moduleId == 'mandelbrot' ||
      moduleId == 'julia' ||
      anchoredJuliaPresets.contains(moduleId) ||
      (moduleId == 'burning_ship' && power == 2);

  /// Deep navigation requires an active GPU and a supported recurrence.
  static double maxZoomFor({
    required String moduleId,
    required Map<String, Object> params,
    required bool deepZoomBackend,
  }) {
    if (moduleId == 'sculpture_branching_tree') return branchingTreeMaxZoom;
    return deepZoomBackend && supportsDeepZoom(moduleId, params['power'])
        ? anchoredMaxZoom
        : legacyMaxZoom;
  }

  static const double defaultMinZoom = 1e-9;
  static const double cantorSetMinZoom = 0.2;
  static const double minPan = -3.0;
  static const double maxPan = 3.0;

  const FractalViewInputBounds._();

  static double minZoomForModule(String moduleId) {
    switch (moduleId) {
      case 'cantor_set':
        // Prevent ultra-zoomed-out aliasing that appears as black vertical bands.
        return cantorSetMinZoom;
      default:
        return defaultMinZoom;
    }
  }

  static double normalizeZoom({
    required double candidate,
    required double currentZoom,
    double maxZoom = legacyMaxZoom,
    required String moduleId,
  }) {
    final minZoom = minZoomForModule(moduleId);
    final fallback = currentZoom.isNaN ? minZoom : currentZoom;
    if (candidate.isNaN) return fallback.clamp(minZoom, maxZoom).toDouble();
    return candidate.clamp(minZoom, maxZoom).toDouble();
  }

  static double normalizePanComponent({
    required double candidate,
    required double current,
  }) {
    final fallback = current.isNaN ? 0.0 : current;
    if (candidate.isNaN) return fallback.clamp(minPan, maxPan).toDouble();
    return candidate.clamp(minPan, maxPan).toDouble();
  }

  static double normalizeRotationComponent({
    required double candidate,
    required double current,
  }) {
    if (candidate.isFinite) return candidate;
    return current.isFinite ? current : 0.0;
  }

  static Vector3 normalizeRotation({
    required Vector3 candidate,
    required Vector3 current,
  }) {
    return Vector3(
      normalizeRotationComponent(candidate: candidate.x, current: current.x),
      normalizeRotationComponent(candidate: candidate.y, current: current.y),
      normalizeRotationComponent(candidate: candidate.z, current: current.z),
    );
  }

  /// Sanitizes externally supplied view snapshots before they become controller
  /// state. Finite values preserve existing behavior; NaN values fall back to
  /// the last known-good view while infinities clamp to explicit bounds or, for
  /// unbounded rotation, fall back to the last known-good finite angle.
  static FractalViewState normalizeView({
    required FractalViewState candidate,
    required FractalViewState current,
    required String moduleId,
    double maxZoom = legacyMaxZoom,
  }) {
    final zoom = normalizeZoom(
      candidate: candidate.zoom,
      currentZoom: current.zoom,
      moduleId: moduleId,
      maxZoom: maxZoom,
    );
    var pan = candidate.pan;
    var anchor = candidate.deepAnchor;
    if (anchor == null) {
      pan = Vector2(
        normalizePanComponent(candidate: pan.x, current: current.pan.x),
        normalizePanComponent(candidate: pan.y, current: current.pan.y),
      );
      if (zoom > legacyMaxZoom) {
        anchor = DeepPoint.fromDouble(
          pan.x,
          pan.y,
          DeepPoint.bitsForZoom(zoom),
        );
        pan = Vector2.zero();
      }
    } else {
      // Pan is local: only the sum is subject to the world bounds.
      if (pan.x.isNaN) pan.x = current.pan.x;
      if (pan.y.isNaN) pan.y = current.pan.y;
      final bits = DeepPoint.bitsForZoom(zoom);
      if (anchor.bits < bits) anchor = anchor.withBits(bits);
      final center = anchor.translate(
        pan.x.clamp(-6.0, 6.0),
        pan.y.clamp(-6.0, 6.0),
      );
      final bounded = center.clampMagnitude(maxPan.toInt());
      if (zoom <= legacyMaxZoom) {
        final (x, y) = bounded.toDouble();
        pan = Vector2(x, y);
        anchor = null;
      } else if (bounded != center || pan.length * zoom > 1e3) {
        anchor = bounded;
        pan = Vector2.zero();
      }
    }
    final trajectory = candidate.trajectory;
    return candidate.copyWith(
      clearTrajectory:
          trajectory != null && !trajectory.isCompatibleWith(moduleId),
      pan: pan,
      deepAnchor: anchor,
      clearDeepAnchor: anchor == null,
      zoom: zoom,
      rotation: normalizeRotation(
        candidate: candidate.rotation,
        current: current.rotation,
      ),
    );
  }
}
