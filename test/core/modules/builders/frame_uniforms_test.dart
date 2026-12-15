import 'dart:typed_data';
import 'dart:ui' as ui;

// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

import 'counting_pan_view.dart';

const _size = ui.Size(427, 241);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  for (final id in [
    'cantor_set',
    'julia',
    'julia_dual',
    'nova',
    'phoenix',
    'f0338_clifford_tornado',
    'f0370_de_jong_classic',
    'f1041_svensson_classic',
    'f0047_lorenz_system',
    'f0409_gumowski_mira_butterfly',
    'f1028_martin_hopalong_classic',
    'f0143_dendrite_julia',
    'life_like_b017_s000',
    'f1095_lozi_classic',
    'f0135_mandelbrot_power_d_1_25',
    'f0131_phoenix_d_2',
    'f0319_conway_s_game_of_life',
    'f0014_sprott_a',
    'f0821_standard_map_chirikov_k_0_97',
    'f1077_tinkerbell_classic',
  ]) {
    test('$id binds the 2D prefix with one pan read per frame', () async {
      final module = registry.byId(id);
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      final reads = <int>[];
      for (final transparent in [false, true]) {
        final shader = program.fragmentShader();
        try {
          final view = CountingPanView();
          module.setUniforms(
            shader,
            FractalRenderState(
              params: module.defaultPreset.params,
              view: view,
              transparentBackground: transparent,
            ),
            _size,
            1.25,
          );
          reads.add(view.reads);
          final actual = await _frame(shader);
          // Replay the original six inputs on the same backend. Leave the
          // family-specific tail (including transparency) exactly as bound.
          const prefix = [1.25, 427.0, 241.0, 0.375, -0.625, 2.75];
          for (var i = 0; i < prefix.length; i++) {
            shader.setFloat(i, prefix[i]);
          }
          expect(actual, await _frame(shader));
          print(
            '$id transparent=$transparent rgba=$actual reads=${view.reads}',
          );
        } finally {
          shader.dispose();
        }
      }
      expect(reads, [1, 1]);
    });
  }
}

Future<String> _frame(ui.FragmentShader shader) async {
  final recorder = ui.PictureRecorder();
  ui.Canvas(
    recorder,
  ).drawRect(ui.Offset.zero & _size, ui.Paint()..shader = shader);
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(_size.width.toInt(), _size.height.toInt());
    final data = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    return sha256.convert(Uint8List.sublistView(data)).toString();
  } finally {
    image?.dispose();
    picture.dispose();
  }
}
