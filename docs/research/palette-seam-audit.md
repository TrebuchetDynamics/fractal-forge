# Built-in palette seam audit — [#584](https://github.com/TrebuchetDynamics/fractal-forge/issues/584)

All 64 authored palettes are **non-cyclic**. We chose **(a) ping-pong** for
repeating textures: each ramp runs forward and then backward. The picker
announces the authored status, not the status of the mirrored texture. The
stops, saved custom palettes and non-repeating gradients are unchanged.

The [audit test](../../test/palette/palette_cycle_test.dart) samples each ramp
at 256 equally spaced positions including both endpoints, interpolating in
sRGB. It computes [CIEDE2000](../../THIRD_PARTY_NOTICES.md) in D65 CIELAB and
compares the results with the table below on every offline run.
**Wrap** compares the last sample to the first; **max step** is the largest
of the 255 other adjacent differences. A ramp is cyclic if wrap ≤ max step
before rounding. The texture columns measure the 256 actual texels with 64
colours per leg, before the shader's display transform. Set `PALETTE_AUDIT_TABLE`
to an output file when running the test to regenerate the table.

The formula also passed all 34 Sharma, Wu and Dalal pairs in both orders
within 1e-4. The [authors' terms](https://www.hajim.rochester.edu/ece/sites/gsharma/ciede2000/)
do not grant redistribution of the data. To repeat this check, save the
[plain-text vectors](https://www.hajim.rochester.edu/ece/sites/gsharma/ciede2000/dataNprograms/ciede2000testdata.txt)
outside the checkout and supply the path when running the test:

```sh
CIEDE2000_TEST_DATA=/path/to/ciede2000testdata.txt timeout 180 flutter test --no-pub test/palette/palette_cycle_test.dart
```

In a 512×512 smooth Mandelbrot Tex render using Fire, the largest ΔE00 across
1,768 neighbouring pixel pairs at the repeat boundary fell from **64.4924 to
0.0000**, below the authored maximum of **0.6080**. A mask rendered with the
same shader identifies neighbours sampling opposite ends of the texture.

| Index | Palette | Authored wrap ΔE00 | Authored max step ΔE00 | Cyclic | Texture wrap ΔE00 | Texture max step ΔE00 |
| ---: | --- | ---: | ---: | --- | ---: | ---: |
| 0 | Fire | 88.4560 | 0.6080 | false | 0.0000 | 2.6984 |
| 1 | Ocean | 74.9479 | 0.5083 | false | 0.0000 | 2.1573 |
| 2 | Psychedelic | 73.6939 | 0.9724 | false | 0.0000 | 3.9348 |
| 3 | Grayscale | 100.0000 | 0.3976 | false | 0.0000 | 1.5888 |
| 4 | Phoenix | 95.9957 | 0.8006 | false | 0.0000 | 3.2386 |
| 5 | Viridis Depth | 100.3160 | 0.6655 | false | 0.0000 | 2.7486 |
| 6 | Magma Core | 99.8183 | 1.1088 | false | 0.0000 | 4.4324 |
| 7 | Cividis | 94.1755 | 0.7028 | false | 0.0000 | 2.5916 |
| 8 | Rainbow | 52.7561 | 1.0487 | false | 0.0000 | 4.0761 |
| 9 | Warm Cool Relief | 34.2010 | 1.2108 | false | 0.0000 | 4.6020 |
| 10 | Blue Yellow Opponent | 48.7855 | 1.3914 | false | 0.0000 | 4.8790 |
| 11 | High Contrast Mono | 100.0000 | 0.4592 | false | 0.0000 | 1.9746 |
| 12 | Blue / Orange / Yellow | 100.0000 | 2.4017 | false | 0.0000 | 8.9835 |
| 13 | Violet / Pink (14) | 59.0444 | 0.4805 | false | 0.0000 | 1.8798 |
| 14 | Magenta / Red (15) | 59.9360 | 0.6537 | false | 0.0000 | 2.8371 |
| 15 | Red / Yellow (16) | 95.4560 | 0.5605 | false | 0.0000 | 2.3598 |
| 16 | Orange / Green (17) | 88.7744 | 0.7213 | false | 0.0000 | 3.0351 |
| 17 | Lime / Green (18) | 87.4107 | 0.6073 | false | 0.0000 | 2.4122 |
| 18 | Green / Cyan (19) | 74.5077 | 0.7243 | false | 0.0000 | 2.7842 |
| 19 | Teal / Blue (20) | 43.4136 | 0.6310 | false | 0.0000 | 2.7080 |
| 20 | Blue / Magenta (21) | 58.7990 | 0.4054 | false | 0.0000 | 1.6330 |
| 21 | Violet / Pink (22) | 57.0377 | 0.4918 | false | 0.0000 | 2.0152 |
| 22 | Pink / Orange (23) | 69.5097 | 0.6094 | false | 0.0000 | 2.6326 |
| 23 | Red / Lime (24) | 95.9624 | 0.5985 | false | 0.0000 | 2.6663 |
| 24 | Yellow / Green (25) | 87.1343 | 0.6048 | false | 0.0000 | 2.5334 |
| 25 | Lime / Teal (26) | 88.1928 | 0.6314 | false | 0.0000 | 2.5346 |
| 26 | Green / Blue (27) | 61.9489 | 0.7054 | false | 0.0000 | 2.9385 |
| 27 | Cyan / Violet (28) | 47.5093 | 0.6572 | false | 0.0000 | 2.5831 |
| 28 | Blue / Magenta (29) | 61.3018 | 0.4633 | false | 0.0000 | 1.8956 |
| 29 | Magenta / Red (30) | 56.3946 | 0.5517 | false | 0.0000 | 2.1759 |
| 30 | Pink / Orange (31) | 82.1952 | 0.5588 | false | 0.0000 | 2.5050 |
| 31 | Orange / Lime (32) | 92.3109 | 0.6749 | false | 0.0000 | 2.8589 |
| 32 | Yellow / Green (33) | 87.0819 | 0.5703 | false | 0.0000 | 2.2543 |
| 33 | Green / Cyan (34) | 88.7479 | 0.6937 | false | 0.0000 | 2.9091 |
| 34 | Teal / Blue (35) | 51.9993 | 0.6439 | false | 0.0000 | 2.6219 |
| 35 | Blue / Violet (36) | 53.5701 | 0.6397 | false | 0.0000 | 1.9950 |
| 36 | Violet / Pink (37) | 58.8356 | 0.4803 | false | 0.0000 | 1.8768 |
| 37 | Magenta / Red (38) | 60.5310 | 0.6635 | false | 0.0000 | 2.5311 |
| 38 | Red / Yellow (39) | 96.5410 | 0.5596 | false | 0.0000 | 2.3598 |
| 39 | Orange / Green (40) | 88.6339 | 0.7173 | false | 0.0000 | 3.0237 |
| 40 | Lime / Green (41) | 87.4345 | 0.6085 | false | 0.0000 | 2.4146 |
| 41 | Green / Cyan (42) | 73.4265 | 0.7192 | false | 0.0000 | 2.7842 |
| 42 | Teal / Blue (43) | 43.5216 | 0.6255 | false | 0.0000 | 2.4901 |
| 43 | Blue / Magenta (44) | 59.0966 | 0.4078 | false | 0.0000 | 1.6330 |
| 44 | Violet / Pink (45) | 56.9701 | 0.4936 | false | 0.0000 | 2.0152 |
| 45 | Pink / Orange (46) | 70.1359 | 0.6055 | false | 0.0000 | 2.6326 |
| 46 | Red / Lime (47) | 95.8385 | 0.5914 | false | 0.0000 | 2.6663 |
| 47 | Yellow / Green (48) | 87.0534 | 0.6012 | false | 0.0000 | 2.5113 |
| 48 | Lime / Teal (49) | 88.2563 | 0.6336 | false | 0.0000 | 2.5346 |
| 49 | Green / Blue (50) | 61.4318 | 0.7013 | false | 0.0000 | 2.9385 |
| 50 | Fire relief 1 | 88.4560 | 0.6080 | false | 0.0000 | 2.6984 |
| 51 | Ocean relief 1 | 74.9479 | 0.5083 | false | 0.0000 | 2.1573 |
| 52 | Psychedelic relief 1 | 73.6939 | 0.9724 | false | 0.0000 | 3.9348 |
| 53 | Grayscale relief 1 | 100.0000 | 0.3976 | false | 0.0000 | 1.5888 |
| 54 | Fire relief 2 | 88.4560 | 0.6080 | false | 0.0000 | 2.6984 |
| 55 | Ocean relief 2 | 74.9479 | 0.5083 | false | 0.0000 | 2.1573 |
| 56 | Psychedelic relief 2 | 73.6939 | 0.9724 | false | 0.0000 | 3.9348 |
| 57 | Grayscale relief 2 | 100.0000 | 0.3976 | false | 0.0000 | 1.5888 |
| 58 | Fire relief 3 | 88.4560 | 0.6080 | false | 0.0000 | 2.6984 |
| 59 | Ocean relief 3 | 74.9479 | 0.5083 | false | 0.0000 | 2.1573 |
| 60 | Psychedelic relief 3 | 73.6939 | 0.9724 | false | 0.0000 | 3.9348 |
| 61 | Grayscale relief 3 | 100.0000 | 0.3976 | false | 0.0000 | 1.5888 |
| 62 | Fire relief 4 | 88.4560 | 0.6080 | false | 0.0000 | 2.6984 |
| 63 | Ocean relief 4 | 74.9479 | 0.5083 | false | 0.0000 | 2.1573 |
