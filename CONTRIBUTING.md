# Contributing to Flutter Fractal Forge

Thank you for your interest in contributing! This document provides guidelines and information for contributors.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Project Structure](#project-structure)
- [Coding Standards](#coding-standards)
- [Submitting Changes](#submitting-changes)
- [Building Release Artifacts](#building-release-artifacts)
- [Adding New Fractals](#adding-new-fractals)
- [Reporting Bugs](#reporting-bugs)
- [Feature Requests](#feature-requests)

## Code of Conduct

Be respectful and inclusive. We welcome contributors of all experience levels and backgrounds.

## Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/fractal-forge.git
   cd fractal-forge
   ```
3. **Add upstream remote:**
   ```bash
   git remote add upstream https://github.com/TrebuchetDynamics/fractal-forge.git
   ```
4. **Install dependencies:**
   ```bash
   flutter pub get
   ```

## Development Setup

### Prerequisites

- Flutter SDK matching the [repository toolchain pin](fdroid/flutter.version)
- Bundled Dart from that Flutter SDK; do not independently upgrade Dart
- IDE with Flutter support (VS Code or Android Studio recommended)
- An authorized test target. For Android use the [designated Waydroid procedure](docs/engineering/testing/waydroid-headless.md#working-android-test-sequence), not a connected phone or tablet.

For provisioned offline work, follow the [common offline setup](#common-offline-integration-gate). Use its existing SDK/cache and process-local environment; install nothing and do not change a shared SDK.

For Linux, Android, Windows and macOS, follow the [native Rust setup](docs/engineering/development/DEVELOPMENT.md#rust-core-for-linux-android-windows-and-macos) before running the app.

### Running in Development

```bash
# Run with hot reload on a specific target
flutter run -d chrome
flutter run -d linux
# Android: only after the Waydroid identity and authorization checks above
flutter run -d "${ANDROID_DEVICE:?}"

# Run tests
flutter test

# Analyze code
flutter analyze
```

### Offline and device testing

After selecting the [provisioned SDK and caches](#common-offline-integration-gate), prepare locked dependencies and run the Flutter checks.

```bash
flutter pub get --offline --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
```

For a local integration run, set `DEVICE_ID` to an authorized target ID from `flutter devices` (only the verified Waydroid ID for Android).

```bash
flutter test --no-pub integration_test/ -d "${DEVICE_ID:?}"
```

Follow the [physical Android deferral](docs/engineering/test-plan.md#physical-android-testing): report actual targets and failures, mark physical checks **DEFERRED / NOT_CHECKED** with their evidence requirements, and do not request hardware or repeat review just because it is missing.

For Linux host protocol tests, use the [reserved-port wrapper](docs/engineering/runbook.md#owned-linux-runtime-with-reserved-ports).

For the complete offline integration check, use the [common gate](docs/engineering/test-plan.md#common-offline-gate), not just the focused commands above. Execute its lockfile-enforced metadata preflight in each checkout/export; do not copy another checkout's `.dart_tool` binding. Device/browser qualification and publishing remain separate.

### Testing requirements

- Select the SDK pinned by [`fdroid/flutter.version`](fdroid/flutter.version) (3.47.9 at this revision) and the provisioned cache via [Common offline integration gate](#common-offline-integration-gate); do not use an ambient SDK.
- Focused local unit/widget checks: `flutter test --no-pub` after locked offline dependency preparation. Widget tests use `pumpWidget` with mock stores/services.
- Full offline check: use the common gate below, including Cargo fmt/clippy/locked offline tests, analyzer, Flutter/Python/Bats tests and unchanged `pubspec.lock` and `rust/Cargo.lock`. Focused tests are not a full-gate result.
- Local device integration: `flutter test --no-pub integration_test/ -d <device-id>` requires an explicitly selected authorized target; Android uses the [designated Waydroid contract](docs/engineering/testing/waydroid-headless.md). This is not cross-platform or production-artifact qualification.
- Reserved-port Linux host-protocol integration: use [`scripts/run-native-integration.sh`](scripts/run-native-integration.sh) with a real `AUTOWORK_PORT_BASE` allocation, private `TMPDIR` and pinned `FLUTTER_ROOT`, following the [runbook recipe](docs/engineering/runbook.md#owned-linux-runtime-with-reserved-ports). A bare `flutter test integration_test/` is not that wrapper or its protocol/cleanup evidence. Device/browser and release qualification remain separate gates.

### Common offline integration gate

Full check: ( AUTOWORK_CACHE="${AUTOWORK_CACHE:-$(git rev-parse --path-format=absolute --git-common-dir)/autowork-execution/cache}" && export AUTOWORK_CACHE && export FLUTTER_ROOT="$AUTOWORK_CACHE/flutter-3.47.9" && export PUB_CACHE="$AUTOWORK_CACHE/pub-cache" && export CARGO_HOME="$AUTOWORK_CACHE/cargo-1.95.0" && export RUSTUP_HOME="$AUTOWORK_CACHE/rustup-1.95.0" && test -x "$RUSTUP_HOME/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin/cargo" && test -d "$CARGO_HOME/registry" && test -x "$FLUTTER_ROOT/bin/flutter" && test -d "$PUB_CACHE" && export PATH="$FLUTTER_ROOT/bin:$RUSTUP_HOME/toolchains/1.95.0-x86_64-unknown-linux-gnu/bin:/usr/bin:$PATH" && scripts/ci/offline-gate.sh --python-bin /usr/bin/python3 --json )

Setup: Full check selects the provisioned SDK/cache inside its own subshell. If `AUTOWORK_CACHE` is unset or empty, it uses `autowork-execution/cache` under the checkout's absolute Git common directory. This is the existing shared cache for canonical and detached worktrees, including runner checks without worker environment variables. An explicit `AUTOWORK_CACHE` still overrides that location. The command also selects the existing Rust 1.95.0 toolchain through `RUSTUP_HOME`, and the locked crate cache through `CARGO_HOME`. It requires their provisioned executable/registry plus the pinned Flutter executable and pub-cache directory; it installs nothing and does not fall back to the ambient SDK/cache. For focused commands, export `FLUTTER_ROOT="$AUTOWORK_CACHE/flutter-3.47.9"`, `PUB_CACHE="$AUTOWORK_CACHE/pub-cache"` and `PATH="$FLUTTER_ROOT/bin:/usr/bin:$PATH"` in the same order (set `FLUTTER_ROOT` before expanding it in `PATH`). This selects the pinned Flutter 3.47.9/Dart 3.13.7 and binds child `python3` invocations to the same existing interpreter as the gate's explicit `/usr/bin/python3`. Before running, compare `flutter --version` with `fdroid/flutter.version` and run `/usr/bin/python3 -c 'import sys, pytest, jinja2, markupsafe; print(sys.executable, sys.version, pytest.__version__, jinja2.__version__); assert callable(markupsafe.soft_str)'`. The ambient Python 3.14.7 lacks pytest; do not install packages or change host/profile state to repair this binding. Revalidate the provisioned imports on each host; see [MAIN-CHECK-01](docs/tasks/MAIN-CHECK-01.md) for module paths, the evidence discrepancy and verification limits.

Verification: run from the execution checkout root with the pinned isolated/provisioned Flutter SDK and existing Python/Bats tooling. The offline, lockfile-enforced preflight regenerates checkout-local package metadata, then runs additive Cargo fmt/clippy/test stages before the unchanged Flutter/Python/Bats families; do not copy a producer checkout's project-root binding into an export. Preserve and verify `pubspec.lock` and `rust/Cargo.lock`. Cargo uses `--locked --offline`, and clippy denies warnings. The final JSON line reports the terminal verdict, failed stage and exits for executed stages; absent later stages are NOT_RUN, not passed. Failed-stage diagnostics are printed in full, while complete private stage logs remain in the reported log directory. Setup refusal exits 2 with an explicit error before a stage summary exists. The command declaration is not a passing suite result. Missing tools, failed tests or timeouts must remain failures, not skipped success. Device/browser journeys and production/live qualification remain separate task gates. Do not use the device-changing pre-release gate as this offline command.

### Translations and narrow screens

Use `lib/l10n/app_en.arb` as the template. Keep all 22 languages complete
in `lib/l10n/app_*.arb`. Brazilian Portuguese and Traditional Chinese live in
`app_pt.arb` and `app_zh.arb`; keep `app_pt_BR.arb` and `app_zh_Hant.arb` for
public locale registration and any variant overrides. Match `@@locale` to the
file suffix. Never expose the two generation parents in Settings or Apple
`CFBundleLocalizations`. In `@key.description`, say
where the copy appears, what the control does and any space or spoken-label
constraints. Describe variable types, examples and units in `placeholders`.
Keep placeholder names, ICU `select` labels, explicit number cases and `other`;
translate the branch text and use the target language's plural categories.
Never translate storage or module IDs. For a reviewed identical string, give
that **locale and key** its own reason, for example
`"@appTitle": {"description": "Invariant: Fractal Forge is the product name."}`.
Keep any existing context and placeholder metadata. For mixed-direction
math, use escaped isolates such as `\u2066cabs2(z) <= 4\u2069`. Balance each
line and ICU branch separately. The checker validates ARB escapes before
Flutter expands them into literal controls in generated Dart.

With the [pinned offline setup](#common-offline-integration-gate):

```bash
python3 tool/check_translations.py
flutter pub get --offline --enforce-lockfile
flutter gen-l10n
git status --porcelain --untracked-files=all -- 'lib/l10n/app_localizations*.dart'
flutter test --no-pub test/l10n test/screens/localization_widget_test.dart
```

Fix reported locale/key errors in ARB, not Dart. Commit the regenerated set,
including additions and removal of obsolete outputs. CI regenerates from
scratch, checks for untracked files and tests the public picker and screens at
360×800 (1× and 2× text) and 1024×768 (1×) for each active locale.

For screenshots and semantics, set `LOCALE_EVIDENCE` to an existing private
output directory and run `flutter test --no-pub test/l10n/locale_layout_test.dart`.
Review the PNGs and font reports, especially for combining marks, CJK and
right-to-left copy alongside left-to-right formulas.

Check the font report separately: SDK Roboto is a test substitute. If a script
font is missing, install fontconfig and a font covering the language and rerun;
layout alone cannot certify glyphs or translation quality. For a clipped or
blocked control, reproduce the logged locale/size/scale and route, record the
widget and constraints with its PNG and semantics, and fix the layout rather
than shortening correct translations to hide the failure.

### IDE Configuration

**VS Code** (recommended):
- Install Flutter and Dart extensions
- Enable "Format on Save"
- Use the included `analysis_options.yaml`

**Android Studio**:
- Install Flutter and Dart plugins
- Enable auto-formatting on save

## Project Structure

```
lib/
├── core/                    # Core domain logic
│   ├── models/              # Data models (immutable, with Equatable)
│   ├── modules/             # Fractal module definitions
│   ├── services/            # Business services (export, storage)
│   └── theme/               # App theming
├── features/                # Feature modules (screens, widgets)
│   ├── catalog/             # Fractal browser
│   ├── controls/            # Parameter controls
│   ├── home/                # Home screen
│   ├── presets/             # Preset management
│   ├── renderer/            # Shader rendering
│   └── viewer/              # Full-screen viewer
├── l10n/                    # Localization (ARB files)
├── shared/                  # Shared utilities
└── main.dart                # Entry point

shaders/                     # GLSL fragment shaders
test/                        # Unit and widget tests
integration_test/            # Integration tests
```

## Coding Standards

### New mathematical algorithms

**Implement every new mathematical domain algorithm in Rust from the start,**
even inside an existing module or file. This applies [ADR 0005](docs/adr/0005-rust-owns-all-mathematical-domain-logic.md)
to new work now, as approved in [#887](https://github.com/TrebuchetDynamics/fractal-forge/issues/887).

- **New solver:** Put a new attractor integrator and other reusable math in the
  platform-independent `fractal-core`. Keep GPU, UI and bridge dependencies out of the core.
- **Existing code:** Fix a shipped Dart integrator or shader in place. Migrate
  existing paths incrementally and require parity tests to pass before switching owners.
- **Presentation:** A palette or preset that reuses existing math needs no new
  algorithm. Flutter still owns UI layout, labels, formatting, input capture and platform integration.
- **Rendering:** Build new GPU pipelines and other rendering infrastructure in
  Rust with `wgpu` outside `fractal-core`. GPU kernels can use shader code.

Keep one runtime owner per computation. Call new Rust computations from Flutter
through the existing bridge rather than duplicating them in Dart. When the Rust
core or bridge changes, [refresh and commit the Web bridge](#building-the-web-bridge).

### Dart Style

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `flutter analyze` to check for issues
- Format code with `dart format .` before committing

### Naming Conventions

| Type | Convention | Example |
|------|------------|---------|
| Classes | PascalCase | `FractalController` |
| Files | snake_case | `fractal_controller.dart` |
| Variables | camelCase | `currentZoom` |
| Constants | camelCase | `defaultIterations` |
| Private | leading underscore | `_internalState` |

### Documentation

Add **dartdoc comments** to all public APIs:

```dart
/// A controller that manages fractal rendering state.
///
/// This controller handles parameter updates, preset application,
/// and view transformations for the active fractal module.
///
/// Example usage:
/// ```dart
/// final controller = FractalController(registry);
/// controller.updateParam('iterations', 100);
/// controller.applyPreset(myPreset);
/// ```
class FractalController extends ChangeNotifier {
  /// Updates a single fractal parameter.
  ///
  /// The [id] must match a parameter defined in the current module.
  /// The [value] is automatically clamped to the parameter's valid range.
  void updateParam(String id, Object value) { ... }
}
```

### Immutability

Prefer immutable data models:

```dart
@immutable
class FractalPreset {
  final String id;
  final String name;
  // ...
  
  FractalPreset copyWith({String? id, String? name}) { ... }
}
```

### State Management

- Use `Provider` for dependency injection
- Use `ChangeNotifier` for mutable state that needs notifications
- Keep state scoped to feature when possible

## Submitting Changes

Use [GitHub Issues](https://github.com/TrebuchetDynamics/fractal-forge/issues) for scope and acceptance criteria. Orbi manages the task branch and pull request for each issue. See [queues and history](docs/README.md#queues-and-history).

### Turn a Linux fractal report into an Orbi issue

For one-step filing in a Linux checkout, configure Pi Bolt and sign in to
GitHub CLI with access to create issues and apply the `ai-ready` label in
`TrebuchetDynamics/fractal-forge`. Run `./scripts/report-hooks.sh install --publish`
once in the main checkout. In the Linux app built there, open **Report a
fractal problem**, select the symptoms and press **Publish on GitHub**.
This creates a **public GitHub issue** for Orbi. Notes, tags, parameters, view
settings and the reproduction link are public. Leave out private information.

The viewer saves the JSON under `issues/` and confirms the local save. You can
keep exploring or file another report while publication runs in the background.
Each report starts its local reference search and Pi Bolt draft in parallel.
If Pi Bolt is unavailable, the app submits the captured report with a basic
description. The viewer shows the fractal name and a copyable URL when GitHub
confirms the issue. No Git operation is needed.

New drafts can include up to three **Implementation references**. The helper
checks source filenames at the revisions listed in [the directory](opensource/REPOSITORIES.md)
under `opensource/repos/` and looks for the module in [the comparison matrix](opensource/MATRIX.md).
It prefers matching names, then related names, then catalog comparisons.
These links are leads for investigation. Verify the formula and file license
before reuse. The lookup runs offline, skips missing clones and leaves existing
drafts unchanged. It does not send upstream source code to Pi Bolt or GitHub.

The helper uses GitHub CLI's REST API for the duplicate check and issue creation.
If GitHub explicitly rejects the request for exceeding a rate limit, wait for
the limit to reset and use **Retry** on the same report.
If publication is uncertain, **Retry** checks GitHub for the existing issue.
After leaving the app, run `./scripts/report-to-orbi.py --submit issues/example.json`
with the original file. An empty receipt means a request might already have
reached GitHub. The script looks up the marker before retrying and refuses a
second create while that receipt is unresolved. Check GitHub before removing it.

Running `./scripts/report-hooks.sh install` without `--publish` switches back
to draft-only hooks and **Save report**. An explicit `FRACTAL_FORGE_ISSUES_DIR`
overrides the local folder and disables in-app publication. Installed copies
outside a checkout cannot publish via this helper. Android and web retain the
copy action.

From the repo root, run `./scripts/report-to-orbi.py` to draft the newest
report, or pass a specific file such as `issues/example.json`. This sends the
selected report, including notes and view data, to your configured Pi Bolt
provider. Review the private Markdown draft in `issues/.orbi/` and remove
anything you don't want to publish. Keep the report marker in the draft.

To automate drafting in the main Linux checkout, run
`./scripts/report-hooks.sh install`. With the default Git hooks directory,
this enables background drafts on `git push` and when `git pull` prepares
`ORIG_HEAD` before a merge or rebase. Git has no native pre-pull hook, so a
pull that stops before this step won't trigger drafting.

The hooks send new, ignored `issues/*.json` reports, including notes, to Pi
Bolt. They skip filenames present at installation and preserve existing
drafts. Check `issues/.orbi/hooks.log` for results. Failures leave Git free
to proceed and the next push or pull retries missing drafts. The installer
copies the scripts into `.git/` so incoming changes cannot replace them.
Rerun it to update them or use `./scripts/report-hooks.sh remove` to disable
automation, including in-app publication. The Git hooks themselves only draft.

Run `./scripts/report-to-orbi.py --create issues/example.json` with the same
JSON filename to publish the reviewed draft through the authenticated GitHub
CLI. The public issue gets the `ai-ready` label for Orbi. The script checks
for an existing issue before creating one. If a submission is interrupted,
retry the same command to look up the result. Check GitHub before clearing
an unconfirmed receipt. Reports, drafts and receipts stay out of Git.

### Branch Naming

- `feature/description` — New features
- `fix/description` — Bug fixes
- `docs-*` — Documentation updates (for example, `docs-engineering` or `docs-planning`)
- `refactor/description` — Code refactoring

### Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add new Phoenix fractal module
fix: correct zoom clamping for 2D fractals
docs: update README with instructions
refactor: extract shader loading to service
test: add widget tests for preset sheet
```

### Pull Request Process

1. **Create a feature branch:**
   ```bash
   git checkout -b feature/my-feature
   ```

2. **Make your changes** with clear, focused commits

3. **Ensure all tests pass:**
   ```bash
   flutter test
   flutter analyze
   ```

4. **Update documentation** if needed

5. **Push your branch:**
   ```bash
   git push origin feature/my-feature
   ```

6. **Open a Pull Request** with:
   - Clear description of changes
   - Screenshots/GIFs for UI changes
   - Link to related issues

7. **Address review feedback**

### PR Checklist

- [ ] Code follows style guidelines
- [ ] Tests added/updated as needed
- [ ] Documentation updated
- [ ] No analyzer warnings
- [ ] Localization strings added (if applicable)
- [ ] Tested on at least one platform

## Building Release Artifacts

Fractal Forge is the product name. `flutter_fractals` is the Dart package name. The version in [pubspec.yaml](pubspec.yaml) is the local build default. Release builds supply their own build name and number. See the [release identity rules](docs/engineering/release/PIPELINE.md#identity-rules) and [F-Droid version file](fdroid/version.properties).

Use Flutter's release targets for local artifacts:

```bash
flutter build apk --release
flutter build appbundle --release
flutter build web --release
flutter build linux --release
```

Equivalent targets exist for macOS, Windows, and iOS. Fourier Music was removed; no external audio player is required. [Fourier View and Fractal Uncertainty Lab](docs/research/fractal-uncertainty-and-fourier-mode.md) are numerical tools, separate from the silent [Camera looper](README.md#controls).

For a Google Play upload build:

1. Copy `android/key.properties.example` to `android/key.properties`.
2. Point `storeFile` to a private upload keystore, preferably outside the repository.
3. Never commit signing files, upload keystores, or `android/key.properties`.
4. Run `scripts/build-play-console.sh`.

### Building the Web bridge

A plain `flutter build web --release --no-pub` copies the checked-in `web/pkg/`
bridge into the bundle. Refresh and commit the generated JS/WASM pair when the
Rust bridge or core changes. The preview and release web builds compile it
from source and verify that it matches the checked-in pair before calling
Flutter; they do not modify tracked files. Provision the pinned Rust toolchain and
populate the locked caches once on a connected machine:

```bash
timeout 300 rustup toolchain install 1.95.0 --profile minimal --component rust-src --target wasm32-unknown-unknown
timeout 600 cargo +1.95.0 install wasm-bindgen-cli --version 0.2.130 --locked
timeout 300 cargo +1.95.0 fetch --manifest-path rust/Cargo.toml --locked --target wasm32-unknown-unknown
sysroot="$(timeout 15 rustc +1.95.0 --print sysroot)"
RUSTC_BOOTSTRAP=1 timeout 300 cargo +1.95.0 fetch --locked --target wasm32-unknown-unknown \
  --manifest-path "$sysroot/lib/rustlib/src/rust/library/Cargo.toml"
```

With those tools on `PATH`, run `scripts/build-rust-web.sh` to refresh only the
bridge, or `scripts/build-web-preview.sh / --no-pub` to build the whole bundle.
The bridge build itself is locked and offline. `RUST_CORE=false` (passed as
`--dart-define=RUST_CORE=false`) keeps the application from loading the bridge.

To try the bundle locally, use `python3 scripts/serve-web.py` and open
<http://127.0.0.1:4173>. The threaded FRB runtime requires cross-origin isolation:
the host must apply `web/_headers` (COOP `same-origin`, COEP `require-corp`) on
HTTPS or localhost. A plain static server that ignores those headers cannot
run the bridge's threaded mini-copy calls.

## Adding New Fractals

If any part of the addition comes from someone else (a Shadertoy shader, a formula
from a paper, a palette, an image), follow
[Third-party content and attribution](docs/engineering/third-party-content.md)
first, and add its row to [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) in the same
pull request.

Before adding a shader, check the [rule for new mathematical algorithms](#new-mathematical-algorithms).
The steps below cover shader integration, not where to implement new domain math.

A typical shader-backed addition should stay focused:

1. Add or update the `.frag` shader.
2. Register the asset under `flutter.shaders` in `pubspec.yaml`.
3. Add the module config or builder mapping.
4. Add a focused contract or renderer test.
5. Run a GPU thumbnail/render audit for visual changes.

The detailed steps below show where those pieces live. Use the
[provenance stage commands](docs/engineering/test-plan.md#check-and-append-a-source-only-maintenance-stage)
to check for uncovered bound files and append a stage for source-only changes.
Fractal additions may require semantic or compiled artifact evidence; the
source-only command does not generate it.

### 1. Choose the Shader Contract

Add the `.frag` asset under `shaders/`. For a standard 2D escape-time module, follow the float-uniform order documented in [builders/escape_time/builder.dart](lib/core/modules/builders/escape_time/builder.dart): time, resolution, center, zoom, iterations, bailout, color scheme, transparent background, then extra numeric parameters. Match any palette sampler contract as well. A shader with only resolution/center/zoom uniforms is **not** compatible with this builder.

For a different layout, use a custom builder with its own `setUniforms` callback. Do not copy an unrelated shader's uniform offsets. Both paths still require asset registration in step 5.

### 2. Register a Standard Escape-Time Config (Path A)

Use this path when the standard uniform contract fits. Add one `EscapeTimeConfig` to the existing `escapeTimeCatalog` list in [lib/core/modules/builders/escape_time_catalog.dart](lib/core/modules/builders/escape_time_catalog.dart), or to its appropriate existing family/research part list already spread into that list. For an existing example, see [_coreEscapeTimeFamilyCatalog](lib/core/modules/builders/escape_time_catalog/families/core_escape_time_family.dart).

```dart
// In the existing escapeTimeCatalog list (illustrative new entry):
EscapeTimeConfig(
  id: 'my_fractal',
  name: 'My Fractal',
  displayName: (l10n) => l10n.moduleMyFractal,
  shaderAsset: 'shaders/my_fractal.frag',
  defaultIterations: 120,
  defaultBailout: 4.0,
),
```

The config type and `buildEscapeTimeModule` live in `builders/escape_time/builder.dart`. The structured `builders/escape_time/catalog.dart` import is only a compatibility facade; edit the canonical catalog/parts above. `buildEscapeTimeCatalogModules()` builds the configs and `ModuleRegistry._buildAll()` includes them automatically. No separate module file or registry insertion is needed for this path.

### 3. Register a Custom Builder (Path B, Alternative to A)

For custom parameters/uniforms or a non-escape-time system, create `lib/core/modules/fractals/my_fractal_module.dart` with a `FractalModule buildMyFractalModule()` function. Follow [phoenix_module.dart](lib/core/modules/fractals/phoenix_module.dart) for imports, parameters, `catalogPreset` defaults, localized name, shader asset and the actual `setUniforms` implementation. Replace the example's formula-specific parameters and uniform writes with your shader's contract; an empty callback is not a working renderer.

In [lib/core/modules/module_registry.dart](lib/core/modules/module_registry.dart), add the import alongside the other custom builders:

```dart
import 'fractals/my_fractal_module.dart';
```

Then insert the builder call in the **existing local `customModules` list inside `_buildAll()`**:

```dart
// One new element inside final customModules = <FractalModule>[ ... ];
buildMyFractalModule(),
```

The registry comments call this `_customModules`, but the current code names the local list `customModules`. Do not replace the `ModuleRegistry` constructor, lazy `modules` field, `_buildAll()` or its merge logic with a new hand-built list: that would drop the assembled catalog, ordering and diagnostics. Choose a unique stable ID and register it through only one path; duplicate IDs can be deduplicated or overridden rather than appearing as a second entry.

### 4. Add Localization

Update ARB files in `lib/l10n/`:

```json
{
  "moduleMyFractal": "My Fractal"
}
```

### 5. Register Shader Asset

Update `pubspec.yaml`:

```yaml
flutter:
  shaders:
    - shaders/my_fractal.frag
```

### 6. Verify Discovery and Rendering

Add a focused module contract test that resolves `ModuleRegistry().byId('my_fractal')` and checks its preset's `moduleId`, parameters and shader asset. This checks discovery for **either** registration path, not just the standalone builder. Retain the registry/ID checks in [catalog_id_integrity_test.dart](test/catalog/catalog_id_integrity_test.dart) and update expected counts deliberately when adding an identity.

Run focused tests and the [common offline gate](#common-offline-integration-gate), then the GPU thumbnail/render audit for a visual change. A passing metadata test is not a rendered-shader or device result.

**If discovery fails:** `byId` throws `StateError: No element` for a missing ID. Check the spelling, the config's inclusion in `escapeTimeCatalog` or the custom builder's inclusion in `customModules`; do not replace the registry to make the lookup pass. If lookup succeeds but the render is wrong, compare the shader declarations with the standard builder's uniform layout or your custom `setUniforms`, and confirm `flutter.shaders` includes the asset before rerunning the render check.

## Reporting Bugs

When reporting bugs, please include:

1. **Flutter version** (`flutter --version`)
2. **Device/platform** being used
3. **Steps to reproduce** the issue
4. **Expected behavior** vs actual behavior
5. **Screenshots/logs** if applicable
6. **Minimal code sample** if possible

Use the bug report issue template when available.

## Feature Requests

For feature requests:

1. Check existing issues to avoid duplicates
2. Describe the use case clearly
3. Explain why this would benefit users
4. Include mockups/examples if relevant

---

## Questions?

- Open a GitHub issue for questions
- Tag maintainers for urgent matters

Thank you for contributing! 🙏
