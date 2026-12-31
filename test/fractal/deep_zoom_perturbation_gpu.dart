import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/mandelbrot_df2_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_shader_adapter.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;

import '../helpers/deep_zoom_oracle.dart';
import '../helpers/fractal_controller_widget_harness.dart';
import 'shader_cache_recovery_gpu.dart' show pumpUntil;

const deepJuliaZoom = 1e20;
const _deepFrameSize = 128;
const _bits = 320;

// These off-axis parameters land the critical orbit on a repelling fixed
// point (Z6, Z3 and Z5, respectively). Keep the decimal strings: binary64
// centre coordinates would miss the structures at these zoom levels.
final _burningShipCenter = shipBoundary(_bits);

/// Ordinary shaders have their own interior colours and palette phases.
/// Compare the escape mask via transparency, including off-centre Y pan.
Future<void> expectStandaloneOverlap(DeepBoundary fixture) async {
  SharedPreferences.setMockInitialValues({});
  final palettes = await PaletteService.create();
  addTearDown(palettes.dispose);
  final standard = ModuleRegistry().byId(fixture.id);
  final state = FractalRenderState(
    view: standard.defaultPreset.view.copyWith(
      pan: Vector2(0.13, -0.21),
      zoom: 0.28,
    ),
    params: {
      ...standard.defaultPreset.params,
      'iterations': 6,
      'bailout': 4.0,
      'colorScheme': 0,
    },
    transparentBackground: true,
  );
  final plain = await _draw(standard, state, _deepFrameSize);
  final delta = await _draw(
    buildEscapeTimePerturbModule(standard),
    state,
    _deepFrameSize,
  );
  var bounded = 0, matched = 0;
  for (var i = 3; i < plain.length; i += 4) {
    if (plain[i] < 255) bounded++;
    if ((plain[i] < 255) == (delta[i] < 255)) matched++;
  }
  final total = plain.length ~/ 4;
  debugPrint('${fixture.id} shallow mask: $matched/$total, bounded=$bounded');
  expect(bounded, inInclusiveRange(32, total - 32));
  expect(matched / total, greaterThanOrEqualTo(0.995));
}

/// Draw a registered recurrence without borrowing its seed for the oracle.
Future<void> expectFamilyFrame(DeepBoundary fixture, double zoom) =>
    _expectDirectFrame(
      fixture.id,
      fixture.center(_bits),
      zoom,
      fixture.formula,
      iterations: fixture.iterations(zoom),
      juliaConstant: fixture.seed,
      phoenixP: fixture.memory,
    );

/// Check the opening controls against independent deep frames, and compare
/// the shallow opening and relief palettes with the standalone renderer.
Future<void> expectMultibrotFrames(String id) async {
  final fixture = multibrotBoundaries[id]!;
  final standard = ModuleRegistry().byId(id);
  final preset = standard.defaultPreset;
  expect(preset.params['power'], fixture.degree);
  expect(preset.params['colorScheme'], 0);
  final module = buildEscapeTimePerturbModule(standard);
  debugPrint(
    '$id power=${fixture.degree} center=(${fixture.x},${fixture.y}) bits=${fixture.center.bits}',
  );
  for (final zoom in familyZooms) {
    final state = FractalRenderState(
      view: preset.view.copyWith(
        deepAnchor: fixture.center,
        pan: Vector2.zero(),
        zoom: zoom,
      ),
      params: preset.params,
      transparentBackground: false,
    );
    final actual = await _draw(module, state, _deepFrameSize);
    _expectOracleMatch(
      actual,
      fixture.render(zoom, (preset.params['iterations'] as num).toInt()),
      _deepFrameSize,
      '$id $zoom',
    );
  }
  await _expectMultibrotOverlap(standard, module, fixture.degree, id);
}

/// A live power edit must change the recurrence, not just the orbit cache key.
Future<void> expectMultibrotPowerEdit() async {
  final standard = ModuleRegistry().byId('multibrot6');
  final module = buildEscapeTimePerturbModule(standard);
  for (final degree in [6, 7]) {
    await _expectMultibrotOverlap(standard, module, degree, 'edit to $degree');
  }
}

Future<void> _expectMultibrotOverlap(
  FractalModule standard,
  EscapeTimePerturbModule module,
  int degree,
  String label,
) async {
  final preset = standard.defaultPreset;
  // Exercise all four normal-map base palettes before switching on relief.
  for (final scheme in [0, 1, 2, 3, 53]) {
    final shallow = FractalRenderState(
      view: preset.view.copyWith(pan: Vector2(0.8, 0.125), zoom: 1),
      params: {
        ...preset.params,
        'power': degree.toDouble(),
        'colorScheme': scheme,
        'iterations': 24,
      },
      transparentBackground: false,
    );
    final actual = await _draw(module, shallow, _deepFrameSize);
    final plain = await _draw(standard, shallow, _deepFrameSize);
    _expectOracleMatch(
      actual,
      plain,
      _deepFrameSize,
      '$label shallow scheme=$scheme',
    );
  }
}

