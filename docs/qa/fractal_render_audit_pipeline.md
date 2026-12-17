# Fractal render audit pipeline

Use the GPU thumbnail integration test as the catalog-wide render-health pipeline. It renders every non-diagnostic catalog entry that a player can open in Explore by default (hidden legacy identities, such as the Burning Ship degree copies, are not selected), records load/render/capture timings, captures a PNG, writes objective image metrics, and runs cheap CPU/reference math oracles where stable known points exist.

## Run

```bash
# Fast smoke: first 5 fractals
CATALOG_THUMB_LIMIT=5 scripts/run_fractal_render_audit.sh

# Full catalog audit: every non-diagnostic catalog fractal.
# The wrapper forces real GPU rendering and merges isolated batches.
scripts/run_fractal_render_audit.sh

# Tune batch size or re-enable direct FragmentProgram preflight timing when diagnosing shader loading itself
CATALOG_AUDIT_BATCH_SIZE=10 scripts/run_fractal_render_audit.sh
CATALOG_SKIP_SHADER_PREFLIGHT=false scripts/run_fractal_render_audit.sh

# Fail the run on crashes or image-health warnings
STRICT_CATALOG_THUMBS=true scripts/run_fractal_render_audit.sh

# Measure figure coverage for these four default views on a transparent background.
CATALOG_THUMB_TRANSPARENT_BG=true CATALOG_THUMB_USE_MODULE_DEFAULTS=true \
  CATALOG_THUMB_ONLY=hilbert_curve,peano_curve,dragon_curve,rauzy_fractal \
  timeout 900 scripts/run_fractal_render_audit.sh

# Measure figure coverage on a transparent background for the six IFS sets.
GDK_BACKEND=x11 CATALOG_THUMB_TRANSPARENT_BG=true CATALOG_THUMB_USE_MODULE_DEFAULTS=true \
  CATALOG_THUMB_ONLY=cantor_dust,vicsek_fractal,greek_cross_fractal,hexaflake,pentaflake,sierpinski_tetrahedron \
  timeout 900 dbus-run-session -- xvfb-run -a -s "-screen 0 1280x720x24" scripts/run_fractal_render_audit.sh

# Equivalent raw Flutter command
flutter test integration_test/catalog/generate_gpu_thumbnails_test.dart \
  -d linux \
  --dart-define=FORCE_GPU_RENDER=true
```

On a host without a display, run the wrapper under Xvfb on a private session bus:

```bash
dbus-run-session -- xvfb-run -a -s "-screen 0 1280x720x24" scripts/run_fractal_render_audit.sh
```

Add `CATALOG_THUMB_USE_MODULE_DEFAULTS=true` to capture each module's default colours and view instead of the seeded colour scheme.

## Output

Desktop output is written to:

```text
build/test_output/catalog_thumbs_seeded/thumbnail_report.json
```

Important report fields:

- `selectedCount` — number of fractals selected for the run.
- `isolatedBatches` / `batchSize` / `batchReports[]` — present when the wrapper merged multiple Flutter test processes.
- `performance[].shaderLoadMode` — `renderer-warmup` by default; `preflight` when `CATALOG_SKIP_SHADER_PREFLIGHT=false`.
- `generated[]` / `failed[]` / `skipped[]` — per-fractal status.
- `performance[]` — `shaderLoadMs`, `moduleSelectMs`, `renderWarmupMs`, `captureMs`, `totalMs`, frame timing stats.
- `transparentBackground` — whether the audit requested a transparent backdrop. For shaders that honour it, `renderMetrics[].nonTransparentRatio` measures figure coverage. Omit `CATALOG_THUMB_TRANSPARENT_BG` for the normal opaque health verdict.
- `renderMetrics[]` — `blackPixelRatio`, `nonBlackPixelRatio`, `transparentPixelRatio`, `nonTransparentRatio`, `uniqueRgbColors`, `luminanceStdDev`, `dominantColorRatio`, `verdict`, `warnings`.
- `renderHealthSummary` — pass/all-black/mostly-black/transparent/flat/low-color/blank counts plus thresholds.
- `mathOracle[]` — per-fractal CPU/reference known-point checks and `verdict` (`pass`, `fail`, or `skipped`).
- `mathOracleSummary` — pass/fail/skipped counts for the selected run.
- `generated[].mathVerdict` — shortcut field for triage tables.

A frame with `blackPixelRatio` of 0.999 or more gets the verdict `all-black`, even when a few coloured pixels remain. Epicycles is captured with its animation stopped, so that the export comparison uses the same frame.

Use `blackPixelRatio`, render `verdict`, and `mathVerdict` to prioritize broken or mathematically suspect fractals before deeper shader debugging. Unsupported formulas intentionally report `skipped`; add a known-point oracle only when the expected math is stable.

## Checking the four default figures

With `CATALOG_THUMB_TRANSPARENT_BG=true`, `renderMetrics[].nonTransparentRatio` measures figure coverage for these shaders. Coverage alone cannot identify a curve. Compare the shape against these 1280×720 Linux viewer captures:

- [Hilbert Curve](ifs-curves-778/hilbert_curve.png) fills a square with a continuous path of nested right-angle turns.
- [Peano Curve](ifs-curves-778/peano_curve.png) snakes through nine square regions in alternating directions.
- [Dragon Curve](ifs-curves-778/dragon_curve.png) folds a rounded line into two lobes, from pink on the left to orange on the right.
- [Rauzy Fractal](ifs-curves-778/rauzy_fractal.png) shows the three parts of the tile as adjoining groups of pink, blue and green discs.

