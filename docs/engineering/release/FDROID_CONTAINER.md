# Bounded local F-Droid tool adapter

`scripts/ci/fdroid-container.sh` supplies the official F-Droid tool without a
host package install or changes to host PATH/profiles. It uses the same immutable
image as the GitLab F-Droid scan job:

```text
registry.gitlab.com/fdroid/docker-executable-fdroidserver@sha256:2ad114edee50aad92fcc83fe7d801d8922780a021db070ae9f4c49f6f647c037
```

## Preconditions and safe probe

Local **rootless Podman** and that exact image must already be available to the
invoking user. The adapter forces local execution (`--remote=false`), checks
rootless mode and the cached image, and uses `--pull=never`. Missing prerequisites
are errors; it does not install tools, authenticate to registries or pull images.

From the checkout, check the F-Droid CLI and then the scanner's Rust prerequisite:

```bash
timeout 40 scripts/ci/fdroid-container.sh --version
timeout 40 scripts/ci/fdroid-container.sh --check-rustup
```

`--check-rustup` runs only `rustup --version` in the same image with a read-only
root filesystem. If it fails, select a Rust-enabled scanner via `FDROID_BIN`.
All three probes (including `--help`) accept no additional arguments, request
**no host bind mounts**, use `--network=none`, and limit container execution to 30 seconds.
The cached-image version probe during adapter implementation exited **0** with
stdout **`399ac60`**. This establishes tool availability, not scanner acceptance.

## Select the adapter explicitly

The existing scan script still defaults to the host `fdroid`. For an authorized
scan with release metadata already generated and bound to the intended source
commit, select the adapter using its **absolute** executable path:

```bash
FDROID_BIN="$PWD/scripts/ci/fdroid-container.sh" bash scripts/ci/fdroid-scan.sh
```

This example is not a request to run a scan. Normal release identity/environment
requirements still apply. For a local lane, the existing `RELEASE_LOCAL_STAGE`,
`RELEASE_COMMIT`, `RELEASE_VERSION`, `RELEASE_BUILD_NUMBER` and
`RELEASE_ARTIFACT_DIR` inputs must describe that source-bound release. Do not
fabricate or bypass identity checks to make the tool run. `FDROID_BIN` is one
quoted executable path, not a shell command or arguments; a relative path into
the checkout will not work after the script changes directory.

The scan script fetches public `fdroiddata` into a separate temporary checkout.
It creates a fresh scan workspace containing only the generated app recipe,
`srclibs/flutter.yml`, `config/categories.yml`, and regular
`config/category_*.png` assets. Required symlinks and special files are rejected.
Unrelated app metadata, Git internals and root `config.yml` are not mounted.
Only the scan workspace is exposed to the container, **not** the project checkout
or its parent. Both temporary trees are removed after the command. Public source
downloads still need network access; no credentials are passed to the container.
Use a trusted, credential-free host Git setup for the public definitions fetch.

The pinned scanner can report source preparation or scan problems while exiting
zero despite `--exit-code`. The caller therefore also requires exactly one
terminal `0 problems found` summary. Missing, duplicate, malformed or nonzero
summaries fail qualification; a zero process exit alone is insufficient.

## Deliberate restrictions

The adapter accepts only:

- `--version`, `--help` or `--check-rustup` alone;
- `lint --force-yamllint com.trebuchetdynamics.fractal.forge`;
- `scanner --exit-code com.trebuchetdynamics.fractal.forge:CODE [...]`, with
  one to three positive numeric version codes.

It cannot execute a shell, build, publish, accept arbitrary tool flags or change
its image/runtime configuration. Lint/scanner require a dedicated **public**
metadata workspace containing a real `metadata/` directory. Root, home,
project-shaped directories (`pubspec.yaml` or `android/`), root `config.yml` or
`config.py`, symlinks/special files, and common secret markers such as `.env*`,
Android signing stores/properties, SSH/cloud credential directories and
`.git-credentials`/`.netrc` are refused before Podman starts. Paths containing a
colon are refused to keep bind-mount syntax unambiguous.

