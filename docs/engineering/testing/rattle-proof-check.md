# Rattle proof check

`scripts/ci/rattle-check.sh` is an opt-in check for the provisioned Linux host
(x86-64). It uses [Rattle](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56),
a research language from Anthropic that reads Rust files and proves properties
of them. Rattle is an external tool here. No Rattle source is in this
repository, and nothing from Rattle is in the app.

## What the check proves

- `seeded_random.rs` and `view.rs` of `rust/crates/fractal-core` have no
  undefined behaviour, for every input.
- A probe program that Rattle builds and verifies from the same two files
  prints the same bytes as the cargo build of the probe, and both are equal to
  `rust/crates/fractal-core/examples/rattle_probe/expected.txt`.

The check reads the files that cargo compiles. It does not copy them.
`src/rattle_kernel.rs` is the crate root for the proof only; `lib.rs` does not
name it, so cargo does not compile it.

## What the check does not prove

- That the results are correct. The probe compares a small set of seeds only.
- That the code never panics.
- Anything about the other modules of `fractal-core`, or about the bridge
  library.
- Anything on Android, Windows or the web. Rattle supports x86-64 Linux only.

The proof is only as reliable as the parts that Rattle trusts. The
[Rattle threat model](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/THREAT_MODEL.md)
lists them. Rattle at this commit is a research preview.

## How to run it

Put the pinned Rust on `PATH` as for `scripts/ci/rust-check.sh`, then run from
the checkout root:

```sh
scripts/ci/rattle-check.sh
```

On success the last line is
`rattle-check: PASS proved=fractal_core probe=identical`. A run in a warm Bazel
folder takes about 20 seconds and needs no network.

| Exit code | Meaning |
| --- | --- |
| 0 | The proofs check and both probe outputs are equal to `expected.txt`. |
| 1 | The Rattle build or a proof failed, or a probe output differs. |
| 2 | An input is missing or wrong. Nothing was built. |

The script reads three inputs. Each has a default in the provisioned tool
cache (`AUTOWORK_CACHE`) and an environment override:

| Variable | Default in the cache | Content |
| --- | --- | --- |
| `RATTLE_HOME` | `rattle-3237c14` | Git checkout of Rattle at commit `3237c1496bb7566637d2bacf51c67d8c984d4e56` with the compiler `rattle/build/rattle` |
| `RATTLE_BAZEL` | `bazelisk-1.31.0/bazel` | The Bazel launcher |
| `RATTLE_BAZEL_ROOT` | `rattle-3237c14-bazel` | All Bazel state |

Rules for the operator:

- The script installs and downloads nothing. The toolchain is provisioned once
  for each host. The bootstrap of the Rattle compiler from source takes 3 to 6
  hours.
- Only one Bazel client can use the Bazel folder at a time. Do not run two
  checks at once.
- In a cold Bazel folder the first run needs downloads. Set
  `RATTLE_ALLOW_DOWNLOAD=1` for that run only.
- The check writes no file into the checkout: no `MODULE.bazel.lock` and no
  `bazel-*` links. Do not commit a lock file.
- GitHub CI does not run this check, because it has no Rattle toolchain.
