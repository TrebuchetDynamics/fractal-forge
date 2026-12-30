# Fractal Forge

Make your own fractal image in the browser without an account. [Change one number](#try-it) in this Julia set to turn broad spirals into thin hooks.

**[Open Julia · Coral Reef in your browser][coral-reef]** · [Browse the gallery](docs/gallery.md) · [Install the app](#install)

[![Two large golden spirals curl across a violet field. Smaller blue spirals repeat along their edges.](assets/readme/julia-coral-reef.webp)][coral-reef]

*Julia · Coral Reef* — The same spiral repeats at smaller scales along each arm.

[![Flutter checks](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/flutter.yml/badge.svg?branch=main)](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/flutter.yml)
[![Rust checks](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/rust.yml/badge.svg?branch=main)](https://github.com/TrebuchetDynamics/fractal-forge/actions/workflows/rust.yml)
[![Latest release](https://img.shields.io/github/v/release/TrebuchetDynamics/fractal-forge)][releases]
[![Apache 2.0](https://img.shields.io/badge/license-Apache_2.0-5053a6)](LICENSE)
[![Orbi deliveries](https://beta.orbi.build/proof/TrebuchetDynamics/fractal-forge/badge.svg)](https://beta.orbi.build/proof/TrebuchetDynamics/fractal-forge?ref=badge-fractal-forge)

The [browser preview][web] needs WebGL 2. If your device doesn’t support it, [install the app](#install).

**[Google Play][play]** · [Releases][releases]

<!-- Third-party: readme-fdroid, see THIRD_PARTY_NOTICES.md -->
[<img src="https://f-droid.org/badge/get-it-on.png" alt="Get it on F-Droid" height="60">][fdroid]

[Try it](#try-it) · [Features](#features) · [Install](#install) · [Controls](#controls) · [Build](#build-from-source) · [Privacy and accessibility](#privacy-and-accessibility) · [Contribute](#contributing)

## Try it

1. [Open Coral Reef][coral-reef]. Look for two golden spirals.

   If you see the catalog instead, choose **Start here → Julia**. Right-click the image or press and hold it, then choose **Open Presets → Built-in → Coral Reef**.
2. Hold **Color** (the palette icon on the bottom or side toolbar) until the choices appear. Choose **Fire** and close the panel. A quick tap shuffles the colors instead.
3. Tap **Controls** (the sliders at the top). The matching sliders on the toolbar are **Edit**. Hold **Edit** for the same settings; tapping it shuffles the parameters.
4. Scroll to **Julia C (Imag)**. On a phone, tap its name to see the slider. Nudge it from **0.01** to **0.02**, then close the panel.
5. Tap **Share** in the top corner. If needed, expand **Image settings** and set **Format** to **PNG**. Choose **Save** to download the image. If downloads aren’t available, [use an installed app](#install).

<p align="center">
  <img src="assets/readme/julia-fire-001.webp" width="49%" alt="At 0.01, broad turquoise and gold spirals fill opposite corners of a pink field.">
  <img src="assets/readme/julia-fire-002.webp" width="49%" alt="At 0.02, two thin blue curves curl into hooks against pink and violet.">
</p>

*Fire palette.* At **0.01** (left), broad spirals fill opposite corners. At **0.02** (right), look for two thin blue curves that curl into hooks.

**Got a different shape or color?** [Reopen Coral Reef][coral-reef] or choose it again under **Open Presets → Built-in** to restore the starting view.

### Keep a view

- **Image:** **Share → Save** keeps a still picture. Sharing the image directly with another app requires an installed build.
- **Interactive link:** **Share → Copy link** gives you a URL that reopens your edited view so you can keep exploring.
- **Preset:** Right-click or hold the image, choose **Open Presets**, enter a name and select **Save Preset**. Revisit the settings under **Your presets** on this device.

[Try another view in the gallery](docs/gallery.md) · [Install Fractal Forge](#install)

## Features

Fractal Forge is an open-source 2D and 3D fractal explorer with deep zoom and a linked Mandelbrot/Julia viewer. Browse 1,098 fractal entries in **Explore**.

**Explore two fractals side by side.** Open **Mandelbrot + Julia** and click or tap a point on the left. That point sets the seed for the Julia set on the right. Try a point just inside the Mandelbrot set, then one just outside. Watch where the Julia set breaks apart.

![The linked viewer shows a black Mandelbrot silhouette edged in cyan on the left and a chain of branching Julia islands on the right, both on pink.](assets/readme/linked-viewer.webp)

*Mandelbrot + Julia · Spiral Galaxy* — Press `-` six times to fit both shapes in the viewer.

**Browse the catalog.** Select **Deep zoom** next to **Explore** to see fractals whose opening preset supports deep zoom on a working GPU. The count reflects your collection, search, category and dimension, not your device. The catalog remembers this filter. Select it again to turn it off without changing your other filters.

Search for a fractal below, then try one of **64 color schemes**. The pictures follow the table from left to right, one row at a time.

| Group | Fractal · preset |
| --- | --- |
| Complex dynamics (466) | Mandelbrot · Bas-Relief: Moonlit |
| Maps, flows and attractors (257) | Lorenz Attractor (2D) · Default |
| IFS and geometric constructions (99) | Sierpinski Carpet · Classic |
| Cellular automata and growth (101) | Rule 90 Linear CA · Classic |
| 3D and hypercomplex (76) | Mandelbulb · Classic Bulb<br>Mandelbox · Default |
| Root finding (48) | Newton Fractal (z³ - 1) · Default |
| Other (51) | Penrose Tiling (P3) · Classic |

<p align="center">
  <img src="assets/readme/mandelbrot-moonlit.webp" width="23%" alt="A silver Mandelbrot spiral with a finely branched edge curls into black.">
  <img src="assets/readme/lorenz.webp" width="23%" alt="Yellow, cyan and purple Lorenz orbits trace two butterfly wings against black.">
  <img src="assets/readme/sierpinski-carpet.webp" width="23%" alt="Tiny cyan and violet squares surround a large pink square in the Sierpinski carpet.">
  <img src="assets/readme/rule-90.webp" width="23%" alt="Rule 90 builds nested triangles from rows of blue, green and pink cells on charcoal."><br>
  <img src="assets/readme/mandelbulb-classic.webp" width="23%" alt="A bronze Mandelbulb has ridges covered in clusters of smaller lobes.">
  <img src="assets/readme/mandelbox.webp" width="23%" alt="A stone-grey Mandelbox has a stepped silhouette and rows of finely carved recesses.">
  <img src="assets/readme/newton.webp" width="23%" alt="Three Newton basins meet along chains of pink, yellow and turquoise lobes.">
  <img src="assets/readme/penrose.webp" width="23%" alt="Violet lines form a Penrose tiling of interlocking stars and diamonds on black.">
</p>

*Default* is the opening view. For named presets, right-click the canvas or press and hold it, then choose **Open Presets**. [See all 50 views in the gallery](docs/gallery.md).

**Zoom deeper.** On supported fractals, **Extended GPU preview** uses double-float arithmetic or perturbation to preserve detail as you zoom. **CPU Precision** takes longer to redraw the view at higher precision.

![Fine green and orange branches curl into a ring of spirals around a blue heart-shaped region in the Mandelbrot set.](assets/readme/mandelbrot-deep-spiral.webp)

*Mandelbrot · Deep Spiral · 118,688×* — Start at the preset’s 500× zoom and press `=` 30 times without panning. [Reproduce the CPU render](docs/gallery.md#deep-spiral).

<sub>The linked viewer is a browser screenshot. The other images use the app’s renderers in Flutter tests. Framing varies with screen shape.</sub>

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
| Android | [Google Play][play], [F-Droid][fdroid] or [Signed APKs on GitHub][releases] | The F-Droid catalog can lag behind the latest stable GitHub release. |
| Linux | [Release archive][releases] | x64 with GPU drivers. |
| Web | [Browser preview][web] | Requires WebGL 2.0. Web previews with image export support PNG downloads. Use an installed build for sharing, CPU precision and deep zoom. |
| macOS, Windows | [Build from source](CONTRIBUTING.md#development-setup) | Native build tools and GPU drivers required. |
| iOS | [Build in Xcode](https://docs.flutter.dev/platform-integration/ios/setup) | Mac and signing required for device installs. |

### Android updates

Back up your presets and saved work before switching channels. For an in-place update, check that the signing certificate is compatible with the installed app and that the APK has a higher Android `versionCode`. Compare codes, not just version names. If signatures are incompatible, stay with your current channel. If the catalog is behind, wait for a newer build.

To check the latest stable **GitHub** APK from this checkout (not an F-Droid update):

1. Match the APK to your device’s processor architecture (ABI): `arm64-v8a` for most phones, `armeabi-v7a` for 32-bit ARM or `x86_64` for 64-bit x86.
2. Run `./install.sh --verify-only arm64-v8a`, substituting your ABI. This downloads without installing and checks the APK against the official GitHub release’s SHA-256 digest and the signing certificate pinned in `install.sh`. It also checks the package, version name and ABI, **not** compatibility with an installed app. Stop on a checksum or signer mismatch.
3. Only if you want to install, run `adb devices -l`, then `./install.sh --device SERIAL` with the selected device’s serial number. This detects its ABI, downloads and verifies the APK again, then requests installation.

The script requires Bash, curl, jq, sha256sum and Android SDK tools (`aapt`, `apksigner`, plus `adb` for installation).

[Android developer verification][verification] depends on the device, distribution channel and rollout. If you can’t install the app, open the [browser preview][web] without an APK or store account.

## Controls

### Tap or hold?

- **Controls** (header sliders): Tap to open settings. On a phone, adjust one selected parameter while keeping the canvas in view.
- **Edit** (toolbar sliders): Tap to shuffle parameters without moving the camera. Hold to open **Controls**.
- **Color** (toolbar palette): Tap to shuffle colors. Hold to choose a palette or use **Next palette**.
- **Share** (top corner): Tap for save and link options. Where supported, hold to save immediately with your last successful image settings (initially a screen-size PNG).

Swipe along the bottom toolbar or side rail to reach more tools. Restore hidden buttons in **Settings → Controls**. On desktop, hover for a tool’s name and click and hold for a long press.

Use **Tab** to focus a tool, **Enter** to tap and **Shift+Enter** to hold. To dismiss a panel, tap outside it, use **Close** or press **Escape** or **Back**. See [accessibility options](#privacy-and-accessibility).

### Move around

Drag to pan in 2D or rotate in 3D. Pinch or scroll to zoom. Double-tap a point to zoom in 2× around it.

With the viewer focused, use the **arrow keys** to pan, `=` and `-` to zoom, and `R` to reset.

### More tools

- Hold **Mix** for random options or **Undo** to redo.
- Hold **Fullscreen** to change **Auto-hide exit button** in a floating panel without entering fullscreen. Tap **Fullscreen** to hide the controls. You can still pan, pinch, scroll and double-tap. If the exit button fades after four seconds, tap once to reveal it without changing the artwork, then tap **Exit fullscreen view**. **Back** or **Escape** closes an open panel first, then exits fullscreen.
- Tap **Kaleidoscope**, **Fourier** or **Text** to toggle an available effect. Hold the button or press **Shift+Enter** for settings. Text shows the fractal name until you save your own words.
  - Hold **Kaleidoscope** to choose 4–16 wedges in even steps, drag **Rotation**, or change mirroring. Dedicated kaleidoscope fractals keep the effect on. Leave one to restore your previous settings.
  - Hold **Fourier** to choose Split or Spectrum, resolution, Hann windowing and DC removal. Analysis requires an installed app. If startup fails, tap **Retry** or tap Fourier again.
  - Changes appear live when the effect is on. When it’s off, your choices are ready for the next tap. Opening, switching or closing panels doesn’t toggle either effect.
  - Hold **Text** to preview a multiline caption and choose **Small**, **Standard** or **Large**. Scroll the panel if the keyboard leaves little room. **Save** keeps the caption and size for the viewer and supported still images. **Cancel**, Back, tapping outside or choosing another tool discards edits. To remove a caption, use **Clear** then **Save**. Tap **Text** again to show the fractal name.
- Tap **Play** to run or pause your camera loop, or to explore automatically if there’s no loop. Hold **Play** to open the floating panel without starting playback. Opening it stops a running loop.
  - In **Loop**, set **A**, drag or zoom outside the panel, then set **B**. Expand the panel for timing, preview and GIF export. **Back** closes the panel without losing your points.
  - In **Explore**, choose the speed, whether to continue to another fractal and the tour length. Use the playback buttons here to explore even with a saved loop. Switching sections alone doesn’t start or resume motion.
- In **Share**, pan or zoom outside the panel to reframe the preview. Expand **Image settings** to choose the format, resolution and quality or PNG transparency. On supported devices, choose **Set as Wallpaper**.
  - Closing the panel discards image edits. **Include interactive link** is remembered separately and controls the image caption, not **Copy link**. If Share is hidden, enable **Settings → Controls → Show Share**.

### Change the language

Open **Settings → Language** and choose a language by its native name. The change takes effect immediately without closing your work. The app remembers your choice on this device. Choose **System** to follow your device’s preferred languages again. If none match, the app uses English.

The 22 choices are English, Español, Português (Brasil), हिन्दी, Bahasa Indonesia, Русский, Deutsch, Français, 日本語, Türkçe, العربية, Tiếng Việt, 한국어, Italiano, Polski, ไทย, বাংলা, اردو, Filipino, 繁體中文, Українська and فارسی. Portuguese uses Brazilian Portuguese. For Traditional Chinese, select 繁體中文 if your device doesn’t specify the script or region.

## Build from source

### Linux

Install the [Linux desktop tools](https://docs.flutter.dev/platform-integration/linux/setup), [Flutter 3.47.9](fdroid/flutter.version) with its bundled Dart SDK and the [Rust toolchain](docs/engineering/development/DEVELOPMENT.md#rust-core-for-linux-android-windows-and-macos). Run `./run.sh` from the project folder. In a terminal that has no display (tmux or SSH), the launcher uses the display of your desktop session.

The launcher prepares locked dependencies, builds the release app and opens it. The first run can take several minutes and may download dependencies. Use `./run.sh --debug` for hot reload or `./run.sh --build-only` to build without opening a window.

### Web

For a local web preview, use Git, Chrome with WebGL 2.0 and [Flutter 3.47.9](https://docs.flutter.dev/install/archive) with its bundled Dart SDK.

```bash
git clone --branch 3.47.9 https://github.com/flutter/flutter.git flutter-3.47.9
export PATH="$PWD/flutter-3.47.9/bin:$PATH"
git clone https://github.com/TrebuchetDynamics/fractal-forge.git
cd fractal-forge
flutter pub get
flutter run -d chrome
```

For native builds and tests, see [development setup](CONTRIBUTING.md#development-setup).

## Privacy and accessibility

The production app works offline without an account. It has no ads, tracking, remote analytics or remote crash reporting. It sends no personal information to Trebuchet Dynamics. Settings, presets and history stay on your device. You choose where to save exports and whether to share diagnostics.

Enable high contrast, reduce motion or enlarge touch targets. Screen-reader labels identify viewer controls and report parameter values. In **Number Walls**, focus the grid and use the arrow keys to hear the row, column, modulus and residue. The [accessibility audit](docs/qa/accessibility_audit.md) records a partial TalkBack test on Android.

Read the [privacy policy](https://fractal.trebuchetdynamics.com/privacy-policy) or [report a vulnerability privately](.github/SECURITY.md).

## Contributing

See the [contributor guide](CONTRIBUTING.md) and [documentation](docs/README.md) to improve a preset, check a formula or fix an accessibility issue.

Flutter still handles the app shell and production rendering. The existing Rust bridge supports diagnostic sessions. Write new mathematical algorithms in Rust. The [migration plan](docs/planning/refactor-plan.md#flutter-shell-and-rust-engine-migration) describes how existing math will move to Rust in stages. GPUI is a goal under evaluation, not the current UI.

## License and credits

Copyright 2026 Trebuchet Dynamics. Fractal Forge uses the [Apache License, Version 2.0](LICENSE). See [NOTICE](NOTICE) and [third-party credits](THIRD_PARTY_NOTICES.md).

Built with Flutter, Rust and `flutter_rust_bridge`. Thanks to Inigo Quilez for work on cosine palettes, distance functions and relief shading, and to everyone who builds and tests the catalog.

[coral-reef]: https://fractal.trebuchetdynamics.com/view?t=julia&z=1.5&p.bailout=5&p.colorScheme=1&p.iterations=300&p.juliaCImag=0.01&p.juliaCReal=0.285
[web]: https://fractal.trebuchetdynamics.com/
[play]: https://play.google.com/store/apps/details?id=com.trebuchetdynamics.fractal.forge
[fdroid]: https://f-droid.org/packages/com.trebuchetdynamics.fractal.forge/
[verification]: https://developer.android.com/developer-verification/guides
[releases]: https://github.com/TrebuchetDynamics/fractal-forge/releases/latest
