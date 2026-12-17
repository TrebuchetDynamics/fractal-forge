# Working with local references

[Library](../README.md) · [Directory](../REPOSITORIES.md) · [Provenance](../docs/reference-corpus-workflow.md)

From the Fractal Forge root, use Bash 4.3 or newer and Git. The examples use a
shell variable so you can change the selection without repeating the path.

```bash
refs=./opensource/scripts/clone-all.sh
"$refs" --list-categories
"$refs" --list --category mobile
"$refs" --search buddhabrot
"$refs" --category flames-ifs --dry-run
"$refs" --repo two-twelve/fernery --verify
"$refs" --repo two-twelve/fernery
```

The clone lands in `opensource/repos/flames-ifs/fernery`. Only this README is
tracked under `repos/`. For a separate collection, use `--target "/path/to/references"`
or the positional directory argument. Pick a location outside the main source tree.

## Selection and size

- **List or search** to see both sets, including large projects. Search is a literal,
  case-insensitive substring. Use the exact owner and project with `--repo` to clone one.
- **Preview** with `--dry-run`. It inspects local paths without creating folders,
  checking remotes or promising an update will succeed.
- **Clone** with no mode to download missing standard projects. The directory has
  152 standard and 25 large entries. Even shallow clones can include large assets.
  Add `--with-large` to include the large set, including when selecting one large project.
  The legacy `--with-psych` option has the same effect.
- **History** defaults to `--depth 1`. Use `--full` for new clones that need earlier
  commits. This flag leaves the history of existing clones unchanged.
- **Deep zoom** spans two folders for historical reasons. Use `--category deep-zoom`
  for the rendering cores and `--category renderers/deep-zoom` for the older renderer
  group. `--category renderers` includes all renderer subdirectories.

## Check or refresh

```bash
"$refs" --verify --with-large
"$refs" --repo two-twelve/fernery --update --dry-run
"$refs" --repo two-twelve/fernery --update
```

Verification queries each selected remote HEAD, including projects you have never
cloned. **Moved** means a branch tip differs from the linked revision. Recheck the
source and license before updating a reference. **Failed** means a check or action
could not complete. Inspect the named project and retry with `--repo`.

Updates create missing clones and attempt a fast-forward on existing ones.
The helper checks the HTTPS origin, same-name tracking branch and local changes.
It refuses symlinks below the target and occupied paths without a checkout.
If a check fails, inspect the clone before deciding what to do with your edits.
Use a fresh target for [renamed projects](../docs/landscape-unresolved.md) if needed.
No existing directory is removed or renamed. Legacy `opensource/par-fractal/`
stays outside the helper’s scope.

## Maintain the directory

Edit [REPOSITORIES.md](../REPOSITORIES.md) once. Keep each project on one table row
under its top-level path. Link the canonical GitHub name to a full commit SHA, give it
a unique relative path, select `standard` or `large`, and add a license signal and a
specific study focus. Avoid vertical bars in cells. Check totals in both READMEs.

```bash
"$refs" --check
bats opensource/scripts/clone-all.bats
```

Both checks work offline. The Bats fixtures use temporary Git repositories.
For new entries also run `--verify` with your selection. A successful remote
check establishes reachability only. It does not run any upstream code.
