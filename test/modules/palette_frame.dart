import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/coupled_logistic_lattice_view.dart';

Future<ui.FragmentProgram?> paletteProgram(FractalModule module) async =>
    module.id == 'coupled_logistic_map_lattice'
        ? null
        : ui.FragmentProgram.fromAsset(module.shaderAsset);

const selectedPaletteModules = [
  'stable_square_turing_model',
  'flow_lenia',
  'klausmeier_vegetation',
  'coupled_logistic_map_lattice',
  'gerhardt_schuster_tyson_ca',
  'mimura_murray_predator_prey',
  'dual_substitution_tiling',
  'bedford_mcmullen_carpet',
  'complex_henon_julia_slice',
  'matrix_logistic_spectrum',
  'higher_order_root_basin_family',
];

const paletteFrameSide = 128;
const _size = ui.Size.square(paletteFrameSide * 1.0);

Future<ByteData> openingFrame(
  FractalModule module,
  ui.FragmentProgram? program,
  int scheme, {
  bool transparent = false,
}) async {
  final preset = module.defaultPreset;
  if (module.id == 'coupled_logistic_map_lattice') {
    final frame = latticeFrameFor(FractalRenderState(
      transparentBackground: transparent,
      params: {...preset.params, 'colorScheme': scheme},
      view: preset.view,
    ));
    return ByteData.sublistView(frame.rgba(paletteFrameSide, paletteFrameSide));
  }
  final shader = program!.fragmentShader();
  ui.Picture? picture;
  ui.Image? frame;
  try {
    module.setUniforms(
      shader,
      FractalRenderState(
        transparentBackground: transparent,
        params: {...preset.params, 'colorScheme': scheme},
        view: preset.view,
      ),
      _size,
      0,
    );
    final recorder = ui.PictureRecorder();
    ui.Canvas(
      recorder,
    ).drawRect(ui.Offset.zero & _size, ui.Paint()..shader = shader);
    picture = recorder.endRecording();
    frame = await picture.toImage(paletteFrameSide, paletteFrameSide);
    return (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
  } finally {
    frame?.dispose();
    picture?.dispose();
    shader.dispose();
  }
}

int changedForeground(ByteData before, ByteData after) {
  var changed = 0;
  for (var i = 0; i < before.lengthInBytes; i += 4) {
    if (before.getUint8(i + 3) == 0 || after.getUint8(i + 3) == 0) continue;
    // Require a visible RGB difference, independent of alpha.
    for (var channel = i; channel < i + 3; channel++) {
      if ((before.getUint8(channel) - after.getUint8(channel)).abs() >= 8) {
        changed++;
        break;
      }
    }
  }
  return changed;
}
