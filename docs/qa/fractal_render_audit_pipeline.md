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
