#!/usr/bin/env bash
# Read the same directory people browse on GitHub. Never source catalog text.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
target="$root/repos"
mode=clone
category='' project='' search=''
large=0 update=0
depth=(--depth 1)

usage() {
  cat <<'HELP'
Usage: clone-all.sh [target-directory] [options]

Without a mode, clone missing standard projects into opensource/repos.
Choose one mode:
  --check             Validate the complete directory offline
  --list-categories   Show top-level category names
  --list              Show matching projects, including optional ones
  --search TEXT       Search names, paths, license labels and study topics offline
  --dry-run           Preview clones or updates without writing or contacting GitHub
  --verify            Check remote HEADs without cloning or updating
Filters and clone options:
  --category NAME     Select a category or subdirectory (e.g. renderers/deep-zoom)
  --repo OWNER/NAME   Select one project by exact GitHub name
  --with-large        Include large downloads (alias --with-psych)
  --target DIR        Use a different parent folder for clones
  --full              Clone new projects with full history
  --update            Also fast-forward clean clones tracking their matching origin
  -h, --help          Show this help
HELP
}

invalid() { echo "clone-all: $*" >&2; exit 2; }
choose_mode() {
  [[ $mode == clone ]] || invalid "Choose only one mode. See --help."
  mode=$1
}
while (( $# )); do
  case $1 in
    -h|--help) usage; exit ;;
    --check|--list-categories|--list|--verify|--dry-run) choose_mode "$1" ;;
    --target|--category|--repo|--search)
      [[ -n ${2:-} && $2 != -* ]] || invalid "Missing value for $1"
      case $1 in
        --target) target=$2 ;;
        --category) category=$2 ;;
        --repo) project=${2,,} ;;
        --search) choose_mode --search; search=${2,,} ;;
      esac
      shift ;;
    --with-large|--with-psych) large=1 ;;
    --update) update=1 ;;
    --full) depth=() ;;
    -*) invalid "Unknown option $1. See --help." ;;
    *) target=$1 ;;
  esac
  shift
done
[[ -n $target ]] || invalid "Empty target directory"

# Reject malformed rows, path traversal and duplicates before any Git operation.
declare -A paths=() names=() categories=()
entries=()
link='\[([a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+)\]\(https://github.com/([^ ]+)/tree/([0-9a-f]{40})\)'
path='([a-zA-Z0-9_][a-zA-Z0-9_.-]*(/[a-zA-Z0-9_][a-zA-Z0-9_.-]*)+)'
row="^\\| $link \\| \`$path\` \\| (standard|large) \\| ([a-zA-Z0-9.+-]+) \\| ([^|]+) \\|$"
section=
while IFS= read -r line || [[ -n $line ]]; do
  case $line in
    '## '*) section=${line#\#\# }; continue ;;
    '| Project | Local path | Set | License | Study focus |'|'| --- | --- | --- | --- | --- |') continue ;;
    *'|'*) ;;
    *) continue ;;
  esac
  [[ $line =~ $row ]] || invalid "Malformed row in REPOSITORIES.md under $section"
  name=${BASH_REMATCH[1]} slug=${BASH_REMATCH[2]} sha=${BASH_REMATCH[3]}
  dest=${BASH_REMATCH[4]} size=${BASH_REMATCH[6]} license=${BASH_REMATCH[7]} focus=${BASH_REMATCH[8]}
  [[ $name == "$slug" && ${dest%%/*} == "$section" ]] || invalid "Check link or category for $name"
  [[ ! -v names[${name,,}] && ! -v paths[${dest,,}] ]] || invalid "Duplicate project or path for $name"
  names[${name,,}]=1
  paths[${dest,,}]=1
  categories[$section]=1
  [[ -z $category || $dest == "$category/"* ]] || continue
  [[ -z $project || ${name,,} == "$project" ]] || continue
  fields="$name $dest $size $license $focus"
  [[ -z $search || ${fields,,} == *"$search"* ]] || continue
  entries+=("$dest|$slug|$sha|$size|$license|$focus")
done < "$root/REPOSITORIES.md"
(( ${#entries[@]} )) || invalid "No matching projects. See --list-categories or --list."
case $mode in
  --check) echo "Valid directory: ${#names[@]} projects in ${#categories[@]} categories"; exit ;;
  --list-categories) printf '%s\n' "${!categories[@]}" | LC_ALL=C sort; exit ;;
esac

# Keep an existing checkout on its own branch, with all local edits intact.
update_clone() {
  local origin branch upstream status
  origin=$(git -C "$dir" config --get remote.origin.url) || return 1
  branch=$(git -C "$dir" symbolic-ref --short HEAD) || return 1
  upstream=$(git -C "$dir" rev-parse --abbrev-ref '@{upstream}') || return 1
  status=$(git -C "$dir" status --porcelain --untracked-files=normal) || return 1
  [[ ${origin%.git} == "$url" && $upstream == "origin/$branch" && -z $status ]] || return 1
  git -C "$dir" pull --ff-only --no-autostash --no-rebase --no-recurse-submodules origin "$branch"
}

process_entry() {
  local ref parent part
  local -a parts
  if [[ $mode == --list || $mode == --search ]]; then
    printf '%s\t%s\t%s\t%s\t%s\n' "$slug" "$dest" "$size" "$license" "$focus"
    return
  fi
  if [[ $size == large && $large == 0 ]]; then
    echo "Skipping $dest (pass --with-large)"
    ((++skipped))
    return
  fi
  if [[ $mode == --verify ]]; then
    ref=$(GIT_TERMINAL_PROMPT=0 git ls-remote --exit-code "$url" HEAD) || return 1
    [[ $ref == *$'\tHEAD' ]] || return 1
    if [[ ${ref%%$'\t'*} != "$sha" ]]; then
      echo "Moved $slug to ${ref%%$'\t'*}"
      ((++moved))
    else
      echo "Verified $slug"
    fi
    return 0
  fi

  parent=$target
  IFS=/ read -ra parts <<< "$dest"
  for part in "${parts[@]}"; do
    parent="$parent/$part"
    if [[ -L $parent ]]; then echo "Refusing symlink $parent" >&2; return 1; fi
  done
  if [[ -e $dir/.git ]]; then
    if (( ! update )); then
      echo "Skipping $dest (already exists)"
      ((++skipped))
    elif [[ $mode == --dry-run ]]; then
      echo "DRY-RUN update $dest"
    else
      update_clone || { echo "Cannot fast-forward $dest. Check edits, origin and tracking branch." >&2; return 1; }
    fi
  elif [[ -e $dir ]]; then
    echo "Refusing occupied path $dir" >&2
    return 1
  elif [[ $mode == --dry-run ]]; then
    echo "DRY-RUN clone ${depth[*]} $url -> $dest"
  else
    mkdir -p -- "${dir%/*}" || return 1
    git clone "${depth[@]}" -- "$url" "$dir"
  fi
}

skipped=0 moved=0 failed=0
for entry in "${entries[@]}"; do
  IFS='|' read -r dest slug sha size license focus <<< "$entry"
  url="https://github.com/$slug"
  dir="$target/$dest"
  if ! process_entry; then
    echo "Failed: $url ($dest)" >&2
    ((++failed))
  fi
done
if [[ $mode != --list && $mode != --search ]]; then
  echo "Matched: ${#entries[@]}  Skipped: $skipped  Moved: $moved  Failed: $failed"
fi
(( failed == 0 ))
