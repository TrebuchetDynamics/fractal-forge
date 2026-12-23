# Julia and B/S binding comparison · M0

On catalog source `3b249775665004ea495a190f11f050a94ef803c6`, the live Flutter
setter and the Rust `catalog_audit --family-probes` upload matched exactly for
**219 pairs across 109 IDs**. No missing, duplicate or skipped cases. Zero
changed pixels in 2,353,152 compared; maximum absolute channel delta 0 across
9,412,608 RGBA bytes per side. No tolerance or alpha mask.

## Reproduce

Use the [pinned offline environment](../../../CONTRIBUTING.md#common-offline-integration-gate)
from the checkout root. This run used Linux x86_64, Flutter 3.47.9
(`c197ca5199`, engine `89c39edfdf`), Dart 3.13.7 and Rust 1.95.0. The backend
was `flutter_tester` software Skia, not a native surface or hardware GPU.

```sh
flutter pub get --offline --enforce-lockfile
bash scripts/migration/check_family_frames.sh
```

The launcher regenerates the six live files, report and probes in private
scratch and removes them on exit. The separately invoked draw target and fresh
launcher produced identical [comparison records](comparison.txt) (lines after
`Shell: M0 `). Missing `FAMILY_PROBES` fails; regenerate all inputs together
rather than mixing runs. A flipped bit in maze edit slot 7 was rejected before
any frame upload.

The [#900 verification commands](https://github.com/TrebuchetDynamics/fractal-forge/issues/900)
on the catalog revision above passed: inventory 2/2, `catalog_audit` example
12/12, focused Flutter tests 12/12 and focused analysis clean. Two short
cold-build attempts timed out before tests ran; the counts are from the
completed serial runs. The full
`scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json` passed all
eight stages with private `TMPDIR`, including the Mix audit (Flutter 5,587
passed, 11 skipped; Python 836 passed, 1 skipped; Bats 49 passed). An earlier
run without private `TMPDIR` was interrupted after the oracle export refused
shared storage; it is not counted as a pass.

Review on `99dd503dda4889e5fdb277138dc468ec881a7b28` with the stricter
preflight reproduced all 776 records in both direct and launcher runs. Even with the
probe's report digest updated, substituting `julia` for `life_like_b000_s000`
in the hidden group or changing Julia's default real component in the report
failed before any upload (exit 1 each). The review rechecked the comparison,
contract tests and focused analysis, not the full offline gate.

## Reading the receipt

- `file`, `report`, `probes`: SHA-256 of the exact input bytes. `sources`:
  digest of the inventory's canonical checkout source map, recomputed along
  with the six files. `shader`: source path, SHA-256 and number of IDs.
  The compiled test asset SHA-256 values under `build/unit_test_assets/` were
  `0525198ec92cbb10b84550f5b7ca0d110d32776d6699d8152c3027145f81ddcf` (Julia)
  and `4ec6cc91b60aadd0cf41392d04b95134d4016af3f7e720ac77ac23babc1699e0` (maze).
- `pair ID:case input setter rust changed max first`: SHA-256 of the validated
  packet (inventory `canonicalJson`, UTF-8, final LF, including float words),
  then SHA-256 of each raw RGBA readback. The last three fields are changed
  pixel count, maximum channel delta and first differing zero-based `x,y` in
  row order (`-` for none). Both draws use fresh instances of the same program.
- `default`: own preset and camera, 96×96 at t=0, opaque. `classic` uses
  Chebyshev's first built-in, **not** the default with the same ID. `edit`:
  128×96 at t=0.25, transparent, center (0.125, −0.25), zoom 1.5, 64 iterations,
  bailout 4, palette 1, Julia c=(−0.75, 0.125) or B/S masks (8, 12). Includes
  both cases for hidden `life_like_b000_s000`; a blank default is not a failure.
- `control ID:case changed max first`: after validation, changing only Julia
  real to 0.5 changed 9,212 pixels (max 195, first 0,0); zeroing Conway's masks
  changed 1,207 (max 222, first 12,0). Neither control counts as a pair.

## Unqualified work

The partition covers all 1,131 IDs, not just Explore. The 52 Julia and 57 maze
users have only the observations above. `unqualified group path IDs…` lists
all 1,022 others by default asset (`-` for none, `:D` for seven diagnostics,
`:N` for eleven non-fractal visualizations/effects). No ID is a qualified port.

Keep [#887](https://github.com/TrebuchetDynamics/fractal-forge/issues/887)
order: finish Stage D and E–G, then M3–7 registry through precision, tiles and
deep zoom, then M8–9 Mandelbrot and Mandelbulb native proofs. At M10 verify
Julia and B/S as actual ports before `next`: Multibrot (32), Clifford (34),
Peter de Jong (24), flame (42). Then `shared` (447 IDs on 109 paths),
`singleton` (428), `empty` (15). Keep the M11–14 and final audit gates.

Resolved declarations do not observe setter writes. The comparison measures
pixel effects, not a setter ABI; maze `uTime` and `uBailout` were checked as
packet words only. Mathematical correctness, CPU/GPU or WGSL equivalence,
performance, platform parity, production routing and rollback remain open.
Default-asset groups do not qualify alternate or custom routes (25 non-shader
default routes, two precision alternate assets and 14 assets without default
users; these categories overlap). No Session or production changes.
