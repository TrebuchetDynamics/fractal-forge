# Weierstrass Elliptic (`f0534_weierstrass_elliptic`)

Default opens at **(−1.2, 0), zoom 0.2**. The two conjugate lobes and the
smaller island to their left fit in the short side of the preview. This is
an escape-time **Laurent approximation**, not an evaluation of the full
periodic ℘ function:

`z ← 1/z² + (g₂/20)z² + (g₂/84)z⁴ + c`, starting at `z = 1.25`.

The old seed `0.1 + 0.1i` contributed `−50i` on the first step, well outside
the default bailout across the opening frame. The visible contours came from
coordinates, not successive escapes. The real seed keeps conjugate symmetry;
color now follows the escape orbit, independent of time. The unprefixed
`weierstrass_elliptic` still uses its original seed and shading.

| Link key (`p.` prefix) | Control | Default | Inclusive range | UI step |
| --- | --- | ---: | --- | ---: |
| `g2` | g₂ | 4 | −8 to 8, including zero | 0.1 |
| `iterations` | Iterations | 215 | 20 to 500, integer | 1 |
| `bailout` | Bailout | 4 | 2 to 8 | 0.1 |
| `colorScheme` | Color Scheme | 0 | 0 to 63, integer | 1 |

Values must be finite numbers. Steps are editor increments, not a rounding
rule for saves. A bad value fails before controller state changes. For example,
`p.g2=9` or `p.g2=NaN` reports `f0534_weierstrass_elliptic: g2 ∈ [-8, 8]`; correct it or
remove it to use 4. The [reported link](https://fractal.trebuchetdynamics.com/view?t=f0534_weierstrass_elliptic&z=0.9609527&x=-0.284821&y=0.353986&p.colorScheme=5)
therefore still loads 215 iterations, bailout 4, g₂ 4 and palette 5. Saved
cameras retain full precision; compact links retain their own encoded precision.

## Zoom audit

The [precision ladder](../../lib/features/renderer/policy/precision_ladder_policy.dart)
sets the GPU ceiling at **1e7** for this ID. It has only a highp float shader:
no double-float, perturbation or native CPU formula. `weierstrass_p` is a
different module. Auto Explore reports `precisionLimited` and normally reserves
8% headroom (9.2e6). The [input bound](../../lib/core/controllers/input/fractal_view_input_bounds.dart)
of 1e12 is **not** a detail guarantee. Adjacent float32 samples may coincide
even earlier depending on the center and pixel dimensions. Above the ceiling,
zoom out if detail stalls. Deeper rendering is deferred; neither input bounds
nor stored views change.

## Regression checks

Use [the pinned offline setup](../../CONTRIBUTING.md#common-offline-integration-gate).
The [module test](../../test/modules/weierstrass_elliptic_test.dart) checks
96 px spatial fingerprints at opening and at (−0.25, 0.35), zoom 2, with
byte-identical repeat renders. Run the time check separately from other tests:

```sh
timeout 600 flutter test --no-pub --concurrency=1 --dart-define=BENCHMARK_WEIERSTRASS=true \
  --plain-name 'default 192px' test/modules/weierstrass_elliptic_test.dart
```

The `weierstrass-render` job uses `ubuntu-24.04` and `fdroid/flutter.version`.
The same shader took [32,863 µs on AWS](https://github.com/TrebuchetDynamics/fractal-forge/actions/runs/51268502477/job/158367356487)
and [80,197 µs on Azure](https://github.com/TrebuchetDynamics/fractal-forge/actions/runs/51281171357/job/158408951048)
with the same runner image and SDK. Compare against the [frozen shader from the
first run](../../test/modules/fixtures/weierstrass_elliptic_baseline.frag) and
its fixed default uniforms **on the same worker**, not a different host's clock.
The baseline is test-only; do not update it alongside shader edits.

After three warmup pairs the test alternates 11 baseline and 11 candidate
192×192 frames. It fails when the candidate median exceeds **110% of the
baseline median**. Each sample includes shader instance creation through raw
RGBA readback and disposal, excluding compilation and program loading.
This measures `flutter_tester`, not interactive GPU frame rate.
