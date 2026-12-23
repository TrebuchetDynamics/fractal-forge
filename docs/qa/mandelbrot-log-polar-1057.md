# Mandelbrot Log-Polar Tessellation: deep camera (#1057)

## Before implementation — e792f361

`mandelbrot_log_polar_tessellation` is not `mandelbrot`. Batch 27 uses the
shared static log-polar shader, not a perturbation, double-float or native CPU
formula. The controller's 10¹² input ceiling and the precision ladder's generic
10⁷ fallback threshold do not guarantee accurate pixels. The latter has no
matching CPU implementation for this ID.

* The standard builder uploads the center and zoom as single floats. The
  shader adds one offset per fragment to the center (no supersampling).
  At (−0.34429248622840086, 0.6215730148806392), zoom 459548.60812338255,
  a 512² pixel step is `3.25 / (zoom * 512)` ≈ 1.38e−8. Float32 spacing
  is 2.98e−8 in x and 5.96e−8 in y. Only about 237 by 119 distinct inputs
  fit; extra iterations cannot restore discarded coordinates.
* Formula 0 starts at zero and iterates z²+c. The control spans 20–300;
  depth scaling cannot exceed the shader's 300-step cap. Web/mobile cap
  the viewer at 160. Escape is squared magnitude above radius² (radius
  2–8, here 8); the negated comparison also rejects nonfinite metrics.
  A binary64 probe at 48² pixel centers found no escapes by 160 and
  about 25% before 300. Bounded points get a dark orbit-minimum tint.
* Only escaped points get tiles: angle and clamped log radius of the last
  bounded iterate drive staggered, wrapped procedural motifs (here 5 by 7,
  eye, phase zero, palette 57). A different Mandelbrot renderer would not
  preserve this mapping. No external code or imagery is used.

Use a conservative 4096× viewing limit: at 2160 pixels on the short side
one step is still 3.67e−7, above even the 2.38e−7 spacing near the pan
bounds ±3. This is a sampling budget, not a guarantee of orbit accuracy
or a universal mathematical zoom limit. Keep the original camera until
the user explicitly zooms out. No tighter module-specific timing budget
was found; the original median is the maximum.

The pre-change Linux `flutter_tester` frame had 405 identical adjacent row
pairs out of 511 and a **1388.3625 ms** median (10 warmups, then 60 completed
512² raster + RGBA readbacks, desktop 300-step path). This is the budget.
The Chromium release build restored the compact link and saved session, but
both displayed a flat dark field at the web cap.

## Fallback and verification

Above 4096× the GPU viewer shows **Deepest zoom for this fractal: 4096×** and a
same-center preview at that limit, at most 256² logical pixels. It uses the
original shader, controls and platform iteration budget. This is not a
full-resolution deep render. Neither the capture boundary nor the render
snapshot exposes the preview as the saved view. **Zoom out** explicitly sets
4096× and resumes normal rendering. The limit does not clamp stored views,
change link precision or affect the other three IDs sharing the shader.
Auto-explore uses the same ceiling with its usual headroom. A loaded preview
confirms the session like any other shader frame. On CPU the limit and action
appear without a preview because there is no matching formula.

[Reference frame at the reported saved camera](../../test/modules/fixtures/mandelbrot_log_polar_limit.png)

| Linux software Skia, 512² viewer | Median frame + readback | Distinct colors in fractal | Identical adjacent rows in fractal |
| --- | ---: | ---: | ---: |
| Original full surface | 1388.3625 ms | 3,623 | 405 / 511 |
| Limit state including 256² preview | 329.476 ms | 7,178 | 0 / 255 |

On the same Ryzen 9 5900X host, Flutter 3.47.9 / Dart 3.13.7, the fallback
used 76% less frame time. Both runs used `FractalRenderer`, the exact saved
camera, Linux iteration policy, no animation, and a loaded shader. Time from
`RenderRepaintBoundary.toImage()` through completed raw RGBA readback;
exclude PNG encoding and loading. The median is the mean of sorted samples
30 and 31 after discarding 10 warmups. The preview pixels are opaque;
color/row counts exclude the UI. This is not a hardware FPS claim.

After locked offline dependency setup, run the real shader, image comparison
and optional same-host budget check (omit the environment variable for the
image check alone):

```sh
LOG_POLAR_BENCHMARK_US=1388362.5 timeout 600 flutter test --no-pub \
  --dart-define=FORCE_GPU_RENDER=true \
  test/modules/mandelbrot_log_polar_deep_zoom_test.dart
```

Playwright on the local Chromium release build opened the [reported link](https://fractal.trebuchetdynamics.com/view?t=mandelbrot_log_polar_tessellation&z=459548.6&x=-0.344292486228&y=0.621573014881&p.colorScheme=57&p.iterations=300)
and an existing-format `viewer_session_v1` with the full saved values.
Both restored all ten parameters and their respective camera precision. The
previously uniform central 256² region now had 2,870 colors. Both showed the
same limit state, and activating **Zoom out** changed only the zoom, with no
page or console errors.
