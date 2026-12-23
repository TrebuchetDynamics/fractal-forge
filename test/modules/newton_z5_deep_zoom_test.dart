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
import 'package:flutter_fractals/features/renderer/widgets/canvas/fractal_canvas.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

const _id = 'newton_z5';
const _url =
    'https://fractal.trebuchetdynamics.com/view?t=newton_z5&z=109864.2&x=-0.20382308197&y=-0.4468967651&p.colorScheme=22&p.iterations=500&p.relaxation=1.76';
const _params = <String, Object>{
  'iterations': 500,
  'bailout': 8.0,
  'relaxation': 1.76,
  'colorScheme': 22,
};
const _side = 384;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId(_id);
  final saved = FractalViewState(
    pan: Vector2(-0.203823081974597, -0.4468967650970315),
    zoom: 109864.16301521222,
    rotation: Vector3.zero(),
  );
  final link = DeepLinkService.parseBrowserUri(Uri.parse(_url))!;

  test('saved camera and compact share link reopen without a reset', () async {
    final restored = decodeSavedView(_id, encodeSavedView(saved));
    expect(encodeSavedView(restored), encodeSavedView(saved));
    final shared = DeepLinkService.buildWebUri(
      moduleId: _id,
      params: _params,
      view: restored,
    );
    expect(shared.queryParameters, Uri.parse(_url).queryParameters);
    final controller = FractalController(registry);
    addTearDown(controller.dispose);
    for (final data in [
      link,
      DeepLinkService.parseIncomingLink(shared.toString())!,
    ]) {
      expect(
        await controller.loadState(
          moduleId: data.type,
          params: data.toParams(),
          view: data.toViewState(),
        ),
        isTrue,
      );
      expect(controller.module.id, _id);
      expect(controller.view.pan, Vector2(-0.20382308197, -0.4468967651));
      expect(controller.view.zoom, 109864.2);
      expect(controller.params, _params);
    }
  });

  late ui.FragmentShader shader;
  setUpAll(() async {
    final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
    shader = program.fragmentShader();
  });
  tearDownAll(() => shader.dispose());

  Future<Uint32List> render(FractalModule target, FractalViewState view) async {
    final recorder = ui.PictureRecorder();
    ui.Picture? picture;
    ui.Image? image;
    try {
      FractalCanvas(
        module: target,
        state: FractalRenderState(
          view: view,
          params: _params,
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
      return bytes.buffer.asUint32List(bytes.offsetInBytes, _side * _side);
    } finally {
      image?.dispose();
      picture?.dispose();
    }
  }

  test(
    'saved and shared regions resolve adjacent rows without black holes',
    () async {
      for (final view in [saved, link.toViewState()]) {
        final frame = await render(module, view);
        expect(
          frame.every(
            (pixel) => pixel >>> 24 == 255 && (pixel & 0xffffff) != 0,
          ),
          isTrue,
        );
        expect(frame.toSet().length, greaterThan(64));
        // A pixel is narrower than one float32 ULP in y. The old shader
        // produced 79 identical row pairs at this resolution.
        for (var row = _side; row < frame.length; row += _side) {
          var x = 0;
          while (x < _side && frame[row + x] == frame[row - _side + x]) {
            x++;
          }
          expect(x, lessThan(_side), reason: 'duplicate row ${row ~/ _side}');
        }
      }
    },
  );

  test('reusing a deep shader preserves shallow and Nova checksums', () async {
    // Raw RGBA on the pinned Linux flutter_tester at d9931962.
    String digest(Uint32List frame) =>
        sha256.convert(Uint8List.sublistView(frame)).toString();
    await render(module, saved);
    expect(
      digest(await render(module, FractalViewState.initial())),
      '2e07d00e50b8b0504879c09588f0e86bc08c7fdde36319502988301e4ad393be',
    );
    await render(module, saved);
    expect(
      digest(await render(registry.byId('newton_z5_nova'), saved)),
      '615bb73f9456321d2a48154c284969e08e0a07c8466f3d1f4da3f6e9445e3564',
    );
  });
}