/// Qualify the actual opening seed, orientation and palette, not core Julia.
Future<void> expectJuliaPresetFrames(String id) async {
  final fixture = juliaBoundaries[id]!;
  final standard = ModuleRegistry().byId(id);
  final preset = standard.defaultPreset;
  final scheme = preset.params['colorScheme'] as int;
  expect(scheme, id == 'yinfinite_julia' ? 50 : 0);
  expect(preset.params['juliaCReal'], fixture.real);
  expect(preset.params['juliaCImag'], fixture.imaginary);
  final module = buildEscapeTimePerturbModule(standard);
  // Use a smooth exterior patch so the comparison measures palette and
  // orientation, not chaotic amplification of the shallow shader's float c.
  final shallow = FractalRenderState(
    view: preset.view.copyWith(pan: Vector2(1.75, 0.4), zoom: 1),
    params: preset.params,
    transparentBackground: false,
  );
  _expectOracleMatch(
    await _draw(module, shallow, _deepFrameSize),
    await _draw(standard, shallow, _deepFrameSize),
    _deepFrameSize,
    '$id shallow scheme=$scheme',
  );
  debugPrint(
    '$id c=(${fixture.real},${fixture.imaginary}) center=(${fixture.x},${fixture.y}) period=${fixture.period}',
  );
  for (final zoom in juliaPresetZooms) {
    final state = FractalRenderState(
      view: preset.view.copyWith(
        deepAnchor: fixture.center,
        pan: Vector2.zero(),
        zoom: zoom,
      ),
      params: {...preset.params, 'iterations': fixture.iterations(zoom)},
      transparentBackground: false,
    );
    final actual = await _draw(module, state, _deepFrameSize);
    _expectOracleMatch(
      actual,
      fixture.render(zoom, scheme),
      _deepFrameSize,
      '$id $zoom',
    );
  }
}

Future<void> expectDeepJuliaFrame(double zoom, {bool dendrite = false}) async {
  // Use enough iterations for the two views to escape after growing from
  // subpixel deltas, with a longer budget at the higher zoom. Long chaotic
  // tails at this slow Julia boundary diverge between float32 and binary64.
  final iterations = dendrite ? 500 : juliaBoundaryIterations(zoom);
  final center = dendrite
      ? DeepPoint.parse('0', '0', bits: _bits)
      : juliaBoundary(_bits);
  final (cr, ci) = dendrite ? (0.0, 1.0) : (-0.8, 0.156);
  await _expectDirectFrame(
    'julia',
    center,
    zoom,
    DeepOracleFormula.julia,
    iterations: iterations,
    juliaConstant: (cr, ci),
  );
}

Future<void> expectDeepBurningShipFrame(double zoom) => _expectDirectFrame(
  'burning_ship',
  _burningShipCenter,
  zoom,
  DeepOracleFormula.burningShip,
  iterations: zoom >= 1e30 ? 512 : 256,
);

/// The first iterate crosses the imaginary fold inside the viewport.
Future<void> expectTinyShipFold() => _expectDirectFrame(
  'burning_ship',
  DeepPoint.parse('-2', '-1.25e-61', bits: _bits),
  1e60,
  DeepOracleFormula.burningShip,
  iterations: 256,
);

/// The centre orbit (3, 9) ends while pixels near z=1 still need steps.
Future<void> expectJuliaRebase() => _expectDirectFrame(
  'julia',
  DeepPoint.parse('3', '0', bits: _bits),
  1 / 6,
  DeepOracleFormula.julia,
  iterations: 32,
  juliaConstant: (0, 0),
);

/// The main orbit stops at (9,3); nearby pixels must keep the *previous*
/// value when restarting against the critical pair (0,0).
Future<void> expectPhoenixRebase() => _expectDirectFrame(
  'phoenix',
  DeepPoint.parse('3', '0', bits: _bits),
  1 / 6,
  DeepOracleFormula.phoenix,
  iterations: 32,
  juliaConstant: (0, 0),
  phoenixP: -0.5,
);

Future<void> _expectDirectFrame(
  String id,
  DeepPoint center,
  double zoom,
  DeepOracleFormula formula, {
  required int iterations,
  (double, double)? juliaConstant,
  double phoenixP = 0,
}) async {
  SharedPreferences.setMockInitialValues({});
  final palettes = await PaletteService.create();
  addTearDown(palettes.dispose);
  final standard = ModuleRegistry().byId(id);
  final module = buildEscapeTimePerturbModule(standard);
  final state = FractalRenderState(
    view: standard.defaultPreset.view.copyWith(
      deepAnchor: formula == DeepOracleFormula.burningShip
          ? center.conjugate
          : center,
      pan: Vector2.zero(),
      zoom: zoom,
    ),
    params: {
      ...standard.defaultPreset.params,
      'iterations': iterations,
      if (id == 'burning_ship') 'power': 2.0,
      'colorScheme': 0,
      if (id == 'phoenix') ...{
        'phoenixCReal': juliaConstant!.$1,
        'phoenixCImag': juliaConstant.$2,
        'phoenixP': phoenixP,
      } else if (juliaConstant case (
        final cr,
        final ci,
      ) when kJuliaVariantSpecs[id]?.cReal == null) ...{
        'juliaCReal': cr,
        'juliaCImag': ci,
      },
      'bailout': 4.0,
    },
    transparentBackground: false,
  );
  final actual = await _draw(module, state, _deepFrameSize);
  final juliaC = switch (juliaConstant) {
    (final cr, final ci) => DeepPoint.parse('$cr', '$ci', bits: _bits),
    null => null,
  };
  await _expectDeepFrameMatches(
    actual,
    center: center,
    zoom: zoom,
    iterations: iterations,
    formula: formula,
    juliaC: juliaC,
    phoenixP: phoenixP,
  );
}

