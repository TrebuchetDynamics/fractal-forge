import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';

/// Presentation of the sampled Fourier result.
enum FourierDisplayMode { split, spectrum }

/// Maximum analysis dimension. Auto may downshift while the camera moves.
enum FourierResolution {
  auto(null),
  pixels128(128),
  pixels256(256);

  const FourierResolution(this.pixels);
  final int? pixels;
}

/// Live Fourier controls. In the viewer, the anchored host owns title and scrolling.
class FourierSettingsSheet extends StatelessWidget {
  const FourierSettingsSheet({
    super.key,
    this.inline = false,
    this.enabled = false,
    this.available = true,
    required this.displayMode,
    required this.resolution,
    required this.applyHann,
    required this.removeDc,
    required this.onDisplayModeChanged,
    required this.onResolutionChanged,
    required this.onApplyHannChanged,
    required this.onRemoveDcChanged,
    required this.onOpenUncertaintyLab,
  });

  /// The viewer panel provides its own scroll surface and title.
  final bool inline;

  /// Activation belongs to the viewer, independently of these options.
  final bool enabled;

  /// Whether the current platform can start analysis.
  final bool available;
  final FourierDisplayMode displayMode;
  final FourierResolution resolution;
  final bool applyHann;
  final bool removeDc;
  final ValueChanged<FourierDisplayMode> onDisplayModeChanged;
  final ValueChanged<FourierResolution> onResolutionChanged;
  final ValueChanged<bool> onApplyHannChanged;
  final ValueChanged<bool> onRemoveDcChanged;
  final VoidCallback onOpenUncertaintyLab;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!available)
          Text(l10n.fourierRequiresApp)
        else if (inline)
          Text(enabled ? l10n.tooltipFourierOn : l10n.tooltipFourierOff),
        Text(l10n.fourierDisplay,
            style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<FourierDisplayMode>(
          segments: [
            ButtonSegment(
              value: FourierDisplayMode.split,
              label: Text(l10n.fourierSplit),
              icon: const Icon(Icons.vertical_split_rounded),
            ),
            ButtonSegment(
              value: FourierDisplayMode.spectrum,
              label: Text(l10n.fourierSpectrum),
              icon: const Icon(Icons.blur_on_rounded),
            ),
          ],
          selected: {displayMode},
          onSelectionChanged: (values) => onDisplayModeChanged(values.single),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.fourierResolution,
            style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<FourierResolution>(
          segments: [
            ButtonSegment(
              value: FourierResolution.auto,
              label: Text(l10n.fourierResolutionAuto),
            ),
            const ButtonSegment(
              value: FourierResolution.pixels128,
              label: Text('128'),
            ),
            const ButtonSegment(
              value: FourierResolution.pixels256,
              label: Text('256'),
            ),
          ],
          selected: {resolution},
          onSelectionChanged: (values) => onResolutionChanged(values.single),
        ),
        const SizedBox(height: AppSpacing.md),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.fourierWindowHann),
          value: applyHann,
          onChanged: onApplyHannChanged,
        ),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.fourierRemoveDc),
          value: removeDc,
          onChanged: onRemoveDcChanged,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(l10n.fourierSpatialUnitsNote),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.fourierBaseFieldNote),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.fourierFiniteDisclaimer,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton.icon(
          onPressed: onOpenUncertaintyLab,
          icon: const Icon(Icons.science_rounded),
          label: Text(l10n.fourierOpenLab),
        ),
      ],
    );
    if (inline)
      return Padding(padding: const EdgeInsets.all(12), child: controls);
    return AppOptionsSheet(
      icon: Icons.graphic_eq_rounded,
      title: l10n.fourierSettingsTitle,
      child: controls,
    );
  }
}
