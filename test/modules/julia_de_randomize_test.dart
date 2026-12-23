import 'dart:math';

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/core/services/storage/preset_store.dart';
import 'package:flutter_fractals/features/viewer/export/viewer_export_session.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vector_math/vector_math_64.dart' show Vector2, Vector3;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final module = registry.byId('julia_de');
  late FractalController controller;

  setUp(() {
    controller = FractalController(registry)
      ..selectModule(module, animate: false);
    addTearDown(controller.dispose);
  });

  test(
    'Julia DE Glow varies every control without moving the reported view',
    () async {
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=julia_de&p.bailout=5.5&p.colorScheme=60',
      )!;
      await controller.loadState(
        module: module,
        params: link.toParams(),
        view: link.toViewState(),
        transparentBackground: false,
      );
      expect(controller.params, {
        'iterations': 350,
        'bailout': 5.5,
        'colorScheme': 60,
      });
      final view = encodeSavedView(controller.view);
      final draws = {for (final p in module.parameters) p.id: <Object>{}};
      for (final p in module.parameters) {
        expect(
          module.defaultPreset.params[p.id],
          inInclusiveRange(p.min, p.max),
        );
      }
      for (var i = 0; i < 32; i++) {
        final before = controller.params;
        // Repeating the first draw must not repeat the current parameter map.
        controller.randomizeParams(
          animate: false,
          random: Random(i == 1 ? 0 : i),
        );
        final params = controller.params;
        expect(params, isNot(before), reason: 'draw $i');
        expect(encodeSavedView(controller.view), view);
        for (final p in module.parameters) {
          final value = params[p.id]! as num;
          expect(
            value,
            inInclusiveRange(p.randomMin ?? p.min, p.randomMax ?? p.max),
          );
          expect(value / p.step, closeTo((value / p.step).round(), 1e-8));
          if (p.options.isNotEmpty) {
            expect(p.options.map((o) => o.value), contains(value));
          }
          draws[p.id]!.add(value);
        }
      }
      for (final entry in draws.entries) {
        expect(entry.value.length, greaterThan(1), reason: entry.key);
      }
    },
  );

  testWidgets(
    'Julia DE Glow shares the animated draw and restores a saved view',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = await PresetStore.create();
      final saved = module.defaultPreset.copyWith(
        id: 'saved-dragon',
        isBuiltIn: false,
        params: {'iterations': 275, 'bailout': 6.3, 'colorScheme': 53},
        view: module.defaultPreset.view.copyWith(
          pan: Vector2(-.125, .25),
          zoom: 2.5,
          rotation: Vector3(.1, .2, .3),
        ),
      );
      await store.saveUserPreset(saved);
      await controller.applyPreset(
        (await store.loadUserPresets(module.id)).single,
      );
      final view = encodeSavedView(saved.view);
      expect(controller.params, saved.params);
      expect(encodeSavedView(controller.view), view);

      controller.randomizeParams(random: Random(42));
      await tester.pump(const Duration(milliseconds: 100));
      expect(encodeSavedView(controller.view), view);
      await tester.pump(const Duration(milliseconds: 600));
      expect(controller.params, isNot(saved.params));
      expect(encodeSavedView(controller.view), view);
      final uri = buildViewerShareUri(
        moduleId: module.id,
        params: controller.params,
        view: controller.view,
        controller: controller,
        readable: true,
      ).uri;
      final shared = DeepLinkService.parseIncomingLink(uri.toString())!;
      expect(shared.type, module.id);
      expect(shared.toParams(), controller.params);
      expect(encodeSavedView(shared.toViewState()), view);

      final restored = (await store.loadUserPresets(module.id)).single;
      expect(restored.toJson(), saved.toJson());
      await controller.applyPreset(restored);
      expect(controller.params, saved.params);
      expect(encodeSavedView(controller.view), view);
    },
  );
}
