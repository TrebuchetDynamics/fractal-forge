import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';

/// Shared geometry and paint for circular tools; callers own input and semantics.
class CircularToolSurface extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final bool pressed;
  final bool focused;
  final bool hovered;
  final bool hasSecondaryAction;

  /// Viewer toolbar state. Other callers keep the standard circle and shadow.
  final ({bool primary, bool open, bool disabled})? toolbar;

  /// Where the circle sits inside the caller's box.
  ///
  /// List rows pass [AlignmentDirectional.centerStart] so the circle paints on
  /// the leading edge while the caller keeps a full-width hit area.
  final AlignmentGeometry alignment;

  const CircularToolSurface({
    super.key,
    required this.icon,
    this.selected = false,
    this.pressed = false,
    this.focused = false,
    this.hovered = false,
    this.hasSecondaryAction = false,
    this.toolbar,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final accessibility = context.watch<AccessibilityService?>();
    final touchSize = AccessibleSizing.touchTargetSize(
      largeTargets: accessibility?.largeTargetsEnabled ?? false,
    );
    final reduceMotion =
        MediaQuery.of(context).disableAnimations ||
        (accessibility?.reducedMotionEnabled ?? false);
    final rail = toolbar;
    final diameter = touchSize - (rail == null ? 4 : 12);
    final BoxDecoration decoration;
    final Color foreground;
    if (rail != null) {
      final colors = Theme.of(context).colorScheme;
      final (fill, ink) = rail.primary
          ? (colors.primary, colors.onPrimary)
          : selected
          ? (colors.secondaryContainer, colors.onSecondaryContainer)
          : (colors.surface, colors.onSurface);
      final accent =
          colors.primary == HighContrastColors.primary ||
              colors.brightness == Brightness.light
          ? colors.primary
          : AppColors.primaryLight;
      final overlay = pressed ? 0.16 : (hovered ? 0.08 : 0.0);
      foreground = rail.disabled ? ink.withValues(alpha: 0.38) : ink;
      decoration = BoxDecoration(
        shape: BoxShape.circle,
        color: Color.alphaBlend(ink.withValues(alpha: overlay), fill),
        border: Border.all(
          color: rail.open
              ? accent
              : ink.withValues(alpha: hovered ? 0.44 : 0.24),
          width: rail.open ? 3 : 1,
        ),
        // Back the focus ring even on white or yellow artwork.
        boxShadow: focused
            ? const [BoxShadow(color: Colors.black, spreadRadius: 6)]
            : null,
      );
    } else {
      foreground = selected
          ? Colors.white
          : (pressed ? AppColors.primaryLight : AppColors.textPrimary);
      decoration = BoxDecoration(
        gradient: selected ? AppColors.primaryGradient : null,
        color: selected
            ? null
            : AppColors.surface.withValues(
                alpha: pressed ? 0.86 : (hovered ? 0.84 : 0.74),
              ),
        shape: BoxShape.circle,
        border: Border.all(
          color: selected
              ? Colors.white.withValues(alpha: hovered ? 0.34 : 0.22)
              : (pressed
                    ? AppColors.primaryLight.withValues(alpha: 0.62)
                    : Colors.white.withValues(alpha: hovered ? 0.34 : 0.14)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: pressed ? 0.28 : 0.18),
            blurRadius: pressed ? 14 : 10,
            offset: const Offset(0, 4),
          ),
        ],
      );
    }
    return SizedBox.square(
      dimension: touchSize,
      child: Stack(
        alignment: alignment,
        children: [
          AnimatedContainer(
            duration: reduceMotion ? Duration.zero : AppAnimations.fast,
            alignment: rail == null ? null : Alignment.center,
            width: diameter,
            height: diameter,
            decoration: decoration,
            child: Icon(icon, size: 20, color: foreground),
          ),
          if (hasSecondaryAction)
            Positioned(
              top: touchSize / 2 + 11,
              child: DecoratedBox(
                key: const Key('viewerHoldMark'),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: foreground,
                ),
                child: const SizedBox.square(dimension: 3),
              ),
            ),
          // Paint focus above the surface without padding that shrinks it.
          if (focused)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: HighContrastColors.focusIndicator,
                      width: AccessibleSizing.focusIndicatorWidth,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
