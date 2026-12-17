# Kaleidoscope zoom on Linux software rendering

Kaleidoscope Nebula took 283.93 / 323.88 and 229.58 / 266.17 ms before the change, then 90.07 / 111.07 and 68.46 / 77.24 ms after it (median / p95). In every kaleidoscope, both new runs beat both baselines at both percentiles. The remaining raster cost still exceeds the 16.67 ms budget. Control times varied with shared host load. These are software results only.

At 320 × 320 the original painter submitted a square eight viewport diagonals across for each of 16 sectors. The base pass now uses one diagonal plus two logical pixels, reducing the combined rectangle area from 2,048 to about 32.3 viewport areas before clipping. These areas measure submitted geometry. They do not count GPU fragment executions. The wedge paths, transforms, shaders, controller state and overscan in the optional glow pass are unchanged.

## Captures and timing

Each timing cell gives median / p95 raster milliseconds for 25 zoom frames. The two captures per module use matching default and alternate views with identical cameras, parameters and shader times. The maximum mean error is the larger of the two mean absolute RGB channel differences on a 0–255 scale. The last column gives the range of after/before edge energy across the two views.

| Module | Before 1 | Before 2 | After 1 | After 2 | Max mean error | Edge energy ratio |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| julia | 20.52 / 47.19 | 6.75 / 8.79 | 14.06 / 25.83 | 7.59 / 13.31 | 0.000 | 1.0000–1.0000 |
| basic | 298.23 / 487.73 | 210.20 / 223.34 | 86.58 / 93.53 | 77.93 / 89.41 | 0.000 | 1.0000–1.0000 |
| crystal | 195.58 / 235.24 | 201.56 / 223.59 | 82.14 / 97.73 | 66.01 / 87.00 | 0.000 | 1.0000–1.0000 |
| flower | 235.40 / 418.14 | 180.81 / 210.58 | 90.08 / 102.94 | 66.31 / 78.82 | 0.000 | 1.0000–1.0001 |
| fractal | 208.28 / 247.83 | 182.45 / 215.66 | 80.85 / 104.26 | 67.25 / 79.63 | 0.000 | 1.0000–1.0000 |
| geometric | 210.31 / 229.20 | 189.97 / 218.15 | 84.13 / 94.07 | 67.99 / 79.41 | 0.001 | 1.0000–1.0000 |
| jewel | 222.59 / 267.59 | 190.58 / 210.46 | 79.52 / 91.06 | 69.42 / 82.63 | 0.001 | 1.0000–1.0000 |
| mandala | 238.21 / 300.37 | 194.59 / 224.34 | 80.69 / 94.13 | 66.86 / 78.25 | 0.001 | 0.9999–1.0000 |
| nebula | 283.93 / 323.88 | 229.58 / 266.17 | 90.07 / 111.07 | 68.46 / 77.24 | 0.000 | 1.0000–1.0000 |
| rays | 244.57 / 388.75 | 193.11 / 228.34 | 77.96 / 92.19 | 63.64 / 73.79 | 0.000 | 1.0000–1.0000 |
| ring | 224.65 / 267.56 | 196.44 / 239.46 | 86.14 / 104.96 | 61.99 / 69.61 | 0.001 | 1.0000–1.0000 |
| rosette | 225.21 / 258.54 | 185.79 / 198.64 | 101.90 / 121.11 | 67.23 / 72.88 | 0.000 | 1.0000–1.0000 |
| snowflake | 228.14 / 254.88 | 197.03 / 224.55 | 77.48 / 101.99 | 70.38 / 78.44 | 0.001 | 1.0000–1.0000 |
| spiral | 213.45 / 253.93 | 182.44 / 200.41 | 77.51 / 96.11 | 72.10 / 78.96 | 0.000 | 1.0000–1.0000 |
| star | 187.11 / 241.72 | 184.01 / 229.80 | 81.86 / 93.68 | 70.74 / 79.90 | 0.000 | 1.0000–1.0002 |
| wave | 170.99 / 200.31 | 182.48 / 216.02 | 83.13 / 116.83 | 67.70 / 74.22 | 0.000 | 1.0000–1.0000 |
| mandelbrot | 6.32 / 7.09 | 7.09 / 7.75 | 8.67 / 18.96 | 5.99 / 7.04 | 0.000 | 1.0000–1.0000 |
| tricorn | 13.20 / 15.86 | 13.67 / 15.45 | 15.91 / 26.18 | 13.08 / 15.11 | 0.000 | 1.0000–1.0000 |

All 36 images were fully opaque. Repeats were pixel-identical within each build, as were the six control images across builds. The maximum channel difference across all images was 2 levels. Nebula changed by a single level at eight pixels in the default view and 18 in the alternate view. We discarded narrower fills that shifted sharp highlights or made edge pixels translucent.

## Reproduction

Use the pinned Flutter 3.47.9 SDK and locked dependencies. Run twice at baseline `a47e88322` and twice at `8fadeb16a` to isolate the painter change, choosing a fresh output directory each time. The Linux profile runs used Impeller OpenGL ES under Xvfb, Mesa 25.2.8 llvmpipe with LLVM 20.1.2. The audit excludes warm-up and screenshot readback. The p95 describes this small sample.

```sh
(
  set -e
  timeout 900 flutter build linux --profile --no-pub --target=integration_test/catalog/linux_fractal_audit.dart
  modules=julia,mandelbrot,tricorn,kaleidoscope_basic,kaleidoscope_crystal,kaleidoscope_flower,kaleidoscope_fractal,kaleidoscope_geometric,kaleidoscope_jewel,kaleidoscope_mandala,kaleidoscope_nebula,kaleidoscope_rays,kaleidoscope_ring,kaleidoscope_rosette,kaleidoscope_snowflake,kaleidoscope_spiral,kaleidoscope_star,kaleidoscope_wave
  output=$(mktemp -d)
  LIBGL_ALWAYS_SOFTWARE=1 timeout 900 xvfb-run -a -s '-screen 0 1280x1024x24' dbus-run-session -- \
    /usr/bin/python3 scripts/audit-linux-fractals.py --skip-build --size 320 \
    --frames 25 --only "$modules" --output "$output/audit"
)
```
