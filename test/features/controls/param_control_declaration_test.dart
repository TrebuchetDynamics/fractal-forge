import 'package:flutter_fractals/core/models/fractal_parameter.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/features/controls/module_control_sections.dart';
import 'package:flutter_test/flutter_test.dart';

/// Control surfaces render `FractalParameter.resolvedControl`, so the schema
/// must stay the only place that decides which widget a parameter gets.
void main() {
  group('FractalParameter.resolvedControl', () {
    FractalParameter param(FractalParamType type, {FractalParamControl? control}) {
      return FractalParameter(
        id: 'p',
        label: (_) => 'p',
        type: type,
        min: 0,
        max: 1,
        step: 1,
        defaultValue: switch (type) {
          FractalParamType.float => 0.0,
          FractalParamType.integer => 0,
          FractalParamType.enumeration => 0,
          FractalParamType.decimalInteger => '0',
          FractalParamType.turnRule => 'RL',
          FractalParamType.boolean => false,
        },
        control: control,
      );
    }

    test('derives the control from the type when none is declared', () {
      expect(param(FractalParamType.float).resolvedControl,
          FractalParamControl.slider);
      expect(param(FractalParamType.integer).resolvedControl,
          FractalParamControl.slider);
      expect(param(FractalParamType.enumeration).resolvedControl,
          FractalParamControl.chips);
      expect(param(FractalParamType.boolean).resolvedControl,
          FractalParamControl.toggle);
      expect(param(FractalParamType.decimalInteger).resolvedControl,
          FractalParamControl.prime);
    });

    test('a declared control wins over the type default', () {
      expect(
        param(FractalParamType.integer, control: FractalParamControl.color)
            .resolvedControl,
        FractalParamControl.color,
      );
    });
  });

  group('module declarations stay compatible with their values', () {
    final registry = ModuleRegistry();

    test('each declared control matches the stored value type', () {
      for (final module in registry.modules) {
        for (final parameter in module.parameters) {
          final reason = '${module.id}.${parameter.id} '
              '(${parameter.type.name} -> ${parameter.resolvedControl.name})';
          switch (parameter.resolvedControl) {
            case FractalParamControl.slider:
              expect(
                parameter.type,
                anyOf(FractalParamType.float, FractalParamType.integer),
                reason: reason,
              );
            case FractalParamControl.chips:
              expect(parameter.type, FractalParamType.enumeration,
                  reason: reason);
            case FractalParamControl.toggle:
              expect(parameter.type, FractalParamType.boolean, reason: reason);
            case FractalParamControl.prime:
              expect(parameter.type, FractalParamType.decimalInteger,
                  reason: reason);
            case FractalParamControl.turnRule:
              expect(parameter.type, FractalParamType.turnRule, reason: reason);
            case FractalParamControl.color:
              expect(parameter.type, FractalParamType.integer, reason: reason);
          }
        }
      }
    });

    test('number walls declare their colours and prime editor', () {
      final wall = registry.byId('number_wall');
      final controls = {
        for (final parameter in wall.parameters)
          parameter.id: parameter.resolvedControl,
      };
      for (final id in const ['foregroundColor', 'zeroColor', 'backgroundColor']) {
        expect(controls[id], FractalParamControl.color, reason: id);
      }
      expect(controls['prime'], FractalParamControl.prime);
    });

    test('no other module claims the colour swatch', () {
      final colourOwners = {
        for (final module in registry.modules)
          for (final parameter in module.parameters)
            if (parameter.resolvedControl == FractalParamControl.color)
              module.id,
      };
      expect(colourOwners, {'number_wall'});
    });

    test('Mandelbrot, Threeply and the finite lattice retain a hidden bailout value',
        () {
      final hidden = {
        for (final module in registry.modules)
          for (final parameter in module.parameters)
            if (!parameter.showInControls) '${module.id}.${parameter.id}',
      };
      expect(hidden, {'mandelbrot.bailout', 'threeply.bailout', 'coupled_logistic_map_lattice.bailout'});
      final aggregate = registry.byId('dla_3d');
      expect({for (final p in aggregate.parameters.where((p) => p.showInControls))
        p.id: (p.resolvedControl, p.min, p.max, p.step, p.defaultValue)}, {
        'seed': (FractalParamControl.slider, 0, 9999, 1, 19),
        'sites': (FractalParamControl.slider, 1, 256, 1, 256),
        'budget': (FractalParamControl.slider, 1, 1000000, 1, 1000000),
      });
      final lattice = registry.byId('coupled_logistic_map_lattice');
      final epsilon = registry.byId('henon_recurrence').parameters.single;
      expect((epsilon.id, epsilon.resolvedControl, epsilon.min, epsilon.max,
          epsilon.step, epsilon.defaultValue),
          ('epsilon', FractalParamControl.slider, 0, 2, .01, .1));
      expect({for (final p in lattice.parameters.where((p) => p.showInControls))
        p.id: (p.resolvedControl, p.min, p.max, p.step, p.defaultValue)}, {
        'iterations': (FractalParamControl.slider, 1, 160, 1, 160),
        'r': (FractalParamControl.slider, 0, 4, .05, 3.9),
        'coupling': (FractalParamControl.slider, 0, 1, .01, .18),
        'colorScheme': (FractalParamControl.chips, 0, 63, 1, 0),
      });

      for (final id in ['mandelbrot', 'threeply']) {
        final module = registry.byId(id);
        final bailout = module.parameters.singleWhere((p) => p.id == 'bailout');
        expect(bailout.min, 2.0);
        expect(bailout.max, 8.0);
        expect(bailout.defaultValue, 4.0);
        expect(module.defaultPreset.params['bailout'], 4.0);
      }
    });

    test('the 3D orbits share camera, palette and trace length controls', () {
      for (final id in ['lorenz_3d', 'rossler_3d']) {
        expect(
          [
            for (final p in registry.byId(id).parameters)
              (p.id, p.resolvedControl, p.min, p.max, p.step, p.defaultValue),
          ],
          [
            ('colorScheme', FractalParamControl.chips, 0, 3, 1, 0),
            ('traceBands', FractalParamControl.slider, 8, 64, 1, 64),
          ],
          reason: id,
        );
        expect(moduleControlSections[id], isNotNull);
      }
      expect(moduleControlSections['lorenz_3d'], moduleControlSections['rossler_3d']);
    });

    test('Canvas modules can replace shared effect controls', () {
      final hiding = {
        for (final module in registry.modules)
          if (module.hidesEffectControls) module.id,
      };
      expect(hiding, {
        'number_wall',
        'coupled_logistic_map_lattice', 'langton_ant',
        'epicycles',
        'tesseract',
        'feedback_loop', 'sle_trace', 'fk_random_cluster', 'self_similar_measure', 'poisson_voronoi_crossing', 'uniform_spanning_tree', 'double_dimer', 'henon_recurrence', 'dla_3d',
      });
    });
  });
}
