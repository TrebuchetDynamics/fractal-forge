#!/usr/bin/env bash
# Exercise the generated recipe in the F-Droid buildserver, not the scan adapter.
set -euo pipefail
image='registry.gitlab.com/fdroid/fdroidserver@sha256:dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2'
app=com.trebuchetdynamics.fractal.forge
project="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"
marker="$project/fdroid/version.properties"
version="$(sed -n 's/^versionName=//p' "$marker")"
base="$(sed -n 's/^versionCode=//p' "$marker")"
fail() { echo "F-Droid build check: $*" >&2; exit 1; }

if [[ $# == 0 ]]; then
  commit="$(timeout -k 10 60 git -C "$project" rev-parse --verify "refs/tags/v$version^{commit}" 2>/dev/null)" ||
    fail "missing tag v$version; supply --commit=SHA"
elif [[ $# == 1 && $1 == --commit=* ]]; then
  commit="${1#--commit=}"
else
  fail 'usage: scripts/ci/fdroid-build-check.sh [--commit=SHA]'
fi

rootless=$(timeout -k 10 60 podman --remote=false info --format '{{.Host.Security.Rootless}}') ||
  fail "cannot query local Podman (exit $?)"
[[ $rootless == true ]] || fail 'local rootless Podman is required'
echo "Build image: $image"
timeout -k 10 60 podman --remote=false image exists "$image" || {
  status=$?
  [[ $status == 1 ]] || fail "check local Podman image storage (exit $status)"
  echo "podman pull $image" >&2
  exit 1
}

root="$(mktemp -d "${TMPDIR:-/tmp}/fdroid-build.XXXXXXXX")"
trap 'timeout -k 10 120 podman --remote=false unshare rm -rf -- "$root" || fail "cleanup failed: $root"' EXIT
root="$(realpath -- "$root")"
[[ $root != *:* ]] || fail 'use a TMPDIR without a colon'
timeout --verbose -k 10 60 "$project/scripts/build-fdroid.sh" --metadata-only --output-dir="$root" \
  --version="$version" --build-number="$base" --commit="$commit"
codes=("${base}1" "${base}2" "${base}3")
work="$root/fdroiddata"
upstream="$root/upstream"
timeout --verbose -k 10 600 git clone --depth=1 https://gitlab.com/fdroid/fdroiddata.git "$upstream"
mkdir "$work/srclibs" "$work/config"
# The buildserver's hardened Git config reads the fetch skip list during fetchsrclibs.
for file in "$upstream"/srclibs/flutter.yml "$upstream"/config/{categories.yml,category_*.png,fetch.fsck.skipList}; do
  [[ -f $file && ! -L $file && ! -L ${file%/*} ]] || fail "expected regular public input: $file"
  cp -P -- "$file" "$work/${file#"$upstream"/}"
done

# Keep all downloads and writable build trees on the container filesystem.
job=$(cat <<'BUILD'
set -eo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get -y dist-upgrade
source /etc/profile.d/bsenv.sh
set -u
export ANDROID_HOME=/opt/android-sdk GRADLE_USER_HOME="$home_vagrant/.gradle"
sdkmanager platform-tools 'build-tools;31.0.0'

# Follow master while requiring the history trusted by the upstream CI job.
checkout() {
  git clone -c transfer.fsckObjects=true --branch master "https://gitlab.com/fdroid/$1.git" "$2"
  git -C "$2" merge-base --is-ancestor "$3" HEAD
}
rm -rf -- "${fdroidserver:?}"
checkout fdroidserver "$fdroidserver" a35fdfddd9c66823987a410566a6101186e39c84
echo "fdroidserver: $(git -C "$fdroidserver" rev-parse HEAD)"
git -C "$home_vagrant/gradlew-fdroid" pull
checkout fdroid-bootstrap-buildserver /tmp/bootstrap b33507043e6750065745dd2d8c35d3bb5c633c11

app=$1
shift
cd "$home_vagrant"
mkdir -p logs tmp unsigned .android .gradle metadata /tmp/fdroiddata/build
cp -R /check/{srclibs,metadata,config} /tmp/fdroiddata/
ln -s /tmp/fdroiddata/srclibs srclibs
unset CI
for code in "$@"; do
  echo "Building $app:$code"
  start=$SECONDS
  # A failed ABI must not prevent trying the other two. Keep errexit inside.
  set +e
  (
    set -e
    apt-get install -y sudo openjdk-21-jdk-headless
    update-alternatives --set java /usr/lib/jvm/java-21-openjdk-amd64/bin/java
    cp -R /tmp/fdroiddata/build .
    cp "/tmp/fdroiddata/metadata/$app.yml" metadata/
    ln -s /tmp/fdroiddata fdroiddata
    cp /tmp/bootstrap/roles/production_hardening/files/gitconfig .gitconfig
    chown -R vagrant "$home_vagrant" /tmp/fdroiddata
    user_path=$(sudo -u vagrant -i printenv PATH)
    tool=(sudo --preserve-env -u vagrant env HOME="$home_vagrant" PATH="$fdroidserver:$user_path"
          PYTHONPATH="$fdroidserver:$fdroidserver/examples" PYTHONUNBUFFERED=true fdroid)
    "${tool[@]}" fetchsrclibs "$app:$code" --verbose
    rm fdroiddata .gitconfig
    # Replace the preparation log so only build output can prove comparison.
    exec "${tool[@]}" build --verbose --test --refresh-scanner --on-server --no-tarball "$app:$code" \
      >"/check/$code.log" 2>&1
  ) >"/check/$code.log" 2>&1
  status=$?
  set -e
  echo "$status $((SECONDS - start))" >"/check/$code.result"
  rm -f fdroiddata .gitconfig
  rm -rf build "$ANDROID_HOME/ndk"
done
BUILD
)

failed=0
# Podman's container timer does not cover a blocked client at startup or teardown.
timeout --foreground --verbose -k 30 14700 podman --remote=false run --rm \
  --pull=never --http-proxy=false --network=bridge \
  --timeout=14400 --volume "$work:/check:rw" --user=0 --entrypoint=/bin/bash \
  "$image" -c "$job" build-check "$app" "${codes[@]}" || {
    echo "Podman exited with status $?; build check failed" >&2
    failed=1
  }

comparison='compared built binary to supplied reference binary successfully'
for code in "${codes[@]}"; do
  log="$work/$code.log"
  result="$work/$code.result"
  if [[ -f $result && ! -L $result ]] && read -r status seconds <"$result" && [[ $seconds =~ ^[0-9]+$ ]]; then
    minutes=$(((seconds + 59) / 60))
    if [[ $status == 0 && -f $log && ! -L $log ]] && grep -Fq "$comparison" "$log"; then
      echo "$code: accepted ($minutes minutes)"
      continue
    fi
    echo "$code: failed ($minutes minutes; exit $status, reference not accepted)" >&2
  else
    echo "$code: failed (no build result)" >&2
  fi
  failed=1
  if [[ -f $log && ! -L $log ]]; then tail -n 30 "$log" >&2; fi
done
exit "$failed"
