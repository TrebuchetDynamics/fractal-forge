import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_test/flutter_test.dart';

Future<({double dark, ui.Rect bounds, int firstLitRow})> _measure(
  FractalModule module,
  Map<String, Object> params,
  FractalViewState view,
  int w,
  int h,
) async {
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  final size = ui.Size(w.toDouble(), h.toDouble());
  module.setUniforms(
    shader,
    FractalRenderState(
      view: view,
      params: params,
      transparentBackground: false,
    ),
    size,
    0,
  );
  final recorder = ui.PictureRecorder();
  ui.Canvas(
    recorder,
  ).drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
  final picture = recorder.endRecording();
  final image = await picture.toImage(w, h);
  final data = (await image.toByteData(
    format: ui.ImageByteFormat.rawRgba,
  ))!.buffer.asUint8List();
  image.dispose();
  picture.dispose();
  shader.dispose();
  var left = w, top = h, right = -1, bottom = -1, count = 0, firstLitRow = h;
  for (var i = 0; i < w * h; i++) {
    final x = i % w, y = i ~/ w;
    if (data[4 * i] > 8 || data[4 * i + 1] > 8 || data[4 * i + 2] > 8) {
      firstLitRow = math.min(firstLitRow, y);
      continue;
    }
    count++;
    left = math.min(left, x);
    right = math.max(right, x);
    top = math.min(top, y);
    bottom = math.max(bottom, y);
  }
  return (
    dark: count / (w * h),
    bounds: ui.Rect.fromLTRB(
      left.toDouble(),
      top.toDouble(),
      right + 1.0,
      bottom + 1.0,
    ),
    firstLitRow: firstLitRow,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const id = 'slice_multirot_planes';
  final registry = ModuleRegistry();
  final module = registry.byId(id);
  for (final (w, h) in [(560, 480), (1024, 720)]) {
    final size = ui.Size(w.toDouble(), h.toDouble());
    for (final preset in [
      module.defaultPreset,
      ...module.builtInPresets.skip(1),
    ]) {
      test(
        'Multirot ${preset.name} stays in the usable ${w}x$h canvas',
        () async {
          final frame = await _measure(
            module,
            preset.params,
            preset.view,
            w,
            h,
          );
          debugPrint('Multirot ${preset.name} $w $frame');
          // The black bounded set should have a visible perimeter, including
          // above the bottom toolbar. Keep the middle of the cut near center.
          expect(frame.firstLitRow, 0);
          expect(frame.dark, inExclusiveRange(.05, .5));
          final box = frame.bounds;
          expect(box.left, greaterThan(0));
          expect(box.right, lessThan(w));
          expect(box.top, greaterThan(h * .15));
          expect(box.bottom, lessThan(h * .85));
          expect(
            (box.center - size.center(ui.Offset.zero)).distance,
            lessThan(h * .04),
          );
        },
      );
    }
    test('Multirot reset and 2× still show the cut at ${w}x$h', () async {
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.selectModule(module, animate: false);
      controller.updateView(controller.view.copyWith(zoom: 3));
      controller.resetView(viewport: size);
      final reset = controller.view;
      final detail = await _measure(
        module,
        controller.params,
        reset.copyWith(zoom: 2 * reset.zoom),
        w,
        h,
      );
      debugPrint('Multirot reset $w ${reset.zoom} 2× $detail');
      expect(reset.zoom, module.defaultPreset.view.zoom);
      expect(reset.pan, module.defaultPreset.view.pan);
      expect(detail.dark, inExclusiveRange(.15, .85));
      expect(detail.firstLitRow, 0);
    });
  }
  test('the original saved camera and link keep their 0.9 zoom', () async {
    final link = DeepLinkService.parseIncomingLink(
      'https://fractal.trebuchetdynamics.com/view?t=slice_multirot_planes&z=0.9&p.colorScheme=1',
    )!;
    expect(link.type, id);
    final original = module.defaultPreset.copyWith(
      id: 'saved',
      isBuiltIn: false,
      view: link.toViewState(),
    );
    final saved = FractalPreset.fromJson(original.toJson());
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    controller.selectModule(module, animate: false);
    await controller.applyPreset(saved);
    expect(controller.view.pan.length, 0);
    expect(controller.view.zoom, .9);
    expect(controller.params['sliceAngleA'], 20);
    expect(controller.params['sliceAngleB'], 70);
    final doubled = module.defaultPreset.view.zoom * 2;
    final frame = await _measure(
      module,
      module.defaultPreset.params,
      module.defaultPreset.view.copyWith(zoom: doubled),
      560,
      480,
    );
    debugPrint('Multirot opening doubled $doubled $frame');
    expect(frame.dark, inExclusiveRange(.15, .85));
    expect(module.defaultPreset.view.zoom, lessThan(.9));
  });
}
