import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/features/controls/widgets/number_wall_style_controls.dart';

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
  final l10n = AppLocalizations.of(context)!;
  return Column(
    children: [
      for (final (axis, plane) in const ['YZ', 'XZ', 'XY'].indexed)
        MergeSemantics(
          child: Row(
            children: [
              Flexible(child: Text(l10n.tesseractAngle(plane))),
              Expanded(
                flex: 2,
                child: Slider(
                  min: -180,
                  max: 180,
                  divisions: 360,
                  value: (rotation[axis] * 180 / math.pi + 180) % 360 - 180,
                  semanticFormatterCallback: (v) => '${v.round()}°',
                  onChanged: controller.rotationLocked
                      ? null
                      : (degrees) {
                          final next = controller.view.rotation;
                          next[axis] = degrees * math.pi / 180;
                          controller.updateRotation(next);
                        },
                ),
              ),
            ],
          ),
        ),
    ],
  );
}
