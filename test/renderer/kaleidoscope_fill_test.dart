import 'dart:ui' as ui;

import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_test/flutter_test.dart';

// Record submitted geometry, independent of the backend's clip optimization.
class _RectangleRecorder implements ui.Canvas {
  final fills = <ui.Rect>[];

  @override
  void drawRect(ui.Rect rect, ui.Paint paint) => fills.add(rect);

  @override
  dynamic noSuchMethod(Invocation invocation) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Nebula limits each shader fill to the padded viewport diagonal',
    () async {
      final module = ModuleRegistry().byId('kaleidoscope_nebula');
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final shader = program.fragmentShader();
      addTearDown(shader.dispose);
      const size = ui.Size.square(320);
      for (var count = 4; count <= 16; count += 2) {
        for (var mode = 0; mode < 4; mode++) {
          final canvas = _RectangleRecorder();
          FractalCanvas(
            module: module,
            state: FractalRenderState(
              params: module.defaultPreset.params,
              view: module.defaultPreset.view,
              transparentBackground: false,
            ),
            time: 0,
            shader: shader,
            kaleidoscopeEnabled: true,
            kaleidoscopeSectors: count,
            kaleidoscopeMirrorMode: mode,
            kaleidoscopeRotation: 0.37,
          ).paint(canvas, size);
          expect(canvas.fills, hasLength(count));
          final area = canvas.fills.fold<double>(
            0,
            (sum, rect) => sum + rect.width * rect.height,
          );
          // In a square viewport a diagonal-sized fill covers twice the area.
          // Allow a further 5% for edge padding at this size.
          expect(
            area,
            lessThan(2.1 * count * size.width * size.height),
            reason: '$count sectors, mode $mode',
          );
        }
      }
    },
  );
}
