#!/usr/bin/env bats

setup() {
  installer="$BATS_TEST_DIRNAME/../../install.sh"
  export PATH="$BATS_TEST_TMPDIR:$PATH" LOG="$BATS_TEST_TMPDIR/adb.log"
  cat > "$BATS_TEST_TMPDIR/adb" <<'EOF'
#!/bin/bash
echo "$*" >> "$LOG"
case $3 in
  get-state) echo "${STATE-device}" ;;
  shell) printf 'x86_64\r\n' ;;
  install) test -f "$5" ;;
  *) exit 1 ;;
esac
EOF
  cat > "$BATS_TEST_TMPDIR/curl" <<'EOF'
#!/bin/bash
case ${@: -3:1} in
  */releases/latest) printf '{"tag_name":"v2.0.0","assets":[{"name":"fractal-forge-android-x86_64-v2.0.0.apk","digest":"sha256:%s"}]}' "$(printf apk | sha256sum | cut -d' ' -f1)" > "${!#}" ;;
  */fractal-forge-android-x86_64-v2.0.0.apk) printf %s "${PAYLOAD-apk}" > "${!#}" ;;
  *) exit 1 ;;
esac
EOF
  cat > "$BATS_TEST_TMPDIR/apksigner" <<'EOF'
#!/bin/bash
echo "Signer #1 certificate SHA-256 digest: ${SIGNER-8d5f69b91dd44476ceaad141f1fa9f6abeccdfa20cd3f7bcdfe709df623878fd}"
exit "${VERIFY_EXIT-0}"
EOF
  cat > "$BATS_TEST_TMPDIR/aapt" <<'EOF'
#!/bin/bash
echo "package: name='${APP_ID-com.trebuchetdynamics.fractal.forge}' versionCode='123' versionName='${VERSION-2.0.0}' platformBuildVersionName='15'"
echo "native-code: '${ABI-x86_64}'"
EOF
  chmod +x "$BATS_TEST_TMPDIR"/{adb,curl,apksigner,aapt}
}

@test "verify-only never contacts adb" {
  "$installer" --verify-only x86_64
  [[ ! -e $LOG ]]
}

@test "install updates only the selected device and removes the temporary APK" {
  "$installer" --device target
  grep -q '^-s target install -r ' "$LOG"
  [[ ! -e $(awk '/install/ {print $5}' "$LOG") ]]
}

@test "reject an offline device, invalid signature or mismatched APK metadata before install" {
  for fault in STATE=offline VERIFY_EXIT=1 APP_ID=other VERSION=1.0.0 ABI=arm64-v8a; do
    run env "$fault" "$installer" --device target
    [[ $status != 0 ]]
  done
  ! grep -q install "$LOG"
}

@test "a changed APK or unexpected signer stops before installation" {
  run env PAYLOAD=changed "$installer" --device target
  [[ $status != 0 && $output == *'checksum mismatch'* ]]
  run env SIGNER=wrong "$installer" --device target
  [[ $status != 0 && $output == *'Unexpected APK signer'* ]]
  ! grep -q install "$LOG"
}
