# Fractal research library

[Browse **177 projects**](REPOSITORIES.md) · [Clone selected projects](repos/README.md) · [Check a source before reuse](docs/reference-corpus-workflow.md)

Start with a rendering question, find a small comparison, and record what you observed.
Each project in the directory links to a specific revision. You can read it on GitHub
without downloading anything. The app builds independently of this folder.

## Compare with Fractal Forge

Use the [project matrix](MATRIX.md) to find a source file, its closest Forge
renderer and a comparison to run. The [ranked findings](docs/catalog-opportunities.md)
cover new maps and 3D systems, existing variants to check before adding more,
and measured control behavior in Buddhabrot Full. The [reproduction steps](docs/catalog-opportunities.md#reproduce-the-checks)
work without the external clones.

### Search and export offline

From the checkout root, use the [pinned offline setup](../AGENTS.md#common-offline-integration-gate) and run:

```bash
flutter pub get --offline --enforce-lockfile
./opensource/scripts/clone-all.sh --check
flutter test --no-pub --dart-define=WRITE_CATALOG_MATRIX=true opensource/scripts/catalog_matrix_test.dart
```

Open `build/catalog-matrix.html` directly in a browser. No server or clones are
needed. Keep the file in `build/` for local links; following GitHub links needs a
connection. Normal tests do not write this ignored file. Regenerate it after
changing the inputs. The **Projects** view preserves the dated [matrix](MATRIX.md)
and [ranked decisions](docs/catalog-opportunities.md); **Explore entries** uses the
visible production registry at generation time.

Search any field or select a category. Try **Add** and **renderers** together.
**Export CSV** downloads only matching rows in display order. If nothing matches,
use **Reset**. Switching datasets clears filters. UTF-8 CSV columns, in order:

- Projects: `project,revision,category,license,action,topic,module,experiment,source,renderer`
- Explore entries: `label,module,catalogId,category,aliases,renderer`

`license` is a directory signal, not permission. `source` is the pinned project file URL;
`renderer` is a checkout-relative shader or view path. Excluded projects have no
module or renderer. Aliases are separated by semicolons. Formula-like cells get a
leading apostrophe for spreadsheet safety.

To verify the page offline with an existing Python Playwright and headless Chromium
(verification only), run `python3 opensource/scripts/test_catalog_browser.py build/catalog-matrix.html`.

## Pick a starting point

| Question | Compare | What to measure |
| --- | --- | --- |
| When do neighboring pixels map to the same point? | [DeepDrill and KF2](REPOSITORIES.md#renderers) with [rust-fractal-core](REPOSITORIES.md#deep-zoom) | Hold center, scale, dimensions and iteration limit fixed. Record the first mismatching pixel and its coordinates. |
| Can a phone keep a selected point under the finger? | [Flutter, Android](REPOSITORIES.md#mobile) and [Metal viewers](REPOSITORIES.md#apple-metal) | Zoom at an off-center point, then reverse the gesture. Measure drift in logical pixels. |
| What changes when a shader moves to the browser? | [WebGPU, WebGL and Godot](REPOSITORIES.md#browser-webgpu) with [desktop viewers](REPOSITORIES.md#desktop-classics) | Compare the same viewport at two pixel ratios. Check orientation, edge samples and color space separately. |
| Why do two fern images differ? | [fernery, xirho and barnsley](REPOSITORIES.md#flames-ifs) | Fix transform weights, seed where supported, warm-up and sample count. Compare occupied cells before applying color. |
| Does a grammar expand as expected? | [L-system interpreters](REPOSITORIES.md#lsystems) | Record the symbol count, branch depth and final turtle position after each generation. |
| Are nearby attractors really distinct? | [Dynamics tools](REPOSITORIES.md#dynamics) and [specialized plots](REPOSITORIES.md#specialized) | Vary the discarded transient and sample count. Record how often a point changes basin. |
| Where does a terrain seam come from? | [Noise and landscape tools](REPOSITORIES.md#terrain) | Generate adjacent tiles at the same scale and compare shared edge samples. |
| Is the mismatch in the formula or the renderer? | [Formula collections](REPOSITORIES.md#formula-catalogs), [small CLI examples](REPOSITORIES.md#cli-small) and [graphics toolkits](REPOSITORIES.md#research-toolkits) | Compare a short orbit first, then the escape count, then its displayed color. |

## Find one project

Run these commands from the root of Fractal Forge. The first three work offline.

```bash
./opensource/scripts/clone-all.sh --check
./opensource/scripts/clone-all.sh --search perturbation
./opensource/scripts/clone-all.sh --repo zephyrtronium/xirho --dry-run
./opensource/scripts/clone-all.sh --repo zephyrtronium/xirho
```

The last command makes one shallow clone. With no arguments the helper downloads
the entire standard set. Use [the command guide](repos/README.md) for large projects,
updates, and the two historical deep-zoom locations.

## Read the research

| If you need… | Read |
| --- | --- |
| A searchable source inventory and its selection rules | [Project directory](REPOSITORIES.md) and [unresolved names and redirects](docs/landscape-unresolved.md) |
| A worked source record with a formula and test | [Mandelbrot mix](docs/mandelbrot-mix-source.md) |
| Historical side-by-side comparisons | [19-entry catalog](docs/CATALOG.md) and [broader landscape](docs/open-source-fractal-generators-landscape.md) |
| Earlier shader investigations | [Eight code studies](docs/opensource-tools-fractals.md) and [archived refactor proposals](docs/refactor-plan.md) |
| Precision evidence | [Deep-zoom experiments and source revisions](docs/deep-zoom-precision-ladder-extraction.md) |
| Visual comparisons | [Color and sampling studies](docs/visual-fidelity-extraction.md) and [historical audit plan](docs/visual-fidelity-audit-plan.md) |

Historical studies retain their original claims and test results. Check the
[product contract](../PRD.md) and [current evidence guide](../docs/README.md#artifact-roles-and-evidence-boundaries)
before relying on them. Keep clones local under [repos/](repos/README.md).
A listing gives no permission to import code, assets or techniques. Follow the
[provenance workflow](docs/reference-corpus-workflow.md) and [third-party rules](../docs/engineering/third-party-content.md).
