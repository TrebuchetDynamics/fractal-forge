# Shader Source and Optimization Notes

This document records current shader structure and evidence limits. It does not claim that every shader uses the same optimization or meets a fixed frame rate.

## Asset and uniform ownership

Flutter shader assets are declared under `flutter.shaders` in `pubspec.yaml`. The shader contribution workflow is in [`CONTRIBUTING.md`](../../../CONTRIBUTING.md).

Standard escape-time modules use the slot definitions in `lib/core/modules/builders/uniform_layout.dart` and the setter in `lib/core/modules/builders/escape_time/builder.dart`. Slots 0 through 9 hold shared values. Extra parameters start at slot 10. Ray-marched 3D modules share a frame/camera prefix through `setRaymarched3DFrameUniforms()`: time at slot 0, resolution at 1–2, pan target (`uMousePos`) at 3–4, zoom at 5, and rotation at 6–8. Module-specific 3D parameters follow that prefix. Mandelbrot double-float has its own layout. Do not reuse an index across shader families without checking its matching builder and shader declarations.

## Julia DE Glow (`julia_de`, #1054)

Before the fix the compact link loaded correctly, but a single float32 addition
combined the center and pixel offset. At `x = 0.09487666` adjacent float32
values are `2^-27` apart. At `1e7` zoom even a 64-pixel square samples every
`1.56e-9`, so several columns could start with exactly the same orbit. The
controller's generic `1e12` camera bound is **not** a rendering guarantee. The
precision policy lists `1e7` as the GPU ceiling. There is no Julia DE CPU tile
worker or reference-orbit fallback: this is one Flutter fragment shader.

The recurrence starts at the pixel, with fixed `c = -0.7 + 0.27i`, derivative
`1` and update `2z·der` (no `+1`). Bailout is a radius in `[2,8]`, tested
squared after each update. The editor allows 20–500 iterations and schemes
0–63. The shader stops at 500. The web/mobile viewer allows at most 160
(less in catalog smoke mode). At the reported URL, **none** of 64² pixel
centers escape in 160 steps at bailout 5.5; the first escape is step 191.
This explains a black preview even at `79.24149×`, well before sample collapse.

**Supported deep range: 64× through 10,000,000× inclusive.** Slots 10–11
carry the float32 center residual, 12–13 the high and low parts of the world
step per pixel, and 14 marks a truncated preview. The shader uses the same
double-single arithmetic as the Mandelbrot DF2 shader for the initial sample
and recurrence, not for shading. It rescales large derivatives before the
squared length can overflow. This is still a GPU approximation: long chaotic
orbits can differ near boundaries. Below 64× the original shader path runs.
Above the limit the viewer displays the ceiling instead of drawing. **Zoom
out** returns to the supported endpoint without rewriting the original preset.

Navigation no longer edits the saved iteration control. Deep draws use the
requested count subject to the existing platform budget. When that budget
cuts an orbit short, **Deep GPU preview** reports the iteration budget (e.g.
160/500 for the tagged link on web) and shows local stretch (log of
the derivative magnitude) in the selected palette for unresolved opaque
pixels. It does not claim an escape or fill transparent backgrounds. A full
render still uses the original DE glow, relief and interior rules. Load a
saved session for exact doubles; the compact link retains its own rounded
coordinates, as before.

[Regression check](../../../test/modules/julia_de_deep_zoom_test.dart): pinned
Linux Flutter 3.47.9 `flutter_tester`, 64², time zero. The default and Dragon
Relief RGBA checksums match `928ecb80`. The tagged session and compact link
repeat byte-for-byte. Against a separate binary64 evaluation of the same
formula and palette, no pixel in the saved frame and only one of 4096 in the
link frame differed by more than one channel unit. The 10,000,000× edge
fixture resolved 1,027 colors instead of two. The capped 160-step link preview
matched the binary64 stretch calculation within one channel unit. The test
pins all four raw RGBA frames by checksum. These checks do not guarantee
hardware GPU parity.

## Newton z⁵−1 at the saved zoom (#1051)

Before the change, the shared URL already loaded the requested camera and settings.
`newton_z5` uses the float32 shader, not the Mandelbrot double-float path, a
reference-orbit texture or a native CPU formula. The policy's `1e7` GPU ceiling
is not a detail guarantee. At `y = -0.4468967651` float32 spacing is `2^-25`;
at zoom `109864.2` a 384-pixel short side spans only `2.37e-8` per pixel.
Adding each offset directly to the center lost entire rows.

