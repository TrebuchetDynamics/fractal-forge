import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/features/controls/widgets/number_wall_style_controls.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

/// Extra control sections keyed by module id.
///
/// A section is a widget, so it stays in this layer; `FractalModule` declares
/// data only. Control surfaces look a section up here instead of naming
/// modules, so a new module adds one entry and no surface changes.
final Map<String, WidgetBuilder> moduleControlSections = {
  'lorenz_3d': _trajectoryCamera,
  'rossler_3d': _trajectoryCamera,
  'number_wall': (_) => const NumberWallRandomizationControls(),
};

// Bind directly to the gesture camera, never a second set of preset params.
Widget _trajectoryCamera(BuildContext context) {
  final controller = context.watch<FractalController>();
  final rotation = controller.view.rotation;
  final isolate = context.read<ValueChanged<BuildContext?>?>();
  final l10n = AppLocalizations.of(context)!;
  // Match the shared 3D drag/fling tilt bound. Yaw and roll wrap freely.
  const maxTilt = 67.5;
  double degrees(int axis) {
    final angle = rotation[axis];
    if (axis == 0) return (angle * 180 / math.pi).clamp(-maxTilt, maxTilt);
    // Keep both endpoints selectable, including positive half-turns.
    return math.atan2(math.sin(angle), math.cos(angle)) * 180 / math.pi;
  }

  return Column(
    children: [
      for (final (axis, plane) in const ['YZ', 'XZ', 'XY'].indexed)
        Builder(
          builder: (row) => MergeSemantics(
            child: Row(
              children: [
                Flexible(child: Text(l10n.tesseractAngle(plane))),
                Expanded(
                  flex: 2,
                  child: Slider(
                    min: axis == 0 ? -maxTilt : -180,
                    max: axis == 0 ? maxTilt : 180,
                    divisions: axis == 0 ? 270 : 360,
                    value: degrees(axis),
                    semanticFormatterCallback: (v) =>
                        '${v.toStringAsFixed(axis == 0 ? 1 : 0)}°',
                    onChangeStart: (_) => isolate?.call(row),
                    onChangeEnd: (_) => isolate?.call(null),
                    onChanged: controller.rotationLocked
                        ? null
                        : (degrees) {
                            final next = controller.view.rotation;
                            next[axis] = degrees * math.pi / 180;
                            controller.updateRotation(next);
                          },
                  ),
                ),
                if (isolate != null)
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '${degrees(axis).toStringAsFixed(axis == 0 ? 1 : 0)}°',
                        textDirection: TextDirection.ltr,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
    ],
  );
}
