import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/history/history_entry.dart';
import 'package:flutter_fractals/core/models/number_wall_model.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/fractals/langton_ant_frame.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/platform/runtime_mode_service.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:flutter_fractals/core/services/storage/history_store.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/history/history_provider.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_fractals/features/renderer/policy/render_plan.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/dla_3d_view.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/viewer/chrome/fractal_controls_hud.dart';
import 'package:flutter_fractals/features/viewer/fractal_viewer_screen.dart';
import 'package:flutter_fractals/features/viewer/langton_ant_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../research/worlds-largest-fractal-catalog/tool/generate_live_registry_ledger.dart'
    show isDiagnosticModule, isNonFractalModule;
import '../helpers/viewer_test_app.dart';
import 'edit_pixels.dart';

const _path = 'test/catalog/quick_edit_visibility_baseline.json';
const _update = 'UPDATE_QUICK_EDIT_VISIBILITY_BASELINE';
const _modes = ['independent', 'chained'];
const _seeds = [0, 1, 2, 3, 4];

Map<String, Object> _flags(List<EditPixels> draws) {
  final small = [
    for (final i in _seeds)
      if (draws[i].changed < .01) i,
  ];
  final blank = [
    for (final i in _seeds)
      if (draws[i].dominant > .97) i,
  ];
  final mean = draws.fold(0.0, (sum, d) => sum + d.changed) / draws.length;
  return {
    if (small.isNotEmpty) 'small': small,
    if (blank.isNotEmpty) 'blank': blank,
    if (mean < .05) 'lowMean': true,
  };
}

List<String> _differences(Map expected, Map actual) => [
  for (final key in {...expected.keys, ...actual.keys})
    if (jsonEncode(expected[key]) != jsonEncode(actual[key]))
      '$key: ${expected[key] ?? 'absent'} → ${actual[key] ?? 'absent'}',
];

// Match FractalCatalogScreen._openViewer, including retired degree aliases.
Future<void> _open(
  FractalController c,
  FractalModule requested,
  bool classic,
) async {
  const viewport = ui.Size.square(48);
  c.selectModule(requested, animate: false);
  final preset = requested.defaultPreset;
  await c.applyPreset(
    requested.dimension == FractalDimension.threeD
        ? preset.copyWith(view: c.viewForReset(viewport: viewport))
        : preset,
  );
  final bounds = FractalController.wholeShapeBoundsFor(requested.id);
  if (bounds != null) c.updateView(fitPlaneBounds(bounds, viewport));
  if (classic) {
    await c.applyPreset(
      requested.builtInPresets.singleWhere((p) => p.name == 'Classic'),
    );
    expect(c.view.trajectory, isNull, reason: requested.id);
  }
}

Future<ui.Image> _ant(FractalRenderState state, int side) async {
  final params = state.params;
  final frame = await LangtonAntFrame.prepare(
    params['rule'] as String,
    params['steps'] as int,
  );
  final painter = await LangtonAntPainter.prepare(
    frame,
    state.view,
    params['colorScheme'] as int,
  );
  return _paint(painter, side);
}

Future<ui.Image> _paint(CustomPainter painter, int side) async {
  final recorder = ui.PictureRecorder();
  painter.paint(ui.Canvas(recorder), ui.Size.square(side.toDouble()));
  final picture = recorder.endRecording();
  try {
    return await picture.toImage(side, side);
  } finally {
    picture.dispose();
  }
}

