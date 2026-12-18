import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/fractal_catalog_screen.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/viewer_test_app.dart';

void main() {
  testWidgets(
    'Start here renders Sierpinski with the same module and camera as the viewer',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      CatalogRuntimeThumbnailCache.clearForTesting();
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1024, 720);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final registry = ModuleRegistry();
      final module = registry.byId('sierpinski_triangle');
      await tester.pumpWidget(
        await viewerTestApp(
          registry: registry,
          home: const Scaffold(body: FractalCatalogScreen()),
        ),
      );
      final renderer = find.descendant(
        of: find.byKey(
          const Key('catalogRuntimeThumbnail_core.sierpinski_triangle'),
        ),
        matching: find.byType(FractalRenderer),
      );
      for (var i = 0; i < 30 && renderer.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final preview = tester.element(renderer).read<FractalController>();
      final view = preview.view;
      final selected = preview.module;
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 3));
      expect(view.pan, module.defaultPreset.view.pan);
      expect(view.zoom, module.defaultPreset.view.zoom);
      expect(selected, same(module));
    },
    skip: !const bool.fromEnvironment('FORCE_RUNTIME_CATALOG_THUMBNAILS'),
  );
}
