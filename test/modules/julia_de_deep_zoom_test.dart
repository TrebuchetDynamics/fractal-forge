import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

// Existing locked test dependency.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/viewer_session_store.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _url =
    'https://fractal.trebuchetdynamics.com/view?t=julia_de&z=79.24149&x=0.09487666&y=0.02414036&p.bailout=5.5&p.colorScheme=60&p.iterations=500';
const _params = {'iterations': 500, 'bailout': 5.5, 'colorScheme': 60};
const _side = 64;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId('julia_de');
  final link = DeepLinkService.parseBrowserUri(Uri.parse(_url))!;
  final saved = FractalViewState.initial().copyWith(
    pan: Vector2(0.09487665726089328, 0.02414036052533906),
    zoom: 79.24148799613394,
  );
  final relief = module.builtInPresets.firstWhere(
    (p) => p.id == 'julia-de-relief',
  );

  test(
    'compact link and full sessions restore without changing controls on navigation',
    () async {
      final shared = DeepLinkService.buildWebUri(
        moduleId: module.id,
        params: _params,
        view: saved,
      );
      expect(shared.queryParameters, Uri.parse(_url).queryParameters);
      expect(link.toViewState().zoom, 79.24149);
      expect(link.toViewState().pan, Vector2(.09487666, .02414036));
      expect(link.toParams(), _params);
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      for (final (view, params) in [
        (saved, _params),
        (relief.view, relief.params),
        (saved.copyWith(zoom: 1e7 + 1, rotation: Vector3(.1, .2, .3)), _params),
      ]) {
        final session = ViewerSessionSnapshot(
          moduleId: module.id,
          params: params,
          view: view,
          transparentBackground: false,
          rotationLocked: false,
          glowEnabled: false,
          glowSigma: 1,
          glowIntensity: .35,
          fluidModeEnabled: false,
          fluidStrength: 1,
          kaleidoscopeEnabled: false,
          kaleidoscopeSectors: 8,
          kaleidoscopeMirror: true,
          kaleidoscopeRotation: 0,
          kaleidoscopeMirrorMode: 0,
          controlsVisible: false,
          fullscreenUnobtrusive: false,
          viewerActive: true,
        );
        final before = session.toJson();
        final restored = ViewerSessionSnapshot.fromJson(
          jsonDecode(jsonEncode(before)) as Map<String, dynamic>,
        );
        expect(restored.toJson(), before);
        expect(await restored.applyToController(controller), isTrue);
        expect(encodeSavedView(controller.view), encodeSavedView(view));
        expect(controller.params, params);
        if (view.zoom > 1e7) continue;
        controller.updatePan(view.pan + Vector2(1e-9, -1e-9));
        controller.updateZoom(view.zoom * 2);
        expect(controller.view.pan, view.pan + Vector2(1e-9, -1e-9));
        expect(controller.view.zoom, view.zoom * 2);
        expect(controller.params, params);
        expect(restored.toJson(), before);
      }
    },
  );

  late ui.FragmentShader shader;
  setUpAll(() async {
    shader = (await ui.FragmentProgram.fromAsset(
      module.shaderAsset,
    )).fragmentShader();
  });
  tearDownAll(() => shader.dispose());

  Future<Uint32List> render(
    FractalViewState view, [
    Map<String, Object> params = _params,
  ]) async {
    final recorder = ui.PictureRecorder();
    ui.Picture? picture;
    ui.Image? image;
    try {
      FractalCanvas(
        module: module,
        state: FractalRenderState(
          view: view,
          params: params,
          transparentBackground: false,
        ),
        time: 0,
        shader: shader,
      ).paint(ui.Canvas(recorder), const ui.Size.square(_side * 1.0));
      picture = recorder.endRecording();
      image = await picture.toImage(_side, _side);
      final bytes = (await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!;
      return Uint32List.sublistView(bytes);
    } finally {
      image?.dispose();
      picture?.dispose();
    }
  }

  String digest(Uint32List pixels) =>
      sha256.convert(Uint8List.sublistView(pixels)).toString();

  test('deep frames repeat exactly and distinguish adjacent samples', () async {
    final edge = saved.copyWith(
      pan: Vector2(.08866542230750607, .021478402688173113),
      zoom: 1e7,
    );
    // The first two cameras differ only by compact URL rounding. The third
    // samples an edge where several pixels used to occupy one float32 ULP.
    // Pinned Linux flutter_tester frames checked against binary64, including
    // long relief orbits where the derivative needs rescaling.
    for (final (view, baseline) in [
      (
        saved,
        '905832d7d3ae69eef9aba374b01c2d1576eca6ad4259b82c7a78302429634e92',
      ),
      (
        link.toViewState(),
        'ffd5d27e3e1eff506865ad352d912ce0eaab9ced24676435ab9eefca53c686b9',
      ),
      (
        edge,
        'd12b22aeb2c0c2ee789391337b83722665293ed3817fa62695ce853497c3a468',
      ),
    ]) {
      final pixels = await render(view);
      expect(digest(pixels), baseline);
      expect(await render(view), pixels);
      expect(pixels.toSet().length, greaterThan(64));
      // Stable time-zero RGB samples from a separate binary64 evaluation of
      // z² + (-.7, .27), d' = 2zd, DE and relief palette 60 at pixel centers.
      final rgb = view == edge
          ? {
              188: [212, 207, 201], // derivative magnitude > 1e12
              1007: [43, 28, 47],
              3345: [195, 174, 63],
              4095: [181, 147, 31],
            }
          : {
              0: [216, 179, 183],
              790: [0, 0, 0],
              1366: [204, 203, 207],
              3345: [224, 193, 180],
            };
      final rgba = Uint8List.sublistView(pixels);
      for (final sample in rgb.entries) {
        final offset = sample.key * 4;
        expect(rgba.sublist(offset, offset + 4), [...sample.value, 255]);
      }
    }
    expect(await render(saved), isNot(await render(link.toViewState())));
    expect(
      await render(edge.copyWith(pan: edge.pan + Vector2(1e-9, 0))),
      isNot(await render(edge)),
    );
  });

  test(
    'deep preview remains visible within the 160-step viewer budget',
    () async {
      final pixels = await render(link.toViewState(), {
        ..._params,
        'iterations': 160,
        'juliaDePreview': true,
      });
      expect(pixels.toSet().length, greaterThan(64));
      expect(
        digest(pixels),
        'a535508be3e84ab54a17a502dddb93f9f0be01f29e66c5a60e21156aec84a131',
      );
      // A user's own 160-step render is not a truncated preview.
      final requested = await render(link.toViewState(), {
        ..._params,
        'iterations': 160,
      });
      expect(requested.toSet(), {0xff000000});
    },
  );

  test(
    'reused shader preserves shallow baselines and rejects unsupported depth',
    () async {
      await render(saved);
      // Raw RGBA at time zero from the pinned Linux flutter_tester at 928ecb80.
      expect(
        digest(await render(relief.view, relief.params)),
        '54d1fb153ee7bd189da7f6edb39b31a4a1abe376466b971e57fb90a5c682e1c3',
      );
      expect(
        digest(
          await render(module.defaultPreset.view, module.defaultPreset.params),
        ),
        '6aff598e8def832228576176a7232e1b995b88251f5562f78bfac32072595baf',
      );
      await expectLater(
        render(saved.copyWith(zoom: 1e7 + 1)),
        throwsA(
          isA<RangeError>().having(
            (e) => e.message,
            'limit',
            contains('10000000'),
          ),
        ),
      );
    },
  );
}
