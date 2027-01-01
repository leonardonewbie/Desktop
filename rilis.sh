#!/usr/bin/env bash
# Pakai: bash rilis.sh /path/DesktopLauncher.apk
set -euo pipefail
REPO=leonardonewbie/Desktop; TAG=v1.258
KIT="$(cd "$(dirname "$0")" && pwd)"
APK="$(readlink -f "${1:?Tulis lokasi APK, contoh: bash rilis.sh /sdcard/Download/DesktopLauncher-v1.258.apk}")"
[ -f "$APK" ] || { echo "APK tidak ditemukan: $APK"; exit 1; }
for c in git curl python3 sha256sum; do command -v $c >/dev/null || { echo "Pasang dulu: $c"; exit 1; }; done
read -rsp "Token GitHub BARU: " TOKEN; echo
AUTH="AUTHORIZATION: basic $(printf 'x-access-token:%s' "$TOKEN" | base64 | tr -d '\n')"
g() { git -c http.extraheader="$AUTH" "$@"; }

TMP="$(mktemp -d)"; g clone "https://github.com/$REPO.git" "$TMP/repo"; cd "$TMP/repo"
git rev-parse HEAD >/dev/null 2>&1 || git checkout -B main
[ -f README.md ] && [ ! -f docs/README.lama.md ] && { mkdir -p docs; cp README.md docs/README.lama.md; }
cp -r "$KIT/README.md" "$KIT/docs" "$KIT/.github" .
git config user.name >/dev/null || git config user.name leonardonewbie
git config user.email >/dev/null || git config user.email leonardonewbie@users.noreply.github.com
git add README.md docs .github
git diff --cached --quiet || git commit -m "docs: README baru, cuplikan, dan grafik star" -m "Co-Authored-By: Claude <noreply@anthropic.com>"
g push origin HEAD

SHA="$(sha256sum "$APK" | cut -d' ' -f1)"
BODY="$(python3 - "$TAG" "$SHA" <<'PY'
import json, sys
tag, sha = sys.argv[1:]
notes = f"""## Yang baru
- Halaman atur wallpaper (geser, zoom, rotasi, cermin) untuk desktop dan kunci layar
- Setelan gaya Windows 11 dengan ikon per fitur dan pencarian

**SHA-256:** `{sha}`"""
print(json.dumps({"tag_name": tag, "name": "Desktop Launcher " + tag, "body": notes, "draft": True}))
PY
)"
api() { curl -fsS -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" "$@"; }
ID="$(api "https://api.github.com/repos/$REPO/releases" -d "$BODY" | python3 -c 'import json,sys;print(json.load(sys.stdin)["id"])')"
api -H "Content-Type: application/vnd.android.package-archive" --data-binary @"$APK" \
  "https://uploads.github.com/repos/$REPO/releases/$ID/assets?name=DesktopLauncher-$TAG.apk" >/dev/null
echo "Selesai. Rilis dibuat sebagai DRAFT: cek di https://github.com/$REPO/releases lalu tekan Publish."
