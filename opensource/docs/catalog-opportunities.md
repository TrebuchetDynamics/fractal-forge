<!-- Third-party: fractal-catalog-matrix, see THIRD_PARTY_NOTICES.md -->
# What to add or improve in Fractal Forge

[177-project matrix](../MATRIX.md) · [Sources and licenses](../REPOSITORIES.md) · [Reproduce the checks](#reproduce-the-checks)

**First fix the unresponsive Buddhabrot controls. For new mathematics, start with Threeply and the baker’s map.**
Both maps have small, independently testable update rules. For a new 3D view,
try cubic quaternion Julia after checking the distance estimate. These are
research recommendations for the [product goals](../../PRD.md), outside the
[implementation queue](../../docs/README.md#queues-and-history).

## Decision table

Rank reflects direct evidence of a user-visible problem first, then how easily
a distinct result can be verified. Effort is relative. Small means a bounded
control or map experiment, medium adds a new view or sampling rule, and large
requires retaining state or validating a new 3D estimator.

| Rank | Direction | Suggested change | Evidence and first acceptance check | Effort |
| ---: | --- | --- | --- | --- |
| 1 | Repair | [Buddhabrot Full](#buddhabrot-control-response) | Two lower control settings reproduced the default frame exactly. Make the displayed and effective ranges agree, preserving the default. | Small |
| 2 | Repair | [Coupled logistic lattice](#coupled-logistic-lattice) | CPU and shader paths evolve different neighborhoods. Show a qualified preview until a synchronous update passes the four-cell test. | Large |
| 3 | Add | [Threeply](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_2d/attractors_trigonometric.wgsl#L130) | [Hopalong](../../shaders/strange_attractors/hopalong_gpu.frag) uses a square-root step. Check the distinct trigonometric map for ten signed steps and compare two initial points. | Small |
| 4 | Add | [Baker’s map](https://github.com/openfluids/chaos-atlas/blob/e60a84c8252baffda4103a7ea45275e6e718904e/lib/maps/bakers.ts#L24) | [Baker wandering domain](../../shaders/escape_time_family/transcendental_maps/baker_wandering_domain_gpu.frag) iterates a complex transcendental map. The new unit-square map should send (0.25, 0.5) to (0.5, 0.25) and (0.75, 0.5) to (0.5, 0.75). Check the split at x = 0.5 too. | Small |
| 5 | Extend | [Lazy Susan](https://github.com/zephyrtronium/xirho/blob/663c28964fbc08cd55abdef9b17c9a4a092e1efc/xi/lazysusan.go) flame variation | [Flame shader](../../shaders/escape_time_family/geometry_and_ifs/fractal_flame_gpu.frag) already serves 42 entries. Test one variation with points inside, on and outside its radius before adding a preset. | Small |
| 6 | Add | [Cubic quaternion Julia](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_3d/quaternion_cubic.wgsl) | [Current Julia](../../shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_3d_gpu.frag) squares the quaternion. Its power control scales a preset constant. With zero constant a real seed of 0.5 should become 0.125 instead of 0.25. Validate silhouettes against a dense slice before trusting ray steps. | Large |
| 7 | Extend | [Buddhabrot projections](https://github.com/karlek/wasabi/blob/414057b35d02cce4c2abda1b11f7c163b2379fb5/README.md) | Keep the same escaping trajectories. Select a parameter coordinate for one plot axis, conserve in-bounds hits and verify a return to the original projection. | Medium |
| 8 | Add view | [Recurrence plot](https://github.com/JuliaDynamics/RecurrenceAnalysis.jl/blob/b2592f73dd718ab7febf4a86e955cc35e6fc7a85/src/matrices/recurrence_matrix_types.jl) of [Hénon](../../shaders/strange_attractors/henon_gpu.frag) | Compare pairs from 256 stored orbit points. The threshold mask must be symmetric with a full diagonal. Increasing the threshold cannot remove pairs. | Medium |
| 9 | Extend | [Lyapunov slices](https://github.com/RokerHRO/lyapunov/blob/9f0d75703961a967a899dda05d8c809ec6138ddd/README.md) | [Existing AB sequence](../../shaders/lyapunov_and_stability/lyapunov_gpu.frag) is a control. Add a third rate and an explicit sequence. Repeating ABAB must agree with AB for the same step count and warmup. | Medium |
| 10 | Add | [Volumetric aggregation](https://github.com/BrutPitt/glChAoS.P/blob/f3b604a6885f7e80567c2bffe91f7dd2ef2be4b7/src/src/attractorsDLA3D.cpp) | [DLA approximation](../../shaders/cellular_and_stochastic/dla_gpu.frag) gives a planar comparison. Keep a seeded 3D cluster, check adjacency for each added site and render two projections of the same occupied cells. | Large |

## Measurements

### Buddhabrot control response

The [parameter definitions](../../lib/core/modules/builders/escape_time_catalog/families/kaleidoscopes.dart#L277)
allow 4–32 samples and 1–80 minimum escape iterations. The [shader](../../shaders/escape_time_family/families/buddhabrot/buddhabrot_full_gpu.frag#L130)
applies floors of 18 and 10 respectively before the final clamps. With 158
iterations, a lower input in either range therefore has no effect on the
effective setting. The shader uses a shared set of deterministic seeds and
estimates density per fragment. A persistent histogram would be a separate change.

| Samples | Minimum escape iterations | Changed RGB pixels vs. (18, 10) | Interpretation |
| ---: | ---: | ---: | --- |
| 4 | 10 | 0 / 4,096 | Lower sample setting collapsed to default |
| 18 | 1 | 0 / 4,096 | Lower minimum collapsed to default |
| 32 | 10 | 3,058 / 4,096 | Positive control for sample count |
| 18 | 80 | 3,193 / 4,096 | Positive control for minimum |

Measured on Linux with Flutter 3.47.9 in the Flutter tester using the
[existing visual contract](../../test/modules/buddhabrot_full_visual_contract_test.dart)
viewport. The center is (0, 0), zoom 1, bailout 4, palette 0 and output 64 × 64.
A pixel counts once if any RGB channel changes. The test supplies uniforms
directly. Device results and slider gestures remain unmeasured.

First test the lower settings for empty frames. If those settings remain useful,
honor them and add a regression for distinct effective sample budgets. Otherwise
raise the displayed minimum and handle old presets explicitly. Keep the default
frame and check the [independent orbit comparison](https://github.com/joaocarvalhoopen/Fractal_Buddhabrot/blob/e5d6f3d690d060705a42359e6bce69d3f3fd39d3/Buddhabrot.py)
before changing the density algorithm.

### Coupled logistic lattice

The [reference implementation](https://github.com/openfluids/chaos-atlas/blob/e60a84c8252baffda4103a7ea45275e6e718904e/lib/maps/cml.ts#L14) reads a whole row
with periodic boundaries and writes a new row. Forge has a usable
[one-site helper](../../lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart#L182).
The [CPU color function](../../lib/features/renderer/cpu/formulas/academic_expansion_formula_helpers.dart#L520)
uses one step with fixed neighbors and defaults. The [fragment shader](../../shaders/cellular_and_stochastic/coupled_logistic_map_lattice_gpu.frag)
starts each pixel from a seeded triplet and updates its neighbors locally.
The right neighbor follows a separate recurrence. Neither path constructs the
same sequence of complete periodic rows. This is a source comparison, not a
measured device mismatch.

With growth rate 4 and coupling 0.5, combine half of each site's mapped value
with a quarter from each mapped neighbor. Read every term from the previous row.

| Generation | Cell 0 | Cell 1 | Cell 2 | Cell 3 |
| ---: | ---: | ---: | ---: | ---: |
| Initial | 0 | 0.25 | 0.5 | 0.75 |
| 1 | 0.375 | 0.625 | 0.875 | 0.625 |
| 2 | 0.9375 | 0.8125 | 0.6875 | 0.8125 |

The test reproduces both rows using the Forge helper. For a full implementation,
rotate the initial row by one cell and require the output to rotate by one too.
At zero coupling each column must follow its own logistic orbit. Keep the two
rows in separate buffers so iteration order cannot change the result.

## Family comparisons

The project table counts each source once. This second pass separates different
opportunities within a source. A similar name suggests what to test. Establish
the recurrence, seed, projection and stopping rule before declaring equivalence.

### All 35 named systems in the Par Fractal overview

The [upstream overview](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/README.md) groups 20 planar and 15 spatial systems.
The following rows cover that specific list. The file tree also contains
experimental shader functions. Their presence alone does not establish UI access.

| Upstream group | Closest visible Forge entries | Decision |
| --- | --- | --- |
| Mandelbrot, Julia, Burning Ship, Tricorn, Phoenix, Celtic | [mandelbrot](../../shaders/legacy/escape_time/mandel_step_smooth.frag), [julia](../../shaders/escape_time_family/core/julia_gpu.frag), [burning_ship](../../shaders/escape_time_family/families/burning_ship/parameter_plane/burning_ship_gpu.frag), [tricorn](../../shaders/escape_time_family/families/tricorn/parameter_plane/tricorn_gpu.frag), [phoenix](../../shaders/escape_time_family/core/phoenix_gpu.frag), [celtic](../../shaders/escape_time_family/families/celtic/celtic_gpu.frag) | Compare escape grids, fold order and initial conditions first. |
| Sierpiński carpet and triangle | [sierpinski_carpet](../../shaders/ifs_and_geometric/sierpinski_carpet_gpu.frag), [sierpinski_triangle](../../shaders/ifs_and_geometric/sierpinski_triangle_gpu.frag) | Check finite depth and boundary inclusion. |
| Newton, Lyapunov, Nova, Magnet, Collatz | [newton_z3](../../shaders/root_finding/newton_z3_gpu.frag), [lyapunov](../../shaders/lyapunov_and_stability/lyapunov_gpu.frag), [nova](../../shaders/escape_time_family/families/nova/parameter_plane/nova_gpu.frag), [magnet_type_1](../../shaders/escape_time_family/newton_and_orthogonal/magnet_maps/magnet1_gpu.frag), [collatz](../../shaders/escape_time_family/transcendental_maps/collatz_gpu.frag) | Match the polynomial, symbolic sequence or variant first. Multiple valid choices share these names. |
| Buddhabrot | [buddhabrot_full](../../shaders/escape_time_family/families/buddhabrot/buddhabrot_full_gpu.frag) | Compare orbit accumulation and exposure separately. |
| Hopalong and Gingerbreadman | [hopalong](../../shaders/strange_attractors/hopalong_gpu.frag), [gingerbreadman](../../shaders/strange_attractors/gingerbreadman_gpu.frag) | Compare signed steps and decide between a density plot and per-pixel orbit coloring. |
| Martin | [Martin Hopalong Classic](../../shaders/strange_attractors/hopalong_gpu.frag) | [Sine-step Martin](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_2d/attractors_classic.wgsl#L89) is a distinct candidate. All 14 Forge Hopalong entries share a square-root shader. |
| Chip, Quadruptwo, Threeply | [hopalong](../../shaders/strange_attractors/hopalong_gpu.frag) | Prototype [Threeply first](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_2d/attractors_trigonometric.wgsl#L130). For the two logarithmic variants, define what happens at zero arguments before implementing. |
| Mandelbulb, Menger sponge, Mandelbox | [mandelbulb](../../shaders/legacy/raymarched_3d/mandelbulb.frag), [kifs_menger](../../shaders/ifs_and_geometric/raymarched_3d/kifs_menger_gpu.frag), [mandelbox](../../shaders/3d_and_hypercomplex/raymarched_volumes/mandelbox_3d_gpu.frag) | Compare hit masks with fixed camera and ray budget. |
| Sierpiński pyramid and gasket | [sierpinski_tetrahedron](../../shaders/ifs_and_geometric/sierpinski_tetrahedron_gpu.frag), [kifs_sierpinski_tetra](../../shaders/ifs_and_geometric/raymarched_3d/kifs_sierpinski_tetra_gpu.frag) | Verify vertices and fold planes. A shared family does not establish identical solids. |
| Octahedral IFS and icosahedral IFS | [sculpture_octahedron_flake](../../shaders/3d_and_hypercomplex/raymarched_volumes/fractal_sculpture_gallery_gpu.frag), [sculpture_icosahedral_kifs](../../shaders/3d_and_hypercomplex/raymarched_volumes/fractal_sculpture_gallery_gpu.frag) | Compare first-level copies against [octahedral](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_3d/octahedral_ifs.wgsl) and [icosahedral](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_3d/icosahedral_ifs.wgsl) constructions. |
| Apollonian gasket and Kleinian | [apollonian_sphere_packing_3d](../../shaders/3d_and_hypercomplex/raymarched_volumes/apollonian_sphere_packing_gpu.frag), [pseudo_kleinian](../../shaders/ifs_and_geometric/pseudo_kleinian_gpu.frag) | Compare inversion centers and clipping. Keep alternate constructions separate if the generators differ. |
| Julia Set 3D | [juliabulb_3d](../../shaders/3d_and_hypercomplex/raymarched_volumes/juliabulb_3d_gpu.frag), [quaternion_julia_3d](../../shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_3d_gpu.frag) | Identify the algebra and slice before selecting the local target. |
| Hybrid Mandelbulb–Julia | [juliabulb_3d](../../shaders/3d_and_hypercomplex/raymarched_volumes/juliabulb_3d_gpu.frag) | Try [alternating position and fixed constant](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_3d/hybrid.wgsl#L31). Test each component alone before alternating. |
| Quaternion cubic | [quaternion_julia_3d](../../shaders/3d_and_hypercomplex/raymarched_volumes/quaternion_julia_3d_gpu.frag) | Distinct degree. Preserve quadratic presets and verify the component convention. |
| Pickover | [pickover_biomorph](../../shaders/strange_attractors/pickover_gpu.frag) | The [spatial orbit](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_3d/pickover.wgsl) is a separate candidate. The local biomorph is a planar complex iteration. |
| Lorenz and Rössler | [lorenz_2d](../../shaders/strange_attractors/lorenz_2d_gpu.frag), [rossler_2d](../../shaders/strange_attractors/rossler_2d_gpu.frag) | Extend to [rotatable trajectories](https://github.com/paulrobello/par-fractal/blob/68de5ede876857d8ffa8c48b862ff12273a6b2be/src/shaders/fractal/estimators_3d/lorenz_rossler.wgsl) after checking integration step and projection. |

### Other collections worth a second pass

| Source | Forge baseline | Decision before expanding |
| --- | --- | --- |
| [fract4d Mix2](https://github.com/fract4d/formulas/blob/2b3e04ba5bfb08c0b77193bba18a10de66b939a7/orgform/fotdv7.frm#L10) | [16 mixtures and six slices](mandelbrot-mix-source.md) | Check whether a seed offset is sufficient. At zero offset the existing orbit should be recovered for the same nonsingular coefficients. |
| [Mandelbulber 4D Menger](https://github.com/buddhi1980/mandelbulber2/blob/39dc094953e3cbb38e8eb4f51c96e91b598a23e0/mandelbulber2/formula/definition/fractal_menger4d.cpp) | [menger_3d_slice](../../shaders/ifs_and_geometric/self_similar_sets/menger_3d_slice_gpu.frag) | Investigate a fourth coordinate. Verify a central section before adding controls. |
| [JWildfire Maurer rose](https://github.com/thargor6/JWildfire/blob/33449bbf646ab772aabb3f91718fa63baf62b57e/src/org/jwildfire/create/tina/variation/MaurerRoseFunc.java) | [rose orbit trap](../../shaders/escape_time_family/mandelbrot_variants/exterior_coloring/mandelbrot_orbit_trap_gpu.frag) | A connected polar path and a distance trap answer different questions. Confirm provenance independently before pursuing the path. |
| [Lindenmayer](https://github.com/nylki/lindenmayer/blob/94939c5f9de8de886665f382b4ea55b75192f3bf/README.md) | [l_system_plants_trees](../../shaders/ifs_and_geometric/l_system_plants_gpu.frag) | A branching shader already exists. Compare true symbol rewriting with a small deterministic grammar before proposing an editor. |
| [FastNoiseLite](https://github.com/Auburn/FastNoiseLite/blob/785f37a9ad76e283586a379675085f2063ae03f7/Cpp/FastNoiseLite.h) and [noise-rs](https://github.com/Razaekel/noise-rs/blob/77de33887620c2a7e7263b1d30ef46afbfe705b6/src/utils/noise_map.rs) | [fractal_terrain_noise](../../shaders/cellular_and_stochastic/fractal_terrain_noise_gpu.frag) | Verify seam continuity, coordinate scaling and repeatability before adding similar terrain presets. |

## Reproduce the checks

Snapshot taken 16 December 2026 against Forge `587a7b12a`. The
[public count test](../../test/modules/readme_catalog_claims_test.dart) and
[Explore filter](../../lib/features/catalog/data/catalog_repository.dart)
give **1,106 production entries, 14 hidden legacy copies and 1,092 visible
fractals**. Of those visible entries, 1,091 use 527 distinct shader files.
[Langton's Ant](../../lib/core/modules/fractals/langton_ant_module.dart#L27)
uses a [dedicated simulation view](../../lib/features/viewer/langton_ant_view.dart).
Multiple modules can specialize the same shader, so the number of shader
files alone cannot tell us how many mathematical systems are represented.

For each of 177 unique directory revisions, we inspected the file tree using
Git locally for 100 and GitHub for 77. We selected one file or README per row
and examined selected implementations more closely for the recommendations.
The matrix points to 43 distinct visible module IDs as representative targets.
It is a project comparison, not a count of every upstream formula, an execution
of upstream apps or a proof of absence. In particular, the
[older gap map](../../docs/opensource_audits/gap_map.md) used 338 estimated
entries. Recheck its candidates against the registry.

From the root of a [prepared checkout](../../AGENTS.md#common-offline-integration-gate), run

```bash
./opensource/scripts/clone-all.sh --check
flutter test --no-pub -r expanded opensource/scripts/catalog_matrix_test.dart \
  test/modules/readme_catalog_claims_test.dart \
  test/modules/buddhabrot_full_visual_contract_test.dart \
  test/academic/followup_academic_expansion_test.dart \
  test/docs/third_party_notices_test.dart
```

The [matrix test](../scripts/catalog_matrix_test.dart) checks project uniqueness,
revision and category agreement, row totals and live module-to-shader links.
It tests the ring arithmetic and prints the four image comparisons. It permits
the lower controls to improve. When refreshing the directory, reopen each changed
upstream file at its new revision and re-evaluate the comparison. The offline
test cannot check remote file contents.

Follow the [provenance workflow](reference-corpus-workflow.md) for every idea.
The [directory](../REPOSITORIES.md) records 43 missing and 15 inconclusive
license signals. Named licenses also need a file-level review. Use the
[third-party policy](../../docs/engineering/third-party-content.md) before reuse.
