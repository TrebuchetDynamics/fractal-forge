import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/fourier/models/fourier_spectrum_features.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/l10n/messages.dart';

class FourierSpectrumView extends StatelessWidget {
  const FourierSpectrumView({
    super.key,
    required this.image,
    required this.features,
    this.processing = false,
    this.unavailable = false,
  });

  final ui.Image? image;
  final FourierSpectrumFeatures? features;
  final bool processing;
  final bool unavailable;

  @override
  Widget build(BuildContext context) {
    final l10n = messagesOf(context);
    final currentImage = image;
    final currentFeatures = features;
    if (currentImage == null || currentFeatures == null) {
      final status = unavailable
          ? (l10n.fourierFrameUnavailable)
          : (l10n.fourierUpdatingSpectrum);
      return Semantics(
        container: true,
        liveRegion: true,
        label: status,
        child: ExcludeSemantics(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!unavailable) const CircularProgressIndicator(),
                if (!unavailable) const SizedBox(height: 12),
                Text(status),
              ],
            ),
          ),
        ),
      );
    }

    return Semantics(
      container: true,
      excludeSemantics: true,
      image: true,
      liveRegion: unavailable,
      label: unavailable
          ? l10n.fourierRetainedSummary(
              describeFourierSpectrum(currentFeatures, l10n: l10n))
          : describeFourierSpectrum(currentFeatures, l10n: l10n),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(
            color: Colors.black,
            child: RawImage(
              key: const ValueKey('fourierSpectrumImage'),
              image: currentImage,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.low,
            ),
          ),
          if (processing)
            const Positioned(
              right: 12,
              top: 12,
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          if (unavailable)
            Align(
              alignment: Alignment.bottomCenter,
              child: _StatusBanner(
                l10n.fourierFrameUnavailable,
              ),
            ),
        ],
      ),
    );
  }
}

String describeFourierSpectrum(
  FourierSpectrumFeatures features, {
  AppLocalizations? l10n,
}) {
  l10n ??= lookupAppLocalizations(const Locale('en'));
  final degrees = features.dominantOrientation * 180 / math.pi;
  final normalizedDegrees = (degrees % 180 + 180) % 180;
  final axis = features.orientationStrength < 0.08
      ? l10n.fourierNoStrongDirectionalAxis
      : l10n.fourierAxis(_orientationLabel(normalizedDegrees, l10n),
          normalizedDegrees.round());
  return l10n.fourierSummary(
    (features.lowPowerRatio * 100).round(),
    (features.midPowerRatio * 100).round(),
    (features.highPowerRatio * 100).round(),
    axis,
    features.entropy.toStringAsFixed(2),
    features.flatness.toStringAsFixed(2),
    features.orientationStrength.toStringAsFixed(2),
    features.spectralFlux.toStringAsFixed(2),
  );
}

String _orientationLabel(double degrees, AppLocalizations l10n) {
  if (degrees < 22.5 || degrees >= 157.5) {
    return l10n.fourierOrientationHorizontal;
  }
  if (degrees < 67.5) {
    return l10n.fourierOrientationDiagonal;
  }
  if (degrees < 112.5) {
    return l10n.fourierOrientationVertical;
  }
  return l10n.fourierOrientationDiagonal;
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
