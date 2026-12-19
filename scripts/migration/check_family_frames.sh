#!/usr/bin/env bash
# Run at the checkout root after the pinned, locked offline setup in AGENTS.md.
set -euo pipefail

work=$(mktemp -d /tmp/forge-catalog.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT

git rev-parse HEAD
timeout 30 flutter --version
timeout 1200 flutter test --no-pub --dart-define=MIGRATION_BASELINE_OUT="$work/live" \
  test/migration/all_fractal_inventory_test.dart

audit=(cargo run --manifest-path rust/Cargo.toml -p fractal-core --locked --offline
       --example catalog_audit -- "$work/live")
timeout 600 "${audit[@]}" > "$work/report.json"
timeout 600 "${audit[@]}" --family-probes > "$work/probes.json"

timeout 1200 flutter test --no-pub --dart-define=FAMILY_LIVE="$work/live" \
  --dart-define=FAMILY_REPORT="$work/report.json" \
  --dart-define=FAMILY_PROBES="$work/probes.json" \
  scripts/migration/check_family_frames_test.dart