From zoom `1e4`, slots 11–13 carry the residual from a binary grid origin and
inverse zoom. The shader propagates the offset separately for up to seven
Newton steps, then returns to ordinary float32. This improves this region, not
the precision tier: rounding can still move fine basin boundaries or merge
samples at higher zoom. The shader caps work at 500 steps; web/mobile viewer
budgets still cap at 160 without changing the saved 500. Shallow views and
`newton_z5_nova` use the original path.

Linux Flutter 3.47.9 `flutter_tester`, `FractalCanvas` at time zero, 384²,
500 iterations, bailout 8, relaxation 1.76, scheme 22. Same worker, one warm-up
then median of seven draws through raw RGBA readback, with a +10% regression
budget chosen before measurement. These are raster-worker timings, not GPU FPS.
The [focused test](../../../test/modules/newton_z5_deep_zoom_test.dart) has the
exact camera inputs. Both deep frames went from 79 repeated row pairs and 14
black pixels to zero of each. SHA-256 values are for raw RGBA.

| Camera | Base `d9931962` → new (ms) | Base SHA-256 → new |
| --- | --- | --- |
| Saved doubles | 329.405 → 315.501 | `615bb73f9456321d2a48154c284969e08e0a07c8466f3d1f4da3f6e9445e3564` → `9c456d3c746f2467bbe71710946f91627604ae3ef59f5972b6cb59f5f9e04af2` |
| Compact URL | 332.884 → 309.032 | `615bb73f9456321d2a48154c284969e08e0a07c8466f3d1f4da3f6e9445e3564` → `8ba8849868b5f528b72e1ae9c37ebd39944de3b54bcf5bc3210e49aa0295186b` |
| Origin, zoom 1 | 141.598 → 142.113 | `2e07d00e50b8b0504879c09588f0e86bc08c7fdde36319502988301e4ad393be` unchanged |

## Coloring coverage

`test/shaders/smooth_coloring_family_coverage_test.dart` checks the following bounded source-level smooth-coloring cases (family labels follow the test):

