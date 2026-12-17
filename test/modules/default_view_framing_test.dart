import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_thumbnail_cache.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _triangleId = 'sierpinski_triangle';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();

  const fernId = 'barnsley_fern';
  for (final (id, name) in [
    (fernId, 'Barnsley Fern'),
    (_triangleId, 'Sierpinski Triangle'),
  ]) {
    testWidgets('opening $name applies the viewer default',
        (tester) async {
      SharedPreferences.setMockInitialValues({'catalog_browse_query': name});
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      var opened = false;
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: registry),
            ChangeNotifierProvider.value(value: controller),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: FractalCatalogScreen(
                onOpenViewer: (_, __) => opened = true,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.byKey(Key('catalogModuleCard_core.$id')));
      expect(opened, isTrue);
      expect(controller.module.id, id);
      final defaults = controller.module.defaultPreset.view;
      expect(controller.view.pan, defaults.pan);
      expect(controller.view.zoom, defaults.zoom);
      expect(controller.view.rotation, defaults.rotation);
    });
  }

  test('Barnsley Fern reuses its pre-framing thumbnail cache key', () {
    expect(
      CatalogThumbnailCache.renderSignatureForModule(
          'core.$fernId', registry.byId(fernId)),
      'core.barnsley_fern-957667',
    );
  });

  for (final moduleId in [fernId, 'mandelbox', _triangleId]) {
    for (final (width, height, margin) in [(512, 512, 20), (288, 640, 10)]) {
      test('$moduleId default view fits ${width}x$height', () async {
        final module = registry.byId(moduleId);
        final bytes = await _renderPreset(module, width, height);
        final box = _foregroundBounds(bytes, width, height,
            useAlpha: module.dimension == FractalDimension.threeD);
        expect(box, isNotNull, reason: 'The default must show a shape');
        expect(
          [box!.left, box.top, width - box.right, height - box.bottom],
          everyElement(greaterThanOrEqualTo(margin)),
          reason: 'Foreground bounds: $box',
        );
        expect(math.max(box.width, box.height), greaterThanOrEqualTo(256),
            reason: 'Foreground bounds: $box');
      });
    }
  }

  for (final (width, height) in [(480, 480), (600, 600), (800, 480)]) {
    test('Mandelbox Folded Space shows a shaded figure at ${width}x$height',
        () async {
      final module = registry.byId('mandelbox');
      final folded = module.builtInPresets
          .singleWhere((preset) => preset.id == 'mandelbox-folded-space');
      final bytes = await _renderPreset(module, width, height, preset: folded);
      final colors = <int>{};
      for (var i = 0; i < bytes.lengthInBytes; i += 4) {
        if (bytes.getUint8(i + 3) != 0) colors.add(bytes.getUint32(i));
      }
      // Count only hits so the background gradient cannot satisfy the check.
      expect(colors.length, greaterThan(256));
      final box = _foregroundBounds(bytes, width, height, useAlpha: true)!;
      expect([box.left, box.top, width - box.right, height - box.bottom],
          everyElement(greaterThan(0)), reason: 'Foreground bounds: $box');
      expect(box.longestSide, greaterThan(height * 0.5));
    });
  }

  test('Sierpinski keeps Classic and invalidates its cropped thumbnail', () {
    final module = registry.byId(_triangleId);
    final classic = module.builtInPresets.single;
    expect(classic.id, 'sierpinski_triangle-classic');
    expect(classic.params,
        {'iterations': 174.0, 'bailout': 4.0, 'colorScheme': 0});
    expect(classic.toJson()['view'], {
      'panX': -0.7941176470588236,
      'panY': 0.08078431372549018,
      'zoom': 0.7947058823529412,
      'rotX': 0.0,
      'rotY': 0.0,
      'rotZ': 0.0,
    });
    expect(
      CatalogThumbnailCache.renderSignatureForModule(
          'core.$_triangleId', module),
      isNot('core.sierpinski_triangle-5e82mp'),
    );
  });

  test('Sierpinski thumbnail contains the upright triangle at card size',
      () async {
    const width = 188, height = 168;
    final module = registry.byId(_triangleId);
    final bytes = await _renderPreset(module, width, height, thumbnail: true);
    final bounds = _foregroundBounds(bytes, width, height, useAlpha: false)!;
    expect([bounds.left, bounds.top, width - bounds.right, height - bounds.bottom],
        everyElement(greaterThan(4)), reason: 'Triangle bounds: $bounds');
    expect(bounds.width, greaterThan(width * 0.7));
    expect(bounds.height, greaterThan(height * 0.7));
    int litAt(int y) => List.generate(width, (x) => y * width + x)
        .where((pixel) => _rgbSum(bytes, pixel) > 30)
        .length;
    final top = litAt(height ~/ 4);
    expect(top, greaterThan(0));
    expect(litAt(3 * height ~/ 4), greaterThan(2 * top));
  });

  for (final transparent in [false, true]) {
    test(
        'Sierpinski Triangle shader clears corners (transparent: $transparent)',
        () async {
      const size = 512;
      final module = registry.byId(_triangleId);
      final bytes = await _renderPreset(module, size, size,
          transparentBackground: transparent);
      final corners = [0, size - 1, size * (size - 1), size * size - 1];
      expect(corners.map((pixel) => _rgbSum(bytes, pixel)),
          everyElement(lessThanOrEqualTo(30)));
      expect(corners.map((pixel) => bytes.getUint8(pixel * 4 + 3)),
          everyElement(transparent ? 0 : 255));
    });
  }
}

