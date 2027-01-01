import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/modules/fractal_module.dart';
import 'package:flutter_fractals/features/renderer/policy/precision_ladder_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const policy = PrecisionLadderPolicy();

  test('Julia switches GPU paths at the physical pixel cutoff, not CPU', () {
    for (final (side, cutoff) in [(1280.0, 6553.6), (1024.0, 8192.0)]) {
      final ladder = PrecisionLadderHysteresis();
      for (final zoom in [
        6670.600121549806,
        cutoff - 1,
        cutoff,
        cutoff + 1,
        cutoff,
        cutoff - 1,
      ]) {
        final decision = ladder.update(
          moduleId: 'julia',
          dimension: FractalDimension.twoD,
          shortSidePixels: side,
          zoom: zoom,
        );
        expect(
          decision.renderPath,
          zoom < cutoff
              ? PrecisionLadderRenderPath.gpuFloat
              : PrecisionLadderRenderPath.gpuPerturbation,
          reason: 'short side $side, zoom $zoom',
        );
      }
    }
  });

  test(
    'anchored navigation stays on perturbation at the inclusive ceiling',
    () {
      for (final id in ['mandelbrot', 'julia', 'burning_ship']) {
        final ladder = PrecisionLadderHysteresis();
        for (final zoom in [1e30, 1e40, 1e60, 1e60]) {
          final decision = ladder.update(
            moduleId: id,
            dimension: FractalDimension.twoD,
            zoom: zoom,
            anchored: true,
          );
          expect(decision.usesPerturbationGpu, isTrue);
        }
        for (final (anchored, zoom, power) in [
          (false, 1e30, 2.0),
          (false, 1e60, 2.0),
          (true, 1.001e60, 2.0),
          if (id == 'burning_ship') (true, 1e60, 3.0),
        ]) {
          final decision = policy.decide(
            moduleId: id,
            dimension: FractalDimension.twoD,
            zoom: zoom,
            power: power,
            anchored: anchored,
          );
          expect(decision.usesCpuRenderer, isTrue);
        }
      }
    },
  );

  test('positive integer Multibrot powers only, without rounding', () {
    bool uses(String id, [double? power]) => policy
        .decide(
          moduleId: id,
          dimension: FractalDimension.twoD,
          zoom: 1e60,
          anchored: true,
          power: power,
        )
        .usesPerturbationGpu;
    expect(uses('multibrot8'), isTrue);
    for (final degree in [6.0, 7.0, 12.0, 13.0, 19.0, 20.0]) {
      expect(uses('multibrot6', degree), isTrue);
    }
    for (final invalid in [
      -6.0,
      5.0,
      6.999999999999999,
      7.000000000000001,
      7.05,
      21.0,
    ]) {
      expect(uses('multibrot6', invalid), isFalse);
      expect(uses('f0094_multibrot_z_19', invalid), isTrue);
    }
    for (final id in [
      'multibrot_15',
      'multibrot_25',
      'f0105_inverse_multibrot_d_5',
    ]) {
      expect(uses(id, 6), isFalse);
    }
  });

  test('registered presets route anchored frames to the inclusive ceiling', () {
    final registry = ModuleRegistry();
    for (final id in [
      ...kPerturbableEscapeTimeIds,
      ...kJuliaVariantSpecs.keys,
    ]) {
      final module = registry.byId(id);
      final params = module.defaultPreset.params;
      final power = (params['power'] as num?)?.toDouble() ?? 2;
      expect(
        policy.gpuRenderableCeilingZoom(id, anchored: true, power: power),
        1e60,
        reason: id,
      );
      for (final zoom in [1e13, 1e20, 1e30, 1e60]) {
        expect(
          policy
              .decide(
                moduleId: id,
                dimension: FractalDimension.twoD,
                zoom: zoom,
                power: power,
                anchored: true,
              )
              .usesPerturbationGpu,
          isTrue,
          reason: id,
        );
        if (params.containsKey('power')) {
          final control = module.parameters.singleWhere((p) => p.id == 'power');
          expect(
            policy
                .decide(
                  moduleId: id,
                  dimension: FractalDimension.twoD,
                  zoom: zoom,
                  power: 7.05,
                  anchored: true,
                )
                .usesPerturbationGpu,
            control.min == control.max,
            reason: id,
          );
        }
      }
    }
  });

  group('PrecisionLadderPolicy.gpuRenderableCeilingZoom', () {
    test('uses the perturbation ceiling for perturbation-capable modules', () {
      // Perturbation extends the GPU range well past the stale float32
      // CPU-fallback threshold (1e9), so the ceiling must reflect that.
      expect(policy.gpuRenderableCeilingZoom('mandelbrot'), 1e30);
      expect(policy.gpuRenderableCeilingZoom('julia'), greaterThan(1e12));
      expect(
          policy.gpuRenderableCeilingZoom('burning_ship'), greaterThan(1e12));
    });

    test('uses the float32 threshold for non-perturbable modules', () {
      // Unlisted modules keep the conservative GPU exploration cap (1e7), but
      // are not labeled CPU Precision without a native CPU formula.
      expect(policy.gpuRenderableCeilingZoom('some_unknown_module'), 1e7);
    });
  });

  group('PrecisionLadderPolicy.scaledGpuIterations', () {
    test('raises only the perturbation budget', () {
      for (final path in PrecisionLadderRenderPath.values) {
        expect(
          policy.scaledGpuIterations(
            baseIterations: 3000,
            zoom: 1e29,
            renderPath: path,
          ),
          path == PrecisionLadderRenderPath.gpuPerturbation ? 10000 : 2000,
        );
      }
    });

    test('exposes realtime GPU iteration scaling through the ladder seam', () {
      expect(policy.scaledGpuIterations(baseIterations: 256, zoom: 1), 256);
      expect(policy.scaledGpuIterations(baseIterations: 256, zoom: 0.5), 256);
      expect(
        policy.scaledGpuIterations(baseIterations: 256, zoom: 1e6),
        greaterThan(256),
      );
      expect(policy.scaledGpuIterations(baseIterations: 1, zoom: 1), 4);
      expect(
        policy.scaledGpuIterations(baseIterations: 5000, zoom: 1e30),
        2000,
      );
      expect(
        policy.scaledGpuIterations(baseIterations: 256, zoom: double.nan),
        256,
      );
      expect(
        policy.scaledGpuIterations(
          baseIterations: 256,
          zoom: double.infinity,
        ),
        2000,
      );
      expect(
        policy.scaledGpuIterations(
          baseIterations: 256,
          zoom: double.negativeInfinity,
        ),
        256,
      );
    });
  });

  group('PrecisionLadderPolicy', () {
    test('keeps ordinary 2D zoom on realtime GPU', () {
      final decision = policy.decide(
        moduleId: 'mandelbrot',
        dimension: FractalDimension.twoD,
        zoom: 1.0,
      );

      expect(decision.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(decision.tier, PrecisionLadderTier.realtimeGpu);
      expect(decision.statusLabel, 'GPU');
      expect(decision.showPrecisionIndicator, isFalse);
    });

    test(
      'keeps Mandelbrot on double-float GPU just below the perturbation band',
      () {
        final low = policy.decide(
          moduleId: 'mandelbrot',
          dimension: FractalDimension.twoD,
          zoom: 9999,
        );
        final df2 = policy.decide(
          moduleId: 'mandelbrot',
          dimension: FractalDimension.twoD,
          zoom: 9.9e9,
        );
        final cpu = policy.decide(
          moduleId: 'mandelbrot',
          dimension: FractalDimension.twoD,
          zoom: 1e30,
        );

        expect(low.renderPath, PrecisionLadderRenderPath.gpuFloat);
        expect(df2.renderPath, PrecisionLadderRenderPath.gpuDoubleFloat);
        expect(df2.tier, PrecisionLadderTier.extendedGpu);
        expect(df2.exactness, PrecisionLadderExactness.extendedGpuPreview);
        expect(df2.statusLabel, 'Deep GPU preview');
        expect(df2.debugRendererLabel, 'GPU-DF2');
        expect(cpu.renderPath, PrecisionLadderRenderPath.cpu);
      },
    );

    test(
      'routes perturbation-capable modules through extended GPU preview',
      () {
        for (final moduleId in ['julia', 'burning_ship', 'phoenix']) {
          final decision = policy.decide(
            moduleId: moduleId,
            dimension: FractalDimension.twoD,
            zoom: 1e10,
          );

          expect(
            decision.renderPath,
            PrecisionLadderRenderPath.gpuPerturbation,
            reason: moduleId,
          );
          expect(decision.tier, PrecisionLadderTier.extendedGpu);
          expect(
            decision.exactness,
            PrecisionLadderExactness.extendedGpuPreview,
          );
          expect(decision.statusLabel, 'Deep GPU preview');
          expect(decision.usesCpuRenderer, isFalse);
        }
      },
    );

    test('keeps non-2D modules on GPU regardless of deep zoom threshold', () {
      final decision = policy.decide(
        moduleId: 'mandelbulb',
        dimension: FractalDimension.threeD,
        zoom: 1e40,
      );

      expect(decision.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(decision.usesCpuRenderer, isFalse);
    });

    test('can expose CPU fallback pending before hysteresis activates', () {
      final decision = policy.decide(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 1e6,
        cpuFallbackActive: false,
      );

      expect(decision.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(decision.cpuFallbackPending, isTrue);
      expect(decision.statusLabel, 'Precision pending');
      expect(decision.showPrecisionIndicator, isTrue);
    });

    test('does not label synthetic CPU fallback as CPU Precision', () {
      final decision = policy.decide(
        moduleId: 'unknown_fractal',
        dimension: FractalDimension.twoD,
        zoom: 1e9,
      );

      expect(decision.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(decision.exactness, PrecisionLadderExactness.approximate);
      expect(decision.statusLabel, 'GPU');
      expect(decision.showPrecisionIndicator, isFalse);
    });

    test('keeps curated synthetic previews off the CPU Precision path', () {
      for (final moduleId in ['sierpinski_triangle', 'aizawa']) {
        final decision = policy.decide(
          moduleId: moduleId,
          dimension: FractalDimension.twoD,
          zoom: 1e9,
        );

        expect(decision.renderPath, PrecisionLadderRenderPath.gpuFloat,
            reason: moduleId);
        expect(decision.exactness, PrecisionLadderExactness.approximate,
            reason: moduleId);
        expect(decision.cpuFallbackPending, isFalse, reason: moduleId);
      }
    });

    test('commits native non-extended deep zoom to CPU when fallback is active',
        () {
      final below = policy.decide(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 9.9e4,
      );
      final decision = policy.decide(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 1e6,
      );

      expect(below.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(decision.renderPath, PrecisionLadderRenderPath.cpu);
      expect(decision.tier, PrecisionLadderTier.precisionRefine);
      expect(decision.exactness, PrecisionLadderExactness.cpuPrecision);
      expect(decision.statusLabel, 'CPU Precision');
    });
  });

  group('PrecisionLadderHysteresisState', () {
    test('exposes replayable streak transitions', () {
      const initial = PrecisionLadderHysteresisState.initial();

      final first = initial.next(
        nextModuleId: 'julia',
        overThreshold: true,
        activationFrames: 2,
      );
      final second = first.next(
        nextModuleId: 'julia',
        overThreshold: true,
        activationFrames: 2,
      );
      final resetByZoomOut = second.next(
        nextModuleId: 'julia',
        overThreshold: false,
        activationFrames: 2,
      );
      final resetByModule = first.next(
        nextModuleId: 'mandelbrot',
        overThreshold: true,
        activationFrames: 2,
      );

      expect(first.moduleId, 'julia');
      expect(first.aboveThresholdCount, 1);
      expect(first.cpuActive, isFalse);
      expect(second.aboveThresholdCount, 2);
      expect(second.cpuActive, isTrue);
      expect(resetByZoomOut.aboveThresholdCount, 0);
      expect(resetByZoomOut.cpuActive, isFalse);
      expect(resetByModule.moduleId, 'mandelbrot');
      expect(resetByModule.aboveThresholdCount, 1);
      expect(resetByModule.cpuActive, isFalse);
    });
  });

  group('PrecisionLadderHysteresis', () {
    test('delays CPU path but does not delay extended GPU preview', () {
      final hysteresis = PrecisionLadderHysteresis(policy: policy);

      final perturb = hysteresis.update(
        moduleId: 'mandelbrot',
        dimension: FractalDimension.twoD,
        zoom: 1e10,
      );

      expect(perturb.renderPath, PrecisionLadderRenderPath.gpuPerturbation);
      expect(hysteresis.state.aboveThresholdCount, 0);

      final firstCpu = hysteresis.update(
        moduleId: 'mandelbrot',
        dimension: FractalDimension.twoD,
        zoom: 1e30,
      );
      final secondCpu = hysteresis.update(
        moduleId: 'mandelbrot',
        dimension: FractalDimension.twoD,
        zoom: 1e30,
      );

      expect(firstCpu.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(firstCpu.cpuFallbackPending, isTrue);
      expect(secondCpu.renderPath, PrecisionLadderRenderPath.cpu);
    });

    test('resets CPU activation when module changes', () {
      final hysteresis = PrecisionLadderHysteresis(policy: policy);

      hysteresis.update(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 1e6,
      );
      hysteresis.update(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 1e6,
      );

      final changed = hysteresis.update(
        moduleId: 'householder',
        dimension: FractalDimension.twoD,
        zoom: 1e9,
      );

      expect(changed.renderPath, PrecisionLadderRenderPath.gpuFloat);
      expect(changed.cpuFallbackPending, isTrue);
      expect(hysteresis.state.aboveThresholdCount, 1);
    });

    test('drops CPU activation below threshold and after reset', () {
      final hysteresis = PrecisionLadderHysteresis(policy: policy);

      hysteresis.update(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 1e6,
      );
      expect(
        hysteresis
            .update(
              moduleId: 'weierstrass_p',
              dimension: FractalDimension.twoD,
              zoom: 1e6,
            )
            .renderPath,
        PrecisionLadderRenderPath.cpu,
      );
      expect(
        hysteresis
            .update(
              moduleId: 'weierstrass_p',
              dimension: FractalDimension.twoD,
              zoom: 1,
            )
            .renderPath,
        PrecisionLadderRenderPath.gpuFloat,
      );

      hysteresis.update(
        moduleId: 'weierstrass_p',
        dimension: FractalDimension.twoD,
        zoom: 1e6,
      );
      hysteresis.reset();
      expect(
        hysteresis
            .update(
              moduleId: 'weierstrass_p',
              dimension: FractalDimension.twoD,
              zoom: 1e6,
            )
            .renderPath,
        PrecisionLadderRenderPath.gpuFloat,
      );
    });
  });
}
