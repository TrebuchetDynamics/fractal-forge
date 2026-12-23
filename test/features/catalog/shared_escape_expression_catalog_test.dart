import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/controllers/input/fractal_view_input_bounds.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/modules/builders/shared_catalogs/shared_escape_expression_catalog.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('registers reviewed unique sine/cosine expression identities', () {
    final registry = ModuleRegistry();
    final modulesById = {
      for (final module in registry.modules) module.id: module
    };

    expect(sharedEscapeExpressionCatalogEntries, hasLength(22));
    for (final entry in sharedEscapeExpressionCatalogEntries) {
      final module = modulesById[entry.id];
      expect(module, isNotNull, reason: entry.id);
      expect(module!.defaultPreset.moduleId, entry.id);
      expect(module.defaultPreset.params['variant'], entry.variant);
      expect(module.parameters.any((p) => p.id == 'variant'), isTrue);
    }
  });

  test(
      'does not register duplicate expression-token aliases as counted modules',
      () {
    final ids = ModuleRegistry().modules.map((m) => m.id).toSet();

    expect(ids, isNot(contains('f0519_sin_z_c')));
    expect(ids, isNot(contains('f0521_sin_z_c')));
    expect(ids, isNot(contains('f0526_sin_z_z_c')));
    expect(ids, isNot(contains('f0520_cos_z_c')));
    expect(ids, isNot(contains('f0523_exp_z_z_c')));
    expect(ids, contains('f1220_m_bius_a_cos_i_sin_b_1_c_1_d_cos_i_sin'));
  });

  test('keeps generic sine and cosine modules configured with variant zero',
      () {
    final registry = ModuleRegistry();

    expect(registry.byId('sine_mandelbrot').defaultPreset.params['variant'], 0);
    expect(
        registry.byId('cosine_mandelbrot').defaultPreset.params['variant'], 0);
  });

  group('cos(z)+1+c', () {
    const id = 'f0518_cos_z_1_c';
    const params = {
      'variant': 3,
      'colorScheme': 49,
      'iterations': 160,
      'bailout': 4.0,
    };
    const saved = (
      -0.3744487957913329,
      -0.12072343924599216,
      0.20392561173421359,
    );
    final registry = ModuleRegistry();
    late FractalController controller;

    setUp(() {
      controller = FractalController(registry);
      addTearDown(controller.dispose);
    });

    test('opens on the shifted set and retains the Classic camera', () {
      final module = registry.byId(id);
      controller.selectModule(
        module,
        animate: false,
        initialParams: const {'variant': 3, 'colorScheme': 49},
      );
      expect(controller.params, params);
      final view = controller.view;
      for (final component in [view.pan.x, view.pan.y]) {
        expect(component.isFinite, isTrue);
        expect(
          component,
          inInclusiveRange(
            FractalViewInputBounds.minPan,
            FractalViewInputBounds.maxPan,
          ),
        );
      }
      expect(view.zoom.isFinite, isTrue);
      expect(
        view.zoom,
        inInclusiveRange(
          FractalViewInputBounds.minZoomForModule(id),
          const PrecisionLadderPolicy().gpuRenderableCeilingZoom(id),
        ),
      );
      final camera = (view.pan.x, view.pan.y, view.zoom);
      expect(camera, isNot(saved));
      expect(camera, (-1.0, 0.0, 0.2));
      final classic = module.builtInPresets.single.view;
      expect((classic.pan.x, classic.pan.y, classic.zoom), (-0.4, 0.0, 0.3));
    });

    test('restores the full-precision saved camera', () async {
      final preset = FractalPreset.fromJson({
        'id': 'saved',
        'name': 'Saved',
        'moduleId': id,
        'params': params,
        'view': {'panX': saved.$1, 'panY': saved.$2, 'zoom': saved.$3},
      });
      controller.selectModule(registry.byId(id), animate: false);
      await controller.applyPreset(preset);
      final view = controller.view;
      expect((view.pan.x, view.pan.y, view.zoom), saved);
      expect(controller.params, params);
    });

    test('restores the exact camera encoded in the reported link', () async {
      final link = DeepLinkService.parseIncomingLink(
        'https://fractal.trebuchetdynamics.com/view?t=f0518_cos_z_1_c'
        '&z=0.2039256&x=-0.37445&y=-0.12072&p.colorScheme=49&p.variant=3',
      )!;
      expect(
        await controller.loadState(
          moduleId: link.type,
          params: link.toParams(),
          view: link.toViewState(),
        ),
        isTrue,
      );
      expect(controller.module.id, id);
      final view = controller.view;
      expect(
        (view.pan.x, view.pan.y, view.zoom),
        (-0.37445, -0.12072, 0.2039256),
      );
      expect(controller.params, params);
    });
  });

  test('keeps log-cos default framing on the reported useful region', () {
    final view = ModuleRegistry().byId('f0508_log_cos_z_c').defaultPreset.view;

    expect(view.pan.x, closeTo(-1.0138758420944214, 1e-12));
    expect(view.pan.y, closeTo(-0.30382946133613586, 1e-12));
    expect(view.zoom, closeTo(0.2588516917544482, 1e-12));
  });
}
