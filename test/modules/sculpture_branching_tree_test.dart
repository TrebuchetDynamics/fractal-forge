import 'dart:convert';
import 'dart:ui';

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_test/flutter_test.dart';

const _id = 'sculpture_branching_tree';
const _reported =
    'https://fractal.trebuchetdynamics.com/view?'
    't=$_id&z=1.01844&x=-0.006296&y=-0.135349&rx=0.100553&ry=-0.568105'
    '&p.colorScheme=0&p.power=16.4&p.steps=20';
const _params = {
  'power': 16.4,
  'steps': 20,
  'iterations': 8,
  'bailout': 4.0,
  'colorScheme': 0,
};
const _camera = {
  'panX': -0.006296,
  'panY': -0.135349,
  'zoom': 1.01844,
  'rotX': 0.100553,
  'rotY': -0.568105,
  'rotZ': 0.0,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final registry = ModuleRegistry();
  final tree = registry.byId(_id);
  late FractalController controller;

  setUp(() {
    controller = FractalController(registry)
      ..selectModule(tree, animate: false);
    addTearDown(controller.dispose);
  });

  Future<void> open(String url) async {
    final link = DeepLinkCodec.parseIncomingLink(url)!;
    expect(
      await controller.loadState(
        moduleId: link.type,
        params: link.toParams(),
        view: link.toViewState(),
      ),
      isTrue,
    );
  }

  test('fresh catalog camera frames the crown and fits portrait', () async {
    expect(controller.params, {
      ..._params,
      'power': 28.0,
      'steps': 96,
      'iterations': 9,
    });
    expect(encodeSavedView(controller.view), {
      'panX': 0.0,
      'panY': 0.12,
      'zoom': 0.96,
      'rotX': -0.38,
      'rotY': -0.36,
      'rotZ': 0.0,
    });
    expect(
      encodeSavedView(controller.viewForReset(viewport: const Size(900, 640))),
      encodeSavedView(controller.view),
    );
    expect(controller.viewForReset(viewport: const Size(400, 800)).zoom, 0.48);
    final fresh = DeepLinkCodec.buildWebUri(
      moduleId: _id,
      params: controller.params,
      view: controller.view,
    );
    await open(fresh.toString());
    expect(controller.params['power'], 28);
    expect(controller.params['steps'], 96);
    expect(controller.params['iterations'], 9);
    expect(
      encodeSavedView(controller.view),
      encodeSavedView(tree.defaultPreset.view),
    );
  });

  test(
    'old compact links still use Classic values for omitted fields',
    () async {
      await open(
        'https://fractal.trebuchetdynamics.com/view?t=$_id&rx=0.15&ry=-0.6',
      );
      expect(controller.params, {..._params, 'power': 32, 'steps': 140});
      expect(
        encodeSavedView(controller.view),
        encodeSavedView(tree.builtInPresets.first.view),
      );
    },
  );

  test(
    'pre-change saved preset and reported URL agree, including at zoom limits',
    () async {
      for (final zoom in [1.01844, 8.0, 64.0]) {
        final view = {..._camera, 'zoom': zoom};
        final saved = {
          'id': 'saved-tree',
          'name': 'Tree',
          'moduleId': _id,
          'params': _params,
          'view': view,
          'createdAt': '2026-12-22T20:20:54.139Z',
        };
        final preset = FractalPreset.listFromPrefs(jsonEncode([saved])).single;
        await controller.applyPreset(FractalPreset.fromJson(preset.toJson()));
        expect(controller.params, _params);
        expect(encodeSavedView(controller.view), view);
        await open(_reported.replaceFirst('1.01844', '$zoom'));
        expect(controller.params, _params);
        expect(encodeSavedView(controller.view), view);
      }
    },
  );

  test(
    'only the tree clamps links and navigation at 64x on either backend',
    () async {
      expect(const PrecisionLadderPolicy().gpuRenderableCeilingZoom(_id), 64);
      for (final gpu in [false, true]) {
        controller.deepZoomBackend.value = gpu;
        expect(controller.maxZoom, 64);
        await open(_reported.replaceFirst('1.01844', '1000'));
        expect(encodeSavedView(controller.view), {..._camera, 'zoom': 64});
        controller.updateZoom(100);
        expect(controller.view.zoom, 64);
        controller.updateZoom(32);
        expect(controller.view.zoom, 32);
      }
      controller.selectModule(
        registry.byId('sculpture_sphereflake'),
        animate: false,
      );
      expect(controller.maxZoom, 1e12);
    },
  );
}