/// Compare a 128px rendered frame with the high-precision host oracle.
Future<void> _expectDeepFrameMatches(
  Uint8List actual, {
  required DeepPoint center,
  required double zoom,
  required int iterations,
  required DeepOracleFormula formula,
  DeepPoint? juliaC,
  double phoenixP = 0,
}) async {
  const size = _deepFrameSize;
  final palette = PaletteShaderAdapter.instance.samplerPaletteTexture(0);
  final paletteData = (await palette.toByteData())!;
  final expected = renderDeepOracle(
    center: center,
    zoom: zoom,
    size: size,
    iterations: iterations,
    formula: formula,
    juliaC: juliaC,
    phoenixP: phoenixP,
    palette: DeepOraclePalette.texture(paletteData.buffer.asUint8List()),
  );
  final label = juliaC == null
      ? '${formula.name} at $zoom'
      : '${formula.name} c=${juliaC.toDouble()} p=$phoenixP at $zoom';
  if (formula == DeepOracleFormula.burningShip) {
    // The host oracle walks mathematical Y; the upright parameter plane
    // samples from +Y at the top to -Y at the bottom, like the CPU renderer.
    final row = Uint8List(size * 4);
    for (var y = 0; y < size ~/ 2; y++) {
      final top = y * row.length;
      final bottom = (size - 1 - y) * row.length;
      row.setRange(0, row.length, expected, top);
      expected.setRange(top, top + row.length, expected, bottom);
      expected.setRange(bottom, bottom + row.length, row);
    }
  }
  _expectOracleMatch(actual, expected, size, label);
}

Future<void> expectDeepMandelbrotFrame(double zoom) async {
  const size = 128;
  final iterations = zoom >= 1e30 ? 512 : 300;
  final center = DeepPoint.parse('0', '1', bits: _bits);
  final mandelbrot = ModuleRegistry().byId('mandelbrot');
  final module = buildEscapeTimePerturbModule(mandelbrot);
  final state = FractalRenderState(
    view: mandelbrot.defaultPreset.view.copyWith(
      deepAnchor: center,
      pan: Vector2.zero(),
      zoom: zoom,
    ),
    params: {'iterations': iterations, 'colorScheme': 0, 'bailout': 4.0},
    transparentBackground: false,
  );
  final expected = renderDeepOracle(
    center: center,
    zoom: zoom,
    size: size,
    iterations: iterations,
    formula: DeepOracleFormula.mandelbrot,
    // DF2's smooth palette has a coordinate-dependent phase. At c=i at
    // these depths the per-pixel correction is negligible.
    palette: DeepOraclePalette.scheme0(
      phase: 0.18 * math.sin(7) + 0.12 * math.cos(23),
    ),
  );
  final actual = await _draw(module, state, size);
  _expectOracleMatch(actual, expected, size, 'Mandelbrot c=i at $zoom');
}

Future<Uint8List> _draw(
  FractalModule module,
  FractalRenderState state,
  int size, {
  double time = 0,
}) async {
  final timer = Stopwatch()..start();
  if (module is EscapeTimePerturbModule) await module.exactOrbitReady(state);
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  addTearDown(shader.dispose);
  final resolution = ui.Size.square(size.toDouble());
  module.setUniforms(shader, state, resolution, time);
  final recorder = ui.PictureRecorder();
  ui.Canvas(
    recorder,
  ).drawRect(ui.Offset.zero & resolution, ui.Paint()..shader = shader);
  final picture = recorder.endRecording();
  addTearDown(picture.dispose);
  final image = await picture.toImage(size, size);
  addTearDown(image.dispose);
  final bytes = (await image.toByteData(
    format: ui.ImageByteFormat.rawRgba,
  ))!.buffer.asUint8List();
  debugPrint(
    '${module.id} ${state.view.zoom} ${size}x$size '
    'iterations=${state.params['iterations']} exact+readback=${timer.elapsedMicroseconds}us',
  );
  return bytes;
}

void _expectOracleMatch(
  Uint8List actual,
  Uint8List expected,
  int size,
  String label,
) {
  for (final (source, frame) in [('oracle', expected), ('render', actual)]) {
    final columns = <String>{};
    final column = Uint8List(size * 4);
    for (var x = 0; x < size; x++) {
      for (var y = 0; y < size; y++) {
        column.setRange(y * 4, y * 4 + 4, frame, (y * size + x) * 4);
      }
      columns.add(base64Encode(column));
    }
    debugPrint('$label: ${columns.length} distinct $source columns');
    expect(columns.length, greaterThanOrEqualTo(32), reason: label);
  }
  var matches = 0;
  final colors = <int>{};
  expect(actual, hasLength(expected.length));
  for (var i = 0; i < actual.length; i += 4) {
    colors.add((actual[i] << 16) | (actual[i + 1] << 8) | actual[i + 2]);
    if (Iterable<int>.generate(4).every(
      (channel) => (actual[i + channel] - expected[i + channel]).abs() <= 2,
    )) {
      matches++;
    }
  }
  final fraction = matches / (size * size);
  final receipt =
      '$label: ${colors.length} colours, '
      '$matches/${size * size} (${(fraction * 100).toStringAsFixed(2)}%)';
  debugPrint(receipt);
  expect(
    colors.length,
    greaterThan(8),
    reason: 'the GPU render must not be flat',
  );
  expect(fraction, greaterThanOrEqualTo(0.95), reason: receipt);
}

