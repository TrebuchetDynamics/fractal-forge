import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/fractals/henon_recurrence.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/henon_recurrence_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fractal_controller_widget_harness.dart';

const id = 'henon_recurrence';

void main() {
  test('discard 100 updates from the origin, retain 101 through 356', () {
    final orbit = HenonRecurrence.orbit;
    expect(orbit, hasLength(256));
    expect(orbit.first.dx, closeTo(.6481514698219207, 1e-14));
    expect(orbit.first.dy, closeTo(.17734653306962284, 1e-14));
    expect(orbit[1].dx, closeTo(.5892060741043801, 1e-14));
    expect(orbit[1].dy, closeTo(.1944454409465762, 1e-14));
    expect(orbit.last.dx, closeTo(.21500553059924538, 1e-14));
    expect(orbit.last.dy, closeTo(-.2688307030894064, 1e-14));
  });

  test('a pair exactly at the Euclidean threshold is included', () {
    final p = HenonRecurrence.orbit;
    final distance = (p[0] - p[1]).distance;
    expect(HenonRecurrence(distance - 1e-12).at(0, 1), isFalse);
    expect(HenonRecurrence(distance).at(0, 1), isTrue);
  });

  test('all pairs are symmetric, diagonal and monotone on the same orbit', () {
    final orbit = HenonRecurrence.orbit;
    final original = orbit.toList();
    HenonRecurrence? previous;
    for (final (epsilon, hits) in [
      (0.0, 256),
      (.1, 3372),
      (.5, 22274),
      (2.0, 63092),
    ]) {
      final grid = HenonRecurrence(epsilon);
      var count = 0;
      for (var i = 0; i < 256; i++) {
        expect(grid.at(i, i), isTrue);
        for (var j = 0; j < 256; j++) {
          final hit = grid.at(i, j);
          if (hit != grid.at(j, i) || (!hit && previous?.at(i, j) == true)) {
            fail('asymmetric or lost hit at ($i,$j), ε=$epsilon');
          }
          if (hit) count++;
        }
      }
      expect(count, hits);
      expect(grid.fraction, hits / 65536);
      expect(HenonRecurrence.orbit, same(orbit));
      expect(orbit, original);
      previous = grid;
    }
  });

  testWidgets(
    'Explore thumbnail, edits, restored preset and frozen PNG agree',
    (tester) async {
      final h = FractalControllerWidgetHarness();
      addTearDown(h.dispose);
      final modules = CatalogRepository.fromRegistry(
        h.registry,
      ).exploreEntries.map((e) => e.module).toList();
      final index = modules.indexWhere((m) => m.id == 'henon');
      expect(
        modules[index].shaderAsset,
        'shaders/strange_attractors/henon_gpu.frag',
      );
      final module = modules[index + 1];
      expect(module.id, id);
      expect(module.shaderAsset, isEmpty);
      expect(module.defaultPreset.moduleId, id);
      expect(module.defaultPreset.params, {'epsilon': .1});
      final controller = h.controller..selectModule(module, animate: false);
      final key = GlobalKey();
      final sink = FractalRenderSnapshotSink();
      Widget render(bool interactive) => h.wrapScaffold(
        Center(
          child: SizedBox.square(
            dimension: 256,
            child: FractalRenderer(
              boundaryKey: key,
              renderSnapshotSink: sink,
              gesturesEnabled: interactive,
              animationEnabled: false,
            ),
          ),
        ),
      );
      Future<Uint8List> pixels() async {
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage();
        final data = await image.toByteData();
        image.dispose();
        return Uint8List.sublistView(data!);
      }

      await tester.pumpWidget(render(false));
      expect(find.textContaining('Samples'), findsNothing);
      final thumbnail = (await tester.runAsync(pixels))!;
      expect(occupied(thumbnail), 3372);
      await tester.pumpWidget(render(true));
      expect(find.textContaining('5.15%'), findsOneWidget);
      controller.updateParam('epsilon', .5);
      await tester.pump();
      expect(find.textContaining('33.99%'), findsOneWidget);
      expect(find.textContaining('ε = 0.50'), findsOneWidget);
      expect(find.textContaining('Samples: 256'), findsOneWidget);
      expect(
        FractalMathematics.forModule(module).formula(controller.params),
        contains('0.5'),
      );
      final edited = (await tester.runAsync(pixels))!;
      expect(occupied(edited), 22274);
      SharedPreferences.setMockInitialValues({});
      await (await PresetStore.create()).saveUserPreset(
        module.defaultPreset.copyWith(
          id: 'half',
          isBuiltIn: false,
          params: controller.params,
        ),
      );
      controller.updateParam('epsilon', 0.0);
      await tester.pump();
      expect(find.textContaining('0.39%'), findsOneWidget);
      final saved = (await (await PresetStore.create()).loadUserPresets(
        id,
      )).single;
      await controller.applyPreset(saved);
      await tester.pump();
      final snapshot = sink.snapshot!;
      final frozen = HenonRecurrenceFrame(snapshot.state);
      controller.setTransparentBackground(true);
      await tester.pump();
      final transparent = HenonRecurrenceFrame(sink.snapshot!.state);
      expect(transparent.grid, same(frozen.grid));
      controller.updateParam('epsilon', .1);
      await tester.pump();
      await tester.runAsync(() async {
        final image = await FourierOffscreenRenderer().render(
          snapshot: snapshot,
          width: 256,
          height: 256,
        );
        expect(Uint8List.sublistView((await image.toByteData())!), edited);
        image.dispose();
        final decoded = img.decodePng(await frozen.png(256, 256))!;
        expect(decoded.getBytes(order: img.ChannelOrder.rgba), edited);
        final alpha = img.decodePng(await transparent.png(256, 256))!;
        final grid = HenonRecurrence(.5);
        for (var y = 0; y < 256; y++) {
          for (var x = 0; x < 256; x++) {
            final hit = grid.at(y, x);
            if ((decoded.getPixel(x, y).g > 128) != hit ||
                alpha.getPixel(x, y).a != (hit ? 255 : 0)) {
              fail('wrong PNG cell $x,$y');
            }
          }
        }
      });
    },
  );
}

int occupied(Uint8List rgba) {
  var hits = 0;
  for (var i = 1; i < rgba.length; i += 4) {
    if (rgba[i] > 128) hits++;
  }
  return hits;
}
