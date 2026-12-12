// Third-party: ciede2000, see THIRD_PARTY_NOTICES.md
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_fractals/core/models/fractal_palette.dart';
import 'package:flutter_fractals/core/models/palette/palette_color_difference.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_service.dart';
import 'package:flutter_fractals/core/services/rendering/palette/palette_texture_cache.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final referencePath = Platform.environment['CIEDE2000_TEST_DATA'];
  test(
    'Sharma, Wu and Dalal supplementary data match to 1e-4',
    () {
      final rows = File(
        referencePath!,
      ).readAsLinesSync().where((line) => line.trim().isNotEmpty).toList();
      expect(rows, hasLength(34));
      for (final (i, line) in rows.indexed) {
        final values = line
            .trim()
            .split(RegExp(r'\s+'))
            .map(double.parse)
            .toList();
        expect(values, hasLength(7));
        final a = (l: values[0], a: values[1], b: values[2]);
        final b = (l: values[3], a: values[4], b: values[5]);
        expect(
          deltaE2000(a, b),
          closeTo(values[6], 1e-4),
          reason: 'row ${i + 1}',
        );
        expect(
          deltaE2000(b, a),
          closeTo(values[6], 1e-4),
          reason: 'reversed row ${i + 1}',
        );
      }
    },
    skip: referencePath == null
        ? 'Set CIEDE2000_TEST_DATA to the original author-hosted test data (see THIRD_PARTY_NOTICES.md).'
        : false,
  );

  test('CIEDE2000 handles coincident colours and neutral lightness', () {
    const black = (l: 0.0, a: 0.0, b: 0.0);
    const white = (l: 100.0, a: 0.0, b: 0.0);
    expect(deltaE2000(white, white), 0);
    // Mean lightness is 50, so the lightness scale is one.
    expect(deltaE2000(black, white), 100);
  });

  test(
    'built-in audit matches authored status; render textures have no seam',
    () async {
      SharedPreferences.setMockInitialValues({});
      final service = await PaletteService.create();
      addTearDown(service.dispose);
      final baseline =
          jsonDecode(
                File(
                  'test/palette/fixtures/builtin_palette_compatibility.json',
                ).readAsStringSync(),
              )
              as List<dynamic>;
      expect(service.builtInCount, baseline.length);
      final table = StringBuffer()
        ..writeln(
          '| Index | Palette | Authored wrap ΔE00 | Authored max step ΔE00 | Cyclic | Texture wrap ΔE00 | Texture max step ΔE00 |',
        )
        ..writeln('| ---: | --- | ---: | ---: | --- | ---: | ---: |');
      for (final (index, palette) in service.builtInPalettes.indexed) {
        final original = FractalPalette(
          id: palette.id,
          name: palette.name,
          stops: [
            for (final stop in baseline[index]['stops'])
              FractalColorStop(
                position: (stop['position'] as num).toDouble(),
                colorArgb: stop['argb'] as int,
              ),
          ],
        );
        final authored = _steps([
          for (var i = 0; i < 256; i++)
            srgbToLab(sampleFractalPalette(original.stops, i / 255)),
        ]);
        final texture = service.paletteTexture(palette);
        final pixels = (await texture.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        final rendered = _steps([
          for (var x = 0; x < 256; x++) _labPixel(pixels, x),
        ]);
        final cyclic = authored.wrap <= authored.interior;
        expect(palette.isCyclic, cyclic, reason: palette.id);
        table.writeln(
          '| $index | ${palette.name} | ${authored.wrap.toStringAsFixed(4)} | ${authored.interior.toStringAsFixed(4)} | $cyclic | ${rendered.wrap.toStringAsFixed(4)} | ${rendered.interior.toStringAsFixed(4)} |',
        );
        expect(
          rendered.wrap,
          lessThanOrEqualTo(rendered.interior),
          reason: palette.id,
        );
        if (!cyclic) expect(rendered.wrap, 0, reason: palette.id);
      }
      final outputPath = Platform.environment['PALETTE_AUDIT_TABLE'];
      if (outputPath != null)
        File(outputPath).writeAsStringSync(table.toString());
    },
  );

  test('mirroring retains two colors and respects each blend input', () async {
    final cache = PaletteTextureCache();
    addTearDown(cache.clear);
    FractalPalette palette(
      String id,
      List<int> colors, {
      bool builtIn = true,
    }) => FractalPalette(
      id: id,
      name: id,
      isBuiltIn: builtIn,
      stops: [
        for (final (index, color) in colors.indexed)
          FractalColorStop(
            position: index / (colors.length - 1),
            colorArgb: color,
          ),
      ],
    );
    final open = palette('open', [0xff000000, 0xffffffff]);
    final closed = palette('closed', [0xff000000, 0xffffffff, 0xff000000]);
    final custom = palette('custom', [0xff000000, 0xffffffff], builtIn: false);
    expect(open.isCyclic, isFalse);
    expect(closed.isCyclic, isTrue);
    expect(custom.isCyclic, isFalse);
    expect(custom.toJson().containsKey('isCyclic'), isFalse);

    Future<List<int>> reds(ui.Image texture) async {
      final pixels = (await texture.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      ))!;
      return [
        for (final x in [0, 64, 128, 255]) pixels.getUint8(x * 4),
      ];
    }

    expect(await reds(cache.paletteTexture(open, colorCount: 2)), [
      64,
      191,
      191,
      64,
    ]);
    final unmodified = palette('unmodified', [
      0xff000000,
      0xffffffff,
      0xff000000,
    ], builtIn: false);
    expect(
      await reds(cache.paletteTexture(closed, colorCount: 7)),
      await reds(cache.paletteTexture(unmodified, colorCount: 7)),
    );
    expect(await reds(cache.paletteTexture(custom, colorCount: 2)), [
      64,
      64,
      191,
      191,
    ]);
    expect(
      await reds(
        cache.paletteTextureForIndex(
          0.5,
          (i) => [open, closed][i],
          colorCount: 2,
        ),
      ),
      [64, 191, 191, 64],
    );
  });

  test(
    '512px Mandelbrot Tex Fire wrap falls below the internal ΔE00 step',
    () async {
      SharedPreferences.setMockInitialValues({});
      final service = await PaletteService.create();
      addTearDown(service.dispose);
      final module = ModuleRegistry().byId('mandelbrot_tex');
      final preset = module.defaultPreset;
      final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
      const side = 512;
      const size = ui.Size(512, 512);
      final bounds = ui.Offset.zero & size;
      final captureDir = Platform.environment['PALETTE_RENDER_CAPTURES'];

      Future<ByteData> render(String name, [ui.Image? override]) async {
        final shader = program.fragmentShader();
        module.setUniforms(
          shader,
          FractalRenderState(
            params: {
              ...preset.params,
              'colorScheme': 0,
              'iterations': 192,
              'bailout': 4,
            },
            view: preset.view.copyWith(pan: Vector2(-0.5, 0), zoom: 0.20),
            transparentBackground: true,
          ),
          size,
          180,
        );
        if (override != null) shader.setImageSampler(0, override);
        final recorder = ui.PictureRecorder();
        ui.Canvas(recorder).drawRect(bounds, ui.Paint()..shader = shader);
        final picture = recorder.endRecording();
        final frame = await picture.toImage(side, side);
        try {
          if (captureDir != null) {
            final png = (await frame.toByteData(
              format: ui.ImageByteFormat.png,
            ))!;
            File(
              '$captureDir/$name.png',
            ).writeAsBytesSync(png.buffer.asUint8List());
          }
          return (await frame.toByteData(format: ui.ImageByteFormat.rawRgba))!;
        } finally {
          frame.dispose();
          picture.dispose();
          shader.dispose();
        }
      }

      // Red and blue identify the first and last two texels, respectively.
      // Red/blue neighbours straddle a true repeat boundary, not the interior
      // of the set or a jump across several bands in an under-resolved region.
      final markerRecorder = ui.PictureRecorder();
      final canvas = ui.Canvas(markerRecorder);
      canvas.drawRect(
        const ui.Rect.fromLTWH(0, 0, 2, 1),
        ui.Paint()..color = const ui.Color(0xffff0000),
      );
      canvas.drawRect(
        const ui.Rect.fromLTWH(254, 0, 2, 1),
        ui.Paint()..color = const ui.Color(0xff0000ff),
      );
      final markerPicture = markerRecorder.endRecording();
      addTearDown(markerPicture.dispose);
      final marker = markerPicture.toImageSync(256, 1);
      addTearDown(marker.dispose);
      final phases = await render('fire-wrap-mask', marker);

      final fire = service.paletteAtIndex(0);
      final baselineCache = PaletteTextureCache();
      addTearDown(baselineCache.clear);
      final before = await render(
        'fire-before',
        baselineCache.paletteTexture(fire.copyWith(isBuiltIn: false)),
      );
      final after = await render('fire-after');
      var boundaries = 0;
      var beforeMax = 0.0;
      var afterMax = 0.0;
      bool red(int p) =>
          phases.getUint8(4 * p) == 255 && phases.getUint8(4 * p + 2) == 0;
      bool blue(int p) =>
          phases.getUint8(4 * p) == 0 && phases.getUint8(4 * p + 2) == 255;
      for (var y = 0; y < side; y++) {
        for (var x = 0; x < side; x++) {
          final p = y * side + x;
          for (final q in [
            if (x + 1 < side) p + 1,
            if (y + 1 < side) p + side,
          ]) {
            if (!(red(p) && blue(q) || blue(p) && red(q))) continue;
            boundaries++;
            beforeMax = math.max(
              beforeMax,
              deltaE2000(_labPixel(before, p), _labPixel(before, q)),
            );
            afterMax = math.max(
              afterMax,
              deltaE2000(_labPixel(after, p), _labPixel(after, q)),
            );
          }
        }
      }
      final audit = _steps([
        for (var i = 0; i < 256; i++)
          srgbToLab(sampleFractalPalette(fire.stops, i / 255)),
      ]);
      expect(boundaries, greaterThan(0));
      expect(beforeMax, greaterThan(audit.interior));
      expect(afterMax, lessThan(audit.interior));
      if (captureDir != null) {
        File('$captureDir/fire-metrics.txt').writeAsStringSync(
          '$boundaries boundary edges; max ΔE00: $beforeMax → $afterMax; authored internal max: ${audit.interior}\n',
        );
      }
    },
  );
}

({double wrap, double interior}) _steps(List<LabColor> samples) {
  var interior = 0.0;
  for (var i = 1; i < samples.length; i++) {
    interior = math.max(interior, deltaE2000(samples[i - 1], samples[i]));
  }
  return (wrap: deltaE2000(samples.last, samples.first), interior: interior);
}

LabColor _labPixel(ByteData pixels, int x) => srgbToLab(
  ui.Color.fromARGB(
    255,
    pixels.getUint8(4 * x),
    pixels.getUint8(4 * x + 1),
    pixels.getUint8(4 * x + 2),
  ),
);
