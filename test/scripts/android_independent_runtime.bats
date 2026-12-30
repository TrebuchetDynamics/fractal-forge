#!/usr/bin/env bats

setup() {
  # Like fdroid_pipeline.bats, never let a wrapper bootstrap over the network.
  local src="$BATS_TEST_DIRNAME/../../android" dist
  dist=$(sed -n 's|^distributionUrl=.*/\(gradle-.*\)\.zip$|\1|p' "$src/gradle/wrapper/gradle-wrapper.properties")
  local gradle=("${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/$dist"/*/gradle-*/bin/gradle)
  [[ -x "${gradle[0]}" ]] || { echo "Missing offline Gradle distribution: $dist"; return 1; }
  check=(timeout 120 "${gradle[0]}" --offline --no-daemon -q :app:checkIndependentRuntime)

  cd "$BATS_TEST_TMPDIR"
  mkdir -p app/repo
  echo "include ':app'" > settings.gradle
  # Run the actual app task without Android/Flutter plugins or their repositories.
  sed -n '/^import org.gradle\./p' "$src/app/build.gradle.kts" > app/build.gradle.kts
  cat >> app/build.gradle.kts <<'KOTLIN'
repositories { maven { url = uri("repo") } }
configurations.create("releaseRuntimeClasspath")
file("roots").readLines().forEach { dependencies.add("releaseRuntimeClasspath", it) }
KOTLIN
  sed -n '/^tasks.register("checkIndependentRuntime") {$/,/^}$/p' "$src/app/build.gradle.kts" >> app/build.gradle.kts
}

# Publish only local Maven metadata. Each argument after the name adds an edge.
module() {
  local group=$1 name=$2 dir dep
  shift 2
  dir="app/repo/${group//.//}/$name/1"
  mkdir -p "$dir"
  {
    echo "<project><modelVersion>4.0.0</modelVersion><groupId>$group</groupId>"
    echo "<artifactId>$name</artifactId><version>1</version><dependencies>"
    for dep in "$@"; do
      echo "<dependency><groupId>${dep%:*}</groupId><artifactId>${dep#*:}</artifactId><version>1</version></dependency>"
    done
    echo '</dependencies></project>'
  } > "$dir/$name-1.pom"
}

@test "AndroidX and Material are allowed" {
  module androidx.core core
  module com.google.android.material material androidx.core:core
  echo com.google.android.material:material:1 > app/roots
  "${check[@]}"
}

@test "direct Play and Firebase modules are reported by selected coordinate" {
  module com.google.android.play feature-delivery
  module com.google.firebase firebase-common
  printf '%s\n' com.google.android.play:feature-delivery:1 com.google.firebase:firebase-common:1 > app/roots
  run "${check[@]}"
  [ "$status" -eq 1 ]
  [[ $output == *'releaseRuntimeClasspath -> com.google.android.play:feature-delivery:1'* ]]
  [[ $output == *'releaseRuntimeClasspath -> com.google.firebase:firebase-common:1'* ]]
}

@test "transitive Play services report the whole path through a cyclic graph" {
  module example sdk example:bridge
  module example bridge example:sdk com.google.android.gms:play-services-base
  module com.google.android.gms play-services-base
  echo example:sdk:1 > app/roots
  run "${check[@]}"
  [ "$status" -eq 1 ]
  [[ $output == *'releaseRuntimeClasspath -> example:sdk:1 -> example:bridge:1 -> com.google.android.gms:play-services-base:1'* ]]
}

@test "an unresolved transitive component fails explicitly with its path" {
  module example sdk example:missing
  echo example:sdk:1 > app/roots
  run "${check[@]}"
  [ "$status" -eq 1 ]
  [[ $output == *'Unresolved dependency: releaseRuntimeClasspath -> example:sdk:1 -> example:missing:1'* ]]
}
