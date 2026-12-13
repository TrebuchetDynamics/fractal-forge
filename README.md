# Fractal Forge

An open-source fractal explorer for 2D and 3D. Change a formula, choose a palette and save your view as a PNG.

**[Try in browser](https://fractal.trebuchetdynamics.com/)** · **[Google Play](https://play.google.com/store/apps/details?id=com.trebuchetdynamics.fractal.forge&referrer=utm_source%3Dgithub%26utm_medium%3Dreadme%26utm_campaign%3Dget-it-on-play)** · [Releases](https://github.com/TrebuchetDynamics/fractal-forge/releases/latest)

![Two large golden spirals curl across a violet field. Smaller blue spirals repeat along their edges.](assets/readme/julia-coral-reef.webp)

*Julia · Coral Reef* — The same spiral repeats at smaller scales along each arm.

## Try it

Start with **Julia** to see how one number changes the shape of a fractal.

### Browser preview

Open the [web preview](https://fractal.trebuchetdynamics.com/) in a browser with WebGL 2.0.

1. Search the catalog for **Julia** and open the **Julia** card.
2. Open **Presets** and choose **Coral Reef** under **Built-in**. Look for the gold and blue spirals above.
3. In **Color Scheme**, switch from **Ocean** to **Fire**. The shape stays the same.
4. Hold **Edit** to open **Controls**. Change **Julia C (Imag)** from 0.01 to 0.02.

<p align="center">
  <img src="assets/readme/julia-fire-001.webp" width="49%" alt="At 0.01, broad pink spirals fill the upper left and lower right corners.">
  <img src="assets/readme/julia-fire-002.webp" width="49%" alt="At 0.02, the broad spirals give way to two narrow curves with curled tips.">
</p>

*Fire palette · 0.01 on the left, 0.02 on the right.* Zoom in on a curve, then choose **Coral Reef** again to reset the view.

### Install the app

For export, sharing, CPU precision or deep zoom, try an installed build. These features and hardware GPU behavior still need [full browser verification](#platform-support).

- **Android** — Install from [Google Play](https://play.google.com/store/apps/details?id=com.trebuchetdynamics.fractal.forge&referrer=utm_source%3Dgithub%26utm_medium%3Dreadme%26utm_campaign%3Dget-it-on-play) or choose a developer-signed APK for your device from [GitHub Releases](https://github.com/TrebuchetDynamics/fractal-forge/releases/latest). [F-Droid acceptance](docs/engineering/release/FDROID.md) remains unconfirmed.
- **Linux x64** — Look for the Linux archive in [GitHub Releases](https://github.com/TrebuchetDynamics/fractal-forge/releases/latest) or [build locally](#run-it-locally).
- **macOS, Windows and iOS** — [Build from source](#run-it-locally). iOS requires Apple signing.

## Explore the catalog

<p align="center">
  <img src="assets/readme/mandelbrot-moonlit.webp" width="32%" alt="Mandelbrot detail with a silver spiral and a finely branched edge">
  <img src="assets/readme/julia-embossed.webp" width="32%" alt="Embossed Julia with pink and gold branches twisting across black channels">
  <img src="assets/readme/mandelbulb-classic.webp" width="32%" alt="Bronze 3D Mandelbulb with ridges and clusters of small lobes">
</p>

Find these views under **Presets**, from left to right.

| Search for | Choose | Try this |
| --- | --- | --- |
| Mandelbrot | Bas-Relief: Moonlit | Follow the silver spiral inward. |
| Julia | Embossed Julia | Compare the branches with Coral Reef. |
| Mandelbulb | Classic Bulb | Drag to see the ridges from another angle. |

All six images on this page use the app's shaders in Flutter's software test renderer. Your screen shape affects the framing.

The catalog has **1106 production fractals** and 64 color schemes. The count includes each stable, renderable system once. It excludes presets, palettes, camera angles, thumbnails and diagnostics.

### What makes it useful

- **Compare two views.** In the dual Mandelbrot/Julia viewer, long-press a point to set the Julia seed. Try two nearby points and compare the results.
- **Follow the math.** Read the rule or formula in the viewer. Check for **unverified** or **inspired** labels before you use a result as a mathematical example.
- **Keep a view.** Save a preset to return to its settings. Export a PNG to keep the image. Sharing, wallpaper and precision options depend on the platform and module.

<details>
<summary><strong>More names to search for</strong></summary>

| Family | Examples |
| --- | --- |
| Escape time | Burning Ship, Tricorn, Nova, Phoenix |
| Root finding | Newton, Halley, Householder, Traub–Ostrowski |
| Attractors | Clifford, Peter de Jong, Lorenz, Rössler |
| Geometry and tilings | Sierpiński, Koch, Barnsley Fern, Hilbert |
| Cellular and number systems | Wireworld, Langton, Farey, Ulam |
| Fractalish motion | Arachnid lattices, radial sigils, aurora tides |
| 3D and hypercomplex | Mandelbox, pseudo-Kleinian, Quaternion Julia |

</details>

<details>
<summary><strong>Number Walls, prime walks and Fourier tools</strong></summary>

**Number Walls** show how determinants from six sequences behave modulo a prime. Pick a prime or enter decimal digits and select **Apply**. Tap a cell, or focus the plot and use the arrow keys, to read its row, column, modulus and residue. Self-similarity depends on the sequence and prime.

Large primes can take time to verify. **Cancel** stops the check. **Continue checking** increases the trial-division budget. Invalid or unverified edits, imports and restored sessions preserve the last completed field and settings.

Dart computes the integers. The GPU samples the finished field. CPU mode draws it with Canvas, and Auto can fall back to Canvas. [Image, export and device checks](docs/engineering/spec.md#number-walls-and-modular-windows) remain separate.

**Gaussian prime walks** let you explore reachable points within a bounded map. The [GaussianMoatMap status](PRD.md#gaussian-moat-walking-visualization) distinguishes source integration and earlier Linux and Chromium runs from Play release inclusion.

**Fibonacci prime-degree Julia** shows escape bands in a fixed-c diagonal slice. Its legend explains numerical limits and the finite iteration budget. The CPU renders RGB and exports the frozen view as a PNG without transparency. See the [math](research/fibonacci-prime-degree-julia.md) and [remaining platform checks](docs/engineering/test-plan.md#fibonacci-prime-degree-julia-verification).

**Fourier View** shows the spectrum of a finite image. **Fractal Uncertainty Lab** runs finite-mask experiments. Neither plays audio or proves a continuous theorem. [Fourier Music was removed](docs/research/fractal-uncertainty-and-fourier-mode.md).

</details>

## Controls

Drag to pan in 2D or rotate in 3D. Pinch or scroll to zoom. Double-tap a point to zoom in 2× around it.

| Action | What to try |
| --- | --- |
| Hold **Edit** | Open **Controls**. On a phone, adjust one selected parameter while keeping the canvas in view. |
| Hold **Save** | Open **Save & share** when quick save is available. Choose **Save image** for a file. |
| Tap **Play** | Play the current camera loop. If no loop is ready, start automatic exploration where available. |
| Hold **Play** | Open **Camera looper**. Set two or more distinct points and preview the path. |

<details>
<summary><strong>Animate a Quaternion Julia 3D slice</strong></summary>

1. Open **Quaternion Julia 3D** and choose a starting value for **4D Slice**.
2. Hold **Play** and select **Set A**.
3. Change only **4D Slice**. Hold **Play** again and select **Set B**.
4. Choose a duration of up to 15 seconds. Select **Preview** to watch the slice change and return.

Camera playback stops when you leave the viewer or put the app in the background. Reduced motion disables live shader animation driven by time. The [camera looper](lib/features/looper/looper_controller.dart) is silent. It [replaced the eight-second parameter loop](docs/engineering/release/PLAY_1.1.121.md#what-changed-since-the-published-11120).

</details>

## Privacy, accessibility and security

The production app works offline without an account. It has no ads, tracking, remote analytics or remote crash reporting. It sends no personal information to Trebuchet Dynamics. Settings, presets and history stay on your device. You choose where to save exports and whether to share diagnostics.

You can enable high contrast, reduce motion and change touch target sizes. The viewer also has screen-reader labels.

Read the [privacy policy](https://fractal.trebuchetdynamics.com/privacy-policy) or its [source](web/privacy-policy.html). Follow the [security policy](SECURITY.md) to report vulnerabilities **privately** through GitHub Security Advisories.

## Run it locally

### Prerequisites

Use the [pinned Flutter SDK](fdroid/flutter.version) and its bundled Dart SDK. Do not upgrade Dart separately. You need Chrome with WebGL 2.0 for the browser preview or compatible graphics drivers for a native build.

For a new environment, follow the [Flutter installation guide](https://docs.flutter.dev/install). On a provisioned offline machine, use the [existing SDK and caches](AGENTS.md#common-offline-integration-gate) and the locked setup under [Testing](#testing). Leave the shared SDK unchanged.

For a fresh checkout with network access, run the Chrome preview.

```bash
git clone https://github.com/TrebuchetDynamics/fractal-forge.git
cd fractal-forge
flutter pub get
flutter run -d chrome
```

When the catalog opens, try [the Julia walkthrough](#browser-preview). To test the threaded Rust bridge, [build the web bundle and serve it with isolation headers](CONTRIBUTING.md#building-the-web-bridge).

<details>
<summary><strong>Build for Linux, Android, macOS, Windows or iOS</strong></summary>

Linux, Android, macOS and x64 Windows include the Rust core by default. Follow the [native setup guide](docs/engineering/development/DEVELOPMENT.md#rust-core-for-linux-android-windows-and-macos) to install the [pinned Rust toolchain](rust/rust-toolchain.toml) and prepare its locked crate cache. The build runs Cargo offline. Use the same `CARGO_HOME` for both steps.

List the available targets, then run the app. This example selects Linux. For another target, replace `linux` with its device ID.

```bash
flutter devices
flutter run -d linux
```

For iOS, use Xcode, Apple signing and a Metal-capable target. See the [contributor guide](CONTRIBUTING.md) for builds and project structure.

</details>

### Testing

<details>
<summary><strong>Run focused checks or a device test</strong></summary>

Prepare the checkout with the pinned SDK and provisioned cache. These focused checks cover the analyzer and Flutter tests.

```bash
flutter pub get --offline --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
```

For a local integration run, set `DEVICE_ID` to an authorized target ID from `flutter devices`.

```bash
flutter test --no-pub integration_test/ -d "${DEVICE_ID:?}"
```

Use the [designated Waydroid instance](docs/engineering/testing/waydroid-headless.md) for Android testing and the [reserved-port wrapper](docs/engineering/runbook.md#owned-linux-runtime-with-reserved-ports) for Linux host protocol tests.

</details>

The [full offline check](docs/engineering/test-plan.md#common-offline-gate) also runs Rust, Python and Bats checks and verifies both lockfiles. [Focused tests](test/README.md) cover only part of that check. Device runs, browser checks and release qualification are separate.

## How it renders

The Flutter viewer uses one `FractalController` for the current view, parameters, presets, history and export. [ModuleRegistry](lib/core/modules/module_registry.dart) supplies each module's controls, presets and rendering rules. For example, the [Julia module](lib/core/modules/fractals/julia_module.dart) passes the seed, zoom and palette to its [GLSL shader](shaders/escape_time_family/core/julia_gpu.frag).

- **Realtime GPU** updates the image as you move or edit a parameter.
- **Extended GPU preview** uses double-float arithmetic or perturbation for deeper zoom on supported modules.
- **CPU Precision** refines a view more slowly. It requires a native CPU formula. A synthetic fallback does not qualify.

A preview alone cannot establish that an export matches the view. See the [rendering interface](docs/engineering/spec.md#rendering-interface), [backend matrix](docs/engineering/rendering/renderer_backend_matrix.md) and [formula coverage limits](docs/engineering/rendering/formula_coverage_limitation.md).

## Platform support

Android is the primary mobile target. The web build is a JavaScript and WebGL 2.0 preview. Linux, macOS and Windows are development targets. GPU and driver support vary. iOS is a build target.

**Cross-platform verification remains open.** The [release contract](PRD.md#active-release-contract) requires the same journey on Android, web and Linux. A user must be able to browse, edit, inspect the math and export a nonblank PNG that matches the view and settings.

The [verification plan](docs/engineering/test-plan.md#accepted-cross-platform-release-journey) rules out crashes and silent placeholders. Updates must preserve existing IDs, favorites and saved presets. The app must label unverified or inspired entries clearly. The gallery illustrates individual presets only.

## Contributing

Start with the [contributor guide](CONTRIBUTING.md). Useful contributions include clearer presets, more accurate shaders, better thumbnails, accessibility fixes, browser tests and documentation.

Read the [third-party content rules](docs/engineering/third-party-content.md) before you copy anything. Credit sources in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) in the same change. Include techniques, papers and visual ideas even when you write the implementation yourself.

## Current development priority

[Improve existing views first](PRD.md#quality-first-planning-priority). Start with compact viewer navigation. Then check a range of systems for useful defaults, precise controls and matching PNG exports.

[GitHub Issues](https://github.com/TrebuchetDynamics/fractal-forge/issues) is the only work queue. Orbi delivers changes through task branches and pull requests. The [older task records](tasks/items/) preserve history.

<details>
<summary><strong>What has reached the source tree?</strong></summary>

The [phone viewer changes](https://github.com/TrebuchetDynamics/fractal-forge/issues/30) include [direct access to controls](lib/features/viewer/chrome/viewer_tools.dart), [single-parameter editing](lib/features/viewer/chrome/fractal_controls_hud.dart) and [history in short landscape views](lib/features/history/history_sheet.dart). The Gaussian map and walk are also in the source. Local checks cannot establish release inclusion or device support. The OpenAI math shortlist remains a proposal.

</details>

## Project references

- [Product contract](PRD.md) · [System specification](docs/engineering/spec.md) · [Changelog](CHANGELOG.md)
- [Documentation index](docs/README.md) · [Work queue and history](docs/README.md#queues-and-history) · [Operations runbook](docs/engineering/runbook.md)
- [Performance](docs/engineering/performance/README.md) · [Shader optimization](docs/engineering/performance/SHADER_OPTIMIZATIONS.md) · [Linux catalog audit](docs/engineering/performance/LINUX_FRACTAL_AUDIT.md)

<details>
<summary><strong>Historical plans and evidence</strong></summary>

The [task items](tasks/items/), [goals](tasks/goals/), [archive](todo.archive.md), [readiness snapshot](docs/planning/PRD.md), [pipeline snapshot](docs/planning/PIPELINE_STATE.md) and [launch ladder](docs/planning/LAUNCH_LADDER.md) describe earlier work. They do not determine current eligibility. The [current release policy](PRD.md#active-release-contract) excludes GitLab CI and GitLab releases. Older GitLab artifacts remain historical evidence.

</details>

## License

Fractal Forge is open source under the [Apache License, Version 2.0](LICENSE).

Copyright 2026 Trebuchet Dynamics. See [NOTICE](NOTICE) for the project attribution and [Third-party notices and credits](THIRD_PARTY_NOTICES.md) for other authors, sources and licenses.

## Acknowledgments

Fractal Forge uses [Flutter](https://flutter.dev). Thanks to everyone who builds and tests the catalog. The [credits](THIRD_PARTY_NOTICES.md#registry) include Inigo Quilez for work on cosine palettes, distance functions and relief shading.
