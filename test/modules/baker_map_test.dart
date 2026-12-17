import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart' show GlobalKey;
import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_filter.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';

const _id = 'baker_map';
const _domain = 'baker_wandering_domain';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final en = AppLocalizationsEn();
  final renderer = FourierOffscreenRenderer();
  FractalModule map() => registry.byId(_id);

  Future<ui.Image> render(FractalPreset preset, int side) async {
    final image = await renderer.render(
      snapshot: FractalRenderSnapshot(
        module: registry.byId(preset.moduleId),
        state: FractalRenderState(
          params: preset.params,
          view: preset.view,
          transparentBackground: true,
        ),
        time: 0,
        glowEnabled: false,
        glowSigma: 1,
        glowIntensity: 0,
        kaleidoscopeEnabled: false,
        kaleidoscopeSectors: 8,
        kaleidoscopeMirror: false,
        kaleidoscopeRotation: 0,
        kaleidoscopeMirrorMode: 0,
      ),
      width: side,
      height: side,
    );
    addTearDown(image.dispose);
    return image;
  }

  Future<Uint8List> rgba(ui.Image image) async => (await image.toByteData(
    format: ui.ImageByteFormat.rawRgba,
  ))!.buffer.asUint8List();

  // A 64-pixel square centred on an odd canvas puts the split and edges
  // exactly on pixel centres, with an extra pixel outside each edge.
  Future<Uint8List> grid(int steps) async {
    final preset = map().defaultPreset;
    return rgba(
      await render(
        preset.copyWith(
          params: {'steps': steps},
          view: preset.view.copyWith(zoom: 64 / 67),
        ),
        67,
      ),
    );
  }

  void check(Uint8List pixels, int i, int j, double x, double y) {
    final offset = 4 * ((65 - j) * 67 + i + 1);
    final expected = [255 * x, 255 * y, (8 * y).floor().isEven ? 255 : 46, 255];
    for (var c = 0; c < 4; c++) {
      expect(
        pixels[offset + c],
        closeTo(expected[c], 1),
        reason: '($i/64,$j/64) channel $c',
      );
    }
  }

  test(
    'Baker search opens two independent systems; only the square has Steps',
    () {
      final catalog = CatalogRepository.fromRegistry(registry);
      Iterable<String> search(String text) => catalog.exploreEntries
          .where((e) => CatalogSearchQuery.fromText(text).matches(e, en))
          .map((e) => e.module.id);
      expect(search('Baker'), unorderedEquals([_id, _domain]));
      for (final alias in ["baker's map", 'stretch and stack', 'unit square']) {
        expect(search(alias), [_id]);
      }
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      for (final id in [_domain, _id]) {
        final entry = catalog.byCatalogId('core.$id');
        controller.selectModule(entry.module, animate: false);
        expect(controller.module.id, id);
      }
      final entry = catalog.byCatalogId('core.$_id');
      expect(entry.category, catalog.byCatalogId('core.arnold_cat').category);
      expect(entry.mathematics.algebra, 'Real');
      expect(entry.mathematics.formula(controller.params), contains('[0,1)²'));
      expect(
        entry.mathematics.formula(controller.params),
        contains('floor(2x)'),
      );
      final p = map().parameters.single;
      expect(
        (p.id, p.type, p.label(en)),
        ('steps', FractalParamType.integer, 'Steps'),
      );
      expect((p.min, p.max, p.step, p.defaultValue), (0, 12, 1, 3));
      expect(p.showInControls, isTrue);
      expect(p.resolvedControl, FractalParamControl.slider);
      expect(controller.params, {'steps': 3});
    },
  );

  test(
    'one step splits on the right at x=1/2 and clips the half-open square',
    () async {
      final pixels = await grid(1);
      check(pixels, 16, 32, .5, .25);
      check(pixels, 48, 32, .5, .75);
      check(pixels, 31, 32, 62 / 64, .25);
      check(pixels, 32, 32, 0, .75);
      check(pixels, 33, 32, 2 / 64, .75);
      check(pixels, 0, 0, 0, 0);
      for (final (i, j) in [(-1, 32), (32, -1), (64, 32), (32, 64)]) {
        expect(pixels[4 * ((65 - j) * 67 + i + 1) + 3], 0);
      }
    },
  );

  test(
    'identity, three steps and maximum agree with binary digit reversal',
    () async {
      final identity = await grid(0);
      for (final n in [0, 3, 12]) {
        final pixels = n == 0 ? identity : await grid(n);
        if (n > 0) expect(pixels, isNot(identity));
        final scale = 1 << n;
        for (var i = 1; i < 64; i++) {
          final u = i * scale / 64;
          final strip = u.floor();
          var reversed = 0;
          for (var bit = 0; bit < n; bit++) {
            reversed |= ((strip >> bit) & 1) << (n - bit - 1);
          }
          for (final j in [5, 20, 39, 62]) {
            check(pixels, i, j, u - strip, (reversed + j / 64) / scale);
          }
        }
      }
    },
  );

  test(
    'edited view reopens from the store and exports the same pixels',
    () async {
      SharedPreferences.setMockInitialValues({});
      final controller = FractalController(registry)
        ..selectModule(map(), animate: false);
      addTearDown(controller.dispose);
      controller.updateParam('steps', 2);
      controller.updateZoom(1.25);
      FractalPreset current() => map().defaultPreset.copyWith(
        id: 'two',
        isBuiltIn: false,
        params: controller.params,
        view: controller.view,
      );
      const side = 256;
      final before = await rgba(await render(current(), side));
      await (await PresetStore.create()).saveUserPreset(current());
      controller.selectModule(registry.byId(_domain), animate: false);
      controller.selectModule(map(), animate: false);
      final saved = (await (await PresetStore.create()).loadUserPresets(
        _id,
      )).single;
      await controller.applyPreset(saved);
      expect(controller.params['steps'], 2);
      expect(controller.view.zoom, 1.25);
      final reopened = await render(current(), side);
      expect(await rgba(reopened), before);
      final png = (await reopened.toByteData(
        format: ui.ImageByteFormat.png,
      ))!.buffer.asUint8List();
      final exported = await const ExportService()
          .withCapture((_) async => png)
          .captureWithOptions(
            GlobalKey(),
            options: const ExportOptions(
              format: ExportFormat.png,
              resolution: ExportResolution.custom,
              customWidth: side,
              customHeight: side,
              transparentBackground: true,
            ),
            screenWidth: side.toDouble(),
            screenHeight: side.toDouble(),
          );
      expect(
        img.decodePng(exported)!.getBytes(order: img.ChannelOrder.rgba),
        before,
      );
    },
  );
}
