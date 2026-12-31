import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/rendering/persistent_render_target_backend.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

final _julia = ModuleRegistry().byId('julia');
const _size = ui.Size.square(64);

FractalRenderState _state({
  double dx = 0,
  double zoom = 1e11,
  double c = 1,
  double bailout = 4,
  int iterations = 500,
}) => FractalRenderState(
  view: _julia.defaultPreset.view.copyWith(
    pan: Vector2(dx, 0),
    zoom: zoom,
    deepAnchor: DeepPoint.parse('0', '1', bits: zoom >= 1e30 ? 320 : 100),
  ),
  params: {
    'iterations': iterations,
    'juliaCReal': 0.0,
    'juliaCImag': c,
    'bailout': bailout,
  },
  transparentBackground: false,
);

Future<List<int>> _pixels(ui.FragmentShader shader) async {
  final recorder = ui.PictureRecorder();
  ui.Canvas(
    recorder,
  ).drawRect(ui.Offset.zero & _size, ui.Paint()..shader = shader);
  final picture = recorder.endRecording();
  final image = picture.toImageSync(64, 64);
  try {
    return (await image.toByteData())!.buffer.asUint8List();
  } finally {
    image.dispose();
    picture.dispose();
  }
}

class _CountingCanvas extends FractalCanvas {
  _CountingCanvas({
    required super.module,
    required super.state,
    required super.shader,
  }) : super(time: 0);

  int paints = 0;

  @override
  void paint(ui.Canvas canvas, ui.Size size) {
    paints++;
    super.paint(canvas, size);
  }
}

