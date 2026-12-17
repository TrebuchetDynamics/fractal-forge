import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_fractals/core/models/fractal_preset.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/modules/attractor_trajectory.dart';
import 'package:flutter_fractals/core/modules/fractal_mathematics.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/catalog/data/catalog_repository.dart';
import 'package:flutter_fractals/features/controls/module_control_sections.dart';
import 'package:flutter_fractals/features/fourier/services/fourier_offscreen_renderer.dart';
import 'package:flutter_fractals/features/renderer/models/fractal_render_snapshot.dart';
import 'package:flutter_fractals/features/renderer/widgets/canvas/attractor_trajectory_canvas.dart';
import 'package:flutter_fractals/features/renderer/widgets/renderer/fractal_renderer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import '../helpers/fractal_controller_widget_harness.dart';

// Independent 48-digit decimal RK4, rounded only when printing these fixtures.
const _firstTen = {
  'lorenz_3d': [
    [1.01256719107361, 1.25991779894527, 0.98489097179161],
    [1.04882370970896, 1.52399713132260, 0.97311421987649],
    [1.10720885429566, 1.79830988974214, 0.96515895130006],
    [1.18686801666035, 2.08854014220616, 0.96173722491043],
    [1.28755705725791, 2.40015446366814, 0.96380606381976],
    [1.40957065810419, 2.73854561374714, 0.97260816988992],
    [1.55369006169538, 3.10915396848756, 0.98973112227545],
    [1.72114638045300, 3.51756945516650, 1.01718652383837],
    [1.91359620329168, 3.96961500980922, 1.05751185539300],
    [2.13310654329364, 4.47141064787195, 1.11389891846872],
  ],
  'rossler_3d': [
    [0.98016212926380, 1.01191248431442, 0.95594611226827],
    [0.96063724879953, 1.02365182018113, 0.91373938606725],
    [0.94140893833195, 1.03522071130355, 0.87331337679431],
    [0.92246140800567, 1.04662170559679, 0.83460320129746],
    [0.90377948410960, 1.05785720111515, 0.79754557417616],
    [0.88534859442458, 1.06892945184673, 0.76207883523938],
    [0.86715475328010, 1.07984057337137, 0.72814296893421],
    [0.84918454639765, 1.09059254837922, 0.69567961650825],
    [0.83142511559145, 1.10118723204787, 0.66463208161858],
    [0.81386414338992, 1.11162635727669, 0.63494533005249],
  ],
};

