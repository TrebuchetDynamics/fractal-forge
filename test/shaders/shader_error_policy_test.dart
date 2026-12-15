import 'package:flutter_fractals/features/renderer/widgets/renderer/shaders/shader_error_policy.dart';
import 'dart:ui' show Locale;
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  group('ShaderErrorPolicy', () {
    const policy = ShaderErrorPolicy();

    test('categorizes common shader failure messages', () {
      expect(policy.categorize('GLSL compile failed'),
          ShaderErrorType.compilation);
      expect(
          policy.categorize('asset not found'), ShaderErrorType.assetNotFound);
      expect(policy.categorize('GPU memory OOM'), ShaderErrorType.outOfMemory);
      expect(policy.categorize('driver rejected shader'),
          ShaderErrorType.gpuUnsupported);
      expect(policy.categorize('unexpected failure'), ShaderErrorType.unknown);
    });

    test('keeps user-facing copy stable for loader callers', () {
      expect(
        policy.errorMessage(ShaderErrorType.compilation, l10n),
        'Shader compilation failed. This fractal may not be compatible with your device.',
      );
      expect(
        policy.errorMessage(ShaderErrorType.assetNotFound, l10n),
        'Shader file not found. Please reinstall the app.',
      );
      expect(
        policy.errorMessage(ShaderErrorType.outOfMemory, l10n),
        'Not enough GPU memory. Try closing other apps.',
      );
      expect(
        policy.errorMessage(ShaderErrorType.gpuUnsupported, l10n),
        'Your GPU does not support this fractal\'s shader requirements.',
      );
    });

    test('keeps recovery tips stable for display callers', () {
      expect(
        policy.tipFor(ShaderErrorType.compilation, l10n),
        'This fractal\'s shader may not be compatible with your GPU. Try a simpler fractal type.',
      );
      expect(
        policy.tipFor(ShaderErrorType.assetNotFound, l10n),
        'The shader file appears to be missing. Reinstalling the app may fix this issue.',
      );
      expect(
        policy.tipFor(ShaderErrorType.outOfMemory, l10n),
        'Close other apps to free up GPU memory, then try again.',
      );
      expect(
        policy.tipFor(ShaderErrorType.gpuUnsupported, l10n),
        'Your device\'s GPU may not support the features required by this fractal.',
      );
      expect(
        policy.tipFor(ShaderErrorType.unknown, l10n),
        'If this problem persists, try restarting the app or your device.',
      );
    });

    test('unknown failures do not leak diagnostic text', () {
      final type = policy.categorize('x' * 120);
      expect(policy.errorMessage(type, l10n), 'Failed to load shader');
      expect(
          policy.errorMessage(type, lookupAppLocalizations(const Locale('es'))),
          'Error al cargar el sombreador');
    });
  });
}
