#!/usr/bin/env bash
# Release the next patch everywhere: ./release.sh [--dry-run] [--version X.Y.Z] [--notes-file F] [--notes-file-es F]
#   no arguments  scripts/release_next.py (plan, prep PR, prepare lanes, publish)
#   --fdroid-status N  read-only catalog and recipe check for base build N
#   --best-effort scripts/release_platform_lanes.py (one prepare or publish phase)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
# Use the same Python as the offline checks on the Linux release host.
python=python3
if [[ $OSTYPE == linux* ]]; then
  python=/usr/bin/python3
fi
# Never acquire the publisher lock or dispatch a release for a status request.
for argument in "$@"; do
  case "$argument" in
    --fdroid-status*)
      if [[ $# != 2 || $1 != --fdroid-status || ! ${2:-} =~ ^[1-9][0-9]*$ ]]; then
        echo 'Usage: ./release.sh --fdroid-status BASE_BUILD' >&2
        exit 2
      fi
      exec "$python" scripts/fdroid_status.py --build "$2" ;;
  esac
done
if [[ $OSTYPE == linux* ]]; then
  # All linked checkouts share one publisher and one Android test instance.
  lock_file="${RELEASE_LOCK_FILE:-$(git rev-parse --git-common-dir)/release.lock}"
  exec 9>>"$lock_file"
  flock -n 9 || { echo 'Another release is running in this repository.' >&2; exit 1; }
fi
for argument in "$@"; do
  case "$argument" in
    --best-effort) exec python3 scripts/release_platform_lanes.py "$@" ;;
  esac
done
exec "$python" scripts/release_next.py "$@"
