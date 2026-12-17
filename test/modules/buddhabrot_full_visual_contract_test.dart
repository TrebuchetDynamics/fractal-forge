import 'dart:io';
import 'dart:ui' as ui;

// Existing locked test dependency.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/builders/escape_time_catalog.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/render_test_shader.dart';

void main() {
  const shaderAsset =
      'shaders/escape_time_family/families/buddhabrot/buddhabrot_full_gpu.frag';
  late ui.FragmentProgram program;
  setUpAll(
    () async => program = await ui.FragmentProgram.fromAsset(shaderAsset),
  );

  Future<List<int>> render(
    double samples,
    double minIter, {
    double zoom = 1,
    double iterations = 158,
    double bailout = 4,
    bool transparent = false,
  }) => renderTestShaderFrame(
    program: program,
    shaderAsset: shaderAsset,
    width: 64,
    height: 64,
    uniforms: [
      0,
      64,
      64,
      0,
      0,
      zoom,
      iterations,
      bailout,
      0,
      transparent ? 1 : 0,
      samples,
      minIter,
    ],
  );

  test('Buddhabrot Full uses shared deterministic orbit seeds', () {
    final shader = File(shaderAsset).readAsStringSync();

    expect(shader, contains('vec2 buddhabrotSeed(float index)'));
    expect(shader, contains('vec2 c = buddhabrotSeed(float(s));'));
    expect(shader, isNot(contains('fragCoord * 0.01')));
    expect(shader, contains('no density should be black'));
  });

  test('Buddhabrot Full exposes sample controls for its extra uniforms', () {
    final module = escapeTimeCatalog.firstWhere(
      (m) => m.id == 'buddhabrot_full',
    );

    expect(
      module.extraParams.map(
        (p) => (p.id, p.min, p.max, p.step, p.defaultValue),
      ),
      [('samples', 4, 32, 1, 18), ('minIter', 1, 80, 1, 10)],
    );
    expect(module.defaultIterations, 160);
  });

  test(
    'shader budgets use the declared bounds and effective iteration cap',
    () {
      // Cutoffs at and above maxIter both yield empty frames, so check the
      // effective limits as well as their rendered consequences.
      final shader = File(shaderAsset).readAsStringSync();
      expect(shader, contains('const int MAX_SAMPLES = 32;'));
      expect(
        shader,
        contains(
          'int numSamples = int(clamp(uSamples, 4.0, float(MAX_SAMPLES)));',
        ),
      );
      expect(shader, contains('if (s >= numSamples) break;'));
      expect(
        shader,
        contains(
          'int minIter = int(clamp(uMinIter, 1.0, min(80.0, float(maxIter))));',
        ),
      );
    },
  );

  test('reported Buddhabrot Full view renders histogram-like detail', () async {
    final bytes = await render(18, 10);
    // Raw RGBA from 2437bbfb on the pinned Flutter tester backend.
    expect(
      sha256.convert(bytes).toString(),
      '08a9c364e5ffce8e075ddd605f45b67a1d7dc4dbf1ab7b6efa2e1fad51b9dff1',
    );
    expect(_uniqueSampledColors(bytes), greaterThan(12));
    expect(_lumaRange(bytes), greaterThan(25));
    expect(_brightPixelCount(bytes), greaterThan(20));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test(
    'both sample extremes and escape cutoffs change the reported RGB',
    () async {
      final reference = await render(18, 10);
      for (final (samples, cutoff) in [
        (4.0, 10.0),
        (32.0, 10.0),
        (18.0, 1.0),
        (18.0, 80.0),
      ]) {
        final frame = await render(samples, cutoff);
        expect(
          _changedRgb(frame, reference),
          greaterThan(0),
          reason: '($samples, $cutoff)',
        );
      }
      expect(_lumaRange(await render(4, 10)), 0);
      expect(await render(33, 10), await render(32, 10));
      expect(await render(18, 100), await render(18, 80));
      expect(
        await render(18, 80, iterations: 7),
        await render(18, 7, iterations: 7),
      );
    },
  );

  test('four seeds admit early escapes before palette coloring', () async {
    // Zoom out to contain the paths. Alpha measures density independently
    // of RGB. At bailout 4 the first four escape indices are 3, bounded, 3, 5.
    Future<bool> hasHits(double cutoff, {double bailout = 4}) async {
      final frame = await render(
        4,
        cutoff,
        zoom: 0.18,
        bailout: bailout,
        transparent: true,
      );
      for (var i = 3; i < frame.length; i += 4) {
        if (frame[i] != 0) return true;
      }
      return false;
    }

    expect(await hasHits(10), isFalse);
    expect(await hasHits(6), isFalse);
    expect(await hasHits(5), isTrue);
    expect(await hasHits(1), isTrue);
    // With the smaller bailout only the third seed escapes at index 1;
    // the other three are bounded or escape immediately at index 0.
    expect(await hasHits(1, bailout: 1.4), isTrue);
    expect(await hasHits(2, bailout: 1.4), isFalse);
  });

  test(
    'frozen preset replay defaults missing controls but keeps explicit lows',
    () async {
      final module = ModuleRegistry().byId('buddhabrot_full');
      final renderer = FourierOffscreenRenderer();
      for (final extras in [
        <String, Object>{},
        {'samples': 4.0, 'minIter': 1.0},
      ]) {
        final preset = module.defaultPreset.copyWith(
          params: {
            'iterations': 158,
            'bailout': 4,
            'colorScheme': 0,
            ...extras,
          },
          view: FractalViewState.initial().copyWith(zoom: 0.18),
        );
        final saved = FractalPreset.fromJson(preset.toJson());
        expect(saved.params, preset.params);
        final snapshot = FractalRenderSnapshot(
          module: module,
          state: FractalRenderState(
            params: saved.params,
            view: saved.view,
            transparentBackground: false,
          ),
          time: 0,
          glowEnabled: false,
          glowSigma: 1,
          glowIntensity: 0,
          kaleidoscopeEnabled: false,
          kaleidoscopeSectors: 8,
          kaleidoscopeMirror: false,
          kaleidoscopeRotation: 0,
          kaleidoscopeMirrorMode: 0,
        );
        final image = await renderer.render(
          snapshot: snapshot,
          width: 64,
          height: 64,
        );
        addTearDown(image.dispose);
        final bytes = (await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!.buffer.asUint8List();
        final expected = extras.isEmpty
            ? await render(18, 10, zoom: 0.18)
            : await render(4, 1, zoom: 0.18);
        expect(bytes, expected);
        expect(_brightPixelCount(bytes), greaterThan(0));
        if (extras.isNotEmpty) {
          expect(
            _changedRgb(bytes, await render(18, 10, zoom: 0.18)),
            greaterThan(0),
          );
        }
      }
    },
  );
}

int _changedRgb(List<int> frame, List<int> reference) {
  var changed = 0;
  for (var i = 0; i < frame.length; i += 4) {
    if (frame[i] != reference[i] ||
        frame[i + 1] != reference[i + 1] ||
        frame[i + 2] != reference[i + 2])
      changed++;
  }
  return changed;
}

int _uniqueSampledColors(List<int> bytes) {
  final colors = <int>{};
  for (var i = 0; i < bytes.length; i += 16) {
    colors.add((bytes[i] << 16) | (bytes[i + 1] << 8) | bytes[i + 2]);
  }
  return colors.length;
}

int _lumaRange(List<int> bytes) {
  var minLuma = 255;
  var maxLuma = 0;
  for (var i = 0; i < bytes.length; i += 4) {
    final luma =
        ((bytes[i] * 299 + bytes[i + 1] * 587 + bytes[i + 2] * 114) / 1000)
            .round();
    if (luma < minLuma) minLuma = luma;
    if (luma > maxLuma) maxLuma = luma;
  }
  return maxLuma - minLuma;
}

int _brightPixelCount(List<int> bytes) {
  var count = 0;
  for (var i = 0; i < bytes.length; i += 4) {
    final luma =
        ((bytes[i] * 299 + bytes[i + 1] * 587 + bytes[i + 2] * 114) / 1000)
            .round();
    if (luma > 32) count++;
  }
  return count;
}
