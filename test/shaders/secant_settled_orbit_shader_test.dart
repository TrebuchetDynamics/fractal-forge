import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

import '../helpers/render_test_shader.dart';

const _asset =
    'shaders/trigonometric_and_transcendental/elementary_trig/'
    'secant_mandelbrot_gpu.frag';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Secant Mandelbrot keeps its parameter plane and escape rule', () {
    final source = File(_asset).readAsStringSync();
    expect(source, contains('vec2 c = uv / max(0.000001, uZoom) + uCenter;'));
    expect(source, contains('vec2 z = vec2(0.0);'));
    expect(source, contains('const int MAX_ITERS = 500;'));
    expect(source, contains('vec2 z2 = cx_mul(z, z);'));
    expect(source, contains('vec2 cz = cx_cos(z2);'));
    expect(source, contains('vec2 next = cx_div(vec2(1.0, 0.0), cz) + c;'));
    expect(source, contains('z = next;'));
    expect(
      source.indexOf('if (dot(z, z) > bailoutSq) { it = j; break; }'),
      inInclusiveRange(0, source.indexOf('if (stepLen < SETTLE)')),
    );
    expect(source, contains('float(it) - log2(log2(mag2)) + 4.0'));
  });

  test('both catalog entries use the smooth count and corrected turn', () {
    final source = File(_asset).readAsStringSync();
    expect(source, contains('const float SETTLE = 0.001;'));
    expect(source, contains('if (stepLen < SETTLE) {'));
    expect(source, contains('log(SETTLE / prev)'));
    expect(source, contains('settleAt = float(j) + clamp(part, 0.0, 1.0);'));
    expect(
      source,
      contains('atan(lastStep.y, lastStep.x) - float(j) * perStep'),
    );
    expect(source, contains('fract(0.11 * settleAt + turn + uTime * 0.0001)'));
    expect(source, contains('palette(tSettled, settledPal) * shade'));
    expect(source, contains('if (!settled) {'));
    expect(source, contains('vec4(0.0, 0.0, 0.0, 1.0)'));
  });

  test('only settled or escaping orbits gain colour', () async {
    final program = await ui.FragmentProgram.fromAsset(_asset);
    Future<List<int>> pixel(
      double c,
      double iterations, {
      double transparent = 0,
    }) => renderTestShaderFrame(
      program: program,
      shaderAsset: _asset,
      width: 1,
      height: 1,
      uniforms: [0, 1, 1, c, 0, 1, iterations, 4, 0, transparent],
    );

    // At c = -0.7 the first step is 0.3. Further steps converge.
    expect(await pixel(-0.7, 1), [0, 0, 0, 255]);
    expect(await pixel(-0.7, 1, transparent: 1), [0, 0, 0, 0]);
    final settled = await pixel(-0.7, 20);
    expect(settled.take(3), contains(greaterThan(0)));
    expect(await pixel(-0.7, 500), settled);
    // The first iterate is 5, beyond the bailout of 4.
    expect((await pixel(4, 1)).take(3), contains(greaterThan(0)));
  });
}
