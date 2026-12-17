# From a reference to a reproducible finding

[Library](../README.md) · [Repository directory](../REPOSITORIES.md) · [Worked example](mandelbrot-mix-source.md)

Follow the [Reference Corpus decision](../../docs/adr/0001-reference-corpus-provenance-boundary.md).
Keep external checkouts local. Track the observation, its source and the evidence
needed to test it without keeping a copy of the upstream project.

## 1. Identify the source

Select a [project](../REPOSITORIES.md) and read its license at the revision you intend
to study. A repository label can miss file-specific terms, submodules and assets.
For an existing local copy, run these read-only checks from the Fractal Forge root.

```bash
repo=opensource/repos/formula-catalogs/fract4d-formulas
git -C "$repo" remote get-url origin
git -C "$repo" rev-parse HEAD
git -C "$repo" status --short
git -C "$repo" show HEAD:LICENSE
git -C "$repo" ls-tree HEAD -- orgform/fotdv7.frm
```

If there are local edits, use a committed file for the comparison or document
the difference. A shallow clone may lack the revision in an older study.
Open its pinned GitHub link or use a separate [full clone](../repos/README.md#selection-and-size).
Keep the original study’s revision when adding a newer observation.

## 2. Record one finding

Before an upstream idea influences production work, put this record in a tracked
research note or the relevant issue. Use a permalink with the **full commit** and
file path. Include a negative case so the check can disprove the claim.

```md
### Finding title

- Source repo and path (permalink)
- Source commit (40 hexadecimal characters)
- Author and license evidence (file, version, exceptions and assets)
- Observation in our own words
- Intended use (reference, independent implementation or direct reuse)
- Target file or module in Fractal Forge
- Comparison inputs (seed, viewport, precision, iterations, device or backend)
- Expected result, tolerance and a counterexample
- Actual result, command, date and evidence link, or “unverified”
- Review decision and credit row, if applicable
```

For example, the [mix-family study](mandelbrot-mix-source.md) identifies the
source formula, the implementation and the test. Two equally weighted quadratic
terms give a useful control case. An unequal exponent tests whether both
powers still contribute. A nonblank frame alone cannot distinguish them.

## 3. Decide whether the work can be used

Follow the [third-party content rules](../../docs/engineering/third-party-content.md)
before copying or adapting anything. Preserve notices and obtain any required
permission. For unclear or incompatible terms, stop direct reuse and follow the
project’s clean-room procedure where applicable. Credit techniques, papers and
visual ideas too. Add the applicable [notice](../../THIRD_PARTY_NOTICES.md#registry)
in the same change. A directory row alone cannot clear an import.

## 4. Verify the claim

Select the check that matches the observation. Compare orbit values for formula
changes, pixel samples for color differences, and repeated measurements on a named
device for performance. Record the source revision, command and outcome together.
Use the [engineering test plan](../../docs/engineering/test-plan.md) and run
`flutter test --no-pub test/docs/third_party_notices_test.dart` in the
[prepared environment](../../AGENTS.md#common-offline-integration-gate) after
changing the credit registry. Use [GitHub Issues and Orbi](../../docs/README.md#queues-and-history)
for implementation work.
