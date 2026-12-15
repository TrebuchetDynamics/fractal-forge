# Fractal Forge

Fractal Forge is an open-source 2D and 3D explorer with deep zoom and a linked Mandelbrot/Julia viewer. Browse 1,092 fractal entries in **Explore**.

[![Flutter checks](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/flutter.yml/badge.svg?branch=main)](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/flutter.yml)
[![Rust checks](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/rust.yml/badge.svg?branch=main)](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/rust.yml)
[![Latest release](https://img.shields.io/github/v/release/TrebuchetDynamics/fractal-forge)][releases]
[![Apache 2.0](https://img.shields.io/badge/license-Apache_2.0-5053a6)](LICENSE)
[![Orbi deliveries](https://beta.orbi.build/proof/TrebuchetDynamics/fractal-forge/badge.svg)](https://beta.orbi.build/proof/TrebuchetDynamics/fractal-forge?ref=badge-fractal-forge)

**[Try in browser][web]** · **[Google Play][play]** · [Releases][releases]

![Two large golden spirals curl across a violet field. Smaller blue spirals repeat along their edges.](assets/readme/julia-coral-reef.webp)

*Julia · Coral Reef* — The same spiral repeats at smaller scales along each arm.

[Try it](#try-it) · [Features](#features) · [Install](#install) · [Controls](#controls) · [Build](#build-from-source) · [Privacy and accessibility](#privacy-and-accessibility) · [Contribute](#contributing)

## Try it

Open the [browser preview][web] to see how one number changes a Julia set.

1. Under **Start here**, open **Julia**.
2. Right-click the image (on touch, press and hold). Choose **Open Presets**, then **Coral Reef** under **Built-in**.
3. Open **Tools** and click the gear beside **Next palette**. In **Color Scheme**, switch from **Ocean** to **Fire**, then close the panel. The shape stays the same.
4. Choose **Tools** → **Controls**. Move the **Julia C (Imag)** slider from 0.01 to 0.02, then close the panel.

<p align="center">
  <img src="assets/readme/julia-fire-001.webp" width="49%" alt="At 0.01, broad pink spirals fill the upper left and lower right corners.">
  <img src="assets/readme/julia-fire-002.webp" width="49%" alt="At 0.02, the broad spirals give way to two narrow curves with curled tips.">
</p>

*Fire palette · 0.01 on the left, 0.02 on the right.* Zoom in on a curve, then choose **Coral Reef** again to reset the view.

## Features

**Explore two fractals side by side.** Open **Mandelbrot + Julia** and click or tap a point on the left. That point sets the seed for the Julia set on the right. Try a point just inside the Mandelbrot set, then one just outside. Watch where the Julia set breaks apart.

**Browse the catalog.** Search for a name below, then try one of **64 color schemes**. The [catalog badge](docs/README.md#catalog-and-rendering) includes legacy copies hidden from Explore. This table counts each visible fractal once.

| Group | Try |
| --- | --- |
| Complex dynamics (466) | Julia, Burning Ship, Phoenix |
| Maps, flows and attractors (255) | Clifford, Lorenz, Rössler |
| IFS and geometric constructions (99) | Barnsley Fern, Sierpiński, Koch |
| Cellular automata and growth (102) | Wireworld, Langton |
| 3D and hypercomplex (71) | Mandelbulb, Mandelbox, Quaternion Julia 3D |
| Root finding (48) | Newton, Halley, Householder |
| Other (51) | Penrose tiling, Ulam spiral, Number Walls |

**Keep a view.** Save a preset to revisit the settings or export a PNG to share the image.

**Zoom deeper.** On supported fractals, **Extended GPU preview** uses double-float arithmetic or perturbation to preserve detail as you zoom. **CPU Precision** takes longer to redraw the view at higher precision.

<p align="center">
  <img src="assets/readme/mandelbrot-moonlit.webp" width="32%" alt="Mandelbrot detail with a silver spiral and a finely branched edge">
  <img src="assets/readme/julia-embossed.webp" width="32%" alt="Embossed Julia with pink and gold branches twisting across black channels">
  <img src="assets/readme/mandelbulb-classic.webp" width="32%" alt="Bronze 3D Mandelbulb with ridges and clusters of small lobes">
</p>

*From left to right, try Mandelbrot → Bas-Relief: Moonlit, Julia → Embossed Julia and Mandelbulb → Classic Bulb. Drag the bulb to see its ridges from another angle.*

<sub>All six images use the app’s shaders in Flutter’s software test renderer. Framing varies with screen shape.</sub>

### Math tools

- **Number Walls** show patterns in a sequence when you take determinants modulo a prime.
- **Gaussian prime walks** show which primes you can reach with a given step limit.
- **Fibonacci prime-degree Julia** shows escape bands along a diagonal slice.
- **Fourier View** shows the spatial frequencies of the current image in the installed app. The browser preview keeps Fourier settings and the Uncertainty Lab available without spectrum analysis.
- **Fractal Uncertainty Lab** shows how much of a signal’s energy can fit inside two fractal patterns, one on a grid and one in its frequency spectrum.

[Read about the math and numerical limits](docs/README.md#math-tools).

## Install

| Platform | Install and status | Known limits |
| --- | --- | --- |
| Android | Released on [Google Play][play] and as [signed APKs][releases] | Choose `arm64-v8a` for most phones. |
| Linux | [Release archive][releases] | x64 with GPU drivers. |
| Web | [Browser preview][web] | Requires WebGL 2.0. Use an installed build for export, sharing, CPU precision and deep zoom. |
| macOS, Windows | [Build from source](CONTRIBUTING.md#development-setup) | Native build tools and GPU drivers required. |
| iOS | [Build in Xcode](https://docs.flutter.dev/platform-integration/ios/setup) | Mac and signing required for device installs. |

## Controls

Drag to pan in 2D or rotate in 3D. Pinch or scroll to zoom. Double-tap a point to zoom in 2× around it.

With the viewer focused, use the **arrow keys** to pan, `=` and `-` to zoom, and `R` to reset. On desktop, click and hold for the same options as a long press.

- Hold **Edit** to open **Controls**. On a phone, adjust one selected parameter while keeping the canvas in view.
- Hold **Play** to open **Camera looper**. Set **A** and **B** at different views, then press **Play** to travel between them.
- Hold **Save** to open **Save & share** when quick save is enabled. Choose **Save image** for a PNG.

## Build from source

For a local web preview, use Git, Chrome with WebGL 2.0 and [Flutter 3.47.9](https://docs.flutter.dev/install/archive) with its bundled Dart SDK.

Run `git clone --branch 3.47.9 https://github.com/flutter/flutter.git flutter-3.47.9` and add the new `flutter-3.47.9/bin` directory to your `PATH` before any other Flutter SDK.

```bash
git clone https://github.com/TrebuchetDynamics/fractal-forge.git
cd fractal-forge
flutter pub get
flutter run -d chrome
```

For native builds and tests, see [development setup](CONTRIBUTING.md#development-setup).

## Privacy and accessibility

The production app works offline without an account. It has no ads, tracking, remote analytics or remote crash reporting. It sends no personal information to Trebuchet Dynamics. Settings, presets and history stay on your device. You choose where to save exports and whether to share diagnostics.

Enable high contrast, reduce motion or enlarge touch targets. Screen-reader labels identify viewer controls and report parameter values. In **Number Walls**, focus the grid and use the arrow keys to hear the row, column, modulus and residue. The [accessibility audit](docs/qa/accessibility_audit.md) records a partial TalkBack test on Android.

Read the [privacy policy](https://fractal.trebuchetdynamics.com/privacy-policy) or [report a vulnerability privately](SECURITY.md).

## Contributing

See the [contributor guide](CONTRIBUTING.md) and [documentation](docs/README.md) to improve a preset, check a formula or fix an accessibility issue.

## License and credits

Copyright 2026 Trebuchet Dynamics. Fractal Forge uses the [Apache License, Version 2.0](LICENSE). See [NOTICE](NOTICE) and [third-party credits](THIRD_PARTY_NOTICES.md).

Built with Flutter, Rust and `flutter_rust_bridge`. Thanks to Inigo Quilez for work on cosine palettes, distance functions and relief shading, and to everyone who builds and tests the catalog.

[web]: https://fractal.trebuchetdynamics.com/
[play]: https://play.google.com/store/apps/details?id=com.trebuchetdynamics.fractal.forge
[releases]: https://github.com/TrebuchetDynamics/fractal-forge/releases/latest