These checks are conservative guardrails, **not secret detection or certification
of arbitrary directories**. Do not point the adapter at an existing private
checkout, copy secrets into the temporary directory, add nested host mounts, or
modify it concurrently. Public metadata, recipes and downloaded sources must be
trusted to execute inside the isolated container; scanner preparation may execute
recipe commands. The adapter is not a sandbox for hostile local users or recipes.

Lint requests no network. Scanner uses rootless `--network=bridge` for public
source downloads, not host networking. Each tool container is removed after exit,
has a 1,800-second execution limit, drops capabilities, enables
`no-new-privileges`, and limits PIDs to 512. The only requested bind mount is the
validated cwd at `/repo`, writable for scanner outputs. No home, project root,
Podman socket, device, host credentials or host environment flags are supplied.
Podman's automatic proxy-environment forwarding is explicitly disabled to avoid
leaking credential-bearing proxy URLs. Container execution returns the tool's
exit status (or Podman's own failure/timeout status), without success fallback.

## Check all three APKs in the F-Droid build image

Use `scripts/ci/fdroid-build-check.sh` on the release host, **not** the scan
adapter. The version and base code come from `fdroid/version.properties` in
this checkout. Use a checkout with the intended Flutter and Rust pins and
make sure the source commit and all three signed reference APKs are publicly
available. The check does not publish anything.

Cache the build image once with local rootless Podman. If it is missing, the
check stops before starting a container and prints this command; it never pulls:

```bash
podman pull registry.gitlab.com/fdroid/fdroidserver@sha256:dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2
```

From the checkout, run one of:

```bash
scripts/ci/fdroid-build-check.sh                              # local tag v<version>
scripts/ci/fdroid-build-check.sh --commit="$(git rev-parse HEAD)"  # explicit source
```

A missing tag is an error unless you provide a full local commit SHA. The
command renders the recipe with `scripts/build-fdroid.sh --metadata-only` and
fetches the scan's public support files plus `config/fetch.fsck.skipList`
from `fdroiddata`. The buildserver's Git configuration needs that list during
`fetchsrclibs`; without it, Git stops with `fatal: could not open object name
list: /home/vagrant/fdroiddata/config/fetch.fsck.skipList`. Use a private
`TMPDIR` and credential-free Git setup. The only bind mount is a fresh work
directory for these inputs and per-code logs and results. The checkout, home, host `/tmp`,
credentials and Podman socket are not mounted. Source, Flutter, NDK and build
trees stay in the disposable container. Cleanup uses `podman unshare` so it
can remove files owned by subordinate UIDs.

Each recipe entry installs only the Rust target for its APK:
`armv7-linux-androideabi` for armeabi-v7a, `aarch64-linux-android` for
arm64-v8a or `x86_64-linux-android` for x86_64. Both `prebuild` and `build`
run `pushd rust`, `cargo fetch --locked` and `popd`. The second fetch restores
the Cargo cache after scanning. These are separate commands because
`fdroid lint` rejects a subshell that starts with `cd`. Keep the line break
after `--component rustfmt --component` so `fdroid rewritemeta` preserves it.

The recipe has no per-command timeout prefixes. The four-hour limit covers
setup and all three builds in one container.
GNU `timeout` also bounds the host commands: one minute each for tag lookup,
Podman checks and recipe generation, ten minutes for the public clone, four
hours and five minutes for the Podman client, and two minutes for cleanup.
Podman runs locally (`--remote=false`, `--pull=never`) with bridge networking
and `--http-proxy=false`. Unlike the scanner, this job needs package upgrades,
`sudo` and room for Gradle processes. It follows F-Droid's current
`fdroidserver` master, so the image digest alone does not pin the environment.
The command prints the digest, tool commit and elapsed minutes per code.

An APK is **accepted** only if `fdroid build` exits zero and its own log says
`compared built binary to supplied reference binary successfully`. All three
must pass. On failure, use the reported code and log tail to check the recipe
or signed reference before retrying. Save the terminal output if you need it;
the temporary logs are removed on exit. F-Droid's pipeline also has a separate
`check apk` job, which this command does not run.

## 1.2.1 build and signed-reference comparison — 2026-12-21

`scripts/ci/fdroid-build-check.sh` used the local `v1.2.1` tag
(`5a031d3da587be03f201d927538d4d89bb7a0af4`, build 140) in rootless Podman.
It exited **0** after **42 minutes 18 seconds** (09:45:56–10:28:14 UTC),
including setup and cleanup. The checker rounds each code up to whole minutes.

| Version code | ABI | Built | Accepted | Minutes |
| --- | --- | --- | --- | ---: |
| 1401 | armeabi-v7a | yes | yes | 15 |
| 1402 | arm64-v8a | yes | yes | 18 |
| 1403 | x86_64 | yes | yes | 9 |

For each code, `fdroid build` logged `compared built binary to supplied
reference binary successfully` against the published GitHub APK and confirmed
allowed signer `8d5f69b91dd44476ceaad141f1fa9f6abeccdfa20cd3f7bcdfe709df623878fd`.
**F-Droid's separate `check apk` job was not run.**

- Cached image: `registry.gitlab.com/fdroid/fdroidserver@sha256:dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2`
  (1,590,687,457 bytes, Podman `Size`).
- `fdroidserver`: `08c94c9e0062da004b841727164a55301127d07b`.
- `fdroiddata` support files: `408ac5a298a8ccc0675cbcef82a6aae41ae48c76`.
- Recipe writer: `3853456076f8b5b87927197edaca2512026e415f` in this repository.
- Recipe YAML SHA-256: `d9de9f4b2356758cd3d5a6cac8b66bf1980a282cd126ede943424977c5808f8c`.

To regenerate the checked file, run this at the **writer** commit (not a
later one) with the release commit available locally:

```bash
out=$(mktemp -d)
scripts/build-fdroid.sh --metadata-only --output-dir="$out" \
  --version=1.2.1 --build-number=140 \
  --commit=5a031d3da587be03f201d927538d4d89bb7a0af4
sha256sum "$out/fdroiddata/metadata/com.trebuchetdynamics.fractal.forge.yml"
```

The recipe installed `rustup gcc libc6-dev`. Earlier attempts showed two
additional problems. The scanner removed Cargo's sparse index entry for
`serde`, so the recipe repeats `cargo fetch --locked` after scanning, before
Gradle's offline build. Then F-Droid reported `verification of APK with copied
signature failed` for 1401 and 1403. Only `lib/<abi>/libfractal_bridge.so`
differed in each APK. The signed libraries embedded the release toolchain's
Rust standard-library source path. The recipe installs `rust-src` and remaps
that path at compile time.

**This recipe is retired.** The accepted 1.2.1 recipe had to hold the release
host's home folder path as text, because the signed 1.2.1 libraries hold it.
The owner decided on 2026-12-21 to keep that path out of the repository and
out of F-Droid's public recipe. The writer at later commits no longer renders
it, so the checksum above cannot be regenerated from `main`, and 1.2.1 is not
offered to F-Droid. F-Droid stays on its current version until the next
release. The recipe and `scripts/build-fdroid-references.sh` both use
`/rustc/<compiler commit>` for every commit.

## Verification and remaining release gates

Run the isolated subprocess tests without a container or network:

```bash
/usr/bin/python3 -m pytest test/scripts/test_fdroid_container_adapter.py test/scripts/test_fdroid_build_check.py -q
```

They check the real wrapper's Podman argv, mount/network boundaries, directory
refusals, missing prerequisites and exit-code forwarding. The real scan script is
also exercised with explicit `FDROID_BIN`; only remote clone and Podman are
doubled, while its source-commit identity check remains real. This is **not** an
official source-scan result.

The initial adapter implementation did not run a full official scan. A later
2026-10-29 repair ran official lint and source preparation/scanning for all three
1.1.113 ABI codes against app source
`8fa9b06cc1bc2fa22b21b7da77c884e816ab5714`: the pinned tool reported
`0 problems found`, and owned cleanup completed. See the
[repair record](QUALIFICATION_ADAPTER_REPAIR.md#follow-up-unblock-repairs--2026-10-29).
Earlier failed and false-zero-exit attempts remain failures, not passing proof.

Reproducible source builds, signed-reference verification, Android
device/accessibility qualification and external maintainer acceptance remain
separate requirements. An explicit release request supplies publication authority
under the [standing defaults](../../planning/PRODUCT_REQUIREMENTS.md#standing-release-defaults), not a
waiver of those requirements. No device or publication action is part of the tool
adapter itself.
