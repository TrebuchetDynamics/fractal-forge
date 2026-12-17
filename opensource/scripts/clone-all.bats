#!/usr/bin/env bats

setup() {
  export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_ALLOW_PROTOCOL=file
  cd "$BATS_TEST_TMPDIR" || return
  mkdir scripts
  cp "$BATS_TEST_DIRNAME/clone-all.sh" scripts/
  cp "$BATS_TEST_DIRNAME/../REPOSITORIES.md" .
  helper=./scripts/clone-all.sh
  project=zephyrtronium/xirho
}

@test "the directory validates and can be searched offline" {
  run "$helper" --check
  [ "$status" -eq 0 ]
  run "$helper" --search XIRHO
  [ "$status" -eq 0 ]
  [[ "$output" == *"$project"* && "$output" == *"diamondburned/xirho-gtk"* ]]
  run "$helper" --search 'https://github.com'
  [ "$status" -eq 2 ]
  [ ! -d repos ]
}

@test "nested categories select only their own path" {
  run "$helper" --category renderers/deep-zoom --list
  [ "$status" -eq 0 ]
  [[ "$output" == *"smurfix/kf2"* ]]
  for row in "${lines[@]}"; do
    [[ "$row" == *$'\trenderers/deep-zoom/'* ]]
  done
}

@test "one repository can be previewed without creating a target" {
  run "$helper" --target 'my folder' --dry-run --repo "$project"
  [ "$status" -eq 0 ]
  [[ "$output" == *"clone --depth 1"* && "$output" == *"flames-ifs/xirho"* ]]
  [[ "$output" != *"xirho-gtk"* ]]
  [ ! -e 'my folder' ]
}

@test "invalid filters and conflicting modes fail before touching disk" {
  run "$helper" --category '.*' --dry-run
  [ "$status" -eq 2 ]
  run "$helper" --verify --dry-run
  [ "$status" -eq 2 ]
  run "$helper" --target --full
  [ "$status" -eq 2 ]
  run "$helper" --repo unknown/project
  [ "$status" -eq 2 ]
  [ ! -e repos ]
}

@test "large repositories require opt-in and full history drops depth" {
  run "$helper" --repo processing/processing4 --dry-run
  [[ "$output" == *--with-large* && "$output" != *"DRY-RUN clone"* ]]
  run "$helper" --repo processing/processing4 --with-psych --full --dry-run
  [ "$status" -eq 0 ]
  [[ "$output" == *"DRY-RUN clone"* && "$output" != *--depth* ]]
}

@test "a duplicate or unsafe destination anywhere blocks the whole operation" {
  sed -i '/\[zephyrtronium\/xirho\]/p' REPOSITORIES.md
  run "$helper" --check
  [ "$status" -eq 2 ]
  [[ "$output" == *"Duplicate"* ]]
  sed 's@flames-ifs/xirho@flames-ifs/../escape@' "$BATS_TEST_DIRNAME/../REPOSITORIES.md" > REPOSITORIES.md
  run "$helper" --dry-run
  [ "$status" -eq 2 ]
  [[ "$output" != *"DRY-RUN"* ]]
}

@test "a missing opening pipe cannot silently remove a project" {
  sed -i '/\[zephyrtronium\/xirho\]/s/^| //' REPOSITORIES.md
  run "$helper" --check
  [ "$status" -eq 2 ]
  [[ "$output" == *"Malformed row"* ]]
}

use_fixture() {
  export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0="url.file://$PWD/$1.insteadOf"
  export GIT_CONFIG_VALUE_0="https://github.com/$project"
}

@test "verify requires a real HEAD and never creates the target" {
  git init -q --bare empty
  use_fixture empty
  run "$helper" --repo "$project" --verify
  [ "$status" -eq 1 ]
  [ ! -e repos ]
}

@test "updates protect local edits, wrong origins and redirected paths" {
  git init -q -b main source
  git -C source -c user.name=Fixture -c user.email=test@example.org commit --allow-empty -qm initial
  use_fixture source
  "$helper" --repo "$project" --verify
  [ ! -e repos ]
  "$helper" --repo "$project"
  target=repos/flames-ifs/xirho
  git -C source -c user.name=Fixture -c user.email=test@example.org commit --allow-empty -qm next
  "$helper" --repo "$project" --update
  [ "$(git -C "$target" rev-parse HEAD)" = "$(git -C source rev-parse HEAD)" ]
  touch "$target/untracked"
  run "$helper" --repo "$project" --update
  [ "$status" -eq 1 ]
  [ -f "$target/untracked" ]
  rm "$target/untracked"
  git -C "$target" remote set-url origin file:///wrong
  run "$helper" --repo "$project" --update
  [ "$status" -eq 1 ]
  mv repos/flames-ifs elsewhere
  ln -s ../elsewhere repos/flames-ifs
  run "$helper" --repo "$project" --update
  [ "$status" -eq 1 ]
  [[ "$output" == *"symlink"* ]]
}
