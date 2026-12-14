import 'package:flutter_fractals/l10n/app_localizations.dart';

/// Types of shader errors for categorization and display.
enum ShaderErrorType {
  /// Shader code failed to compile on the GPU.
  compilation,

  /// The shader asset file was not found.
  assetNotFound,

  /// GPU ran out of memory.
  outOfMemory,

  /// GPU does not support required features.
  gpuUnsupported,

  /// Unknown or uncategorized error.
  unknown,
}

/// Classifies shader loading failures and provides stable user-facing copy.
class ShaderErrorPolicy {
  const ShaderErrorPolicy();

  ShaderErrorType categorize(Object error) {
    final errorString = error.toString().toLowerCase();
    if (errorString.contains('compile') || errorString.contains('glsl')) {
      return ShaderErrorType.compilation;
    }
    if (errorString.contains('not found') || errorString.contains('asset')) {
      return ShaderErrorType.assetNotFound;
    }
    if (errorString.contains('memory') || errorString.contains('oom')) {
      return ShaderErrorType.outOfMemory;
    }
    if (errorString.contains('gpu') || errorString.contains('driver')) {
      return ShaderErrorType.gpuUnsupported;
    }
    return ShaderErrorType.unknown;
  }

  String errorMessage(ShaderErrorType type, AppLocalizations l10n) =>
      switch (type) {
        ShaderErrorType.compilation => l10n.shaderCompilationFailed,
        ShaderErrorType.assetNotFound => l10n.shaderMissing,
        ShaderErrorType.outOfMemory => l10n.shaderMemory,
        ShaderErrorType.gpuUnsupported => l10n.shaderUnsupported,
        ShaderErrorType.unknown => l10n.shaderLoadFailed,
      };

  String tipFor(ShaderErrorType type, AppLocalizations l10n) => switch (type) {
        ShaderErrorType.compilation => l10n.shaderCompilationTip,
        ShaderErrorType.assetNotFound => l10n.shaderMissingTip,
        ShaderErrorType.outOfMemory => l10n.shaderMemoryTip,
        ShaderErrorType.gpuUnsupported => l10n.shaderUnsupportedTip,
        ShaderErrorType.unknown => l10n.shaderRestartTip,
      };
}