Future<ByteData> _renderPreset(FractalModule module, int width, int height,
    {FractalPreset? preset,
    bool transparentBackground = false,
    bool thumbnail = false}) async {
  final program = await ui.FragmentProgram.fromAsset(module.shaderAsset);
  final shader = program.fragmentShader();
  final size = ui.Size(width.toDouble(), height.toDouble());
  final is3D = module.dimension == FractalDimension.threeD;
  final selected = preset ?? module.defaultPreset;
  final view = selected.view;
  // Match the catalog's initial camera, including the 3D portrait fit.
  module.setUniforms(
    shader,
    FractalRenderState(
      params: {
        ...selected.params,
        if (thumbnail)
          'iterations': CatalogThumbnailCache.maxIterationsFor('core.${module.id}'),
      },
      view: is3D ? view.fitRayMarchedPortrait(size) : view,
      transparentBackground: is3D || transparentBackground,
    ),
    size,
    0,
  );
  final recorder = ui.PictureRecorder();
  ui.Canvas(recorder)
      .drawRect(ui.Offset.zero & size, ui.Paint()..shader = shader);
  final picture = recorder.endRecording();
  try {
    final image = await picture.toImage(width, height);
    try {
      return (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
    } finally {
      image.dispose();
    }
  } finally {
    picture.dispose();
    shader.dispose();
  }
}

int _rgbSum(ByteData bytes, int pixel) {
  final i = pixel * 4;
  return bytes.getUint8(i) + bytes.getUint8(i + 1) + bytes.getUint8(i + 2);
}

ui.Rect? _foregroundBounds(ByteData bytes, int width, int height,
    {required bool useAlpha}) {
  var left = width, top = height, right = 0, bottom = 0;
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      final pixel = y * width + x;
      // Mandelbox marks misses with zero alpha; the 2D check uses RGB.
      final foreground = useAlpha
          ? bytes.getUint8(pixel * 4 + 3) > 0
          : _rgbSum(bytes, pixel) > 30;
      if (!foreground) continue;
      left = math.min(left, x);
      top = math.min(top, y);
      right = math.max(right, x + 1);
      bottom = math.max(bottom, y + 1);
    }
  }
  return left < right
      ? ui.Rect.fromLTRB(
          left.toDouble(), top.toDouble(), right.toDouble(), bottom.toDouble())
      : null;
}