/// Navigate to a one-pixel offset and compare the decoded viewer PNG with
/// an independent, settled shader draw at the same grid and resolution.
Future<void> expectDeepViewerExport(WidgetTester tester, String id) async {
  expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
  SharedPreferences.setMockInitialValues({});
  final palettes = await tester.runAsync(PaletteService.create);
  addTearDown(palettes!.dispose);
  final harness = FractalControllerWidgetHarness();
  final controller = harness.controller;
  final boundary = GlobalKey();
  final sink = FractalRenderSnapshotSink();
  final fixture = juliaBoundaries[id];
  final multibrot = multibrotBoundaries[id];
  // Buffalo Julia's fixed point needs ~172 steps to resolve 1e60; exercise
  // the endpoint camera first, then export at 1e30 within Android's 160 cap.
  final zoom = id == 'buffalo_julia' ? 1e30 : 1e60;
  final editable =
      fixture == null &&
      kJuliaVariantSpecs[id]?.cReal == null &&
      kJuliaVariantSpecs.containsKey(id);
  final anchor =
      multibrot?.center ??
      fixture?.center ??
      switch (id) {
        'mandelbrot' => DeepPoint.parse('-2', '0', bits: _bits),
        'burning_ship' => DeepPoint.parse('-2', '1.25e-61', bits: _bits),
        'burning_ship_julia' =>
          familyBoundaries
              .singleWhere((f) => f.id == id)
              .center(_bits)
              .conjugate,
        // Bisect the real starting point (previous=0) converging to the
        // positive saddle of z² - 1 + 0.25 zPrev, rather than the slow 3-cycle.
        'phoenix' => DeepPoint.parse(
          '1.55985010269442541685252015684203863225096987246922958117883512967826367382567641349899611065',
          '0',
          bits: _bits,
        ),
        _ when editable => DeepPoint.parse('1.75', '0', bits: _bits),
        _ => familyBoundaries.lastWhere((f) => f.id == id).center(_bits),
      };
  controller.selectModule(harness.registry.byId(id), animate: false);
  controller.deepZoomBackend.value = true;
  if (editable) {
    controller.updateParam('juliaCReal', -1.3125);
    controller.updateParam('juliaCImag', 0.0);
  }
  if (id == 'phoenix') {
    controller.updateParam('phoenixCReal', -1.0);
    controller.updateParam('phoenixCImag', 0.0);
    controller.updateParam('phoenixP', 0.25);
  }
  controller.updateParam('bailout', 4.0);
  if (fixture == null) controller.updateParam('colorScheme', 0);
  controller.updateView(
    controller.view.copyWith(
      deepAnchor: anchor,
      pan: Vector2.zero(),
      zoom: 1e30,
    ),
  );
  controller.updateZoom(1e60);
  expect(controller.view.zoom, 1e60);
  expect(controller.view.deepAnchor, anchor);
  if (zoom != 1e60) controller.updateZoom(zoom);
  final pixel = 1 / (zoom * _deepFrameSize);
  controller.updatePan(Vector2(pixel, 0));
  if (fixture != null || multibrot != null) {
    final uri = DeepLinkService.buildWebUri(
      moduleId: id,
      params: controller.params,
      view: controller.view,
    );
    final link = DeepLinkService.parseBrowserUri(uri)!;
    controller.selectModule(
      harness.registry.byId('mandelbrot'),
      animate: false,
    );
    await controller.loadState(
      moduleId: link.type,
      params: link.toParams(),
      view: link.toViewState(),
      animateModule: false,
    );
    if (multibrot != null) {
      expect(controller.params['power'], multibrot.degree);
    } else {
      expect(controller.params['juliaCReal'], fixture!.real);
      expect(controller.params['juliaCImag'], fixture.imaginary);
    }
    expect(controller.view.effectiveCenter(0), anchor.translate(pixel, 0));
  }
  final stopwatch = Stopwatch()..start();
  try {
    await tester.pumpWidget(
      harness.wrapScaffold(
        Center(
          child: SizedBox.square(
            dimension: _deepFrameSize * 1.0,
            child: FractalRenderer(
              boundaryKey: boundary,
              animationEnabled: false,
              showRendererIndicator: false,
              renderSnapshotSink: sink,
            ),
          ),
        ),
      ),
    );
    await pumpUntil(tester, () => sink.snapshot != null, '$id viewer');
    final snapshot = sink.snapshot!;
    final state = snapshot.state;
    expect(state.view.zoom, zoom);
    expect(state.view.effectiveCenter(0), anchor.translate(pixel, 0));
    expect(snapshot.module, isA<EscapeTimePerturbModule>());
    Uint8List? png;
    Object? error;
    const ExportService()
        .capturePng(boundary, pixelRatio: 1)
        .then<void>(
          (bytes) {
            png = bytes;
          },
          onError: (Object failure) {
            error = failure;
          },
        );
    await pumpUntil(tester, () => png != null || error != null, '$id PNG');
    stopwatch.stop();
    expect(error, isNull);
    expect(
      (snapshot.module as EscapeTimePerturbModule).hasExactOrbit(state),
      isTrue,
    );
    await tester.runAsync(() async {
      final codec = await ui.instantiateImageCodec(png!);
      final image = (await codec.getNextFrame()).image;
      codec.dispose();
      final rgba = (await image.toByteData())!.buffer.asUint8List();
      image.dispose();
      final reference = await _draw(
        snapshot.module,
        state,
        _deepFrameSize,
        time: snapshot.time,
      );
      final label =
          '$id GPU-PERTURB PNG center=${state.view.effectiveCenter(0)} '
          'zoom=$zoom iterations=${state.params['iterations']} '
          'viewer+capture=${stopwatch.elapsedMicroseconds}us';
      _expectOracleMatch(rgba, reference, _deepFrameSize, label);
      expect(rgba, orderedEquals(reference), reason: label);
    });
    expect(tester.takeException(), isNull);
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    harness.dispose();
  }
}

