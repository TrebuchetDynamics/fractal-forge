# Flutter Fractal Forge docs

Start with the [current product contract](planning/PRODUCT_REQUIREMENTS.md), [workflow queues and history](#queues-and-history), or [development setup](engineering/development/DEVELOPMENT.md) depending on the task. The product requirements document owns current product decisions; planning snapshots do not supersede it or establish current qualification.

The documentation tree is organized by responsibility:

- `planning/` — historical PRDs, roadmap, launch ladder, pipeline snapshots, and status notes.
- `engineering/` — development setup, renderer decisions, performance, GPU/emulator, and build-size notes, grouped by responsibility.
- [`engineering/release/`](engineering/release/) — release runbooks, evidence, handoff, manifest artifacts, SBOM, checksums, and provenance.
- `analysis/` — fractal technique, Giulia, and open-source renderer research.
- `qa/` — accessibility, playtesting, gestures, and UI/UX capture artifacts.
- `deployment/` — deployment runbooks for website/web-preview hosting.
- `store_listing/` — Play Store metadata, checklists, privacy policy, and screenshots.
- `catalog/` — fractal registry source data.
- `opensource_audits/` — harvested formula/audit packs.
- `superpowers/` — pipeline plans and specs.

## Product and interface

- [Product glossary](CONTEXT.md) defines catalog, rendering and audit terms.
- [UI guidelines](engineering/UI_GUIDELINES.md) cover layout, typography, color and accessibility.

## Catalog and rendering

The [module registry](../lib/core/modules/module_registry.dart) contains 1113 production fractals. [Explore](../lib/features/catalog/data/catalog_repository.dart) hides 15 legacy copies or always-blank entries, leaving 1,098 visible fractal entries. These counts exclude diagnostic modules, standalone visualizations, image effects and presets. The README and package description use the Explore count. The README groups 3D views and shaders under `shaders/3d_and_hypercomplex/` first, then assigns each remaining entry to its Explore family. For example, Hypercomplex Newton appears only in the 3D and hypercomplex row.

Regenerate the README and package description counts with `flutter test --no-pub --dart-define=UPDATE_CATALOG_COUNTS=true test/modules/readme_catalog_claims_test.dart`. Without the flag, the [catalog checks](../test/modules/readme_catalog_claims_test.dart) report stale counts without changing files.

Regenerate the [gallery](gallery.md) links from the named presets with `flutter test --no-pub --dart-define=UPDATE_GALLERY_LINKS=true test/docs/gallery_links_test.dart`.

Trace the [Julia module](../lib/core/modules/fractals/julia_module.dart) to its [GLSL shader](../shaders/escape_time_family/core/julia_gpu.frag). For GPU previews, native CPU precision and export support, see the [rendering interface](engineering/spec.md#rendering-interface), [backend matrix](engineering/rendering/renderer_backend_matrix.md) and [formula coverage](engineering/rendering/formula_coverage_limitation.md).

## Math tools

- [Number Walls and modular windows](engineering/spec.md#number-walls-and-modular-windows) — sequence input, prime validation, exact calculations and display.
- [Gaussian prime walks](planning/PRODUCT_REQUIREMENTS.md#gaussian-moat-walking-visualization) — reachability on a bounded map and platform checks.
- [Fibonacci prime-degree Julia](../research/fibonacci-prime-degree-julia.md) — fixed-seed slice, finite iteration budget and [verification plan](engineering/test-plan.md#fibonacci-prime-degree-julia-verification).
- [Fourier View and Fractal Uncertainty Lab](research/fractal-uncertainty-and-fourier-mode.md) — image spectra and the limits of finite-mask experiments.

## Development priorities and verification

Follow the [current priorities](planning/PRODUCT_REQUIREMENTS.md#quality-first-planning-priority) for viewer navigation, defaults, controls and exports. The [cross-platform test plan](engineering/test-plan.md#accepted-cross-platform-release-journey) covers browsing, editing, inspecting formulas and comparing a PNG with the displayed view on Android, web and Linux. Check the [release contract](planning/PRODUCT_REQUIREMENTS.md#active-release-contract) and [release records](engineering/release/) for published builds.

## Queues and history

- **GitHub Issues / Orbi is the only execution queue and delivery path.** Use [repository issues](https://github.com/TrebuchetDynamics/fractal-forge/issues) for scope, decisions, and acceptance. Orbi delivers each issue through its task branch and PR.
- **Historical task records:** [task items](../tasks/items/) and [goals](../tasks/goals/) preserve past contracts, status, and ownership. [todo.archive.md](../tasks/todo.archive.md) preserves dated task bodies and provenance. This history is not an execution queue. Literal `TODO.md` / `goals.json` references name former files; do not recreate them.

Autowork is retired. On 2026-12-06, the owner moved all executable RUST-ENGINE-001 work to GitHub Issues/Orbi under [GitHub epic #386](https://github.com/TrebuchetDynamics/fractal-forge/issues/386).

## Dated planning and other entry points

- [Historical readiness PRD](planning/PRD.md) — February 2026 audit with dated later annotations, not the current product contract.
- [Pipeline state — 2026-04-12](planning/PIPELINE_STATE.md) — the 357-renderable / 370-entry inventory is historical, not today's catalog count.
- [Launch ladder](planning/LAUNCH_LADDER.md) — planning context, not a passing release gate.
- [Web preview hosting](deployment/WEB_PREVIEW_GITHUB_PAGES.md) — deployment guidance, not publication authority.

## Artifact roles and evidence boundaries

Documentation is not limited to Markdown. These roles explain how to read the tree; they do not change task eligibility, licenses, captured results or release authority.

- **Current first-party guidance:** root guides, nested feature guides, [engineering](engineering/), [deployment](deployment/), [ADRs](adr/) and [store maintenance](store_listing/README.md). Resolve SDK versions through the [toolchain pin](../fdroid/flutter.version), commands/safety through the [contributing guide](../CONTRIBUTING.md), dependencies/assets through [pubspec.yaml](../pubspec.yaml) and its lockfile, and product/platform/UX status through the [current PRD](planning/PRODUCT_REQUIREMENTS.md). A plan is not implementation; implementation is not target qualification or release inclusion.
- **Generated guidance and package/platform outputs:** generated directory inventories in nested agent files and [AI_RULES.md](engineering/development/AI_RULES.md) retain old layout/count/API examples, not current instructions. Applicable manual safety notes still apply. [Development's retained agent template](engineering/development/CLAUDE.md) is not installed tooling. Generated localization/bridge/platform registrants under `lib/`, [packages/](../packages/) and platform directories belong to their source manifests/generators, not a separate documentation product. Do not hand-edit outputs to fix prose drift.
- **Dated plans and research:** [planning/](planning/), [superpowers/](superpowers/), [analysis/](analysis/), [opensource_audits/](opensource_audits/), [research/](research/), top-level [research/](../research/) and [open-source extractions](../opensource/) include proposals, generated reports, raw `.txt`/JSON/JSONL/CSV exports and citation metadata. “Complete”, benchmark figures and upstream capability descriptions apply only to their stated source/date/method; undated or unbound reports carry no current endorsement. They are not app-support promises, source/rights approval or mathematical certification. Use the [Reference Corpus provenance workflow](../opensource/docs/reference-corpus-workflow.md) before reuse. Upstream clones are local-only, not tracked vendored documentation.
- **Retained evidence and task history:** [qa/](qa/), [task reports](tasks/), release `PLAY_*`/`ALL_PLATFORMS_*` receipts, [tasks/evidence/](../tasks/evidence/), [migration fixtures](../migration/), local [issue records](../issues/), [BLOCKERS.md](planning/BLOCKERS.md), [CHECKLIST.md](planning/CHECKLIST.md), [changelog](../CHANGELOG.md) and the [archive](../tasks/todo.archive.md) retain historical decisions, commands, paths, warnings, logs, screenshots and failures. Their raw payloads, signed receipts and provenance must not be rewritten into passing/current evidence. A missing historical scratch path is not a new current entry point. Maintained QA playbooks must link to today's source and [verification owner](engineering/test-plan.md); retained gesture/AR designs do not supersede current controls or permissions.
- **Public metadata and media:** [web HTML](../web/landing.html), [web privacy policy](../web/privacy-policy.html), [localized store JSON](play-store-localized-listings.json), store `.txt` files and Fastlane copies are documentary surfaces. [Store copy maintenance](store_listing/README.md#copy-maintenance) owns generated mirrors; [capture provenance](store_listing/screenshot_captures.json) owns screenshot derivation. Old screenshots and `docs/assets/` media are dated illustrations, not current-layout or platform-parity evidence. Flutter's `web/index.html` is a build template: `$FLUTTER_BASE_HREF` and `flutter_bootstrap.js` are supplied by the build, not missing tracked guide files.
- **Not documentation:** application/test code, shaders, executable scripts, build/CI configuration, lockfiles and app resources remain source inputs even when they contain comments or use `.txt`/JSON/YAML. The reference-only Dart definitions under `research/fractals-library/categories/` are research material, not shipped modules. Legal/license/NOTICE text is preserved without editorial changes. No tracked PDF/RST/AsciiDoc guides were present in this sweep; do not infer their absence from a Markdown-only search.

Local path/fragment checks resolve relative to each source page with case sensitivity. Fenced code, literal former queue names and deliberate provenance placeholders are examples/history, not navigation. External URLs require separate checks: a local link pass does not prove remote availability, permissions, device behavior or every external claim. An HTTP error or untested external URL must be reported separately from a missing local target. No device, live publishing or exhaustive external-URL verification is implied by this index.