void main() {
  for (final id in _firstTen.keys) {
    test('$id has exactly 8192 bounded post-steps, starting at step one', () {
      final settings = OrbitTrajectorySettings.defaultsFor(id);
      expect(settings.toJson()['seed'], [1, 1, 1]);
      expect(settings.burnInSteps, 0);
      expect(settings.stepSize, .01);
      final samples = AttractorTrajectoryModel.generate(settings).points;
      expect(samples, hasLength(8192));
      expect(samples.every((p) => p.isFinite && p.length < 60), isTrue);
      for (final (i, expected) in _firstTen[id]!.indexed) {
        final p = samples[i];
        for (final (axis, value) in [p.x, p.y, p.z].indexed) {
          expect(
            value,
            closeTo(expected[axis], 1e-9),
            reason: 'step ${i + 1} axis $axis',
          );
        }
      }
    });

    testWidgets(
      '$id thumbnail, drag, accessible rotation, reset and frozen export',
      (tester) async {
        final h = FractalControllerWidgetHarness();
        addTearDown(h.dispose);
        final module = CatalogRepository.fromRegistry(
          h.registry,
        ).exploreEntries.singleWhere((e) => e.module.id == id).module;
        expect(module.dimension, FractalDimension.threeD);
        expect(module.shaderAsset, isEmpty);
        final math = FractalMathematics.forModule(module);
        final formula = math.formula(module.defaultPreset.params);
        expect(
          formula,
          contains(id == 'lorenz_3d' ? '10(y-x)' : '0.2+z(x-5.7)'),
        );
        expect(formula, contains('samples=8192'));
        expect(formula, contains('Rotatable 3D orbit'));
        final controller = h.controller..selectModule(module, animate: false);
        final key = GlobalKey();
        final sink = FractalRenderSnapshotSink();
        Widget render(bool interactive) => h.wrapScaffold(
          Column(
            children: [
              SizedBox.square(
                dimension: 256,
                child: FractalRenderer(
                  boundaryKey: key,
                  renderSnapshotSink: sink,
                  gesturesEnabled: interactive,
                  animationEnabled: false,
                  showRendererIndicator: false,
                ),
              ),
              if (interactive) Builder(builder: moduleControlSections[id]!),
            ],
          ),
        );
        Future<Uint8List> pixels() async => (await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final data = await image.toByteData();
          image.dispose();
          return Uint8List.sublistView(data!);
        }))!;
        AttractorTrajectory painted() =>
            (tester
                        .widget<CustomPaint>(
                          find.byKey(const Key('attractorTrajectoryRendered')),
                        )
                        .painter!
                    as AttractorTrajectoryPainter)
                .trajectory;
        await tester.pumpWidget(render(false));
        await tester.pumpAndSettle();
        final orbit = painted();
        final initial = await pixels();
        expect(
          initial.where((v) => v > 30 && v < 255).length,
          greaterThan(1000),
        );
        await tester.pumpWidget(render(true));
        final surface = find.byType(AttractorTrajectoryCanvas);
        const delta = Offset(55, -35);
        controller.setRotationLocked(true);
        await tester.drag(surface, delta);
        await tester.pumpAndSettle();
        expect(controller.view.rotation, module.defaultPreset.view.rotation);
        expect(await pixels(), initial);
        controller.setRotationLocked(false);
        await tester.drag(surface, delta);
        await tester.pumpAndSettle();
        expect(
          controller.view.rotation,
          isNot(module.defaultPreset.view.rotation),
        );
        final dragged = await pixels();
        expect(dragged, isNot(initial));
        await tester.pump();
        final slider = tester.getSemantics(
          find.bySemanticsLabel('XY rotation'),
        );
        slider.owner!.performAction(slider.id, SemanticsAction.increase);
        await tester.pumpAndSettle();
        final adjusted = await pixels();
        expect(adjusted, isNot(dragged));
        expect(painted(), same(orbit));
        final frozen = sink.snapshot!;
        final preset = FractalPreset.fromJson(
          module.defaultPreset.copyWith(view: controller.view).toJson(),
        );
        controller.resetView(viewport: const Size(300, 600));
        await tester.pumpAndSettle();
        expect(await pixels(), initial);
        await tester.runAsync(() async {
          final painter = AttractorTrajectoryPainter.frozen(frozen);
          expect(painter.trajectory, same(orbit));
          final png = img.decodePng(await painter.png(256, 256))!;
          expect(png.getBytes(order: img.ChannelOrder.rgba), adjusted);
          final image = await FourierOffscreenRenderer().render(
            snapshot: frozen,
            width: 256,
            height: 256,
          );
          expect(Uint8List.sublistView((await image.toByteData())!), adjusted);
          image.dispose();
        });
        await controller.applyPreset(preset);
        await tester.pumpAndSettle();
        expect(await pixels(), adjusted);
        expect(painted(), same(orbit));

        // Switching from controls to a horizontal drag must not snap the pitch.
        final sliders = find.byType(Slider);
        final pitch = tester.widget<Slider>(sliders.first);
        pitch.onChanged!(pitch.max);
        await tester.pumpAndSettle();
        final tilt = controller.view.rotation.x;
        await tester.drag(surface, const Offset(55, 0));
        await tester.pumpAndSettle();
        expect(controller.view.rotation.x, closeTo(tilt, 1e-12));
        expect(painted(), same(orbit));

        // At +180 the slider must stay at the end the user just selected.
        final roll = tester.widget<Slider>(sliders.last);
        roll.onChanged!(roll.max);
        await tester.pumpAndSettle();
        expect(tester.widget<Slider>(sliders.last).value, roll.max);
      },
    );
  }

  testWidgets(
    'pending orbits cannot replace another system or publish after disposal',
    (tester) async {
      final completed = <String>[];
      Widget canvas(String id) => MaterialApp(
        home: AttractorTrajectoryCanvas(
          settings: OrbitTrajectorySettings.defaultsFor(
            id,
          ).copyWith(retainedSteps: 8000),
          view: FractalViewState.initial(),
          colorScheme: 0,
          transparentBackground: false,
          onGenerationComplete: (_, _) => completed.add(id),
        ),
      );
      await tester.pumpWidget(canvas('lorenz_3d'));
      await tester.pumpWidget(canvas('rossler_3d'));
      await tester.pumpAndSettle();
      expect(completed, ['rossler_3d']);
      await tester.pumpWidget(canvas('lorenz_3d'));
      expect(
        find.byKey(const Key('attractorTrajectoryRendered')),
        findsNothing,
      );
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(completed, ['rossler_3d']);
    },
  );

  test('saved planar cameras keep their IDs, angles and projection', () {
    final registry = ModuleRegistry();
    for (final id in [
      'lorenz_2d',
      'rossler_2d',
      'four_wing',
      'thomas_attractor',
    ]) {
      final module = registry.byId(id);
      expect(module.dimension, FractalDimension.twoD);
      final json = module.defaultPreset.toJson();
      (json['view'] as Map)['rotZ'] = .4;
      final preset = FractalPreset.fromJson(json);
      expect(preset.moduleId, id);
      expect(preset.view.rotation.z, .4);
      final settings = preset.view.trajectory;
      if (id == 'rossler_2d') {
        expect(settings, isNull);
        continue;
      }
      expect(
        settings!.projection.name,
        id == 'thomas_attractor' ? 'thomasOblique' : 'xz',
      );
      expect((settings.burnInSteps, settings.retainedSteps), (5000, 20000));
    }
  });
}