const _oceanLink =
    'https://fractal.trebuchetdynamics.com/?type=julia&zoom=6670.600121549806'
    '&x=0.3877554684951384&y=0.16891082893891937&rotX=0&rotY=0&rotZ=0'
    '&transparent=false&rotationLocked=false&glowEnabled=false&glowSigma=1'
    '&glowIntensity=0.35&fluidModeEnabled=false&fluidStrength=1'
    '&kaleidoscopeEnabled=false&kaleidoscopeSectors=8&kaleidoscopeMirror=true'
    '&kaleidoscopeRotation=0&kaleidoscopeMirrorMode=0&param.bailout=5'
    '&param.colorScheme=1&param.iterations=804&param.juliaCImag=0.01'
    '&param.juliaCReal=0.285';

// Independent double orbit, zero-based escape index and ordinary Julia Ocean.
List<int> _oceanExterior(
  double x,
  double y,
  double cr,
  double ci,
  int escape,
  double time,
) {
  for (var n = 0; n <= escape; n++) {
    (x, y) = (x * x - y * y + cr, 2 * x * y + ci);
    final r2 = x * x + y * y;
    if (r2 <= 25) continue;
    expect(n, escape);
    double log2(double v) => math.log(v) / math.ln2;
    final t = ((n - log2(log2(r2)) + 4) / 64 + time * 0.0001) % 1;
    return [
      for (final phase in [0.5, 0.3, 0.0])
        _oceanByte(0.5 + 0.5 * math.cos(2 * math.pi * (t + phase))),
      255,
    ];
  }
  fail('Expected escape at $escape');
}

int _oceanByte(double linear) =>
    (255 *
            (linear <= 0.0031308
                ? 12.92 * linear
                : 1.055 * math.pow(linear, 1 / 2.4) - 0.055))
        .round();

void _checkOcean(Uint8List rgba, double zoom, double time, String label) {
  // 64² pixel centres on broad bands that escape even at the web budget.
  for (final (x, y, n) in [
    (63, 15, 153),
    (60, 18, 154),
    (58, 19, 155),
    (56, 21, 156),
  ]) {
    final expected = _oceanExterior(
      0.3877554684951384 + (x - 31.5) / (64 * zoom),
      0.16891082893891937 + (y - 31.5) / (64 * zoom),
      0.285,
      0.01,
      zoom > 8000 ? n + 3 : n,
      time,
    );
    final offset = 4 * (64 * y + x);
    final actual = rgba.sublist(offset, offset + 4);
    debugPrint('$label zoom=$zoom t=$time ($x,$y) $actual expected $expected');
    expect(
      actual,
      orderedEquals([...expected.take(3).map((v) => closeTo(v, 2)), 255]),
      reason: '$label at $zoom ($x,$y), time=$time',
    );
  }
}

