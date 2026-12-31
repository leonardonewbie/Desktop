#!/usr/bin/env bash
# Build APK: bash build.sh        (keystore lain: KS=/path/kunci.jks bash build.sh)
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

echo "== build.sh v2 =="
prop() { [ -f signing.properties ] && sed -n "s/^$1=//p" signing.properties | tail -n1 || true; }

KS="${KS:-$(prop storeFile)}"
KS="${KS:-/root/keystore/rilis.jks}"
[ -f "$KS" ] || { echo "Keystore tidak ada: $KS (jalankan: bash ganti-kunci.sh)"; exit 1; }
KS="$(readlink -f "$KS")"

kt() { keytool -J-Duser.language=en -list -keystore "$KS" -storepass:env P "$@"; }

export P="$(prop storePassword)"
n=0
until [ -n "$P" ] && kt >/dev/null 2>&1; do
  n=$((n+1)); [ "$n" -le 3 ] || { echo "Password salah 3 kali."; exit 1; }
  read -rsp "Password keystore $KS: " P; echo
done

ALIAS="$(prop keyAlias)"
KEYPASS="$(prop keyPassword)"
if [ -z "$ALIAS" ] || ! kt -alias "$ALIAS" >/dev/null 2>&1; then
  ALIAS="$(kt -v | sed -n 's/^Alias name: //p' | sed -n 1p)"
  KEYPASS=""
fi

( umask 077
  printf 'storeFile=%s\nstorePassword=%s\nkeyAlias=%s\nkeyPassword=%s\n' \
    "$KS" "$P" "$ALIAS" "$KEYPASS" > signing.properties )
export KS_PASS="$P"

gradle --no-daemon --warning-mode=none assembleApk

APK=build/outputs/DesktopLauncher.apk
VER="$(sed -n "s/.*versionName: '\(.*\)'.*/\1/p" apktool.yml)"
if [ -d /sdcard/Download ] && cp "$APK" "/sdcard/Download/DesktopLauncher-v$VER.apk"; then
  echo "Disalin ke /sdcard/Download/DesktopLauncher-v$VER.apk"
fi
