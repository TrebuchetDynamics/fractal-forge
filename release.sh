#!/usr/bin/env bash
# Release the next patch everywhere: ./release.sh [--dry-run] [--version X.Y.Z] [--notes-file F] [--notes-file-es F]
#   no arguments  scripts/release_next.py (plan, prep PR, prepare lanes, publish)
#   --best-effort scripts/release_platform_lanes.py (one prepare or publish phase)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
for argument in "$@"; do
  case "$argument" in
    --best-effort) exec python3 scripts/release_platform_lanes.py "$@" ;;
  esac
done
# Use the same Python as the offline checks on the Linux release host.
python=python3
if [[ $OSTYPE == linux* ]]; then
  python=/usr/bin/python3
  # All linked checkouts share one publisher and one Android test instance.
  common_dir="$(git rev-parse --git-common-dir)"
  exec 9>"$common_dir/release.lock"
  flock -n 9 || { echo 'Another release is running in this repository.' >&2; exit 1; }
fi
exec "$python" scripts/release_next.py "$@"
