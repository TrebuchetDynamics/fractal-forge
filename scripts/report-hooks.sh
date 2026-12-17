#!/usr/bin/env bash
# Install only in the main checkout with the default hooks directory.
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
if [[ ! -d .git || $(git rev-parse --git-path hooks) != .git/hooks ]]; then
    echo "Run in the main checkout with Git's default hooks directory." >&2
    exit 1
fi

hooks=(.git/hooks/pre-push .git/hooks/reference-transaction)
target=../forge-report-hook
case ${1:-} in
    install)
        if (( $# > 2 )) || [[ -n ${2:-} && $2 != --publish ]]; then
            echo "Usage: $0 install [--publish]" >&2
            exit 2
        fi
        for hook in "${hooks[@]}"; do
            if [[ -e $hook || -L $hook ]] && [[ $(readlink "$hook") != "$target" ]]; then
                echo "Existing hook left untouched at $hook" >&2
                exit 1
            fi
        done
        # Pin the reviewed scripts so a pull cannot replace running hook code.
        mkdir -p .git/hooks
        install -m 700 scripts/report-hook .git/forge-report-hook
        install -m 700 scripts/report-to-orbi.py .git/forge-report-to-orbi.py
        if [[ ! -f .git/forge-existing-reports ]]; then
            printf '%s\0' issues/*.json > .git/forge-existing-reports
        fi
        for hook in "${hooks[@]}"; do
            [[ -L $hook ]] || ln -s "$target" "$hook"
        done
        echo "Push and pull will send new reports to Pi Bolt for private drafts in issues/.orbi/."
        if [[ ${2:-} == --publish ]]; then
            touch .git/forge-publish-reports
            echo "The Linux viewer will publish submitted reports and notes to public GitHub issues."
        else
            rm -f .git/forge-publish-reports
        fi
        ;;
    remove)
        for hook in "${hooks[@]}"; do
            if [[ $(readlink "$hook") == "$target" ]]; then
                rm "$hook"
            fi
        done
        rm -f .git/forge-report-hook .git/forge-report-to-orbi.py .git/forge-existing-reports .git/forge-publish-reports
        ;;
    *)
        echo "Usage: $0 install [--publish] | remove" >&2
        exit 2
        ;;
esac
