#!/usr/bin/env bash
# Buat semua suara orang lewat TTS 9Router. Pakai:  KEY=sk-... bash buat-suara.sh
# BASE=https://xxx.trycloudflare.com  (bawaan: 9Router lokal)   VOICE=Zephyr   FORCE=1 = buat ulang
set -uo pipefail
cd "$(dirname "$(readlink -f "$0")")/assets/suara_orang"
BASE="${BASE:-http://127.0.0.1:20128}"
MODEL="gemini/gemini-3.1-flash-tts-preview/${VOICE:-Zephyr}"
: "${KEY:?Isi dulu: KEY=sk-... bash buat-suara.sh}"
command -v curl >/dev/null && command -v ffmpeg >/dev/null || { echo "Pasang dulu: apt install -y curl ffmpeg"; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
gagal=0

# plug.wav dan limit.wav audio buatan sendiri: sengaja tidak ada di daftar
while IFS='|' read -r nama teks; do
  if [ -s "$nama.wav" ] && [ -z "${FORCE:-}" ]; then echo "lewati $nama (sudah ada)"; continue; fi
  ok=
  for coba in 1 2 3; do
    code="$(curl -sS -m 90 -o "$tmp/a" -w '%{http_code}' "$BASE/v1/audio/speech" \
      -H 'Content-Type: application/json' -H "Authorization: Bearer $KEY" \
      -d "{\"model\":\"$MODEL\",\"input\":\"$teks\"}" </dev/null)"
    if [ "$code" = 200 ] && ffmpeg -nostdin -v error -y -i "$tmp/a" -ac 1 -ar 24000 -c:a pcm_s16le -f wav "$tmp/o"; then
      mv "$tmp/o" "$nama.wav"; ok=1; echo "OK    $nama"; break
    fi
    echo "gagal $nama (HTTP $code): $(head -c 160 "$tmp/a" 2>/dev/null | tr -d '\0\n')"
    rm -f "$tmp/a"; sleep $((coba * 20))
  done
  [ -n "$ok" ] || gagal=$((gagal + 1))
  sleep 3
done <<'LIST'
notif|Ada notifikasi baru.
pet|Maskot punya pesan untuk kamu.
info|Mohon konfirmasi.
warn|Perhatian, ada peringatan.
done|Selesai dan sudah tersimpan.
trash|Berkas dihapus permanen.
unplug|Pengisi daya dicabut.
wifiOn|Wi-Fi menyala.
wifiOff|Wi-Fi terputus.
volume|Volume diubah.
unlock|Selamat datang kembali.
sleep|Layar dimatikan.
bell|Bel terminal berbunyi.
LIST

[ "$gagal" = 0 ] && echo "Semua suara siap. Lanjut: bash build.sh" || { echo "$gagal suara gagal. Jalankan lagi, yang sudah jadi dilewati."; exit 1; }
