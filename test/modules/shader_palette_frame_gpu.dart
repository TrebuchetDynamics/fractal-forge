// GPU test: the VM flutter_tester uses Skia's CPU sine approximation, not
// GLSL. Run on Linux with a software GL context from the repository root:
// flutter build linux --debug --no-pub --dart-define=RUST_CORE=false \
//   --target test/modules/shader_palette_frame_gpu.dart
// LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a build/linux/x64/debug/bundle/flutter_fractals
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/rendering/palette/shader_palette.dart';

import 'palette_frame.dart';

bool _matches(int rgb, int sample) => [0, 8, 16].every(
  (shift) => (((sample >> shift) & 255) - ((rgb >> shift) & 255)).abs() <= 8,
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final module = ModuleRegistry().byId('jarratt');
    final program = await paletteProgram(module);
    final formula = shaderPaletteFormulas[module.shaderAsset]!;
    for (final scheme in [5, 20, 41]) {
      final frame = await openingFrame(module, program, scheme);
      final counts = <int, int>{};
      for (var i = 0; i < frame.lengthInBytes; i += 4) {
        final rgb = frame.getUint32(i) >> 8;
        counts[rgb] = (counts[rgb] ?? 0) + 1;
      }
      final colors = counts.keys.toList()
        ..sort((a, b) => counts[b]!.compareTo(counts[a]!));
      final samples = [
        for (var i = 0; i < 512; i++)
          shaderPaletteColor(formula, scheme, i / 511).toARGB32(),
      ];
      for (final rgb in colors.sublist(0, 3)) {
        final result =
            'Jarratt $scheme: #${rgb.toRadixString(16)} (${counts[rgb]} pixels)';
        if (!samples.any((sample) => _matches(rgb, sample))) {
          throw StateError('$result outside palette tolerance');
        }
        print(result);
      }
    }
  } catch (error, stack) {
    stderr.writeln('$error\n$stack');
    exit(1);
  }
  exit(0);
}
