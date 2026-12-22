#!/usr/bin/env bash
# Install the developer-signed Android release, not an F-Droid index update.
set -euo pipefail

usage() {
  echo 'Usage: ./install.sh --device ADB_SERIAL | --verify-only ABI'
  echo 'Download the latest stable GitHub APK. Only --device installs it.'
  echo 'Supported ABIs: arm64-v8a, armeabi-v7a, x86_64'
}
fail() { echo "install.sh: $*" >&2; exit 1; }
if [[ ${1:-} == --help ]]; then usage; exit 0; fi
if [[ $# != 2 || -z $2 ]]; then usage >&2; exit 2; fi
case $1 in
  --device)
    serial=$2
    [[ $(adb -s "$serial" get-state) == device ]] || fail 'Device not ready; check adb devices -l.'
    abi=$(adb -s "$serial" shell getprop ro.product.cpu.abi)
    abi=${abi%$'\r'} ;;
  --verify-only) abi=$2 ;;
  *) usage >&2; exit 2 ;;
esac
case $abi in
  arm64-v8a|armeabi-v7a|x86_64) ;;
  *) fail "Unsupported Android ABI: $abi" ;;
esac
for tool in curl jq sha256sum apksigner aapt; do
  command -v "$tool" >/dev/null || fail "Missing dependency: $tool"
done
repo=TrebuchetDynamics/fractal-forge
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
fetch() { curl --proto '=https' --fail --silent --show-error --location --retry 2 --connect-timeout 15 --max-time 300 "$@"; }
fetch "https://api.github.com/repos/$repo/releases/latest" -o "$work/release.json"
tag=$(jq -er '.tag_name' "$work/release.json")
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail 'Unexpected release tag.'
asset="fractal-forge-android-$abi-$tag.apk"
digest=$(jq -er --arg name "$asset" '.assets[] | select(.name == $name) | .digest' "$work/release.json") || fail "Missing asset or digest: $asset"
[[ $digest =~ ^sha256:[0-9a-f]{64}$ ]] || fail 'Invalid release digest.'
echo "Downloading $asset"
apk=$work/app.apk
fetch "https://github.com/$repo/releases/download/$tag/$asset" -o "$apk"
hash=$(sha256sum "$apk")
[[ ${hash%% *} == "${digest#sha256:}" ]] || fail 'APK checksum mismatch.'
# Same certificate as AllowedAPKSigningKeys in scripts/build-fdroid.sh.
signer=8d5f69b91dd44476ceaad141f1fa9f6abeccdfa20cd3f7bcdfe709df623878fd
certs=$(apksigner verify --print-certs "$apk")
[[ $(awk '/^Signer #[0-9]+ certificate SHA-256 digest:/ {print $NF}' <<<"$certs") == "$signer" ]] || fail 'Unexpected APK signer.'
info=$(aapt dump badging "$apk")
[[ $info == "package: name='com.trebuchetdynamics.fractal.forge' "*" versionName='${tag#v}' "* ]] || fail 'Unexpected package or version.'
[[ $info == *"native-code: '$abi'"* ]] || fail 'Unexpected APK architecture.'
echo "Verified Fractal Forge $tag ($abi), SHA-256 ${digest#sha256:}"
if [[ $1 == --device ]]; then adb -s "$serial" install -r "$apk"; fi