## IFS default views (#777)

The links show the 1280×720 Linux app after opening each entry from Explore. Coverage is `nonTransparentRatio` from separate 96×96 transparent audits under Xvfb, before and after the shader and framing changes. The baseline used the same audit switch with the original shaders and views. All six opaque defaults passed. The transparent audit flags coverage below 0.05 as `transparent`; the target for these sets is 0.03–0.85.

| Default capture | Before | After | Visible figure |
| --- | ---: | ---: | --- |
| [Cantor Dust](ifs-777/cantor_dust.png) | 0.0001 | 0.0694 | Four square clusters repeat in the corners of each larger square. |
| [Vicsek Fractal](ifs-777/vicsek_fractal.png) | 0.0101 | 0.0563 | Five smaller X shapes form a larger X. |
| [Greek Cross Fractal](ifs-777/greek_cross_fractal.png) | 0.0087 | 0.0569 | An upright plus sign branches into smaller crosses along each arm. |
| [Hexaflake](ifs-777/hexaflake.png) | 0.0489 | 0.0868 | Six hexagonal clusters surround a seventh at the centre. |
| [Pentaflake](ifs-777/pentaflake.png) | 0.0043 | 0.1046 | Five pentagonal clusters surround an inverted central one. |
| [Sierpinski Tetrahedron](ifs-777/sierpinski_tetrahedron.png) | 0.0000 | 0.0678 | Four coloured copies overlap inside the triangular projection. |

## Five reframed defaults and two rendering follow-ups (#779)

The links show the 1280×720 Linux viewer opened from Explore, with no edits.
The numbers are from the separate 96×96 module-default audit, in the order
`blackPixelRatio` / `luminanceStdDev` / `dominantColorRatio`. The first five
meet the limits of ≤0.85 / ≥15 / ≤0.85 and retain their previous views as Classic.

| Default capture | Pan x, pan y, zoom | Audit | Visible figure |
| --- | --- | --- | --- |
| [Magnet II Julia](default-views-779/magnet2_julia.png) | 3, 0.3, 0.2 | 0.6745 / 51.72 / 0.6745 | Pink bands curl into a pale blue hook against a black field. |
| [sec(z²)+c](default-views-779/f0513_sec_z_c.png) | 1, 0, 0.2 | 0.7485 / 54.11 / 0.7485 | Chains of pink discs and branching cyan speckles cross a black arc. |
| [Celtic⁵ Julia](default-views-779/celtic_power5_julia.png) | 0, 0, 0.45 | 0.6414 / 62.65 / 0.6414 | Five scalloped black lobes form a centred silhouette on pink. |
| [Transcendental Sin](default-views-779/transcendental_sin.png) | 0, 0, 0.3 | 0.4913 / 50.53 / 0.4913 | Two black lobes meet at the centre, with multicoloured arcs above and below. |
| [Astroid](default-views-779/astroid.png) | −0.5, 0, 0.2 | 0.4440 / 69.95 / 0.4440 | A rounded black shape comes to a point on the left inside a pink halo. |
| [Secant Julia](default-views-779/secant_julia.png) | Unchanged | 0.9755 / 16.92 / 0.9755 | A few pink discs stand out against the black bounded orbits. |
| [Chebyshev Julia](default-views-779/f0166_chebyshev_julia.png) | Unchanged | 0.0000 / 13.72 / 0.4089 | A faint horizontal line crosses a nearly uniform pink field. |

The last two are reference captures, not passes. [#838](https://github.com/TrebuchetDynamics/fractal-forge/issues/838)
tracks colouring the bounded orbits of Secant Julia, and [#839](https://github.com/TrebuchetDynamics/fractal-forge/issues/839)
tracks exterior contrast around the real segment of Chebyshev Julia without changing z² − 2.

### Magnet II Julia in square and wide windows (#793)

Linux x86_64, Flutter 3.47.9 profile, Impeller OpenGL ES on Mesa 25.2.8
llvmpipe under Xvfb. Each fresh window opened Magnet II Julia from Explore.
The viewer's renderer boundary was captured without controls at time zero,
then compared with the merged #779 preset (3, 0.3, 0.2) and the
[historical link](https://fractal.trebuchetdynamics.com/view?t=magnet2_julia&z=0.6958824&x=-0.468627&y=0.011765&p.colorScheme=0).
All three used 200 iterations, bailout 10 and colour scheme 0. Near black
means red, green and blue are each at most 8 out of 255.

| Window | Historical link | #779 preset | Fresh Explore |
| --- | ---: | ---: | ---: |
| 480×480 | 230,385 (99.993%) | 151,705 (65.844%) | 116,945 (50.757%) |
| 600×600 | 359,977 (99.994%) | 237,014 (65.837%) | 182,719 (50.755%) |
| 800×480 | 383,804 (99.949%) | 228,397 (59.478%) | 116,946 (30.455%) |

The #779 preset reveals a curl but cuts off the dark figure at the top,
bottom and left in all three windows. Explore now fits both lobes and their
inward curls against the pink field. No near-black pixels touch an edge.
The separate Flutter tester captures show the same framing at
[480×480](opening-793/after/480x480.png), [600×600](opening-793/after/600x600.png)
and [800×480](opening-793/after/800x480.png).
