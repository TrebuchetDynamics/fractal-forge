import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:image/image.dart' as img;
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_thumbnail_cache.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_test_app.dart';

/// 1x1 transparent PNG - decodes fine, keeps the test hermetic.
final Uint8List kTinyPng = Uint8List.fromList(<int>[
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x62,
  0x00,
  0x01,
  0x00,
  0x00,
  0x05,
  0x00,
  0x01,
  0x0D,
  0x0A,
  0x2D,
  0xB4,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
]);

Future<void> pumpCatalog(
  WidgetTester tester,
  ModuleRegistry registry, {
  bool runtimeOnly = false,
}) async {
  await tester.pumpWidget(
    await viewerTestApp(
      registry: registry,
      home: const Scaffold(body: FractalCatalogScreen()),
    ),
  );
  // Supply the known absence of bundled images before the filtered grid
  // mounts. Browser widget tests may not resolve the asset manifest.
  if (runtimeOnly) CatalogRuntimeThumbnailCache.setManifestForTesting({});
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

Future<String> mandelbrotGridSignature(
    WidgetTester tester, ModuleRegistry registry) async {
  await pumpCatalog(tester, registry);
  final preview = find.descendant(
    of: find.byKey(const Key('catalogStartHereCard_core.mandelbrot')),
    matching: find.byType(FutureBuilder<Set<String>>),
  );
  final viewport = tester.getSize(preview);
  await tester.pumpWidget(const SizedBox.shrink());
  return CatalogThumbnailCache.renderSignatureForModule(
    'core.mandelbrot',
    registry.byId('mandelbrot'),
    layout: CatalogThumbnailLayout.gridPortrait,
    viewport: viewport,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  tearDown(() {
    CatalogThumbnailCache.clearForTesting();
  });

  testWidgets('Bouali ignores both pre-trajectory grid images on Explore', (
    tester,
  ) async {
    // Native grid keys recorded at d5d40a143, before the camera change.
    const oldKeys = {
      'core.f0077_bouali_attractor': 'core.f0077_bouali_attractor-3p7akw',
      'core.bouali': 'core.bouali-6tzesd',
    };
    CatalogRuntimeThumbnailCache.clearForTesting();
    addTearDown(CatalogRuntimeThumbnailCache.clearForTesting);
    final registry = ModuleRegistry();
    SharedPreferences.setMockInitialValues({'catalog_browse_query': 'Bouali'});
    for (final key in oldKeys.values) {
      await CatalogThumbnailCache.store(key, kTinyPng);
    }
    await pumpCatalog(tester, registry, runtimeOnly: true);
    await tester.pump(const Duration(milliseconds: 300));
    for (final id in oldKeys.keys) {
      expect(find.byKey(Key('catalogModuleCard_$id')), findsOneWidget);
      expect(find.byKey(Key('catalogCachedThumbnail_$id')), findsNothing);
    }
    // The catalog suppresses live renderers in ordinary widget tests.
    // Exercise capture and remount with --dart-define=FORCE_RUNTIME_CATALOG_THUMBNAILS=true.
    if (const bool.fromEnvironment('FORCE_RUNTIME_CATALOG_THUMBNAILS')) {
      final signatures = {
        for (final id in oldKeys.keys)
          id: CatalogThumbnailCache.renderSignatureForModule(
            id,
            registry.byId(id.substring(5)),
            layout: CatalogThumbnailLayout.gridPortrait,
          ),
      };
      final rendered = find.byKey(const Key('attractorTrajectoryRendered'));
      final seen = <String>{};
      for (var i = 0; i < 60; i++) {
        for (final id in oldKeys.keys) {
          final renderer = find.descendant(
            of: find.byKey(Key('catalogRuntimeThumbnail_$id')),
            matching: find.byType(FractalRenderer),
          );
          if (renderer.evaluate().isEmpty) continue;
          final c = tester.element(renderer).read<FractalController>();
          expect(c.params['iterations'], kIsWeb ? 24 : 40);
          expect(c.view.trajectory!.retainedSteps, 20000);
          expect(c.view.zoom, 1);
          seen.add(id);
        }
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        // Web keeps live renderers instead of reading back PNGs.
        if (kIsWeb
            ? rendered.evaluate().length == oldKeys.length
            : signatures.values.every(
                (s) => CatalogThumbnailCache.inMemory(s) != null,
              )) {
          break;
        }
      }
      expect(seen, oldKeys.keys.toSet());
      if (kIsWeb) expect(rendered, findsNWidgets(oldKeys.length));
      await tester.pumpWidget(const SizedBox.shrink());
      await pumpCatalog(tester, registry, runtimeOnly: true);
      await tester.pump(const Duration(milliseconds: 300));
      for (final id in oldKeys.keys) {
        if (kIsWeb) {
          expect(
            find.descendant(
              of: find.byKey(Key('catalogRuntimeThumbnail_$id')),
              matching: rendered,
            ),
            findsOneWidget,
          );
          continue;
        }
        final tile = tester.widget<Image>(
          find.byKey(Key('catalogCachedThumbnail_$id')),
        );
        final memory = (tile.image as ResizeImage).imageProvider as MemoryImage;
        expect(
          memory.bytes,
          same(CatalogThumbnailCache.inMemory(signatures[id]!)),
        );
        // Neither the loading spinner nor a full-frame Classic field should
        // have been captured on the cold pass and reused here.
        final png = img.decodePng(memory.bytes)!;
        var top = png.height, bottom = -1;
        for (final pixel in png) {
          if (pixel.r <= 24 && pixel.g <= 24 && pixel.b <= 24) continue;
          if (pixel.y < top) top = pixel.y;
          if (pixel.y > bottom) bottom = pixel.y;
        }
        expect(bottom - top, greaterThan(png.height * .5));
        expect(top, greaterThanOrEqualTo(png.height * .03));
        expect(bottom, lessThan(png.height * .97));
      }
    }
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('every visible tile serves cached pixels on a warm cache',
      (tester) async {
    final registry = ModuleRegistry();
    final signature = await mandelbrotGridSignature(tester, registry);
    await CatalogThumbnailCache.store(signature, kTinyPng);

    await pumpCatalog(tester, registry);

    // Visible tiles serve the cached bytes instead of rendering.
    final cachedTiles = find.byWidgetPredicate((widget) {
      if (widget is! Image) return false;
      final key = widget.key;
      return key is Key && key.toString().contains('catalogCachedThumbnail_');
    });
    expect(
      cachedTiles,
      findsWidgets,
      reason: 'a warm visible entry should be served from memory',
    );
    expect(
      find.ancestor(
        of: cachedTiles,
        matching: find.byTooltip('Approximate preview; reduced quality'),
      ),
      findsNothing,
    );
  });

  testWidgets('corrupt cached bytes fall back without a decode exception',
      (tester) async {
    final registry = ModuleRegistry();
    final signature = await mandelbrotGridSignature(tester, registry);
    await CatalogThumbnailCache.store(
      signature,
      Uint8List.fromList(<int>[1, 2, 3]),
    );

    await pumpCatalog(tester, registry);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.byKey(
        const Key('catalogCachedThumbnail_core.mandelbrot'),
      ),
      findsNothing,
    );
  });

  testWidgets('a cold cache serves no cached thumbnails', (tester) async {
    final registry = ModuleRegistry();

    await pumpCatalog(tester, registry);

    final cachedTiles = find.byWidgetPredicate((widget) {
      if (widget is! Image) return false;
      final key = widget.key;
      return key is Key && key.toString().contains('catalogCachedThumbnail_');
    });
    expect(cachedTiles, findsNothing);
  });
}
