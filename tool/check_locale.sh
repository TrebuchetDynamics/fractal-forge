#!/usr/bin/env bash
# Check a contributor's working files without activating a dictionary in-place.
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ $# != 1 || ! $1 =~ ^[a-z]{2,3}(-[A-Z][a-z]{3}|-[A-Z]{2})?$ ]]; then
  echo 'Usage: tool/check_locale.sh TAG (e.g. de, pt-BR, zh-Hant)' >&2
  exit 2
fi
tag=$1
incoming="lib/l10n/incoming/$tag"
files=("app_${tag//-/_}.arb")
if [[ $tag == *-* ]]; then files+=("app_${tag%-*}.arb"); fi
for file in "${files[@]}"; do
  if [[ ! -f $incoming/$file ]]; then
    echo "$tag: missing $incoming/$file" >&2
    exit 1
  fi
done

version=$(<fdroid/flutter.version)
if [[ -z ${FLUTTER_ROOT:-} || -z ${PUB_CACHE:-} ]]; then
  cache=${AUTOWORK_CACHE:-$(git rev-parse --path-format=absolute --git-common-dir)/autowork-execution/cache}
  export FLUTTER_ROOT="$cache/flutter-$version" PUB_CACHE="$cache/pub-cache"
fi
if [[ ! -x $FLUTTER_ROOT/bin/flutter || ! -d $PUB_CACHE ]]; then
  echo "Select Flutter $version and the provisioned PUB_CACHE (AGENTS.md)" >&2
  exit 2
fi
export PATH="$FLUTTER_ROOT/bin:/usr/bin:$PATH"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R --parents lib packages test pubspec.yaml pubspec.lock l10n.yaml \
  tool/check_translations.py assets/icon shaders THIRD_PARTY_NOTICES.md \
  migration/baseline/reference-renders "$work/"
# Normal CI checks all active languages. Here isolate the candidate and
# the two reference languages (including any required fallback parent).
rm -f "$work"/lib/l10n/app_*.arb
cp lib/l10n/app_{en,es}.arb "$work/lib/l10n/"
for file in "${files[@]}"; do cp "$incoming/$file" "$work/lib/l10n/"; done
cd "$work"
rm -rf lib/l10n/incoming lib/l10n/app_localizations*.dart
timeout 30 python3 tool/check_translations.py
sdk=$(timeout 60 flutter --version)
if [[ $sdk != "Flutter $version "* ]]; then
  echo "Expected Flutter $version; got $sdk" >&2
  exit 2
fi
timeout 180 flutter pub get --offline --enforce-lockfile
timeout 120 flutter gen-l10n
export STAGED_LOCALE=$tag
LOCALE_EVIDENCE=$(mktemp -d)
export LOCALE_EVIDENCE
echo "$tag screenshots, semantics and font report: $LOCALE_EVIDENCE"
timeout 900 flutter test --no-pub --fail-fast -r expanded \
  test/l10n/translation_contract_test.dart test/l10n/locale_layout_test.dart
