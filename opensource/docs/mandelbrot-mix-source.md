# Mandelbrot mix family — provenance

[Library](../README.md) · [Directory](../REPOSITORIES.md#formula-catalogs) · [Provenance workflow](reference-corpus-workflow.md)

## Provenance

- Source repo [fract4d/formulas](https://github.com/fract4d/formulas), formerly referenced as EdwinYoung/fract4d-formulas.
- Source path [`orgform/fotdv7.frm`](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/orgform/fotdv7.frm). The collection credits Jim Muth for the formulas.
- Source commit `2b3e04ba5bfb08c0b77193bba18a10de66b939a7`.
- License [MIT](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/LICENSE) for the collection. See the [credit registry](../../THIRD_PARTY_NOTICES.md#registry) under `muth-fract4d-mix`.
- Target code [power mixtures](../../lib/core/modules/builders/escape_time_catalog/research_batches/batch_31_mix_family.dart) and [planar slices](../../lib/core/modules/builders/escape_time_catalog/research_batches/batch_32_planar_slices.dart).
- Verification [mix family tests](../../test/modules/mix_family_test.dart) check the order of ten mix parameters, the derivative and a quadratic control case. They check 16 mix entries and six slice entries.

## What was and was not taken

The two-term mapping is `z → k × (a × z^b + d × z^f) + c`. Its parameter roles come from the formula. The shader is an
independent GLSL implementation built on this repository's escape-time template
(palette, smooth colouring, transparent background). No line of the `.frm` file or
of fract4d is copied.

## Ported variants

| Batch | Source formula | Entries | Shader |
| --- | --- | --- | --- |
| Two powers | [`MandelbrotMix4`](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/orgform/fotdv7.frm#L1) | 10 | [`mandelbrot_mix_gpu.frag`](../../shaders/escape_time_family/families/mix/mandelbrot_mix_gpu.frag) |
| Three powers | [`MandelbrotMix3a`](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/orgform/fotdv7.frm#L19) | 6 | same shader, third term enabled with `g`, `h` |
| Affine-plane 4D slices | [`multimin-XZ-YW-new`](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/orgform/fotdv7.frm#L28), [`multirot-XY-ZW-new`](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/orgform/fotdv7.frm#L38) | 6 | [`planar_slice_4d_gpu.frag`](../../shaders/escape_time_family/families/slice/planar_slice_4d_gpu.frag) |

The three-term members set `g = 0` to fall back to two terms, so both variants
share one shader. The slice entries map the pixel onto two rotated planes before
the orbit: `z0 = e^{i*b}*x + q`, `c = e^{i*a}*y + q`, `z -> (-z)^p + c`. At zero
angles the wiring reduces to the real slice `z0 = x`, `c = y` of the Mandelbrot
map, which the test mirrors and pins.

## Reproduce the comparison

In the [prepared checkout](../../AGENTS.md#common-offline-integration-gate), run
`flutter test --no-pub test/modules/mix_family_test.dart`. With `a = d = 0.5`,
`b = f = 2`, `k = 1` and the third term disabled, the two terms reduce to
`z² + c`. The arithmetic check compares real and imaginary components with
a tolerance of `1e-15`. Rendering checks address a separate question, whether
each shader compiles and draws a nonblank frame.

## Outside this comparison

Two leads for a separate comparison are `MandelbrotMix2` (additive constant inside
the seed) and the six-plane `multirot` labelling from the same file.

The original note also recorded a separate root-finding module rename from
`neta_order16` to `ostrowski_squared_16`. The [preset store](../../lib/core/services/storage/preset_store.dart)
keeps the old storage ID as an alias. See the [preset tests](../../test/preset/preset_store_test.dart)
for loading, renaming and deleting saved presets.
