#!/bin/bash
# descer - kendali HP asli dari Kali lewat Desktop Launcher (jembatan lokal 127.0.0.1 + token)
CONF=/etc/descer.conf
LANGUI=id
say() { if [ "$LANGUI" = en ]; then echo "$2" >&2; else echo "$1" >&2; fi; }

guide() {
  if [ "$LANGUI" = en ]; then cat <<'EOF'
descer - a short guided tour
============================
descer lets this Kali terminal control your REAL phone.

Step 0  Turn the bridge on:  Settings > Kali bridge  (once)
Step 1  Check it works:      descer status
Step 2  Try something fun:   descer torch            (flashlight on/off)
                             descer toast "Hello"    (message on the desktop)
Step 3  Phone settings:      descer volume 40        (set media volume to 40%)
                             descer brightness +10   (a bit brighter)
Step 4  Notifications:       descer notif 5          (last 5)
                             descer notif --watch    (live, Ctrl+C to stop)
Step 5  Apps:                descer apps | grep -i whatsapp
                             descer launch com.whatsapp
Step 6  Clipboard:           echo hi | descer clip set
                             descer clip

Tips
  - [on|off] is optional: no argument = toggle.  [0-100|+N|-N] = exact, or relative.
  - Combine with pipes:  descer notif 20 | grep -i "otp"
  - Errors?  "bridge is off" -> turn it on in Settings > Kali bridge.
             "cannot reach"  -> keep Desktop Launcher running in the background.
  - Wi-Fi / mobile data / airplane need root; without root they open Android settings.
  - notif needs the Accessibility permission; brightness needs "Modify system settings".
  - Full list: descer help      Interactive guide: menu Help > descer Guide
EOF
  else cat <<'EOF'
descer - tur singkat
====================
descer bikin terminal Kali ini bisa mengontrol HP ASLI kamu.

Langkah 0  Nyalakan jembatan: Pengaturan > Jembatan Kali  (cukup sekali)
Langkah 1  Cek jalan atau tidak:  descer status
Langkah 2  Coba yang seru:    descer torch            (senter nyala/mati)
                               descer toast "Halo"     (pesan di desktop)
Langkah 3  Setelan HP:         descer volume 40        (volume media 40%)
                               descer brightness +10   (agak lebih terang)
Langkah 4  Notifikasi:         descer notif 5          (5 terakhir)
                               descer notif --watch    (live, Ctrl+C untuk berhenti)
Langkah 5  Aplikasi:           descer apps | grep -i whatsapp
                               descer launch com.whatsapp
Langkah 6  Clipboard:          echo halo | descer clip set
                               descer clip

Tips
  - [on|off] boleh dikosongkan: tanpa argumen = ganti (toggle).  [0-100|+N|-N] = angka pas atau relatif.
  - Bisa digabung pipa:  descer notif 20 | grep -i "otp"
  - Error?  "jembatan mati"       -> nyalakan di Pengaturan > Jembatan Kali.
            "tidak bisa tersambung" -> biarkan Desktop Launcher tetap jalan di latar.
  - Wi-Fi / data seluler / pesawat butuh root; tanpa root hanya membuka pengaturan Android.
  - notif butuh izin Aksesibilitas; brightness butuh izin "Ubah setelan sistem".
  - Daftar lengkap: descer help      Panduan interaktif: menu Bantuan > Panduan descer
EOF
  fi
}

# panduan tidak butuh jembatan: boleh dibaca kapan saja
case "${1:-}" in
  panduan|guide|tutor|tutorial) [ -r "$CONF" ] && . "$CONF"; guide; exit 0 ;;
esac

[ -r "$CONF" ] || { say "descer: $CONF tidak ada. Buka Desktop Launcher dulu." "descer: $CONF is missing. Open Desktop Launcher first."; exit 1; }
. "$CONF"
[ "${PORT:-0}" -gt 0 ] 2>/dev/null || { say "descer: jembatan mati. Nyalakan di Pengaturan > Jembatan Kali." "descer: the bridge is off. Turn it on in Settings > Kali bridge."; exit 1; }

conn_err() { say "descer: tidak bisa tersambung ke Desktop Launcher (apakah aplikasinya masih jalan?)." "descer: cannot reach Desktop Launcher (is the app still running?)."; }

# call <perintah> [argumen...]  -> badan respons ke stdout; status bukan 200 -> stderr + kode 1
call() {
  local cmd="$1"; shift
  local body out code raw n
  body=$(printf '%s\n' "$@"); body=${body%$'\n'}
  if command -v curl >/dev/null 2>&1; then
    out=$(curl -s -m 20 -w '\n%{http_code}' -H "X-Token: $TOKEN" --data-binary "$body" "http://127.0.0.1:$PORT/$cmd") || { conn_err; return 1; }
    code=${out##*$'\n'}; out=${out%$'\n'*}
  else
    n=$(printf '%s' "$body" | wc -c)
    raw=$( { exec 3<>"/dev/tcp/127.0.0.1/$PORT" && printf 'POST /%s HTTP/1.0\r\nX-Token: %s\r\nContent-Length: %s\r\n\r\n%s' "$cmd" "$TOKEN" "$n" "$body" >&3 && cat <&3; } 2>/dev/null )
    [ -n "$raw" ] || { conn_err; return 1; }
    code=$(printf '%s' "$raw" | head -n1 | cut -d' ' -f2)
    out=$(printf '%s' "$raw" | sed '1,/^\r*$/d')
  fi
  if [ "$code" = 200 ]; then [ -n "$out" ] && printf '%s\n' "$out"; return 0; fi
  [ -n "$out" ] && printf '%s\n' "$out" >&2
  return 1
}

notif_watch() {
  local last out
  last=$(call notif-last) || return 1
  while :; do
    out=$(call notif-new "$last") || return 1
    if [ -n "$out" ]; then
      printf '%s\n' "$out" | cut -f2-
      last=$(printf '%s\n' "$out" | tail -n1 | cut -f1)
    fi
    sleep 1
  done
}

cmd="${1:-help}"; [ $# -gt 0 ] && shift
case "$cmd" in
  help|-h|--help) call help ;;
  status|st) call status ;;
  torch|flash|senter) call torch "${1:-toggle}" ;;
  brightness|bright|cerah) call brightness "$1" ;;
  volume|vol) call volume "$1" ;;
  wifi|data|bt|bluetooth|airplane|pesawat) call "$cmd" "$1" ;;
  notif|notifications)
    case "$1" in
      -w|--watch|watch) notif_watch ;;
      clear|hapus) call notif-clear ;;
      *) call notif "${1:-15}" ;;
    esac ;;
  notify) [ -n "$1" ] || { call help; exit 1; }; call notify "$1" "${2:-}" ;;
  toast) call toast "$*" ;;
  clip|clipboard)
    case "$1" in
      set) shift; if [ $# -eq 0 ] && [ ! -t 0 ]; then txt=$(cat); else txt="$*"; fi; call clip-set "$txt" ;;
      ""|get) call clip-get ;;
      *) call help; exit 1 ;;
    esac ;;
  apps) call apps ;;
  launch|open) [ -n "$1" ] || { call help; exit 1; }; call launch "$1" ;;
  lock) call lock ;;
  vibrate|getar) call vibrate "${1:-300}" ;;
  *) echo "descer: '$cmd'?" >&2; call help; exit 1 ;;
esac