Future<Uint8List> _rgba(ui.Image image) async {
  try {
    return Uint8List.sublistView(
      (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!,
    );
  } finally {
    image.dispose();
  }
}

final _resolver = RendererPlanModuleResolver();

typedef _Frame = ({String renderer, Uint8List pixels});

Future<_Frame> _capture(FractalController c, int side) async {
  var module = c.module;
  final params = {...c.params};
  final view = c.view;
  final state = FractalRenderState(
    params: params,
    view: view,
    transparentBackground: c.transparentBackground,
  );
  if (module.id == 'langton_ant') {
    return (
      renderer: 'LangtonAntPainter',
      pixels: await _rgba(await _ant(state, side)),
    );
  }
  final lattice = latticeRasterFor(module, state);
  if (lattice != null) {
    return (
      renderer: lattice.runtimeType.toString(),
      pixels: lattice.rgba(side, side),
    );
  }
  if (view.trajectory != null) {
    final painter = AttractorTrajectoryPainter.frozen(
      FractalRenderSnapshot.trajectory(c, state),
    );
    return (
      renderer: 'AttractorTrajectoryPainter',
      pixels: await _rgba(await painter.image(side, side)),
    );
  }
  if (module.id == 'dla_3d') {
    return (
      renderer: 'DlaFrame',
      pixels: await _rgba(await DlaFrame(state).image(side, side)),
    );
  }
  const policy = PrecisionLadderPolicy();
  final precision = policy.decide(
    moduleId: module.id,
    dimension: module.dimension,
    zoom: view.zoom,
    anchored: view.deepAnchor != null,
    shortSidePixels: side.toDouble(),
    power: (params['power'] as num?)?.toDouble() ?? 2,
    variation: params['variation'],
  );
  if (precision.usesCpuRenderer || module.shaderAsset.isEmpty) {
    throw StateError(
      'No frozen ${precision.renderPath.name} capture for ${module.id}',
    );
  }
  module = _resolver.resolve(plan: RendererPlan.gpu(precision), module: module);
  final base = (params['iterations'] as num?)?.toInt() ?? 160;
  params['iterations'] = module.id == 'fibonacci_complex_julia'
      ? base.clamp(1, 45)
      : policy.scaledGpuIterations(
          baseIterations: base,
          zoom: view.zoom,
          renderPath: precision.renderPath,
        );
  if (module is EscapeTimePerturbModule) {
    await module.exactOrbitReady(state);
    if (!module.hasExactOrbit(state)) throw StateError('Missing exact orbit');
  }
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  try {
    // These shaders declare selectors beyond the generic escape-time layout.
    // Explicitly initialize FragmentShader's documented zero defaults before
    // setUniforms: fresh Skia allocations otherwise gave different captures
    // of the same state. The production setter always has the last word.
    if (module.id == 'domain_coloring' || module.id == 'phase_portrait') {
      shader.getUniformFloat('uFunction').set(0);
      if (module.id == 'domain_coloring')
        shader.getUniformFloat('uContours').set(0);
    }
    final painter = FractalCanvas(
      shader: shader,
      module: module,
      state: state,
      time: 0,
      glowEnabled: c.glowEnabled,
      glowSigma: c.glowSigma,
      glowIntensity: c.glowIntensity,
      kaleidoscopeEnabled: c.kaleidoscopeEnabled,
      kaleidoscopeSectors: c.kaleidoscopeSectors,
      kaleidoscopeMirror: c.kaleidoscopeMirror,
      kaleidoscopeRotation: c.kaleidoscopeRotation,
      kaleidoscopeMirrorMode: c.kaleidoscopeMirrorMode,
    );
    return (
      renderer: module.shaderAsset,
      pixels: await _rgba(await _paint(painter, side)),
    );
  } finally {
    shader.dispose();
  }
}

Object _camera(FractalController c) => (
  c.view.pan,
  c.view.zoom,
  c.view.rotation,
  c.view.deepAnchor,
  c.view.trajectory,
);

Future<void> _press(FractalController c, int seed) async {
  final wall = c.module.id == 'number_wall';
  final done = Completer<void>();
  void committed() {
    if (!c.numberWallPending && !done.isCompleted) done.complete();
  }

  if (wall) c.addListener(committed);
  try {
    c.randomizeEditParams(animate: false, random: Random(seed));
    if (wall) {
      await done.future.timeout(const Duration(seconds: 10));
      expect(c.numberWallStatus, NumberWallPrimeStatus.verifiedPrime);
      expect(c.params['randomSeed'], Random(seed).nextInt(0x7fffffff));
    }
  } finally {
    if (wall) c.removeListener(committed);
  }
}

// Keep the previous reference for this opening only. Always paint after a
// press, even if no key changed. An identical input from the other sequence
// can supply the repeat check, never the new draw.
class _Captures {
  final _frames = <(int, Object, String), _Frame>{};

  Future<_Frame> get(
    FractalController c,
    int side, {
    bool before = false,
  }) async {
    final key = (side, _camera(c), jsonEncode(c.params));
    final reference = _frames[key];
    if (before && reference != null) return reference;
    final frame = await _capture(c, side);
    final repeat = reference ?? await _capture(c, side);
    if (frame.renderer != repeat.renderer ||
        !listEquals(frame.pixels, repeat.pixels)) {
      throw StateError('Non-repeatable ${frame.renderer} at $side');
    }
    return _frames[key] = frame;
  }
}

Future<Map<String, Object>> _series(
  FractalController c,
  FractalModule module,
  bool classic,
  String mode,
  int side,
  _Captures captures,
  List<Map<String, Object>> rows,
) async {
  final wall = module.id == 'number_wall';
  final metrics = <EditPixels>[];
  final noKeys = <int>[];
  final sameGrid = <int>[];
  for (final seed in _seeds) {
    if (mode == 'independent' || seed == 0) await _open(c, module, classic);
    final camera = _camera(c);
    final revision = c.viewJumpRevision;
    final before = c.params;
    final grid = c.numberWallGrid;
    final row = <String, Object>{
      'id': module.id,
      'resolved': c.module.id,
      'opening': classic ? 'Classic' : 'default',
      'mode': mode,
      'seed': seed,
      if (!wall) 'side': side,
    };
    rows.add(row);
    final base = wall ? null : await captures.get(c, side, before: true);
    await _press(c, seed);
    final after = c.params;
    final keys = [
      for (final key in {...before.keys, ...after.keys})
        if (before[key] != after[key]) key,
    ]..sort();
    row['changedKeys'] = keys;
    if (c.view.trajectory != null) {
      expect(keys, ['traceBands'], reason: '$row');
      row['traceBands'] = after['traceBands']!;
    }
    expect(_camera(c), camera, reason: '$row');
    expect(c.module.id, row['resolved'], reason: '$row');
    if (wall) {
      final next = c.numberWallGrid!;
      expect(
        (next.prime, next.rowCount, next.columnStart, next.columnCount),
        (grid!.prime, grid.rowCount, grid.columnStart, grid.columnCount),
      );
      var changed = 0;
      for (var y = 0; y < next.rowCount; y++) {
        for (var x = 0; x < next.columnCount; x++) {
          if (grid.values[y][x] != next.values[y][x]) changed++;
        }
      }
      row.addAll({'renderer': 'NumberWallGrid', 'changedCells': changed});
      if (changed == 0) sameGrid.add(seed);
      continue;
    }
    expect(c.viewJumpRevision, revision, reason: '$row');
    expect(after['colorScheme'], before['colorScheme'], reason: '$row');
    if (keys.isEmpty) noKeys.add(seed);
    final draw = await captures.get(c, side);
    final pixels = editPixels(base!.pixels, draw.pixels);
    metrics.add(pixels);
    row.addAll({
      'beforeRenderer': base.renderer,
      'renderer': draw.renderer,
      'outcome': keys.isEmpty
          ? 'no eligible non-palette parameter'
          : pixels.changed == 0
          ? 'parameter only'
          : 'pixels changed',
      'rgbChange': pixels.changed,
      'dominantBin': pixels.dominant,
    });
  }
  return {
    if (sameGrid.isNotEmpty) 'sameGrid': sameGrid,
    if (noKeys.isNotEmpty) 'no eligible non-palette parameter': noKeys,
    if (!wall) ..._flags(metrics),
  };
}

String _summary(Map<String, Object> flags) => flags.entries
    .map(
      (entry) => entry.value is List
          ? '${entry.key}:${(entry.value as List).join(',')}'
          : entry.key,
    )
    .join(' ');

Future<void> _audit() async {
  final timer = Stopwatch()..start();
  final registry = ModuleRegistry();
  final modules = registry.modules.toList()
    ..sort((a, b) => a.id.compareTo(b.id));
  expect(modules.map((m) => m.id).toSet(), hasLength(modules.length));
  final excluded = <String, String>{};
  final aliases = <String, String>{};
  final failures = {for (final mode in _modes) mode: <String, String>{}};
  final errors = <String, String>{};
  final rows = <Map<String, Object>>[];
  var openings = 0;
  for (final module in modules) {
    final id = module.id;
    if (isDiagnosticModule(id, module.shaderAsset)) {
      excluded[id] = 'diagnostic';
      continue;
    }
    if (isNonFractalModule(id)) {
      excluded[id] = 'non-fractal';
      continue;
    }
    for (final classic in [
      false,
      if (module.defaultPreset.view.trajectory?.hasClassicMap == true) true,
    ]) {
      final key = classic ? '$id/Classic' : id;
      openings++;
      final firstRow = rows.length;
      final captures = _Captures();
      final c = FractalController(registry);
      try {
        for (final mode in _modes) {
          try {
            final flags = await _series(
              c,
              module,
              classic,
              mode,
              48,
              captures,
              rows,
            );
            if (c.module.id != id) aliases[id] = c.module.id;
            final orbit = c.view.trajectory != null;
            if (flags.isEmpty && !orbit) continue;
            var result = _summary(flags);
            if (id != 'number_wall') {
              final confirmation = await _series(
                c,
                module,
                classic,
                mode,
                192,
                captures,
                rows,
              );
              if (orbit) {
                // The coarse pass can hide a sparse or low-contrast prefix.
                expect(confirmation, isEmpty, reason: '$key/$mode at 192px');
                if (flags.isEmpty) continue;
              }
              result +=
                  ' | 192: ${confirmation.isEmpty ? 'clear' : _summary(confirmation)}';
            }
            failures[mode]![key] = result;
          } catch (error, stack) {
            errors['$key/$mode'] = '$error';
            print('UNMEASURED $key/$mode: $error\n$stack');
          }
        }
      } finally {
        c.dispose();
      }
      // Retain the per-press evidence with the PR's test log as well as the
      // local file. One JSON array per opening keeps the console searchable.
      if (Platform.environment.containsKey('GITHUB_ACTIONS')) {
        print('Quick Edit $key: ${jsonEncode(rows.sublist(firstRow))}');
      }
      if (openings % 100 == 0) {
        print('Quick Edit: $openings openings in ${timer.elapsed}');
      }
    }
  }
  final totals = {
    'registry': modules.length,
    'excluded': excluded.length,
    'eligible': modules.length - excluded.length,
    'openings': openings,
    'presses': rows.where((r) => r['side'] != 192).length,
    'confirmations': rows.where((r) => r['side'] == 192).length,
    for (final mode in _modes) '${mode}Failures': failures[mode]!.length,
    'errors': errors.length,
  };
  final actual = {
    'totals': totals,
    'excluded': excluded,
    'aliases': aliases,
    ...failures,
  };
  final report = File('build/quick_edit_visibility.json');
  report.writeAsStringSync(
    jsonEncode({...actual, 'errors': errors, 'draws': rows}),
  );
  print('Quick Edit in ${timer.elapsed}: $totals. Evidence: ${report.path}');
  for (final mode in _modes) {
    print('$mode failures: ${failures[mode]!.keys.join(', ')}');
  }
  expect(
    errors,
    isEmpty,
    reason:
        'Restore the named renderer and rerun the audit; never baseline missing frames.',
  );
  for (final mode in _modes) {
    final presses = rows.where((r) => r['side'] != 192 && r['mode'] == mode);
    expect(presses.length, openings * _seeds.length, reason: mode);
  }
  final file = File(_path);
  final encoded = '${const JsonEncoder.withIndent('  ').convert(actual)}\n';
  if (Platform.environment[_update] == '1') {
    file.writeAsStringSync(encoded);
    return;
  }
  const repair =
      'Inspect build/quick_edit_visibility.json. After review run $_update=1 flutter test --no-pub test/catalog/quick_edit_visibility_test.dart and review $_path.';
  if (!file.existsSync()) fail('Missing $_path. $repair');
  final baseline = jsonDecode(file.readAsStringSync()) as Map;
  final differences = [
    for (final section in actual.keys)
      for (final diff in _differences(
        baseline[section] as Map,
        actual[section]!,
      ))
        '$section $diff',
  ];
  if (differences.isNotEmpty) fail('${differences.join('\n')}\n$repair');
  expect(
    file.readAsStringSync(),
    encoded,
    reason: 'Keep sorted, unique IDs. $repair',
  );
}

// Only fix the random source. The viewer and history still own animation,
// interruption and Undo, unlike the instantaneous catalog sweep.
class _SeededController extends FractalController {
  _SeededController(super.registry);
  @override
  void randomizeEditParams({bool animate = true, Random? random}) =>
      super.randomizeEditParams(animate: animate, random: Random(0));
}

Future<void> _viewer(WidgetTester tester, String id) async {
  SharedPreferences.setMockInitialValues({});
  final c = _SeededController(ModuleRegistry());
  addTearDown(c.dispose);
  await _open(c, c.registry.byId(id), false);
  final history = HistoryProvider(store: await HistoryStore.create());
  addTearDown(history.dispose);
  final presets = await PresetStore.create();
  await tester.pumpWidget(
    await viewerTestApp(
      controller: c,
      extraProviders: [
        Provider.value(value: presets),
        ChangeNotifierProvider.value(value: history),
      ],
      home: const FractalViewerScreen(restoreViewerSession: false),
    ),
  );
  final orbit = c.view.trajectory != null;
  final live = orbit || RuntimeModeService.forceGpuRender;
  final renderer = find.byType(FractalRenderer);
  final ready = find.byWidgetPredicate(
    (w) =>
        w is CustomPaint &&
        (orbit
            ? w.painter is AttractorTrajectoryPainter
            : w.painter is FractalCanvas),
  );
  if (live) {
    for (var i = 0; i < 100 && ready.evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>(() {}));
      await tester.pump(const Duration(milliseconds: 32));
    }
    expect(ready, findsOneWidget);
  }
  await tester.pump(const Duration(milliseconds: 600));
  final camera = _camera(c);
  final start = c.params;
  void check() {
    expect(_camera(c), camera);
    expect(c.params['colorScheme'], start['colorScheme']);
  }

  c.addListener(check);
  Future<Uint8List> canvas(String phase) async {
    check();
    // Normal widget tests replace shaders with a black box. Replay the
    // actual Julia shader instead; FORCE_GPU_RENDER reads the live boundary.
    if (!live) return (await tester.runAsync(() => _capture(c, 192)))!.pixels;
    expect(ready, findsOneWidget);
    final key = tester.widget<FractalRenderer>(renderer).boundaryKey!;
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    return (await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: .5);
      if (RuntimeModeService.forceGpuRender) {
        final png = (await image.toByteData(format: ui.ImageByteFormat.png))!;
        File(
          'build/quick_edit_${id}_$phase.png',
        ).writeAsBytesSync(Uint8List.sublistView(png));
      }
      return _rgba(image);
    }))!;
  }

  final edit = find.byKey(const ValueKey('viewerControlsButton'));
  final undo = find.byKey(const ValueKey('viewerPreviousFractalButton'));
  AttractorTrajectoryPainter livePainter() =>
      tester.widget<CustomPaint>(ready).painter! as AttractorTrajectoryPainter;
  final cached = orbit ? livePainter().trajectory : null;
  final opening = await canvas('opening');
  expect(listEquals(opening, await canvas('repeat')), isTrue);
  expect(editPixels(opening, opening).dominant, lessThan(.97));
  final frozenOpening = orbit
      ? await tester.runAsync(() => _capture(c, 192))
      : null;
  for (final interrupt in [false, true]) {
    await tester.tap(edit);
    await tester.pump(const Duration(milliseconds: 160));
    expect(c.isAnimatingParams, isTrue);
    if (!interrupt) {
      await tester.pump(const Duration(milliseconds: 600));
      expect(c.isAnimatingParams, isFalse);
    }
    expect(c.params, isNot(start));
    final phase = interrupt ? 'interrupted' : 'settled';
    final draw = await canvas(phase);
    final pixels = editPixels(opening, draw);
    print('$id $phase canvas: $pixels');
    expect(pixels.changed, greaterThanOrEqualTo(.01));
    if (orbit) {
      // Compare against the frozen painter, not the Classic shader or chrome.
      final painter = livePainter();
      expect(painter.trajectory, same(cached));
      final frozen = (await tester.runAsync(() => _capture(c, 192)))!;
      final livePixels = await tester.runAsync(
        () async => _rgba(await painter.image(192, 192)),
      );
      expect(livePixels, frozen.pixels);
      expect(
        editPixels(frozenOpening!.pixels, frozen.pixels).changed,
        greaterThanOrEqualTo(.01),
      );
    }
    await tester.tap(undo);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1200));
    expect(c.isAnimatingParams, isFalse);
    expect(c.params, start);
    expect(listEquals(await canvas('undo_$phase'), opening), isTrue);
  }
  await tester.longPress(edit);
  await tester.pumpAndSettle();
  expect(find.byType(FractalControlsHud), findsOneWidget);
  expect(c.params, start);
  expect(listEquals(await canvas('hold'), opening), isTrue);
  c.removeListener(check);
  if (orbit) {
    final label = find.text('Trace length');
    expect(label, findsOneWidget);
    if (c.view.trajectory!.hasClassicMap) {
      await c.applyPreset(c.module.builtInPresets.single);
      await tester.pumpAndSettle();
      expect(label, findsNothing);
      c.resetView();
      await tester.pumpAndSettle();
      expect(label, findsOneWidget);
    }
  }
  await tester.pumpWidget(const SizedBox.shrink());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('fixture: RGB cutoff, bin and change flags are independent', () {
    final base = Uint8List(400);
    final draw = Uint8List(400)
      ..[0] = 24
      ..[5] = 7
      ..[11] = 255;
    final missed = editPixels(base, draw);
    expect(missed.changed, 0);
    expect(missed.dominant, 0.99);
    expect(_flags(List.filled(5, missed)), {
      'small': [0, 1, 2, 3, 4],
      'blank': [0, 1, 2, 3, 4],
      'lowMean': true,
    });
    draw[0] = 25;
    draw[8] = draw[12] = 8;
    final edge = editPixels(base, draw);
    expect(edge.changed, 0.01);
    expect(edge.dominant, 0.97);
    expect(_flags(List.filled(5, edge)), {'lowMean': true});
  });

  test('fixture: a single missed press survives four visible draws', () {
    final draws = List.filled(5, (changed: 0.5, dominant: 0.5));
    draws[3] = (changed: 0.0, dominant: 0.5);
    expect(_flags(draws), {
      'small': [3],
    });
  });

  test('fixture: removal, improvement, regression and lost measurement', () {
    const known = {'orbit': 'small:1'};
    for (final now in [
      <String, String>{},
      {'orbit': 'pass'},
      {'orbit': 'small:1,2'},
      {'orbit': 'unmeasured'},
    ]) {
      expect(_differences(known, now).single, contains('orbit'));
    }
    expect(_differences({}, known).single, contains('orbit'));
    expect(_differences(known, known), isEmpty);
  });
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    final palettes = await PaletteService.create();
    addTearDown(palettes.dispose);
  });
  test(
    'old and shortened orbits replay through storage, links and export',
    () async {
      final registry = ModuleRegistry();
      final c = FractalController(registry);
      addTearDown(c.dispose);
      final presets = await PresetStore.create();
      final history = await HistoryStore.create();
      for (final id in ['lorenz_3d', 'f0053_chen_attractor']) {
        final module = registry.byId(id);
        await _open(c, module, false);
        final full = await _capture(c, 192);
        final camera = _camera(c);
        c.updateParam('traceBands', -1);
        expect(c.params['traceBands'], 8);
        c.updateParam('traceBands', 23.4);
        expect(c.params['traceBands'], 23);
        final short = await _capture(c, 192);
        expect(editPixels(full.pixels, short.pixels).changed, greaterThan(.01));
        final shortened = c.params;
        for (final legacy in [true, false]) {
          final params = {...shortened};
          if (legacy) params.remove('traceBands');
          final preset = module.defaultPreset.copyWith(
            params: params,
            view: c.view,
            isBuiltIn: false,
          );
          await presets.saveUserPreset(preset);
          await history.saveHistory([
            HistoryEntry(
              id: 'saved',
              moduleId: id,
              params: params,
              view: c.view,
              visitedAt: DateTime.utc(2026),
            ),
          ]);
          final uri = DeepLinkService.buildWebUri(
            moduleId: id,
            params: params,
            view: c.view,
          );
          final link = DeepLinkService.parseIncomingLink(uri.toString())!;
          Future<void> check() async {
            expect(c.params['traceBands'], legacy ? 64 : 23);
            expect(_camera(c), camera);
            expect(
              (await _capture(c, 192)).pixels,
              legacy ? full.pixels : short.pixels,
            );
          }

          c.updateParam('traceBands', 8);
          await c.applyPreset((await presets.loadUserPresets(id)).single);
          await check();
          c.updateParam('traceBands', 8);
          final entry = history.loadHistory().single;
          expect(
            await c.loadState(
              moduleId: id,
              params: entry.params,
              view: entry.view,
            ),
            isTrue,
          );
          await check();
          c.updateParam('traceBands', 8);
          expect(
            await c.loadState(
              moduleId: link.type,
              params: link.toParams(),
              view: link.toViewState(),
            ),
            isTrue,
          );
          await check();
        }
        c.resetParams();
        expect((await _capture(c, 192)).pixels, full.pixels);
      }
    },
  );
  for (final id in ['julia', 'lorenz_3d', 'f0053_chen_attractor']) {
    testWidgets(
      'viewer quick Edit canvas $id',
      (tester) => _viewer(tester, id),
    );
  }
  test(
    'quick Edit visibility across the production catalog',
    _audit,
    timeout: const Timeout(Duration(minutes: 60)),
  );
}