void main() {
  test('Mandelbrot perturbation retains its parameter definitions', () {
    final standard = ModuleRegistry().byId('mandelbrot');
    expect(
      buildEscapeTimePerturbModule(standard).parameters,
      orderedEquals(standard.parameters),
    );
  });

  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'integer Multibrot caches key the actual degree, including locks',
    () async {
      final registry = ModuleRegistry();
      FractalRenderState state([double? power]) => FractalRenderState(
        view: _state(zoom: 1e60).view,
        params: {'iterations': 32, if (power != null) 'power': power},
        transparentBackground: false,
      );
      final module = buildEscapeTimePerturbModule(registry.byId('multibrot6'));
      await module.exactOrbitReady(state());
      expect(module.hasExactOrbit(state(6)), isTrue);
      expect(module.hasExactOrbit(state(7)), isFalse);
      await module.exactOrbitReady(state(7));
      expect(module.hasExactOrbit(state(6)), isFalse);
      expect(module.hasExactOrbit(state(7)), isTrue);
      expect(() => module.exactOrbitReady(state(7.05)), throwsArgumentError);
      final locked = buildEscapeTimePerturbModule(
        registry.byId('f0094_multibrot_z_19'),
      );
      await locked.exactOrbitReady(state(19));
      expect(locked.hasExactOrbit(state(7.05)), isTrue);
    },
  );

  test('only core Ocean leaves the LUT for the same quadratic orbit', () async {
    final core = buildEscapeTimePerturbModule(_julia);
    final preset = buildEscapeTimePerturbModule(
      ModuleRegistry().byId('f0143_dendrite_julia'),
    );
    final program = await ui.FragmentProgram.fromAsset(core.shaderAsset);
    final shader = program.fragmentShader();
    addTearDown(shader.dispose);
    // Both modules receive the same bounded seed. Generic LUT interiors
    // remain opaque black, including when switching back from Ocean.
    for (final module in [preset, core]) {
      for (final scheme in [1, 0]) {
        final state = FractalRenderState(
          view: _julia.defaultPreset.view.copyWith(
            pan: Vector2(0.98, 0),
            zoom: 8192,
          ),
          params: {
            'iterations': 6,
            'juliaCReal': 0.0,
            'juliaCImag': 0.0,
            'colorScheme': scheme,
          },
          transparentBackground: false,
        );
        await module.exactOrbitReady(state);
        module.setUniforms(shader, state, _size, 0);
        final pixel = (await _pixels(shader)).take(4);
        expect(pixel.last, 255);
        expect(
          pixel.take(3).any((c) => c > 0),
          module == core && scheme == 1,
          reason: '${module.id} scheme $scheme',
        );
      }
    }
  });

  test('unknown IDs never inherit the Mandelbrot reference', () {
    expect(() => formulaForId('unknown'), throwsArgumentError);
    expect(
      () => buildEscapeTimePerturbModule(ModuleRegistry().byId('newton_z3')),
      throwsArgumentError,
    );
  });

  test(
    'deep references follow every editable seed and Phoenix memory',
    () async {
      final registry = ModuleRegistry();
      for (final id in [...kJuliaVariantSpecs.keys, 'phoenix']) {
        final standard = registry.byId(id);
        final module = buildEscapeTimePerturbModule(standard);
        final initial = _state(zoom: 1e60);
        FractalRenderState state(Map<String, Object> edits) =>
            FractalRenderState(
              view: initial.view,
              params: {
                ...standard.defaultPreset.params,
                'iterations': 32,
                ...edits,
              },
              transparentBackground: false,
            );
        await module.exactOrbitReady(state({}));
        for (final key
            in id == 'phoenix'
                ? ['phoenixCReal', 'phoenixCImag', 'phoenixP']
                : ['juliaCReal', 'juliaCImag']) {
          expect(
            module.hasExactOrbit(state({key: 0.123456789})),
            kJuliaVariantSpecs[id]?.cReal != null,
            reason: '$id $key',
          );
        }
      }
    },
  );

  test(
    'small pans bind uRefDelta without replacing the exact reference',
    () async {
      final module = buildEscapeTimePerturbModule(_julia);
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final shader = program.fragmentShader();
      addTearDown(shader.dispose);
      var updates = 0;
      module.orbitUpdates.addListener(() => updates++);

      final initial = _state();
      module.setUniforms(shader, initial, _size, 0);
      expect(module.hasExactOrbit(initial), isFalse);
      await module.exactOrbitReady(initial);
      expect(updates, 1);

      final shift = _state(dx: 1e-14);
      expect(module.hasExactOrbit(shift), isTrue);
      module.setUniforms(shader, shift, _size, 0);
      expect(shader.getUniformFloat('uOrbitLength').shaderIndex, 13);
      expect(shader.getUniformFloat('uCritOffset').shaderIndex, 14);
      final refDelta = shader.getUniformFloat('uRefDelta', 0);
      expect(refDelta.shaderIndex, 15);
      expect(shader.getUniformFloat('uRefDelta', 1).shaderIndex, 16);
      final shiftedPixels = await _pixels(shader);
      refDelta.set(0);
      expect(
        shiftedPixels,
        isNot(orderedEquals(await _pixels(shader))),
        reason: 'a 1e-14 pan must change shader output through uRefDelta',
      );
      await module.exactOrbitReady(shift);
      expect(updates, 1);

      for (final changed in [
        _state(dx: 3e-11), // > two screen widths
        _state(dx: 3e-11, zoom: 1e20), // more fractional bits
        _state(dx: 3e-11, zoom: 1e20, c: 1.00000000000001),
        _state(dx: 3e-11, zoom: 1e20, c: 1.00000000000001, iterations: 16),
      ]) {
        expect(module.hasExactOrbit(changed), isFalse);
        await module.exactOrbitReady(changed);
        expect(module.hasExactOrbit(changed), isTrue);
      }
      expect(updates, 5);
    },
  );

  test(
    'an in-flight YinFinite seed edit publishes only the new orbit',
    () async {
      final standard = ModuleRegistry().byId('yinfinite_julia');
      final module = buildEscapeTimePerturbModule(standard);
      final preset = standard.defaultPreset;
      FractalRenderState state(double cr) => FractalRenderState(
        view: _state(zoom: 1e60).view,
        params: {...preset.params, 'juliaCReal': cr},
        transparentBackground: false,
      );
      final initial = state(0.252235);
      final edited = state(0.25223500000000004);
      var updates = 0;
      module.orbitUpdates.addListener(() => updates++);
      final stale = module.exactOrbitReady(initial);
      await Future<void>.microtask(() {});
      final ready = module.exactOrbitReady(edited);
      await expectLater(stale, throwsStateError);
      await ready;
      expect(module.hasExactOrbit(initial), isFalse);
      expect(module.hasExactOrbit(edited), isTrue);
      expect(updates, 1);
    },
  );

  test('scaled Julia binds one pixel and rejects a superseded build', () async {
    final module = buildEscapeTimePerturbModule(_julia);
    final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
    final shader = program.fragmentShader();
    addTearDown(shader.dispose);
    const zoom = 1e60;
    final initial = _state(zoom: zoom, c: 0);
    final moved = _state(zoom: zoom, dx: 1 / 64 / zoom, c: 0);
    final latest = _state(zoom: zoom, dx: 1 / 64 / zoom);
    final obsolete = module.exactOrbitReady(initial);
    module.setUniforms(shader, moved, _size, 0);
    module.setUniforms(shader, latest, _size, 0);
    final ready = module.exactOrbitReady(latest);
    await expectLater(
      obsolete,
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'repair',
          contains('superseded; retry capture'),
        ),
      ),
    );
    expect(module.hasExactOrbit(initial), isFalse);
    await ready;
    module.setUniforms(shader, latest, _size, 0);
    expect(shader.getUniformFloat('uInvZoom').shaderIndex, 5);
    expect(shader.getUniformFloat('uInvZoomExponent').shaderIndex, 20);
    final fresh = await _pixels(shader);
    // 2^200 / 1e60 is normal in binary32; neither raw zoom nor 1/zoom is.
    shader.getUniformFloat('uInvZoom').set(1.6069380442589903);
    shader.getUniformFloat('uInvZoomExponent').set(-200);
    expect(await _pixels(shader), orderedEquals(fresh));
    final previous = _state(zoom: zoom);
    expect(module.hasExactOrbit(previous), isTrue);
    module.setUniforms(shader, previous, _size, 0);
    final reused = await _pixels(shader);
    expect(reused, isNot(orderedEquals(fresh)));
    shader.getUniformFloat('uRefDelta', 0).set(-1 / 64);
    expect(await _pixels(shader), orderedEquals(reused));
    shader.getUniformFloat('uRefDelta', 0).set(0);
    expect(await _pixels(shader), orderedEquals(fresh));
    final independent = buildEscapeTimePerturbModule(_julia);
    await independent.exactOrbitReady(previous);
    independent.setUniforms(shader, previous, _size, 0);
    final expected = await _pixels(shader);
    var matches = 0;
    for (var i = 0; i < expected.length; i += 4) {
      if (Iterable<int>.generate(
        4,
      ).every((c) => (expected[i + c] - reused[i + c]).abs() <= 2))
        matches++;
    }
    expect(matches / (64 * 64), greaterThanOrEqualTo(0.95));
  });

  test('a superseded capture does not inherit a later error', () async {
    final module = buildEscapeTimePerturbModule(_julia);
    final stale = module.exactOrbitReady(_state(zoom: 1e60));
    final invalid = module.exactOrbitReady(_state(zoom: 1e60, bailout: -4));
    await Future.wait([
      expectLater(
        stale,
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'repair',
            contains('superseded; retry capture'),
          ),
        ),
      ),
      expectLater(invalid, throwsArgumentError),
    ]);
  });

  test(
    'a temporary parameter change does not discard the exact reference',
    () async {
      final module = buildEscapeTimePerturbModule(_julia);
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final shader = program.fragmentShader();
      addTearDown(shader.dispose);
      final initial = _state();
      await module.exactOrbitReady(initial);

      final changed = _state(iterations: 400);
      module.setUniforms(shader, changed, _size, 0);
      expect(module.hasExactOrbit(changed), isFalse);
      module.setUniforms(shader, initial, _size, 0);
      expect(module.hasExactOrbit(initial), isTrue);
      await module.exactOrbitReady(changed);
    },
  );

  testWidgets('an exact orbit update repaints the same canvas delegate', (
    tester,
  ) async {
    final module = buildEscapeTimePerturbModule(_julia);
    final shader = (await tester.runAsync(
      () async => (await ui.FragmentProgram.fromAsset(
        module.shaderAsset,
      )).fragmentShader(),
    ))!;
    addTearDown(shader.dispose);
    final state = _state(zoom: 1e20);
    final painter = _CountingCanvas(
      module: module,
      state: state,
      shader: shader,
    );
    await tester.pumpWidget(
      Center(
        child: CustomPaint(painter: painter, size: _size),
      ),
    );
    expect(painter.paints, 1);
    expect(module.hasExactOrbit(state), isFalse);
    for (var i = 0; i < 100 && !module.hasExactOrbit(state); i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
    expect(module.hasExactOrbit(state), isTrue);
    await tester.pump();
    expect(painter.paints, greaterThan(1));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test(
    'offscreen capture only binds exact orbits and rejects invalid inputs',
    () async {
      final module = buildEscapeTimePerturbModule(_julia);
      final backend = PersistentRenderTargetBackend();
      addTearDown(backend.dispose);
      final valid = _state(zoom: 1e20);
      final invalid = _state(zoom: 1e20, bailout: -4);
      var bindings = 0;
      Future<ui.Image> capture(FractalRenderState state) => backend.renderPass(
        targetName: 'export',
        width: 64,
        height: 64,
        shaderAsset: module.shaderAsset,
        perturbation: (module: module, state: state),
        setUniforms: (shader, frame) {
          bindings++;
          expect(module.hasExactOrbit(state), isTrue);
          module.setUniforms(shader, state, _size, 0);
        },
      );

      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final shader = program.fragmentShader();
      addTearDown(shader.dispose);
      module.setUniforms(shader, valid, _size, 0);
      expect(module.hasExactOrbit(valid), isFalse);
      await capture(valid);
      expect(bindings, 1);
      await expectLater(
        capture(invalid),
        throwsA(
          isA<ArgumentError>().having(
            (error) => error.message,
            'diagnostic',
            'Expected a finite positive radius',
          ),
        ),
      );
      expect(
        bindings,
        1,
        reason: 'a failed exact orbit must not bind a preview',
      );
      await capture(valid);
      expect(bindings, 2);
    },
  );
}