| Family | Shader paths | Checked coloring form |
|---|---|---|
| Quadratic legacy | `shaders/legacy/escape_time/mandel_step_smooth.frag`, `shaders/legacy/escape_time/julia.frag`, `shaders/legacy/escape_time/burning_ship.frag` | Quadratic `log2(log2(|z|²))` correction; palette coordinate uses the smoothed iteration |
| Quadratic perturbation | `shaders/escape_time_family/core/escape_time_perturb_gpu.frag` | Quadratic correction from saved escaped `finalMag2` |
| Integer-power polynomial | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag`, `shaders/escape_time_family/polynomial_maps/druid_gpu.frag` | Degree-aware correction using the configured power for shared Multibrot, or degree 3 for Druid |
| Rational escape map | `shaders/escape_time_family/geometry_and_ifs/mcmullen_map_gpu.frag` | Degree-aware correction using its `nf` parameter |
| Quadratic Buffalo | `shaders/escape_time_family/families/buffalo/buffalo_gpu.frag` | Quadratic `log2(log2(|z|²))` correction |
| Powered Buffalo | `shaders/escape_time_family/families/buffalo/power_plane/buffalo_power_gpu.frag` | Configurable-power correction divides `log2(log2(mag2))` by `log2(max(power, 1.0001))` |
| Powered Celtic | `shaders/escape_time_family/families/celtic/power_plane/celtic_power_gpu.frag` | Configurable-power correction divides `log2(log2(mag2))` by `log2(max(power, 1.0001))` |
| Transcendental map | `shaders/escape_time_family/transcendental_maps/collatz_gpu.frag` | Escape-iteration correction `it - log2(log2(|z|²))`; palette coordinate uses the smoothed iteration |
| Feather map | `shaders/escape_time_family/julia_variants/feather_gpu.frag`, `shaders/escape_time_family/julia_variants/feather_julia_gpu.frag` | Degree-3 correction; normal-map palette coordinate uses the smoothed iteration |
| Shark Fin map | `shaders/escape_time_family/polynomial_maps/shark_fin_gpu.frag` | Quadratic correction; standard palette coordinate uses the smoothed iteration |
| Phoenix memory map | `shaders/escape_time_family/core/phoenix_gpu.frag` | Memory-term quadratic recurrence; escaped magnitude correction feeds the standard palette coordinate |

The regression asserts each listed shader's expected formula, its use in the escaped-pixel palette coordinate, and distinct inside-set output. These are bounded source assertions only, not visual or hardware-GPU qualification. In particular, the shared Multibrot case asserts the standard palette coordinate, not its normal-map branch.

The live catalog uses shared configurable-power shaders, not dedicated degree-specific assets:

| Module | Live shader binding | Default power |
|---|---|---|
| `multibrot3` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 3 |
| `multibrot4` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 4 |
| `multibrot5` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 5 |
| `multibrot6` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 6 |
| `multibrot7` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 7 |
| `multibrot8` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 8 |
| `multibrot9` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 9 |
| `multibrot10` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 10 |
| `multibrot11` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 11 |
| `multibrot12` | `shaders/escape_time_family/families/multibrot/integer_powers/multibrot3_gpu.frag` | 12 |
| `buffalo_cubic` | `shaders/escape_time_family/families/buffalo/power_plane/buffalo_power_gpu.frag` | 3 |

Catalog owners are `lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart` (d=3), `lib/core/modules/builders/escape_time_catalog/families/cellular_stochastic.dart` (d=4–5), `lib/core/modules/builders/escape_time_catalog/research_batches/batch_14_extensions.dart` (d=6–12), and `lib/core/modules/builders/escape_time_catalog/research_batches/mandlebrot_sfml_batch_1.dart` (Buffalo Cubic).

For Multibrot d=3–12, the shared shader computes `logZn = 0.5 * log(mag2)` and `smoothVal = float(it) + 1.0 - log(max(1e-12, logZn)) / log(max(1.001, abs(power)))`. The source regression checks that configurable formula once, not a separate source case for each degree. Buffalo Cubic defaults to power 3 in the shared powered-Buffalo shader; its checked formula is `smoothVal = float(it) - log2(log2(mag2)) / log2(max(power, 1.0001))`, not a dedicated cubic-source formula.

The separate higher-degree Multibrot fixture is numeric-only: for degrees 5–12 it checks the arithmetic example `iterations - log2(log2(magnitudeSquared)) / log2(degree)` changes the palette coordinate from raw iterations. These are not per-degree shader-source assertions and not rendered proof; the fixture does not read shader files or establish equivalence with the shared shader's formula. The separate Phoenix fixture does read its shader source and also checks a numeric palette example, but does not render pixels.

The integer-power inventory does not qualify the non-integer degree 1.5/2.5 variants or the negative-power map, even where they share a shader. Those parameter variants, the other shader families and unlisted shaders remain outside this bounded audit, so P1-3 is still open for a complete audit.

Do not apply one coloring formula to every recurrence without checking its iteration and magnitude values. Shader families can require different formulas.

## Sculptural surfaces

Mandelbulb (scheme 4) and Mandelbox (scheme 8) share a linear-light stone
material, a directional key, a soft fill, a neutral highlight, and distance fog.
Each shader converts to sRGB once. Edit `shaders/shared/surface_lighting.glsl`
and run `python3 scripts/sync_surface_lighting.py --write` to materialize the
shared block in the two entry shaders and the test fixture. The focused test
also guards block drift; a quoted local include is not needed.

On a Sculptural hit, AO adds exactly three evaluations of the module's own
unchanged distance estimator, at 2, 5, and 8 times the hit epsilon along the
existing normal. It clamps the sample contribution and falls back to full
visibility on a non-finite sample. Misses and the old materials do no extra DE
work; there are no shadow rays, texture reads, or new uniforms. This is a
source-level work count, not a frame-time measurement. The offline Skia tests
verify legacy pixels, hit/miss alpha, selector wrapping, and the light response.
Named hardware, GPU cost, and visual qualification are separate checks.

## Optimization evidence

Earlier versions of this document described global level-of-detail and branchless-palette optimizations, and included performance-improvement estimates. The current sources and retained test receipts do not support those statements as project-wide claims. This document does not report a controlled before/after shader performance result.

For source compatibility checks, run:

```bash
flutter test test/shaders/shader_web_compat_test.dart
flutter test test/modules/escape_time_shader_manifest_test.dart
```

For runtime behavior, use the device-specific checks in [`PERFORMANCE.md`](PERFORMANCE.md). For the broader Linux catalog audit and its limits, see [`LINUX_FRACTAL_AUDIT.md`](LINUX_FRACTAL_AUDIT.md).

A performance comparison must identify its device, GPU and driver, renderer, resolution, fractal, iteration or ray-step settings, and warm-up procedure. Compare runs made with the same settings. Do not report a software-rendered run as a hardware-GPU result.