Future<void> _oceanViewer(
  WidgetTester tester,
  double side,
  double cutoff,
) async {
  expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
  FractalRenderer.clearShaderCacheForMemoryPressure();
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(side * 1.25, side);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final palettes = await tester.runAsync(PaletteService.create);
  addTearDown(palettes!.dispose);
  final harness = FractalControllerWidgetHarness();
  addTearDown(harness.dispose);
  final controller = harness.controller;
  final link = DeepLinkService.parseBrowserUri(Uri.parse(_oceanLink))!;
  await controller.loadState(
    moduleId: link.type,
    params: link.toParams(),
    view: link.toViewState(),
    transparentBackground: link.transparentBackground!,
  );
  expect(controller.module.id, 'julia');
  expect(controller.view.zoom, 6670.600121549806);
  final sink = FractalRenderSnapshotSink();
  final boundary = GlobalKey();
  await tester.pumpWidget(
    harness.wrapScaffold(
      Center(
        child: SizedBox.square(
          dimension: 64,
          child: RepaintBoundary(
            key: boundary,
            child: FractalRenderer(
              animationEnabled: false,
              showRendererIndicator: false,
              renderSnapshotSink: sink,
            ),
          ),
        ),
      ),
    ),
  );
  for (final zoom in [
    controller.view.zoom,
    cutoff - 1,
    cutoff,
    cutoff + 1,
    cutoff,
    cutoff - 1,
  ]) {
    if (controller.view.zoom != zoom) {
      controller.updateView(controller.view.copyWith(zoom: zoom));
      await tester.pump();
      expect(sink.snapshot, isNotNull, reason: 'no loading flash at $zoom');
    }
    await pumpUntil(
      tester,
      () => sink.snapshot?.state.view.zoom == zoom,
      'Julia Ocean at $zoom',
    );
    final frame = sink.snapshot!;
    final module = frame.module;
    final state = frame.state;
    expect(
      module.shaderAsset,
      'shaders/escape_time_family/core/${zoom < cutoff ? 'julia_gpu' : 'escape_time_perturb_gpu'}.frag',
    );
    expect(module is EscapeTimePerturbModule, zoom >= cutoff);
    expect(state.view.pan, Vector2(0.3877554684951384, 0.16891082893891937));
    expect(controller.params['iterations'], 804);
    expect(state.params['iterations'], 160);
    expect(state.params['colorScheme'], 1);
    expect(state.params['bailout'], 5);
    expect(state.params['juliaCReal'], 0.285);
    expect(state.params['juliaCImag'], 0.01);
    expect(state.transparentBackground, isFalse);
    expect(frame.time, 0);
    Future<void> checkPaint() async {
      final exact = module is EscapeTimePerturbModule
          ? module.hasExactOrbit(state)
          : null;
      final label =
          '${module.shaderAsset} iterations=${state.params['iterations']} exact=$exact';
      // Capture the outer layer: the export boundary itself waits for exact.
      final layer =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = layer.toImageSync();
      final bytes = await tester.runAsync(() => image.toByteData());
      image.dispose();
      _checkOcean(bytes!.buffer.asUint8List(), zoom, frame.time, label);
    }

    await checkPaint();
    if (module is EscapeTimePerturbModule && !module.hasExactOrbit(state)) {
      await pumpUntil(
        tester,
        () => module.hasExactOrbit(state),
        'settled Julia at $zoom',
      );
      await checkPaint();
    }
  }
  await tester.pumpWidget(const SizedBox.shrink());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Ship crosses a sub-binary32 fold', expectTinyShipFold);
  test(
    'Buffalo crosses a tiny fold',
    () => expectFamilyFrame(buffaloFold, 1e60),
  );
  test('Phoenix rebases both states', expectPhoenixRebase);
  test('Julia rebases on the critical orbit', expectJuliaRebase);
  for (final (zoom, dendrite) in [
    (deepJuliaZoom, false),
    (1e29, false),
    for (final zoom in scaledZooms) (zoom, false),
    (deepJuliaZoom, true),
  ]) {
    test('Julia oracle at $zoom (c=i: $dendrite)', () async {
      expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
      await expectDeepJuliaFrame(zoom, dendrite: dendrite);
    });
  }

  for (final zoom in [1e15, 1e20, 1e29, ...scaledZooms]) {
    test('Burning Ship oracle at $zoom', () async {
      expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
      await expectDeepBurningShipFrame(zoom);
    });
  }
  for (final fixture in familyBoundaries) {
    for (final zoom in [
      if (fixture.id == 'buffalo' || fixture.id == 'celtic') 1e15,
      ...familyZooms,
    ]) {
      test('${fixture.id} oracle at $zoom', () async {
        expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
        await expectFamilyFrame(fixture, zoom);
      });
    }
  }

  for (final zoom in [1e15, 1e20, 1e29, ...scaledZooms]) {
    test('Mandelbrot oracle at $zoom (c=i)', () async {
      expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
      await expectDeepMandelbrotFrame(zoom);
    });
  }

  testWidgets('off-center pinch survives a cold Julia precision switch', (
    tester,
  ) async {
    expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
    SharedPreferences.setMockInitialValues({});
    final palettes = await tester.runAsync(PaletteService.create);
    addTearDown(palettes!.dispose);
    FractalRenderer.clearShaderCacheForMemoryPressure();
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size.square(256);
    addTearDown(tester.view.reset);
    final harness = FractalControllerWidgetHarness();
    addTearDown(harness.dispose);
    final controller = harness.controller;
    final module = harness.registry.byId('julia');
    controller.selectModule(module, animate: false);
    controller.updateZoom(30000);
    final sink = FractalRenderSnapshotSink();
    await tester.pumpWidget(
      harness.wrapScaffold(
        FractalRenderer(
          animationEnabled: false,
          showRendererIndicator: false,
          renderSnapshotSink: sink,
        ),
      ),
    );
    await pumpUntil(
      tester,
      () => sink.snapshot?.module == module,
      'float Julia',
    );
    const focal = Offset(158, 108);
    final world = controller.view.pan + Vector2(30, -20) / (256 * 30000);
    final left = await tester.startGesture(focal - const Offset(40, 0));
    final right = await tester.startGesture(focal + const Offset(40, 0));
    // Cross 2^23 / 256 = 32768 before the other finger catches up.
    await left.moveBy(const Offset(-40, 0));
    await tester.pump();
    await pumpUntil(
      tester,
      () => sink.snapshot?.module is EscapeTimePerturbModule,
      'perturbation Julia',
    );
    await right.moveBy(const Offset(40, 0));
    await tester.pump();
    final view = controller.view;
    final pixel = (world - view.pan) * (256 * view.zoom);
    expect(pixel.x, closeTo(30, 0.01));
    expect(pixel.y, closeTo(-20, 0.01));
    expect(view.zoom, 60000);
    await right.up();
    await left.up();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  Future<void> checkViewerBoundary(
    WidgetTester tester,
    String id,
    double zoom,
  ) async {
    final ship = id == 'burning_ship';
    expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
    SharedPreferences.setMockInitialValues({});
    final palettes = await tester.runAsync(PaletteService.create);
    addTearDown(palettes!.dispose);
    final harness = FractalControllerWidgetHarness();
    final controller = harness.controller;
    final module = harness.registry.byId(id);
    final preset = module.defaultPreset;
    final (x, y) = _burningShipCenter.toDouble();
    final pan = ship ? Vector2(x, -y) : Vector2(-1, 1);
    controller.selectModule(module, animate: false);
    await controller.applyPreset(
      preset.copyWith(
        params: {
          ...preset.params,
          if (ship) 'power': 2.0,
          if (!ship) ...{'juliaCReal': 0.0, 'juliaCImag': 1.0},
          'bailout': 4.0,
          'colorScheme': 0.0,
          'colorCount': 64,
          'iterations': 256,
        },
        view: preset.view.copyWith(pan: pan, zoom: zoom),
      ),
    );
    final sink = FractalRenderSnapshotSink();
    try {
      await tester.pumpWidget(
        harness.wrapScaffold(
          Center(
            child: SizedBox.square(
              dimension: _deepFrameSize * 1.0,
              child: FractalRenderer(
                animationEnabled: false,
                showRendererIndicator: false,
                renderSnapshotSink: sink,
              ),
            ),
          ),
        ),
      );
      await pumpUntil(tester, () {
        final snapshot = sink.snapshot;
        final effective = snapshot?.module;
        return effective is EscapeTimePerturbModule &&
            effective.hasExactOrbit(snapshot!.state);
      }, 'the exact $id perturbation frame at $zoom');
      final snapshot = sink.snapshot!;
      final state = snapshot.state;
      expect(state.view.zoom, zoom);
      expect(state.view.pan, pan);
      // Replay the effective viewer state through the same direct shader
      // readback as the Mandelbrot switch test.
      await tester.runAsync(() async {
        const readbackTimeout = Duration(seconds: 30);
        final actual = await _draw(
          snapshot.module,
          state,
          _deepFrameSize,
          time: snapshot.time,
        ).timeout(readbackTimeout);
        await _expectDeepFrameMatches(
          actual,
          center: ship
              ? DeepPoint.fromDouble(x, y, _bits)
              : state.view.effectiveCenter(_bits),
          zoom: zoom,
          iterations: (state.params['iterations'] as num).toInt(),
          formula: ship
              ? DeepOracleFormula.burningShip
              : DeepOracleFormula.julia,
          juliaC: ship ? null : DeepPoint.fromDouble(0, 1, _bits),
        ).timeout(readbackTimeout);
      });
      expect(tester.takeException(), isNull);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      harness.dispose();
    }
  }

  testWidgets(
    'Burning Ship preset renders at the viewer zoom cap',
    (tester) => checkViewerBoundary(tester, 'burning_ship', 1e12),
  );

  for (final id in ['julia', 'burning_ship']) {
    for (final zoom in [4.99e6, 5e6]) {
      testWidgets(
        '$id viewer preserves boundary detail at $zoom',
        (tester) => checkViewerBoundary(tester, id, zoom),
      );
    }
  }

  for (final (side, cutoff) in [(1280.0, 6553.6), (1024.0, 8192.0)]) {
    testWidgets(
      'Julia Ocean viewer crosses $cutoff both ways',
      (tester) => _oceanViewer(tester, side, cutoff),
    );
  }

  test(
    'Julia Ocean forced shaders agree at fixed phases and keep deep iterations',
    () async {
      SharedPreferences.setMockInitialValues({});
      final palettes = await PaletteService.create();
      addTearDown(palettes.dispose);
      final link = DeepLinkService.parseBrowserUri(Uri.parse(_oceanLink))!;
      final ordinary = ModuleRegistry().byId(link.type);
      final deep = buildEscapeTimePerturbModule(ordinary);
      final params = link.toParams();
      for (final zoom in [6553.6, 8192.0]) {
        final state = FractalRenderState(
          view: link.toViewState().copyWith(zoom: zoom),
          params: params,
          transparentBackground: false,
        );
        for (final time in [0.0, 750.0]) {
          for (final module in [ordinary, deep]) {
            final pixels = await _draw(module, state, 64, time: time);
            _checkOcean(pixels, zoom, time, module.shaderAsset);
          }
        }
      }
      // Nonzero bounded z avoids atan(0,0); the slow exterior only escapes
      // beyond the ordinary shader's 320 iterations.
      FractalRenderState control(double x, double cr, int iterations) =>
          FractalRenderState(
            view: link.toViewState().copyWith(pan: Vector2(x, 0)),
            params: {
              ...params,
              'juliaCReal': cr,
              'juliaCImag': 0.0,
              'iterations': iterations,
            },
            transparentBackground: false,
          );
      final bounded = control(0.98, 0, 6);
      final trap = await _draw(ordinary, bounded, 1);
      expect(trap.take(3).any((v) => v > 0), isTrue);
      expect(
        await _draw(deep, bounded, 1),
        orderedEquals(trap.map((v) => closeTo(v, 2))),
      );
      final late = _oceanExterior(0.1, 0, 0.25005, 0, 442, 0);
      expect(
        await _draw(deep, control(0.1, 0.25005, 804), 1),
        orderedEquals(late.map((v) => closeTo(v, 2))),
      );
    },
  );

  testWidgets('Mandelbrot viewer keeps color at the 1e10 shader switch', (
    tester,
  ) async {
    expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
    final harness = FractalControllerWidgetHarness();
    final controller = harness.controller;
    final sink = FractalRenderSnapshotSink();
    const size = 32;
    const perturbationAsset =
        'shaders/escape_time_family/core/escape_time_perturb_gpu.frag';
    final module = harness.registry.byId('mandelbrot');
    controller.selectModule(module, animate: false);
    controller.updateParam('iterations', 160);
    controller.updateParam('bailout', 4.0);

    Future<List<int>> centerPixel(double zoom, String asset) async {
      controller.updateView(controller.view.copyWith(zoom: zoom));
      await pumpUntil(
        tester,
        () =>
            sink.snapshot?.module.shaderAsset == asset &&
            sink.snapshot?.state.view.zoom == zoom,
        '$asset at $zoom',
      );
      final frame = sink.snapshot!;
      final effective = frame.module;
      if (effective is EscapeTimePerturbModule) {
        // The canvas started the reference in the widget test zone; keep
        // pumping it instead of waiting for it from a paused fake clock.
        await pumpUntil(
          tester,
          () => effective.hasExactOrbit(frame.state),
          'an exact orbit at $zoom',
        );
      }
      final rgba = await tester.runAsync(
        () => _draw(frame.module, frame.state, size, time: frame.time),
      );
      const i = (size * (size ~/ 2) + size ~/ 2) * 4;
      return rgba!.sublist(i, i + 4);
    }

    try {
      await tester.pumpWidget(
        harness.wrapScaffold(
          Center(
            child: SizedBox.square(
              dimension: size.toDouble(),
              child: FractalRenderer(
                animationEnabled: false,
                showRendererIndicator: false,
                renderSnapshotSink: sink,
              ),
            ),
          ),
        ),
      );
      List<int>? exterior;
      for (final (x, y, scheme) in [
        (0.3, 0.7, 0),
        (0.3, 0.7, 50),
        (0.0, 0.0, 0),
        // Escapes at ~630 iterations: a budget jump would make the entire
        // viewport switch from the interior colour to an exterior colour.
        (-0.75, 0.005, 0),
      ]) {
        controller.updateParam('colorScheme', scheme);
        controller.updateView(controller.view.copyWith(pan: Vector2(x, y)));
        final df2 = await centerPixel(
          9.9e9,
          'shaders/legacy/precision/mandelbrot_df2.frag',
        );
        final perturbation = await centerPixel(1e10, perturbationAsset);
        expect(df2.last, 255);
        expect(df2.take(3).any((value) => value > 0), isTrue);
        if (scheme == 50) expect(df2, isNot(exterior));
        if (scheme == 0 && x == 0.3) exterior = df2;
        debugPrint(
          'Mandelbrot switch c=$x+$y i scheme $scheme: '
          '$df2 → $perturbation',
        );
        expect(perturbation, orderedEquals(df2.map((c) => closeTo(c, 1))));
        if (x == -0.75) {
          final deeper = await centerPixel(2e10, perturbationAsset);
          expect(
            deeper,
            isNot(orderedEquals(perturbation.map((c) => closeTo(c, 1)))),
            reason: 'late escape is visible as the iteration budget grows',
          );
        }
      }
      expect(tester.takeException(), isNull);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      harness.dispose();
    }
  }, variant: TargetPlatformVariant({TargetPlatform.linux}));

  test('Mandelbrot shader switch retains the anchored centre', () async {
    expect(const bool.fromEnvironment('FORCE_GPU_RENDER'), isTrue);
    final standard = ModuleRegistry().byId('mandelbrot');
    final anchor = DeepPoint.parse('0.25', '0.5', bits: 128);
    final view = standard.defaultPreset.view.copyWith(
      deepAnchor: anchor,
      pan: Vector2(0.05, 0.2),
    );
    const size = 32;
    const center = (size * (size ~/ 2) + size ~/ 2) * 4;
    Future<List<int>> pixel(FractalModule module, double zoom) async {
      final rgba = await _draw(
        module,
        FractalRenderState(
          view: view.copyWith(zoom: zoom),
          params: const {'colorScheme': 50, 'iterations': 160, 'bailout': 4.0},
          transparentBackground: false,
        ),
        size,
      );
      return rgba.sublist(center, center + 4);
    }

    final df2 = await pixel(buildMandelbrotDf2Module(standard), 9.9e9);
    final perturbation = await pixel(
      buildEscapeTimePerturbModule(standard),
      1e10,
    );
    debugPrint('Mandelbrot anchored relief switch: $df2 → $perturbation');
    expect(perturbation, orderedEquals(df2.map((c) => closeTo(c, 1))));
  });

  testWidgets('viewer PNG export waits for the perturbation frame', (
    tester,
  ) async {
    final harness = FractalControllerWidgetHarness();
    final controller = harness.controller;
    final sink = FractalRenderSnapshotSink();
    final boundaryKey = GlobalKey();
    controller.selectModule(harness.registry.byId('julia'), animate: false);
    controller.updateParam('juliaCReal', 0.0);
    controller.updateParam('juliaCImag', 1.0);
    controller.updateView(
      controller.view.copyWith(pan: Vector2(0, 1), zoom: 1e11),
    );
    Future<Uint8List>? capture;
    Uint8List? png;
    Object? error;
    try {
      await tester.pumpWidget(
        harness.wrapScaffold(
          Center(
            child: SizedBox.square(
              dimension: 64,
              child: FractalRenderer(
                animationEnabled: false,
                showRendererIndicator: false,
                boundaryKey: boundaryKey,
                renderSnapshotSink: sink,
                onShaderFrame: () {
                  if (capture != null) return;
                  capture = const ExportService().capturePng(
                    boundaryKey,
                    pixelRatio: 1,
                  );
                  capture!.then<void>(
                    (bytes) {
                      png = bytes;
                    },
                    onError: (Object failure) {
                      error = failure;
                    },
                  );
                },
              ),
            ),
          ),
        ),
      );
      await pumpUntil(
        tester,
        () => png != null || error != null,
        'a completed PNG export',
      );
      expect(error, isNull);
      final snapshot = sink.snapshot!;
      final module = snapshot.module;
      expect(module, isA<EscapeTimePerturbModule>());
      expect(
        (module as EscapeTimePerturbModule).hasExactOrbit(snapshot.state),
        isTrue,
      );
      expect(png!.take(8), [137, 80, 78, 71, 13, 10, 26, 10]);
      expect(tester.takeException(), isNull);
    } finally {
      await tester.pumpWidget(const SizedBox.shrink());
      harness.dispose();
    }
  });
}
