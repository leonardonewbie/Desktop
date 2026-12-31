'use strict';
/* ---------- jembatan ke Android (dengan data contoh bila dibuka di browser) ---------- */
const pending = {}; let seq = 0;
window.__cb = (id, json) => {
  const p = pending[id]; if (!p) return; delete pending[id];
  const r = JSON.parse(json); r.ok ? p.res(r.data) : p.rej(new Error(r.error));
};
function native(method, args = {}) {
  if (!window.Native) return Promise.resolve(demo(method, args));
  return new Promise((res, rej) => { pending[++seq] = {res, rej}; Native.call(seq, method, JSON.stringify(args)); });
}
const run = (m, a) => native(m, a).catch(e => { toast(e.message); sfx('warn'); throw e; });
function demo(m, a) {
  const names = ['Telepon','Pesan','Browser','Kamera','Galeri','Pengaturan','Jam','Kalkulator','Kalender','Kontak','Musik','Peta'];
  if (m === 'apps') return names.map(n => ({pkg: n.toLowerCase(), name: n, game: n === 'Musik'}));
  if (m === 'defaults') return names.slice(0, 6).map(n => n.toLowerCase());
  if (m === 'status') return {battery: 78, volume: 60, total: 128e9, free: 47e9, access: true};
  if (m === 'roots') { const r = '/storage/emulated/0'; return {internal:r, download:r+'/Download', pictures:r+'/Pictures', camera:r+'/DCIM', video:r+'/Movies', music:r+'/Music', documents:r+'/Documents'}; }
  if (m === 'list') return ['Android','DCIM','Documents','Download','Movies','Music','Pictures','catatan.txt','laporan.pdf','lagu.mp3'].map((n, i) => ({name:n, path:a.path+'/'+n, dir:!n.includes('.'), size:n.includes('.')?24000*i:0, time:1.79e12+i*9e6}));
  if (m === 'guardGet') return {on: false, limit: 85};
  if (m === 'ctlGet') return {on: true, port: 0};
  if (m === 'power' || m === 'closeOthers') return 'ok';
  if (m === 'gameOn') return {close: 'ok', cache: 'sistem', hp: 'dnd'};
  if (m === 'gameOff') return true;
  if (m === 'gameCaps') return {dnd: false, a11y: true};
  if (m === 'saveWall') return a.path;
  if (m === 'dim' || m === 'keepOn') return true;
  if (m === 'lockScreen') return 'lama';
  if (m === 'sysTimeout' || m === 'cursor') return 'ok';
  if (m === 'getTimeout') return 30000;
  if (m === 'forceStop') return 'ok';
  if (m === 'usageOk') return true;
  if (m === 'recent') return names.slice(0, 5).map((n, i) => ({pkg: n.toLowerCase(), name: n, t: Date.now() - i * 17 * 60000}));
  if (m === 'httpJson') { const d = i => new Date(Date.now() + i * 864e5).toISOString().slice(0, 10);
    return JSON.stringify(a.url.includes('geocoding') ? {results: [{name: 'Jakarta', admin1: 'DKI Jakarta', latitude: -6.2, longitude: 106.8}]}
      : {current: {temperature_2m: 31.4, apparent_temperature: 36, relative_humidity_2m: 70, weather_code: 2, wind_speed_10m: 12}, daily: {time: [0, 1, 2, 3].map(d), weather_code: [2, 61, 3, 0], temperature_2m_max: [32, 30, 31, 33], temperature_2m_min: [25, 24, 25, 25]}}); }
  if (m === 'delWall') return true;
  if (m === 'backupList') return [];
  if (m === 'trashList') return [];
  if (m === 'floatStatus') return {freeform: false};
  return '';
}

/* ---------- bahasa & format waktu ---------- */
const LANGS = {id: 'Bahasa Indonesia', en: 'English', ja: '日本語', zh: '中文', jv: 'Jawa Timur'}, LOCALES = {id: 'id-ID', en: 'en-US', ja: 'ja-JP', zh: 'zh-CN', jv: 'jv-ID'};
const WEEK = {id: ['Mg', 'Sn', 'Sl', 'Rb', 'Km', 'Jm', 'Sb'], en: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'],
  ja: ['日', '月', '火', '水', '木', '金', '土'], zh: ['日', '一', '二', '三', '四', '五', '六'], jv: ['Mg', 'Sn', 'Sl', 'Rb', 'Km', 'Jm', 'Sb']};
let LANG = 'id';
// Kunci kamus = teks Indonesia. Bahasa baru: tambah satu kamus di TR dan satu baris di LANGS/LOCALES/WEEK.
const TR = {en: {"Personalisasi": "Personalization", "Komputer Ini": "This PC", "Tempat Sampah": "Recycle Bin", "Segarkan": "Refresh", "Buka File Explorer": "Open File Explorer", "Catatan baru": "New note", "Pengaturan HP": "Phone settings", "Pengaturan": "Settings", "Buka": "Open", "Lepas dari taskbar": "Unpin from taskbar", "Sematkan ke taskbar": "Pin to taskbar", "Hapus dari desktop": "Remove from desktop", "Tambah ke desktop": "Add to desktop", "Info aplikasi": "App info", "Copot pemasangan": "Uninstall", "Cari aplikasi": "Search apps", "Hasil pencarian": "Search results", "Semua aplikasi": "All apps", "Disematkan": "Pinned", "‹ Kembali": "‹ Back", "Semua aplikasi ›": "All apps ›", "Tidak ada aplikasi": "No apps", "Launcher default": "Default launcher", "Jendela (tekan lama untuk pindah desktop)": "Windows (long-press to move to another desktop)", "Belum ada jendela di desktop ini": "No windows on this desktop", "Pindah ke Desktop {0}": "Move to Desktop {0}", "Desktop {0}": "Desktop {0}", "{0} jendela": "{0} windows", "Tutup desktop ini": "Close this desktop", "Desktop baru": "New desktop", "Data seluler": "Mobile data", "Pesawat": "Airplane", "Tema gelap": "Dark theme", "Aksesibilitas": "Accessibility", "Izinkan dulu, lalu ketuk Bluetooth lagi": "Allow it first, then tap Bluetooth again", " · mengisi daya": " · charging", "Penyimpanan": "Storage", "{0} kosong dari {1}": "{0} free of {1}", "Baterai": "Battery", "Widget": "Widgets", "Tampilkan desktop": "Show desktop", "Cari": "Search", "Nama folder baru": "New folder name", "Folder baru": "New folder", "{0} item dipotong": "{0} items cut", "{0} item disalin": "{0} items copied", "Menempel…": "Pasting…", "Ganti nama": "Rename", "Pindahkan {0} item ke Tempat Sampah?": "Move {0} items to the Recycle Bin?", "Pulihkan": "Restore", "Hapus permanen": "Delete permanently", "Hapus permanen {0} item? Tidak bisa dibatalkan.": "Permanently delete {0} items? This cannot be undone.", "Folder": "Folder", "Catatan": "Note", "Potong": "Cut", "Salin": "Copy", "Tempel": "Paste", "Ubah nama": "Rename", "Hapus": "Delete", "Ikon": "Icons", "Detail": "Details", "Nama": "Name", "Terbaru": "Newest", "Ukuran": "Size", "Unduhan": "Downloads", "Foto": "Photos", "Kamera (DCIM)": "Camera (DCIM)", "Video": "Videos", "Musik": "Music", "Dokumen": "Documents", "Kartu SD": "SD card", "Sampah": "Trash", "Internal": "Internal", "Pulihkan dulu untuk membuka": "Restore it first to open it", "Buka dengan aplikasi lain": "Open with another app", "Hapus permanen?": "Delete permanently?", "Batal pilih": "Clear selection", "Tidak ditemukan": "Not found", "Folder ini kosong": "This folder is empty", "{0} item": "{0} items", " · {0} dipilih": " · {0} selected", "Penyimpanan Internal": "Internal storage", "Izinkan akses semua file": "Allow access to all files", "Simpan": "Save", "Tersimpan": "Saved", "Simpan sebagai": "Save as", "Nama tidak valid": "Invalid name", "Timpa {0}?": "Overwrite {0}?", "Batal": "Cancel", "Sistem": "System", "Bluetooth & perangkat": "Bluetooth & devices", "Aplikasi": "Apps", "Akun": "Accounts", "Waktu & bahasa": "Time & language", "Privasi & keamanan": "Privacy & security", "Tentang ponsel": "About phone", "Latar belakang": "Background", "Foto, video, atau warna": "Photo, video, or color", "Warna": "Colors", "Warna aksen dan tema": "Accent colors and theme", "Menu Mulai": "Start menu", "Ukuran menu": "Menu size", "Taskbar": "Taskbar", "Posisi ikon": "Icon position", "Pilih foto / video": "Choose photo / video", "Dari penyimpanan ponsel": "From phone storage", "Pilih wallpaper": "Choose wallpaper", "Pratinjau": "Preview", "Pakai wallpaper ini": "Use this wallpaper", "‹ Pilih lain": "‹ Choose another", "Ganti mode terang/gelap": "Switch light/dark mode", "Tema": "Theme", "Lebar": "Wide", "Ukuran standar": "Standard size", "Ringkas": "Compact", "Lebih kecil": "Smaller", "Tengah": "Center", "Ikon di tengah": "Icons in the center", "Kiri": "Left", "Ikon di kiri": "Icons on the left", "Jadikan launcher default": "Make default launcher", "Aplikasi beranda": "Home app", "Izinkan akses semua file agar File Explorer berfungsi?": "Allow access to all files so File Explorer works?", "Wallpaper tidak bisa dimuat": "The wallpaper could not be loaded", "Aplikasi tidak bisa dibuka": "The app could not be opened", "Alamat tidak valid": "Invalid address", "Berkas bukan gambar": "The file is not an image", "Gambar tidak bisa dibaca": "The image could not be read", "Pengguna": "User", "Akun Lokal": "Local Account", "Pilih gambar": "Choose picture", "Foto profil dari penyimpanan ponsel": "Profile picture from phone storage", "Hapus foto": "Remove photo", "Kembali ke gambar bawaan": "Back to the default picture", "Ubah nama akun": "Change account name", "Nama yang ditampilkan di perangkat ini": "Name shown on this device", "Akun sinkronisasi HP": "Phone sync accounts", "Buka pengaturan akun Android": "Open Android account settings", "Pilih foto profil": "Choose profile picture", "Pakai sebagai foto profil": "Use as profile picture", "Penginstal Aplikasi": "App Installer", "Pasang situs web sebagai aplikasi": "Install a website as an app", "Aplikasi web terpasang": "Installed web apps", "{0} aplikasi": "{0} apps", "Aplikasi di HP": "Phone apps", "Kelola aplikasi Android": "Manage Android apps", "Ubah aplikasi web": "Edit web app", "Nama aplikasi": "App name", "Alamat situs (URL)": "Website address (URL)", "Ikon: muat otomatis dari situs": "Icon: load automatically from the site", "Isi situs berjalan terpisah dan tidak punya akses ke data launcher.": "The site runs separately and has no access to launcher data.", "Buat shortcut di desktop": "Create a desktop shortcut", "Pasang": "Install", "Alamat situs tidak valid": "Invalid website address", "{0} terpasang": "{0} installed", "Copot {0}?": "Remove {0}?", "Belum ada aplikasi web": "No web apps yet", "Ubah": "Edit", "Bahasa": "Language", "Bahasa tampilan launcher": "Launcher display language", "Format tanggal": "Date format", "Tanggal singkat": "Short date", "Format jam": "Time format", "Waktu singkat": "Short time", "24 jam": "24-hour", "12 jam (AM/PM)": "12-hour (AM/PM)", "Contoh: {0}  {1}": "Example: {0}  {1}", "Tanggal & waktu HP": "Phone date & time", "Buka pengaturan tanggal Android": "Open Android date settings", "Pengaman charger": "Charger guard", "Aktifkan izin Aksesibilitas agar notifikasi HP muncul di layar desktop?": "Enable the Accessibility permission so phone notifications appear on the desktop?", "Layanan Aksesibilitas Desktop Launcher macet. Buka Setelan lalu matikan dan nyalakan lagi?": "The Desktop Launcher Accessibility service is stuck. Open Settings and turn it off and on again?", "Alarm charger": "Charger alarm", "Daya": "Power", "Layar mati": "Screen off", "Hapus dari taskbar": "Remove from taskbar", "Paksa berhenti": "Force stop", "Hapus dari daftar": "Remove from list", "Jendela & aplikasi (tekan lama untuk pindah desktop atau menutup)": "Windows & apps (long-press to move or close)", "Layar": "Screen", "Layar mati otomatis": "Auto screen off", "Aktif": "On", "Mati": "Off", "Waktu tunggu": "Wait time", "Layar mati jika tidak disentuh selama ini": "Screen turns off when untouched for this long", "Jangan mati saat mengisi daya": "Stay on while charging", "Layar tetap menyala selama dicas": "Screen stays on while charging", "Matikan layar sekarang": "Turn screen off now", "Coba mode layar mati": "Try screen-off mode", "15 detik": "15 seconds", "30 detik": "30 seconds", "1 menit": "1 minute", "2 menit": "2 minutes", "5 menit": "5 minutes", "10 menit": "10 minutes", "Ikon desktop": "Desktop icons", "Ukuran ikon di layar": "Icon size on screen", "Menyimpan wallpaper…": "Saving wallpaper…", "Wallpaper tersimpan di aplikasi": "Wallpaper saved inside the app", "Tutup aplikasi lain": "Close other apps", "Kursor": "Cursor", "Kursor seperti Windows": "Windows-style cursor", "Ukuran kursor": "Cursor size", "Besar panah kursor": "Size of the cursor arrow", "Kecil": "Small", "Sedang": "Medium", "Besar": "Large", "Sangat besar": "Extra large", "Tampilkan di aplikasi lain": "Show in other apps", "Butuh izin Aksesibilitas": "Needs Accessibility permission", "Kunci HP seperti tombol power": "Lock the phone like the power button", "Izin ubah setelan sistem": "Modify system settings permission", "Layar HP mati jika tidak disentuh selama ini (semua aplikasi)": "Phone screen turns off when untouched for this long (all apps)", "Selama dicas, layar baru mati setelah 30 menit": "While charging, the screen only turns off after 30 minutes", "Buka Terminal Kali": "Open Kali Terminal", "Aktifkan": "Enable", "Pulihkan": "Restore", "Terapkan": "Apply", "Normal": "Normal", "Nyalakan": "Turn on", "Matikan": "Turn off", "Hasil": "Result", "Bersihkan": "Clear", "Mulai": "Start", "Selesai": "Done", "Gagal": "Failed"}};
Object.assign(TR.en, {"Rotasi": "Rotation", "Rotasi: vertikal": "Rotation: portrait", "Rotasi: horizontal": "Rotation: landscape"});
Object.assign(TR.en, {"Pembaruan": "Updates", "Lihat semua versi di GitHub, pasang yang baru atau lama": "See every version on GitHub, install a newer or older one", "Memeriksa GitHub…": "Checking GitHub…", "Terbaru": "Latest", "Terpasang": "Installed", "Pra-rilis": "Pre-release", "Tidak ada file APK": "No APK file", "Versi lama": "Older version", "Versi terpasang": "Installed version", "Unduh dan pasang": "Download and install", "Rilis ini tidak punya file APK": "This release has no APK file", "Versi ini sudah terpasang": "This version is already installed", "Pembaruan terbaru juga muncul otomatis sebagai kartu di desktop.": "The latest update also shows up automatically as a card on the desktop.", "Belum ada Release di repo ini": "No releases in this repo yet", "Coba lagi": "Try again", "Muat ulang daftar versi": "Reload the version list", "Versi lama: Android biasanya menolak turun versi. Buat cadangan, copot aplikasi ini, lalu pasang.": "Older version: Android usually refuses downgrades. Make a backup, uninstall this app, then install.", "Update desktop versi baru": "New desktop version update", "Versi baru tersedia. Perbarui untuk melanjutkan.": "A new version is available. Update to continue.", "Update": "Update", "Nanti": "Later", "Memproses…": "Processing…", "Gagal memulai pembaruan": "Failed to start update"});
Object.assign(TR.en, {"Notifikasi disenyapkan": "Notifications silenced", "Notifikasi dinyalakan": "Notifications on", "Izinkan akses Jangan Ganggu agar suara notifikasi HP ikut mati? Setelah diizinkan, tahan lonceng dua kali.": "Allow Do Not Disturb access so the phone's notification sound is muted too? After allowing, hold the bell twice.", "Notifikasi disenyapkan (tahan untuk menyalakan)": "Notifications silenced (hold to turn on)", "Notifikasi (tahan untuk senyap)": "Notifications (hold to silence)"});
Object.assign(TR.en, {"Baru": "New", "Urutkan": "Sort", "Tampilan": "View", "Tanggal diubah": "Date modified", "Jenis": "Type", "Perangkat dan drive": "Devices and drives", "Sistem Linux di penyimpanan internal": "Linux system on internal storage", "Internal (C:)": "Internal (C:)", "Kartu SD (D:)": "SD card (D:)", "Bukan file Kali": "Not a Kali file"});
Object.assign(TR.en, {"Buka sebagai teks": "Open as text", "Riwayat aplikasi": "Recent apps", "Hapus semua riwayat": "Clear all history", "Hapus dari riwayat": "Remove from history", "Izinkan akses riwayat aplikasi": "Allow recent-apps access", "Simpan": "Save", "Notifikasi": "Notifications", "Hapus semua": "Clear all", "Tidak ada notifikasi baru": "No new notifications", "Hapus notifikasi": "Dismiss", "Rapikan ikon": "Reset icon layout", "Aktifkan Aksesibilitas agar notifikasi tercatat": "Enable Accessibility so notifications are recorded", "Aktifkan": "Enable", "baru saja": "just now", "Widget desktop": "Desktop widgets", "Seret ke desktop, atau ketuk untuk menambah": "Drag to the desktop, or tap to add", "Jam": "Clock", "Cuaca": "Weather", "Baterai": "Battery", "Penyimpanan": "Storage", "Kalender": "Calendar", "Catatan": "Notes", "Widget ditambahkan": "Widget added", "Hapus widget": "Remove widget", "Ubah kota": "Change city", "Segarkan cuaca": "Refresh weather", "Atur kota": "Set city", "Nama kota": "City name", "Kota tidak ditemukan": "City not found", "Tidak ada koneksi internet": "No internet connection", "Memuat…": "Loading…", "Terasa": "Feels like", "Lembap": "Humidity", "Angin": "Wind", "Mengisi daya": "Charging", "Cerah": "Clear", "Cerah berawan": "Mostly clear", "Berawan sebagian": "Partly cloudy", "Mendung": "Overcast", "Berkabut": "Foggy", "Gerimis": "Drizzle", "Hujan": "Rain", "Hujan deras": "Heavy rain", "Salju": "Snow", "Badai petir": "Thunderstorm", "Ketik catatan…": "Type a note…"});
Object.assign(TR.en, {"Suara nada": "Tones", "Suara orang": "Voice", "Suara": "Sound", "Notifikasi masuk": "Incoming notification", "Pesan maskot": "Mascot message", "Dialog konfirmasi": "Confirmation dialog",
  "Peringatan & galat": "Warnings & errors", "Selesai & tersimpan": "Done & saved", "Hapus permanen": "Delete permanently", "Charger dicolok": "Charger plugged in",
  "Charger dicabut": "Charger unplugged", "Wi-Fi menyala": "Wi-Fi turned on", "Wi-Fi mati": "Wi-Fi turned off", "Geser volume": "Volume change",
  "Buka kunci layar": "Unlock screen", "Matikan layar": "Screen off", "Bel terminal": "Terminal bell", "Atur ulang ke 50%": "Reset to 50%",
  "Geser untuk mengatur volume tiap suara, lepas untuk mencoba. Standarnya 50%.": "Drag to set each sound's volume, release to preview. Default is 50%."});
Object.assign(TR.en, {"Izin & akses": "Permissions & access", "Diizinkan": "Allowed", "Belum": "Not yet", "Izinkan": "Allow", "Mikrofon": "Microphone", "Semua file": "All files", "Notifikasi (Aksesibilitas)": "Notifications (Accessibility)", "Riwayat aplikasi": "App history", "Ubah setelan sistem": "Modify system settings", "Fitur cepat": "Quick features", "Akun": "Account", "Launcher default": "Default launcher", "Layar mati": "Screen off", "Daya": "Power"});
Object.assign(TR.en, {"Sapaan": "Greeting", "Stopwatch": "Stopwatch", "Timer": "Timer", "Daftar tugas": "To-do list", "Jam dunia": "World clock", "Kalkulator": "Calculator", "Jaringan": "Network", "Senter": "Flashlight", "Info perangkat": "Device info", "Progres waktu": "Time progress", "Pintasan": "Shortcuts", "Mulai": "Start", "Jeda": "Pause", "Lanjut": "Resume", "Putaran": "Lap", "Atur ulang": "Reset", "Timer selesai": "Timer finished", "Tambah tugas…": "Add a task…", "Belum ada tugas": "No tasks yet", "Selamat pagi": "Good morning", "Selamat siang": "Good afternoon", "Selamat sore": "Good evening", "Selamat malam": "Good night", "Hari ini": "Today", "Bulan ini": "This month", "Tahun ini": "This year", "Terhubung": "Connected", "Mati": "Off", "Aktif": "On", "Mode pesawat": "Airplane mode", "Data seluler": "Mobile data", "Jenis": "Type", "Kecepatan": "Speed", "Latensi": "Latency", "Memori": "Memory", "Prosesor": "Processor", "Layar": "Screen", "Bahasa": "Language", "Belum ada aplikasi disematkan": "No pinned apps", "Lihat semua": "See all", "Widget": "Widgets", "Perangkat": "Device", "Pusat widget": "Widget center", "Tambah widget ke desktop": "Add widgets to desktop"});
Object.assign(TR.en, {"Pilih semua": "Select all", "Batal pilih semua": "Deselect all", "{0} dipilih": "{0} selected", "Ke desktop": "To desktop", "Menu aplikasi": "App menu", "{0} aplikasi ditambahkan ke desktop": "{0} apps added to the desktop", "Semua sudah ada di desktop": "All are already on the desktop"});
Object.assign(TR.en, {"Setelan": "Settings"});
Object.assign(TR.en, {"Akses notifikasi (media)": "Notification access (media)"});
Object.assign(TR.en, {"Ikon sistem tidak bisa dihapus": "System icons can't be deleted", "{0} dipindahkan ke Tempat Sampah": "{0} moved to Recycle Bin", "Aplikasinya sudah tidak terpasang": "That app is no longer installed"});
Object.assign(TR.en, {"Mode": "Mode", "Mode realistis": "Realistic mode", "Mode hemat": "Saver mode", "Mode game": "Game mode", "Bawaan: tampilan dan suara penuh": "Default: full visuals and sound",
  "Suara dimatikan. Wallpaper video jadi gambar diam, videonya berhenti": "Sound off. Video wallpaper becomes a still image and the video stops",
  "Saat game dibuka: aplikasi lain ditutup, cache dibersihkan, Mode Game HP dinyalakan (kalau didukung)": "When a game opens: other apps are closed, cache is cleared, the phone's Game Mode is turned on (if supported)",
  "Mode hemat aktif": "Saver mode on", "Mode game aktif: berlaku saat game dibuka": "Game mode on: applies when a game opens", "Mode realistis aktif": "Realistic mode on",
  "Deteksi game otomatis": "Auto-detect games", "Aktif": "On", "Mati": "Off", "Aksesibilitas": "Accessibility", "aktif": "on", "belum aktif (untuk menutup aplikasi lain)": "not on (needed to close other apps)",
  "Jangan Ganggu": "Do Not Disturb", "diizinkan": "allowed", "belum diizinkan": "not allowed yet", "Izinkan Jangan Ganggu (opsional)": "Allow Do Not Disturb (optional)",
  "Mode Game HP butuh root. Tahan lama aplikasi > Tandai sebagai game kalau game tidak terdeteksi.": "The phone's Game Mode needs root. Long-press an app > Mark as game if a game isn't detected.",
  "Mode hemat sedang aktif, jadi semua suara dimatikan.": "Saver mode is on, so all sounds are off.", "Tandai sebagai game": "Mark as game", "Bukan game": "Not a game",
  "{0} ditandai sebagai game": "{0} marked as a game", "{0} bukan game": "{0} is not a game", "Mode game: menyiapkan {0}…": "Game mode: preparing {0}…", "Mode game aktif": "Game mode on",
  "aplikasi lain ditutup": "other apps closed", "aplikasi lain tidak ditutup (aktifkan Aksesibilitas)": "other apps not closed (turn on Accessibility)", "cache dibersihkan": "cache cleared",
  "Mode Game HP aktif": "Phone Game Mode on", "Jangan Ganggu aktif": "Do Not Disturb on", "Mode game selesai": "Game mode ended"});
Object.assign(TR, window.TR_LANGS || {});  // kamus Jepang, Mandarin, Jawa Timur (dimuat sebelum app.js)
/* fix: terjemahan yang belum ada (tidak menimpa yang sudah ada) */
for (const [k, v] of Object.entries({"Keamanan": "Security", "Pesan": "Messages", "Terminal Kali": "Kali Terminal", "Kamera": "Camera", "Pusat Keamanan": "Security Center", "Pemutar media": "Media player", "Visual audio": "Audio visualizer", "Tampilan desktop": "Desktop layout"})) (TR.en = TR.en || {})[k] ??= v;
for (const [k, v] of Object.entries({"Keamanan": "セキュリティ", "Pesan": "メッセージ", "Tangkap layar": "スクリーンショット", "Rekam layar": "画面録画", "Terminal Kali": "Kali ターミナル", "Kamera": "カメラ", "Pusat Keamanan": "セキュリティセンター", "Pemutar media": "メディアプレーヤー", "Visual audio": "オーディオ可視化", "Tampilan desktop": "デスクトップ表示", "Alat HP": "端末ツール", "Animasi": "アニメーション", "Aturan otomatis": "自動化ルール", "Pemakaian HP": "端末の使用状況"})) (TR.ja = TR.ja || {})[k] ??= v;
for (const [k, v] of Object.entries({"Keamanan": "安全", "Pesan": "信息", "Tangkap layar": "截图", "Rekam layar": "屏幕录制", "Terminal Kali": "Kali 终端", "Kamera": "相机", "Pusat Keamanan": "安全中心", "Pemutar media": "媒体播放器", "Visual audio": "音频可视化", "Tampilan desktop": "桌面布局", "Alat HP": "手机工具", "Animasi": "动画", "Aturan otomatis": "自动规则", "Pemakaian HP": "手机使用情况"})) (TR.zh = TR.zh || {})[k] ??= v;
for (const [k, v] of Object.entries({"Keamanan": "Kaamanan", "Pesan": "Pesen", "Tangkap layar": "Jepret layar", "Rekam layar": "Rekam layar", "Terminal Kali": "Terminal Kali", "Kamera": "Kamera", "Pusat Keamanan": "Pusat Kaamanan", "Pemutar media": "Pemuter media", "Visual audio": "Visual swara", "Tampilan desktop": "Tampilan desktop", "Alat HP": "Piranti HP", "Animasi": "Animasi", "Aturan otomatis": "Aturan otomatis", "Pemakaian HP": "Panggunaan HP"})) (TR.jv = TR.jv || {})[k] ??= v;
(TR.en = TR.en || {})['Data Tambahan'] ??= "Extra Data";
(TR.ja = TR.ja || {})['Data Tambahan'] ??= "追加データ";
(TR.zh = TR.zh || {})['Data Tambahan'] ??= "附加数据";
(TR.jv = TR.jv || {})['Data Tambahan'] ??= "Data Tambahan";
const raw = s => document.createTextNode(s);          // teks data pengguna (nama file/app): jangan diterjemahkan
function t(s) { return typeof s !== 'string' ? s : LANG === 'id' ? ((TR.id || {})[s] ?? s) : ((TR[LANG] || {})[s] ?? s); }
function tf(s, ...a) { return t(s).replace(/\{(\d)\}/g, (m, i) => a[i]); }
const DATEFMTS = ['dd/mm/yyyy', 'mm/dd/yyyy', 'yyyy-mm-dd', 'd-m-yy'];
const p2 = n => String(n).padStart(2, '0');
function fmtDate(d, i = dateIdx()) {
  const y = d.getFullYear(), m = d.getMonth() + 1, day = d.getDate();
  return [p2(day) + '/' + p2(m) + '/' + y, p2(m) + '/' + p2(day) + '/' + y, y + '-' + p2(m) + '-' + p2(day), day + '-' + m + '-' + String(y).slice(-2)][i];
}
function fmtTime(d) {
  let h = d.getHours(); const m = p2(d.getMinutes());
  if (!store.get('time12', false)) return p2(h) + ':' + m;
  const ap = h < 12 ? 'AM' : 'PM'; h = h % 12 || 12; return h + ':' + m + ' ' + ap;
}
function dateIdx() { const v = store.get('datefmt', -1); return v >= 0 ? v : ({en: 1, ja: 2, zh: 2, jv: 0}[LANG] ?? 0); }

/* ---------- alat bantu ---------- */
const $ = s => document.querySelector(s);
function el(tag, cls, ...kids) {           // teks selalu jadi textNode, tidak pernah HTML
  const e = document.createElement(tag); if (cls) e.className = cls;
  e.append(...kids.filter(k => k !== null && k !== undefined && k !== false).map(t)); return e;
}
function btn(cls, onclick, ...kids) { const b = el('button', cls, ...kids); b.onclick = onclick; return b; }
const P = {
  search:'M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14M16 16l5 5', tasks:'M4 7h11v11H4zM9 4h11v11', widgets:'M4 4h7v7H4zM13 4h7v4h-7zM13 11h7v9h-7zM4 14h7v6H4z',
  sort:'M7 4v16M3 8l4-4 4 4M17 20V4M13 16l4 4 4-4',
  shield:'M12 3l8 3v5c0 5-3.400 8.500-8 10-4.600-1.500-8-5-8-10V6zM8.500 12l2.500 2.500 4.500-5',
  folder:'M3 6a1 1 0 0 1 1-1h5l2 2h9a1 1 0 0 1 1 1v11H3z', file:'M6 3h8l4 4v14H6zM14 3v4h4', drive:'M4 6h16v12H4zM4 14h16M16 16h1',
  down:'M12 4v11M7 11l5 5 5-5M5 20h14', image:'M4 5h16v14H4zM8 9h1M5 18l5-6 4 4 2-2 3 4', video:'M4 6h11v12H4zM15 10l5-3v10l-5-3', music:'M9 18V5l11-2v13M9 18a2.5 2.5 0 1 1-2.500-2.500M20 16a2.5 2.5 0 1 1-2.500-2.500', cam:'M4 8h3l2-3h6l2 3h3v12H4zM12 17a4 4 0 1 0 0-8 4 4 0 0 0 0 8',
  chat:'M4 5h16v11H9l-5 4z', trash:'M5 7h14M9 7V4h6v3M7 7l1 13h8l1-13', home:'M4 11l8-7 8 7v9H4z', gear:'M12 9a3 3 0 1 0 0 6 3 3 0 0 0 0-6M12 3v3M12 18v3M3 12h3M18 12h3M6 6l2 2M16 16l2 2M18 6l-2 2M8 16l-2 2',
  wifi:'M3 9a14 14 0 0 1 18 0M6 13a9 9 0 0 1 12 0M9 16a5 5 0 0 1 6 0M12 19h0', phone:'M8 2.500h8a1.500 1.500 0 0 1 1.500 1.500v16a1.500 1.500 0 0 1-1.500 1.500H8A1.500 1.500 0 0 1 6.500 20V4A1.500 1.500 0 0 1 8 2.500zM6.500 6.500h11M6.500 17.500h11M12 20h0', bt:'M7 7l10 10-5 4V3l5 4L7 17', plane:'M12 3v7l9 5v2l-9-3v5l2 2H10l2-2v-5l-9 3v-2l9-5V3z', flash:'M9 2h6v3H9zM7.5 5h9l-2.5 6v11h-4V11z',
  sound:'M4 10v4h4l5 4V6l-5 4zM17 9a4 4 0 0 1 0 6', sun:'M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8M12 2v2M12 20v2M2 12h2M20 12h2M5 5l1 1M18 18l1 1M19 5l-1 1M6 18l-1 1', moon:'M20 14A8 8 0 0 1 10 4a8 8 0 1 0 10 10',
  mode:'M13 3L5 14h6l-1 7 8-11h-6z', term:'M3 5h18v14H3zM7 9l3 3-3 3M12 15h5', power:'M12 3v9M6.4 6.4a8 8 0 1 0 11.2 0', clock:'M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16M12 8v4l3 2', cloud:'M7 18a4 4 0 0 1-.5-8A5.500 5.500 0 0 1 17 8.500 4.500 4.500 0 0 1 17 18z', calendar:'M4 6h16v14H4zM4 10h16M8 3v4M16 3v4', note:'M5 3h14v18H5zM8 8h8M8 12h8M8 16h5', bell:'M6 17V11a6 6 0 0 1 12 0v6l2 2H4zM10 21h4', bellx:'M6 17V11a6 6 0 0 1 11-3.300M18 11v6l2 2H4l2-2M10 21h4', rotate:'M8 2h8a1 1 0 0 1 1 1v10a1 1 0 0 1-1 1H8a1 1 0 0 1-1-1V3a1 1 0 0 1 1-1zM10 11h4M4 17a8 8 0 0 0 7 4.500M20 17a8 8 0 0 1-7 4.500M10 22l1-.500-.500-1.500',
  battery:'M3 8h16v8H3zM21 11v2M6 11v2M9 11v2', back:'M19 12H5M11 6l-6 6 6 6', fwd:'M5 12h14M13 6l6 6-6 6', up:'M12 19V5M6 11l6-6 6 6', refresh:'M20 11a8 8 0 1 0-2 6M20 5v6h-6',
  user:'M12 4a4 4 0 1 0 0 8 4 4 0 0 0 0-8M4 20a8 8 0 0 1 16 0', plus:'M12 5v14M5 12h14', all:'M4 4h16v16H4zM8 12l3 3 5-6', play:'M7 5l12 7-12 7z', pause:'M7 5h3v14H7zM14 5h3v14h-3z', prev:'M7 5v14M18 5l-9 7 9 7z', next:'M17 5v14M6 5l9 7-9 7z', rew:'M11 6L5 12l6 6M19 6l-6 6 6 6', ffw:'M13 6l6 6-6 6M5 6l6 6-6 6', repeat:'M17 2l4 4-4 4M3 11V9a3 3 0 0 1 3-3h15M7 22l-4-4 4-4M21 13v2a3 3 0 0 1-3 3H3', shuffle:'M16 3h5v5M4 20L21 3M21 16v5h-5M15 15l6 6M4 4l5 5', vol:'M4 10v4h4l5 4V6l-5 4zM16 9a4 4 0 0 1 0 6', mute:'M4 10v4h4l5 4V6l-5 4zM17 9l4 6M21 9l-4 6', plist:'M4 6h16M4 12h10M4 18h8M17 14l5 3-5 3z', zoomin:'M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14M16 16l5 5M8 11h6M11 8v6', zoomout:'M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14M16 16l5 5M8 11h6', invert:'M4 4h16v16H4zM12 4v16M12 4h8v16h-8z', more:'M5 12h0M12 12h0M19 12h0', info:'M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16M12 11v5M12 8h0', cut:'M6 4l12 13M18 4L6 17M6 17a2 2 0 1 0 0 4 2 2 0 0 0 0-4M18 17a2 2 0 1 0 0 4 2 2 0 0 0 0-4', copy:'M8 8h11v12H8zM5 16V4h11', paste:'M7 5H5v16h14V5h-2M9 3h6v4H9z',
  pen:'M4 20l4-1L19 8l-3-3L5 16z', list:'M8 6h12M8 12h12M8 18h12M4 6h0M4 12h0M4 18h0', min:'M5 12h14', max:'M5 5h14v14H5z', x:'M6 6l12 12M18 6L6 18', logo:'M4 5h16v10H4zM9 20h6M12 15v5', android:'M6 18c0 .55.45 1 1 1h1v3.5c0 .83.67 1.5 1.5 1.5s1.5-.67 1.5-1.5V19h2v3.5c0 .83.67 1.5 1.5 1.5s1.5-.67 1.5-1.5V19h1c.55 0 1-.45 1-1V8H6v10zM3.5 8C2.67 8 2 8.67 2 9.5v7c0 .83.67 1.5 1.5 1.5S5 17.33 5 16.5v-7C5 8.67 4.33 8 3.5 8zm17 0c-.83 0-1.5.67-1.5 1.5v7c0 .83.67 1.5 1.5 1.5s1.5-.67 1.5-1.5v-7c0-.83-.67-1.5-1.5-1.5zm-4.97-5.84l1.3-1.3c.2-.2.2-.51 0-.71-.2-.2-.51-.2-.71 0l-1.48 1.48A5.84 5.84 0 0 0 12 1c-.96 0-1.86.23-2.66.63L7.85.15c-.2-.2-.51-.2-.71 0-.2.2-.2.51 0 .71l1.31 1.31A5.983 5.983 0 0 0 6 7h12c0-1.99-.97-3.75-2.47-4.84zM10 5H9V4h1v1zm5 0h-1V4h1v1z', timer:'M12 8v5l3 2M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16M9 2h6', todo:'M9 6h11M9 12h11M9 18h11M4 6l1 1 2-2M4 12l1 1 2-2M4 18l1 1 2-2', globe:'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18', calc:'M6 3h12v18H6zM9 7h6M9 11h0M12 11h0M15 11h0M9 15h0M12 15h0M15 15h0', grid:'M4 4h6v6H4zM14 4h6v6h-6zM4 14h6v6H4zM14 14h6v6h-6z', chip:'M7 7h10v10H7zM10 3v4M14 3v4M10 17v4M14 17v4M3 10h4M3 14h4M17 10h4M17 14h4', winlogo:'M3 3h8.5v8.5H3zM12.5 3H21v8.5h-8.5zM3 12.5h8.5V21H3zM12.5 12.5H21V21h-8.5z', save:'M5 4h11l3 3v13H5zM8 4v5h7M8 20v-6h8v6'
};
Object.assign(P, {mic: 'M12 3a3 3 0 0 1 3 3v6a3 3 0 0 1-6 0V6a3 3 0 0 1 3-3M5 11a7 7 0 0 0 14 0M12 18v3M8 21h8'});
P.broom = 'M19.4 2.9l1.7 1.7-6 6 1.2 1.2-1.4 1.4-6.1-6.1 1.4-1.4 1.2 1.2zM7.9 8.4l7.7 7.7-4 5.9-1.7-2.6-1 1.9-2.3-2.3-2.6 1 1-2.6L2 15.6z';
P.adb = 'M5 17a7 7 0 0 1 14 0zM7.2 7.5l1.6 3M16.8 7.5l-1.6 3M8.5 14.5h1v1h-1zM14.5 14.5h1v1h-1z';
function svg(name, cls) {
  const ns = 'http://www.w3.org/2000/svg', s = document.createElementNS(ns, 'svg'), p = document.createElementNS(ns, 'path');
  s.setAttribute('viewBox', '0 0 24 24'); p.setAttribute('d', P[name]); s.append(p); if (cls) s.setAttribute('class', cls); return s;
}
/* ikon HD (vektor, tajam di ukuran berapa pun): Terminal Kali, Setelan, Komputer Ini, Tempat Sampah kosong (trash0) / berisi (trash1) */
const HD = {
  term: "<svg version=\"1\" viewBox=\"0 0 512 512\" xmlns=\"http://www.w3.org/2000/svg\"><defs><linearGradient id=\"c\" x1=\"173.55\" x2=\"603.89\" y1=\"325.07\" y2=\"-262.76\" gradientTransform=\"matrix(.74655 0 0 .7729 133.47 67.168)\" gradientUnits=\"userSpaceOnUse\"><stop stop-color=\"#5b739d\" offset=\"0\"/><stop stop-color=\"#2656a8\" offset=\"1\"/></linearGradient><linearGradient id=\"b\" x1=\"112.44\" x2=\"420.68\" y1=\"451.9\" y2=\"120.4\" gradientTransform=\"matrix(.74655 0 0 .7729 133.47 67.168)\" gradientUnits=\"userSpaceOnUse\"><stop stop-color=\"#4a88f1\" offset=\"0\"/><stop stop-color=\"#367bf0\" offset=\"1\"/></linearGradient></defs><rect transform=\"matrix(1 0 -.25882 .96593 0 0)\" x=\"133.47\" y=\"67.168\" width=\"382.24\" height=\"395.72\" rx=\"74.655\" ry=\"77.29\" fill=\"url(#b)\" stroke-width=\".8789\"/><rect transform=\"matrix(1 0 -.25882 .96593 0 0)\" x=\"133.47\" y=\"67.168\" width=\"382.24\" height=\"395.72\" rx=\"74.655\" ry=\"77.29\" fill=\"url(#c)\" stroke-width=\".8789\"/><path d=\"m190.75 64.879c-41.359 0-83.578 33.297-94.66 74.656l-62.412 232.93c-2.2918 8.5531-3.0462 16.752-2.4688 24.393 0.34495-4.6564 1.1483-9.4646 2.4688-14.393l62.412-232.93c11.082-41.359 53.301-74.656 94.66-74.656h232.93c32.806 0 54.904 20.958 57.119 50.264 2.5501-34.423-20.688-60.264-57.119-60.264h-232.93z\" fill=\"#ffffff\" opacity=\".2\" stroke-width=\".86379\"/><path d=\"m480.79 115.14c-0.34495 4.6564-1.1483 9.4646-2.4688 14.393l-62.412 232.93c-11.082 41.359-53.301 74.656-94.66 74.656h-232.93c-32.806 0-54.904-20.958-57.119-50.264-2.5501 34.423 20.688 60.264 57.119 60.264h232.93c41.359 0 83.578-33.297 94.66-74.656l62.412-232.93c2.2918-8.5531 3.0462-16.752 2.4688-24.393z\" opacity=\".3\" stroke-width=\".86379\"/><path d=\"m50.706 31.004c7.3416 5.7112 27.261 21.824 43.147 36.182 3.3674 3.0438 7.3397 7.5851 10.9 10.909-0.90632 1.6296-2.066 3.5639-2.1457 4.0667-0.12102 0.76315-0.11288 0.86435-0.12188 0.94929-0.41827 3.9511 0.01 5.9563 0.40855 10.195 0.35215 3.7509 0.8934 8.3548 1.5484 13.241-18.652-14.041-34.747-28.583-48.563-44.571l-0.0515-0.0618c-0.8789-1.053-2.5959-3.0748-2.9319-3.483-5.5351-6.7245-10.417-12.399-14.526-16.917l-7.3694-8.9436v145.62l102.73 52.761c3.6595 1.8912 5.204 2.9913 7.5684 5.8175-4e-3 0.094-4e-3 0.23819 0.0103 0.50468 0.0613 1.1494-0.17827 3.8636-0.46863 7.6526v0.0378c-0.51298 7.1205-0.13983 13.993 0.11158 20.043l0.0103 0.26607 0.0206 0.26436c1.742 18.668 7.6826 35.327 18.981 46.459 9.5589 9.4182 26.566 19.647 60.77 38.367 16.296 8.9199 37.031 21.127 44.846 26.315 19.257 12.784 39.482 29.118 57.991 46.612 0.0212 0.0227-0.0169-0.0162 0.0103 7e-3l0.0618 0.0618c2e-3 2e-3 7e-3 -2e-3 9e-3 0l0.0515 0.0601c12.663 12.035 25.433 25.514 35.703 37.93 4.5442 5.5142 8.3795 9.8937 11.521 13.106 1.5724 1.6078 2.9247 2.9053 4.4546 4.1061 0.76501 0.60046 1.544 1.1889 2.8393 1.8488 0.31348 0.15971 0.66947 0.37192 1.0883 0.58193h8.2448c0.0975-0.0316 0.25564-0.0739 0.34846-0.10471 0.066 0.0348 0.14164 0.0697 0.21115 0.10471h8.2259c2.0314-0.63535 1.7623-0.85857 2.4393-1.2463 0.80047-0.4583 1.6825-0.99816 2.7379-1.6548 2.1107-1.3132 4.8628-3.0872 8.1504-5.2408 6.5748-4.3064 15.261-10.117 24.62-16.467 23.004-15.61 34.832-23.643 41.29-28.49 2.2886-1.718 3.8799-2.8099 5.4158-4.4168v-18.395c-1.0844-0.97558-1.8133-1.2097-2.4839-1.5622-0.93594-0.49167-1.7357-0.82274-2.5732-1.1433-1.6746-0.64093-3.4554-1.1861-5.4038-1.7063l-0.0189-9e-3h-9e-3c-1.6812-0.44473-3.4083-0.85663-5.0056-1.1741h-7e-3c-17.895-3.5406-44.353-14.801-64.583-27.908-7.4923-4.8548-17.629-12.638-27.182-20.654-4e-3 -4e-3 -0.013-5e-3 -0.0172-9e-3 -9.8252-8.5306-18.807-15.905-26.233-24.956 1.2295-1.6267 2.6246-3.0288 3.5448-5.0965 1.6491-3.7051 2.2376-8.3018 1.6033-12.443-1.2685-8.2836-5.4668-15.19-12.186-26.466-17.263-28.971-34.448-58.736-41.301-71.498v-7e-3c-5.8411-10.877-9.7109-17.793-13.453-23.037-2.9911-4.1918-6.1808-7.1539-8.9173-9.1836-2.8711-2.1289-5.8254-4.3816-11.575-5.0657-2.2824-0.27213-4.4092 0.19926-6.6998 0.15277 0.96037-2.4986 1.5067-5.1093 1.1227-6.7737-1.0262-4.4509-1.8929-4.3395-2.7483-5.5154-0.85534-1.176-1.8142-2.3716-2.9817-3.749-2.335-2.755-5.4467-6.1767-9.2249-10.215-7.5561-8.0781-17.763-18.55-29.062-29.848-22.597-22.595-49.443-48.418-67.747-64.629-8.3472-7.3934-16.9-14.76-24.932-21.587h-72.215z\" color=\"#000000\" color-rendering=\"auto\" dominant-baseline=\"auto\" image-rendering=\"auto\" shape-rendering=\"auto\" solid-color=\"#000000\" stroke-width=\"5.2302\" style=\"font-feature-settings:normal;font-variant-alternates:normal;font-variant-caps:normal;font-variant-ligatures:normal;font-variant-numeric:normal;font-variant-position:normal;isolation:auto;mix-blend-mode:normal;paint-order:normal;shape-padding:0;text-decoration-color:#000000;text-decoration-line:none;text-decoration-style:solid;text-indent:0;text-orientation:mixed;text-transform:none;white-space:normal\"/><g transform=\"matrix(3.7795 0 0 3.7795 -3.4962 -612.19)\"><path transform=\"matrix(.23254 0 0 .23254 8.202 169.74)\" d=\"m69.184 14.77c6.7451 5.7054 13.729 11.741 20.234 17.621 29.037 26.247 64.943 62.164 93.586 93.617 27.831 30.562 31.815 33.067 52.729 33.092 10.659 0.0172 13.276-0.44248 12.861-2.2383-1.3996-6.0702-82.582-87.246-123.49-123.48-7.0879-6.2778-14.351-12.576-21.396-18.613zm-54.24 22.906v119.04l117.33 60.256c4.9936 2.579 8.6218 5.167 12.324 9.6035 3.7026 4.4366 2.7715 9.5964 2.1504 17.701-0.51211 7.1089-0.14267 14.507 0.14648 21.463 1.8 19.289 8.1788 35.748 18.121 45.545 8.5933 8.4671 27.82 20.52 66.527 41.705 18.804 10.292 42.153 23.999 51.885 30.461 22.624 15.02 46.113 34.011 67.65 54.375 0.0305 0.0301 0.0617 0.0627 0.0859 0.0859 14.723 13.992 29.518 29.602 41.588 44.191 10.088 12.243 16.963 19.274 18.477 18.893 1.6136-0.43257 19.77-12.389 40.988-26.787 52.336-35.514 54.282-36.971 52.352-39.297-0.62483-0.75328-3.6936-1.8925-7.5352-2.918-1.702-0.44986-3.4986-0.87366-4.9785-1.168-22.696-4.4904-53.322-17.682-77.611-33.422-9.2507-5.9942-20.992-15.037-32.125-24.381-11.3-9.8174-22.672-18.812-32.33-30.873l-5.0644-6.3926 3.2148-3.5332c9.5611-10.505 8.8039-15.438-6.2285-40.666-19.697-33.056-39.186-66.805-47.246-81.812-6.591-12.273-10.931-19.915-14.516-24.939-2.7432-3.8442-5.1349-6.0242-7.5703-7.8301-2.1533-1.5968-5.1574-3.2358-7.5254-3.5176-17.985-2.1396-44.548 4.9974-58.572-1.9434-4.5698-2.2616-8.7233-6.092-11.893-9.1367-9.0857-8.7757-17.802-19.445-24.807-27.637-15.374-17.979-32.42-38.118-37.879-44.748-14.672-17.826-25.508-29.394-28.162-30.105-0.63429-0.17072-0.58236-0.21145-0.66992 0.61523-0.27513 2.5984 0.72147 13.441 2.4531 25.914 2.2928 16.516 3.5099 24.99 3.1035 28.391-0.12049 1.0079-0.13402 1.2418-0.74804 1.5488-1.711 0.85528-5.2282-1.9066-12.104-6.584-30.647-20.851-55.447-42.544-76.553-66.996-0.89205-1.0699-2.8196-3.3416-3.4355-4.0898-0.29032-0.35272-0.55672-0.66823-0.84375-1.0156zm263.4 210.59c0.63584-0.0215 1.278 0.21082 2.1211 0.56641 6.7837 8.364 13.552 18.004 18.396 25.168 9.5467 14.145 17.282 26.912 17.439 28.357 0.21876 2.0028-0.53139 2.2158-0.8457 2.5703-2.4099 2.7181-9.4954 2.4994-19.168-0.99219-16.452-5.9389-25.238-13.014-27.535-22.166-2.4362-9.7064 2.2744-28.161 7.5078-32.535 0.82038-0.66684 1.4482-0.946 2.084-0.96875z\" fill=\"#ffffff\" stroke-width=\"1.5745\" style=\"paint-order:fill markers stroke\"/></g></svg>",
  pc: "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 128 128\"><defs><linearGradient id=\"bz\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#4a5365\"/><stop offset=\"1\" stop-color=\"#1b202b\"/></linearGradient><linearGradient id=\"sc\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"1\"><stop offset=\"0\" stop-color=\"#5fd0ff\"/><stop offset=\".55\" stop-color=\"#2a74f4\"/><stop offset=\"1\" stop-color=\"#5a3fe0\"/></linearGradient><linearGradient id=\"nk\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"0\"><stop offset=\"0\" stop-color=\"#8d98a8\"/><stop offset=\".5\" stop-color=\"#d6dde6\"/><stop offset=\"1\" stop-color=\"#8d98a8\"/></linearGradient><linearGradient id=\"bs\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#e3e9f0\"/><stop offset=\"1\" stop-color=\"#8a95a5\"/></linearGradient><clipPath id=\"cl\"><rect x=\"14\" y=\"22\" width=\"100\" height=\"62\" rx=\"4\"/></clipPath><filter id=\"sh\" x=\"-20%\" y=\"-20%\" width=\"140%\" height=\"150%\"><feDropShadow dx=\"0\" dy=\"3\" stdDeviation=\"2.5\" flood-color=\"#000\" flood-opacity=\".4\"/></filter></defs><g filter=\"url(#sh)\"><path d=\"M52 92h24l4 12H48z\" fill=\"url(#nk)\"/><rect x=\"34\" y=\"102\" width=\"60\" height=\"9\" rx=\"4.5\" fill=\"url(#bs)\"/><rect x=\"8\" y=\"14\" width=\"112\" height=\"78\" rx=\"9\" fill=\"url(#bz)\"/><rect x=\"8.5\" y=\"14.5\" width=\"111\" height=\"77\" rx=\"8.5\" fill=\"none\" stroke=\"#fff\" stroke-opacity=\".28\"/></g><rect x=\"14\" y=\"22\" width=\"100\" height=\"62\" rx=\"4\" fill=\"url(#sc)\"/><g clip-path=\"url(#cl)\"><path d=\"M14 66C40 48 60 82 88 58S114 50 114 50V84H14z\" fill=\"#fff\" fill-opacity=\".16\"/><path d=\"M14 74C44 60 66 90 114 66V84H14z\" fill=\"#0b2a7a\" fill-opacity=\".28\"/><circle cx=\"92\" cy=\"38\" r=\"9\" fill=\"#fff\" fill-opacity=\".35\"/><path d=\"M14 22h58L40 84H14z\" fill=\"#fff\" fill-opacity=\".13\"/></g><circle cx=\"64\" cy=\"88\" r=\"1.8\" fill=\"#6fe39a\"/></svg>",
  set: "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 128 128\"><defs><linearGradient id=\"wn\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#f4f7fb\"/><stop offset=\"1\" stop-color=\"#cfd9e6\"/></linearGradient><linearGradient id=\"wp\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffb347\"/><stop offset=\".5\" stop-color=\"#ff5f8f\"/><stop offset=\"1\" stop-color=\"#6a4dff\"/></linearGradient><linearGradient id=\"hd\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"0\"><stop offset=\"0\" stop-color=\"#a8581f\"/><stop offset=\".5\" stop-color=\"#f0a057\"/><stop offset=\"1\" stop-color=\"#9a4d17\"/></linearGradient><linearGradient id=\"fe\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"0\"><stop offset=\"0\" stop-color=\"#8e99a8\"/><stop offset=\".5\" stop-color=\"#f3f6fa\"/><stop offset=\"1\" stop-color=\"#8e99a8\"/></linearGradient><linearGradient id=\"bt\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ff7ad9\"/><stop offset=\"1\" stop-color=\"#b21fd6\"/></linearGradient><clipPath id=\"cw\"><rect x=\"12\" y=\"30\" width=\"96\" height=\"58\" rx=\"3\"/></clipPath><filter id=\"sh\" x=\"-20%\" y=\"-20%\" width=\"150%\" height=\"160%\"><feDropShadow dx=\"0\" dy=\"3\" stdDeviation=\"2.5\" flood-color=\"#000\" flood-opacity=\".4\"/></filter></defs><g filter=\"url(#sh)\"><rect x=\"8\" y=\"14\" width=\"104\" height=\"80\" rx=\"9\" fill=\"url(#wn)\"/><path d=\"M8 23a9 9 0 0 1 9-9h86a9 9 0 0 1 9 9v5H8z\" fill=\"#2f6df0\"/><circle cx=\"18\" cy=\"21\" r=\"2.4\" fill=\"#fff\" fill-opacity=\".9\"/><circle cx=\"26\" cy=\"21\" r=\"2.4\" fill=\"#fff\" fill-opacity=\".6\"/><circle cx=\"34\" cy=\"21\" r=\"2.4\" fill=\"#fff\" fill-opacity=\".4\"/></g><rect x=\"12\" y=\"30\" width=\"96\" height=\"58\" rx=\"3\" fill=\"url(#wp)\"/><g clip-path=\"url(#cw)\"><circle cx=\"86\" cy=\"48\" r=\"9\" fill=\"#fff\" fill-opacity=\".75\"/><path d=\"M12 78C34 58 52 80 74 64S100 60 108 66V88H12z\" fill=\"#3a1c9c\" fill-opacity=\".55\"/><path d=\"M12 84C40 70 70 90 108 74V88H12z\" fill=\"#1e0f66\" fill-opacity=\".6\"/></g><g transform=\"translate(86 76) rotate(38)\" filter=\"url(#sh)\"><rect x=\"-4.5\" y=\"-46\" width=\"9\" height=\"34\" rx=\"4.5\" fill=\"url(#hd)\"/><path d=\"M-4.5 -46a4.5 4.5 0 0 1 9 0v6h-9z\" fill=\"#7b3a10\" fill-opacity=\".35\"/><rect x=\"-6\" y=\"-14\" width=\"12\" height=\"16\" rx=\"2\" fill=\"url(#fe)\"/><path d=\"M-6 -9h12M-6 -5h12\" stroke=\"#6b7686\" stroke-width=\".8\" stroke-opacity=\".6\"/><path d=\"M-6 2h12c1 7 0 14-6 22C-6 16-7 9-6 2z\" fill=\"url(#bt)\"/><path d=\"M-2 5c0 6 .5 11 2 15\" stroke=\"#fff\" stroke-opacity=\".5\" stroke-width=\"1.6\" stroke-linecap=\"round\" fill=\"none\"/></g></svg>",
  trash0: "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 128 128\"><defs><linearGradient id=\"gb\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"0\"><stop offset=\"0\" stop-color=\"#9fb6ca\"/><stop offset=\".3\" stop-color=\"#e9f2f9\"/><stop offset=\".7\" stop-color=\"#cfdde9\"/><stop offset=\"1\" stop-color=\"#8ea6bb\"/></linearGradient><linearGradient id=\"gl\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffffff\"/><stop offset=\"1\" stop-color=\"#b3c6d8\"/></linearGradient><linearGradient id=\"gr\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#4fb06a\"/><stop offset=\"1\" stop-color=\"#2a8a4b\"/></linearGradient><filter id=\"sh\" x=\"-20%\" y=\"-20%\" width=\"140%\" height=\"150%\"><feDropShadow dx=\"0\" dy=\"3\" stdDeviation=\"2.5\" flood-color=\"#000\" flood-opacity=\".4\"/></filter></defs><g filter=\"url(#sh)\"><path d=\"M26 44h76l-7.5 64c-.6 5.5-4 8-9.500 8H43c-5.500 0-8.900-2.500-9.500-8z\" fill=\"url(#gb)\"/><path d=\"M26 44h76l-1 8H27z\" fill=\"#000\" fill-opacity=\".1\"/><path d=\"M44 56l2.500 50M64 56v50M84 56l-2.500 50\" stroke=\"#6f8aa3\" stroke-opacity=\".45\" stroke-width=\"4\" stroke-linecap=\"round\"/><path d=\"M44 56l2.500 50M64 56v50M84 56l-2.500 50\" stroke=\"#fff\" stroke-opacity=\".6\" stroke-width=\"1.3\" stroke-linecap=\"round\" transform=\"translate(-1.600 0)\"/><path d=\"M34 50l7 58\" stroke=\"#fff\" stroke-opacity=\".55\" stroke-width=\"2\" stroke-linecap=\"round\"/><rect x=\"18\" y=\"31\" width=\"92\" height=\"15\" rx=\"7.500\" fill=\"url(#gl)\"/><rect x=\"18.500\" y=\"31.500\" width=\"91\" height=\"14\" rx=\"7\" fill=\"none\" stroke=\"#7d95ab\" stroke-opacity=\".6\"/><path d=\"M48 31v-4a5 5 0 0 1 5-5h22a5 5 0 0 1 5 5v4\" fill=\"none\" stroke=\"#7d95ab\" stroke-width=\"5\" stroke-linecap=\"round\"/><path d=\"M48 31v-4a5 5 0 0 1 5-5h22a5 5 0 0 1 5 5v4\" fill=\"none\" stroke=\"#e6eff7\" stroke-width=\"2.200\" stroke-linecap=\"round\"/></g></svg>",
  trash1: "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 128 128\"><defs><linearGradient id=\"gb\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"0\"><stop offset=\"0\" stop-color=\"#9fb6ca\"/><stop offset=\".3\" stop-color=\"#e9f2f9\"/><stop offset=\".7\" stop-color=\"#cfdde9\"/><stop offset=\"1\" stop-color=\"#8ea6bb\"/></linearGradient><linearGradient id=\"gl\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffffff\"/><stop offset=\"1\" stop-color=\"#b3c6d8\"/></linearGradient><linearGradient id=\"pp\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffffff\"/><stop offset=\"1\" stop-color=\"#dfe8f2\"/></linearGradient><linearGradient id=\"py\" x1=\"0\" y1=\"0\" x2=\"1\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffe9a3\"/><stop offset=\"1\" stop-color=\"#f3b84a\"/></linearGradient><filter id=\"sh\" x=\"-20%\" y=\"-20%\" width=\"140%\" height=\"150%\"><feDropShadow dx=\"0\" dy=\"3\" stdDeviation=\"2.5\" flood-color=\"#000\" flood-opacity=\".4\"/></filter></defs><g filter=\"url(#sh)\"><path d=\"M26 44h76l-7.500 64c-.6 5.500-4 8-9.500 8H43c-5.500 0-8.900-2.500-9.500-8z\" fill=\"#4c6479\"/><ellipse cx=\"64\" cy=\"44\" rx=\"38\" ry=\"5\" fill=\"#3a4f63\"/><g transform=\"rotate(-14 44 36)\"><rect x=\"30\" y=\"14\" width=\"34\" height=\"38\" rx=\"3\" fill=\"url(#pp)\" stroke=\"#b9c8d8\" stroke-width=\".8\"/><path d=\"M36 22h22M36 28h22M36 34h14\" stroke=\"#4a86e8\" stroke-width=\"2\" stroke-linecap=\"round\" opacity=\".8\"/></g><g transform=\"rotate(12 82 36)\"><rect x=\"66\" y=\"12\" width=\"32\" height=\"40\" rx=\"3\" fill=\"url(#pp)\" stroke=\"#b9c8d8\" stroke-width=\".8\"/><path d=\"M72 20h20M72 26h20M72 32h12\" stroke=\"#e0584f\" stroke-width=\"2\" stroke-linecap=\"round\" opacity=\".75\"/></g><path d=\"M54 40l6-9 7 3 6-7 5 9 3 10-27 1z\" fill=\"url(#py)\" stroke=\"#c8902c\" stroke-width=\".8\" stroke-linejoin=\"round\"/><path d=\"M60 31l3 9M67 34l-2 8M73 27l1 10\" stroke=\"#b9791d\" stroke-width=\".9\" opacity=\".7\" fill=\"none\"/><path d=\"M26 44h76l-7.500 64c-.6 5.500-4 8-9.500 8H43c-5.500 0-8.900-2.500-9.500-8z\" fill=\"url(#gb)\" fill-opacity=\".62\"/><path d=\"M26 44h76l-1 8H27z\" fill=\"#000\" fill-opacity=\".1\"/><path d=\"M44 56l2.500 50M64 56v50M84 56l-2.500 50\" stroke=\"#6f8aa3\" stroke-opacity=\".45\" stroke-width=\"4\" stroke-linecap=\"round\"/><path d=\"M34 50l7 58\" stroke=\"#fff\" stroke-opacity=\".6\" stroke-width=\"2\" stroke-linecap=\"round\"/><g transform=\"rotate(-16 22 40)\"><rect x=\"12\" y=\"20\" width=\"92\" height=\"15\" rx=\"7.500\" fill=\"url(#gl)\"/><rect x=\"12.500\" y=\"20.500\" width=\"91\" height=\"14\" rx=\"7\" fill=\"none\" stroke=\"#7d95ab\" stroke-opacity=\".6\"/><path d=\"M42 20v-4a5 5 0 0 1 5-5h22a5 5 0 0 1 5 5v4\" fill=\"none\" stroke=\"#7d95ab\" stroke-width=\"5\" stroke-linecap=\"round\"/><path d=\"M42 20v-4a5 5 0 0 1 5-5h22a5 5 0 0 1 5 5v4\" fill=\"none\" stroke=\"#e6eff7\" stroke-width=\"2.200\" stroke-linecap=\"round\"/></g></g></svg>"
};
/* ikon desktop tambahan: kotak gradien modern dengan lambang putih (bukan garis putih polos) */
Object.assign(HD, {
  panel: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="panelg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#8b5cf6"/><stop offset="1" stop-color="#1e1b4b"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#panelg)"/><g fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round"><rect x="30" y="30" width="68" height="28" rx="7"/><rect x="30" y="70" width="68" height="28" rx="7"/><path d="M44 44h1M44 84h1M64 44h20M64 84h20"/></g></svg>',
  cf: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="cfg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#ffb347"/><stop offset="1" stop-color="#e8590c"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#cfg)"/><path fill="#fff" d="M38 88a18 18 0 0 1 2-36 28 28 0 0 1 53 8 14 14 0 0 1-2 28z"/></svg>',
  clock: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="a1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#7db9ff"/><stop offset="1" stop-color="#1f4fd8"/></linearGradient><linearGradient id="a2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".32"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#a1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#a2)"/><circle cx="64" cy="64" r="33" fill="none" stroke="#fff" stroke-width="7"/><path d="M64 45v20l13 8" fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
  calendar: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="k1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#ff8a9b"/><stop offset="1" stop-color="#d81e4a"/></linearGradient><linearGradient id="k2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".32"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#k1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#k2)"/><rect x="30" y="32" width="68" height="66" rx="9" fill="none" stroke="#fff" stroke-width="7"/><path d="M30 50h68M46 24v14M82 24v14" stroke="#fff" stroke-width="7" stroke-linecap="round"/><circle cx="48" cy="66" r="4.5" fill="#fff"/><circle cx="64" cy="66" r="4.5" fill="#fff"/><circle cx="80" cy="66" r="4.5" fill="#fff"/><circle cx="48" cy="82" r="4.5" fill="#fff"/><circle cx="64" cy="82" r="4.5" fill="#fff"/></svg>',
  cam: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="m1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#5ce8d8"/><stop offset="1" stop-color="#0e8f9c"/></linearGradient><linearGradient id="m2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".32"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#m1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#m2)"/><path d="M28 48h18l8-12h20l8 12h18v38a8 8 0 0 1-8 8H36a8 8 0 0 1-8-8z" fill="none" stroke="#fff" stroke-width="7" stroke-linejoin="round"/><circle cx="64" cy="69" r="16" fill="none" stroke="#fff" stroke-width="7"/></svg>',
  work: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="w1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#a68bff"/><stop offset="1" stop-color="#5636d8"/></linearGradient><linearGradient id="w2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".32"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#w1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#w2)"/><rect x="26" y="30" width="76" height="52" rx="8" fill="none" stroke="#fff" stroke-width="7"/><path d="M26 66h76" stroke="#fff" stroke-width="7" opacity=".65"/><path d="M52 100h24M64 82v18" stroke="#fff" stroke-width="7" stroke-linecap="round"/><circle cx="38" cy="42" r="4" fill="#fff"/><circle cx="52" cy="42" r="4" fill="#fff"/></svg>',
  down: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="d1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#5bd0ff"/><stop offset="1" stop-color="#1f74d8"/></linearGradient><linearGradient id="d2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".32"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#d1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#d2)"/><path d="M64 26v42M42 50l22 22 22-22M30 90h68" fill="none" stroke="#fff" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
  shield: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="h1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#5ee08a"/><stop offset="1" stop-color="#1e9e57"/></linearGradient><linearGradient id="h2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".32"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#h1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#h2)"/><path d="M64 22l30 11v23c0 20-13 33-30 40-17-7-30-20-30-40V33z" fill="none" stroke="#fff" stroke-width="7" stroke-linejoin="round"/><path d="M50 61l10 10 20-22" fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
  langcore: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="lc" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#67e8f9"/><stop offset="1" stop-color="#7c3aed"/></linearGradient><linearGradient id="lc2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".35"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#lc)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#lc2)"/><path d="M42 54c0-11 8-20 22-20s22 9 22 20" fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round"/><circle cx="51" cy="68" r="7" fill="#fff"/><circle cx="77" cy="68" r="7" fill="#fff"/><path d="M52 88c6 6 18 6 24 0" fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round"/><path d="M76 34c7-7 15-8 20-3-5 8-13 11-20 3z" fill="#ffe066"/></svg>',
  shot: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="hs1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#7dd3fc"/><stop offset="1" stop-color="#2563eb"/></linearGradient><linearGradient id="hs2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".34"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#hs1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#hs2)"/><g fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round" stroke-linejoin="round"><path d="M40 50V40h12M76 40h12v10M88 78v10H76M52 88H40V78"/><circle cx="64" cy="64" r="14"/><path d="M64 30v6M64 92v6"/></g><circle cx="97" cy="31" r="6" fill="#ffe066"/></svg>',
  sms: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="hm1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#6ee7b7"/><stop offset="1" stop-color="#059669"/></linearGradient><linearGradient id="hm2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".34"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#hm1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#hm2)"/><path d="M34 30h60a12 12 0 0 1 12 12v30a12 12 0 0 1-12 12H66L46 102V84H34a12 12 0 0 1-12-12V42a12 12 0 0 1 12-12z" fill="none" stroke="#fff" stroke-width="7" stroke-linejoin="round"/><path d="M42 52h44M42 68h30" fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round"/></svg>',
  rec: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="hr1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#fb7185"/><stop offset="1" stop-color="#be123c"/></linearGradient><linearGradient id="hr2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".34"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#hr1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#hr2)"/><rect x="22" y="38" width="66" height="52" rx="12" fill="none" stroke="#fff" stroke-width="7"/><path d="M88 54l16-9v38l-16-9z" fill="#fff"/><circle cx="55" cy="64" r="13" fill="#fff"/></svg>',
  chrome: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><defs><linearGradient id="hc1" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#93c5fd"/><stop offset=".5" stop-color="#3b82f6"/><stop offset="1" stop-color="#1e40af"/></linearGradient><linearGradient id="hc2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".35"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient></defs><rect x="8" y="8" width="112" height="112" rx="28" fill="url(#hc1)"/><rect x="8" y="8" width="112" height="58" rx="28" fill="url(#hc2)"/><g fill="none" stroke="#fff" stroke-width="7" stroke-linecap="round"><circle cx="64" cy="64" r="34"/><circle cx="64" cy="64" r="13"/><path d="M64 64V30M64 64l29.4 17M64 64L34.6 81"/></g></svg>'
});
HD.shield = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><defs><linearGradient id="a" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#4cc2ff"/><stop offset="1" stop-color="#1a5fd0"/></linearGradient></defs><path d="M24 3 42 9.500V23c0 11-7.500 18.500-18 22C13.500 41.500 6 34 6 23V9.500z" fill="url(#a)"/><path d="m15 24 6.500 6.500L34 17.500" fill="none" stroke="#fff" stroke-width="4.500" stroke-linecap="round" stroke-linejoin="round"/></svg>';
HD.shieldHero = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><defs><linearGradient id="hs" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#67f8ff"/><stop offset="1" stop-color="#6a4cff"/></linearGradient><linearGradient id="hf" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#22e0ff" stop-opacity=".38"/><stop offset="1" stop-color="#7b3fe4" stop-opacity=".08"/></linearGradient></defs><path d="M32 3 55 12v17c0 14-9.5 24-23 29C18.5 53 9 43 9 29V12z" fill="#08152c" stroke="url(#hs)" stroke-width="2"/><path d="M32 9 49 16v13c0 10.5-7 18-17 22-10-4-17-11.5-17-22V16z" fill="url(#hf)"/><path d="M18 32h28M32 18v28" stroke="#22e0ff" stroke-width="1" opacity=".28"/><circle cx="32" cy="32" r="11" fill="none" stroke="#22e0ff" stroke-width="1" stroke-dasharray="3 4" opacity=".55"/><path d="m23 32 6 6 12-13" fill="none" stroke="#7dffd0" stroke-width="4.5" stroke-linecap="round" stroke-linejoin="round"/></svg>';
HD.data = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><rect x="4" y="4" width="40" height="40" rx="10" fill="#2563eb"/><path d="M24 12v18m-8-7 8 8 8-8M14 37h20" fill="none" stroke="#fff" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>';
HD.broom = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><rect x="3" y="3" width="42" height="42" rx="11" fill="#1d6fe0"/><path d="M37 9 25 23" stroke="#fff" stroke-width="4" stroke-linecap="round"/><path d="m19 19 11 10-3 3-11-10z" fill="#cfe1ff"/><path d="m16 23 10 9c-3 5-8 8-12 8l1-5-5 3-2-3 5-5-5 1c2-4 4-7 8-8z" fill="#ffd166"/></svg>';
HD.adb = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><rect x="3" y="3" width="42" height="42" rx="11" fill="#202733"/><path d="M8 29a13 13 0 0 1 26 0z" fill="#3ddc84"/><path d="m12 13 4 6M30 13l-4 6" stroke="#3ddc84" stroke-width="2.4" stroke-linecap="round"/><circle cx="16" cy="23" r="1.7" fill="#202733"/><circle cx="26" cy="23" r="1.7" fill="#202733"/><path d="M42 26a7 7 0 0 1-9 9l-8 8-5-5 8-8a7 7 0 0 1 9-9l-4 4 1 4 4 1z" fill="#e5e7eb" stroke="#202733" stroke-width="1.5"/></svg>';
HD.nrouter = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><rect x="3" y="3" width="42" height="42" rx="11" fill="#1f1a17"/><path d="M13 24h9m0 0 11-11m-11 11h13m-13 0 11 11" stroke="#f97316" stroke-width="3" stroke-linecap="round" fill="none"/><circle cx="12" cy="24" r="4" fill="#fff"/><circle cx="35" cy="12" r="3.5" fill="#f97316"/><circle cx="36" cy="24" r="3.5" fill="#f97316"/><circle cx="35" cy="36" r="3.5" fill="#f97316"/></svg>';
function hdIcon(name, cls = 'pic hd') {
  const i = document.createElement('img'); i.className = cls; i.draggable = false; i.alt = '';
  i.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(HD[name]); return i;
}
function toast(msg) {
  sfxToast(msg);
  const o = $('#toast'); o.textContent = t(msg); o.style.display = 'block';
  o.classList.remove('tout', 'tin'); void o.offsetWidth; o.classList.add('tin');   // ulang animasi masuk
  clearTimeout(toast.t); clearTimeout(toast.t2);
  toast.t = setTimeout(() => {
    o.classList.remove('tin'); o.classList.add('tout');
    toast.t2 = setTimeout(() => { o.style.display = 'none'; o.classList.remove('tout'); }, Math.round(180 * animScale()));
  }, 2300);
}
const store = {
  get(k, d) { try { const v = (window.Native && Native.getPref(k)) || localStorage.getItem(k); return v === null ? d : JSON.parse(v); } catch (e) { return d; } },
  set(k, v) { try { window.Native ? Native.setPref(k, JSON.stringify(v)) : localStorage.setItem(k, JSON.stringify(v)); } catch (e) {} }
};
/* ---------- Skala DPI (Setelan > Skala DPI): memperbesar / memperkecil seluruh tampilan desktop ----------
   Memakai skala viewport, jadi koordinat sentuh di halaman tetap pas. Koordinat yang dikirim ke native
   harus dikalikan dpiZoom. */
const DPI_MIN = 60, DPI_MAX = 150;
const dpiClamp = v => Number.isFinite(+v) ? Math.max(DPI_MIN, Math.min(DPI_MAX, Math.round(+v))) : 100;
let dpiZoom = 1;
function dpiApply(v) {
  const z = dpiZoom = dpiClamp(v) / 100, m = document.querySelector('meta[name=viewport]');
  if (m) m.content = z === 1 ? 'width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no'
    : 'initial-scale=' + z + ',minimum-scale=' + z + ',maximum-scale=' + z + ',user-scalable=no';
}
dpiApply(store.get('dpi', 100));
/* skala animasi seluruh tampilan (Setelan > Animasi): 0 = mati, 1 = normal, dst. */
const animScale = () => { const v = +store.get('animScale', 100); return Number.isFinite(v) ? Math.max(0, Math.min(300, v)) / 100 : 1; };
LANG = store.get('lang', 'id'); document.documentElement.lang = LANG;
/* Tempat Sampah desktop: ikon aplikasi yang dijatuhkan ke Tempat Sampah disimpan di sini sampai dipulihkan atau dihapus permanen */
let deskTrash = store.get('deskTrash', []);
const saveDeskTrash = () => { store.set('deskTrash', deskTrash); trashIcon(); };
function trashIcon() {                              // ikon Tempat Sampah: berisi / kosong
  const b = [...document.querySelectorAll('#icons .ico')].find(n => n.dataset.key === 's:trash'), im = b && b.querySelector('img');
  if (!im) return;
  const set = full => { b.dataset.full = full ? '1' : ''; if (!b.classList.contains('drophot')) im.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(HD[full ? 'trash1' : 'trash0']); };
  if (deskTrash.length) return set(true);
  native('trashList', {}).then(l => set((l || []).some(f => !String(f.name).startsWith('.'))), () => set(false));
}
function trashHot(on) {                             // ikon sedang disentuh item yang diseret: tutup terangkat
  const b = [...document.querySelectorAll('#icons .ico')].find(n => n.dataset.key === 's:trash'), im = b && b.querySelector('img');
  if (!b || !im) return;
  b.classList.toggle('drophot', on);
  im.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(HD[on || b.dataset.full ? 'trash1' : 'trash0']);
}

/* ---------- suara antarmuka ----------
   Tema suara "stereo" (assets/snd/*.ogg), diputar native lewat SoundPool (Native 'sfx').
   Tiap suara punya volume sendiri (default 50%) dan bisa diatur di Panel cepat > Suara. */
const SFX = [
  // [id, berkas, nama (untuk daftar pengaturan)]
  ['notif',   'message',             'Notifikasi masuk'],
  ['pet',     'message-new-instant', 'Pesan maskot'],
  ['info',    'dialog-information',  'Dialog konfirmasi'],
  ['warn',    'dialog-warning',      'Peringatan & galat'],
  ['done',    'complete',            'Selesai & tersimpan'],
  ['trash',   'trash-empty',         'Hapus permanen'],
  ['plug',    'device-added',        'Charger dicolok'],
  ['unplug',  'device-removed',      'Charger dicabut'],
  ['wifiOn',  'device-added',        'Wi-Fi menyala'],
  ['wifiOff', 'device-removed',      'Wi-Fi mati'],
  ['volume',  'audio-volume-change', 'Geser volume'],
  ['unlock',  'service-login',       'Buka kunci layar'],
  ['sleep',   'service-logout',      'Matikan layar'],
  ['bell',    'bell',                'Bel terminal']
];
const SFX_DEFAULT = 50;
function sfxCfg() { const c = store.get('sfx', null) || {}; return {on: c.on !== false, voice: c.voice !== false, v: c.v && typeof c.v === 'object' ? c.v : {}, hv: c.hv && typeof c.hv === 'object' ? c.hv : {}}; }
const sfxLast = {};
function sfx(id) {
  if (!window.Native || isHemat()) return;          // Mode hemat: semua suara antarmuka mati
  const d = SFX.find(x => x[0] === id); if (!d) return;
  const c = sfxCfg();
  const v = c.on ? sfxVol(c, 'v', id) / 100 : 0, h = c.voice ? sfxVol(c, 'hv', id) / 100 : 0;
  if (!(v > 0) && !(h > 0)) return;
  const now = Date.now(); if (now - (sfxLast[id] || 0) < 300) return; sfxLast[id] = now;      // cegah suara bertumpuk
  const nada = () => { if (v > 0 && sfxCfg().on && !isHemat()) native('sfx', {n: d[1], v}).catch(() => {}); };
  if (!(h > 0)) return nada();
  speak(id, Math.min(1, h * 2)).then(lanjut => { if (lanjut) nada(); });    // suara orang dulu, nada menyusul
}
const sfxVol = (c, key, id) => c[key][id] ?? (key === 'hv' ? c.v[id] : undefined) ?? SFX_DEFAULT;
/* contoh suara saat mengatur: hanya jenis yang sedang diatur */
function sfxCoba(key, id) {
  const c = sfxCfg(), x = sfxVol(c, key, id) / 100, d = SFX.find(q => q[0] === id);
  if (!window.Native || isHemat() || !(x > 0) || !d) return;
  if (key === 'v') { if (c.on) native('sfx', {n: d[1], v: x}).catch(() => {}); }
  else if (c.voice) speak(id, Math.min(1, x * 2));
}
/* suara orang: assets/suara_orang/<id>.wav. Pakai Web Audio agar musik aplikasi lain tidak dijeda.
   Hasil false = sudah digantikan suara yang lebih baru. Berkas belum ada = langsung nada. */
const voiceBuf = {};
let voiceCtx = null, voiceSrc = null, voiceSeq = 0, voiceEnd = null;
async function speak(id, vol) {
  const my = ++voiceSeq;
  if (voiceEnd) { try { voiceSrc.stop(); } catch (e) {} voiceEnd(false); }
  try {
    voiceCtx = voiceCtx || new AudioContext();
    if (!voiceBuf[id]) voiceBuf[id] = fetch('suara_orang/' + id + '.wav').then(r => r.arrayBuffer()).then(b => voiceCtx.decodeAudioData(b)).catch(() => null);
    const buf = await voiceBuf[id];
    if (my !== voiceSeq) return false;
    if (!buf) return true;
    if (voiceCtx.state === 'suspended') voiceCtx.resume().catch(() => {});
    return await new Promise(res => {
      const src = voiceCtx.createBufferSource(), gain = voiceCtx.createGain();
      const end = ok => { if (voiceEnd !== end) return; voiceEnd = null; clearTimeout(t); res(ok); };
      const t = setTimeout(() => end(true), buf.duration * 1000 + 600);   // cadangan kalau onended tidak terpanggil
      gain.gain.value = vol; src.buffer = buf; src.connect(gain).connect(voiceCtx.destination);
      voiceSrc = src; voiceEnd = end; src.onended = () => end(true); src.start();
    });
  } catch (e) { return true; }
}
/* pesan toast tertentu ikut berbunyi: selesai (hijau) atau peringatan */
const TOAST_DONE = new Set(['Timer selesai', 'Tersimpan', 'Wallpaper tersimpan di aplikasi', 'Font dipakai', 'Font bawaan dipulihkan', 'Widget ditambahkan', 'Tampilan dipulihkan. Memuat ulang…', 'Disalin']);
const TOAST_WARN = new Set(['Nama tidak valid', 'Alamat situs tidak valid', 'Kota tidak ditemukan', 'Tidak ada koneksi internet', 'Wallpaper tidak bisa dimuat',
  'Video tidak bisa diputar di pratinjau', 'Izinkan akses semua file dulu, lalu coba lagi', 'Izinkan dulu, lalu ketuk Bluetooth lagi', 'Pulihkan dulu untuk membuka']);
function sfxToast(msg) {
  if (typeof msg !== 'string') return;
  if (TOAST_WARN.has(msg) || /tidak ditemukan/.test(msg)) sfx('warn');
  else if (TOAST_DONE.has(msg) || /^Aplikasi lain ditutup|dihentikan$|terpasang$/.test(msg)) sfx('done');
}
/* charger & Wi-Fi: bunyi hanya saat keadaannya benar-benar berubah (bukan saat pertama dibaca) */
let plugState = null;
function plugChange(on) { on = !!on; if (plugState === on) return; const first = plugState === null; plugState = on; if (!first) sfx(on ? 'plug' : 'unplug'); }
window.onPlug = on => plugChange(on);
let quickMode = 'main';
/* slider aman-scroll: nilai hanya berubah kalau digeser MENDATAR; ketuk atau geser atas/bawah diabaikan */
function geserAman(value, onInput, onDone) {
  const r = el('input'); r.type = 'range'; r.min = 0; r.max = 100; r.value = value; r.tabIndex = -1;
  const box = el('div', 'vsl', r);
  let x = 0, y = 0, awal = 0, id = null, aktif = false;
  box.onpointerdown = e => { if (id !== null) return; id = e.pointerId; x = e.clientX; y = e.clientY; awal = +r.value; aktif = false; };
  box.onpointermove = e => {
    if (e.pointerId !== id) return;
    const dx = e.clientX - x, dy = e.clientY - y;
    if (!aktif) {
      if (Math.abs(dy) > 8 && Math.abs(dy) >= Math.abs(dx)) { id = null; return; }   // niatnya scroll
      if (Math.abs(dx) < 12 || Math.abs(dx) < Math.abs(dy) * 2) return;
      aktif = true; x = e.clientX; try { box.setPointerCapture(id); } catch (err) {}
      return;
    }
    const n = Math.round(Math.max(0, Math.min(100, awal + (e.clientX - x) / (box.clientWidth || 1) * 100)));
    if (n !== +r.value) { r.value = n; onInput(n); }
  };
  box.onpointerup = e => { if (e.pointerId !== id) return; id = null; if (aktif) onDone(); };
  box.onpointercancel = e => { if (e.pointerId === id) { id = null; if (aktif) onDone(); } };
  return box;
}
const SND = {'sound-nada': ['v', 'on', 'Nada dering'], 'sound-human': ['hv', 'voice', 'Suara human']};
const sndBuka = mode => { quickMode = mode; drawQuick(); $('#quick').scrollTop = 0; };
const sndHead = (title, back) => el('div', 'shead', btn('', back, '‹'), el('b', '', title));
function drawSoundMix() {
  const c = sfxCfg(), save = () => store.set('sfx', c), hemat = isHemat() ? el('div', 'note', 'Mode hemat sedang aktif, jadi semua suara dimatikan.') : null;
  const page = SND[quickMode];
  if (!page) {
    const item = (mode, on, title) => btn('smenu', () => sndBuka(mode), el('span', '', title), el('em', '', on ? 'Aktif' : 'Mati'), el('b', '', '›'));
    $('#quick').replaceChildren(sndHead('Suara', () => sndBuka('main')),
      item('sound-nada', c.on, 'Nada dering'), item('sound-human', c.voice, 'Suara human'), ...(hemat ? [hemat] : []));
    return;
  }
  const [key, sw, title] = page;
  const rows = SFX.map(([id, , label]) => {
    const pct = el('em', '', raw(sfxVol(c, key, id) + '%'));
    const sl = geserAman(sfxVol(c, key, id), n => { c[key][id] = n; pct.textContent = n + '%'; save(); }, () => sfxCoba(key, id));
    return el('div', 'smix', el('div', '', el('span', '', label), pct), sl);
  });
  $('#quick').replaceChildren(sndHead(title, () => sndBuka('sound')),
    el('div', 'sswitch', el('span', '', title), btn(c[sw] ? 'on' : '', () => { c[sw] = !c[sw]; save(); drawSoundMix(); }, c[sw] ? 'Aktif' : 'Mati')),
    el('div', 'slist' + (c[sw] ? '' : ' off'), ...rows),
    hemat || el('div', 'note', 'Geser mendatar untuk mengatur volume, lepas untuk mencoba.'),
    btn('', () => { for (const [id] of SFX) c[key][id] = SFX_DEFAULT; save(); drawSoundMix(); }, 'Atur ulang ke 50%'));
}
const url = (kind, q) => 'https://desk.local/' + kind + '?' + new URLSearchParams(q);
function appIcon(a, cls = 'pic') {
  if (a.kali) {                                      // aplikasi Kali: ikon dari rootfs, huruf pertama kalau tidak ada
    if (!window.Native || !a.icon) return el('div', cls + ' sys', a.name[0].toUpperCase());
    const k = el('img', cls); k.src = url('kicon', {id: a.kid}); k.onerror = () => k.replaceWith(el('div', cls + ' sys', a.name[0].toUpperCase())); return k;
  }
  if (a.web && /chrome/i.test(a.name || '')) {        // shortcut Chrome: logo Chrome, bukan favicon Google
    const w = el('img', cls); w.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(HD.chrome); return w;
  }
  if (!window.Native || a.web && (!a.icon || !a.host)) return el('div', cls + ' sys', a.name[0].toUpperCase());
  if (a.web) {
    if (a.host && a.host.includes('live2d-studio')) { const w = el('img', cls); w.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(HD.langcore); return w; }
    const w = el('img', cls); w.src = url('favicon', {host: a.host}); w.onerror = () => w.replaceWith(el('div', cls + ' sys', a.name[0].toUpperCase())); return w;
  }
  const i = el('img', cls); i.src = url('icon', {pkg: a.pkg}); return i;
}
/* tekan lama (sentuh) atau klik kanan (mouse) */
function hold(node, fn, skip) {
  let t, x, y, fired = false;
  node.addEventListener('pointerdown', e => { fired = false; x = e.clientX; y = e.clientY; if (e.button === 0 && !(skip && skip(e))) t = setTimeout(() => { if (hold.block) return; fired = true; fn(x, y); }, 480); });
  node.addEventListener('pointermove', e => { if (Math.hypot(e.clientX - x, e.clientY - y) > 10) clearTimeout(t); });
  for (const n of ['pointerup', 'pointercancel', 'pointerleave']) node.addEventListener(n, () => clearTimeout(t));
  node.addEventListener('click', e => { if (fired) { e.stopImmediatePropagation(); e.preventDefault(); fired = false; } }, true);
  node.addEventListener('contextmenu', e => { e.preventDefault(); e.stopPropagation(); clearTimeout(t); if (!fired) fn(e.clientX, e.clientY, true); });
}
function menu(x, y, items) {
  const m = $('#menu'); m.replaceChildren(...items.filter(Boolean).map(([label, fn]) => btn('', () => { m.style.display = 'none'; fn(); }, label)));
  m.style.display = 'block';
  m.style.transformOrigin = (y > innerHeight / 2 ? 'bottom' : 'top') + ' ' + (x > innerWidth / 2 ? 'right' : 'left');
  m.style.left = Math.max(4, Math.min(x, innerWidth - m.offsetWidth - 4)) + 'px';
  m.style.top = Math.max(4, Math.min(y, innerHeight - m.offsetHeight - 4)) + 'px';
}
document.addEventListener('pointerdown', e => {
  if (!e.target.closest('#menu')) $('#menu').style.display = 'none';
  if (!e.target.closest('.panel,#bar,#menu,#modal')) panels();
}, true);
document.addEventListener('contextmenu', e => e.preventDefault());
function ask(title, value, ok) {           // value === null berarti konfirmasi saja
  sfx(/^Hapus permanen|^Copot|Paksa berhenti/.test(String(title)) ? 'warn' : 'info');
  const m = $('#modal'), input = value === null ? null : el('input'), close = () => m.style.display = 'none';
  if (input) input.value = value;
  const yes = () => { close(); ok(input ? input.value : true); };
  if (input) input.onkeydown = e => { if (e.key === 'Enter') yes(); };
  m.replaceChildren(el('div', 'card', el('b', '', title), input, el('div', '', btn('', close, 'Batal'), btn('primary', yes, 'OK'))));
  m.style.display = 'flex'; if (input) input.focus();
}

/* ---------- notifikasi di desktop ---------- */
/* ---------- mode layar mati: layar hitam, kecerahan minimum, ketuk 2x untuk menyalakan ---------- */
let screenIsOff = false, lastTap = 0;
function screenOff(on) {
  screenIsOff = on;
  const o = $('#off');
  o.style.display = on ? 'block' : 'none';
  if (on) panels();
  if (on && window.onScreenOff) onScreenOff();
  document.body.classList.toggle('scroff', on);
  if (on) killWall(); else wallpaper(true);   // video dibuang total (bukan cuma dijeda) supaya tidak tembus ke atas overlay hitam
  run('dim', {on});
  if (on) toast('Ketuk 2x untuk menyalakan layar'); else { touchAct(); idleCheck(); }
}
$('#off').addEventListener('pointerdown', () => {
  const now = Date.now();
  if (now - lastTap < 400) { lastTap = 0; screenOff(false); } else lastTap = now;
});

/* ---------- kursor seperti Windows: panah mengikuti jari / mouse ---------- */
const curOn = () => store.get('curOn', false);
let curEl = null, curT = 0;
function curBuild() {
  if (curEl) return curEl;
  curEl = el('div'); curEl.id = 'cur';
  curEl.innerHTML = '<svg viewBox="0 0 16 22"><path d="M1 1v17l4.6-4 3 6.6 2.6-1.2-3-6.5H15z" fill="#fff" stroke="#000" stroke-width="1.4" stroke-linejoin="round"/></svg>';
  document.body.append(curEl); return curEl;
}
function curHide() { clearTimeout(curT); if (curEl) curEl.style.opacity = 0; }
function curSync() { curNative = curOn() && store.get('curOther', true) && !!stat.track; if (curNative) curHide(); }
let curNative = false, curX = 0, curY = 0, curRaf = 0;   // curNative: kursor digambar native (root), kursor web dimatikan
function curDraw() { curRaf = 0; if (curEl) curEl.style.transform = 'translate3d(' + curX + 'px,' + curY + 'px,0)'; }
function curMove(e) {
  if (!curOn() || screenIsOff || curNative || window.Native) return;   // di HP kursor digambar native, JS hanya untuk pratinjau di browser
  const c = curBuild(); clearTimeout(curT);
  curX = e.clientX; curY = e.clientY;
  if (!curRaf) curRaf = requestAnimationFrame(curDraw);
  c.style.opacity = 1;
  if (e.type === 'pointerdown') c.classList.add('press');
}
function curUp(e) {
  if (curEl) curEl.classList.remove('press');
  if (curOn() && e.pointerType !== 'mouse') { clearTimeout(curT); curT = setTimeout(curHide, 1500); }
}
async function cursorApply(manual) {
  document.documentElement.style.setProperty('--cs', store.get('curSz', 100) / 100);
  if (!curOn()) curHide();
  if (!window.Native) return;
  const r = await native('cursor', {launcher: curOn(), on: curOn() && store.get('curOther', true), size: store.get('curSz', 100) / 100, pad: store.get('curPad', false)}).catch(() => '');
  if (a11yBad(r, manual)) { /* sudah ditangani */ }
  curNative = r === 'root'; if (curNative) curHide();
}
for (const ev of ['pointerdown', 'pointermove']) addEventListener(ev, curMove, {passive: true, capture: true});
for (const ev of ['pointerup', 'pointercancel']) addEventListener(ev, curUp, {passive: true, capture: true});

/* ---------- layar mati otomatis: tidak ada gerakan selama N detik -> mode layar mati ---------- */
let lastAct = Date.now(), idleT = 0;
const idleOn = () => store.get('idleOn', true), idleMs = () => store.get('idleSec', 60) * 1000;
let wallIdle = false;
function touchAct() {
  lastAct = Date.now();
  if (wallIdle) { wallIdle = false; const v = $('video#wall, #lock video'); if (v && !screenIsOff) v.play().catch(() => {}); idleCheck(); }
}
function mediaPlaying() { return [...document.querySelectorAll('video,audio')].some(m => m.id !== 'wall' && m.className !== 'lbg' && !m.paused && !m.ended); }
function idleCheck() {
  clearTimeout(idleT);
  if (!idleOn() || screenIsOff || document.hidden) return;
  const left = lastAct + idleMs() - Date.now();
  if (left > 0) { idleT = setTimeout(idleCheck, left + 50); return; }
  if (sysOk) {            // timeout sistem yang mematikan layar
    keepWall();           // wallpaper jalan terus; layar tetap bisa mati karena native melepas keep-screen-on dari video wallpaper
    return;
  }
  if (mediaPlaying() || store.get('idleSkipCharge', false) && stat.charging) { lastAct = Date.now(); idleT = setTimeout(idleCheck, idleMs()); return; }
  screenOff(true);
}
/* Layar mati otomatis = waktu layar HP (timeout sistem) diatur dari sini, jadi HP benar-benar mati di semua aplikasi.
   Butuh izin "Ubah setelan sistem". Tanpa izin: cadangan lama (layar hitam di launcher saja). */
let sysOk = false, lastCharging = null;
const chargeHold = () => store.get('idleSkipCharge', false) && stat.charging;
async function applySysTimeout() {
  if (!window.Native) return false;
  try {
    if (idleOn()) {
      if (store.get('origTimeout', null) === null) { const cur = await native('getTimeout'); if (cur > 0) store.set('origTimeout', cur); }
      const r = await native('sysTimeout', {ms: chargeHold() ? 1800000 : idleMs()});
      if (r === 'izin') { askWriteSettings(); return false; }
      return r === 'ok';
    }
    const o = store.get('origTimeout', null);       // fitur dimatikan: kembalikan waktu layar HP seperti semula
    if (o !== null && await native('sysTimeout', {ms: o}) === 'ok') store.set('origTimeout', null);
  } catch (e) {}
  return false;
}
function askWriteSettings() {
  if (askWriteSettings.shown || $('#modal').style.display === 'flex') return;
  askWriteSettings.shown = true;
  ask('Izinkan "Ubah setelan sistem" untuk Desktop Launcher agar bisa mengatur waktu layar mati HP?', null, () => run('openWriteSettings'));
}
async function idleApply() {
  sysOk = await applySysTimeout();
  run('keepOn', {on: idleOn() && !sysOk});     // tanpa izin: sistem tidak mematikan layar, launcher yang mengatur
  touchAct(); idleCheck();
}
/* Matikan layar sekarang: kunci HP lewat Aksesibilitas (sama seperti tombol power). Cadangan: layar hitam. */
async function sleepNow() {
  panels();
  sfx('sleep');
  const r = await native('lockScreen').catch(() => 'lama');
  if (r === 'ok') return;
  if (a11yBad(r, true)) return;
  screenOff(true);
}
setInterval(() => { if (!screenIsOff) idleCheck(); }, 5000);   // cadangan kalau timer utama tertahan
for (const ev of ['pointerdown', 'pointermove', 'touchstart', 'keydown', 'wheel']) addEventListener(ev, touchAct, {passive: true, capture: true});
document.addEventListener('visibilitychange', () => { if (!document.hidden) { touchAct(); idleCheck(); } });

let fg = '', openPkgs = [], appSpace = {}, animSeen = new Set();
const onThis = p => openPkgs.includes(p) && appSpace[p] === space;
const fresh = key => animSeen.has(key) ? '' : (animSeen.add(key), ' new');
function removeApp(pkg) {
  openPkgs = openPkgs.filter(p => p !== pkg); delete appSpace[pkg];
  for (const k of [...animSeen]) if (k.endsWith(':' + pkg)) animSeen.delete(k);
  if (fg === pkg) fg = '';
  drawBar(); drawTasks();
}
async function forceStop(a) {
  const r = await run('forceStop', {pkg: a.pkg, name: a.name});
  if (a11yBad(r, true)) return;
  if (r === 'ok') { toast('Menghentikan ' + a.name + '…'); removeApp(a.pkg); }
}
window.onFg = pkg => {
  fg = pkg || '';
  if (!gameBusy) {
    const ga = fg && app(fg);
    if (gameLive && fg !== gameLive && (!fg || ga)) gameEnd();                                  // kembali ke launcher / pindah ke aplikasi lain
    else if (!gameLive && ga && isGame(ga) && gameWanted()) gameBoot(ga, false);                // game dibuka dari luar launcher: tanpa menutup apa pun
  }
  if (fg && nhist.some(x => x.pkg === fg)) nRemove(x => x.pkg === fg);   // aplikasi dibuka: notifikasinya hilang dari riwayat
  if (fg) { if (!openPkgs.includes(fg)) openPkgs.push(fg); appSpace[fg] = space; }   // aplikasi ikut desktop tempat terakhir dipakai
  if (pins) drawBar();
  drawTasks();
};
async function a11yAction(m, msg) {
  const r = await run(m);
  const bad = a11yBad(r, true);
  // riwayat milik launcher tetap dibersihkan walau layanan Aksesibilitas bermasalah
  if (m === 'closeOthers' && (!bad || r === 'macet')) { openPkgs = []; fg = ''; store.set('recentClear', Date.now()); recent = []; drawBar(); drawTasks(); }
  if (!bad && msg) toast(msg);
}
/* riwayat notifikasi: yang belum dibuka tersimpan, yang sudah dibuka (atau aplikasinya dibuka) hilang */
let nhist = store.get('nhist', []);
const nSave = () => store.set('nhist', nhist.slice(0, 100));
function nRemove(fn) { nhist = nhist.filter(x => !fn(x)); nSave(); nDraw(); dwRefreshLive('msgs'); dwRefreshLive('music'); }
/* senyap: tahan ikon lonceng di taskbar. Saat senyap, notifikasi masuk tidak berbunyi dan tidak memunculkan kartu,
   tapi tetap tercatat di riwayat (angka di lonceng tetap naik). Ikon berganti: lonceng <-> lonceng bersilang. */
let nSilent = store.get('nSilent', false) === true;
function nToggleSilent() {
  nSilent = !nSilent; store.set('nSilent', nSilent);
  if (nSilent) document.querySelectorAll('#notifs .nt:not(.upd)').forEach(c => c._dismiss && c._dismiss());   // kartu yang sedang tampil ikut hilang
  nDraw(); toast(nSilent ? 'Notifikasi disenyapkan' : 'Notifikasi dinyalakan');
  if (window.Native) native('notifMute', {on: nSilent}).then(r => { if (r === 'izin' && nSilent) ask('Izinkan akses Jangan Ganggu agar suara notifikasi HP ikut mati? Setelah diizinkan, tahan lonceng dua kali.', null, () => run('openDndAccess')); }, () => {});   // suara bawaan HP ikut senyap/hidup
}
if (window.Native && nSilent) native('notifMute', {on: true}).catch(() => {});
function bellCross() {                       // lonceng + silang merah di pojok kanan atas
  const ns = 'http://www.w3.org/2000/svg', s = svg('bellx'), x = document.createElementNS(ns, 'path');
  x.setAttribute('d', 'M15.500 2.500l6 6M21.500 2.500l-6 6'); x.setAttribute('stroke', '#e5484d'); x.setAttribute('stroke-width', '2.200'); s.append(x); return s;
}
function nDraw() {
  const b = $('#bNotif'), n = nhist.length;
  b.replaceChildren(nSilent ? bellCross() : svg('bell'), ...(n ? [el('i', 'nbadge', raw(n > 99 ? '99+' : String(n)))] : []));
  b.classList.toggle('silent', nSilent);
  b.title = t(nSilent ? 'Notifikasi disenyapkan (tahan untuk menyalakan)' : 'Notifikasi (tahan untuk senyap)');
  if ($('#nhist').classList.contains('show')) nPanel();
}
function nAgo(ts) {
  const d = new Date(ts), m = Math.floor((Date.now() - ts) / 60000);
  if (m < 1) return t('baru saja');
  if (m < 60) return m + ({en: ' min', ja: ' 分', zh: ' 分钟', jv: ' mnt'}[LANG] || ' mnt');
  return d.toDateString() === new Date().toDateString() ? fmtTime(d) : fmtDate(d).slice(0, 5) + ' ' + fmtTime(d);
}
function nPanel() {
  const box = $('#nhist'), list = el('div', 'nlist');
  for (const n of nhist) {
    const a = app(n.pkg);
    const open = btn('nbody', () => { nRemove(x => x === n); panels(); if (a) launch(a.pkg); },
      a ? appIcon(a, 'pic') : el('div', 'sys', '🔔'),
      el('div', '', el('small', '', raw(a ? a.name : n.pkg)), el('b', '', raw(n.title || '')), el('span', '', raw(n.text || ''))),
      el('em', '', raw(nAgo(n.t))));
    const del = btn('nx', () => nRemove(x => x === n), svg('x')); del.title = t('Hapus notifikasi');
    list.append(el('div', 'nitem', open, del));
  }
  if (!nhist.length) list.append(el('div', 'nempty', 'Tidak ada notifikasi baru'));
  box.replaceChildren(
    el('div', 'nhead', el('b', '', 'Notifikasi'), nhist.length ? btn('', () => { nhist = []; nSave(); nDraw(); }, 'Hapus semua') : null),
    ...(window.Native && !stat.a11y ? [el('div', 'note', 'Aktifkan Aksesibilitas agar notifikasi tercatat'), btn('primary', () => run('openA11y'), 'Aktifkan')] : []),
    list);
}
/* kartu notifikasi: usap ke kanan untuk menyingkirkannya (geser keluar layar lalu hilang) */
function nSwipe(card, onGone) {
  let id = null, x0 = 0, y0 = 0, dx = 0, drag = false, t0 = 0;
  const gone = () => { if (card._gone) return; card._gone = true; clearTimeout(card._timer); card.classList.remove('drag', 'back'); card.classList.add('out'); setTimeout(() => { card.remove(); onGone && onGone(); }, Math.round(230 * animScale())); };
  card._dismiss = gone;
  card.addEventListener('pointerdown', e => {
    if (card._gone || e.button > 0) return;
    id = e.pointerId; x0 = e.clientX; y0 = e.clientY; dx = 0; drag = false; t0 = performance.now();
    clearTimeout(card._timer);                               // jari di kartu: jangan hilang sendiri
  });
  card.addEventListener('pointermove', e => {
    if (e.pointerId !== id || card._gone) return;
    const mx = e.clientX - x0, my = e.clientY - y0;
    if (!drag) {
      if (Math.abs(my) > 12 && Math.abs(my) > Math.abs(mx)) { id = null; card._timer = setTimeout(gone, 2500); return; }   // gerak vertikal: bukan usapan
      if (Math.abs(mx) < 8) return;
      drag = true; card.classList.remove('back'); card.classList.add('drag');
      try { card.setPointerCapture(id); } catch (_) {}
    }
    dx = Math.max(0, mx);                                    // hanya ke kanan; ke kiri tertahan di posisi awal
    card.style.transform = 'translateX(' + dx + 'px)';
    card.style.opacity = String(Math.max(0.25, 1 - dx / (card.offsetWidth * 1.1)));
  });
  const end = e => {
    if (e.pointerId !== id) return;
    id = null;
    if (!drag) { card._timer = setTimeout(gone, 2500); return; }
    card._swiped = true; setTimeout(() => { card._swiped = false; }, 350);   // cegah "klik" ikut terbaca setelah usapan
    const v = dx / Math.max(1, performance.now() - t0);      // px per ms
    if (e.type !== 'pointercancel' && (dx > card.offsetWidth * 0.3 || (dx > 24 && v > 0.5))) {
      card.style.transform = 'translateX(' + dx + 'px)'; card.style.opacity = '';
      requestAnimationFrame(gone);
    } else {                                                 // kurang jauh: kembali ke tempat
      card.classList.remove('drag'); card.classList.add('back');
      card.style.transform = ''; card.style.opacity = '';
      card._timer = setTimeout(gone, 2500);
    }
  };
  card.addEventListener('pointerup', end); card.addEventListener('pointercancel', end);
  card._timer = setTimeout(gone, 6000);
}
/* Popup update: memblokir sampai user menekan Update atau menundanya dengan "Nanti".
   "Nanti" hanya menunda untuk sesi ini; popup muncul lagi saat aplikasi dibuka ulang. */
let updPending = null, updSnoozed = null;
function showUpdatePopup(tag, apk) {
  updPending = {tag, apk};
  updSnoozed = null;
  const box = $('#upd-block');
  const sub = $('#upd-sub');
  const btnEl = $('#upd-btn');
  const titleEl = box ? box.querySelector('.upd-title') : null;
  if (titleEl) titleEl.textContent = t('Update desktop versi baru');
  if (sub) sub.textContent = t('Versi baru tersedia. Perbarui untuk melanjutkan.') + (tag ? ' (' + tag + ')' : '');
  if (btnEl) {
    btnEl.disabled = false;
    btnEl.textContent = t('Update');
    btnEl.onclick = () => {
      if (!updPending) return;
      btnEl.textContent = t('Memproses…');
      btnEl.disabled = true;
      native('updInstall', {tag: updPending.tag, apk: updPending.apk}).catch(() => {
        toast(t('Gagal memulai pembaruan'));
      }).finally(() => {
        // updInstall hanya memicu alur native (async). Pulihkan tombol agar bisa dicoba lagi
        // jika izin install belum ada / unduh gagal / user kembali tanpa memasang.
        setTimeout(() => {
          if (!btnEl || !updPending) return;
          btnEl.disabled = false;
          btnEl.textContent = t('Update');
        }, 1500);
      });
    };
  }
  const laterEl = $('#upd-later');
  if (laterEl) {
    laterEl.disabled = false;
    laterEl.textContent = t('Nanti');
    laterEl.onclick = () => {
      updSnoozed = updPending ? updPending.tag : tag;
      updPending = null;
      if (box) { box.classList.remove('show'); box.setAttribute('aria-hidden', 'true'); }
    };
  }
  if (box) box.classList.add('show');
  // pastikan panel/menu lain tidak menghalangi atau bisa diakses
  try { panels(); } catch (_) {}
  const menu = $('#menu'); if (menu) menu.style.display = 'none';
  const modal = $('#modal'); if (modal) modal.style.display = 'none';
}
window.onUpdate = (tag, notes, apk) => {
  if (!tag || !apk) return;
  if (updSnoozed === tag) return;  // sudah ditunda user: jangan muncul lagi selama sesi ini
  const box = $('#upd-block');
  const same = updPending && updPending.tag === tag && box && box.classList.contains('show');
  updPending = {tag, apk};
  if (!same) sfx('notif');
  // selalu refresh isi/tombol popup (menghindari tombol macet setelah percobaan gagal)
  showUpdatePopup(tag, apk);
};
window.onNotif = n => {
  const box = $('#notifs'), app = apps.find(a => a.pkg === n.pkg);
  if (!nSilent) {                                    // mode senyap: tanpa suara dan tanpa kartu, riwayat tetap dicatat
    sfx('notif');
    const ic = app ? appIcon(app, 'pic') : el('div', 'sys', '🔔');
    const card = btn('nt', () => { if (card._swiped || card._gone) return; card._dismiss(); nRemove(x => x.pkg === n.pkg && x.title === n.title && x.text === n.text); if (app) launch(app.pkg); }, ic,
      el('div', '', el('b', '', raw(n.title || (app ? app.name : ''))), el('span', '', raw(n.text || ''))));
    nSwipe(card);
    box.prepend(card);
    while (box.children.length > 4) box.lastChild.remove();
  }
  if (n.pkg && n.pkg === fg) return;                 // aplikasinya sedang dibuka: sudah terlihat, tidak masuk riwayat
  nhist = nhist.filter(x => !(x.pkg === n.pkg && x.title === n.title && x.text === n.text));   // notifikasi sama: naik ke paling atas
  nhist.unshift({id: n.id, pkg: n.pkg, title: n.title || '', text: n.text || '', t: n.t || Date.now()});
  nhist.length = Math.min(nhist.length, 100);
  nSave(); nDraw(); dwRefreshLive('msgs'); dwRefreshLive('music');
};
/* 'izin' = belum diaktifkan di Setelan; 'macet' = sudah aktif tapi layanannya mati (restart sistem/MIUI). */
function a11yBad(r, force) {
  if (r === 'izin') { askA11y(force); return true; }
  if (r === 'macet') {
    if (force && $('#modal').style.display !== 'flex') ask('Layanan Aksesibilitas Desktop Launcher macet. Buka Setelan lalu matikan dan nyalakan lagi?', null, () => run('openA11y'));
    return true;
  }
  return false;
}
function askA11y(force) {
  if (!window.Native || stat.a11y && !force || !force && askA11y.shown || $('#modal').style.display === 'flex') return;
  askA11y.shown = true;
  ask('Aktifkan izin Aksesibilitas agar notifikasi HP muncul di layar desktop?', null, () => run('openA11y'));
}

/* ---------- keadaan ---------- */
let apps = [], roots = {}, stat = {}, clip = null;
const sel = new Set(); let startUI = null;      // aplikasi yang ditandai ✓ di menu Mulai
let pins = store.get('pins', null), shortcuts = store.get('shortcuts', []), webapps = store.get('webapps', []);
const webEntries = () => webapps.map(w => ({pkg: 'web:' + w.id, name: w.name, web: true, url: w.url, host: w.host, icon: w.icon !== false}));
let spaces = store.get('spaces', 2), space = 0;
const wins = []; let z = 10;
const webWins = []; let webSync = 0, webWinSeq = 0, camSeq = 0;   // jendela web/kamera mengambang: isi digambar native di atas launcher
/* Jendela yang dimaksimalkan menutupi seluruh layar: taskbar ikut disembunyikan. */
const maxChk = () => document.body.classList.toggle('maxwin',
  [...document.querySelectorAll('#windows .win.max')].some(n => n.style.display !== 'none'));
new MutationObserver(maxChk).observe($('#windows'), {attributes: true, attributeFilter: ['class', 'style'], childList: true, subtree: true});
maxChk();
function syncSoon() { if (!webWins.length || webSync) return; webSync = requestAnimationFrame(() => { webSync = 0; syncWebWins(); }); }
for (const id of ['#menu', '#modal', '#off']) new MutationObserver(syncSoon).observe($(id), {attributes: true, attributeFilter: ['style']});
new MutationObserver(syncSoon).observe($('#upd-block'), {attributes: true, attributeFilter: ['class']});
new MutationObserver(syncSoon).observe(document.body, {childList: true});   // kunci layar muncul/hilang
const app = pkg => apps.find(a => a.pkg === pkg);

/* ---------- MODE sistem (Panel cepat > Mode) ----------
   real  = bawaan, semuanya normal.
   hemat = suara antarmuka mati, wallpaper video diganti gambar diam (videonya berhenti sepenuhnya).
   game  = saat game dibuka dari desktop: aplikasi lain ditutup, cache dibersihkan, Mode Game HP / Jangan Ganggu dinyalakan.
   Deteksi game otomatis (bawaan aktif) menyalakan langkah-langkah game itu juga di mode lain; selesai begitu game ditinggalkan. */
const MODES = [
  ['real', 'Mode realistis', 'Bawaan: tampilan dan suara penuh'],
  ['hemat', 'Mode hemat', 'Suara dimatikan. Wallpaper video jadi gambar diam, videonya berhenti'],
  ['game', 'Mode game', 'Panel game aktif. Saat game dibuka: aplikasi lain ditutup, Jangan Ganggu aktif, kecerahan 70%']
];
function sysMode() { const m = store.get('sysMode', 'real'); return MODES.some(x => x[0] === m) ? m : 'real'; }
function isHemat() { return sysMode() === 'hemat'; }
const gameWanted = () => sysMode() === 'game';
const hudSync = () => native('hud', {on: gameWanted()}).then(r => { if (r === 'izin') toast('Aktifkan Aksesibilitas agar panel game muncul'); }, () => {});
function isGame(a) { const o = store.get('gameApps', {}); return !!a && !a.web && !a.clone && !a.kali && (a.pkg in o ? o[a.pkg] : !!a.game); }
function markGame(a) { const o = Object.assign({}, store.get('gameApps', {})); o[a.pkg] = !isGame(a); store.set('gameApps', o); toast(o[a.pkg] ? tf('{0} ditandai sebagai game', a.name) : tf('{0} bukan game', a.name)); }
function setSysMode(id) {
  const was = sysMode(); if (id === was) return;
  store.set('sysMode', id);
  hudSync();
  if (was === 'game' && gameLive) gameEnd();
  if (was === 'hemat' || id === 'hemat') { wallpaper(true); }   // video <-> gambar diam
  toast(id === 'hemat' ? 'Mode hemat aktif' : id === 'game' ? 'Mode game aktif' : 'Mode realistis aktif');
  drawModePage();
}
function drawModePage() {
  const cur = sysMode(), note = el('div', 'note', 'Memuat…'), extra = el('div', 'slist');
  const rows = MODES.map(([id, name, desc]) => btn('mrow' + (cur === id ? ' on' : ''), () => setSysMode(id), el('b', '', (cur === id ? '✓ ' : '') + name), el('span', '', desc)));
  $('#quick').replaceChildren(
    el('div', 'shead', btn('', () => { quickMode = 'main'; drawQuick(); }, '‹'), el('b', '', 'Mode')),
    el('div', 'slist', ...rows),
    extra, note);
  native('gameCaps', {}).then(c => {
    note.textContent = t('Aksesibilitas') + ': ' + t(c.a11y ? 'aktif' : 'belum aktif (untuk menutup aplikasi lain)') + ' · ' + t('Jangan Ganggu') + ': ' + t(c.dnd ? 'diizinkan' : 'belum diizinkan') + '. ' + t('Mode Game HP butuh root. Tahan lama aplikasi > Tandai sebagai game kalau game tidak terdeteksi.');
    if (!c.dnd) extra.append(btn('', () => run('openDndAccess'), 'Izinkan Jangan Ganggu (opsional)'));
  }, () => { note.textContent = ''; });
}
let gameLive = '', gameBusy = false;
if (window.Native) setTimeout(() => { native('gameOff', {}).catch(() => {}); hudSync(); }, 2500);   // pulihkan sisa mode game bila launcher sempat mati
/* siapkan game: tutup aplikasi lain, bersihkan cache, nyalakan Mode Game HP. fresh=false (game sudah berjalan / dibuka dari luar launcher): tidak menutup apa pun supaya game tidak ikut mati */
async function gameBoot(a, fresh) {
  gameBusy = true;
  try {
    toast(tf('Mode game: menyiapkan {0}…', a.name));
    let r = {};
    try { r = await native('gameOn', {pkg: a.pkg, close: fresh, cache: fresh, hp: true}); } catch (e) { r = {}; }
    if (r.close === 'ok' || r.close === 'lama') { openPkgs = []; fg = ''; store.set('recentClear', Date.now()); recent = []; drawBar(); drawTasks(); }
    const done = [];
    if (r.close === 'ok') done.push('aplikasi lain ditutup'); else if (r.close === 'izin') done.push('aplikasi lain tidak ditutup (aktifkan Aksesibilitas)');
    if (r.cache === 'root' || r.cache === 'sistem') done.push('cache dibersihkan');
    if (r.hp && r.hp !== 'tidak' && r.hp !== 'lewat') done.push(r.hp.includes('root') ? 'Mode Game HP aktif' : 'Jangan Ganggu aktif');
    if (r.light === 'ok') done.push('kecerahan 70%'); else if (r.light === 'izin') done.push('kecerahan tidak diubah (izinkan ubah setelan sistem)');
    toast(done.length ? t('Mode game aktif') + ': ' + done.map(t).join(' · ') : 'Mode game aktif');
    gameLive = a.pkg;
  } finally { gameBusy = false; }
}
function gameEnd() { gameLive = ''; native('gameOff', {}).catch(() => {}); toast('Mode game selesai'); }
const launch = async pkg => {
  panels(); const a = app(pkg);
  if (a && a.web) return openWebApp(a);
  if (isGame(a) && gameWanted() && !gameBusy) await gameBoot(a, !openPkgs.includes(pkg));    // game yang sudah terbuka cukup dilanjutkan
  autoLaunch(pkg);
  run('launch', {pkg});
};
function appMenu(a, x, y) {
  const pinned = pins.includes(a.pkg), onDesk = shortcuts.includes(a.pkg);
  menu(x, y, [
    ['Buka', () => launch(a.pkg)],
    ...(openPkgs.includes(a.pkg) ? [['Hapus dari taskbar', () => removeApp(a.pkg)], ...(a.web || a.clone || a.kali ? [] : [['Paksa berhenti', () => forceStop(a)]])] : []),
    [pinned ? 'Lepas dari taskbar' : 'Sematkan ke taskbar', () => { pins = pinned ? pins.filter(p => p !== a.pkg) : [...pins, a.pkg]; store.set('pins', pins); drawBar(); drawStart(); }],
    ...(a.web || a.clone || a.kali ? [] : [[isGame(a) ? 'Bukan game' : 'Tandai sebagai game', () => markGame(a)]]),
    [onDesk ? 'Hapus dari desktop' : 'Tambah ke desktop', () => { shortcuts = onDesk ? shortcuts.filter(p => p !== a.pkg) : [...shortcuts, a.pkg]; store.set('shortcuts', shortcuts); drawDesk(); }],
    ...(a.kali ? [] : [a.web ? ['Ubah aplikasi web', () => installer(webapps.find(w => 'web:' + w.id === a.pkg))] : ['Info aplikasi', () => run('appInfo', {pkg: a.pkg})]]),
    ...(a.clone || a.kali ? [] : [['Copot pemasangan', () => a.web ? removeWeb(a.pkg.slice(4)) : run('uninstall', {pkg: a.pkg})]])
  ]);
}
/* menu Mulai: tahan 1 aplikasi = ditandai ✓, lalu ketuk aplikasi lain untuk menambah. Mouse: klik kanan = menu, Ctrl+klik = tandai */
function appTile(a, drag) {
  let pt = 'mouse';
  const b = btn('ico', e => { if (drag && (sel.size || e.ctrlKey || e.shiftKey)) toggleSel(a.pkg); else launch(a.pkg); }, appIcon(a), el('span', '', raw(a.name)));
  if (drag) { b.dataset.pkg = a.pkg; if (sel.has(a.pkg)) b.classList.add('mark'); b.addEventListener('pointerdown', e => { pt = e.pointerType; }, true); }
  hold(b, (x, y, ctx) => { if (drag && !(ctx && pt === 'mouse')) { if (!sel.has(a.pkg)) toggleSel(a.pkg, true); } else appMenu(a, x, y); });
  if (drag) dragToDesk(b, a);
  return b;
}
function toggleSel(pkg, on) {
  if (on === undefined) on = !sel.has(pkg);
  if (on) sel.add(pkg); else sel.delete(pkg);
  if (navigator.vibrate) try { navigator.vibrate(10); } catch (x) {}
  selPaint();
}
function selPaint() {
  for (const n of document.querySelectorAll('#start .ico[data-pkg]')) n.classList.toggle('mark', sel.has(n.dataset.pkg));
  if (startUI) startUI.head();
}
function selClear() { if (sel.size) { sel.clear(); selPaint(); } }
function selAll(list) {
  const every = list.length && list.every(a => sel.has(a.pkg));
  for (const a of list) if (every) sel.delete(a.pkg); else sel.add(a.pkg);
  selPaint();
}
addEventListener('keydown', e => { if (e.key === 'Escape') selClear(); });

/* susunan rapi: blok kolom demi kolom (atas ke bawah) mulai dari kotak tempat dilepas, melewati kotak yang sudah terisi */
function planBlock(keys, c0, r0, g, used) {
  const out = {}, n = keys.length, k = (c, r) => c + ',' + r;
  if (!n) return out;
  const rTop = n <= g.rows ? Math.min(r0, g.rows - n) : 0, need = Math.ceil(n / (g.rows - rTop));
  let i = 0;
  const put = (c, r) => { if (i < n && !used.has(k(c, r))) { out[keys[i++]] = {c, r}; used.add(k(c, r)); } };
  for (let c = Math.min(c0, Math.max(0, g.cols - need)); c < g.cols && i < n; c++) for (let r = rTop; r < g.rows && i < n; r++) put(c, r);
  for (let c = 0; c < g.cols && i < n; c++) for (let r = 0; r < g.rows && i < n; r++) put(c, r);
  return out;
}
function planFor(pkgs, c0, r0) {
  const g = iconGrid(), nodes = [...$('#icons').children].filter(n => n.dataset.key), cell = iconCells(nodes, g);
  const used = new Set(Object.values(cell).map(p => p.c + ',' + p.r));
  const add = pkgs.filter(p => !shortcuts.includes(p));
  return {g, cell, add, plan: planBlock(add.map(p => 'a:' + p), c0, r0, g, used)};
}

/* tumpukan ikon: semua ikon terpilih terbang berkumpul jadi satu tumpukan di jari, lalu pecah ke kotaknya masing-masing di desktop */
const FAN = [[0, 0, 0], [5, 3, -7], [-5, 5, 6], [8, -3, -4], [-7, -4, 5]], MAXG = 14;
const clampN = (v, lo, hi) => Math.max(lo, Math.min(hi, v));
function pileMake(pkgs, from, x, y) {
  const box = el('div', 'pile'), badge = el('div', 'pilecnt', raw(String(pkgs.length))), kids = [];
  box.style.transform = 'translate3d(' + x + 'px,' + y + 'px,0)';
  const tiles = new Map([...document.querySelectorAll('#start .ico[data-pkg]')].map(n => [n.dataset.pkg, n]));
  const first = from ? from.dataset.pkg : null;
  const order = [...(first ? [first] : []), ...pkgs.filter(p => p !== first).sort((p, q) => tiles.has(q) - tiles.has(p))].slice(0, MAXG);
  order.forEach((pkg, i) => {
    const a = app(pkg); if (!a) return;
    const tile = tiles.get(pkg), r = tile ? tile.getBoundingClientRect() : {left: x - 37, top: y - 33, width: 74, height: 66};
    const g = (tile || appTile(a)).cloneNode(true);
    g.className = 'ico pilegh'; g.removeAttribute('data-pkg'); g.style.width = r.width + 'px'; g.style.height = r.height + 'px';
    g.style.left = -r.width / 2 + 'px'; g.style.top = -r.height / 2 + 'px'; g.style.zIndex = 50 - i;
    const ox = r.left + r.width / 2 - x, oy = r.top + r.height / 2 - y;
    g.style.transform = 'translate(' + ox + 'px,' + oy + 'px)';
    box.append(g); kids.push({pkg, g, ox, oy, w: r.width});
  });
  box.append(badge); document.body.append(box);
  return {box, badge, kids, x, y};
}
function pileMove(p, x, y) { p.x = x; p.y = y; p.box.style.transform = 'translate3d(' + x + 'px,' + y + 'px,0)'; }
function pileGather(p) {                       // kumpul jadi satu tumpukan
  void p.box.offsetWidth;
  p.kids.forEach((k, i) => {
    const f = FAN[Math.min(i, 4)];
    k.g.style.transition = 'transform .3s cubic-bezier(.2,.9,.3,1.1) ' + i * 12 + 'ms, opacity .12s .26s';
    k.g.style.transform = 'translate(' + f[0] + 'px,' + f[1] + 'px) rotate(' + f[2] + 'deg) scale(' + (i ? 1 : 1.1) + ')';
    if (i >= 5) k.g.style.opacity = '0';
  });
  p.badge.classList.add('on');
}
function pileBack(p) {                         // batal: ikon menyebar kembali ke tempat asalnya
  p.badge.classList.remove('on');
  p.kids.forEach((k, i) => { k.g.style.opacity = '1'; k.g.style.transition = 'transform .3s cubic-bezier(.2,.9,.3,1)'; k.g.style.transform = 'translate(' + k.ox + 'px,' + k.oy + 'px)'; });
  setTimeout(() => p.box.remove(), 360);
}
function pileBurst(p, slotOf, done) {          // pecah: tiap ikon terbang ke kotaknya
  p.badge.classList.remove('on');
  let left = p.kids.length;
  if (!left) { p.box.remove(); done && done(); return; }
  p.kids.forEach((k, i) => {
    const s = slotOf(k.pkg), r = s && s.getBoundingClientRect(), dl = Math.min(i * 30, 360);
    const fin = () => {
      if (k.done) return; k.done = true; k.g.remove();
      if (s) { s.style.opacity = ''; s.classList.add('landed'); setTimeout(() => s.classList.remove('landed'), 500); }
      if (!--left) { p.box.remove(); done && done(); }
    };
    if (!r || !r.width) { k.g.style.opacity = '0'; setTimeout(fin, 200); return; }
    k.g.style.opacity = '1';
    k.g.style.transition = 'transform .42s cubic-bezier(.2,.9,.3,1.15) ' + dl + 'ms';
    k.g.style.transform = 'translate(' + (r.left + r.width / 2 - p.x) + 'px,' + (r.top + r.height / 2 - p.y) + 'px) scale(' + (r.width / k.w) + ')';
    setTimeout(fin, 420 + dl + 80);
  });
}
function dropGroup(p, pkgs, x, y, auto) {
  panels(); $('#start').classList.remove('dragaway');
  const box = $('#icons').getBoundingClientRect(), g0 = iconGrid();
  const c0 = auto ? 0 : clampN(Math.floor((x - box.left) / g0.w), 0, g0.cols - 1), r0 = auto ? 0 : clampN(Math.floor((y - box.top) / g0.h), 0, g0.rows - 1);
  const {add, plan, cell} = planFor(pkgs, c0, r0);
  if (add.length) {
    shortcuts = [...shortcuts, ...add]; store.set('shortcuts', shortcuts);
    iconPos = Object.assign({}, iconPos, cell, plan); store.set('iconPos', iconPos);   // posisi lama dikunci supaya tidak bergeser
  }
  drawDesk();
  const slots = {}; for (const c of $('#icons').children) if (c.dataset.pkg) slots[c.dataset.pkg] = c;
  for (const pk of pkgs) if (slots[pk]) slots[pk].style.opacity = '0';
  const reveal = () => { for (const pk of pkgs) if (slots[pk]) { slots[pk].style.opacity = ''; } };
  pileBurst(p, pk => slots[pk], () => { for (const pk of pkgs) if (slots[pk] && slots[pk].style.opacity === '0') { slots[pk].style.opacity = ''; slots[pk].classList.add('landed'); } reveal(); });
  setTimeout(reveal, 1800);
  toast(add.length ? tf('{0} aplikasi ditambahkan ke desktop', add.length) : 'Semua sudah ada di desktop');
}
function sendSel() {                           // tombol "Ke desktop" di menu Mulai
  const pkgs = apps.filter(a => sel.has(a.pkg)).map(a => a.pkg); if (!pkgs.length) return;
  const sr = $('#start').getBoundingClientRect(), x = sr.left + sr.width / 2, y = sr.top + sr.height / 2;
  const p = pileMake(pkgs, null, x, y);
  $('#start').classList.add('dragaway'); pileGather(p);
  setTimeout(() => dropGroup(p, pkgs, x, y, true), 440);
}

/* tahan sebentar lalu seret ikon dari menu Mulai: ikon mengikuti jari/kursor, lepas di desktop = jadi shortcut */
function dragToDesk(node, a) {
  let sx = 0, sy = 0, armed = false, drag = null, armT = 0, justDragged = false;
  const move = e => {
    if (!drag) {
      if (Math.hypot(e.clientX - sx, e.clientY - sy) < 10) return;
      if (!armed) { clearTimeout(armT); cleanup(); return; }       // gerak sebelum "ditahan": itu scroll biasa
      start(e);
    }
    drag.x = e.clientX; drag.y = e.clientY;
    if (drag.pile) { pileMove(drag.pile, drag.x, drag.y); preview(drag); } else place(drag.g, drag.x, drag.y, 1.18);
    if (e.cancelable) e.preventDefault();
  };
  /* pratinjau kotak tujuan untuk tumpukan */
  const clearPrev = d => { for (const c of d.cells || []) c.remove(); d.cells = []; };
  const preview = d => {
    if (d.y >= $('#bar').getBoundingClientRect().top - 4) { clearPrev(d); d.prev = ''; return; }
    const box = $('#icons').getBoundingClientRect(), g = iconGrid();
    const c0 = clampN(Math.floor((d.x - box.left) / g.w), 0, g.cols - 1), r0 = clampN(Math.floor((d.y - box.top) / g.h), 0, g.rows - 1), key = c0 + ',' + r0;
    if (d.prev === key) return; d.prev = key; clearPrev(d);
    const z = g.w / 76;
    d.cells = Object.values(planFor(d.grp, c0, r0).plan).slice(0, 60).map(p => {
      const c = el('div', 'dropcell'); c.style.width = 72 * z + 'px'; c.style.height = 66 * z + 'px'; c.style.left = p.c * g.w + 'px'; c.style.top = p.r * g.h + 'px';
      $('#icons').append(c); return c;
    });
  };
  const place = (g, x, y, k) => { g.style.transform = 'translate3d(' + (x - g.offsetWidth / 2) + 'px,' + (y - g.offsetHeight / 2) + 'px,0) scale(' + k + ')'; };
  const start = e => {
    const grp = sel.has(a.pkg) && sel.size > 1 ? apps.filter(x => sel.has(x.pkg)).map(x => x.pkg) : null;
    if (grp) {                                  // banyak aplikasi terpilih: kumpul jadi satu tumpukan
      const pile = pileMake(grp, node, e.clientX, e.clientY);
      drag = {pile, grp, x: e.clientX, y: e.clientY, prev: '', cells: [], lifted: [...document.querySelectorAll('#start .ico.mark')]};
      for (const n of drag.lifted) n.classList.add('lifted');
      $('#start').classList.add('dragaway'); $('#menu').style.display = 'none';
      pileGather(pile);
      if (navigator.vibrate) try { navigator.vibrate(15); } catch (x) {}
      return;
    }
    const r = node.getBoundingClientRect(), g = node.cloneNode(true);
    g.className = 'ico dragghost'; g.style.width = r.width + 'px'; g.style.height = r.height + 'px';
    document.body.append(g);
    drag = {g, x: e.clientX, y: e.clientY, from: r};
    node.classList.add('lifted'); $('#start').classList.add('dragaway'); $('#menu').style.display = 'none';
    place(g, e.clientX, e.clientY, 1);
    requestAnimationFrame(() => { g.classList.add('lift'); place(g, drag.x, drag.y, 1.18); setTimeout(() => g.classList.remove('lift'), 180); });
  };
  const fly = (g, rect, k, done) => {          // animasi terbang ke tujuan
    g.classList.remove('lift'); g.style.transition = 'transform .3s cubic-bezier(.2,.9,.3,1.15), opacity .3s';
    const x = rect.left + rect.width / 2, y = rect.top + rect.height / 2;
    g.style.transform = 'translate3d(' + (x - g.offsetWidth / 2) + 'px,' + (y - g.offsetHeight / 2) + 'px,0) scale(' + k + ')';
    let fin = false; const end = () => { if (fin) return; fin = true; done && done(); g.remove(); };
    g.addEventListener('transitionend', end); setTimeout(end, 420);
  };
  const up = e => {
    clearTimeout(armT);
    const d = drag; drag = null; cleanup();
    if (!d) return;
    justDragged = true; setTimeout(() => justDragged = false, 400);
    node.classList.remove('lifted'); $('#start').classList.remove('dragaway');
    const bar = $('#bar').getBoundingClientRect();
    if (d.pile) {                               // tumpukan dilepas
      for (const n of d.lifted) n.classList.remove('lifted');
      clearPrev(d);
      if (d.y >= bar.top - 4) { pileBack(d.pile); return; }      // di taskbar: batal
      dropGroup(d.pile, d.grp, d.x, d.y, false);
      return;
    }
    if (d.y >= bar.top - 4) {                   // dilepas di taskbar: batal, ikon kembali ke tempatnya
      fly(d.g, d.from, 1); return;
    }
    panels();
    sel.clear();
    if (!shortcuts.includes(a.pkg)) { shortcuts = [...shortcuts, a.pkg]; store.set('shortcuts', shortcuts); }
    drawDesk();
    const slot = [...$('#icons').children].find(c => c.dataset.pkg === a.pkg) || $('#icons').lastElementChild;
    if (!slot) { d.g.remove(); return; }
    slot.style.opacity = '0';
    fly(d.g, slot.getBoundingClientRect(), 1, () => { slot.style.opacity = ''; slot.classList.add('landed'); setTimeout(() => slot.classList.remove('landed'), 500); });
  };
  const tm = e => { if (drag || armed) { if (e.cancelable) e.preventDefault(); } };
  const cleanup = () => {
    armed = false;
    document.removeEventListener('pointermove', move, true);
    document.removeEventListener('pointerup', up, true);
    document.removeEventListener('pointercancel', up, true);
    document.removeEventListener('touchmove', tm, true);
    node.classList.remove('armed');
  };
  node.addEventListener('pointerdown', e => {
    if (e.button !== 0 || drag) return;
    sx = e.clientX; sy = e.clientY; armed = e.pointerType === 'mouse';
    clearTimeout(armT);
    if (!armed) armT = setTimeout(() => { armed = true; node.classList.add('armed'); }, 220);
    document.addEventListener('pointermove', move, true);
    document.addEventListener('pointerup', up, true);
    document.addEventListener('pointercancel', up, true);
    document.addEventListener('touchmove', tm, {capture: true, passive: false});
  });
  node.addEventListener('click', e => { if (justDragged) { e.stopImmediatePropagation(); e.preventDefault(); } }, true);
}

/* ---------- desktop ---------- */
const PLACES = [['internal','Penyimpanan','drive'],['kali','Kali (root)','term'],['kalifs','Sistem Kali','term'],['download','Unduhan','down'],['pictures','Foto','image'],['camera','Kamera (DCIM)','image'],['video','Video','video'],['music','Musik','music'],['documents','Dokumen','file'],['sdcard','Kartu SD','drive']];
let iconPos = store.get('iconPos', {});
function drawDesk() {
  const sys = (key, icon, name, fn) => { let last = 0;
    const b = btn('ico', () => { const n = Date.now(); if (n - last < 600) return; last = n; fn(); }, HD[icon] ? hdIcon(icon) : svg(icon, 'pic'), el('span', '', name)); b.dataset.key = key; dragOnDesk(b, key === 's:shot' ? (x, y) => menu(x, y, [['Atur tangkap layar', shotOpen]]) : undefined); return b; };
  $('#icons').replaceChildren(
    sys('s:set', 'set', 'Setelan', settings),
    sys('s:pc', 'pc', 'Komputer Ini', () => explorer('pc:')),
    sys('s:trash', 'trash0', 'Tempat Sampah', () => explorer('trash:')),
    sys('s:term', 'term', 'Terminal Kali', () => termOpen()),
    sys('s:data', 'down', 'Data Tambahan', () => dataOpen()),
    sys('s:panel', 'panel', 'Admin Panel', () => panelOpen()),
    ...(store.get('cfInstalled', false) ? [sys('s:cf', 'cf', 'Cloudflared', () => cfOpen())] : []),
    sys('s:cache', 'shield', 'Keamanan', () => secOpen()),
    sys('s:tm', 'chip', 'Task Manager', taskManagerOpen),
    sys('s:cal', 'calendar', 'Kalender', calOpen),
    sys('s:clock', 'clock', 'Jam', clockOpen),
    sys('s:cam', 'cam', 'Kamera', cameraOpen),
    sys('s:shot', 'shot', 'Tangkap layar', shotIcon),
    sys('s:clean', 'broom', 'Pembersih', cleanOpen),
    ...(store.get('adbInstalled', false) ? [sys('s:adb', 'adb', 'ADB', () => adbOpen())] : []),
    ...(store.get('nrInstalled', false) ? [sys('s:nr', 'nrouter', '9Router', () => nrOpen())] : []),
    sys('s:rec', 'rec', 'Rekam layar', recOpen),
    sys('s:sms', 'sms', 'Pesan', smsOpen),
    ...shortcuts.map(app).filter(Boolean).map(a => { const n = appTile(a); n.dataset.pkg = a.pkg; n.dataset.key = 'a:' + a.pkg; dragOnDesk(n, (x, y) => appMenu(a, x, y)); return n; }));
  layoutIcons(); trashIcon();
}
/* ikon desktop memakai kotak (grid): tiap ikon punya sel {c: kolom, r: baris}. Yang belum punya sel mengisi sel kosong dari kiri atas ke bawah, lalu kolom berikutnya */
function iconGrid() {
  const box = $('#icons'), z = parseFloat(getComputedStyle(document.documentElement).getPropertyValue('--isz')) || 1;
  const w = (72 + 4) * z, h = (66 + 4) * z;
  const W = box.clientWidth || innerWidth - 16, H = box.clientHeight || innerHeight - 60;
  return {w, h, cols: Math.max(1, Math.floor((W + 4 * z) / w)), rows: Math.max(1, Math.floor((H + 4 * z) / h))};
}
function iconCells(nodes, g) {
  const used = new Set(), cell = {}, k = (c, r) => c + ',' + r;
  for (const n of nodes) {
    const p = iconPos[n.dataset.key];
    if (p && p.c < g.cols && p.r < g.rows && !used.has(k(p.c, p.r))) { cell[n.dataset.key] = {c: p.c, r: p.r}; used.add(k(p.c, p.r)); }
  }
  let i = 0;
  for (const n of nodes) {
    if (cell[n.dataset.key]) continue;
    let c, r; do { c = Math.floor(i / g.rows); r = i % g.rows; i++; } while (used.has(k(c, r)));
    cell[n.dataset.key] = {c, r}; used.add(k(c, r));
  }
  return cell;
}
function layoutIcons() {
  const nodes = [...$('#icons').children].filter(n => n.dataset.key); if (!nodes.length) return;
  const g = iconGrid(), cell = iconCells(nodes, g);
  for (const n of nodes) { const p = cell[n.dataset.key]; n.style.left = p.c * g.w + 'px'; n.style.top = p.r * g.h + 'px'; }
}
addEventListener('resize', () => layoutIcons());
/* tahan ikon sebentar: ikon terangkat dan mengikuti jari, lepas di kotak mana saja untuk memindahkannya. Kalau kotaknya terisi, kedua ikon bertukar tempat.
   Tahan lalu lepas tanpa bergeser = menu ikon (untuk aplikasi). Mouse: langsung seret. */
function dragOnDesk(node, onMenu) {
  let sx = 0, sy = 0, armed = false, touchArmed = false, drag = null, armT = 0, justDragged = false, ghost = null;
  const nodes = () => [...$('#icons').children].filter(n => n.dataset.key);
  const move = e => {
    if (!drag) {
      if (Math.hypot(e.clientX - sx, e.clientY - sy) < 8) return;
      if (!armed) { clearTimeout(armT); cleanup(); return; }       // gerak sebelum \"ditahan\": bukan seret
      begin();
    }
    drag.dx = e.clientX - sx; drag.dy = e.clientY - sy;
    node.style.transform = 'translate3d(' + drag.dx + 'px,' + drag.dy + 'px,0) scale(1.16)';
    const t = target(drag); ghost.style.left = t.c * drag.g.w + 'px'; ghost.style.top = t.r * drag.g.h + 'px';
    const hot = !!overTrash(drag, t); if (hot !== drag.hot) { drag.hot = hot; ghost.classList.toggle('trashy', hot); trashHot(hot); }
    if (e.cancelable) e.preventDefault();
  };
  const target = d => {
    const g = d.g, cx = d.left + node.offsetWidth / 2 + d.dx, cy = d.top + node.offsetHeight / 2 + d.dy;
    return {c: Math.max(0, Math.min(g.cols - 1, Math.floor(cx / g.w))), r: Math.max(0, Math.min(g.rows - 1, Math.floor(cy / g.h)))};
  };
  /* ikon Tempat Sampah di kotak tujuan (dan yang diseret bukan Tempat Sampah itu sendiri): dijatuhkan ke sana = dibuang, tidak bertukar tempat */
  const overTrash = (d, t) => node.dataset.key === 's:trash' ? null : d.all.find(n => n.dataset.key === 's:trash' && d.cell[n.dataset.key].c === t.c && d.cell[n.dataset.key].r === t.r);
  const begin = () => {
    $('#menu').style.display = 'none';
    const g = iconGrid(), all = nodes(), cell = iconCells(all, g);
    drag = {g, all, cell, left: node.offsetLeft, top: node.offsetTop, dx: 0, dy: 0};
    ghost = el('div', 'dropcell'); ghost.style.width = node.offsetWidth + 'px'; ghost.style.height = node.offsetHeight + 'px';
    $('#icons').append(ghost);
    node.classList.add('dragging'); node.classList.remove('pick');
    if (navigator.vibrate) try { navigator.vibrate(12); } catch (x) {}
  };
  const up = e => {
    clearTimeout(armT);
    const d = drag, wasTouchArmed = touchArmed; cleanup();
    if (!d) {
      if (wasTouchArmed && e.type === 'pointerup') { suppress(); if (onMenu) onMenu(e.clientX, e.clientY); }   // tahan lalu lepas: menu
      return;
    }
    suppress();
    let t = target(d); const key = node.dataset.key, mine = d.cell[key];
    let other = d.all.find(n => n !== node && d.cell[n.dataset.key].c === t.c && d.cell[n.dataset.key].r === t.r);
    if (d.hot) trashHot(false);
    const bin = overTrash(d, t);
    if (bin) {
      const pkg = node.dataset.pkg, a = pkg && app(pkg);
      if (a) {                                     // aplikasi di desktop: masuk Tempat Sampah (bisa dipulihkan)
        ghost.remove(); ghost = null;
        node.classList.remove('dragging'); node.style.transition = 'transform .26s ease-in, opacity .26s'; 
        node.style.transform = 'translate3d(' + (bin.offsetLeft - node.offsetLeft) + 'px,' + (bin.offsetTop - node.offsetTop) + 'px,0) scale(.2)'; node.style.opacity = '0';
        bin.classList.add('bump');
        deskTrash = [...deskTrash.filter(x => x.pkg !== pkg), {pkg, name: a.name, t: Date.now()}];
        shortcuts = shortcuts.filter(p => p !== pkg); store.set('shortcuts', shortcuts);
        sfx('done'); toast(tf('{0} dipindahkan ke Tempat Sampah', a.name));
        setTimeout(() => { saveDeskTrash(); drawDesk(); }, 280);
        return;
      }
      toast('Ikon sistem tidak bisa dihapus');     // Setelan, Komputer Ini, Terminal Kali: kembali ke tempat semula
      t = mine; other = null;
    }
    const next = {}; for (const n of d.all) next[n.dataset.key] = d.cell[n.dataset.key];
    next[key] = t; if (other) next[other.dataset.key] = mine;
    iconPos = Object.assign({}, iconPos, next); store.set('iconPos', iconPos);
    ghost.remove(); ghost = null;
    const vx = d.left + d.dx, vy = d.top + d.dy, tx = t.c * d.g.w, ty = t.r * d.g.h;
    node.classList.remove('dragging');
    node.style.left = tx + 'px'; node.style.top = ty + 'px';
    node.style.transition = 'none'; node.style.transform = 'translate3d(' + (vx - tx) + 'px,' + (vy - ty) + 'px,0) scale(1.16)';
    void node.offsetWidth;
    node.style.transition = 'transform .22s cubic-bezier(.2,.9,.3,1.2)'; node.style.transform = '';
    setTimeout(() => { node.style.transition = ''; }, 260);
    if (other) {
      other.style.transition = 'left .22s ease, top .22s ease'; other.style.left = mine.c * d.g.w + 'px'; other.style.top = mine.r * d.g.h + 'px';
      setTimeout(() => { other.style.transition = ''; }, 260);
    }
  };
  const suppress = () => { justDragged = true; setTimeout(() => justDragged = false, 400); };
  const tm = e => { if (drag || armed) { if (e.cancelable) e.preventDefault(); } };
  const cleanup = () => {
    armed = false; touchArmed = false; drag = null; hold.block = false;
    node.classList.remove('pick');
    document.removeEventListener('pointermove', move, true);
    document.removeEventListener('pointerup', up, true);
    document.removeEventListener('pointercancel', up, true);
    document.removeEventListener('touchmove', tm, true);
  };
  node.addEventListener('pointerdown', e => {
    if (e.button !== 0 || drag) return;
    sx = e.clientX; sy = e.clientY; armed = e.pointerType === 'mouse'; touchArmed = false;
    clearTimeout(armT);
    if (!armed) armT = setTimeout(() => { armed = true; touchArmed = true; hold.block = true; node.classList.add('pick'); if (navigator.vibrate) try { navigator.vibrate(8); } catch (x) {} }, 230);
    document.addEventListener('pointermove', move, true);
    document.addEventListener('pointerup', up, true);
    document.addEventListener('pointercancel', up, true);
    document.addEventListener('touchmove', tm, {capture: true, passive: false});
  });
  node.addEventListener('click', e => { if (justDragged) { e.stopImmediatePropagation(); e.preventDefault(); } }, true);
}
hold($('#icons'), (x, y) => menu(x, y, [
  ['Segarkan', refreshAll], ['Buka File Explorer', () => explorer('pc:')], ['Catatan baru', () => notepad(null)],
  ['Rapikan ikon', () => { iconPos = {}; store.set('iconPos', iconPos); layoutIcons(); }],
  ['Setelan', settings], ['Layar mati', sleepNow], ['Pengaturan HP', () => run('settings', {})]
]), e => e.target.closest('.ico'));

/* ---------- widget di desktop: seret dari panel Widget ke desktop, geser lagi untuk memindah, klik kanan / tahan-lepas untuk menu ---------- */
const WTYPES = {
  clock: {name: 'Jam', icon: 'clock', w: 190}, weather: {name: 'Cuaca', icon: 'cloud', w: 240}, battery: {name: 'Baterai', icon: 'battery', w: 170},
  storage: {name: 'Penyimpanan', icon: 'drive', w: 200}, calendar: {name: 'Kalender', icon: 'calendar', w: 220}, notes: {name: 'Catatan', icon: 'note', w: 220},
  music: {name: 'Pemutar media', icon: 'music', w: 250, h: 140}, msgs: {name: 'Pesan', icon: 'chat', w: 260, h: 230},
  greet: {name: 'Sapaan', icon: 'sun', w: 230}, stopwatch: {name: 'Stopwatch', icon: 'clock', w: 210}, timer: {name: 'Timer', icon: 'timer', w: 210},
  todo: {name: 'Daftar tugas', icon: 'todo', w: 230}, world: {name: 'Jam dunia', icon: 'globe', w: 210}, calc: {name: 'Kalkulator', icon: 'calc', w: 200},
  net: {name: 'Jaringan', icon: 'wifi', w: 200}, device: {name: 'Info perangkat', icon: 'chip', w: 220}, prog: {name: 'Progres waktu', icon: 'refresh', w: 210},
  apps: {name: 'Pintasan', icon: 'grid', w: 240}
};
let dwidgets = store.get('dwidgets', []);
const LIVE = new WeakMap();                         // keadaan widget yang tidak ikut disimpan (timer, fungsi segarkan)
const dwSave = () => store.set('dwidgets', dwidgets);
const dwNodeOf = w => document.querySelector('.dwgt[data-id="' + w.id + '"]');
const WX = c => c === 0 ? ['Cerah', '☀️'] : c === 1 ? ['Cerah berawan', '🌤️'] : c === 2 ? ['Berawan sebagian', '⛅'] : c === 3 ? ['Mendung', '☁️'] : c === 45 || c === 48 ? ['Berkabut', '🌫️']
  : c >= 51 && c <= 57 ? ['Gerimis', '🌦️'] : c >= 61 && c <= 67 || c >= 80 && c <= 82 ? [c >= 65 || c === 82 ? 'Hujan deras' : 'Hujan', '🌧️'] : c >= 71 && c <= 77 || c === 85 || c === 86 ? ['Salju', '❄️'] : c >= 95 ? ['Badai petir', '⛈️'] : ['Mendung', '☁️'];
async function getJson(u) { const r = await native('httpJson', {url: u}); return typeof r === 'string' ? JSON.parse(r) : r; }
function wxCity(w) {
  ask('Nama kota', (w.cfg && w.cfg.city) || '', async name => {
    name = (name || '').trim(); if (!name) return;
    try {
      const r = await getJson('https://geocoding-api.open-meteo.com/v1/search?count=1&language=' + LANG + '&name=' + encodeURIComponent(name)), g = r.results && r.results[0];
      if (!g) return toast('Kota tidak ditemukan');
      w.cfg = {city: name, label: g.name + (g.admin1 && g.admin1 !== g.name ? ', ' + g.admin1 : ''), lat: g.latitude, lon: g.longitude};
      dwSave(); wxLoad(w, true);
    } catch (e) { toast('Tidak ada koneksi internet'); }
  });
}
async function wxLoad(w, force) {
  const c = w.cfg || {}; if (!c.lat) return;
  if (!force && c.cache && Date.now() - c.cache.t < 30 * 60000) return;
  if (wxLoad.busy === w.id + c.lat) return; wxLoad.busy = w.id + c.lat;
  try {
    const d = await getJson('https://api.open-meteo.com/v1/forecast?latitude=' + c.lat + '&longitude=' + c.lon + '&timezone=auto&forecast_days=4' +
      '&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,wind_speed_10m&daily=weather_code,temperature_2m_max,temperature_2m_min');
    c.cache = {t: Date.now(), d}; c.err = '';
  } catch (e) { c.err = 'Tidak ada koneksi internet'; }
  wxLoad.busy = null; dwSave();
  const n = dwNodeOf(w); if (n) dwRender(n, w);
}
function dwRender(n, w, first) {
  const now = new Date(), c = w.cfg || (w.cfg = {});
  if (w.type === 'clock') n.replaceChildren(el('div', 'dw-big', fmtTime(now)), el('div', 'dw-sub', raw(now.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long'}))));
  else if (w.type === 'battery') {
    const bar = el('i'); bar.style.width = (stat.battery ?? 0) + '%';
    n.replaceChildren(el('div', 'dw-sub', 'Baterai'), el('div', 'dw-big', raw((stat.battery ?? '?') + '%')), el('div', 'meter', bar), el('div', 'dw-sub', stat.charging ? 'Mengisi daya' : ''));
  } else if (w.type === 'storage') {
    const bar = el('i'), used = stat.total ? 100 - stat.free / stat.total * 100 : 0; bar.style.width = used + '%';
    n.replaceChildren(el('div', 'dw-sub', 'Penyimpanan'), el('div', 'dw-big', raw(Math.round(used) + '%')), el('div', 'meter', bar), el('div', 'dw-sub', tf('{0} kosong dari {1}', size(stat.free || 0), size(stat.total || 0))));
  } else if (w.type === 'calendar') {
    const y = now.getFullYear(), m = now.getMonth(), first1 = new Date(y, m, 1).getDay(), days = new Date(y, m + 1, 0).getDate(), g = el('div', 'dwcal');
    for (const d of WEEK[LANG]) g.append(el('b', '', raw(d)));
    for (let i = 0; i < first1; i++) g.append(el('i'));
    for (let d = 1; d <= days; d++) g.append(el('i', d === now.getDate() ? 'today' : '', raw(String(d))));
    n.replaceChildren(el('div', 'dw-sub', raw(now.toLocaleDateString(LOCALES[LANG], {month: 'long', year: 'numeric'}))), g);
  } else if (w.type === 'notes') {
    if (!first) return;
    const ta = el('textarea'); ta.rows = 5; ta.placeholder = t('Ketik catatan…'); ta.value = c.text || '';
    ta.oninput = () => { clearTimeout(ta.t); ta.t = setTimeout(() => { c.text = ta.value; dwSave(); }, 400); };
    n.replaceChildren(el('div', 'dw-sub', 'Catatan'), ta);
  } else if (w.type === 'weather') {
    const d = c.cache && c.cache.d;
    if (!c.city) return n.replaceChildren(el('div', 'dw-sub', 'Cuaca'), btn('primary', () => wxCity(w), 'Atur kota'));
    if (!d) return n.replaceChildren(el('div', 'dw-sub', raw(c.label || c.city)), el('div', 'dw-sub', c.err ? c.err : 'Memuat…'));
    const cur = d.current, [txt, ico] = WX(cur.weather_code);
    const row = el('div', 'dwfc');
    d.daily.time.slice(1, 4).forEach((day, i) => row.append(el('div', '', el('span', '', raw(new Date(day + 'T12:00').toLocaleDateString(LOCALES[LANG], {weekday: 'short'}))),
      raw(WX(d.daily.weather_code[i + 1])[1]), el('em', '', raw(Math.round(d.daily.temperature_2m_max[i + 1]) + '°/' + Math.round(d.daily.temperature_2m_min[i + 1]) + '°')))));
    n.replaceChildren(el('div', 'dw-sub', raw(c.label || c.city)),
      el('div', 'dwnow', el('span', 'dw-big', raw(Math.round(cur.temperature_2m) + '°')), el('span', 'dwico', raw(ico))),
      el('div', '', txt),
      el('div', 'dw-sub', raw(t('Terasa') + ' ' + Math.round(cur.apparent_temperature) + '° · ' + t('Lembap') + ' ' + cur.relative_humidity_2m + '% · ' + t('Angin') + ' ' + Math.round(cur.wind_speed_10m) + ' km/j')), row);
  } else dwRender2(n, w, first, c, now);
}
const swFmt = v => { const s = Math.floor(v / 1000); return p2(Math.floor(s / 60)) + ':' + p2(s % 60) + '.' + Math.floor(v % 1000 / 100); };
const tmFmt = v => { const s = Math.max(0, Math.ceil(v / 1000)); return p2(Math.floor(s / 60)) + ':' + p2(s % 60); };
const dwBtns = (...b) => el('div', 'dwbtns', ...b);
const dwRow = (k, v) => el('div', 'dwrow', el('span', '', k), el('em', '', v));
function dwRender2(n, w, first, c, now) {
  const ty = w.type;
  if (ty === 'stopwatch') {
    if (!first) return;
    const disp = el('div', 'dw-big', ''), laps = el('div', 'dwlist');
    const ms = () => (c.acc || 0) + (c.run ? Date.now() - c.run : 0);
    const go = btn('primary', () => { if (c.run) { c.acc = ms(); c.run = 0; } else c.run = Date.now(); dwSave(); paint(); }, '');
    const lap = btn('', () => { if (c.run) c.laps = [ms()].concat(c.laps || []).slice(0, 8); else { c.acc = 0; c.laps = []; } dwSave(); paint(); }, '');
    const paint = () => {
      disp.textContent = swFmt(ms());
      go.textContent = t(c.run ? 'Jeda' : c.acc ? 'Lanjut' : 'Mulai');
      lap.textContent = t(c.run ? 'Putaran' : 'Atur ulang');
      const L = c.laps || [];
      laps.replaceChildren(...L.map((v, i) => dwRow(raw('#' + (L.length - i)), raw(swFmt(v)))));
    };
    paint();
    const iv = setInterval(() => { if (!n.isConnected) return clearInterval(iv); if (c.run) disp.textContent = swFmt(ms()); }, 100);
    n.replaceChildren(el('div', 'dw-sub', 'Stopwatch'), disp, dwBtns(go, lap), laps);
  } else if (ty === 'timer') {
    if (!first) return;
    const disp = el('div', 'dw-big', '');
    const left = () => c.end ? Math.max(0, c.end - Date.now()) : c.left != null ? c.left : (c.dur || 300000);
    const start = ms => { c.dur = ms; c.end = Date.now() + ms; c.left = null; dwSave(); paint(); };
    const tog = btn('primary', () => {
      if (c.end) { c.left = left(); c.end = 0; } else { c.end = Date.now() + (left() || c.dur || 300000); c.left = null; }
      dwSave(); paint();
    }, '');
    const rst = btn('', () => { c.end = 0; c.left = null; dwSave(); paint(); }, 'Atur ulang');
    const paint = () => { disp.textContent = tmFmt(left()); tog.textContent = t(c.end ? 'Jeda' : c.left != null ? 'Lanjut' : 'Mulai'); };
    paint();
    const iv = setInterval(() => { if (!n.isConnected) return clearInterval(iv); disp.textContent = tmFmt(left()); if (!c.end) paint(); }, 250);
    n.replaceChildren(el('div', 'dw-sub', 'Timer'), disp, dwBtns(tog, rst), dwBtns(...[1, 5, 10, 15, 30].map(m => btn('', () => start(m * 60000), raw(m + 'm')))));
  } else if (ty === 'todo') {
    if (!first) return;
    const items = c.items || (c.items = []), list = el('div', 'dwlist'), input = el('input'); input.placeholder = t('Tambah tugas…');
    const paint = () => list.replaceChildren(...(items.length ? items.map(it => el('div', 'dwrow todo' + (it.d ? ' done' : ''),
      btn('', () => { it.d = !it.d; dwSave(); paint(); }, it.d ? '☑' : '☐'), el('span', '', raw(it.t)),
      btn('', () => { items.splice(items.indexOf(it), 1); dwSave(); paint(); }, '✕'))) : [el('div', 'dw-sub', 'Belum ada tugas')]));
    const add = () => { const v = input.value.trim(); if (!v) return; items.unshift({t: v, d: false}); input.value = ''; dwSave(); paint(); };
    input.onkeydown = e => { if (e.key === 'Enter') add(); };
    paint();
    n.replaceChildren(el('div', 'dw-sub', 'Daftar tugas'), el('div', 'dwadd', input, btn('', add, '+')), list);
  } else if (ty === 'world') {
    const Z = [['Jakarta', 'Asia/Jakarta'], ['Tokyo', 'Asia/Tokyo'], ['London', 'Europe/London'], ['New York', 'America/New_York']], h12 = store.get('time12', false);
    n.replaceChildren(el('div', 'dw-sub', 'Jam dunia'), ...Z.map(([name, tz]) => {
      let s = ''; try { s = now.toLocaleTimeString(LOCALES[LANG], {timeZone: tz, hour: '2-digit', minute: '2-digit', hour12: h12}); } catch (e) {}
      return dwRow(raw(name), raw(s));
    }));
  } else if (ty === 'calc') {
    if (!first) return;
    let cur = '0', acc = null, op = null, fresh = false;
    const disp = el('div', 'dwcd', '0'), val = () => parseFloat(cur);
    const fmt = v => isFinite(v) ? String(+v.toPrecision(10)) : 'Error';
    const calc = (x, y, o) => o === '+' ? x + y : o === '−' ? x - y : o === '×' ? x * y : o === '÷' ? x / y : y;
    const press = k => {
      if (/^\d$/.test(k)) { cur = fresh || cur === '0' || cur === 'Error' ? k : cur + k; fresh = false; }
      else if (k === '.') { if (fresh || cur === 'Error') { cur = '0.'; fresh = false; } else if (!cur.includes('.')) cur += '.'; }
      else if (k === 'C') { cur = '0'; acc = null; op = null; fresh = false; }
      else if (k === '⌫') cur = cur.length > 1 && cur !== 'Error' ? cur.slice(0, -1) : '0';
      else if (k === '±') { if (cur !== '0' && cur !== 'Error') cur = cur[0] === '-' ? cur.slice(1) : '-' + cur; }
      else if (k === '%') { cur = fmt(val() / 100); fresh = true; }
      else {
        if (op && !fresh) cur = fmt(calc(acc, val(), op));
        if (k === '=') { acc = null; op = null; } else { acc = parseFloat(cur); op = k; }
        fresh = true;
      }
      disp.textContent = cur;
    };
    const K = ['C', '±', '%', '÷', '7', '8', '9', '×', '4', '5', '6', '−', '1', '2', '3', '+', '0', '.', '⌫', '='];
    n.replaceChildren(disp, el('div', 'dwcalc', ...K.map(k => btn(/[÷×−+=]/.test(k) ? 'op' : '', () => press(k), raw(k)))));
  } else if (ty === 'net') {
    const cn = navigator.connection || {}, rows = [['Wi-Fi', stat.wifi ? 'Terhubung' : 'Mati'], ['Data seluler', stat.data ? 'Aktif' : 'Mati'], ['Mode pesawat', stat.plane ? 'Aktif' : 'Mati']];
    if (cn.effectiveType) rows.push(['Jenis', String(cn.effectiveType).toUpperCase()]);
    if (cn.downlink) rows.push(['Kecepatan', cn.downlink + ' Mb/s']);
    if (cn.rtt != null) rows.push(['Latensi', cn.rtt + ' ms']);
    n.replaceChildren(el('div', 'dw-sub', 'Jaringan'), ...rows.map(([k, v]) => dwRow(k, v)));
  } else if (ty === 'device') {
    const dpr = window.devicePixelRatio || 1, rows = [
      ['Memori', navigator.deviceMemory ? '≥ ' + navigator.deviceMemory + ' GB' : '-'], ['Prosesor', (navigator.hardwareConcurrency || '-') + ' inti'],
      ['Layar', Math.round(screen.width * dpr) + '×' + Math.round(screen.height * dpr)], ['Bahasa', navigator.language || '-'], ['Baterai', (stat.battery ?? '?') + '%']];
    if (gpuName()) rows.splice(2, 0, ['GPU', gpuName()]);
    n.replaceChildren(el('div', 'dw-sub', 'Info perangkat'), ...rows.map(([k, v]) => dwRow(k, raw(String(v)))));
  } else if (ty === 'greet') {
    const h = now.getHours(), g = h < 11 ? 'Selamat pagi' : h < 15 ? 'Selamat siang' : h < 18 ? 'Selamat sore' : 'Selamat malam', ic = h < 11 ? '🌅' : h < 15 ? '☀️' : h < 18 ? '🌇' : '🌙';
    n.replaceChildren(el('div', 'dwnow', el('span', 'dw-big', raw(fmtTime(now))), el('span', 'dwico', raw(ic))),
      el('div', '', t(g) + ', ', raw(userName())), el('div', 'dw-sub', raw(now.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long'}))));
  } else if (ty === 'prog') {
    const Y = now.getFullYear(), M = now.getMonth(), D = now.getDate(), d0 = new Date(Y, M, D);
    const row = (k, p) => { const b = el('i'); b.style.width = Math.round(p * 100) + '%'; return el('div', 'dwprog', dwRow(k, raw(Math.round(p * 100) + '%')), el('div', 'meter', b)); };
    n.replaceChildren(el('div', 'dw-sub', 'Progres waktu'), row('Hari ini', (now - d0) / 86400000),
      row('Bulan ini', (now - new Date(Y, M, 1)) / (new Date(Y, M + 1, 1) - new Date(Y, M, 1))), row('Tahun ini', (now - new Date(Y, 0, 1)) / (new Date(Y + 1, 0, 1) - new Date(Y, 0, 1))));
  } else if (ty === 'apps') {
    const list = pins.map(app).filter(Boolean).slice(0, 8);
    n.replaceChildren(el('div', 'dw-sub', 'Pintasan'), list.length ? el('div', 'dwsc', ...list.map(a => { const b = btn('', () => launch(a.pkg), appIcon(a), el('span', '', raw(a.name))); b.title = a.name; return b; })) : el('div', 'dw-sub', 'Belum ada aplikasi disematkan'));
  } else if (ty === 'music') {
    if (!first) return;
    const active = el('div', 'dw-sub', 'Memuat…');
    const art = el('img', 'dwart'); art.alt = ''; art.style.display = 'none';
    art.onerror = () => { art.style.display = 'none'; };
    art.onload = () => art.classList.toggle('wide', art.naturalWidth > art.naturalHeight * 1.3);   // thumbnail video 16:9
    const track = el('b', 'dwtitle', raw('-'));
    const artist = el('div', 'dwartist', ''); artist.style.display = 'none';
    const album = el('div', 'dwalbum', ''); album.style.display = 'none';
    const pos = el('div', 'dwpos', ''); pos.style.display = 'none';
    const byApp = el('div', 'dw-sub', '');
    const toggle = btn('primary', () => native('mediaKey', {key: 'play_pause'}).catch(() => {}), svg('play'));
    const keys = [btn('', () => native('mediaKey', {key: 'prev'}).catch(() => {}), svg('prev')),
      toggle,
      btn('', () => native('mediaKey', {key: 'next'}).catch(() => {}), svg('next'))];
    let lastArt = '', lastTitle = '', seqNo = 0;
    const refresh = async () => {
      const my = ++seqNo;
      let info = {};
      try { const r = await native('mediaInfo'); if (r && typeof r === 'object') info = r; } catch (e) {}
      if (my !== seqNo) return;                     // jawaban lama: jangan menimpa yang lebih baru
      const on = !!info.playing;
      let title = info.title || '';
      let appName = info.pkg ? ((app(info.pkg) || {}).name || info.pkg) : '';
      if (!title) {
        const sources = ['com.google.android.youtube', 'com.google.android.apps.youtube.music', 'com.spotify.music'];
        for (const pkg of sources) {
          const n = nhist.find(x => x.pkg === pkg && x.title && x.text);
          if (n) { title = n.text; appName = appName || (app(pkg) || {}).name || pkg; break; }
        }
      }
      if (title) lastTitle = title; else if (!on) lastTitle = '';
      title = title || lastTitle;
      active.textContent = on ? 'Sedang diputar' : 'Tidak ada yang diputar';
      track.textContent = title || info.artist || appName || '-';
      const artistTxt = info.artist && info.artist !== title ? info.artist : '';
      artist.textContent = artistTxt; artist.style.display = artistTxt ? '' : 'none';
      album.textContent = info.album || ''; album.style.display = info.album ? '' : 'none';
      if (info.duration > 0) { pos.textContent = tmFmt(info.position || 0) + ' / ' + tmFmt(info.duration); pos.style.display = ''; }
      else pos.style.display = 'none';
      const src = info.art || (info.pkg ? url('icon', {pkg: info.pkg}) : '');
      if (src) { if (src !== lastArt) { art.src = src; lastArt = src; } art.style.display = ''; }
      else { art.style.display = 'none'; lastArt = ''; }
      byApp.textContent = [appName, on ? '' : 'Kontrol: putar / jeda, lagu sebelumnya & berikutnya'].filter(Boolean).join(' · ');
      toggle.replaceChildren(svg(on ? 'pause' : 'play'));
      toggle.title = t(on ? 'Jeda' : 'Putar');
    };
    let live = LIVE.get(w); if (!live) { live = {}; LIVE.set(w, live); }
    live.refresh = refresh;
    refresh();
    n.replaceChildren(el('div', 'dw-sub', 'Pemutar media'), el('div', 'dwmedia', art,
      el('div', 'dwmetatxt', track, artist, album, pos)), active, byApp, dwBtns(...keys));
    if (!live.iv) live.iv = setInterval(() => { if (!n.isConnected || !live.refresh) return clearInterval(live.iv); live.refresh(); }, 3000);
  } else if (ty === 'msgs') {
    if (!first) return;
    const targets = ['com.whatsapp', 'com.whatsapp.w4b', 'org.telegram.messenger', 'org.telegram.messenger.web', 'com.instagram.android', 'com.facebook.katana', 'com.facebook.orca'];
    const list = nhist.filter(x => targets.includes(x.pkg)).slice(0, 5);
    const rows = list.length ? list.map(x => {
      const a = app(x.pkg), b = btn('dwmsg', () => {
          if (x.id && window.Native) native('notifOpen', {id: x.id}).then(r => { if (r !== 'ok') launch(x.pkg); }).catch(() => launch(x.pkg));
          else launch(x.pkg);
        },
        a ? appIcon(a, 'pic') : el('div', 'sys', '💬'),
        el('div', '', el('b', '', raw(x.title || (a ? a.name : x.pkg))), el('span', '', raw(x.text || ''))),
        el('em', '', raw(nAgo(x.t))));
      return b;
    }) : [el('div', 'dw-sub', 'Belum ada pesan. Izinkan Aksesibilitas agar notifikasi pesan muncul di launcher.')];
    n.replaceChildren(el('div', 'dw-sub', 'Pesan terakhir'), el('div', 'dwmsgs', ...rows));
  }
}
setInterval(() => {
  for (const w of dwidgets) if (w.type === 'timer' && w.cfg && w.cfg.end && Date.now() >= w.cfg.end) {
    w.cfg.end = 0; w.cfg.left = null; dwSave(); toast('Timer selesai');
    if (navigator.vibrate) try { navigator.vibrate([300, 150, 300]); } catch (e) {}
  }
}, 500);
function dwMenu(w, x, y) {
  menu(x, y, [
    w.type === 'weather' ? ['Ubah kota', () => wxCity(w)] : null,
    w.type === 'weather' ? ['Segarkan cuaca', () => wxLoad(w, true)] : null,
    ['Hapus widget', () => { dwidgets = dwidgets.filter(q => q !== w); dwSave(); drawDW(); }]
  ]);
}
function dwClamp() {
  const box = $('#dw'); if (!box || !box.clientWidth || innerHeight > innerWidth) return;   // abaikan ukuran potret saat baru kembali dari apk lain
  for (const w of dwidgets) {
    const n = dwNodeOf(w); if (!n) continue;           // w.x / w.y (posisi pilihan pengguna) tidak diubah, hanya tampilannya
    n.style.left = Math.max(0, Math.min(w.x, box.clientWidth - n.offsetWidth)) + 'px';
    n.style.top = Math.max(0, Math.min(w.y, box.clientHeight - n.offsetHeight)) + 'px';
  }
}
function drawDW() {
  $('#dw').replaceChildren(...dwidgets.map(w => {
    const n = el('div', 'dwgt t-' + w.type); n.dataset.id = w.id; n.style.width = WTYPES[w.type].w + 'px'; n.style.left = w.x + 'px'; n.style.top = w.y + 'px';
    dwRender(n, w, true); dragWidget(n, w);
    n.addEventListener('contextmenu', e => { e.preventDefault(); e.stopPropagation(); dwMenu(w, e.clientX, e.clientY); });
    return n;
  }));
  dwClamp();
  for (const w of dwidgets) if (w.type === 'weather') wxLoad(w);
}
function dwTick() { for (const w of dwidgets) { const n = dwNodeOf(w); if (n) dwRender(n, w); if (w.type === 'weather') wxLoad(w); } }
/* notifikasi masuk / dibuka: segarkan widget Pesan & Pemutar media tanpa menggambar ulang semua widget */
function dwRefreshLive(type) {
  if (typeof dwidgets === 'undefined') return;
  for (const w of dwidgets) {
    if (w.type !== type) continue;
    const live = LIVE.get(w);
    if (live && live.refresh) live.refresh();
    else { const n = dwNodeOf(w); if (n) dwRender(n, w, true); }
  }
}
function dwAdd(type, cx, cy) {
  const box = $('#dw'), r = box.getBoundingClientRect(), W = WTYPES[type].w;
  const w = {id: Date.now().toString(36) + Math.random().toString(36).slice(2, 5), type, cfg: {},
    x: cx === undefined ? box.clientWidth - W - 6 : cx - r.left - W / 2, y: cy === undefined ? 6 + (dwidgets.length % 4) * 34 : cy - r.top - 36};
  dwidgets.push(w); drawDW();
  const n = dwNodeOf(w);
  if (n && cx === undefined) {                      // ditambah lewat ketuk: cari ruang kosong (dari kanan atas ke kiri) supaya tidak menumpuk
    const others = dwidgets.filter(q => q !== w).map(q => { const m = dwNodeOf(q); return m ? {x: q.x, y: q.y, w: m.offsetWidth, h: m.offsetHeight} : null; }).filter(Boolean);
    const maxX = box.clientWidth - n.offsetWidth, maxY = box.clientHeight - n.offsetHeight;
    const hit = (x, y) => others.some(o => x < o.x + o.w + 8 && x + n.offsetWidth + 8 > o.x && y < o.y + o.h + 8 && y + n.offsetHeight + 8 > o.y);
    search: for (let x = maxX; x >= 0; x -= 40) for (let y = 0; y <= maxY; y += 12) if (!hit(x, y)) { w.x = x; w.y = y; break search; }
    n.style.left = w.x + 'px'; n.style.top = w.y + 'px';
  }
  if (n) { n.classList.add('landed'); setTimeout(() => n.classList.remove('landed'), 500); }
  dwSave();
  if (type === 'weather') wxCity(w);
}
/* geser widget yang sudah ada: tahan sebentar (sentuh) atau langsung seret (mouse). Tahan lalu lepas tanpa geser = menu. */
function dragWidget(n, w) {
  let sx = 0, sy = 0, armed = false, touchArmed = false, drag = false, armT = 0, dx = 0, dy = 0, justDragged = false;
  const lim = () => { const b = $('#dw'); return [-n.offsetLeft, b.clientWidth - n.offsetWidth - n.offsetLeft, -n.offsetTop, b.clientHeight - n.offsetHeight - n.offsetTop]; };
  const move = e => {
    if (!drag) {
      if (Math.hypot(e.clientX - sx, e.clientY - sy) < 8) return;
      if (!armed) { clearTimeout(armT); cleanup(); return; }
      drag = true; $('#menu').style.display = 'none'; n.classList.remove('pick'); n.classList.add('dragging');
      if (navigator.vibrate) try { navigator.vibrate(12); } catch (x) {}
    }
    const L = lim(); dx = Math.max(L[0], Math.min(L[1], e.clientX - sx)); dy = Math.max(L[2], Math.min(L[3], e.clientY - sy));
    n.style.transform = 'translate3d(' + dx + 'px,' + dy + 'px,0) scale(1.03)';
    if (e.cancelable) e.preventDefault();
  };
  const suppress = () => { justDragged = true; setTimeout(() => justDragged = false, 400); };
  const up = e => {
    clearTimeout(armT);
    const was = drag, wt = touchArmed, ex = dx, ey = dy; cleanup();
    if (was) {
      suppress(); w.x = n.offsetLeft + ex; w.y = n.offsetTop + ey; n.classList.remove('dragging');
      n.style.transition = 'none'; n.style.left = w.x + 'px'; n.style.top = w.y + 'px'; n.style.transform = ''; dwSave();
      requestAnimationFrame(() => { n.style.transition = ''; });
    } else if (wt && e.type === 'pointerup') { suppress(); dwMenu(w, e.clientX, e.clientY); }
  };
  const tm = e => { if ((drag || armed) && e.cancelable) e.preventDefault(); };
  const cleanup = () => {
    armed = false; touchArmed = false; drag = false; dx = dy = 0; n.classList.remove('pick');
    document.removeEventListener('pointermove', move, true); document.removeEventListener('pointerup', up, true);
    document.removeEventListener('pointercancel', up, true); document.removeEventListener('touchmove', tm, true);
  };
  n.addEventListener('pointerdown', e => {
    if (e.button !== 0 || drag || e.target.closest('textarea,input,button')) return;
    sx = e.clientX; sy = e.clientY; armed = e.pointerType === 'mouse'; touchArmed = false; clearTimeout(armT);
    if (!armed) armT = setTimeout(() => { armed = true; touchArmed = true; n.classList.add('pick'); if (navigator.vibrate) try { navigator.vibrate(8); } catch (x) {} }, 230);
    document.addEventListener('pointermove', move, true); document.addEventListener('pointerup', up, true);
    document.addEventListener('pointercancel', up, true); document.addEventListener('touchmove', tm, {capture: true, passive: false});
  });
}
/* galeri di panel Widget: seret kartu ke desktop (atau ketuk untuk menambah) */
function widgetGallery() {
  const g = el('div', 'wgal');
  for (const type in WTYPES) {
    const node = el('div', 'wgi', svg(WTYPES[type].icon), el('span', '', WTYPES[type].name));
    node.addEventListener('click', () => { if (node.just) return; panels(); dwAdd(type); toast('Widget ditambahkan'); });
    dragWidgetOut(node, type); g.append(node);
  }
  return el('div', 'card', el('b', '', 'Widget desktop'), el('div', 'dw-sub', 'Seret ke desktop, atau ketuk untuk menambah'), g);
}
function dragWidgetOut(node, type) {
  let sx = 0, sy = 0, armed = false, armT = 0, ghost = null;
  const place = (x, y, k) => { ghost.style.transform = 'translate3d(' + (x - ghost.offsetWidth / 2) + 'px,' + (y - ghost.offsetHeight / 2) + 'px,0) scale(' + k + ')'; };
  const move = e => {
    if (!ghost) {
      if (Math.hypot(e.clientX - sx, e.clientY - sy) < 10) return;
      if (!armed) { clearTimeout(armT); cleanup(); return; }
      const r = node.getBoundingClientRect(); ghost = node.cloneNode(true); ghost.className = 'wgi dragghost'; ghost.style.width = r.width + 'px'; ghost.style.height = r.height + 'px';
      document.body.append(ghost); $('#widgets').classList.add('dragaway'); node.classList.add('lifted');
    }
    place(e.clientX, e.clientY, 1.18); if (e.cancelable) e.preventDefault();
  };
  const up = e => {
    clearTimeout(armT); const had = ghost; cleanup(); if (!had) return;
    node.just = true; setTimeout(() => node.just = false, 400);
    ghost.remove(); ghost = null; node.classList.remove('lifted'); $('#widgets').classList.remove('dragaway');
    if (e.type === 'pointerup' && e.clientY < $('#bar').getBoundingClientRect().top - 4) { panels(); dwAdd(type, e.clientX, e.clientY); }
  };
  const tm = e => { if ((ghost || armed) && e.cancelable) e.preventDefault(); };
  const cleanup = () => {
    armed = false; node.classList.remove('armed');
    document.removeEventListener('pointermove', move, true); document.removeEventListener('pointerup', up, true);
    document.removeEventListener('pointercancel', up, true); document.removeEventListener('touchmove', tm, true);
  };
  node.addEventListener('pointerdown', e => {
    if (e.button !== 0 || ghost) return;
    sx = e.clientX; sy = e.clientY; armed = e.pointerType === 'mouse'; clearTimeout(armT);
    if (!armed) armT = setTimeout(() => { armed = true; node.classList.add('armed'); }, 200);
    document.addEventListener('pointermove', move, true); document.addEventListener('pointerup', up, true);
    document.addEventListener('pointercancel', up, true); document.addEventListener('touchmove', tm, {capture: true, passive: false});
  });
}
addEventListener('resize', () => dwClamp());
addEventListener('resize', syncSoon);

/* ---------- jendela & workspace ---------- */
/* tutup jendela dengan animasi singkat (langsung hilang kalau animasi dimatikan) */
function removeAnim(node) {
  const ms = Math.round(150 * animScale());
  if (!ms) return node.remove();
  node.classList.add('closing'); node.style.pointerEvents = 'none';
  setTimeout(() => node.remove(), ms);
}
function openWin(title, icon, w = 560, h = 330) {
  panels();
  const node = el('div', 'win'), body = el('div', 'body'), label = el('span', '', title);
  const win = {node, body, icon, space, min: false, title: t(title), setTitle(x) { win.title = t(x); label.textContent = win.title; }};
  const bar = el('div', 'title', svg(icon), label,
    btn('', () => { win.min = true; layout(); }, svg('min')),
    btn('', () => { node.classList.toggle('max'); syncSoon(); }, svg('max')),
    btn('x', function shut() { if (win.canClose && !win.canClose(shut)) return; win.onClose && win.onClose(); wins.splice(wins.indexOf(win), 1); layout(); removeAnim(node); }, svg('x')));
  node.append(bar, body);
  // pegangan ubah ukuran di keempat sudut (bisa dari pojok mana pun)
  const MINW = 300, MINH = 170;
  for (const cls of ['nw', 'ne', 'sw', 'se']) {
    const g = el('div', 'grip ' + cls);
    drag(g, (dx, dy, s) => {
      if (node.classList.contains('max')) return;
      let x = s.x, y = s.y, w = s.w, h = s.h;
      if (cls.includes('w')) { w = Math.max(MINW, s.w - dx); x = s.x + s.w - w; }
      else if (cls.includes('e')) w = Math.max(MINW, s.w + dx);
      if (cls.includes('n')) { h = Math.max(MINH, s.h - dy); y = Math.max(0, s.y + s.h - h); }
      else if (cls.includes('s')) h = Math.max(MINH, s.h + dy);
      Object.assign(node.style, {left: x + 'px', top: y + 'px', width: w + 'px', height: h + 'px'});
      syncSoon();
    });
    node.append(g);
  }
  const box = $('#desk').getBoundingClientRect(), off = (wins.length % 5) * 22;
  w = Math.min(w, box.width - 20); h = Math.min(h, box.height - 8);
  Object.assign(node.style, {width: w + 'px', height: h + 'px', left: Math.max(0, (box.width - w) / 2 + off - 30) + 'px', top: Math.max(0, Math.min(box.height - h, 6 + off)) + 'px'});
  node.addEventListener('pointerdown', () => focus(win), true);
  drag(bar, (dx, dy, s) => { if (node.classList.contains('max')) return; node.style.left = Math.max(60 - s.w, Math.min(box.width - 60, s.x + dx)) + 'px'; node.style.top = Math.max(0, Math.min(box.height - 30, s.y + dy)) + 'px'; syncSoon(); },
    e => { // tempel ke tepi layar
      if (e.clientY < 6) node.classList.add('max');
      else if (e.clientX < 12 || e.clientX > innerWidth - 12) Object.assign(node.style, {left: e.clientX < 12 ? '0px' : box.width / 2 + 'px', top: '0px', width: box.width / 2 + 'px', height: box.height + 'px'});
      syncSoon();
    });
  $('#windows').append(node); wins.push(win); focus(win);
  node.classList.add('appear');                          // animasi buka sekali saja, tidak diputar ulang saat dipulihkan
  setTimeout(() => node.classList.remove('appear'), 600);
  return win;
}
function secOpen() {
  const old = wins.find(x => x.isSec); if (old) return focus(old);
  const win = openWin('Pusat Keamanan', 'shield', 760, 460); win.isSec = true;
  const DELAY = [1500, 1000, 700, 500, 300], NAME = ['Sangat pelan', 'Pelan', 'Normal', 'Cepat', 'Turbo'];
  const PAGES = [['home', 'Ringkasan'], ['cache', 'Bersihkan cache'], ['risk', 'Aplikasi berisiko'], ['idle', 'Jarang dipakai'], ['stop', 'Paksa berhenti']];
  const tx = x => raw(t(x));
  let cur = 'home', data = null, loading = false, withSystem = true;
  const picked = new Set();
  const side = el('nav', 'clx-side'), title = el('h3', ''), tools = el('div', 'sx-tools'), body = el('div', 'clx-body sx-body');
  const bar = el('i', ''), now = el('b', ''), stat = el('small', '');
  const prog = el('footer', 'sx-prog', el('div', 'sx-proginfo', now, stat, el('div', 'sx-track', bar)), btn('clx-btn', () => run('cacheStop'), tx('Berhenti')));
  prog.hidden = true;
  const sp = el('input'); sp.type = 'range'; sp.min = 1; sp.max = 5; sp.value = store.get('cachespeed', 3);
  const spLbl = el('small', ''), speed = () => { spLbl.textContent = t('Kecepatan') + ': ' + t(NAME[sp.value - 1]); store.set('cachespeed', +sp.value); };
  sp.oninput = speed; speed();
  const start = (mode, extra) => run('cacheStart', {mode, delay: DELAY[sp.value - 1], ...extra});
  const action = (text, fn) => btn('clx-go', fn, tx(text));
  const panel = (name, desc, ...more) => el('div', 'sx-panel', el('b', '', raw(t(name))), el('p', '', raw(t(desc))), ...more);
  const appRow = (x, sub, ...end) => {
    const a = app(x.pkg);
    return el('label', 'sx-row', el('div', 'sx-ico', a ? appIcon(a) : raw((x.name || '?')[0].toUpperCase())),
      el('div', 'sx-txt', el('b', '', raw(x.name)), el('small', '', raw(sub))), ...end);
  };
  const scan = async () => {
    if (loading) return;
    loading = true; paint();
    try {
      data = await run('secScan');
      if (data) { picked.clear(); for (const x of data.idle || []) if (x.days < 0) picked.add(x.pkg); }
    } finally { loading = false; if (win.node.isConnected) paint(); }
  };
  const risks = () => [...((data && data.risk) || [])].sort((x, y) => y.score - x.score);
  const idles = () => [...((data && data.idle) || [])].sort((x, y) => (x.days < 0 ? -1 : 1) - (y.days < 0 ? -1 : 1) || y.days - x.days);
  const go = k => { cur = k; body.scrollTop = 0; paint(); if ((k === 'risk' || k === 'idle') && !data) scan(); };
  const needUsage = () => panel('Butuh izin', 'Aktifkan "Akses penggunaan" untuk launcher, lalu pindai lagi.',
    el('div', 'sx-acts', action('Buka izin', () => run('secUsage')), btn('clx-btn', scan, tx('Pindai lagi'))));
  const VIEWS = {
    home: () => {
      const tile = (k, num, name, desc) => btn('sx-tile', () => go(k), el('strong', '', raw(String(num))), el('b', '', tx(name)), el('small', '', tx(desc)));
      const high = risks().filter(x => x.score >= 6).length;
      return [
        el('div', 'sx-hero' + (high ? ' warn' : ''), hdIcon('shieldHero', 'sx-logo'),
          el('div', 'sx-txt', el('b', '', tx(!data ? 'Belum dipindai' : high ? 'Ada aplikasi yang perlu diperiksa' : 'Tidak ada aplikasi berisiko tinggi')),
            el('small', '', tx('Penilaian berdasarkan izin aplikasi, bukan pemindaian virus.'))),
          action(data ? 'Pindai lagi' : 'Pindai sekarang', scan)),
        el('div', 'sx-tiles',
          tile('risk', data ? risks().length : '-', 'Aplikasi berisiko', 'Lihat izin yang perlu diperiksa'),
          tile('idle', data && data.usage ? idles().length : '-', 'Jarang dipakai', 'Pilih lalu hapus'),
          tile('cache', '›', 'Bersihkan cache', 'Data dan akun tetap aman'),
          tile('stop', '›', 'Paksa berhenti', 'Hentikan aplikasi aktif'))];
    },
    cache: () => {
      const sys = el('input'); sys.type = 'checkbox'; sys.checked = withSystem; sys.onchange = () => { withSystem = sys.checked; };
      return [panel('Bersihkan cache', 'Hanya cache yang dihapus. Data dan akun aman.',
        el('label', 'sx-opt', sys, tx('Termasuk aplikasi sistem')), el('div', 'sx-opt', spLbl, sp),
        action('Mulai bersihkan', () => start('cache', {system: withSystem})))];
    },
    risk: () => {
      if (!data) return [panel('Belum dipindai', 'Pindai untuk melihat aplikasi dengan izin sensitif.', action('Pindai sekarang', scan))];
      const L = risks();
      if (!L.length) return [panel('Tidak ada temuan', 'Tidak ada aplikasi yang ditandai dari daftar izinnya.')];
      return L.map(x => appRow(x, x.why, el('span', 'sx-tag' + (x.score >= 6 ? ' high' : ''), tx(x.score >= 6 ? 'Tinggi' : 'Sedang')),
        btn('clx-btn', () => run('secInfo', {pkg: x.pkg}), tx('Periksa'))));
    },
    idle: () => {
      if (!data) return [panel('Belum dipindai', 'Pindai untuk melihat aplikasi yang jarang dipakai.', action('Pindai sekarang', scan))];
      if (!data.usage) return [needUsage()];
      const L = idles();
      if (!L.length) return [panel('Semua terpakai', 'Tidak ada aplikasi yang lama menganggur.')];
      return L.map(x => {
        const c = el('input'); c.type = 'checkbox'; c.checked = picked.has(x.pkg);
        c.onchange = () => { c.checked ? picked.add(x.pkg) : picked.delete(x.pkg); };
        return appRow(x, x.days < 0 ? t('Tidak ada riwayat pakai') : x.days + ' ' + t('hari lalu'), c);
      });
    },
    stop: () => [panel('Paksa berhenti', 'Menghentikan aplikasi pasangan yang masih aktif. Aplikasi sistem, keyboard, dan layanan aksesibilitas dilewati. Alarm dan notifikasi aplikasi lain tertunda sampai dibuka lagi.',
      el('div', 'sx-opt', spLbl, sp), action('Hentikan semua', () => ask('Hentikan semua aplikasi yang aktif?', null, () => start('stop'))))]
  };
  const uninstall = () => {
    const pkgs = [...picked];
    if (!pkgs.length) return toast('Belum ada yang dicentang');
    ask('Hapus ' + pkgs.length + ' aplikasi beserta datanya?', null, () => start('uninstall', {pkgs}));
  };
  const paint = () => {
    side.replaceChildren(...PAGES.map(([k, name]) => btn('clx-cat' + (k === cur ? ' on' : ''), () => go(k), el('span', '', tx(name)),
      el('b', '', raw(data && k === 'risk' ? String(risks().length) : data && data.usage && k === 'idle' ? String(idles().length) : '')))));
    title.textContent = t(PAGES.find(p => p[0] === cur)[1]);
    tools.replaceChildren(...(cur === 'risk' && data ? [btn('clx-btn', scan, tx('Pindai lagi'))]
      : cur === 'idle' && data && data.usage ? [btn('clx-btn', scan, tx('Pindai lagi')), btn('clx-btn sx-danger', uninstall, tx('Hapus yang dicentang'))] : []));
    body.replaceChildren(...(loading ? [el('div', 'clx-hero', el('div', 'clx-spin'), el('p', '', tx('Memindai aplikasi…')))] : VIEWS[cur]()));
  };
  win.body.replaceChildren(el('div', 'clx',
    el('div', 'clx-main', side, el('section', 'clx-content', el('div', 'clx-bar', title, tools), body)), prog));
  paint();
  const iv = setInterval(async () => {
    if (!win.node.isConnected) return clearInterval(iv);
    const s = await native('cacheState').catch(() => null);
    if (!s || !s.mode || !(s.total || s.index)) { prog.hidden = true; return; }
    prog.hidden = false;
    const p = s.total ? Math.round(s.index / s.total * 100) : 100;
    bar.style.width = p + '%';
    now.textContent = s.running ? s.app + ' · ' + p + '%' : t('Selesai');
    stat.textContent = t('Berhasil') + ' ' + (s.done || 0) + ' · ' + t('Dilewati') + ' ' + (s.skipped || 0) + (s.freed > 0 ? ' · ' + t('Ruang') + ' +' + size(s.freed) : '');
    prog.classList.toggle('done', !s.running);
  }, 800);
}
function drag(handle, move, end) {
  handle.addEventListener('pointerdown', e => {
    if (e.target.closest('button')) return;
    const n = handle.parentNode, s = {x: n.offsetLeft, y: n.offsetTop, w: n.offsetWidth, h: n.offsetHeight}; let moved = false;
    handle.setPointerCapture(e.pointerId);
    handle.onpointermove = m => { const dx = m.clientX - e.clientX, dy = m.clientY - e.clientY; if (moved || Math.hypot(dx, dy) > 6) { moved = true; move(dx, dy, s); } };
    handle.onpointerup = u => { handle.onpointermove = handle.onpointerup = null; if (moved && end) end(u); };
  });
}
function focus(win) { win.min = false; win.node.style.zIndex = ++z; layout(); }
const visible = w => w.space === space && !w.min;
const topWin = () => wins.filter(visible).sort((a, b) => b.node.style.zIndex - a.node.style.zIndex)[0];
function layout() { for (const w of wins) w.node.style.display = visible(w) ? 'flex' : 'none'; drawBar(); syncSoon(); }
/* pindah desktop: desktop baru muncul dengan fade halus */
function spaceAnim() { const d = $('#desk'); d.classList.remove('spacein'); void d.offsetWidth; d.classList.add('spacein'); }

/* ---------- taskbar & panel ---------- */
function panels(id) {
  const open = id && !$('#' + id).classList.contains('show');
  for (const p of document.querySelectorAll('.panel')) p.classList.remove('show');
  if (open) $('#' + id).classList.add('show');
  if (!$('#start').classList.contains('show') && sel.size) { sel.clear(); selPaint(); }   // menu Mulai tertutup: tanda ✓ dibuang
  syncSoon();
  return open;
}
function drawBar() {
  const t = topWin();
  const running = wins.filter(w => w.space === space).map(w => {
    const b = btn('tb run' + (w === t ? ' focus on' : ''), () => { if (w === topWin()) { w.min = true; layout(); } else focus(w); }, svg(w.icon, 'sys'));
    b.title = w.title; return b;
  });
  $('#center').replaceChildren(
    btn('tb', () => { if (panels('start')) drawStart(); }, svg('winlogo', 'wl')),
    btn('tb', () => { if (panels('start')) { drawStart(true); $('#start input').focus(); } }, svg('search')),
    btn('tb', () => { if (panels('tasks')) drawTasks(); }, svg('tasks')),
    btn('tb', () => explorer('pc:'), svg('folder', 'folder')),
    ...pins.map(app).filter(Boolean).map(a => { const b = btn('tb' + (onThis(a.pkg) ? ' run' : '') + (a.pkg === fg ? ' focus on' : ''), () => launch(a.pkg), appIcon(a)); b.title = a.name; b.dataset.pkg = a.pkg; hold(b, (x, y) => appMenu(a, x, y)); return b; }),
    ...openPkgs.filter(p => !pins.includes(p) && appSpace[p] === space).map(app).filter(Boolean).map(a => { const b = btn('tb run' + (a.pkg === fg ? ' focus on' : ''), () => launch(a.pkg), appIcon(a)); b.title = a.name; b.dataset.pkg = a.pkg; hold(b, (x, y) => appMenu(a, x, y)); return b; }),
    ...running);
}
function drawStart(all = false) {
  const input = el('input', 'search'), content = el('div', 'scroll'), head = el('div', 'head');
  input.placeholder = t('Cari aplikasi');
  const cur = () => { const q = input.value.trim().toLowerCase(); return q ? apps.filter(a => a.name.toLowerCase().includes(q)) : all ? apps : pins.map(app).filter(Boolean); };
  const paintHead = () => {
    const q = input.value.trim().toLowerCase(), list = cur();
    if (sel.size) {                            // mode pilih: ada aplikasi bertanda ✓
      const every = list.length && list.every(a => sel.has(a.pkg)), one = sel.size === 1 ? app([...sel][0]) : null;
      const more = one && btn('', e => { const r = e.currentTarget.getBoundingClientRect(); appMenu(one, r.left, r.bottom); }, '⋯');
      if (more) more.setAttribute('aria-label', t('Menu aplikasi'));
      head.replaceChildren(el('span', '', raw(tf('{0} dipilih', sel.size))),
        el('div', 'hacts', btn('', () => selAll(list), every ? 'Batal pilih semua' : 'Pilih semua'), btn('go', sendSel, 'Ke desktop'), more, btn('', selClear, '✕')));
      return;
    }
    head.replaceChildren(el('span', '', q ? 'Hasil pencarian' : all ? 'Semua aplikasi' : 'Disematkan'),
      el('div', 'hacts', btn('', () => selAll(list), 'Pilih semua'), btn('', () => { all = !all; input.value = ''; fill(); }, all ? '‹ Kembali' : 'Semua aplikasi ›')));
  };
  const fill = () => {
    const list = cur();
    paintHead();
    content.replaceChildren(el('div', 'grid', ...list.map(a => appTile(a, true))));
    if (!list.length) content.replaceChildren(el('div', 'empty', 'Tidak ada aplikasi'));
  };
  startUI = {head: paintHead};
  input.oninput = fill;
  input.onkeydown = e => { if (e.key === 'Enter') { const a = apps.find(a => a.name.toLowerCase().includes(input.value.toLowerCase())); if (a) launch(a.pkg); } };
  $('#start').replaceChildren(input, head, content, el('div', 'foot', btn('who', () => settings('account'), avatar('sm'), raw(userName())), el('div', 'acts2',
    ...[['gear', 'Setelan', settings], ['home', 'Launcher default', () => run('settings', {page: 'home'})], ['moon', 'Layar mati', sleepNow], ['power', 'Daya', () => a11yAction('power')]].map(([ic, label, fn]) => { const x = btn('', fn, svg(ic)); x.title = t(label); x.setAttribute('aria-label', t(label)); return x; }))));
  fill();
}
let recent = [], recentAt = 0, recentOk = true;
async function refreshRecent() {
  try { recentOk = await native('usageOk'); recent = recentOk ? await native('recent') : []; } catch (e) { recent = []; }
  recentAt = Date.now(); drawTasks();
}
function ago(ts) { const m = Math.round((Date.now() - ts) / 60000); return m < 1 ? 'baru saja' : m < 60 ? m + ' mnt lalu' : Math.round(m / 60) + ' jam lalu'; }
function drawTasks() {
  if (Date.now() - recentAt > 4000) { recentAt = Date.now(); refreshRecent(); }
  const hidden = store.get('recentHide', {}), clearT = store.get('recentClear', 0);
  const recCards = recent.filter(r => r.t > clearT && !(hidden[r.pkg] >= r.t) && !openPkgs.includes(r.pkg) && app(r.pkg)).map(r => {
    const a = app(r.pkg), c = btn('thumbwin app rec', () => { panels(); launch(a.pkg); }, appIcon(a), el('span', '', raw(a.name)), el('small', '', ago(r.t)));
    hold(c, (x, y) => menu(x, y, [['Hapus dari riwayat', () => { hidden[r.pkg] = Date.now(); store.set('recentHide', hidden); drawTasks(); }],
      ...(a.web ? [] : [['Paksa berhenti', () => forceStop(a)]])]));
    return c;
  });
  const recBox = recentOk ? (recCards.length ? [el('b', '', 'Riwayat aplikasi'), el('div', 'row', ...recCards)] : [])
    : [el('div', 'row', btn('thumbwin', () => run('openUsage'), svg('gear'), el('span', '', 'Izinkan akses riwayat aplikasi')))];
  const cards = wins.filter(w => w.space === space).map(w => {
    const c = btn('thumbwin', () => { panels(); focus(w); }, svg(w.icon), el('span', '', w.title));
    hold(c, (x, y) => menu(x, y, Array.from({length: spaces}, (_, i) => i !== w.space && [tf('Pindah ke Desktop {0}', i + 1), () => { w.space = i; layout(); drawTasks(); }])));
    return c;
  });
  const appCards = openPkgs.filter(p => appSpace[p] === space).map(app).filter(Boolean).map(a => {
    const c = btn('thumbwin app' + (a.pkg === fg ? ' live' : '') + fresh('c:' + a.pkg), () => { panels(); launch(a.pkg); }, appIcon(a), el('span', '', raw(a.name)));
    hold(c, (x, y) => menu(x, y, [
      ...Array.from({length: spaces}, (_, i) => i !== space && [tf('Pindah ke Desktop {0}', i + 1), () => { appSpace[a.pkg] = i; drawBar(); drawTasks(); }]),
      ['Hapus dari daftar', () => removeApp(a.pkg)], ...(a.web ? [] : [['Paksa berhenti', () => forceStop(a)]])]));
    return c;
  });
  const desks = Array.from({length: spaces}, (_, i) => {
    const c = btn('thumbwin' + (i === space ? ' on' : ''), () => { space = i; panels(); layout(); drawBar(); spaceAnim(); }, el('b', '', tf('Desktop {0}', i + 1)), el('span', '', tf('{0} jendela', wins.filter(w => w.space === i).length)), el('div', 'mini', ...openPkgs.filter(p => appSpace[p] === i).map(app).filter(Boolean).map(a => { const ic = appIcon(a); ic.className += fresh('m' + i + ':' + a.pkg); ic.title = a.name; return ic; })));
    c.classList.add('desk');
    hold(c, (x, y) => spaces > 1 && menu(x, y, [['Tutup desktop ini', () => {
      for (const w of wins) if (w.space >= i && w.space > 0) w.space--;
      if (space >= i && space > 0) space--;
      for (const k in appSpace) { if (appSpace[k] === i) appSpace[k] = Math.max(0, i - 1); else if (appSpace[k] > i) appSpace[k]--; }
      store.set('spaces', --spaces); layout(); drawBar(); drawTasks();
    }]]));
    return c;
  });
  if (spaces < 6) desks.push(btn('thumbwin', () => { store.set('spaces', ++spaces); drawTasks(); }, svg('plus'), el('span', '', 'Desktop baru')));
  $('#tasks').replaceChildren(el('b', '', cards.length + appCards.length ? 'Jendela & aplikasi (tekan lama untuk pindah desktop atau menutup)' : 'Belum ada jendela di desktop ini'), el('div', 'row', ...cards, ...appCards), el('div', 'row', ...desks), ...recBox, el('div', 'row', btn('thumbwin', () => { panels(); a11yAction('closeOthers', 'Menutup aplikasi…'); }, svg('x'), el('span', '', recCards.length ? 'Hapus semua riwayat' : 'Tutup aplikasi lain'))));
}
async function radio(kind, on) {
  const r = await run('radio', {kind, on});
  if (r === 'ok') setTimeout(() => refreshStatus().then(drawQuick), 1500);
  else if (r === 'auto') setTimeout(() => refreshStatus().then(drawQuick), 3500);   // tombol ditekan lewat Aksesibilitas
}
/* Rotasi: satu tombol di panel pengaturan cepat. Nyala = launcher vertikal (portrait), mati = horizontal (bawaan). Pilihan tersimpan. */
let portrait = store.get('portrait', false) === true;
const applyRotation = () => window.Native ? native('rotation', {portrait}).catch(() => {}) : Promise.resolve();
if (portrait) applyRotation();
function toggleRotation() { portrait = !portrait; store.set('portrait', portrait); applyRotation(); toast(portrait ? 'Rotasi: vertikal' : 'Rotasi: horizontal'); drawQuick(); }
function toggleTorch() {
  native('torch', {}).then(on => { stat.torch = !!on; drawQuick(); }, e => toast((e && e.message) || 'HP ini tidak punya senter'));
}
function drawQuick() {
  if (quickMode.startsWith('sound')) return drawSoundMix();
  if (quickMode === 'mode') return drawModePage();
  if (quickMode === 'tools') return drawToolsPage();
  const toggle = (icon, label, fn, on) => btn(on ? 'on' : '', fn, svg(icon), label);
  const wifiT = toggle('wifi', 'Wi-Fi', () => radio('wifi', !stat.wifi), stat.wifi);
  hold(wifiT, () => run('wifiPanel').catch(() => {}));      // tahan = daftar Wi-Fi (pindah, sandi, lupakan)
  const slider = (icon, value, method) => { const r = el('input'); r.type = 'range'; r.value = value; r.oninput = async () => { const x = await run(method, {v: +r.value}); if (x === 'izin') r.dataset.izin = 1; }; if (method === 'volume') r.onchange = () => sfx('volume'); if (method === 'brightness') { r.id = 'sBright'; r.onpointerup = () => setTimeout(() => { if (r.dataset.izin) { delete r.dataset.izin; toast('Izinkan "Ubah setelan sistem" agar kecerahan HP ikut berubah'); run('openWriteSettings'); } }, 200); } return el('div', 'slide', svg(icon), r); };
  const mode = themeMode(), dark = mode === 'dark', glass = mode === 'glass';
  $('#quick').replaceChildren(
    el('div', 'toggles',
      wifiT, toggle('phone', 'Data seluler', () => radio('data', !stat.data), stat.data), toggle('bt', 'Bluetooth', async () => {
        if (await run('bluetooth', {on: !stat.bt}) === 'izin') return toast('Izinkan dulu, lalu ketuk Bluetooth lagi');
        setTimeout(() => refreshStatus().then(drawQuick), 1500);
      }, stat.bt),
      toggle('plane', 'Pesawat', () => radio('plane', !stat.plane), stat.plane), toggle('flash', 'Senter', toggleTorch, !!stat.torch), toggle('rotate', 'Rotasi', toggleRotation, portrait), toggle('moon', 'Tema gelap', () => { setThemeMode(dark ? 'light' : 'dark'); drawQuick(); }, dark), toggle('sun', 'Kaca', () => { setThemeMode(glass ? 'light' : 'glass'); drawQuick(); }, glass), toggle('gear', 'Aksesibilitas', () => run('settings', {page: 'access'})), toggle('sound', 'Suara', () => { quickMode = 'sound'; drawQuick(); }, (sfxCfg().on || sfxCfg().voice) && !isHemat()), toggle('mode', 'Mode', () => { quickMode = 'mode'; drawQuick(); }, sysMode() !== 'real'), toggle('sound', 'Visual audio', () => { window.vizToggle && vizToggle(); drawQuick(); }, typeof VZ !== 'undefined' && VZ.on), toggle('grid', 'Alat HP', () => { quickMode = 'tools'; drawQuick(); })),
    slider('sun', stat.bright ?? store.get('bright', 70), 'brightness'), slider('sound', stat.volume ?? 50, 'volume'),
    el('div', 'slide', svg('battery'), el('span', '', (stat.battery ?? '?') + '%' + (stat.charging ? t(' · mengisi daya') : ''))));
  $('#sBright').onchange = e => store.set('bright', +e.target.value);
  refreshStatus().then(() => onSysBright(stat.bright));
}
let month = new Date();
function drawCalendar() {
  const y = month.getFullYear(), m = month.getMonth(), now = new Date();
  const cells = WEEK[LANG].map(d => el('b', '', d));
  for (let i = new Date(y, m, 1).getDay(); i > 0; i--) cells.push(el('i'));
  for (let d = 1; d <= new Date(y, m + 1, 0).getDate(); d++) cells.push(el('i', new Date(y, m, d).toDateString() === now.toDateString() ? 'today' : '', String(d)));
  const go = n => { month = new Date(y, m + n, 1); drawCalendar(); };
  $('#calendar').replaceChildren(el('div', 'head', el('span', '', month.toLocaleDateString(LOCALES[LANG], {month: 'long', year: 'numeric'})), el('span', '', btn('', () => go(-1), '‹'), ' ', btn('', () => go(1), '›'))), el('div', 'cal', ...cells));
}

/* ---------- Kalender & Jam: aplikasi launcher sendiri (tanpa URL) ---------- */
function calOpen() {
  const win = openWin('Kalender', 'calendar', 640, 400), p2 = n => String(n).padStart(2, '0');
  const key = d => d.getFullYear() + '-' + p2(d.getMonth() + 1) + '-' + p2(d.getDate());
  let cur = new Date(), sel = new Date(), notes = store.get('calNotes', {});
  const save = () => store.set('calNotes', notes);
  const left = el('div', 'calL'), right = el('div', 'calR');
  win.body.append(el('div', 'calwrap', left, right));
  const render = () => {
    const y = cur.getFullYear(), m = cur.getMonth(), now = new Date();
    const cells = WEEK[LANG].map(d => el('b', '', d));
    for (let i = new Date(y, m, 1).getDay(); i > 0; i--) cells.push(el('i'));
    for (let d = 1; d <= new Date(y, m + 1, 0).getDate(); d++) {
      const dt = new Date(y, m, d), k = key(dt), list = notes[k];
      cells.push(btn('calday' + (k === key(sel) ? ' sel' : '') + (k === key(now) ? ' today' : '') + (list && list.length ? ' has' : ''),
        () => { sel = dt; render(); }, String(d)));
    }
    left.replaceChildren(
      el('div', 'calhead', btn('', () => { cur = new Date(y, m - 1, 1); render(); }, '‹'),
        el('b', '', cur.toLocaleDateString(LOCALES[LANG], {month: 'long', year: 'numeric'})),
        btn('', () => { cur = new Date(y, m + 1, 1); render(); }, '›'),
        btn('', () => { cur = new Date(); sel = new Date(); render(); }, 'Hari ini')),
      el('div', 'cal', ...cells));
    const k = key(sel), list = notes[k] || [], input = el('input');
    input.placeholder = 'Catatan untuk hari ini…';
    const add = () => { const v = input.value.trim(); if (!v) return; (notes[k] = notes[k] || []).push(v); save(); render(); };
    input.onkeydown = e => { if (e.key === 'Enter') add(); };
    right.replaceChildren(
      el('b', 'big sm', sel.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long', year: 'numeric'})),
      el('div', 'note', list.length ? tf('{0} catatan', list.length) : 'Belum ada catatan'),
      el('div', 'calnotes', ...list.map((x, i) => el('div', 'calnote', el('span', '', raw(x)),
        btn('', () => { list.splice(i, 1); if (!list.length) delete notes[k]; save(); render(); }, '×')))),
      el('div', 'caladd', input, btn('primary', add, 'Tambah')));
  };
  render();
}

function clockOpen() {
  const win = openWin('Jam', 'clock', 560, 360), p2 = n => String(n).padStart(2, '0');
  const time = el('div', 'bigclock'), dline = el('div', 'note'), face = el('div', 'cface');
  face.innerHTML = '<svg viewBox="0 0 100 100"><circle class="ring" cx="50" cy="50" r="47"/>'
    + Array.from({length: 12}, (_, i) => '<line x1="50" y1="5" x2="50" y2="9" transform="rotate(' + i * 30 + ' 50 50)"/>').join('')
    + '<line class="hh" x1="50" y1="50" x2="50" y2="29"/><line class="mh" x1="50" y1="50" x2="50" y2="19"/><line class="sh" x1="50" y1="52" x2="50" y2="15"/></svg>';
  const hh = face.querySelector('.hh'), mh = face.querySelector('.mh'), sh = face.querySelector('.sh');
  const zones = [['Jakarta', 'Asia/Jakarta'], ['Tokyo', 'Asia/Tokyo'], ['London', 'Europe/London'], ['New York', 'America/New_York']];
  const zl = el('div', 'wclock'), zv = zones.map(([n, tz]) => { const v = el('b', '', ''); zl.append(el('div', '', el('span', '', n), v)); return v; });
  const swT = el('div', 'bigclock sm', '00:00.00'), swB = btn('primary', () => {}, 'Mulai'), swR = btn('', () => {}, 'Atur ulang');
  let swRun = 0, swAcc = 0, swIv = 0;
  const swShow = () => {
    const ms = swAcc + (swRun ? Date.now() - swRun : 0);
    swT.textContent = p2(Math.floor(ms / 60000)) + ':' + p2(Math.floor(ms / 1000) % 60) + '.' + p2(Math.floor(ms / 10) % 100);
  };
  swB.onclick = () => {
    if (swRun) { swAcc += Date.now() - swRun; swRun = 0; clearInterval(swIv); swB.textContent = 'Lanjut'; }
    else { swRun = Date.now(); swB.textContent = 'Jeda'; swIv = setInterval(swShow, 31); }
    swShow();
  };
  swR.onclick = () => { swRun = 0; swAcc = 0; clearInterval(swIv); swB.textContent = 'Mulai'; swShow(); };
  win.body.append(el('div', 'clockwrap',
    el('div', 'clockL', face, time, dline),
    el('div', 'clockR', el('div', 'dw-sub', 'Jam dunia'), zl, el('div', 'dw-sub', 'Stopwatch'), swT, el('div', 'swrow', swB, swR))));
  const upd = () => {
    const n = new Date();
    time.textContent = p2(n.getHours()) + ':' + p2(n.getMinutes()) + ':' + p2(n.getSeconds());
    dline.textContent = n.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long', year: 'numeric'});
    hh.setAttribute('transform', 'rotate(' + ((n.getHours() % 12) * 30 + n.getMinutes() * 0.5) + ' 50 50)');
    mh.setAttribute('transform', 'rotate(' + (n.getMinutes() * 6 + n.getSeconds() * 0.1) + ' 50 50)');
    sh.setAttribute('transform', 'rotate(' + (n.getSeconds() * 6) + ' 50 50)');
    zones.forEach(([, tz], i) => zv[i].textContent = new Intl.DateTimeFormat(LOCALES[LANG], {timeZone: tz, hour: '2-digit', minute: '2-digit'}).format(n));
  };
  const iv = setInterval(upd, 500);
  upd();
  win.onClose = () => { clearInterval(iv); clearInterval(swIv); };
}

/* Kamera: pratinjau native (TextureView) mengisi badan jendela, tombolnya HTML. */
let camLive = null;
function cameraOpen() {
  if (camLive) closeWin(camLive);
  const id = 'cam' + (++camSeq), win = openWin('Kamera', 'cam', 640, 460);
  win.node.classList.remove('appear');        // pratinjau kamera native: posisinya harus langsung pas
  camLive = win; win.camId = id;
  const area = el('div', 'camarea'), ph = el('div', 'webph', svg('cam'), el('b', '', 'Kamera'), el('span', '', 'Pratinjau kamera'));
  area.append(ph);
  win.body.append(el('div', 'camwrap', area), el('div', 'camctl',
    btn('', () => native('camFlip', {id}).catch(() => {}), svg('rotate')),
    btn('shutter', () => native('camShot', {id}).catch(() => {}), el('i')),
    btn('', () => closeWin(win), svg('x'))));
  const ww = {id, win, body: win.body, area, ph};
  webWins.push(ww);
  win.onClose = () => {
    if (camLive === win) camLive = null;
    const i = webWins.indexOf(ww); if (i >= 0) webWins.splice(i, 1);
    if (ww.ro) ww.ro.disconnect();
    native('camClose', {id}).catch(() => {});
    syncSoon();
  };
  if (window.ResizeObserver) { ww.ro = new ResizeObserver(syncSoon); ww.ro.observe(area); }
  native('camOpen', {id}).then(syncSoon, e => toast(e.message));
  syncSoon();
}
window.onCamShot = () => toast('Foto disimpan di DCIM/DesktopLauncher');
window.onCamPerm = (id, ok) => { if (!ok) toast('Izin kamera ditolak'); syncSoon(); };

/* ---------- Chat & kesadaran AI karakter (lewat server OpenCode di Kali, port 4096) ---------- */
const aiSess = {};
let aiBusy = 0, aiNextAt = Date.now() + 60000;

const aiMemory = name => store.get('aiMem', {})[name] || [];
function aiRemember(name, you, reply) {
  const m = store.get('aiMem', {});
  m[name] = [...(m[name] || []), 'Pengguna: ' + you, name + ': ' + reply].slice(-12);
  store.set('aiMem', m);
}

/* Ringkasan keadaan desktop: supaya karakter "tahu" pengguna sedang apa. */
function deskCtx() {
  const now = new Date(), out = [now.toLocaleString(LOCALES[LANG])];
  if (stat.battery != null) out.push('baterai ' + stat.battery + '%' + (stat.charging ? ' (dicas)' : ''));
  out.push(stat.wifi ? 'Wi-Fi nyala' : stat.data ? 'data seluler' : 'tanpa internet');
  const open = wins.filter(w => w.space === space && !w.min).map(w => w.title).filter(Boolean);
  if (open.length) out.push('jendela terbuka: ' + open.slice(0, 6).join(', '));
  const top = topWin();
  if (top) out.push('jendela aktif: ' + top.title);
  const fa = fg && app(fg);
  if (fa) out.push('aplikasi di depan: ' + fa.name);
  if (nhist.length) out.push('notifikasi terbaru: ' + nhist.slice(0, 5).map(x => x.title).filter(Boolean).join(' | '));
  return out.join('; ');
}

async function aiRaw(name, text) {
  aiBusy++;
  try {
    const mem = aiMemory(name);
    const prompt = 'Kamu adalah ' + name + ', karakter anime dari Blue Archive yang hidup di desktop Android pengguna. '
      + 'Konteks desktop saat ini: ' + deskCtx() + '. '
      + (mem.length ? 'Percakapan terakhir:\n' + mem.join('\n') + '\n' : '')
      + text;
    const r = await native('ocChat', {sid: aiSess[name] || '', text: prompt});
    if (r.sid) aiSess[name] = r.sid;
    if (r.error) { delete aiSess[name]; throw new Error(r.error); }
    return r.reply || '';
  } finally { aiBusy--; }
}


async function aiAsk(name, text) {
  const reply = await aiRaw(name, 'Pengguna berkata: ' + text
    + '\nJawab singkat (maksimal 2 kalimat), ramah, dalam bahasa Indonesia, tetap sebagai ' + name + '.'
    + '\nKalau pengguna minta sesuatu DIJALANKAN di launcher (buka aplikasi/halaman, ganti tema, atur wallpaper, kunci layar, dll), tambahkan tepat satu baris terakhir: [AKSI: perintah]. Contoh: [AKSI: buka pengaturan] atau [AKSI: tema gelap]. Tanpa tag itu kalau tidak perlu.');
  aiRemember(name, text, reply);
  const m = /\[AKSI:\s*([^\]]+)\]/i.exec(reply);
  if (m) {
    const cmd = m[1].trim();
    setTimeout(() => ask('Jalankan: ' + cmd + '?', null, () => {
      if (window.voiceCommand) { const s = window.voiceCommand(cmd); toast(s || ('Menjalankan: ' + cmd)); }
    }), 500);
  }
  return reply.replace(/\[AKSI:[^\]]*\]/gi, '').trim();
}
window.aiAsk = aiAsk;

/** Ringkasan notifikasi terbaru oleh AI. auto=true: hanya tampil di balon karakter. */
async function aiNotifSummary(auto) {
  if (!nhist.length) { if (!auto) toast('Belum ada notifikasi'); return ''; }
  const all = window.PetAPI ? PetAPI.all() : [], p = all[0];
  const name = p ? PetAPI.callName(p) : 'Asisten';
  const list = nhist.slice(0, 20).map(x => '- [' + ((app(x.pkg) || {}).name || x.pkg) + '] ' + (x.title || '') + ': ' + (x.text || '')).join('\n');
  const reply = await aiRaw(name, 'Ini notifikasi terbaru pengguna:\n' + list
    + '\nRingkas dalam bahasa Indonesia, maksimal 3 baris: sebutkan yang penting saja dan abaikan yang tidak penting.');
  if (p && reply) PetAPI.say(p, reply.slice(0, 300), 9000, 2);
  return reply;
}
function aiNotifPage() {
  const win = openWin('Ringkasan AI', 'bell', 480, 320), out = el('div', 'aitext', 'Meringkas notifikasi…');
  win.body.append(el('div', 'mwrap', out));
  aiNotifSummary(false).then(r => { out.textContent = r || '(tidak ada ringkasan)'; }, e => { out.textContent = 'Gagal: ' + (e.message || e); });
}

/* Kesadaran: sesekali karakter menilai situasi lalu menyapa / menawarkan bantuan sendiri. */
async function aiAwareNow(force) {
  if (aiBusy > 0 || !window.PetAPI) return;
  const all = PetAPI.all(), p = all.find(q => q.st !== 'sleep') || all[0];
  if (!p) return;
  const name = PetAPI.callName(p);
  try {
    const reply = (await aiRaw(name, 'Lihat situasi di atas. Kalau pengguna tampak butuh bantuan, sedang melakukan sesuatu yang bisa kamu komentari, atau sudah lama tidak menyapa, jawab SATU kalimat pendek (boleh menanyakan kabar/hari ini atau menawarkan bantuan). Kalau tidak ada yang perlu dikatakan, jawab persis: [DIAM]')).trim();
    if (reply && reply !== '[DIAM]' && !p.dead) {
      PetAPI.say(p, reply, Math.max(5000, Math.min(14000, reply.length * 90)), 1);
      aiRemember(name, '(situasi desktop)', reply);
    } else if (force && reply === '[DIAM]') toast('Karakter memilih diam');
  } catch (e) { if (force) toast((e && e.message) || 'Server AI tidak menjawab'); }
}
let aiNotifSeen = (nhist[0] || {}).t || 0;
function aiAwareTick() {
  if (document.hidden || screenIsOff || document.getElementById('lock') || fg) return;
  if (window.Voice && Voice.busy()) return;
  if (!store.get('aiAware', false) || Date.now() < aiNextAt) return;
  aiNextAt = Date.now() + 150000 + Math.random() * 240000;      // 2,5 - 6,5 menit
  const fresh = nhist.filter(x => x.t > aiNotifSeen).length;
  if (fresh >= 3) {                                            // banyak notifikasi baru: ringkas dulu
    aiNotifSeen = Date.now();
    aiNotifSummary(true).catch(() => {});
  } else aiAwareNow();
}
setInterval(aiAwareTick, 30000);

function aiCard() {
  const on = store.get('aiAware', false);
  return el('div', 'card', el('b', '', 'Kesadaran AI'),
    el('div', 'dw-sub', on ? 'Karakter memperhatikan aktivitasmu dan sesekali menyapa atau menawarkan bantuan.' : 'Mati. Karakter hanya menjawab saat diajak bicara.'),
    btn(on ? '' : 'primary', () => { store.set('aiAware', !on); drawWidgets(); toast(!on ? 'Kesadaran AI aktif' : 'Kesadaran AI dimatikan'); },
      on ? 'Matikan kesadaran AI' : 'Aktifkan kesadaran AI'),
    btn('', () => aiAwareNow(true), 'Coba sekarang'),
    btn('', () => aiNotifPage(), 'Ringkas notifikasi'));
}

/* Pemilih berkas/folder sederhana untuk lampiran & jalur simpan (WebView launcher tidak punya pemilih sistem). */
function pickFile(cb, wantDir) {
  const win = openWin(wantDir ? 'Pilih folder' : 'Pilih berkas', 'folder', 560, 390);
  let dir = roots.internal || '/sdcard';
  const bar = el('div', 'tools'), list = el('div', 'view'), status = el('div', 'status');
  win.body.append(bar, el('div', 'split', list), status);
  const load = async () => {
    status.textContent = dir;
    bar.replaceChildren(...[
      btn('', () => { if (dir && dir.lastIndexOf('/') > 0) { dir = dir.slice(0, dir.lastIndexOf('/')) || '/'; load(); } }, svg('up'), 'Naik'),
      btn('', load, 'Segarkan'),
      wantDir ? btn('', () => { cb(dir); closeWin(win); }, 'Pilih folder ini') : null,
      btn('', () => closeWin(win), 'Batal')].filter(Boolean));
    let files = [];
    try { files = await native('list', {path: dir}); } catch (e) { list.replaceChildren(el('div', 'empty', e.message)); return; }
    files = files.filter(f => !f.name.startsWith('.')).sort((a, b) => b.dir - a.dir || a.name.localeCompare(b.name));
    list.replaceChildren(...(files.length ? files.map(f => btn('xtile', () => {
      if (f.dir) { dir = f.path; load(); } else if (!wantDir) { cb(f.path); closeWin(win); }
    }, svg(f.dir ? 'folder' : 'file', 'pic'), el('div', 'xinfo', el('span', '', raw(f.name)), el('small', '', f.dir ? t('Folder') : size(f.size)))))
      : [el('div', 'empty', 'Folder ini kosong')]));
  };
  load();
}

function aiChatOpen(name, first) {
  name = name || 'Karakter';
  const win = openWin('Chat AI · ' + name, 'chat', 540, 410);
  const list = el('div', 'ailist'), input = el('input'), send = btn('primary', () => go(), 'Kirim');
  const atts = [], chips = el('div', 'aichips');
  input.placeholder = 'Tulis pesan…';
  const mic = btn('aimic', () => micTap(), svg('mic')); mic.title = t('Bicara');
  const clip = btn('aimic', () => pickFile(async path => {
    try { const kp = await native('ocUpload', {path}); atts.push({src: path, kali: kp.path, text: kp.text || '', size: kp.size || 0}); paintChips(); toast(tf('Lampiran siap: {0}', kp.path.split('/').pop())); }
    catch (e) { toast(tf('Lampiran gagal: {0}', e.message)); }
  }), svg('paste')); clip.title = t('Lampirkan berkas');
  win.body.append(el('div', 'aiwrap', list, chips, el('div', 'airow', input, mic, clip, send)));
  const line = (who, text, cls) => {
    const n = el('div', 'ailine ' + (cls || ''), el('b', '', who + ': '), el('span', '', raw(text)));
    list.append(n); list.scrollTop = list.scrollHeight; return n;
  };
  line(name, 'Halo! Aku ' + name + '. Ngobrol yuk!');
  input.onkeydown = e => { if (e.key === 'Enter') go(); };
  const paintChips = () => chips.replaceChildren(...atts.map((a, i) =>
    el('span', 'aichip', el('span', '', raw(a.kali.split('/').pop())), btn('', () => { atts.splice(i, 1); paintChips(); }, '×'))));
  let busy = false, listening = false;
  const listenEnd = () => {
    listening = false; mic.classList.remove('on'); input.placeholder = 'Tulis pesan…';
    if (window.chatVoice) window.chatVoice.on = false;
    input.focus();
  };
  const micTap = async () => {
    if (listening) { listenEnd(); native('micStop').catch(() => {}); return; }
    let st = {};
    try { st = await native('micState'); } catch (e) {}
    if (!st.granted) { native('micAsk').catch(() => {}); toast('Izinkan mikrofon, lalu ketuk mic lagi'); return; }
    if (!st.available) return toast('Pengenalan suara tidak tersedia di HP ini');
    listening = true; mic.classList.add('on'); input.placeholder = 'Mendengarkan…';
    window.chatVoice = {on: true, handle: (type, data) => {
      if (type === 'partial') { input.placeholder = '🎤 ' + data; return true; }
      if (type === 'final') {
        let alts = []; try { alts = JSON.parse(data); } catch (e) {}
        if (alts[0]) input.value = alts[0];
        listenEnd(); return true;
      }
      if (type === 'error') { toast('Gagal mendengar suara'); listenEnd(); return true; }
      return false;
    }};
    native('micListen', {lang: LANG === 'en' ? 'en-US' : 'id-ID', offline: true}).catch(() => listenEnd());
  };
  async function go() {
    const text = input.value.trim();
    if ((!text && !atts.length) || busy) return;
    input.value = '';
    const now = atts.splice(0); paintChips();
    line('Kamu', text + (now.length ? '  📎 ' + now.map(a => a.kali.split('/').pop()).join(', ') : ''), 'me');
    busy = true;
    const wait = line(name, '…', 'wait');
    try {
      // Berkas teks dikirim isinya sekalian: AI tidak perlu membuka alat yang bisa menunggu izin.
      const parts = now.map(a => {
        let s = 'Berkas ' + a.kali.split('/').pop() + ' (' + a.kali + (a.size ? ', ' + size(a.size) : '') + ')';
        if (a.text) s += ' isinya:\n```\n' + a.text.slice(0, 100000) + '\n```';
        else s += '. Baca berkas itu dengan alatmu kalau perlu.';
        return s;
      });
      const extra = parts.length ? '\n[Lampiran:\n' + parts.join('\n\n') + '\n]' : '';
      const reply = await aiAsk(name, text + extra);
      wait.remove();
      line(name, reply || '(tidak ada jawaban)');
      if (window.baSay && reply) window.baSay(name, reply);
    } catch (e) {
      delete aiSess[name];                 // sesi yang macet tidak dipakai lagi untuk pesan berikutnya
      wait.remove(); line('Sistem', (e && e.message) || 'Gagal menghubungi server AI', 'err');
    } finally { busy = false; }
  }
  win.onClose = () => { if (listening) native('micStop').catch(() => {}); if (window.chatVoice) window.chatVoice.on = false; };
  if (first) { input.value = first; go(); }
}


function permCard() {
  const row = (name, ok, fn, extra) => el('div', 'wprow', el('span', '', name), el('em', ok ? 'ok' : 'no', ok ? 'Diizinkan' : 'Belum'),
    ok ? null : btn('', () => { fn(); extra && extra(); }, 'Izinkan'));
  const micRow = el('div', 'wprow', el('span', '', 'Mikrofon'), el('em', '', '…'));
  native('micState').then(s => {
    if (!s || !micRow.isConnected) return;
    micRow.replaceWith(row('Mikrofon', !!s.granted, () => native('micAsk').catch(() => {})));
  }).catch(() => {});
  const nat = !!window.Native;
  return el('div', 'card', el('b', '', 'Izin & akses'), micRow,
    row('Kamera', !nat || !!stat.cam, () => native('askCam').catch(() => {})),
    row('Semua file', !nat || !!stat.access, () => run('askStorage')),
    row('Notifikasi (Aksesibilitas)', !nat || !!stat.a11y, () => run('openA11y')),
    row('Akses notifikasi (media)', !nat || !!stat.naccess, () => run('openMediaAccess')),
    row('Riwayat aplikasi', !nat || recentOk, () => run('openUsage')),
    row('Ubah setelan sistem', !nat || !!stat.wsettings, () => run('openWriteSettings')));
}
function quickFeatures() {
  const go = (ic, label, fn) => { const b = btn('wqf', () => { panels(); fn(); }, svg(ic), el('span', '', label)); return b; };
  return el('div', 'card', el('b', '', 'Fitur cepat'), el('div', 'wqgrid',
    go('gear', 'Setelan', () => settings()), go('user', 'Akun', () => settings('account')),
    go('folder', 'File Explorer', () => explorer('pc:')), go('home', 'Launcher default', () => run('settings', {page: 'home'})),
    go('moon', 'Layar mati', () => sleepNow()), go('power', 'Daya', () => a11yAction('power'))));
}
function drawWidgets() {
  const now = new Date(), used = stat.total ? 100 - stat.free / stat.total * 100 : 0;
  const meter = p => { const b = el('i'); b.style.width = Math.max(0, Math.min(100, p)) + '%'; return el('div', 'meter', b); };
  const head = el('div', 'whead', svg('android', 'ad'), el('b', '', 'Pusat widget'), el('span', '', raw(now.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long'}))));
  const notes = nhist.slice(0, 3).map(n => {
    const a = app(n.pkg);
    return el('div', 'wnrow', a ? appIcon(a, 'pic') : el('div', 'sys', '🔔'), el('div', '', el('b', '', raw(n.title || (a ? a.name : n.pkg))), el('span', '', raw(n.text || ''))), el('em', '', raw(nAgo(n.t))));
  });
  const notifCard = el('div', 'card wfull', el('b', '', 'Notifikasi'), ...(notes.length ? notes : [el('div', 'dw-sub', 'Tidak ada notifikasi baru')]),
    nhist.length ? btn('wlink', () => { panels(); if (panels('nhist')) nPanel(); }, tf('Lihat semua') + ' (' + nhist.length + ')') : null);
  const left = el('div', 'wpane', widgetGallery(), el('div', 'wmini',
    el('div', 'card wfull', el('div', 'big', fmtTime(now)), el('div', 'dw-sub', raw(now.toLocaleDateString(LOCALES[LANG], {weekday: 'long', day: 'numeric', month: 'long', year: 'numeric'})))),
    el('div', 'card', el('div', 'wstat', el('b', '', 'Baterai'), el('span', 'dw-sub', stat.charging ? 'Mengisi daya' : '')), el('div', 'big', raw((stat.battery ?? '?') + '%')), meter(stat.battery ?? 0)),
    el('div', 'card', el('div', 'wstat', el('b', '', 'Penyimpanan'), el('span', 'dw-sub', raw(Math.round(used) + '%'))), meter(used), el('div', 'dw-sub', tf('{0} kosong dari {1}', size(stat.free || 0), size(stat.total || 0)))),
    notifCard));
  const right = el('div', 'wpane', ...(window.petsCard ? [petsCard()] : []), ...(window.voiceCard ? [voiceCard()] : []), aiCard(), permCard(), quickFeatures());
  const keep = [$('#widgets .wpane')?.scrollTop || 0, $('#widgets .wpane:nth-child(2)')?.scrollTop || 0];
  $('#widgets').replaceChildren(head, el('div', 'wbody', left, right));
  left.scrollTop = keep[0]; right.scrollTop = keep[1];
}
document.addEventListener('visibilitychange', () => { if (!document.hidden && $('#widgets').classList.contains('show')) refreshStatus().then(drawWidgets).catch(() => {}); });
let gpu;
function gpuName() {
  if (gpu !== undefined) return gpu;
  try {
    const gl = document.createElement('canvas').getContext('webgl'), x = gl.getExtension('WEBGL_debug_renderer_info');
    gpu = gl.getParameter(x ? x.UNMASKED_RENDERER_WEBGL : gl.RENDERER) || '';
  } catch (e) { gpu = ''; }
  return gpu;
}

$('#bWidgets').append(svg('android', 'ad'));
$('#bWidgets').onclick = () => { if (panels('widgets')) drawWidgets(); };
$('#bNotif').onclick = () => { if (panels('nhist')) nPanel(); };
hold($('#bNotif'), () => nToggleSilent());
$('#bQuick').onclick = () => { quickMode = 'main'; if (panels('quick')) refreshStatus().then(drawQuick); };
$('#bClock').onclick = () => { month = new Date(); if (panels('calendar')) drawCalendar(); };
$('#bShow').onclick = () => { panels(); const any = wins.some(visible); for (const w of wins) if (w.space === space) w.min = any; layout(); };
function tick() {
  const n = new Date();
  $('#bClock').replaceChildren(el('span', '', fmtTime(n)), el('span', '', fmtDate(n)));
}
async function refreshStatus() {
  const was = stat;
  stat = await native('status');
  if (was && was.wifi !== undefined && stat.wifi !== undefined && was.wifi !== stat.wifi) sfx(stat.wifi ? 'wifiOn' : 'wifiOff');
  if (stat.charging !== undefined) plugChange(stat.charging);
  if (lastCharging !== null && lastCharging !== !!stat.charging && idleOn() && store.get('idleSkipCharge', false)) applySysTimeout();
  lastCharging = !!stat.charging;
  curSync();
  const net = svg(stat.plane ? 'plane' : !stat.wifi && stat.data ? 'phone' : 'wifi'); net.style.opacity = stat.wifi || stat.data || stat.plane ? 1 : .3;
  $('#bQuick').replaceChildren(net, svg('sound'), svg('battery'), el('b', '', (stat.battery ?? '?') + '%'));
}

/* ---------- seret & lepas berkas (File Explorer -> folder / jendela lain / web / sampah) ---------- */
/* Jendela web adalah WebView native di atas launcher: cari dari daftar webWins, bukan elementFromPoint. */
function webWinAt(x, y) {
  let hit = null;
  for (const ww of webWins) {
    if (ww.active === false) continue;
    if (!visible(ww.win)) continue;
    const rr = (ww.area || ww.body).getBoundingClientRect();
    const r = ww.overlay ? {left: rr.left, top: rr.top + 22, right: rr.right, bottom: rr.bottom}
      : {left: rr.left, top: rr.top, right: rr.right, bottom: rr.bottom};
    if (x < r.left || x > r.right || y < r.top || y > r.bottom) continue;
    let covered = false;                                  // jendela lain di atasnya menutupi isi web
    for (const o of wins) {
      if (o === ww.win || !visible(o) || (+o.node.style.zIndex || 0) <= (+ww.win.node.style.zIndex || 0)) continue;
      const q = o.node.getBoundingClientRect();
      if (q.left < r.right && q.right > r.left && q.top < r.bottom && q.bottom > r.top) { covered = true; break; }
    }
    if (covered) continue;
    if (!hit || (+ww.win.node.style.zIndex || 0) >= (+hit.win.win.node.style.zIndex || 0)) hit = {win: ww, x: x - r.left, y: y - r.top};
  }
  return hit;
}
/**
 * Seret daftar path berkas. opts.target(el) boleh mengembalikan target khusus,
 * opts.onOver(target) untuk sorotan tambahan, opts.onDrop(target, event) dijalankan saat dilepas.
 */
function startFileDrag(e, paths, opts) {
  opts = opts || {};
  paths = paths.filter(p => p && !p.startsWith('desk:'));
  if (!paths.length) return;
  const ghost = el('div', 'filedrag', el('div', 'sys', paths.length > 1 ? String(paths.length) : '📄'),
    el('span', '', paths.length > 1 ? tf('{0} item', paths.length) : paths[0].split('/').pop()));
  document.body.append(ghost);
  let over = null;
  const off = e.pointerType === 'touch' ? {x: 18, y: -48} : {x: 14, y: 14};   // sentuh: bayangan di atas jari supaya tujuan tidak tertutup
  const place = (x, y) => { ghost.style.transform = 'translate3d(' + (x + off.x) + 'px,' + (y + off.y) + 'px,0)'; };
  place(e.clientX, e.clientY);
  const targetAt = (x, y) => {
    const ww = webWinAt(x, y);
    if (ww) return {kind: 'web', ww: ww.win, x: ww.x, y: ww.y, node: ww.win.win.node};
    const n = document.elementFromPoint(x, y);
    if (!n) return null;
    const trash = n.closest('#icons [data-key="s:trash"]');
    if (trash) return {kind: 'trash', node: trash};
    const an = n.closest('[data-pkg]');                 // ikon aplikasi mana pun: desktop, taskbar, atau menu Mulai
    if (an && an.dataset.pkg) return {kind: 'app', pkg: an.dataset.pkg, node: an};
    if (opts.target) { const q = opts.target(n, x, y); if (q) return q; }
    const wn = n.closest('.win');
    if (wn && wn._drop) return {kind: 'win', node: wn, drop: wn._drop};
    return null;
  };
  const paint = tg => {
    if (over && over.node && over.node !== (tg && tg.node)) over.node.classList.remove('dropover');
    over = tg;
    if (tg && tg.node) tg.node.classList.add('dropover');
    ghost.style.opacity = tg && tg.kind === 'web' ? '.35' : '1';
    if (opts.onOver) opts.onOver(tg);
  };
  const move = m => {
    if (m.cancelable) m.preventDefault();
    place(m.clientX, m.clientY);
    paint(targetAt(m.clientX, m.clientY));
  };
  const up = m => {
    document.removeEventListener('pointermove', move, true);
    document.removeEventListener('pointerup', up, true);
    document.removeEventListener('pointercancel', up, true);
    document.removeEventListener('touchmove', tm, true);
    const tg = targetAt(m.clientX, m.clientY);
    if (tg) over = tg;
    ghost.remove();
    if (over && over.node) over.node.classList.remove('dropover');
    if (opts.onOver) opts.onOver(null);
    if (over && opts.onDrop) opts.onDrop(over, m);
  };
  const tm = ev => { if (ev.cancelable) ev.preventDefault(); };
  document.addEventListener('pointermove', move, true);
  document.addEventListener('pointerup', up, true);
  document.addEventListener('pointercancel', up, true);
  document.addEventListener('touchmove', tm, {capture: true, passive: false});
  paint(targetAt(e.clientX, e.clientY));
}

/* ---------- File Explorer ---------- */
const size = n => { const u = ['B','KB','MB','GB','TB']; let i = 0; while (n >= 1024 && i < 4) { n /= 1024; i++; } return n.toFixed(i ? 1 : 0) + ' ' + u[i]; };
const ext = n => n.includes('.') ? n.split('.').pop().toLowerCase() : '';
const IMG = ['jpg','jpeg','png','gif','webp','bmp','heic','heif'], VID = ['mp4','mkv','webm','3gp','mov','m4v'], AUD = ['mp3','m4a','ogg','wav','flac','aac'];
const TXT = ['txt','md','log','json','js','java','py','sh','xml','html','css','csv','gradle','properties','ini'];
const refreshers = new Set();
const refreshFiles = () => { for (const r of refreshers) r(); };

function explorer(start) {
  const win = openWin('File Explorer', 'folder', 720, 390);
  let path = start, past = [], future = [], items = [], sel = new Set(), list = store.get('listView', true), sort = store.get('xSort', 'name'), rev = store.get('xRev', false), hidden = store.get('xHidden', false), token = 0;
  let compact = store.get('xCompact', false), zoom = store.get('xZoom', 1), pathEdit = false, bookmarks = store.get('xBm', []);
  if (!Array.isArray(bookmarks)) bookmarks = [];
  if (typeof zoom !== 'number' || !isFinite(zoom)) zoom = 1;
  const tools = el('div', 'tools'), actions = el('div', 'tools'), side = el('div', 'side'), view = el('div', 'view'), status = el('div', 'status');
  const crumbs = el('div', 'crumbs'), find = el('input'), pathIn = el('input', 'search'), head = el('div', 'xhead');
  find.placeholder = t('Cari');
  pathIn.placeholder = t('Bar lokasi');
  pathIn.onkeydown = e => {
    if (e.key === 'Enter') { pathEdit = false; go(pathIn.value.trim()); }
    else if (e.key === 'Escape') { pathEdit = false; drawTools(); }
  };
  const inTrash = () => path === 'trash:', inPC = () => path === 'pc:';
  const inLinux = () => !!roots.kalifs && path.startsWith(roots.kalifs);
  const drives = () => [['internal', 'Internal (C:)', 'drive'], ['sdcard', 'Kartu SD (D:)', 'drive'], ['kalifs', 'Kali Linux (K:)', 'term']].filter(([k]) => roots[k]);
  const placeName = () => inPC() ? 'Komputer Ini' : inTrash() ? 'Tempat Sampah' : (drives().find(([k]) => roots[k] === path) || [])[1] || path.split('/').pop() || '/';
  const go = p => { if (p === path) return load(); past.push(path); future = []; path = p; find.value = ''; load(); };
  const tool = (icon, label, fn, off, tip) => { const b = btn('', fn, svg(icon), label || ''); b.disabled = !!off; if (tip) b.title = t(tip); return b; };
  const drop = (icon, label, fn, off) => { const b = tool(icon, label, fn, off); b.append(el('i', 'chev', raw('⌄'))); return b; };
  const sep = () => el('span', 'xsep');
  const picked = () => items.filter(f => sel.has(f.path));
  const done = p => p.then(() => { refreshFiles(); trashIcon(); }, () => { refreshFiles(); trashIcon(); });
  let order = [], visCount = 0, anchor = -1, cursor = -1, drag = null, lastType = 'touch', edge = 0, swallow = false, fileHold = false;
  const buzz = () => { try { navigator.vibrate && navigator.vibrate(18); } catch (_) {} };
  const SORTS = {name: 'Nama', time: 'Terbaru', size: 'Ukuran', type: 'Jenis'};
  const shown = () => {
    const q = find.value.toLowerCase(), d = rev ? -1 : 1;
    return items.filter(f => (hidden || !f.name.startsWith('.')) && f.name.toLowerCase().includes(q))
      .sort((a, b) => b.dir - a.dir || d * (sort === 'name' ? a.name.localeCompare(b.name, undefined, {numeric: true, sensitivity: 'base'})
        : sort === 'type' ? (ext(a.name).localeCompare(ext(b.name)) || a.name.localeCompare(b.name, undefined, {numeric: true, sensitivity: 'base'}))
        : (b[sort] || 0) - (a[sort] || 0)));
  };
  const up = () => { if (!inPC()) go(inTrash() || drives().some(([k]) => roots[k] === path) ? 'pc:' : path.slice(0, path.lastIndexOf('/')) || 'pc:'); };
  const pickAll = () => { sel = new Set(shown().map(f => f.path)); paintSel(); };
  const allSel = () => { const v = shown(); return v.length > 0 && v.every(f => sel.has(f.path)); };
  const toggleAll = () => { if (allSel()) clearSel(); else pickAll(); };
  const invert = () => { const keep = new Set(sel); sel = new Set(shown().map(f => f.path).filter(x => !keep.has(x))); paintSel(); };
  const clearSel = () => { sel = new Set(); anchor = -1; paintSel(); };
  const dup = () => { toast('Menggandakan…'); done(run('paste', {items: [...sel], dest: path, move: false})); };
  const copyPath = () => run('clipSet', {s: picked().map(f => f.path).join('\n')}).then(() => toast('Path disalin'), () => {});
  const fmtFull = ts => fmtDate(new Date(ts)) + ' ' + fmtTime(new Date(ts));
  const info = infoBox;
  /* Seret & lepas berkas: dari daftar ini ke folder, sidebar/drive, breadcrumb, Tempat Sampah,
     Terminal Kali, atau jendela web (best effort). Ctrl/Alt saat melepas = salin, bukan pindah. */
  const expOpts = {
    paths: [],
    target: (n, x, y) => {
      if (inTrash() || inPC()) return null;
      const dn = n.closest('[data-drop]');
      if (dn && dn.dataset.drop) return {kind: 'dir', path: dn.dataset.drop, node: dn};
      let best = null, bd = 1e9;                    // toleransi: folder terdekat (jari menutupi tujuan)
      for (const q of view.querySelectorAll('[data-drop]')) {
        const r = q.getBoundingClientRect();
        const dx = Math.max(r.left - x, 0, x - r.right), dy = Math.max(r.top - y, 0, y - r.bottom), d = Math.hypot(dx, dy);
        if (d < 14 && d < bd) { bd = d; best = q; }
      }
      return best ? {kind: 'dir', path: best.dataset.drop, node: best} : null;
    },
    onDrop: (tg, ev) => {
      const paths = expOpts.paths.length ? expOpts.paths : [...sel];
      if (tg.kind === 'trash' || tg.kind === 'dir' && tg.path === 'trash:') return done(run('trash', {items: paths}));
      if (tg.kind === 'web') return native('webWinDrop', {id: tg.ww.id, paths, x: Math.round(tg.x * dpiZoom), y: Math.round(tg.y * dpiZoom)})
        .then(() => toast('Dilepas ke halaman web'), e => toast(e.message));
      if (tg.kind === 'win') return tg.drop(paths);
      if (tg.kind === 'app') {
        const a = app(tg.pkg), name = a ? a.name : tg.pkg;
        return native('openWithPkg', {paths, pkg: tg.pkg})
          .then(() => {}, () => toast(tf('{0} tidak bisa membuka berkas ini', name)));
      }
      if (tg.kind !== 'dir' || tg.path === 'pc:') return;
      if (tg.path === path) return toast('Sudah di folder ini');
      if (paths.includes(tg.path)) return toast('Tidak bisa memindahkan folder ke dalam dirinya sendiri');
      const copy = !!(ev && (ev.ctrlKey || ev.metaKey || ev.altKey));
      toast(copy ? 'Menyalin…' : 'Memindahkan…');
      done(run('paste', {items: paths, dest: tg.path, move: !copy}));
    }
  };
  const dragFiles = (e, paths) => { expOpts.paths = paths; startFileDrag(e, paths, expOpts); };
  const props = () => {
    const p = picked(); if (!p.length) return;
    if (p.length > 1) {
      const dirs = p.filter(f => f.dir).length, total = p.reduce((n, f) => n + (f.dir ? 0 : f.size || 0), 0);
      info('Properti', [tf('{0} item', p.length), tf('{0} folder', dirs) + ' · ' + tf('{0} berkas', p.length - dirs), t('Ukuran berkas') + ': ' + size(total),
        ...(dirs ? [t('Isi folder tidak dihitung')] : [])].join('\n'));
      return;
    }
    const f = p[0];
    const w = openWin('Properti - ' + f.name, 'file', 440, 380);
    let tab = 'umum', mode = null, inf = {};
    const body = el('div', 'xprops'); w.body.append(body);
    const tabs = () => el('div', 'xptabs',
      btn(tab === 'umum' ? 'on' : '', () => { tab = 'umum'; paint(); }, 'Umum'),
      btn(tab === 'hak' ? 'on' : '', () => { tab = 'hak'; mode = null; paint(); }, 'Hak akses'));
    const line = (k, v) => el('div', 'spec', el('span', '', k), el('em', '', raw(String(v))));
    const rz = m => [6, 3, 0].map(sh => [4, 2, 1].map((bit, i) => (m & (bit << sh)) ? 'rwx'[i] : '-').join('')).join('');
    const paint = async () => {
      try { inf = await native('fileInfo', {path: f.path}); } catch (e) { inf = {}; }
      if (tab === 'umum') {
        const e = ext(f.name);
        body.replaceChildren(tabs(),
          el('div', 'card specs', el('b', '', raw(f.name)),
            line('Jenis', f.desk ? 'Aplikasi' : f.dir ? 'Folder' : e ? e.toUpperCase() + ' berkas' : 'Berkas'),
            line('Lokasi', f.path.slice(0, f.path.lastIndexOf('/')) || '/'),
            line('Ukuran', f.dir ? '-' : size(f.size || 0) + ' (' + (f.size || 0).toLocaleString() + ' B)'),
            line('Diubah', fmtFull(f.time)),
            line('Bisa dibaca', inf.canRead ? 'Ya' : 'Tidak'),
            line('Bisa ditulis', inf.canWrite ? 'Ya' : 'Tidak'),
            line('Bisa dijalankan', inf.canExec ? 'Ya' : 'Tidak')),
          btn('', () => closeWin(w), 'Tutup'));
      } else {
        if (mode == null) mode = (inf.mode || 0) & 0o777;
        const rowFor = (label, shift) => el('div', 'xprow', el('b', '', label),
          ...['Baca', 'Tulis', 'Jalan'].map((n, i) => {
            const bit = (4 >> i) << shift, cb = el('input'); cb.type = 'checkbox'; cb.checked = (mode & bit) !== 0;
            cb.onchange = () => { mode = cb.checked ? mode | bit : mode & ~bit; paint(); };
            return el('label', 'xpchk', cb, n);
          }));
        body.replaceChildren(tabs(),
          el('div', 'card specs', el('b', '', 'Hak akses'),
            el('div', 'note', 'Mode: ' + mode.toString(8).padStart(3, '0') + '  ·  ' + rz(mode)),
            rowFor('Pemilik', 6), rowFor('Grup', 3), rowFor('Lainnya', 0),
            el('div', 'note', 'Ubah hak akses berkas di penyimpanan yang bisa ditulis launcher.')),
          el('div', 'acts',
            btn('primary', async () => { try { await run('chmod', {path: f.path, mode}); toast('Hak akses disimpan'); } catch (e) {} }, 'Terapkan'),
            btn('', () => closeWin(w), 'Tutup')));
      }
    };
    paint();
  };
  const below = (e, items) => { const r = e.currentTarget.getBoundingClientRect(); menu(r.left, r.bottom, items); };
  const sortMenu = e => below(e, [
    ...Object.entries(SORTS).map(([k, label]) => [(sort === k ? '● ' : '○ ') + t(label), () => { sort = k; store.set('xSort', k); draw(); }]),
    [(rev ? '☑ ' : '☐ ') + t('Urut terbalik'), () => { rev = !rev; store.set('xRev', rev); draw(); }],
    [(hidden ? '☑ ' : '☐ ') + t('Tampilkan file tersembunyi'), () => { hidden = !hidden; store.set('xHidden', hidden); draw(); }]]);
  const moreMenu = e => below(e, [['Balik pilihan', invert], sel.size && ['Duplikat', dup], sel.size && ['Properti', props], sel.size && ['Salin path', copyPath],
    sel.size === 1 && picked()[0].dir && ['Buka di jendela baru', () => explorer(picked()[0].path)]]);
  const noDir = () => inPC() || inTrash();
  const newFolder = () => noDir() ? toast('Buka folder dulu, baru buat di dalamnya') : ask('Nama folder baru', 'Folder baru', name => done(run('mkdir', {path, name})));
  const cut = move => { clip = {items: [...sel], move}; toast(tf(move ? '{0} item dipotong' : '{0} item disalin', sel.size)); drawTools(); };
  const paste = () => { if (noDir()) return toast('Buka folder dulu, baru tempel'); const c = clip; if (c.move) clip = null; toast('Menempel…'); done(run('paste', {items: c.items, dest: path, move: c.move})); };
  const rename = () => { const f = picked()[0]; ask('Ganti nama', f.name, name => done(run('rename', {path: f.path, name}))); };
  const trash = () => {
    const p = [...sel], linux = inLinux();
    ask(tf(linux ? 'Hapus permanen {0} item? Tidak bisa dibatalkan.' : 'Pindahkan {0} item ke Tempat Sampah?', p.length), null, () => done(run(linux ? 'kaliDelete' : 'trash', {items: p})));
  };
  const each = method => async () => {
    try {
      for (const p of [...sel]) {
        if (p.startsWith('desk:')) {                  // ikon aplikasi dari desktop
          const pkg = p.slice(5);
          if (method === 'restore') { if (app(pkg) && !shortcuts.includes(pkg)) { shortcuts = [...shortcuts, pkg]; store.set('shortcuts', shortcuts); } else if (!app(pkg)) toast('Aplikasinya sudah tidak terpasang'); }
          deskTrash = deskTrash.filter(x => x.pkg !== pkg); saveDeskTrash(); drawDesk();
        } else await run(method, {path: p});
      }
      if (method === 'purge') sfx('trash');
    } finally { refreshFiles(); trashIcon(); }
  };

  function setList(v) { list = v; compact = false; store.set('listView', v); store.set('xCompact', false); draw(); }
  function setMode(m) { list = m !== 'grid'; compact = m === 'compact'; store.set('listView', list); store.set('xCompact', compact); draw(); }
  const viewMode = () => compact ? 'compact' : list ? 'list' : 'grid';
  function setZoom(v) { zoom = Math.max(.6, Math.min(1.8, Math.round(v * 10) / 10)); store.set('xZoom', zoom); draw(); }
  const newFile = () => noDir() ? toast('Buka folder dulu, baru buat di dalamnya') : ask('Nama berkas teks', 'catatan.txt', name => done(run('writeText', {path: path + '/' + name, text: ''})));
  const newMenu = e => below(e, [['Folder', newFolder], ['Berkas teks', newFile], ['Catatan (Mousepad)', () => notepad(null, path)]]);
  const viewMenu = e => below(e, [
    ['Segarkan', load],
    [(pathEdit ? '● ' : '○ ') + t('Bar lokasi'), () => { pathEdit = !pathEdit; drawTools(); if (pathEdit) pathIn.focus(); }],
    ...Object.entries(SORTS).map(([k, label]) => [(sort === k ? '● ' : '○ ') + t(label), () => { sort = k; store.set('xSort', k); draw(); }]),
    [(rev ? '☑ ' : '☐ ') + t('Urut terbalik'), () => { rev = !rev; store.set('xRev', rev); draw(); }],
    [(hidden ? '☑ ' : '☐ ') + t('Tampilkan file tersembunyi'), () => { hidden = !hidden; store.set('xHidden', hidden); draw(); }],
    ['Perbesar ikon', () => setZoom(zoom + .2)], ['Perkecil ikon', () => setZoom(zoom - .2)], ['Ukuran normal', () => setZoom(1)],
    [(viewMode() === 'grid' ? '● ' : '○ ') + t('Ikon'), () => setMode('grid')],
    [(viewMode() === 'list' ? '● ' : '○ ') + t('Detail'), () => setMode('list')],
    [(viewMode() === 'compact' ? '● ' : '○ ') + t('Ringkas'), () => setMode('compact')]]);
  const mbar = el('div', 'xmenubar',
    btn('', e => below(e, [
      ['Jendela baru', () => explorer(path)], !noDir() && ['Folder baru', newFolder], !noDir() && ['Berkas teks baru', newFile],
      sel.size && ['Ganti nama', rename], sel.size && ['Hapus', trash], sel.size && ['Properti', props],
      ['Tutup jendela', () => closeWin(win)]]), 'Berkas'),
    btn('', e => below(e, [
      sel.size && ['Potong', () => cut(true)], sel.size && ['Salin', () => cut(false)], clip && !noDir() && ['Tempel', paste],
      sel.size && ['Duplikat', dup], ['Pilih semua', pickAll], ['Balik pilihan', invert], sel.size && ['Batal pilih', clearSel]]), 'Ubah'),
    btn('', viewMenu, 'Tampilan'),
    btn('', e => below(e, [
      ['Kembali', () => { if (past.length) { future.push(path); path = past.pop(); load(); } }],
      ['Maju', () => { if (future.length) { past.push(path); path = future.pop(); load(); } }],
      ['Naik', up], ['Beranda', () => go(roots.internal || '/')],
      ['Komputer Ini', () => go('pc:')], ['Sampah', () => go('trash:')]]), 'Buka'),
    btn('', e => below(e, [
      ['Tandai lokasi ini', () => { if (!bookmarks.includes(path)) { bookmarks = [...bookmarks, path]; store.set('xBm', bookmarks); drawSide(); toast('Markah ditambahkan'); } }],
      ...bookmarks.map(p => [p.split('/').pop() || p, () => go(p)])]), 'Markah'),
    btn('', e => below(e, [['Tentang File Explorer', () => info('Tentang File Explorer',
      'File Explorer Desktop Launcher\nJendela mengambang, banyak mode tampilan, seret & lepas, dan hak akses berkas.')]]), 'Bantuan'));
  function drawTools() {
    const back = tool('back', '', () => { future.push(path); path = past.pop(); load(); }, !past.length);
    const fwd = tool('fwd', '', () => { past.push(path); path = future.pop(); load(); }, !future.length);
    find.placeholder = t('Cari') + ' ' + t(placeName());
    // baris navigasi tidak dibuat ulang kalau kotak cari / bar lokasi sedang diketik (fokus & keyboard HP jangan hilang)
    if (document.activeElement !== find && document.activeElement !== pathIn) {
      if (pathEdit) {
        if (pathIn.value !== path) pathIn.value = path;
        tools.replaceChildren(back, fwd, tool('up', '', up, inPC()), tool('refresh', '', load), pathIn);
      } else tools.replaceChildren(back, fwd, tool('up', '', up, inPC()), tool('refresh', '', load), crumbs, find);
    }
    const none = !sel.size, all = () => tool('all', allSel() ? 'Batal pilih' : 'Pilih semua', toggleAll, !items.length);
    const sorting = drop('sort', 'Urutkan', sortMenu, inPC()), viewing = drop(viewMode() === 'grid' ? 'widgets' : viewMode() === 'compact' ? 'todo' : 'list', 'Tampilan', viewMenu, inPC());
    actions.replaceChildren(...(inTrash() ? [
      tool('refresh', 'Pulihkan', each('restore'), none),
      tool('trash', 'Hapus permanen', () => ask(tf('Hapus permanen {0} item? Tidak bisa dibatalkan.', sel.size), null, each('purge')), none),
      sep(), all(), sep(), sorting, viewing
    ] : inPC() ? [drop('plus', 'Baru', newMenu, true), sep(), sorting, viewing] : [
      drop('plus', 'Baru', newMenu), sep(),
      tool('cut', '', () => cut(true), none, 'Potong'), tool('copy', '', () => cut(false), none, 'Salin'), tool('paste', '', paste, !clip, 'Tempel'),
      tool('pen', '', rename, sel.size !== 1, 'Ubah nama'), tool('trash', '', trash, none, 'Hapus'), sep(),
      sorting, viewing, sep(), tool('more', '', moreMenu, false, 'Lainnya'), all()
    ]));
  }
  function drawSide() {
    const item = (p, label, icon, cls) => {
      const b = btn((p === path ? 'on ' : '') + (cls || ''), () => go(p), svg(icon, 'c-' + icon), el('span', '', label));
      if (p !== 'pc:') b.dataset.drop = p;        // tujuan seret & lepas berkas
      return b;
    };
    const pinned = PLACES.filter(([k]) => roots[k] && ['download', 'pictures', 'camera', 'video', 'music', 'documents'].includes(k));
    side.replaceChildren(
      ...pinned.map(([k, label, icon]) => item(roots[k], label, icon)), el('hr'),
      item('pc:', 'Komputer Ini', 'logo'),
      ...drives().filter(([k]) => k !== 'kalifs').map(([k, label, icon]) => item(roots[k], label, icon, 'sub')),
      ...(roots.kalifs ? [el('hr'), el('div', 'xgroup', 'Linux'), item(roots.kalifs, 'Kali Linux (K:)', 'term'), item(roots.kali, 'Kali (root)', 'folder', 'sub')] : []),
      ...(bookmarks.length ? [el('hr'), el('div', 'xgroup', 'Markah'), ...bookmarks.map((p, i) => {
        const bk = item(p, p.split('/').pop() || p, 'folder', 'sub');
        hold(bk, (x, y) => menu(x, y, [['Hapus markah', () => { bookmarks.splice(i, 1); store.set('xBm', bookmarks); drawSide(); }]]));
        return bk;
      })] : []),
      el('hr'), item('trash:', 'Sampah', 'trash'));
  }
  function drawCrumbs() {
    const pc = () => btn('', () => go('pc:'), 'Komputer Ini'), icon = n => svg(n, 'xloc');
    if (inPC()) return crumbs.replaceChildren(icon('logo'), pc());
    if (inTrash()) return crumbs.replaceChildren(icon('trash'), btn('', () => {}, 'Tempat Sampah'));
    const d = drives().slice().reverse().find(([k]) => path === roots[k] || path.startsWith(roots[k] + '/'));
    let at = d ? roots[d[0]] : '';
    const rootBtn = btn('', () => go(at0), d ? d[1] : '/');
    if (at) rootBtn.dataset.drop = at;
    const out = [icon(d ? d[2] : 'folder'), pc(), '›', rootBtn], at0 = at || '/';
    for (const part of path.slice(at.length).split('/').filter(Boolean)) { at += '/' + part; const p = at; const b = btn('', () => go(p), raw(part)); b.dataset.drop = p; out.push('›', b); }
    crumbs.replaceChildren(...out); crumbs.scrollLeft = 999;
  }
  // judul kolom mode Detail: ketuk untuk mengurutkan, ketuk lagi untuk membalik
  function drawHead() {
    head.style.display = list && !compact && !inPC() ? '' : 'none';
    head.replaceChildren(el('span'), ...[['name', 'Nama'], ['time', 'Tanggal diubah'], ['type', 'Jenis'], ['size', 'Ukuran']].map(([k, label]) =>
      btn('c-' + k, () => { if (sort === k) rev = !rev; else { sort = k; rev = false; } store.set('xSort', k); store.set('xRev', rev); draw(); },
        el('span', '', label), el('i', '', raw(sort === k ? (rev !== (k === 'time' || k === 'size') ? '⌄' : '⌃') : '')))));
  }
  const kind = f => f.dir ? t('Folder') : f.desk ? t('Aplikasi') : ext(f.name) ? ext(f.name).toUpperCase() + ' ' + t('berkas') : t('Berkas');
  function drawPC() {
    const tile = (cls, path, icon, title, ...more) => { const b = btn(cls, () => go(path), svg(icon, 'pic c-' + icon), el('div', 'xinfo', el('span', '', title), ...more)); b.dataset.drop = path; return b; };
    const space = roots.space || {};
    const folders = PLACES.filter(([k]) => roots[k] && ['download', 'pictures', 'camera', 'video', 'music', 'documents'].includes(k));
    view.className = 'view pc';
    view.replaceChildren(el('div', 'xsection', 'Folder'), el('div', 'xtiles', ...folders.map(([k, label, icon]) => tile('xtile', roots[k], icon === 'image' || icon === 'video' || icon === 'music' || icon === 'down' ? icon : 'folder', label))),
      el('div', 'xsection', 'Perangkat dan drive'), el('div', 'xtiles', ...drives().map(([k, label, icon]) => {
        const s = space[k];
        if (!s || !s.total) return tile('xtile drive', roots[k], icon, label, el('small', '', k === 'kalifs' ? 'Sistem Linux di penyimpanan internal' : ''));
        const used = 100 - s.free / s.total * 100, bar = el('i', used > 90 ? 'full' : ''); bar.style.width = used + '%';
        return tile('xtile drive', roots[k], icon, label, el('div', 'meter', bar), el('small', '', tf('{0} kosong dari {1}', size(s.free), size(s.total))));
      })));
  }
  function thumb(f) {
    if (f.desk) { const ap = app(f.desk); if (ap) return appIcon(ap); }
    const e = ext(f.name);
    if (!f.dir && window.Native && (IMG.includes(e) || VID.includes(e))) { const i = el('img', 'pic'); i.loading = 'lazy'; i.src = url('thumb', {path: f.to || f.path}); return i; }
    return f.dir ? svg('folder', 'pic folder') : svg(IMG.includes(e) ? 'image' : VID.includes(e) ? 'video' : AUD.includes(e) ? 'music' : 'file', 'pic file');
  }
  function open(f) {
    if (inTrash()) return toast('Pulihkan dulu untuk membuka');
    const e = ext(f.name);
    if (f.to) f = {...f, path: f.to};                 // tautan di dalam Kali
    if (f.dir) go(f.path);
    else if (IMG.includes(e) || VID.includes(e) || AUD.includes(e)) viewer(f, shown().filter(x => !x.dir && [...IMG, ...VID, ...AUD].includes(ext(x.name))), items);
    else if (!NOTEXT.includes(e) && f.size <= 1048576) notepad(f.path);
    else run('open', {path: f.path});
  }
  // Sentuh: ketuk membuka (atau menambah/mengurangi pilihan kalau sudah ada yang dipilih); tahan = pilih, tahan item lain = tambah,
  // tahan lalu geser = pilih berderet (seperti Files/Galeri Android). Tahan item yang sudah dipilih = menu.
  // Mouse: klik = pilih, Ctrl+klik = tambah/kurangi, Shift+klik = rentang, klik 2x = buka, klik kanan = menu, tarik di area kosong = kotak pilih.
  const ctxItems = f => inTrash() ? [['Pulihkan', each('restore')], ['Hapus permanen', () => ask('Hapus permanen?', null, each('purge'))], ['Pilih semua', pickAll]] : [
    ['Buka', () => { clearSel(); open(f); }], !f.dir && ['Edit dengan Mousepad', () => notepad(f.path)], !f.dir && ['Buka dengan aplikasi lain', () => run('open', {path: f.path})],
    sel.size === 1 && f.dir && ['Buka di jendela baru', () => { clearSel(); explorer(f.path); }],
    ['Potong', () => cut(true)], ['Salin', () => cut(false)], ['Duplikat', dup], sel.size === 1 && ['Ganti nama', rename], ['Hapus', trash],
    ['Pilih semua', pickAll], ['Balik pilihan', invert], ['Salin path', copyPath], ['Properti', props]];
  const range = (i, keep) => {
    if (anchor < 0) anchor = i;
    const lo = Math.min(anchor, i), hi = Math.max(anchor, i), s2 = keep ? new Set(sel) : new Set();
    for (let k = lo; k <= hi; k++) s2.add(order[k]);
    sel = s2; cursor = i; paintSel();
  };
  function node(f) {
    const on = sel.has(f.path) ? ' sel' : '';
    const n = list ? el('div', 'line' + on, thumb(f), el('span', 'c-name', raw(f.name)), el('span', 'c-time', raw(fmtFull(f.time))), el('span', 'c-type', raw(kind(f))), el('span', 'c-size', raw(f.dir || f.desk ? '' : size(f.size))))
      : el('div', 'ico' + on, thumb(f), el('span', '', raw(f.name)));
    n.dataset.path = f.path;
    if (f.dir && !inTrash()) n.dataset.drop = f.path;          // folder = tujuan seret & lepas
    const toggle = () => { sel.has(f.path) ? sel.delete(f.path) : sel.add(f.path); anchor = cursor = order.indexOf(f.path); paintSel(); };
    let timer = 0, sx = 0, sy = 0, fired = false;
    n.addEventListener('pointerdown', e => {
      lastType = e.pointerType; fired = false;
      if (e.button !== 0) return;
      if (e.pointerType === 'mouse') {
        if (inTrash() || inPC()) return;
        if (!e.ctrlKey && !e.shiftKey && !sel.has(f.path)) { sel = new Set([f.path]); anchor = cursor = order.indexOf(f.path); paintSel(); }
        if (!sel.has(f.path)) return;
        const x0 = e.clientX, y0 = e.clientY, paths = [...sel];
        const mv = m => { if (Math.hypot(m.clientX - x0, m.clientY - y0) < 6) return; cleanup(); fired = true; dragFiles(m, paths); };
        const up = () => cleanup();
        const cleanup = () => { document.removeEventListener('pointermove', mv, true); document.removeEventListener('pointerup', up, true); };
        document.addEventListener('pointermove', mv, true); document.addEventListener('pointerup', up, true);
        return;
      }
      sx = e.clientX; sy = e.clientY; clearTimeout(timer);
      timer = setTimeout(() => {
        fired = true; buzz();
        if (sel.has(f.path)) {                 // sudah dipilih: geser = seret berkas, lepas tanpa geser = menu
          if (inTrash() || inPC()) { menu(sx, sy, ctxItems(f)); return; }
          const x0 = sx, y0 = sy, paths = [...sel];
          fileHold = true;
          const mv = m => { if (Math.hypot(m.clientX - x0, m.clientY - y0) < 6) return; cleanup(); fileHold = false; dragFiles(m, paths); };
          const up = () => { cleanup(); menu(x0, y0, ctxItems(f)); };
          const cleanup = () => { fileHold = false; document.removeEventListener('pointermove', mv, true); document.removeEventListener('pointerup', up, true); document.removeEventListener('pointercancel', up, true); };
          document.addEventListener('pointermove', mv, true); document.addEventListener('pointerup', up, true); document.addEventListener('pointercancel', up, true);
          return;
        }
        sel.add(f.path); anchor = cursor = order.indexOf(f.path);
        drag = {base: new Set(sel), last: anchor, timer: setInterval(() => { if (edge) view.scrollTop += edge * 14; }, 16)};
        paintSel();
      }, 300);
    });
    n.addEventListener('pointermove', e => { if (!fired && Math.hypot(e.clientX - sx, e.clientY - sy) > 16) clearTimeout(timer); });
    for (const ev of ['pointerup', 'pointercancel', 'pointerleave']) n.addEventListener(ev, () => clearTimeout(timer));
    n.addEventListener('click', e => { if (fired) { e.stopImmediatePropagation(); e.preventDefault(); fired = false; } }, true);
    n.onclick = e => {
      const i = order.indexOf(f.path);
      if ((e.pointerType || lastType) === 'mouse') {
        if (e.ctrlKey || e.metaKey) toggle();
        else if (e.shiftKey) range(i, false);
        else { sel = new Set([f.path]); anchor = cursor = i; paintSel(); }
      } else if (sel.size) toggle(); else open(f);
    };
    n.ondblclick = () => { if (lastType === 'mouse') open(f); };
    n.addEventListener('contextmenu', e => {
      e.preventDefault(); e.stopPropagation();
      if (lastType !== 'mouse') return;                      // sentuh: menu sudah ditangani tekan-lama
      if (!sel.has(f.path)) { sel = new Set([f.path]); anchor = cursor = order.indexOf(f.path); paintSel(); }
      menu(e.clientX, e.clientY, ctxItems(f));
    });
    return n;
  }
  function paintSel() {
    for (const n of view.children) if (n.dataset && n.dataset.path) n.classList.toggle('sel', sel.has(n.dataset.path));
    view.classList.toggle('selmode', sel.size > 0);
    setStatus(); drawTools();
  }
  function setStatus() {
    const tot = picked().reduce((n, f) => n + (f.dir ? 0 : f.size || 0), 0);
    const vm = (v, icon, tip) => { const b = btn(viewMode() === v ? 'on' : '', () => setMode(v), svg(icon)); b.title = t(tip); return b; };
    const zb = (txt, fn, tip) => { const b = btn('', fn, txt); b.title = t(tip); return b; };
    status.replaceChildren(el('span', '', tf('{0} item', inPC() ? view.querySelectorAll('.xtile').length : visCount)),
      ...(sel.size ? [el('span', '', tf('{0} dipilih', sel.size) + (tot ? '  ' + size(tot) : ''))] : []), el('span', 'grow'),
      el('span', '', tf('Sisa {0}', size(stat.free || 0))),
      ...(inPC() ? [] : [zb('−', () => setZoom(zoom - .2), 'Perkecil ikon'), zb('+', () => setZoom(zoom + .2), 'Perbesar ikon'),
        vm('list', 'list', 'Detail'), vm('grid', 'widgets', 'Ikon'), vm('compact', 'todo', 'Ringkas')]));
  }
  function draw() {
    drawHead();
    if (inPC()) { visCount = 0; order = []; drawPC(); setStatus(); return drawTools(); }
    const q = find.value, vis = shown();
    const at = view.scrollTop;
    view.className = 'view' + (list ? '' : ' grid') + (compact ? ' compact' : '');
    view.style.setProperty('--xzoom', zoom);
    view.replaceChildren(...vis.map(node));
    if (!vis.length) view.append(el('div', 'empty', q ? 'Tidak ditemukan' : 'Folder ini kosong'));
    view.scrollTop = at;
    visCount = vis.length; order = vis.map(f => f.path); view.classList.toggle('selmode', sel.size > 0); setStatus();
    drawTools();
  }
  async function load() {
    const t = ++token, at = path;
    sel = new Set(); anchor = cursor = -1;
    // dibaca ulang tiap kali: Kali bisa baru dipasang atau kartu SD baru dimasukkan setelah launcher dibuka
    try { roots = await native('roots'); } catch (e) {}
    if (t !== token) return;
    drawSide(); drawCrumbs(); drawTools();
    win.setTitle(placeName());
    if (inPC()) { items = []; view.scrollTop = 0; return draw(); }
    try {
      const got = await native(inTrash() ? 'trashList' : 'list', {path: at});
      if (t !== token) return;
      items = inTrash() ? [...got, ...deskTrash.map(x => ({name: x.name, path: 'desk:' + x.pkg, dir: false, time: x.t, size: 0, desk: x.pkg}))] : got;
      view.scrollTop = 0; draw();
    } catch (e) {
      if (t !== token) return;
      items = []; draw();
      view.replaceChildren(el('div', 'empty', el('div', '', e.message), stat.access ? null : btn('', () => run('askStorage'), 'Izinkan akses semua file')));
    }
  }
  find.oninput = draw;
  hold(view, (x, y) => menu(x, y, inPC() ? [['Segarkan', load]] : inTrash() ? [['Pilih semua', pickAll], sel.size && ['Batal pilih', clearSel]] : [['Folder baru', newFolder], ['Berkas teks baru', newFile], clip && ['Tempel', paste], ['Pilih semua', pickAll], sel.size && ['Balik pilihan', invert], sel.size && ['Batal pilih', clearSel],
    [(hidden ? '☑ ' : '☐ ') + t('Tampilkan file tersembunyi'), () => { hidden = !hidden; store.set('xHidden', hidden); draw(); }],
    ['Perbesar ikon', () => setZoom(zoom + .2)], ['Perkecil ikon', () => setZoom(zoom - .2)], ['Ukuran normal', () => setZoom(1)],
    ['Buka di jendela baru', () => explorer(path)], ['Segarkan', load]]),
    e => e.pointerType === 'mouse' || !!e.target.closest('[data-path]'));
  view.onclick = e => { if (swallow) { swallow = false; return; } if (e.target === view && sel.size) clearSel(); };
  // tahan lalu geser: pilih berderet
  view.addEventListener('pointermove', e => {
    if (!drag || e.pointerType === 'mouse') return;
    const hit = document.elementFromPoint(e.clientX, e.clientY), nd = hit && hit.closest && hit.closest('[data-path]');
    if (nd && view.contains(nd)) {
      const j = order.indexOf(nd.dataset.path);
      if (j >= 0 && j !== drag.last) { drag.last = j; cursor = j; const s2 = new Set(drag.base); for (let k = Math.min(anchor, j); k <= Math.max(anchor, j); k++) s2.add(order[k]); sel = s2; paintSel(); }
    }
    const r = view.getBoundingClientRect(); edge = e.clientY < r.top + 36 ? -1 : e.clientY > r.bottom - 36 ? 1 : 0;
  });
  const endDrag = () => { fileHold = false; if (drag) { clearInterval(drag.timer); drag = null; edge = 0; } };
  view.addEventListener('pointerup', endDrag); view.addEventListener('pointercancel', endDrag);
  view.addEventListener('touchmove', e => { if ((drag || fileHold) && e.cancelable) e.preventDefault(); }, {passive: false});
  // mouse: tarik di area kosong = kotak pilih
  view.addEventListener('pointerdown', e => {
    lastType = e.pointerType; swallow = false;
    if (inPC() || e.pointerType !== 'mouse' || e.button !== 0 || e.target.closest('[data-path]')) return;
    const base = e.ctrlKey || e.metaKey ? new Set(sel) : new Set(), r0 = view.getBoundingClientRect();
    const x0 = e.clientX - r0.left + view.scrollLeft, y0 = e.clientY - r0.top + view.scrollTop, box = el('div', 'band');
    let moved = false;
    view.append(box); view.setPointerCapture(e.pointerId);
    const mv = m => {
      const x1 = m.clientX - r0.left + view.scrollLeft, y1 = m.clientY - r0.top + view.scrollTop;
      const L = Math.min(x0, x1), T = Math.min(y0, y1), W = Math.abs(x1 - x0), H = Math.abs(y1 - y0);
      if (!moved && W + H < 6) return;
      moved = true; Object.assign(box.style, {left: L + 'px', top: T + 'px', width: W + 'px', height: H + 'px'});
      const s2 = new Set(base);
      for (const n of view.children) if (n.dataset && n.dataset.path && n.offsetLeft < L + W && n.offsetLeft + n.offsetWidth > L && n.offsetTop < T + H && n.offsetTop + n.offsetHeight > T) s2.add(n.dataset.path);
      sel = s2; paintSel();
    };
    const up = () => { view.removeEventListener('pointermove', mv); view.removeEventListener('pointerup', up); view.removeEventListener('pointercancel', up); box.remove(); swallow = moved; };
    view.addEventListener('pointermove', mv); view.addEventListener('pointerup', up); view.addEventListener('pointercancel', up);
  }, true);
  win.node.tabIndex = -1; win.node.style.outline = 'none';
  win.node.addEventListener('pointerdown', e => { if (!e.target.closest('input,textarea')) win.node.focus({preventScroll: true}); });
  win.node.addEventListener('keydown', e => {
    if (e.target.closest('input,textarea')) return;
    const k = e.key.toLowerCase(), c = e.ctrlKey || e.metaKey, tr = inTrash() || inPC();
    if (c && k === 'a') pickAll();
    else if (c && k === 'c' && sel.size && !tr) cut(false);
    else if (c && k === 'x' && sel.size && !tr) cut(true);
    else if (c && k === 'v' && clip && !tr) paste();
    else if (c && k === 'd' && sel.size && !tr) dup();
    else if (c && e.shiftKey && k === 'n' && !tr) newFolder();
    else if (k === 'delete' && sel.size && !tr) trash();
    else if (k === 'f2' && sel.size === 1 && !tr) rename();
    else if (k === 'f5') load();
    else if (k === 'enter' && sel.size === 1) open(picked()[0]);
    else if (k === 'backspace') up();
    else if (k === 'escape' && sel.size) clearSel();
    else if (['arrowleft', 'arrowright', 'arrowup', 'arrowdown', 'home', 'end'].includes(k) && order.length) {
      let cols = 0; const f0 = view.firstElementChild;
      if (!list && f0) for (const n of view.children) { if (n.offsetTop !== f0.offsetTop) break; cols++; }
      cols = Math.max(1, cols);
      const step = {arrowleft: -1, arrowright: list ? 0 : 1, arrowup: list ? -1 : -cols, arrowdown: list ? 1 : cols}[k];
      let j = k === 'home' ? 0 : k === 'end' ? order.length - 1 : cursor < 0 ? 0 : Math.max(0, Math.min(order.length - 1, cursor + step));
      if (cursor < 0 && step) j = step > 0 ? 0 : order.length - 1;
      if (e.shiftKey) range(j, false); else { sel = new Set([order[j]]); anchor = cursor = j; paintSel(); }
      const nd = view.children[j]; if (nd && nd.scrollIntoView) nd.scrollIntoView({block: 'nearest'});
    }
    else return;
    e.preventDefault();
  });
  win.node.classList.add('xwin'); tools.classList.add('xnav'); actions.classList.add('xcmd'); side.classList.add('xside'); status.classList.add('xstatus');
  win.body.append(mbar, tools, actions, el('div', 'split', side, el('div', 'xmain', head, view)), status);
  const refresh = () => { if (win.node.isConnected) load(); else refreshers.delete(refresh); };
  refreshers.add(refresh);
  load();
  return win;
}

/* ---------- Notepad, penampil media, personalisasi ---------- */
const NOTEXT = ['apk','zip','rar','7z','gz','xz','tar','pdf','doc','docx','xls','xlsx','ppt','pptx','jar','dex','so','bin','iso','ttf'];
const pads = new Map();   // berkas yang sedang terbuka -> jendelanya
async function notepad(path, dir) {
  if (path && pads.has(path)) return focus(pads.get(path));
  let text = '';
  if (path) {
    try { text = await run('readText', {path}); } catch (e) { return; }
    if (/[\u0000\uFFFD]/.test(text)) { toast('Bukan berkas teks'); return run('open', {path}); }
  }
  let crlf = text.includes('\r\n'), saved, find = '', size = 13;
  const win = openWin('Mousepad', 'pen', 560, 340);
  const area = el('textarea'), stat = el('div', 'mpstat'); area.value = text; area.spellcheck = false; saved = area.value;
  const dirty = () => area.value !== saved;
  const info = () => {
    const before = area.value.slice(0, area.selectionStart).split('\n');
    stat.textContent = `Baris ${before.length}, Kolom ${before[before.length - 1].length + 1}  •  ${path || 'Belum disimpan'}`;
    win.setTitle((dirty() ? '*' : '') + (path ? path.split('/').pop() : 'Catatan baru') + ' - Mousepad');
  };
  const write = p => run('writeText', {path: p, text: crlf ? area.value.replace(/\n/g, '\r\n') : area.value}).then(() => {
    pads.delete(path); path = p; pads.set(p, win); saved = area.value; info(); toast('Tersimpan'); refreshFiles();
  });
  const saveAs = () => ask('Simpan sebagai (nama atau path lengkap)', path || 'catatan.txt', async name => {
    if (!name) return;
    const p = name.startsWith('/') ? name : (dir || roots.documents) + '/' + name, cut = p.lastIndexOf('/');
    const taken = await native('list', {path: p.slice(0, cut)}).catch(() => []);
    if (taken.some(f => f.name === p.slice(cut + 1))) ask(tf('Timpa {0}?', p.slice(cut + 1)), null, () => write(p)); else write(p);
  });
  const save = () => path ? write(path) : saveAs();
  const next = () => {
    const low = area.value.toLowerCase(), q = find.toLowerCase();
    let i = low.indexOf(q, area.selectionEnd); if (i < 0) i = low.indexOf(q);
    if (i < 0) return toast('Tidak ditemukan');
    area.focus(); area.setSelectionRange(i, i + q.length); info();
  };
  const search = () => ask('Cari', find, q => { if (q) { find = q; next(); } });
  const replace = () => ask('Cari teks', find, q => { if (q) ask('Ganti semua dengan', '', r => { find = q; area.value = area.value.split(q).join(r); info(); }); });
  const goLine = () => ask('Ke baris', '1', n => {
    const i = area.value.split('\n').slice(0, Math.max(0, parseInt(n, 10) - 1 || 0)).join('\n').length;
    area.focus(); area.setSelectionRange(i ? i + 1 : 0, i ? i + 1 : 0); info();
  });
  const zoom = d => { size = Math.max(9, Math.min(26, size + d)); area.style.fontSize = size + 'px'; };
  const b = (label, fn) => btn('', fn, label);
  win.body.append(el('div', 'tools mpbar', b('Baru', () => notepad(null, dir)), b('Buka', () => explorer(path ? path.slice(0, path.lastIndexOf('/')) : roots.internal)),
    b('Simpan', save), b('Simpan sbg', saveAs), b('Cari', search), b('Lanjut', () => find ? next() : search()), b('Ganti', replace), b('Ke baris', goLine),
    b('Wrap', () => { area.wrap = area.wrap === 'off' ? 'soft' : 'off'; }), b('A-', () => zoom(-1)), b('A+', () => zoom(1)),
    b('AI', () => {
      const body = area.value.length > 8000 ? area.value.slice(0, 8000) + '\n… (dipotong)' : area.value;
      aiChatOpen('Asisten', 'Ini isi berkas ' + (path ? '"' + path.split('/').pop() + '"' : 'yang sedang saya tulis')
        + '. Baca sendiri isinya, temukan bagian yang salah/error, dan jelaskan perbaikannya:\n\n' + body);
    })), area, stat);
  area.oninput = area.onkeyup = area.onclick = info;
  area.onkeydown = e => { if (e.ctrlKey && e.key === 's') { e.preventDefault(); save(); } if (e.ctrlKey && e.key === 'f') { e.preventDefault(); search(); } };
  win.canClose = done => { if (!dirty()) return true; ask('Tutup tanpa menyimpan?', null, () => { saved = area.value; done(); }); return false; };
  win.onClose = () => pads.delete(path);
  if (path) pads.set(path, win);
  info();
}
/* ---------- Pemutar media: foto, video, musik (playlist, kecepatan, ulang, acak, slideshow, zoom, subtitle, timer tidur) ---------- */
function infoBox(title, text) {
  const m = $('#modal'), close = () => { m.style.display = 'none'; }, pre = el('pre', '', raw(text));
  pre.style.cssText = 'white-space:pre-wrap;word-break:break-all;margin:0;font:inherit;max-height:50vh;overflow:auto;user-select:text;text-align:left';
  m.replaceChildren(el('div', 'card', el('b', '', title), pre, el('div', '', btn('primary', close, 'Tutup'))));
  m.style.display = 'flex'; sfx('info');
}
function viewer(f, media, allItems) {
  const kindOf = n => { const e = ext(n); return IMG.includes(e) ? 'img' : VID.includes(e) ? 'vid' : AUD.includes(e) ? 'aud' : ''; };
  const famOf = k => k === 'img' ? 'img' : 'av';
  const base = media && media.length ? media : [f];
  const win = openWin(f.name, {img: 'image', vid: 'video', aud: 'music'}[kindOf(f.name)] || 'video', 640, 400);
  let famAll = false, pl = [], i = 0, cur = f, kind = kindOf(f.name), m = null, hist = [], errs = 0, sleepT = 0, slideT = 0, clickT = 0;
  let slideOn = false, listOpen = store.get('mvList', false), zoom = 1, rot = 0, px = 0, py = 0, lastSave = 0, seeking = false, lastClick = 0, subUrl = '', subFile = null, mute = false;
  let subOn = store.get('mvSubs', true), shuffle = store.get('mvShuf', false), rep = store.get('mvRep', 'off'), speed = store.get('mvSpeed', 1), vol = store.get('mvVol', 1), slide = store.get('mvSlide', 4);
  const isAV = () => kind === 'vid' || kind === 'aud';
  const fmtT = s => { s = Math.max(0, Math.floor(s || 0)); const h = Math.floor(s / 3600), mm = Math.floor(s % 3600 / 60); return (h ? h + ':' + p2(mm) : mm) + ':' + p2(s % 60); };
  const mkList = path => {
    const at = base.find(x => x.path === path) || f, fm = famOf(kindOf(at.name));
    pl = famAll ? base.slice() : base.filter(x => famOf(kindOf(x.name)) === fm);
    i = pl.findIndex(x => x.path === path);
    if (i < 0) { pl = [at]; i = 0; }
  };

  const root = el('div', 'mv'), col = el('div', 'col'), stage = el('div', 'mstage'), side = el('div', 'mside');
  const seek = el('input', 'mseek'), tcur = el('span', 'mt', raw('0:00')), ttot = el('span', 'mt', raw('0:00'));
  seek.type = 'range'; seek.min = 0; seek.max = 1000; seek.value = 0;
  const volr = el('input', 'mvol avonly'); volr.type = 'range'; volr.min = 0; volr.max = 100; volr.value = Math.round(vol * 100);
  const ib = (icon, label, fn, cls) => { const b = btn('mb' + (cls ? ' ' + cls : ''), fn, svg(icon)); b.title = t(label); return b; };
  const bPlay = ib('play', 'Putar / jeda', () => togglePlay());
  const bPrev = ib('prev', 'Sebelumnya', () => step(-1));
  const bNext = ib('next', 'Berikutnya', () => step(1));
  const bBack = ib('rew', 'Mundur 10 detik', () => skip(-10), 'avonly');
  const bFwd = ib('ffw', 'Maju 10 detik', () => skip(10), 'avonly');
  const bSpeed = btn('mb txt', e => speedMenu(e), '1x');
  const bRep = ib('repeat', 'Ulangi', () => cycleRep());
  const bShuf = ib('shuffle', 'Acak', () => { shuffle = !shuffle; hist = []; store.set('mvShuf', shuffle); paintBtns(); toast(shuffle ? 'Acak: nyala' : 'Acak: mati'); });
  const bSlide = ib('play', 'Slideshow', () => toggleSlide(), 'imgonly');
  const bZm = ib('zoomout', 'Perkecil', () => zoomBy(-0.25), 'imgonly');
  const bZp = ib('zoomin', 'Perbesar', () => zoomBy(0.25), 'imgonly');
  const bRot = ib('refresh', 'Putar 90°', () => { rot = (rot + 90) % 360; applyImg(); }, 'imgonly');
  const bVol = ib('vol', 'Suara', () => { mute = !mute; if (m && isAV()) m.muted = mute; paintBtns(); }, 'avonly');
  const bList = ib('plist', 'Playlist', () => { listOpen = !listOpen; store.set('mvList', listOpen); paintBtns(); if (listOpen) drawList(); });
  const bFull = ib('max', 'Layar penuh', () => win.node.classList.toggle('max'));
  const bMore = ib('more', 'Lainnya', e => moreMenu(e));
  const ctl = el('div', 'mctl', bPrev, bBack, bPlay, bFwd, bNext, el('i', 'msp'), bSpeed, bRep, bShuf, bSlide, bZm, bZp, bRot, bVol, volr, bList, bFull, bMore);
  col.append(stage, el('div', 'mbar', el('div', 'mrow', tcur, seek, ttot), ctl));
  root.append(col, side); win.body.append(root);

  const up = (e, items) => { const r = e.currentTarget.getBoundingClientRect(); menu(r.left, Math.max(4, r.top - items.filter(Boolean).length * 36 - 8), items); };
  const flash = txt => { const d = el('div', 'mflash', raw(txt)); stage.append(d); setTimeout(() => d.remove(), 650); };

  /* ----- putar ----- */
  const togglePlay = () => { if (isAV()) { if (m) { m.paused ? m.play().catch(() => {}) : m.pause(); } } else toggleSlide(); };
  const skip = s => { if (m && isAV() && isFinite(m.duration)) { m.currentTime = Math.max(0, Math.min(m.duration, m.currentTime + s)); flash((s > 0 ? '+' : '') + s + ' s'); } };
  const nextIndex = (dir, auto) => {
    const n = pl.length;
    if (!n) return -1;
    if (shuffle && n > 1) {
      if (dir < 0 && hist.length) return hist.pop();
      let j; do { j = Math.floor(Math.random() * n); } while (j === i);
      return j;
    }
    const j = i + dir;
    if (j >= 0 && j < n) return j;
    return rep === 'all' || !auto ? (j < 0 ? n - 1 : 0) : -1;
  };
  const step = (dir, auto) => {
    const j = nextIndex(dir, auto);
    if (j < 0) return false;
    if (!(shuffle && dir < 0)) { hist.push(i); if (hist.length > 60) hist.shift(); }
    go(j); return true;
  };
  const go = j => { savePos(); i = j; load(); };
  const savePos = () => {
    if (!m || !isAV() || !isFinite(m.duration) || m.duration < 60) return;
    const d = store.get('mvPos', {});
    if (m.currentTime > 5 && m.currentTime < m.duration - 5) d[cur.path] = Math.floor(m.currentTime); else delete d[cur.path];
    const ks = Object.keys(d); if (ks.length > 60) delete d[ks[0]];
    store.set('mvPos', d);
  };
  const cycleRep = () => {
    rep = {off: 'all', all: 'one', one: 'off'}[rep]; store.set('mvRep', rep);
    if (m && isAV()) m.loop = rep === 'one';
    paintBtns(); toast({off: 'Ulang: mati', all: 'Ulang: semua', one: 'Ulang: satu berkas'}[rep]);
  };
  const setSpeed = v => {
    if (kind === 'img') { slide = v; store.set('mvSlide', v); if (slideOn) armSlide(); toast(v + ' detik per foto'); }
    else { speed = v; store.set('mvSpeed', v); if (m) { m.defaultPlaybackRate = v; m.playbackRate = v; } toast(tf('Kecepatan {0}x', v)); }
    paintBtns();
  };
  const speedMenu = e => {
    const vals = kind === 'img' ? [2, 3, 4, 5, 8, 10, 15] : [0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2, 3], now = kind === 'img' ? slide : speed;
    up(e, vals.map(v => [(v === now ? '● ' : '○ ') + v + (kind === 'img' ? ' s' : 'x'), () => setSpeed(v)]));
  };
  const setSleep = min => {
    clearTimeout(sleepT);
    if (!min) return toast('Timer tidur dimatikan');
    sleepT = setTimeout(() => { if (m && isAV()) m.pause(); slideOn = false; clearTimeout(slideT); paintBtns(); toast('Timer tidur: pemutaran dihentikan'); }, min * 60000);
    toast(tf('Timer tidur {0} menit', min));
  };
  const showInfo = () => {
    const l = [t('Nama') + ': ' + cur.name, t('Lokasi') + ': ' + (cur.path.slice(0, cur.path.lastIndexOf('/')) || '/'), t('Ukuran') + ': ' + size(cur.size || 0), t('Diubah') + ': ' + fmtDate(new Date(cur.time)) + ' ' + fmtTime(new Date(cur.time))];
    if (m && kind === 'img' && m.naturalWidth) l.push(t('Resolusi') + ': ' + m.naturalWidth + ' × ' + m.naturalHeight);
    if (m && kind === 'vid' && m.videoWidth) l.push(t('Resolusi') + ': ' + m.videoWidth + ' × ' + m.videoHeight);
    if (m && isAV() && isFinite(m.duration)) l.push(t('Durasi') + ': ' + fmtT(m.duration));
    l.push(tf('{0} dari {1}', i + 1, pl.length));
    infoBox('Info', l.join('\n'));
  };
  const moreMenu = e => up(e, [
    ['Buka dengan aplikasi lain', () => run('open', {path: cur.path})],
    ['Info', showInfo],
    isAV() && ['Mulai dari awal', () => { if (m) { m.currentTime = 0; m.play().catch(() => {}); } }],
    kind === 'img' && ['Pas layar', () => { zoom = 1; rot = 0; px = py = 0; applyImg(); }],
    kind === 'vid' && subFile && [(subOn ? '☑ ' : '☐ ') + t('Subtitle'), () => { subOn = !subOn; store.set('mvSubs', subOn); applySubs(); }],
    isAV() && ['Timer tidur…', () => up(e, [['15 menit', () => setSleep(15)], ['30 menit', () => setSleep(30)], ['60 menit', () => setSleep(60)], ['Matikan timer', () => setSleep(0)]])],
    [(famAll ? '☑ ' : '☐ ') + t('Playlist: semua jenis media'), () => { famAll = !famAll; mkList(cur.path); paintBtns(); drawList(); }]]);

  /* ----- foto ----- */
  const applyImg = () => {
    if (kind !== 'img' || !m) return;
    const sw = stage.clientWidth, sh = stage.clientHeight;
    m.style.maxWidth = rot % 180 ? sh + 'px' : '100%'; m.style.maxHeight = rot % 180 ? sw + 'px' : '100%';
    m.style.transform = 'translate(' + px + 'px,' + py + 'px) rotate(' + rot + 'deg) scale(' + zoom + ')';
  };
  const zoomBy = d => { zoom = Math.max(0.25, Math.min(8, zoom + d)); if (zoom <= 1) px = py = 0; applyImg(); };
  const armSlide = () => { clearTimeout(slideT); if (slideOn && kind === 'img') slideT = setTimeout(() => { if (!step(1, true)) { slideOn = false; paintBtns(); } }, slide * 1000); };
  const toggleSlide = () => { if (kind !== 'img') return; slideOn = !slideOn; clearTimeout(slideT); if (slideOn) armSlide(); paintBtns(); toast(slideOn ? 'Slideshow: nyala' : 'Slideshow: mati'); };

  /* ----- subtitle (.srt / .vtt dengan nama sama di folder yang sama) ----- */
  const findSub = it => {
    const b = it.name.replace(/\.[^.]+$/, '').toLowerCase();
    return (allItems || []).find(x => !x.dir && /\.(srt|vtt)$/i.test(x.name) && x.name.replace(/\.[^.]+$/, '').toLowerCase() === b) || null;
  };
  const applySubs = async () => {
    if (!m || kind !== 'vid') return;
    const old = m.querySelector('track');
    if (!subOn || !subFile) { if (old) old.track.mode = 'disabled'; return; }
    if (old) { old.track.mode = 'showing'; return; }
    const it = cur;
    try {
      let txt = await (await fetch(url('raw', {path: subFile.path}))).text();
      if (cur !== it || !m) return;
      if (/\.srt$/i.test(subFile.name)) txt = 'WEBVTT\n\n' + txt.replace(/\r/g, '').replace(/(\d\d:\d\d:\d\d),(\d{3})/g, '$1.$2');
      subUrl = URL.createObjectURL(new Blob([txt], {type: 'text/vtt'}));
      const tr = document.createElement('track'); tr.kind = 'subtitles'; tr.default = true; tr.src = subUrl; m.append(tr); tr.track.mode = 'showing';
    } catch (_) {}
  };

  /* ----- muat satu berkas ----- */
  const cleanup = () => {
    if (subUrl) { URL.revokeObjectURL(subUrl); subUrl = ''; }
    if (!m) return;
    m.onerror = m.onended = m.ontimeupdate = m.onplay = m.onpause = m.onloadedmetadata = null;
    try { if (m.tagName !== 'IMG') { m.pause(); m.removeAttribute('src'); m.load(); } } catch (_) {}
    m.remove(); m = null;
  };
  const fail = () => {
    toast(tf('Gagal memutar {0}', cur.name));
    if (pl.length > 1 && ++errs < pl.length) setTimeout(() => { if (m) step(1, true); }, 900);
  };
  function load() {
    const it = pl[i]; cur = it; kind = kindOf(it.name);
    cleanup(); clearTimeout(slideT); stage.replaceChildren();
    win.setTitle(it.name); zoom = 1; rot = 0; px = py = 0; subFile = null;
    root.dataset.kind = kind; stage.style.touchAction = kind === 'img' ? 'none' : 'manipulation';
    const src = url('raw', {path: it.path});
    if (kind === 'img') {
      m = el('img'); m.draggable = false; m.onerror = fail; m.onload = () => { errs = 0; applyImg(); };
      m.src = src; stage.append(m); applyImg();
      tcur.textContent = '0:00'; ttot.textContent = '0:00'; seek.value = 0;
      const nx = pl[(i + 1) % pl.length];
      if (nx && nx !== it && kindOf(nx.name) === 'img') new Image().src = url('raw', {path: nx.path});
      armSlide();
    } else {
      m = el(kind === 'vid' ? 'video' : 'audio');
      m.autoplay = true; m.playsInline = true; m.loop = rep === 'one'; m.volume = vol; m.muted = mute;
      m.defaultPlaybackRate = speed; m.playbackRate = speed;
      m.onloadedmetadata = () => {
        ttot.textContent = fmtT(m.duration); m.playbackRate = speed;
        const p = store.get('mvPos', {})[it.path];
        if (p && m.duration > 60 && p < m.duration - 5) { m.currentTime = p; toast(tf('Lanjut dari {0}', fmtT(p))); }
        errs = 0; paintBtns();
      };
      m.ontimeupdate = () => {
        if (!seeking && isFinite(m.duration) && m.duration > 0) seek.value = Math.round(m.currentTime / m.duration * 1000);
        if (!seeking) tcur.textContent = fmtT(m.currentTime);
        const now = Date.now(); if (now - lastSave > 4000) { lastSave = now; savePos(); }
      };
      m.onplay = m.onpause = paintBtns;
      m.onended = () => { if (rep === 'one') return; if (!step(1, true)) paintBtns(); };
      m.onerror = fail;
      m.src = src;
      if (kind === 'aud') { m.style.display = 'none'; stage.append(el('div', 'mart', svg('music'), el('b', '', raw(it.name)), el('span', '', raw(tf('{0} dari {1}', i + 1, pl.length))))); }
      stage.append(m);
      subFile = kind === 'vid' ? findSub(it) : null; applySubs();
    }
    paintBtns(); if (listOpen) drawList();
  }
  function paintBtns() {
    root.classList.toggle('plist', listOpen);
    const playing = kind === 'img' ? slideOn : !!m && !m.paused;
    bPlay.replaceChildren(svg(playing && isAV() ? 'pause' : 'play')); bSlide.replaceChildren(svg(slideOn ? 'pause' : 'play'));
    bRep.classList.toggle('on', rep !== 'off'); bRep.dataset.b = rep === 'one' ? '1' : '';
    bShuf.classList.toggle('on', shuffle); bList.classList.toggle('on', listOpen);
    bSpeed.textContent = kind === 'img' ? slide + 's' : speed + 'x';
    bVol.replaceChildren(svg(mute || vol === 0 ? 'mute' : 'vol'));
    bPrev.disabled = bNext.disabled = pl.length < 2;
  }
  function drawList() {
    const from = Math.max(0, i - 300), to = Math.min(pl.length, i + 300);
    side.replaceChildren(el('div', 'mhead', el('b', '', tf('Playlist ({0})', pl.length)), btn('mb', () => { listOpen = false; store.set('mvList', false); paintBtns(); }, svg('x'))),
      ...pl.slice(from, to).map((x, k) => {
        const k2 = kindOf(x.name);
        return btn('mrow2' + (from + k === i ? ' on' : ''), () => { hist.push(i); go(from + k); }, svg(k2 === 'img' ? 'image' : k2 === 'vid' ? 'video' : 'music'), el('span', '', raw(x.name)));
      }));
    const on = side.querySelector('.on'); if (on && on.scrollIntoView) on.scrollIntoView({block: 'nearest'});
  }

  /* ----- sentuhan di panggung ----- */
  stage.addEventListener('click', e => {
    if (kind === 'img') return;
    const now = Date.now(), r = stage.getBoundingClientRect(), x = (e.clientX - r.left) / r.width;
    if (now - lastClick < 300) {                     // ketuk 2x: kiri = mundur 10 dtk, kanan = maju 10 dtk, tengah = layar penuh
      clearTimeout(clickT); lastClick = 0;
      if (x < 0.33) skip(-10); else if (x > 0.67) skip(10); else win.node.classList.toggle('max');
    } else { lastClick = now; clickT = setTimeout(togglePlay, 300); }
  });
  const ptrs = new Map(); let pinch0 = 0, z0 = 1, pan0 = null, lastTap = 0;
  stage.addEventListener('pointerdown', e => {
    if (kind !== 'img') return;
    ptrs.set(e.pointerId, {x: e.clientX, y: e.clientY}); try { stage.setPointerCapture(e.pointerId); } catch (_) {}
    if (ptrs.size === 2) { const [a, b] = [...ptrs.values()]; pinch0 = Math.hypot(a.x - b.x, a.y - b.y) || 1; z0 = zoom; pan0 = null; }
    else pan0 = {x: e.clientX, y: e.clientY, px, py, moved: false};
  });
  stage.addEventListener('pointermove', e => {
    if (kind !== 'img' || !ptrs.has(e.pointerId)) return;
    ptrs.set(e.pointerId, {x: e.clientX, y: e.clientY});
    if (ptrs.size === 2) { const [a, b] = [...ptrs.values()]; zoom = Math.max(0.25, Math.min(8, z0 * Math.hypot(a.x - b.x, a.y - b.y) / pinch0)); applyImg(); }
    else if (pan0) {
      const dx = e.clientX - pan0.x, dy = e.clientY - pan0.y;
      if (Math.hypot(dx, dy) > 8) pan0.moved = true;
      if (zoom > 1) { px = pan0.px + dx; py = pan0.py + dy; applyImg(); }
    }
  });
  const endPtr = e => {
    if (kind !== 'img' || !ptrs.has(e.pointerId)) return;
    ptrs.delete(e.pointerId);
    if (ptrs.size === 0 && pan0) {
      const dx = e.clientX - pan0.x, dy = e.clientY - pan0.y, now = Date.now();
      if (e.type === 'pointerup' && zoom <= 1 && Math.abs(dx) > 60 && Math.abs(dx) > Math.abs(dy) * 1.5) step(dx < 0 ? 1 : -1);   // usap kiri/kanan = foto berikutnya/sebelumnya
      else if (!pan0.moved) {                         // ketuk 2x: zoom 2.5x / kembali pas layar
        if (now - lastTap < 300) { zoom = zoom > 1 ? 1 : 2.5; px = py = 0; applyImg(); lastTap = 0; } else lastTap = now;
      }
    }
    if (!ptrs.size) pan0 = null;
  };
  stage.addEventListener('pointerup', endPtr); stage.addEventListener('pointercancel', endPtr);
  stage.addEventListener('wheel', e => {
    e.preventDefault();
    if (kind === 'img') zoomBy(e.deltaY < 0 ? 0.25 : -0.25);
    else { vol = Math.max(0, Math.min(1, vol + (e.deltaY < 0 ? 0.05 : -0.05))); volr.value = Math.round(vol * 100); if (m) { m.volume = vol; } store.set('mvVol', vol); paintBtns(); }
  }, {passive: false});

  seek.oninput = () => { seeking = true; if (m && isFinite(m.duration)) tcur.textContent = fmtT(seek.value / 1000 * m.duration); };
  seek.onchange = () => { if (m && isFinite(m.duration)) m.currentTime = seek.value / 1000 * m.duration; seeking = false; seek.blur(); };
  volr.oninput = () => { vol = volr.value / 100; mute = false; if (m && isAV()) { m.volume = vol; m.muted = false; } store.set('mvVol', vol); paintBtns(); };
  volr.onchange = () => volr.blur();

  /* ----- papan ketik (jendela pemutar sedang aktif) ----- */
  win.node.tabIndex = -1; win.node.style.outline = 'none';
  win.node.addEventListener('pointerdown', e => { if (!e.target.closest('input')) win.node.focus({preventScroll: true}); });
  win.node.addEventListener('keydown', e => {
    const k = e.key, c = e.ctrlKey || e.metaKey;
    if (c || (k === ' ' && e.target.closest('button'))) return;
    const vols = d => { vol = Math.max(0, Math.min(1, vol + d)); volr.value = Math.round(vol * 100); mute = false; if (m && isAV()) { m.volume = vol; m.muted = false; } store.set('mvVol', vol); paintBtns(); flash(Math.round(vol * 100) + '%'); };
    const spd = d => { const L = [0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2, 3]; const j = Math.max(0, Math.min(L.length - 1, L.findIndex(x => x >= speed - 1e-9) + d)); if (isAV()) setSpeed(L[j]); };
    if (k === ' ' || k === 'k') togglePlay();
    else if (k === 'ArrowRight') { if (kind === 'img' && zoom <= 1) step(1); else skip(e.shiftKey ? 10 : 5); }
    else if (k === 'ArrowLeft') { if (kind === 'img' && zoom <= 1) step(-1); else skip(e.shiftKey ? -10 : -5); }
    else if (k === 'ArrowUp') vols(0.05);
    else if (k === 'ArrowDown') vols(-0.05);
    else if (k === 'l') skip(10);
    else if (k === 'j') skip(-10);
    else if (k === 'm') { mute = !mute; if (m && isAV()) m.muted = mute; paintBtns(); }
    else if (k === 'f') win.node.classList.toggle('max');
    else if (k === 'Escape' && win.node.classList.contains('max')) win.node.classList.remove('max');
    else if (k === 'n' || k === 'PageDown') step(1);
    else if (k === 'p' || k === 'PageUp') step(-1);
    else if (k === ']') spd(1);
    else if (k === '[') spd(-1);
    else if (k === '+' || k === '=') zoomBy(0.25);
    else if (k === '-') zoomBy(-0.25);
    else if (k === 'r') { rot = (rot + 90) % 360; applyImg(); }
    else if (k === 's') bShuf.click();
    else if (k === 'Home' && isAV() && m) m.currentTime = 0;
    else if (k === '0') { zoom = 1; rot = 0; px = py = 0; applyImg(); }
    else return;
    e.preventDefault();
  });

  const obs = typeof ResizeObserver === 'function' ? new ResizeObserver(() => { root.classList.toggle('ovl', win.node.offsetWidth < 520); applyImg(); }) : null;
  if (obs) obs.observe(win.node);
  win.onClose = () => { savePos(); cleanup(); clearTimeout(slideT); clearTimeout(sleepT); clearTimeout(clickT); if (obs) obs.disconnect(); };

  mkList(f.path); load();
}
const WALLS = [null, 'linear-gradient(135deg,#ffd9b0,#e8837a 50%,#5b3b6e)', 'linear-gradient(135deg,#d5ecc2,#5fa777 50%,#1f4a43)', 'linear-gradient(135deg,#243b55,#141e30)', '#3d5a6c',
  "url('/wallimg?n=d2') center/cover no-repeat", "url('/wallimg?n=d3') center/cover no-repeat", "url('/wallimg?n=d4') center/cover no-repeat"];
const ACCENTS = ['#0f766e', '#2563eb', '#7c3aed', '#be123c', '#b45309'];
const themeMode = () => store.get('glass', false) ? 'glass' : store.get('dark', false) ? 'dark' : 'light';
function setThemeMode(m) { store.set('glass', m === 'glass'); if (m !== 'glass') store.set('dark', m === 'dark'); theme(); }
Object.assign(TR.en, {'Terang': 'Light', 'Gelap': 'Dark', 'Kaca': 'Glass', 'Latar putih': 'White surfaces', 'Latar gelap': 'Dark surfaces', 'Transparan agak buram, tepi memantulkan cahaya': 'Translucent and slightly blurred, edges reflect light',
  'Font': 'Font', 'Pakai font dari penyimpanan HP': 'Use a font from phone storage', 'Pilih font dari penyimpanan': 'Choose a font from storage', 'Berkas .ttf, .otf, .woff, atau .woff2': '.ttf, .otf, .woff or .woff2 files',
  'Kembali ke font bawaan': 'Back to the default font', 'Hapus font sendiri': 'Remove your custom font', 'Font sekarang: bawaan': 'Current font: default', 'Font sekarang: {0}': 'Current font: {0}', 'Pilih font': 'Choose font',
  'Tidak ada font di folder ini': 'No fonts in this folder', 'Memasang font…': 'Installing font…', 'Font dipakai': 'Font applied', 'Font bawaan dipulihkan': 'Default font restored'});
Object.assign(TR.en, {'Animasi': 'Animations', 'Kecepatan animasi seluruh tampilan': 'Animation speed across the whole UI',
  'Atur kecepatan animasi jendela, menu, panel, notifikasi, dan halaman Setelan di seluruh launcher.': 'Set the animation speed for windows, menus, panels, notifications and Settings pages across the launcher.',
  'Lebih cepat': 'Faster', 'Bawaan': 'Default', 'Lebih halus': 'Smoother', 'Paling lambat': 'Slowest',
  'Putar contoh lagi': 'Play the preview again', 'Lihat animasinya sekali lagi': 'Watch the animation once more',
  'Kembalikan bawaan': 'Reset to default', 'Contoh jendela': 'Sample window'});
Object.assign(TR.en, {
  'Alat HP': 'Phone tools', 'Riwayat teks yang disalin': 'History of copied text', 'Tangkap layar': 'Screenshot',
  'Simpan gambar layar': 'Save the screen image', 'Rekam layar': 'Screen recording',
  'Sedang merekam - ketuk untuk berhenti': 'Recording - tap to stop', 'Rekam layar jadi video': 'Record the screen to video',
  'Baca dan balas SMS': 'Read and reply to SMS', 'Aturan otomatis': 'Automation rules',
  'Aksi otomatis dari jam, baterai, charger, Wi-Fi, atau aplikasi': 'Automatic actions from time, battery, charger, Wi-Fi, or an app',
  'Pemakaian HP': 'Phone usage', 'Baterai, waktu layar, dan data per aplikasi': 'Battery, screen time, and data per app',
  'Izin telepon & SMS': 'Phone & SMS permission', 'Untuk kartu panggilan dan pesan': 'For the call card and messages',
  'Belum ada riwayat. Salin teks saat launcher tampil, atau simpan sekarang.': 'No history yet. Copy text while the launcher is shown, or save it now.',
  'Simpan sekarang': 'Save now', 'Disalin ke clipboard': 'Copied to clipboard', 'Clipboard kosong': 'Clipboard is empty',
  'Riwayat hanya bisa direkam saat launcher tampil (batasan Android 10+). Teks sensitif dari aplikasi sandi tidak disimpan.':
    'History can only be captured while the launcher is shown (Android 10+ limitation). Sensitive text from password apps is not stored.',
  'Jam tertentu': 'Specific time', 'Baterai di bawah': 'Battery below', 'Charger dicolok': 'Charger plugged in',
  'Charger dicabut': 'Charger unplugged', 'Wi-Fi tersambung': 'Wi-Fi connected', 'Wi-Fi terputus': 'Wi-Fi disconnected',
  'Aplikasi dibuka': 'App opened', 'Tema gelap': 'Dark theme', 'Tema terang': 'Light theme', 'Mode kaca': 'Glass mode',
  'Mode realistis': 'Realistic mode', 'Mode hemat': 'Saver mode', 'Mode game': 'Game mode',
  'Senyapkan notifikasi': 'Silence notifications', 'Nyalakan notifikasi': 'Turn notifications on',
  'Atur volume': 'Set volume', 'Atur kecerahan': 'Set brightness', 'Buka aplikasi': 'Open app', 'Tampilkan pesan': 'Show a message',
  'Aturan baru': 'New rule', 'Ubah aturan': 'Edit rule', 'Nama aturan': 'Rule name', 'Nama': 'Name', 'Saat': 'When',
  'Lakukan': 'Do', '+ Tambah aksi': '+ Add action', 'Uji': 'Test',
  'Dicek tiap 5 detik selama launcher berjalan.': 'Checked every 5 seconds while the launcher runs.',
  'Belum ada aturan. Ketuk "Aturan baru".': 'No rules yet. Tap "New rule".', 'Tambahkan minimal satu aksi': 'Add at least one action',
  'Waktu layar': 'Screen time', 'Data': 'Data', 'Segarkan': 'Refresh', 'aplikasi punya jejak': 'apps with activity',
  'Mengisi daya': 'Charging', 'Terlalu panas': 'Overheating', 'Perlu diganti': 'Replace soon', 'Dingin': 'Cold',
  'Tidak ada data. Beri izin "Akses penggunaan" untuk launcher.': 'No data. Grant "Usage access" to the launcher.',
  'terima': 'received', 'kirim': 'sent', 'Percakapan': 'Conversations', '+ Baru': '+ New', 'Tidak ada pesan': 'No messages',
  'Nomor tujuan': 'Destination number', 'Balas…': 'Reply…', 'Kirim': 'Send',
  'Butuh izin SMS untuk membaca dan mengirim pesan.': 'SMS permission is needed to read and send messages.',
  'Izinkan SMS': 'Allow SMS', 'Izin SMS diberikan': 'SMS permission granted', 'Izin SMS ditolak': 'SMS permission denied',
  'Nomor tersembunyi': 'Hidden number', 'Panggilan masuk': 'Incoming call', 'Jawab': 'Answer', 'Tolak': 'Decline',
  'Izin telepon belum ada, membuka aplikasi telepon': 'No phone permission yet, opening the phone app',
  'Izin telepon & SMS diberikan': 'Phone & SMS permission granted', 'Izin telepon & SMS ditolak': 'Phone & SMS permission denied',
  'Tangkap layar butuh Android 11 ke atas': 'Screenshots need Android 11 or newer', 'Gagal menangkap layar': 'Failed to capture the screen',
  'Izinkan Aksesibilitas supaya launcher bisa menangkap layar?': 'Allow Accessibility so the launcher can capture the screen?',
  'Izinkan rekam layar di dialog berikutnya…': 'Allow screen recording in the next dialog…', 'Izin rekam layar ditolak': 'Screen recording permission denied',
  'Merekam layar…': 'Recording the screen…', 'Rekaman dibatalkan': 'Recording cancelled',
  'Sudah di folder ini': 'Already in this folder', 'Tidak bisa memindahkan folder ke dalam dirinya sendiri': "Can't move a folder into itself",
  'Menyalin…': 'Copying…', 'Memindahkan…': 'Moving…', '{0} path ditempel': '{0} paths pasted',
  'Dilepas ke halaman web': 'Dropped onto the web page'
});
Object.assign(TR.en, {
  'Aplikasi berjalan & kinerja HP': 'Running apps & phone performance', 'Terakhir dipakai': 'Last used',
  'Kinerja': 'Performance', 'Jendela': 'Windows', 'Bersihkan cache / Keamanan': 'Clear cache / Security',
  'Di depan': 'In front', 'Terbuka': 'Open', 'Terakhir {0}': 'Last {0}', 'Waktu layar {0}': 'Screen time {0}',
  'Info': 'Info', 'Hentikan': 'Stop', 'Tidak ada aplikasi terbuka atau riwayat.': 'No open apps or history.',
  'Proses launcher': 'Launcher process', 'memori dipakai launcher ini': 'memory used by this launcher',
  'Riwayat': 'History', 'CPU (aksen) & RAM (%)': 'CPU (accent) & RAM (%)',
  '{0} jendela di desktop ini': '{0} windows on this desktop', 'Perkecil semua': 'Minimize all',
  'Fokus': 'Focus', 'Tutup': 'Close',
  'Bicara': 'Speak', 'Lampirkan berkas': 'Attach file', 'Mendengarkan…': 'Listening…',
  'Pengenalan suara tidak tersedia di HP ini': 'Speech recognition is not available on this phone',
  'Izinkan mikrofon, lalu ketuk mic lagi': 'Allow the microphone, then tap the mic again',
  'Gagal mendengar suara': 'Failed to hear your voice', 'Pilih berkas': 'Choose file', 'Naik': 'Up',
  'Lampiran siap: {0}': 'Attachment ready: {0}', 'Lampiran gagal: {0}': 'Attachment failed: {0}',
  'Perangkat': 'Device', 'Nama, versi, API, dan Android': 'Name, version, API, and Android',
  'Tentang Desktop Launcher': 'About Desktop Launcher', 'Tentang': 'About',
  'Memuat info perangkat…': 'Loading device info…',
  'Semua informasi perangkat ada di sini (dipindah dari panel Widget).': 'All device information is here now (moved from the Widgets panel).',
  'Salin info': 'Copy info', 'Info perangkat disalin': 'Device info copied', 'Paket': 'Package', 'Versi': 'Version',
  'API Android': 'Android API', 'Jalan di Android': 'Running on Android',
  'Satu aplikasi untuk desktop: jendela mengambang, taskbar, widget, terminal Kali, AI karakter, dan alat HP.':
    'One app for the desktop: floating windows, taskbar, widgets, Kali terminal, character AI, and phone tools.',
  'Launcher desktop untuk Android': 'Desktop launcher for Android',
  'Belum ada yang dipilih': 'Nothing selected yet', 'Hapus {0} percakapan SMS?': 'Delete {0} SMS conversations?',
  '{0} pesan dihapus': '{0} messages deleted',
  'Android hanya mengizinkan aplikasi Pesan bawaan menghapus SMS. Kalau ditolak, hapus dari aplikasi Pesan.':
    'Android only lets the default Messages app delete SMS. If it is refused, delete them from the Messages app.',
  'Orientasi rekaman': 'Recording orientation', 'Bentuk video hasil rekaman': 'Shape of the recorded video',
  'Otomatis (ikut layar)': 'Automatic (follow screen)', 'Vertikal': 'Portrait',
  'Cara berhenti': 'How to stop', 'Tombol atau goyang HP': 'Button or shake the phone',
  'Ketuk tombol': 'Tap the button', 'Goyang HP': 'Shake the phone',
  'Sensitivitas goyang': 'Shake sensitivity', 'Makin besar = makin mudah berhenti': 'Higher = easier to stop',
  'Jalur penyimpanan': 'Save location', 'Folder tempat video disimpan': 'Folder where videos are saved',
  'Bawaan': 'Default', 'Pilih folder': 'Choose folder', 'Pilih folder ini': 'Use this folder',
  'Mulai rekam': 'Start recording', 'Merekam lagi': 'Record again', 'Berhenti sekarang': 'Stop now',
  'Atur dulu. Saat mulai, jendela ini ditutup otomatis lalu rekaman berjalan.':
    'Configure first. When you start, this window closes and recording begins.',
  'Berhenti lewat tombol REC di desktop, aksi di notifikasi, atau goyang HP (kalau dipilih).':
    'Stop from the REC pill on the desktop, the notification action, or by shaking the phone (if enabled).',
  'Atur mode lalu mulai': 'Configure the mode, then start', 'Tangkap sekarang': 'Capture now',
  'Belum ada tangkapan layar': 'No screenshots yet', 'Tidak ada pesan': 'No messages',
  'Percakapan': 'Conversations', 'Nomor tujuan': 'Destination number', 'Balas…': 'Reply…', 'Kirim': 'Send',
  'Bar lokasi': 'Location bar', 'Berkas teks baru': 'New text file', 'Berkas teks': 'Text file',
  'Catatan (Mousepad)': 'Note (Mousepad)', 'Jendela baru': 'New window', 'Tutup jendela': 'Close window',
  'Markah': 'Bookmarks', 'Bantuan': 'Help', 'Tandai lokasi ini': 'Bookmark this location',
  'Markah ditambahkan': 'Bookmark added', 'Hapus markah': 'Remove bookmark',
  'Tentang File Explorer': 'About File Explorer', 'Perbesar ikon': 'Zoom in', 'Perkecil ikon': 'Zoom out',
  'Ukuran normal': 'Normal size', 'Sisa {0}': '{0} free', 'Umum': 'General', 'Hak akses': 'Permissions',
  'Bisa dibaca': 'Readable', 'Bisa ditulis': 'Writable', 'Bisa dijalankan': 'Executable', 'Ya': 'Yes', 'Tidak': 'No',
  'Pemilik': 'Owner', 'Grup': 'Group', 'Lainnya': 'Others', 'Baca': 'Read', 'Tulis': 'Write', 'Jalan': 'Execute',
  'Ubah hak akses berkas di penyimpanan yang bisa ditulis launcher.': 'Change file permissions in storage the launcher can write to.',
  'Hak akses disimpan': 'Permissions saved', 'Nama berkas teks': 'Text file name',
  'Rekam mikrofon atau tanpa suara': 'Record the microphone or no sound', 'Tanpa suara': 'No sound',
  'Izinkan mikrofon, lalu tekan Mulai rekam lagi': 'Allow the microphone, then press Start recording again',
  'Berhenti lewat tombol REC di desktop, aksi di notifikasi, atau goyang HP (kalau dipilih). Suara: pilih Mikrofon untuk merekam suara kamu; suara aplikasi lain tidak bisa ditangkap MediaRecorder.':
    'Stop from the REC pill on the desktop, the notification action, or by shaking the phone (if enabled). Audio: choose Microphone to record your voice; other apps\' sound cannot be captured by MediaRecorder.',
  'Alat pengembang': 'Developer tools', 'Konsol': 'Console', 'Sumber': 'Source',
  'Belum ada permintaan jaringan': 'No network requests yet', 'Membaca penyimpanan…': 'Reading storage…',
  'Tekan "Muat sumber".': 'Press "Load source".', 'Muat sumber': 'Load source', 'Sumber disalin': 'Source copied',
  'Bersihkan cookie & cache': 'Clear cookies & cache', 'Cookie & cache dibersihkan': 'Cookies & cache cleared',
  'Pengaturan browser': 'Browser settings', 'Halaman awal': 'Home page', 'Mesin pencari': 'Search engine',
  'Mode desktop (user agent PC)': 'Desktop mode (PC user agent)', 'Muat gambar': 'Load images',
  'Pengaturan disimpan': 'Settings saved', 'Pengaturan dimuat': 'Settings loaded',
  'Tab baru': 'New tab', 'Salin alamat': 'Copy address', 'Alamat disalin': 'Address copied',
  'Buka di jendela lain': 'Open in another window', 'Tutup tab': 'Close tab', 'Muat ulang': 'Reload',
  'Tidak ada halaman sebelumnya': 'No previous page'
});
function applyFont() {            // font pilihan pengguna: disalin ke penyimpanan privat app, dipakai lewat @font-face
  const u = store.get('ufont', null); let st = document.getElementById('ufontcss');
  if (!u) { if (st) st.remove(); document.documentElement.style.removeProperty('--uf'); return; }
  if (!st) { st = document.createElement('style'); st.id = 'ufontcss'; document.head.append(st); }
  const src = u.asset ? 'https://desk.local/bfont?n=' + encodeURIComponent(u.asset) : 'https://' + 'desk.local/userfont?v=' + (u.v || 0);
  const css = '@font-face{font-family:UserFont;src:url(' + src + ')}';
  if (st.textContent !== css) st.textContent = css;
  document.documentElement.style.setProperty('--uf', 'UserFont,system-ui,Roboto,sans-serif');
}
// kunci: [variabel CSS, satuan, bawaan, min, maks, judul]
const BAR = {barH: ['--barh', 'px', 48, 40, 80, 'Tinggi taskbar'], barIcon: ['--ti', '%', 100, 80, 160, 'Ukuran ikon'], barGap: ['--tgap', 'px', 4, 0, 16, 'Jarak antar ikon']};
function barApply(k, v) { document.documentElement.style.setProperty(BAR[k][0], BAR[k][1] === '%' ? v / 100 : v + 'px'); }
function theme() {
  const mode = themeMode();
  document.body.classList.toggle('dark', mode === 'dark');
  document.body.classList.toggle('glass', mode === 'glass');
  const an = animScale();
  document.documentElement.style.setProperty('--anim', an);
  document.body.classList.toggle('nomotion', an === 0);
  const lay = store.get('uiLayout', 'win');
  for (const k of ['win', 'mac', 'ios', 'linux']) document.body.classList.toggle('lay-' + k, lay === k);
  applyFont();
  const w = WALLS[store.get('wall', 0)];
  document.body.style.background = w || '';
  document.body.classList.toggle('barleft', store.get('barleft', false));
  document.body.classList.toggle('compact', store.get('compact', false));
  for (const k in BAR) barApply(k, store.get(k, BAR[k][2]));
  wallpaper();
  document.documentElement.style.setProperty('--isz', store.get('isz', 100) / 100);
  document.documentElement.style.setProperty('--accent', ACCENTS[store.get('accent', 0)]);
}
// wallSeq HARUS terus naik selama Activity hidup: Android (MainActivity$3) mengabaikan nomor yang lebih kecil.
// Restart launcher memuat ulang halaman, jadi nomornya disimpan di sessionStorage (jangan mulai dari 0 lagi).
let wallSeq = +sessionStorage.getItem('wallSeq') || 0, nativeFail = false;   // nativeFail: pemutar asli gagal, pakai video WebView
function nativeWall(path) {
  document.documentElement.classList.toggle('nwall', !!path);
  sessionStorage.setItem('wallSeq', ++wallSeq);
  return native('wallVideo', {path, seq: wallSeq});
}
window.onWallFail = () => {
  const lock = window.lockShown && lockShown();
  if (!lock && reencodeWall(store.get('media', ''))) return;     // video tidak kuat diputar: encode ulang ringan dulu, baru menyerah ke cara lain
  nativeFail = true; if (lock) lockWallFail(); else wallpaper(true);
};
/* Video hasil salinan yang gagal diputar di HP ini: di-encode ulang (H.264, maks 1080p/30 fps) sekali saja. Nama berkas hasilnya memuat ".t.". */
function reencodeWall(path) {
  if (!path || !VID.includes(ext(path)) || wallFix === path || !path.includes('/files/wall/') || /\.t\./.test(path)) return false;
  wallFix = path;
  window.onWallProgress = (pct, msg) => toast(pct >= 0 ? t(msg) + ' ' + pct + '%' : msg);
  toast('Video terlalu berat, dioptimalkan otomatis');
  native('fixWall', {path, folder: 'wall', force: true}).then(p => {
    window.onWallProgress = null;
    if (store.get('media', '') !== path) return;
    if (p && p !== path) { store.set('media', p); nativeFail = false; } else nativeFail = true;
    wallpaper(true);
  }, () => { window.onWallProgress = null; if (store.get('media', '') === path) { nativeFail = true; wallpaper(true); } });
  return true;
}
function unload(m) {
  if (m.dataset.native) nativeWall('').catch(() => {});
  try { if (m.tagName === 'VIDEO') { m.pause(); m.removeAttribute('src'); m.load(); } } catch (e) {}   // lepaskan decoder video
  m.remove();
}
function killWall() { const w = $('#wall'); if (w) unload(w); }
/* Wallpaper apa pun ukurannya: file sudah dioptimalkan native saat disimpan. Kalau tetap gagal dimuat:
   coba lagi (3x, sabar menunggu file besar) -> optimalkan ulang salinan lama (fixWall) -> gambar diam sebagai cadangan terakhir. */
let wallFix = '';
const wallBad = {}, wallErr = {};
function wallpaper(force) {
  if (screenIsOff || window.lockShown && lockShown()) return;     // layar mati / terkunci: wallpaper (foto maupun video) tidak boleh dihidupkan lagi
  const path = store.get('media', ''), old = $('#wall');
  if (old && old.dataset.path === path && !force) {
    // Video yang terhenti (mis. setelah app di background) dijalankan lagi.
    if (old.tagName === 'VIDEO' && old.paused && !document.hidden && !wallIdle) old.play().catch(() => {});
    return;
  }
  if (old) unload(old);
  if (!path) return;
  if (wallBad[path]) return stillWall(path);
  loadWall(path, 0);
}
function hematWall(path) {                          // Mode hemat: video diganti satu gambar diam (tanpa mengubah status wallBad)
  killWall();
  const m = el('img'); m.id = 'wall'; m.dataset.path = path;
  m.onerror = () => unload(m);
  m.src = url('still', {path, w: Math.min(2560, Math.max(innerWidth, innerHeight))});
  document.body.prepend(m);
}
function loadWall(path, n) {
  if (screenIsOff) return;
  const vid = VID.includes(ext(path));
  if (vid && isHemat()) return hematWall(path);
  if (vid && window.Native && !nativeFail) {       // video diputar native di belakang halaman; elemen ini cuma penanda
    const d = el('div'); d.id = 'wall'; d.dataset.path = path; d.dataset.native = 1;
    document.body.prepend(d);
    const bad = () => { if ($('#wall') === d) window.onWallFail(); };
    nativeWall(path).then(r => { if (r !== 'ok') bad(); }, bad);
    return;
  }
  const m = media(path, n);
  m.id = 'wall'; m.dataset.path = path;
  let ok = false, dead = false, last = Date.now(), dog = 0;
  const born = last, tick = () => { last = Date.now(); };
  const stop = () => { dead = true; clearInterval(dog); };
  const fail = () => {
    if (dead) return;
    stop(); unload(m);
    if (screenIsOff || store.get('media', '') !== path) return;
    if (n < 2) setTimeout(() => { if (store.get('media', '') === path && !$('#wall') && !screenIsOff) loadWall(path, n + 1); }, 700 * (n + 1));
    else heal(path);
  };
  // Bukan batas 8 detik tetap lagi: file besar boleh lambat selama masih ada kemajuan (progress), mati kalau macet 20 detik.
  dog = setInterval(() => {
    if (ok || dead) return clearInterval(dog);
    if (Date.now() - last > 20000 || Date.now() - born > (vid ? 90000 : 45000)) fail();
  }, 2000);
  const loaded = () => {
    ok = true; stop();
    m.onerror = () => {                       // galat di tengah pemutaran (decoder mati, dsb.): muat ulang, lalu menyerah ke gambar diam
      if (!m.isConnected) return;
      if ((wallErr[path] = (wallErr[path] || 0) + 1) <= 3) { killWall(); setTimeout(() => wallpaper(true), 1500); }
      else { killWall(); heal(path); }
    };
  };
  m.onerror = fail;
  if (vid) {
    for (const ev of ['loadstart', 'progress', 'loadedmetadata', 'durationchange', 'timeupdate']) m.addEventListener(ev, tick);
    m.onloadeddata = () => { loaded(); if (screenIsOff) killWall(); else m.play().catch(() => {}); };
  } else m.onload = loaded;
  document.body.prepend(m);
}
async function heal(path) {
  if (store.get('media', '') !== path) return;
  if (reencodeWall(path)) return;
  if (wallFix !== path && path.includes('/files/wall/') && !path.includes('.o.')) {
    wallFix = path;
    toast('Mengoptimalkan wallpaper…');
    try {
      const p = await native('fixWall', {path, folder: 'wall'});
      if (store.get('media', '') !== path) return;
      if (p && p !== path) { store.set('media', p); return wallpaper(true); }
    } catch (e) {}
  }
  if (store.get('media', '') === path) stillWall(path);
}
function stillWall(path) {
  if (screenIsOff) return;
  killWall();
  const m = el('img'); m.id = 'wall'; m.dataset.path = path;
  m.onerror = () => { unload(m); toast('Wallpaper tidak bisa dimuat'); };
  m.src = url('still', {path, w: Math.min(2560, Math.max(innerWidth, innerHeight))});
  document.body.prepend(m);
  if (!wallBad[path]) toast(VID.includes(ext(path)) ? 'Video tidak bisa diputar di perangkat ini, dipakai gambar diam' : 'Wallpaper dimuat versi ringan');
  wallBad[path] = true;
}
Object.assign(TR.en, {'Menyimpan wallpaper…': 'Saving wallpaper…', 'Mengoptimalkan wallpaper…': 'Optimizing wallpaper…', 'Mengoptimalkan video': 'Optimizing video',
  'Mengecilkan gambar': 'Shrinking image', 'Menyalin wallpaper': 'Copying wallpaper', 'Wallpaper tidak bisa dimuat': 'Wallpaper could not be loaded',
  'Video tidak bisa diputar di perangkat ini, dipakai gambar diam': 'This device cannot play the video, using a still image instead',
  'Wallpaper dimuat versi ringan': 'Wallpaper loaded in light version', 'Optimalkan wallpaper': 'Optimize wallpaper',
  'Perkecil agar ringan dan lancar': 'Shrink it so it runs light and smooth', 'Wallpaper sudah dioptimalkan': 'Wallpaper optimized',
  'File besar akan dioptimalkan otomatis supaya lancar.': 'Large files are optimized automatically so they run smoothly.'});
Object.assign(TR.en, {"Video terlalu berat, dioptimalkan otomatis": "The video is too heavy, optimizing it automatically", "Video tidak bisa diputar di pratinjau": "The video cannot be played in the preview", "Video ini berat untuk HP ini. Saat dipakai akan dioptimalkan otomatis (butuh beberapa saat).": "This video is heavy for this phone. It will be optimized automatically when used (takes a moment).", "Ketuk video untuk jeda atau putar.": "Tap the video to pause or play."});
Object.assign(TR.en, {"Cadangan & restore": "Backup & restore", "Buat cadangan": "Create backup", "Simpan tampilan & setelan jadi satu berkas ZIP": "Save your look and settings as one ZIP file", "Sertakan nama & foto profil": "Include profile name & photo", "Matikan kalau cadangan mau dibagikan ke orang lain": "Turn off if you plan to share the backup with others", "Pulihkan dari berkas ZIP": "Restore from a ZIP file", "Pilih berkas cadangan dari penyimpanan": "Pick a backup file from storage", "Isi cadangan: wallpaper, wallpaper kunci layar, warna & tema, font, ikon & posisinya di desktop, widget, karakter, taskbar, terminal, bahasa & format waktu, rotasi, kecerahan, pemutar media, File Explorer, notifikasi senyap, pengaman charger. Tidak ikut: kata sandi kunci layar, riwayat notifikasi, aplikasi Android itu sendiri.": "Backup contains: wallpaper, lock screen wallpaper, colors & theme, font, desktop icons & positions, widgets, characters, taskbar, terminal, language & time format, rotation, brightness, media player, File Explorer, silent notifications, charger guard. Not included: lock screen password, notification history, the Android apps themselves.", "Disimpan di {0}. Aman walau data atau APK dihapus.": "Saved in {0}. Safe even if the app data or the APK is deleted.", "Pulihkan hanya cadangan dari sumber yang kamu percaya.": "Only restore backups from sources you trust.", "Cadangan tersimpan": "Saved backups", "Ketuk cadangan untuk Pulihkan, Bagikan, atau Hapus.": "Tap a backup to Restore, Share, or Delete it.", "Belum ada cadangan di folder ini": "No backups in this folder yet", "Nama cadangan": "Backup name", "Membuat cadangan…": "Creating backup…", "Cadangan tersimpan: {0}": "Backup saved: {0}", "Memulihkan…": "Restoring…", "Tampilan dipulihkan. Memuat ulang…": "Look restored. Reloading…", "Pulihkan “{0}” ({1})? Setelan dan tampilan sekarang akan diganti. Kondisi sekarang dicadangkan otomatis dulu.": "Restore “{0}” ({1})? Your current settings and look will be replaced. The current state is backed up automatically first.", "Hapus cadangan “{0}”?": "Delete backup “{0}”?", "Pilih berkas cadangan": "Choose backup file", "Tidak ada berkas ZIP di folder ini": "No ZIP files in this folder", "Bagikan": "Share", "Pulihkan": "Restore", "Izinkan akses semua file dulu, lalu coba lagi": "Allow access to all files first, then try again", "Simpan atau pulihkan tampilan": "Save or restore your look"});
// File asli diputar langsung (tanpa dikompres); CSS object-fit yang menyesuaikan ke layar.
const POSTER = 'data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7';  // poster transparan: hilangkan ikon play bawaan WebView
function media(path, n) {
  const video = VID.includes(ext(path)), m = el(video ? 'video' : 'img');
  if (video) { m.muted = m.loop = m.autoplay = m.playsInline = true; m.preload = 'auto'; m.poster = POSTER; }
  m.src = 'https://desk.local/raw?path=' + encodeURIComponent(path) + (n ? '&r=' + n : '');
  return m;
}
document.addEventListener('visibilitychange', () => { const v = $('video#wall, #lock video'); if (v) document.hidden || screenIsOff ? v.pause() : v.play().catch(() => {}); });

/* Penjaga wallpaper: video yang dijeda / macet (decoder direbut aplikasi lain, memori sempit) langsung dijalankan lagi. */
let wallT = -1, wallStuck = 0, wallOk = 0, mediaOn = null;
function keepWall() {
  const fgMedia = mediaPlaying();
  if (fgMedia !== mediaOn) { mediaOn = fgMedia; native('mediaOn', {on: fgMedia}).catch(() => {}); }   // video biasa tetap menahan layar menyala
  if (document.hidden || screenIsOff) return;
  const v = $('#lock video') || $('video#wall');
  if (!v) return;
  if (v.paused || v.ended) v.play().catch(() => {});
  if (v.id !== 'wall' || v.readyState < 1) { wallStuck = 0; return; }     // yang masih memuat diurus loadWall
  if (v.currentTime !== wallT) {
    wallT = v.currentTime; wallStuck = 0;
    if (++wallOk >= 30) { wallOk = 0; delete wallErr[v.dataset.path]; }    // sudah lancar 1 menit: hitungan galat diulang dari nol
    return;
  }
  wallOk = 0;
  if (++wallStuck === 2) { try { v.currentTime = (v.currentTime + 0.1) % (v.duration || 1e9); } catch (e) {} v.play().catch(() => {}); }
  else if (wallStuck >= 6) { wallStuck = 0; wallpaper(true); }              // jalan terakhir: decoder benar-benar mati
}
setInterval(keepWall, 2000);
for (const ev of ['play', 'pause', 'ended']) document.addEventListener(ev, e => {
  const v = e.target;
  if (ev !== 'play' && (v.id === 'wall' || v.className === 'lbg')) setTimeout(() => { if (v.isConnected && !document.hidden && !screenIsOff) v.play().catch(() => {}); }, 150);
  setTimeout(keepWall, 200);
}, true);


/* ---------- akun, aplikasi web, bahasa ---------- */
const userName = () => store.get('uname', '') || t('Pengguna');
function avatar(cls = '') {
  const v = store.get('avatar', 0), fallback = () => el('div', 'avatar ' + cls, svg('user'));
  if (!v || !window.Native) return fallback();
  const i = el('img', 'avatar ' + cls); i.src = url('avatar', {v}); i.onerror = () => i.replaceWith(fallback()); return i;
}
function closeWin(win) { win.onClose && win.onClose(); const i = wins.indexOf(win); if (i >= 0) wins.splice(i, 1); removeAnim(win.node); layout(); }
function setLang(code) {
  LANG = LANGS[code] ? code : 'id'; store.set('lang', LANG); document.documentElement.lang = LANG;
  applyStatic(); tick(); drawDesk(); drawBar(); if ($('#start').classList.contains('show')) drawStart();
}
function applyStatic() { $('#bWidgets').title = t('Widget'); $('#bShow').title = t('Tampilkan desktop'); }
function normUrl(s) {
  s = s.trim(); if (!s) return null;
  if (!/^[a-z][a-z0-9+.-]*:\/\//i.test(s)) s = (/^(localhost|\d{1,3}(\.\d{1,3}){3})(:|\/|$)/i.test(s) ? 'http://' : 'https://') + s;
  try { const u = new URL(s); return /^https?:$/.test(u.protocol) && u.hostname ? u : null; } catch (e) { return null; }
}
function removeWeb(id) {
  const w = webapps.find(x => x.id === id); if (!w) return;
  ask(tf('Copot {0}?', w.name), null, () => {
    const pkg = 'web:' + id;
    webapps = webapps.filter(x => x.id !== id); store.set('webapps', webapps);
    pins = (pins || []).filter(p => p !== pkg); shortcuts = shortcuts.filter(p => p !== pkg);
    store.set('pins', pins); store.set('shortcuts', shortcuts); refreshAll();
  });
}

/* ---------- jendela web mengambang (shortcut URL) ----------
   Jendela HTML biasa (- [] x, taskbar, workspace) dengan isi situs dari WebView native
   terpisah di atasnya. Tanpa jembatan Native: situs tidak bisa menyentuh data launcher. */
function syncWebWins() {
  if (!webWins.length || !window.Native) return;
  const over = !!document.querySelector('.panel.show') || !!document.getElementById('lock')
    || $('#menu').style.display === 'block' || $('#modal').style.display === 'flex'
    || $('#off').style.display === 'block' || $('#upd-block').classList.contains('show') || !!document.getElementById('dpiAsk');
  const D = $('#desk').getBoundingClientRect(), W = D.right, H = D.bottom;   // area desktop, tanpa taskbar
  for (const ww of webWins) {
    const n = ww.win.node, rr = (ww.area || ww.body).getBoundingClientRect();
    const overlay = ww.browser ? ww.browser.overlay : ww.overlay;
    const r = overlay
      ? {left: rr.left, top: rr.top + 22, width: rr.width, height: Math.max(0, rr.height - 22), right: rr.right, bottom: rr.bottom}
      : rr;
    let on = !over && visible(ww.win) && r.width > 4 && r.height > 4;
    if (ww.active === false || (ww.browser && ww.browser.mode !== 'web')) on = false;
    if (on) for (const o of wins) {                                  // jendela lain yang menutupinya di atas
      if (o === ww.win || !visible(o) || (+o.node.style.zIndex || 0) <= (+n.style.zIndex || 0)) continue;
      const q = o.node.getBoundingClientRect();
      if (q.left < r.right && q.right > r.left && q.top < r.bottom && q.bottom > r.top) { on = false; break; }
    }
    if (ww.warm) {     // memuat di luar layar dengan ukuran asli: WebView baru berukuran 1x1, halamannya jadi membesar kalau dimuat begitu
      Native.webRect && Native.webRect(ww.id, true, ...[r.left + 20000, r.top, r.width, r.height, 0, 0, r.width, r.height].map(v => v * dpiZoom));
      continue;
    }
    const cx = Math.max(0, -r.left), cy = Math.max(0, -r.top);
    const cw = Math.max(0, Math.min(r.width, W - r.left) - cx), ch = Math.max(0, Math.min(r.height, H - r.top) - cy);
    if (!cw || !ch) on = false;
    if (ww.ph && ww.active !== false) ww.ph.style.visibility = on ? 'hidden' : 'visible';
    Native.webRect && Native.webRect(ww.id, on, ...[r.left, r.top, r.width, r.height, cx, cy, cw, ch].map(v => v * dpiZoom));
  }
}
function openWebApp(a) {
  if (!window.Native) return run('openWeb', {url: a.url, name: a.name, host: a.host});   // pratinjau di browser
  if (a.host && a.host.includes('live2d-studio')) native('askCam').catch(() => {});   // izin kamera sebelum situs memintanya
  const win = openWin(a.name || 'Browser', 'globe', 780, 470);
  win.node.classList.remove('appear');        // isi web digambar native di atas bingkai: jangan beranimasi posisi
  const b = {
    win, body: win.body, tabs: [], active: -1, mode: 'web', set: bwSet(), logs: {}, net: {}, sto: {}, src: {}, perf: {}, dom: {}, sel: {}, netHdr: {}, netSel: {}, domSel: '', domAll: false,
    screen: el('div', 'bscreen'), strip: el('div', 'bstrip'), addr: el('input', 'baddr')
  };
  const clr = btn('bclr', () => { b.addr.value = ''; clr.style.display = 'none'; b.addr.focus(); }, '✕');
  clr.title = 'Kosongkan';
  b.clr = () => { clr.style.display = b.addr.value ? '' : 'none'; };
  b.addr.oninput = b.clr; b.clr();
  const nav = el('div', 'btools',
    btn('', () => bwNav(b, 'back'), '‹'), btn('', () => bwNav(b, 'forward'), '›'),
    btn('', () => bwNav(b, 'reload'), '⟳'), btn('', () => bwGo(b, b.set.home), '⌂'),
    el('span', 'baddrbox', b.addr, clr),
    btn('', e => {
      const r = e.currentTarget.getBoundingClientRect(), t0 = bwActive(b);
      menu(r.left, r.bottom, [
        ['Tab baru', () => bwTab(b, b.set.home)],
        ['Muat ulang', () => bwNav(b, 'reload')],
        ['Pengaturan browser', () => { b.mode = 'set'; bwMode(b); }],
        ['Alat pengembang', () => { b.mode = 'dev'; bwMode(b); }],
        t0 && ['Salin alamat', () => native('clipSet', {s: t0.url}).then(() => toast('Alamat disalin'), () => {})],
        t0 && ['Buka di jendela lain', () => run('openWeb', {url: t0.url, name: t0.title, host: ''}).catch(() => {})],
        t0 && ['Tutup tab', () => bwCloseTab(b, t0)]
      ]);
    }, '⋮'));
  b.addr.onkeydown = e => { if (e.key === 'Enter') bwGo(b, normUrl(b.addr.value, b.set)); };
  const bare = el('div', 'barebar', el('span', 'baregrip', '⠿'), btn('', () => toggleOverlay(), '✕'));
  bare.style.display = 'none';
  win.node.append(bare);
  const toggleOverlay = () => {
    b.overlay = !b.overlay;
    win.node.classList.toggle('bare', b.overlay);
    bare.style.display = b.overlay ? 'flex' : 'none';
    if (b.overlay) { b.zsave = win.node.style.zIndex; focus(win); win.node.style.zIndex = 5000; }
    else if (b.zsave) win.node.style.zIndex = b.zsave;
    syncSoon();
  };
  drag(bare, (dx, dy, s) => {
    win.node.style.left = Math.max(60 - s.w, Math.min(innerWidth - 60, s.x + dx)) + 'px';
    win.node.style.top = Math.max(0, s.y + dy) + 'px';
    syncSoon();
  });
  {
    const bar = win.node.querySelector('.title'), ob = btn('', () => toggleOverlay(), svg('all'));
    ob.title = 'Mode overlay'; ob.setAttribute('aria-label', 'Mode overlay');
    bar.insertBefore(ob, bar.children[2] || null);
  }
  win.body.append(el('div', 'browser', b.strip, nav, b.screen));
  win.onClose = () => {
    for (const t of [...b.tabs]) {
      const i = webWins.indexOf(t); if (i >= 0) webWins.splice(i, 1);
      native('webWinClose', {id: t.id}).catch(() => {});
    }
    b.tabs = [];
    syncSoon();
  };
  if (window.ResizeObserver) { b.ro = new ResizeObserver(syncSoon); b.ro.observe(b.screen); }
  bwTab(b, a.url);
  syncSoon();
  return win;
}

/* ---------- browser web mengambang: tab, address bar, pengaturan, alat pengembang ----------
   Tiap tab = satu WebView native (id sendiri) di atas area isi yang sama.
   Hanya tab aktif yang ditampilkan; tab lain disembunyikan lewat webRect(on=false). */
const ENGINES = {google: 'https://www.google.com/search?q=', ddg: 'https://duckduckgo.com/?q=', bing: 'https://www.bing.com/search?q='};
const bwSet = () => Object.assign({home: 'https://www.google.com', search: 'google', desktop: false, images: true, js: true, newtab: true}, store.get('bwSet', {}));
const saveBwSet = s => store.set('bwSet', s);
function normUrl(s, set) {
  s = String(s || '').trim();
  if (!s) return set.home;
  if (/^[a-z][a-z0-9+.-]*:\/\//i.test(s)) return s;
  if (/^[\w-]+(\.[\w-]+)+([\/?#].*)?$/.test(s)) return 'https://' + s;
  return (ENGINES[set.search] || ENGINES.google) + encodeURIComponent(s);
}
function bwActive(b) { return b.tabs[b.active]; }
function bwApply(b) {
  for (const t of b.tabs) native('webWinConf', {id: t.id, desktop: b.set.desktop, images: b.set.images, js: b.set.js}).catch(() => {});
}
function bwPaint(b) {
  b.strip.replaceChildren(...b.tabs.map((t, i) => {
    const tab = el('div', 'btab' + (i === b.active ? ' on' : ''), el('span', '', raw(t.title || 'Tab')));
    tab.onclick = () => bwActivate(b, i);
    tab.append(btn('bclose', ev => { ev.stopPropagation(); bwCloseTab(b, t); }, '×'));
    return tab;
  }), btn('bnew', () => bwTab(b, b.set.home), '+'));
}
function bwActivate(b, i) {
  if (!b.tabs.length) return;
  b.active = Math.max(0, Math.min(i, b.tabs.length - 1));
  b.tabs.forEach((t, j) => { t.active = j === b.active; if (t.ph) t.ph.style.display = t.active ? '' : 'none'; });
  b.mode = 'web';
  bwMode(b);
  const t = bwActive(b);
  b.addr.value = t.url || ''; b.clr();
  b.win.setTitle(t.title || 'Browser');
  bwPaint(b);
  syncSoon();
}
function bwTab(b, url) {
  const id = 'ww' + (++webWinSeq);
  const ph = el('div', 'webph', svg('globe'), el('b', '', 'Memuat…'), el('span', '', raw(url)));
  ph.onclick = () => focus(b.win);
  b.screen.append(ph);
  const t = {id, win: b.win, body: b.body, area: b.screen, ph, active: false, browser: b, url, title: 'Tab baru'};
  webWins.push(t);
  b.tabs.push(t);
  native('webWinOpen', {id, url, desktop: b.set.desktop, images: b.set.images, js: b.set.js}).catch(e => toast(e.message));
  bwActivate(b, b.tabs.length - 1);
  return t;
}
function bwCloseTab(b, t) {
  native('webWinClose', {id: t.id}).catch(() => {});
  const i = webWins.indexOf(t); if (i >= 0) webWins.splice(i, 1);
  const j = b.tabs.indexOf(t); if (j >= 0) b.tabs.splice(j, 1);
  if (t.ph) t.ph.remove();
  if (!b.tabs.length) { closeWin(b.win); return; }
  bwActivate(b, Math.min(b.active, b.tabs.length - 1));
}
function bwGo(b, url) {
  const t = bwActive(b); if (!t) return;
  t.url = url; b.addr.value = url; b.clr(); b.addr.blur();
  native('webWinLoad', {id: t.id, url}).catch(() => {});
  if (b.mode !== 'web') { b.mode = 'web'; bwMode(b); }
  syncSoon();
}
function bwNav(b, what) { const t = bwActive(b); if (t) native('webWinNav', {id: t.id, what}).catch(() => {}); }
function bwMode(b) {
  const old = b.screen.querySelector('.bpage'); if (old) old.remove();
  if (b.mode === 'web') {
    b.tabs.forEach(t => { if (t.ph) t.ph.style.display = t.active ? '' : 'none'; });
    syncSoon();
    return;
  }
  b.tabs.forEach(t => { if (t.ph) t.ph.style.display = 'none'; });
  b.screen.append(b.mode === 'set' ? bwSetPage(b) : bwDevPage(b));
  syncSoon();
}
function bwSetPage(b) {
  const home = el('input'); home.value = b.set.home; home.placeholder = 'https://…';
  const search = el('select');
  for (const [k, n] of [['google', 'Google'], ['ddg', 'DuckDuckGo'], ['bing', 'Bing']]) { const o = el('option', '', n); o.value = k; search.append(o); }
  search.value = b.set.search;
  const chk = (label, key) => {
    const c = el('input'); c.type = 'checkbox'; c.checked = !!b.set[key];
    c.onchange = () => { b.set[key] = c.checked; saveBwSet(b.set); bwApply(b); };
    return el('label', 'chk', c, label);
  };
  return el('div', 'bpage bset', el('h3', '', 'Pengaturan browser'),
    el('div', 'brow', el('b', '', 'Halaman awal'), home),
    el('div', 'brow', el('b', '', 'Mesin pencari'), search),
    chk('Mode desktop (user agent PC)', 'desktop'),
    chk('Muat gambar', 'images'),
    chk('JavaScript', 'js'),
    chk('Buka tab baru saat pindah situs', 'newtab'),
    el('div', 'acts',
      btn('primary', () => { b.set.home = normUrl(home.value, b.set); b.set.search = search.value; saveBwSet(b.set); toast('Pengaturan disimpan'); b.mode = 'web'; bwMode(b); }, 'Simpan'),
      btn('', () => { b.set = bwSet(); saveBwSet(b.set); bwApply(b); toast('Pengaturan dimuat'); }, 'Muat ulang setelan'),
      btn('', () => native('webWinClear').then(() => toast('Cookie & cache dibersihkan'), () => {}), 'Bersihkan cookie & cache'),
      btn('', () => { b.mode = 'web'; bwMode(b); }, 'Tutup')));
}
function bwDevPage(b) {
  const t = bwActive(b), id = t ? t.id : '';
  let tab = 'log';
  const tabs = el('div', 'bdevtabs'), body = el('div', 'bdevbody'), foot = el('div', 'bdevfoot');
  const hostOf = u => { try { return new URL(u).host; } catch (e) { return u; } };
  const fileOf = u => { try { const x = new URL(u); return (x.pathname.split('/').pop() || '/') + (x.search ? '?…' : ''); } catch (e) { return ''; } };
  const kv = (k, v) => el('div', 'bstorow', el('span', '', k), el('em', '', raw(String(v ?? ''))));
  const paint = () => {
    tabs.replaceChildren(...[['log', 'Konsol'], ['ins', 'Inspektur'], ['net', 'Jaringan'], ['sto', 'Penyimpanan'], ['src', 'Sumber']]
      .map(([k, n]) => btn(tab === k ? 'on' : '', () => { tab = k; paint(); }, n)));
    foot.replaceChildren();
    if (tab === 'log') {
      const logs = b.logs[id] || [];
      const logBox = el('div', 'blog', ...(logs.length ? logs.map(l => el('div', 'bline ' + String(l.level).toLowerCase(), el('span', '', raw(l.msg))))
        : [el('div', 'empty', 'Belum ada log konsol')]));
      logBox.scrollTop = logBox.scrollHeight;
      const inp = el('input'); inp.placeholder = 'Jalankan JavaScript di halaman…';
      const runJs = code => {
        if (!id || !String(code).trim()) return;
        (b.logs[id] = b.logs[id] || []).push({level: 'INPUT', msg: '> ' + code});
        native('webWinEval', {id, code}).catch(() => {});
        inp.value = ''; paint();
      };
      inp.onkeydown = e => { if (e.key === 'Enter') runJs(inp.value); };
      body.replaceChildren(logBox);
      foot.append(el('div', 'airow', inp, btn('primary', () => runJs(inp.value), 'Jalankan')));
    } else if (tab === 'ins') {
      if (!(id in b.dom)) { b.dom[id] = null; native('webWinDom', {id}).catch(() => {}); }
      const dom = b.dom[id], sel = b.sel[id];
      const tree = el('div', 'bdom');
      if (dom == null) tree.append(el('div', 'empty', 'Membaca DOM…'));
      else if (!dom.length) tree.append(el('div', 'empty', 'DOM kosong'));
      else tree.replaceChildren(...dom.filter(n => b.domAll || n.d <= 4).map(n => btn('bdomrow' + (n.p === b.domSel ? ' on' : ''), () => {
        b.domSel = n.p; native('webWinSel', {id, path: n.p}).catch(() => {}); paint();
      }, el('span', '', raw('\u00a0'.repeat(n.d * 2) + '<' + n.t + (n.id ? '#' + n.id : '') + (n.c ? '.' + String(n.c).split(/\s+/).filter(Boolean).join('.') : '') + '>')),
        n.v ? el('em', '', raw(n.v)) : null)));
      body.replaceChildren(
        el('div', 'bdevsplit', tree, el('div', 'bsel',
          ...(sel ? [el('b', '', raw('<' + sel.tag + '>')), ...Object.entries(sel.attrs || {}).map(([k, v]) => kv(k, v)),
            el('b', '', 'Gaya terhitung'), ...Object.entries(sel.styles || {}).filter(([, v]) => v).map(([k, v]) => kv(k, v)),
            sel.text ? kv('Teks', sel.text) : null].filter(Boolean) : [el('div', 'note', 'Ketuk simpul untuk melihat atribut & gayanya.')]))));
      foot.append(btn('', () => { b.domAll = !b.domAll; paint(); }, b.domAll ? 'Ringkas pohon' : 'Semua simpul'),
        btn('', () => { b.dom[id] = null; paint(); }, 'Muat ulang'));
    } else if (tab === 'net') {
      if (!(id in b.perf)) { b.perf[id] = null; native('webWinPerf', {id}).catch(() => {}); }
      const perf = b.perf[id] || {res: []}, by = {};
      for (const r of perf.res || []) by[r.n] = r;
      const list = b.net[id] || [], selUrl = b.netSel[id], hdrs = (b.netHdr[id] || {})[selUrl], r0 = by[selUrl] || {};
      body.replaceChildren(
        el('div', 'bnetlist', ...(list.length ? list.map(x => {
          const r = by[x.u] || {}, stt = r.s || 0;
          return btn('bnetrow', () => { b.netSel[id] = x.u; native('webWinNetHeaders', {id, url: x.u}).catch(() => {}); paint(); },
            el('span', 'bstat' + (stt >= 400 ? ' bad' : stt >= 200 ? ' ok' : ''), stt ? String(stt) : '-'),
            el('b', '', x.m), el('span', 'bdom', raw(hostOf(x.u))), el('span', 'bfile', raw(fileOf(x.u))),
            el('span', 'btype', raw(r.t || '')), el('span', 'bsz', raw(r.sz ? size(r.sz) : '')), el('span', 'bdur', raw(r.d ? Math.round(r.d) + ' ms' : '')));
        }) : [el('div', 'empty', 'Belum ada permintaan jaringan')])),
        ...(selUrl ? [el('div', 'bnetdetail', el('b', '', raw(selUrl)),
          kv('Status', r0.s || '-'), kv('Ukuran', r0.sz ? size(r0.sz) : '-'), kv('Tipe', r0.t || '-'),
          kv('Durasi', r0.d ? Math.round(r0.d) + ' ms' : '-'),
          kv('DNS / Sambung / TTFB', [r0.dns, r0.conn, r0.ttfb].map(x => x ? Math.round(x) + ' ms' : '-').join(' / ')),
          el('b', '', 'Header permintaan'),
          ...(hdrs ? Object.entries(hdrs).map(([k, v]) => kv(k, v)) : [el('div', 'note', 'Memuat header…')]))] : []));
      foot.append(btn('', () => { b.net[id] = []; b.perf[id] = null; b.netSel[id] = null; paint(); }, 'Bersihkan'),
        btn('', () => { b.perf[id] = null; paint(); }, 'Segarkan data'));
    } else if (tab === 'sto') {
      if (!(id in b.sto)) { b.sto[id] = null; native('webWinStorage', {id}).catch(() => {}); }
      const s = b.sto[id];
      if (!s) body.replaceChildren(el('div', 'empty', 'Membaca penyimpanan…'));
      else {
        const sect = (name, obj, del) => el('div', 'bsto', el('b', '', name + ' (' + Object.keys(obj).length + ')'),
          ...(Object.keys(obj).length ? Object.entries(obj).map(([k, v]) => el('div', 'bstorow', el('span', '', raw(k)), el('em', '', raw(String(v))),
            del ? btn('', () => { native('webWinEval', {id, code: del + '(' + JSON.stringify(k) + ')'}).catch(() => {}); b.sto[id] = null; setTimeout(() => { if (b.devPaint) b.devPaint(); }, 250); }, '×') : null))
            : [el('div', 'note', 'kosong')]));
        body.replaceChildren(
          sect('localStorage', s.local || {}, 'localStorage.removeItem'),
          sect('sessionStorage', s.session || {}, 'sessionStorage.removeItem'),
          el('div', 'bsto', el('b', '', 'Cookie'), el('div', 'note', raw(s.cookie || 'kosong'))));
      }
      foot.append(btn('', () => { b.sto[id] = null; paint(); }, 'Segarkan'));
    } else {
      if (!(id in b.src)) b.src[id] = null;
      const src = b.src[id];
      body.replaceChildren(src == null ? el('div', 'empty', 'Tekan "Muat sumber".') : el('pre', 'bsrc', raw(src)));
      foot.append(btn('', () => { b.src[id] = null; native('webWinSource', {id}).catch(() => {}); }, 'Muat sumber'));
      if (src) foot.append(btn('', () => native('clipSet', {s: src}).then(() => toast('Sumber disalin'), () => {}), 'Salin'));
    }
  };
  b.devPaint = () => { if (b.mode === 'dev' && bwActive(b) === t) paint(); };
  paint();
  return el('div', 'bpage bdev',
    el('h3', '', 'Alat pengembang · ' + (t ? (t.title || t.url) : '-')),
    el('div', 'bdevhead', tabs, btn('', () => { b.mode = 'web'; bwMode(b); }, 'Tutup')),
    body, foot);
}
window.onWebWinTitle = (id, title) => {
  const ww = webWins.find(w => w.id === id); if (!ww) return;
  ww.title = title;
  if (ww.ph) { const b = ww.ph.querySelector('b'); if (b) b.textContent = title; }
  if (ww.browser) { if (bwActive(ww.browser) === ww) ww.browser.win.setTitle(title || 'Browser'); bwPaint(ww.browser); }
  else ww.win.setTitle(title);
  drawBar();
};
window.onWebWinUrl = (id, url) => {
  const ww = webWins.find(w => w.id === id); if (!ww) return;
  ww.url = url;
  const b = ww.browser;
  if (b && bwActive(b) === ww) {
    if (document.activeElement !== b.addr) { b.addr.value = url; b.clr(); }
    if (ww.ph) { const s = ww.ph.querySelector('span'); if (s) s.textContent = url; }
  }
};
window.onWebWinNewTab = (id, url) => {
  const ww = webWins.find(w => w.id === id); if (!ww) return;
  const b = ww.browser;
  if (b && b.set.newtab && b.tabs.length < 12) bwTab(b, url);
  else native('webWinLoad', {id, url}).catch(() => {});
};
window.onWebError = (id, msg) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  const b = ww.browser;
  (b.logs[id] = b.logs[id] || []).push({level: 'ERROR', msg: 'Gagal memuat: ' + msg});
  if (b.devPaint) b.devPaint();
};
window.onWebConsole = (id, level, msg) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  const b = ww.browser;
  (b.logs[id] = b.logs[id] || []).push({level, msg});
  if (b.logs[id].length > 300) b.logs[id].shift();
  if (b.devPaint) b.devPaint();
};
window.onWebEval = (id, val) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  const b = ww.browser;
  (b.logs[id] = b.logs[id] || []).push({level: 'OUT', msg: '< ' + val});
  if (b.devPaint) b.devPaint();
};
window.onWebNet = (id, method, url) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  const b = ww.browser;
  (b.net[id] = b.net[id] || []).push({m: method, u: url});
  if (b.net[id].length > 300) b.net[id].shift();
  if (b.devPaint) b.devPaint();
};
window.onWebSource = (id, html) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  ww.browser.src[id] = html;
  if (ww.browser.devPaint) ww.browser.devPaint();
};
window.onWebStorage = (id, json) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  let o = {};
  try { o = JSON.parse(json); } catch (e) { o = {}; }
  ww.browser.sto[id] = o;
  if (ww.browser.devPaint) ww.browser.devPaint();
};
window.onWebNetHeaders = (id, url, json) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  const b = ww.browser;
  let o = {}; try { o = JSON.parse(json); } catch (e) { o = {}; }
  (b.netHdr[id] = b.netHdr[id] || {})[url] = o;
  if (b.devPaint) b.devPaint();
};
window.onWebPerf = (id, json) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  let o = {res: []}; try { o = JSON.parse(json); } catch (e) { o = {res: []}; }
  ww.browser.perf[id] = o;
  if (ww.browser.devPaint) ww.browser.devPaint();
};
window.onWebDom = (id, json) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  let o = []; try { o = JSON.parse(json); } catch (e) { o = []; }
  ww.browser.dom[id] = o;
  if (ww.browser.devPaint) ww.browser.devPaint();
};
window.onWebSel = (id, json) => {
  const ww = webWins.find(w => w.id === id); if (!ww || !ww.browser) return;
  let o = null; try { o = JSON.parse(json); } catch (e) { o = null; }
  ww.browser.sel[id] = o && o.tag ? o : null;
  if (ww.browser.devPaint) ww.browser.devPaint();
};
window.onWebWinTouch = id => { const ww = webWins.find(w => w.id === id); if (ww && topWin() !== ww.win) focus(ww.win); };
window.onWebWinGone = id => {
  const ww = webWins.find(w => w.id === id); if (!ww) return;
  toast('Konten web berhenti');
  if (ww.browser) bwCloseTab(ww.browser, ww); else closeWin(ww.win);
};
window.onWebWinBackEnd = id => { const ww = webWins.find(w => w.id === id); if (ww && ww.browser) toast('Tidak ada halaman sebelumnya'); };

/* Shortcut aplikasi web bawaan di desktop: sekali saja per versi daftar.
   v1: Chrome/Google, YouTube, Facebook. v2: + Kalender, Jam, Map. v3: Kalender & Jam jadi
   aplikasi launcher sendiri (seed web-nya dibuang). v4: + Telegram web. v5: + LangCore Live2D
   (v6 sempat dibatalkan, v7 dipasang lagi). */
function seedWebApps() {
  const v = store.get('webSeed', 0), ver = typeof v === 'number' ? v : (v ? 1 : 0);
  if (ver >= 8) return;
  store.set('webSeed', 8);
  const base = h => String(h || '').replace(/^(m|www|mobile|web)\./i, '');
  let changed = false;
  { // LangCore pindah host (banana-... -> langcore-...): ikuti alamat barunya, jangan bikin dobel
    const old = webapps.find(x => String(x.host || '').includes('banana-live2d-studio'));
    if (old) {
      old.host = 'langcore-live2d-studio.togetherconsider.workers.dev';
      old.url = 'https://langcore-live2d-studio.togetherconsider.workers.dev/';
      changed = true;
    }
  }
  if (ver < 3) for (let i = webapps.length - 1; i >= 0; i--) {      // buang seed web Kalender/Jam yang lama
    const w = webapps[i];
    if ((w.host === 'time.is' || w.host === 'calendar.google.com') && (w.name === 'Jam' || w.name === 'Kalender')) {
      shortcuts = shortcuts.filter(p => p !== 'web:' + w.id); webapps.splice(i, 1); changed = true;
    }
  }
  [['Chrome', 'https://www.google.com/', 'www.google.com'],
    ['YouTube', 'https://m.youtube.com/', 'm.youtube.com'],
    ['Facebook', 'https://m.facebook.com/', 'm.facebook.com'],
    ['Map', 'https://maps.google.com/', 'maps.google.com'],
    ['Telegram', 'https://web.telegram.org/', 'web.telegram.org'],
    ['LangCore L2D', 'https://langcore-live2d-studio.togetherconsider.workers.dev/', 'langcore-live2d-studio.togetherconsider.workers.dev']].forEach(([name, url, host], i) => {
    if (webapps.find(x => base(x.host) === base(host))) return;
    const w = {id: 'w' + Date.now().toString(36) + i, name, url, host, icon: true};
    webapps.push(w); shortcuts.push('web:' + w.id); changed = true;
  });
  if (changed) { store.set('webapps', webapps); store.set('shortcuts', shortcuts); }
}

function installer(edit) {
  const win = openWin(edit ? 'Ubah aplikasi web' : 'Penginstal Aplikasi', 'widgets', 520, 320);
  const name = el('input'), link = el('input'), auto = el('input'), desk = el('input'), box = el('div', 'webprev');
  name.placeholder = t('Nama aplikasi'); name.maxLength = 40; name.value = edit ? edit.name : '';
  link.placeholder = 'https://www.contoh.com'; link.inputMode = 'url'; link.spellcheck = false; link.autocapitalize = 'off'; link.value = edit ? edit.url : '';
  auto.type = desk.type = 'checkbox'; auto.checked = edit ? edit.icon !== false : true; desk.checked = edit ? shortcuts.includes('web:' + edit.id) : true;
  const guess = () => { const u = normUrl(link.value); return u ? u.hostname.replace(/^www\./, '') : ''; };
  const letter = () => el('div', 'sys', (name.value.trim() || guess() || '?')[0].toUpperCase());
  const paint = () => {
    const u = normUrl(link.value);
    if (!u || !auto.checked || !window.Native || !(u.hostname.includes('.') && !/^\d+(\.\d+){3}$/.test(u.hostname))) return box.replaceChildren(letter());
    const i = el('img'); i.src = url('favicon', {host: u.hostname}); i.onerror = () => box.replaceChildren(letter()); box.replaceChildren(i);
  };
  let timer; const later = () => { clearTimeout(timer); timer = setTimeout(paint, 600); };
  link.oninput = name.oninput = later; auto.onchange = paint;
  const install = async () => {
    const u = normUrl(link.value);
    if (!u) return toast('Alamat situs tidak valid');
    const id = edit ? edit.id : 'w' + Date.now().toString(36), pkg = 'web:' + id, has = shortcuts.includes(pkg);
    const w = {id, name: name.value.trim() || guess(), url: u.href, host: u.hostname, icon: auto.checked};
    webapps = edit ? webapps.map(x => x.id === id ? w : x) : [...webapps, w]; store.set('webapps', webapps);
    if (desk.checked && !has) shortcuts = [...shortcuts, pkg]; else if (!desk.checked && has) shortcuts = shortcuts.filter(x => x !== pkg);
    store.set('shortcuts', shortcuts);
    await refreshAll(); toast(tf('{0} terpasang', w.name)); closeWin(win);
  };
  win.body.append(
    el('div', 'inst', el('div', 'form', el('label', '', 'Nama aplikasi'), name, el('label', '', 'Alamat situs (URL)'), link,
      el('label', 'chk', auto, 'Ikon: muat otomatis dari situs'), el('div', 'note', 'Isi situs berjalan terpisah dan tidak punya akses ke data launcher.')), box),
    el('div', 'instfoot', el('label', 'chk', desk, 'Buat shortcut di desktop'), btn('primary', install, edit ? 'Simpan' : 'Pasang')));
  paint();
}

/* coba skala baru; kalau tidak dikonfirmasi dalam 10 detik, kembali ke semula (supaya tidak terjebak) */
function dpiTry(v, done) {
  if (document.getElementById('dpiAsk')) return;
  const old = dpiClamp(store.get('dpi', 100));
  let left = 10;
  dpiApply(v);
  const info = el('span', '', ''), box = el('div', '');
  box.id = 'dpiAsk';
  const end = keep => {
    clearInterval(timer); box.remove();
    if (keep) store.set('dpi', v); else dpiApply(old);
    setTimeout(() => {                         // jendela yang keluar layar ditarik masuk lagi
      const D = $('#desk').getBoundingClientRect();
      for (const w of wins) {
        const n = w.node, x = parseFloat(n.style.left), y = parseFloat(n.style.top);
        if (x > D.width - 80) n.style.left = Math.max(0, D.width - n.offsetWidth) + 'px';
        if (y > D.height - 40) n.style.top = Math.max(0, D.height - n.offsetHeight) + 'px';
      }
      layoutIcons(); syncSoon();
    }, 250);
    syncSoon(); done && done();
  };
  const tick = () => { info.textContent = t('Kembali otomatis dalam') + ' ' + left + ' ' + t('detik'); };
  tick();
  const timer = setInterval(() => { if (--left <= 0) end(false); else tick(); }, 1000);
  box.append(el('div', 'dpicard', el('b', '', 'Pakai tampilan ini?'), info,
    el('div', '', btn('', () => end(false), 'Kembalikan'), btn('primary', () => end(true), 'Pertahankan'))));
  document.body.append(box); syncSoon();
}
Object.assign(TR.en, {'Skala DPI': 'DPI scale', 'Besar kecil seluruh tampilan': 'Size of the whole interface', 'Nilai DPI': 'DPI value',
  'Ketik angka DPI yang diinginkan': 'Type the DPI you want', 'Ringkas': 'Compact', 'Bawaan': 'Default', 'Terapkan': 'Apply',
  'Angka kecil: tampilan mengecil, ruang desktop lebih luas. Angka besar: tampilan membesar. Aplikasi Android lain tidak ikut berubah.': 'Lower: smaller interface, more desktop space. Higher: bigger interface. Other Android apps are not affected.',
  'Pakai tampilan ini?': 'Keep this view?', 'Kembali otomatis dalam': 'Reverting in', 'detik': 'seconds', 'Kembalikan': 'Revert', 'Pertahankan': 'Keep'});
function settings(open) {
  const win = openWin('Setelan', 'gear', 720, 400), page = el('div', 'set w11');
  const navBtns = {}, setNav = k => { for (const n in navBtns) navBtns[n].classList.toggle('on', n === k); };
  const nav = (k, label, fn, ic) => (navBtns[k] = btn('snav', fn, svg(ic, 'ni'), el('span', '', t(label))));
  const prof = el('div', 'prof');
  const drawProf = () => prof.replaceChildren(btn('', () => account(), avatar('sm'), el('div', '', el('b', '', raw(userName())), el('span', '', 'Akun Lokal'))));
  const side = el('div', 'setside', prof,
    el('div', 'snavgrp', nav('per', 'Setelan', () => home(), 'gear'), nav('apps', 'Aplikasi', () => appsPage(), 'grid'), nav('acc', 'Akun', () => account(), 'user'), nav('lang', 'Waktu & bahasa', () => langPage(), 'clock'), nav('bk', 'Cadangan & restore', () => backupPage(), 'save'), nav('guard', 'Pengaman charger', () => guardPage(), 'battery'), nav('ctl', 'Jembatan Kali', () => ctlPage(), 'term')),
    el('div', 'snavgrp', nav('dev', 'Perangkat', () => devicePage(), 'phone')));
  const radio = on => el('span', 'radio' + (on ? ' on' : ''));
  const sw = on => el('span', 'switch' + (on ? ' on' : ''), el('i'));
  const row = (title, sub, fn, ic) => btn('setrow', fn, svg(ic || 'fwd', 'ri'), el('div', 'rt', el('b', '', title), sub ? el('span', '', sub) : null), el('span', 'chev', '›'));
  const show = (title, ...nodes) => {
    const list = nodes.filter(Boolean), back = list.find(n => n.tagName === 'BUTTON' && /^‹/.test(n.textContent));
    if (back) list.splice(list.indexOf(back), 1);
    // baris berurutan digabung jadi satu kartu ala Windows 11 (dipisah garis tipis)
    const out = [];
    let grp = null;
    for (const n of list) {
      if (n.classList && n.classList.contains('setrow')) {
        if (!grp) { grp = el('div', 'sgroup'); out.push(grp); }
        grp.append(n);
      } else { grp = null; out.push(n); }
    }
    page.replaceChildren(el('div', 'w11head', back ? btn('w11back', back.onclick, svg('back')) : null, el('h1', '', t(title))), ...out);
    page.classList.remove('pagein'); void page.offsetWidth; page.classList.add('pagein');   // tiap pindah halaman: animasi masuk
    page.scrollTop = 0;
  };
  const pick = (title, sub, key, value, again) => {
    const on = store.get(key, false) === value;
    return btn('setrow', () => { store.set(key, value); theme(); again(); }, svg('fwd', 'ri'), el('div', 'rt', el('b', '', title), sub ? el('span', '', sub) : null), radio(on));
  };
  const toggle = (title, sub, on, fn, ic) => btn('setrow', fn, svg(ic || 'mode', 'ri'), el('div', 'rt', el('b', '', title), sub ? el('span', '', sub) : null), sw(on));
  const home = () => {
    setNav('per');
    show('Setelan',
      el('div', 'big sm', 'Sistem'),
      row('Layar', 'Layar mati otomatis', screenPage, 'moon'), row('Kursor', 'Kursor seperti Windows', cursorPage, 'fwd'), row('Ikon desktop', 'Ukuran ikon di layar', iconSize, 'grid'),
      row('Skala DPI', 'Besar kecil seluruh tampilan', dpiPage, 'grid'),
      row('Taskbar', 'Ukuran dan posisi ikon', taskbar, 'tasks'), row('Menu Mulai', 'Ukuran menu', start, 'winlogo'),
      row('Tampilan desktop', 'Tata letak panel & gaya jendela', layoutPage, 'max'),
      row('Animasi', 'Kecepatan animasi seluruh tampilan', animPage, 'play'),
      row('Aturan otomatis', 'Aksi otomatis dari jam, baterai, charger, Wi-Fi, atau aplikasi', autoOpen, 'mode'),
      row('Pemakaian HP', 'Baterai, waktu layar, dan data per aplikasi', usageOpen, 'battery'),
      el('div', 'big sm', 'Personalisasi'),
      row('Latar belakang', 'Foto, video, atau warna', background, 'image'), row('Warna', 'Warna aksen dan tema', colors, 'sun'), row('Font', 'Pakai font dari penyimpanan HP', fontPage, 'pen'), row('Kunci layar', 'Tampilan kunci layar launcher', lockSettings, 'shield'),
      el('div', 'big sm', 'Aplikasi & pembaruan'),
      row('Cadangan & restore', 'Simpan atau pulihkan tampilan', backupPage, 'save'), row('Pembaruan', 'Lihat semua versi di GitHub, pasang yang baru atau lama', updatesPage, 'refresh'),
      el('div', 'big sm', 'Tentang'),
      row('Tentang Desktop Launcher', 'Nama, versi, API, dan Android', aboutPage, 'info'));
  };
  const lockSettings = () => { setNav('per'); lockPage({show, row, browse, home}); };
  const swatches = (key, values, idx, cls) => el('div', 'swatches' + (cls ? ' ' + cls : ''), ...values.map((v, i) => {
    const id = idx ? idx[i] : i;
    const b = btn(store.get(key, 0) === id ? 'on' : '', () => {
      try { store.set(key, id); if (key === 'wall') { store.set('media', ''); run('delWall').catch(() => {}); } theme(); home(); }
      catch (e) { toast('Gagal: ' + (e.message || e)); }
    });
    b.style.background = v || 'var(--wall)'; return b;
  }));
  const background = () => {
    const cur = store.get('media', ''), curWall = store.get('wall', 0);
    const preview = el('div', 'preview');
    preview.style.background = WALLS[curWall] || 'var(--wall)';
    if (cur) { const pi = el('img'); pi.alt = ''; pi.src = url('still', {path: cur, w: 640}); preview.append(pi); }
    const fix = cur && cur.includes('/files/wall/') && !cur.includes('.o.')
      ? row('Optimalkan wallpaper', 'Perkecil agar ringan dan lancar', async () => {
          toast('Mengoptimalkan wallpaper…');
          window.onWallProgress = (pct, msg) => { toast(pct >= 0 ? msg + ' ' + pct + '%' : msg); };
          try { const p = await run('fixWall', {path: cur, folder: 'wall'}); if (store.get('media', '') === cur) { store.set('media', p); delete wallBad[cur]; wallpaper(true); } toast('Wallpaper sudah dioptimalkan'); }
          finally { window.onWallProgress = null; background(); }
        }) : null;
    show('Latar belakang',
      preview,
      el('div', 'note', 'Sekarang: ' + (cur ? cur.split('/').pop() : 'bawaan (foto/warna ' + (curWall + 1) + ')')),
      el('div', 'big sm', 'Foto'),
      row('Pilih foto / video', 'Dari penyimpanan ponsel', () => browse(roots.internal)), fix,
      swatches('wall', [0, 5, 6, 7].map(i => WALLS[i]), [0, 5, 6, 7], 'photos'),
      el('div', 'big sm', 'Warna'),
      swatches('wall', [1, 2, 3, 4].map(i => WALLS[i]), [1, 2, 3, 4]),
      btn('', home, '‹ Kembali'));
  };
  // mode 'wall' = pilih wallpaper (foto/video); mode 'avatar' = pilih foto profil (foto saja)
  const browse = async (dir, mode = 'wall') => {
    if (!stat.access) return run('askStorage');
    const ok = f => f.dir || IMG.includes(ext(f.name)) || mode !== 'avatar' && VID.includes(ext(f.name));
    const files = (await run('list', {path: dir})).filter(f => !f.name.startsWith('.') && ok(f)).sort((a, b) => b.dir - a.dir || b.time - a.time);
    const back = btn('', () => dir === roots.internal ? (mode === 'wall' ? background() : mode === 'lock' ? lockSettings() : account()) : browse(dir.slice(0, dir.lastIndexOf('/')), mode), '‹ Kembali');
    const tile = f => {
      const b = btn('tile', () => f.dir ? browse(f.path, mode) : look(f, dir, mode));
      if (f.dir) b.append(svg('file'));
      else { const i = el('img'); i.loading = 'lazy'; i.src = url('thumb', {path: f.path}); b.append(i); }
      b.append(el('span', '', raw((VID.includes(ext(f.name)) && !f.dir ? '▶ ' : '') + f.name)));
      return b;
    };
    show(mode !== 'avatar' ? 'Pilih wallpaper' : 'Pilih foto profil', back, el('div', 'tiles', ...files.map(tile)));
  };
  const saving = (method, f) => {            // progres optimasi dari native (foto/video besar bisa makan waktu)
    toast('Menyimpan wallpaper…');
    window.onWallProgress = (pct, msg) => { toast(pct >= 0 ? msg + ' ' + pct + '%' : msg); };
    return run(method, {path: f.path}).finally(() => { window.onWallProgress = null; });
  };
  const look = (f, dir, mode = 'wall') => {
    // Foto: gambar diam kecil (bukan file aslinya, file raksasa tidak membebani WebView). Video: diputar (tanpa suara, berulang) supaya gerakannya kelihatan.
    const isVid = mode !== 'avatar' && VID.includes(ext(f.name));
    const stillUrl = url('still', {path: f.path, w: mode !== 'avatar' ? 1280 : 512});
    let m = el('img'); m.className = 'look'; m.alt = '';
    if (mode !== 'avatar') { m.src = stillUrl; m.style.aspectRatio = innerWidth / innerHeight; }
    else { m.src = stillUrl; Object.assign(m.style, {aspectRatio: '1', width: '150px', borderRadius: '50%'}); }
    const info = el('span', ''), warn = el('span', '');
    let guard = 0;
    const stopPrev = () => { clearInterval(guard); if (m.tagName === 'VIDEO') unload(m); };
    if (isVid) {
      const v = el('video'); v.className = 'look'; v.muted = v.loop = v.autoplay = v.playsInline = true; v.preload = 'auto';
      v.poster = stillUrl; v.style.aspectRatio = innerWidth / innerHeight;
      v.src = 'https://desk.local/raw?path=' + encodeURIComponent(f.path);
      v.onloadeddata = () => { v.play().catch(() => {}); };
      v.onclick = () => v.paused ? v.play().catch(() => {}) : v.pause();                        // ketuk video = jeda / putar
      v.onerror = () => {                                                                         // WebView tidak sanggup memutar: kembali ke gambar diam
        v.onerror = null; if (!v.isConnected) return;
        const img = el('img'); img.className = 'look'; img.alt = ''; img.src = stillUrl; img.style.aspectRatio = v.style.aspectRatio;
        unload(v); m = img; page.querySelector('.acts').after(img); toast('Video tidak bisa diputar di pratinjau');
      };
      m = v;
      guard = setInterval(() => { if (!v.isConnected) stopPrev(); }, 1000);                      // keluar dari halaman ini: lepaskan decoder
      native('videoInfo', {path: f.path}).then(i => {
        const s = Math.round(i.durMs / 1000);
        info.textContent = [i.w + '×' + i.h, i.codec, (i.fps || '?') + ' fps', Math.floor(s / 60) + ':' + String(s % 60).padStart(2, '0'), i.mbps + ' Mbps'].join(' · ');
        if (i.heavy) warn.textContent = t('Video ini berat untuk HP ini. Saat dipakai akan dioptimalkan otomatis (butuh beberapa saat).');
      }, () => {});
    }
    const go = fn => async () => { stopPrev(); return fn(); };
    const use = mode === 'lock' ? go(async () => {
      try { store.set('lockMedia', await saving('saveLockWall', f)); lockSettings(); toast('Wallpaper tersimpan di aplikasi'); }
      catch (e) { toast('Wallpaper gagal: ' + (e.message || e)); }
    })
      : mode === 'wall' ? go(async () => {
        try {
          const p = await saving('saveWall', f);
          store.set('media', p); theme(); wallpaper(true); home(); toast('Wallpaper tersimpan di aplikasi');
        } catch (e) { toast('Wallpaper gagal: ' + (e.message || e)); }
      })
      : go(async () => { await run('avatar', {path: f.path}); store.set('avatar', Date.now()); drawProf(); account(); });
    const big = mode !== 'avatar' && !isVid && f.size > 15e6;
    show('Pratinjau', el('div', 'acts', btn('primary', use, mode !== 'avatar' ? 'Pakai wallpaper ini' : 'Pakai sebagai foto profil'),
      btn('', go(() => browse(dir, mode)), '‹ Pilih lain')), m, el('span', '', raw(f.name + ' · ' + size(f.size))), info, warn,
      isVid ? el('span', '', 'Ketuk video untuk jeda atau putar.') : '',
      big ? el('span', '', 'File besar akan dioptimalkan otomatis supaya lancar.') : '');
  };
  const colors = () => show('Warna', swatches('accent', ACCENTS),
    ...[['light', 'Terang', 'Latar putih'], ['dark', 'Gelap', 'Latar gelap'], ['glass', 'Kaca', 'Transparan agak buram, tepi memantulkan cahaya']].map(([k, n, sub]) => btn('setrow', () => { setThemeMode(k); colors(); }, svg(k === 'glass' ? 'all' : k === 'light' ? 'sun' : 'moon', 'ri'), el('div', 'rt', el('b', '', t(n)), el('span', '', sub)), radio(themeMode() === k))),
    btn('', home, '‹ Kembali'));
  const FONTX = ['ttf', 'otf', 'woff', 'woff2'];
  /* Font bawaan dari Termux (/data/data/com.termux/files/usr/share/fonts/TTF) yang ikut di APK. */
  const BFONTS = [["DejaVuMathTeXGyre","DejaVuMathTeXGyre.ttf"],["DejaVuSans Bold","DejaVuSans-Bold.ttf"],["DejaVuSans BoldOblique","DejaVuSans-BoldOblique.ttf"],["DejaVuSans ExtraLight","DejaVuSans-ExtraLight.ttf"],["DejaVuSans Oblique","DejaVuSans-Oblique.ttf"],["DejaVuSans","DejaVuSans.ttf"],["DejaVuSansCondensed Bold","DejaVuSansCondensed-Bold.ttf"],["DejaVuSansCondensed BoldOblique","DejaVuSansCondensed-BoldOblique.ttf"],["DejaVuSansCondensed Oblique","DejaVuSansCondensed-Oblique.ttf"],["DejaVuSansCondensed","DejaVuSansCondensed.ttf"],["DejaVuSansMono Bold","DejaVuSansMono-Bold.ttf"],["DejaVuSansMono BoldOblique","DejaVuSansMono-BoldOblique.ttf"],["DejaVuSansMono Oblique","DejaVuSansMono-Oblique.ttf"],["DejaVuSansMono","DejaVuSansMono.ttf"],["DejaVuSerif Bold","DejaVuSerif-Bold.ttf"],["DejaVuSerif BoldItalic","DejaVuSerif-BoldItalic.ttf"],["DejaVuSerif Italic","DejaVuSerif-Italic.ttf"],["DejaVuSerif","DejaVuSerif.ttf"],["DejaVuSerifCondensed Bold","DejaVuSerifCondensed-Bold.ttf"],["DejaVuSerifCondensed BoldItalic","DejaVuSerifCondensed-BoldItalic.ttf"],["DejaVuSerifCondensed Italic","DejaVuSerifCondensed-Italic.ttf"],["DejaVuSerifCondensed","DejaVuSerifCondensed.ttf"]];
  const useFont = async f => {
    toast('Memasang font…');
    try { await run('saveFont', {path: f.path}); store.set('ufont', {name: f.name, v: Date.now()}); theme(); toast('Font dipakai'); fontPage(); } catch (e) {}
  };
  const fontBrowse = async dir => {
    if (!stat.access) return run('askStorage');
    const files = (await run('list', {path: dir})).filter(f => !f.name.startsWith('.') && (f.dir || FONTX.includes(ext(f.name)))).sort((a, b) => b.dir - a.dir || a.name.localeCompare(b.name));
    const back = btn('', () => dir === roots.internal ? fontPage() : fontBrowse(dir.slice(0, dir.lastIndexOf('/'))), '‹ Kembali');
    show('Pilih font', back, el('div', 'note', raw(dir.replace(roots.internal, 'Internal'))),
      ...(files.length ? files.map(f => row(raw((f.dir ? '📁 ' : 'Aa  ') + f.name), f.dir ? '' : size(f.size), () => f.dir ? fontBrowse(f.path) : useFont(f))) : [el('div', 'note', 'Tidak ada font di folder ini')]));
  };
  const fontPage = () => {
    setNav('per');
    const cur = store.get('ufont', null);
    show('Font', el('div', 'fontprev', raw('Aa Bb Cc 123 — Halo, Sensei! The quick brown fox.')),
      el('div', 'note', cur ? raw(tf('Font sekarang: {0}', cur.name)) : 'Font sekarang: bawaan'),
      row('Pilih font dari penyimpanan', 'Berkas .ttf, .otf, .woff, atau .woff2', () => fontBrowse(roots.internal)),
    el('div', 'big sm', 'Font bawaan'),
    (() => {
      const s = document.getElementById('bfontcss') || (() => { const x = document.createElement('style'); x.id = 'bfontcss'; document.head.append(x); return x; })();
      s.textContent = BFONTS.map(([, fl], i) => '@font-face{font-family:BF' + i + ';src:url(https://desk.local/bfont?n=' + encodeURIComponent(fl) + ')}').join('');
      return el('div', 'bflist', ...BFONTS.map(([nm, fl], i) => {
        const b = btn('bfitem' + (cur && cur.asset === fl ? ' on' : ''),
          () => { store.set('ufont', {name: nm, asset: fl, v: Date.now()}); theme(); toast('Font dipakai'); fontPage(); },
          el('span', '', raw(nm)));
        b.style.fontFamily = 'BF' + i + ', system-ui, sans-serif';
        return b;
      }));
    })(),
      cur ? row('Kembali ke font bawaan', 'Hapus font sendiri', async () => { await run('delFont'); store.set('ufont', null); theme(); toast('Font bawaan dipulihkan'); fontPage(); }) : null,
      btn('', home, '‹ Kembali'));
  };
  const screenPage = () => {
    const select = (value, options, onchange) => {
      const sl = el('select'); for (const [v, label] of options) { const o = el('option', '', label); o.value = v; sl.append(o); }
      sl.value = String(value); sl.onchange = () => onchange(sl.value); return sl;
    };
    const line = (title, sub, control) => el('div', 'setrow sel', el('div', '', el('b', '', title), el('span', '', sub)), control);
    const on = idleOn();
    const secs = [[15, '15 detik'], [30, '30 detik'], [60, '1 menit'], [120, '2 menit'], [300, '5 menit'], [600, '10 menit']];
    show('Layar',
      toggle(t('Layar mati otomatis'), on ? 'Aktif' : 'Mati', on, () => { store.set('idleOn', !on); askWriteSettings.shown = false; idleApply().then(screenPage); screenPage(); }, 'moon'),
      line('Waktu tunggu', 'Layar HP mati jika tidak disentuh selama ini (semua aplikasi)', select(store.get('idleSec', 60), secs.map(([v, l]) => [v, t(l)]), v => { store.set('idleSec', +v); askWriteSettings.shown = false; idleApply().then(screenPage); screenPage(); })),
      toggle(t('Jangan mati saat mengisi daya'), 'Selama dicas, layar baru mati setelah 30 menit', store.get('idleSkipCharge', false), () => { store.set('idleSkipCharge', !store.get('idleSkipCharge', false)); applySysTimeout(); screenPage(); }, 'battery'),
      row('Matikan layar sekarang', 'Kunci HP seperti tombol power', () => { closeWin(win); sleepNow(); }),
      ...(on && !sysOk ? [row('Izin ubah setelan sistem', 'Belum aktif: layar baru hitam di launcher saja. Ketuk untuk mengizinkan', () => run('openWriteSettings'))] : []),
      ...(on && sysOk ? [el('div', 'note', chargeHold() ? 'Sedang dicas dan "Jangan mati saat mengisi daya" aktif: layar baru mati setelah 30 menit. Matikan opsi itu untuk memakai waktu tunggu di atas.' : 'Layar HP akan mati setelah ' + (idleMs() / 1000) + ' detik tanpa disentuh.')] : []),
      el('div', 'note', 'Layar mati sungguhan (HP terkunci). Nyalakan lagi dengan tombol power. "Matikan layar sekarang" butuh izin Aksesibilitas.'),
      btn('', home, '‹ Kembali'));
  };
  const iconSize = () => {
    const apply = v => document.documentElement.style.setProperty('--isz', v / 100);
    const val = el('b', '', store.get('isz', 100) + '%'), r = el('input');
    r.type = 'range'; r.min = 50; r.max = 200; r.step = 5; r.value = store.get('isz', 100);
    r.oninput = () => { apply(+r.value); val.textContent = r.value + '%'; layoutIcons(); };   // ikon di desktop ikut berubah langsung
    r.onchange = () => store.set('isz', +r.value);
    const prev = el('div', 'icprev', btn('ico', () => {}, hdIcon('set'), el('span', '', 'Setelan')));
    show('Ikon desktop', prev, el('div', 'slide', svg('min'), r, val),
      row('Ukuran standar', '100%', () => { store.set('isz', 100); apply(100); layoutIcons(); iconSize(); }), btn('', home, '‹ Kembali'));
  };
  /* ----- Skala DPI ----- */
  const dpiPage = () => {
    const now = dpiClamp(store.get('dpi', 100)), base = 160 * (window.devicePixelRatio || 1);
    let pick = now;
    const val = el('b', '', ''), r = el('input'), num = el('input', 'dpinum');
    r.type = 'range'; r.min = DPI_MIN; r.max = DPI_MAX; r.step = 5;
    num.type = 'number'; num.min = Math.round(base * DPI_MIN / 100); num.max = Math.round(base * DPI_MAX / 100);
    const set = (v, from) => {
      pick = dpiClamp(v); val.textContent = pick + '%';
      if (from !== r) r.value = pick;
      if (from !== num) num.value = Math.round(base * pick / 100);
    };
    r.oninput = () => set(+r.value, r);
    num.onchange = () => { set(+num.value / base * 100, num); num.value = Math.round(base * pick / 100); };
    set(now);
    show('Skala DPI',
      el('div', 'slide', svg('min'), r, val),
      el('div', 'setrow sel', el('div', '', el('b', '', 'Nilai DPI'), el('span', '', 'Ketik angka DPI yang diinginkan')), num),
      el('div', 'dpiset', ...[[75, 'Kecil'], [90, 'Ringkas'], [100, 'Bawaan'], [115, 'Besar'], [130, 'Sangat besar']]
        .map(([v, name]) => btn('', () => set(v), t(name) + ' ' + v + '%'))),
      btn('primary dpiapply', () => { if (pick !== dpiClamp(store.get('dpi', 100))) dpiTry(pick, dpiPage); }, 'Terapkan'),
      el('div', 'note', 'Angka kecil: tampilan mengecil, ruang desktop lebih luas. Angka besar: tampilan membesar. Aplikasi Android lain tidak ikut berubah.'),
      btn('', home, '‹ Kembali'));
  };
  const cursorPage = () => {
    const on = curOn(), other = store.get('curOther', true);
    const sl = el('select'); for (const [v, l] of [[75, 'Kecil'], [100, 'Sedang'], [150, 'Besar'], [200, 'Sangat besar']]) { const o = el('option', '', t(l)); o.value = v; sl.append(o); }
    sl.value = String(store.get('curSz', 100)); sl.onchange = () => { store.set('curSz', +sl.value); cursorApply(true); };
    const curAgain = () => { cursorApply(true); cursorPage(); };
    show('Kursor',
      toggle(t('Kursor'), on ? 'Aktif' : 'Mati', on, () => { store.set('curOn', !on); cursorApply(true); cursorPage(); }),
      pick('Ikuti jari', 'Kursor langsung ke posisi jari yang bergerak', 'curPad', false, curAgain),
      pick('Touchpad (VNC)', 'Geser untuk memindahkan satu kursor, seperti di VNC', 'curPad', true, curAgain),
      el('div', 'setrow sel', el('div', '', el('b', '', 'Ukuran kursor'), el('span', '', 'Besar panah kursor')), sl),
      toggle(t('Tampilkan di aplikasi lain'), 'Butuh izin Aksesibilitas', other, () => { store.set('curOther', !other); cursorApply(true); cursorPage(); }),
      el('div', 'note', 'Di launcher, kursor native mengikuti jari langsung. ' + (stat.track ? 'Pelacak jari aktif: kursor juga persis di semua aplikasi.' : 'Di aplikasi lain kursor hanya perkiraan (pindah ke tampilan yang diketuk). Agar persis tanpa root: jalankan cursor-feed.sh di Termux (lihat README).')),
      btn('', home, '‹ Kembali'));
  };
  const start = () => show('Menu Mulai', pick('Lebar', 'Ukuran standar', 'compact', false, start), pick('Ringkas', 'Lebih kecil', 'compact', true, start), btn('', home, '‹ Kembali'));
  const layoutPage = () => show('Tampilan desktop',
    ...[['win', 'Windows 11', 'Taskbar penuh di bawah, tombol - [] x di kanan'],
      ['mac', 'macOS', 'Dock mengambang, tombol merah-kuning-hijau di kiri'],
      ['ios', 'iPhone', 'Dock besar membulat, jendela sudut besar'],
      ['linux', 'Linux', 'Panel di atas, jendela kotak']].map(([k, n, sub]) =>
      btn('setrow', () => { store.set('uiLayout', k); theme(); try { dwClamp(); layoutIcons(); layout(); } catch (e) { } layoutPage(); },
        el('div', 'rt', el('b', '', n), el('span', '', sub)), radio(store.get('uiLayout', 'win') === k))),
    el('div', 'note', 'Susunan panel dan gaya jendela mengikuti pilihan ini. Ikon & widget dirapikan otomatis.'),
    btn('', home, '‹ Kembali'));
  /* ----- Animasi: kecepatan animasi seluruh tampilan (seperti skala animasi di Opsi pengembang Android) ----- */
  const animPage = () => {
    const cur = Math.round(animScale() * 100);
    const demo = el('div', 'animdemo go', el('div', 'acard', el('b', '', 'Desktop Launcher'), el('span', '', t('Contoh jendela'))));
    const replay = () => { demo.classList.remove('go'); void demo.offsetWidth; demo.classList.add('go'); };
    const opts = [[0, 'Mati', 'Tanpa animasi sama sekali'], [50, '0.5×', 'Lebih cepat'], [100, 'Normal', 'Bawaan'],
      [150, '1.5×', 'Lebih halus'], [200, '2×', 'Paling lambat']];
    show('Animasi',
      el('div', 'note', 'Atur kecepatan animasi jendela, menu, panel, notifikasi, dan halaman Setelan di seluruh launcher.'),
      demo,
      ...opts.map(([v, n, sub]) => btn('setrow', () => { store.set('animScale', v); theme(); animPage(); },
        svg(v ? 'play' : 'pause', 'ri'), el('div', 'rt', el('b', '', t(n)), el('span', '', t(sub))), radio(cur === v))),
      row('Putar contoh lagi', 'Lihat animasinya sekali lagi', replay, 'refresh'),
      row('Kembalikan bawaan', 'Normal (1×)', () => { store.set('animScale', 100); theme(); animPage(); }, 'refresh'),
      btn('', home, '‹ Kembali'));
  };
  /* ----- Perangkat: info lengkap (dipindah dari panel Widget) ----- */
  const devicePage = async () => {
    setNav('dev');
    const back = btn('', home, '‹ Kembali');
    show('Perangkat', el('div', 'note', 'Memuat info perangkat…'), back);
    let groups = [];
    try { groups = await native('deviceInfo'); } catch (e) {
      return show('Perangkat', el('div', 'note', raw('Gagal memuat info perangkat: ' + (e.message || e))), back);
    }
    if (!Array.isArray(groups)) groups = [];
    const plain = () => groups.map(([title, rows]) => title + '\n' + (rows || []).filter(r => r[1]).map(r => r[0] + ': ' + r[1]).join('\n')).join('\n\n');
    show('Perangkat',
      el('div', 'note', 'Semua informasi perangkat ada di sini (dipindah dari panel Widget).'),
      ...groups.map(([title, rows]) => {
        if (title === 'Hardware' && gpuName()) rows.push(['GPU', gpuName()]);
        return el('div', 'card specs', el('b', '', title), ...(rows || []).filter(r => r[1]).map(([k, v]) => el('div', 'spec', el('span', '', k), el('em', '', raw(v)))));
      }),
      btn('', () => native('clipSet', {s: plain()}).then(() => toast('Info perangkat disalin')), 'Salin info'),
      back);
  };
  /* ----- Tentang aplikasi ----- */
  const aboutPage = async () => {
    setNav('');
    const back = btn('', home, '‹ Kembali');
    show('Tentang', el('div', 'note', 'Memuat…'), back);
    let a = {};
    try { a = await native('appAbout'); } catch (e) { a = {}; }
    const line = (k, v) => el('div', 'spec', el('span', '', k), el('em', '', raw(String(v == null || v === '' ? '?' : v))));
    show('Tentang',
      el('div', 'abouthero', el('div', 'sys', 'DL'), el('div', '', el('b', '', 'Desktop Launcher'), el('span', '', 'Launcher desktop untuk Android'))),
      el('div', 'card specs', el('b', '', 'Aplikasi'),
        line('Nama', a.name || 'Desktop Launcher'), line('Paket', a.pkg), line('Versi', a.ver), line('Version code', a.code),
        line('API Android', a.sdk), line('Jalan di Android', a.android), line('WebView', a.webview),
        line('Perangkat', a.model), line('ABI', a.abi)),
      el('div', 'note', 'Satu aplikasi untuk desktop: jendela mengambang, taskbar, widget, terminal Kali, AI karakter, dan alat HP.'),
      back);
  };
  const barSlider = k => {
    const [, unit, def, min, max, name] = BAR[k], r = el('input'), val = el('b', '', store.get(k, def) + unit);
    r.type = 'range'; r.min = min; r.max = max; r.step = unit === '%' ? 5 : 1; r.value = store.get(k, def);
    r.oninput = () => { barApply(k, +r.value); val.textContent = r.value + unit; };
    r.onchange = () => { store.set(k, +r.value); layoutIcons(); };
    return el('div', 'setrow sel', el('div', '', el('b', '', name), el('span', '', val)), el('div', 'slide', r));
  };
  const taskbar = () => show('Taskbar', ...Object.keys(BAR).map(barSlider),
    pick('Tengah', 'Ikon di tengah', 'barleft', false, taskbar), pick('Kiri', 'Ikon di kiri', 'barleft', true, taskbar),
    row('Ukuran bawaan', 'Kembalikan tinggi, ikon, dan jarak', () => { for (const k in BAR) { store.set(k, BAR[k][2]); barApply(k, BAR[k][2]); } layoutIcons(); taskbar(); }),
    row('Jadikan launcher default', 'Aplikasi beranda', () => run('settings', {page: 'home'})), btn('', home, '‹ Kembali'));

  /* ----- Pembaruan: daftar semua rilis GitHub, pilih versi mana pun ----- */
  const updatesPage = async () => {
    setNav('per');
    const back = btn('', home, '‹ Kembali');
    show('Pembaruan', el('div', 'note', 'Memeriksa GitHub…'), back);
    let r;
    try { r = await native('updList', {}); }
    catch (e) { show('Pembaruan', el('div', 'note', raw('Gagal memuat: ' + (e.message || e))), row('Coba lagi', 'Muat ulang daftar versi', updatesPage), back); return; }
    const newest = r.list.find(x => x.apk && !x.pre) || r.list.find(x => x.apk);
    const rows = r.list.map(v => {
      const tags = [v.tag === (newest && newest.tag) ? 'Terbaru' : '', v.rel === 0 ? 'Terpasang' : '', v.pre ? 'Pra-rilis' : ''].filter(Boolean).map(x => t(x)).join(' · ');
      const sub = [v.date, v.apk ? (v.size ? (v.size / 1048576).toFixed(1) + ' MB' : '') : t('Tidak ada file APK'), v.rel < 0 ? t('Versi lama') : ''].filter(Boolean).join(' · ');
      const b = row(raw(v.tag + (tags ? '  ·  ' + tags : '')), raw(sub), () => {
        if (!v.apk) return toast('Rilis ini tidak punya file APK');
        if (v.rel === 0) return toast('Versi ini sudah terpasang');
        const warn = v.rel < 0 ? ' ' + t('Versi lama: Android biasanya menolak turun versi. Buat cadangan, copot aplikasi ini, lalu pasang.') : '';
        ask(raw(t('Unduh dan pasang') + ' ' + v.tag + '?' + warn), null, () => native('updInstall', {tag: v.tag, apk: v.apk}).catch(() => {}));
      });
      if (v.rel === 0) b.classList.add('sel');
      return b;
    });
    show('Pembaruan', el('div', 'note', raw(t('Versi terpasang') + ': ' + r.cur)),
      el('div', 'note', 'Pembaruan terbaru juga muncul otomatis sebagai kartu di desktop.'),
      ...(rows.length ? rows : [el('div', 'note', 'Belum ada Release di repo ini')]), back);
  };

  /* ----- Cadangan & restore ----- */
  let bkProfile = true;
  const bkDir = () => roots.internal + '/DesktopLauncher/Cadangan';
  const bkWhen = ms => new Date(ms).toLocaleString(LOCALES[LANG]);
  const bkNeedAccess = () => { if (stat.access) return false; run('askStorage'); toast('Izinkan akses semua file dulu, lalu coba lagi'); return true; };
  const bkMake = () => {
    if (bkNeedAccess()) return;
    ask('Nama cadangan', 'Tampilanku', async name => {
      toast('Membuat cadangan…');
      try { const r = await run('backupCreate', {title: name, profile: bkProfile}); toast(tf('Cadangan tersimpan: {0}', r.name)); backupPage(); } catch (e) {}
    });
  };
  const bkApply = async path => {
    toast('Memulihkan…');
    try {
      await run('backupRestore', {path});
      toast('Tampilan dipulihkan. Memuat ulang…');
      // "Shutdown" dulu: layar hitam + lingkaran loading putih, lalu nyala lagi lewat video booting (bootReplay).
      document.body.append(el('div', 'bootoff', el('div', 'bootspin')));
      setTimeout(() => { run('bootReplay').catch(() => location.reload()); }, 1800);
    } catch (e) {}
  };
  const bkAsk = async path => {
    try {
      const i = await run('backupInfo', {path});
      ask(tf('Pulihkan “{0}” ({1})? Setelan dan tampilan sekarang akan diganti. Kondisi sekarang dicadangkan otomatis dulu.', i.title || 'Tampilan', bkWhen(i.created)), null, () => bkApply(path));
    } catch (e) {}
  };
  const bkBrowse = async dir => {
    const files = (await run('list', {path: dir})).filter(f => !f.name.startsWith('.') && (f.dir || ext(f.name) === 'zip')).sort((a, b) => b.dir - a.dir || b.time - a.time);
    const back = btn('', () => dir === roots.internal ? backupPage() : bkBrowse(dir.slice(0, dir.lastIndexOf('/'))), '‹ Kembali');
    show('Pilih berkas cadangan', back, el('div', 'note', raw(dir.replace(roots.internal, 'Internal'))),
      ...(files.length ? files.map(f => row(raw((f.dir ? '📁 ' : '🗜 ') + f.name), f.dir ? '' : size(f.size), () => f.dir ? bkBrowse(f.path) : bkAsk(f.path)))
        : [el('div', 'note', 'Tidak ada berkas ZIP di folder ini')]));
  };
  const bkOpen = async () => {
    if (bkNeedAccess()) return;
    try { await native('list', {path: bkDir()}); bkBrowse(bkDir()); } catch (e) { bkBrowse(roots.internal); }
  };
  const backupPage = async () => {
    setNav('bk');
    let list = [];
    try { if (stat.access) list = await native('backupList'); } catch (e) {}
    // Penanda halaman yang sedang tampil: begitu izin penyimpanan diaktifkan dan app kembali fokus,
    // onFocusApp memanggil _re supaya folder cadangan + daftarnya langsung aktif tanpa pindah halaman.
    const live = el('div'); live.id = 'bkLive'; live.style.display = 'none';
    live._re = () => { if (document.getElementById('bkLive') === live) backupPage(); };
    show('Cadangan & restore',
      row('Buat cadangan', 'Simpan tampilan & setelan jadi satu berkas ZIP', bkMake),
      toggle(t('Sertakan nama & foto profil'), 'Matikan kalau cadangan mau dibagikan ke orang lain', bkProfile, () => { bkProfile = !bkProfile; backupPage(); }, 'user'),
      row('Pulihkan dari berkas ZIP', 'Pilih berkas cadangan dari penyimpanan', bkOpen),
      el('div', 'note', 'Isi cadangan: wallpaper, wallpaper kunci layar, warna & tema, font, ikon & posisinya di desktop, widget, karakter, taskbar, terminal, bahasa & format waktu, rotasi, kecerahan, pemutar media, File Explorer, notifikasi senyap, pengaman charger. Tidak ikut: kata sandi kunci layar, riwayat notifikasi, aplikasi Android itu sendiri.'),
      el('div', 'note', tf('Disimpan di {0}. Aman walau data atau APK dihapus.', bkDir().replace(roots.internal, 'Internal'))),
      el('div', 'note', 'Pulihkan hanya cadangan dari sumber yang kamu percaya.'),
      ...(stat.access ? [el('div', 'big sm', 'Cadangan tersimpan'),
        ...(list.length ? [el('div', 'note', 'Ketuk cadangan untuk Pulihkan, Bagikan, atau Hapus.'), ...list.map(b => btn('setrow', e => menu(e.clientX, e.clientY, [
          ['Pulihkan', () => bkAsk(b.path)],
          ['Bagikan', () => run('backupShare', {path: b.path})],
          ['Hapus', () => ask(tf('Hapus cadangan “{0}”?', b.title || b.name), null, async () => { try { await run('backupDelete', {path: b.path}); } catch (e) {} backupPage(); })]]),
        el('div', 'rt', el('b', '', raw(b.title || b.name)), el('span', '', raw(bkWhen(b.created) + ' · ' + size(b.size))))))]
        : [el('div', 'note', 'Belum ada cadangan di folder ini')])]
        : [row('Izinkan akses semua file', bkDir().replace(roots.internal, 'Internal'), () => run('askStorage')),
           el('div', 'note', t('Izinkan akses semua file dulu, lalu coba lagi'))]),
      live);
  };

  /* ----- Akun ----- */
  const account = () => {
    setNav('acc');
    show('Akun', el('div', 'acc', avatar('lg'), el('div', '', el('b', '', raw(userName())), el('span', '', 'Akun Lokal'))),
      row('Pilih gambar', 'Foto profil dari penyimpanan ponsel', () => browse(roots.internal, 'avatar')),
      store.get('avatar', 0) ? row('Hapus foto', 'Kembali ke gambar bawaan', async () => { await run('delAvatar'); store.set('avatar', 0); drawProf(); account(); }) : null,
      row('Ubah nama akun', 'Nama yang ditampilkan di perangkat ini', () => ask('Ubah nama akun', store.get('uname', ''), name => { store.set('uname', name.trim().slice(0, 24)); drawProf(); account(); })),
      row('Akun sinkronisasi HP', 'Buka pengaturan akun Android', () => run('settings', {page: 'account'})));
  };

  /* ----- Aplikasi + Penginstal Aplikasi ----- */
  const appsPage = () => {
    setNav('apps');
    show('Aplikasi', row('Penginstal Aplikasi', 'Pasang situs web sebagai aplikasi', () => installer()),
      row('Aplikasi web terpasang', tf('{0} aplikasi', webapps.length), webPage),
      row('Aplikasi di HP', 'Kelola aplikasi Android', () => run('settings', {page: 'apps'})));
  };
  const webPage = () => show('Aplikasi web terpasang',
    ...(webapps.length ? webapps.map(w => btn('setrow', e => menu(e.clientX, e.clientY, [
      ['Buka', () => launch('web:' + w.id)], ['Ubah', () => installer(w)], ['Hapus', () => removeWeb(w.id)]]), svg('globe', 'ri'), el('div', 'rt', el('b', '', raw(w.name)), el('span', '', raw(w.url))), el('span', 'chev', '›')))
      : [el('div', 'empty', 'Belum ada aplikasi web')]), btn('', appsPage, '‹ Kembali'));

  /* ----- Waktu & bahasa ----- */
  const langPage = () => {
    setNav('lang');
    const select = (value, options, onchange) => {
      const sl = el('select'); for (const [v, label] of options) { const o = el('option', '', label); o.value = v; sl.append(o); }
      sl.value = String(value); sl.onchange = () => onchange(sl.value); return sl;
    };
    const line = (title, sub, control) => el('div', 'setrow sel', el('div', '', el('b', '', title), el('span', '', sub)), control);
    const now = new Date();
    show('Waktu & bahasa',
      line('Bahasa', 'Bahasa tampilan launcher', select(LANG, Object.entries(LANGS), v => { setLang(v); closeWin(win); settings('lang'); })),
      line('Format tanggal', 'Tanggal singkat', select(dateIdx(), DATEFMTS.map((f, i) => [i, fmtDate(now, i)]), v => { store.set('datefmt', +v); tick(); langPage(); })),
      line('Format jam', 'Waktu singkat', select(store.get('time12', false) ? '12' : '24', [['24', t('24 jam')], ['12', t('12 jam (AM/PM)')]], v => { store.set('time12', v === '12'); tick(); langPage(); })),
      el('div', 'note', tf('Contoh: {0}  {1}', fmtDate(now), fmtTime(now))),
      row('Tanggal & waktu HP', 'Buka pengaturan tanggal Android', () => run('settings', {page: 'date'})));
  };

  /* ----- Pengaman charger ----- */
  const guardPage = async () => {
    setNav('guard');
    const g = await run('guardGet');
    const select = (value, options, onchange) => {
      const sl = el('select'); for (const [v, label] of options) { const o = el('option', '', label); o.value = v; sl.append(o); }
      sl.value = String(value); sl.onchange = () => onchange(sl.value); return sl;
    };
    const save = async (on, limit) => { await run('guardSet', {on, limit}); guardPage(); };
    show('Pengaman charger',
      toggle(t('Alarm charger'), g.on ? 'Aktif' : 'Mati', g.on, () => save(!g.on, g.limit), 'bell'),
      el('div', 'setrow sel', el('div', '', el('b', '', 'Batas baterai'), el('span', '', 'Alarm berbunyi saat dicas mencapai angka ini')),
        select(g.limit, [80, 85, 90, 95, 100].map(v => [v, v + '%']), v => save(g.on, +v))),
      el('div', 'note', 'Alarm berbunyi terus sampai charger dicabut. Pengisian tidak dihentikan.'),
      el('div', 'note', (stat.battery ?? '?') + '%' + (stat.charging ? t(' · mengisi daya') : '')));
  };

  /* ----- Jembatan Kali <-> HP ----- */
  const ctlPage = async () => {
    setNav('ctl');
    const c = await run('ctlGet');
    show('Jembatan Kali',
      toggle(t('Jembatan Kali ke HP'), c.on ? 'Aktif' : 'Mati', c.on, async () => { await run('ctlSet', {on: !c.on}); ctlPage(); }, 'term'),
      el('div', 'note', 'Di terminal Kali ketik: descer help (panduan: menu Bantuan > Panduan descer)'),
      el('div', 'note', 'Bisa menyalakan senter, mengatur kecerahan dan volume, melihat dan memantau notifikasi, mengirim notifikasi ke desktop, clipboard, dan membuka aplikasi.'),
      el('div', 'note', 'Wi-Fi dan data seluler butuh root; tanpa root hanya membuka pengaturan. Hanya Kali di launcher ini yang bisa memakainya (pakai token acak, hanya lewat 127.0.0.1).'));
  };

  win.body.append(el('div', 'setwrap', side, page)); drawProf();
  ({account, apps: appsPage, lang: langPage, guard: guardPage, ctl: ctlPage, lock: lockSettings, backup: backupPage}[typeof open === 'string' ? open : ''] || home)();
}
window.onSysBright = v => { if (v == null || v < 0) return; stat.bright = v; const s = $('#sBright'); if (s) s.value = v; };
window.onFocusApp = () => refreshStatus().then(() => { onSysBright(stat.bright); wallpaper(); if ($('#quick').classList.contains('show')) drawQuick(); const bk = document.getElementById('bkLive'); if (bk && bk._re) bk._re(); });

/* ================= Alat HP (panel cepat > Alat HP) ================= */
let recOn = false;
function drawToolsPage() {
  const item = (icon, name, sub, fn) => btn('setrow', () => { panels(); fn(); }, svg(icon, 'ri'),
    el('div', 'rt', el('b', '', t(name)), el('span', '', t(sub))), el('span', 'chev', '›'));
  $('#quick').replaceChildren(
    el('div', 'shead', btn('', () => { quickMode = 'main'; drawQuick(); }, '‹'), el('b', '', 'Alat HP')),
    el('div', 'toolpage',
      item('copy', 'Clipboard', 'Riwayat teks yang disalin', clipOpen),
      item('cam', 'Tangkap layar', 'Simpan gambar layar', shotNow),
      item('video', 'Rekam layar', recOn ? 'Sedang merekam - buka untuk berhenti' : 'Atur mode lalu mulai', recOpen),
      item('chat', 'Pesan', 'Baca dan balas SMS', smsOpen),
      item('mode', 'Aturan otomatis', 'Aksi otomatis dari jam, baterai, charger, Wi-Fi, atau aplikasi', autoOpen),
      item('battery', 'Pemakaian HP', 'Baterai, waktu layar, dan data per aplikasi', usageOpen),
      item('chip', 'Task Manager', 'Aplikasi berjalan & kinerja HP', taskManagerOpen),
      item('shield', 'Izin panggilan', 'Kartu panggilan masuk', () => native('phoneAsk').catch(() => {}))));
}

/* ---------- tangkap layar & rekam layar ---------- */
const SHOT_DIR = '/sdcard/DesktopLauncher';
const shotCfg = () => Object.assign({orient: 'auto', path: SHOT_DIR, quick: false}, store.get('shotCfg', {}));
let shotWait = null;
function shotProjection(c) {
  return new Promise(async res => {
    const timer = setTimeout(() => done(''), 60000);
    const done = shotWait = p => { clearTimeout(timer); shotWait = null; res(p); };
    try {
      const r = await native('record', {on: true, orient: c.orient, path: c.path, stop: 'shot', shake: 5, audio: 'none'});
      if (r === 'jalan') { toast('Hentikan rekaman layar dulu'); done(null); }
      else if (r === 'izin') done('');
    } catch (e) { toast(e.message); done(null); }
  });
}
async function shotNow() {
  if (shotWait) return;
  const c = shotCfg(), dir = c.path || SHOT_DIR;
  let r = 'lama';
  await new Promise(ok => setTimeout(ok, 350));             // tunggu menu / jendela selesai menutup
  if (c.orient === 'auto') { try { r = await native('screenshot'); } catch (e) { r = 'lama'; } }
  if (!r || r === 'lama' || r === 'izin' || r === 'gagal') {
    r = await shotProjection({...c, path: dir});            // Android 10 ke bawah: lewat MediaProjection
  } else {
    const cut = dir.lastIndexOf('/');
    try { await native('mkdir', {path: dir.slice(0, cut), name: dir.slice(cut + 1)}); } catch (e) { }
    try { await native('paste', {items: [r], dest: dir, move: true}); r = dir + '/' + String(r).split('/').pop(); } catch (e) { }
  }
  if (r === null) return;
  if (!r) return toast('Tangkapan layar dibatalkan / gagal');
  sfx('complete'); toast('Tersimpan: ' + r);
  return r;
}
let shotWin = null;
const shotIcon = () => shotCfg().quick ? shotNow() : shotOpen();
function shotOpen() {
  if (shotWin && shotWin.node.isConnected) return focus(shotWin);
  const win = shotWin = openWin('Tangkap layar', 'image', 600, 400), c = shotCfg();
  const box = el('div', 'shotpage'); win.body.append(box);
  const sel = el('select');
  for (const [v, n] of [['auto', 'Otomatis (ikut layar)'], ['land', 'Horizontal'], ['port', 'Vertikal']]) { const o = el('option', '', n); o.value = v; sel.append(o); }
  sel.value = c.orient;
  const pathIn = el('input'); pathIn.value = c.path;
  const quick = el('input'); quick.type = 'checkbox'; quick.checked = c.quick;
  const save = () => store.set('shotCfg', {orient: sel.value, path: pathIn.value.trim() || SHOT_DIR, quick: quick.checked});
  sel.onchange = pathIn.onchange = quick.onchange = save;
  const take = async () => { save(); closeWin(win); await shotNow(); };
  const list = el('div', 'shotlist');
  box.append(
    el('div', 'setrow sel', el('div', '', el('b', '', 'Orientasi'), el('span', '', 'Bentuk gambar hasil tangkapan')), sel),
    el('div', 'setrow col', el('div', '', el('b', '', 'Jalur penyimpanan'), el('span', '', 'Bawaan: ' + SHOT_DIR)), pathIn),
    el('div', 'acts', btn('', () => { pathIn.value = SHOT_DIR; save(); }, 'Bawaan'), btn('', () => pickFile(p => { pathIn.value = p; save(); }, true), 'Pilih folder')),
    el('label', 'setrow', quick, el('span', '', 'Jangan tampilkan lagi: sekali ketuk ikon langsung tangkap layar (tahan ikon untuk mengatur ulang)')),
    el('div', 'acts', btn('primary', take, 'Tangkap sekarang')), list);
  (async () => {
    let files = [];
    try { files = (await native('list', {path: c.path})).filter(f => !f.dir && /\.(png|jpe?g)$/i.test(f.name)).sort((a, b) => b.time - a.time); } catch (e) { }
    list.replaceChildren(...files.slice(0, 40).map(f => {
      const b = btn('shotitem', () => viewer(f, files, files)), im = el('img');
      im.loading = 'lazy'; im.src = url('thumb', {path: f.path}); b.append(im, el('span', '', raw(f.name))); return b;
    }));
  })();
  win.onClose = () => { if (shotWin === win) shotWin = null; };
}

/* ---------- pembersih sampah ---------- */
let cleanWin = null;
const CL_CATS = [['dup', 'Duplikat'], ['zero', 'Berkas 0 B'], ['bad', 'Rusak / korup'], ['apk', 'Installer APK'], ['big', 'Berkas besar (>100 MB)'], ['old', 'Besar & lama (>6 bulan)'], ['idle', 'Aplikasi jarang dipakai']];
const CL_MAGIC = {jpg: [255, 216, 255], jpeg: [255, 216, 255], png: [137, 80, 78, 71], gif: [71, 73, 70], pdf: [37, 80, 68, 70], zip: [80, 75], apk: [80, 75], docx: [80, 75], xlsx: [80, 75], pptx: [80, 75]};
async function clHead(path) {                               // baca potongan awal saja
  const res = await fetch(url('raw', {path}));
  if (!res.ok) throw new Error('baca gagal');
  const rd = res.body.getReader(), {value} = await rd.read();
  rd.cancel(); return value || new Uint8Array();
}
async function clHash(path) {
  const res = await fetch(url('raw', {path}));
  if (!res.ok) throw new Error('baca gagal');
  return [...new Uint8Array(await crypto.subtle.digest('SHA-256', await res.arrayBuffer()))].join('.');
}
async function clScan(say, alive) {
  const out = {dup: [], zero: [], bad: [], apk: [], big: [], old: [], idle: []}, files = [], queue = [roots.internal || '/sdcard'];
  while (queue.length && files.length < 30000 && alive()) {
    const d = queue.shift();
    let L; try { L = await native('list', {path: d}); } catch (e) { continue; }
    for (const f of L) {
      if (f.name.startsWith('.')) continue;                 // berkas tersembunyi & tempat sampah dilewati
      if (f.dir) { if (!/\/Android\/(data|obb)$/.test(f.path)) queue.push(f.path); } else files.push(f);
    }
    say('Memindai folder… ' + files.length + ' berkas');
  }
  const sizes = new Map(), half = Date.now() - 182 * 864e5;
  let n = 0;
  for (const f of files) {
    if (!alive()) return out;
    if (++n % 50 === 0) say('Menganalisa ' + n + ' / ' + files.length);
    if (!f.size) { out.zero.push(f); continue; }
    const ext = f.name.split('.').pop().toLowerCase(), magic = CL_MAGIC[ext];
    if (magic) { try { const h = await clHead(f.path); if (magic.some((v, i) => h[i] !== v)) out.bad.push(f); } catch (e) { } }
    if (ext === 'apk') out.apk.push(f);
    if (f.size > 100 * 1048576) out.big.push(f);
    else if (f.size > 20 * 1048576 && f.time && f.time < half) out.old.push(f);
    if (f.size <= 40 * 1048576) (sizes.get(f.size) || sizes.set(f.size, []).get(f.size)).push(f);
  }
  const groups = [...sizes.values()].filter(g => g.length > 1);
  let g = 0;
  for (const same of groups) {
    if (!alive()) return out;
    say('Mencari duplikat ' + (++g) + ' / ' + groups.length);
    const seen = new Map();
    for (const f of same.sort((a, b) => a.time - b.time)) {
      try { const h = await clHash(f.path); if (seen.has(h)) out.dup.push({...f, keep: seen.get(h)}); else seen.set(h, f.path); } catch (e) { }
    }
  }
  try { const r = await native('secScan'); out.usage = r.usage; out.idle = (r.idle || []).filter(x => x.days < 0 || x.days >= 30); } catch (e) { }
  return out;
}
function cleanOpen() {
  if (cleanWin && cleanWin.node.isConnected) return focus(cleanWin);
  const win = cleanWin = openWin('Pembersih Sampah', 'broom', 760, 460);
  const box = el('div', 'clx'); win.body.append(box); win.body.style.position = 'relative';
  const alive = () => cleanWin === win && win.node.isConnected;
  const closePreview = () => { const v = win.body.querySelector('.clx-view'); if (v) { v.querySelectorAll('video,audio').forEach(unload); v.remove(); } };
  const start = async () => {
    closePreview();
    const msg = el('p', '', 'Menyiapkan…');
    box.replaceChildren(el('div', 'clx-hero', el('div', 'clx-spin'), el('h3', '', 'Memindai penyimpanan'), msg));
    const r = await clScan(s => { msg.textContent = s; }, alive);
    if (alive()) show(r);
  };
  const show = r => {
    const picked = new Map(), limit = {}, total = el('b', 'clx-num'), count = el('small', '');
    const sum = () => { total.textContent = size([...picked.values()].reduce((x, y) => x + y, 0)); count.textContent = picked.size + ' berkas dipilih'; };
    for (const [k] of CL_CATS) if (k === 'dup' || k === 'zero') for (const f of (r[k] || []).slice(0, 200)) picked.set(f.path, f.size);
    let view = store.get('clView', 'grid'), cur = (CL_CATS.find(([k]) => (r[k] || []).length) || CL_CATS[0])[0];
    const kind = f => { const e = ext(f.name); return VID.includes(e) ? 'video' : IMG.includes(e) ? 'img' : AUD.includes(e) || e === 'opus' || e === 'amr' ? 'audio' : 'other'; };
    const label = f => (ext(f.name) || 'file').slice(0, 5).toUpperCase();
    const mark = (f, on) => { on ? picked.set(f.path, f.size) : picked.delete(f.path); };
    const thumb = f => {
      const k = kind(f), t = el('div', 'clx-thumb ' + k), badge = () => el('span', 'clx-ext', label(f));
      if ((k === 'img' || k === 'video') && f.size) {
        const im = el('img'); im.loading = 'lazy'; im.alt = ''; im.src = url('still', {path: f.path, w: 360});
        im.onerror = () => im.replaceWith(badge());
        t.append(im);
        if (k === 'video') t.append(el('i', '', '▶'));
      } else t.append(badge());
      return t;
    };
    const check = f => {
      const c = el('input'); c.type = 'checkbox'; c.checked = picked.has(f.path);
      c.onchange = () => { mark(f, c.checked); c.closest('.clx-item').classList.toggle('sel', c.checked); sum(); };
      return c;
    };
    const preview = (L, i) => {
      closePreview();
      const f = L[i], k = kind(f), stage = el('div', 'clx-stage');
      const media = path => {
        if (k === 'other' || !f.size) return el('div', 'clx-none', 'Tidak ada pratinjau untuk berkas ini');
        const m = el(k);
        if (k !== 'img') { m.controls = m.autoplay = m.playsInline = true; }
        m.onerror = () => m.replaceWith(el('div', 'clx-none', 'Berkas tidak bisa dibuka (rusak atau format tidak didukung)'));
        m.src = url('raw', {path});
        return m;
      };
      stage.append(media(f.path));
      const c = el('input'); c.type = 'checkbox'; c.checked = picked.has(f.path);
      c.onchange = () => { mark(f, c.checked); paint(); };
      let showOrig = false;
      const orig = f.keep ? btn('clx-btn', () => {
        stage.querySelectorAll('video,audio').forEach(unload);
        showOrig = !showOrig;
        stage.replaceChildren(media(showOrig ? f.keep : f.path));
        orig.textContent = showOrig ? 'Lihat salinan' : 'Lihat asli';
      }, 'Lihat asli') : null;
      win.body.append(el('div', 'clx-view',
        el('div', 'clx-vbar', el('b', '', raw(f.name)), el('small', '', size(f.size) + ' · ' + (i + 1) + '/' + L.length), btn('clx-btn', closePreview, 'Tutup')),
        stage,
        el('small', 'clx-path', raw(f.path + (f.keep ? '  (asli disimpan: ' + f.keep + ')' : ''))),
        el('div', 'clx-vbar', btn('clx-btn', () => preview(L, (i - 1 + L.length) % L.length), '‹ Sebelumnya'),
          el('label', 'clx-mark', c, el('span', '', 'Hapus berkas ini')), orig,
          btn('clx-btn', () => preview(L, (i + 1) % L.length), 'Berikutnya ›'))));
    };
    const side = el('nav', 'clx-side'), head = el('div', 'clx-bar'), body = el('div', 'clx-body');
    const paint = () => {
      const L = r[cur] || [], shown = L.slice(0, limit[cur] || 200), idle = cur === 'idle';
      side.replaceChildren(...CL_CATS.map(([k, name]) => btn('clx-cat' + (k === cur ? ' on' : ''), () => { cur = k; body.scrollTop = 0; paint(); },
        el('span', '', name), el('b', '', String((r[k] || []).length)))),
        el('div', 'clx-sidefoot', btn('clx-btn', start, 'Pindai ulang'), btn('clx-btn', () => explorer('trash:'), 'Tempat Sampah')));
      head.replaceChildren(el('h3', '', CL_CATS.find(c => c[0] === cur)[1]),
        ...(idle ? [] : [btn('clx-btn', () => { shown.forEach(f => mark(f, true)); paint(); }, 'Pilih semua'),
          btn('clx-btn', () => { shown.forEach(f => mark(f, false)); paint(); }, 'Kosongkan'),
          el('div', 'clx-seg', ...[['grid', 'Kisi'], ['list', 'List']].map(([v, n]) => btn(view === v ? 'on' : '', () => { view = v; store.set('clView', v); paint(); }, n)))]));
      body.className = 'clx-body ' + (idle ? 'list' : view);
      body.replaceChildren(...shown.map((f, i) => {
        if (idle) return el('div', 'clx-item', el('span', 'clx-name', raw(f.name)), el('small', '', f.days < 0 ? 'tak ada riwayat' : f.days + ' hari'),
          btn('clx-btn', () => run('uninstall', {pkg: f.pkg}), 'Copot'));
        const cls = 'clx-item' + (picked.has(f.path) ? ' sel' : ''), meta = el('small', '', size(f.size));
        return view === 'grid'
          ? el('div', cls, btn('clx-open', () => preview(shown, i), thumb(f)), check(f), el('span', 'clx-name', raw(f.name)), meta)
          : el('div', cls, check(f), btn('clx-open', () => preview(shown, i), thumb(f), el('span', 'clx-name', raw(f.name))), meta);
      }));
      if (!shown.length) body.append(el('div', 'clx-none', 'Tidak ada berkas di kategori ini'));
      if (L.length > shown.length) body.append(btn('clx-btn clx-more', () => { limit[cur] = shown.length + 200; paint(); }, 'Muat lebih banyak (' + (L.length - shown.length) + ')'));
      if (idle && !r.usage) body.append(btn('clx-btn clx-more', () => run('secUsage'), 'Beri Akses penggunaan'));
      sum();
    };
    const wipe = () => {
      const items = [...picked.keys()];
      if (!items.length) return toast('Belum ada yang dicentang');
      ask('Pindahkan ' + items.length + ' berkas ke Tempat Sampah?', null, async () => { await run('trash', {items}); toast('Dipindahkan. Kosongkan Tempat Sampah untuk melegakan ruang.'); start(); });
    };
    paint();
    box.replaceChildren(el('div', 'clx-main', side, el('section', 'clx-content', head, body)),
      el('footer', 'clx-foot', el('div', '', total, count), btn('clx-go', wipe, 'Bersihkan')));
  };
  box.replaceChildren(el('div', 'clx-hero', el('h3', '', 'Pembersih Penyimpanan'),
    el('p', '', 'Cari duplikat, berkas kosong atau rusak, installer APK, berkas besar, dan aplikasi yang jarang dipakai.'),
    btn('clx-go', start, 'Mulai pindai')));
  win.onClose = () => { closePreview(); if (cleanWin === win) cleanWin = null; };
}
window.onRecStart = () => {
  if (shotWait) return;
  recOn = true; recPill(); toast('Merekam layar…');
  if (quickMode === 'tools' && $('#quick').classList.contains('show')) drawToolsPage();
};
window.onRecDone = (path, audio) => {
  if (shotWait) return shotWait(path);
  recOn = false; recPill();
  const silent = path && audio === false && recCfg().audio === 'mic';
  toast(path ? 'Rekaman tersimpan: ' + String(path).split('/').pop() + (silent ? ' (tanpa suara: mikrofon gagal)' : '') : 'Rekaman dibatalkan');
  if (quickMode === 'tools' && $('#quick').classList.contains('show')) drawToolsPage();
};

/* ---------- rekam layar: konfigurasi dulu, lalu jendela ditutup ---------- */
let recWin = null, recPillEl = null;
const recCfg = () => { const c = store.get('recCfg', {}) || {}; return {orient: c.orient || 'auto', path: c.path || '', stop: c.stop || 'button', shake: c.shake ?? 5, audio: c.audio || 'none'}; };
function recPill() {
  if (!recOn) { if (recPillEl) { recPillEl.remove(); recPillEl = null; } return; }
  if (recPillEl) return;
  recPillEl = el('div', 'recpill', el('i', ''), el('b', '', 'REC'),
    btn('', () => { native('record', {on: false}).catch(() => {}); }, 'Berhenti'));
  document.body.append(recPillEl);
}
function recOpen() {
  if (recWin && recWin.node.isConnected) return focus(recWin);
  const win = recWin = openWin('Rekam layar', 'video', 540, 430);
  const c = recCfg();
  const pick = (title, sub, values, cur) => {
    const sel = el('select');
    for (const [v, n] of values) { const o = el('option', '', n); o.value = v; sel.append(o); }
    sel.value = cur;
    return {sel, box: el('div', 'setrow sel', el('div', '', el('b', '', title), el('span', '', sub)), sel)};
  };
  const orient = pick('Orientasi rekaman', 'Bentuk video hasil rekaman', [['auto', 'Otomatis (ikut layar)'], ['land', 'Horizontal'], ['port', 'Vertikal']], c.orient);
  const stop = pick('Cara berhenti', 'Tombol atau goyang HP', [['button', 'Ketuk tombol'], ['shake', 'Goyang HP']], c.stop);
  const audio = pick('Suara', 'Rekam mikrofon atau tanpa suara', [['none', 'Tanpa suara'], ['mic', 'Mikrofon']], c.audio);
  const pathIn = el('input'); pathIn.value = c.path; pathIn.placeholder = 'Bawaan: DCIM/DesktopLauncher';
  const shake = el('input'); shake.type = 'range'; shake.min = 1; shake.max = 10; shake.step = 1; shake.value = c.shake;
  const shakeVal = el('b', '', shake.value + '/10');
  shake.oninput = () => shakeVal.textContent = shake.value + '/10';
  const shakeBox = el('div', 'setrow sel', el('div', '', el('b', '', 'Sensitivitas goyang'), el('span', '', 'Makin besar = makin mudah berhenti')), el('div', 'slide', shake, shakeVal));
  const sync = () => { shakeBox.style.display = stop.sel.value === 'shake' ? '' : 'none'; };
  stop.sel.onchange = sync; sync();
  const start = async () => {
    const cfg = {orient: orient.sel.value, path: pathIn.value.trim(), stop: stop.sel.value, shake: +shake.value, audio: audio.sel.value};
    if (cfg.audio === 'mic') {
      let st = {};
      try { st = await native('micState'); } catch (e) {}
      if (!st.granted) { native('micAsk').catch(() => {}); toast('Izinkan mikrofon, lalu tekan Mulai rekam lagi'); return; }
    }
    store.set('recCfg', cfg);
    closeWin(win);                         // jendela konfigurasi ditutup dulu, baru mulai merekam
    setTimeout(async () => {
      try {
        const r = await native('record', {on: true, ...cfg});
        if (r === 'minta') toast('Izinkan rekam layar di dialog berikutnya…');
        else if (r === 'izin') toast('Izin rekam layar ditolak');
        else if (r === 'jalan') { recOn = true; recPill(); toast('Sudah merekam'); }
      } catch (e) { toast(e.message); }
    }, 260);
  };
  win.body.append(el('div', 'recpage',
    el('div', 'note', 'Atur dulu. Saat mulai, jendela ini ditutup otomatis lalu rekaman berjalan.'),
    orient.box, stop.box, audio.box, shakeBox,
    el('div', 'setrow col', el('div', '', el('b', '', 'Jalur penyimpanan'), el('span', '', 'Folder tempat video disimpan')), pathIn),
    el('div', 'acts', btn('', () => { pathIn.value = ''; }, 'Bawaan'), btn('', () => pickFile(p => pathIn.value = p, true), 'Pilih folder')),
    el('div', 'acts', btn('primary', start, recOn ? 'Merekam lagi' : 'Mulai rekam'),
      recOn ? btn('', () => native('record', {on: false}).catch(() => {}), 'Berhenti sekarang') : null),
    el('div', 'note', 'Berhenti lewat tombol REC di desktop, aksi di notifikasi, atau goyang HP (kalau dipilih). Suara: pilih Mikrofon untuk merekam suara kamu; suara aplikasi lain tidak bisa ditangkap MediaRecorder.')));
  win.onClose = () => { if (recWin === win) recWin = null; };
}

/* ---------- riwayat clipboard ---------- */
let clipHist = store.get('clipHist', []), clipWin = null, clipPaint = null, clipLast = '';
const clipOn = () => store.get('clipOn', true) !== false;
const clipSave = () => store.set('clipHist', clipHist);
function clipPush(s, t) {
  s = String(s == null ? '' : s);
  if (!clipOn() || s.trim().length < 2) return;
  if (clipHist[0] && clipHist[0].s === s) return;
  clipHist = [{s, t: t || Date.now()}, ...clipHist.filter(x => x.s !== s)].slice(0, 40);
  clipSave(); if (clipPaint) clipPaint();
}
async function clipPoll() {
  if (!clipOn() || document.hidden || screenIsOff) return;
  try { const s = await native('clipGet'); if (s && s !== clipLast) { clipLast = s; clipPush(s); } } catch (e) {}
}
setInterval(clipPoll, 1600);
function clipOpen() {
  if (clipWin && clipWin.node.isConnected) return focus(clipWin);
  const win = clipWin = openWin('Clipboard', 'copy', 560, 380);
  const list = el('div', 'cliplist');
  const paint = clipPaint = () => list.replaceChildren(...(clipHist.length ? clipHist.map((x, i) => {
    const b = btn('clipitem', async () => { await native('clipSet', {s: x.s}); clipPush(x.s, x.t); toast('Disalin ke clipboard'); },
      el('span', '', raw(x.s.length > 500 ? x.s.slice(0, 500) + '…' : x.s)), el('em', '', nAgo(x.t)));
    hold(b, (mx, my) => menu(mx, my, [
      ['Salin', async () => { await native('clipSet', {s: x.s}); clipPush(x.s, x.t); toast('Disalin ke clipboard'); }],
      ['Hapus', () => { clipHist.splice(i, 1); clipSave(); paint(); }]]));
    return b;
  }) : [el('div', 'empty', 'Belum ada riwayat. Salin teks saat launcher tampil, atau simpan sekarang.')]));
  const sw = el('span', 'switch' + (clipOn() ? ' on' : ''), el('i'));
  const take = async () => { const s = await native('clipGet'); if (!s) return toast('Clipboard kosong'); clipPush(s); toast('Disimpan'); };
  win.body.append(
    el('div', 'cliptools', btn('', take, 'Simpan sekarang'), btn('', () => { clipHist = []; clipSave(); paint(); }, 'Bersihkan'),
      btn('', () => { store.set('clipOn', !clipOn()); sw.className = 'switch' + (clipOn() ? ' on' : ''); }, sw, 'Rekam')),
    list,
    el('div', 'note', 'Riwayat hanya bisa direkam saat launcher tampil (batasan Android 10+). Teks sensitif dari aplikasi sandi tidak disimpan.'));
  paint();
  win.onClose = () => { if (clipWin === win) clipWin = null; clipPaint = null; };
}

/* ---------- Task Manager (jendela mengambang) ---------- */
let tmWin = null;
function drawGraph(cv, series) {
  const g = cv.getContext('2d'); if (!g) return;
  const W = cv.width, H = cv.height; g.clearRect(0, 0, W, H);
  const max = Math.max(1, ...series.flatMap(s => s.arr));
  for (const s of series) {
    if (s.arr.length < 2) continue;
    g.beginPath(); g.strokeStyle = s.color; g.lineWidth = 2;
    s.arr.forEach((v, i) => {
      const x = i / (s.arr.length - 1) * W, y = H - Math.max(0, Math.min(1, v / (s.max || max))) * (H - 10) - 5;
      i ? g.lineTo(x, y) : g.moveTo(x, y);
    });
    g.stroke();
  }
}
function taskManagerOpen() {
  if (tmWin && tmWin.node.isConnected) return focus(tmWin);
  const win = tmWin = openWin('Task Manager', 'chip', 720, 470);
  win.node.classList.add('tmwin');
  let tab = 'apps', sort = 'time', q = '', perf = null, uapps = [], seq = 0;
  const hist = {cpu: [], ram: [], rx: [], tx: []};
  let lastNet = null;
  const search = el('input', 'search'); search.placeholder = t('Cari aplikasi');
  const sortSel = el('select');
  [['time', 'Waktu layar'], ['data', 'Data'], ['name', 'Nama'], ['recent', 'Terakhir dipakai']].forEach(([v, n]) => { const o = el('option', '', t(n)); o.value = v; sortSel.append(o); });
  const content = el('div', 'tmbody'), status = el('div', 'tmstatus'), tabs = el('div', 'tmtabs');
  search.oninput = () => { q = search.value.toLowerCase(); paint(); };
  sortSel.onchange = () => { sort = sortSel.value; paint(); };
  win.body.append(el('div', 'tmtop', search, sortSel, btn('', () => paint(), 'Segarkan')), tabs, content, status);

  const paintTabs = () => tabs.replaceChildren(...[['apps', 'Aplikasi'], ['perf', 'Kinerja'], ['wins', 'Jendela']]
    .map(([k, n]) => btn(tab === k ? 'on' : '', () => { tab = k; paint(); }, t(n))));

  const paint = () => {
    const my = ++seq; paintTabs();
    Promise.all([native('perf').catch(() => null), tab === 'apps' ? native('usageApps').catch(() => null) : Promise.resolve(null)]).then(([p, u]) => {
      if (my !== seq || !win.node.isConnected) return;
      perf = p; uapps = Array.isArray(u && u.apps) ? u.apps : [];
      if (perf) {
        const now = performance.now();
        if (lastNet && perf.netRx != null && now - lastNet.at > 400) {
          const dt = (now - lastNet.at) / 1000;
          hist.rx.push(Math.max(0, (perf.netRx - lastNet.rx) / dt));
          hist.tx.push(Math.max(0, (perf.netTx - lastNet.tx) / dt));
          if (hist.rx.length > 70) { hist.rx.shift(); hist.tx.shift(); }
        }
        if (perf.netRx != null) lastNet = {rx: perf.netRx, tx: perf.netTx, at: now};
        if (perf.cpu >= 0) {
          hist.cpu.push(perf.cpu); hist.ram.push(perf.ramTotal ? Math.round(perf.ramUsed / perf.ramTotal * 100) : 0);
          if (hist.cpu.length > 70) { hist.cpu.shift(); hist.ram.shift(); }
        }
      }
      render();
    });
  };

  const render = () => {
    const p = perf || {}, ramPct = p.ramTotal ? Math.round(p.ramUsed / p.ramTotal * 100) : 0;
    status.textContent = 'RAM ' + (p.ramTotal ? Math.round(p.ramUsed / 1048576) + '/' + Math.round(p.ramTotal / 1048576) + ' MB' : '?')
      + (p.cpu >= 0 ? '  ·  CPU ' + p.cpu + '%' : '') + (p.cores ? '  ·  ' + p.cores + ' inti' : '') + (p.load >= 0 ? '  ·  load ' + p.load : '');
    if (tab === 'apps') {
      const seen = new Set(), rows = [];
      const add = (pkg, fg2, open, tm) => {
        if (seen.has(pkg)) return; seen.add(pkg);
        const a = app(pkg); if (!a) return;
        rows.push({a, fg: fg2, open, tm, u: uapps.find(x => x.pkg === pkg) || {ms: 0, rx: 0, tx: 0}});
      };
      for (const pk of openPkgs) add(pk, pk === fg, true, 0);
      for (const r of recent) add(r.pkg, false, false, r.t);
      rows.sort((x, y) => sort === 'name' ? x.a.name.localeCompare(y.a.name) : sort === 'data' ? (y.u.rx + y.u.tx) - (x.u.rx + x.u.tx) : sort === 'recent' ? (y.tm || 0) - (x.tm || 0) : y.u.ms - x.u.ms);
      const list = rows.filter(r => !q || r.a.name.toLowerCase().includes(q));
      content.replaceChildren(
        el('div', 'tmquick', btn('', () => a11yAction('closeOthers', 'Menutup aplikasi…'), 'Tutup aplikasi lain'),
          btn('', () => secOpen(), 'Bersihkan cache / Keamanan'), el('span', 'grow', tf('{0} aplikasi', list.length))),
        ...(list.length ? list.map(r => el('div', 'tmrow', appIcon(r.a),
          el('div', 'tmtxt', el('b', '', raw(r.a.name)),
            el('span', '', [r.fg ? 'Di depan' : r.open ? 'Terbuka' : r.tm ? tf('Terakhir {0}', nAgo(r.tm)) : '',
              r.u.ms ? tf('Waktu layar {0}', dur(r.u.ms)) : '', r.u.rx + r.u.tx ? size(r.u.rx + r.u.tx) : ''].filter(Boolean).join(' · '))),
          el('div', 'tmacts', btn('', () => launch(r.a.pkg), 'Buka'),
            btn('', () => run('appInfo', {pkg: r.a.pkg}).catch(() => {}), 'Info'),
            btn('danger', () => forceStop(r.a), 'Hentikan'))))
          : [el('div', 'empty', 'Tidak ada aplikasi terbuka atau riwayat.')]));
      return;
    }
    if (tab === 'perf') {
      const card = (title, value, sub, pct) => el('div', 'tmcard', el('div', 'tmhead', el('b', '', title), el('span', '', value)),
        pct == null ? null : el('div', 'meter', (() => { const i = el('i'); i.style.width = Math.max(0, Math.min(100, pct)) + '%'; return i; })()),
        el('span', 'tmsub', sub));
      const cv = el('canvas', 'tmgraph'); cv.width = 640; cv.height = 90;
      const nv = el('canvas', 'tmgraph'); nv.width = 640; nv.height = 90;
      const accent = getComputedStyle(document.documentElement).getPropertyValue('--accent').trim() || '#0f766e';
      const rxNow = hist.rx.length ? hist.rx[hist.rx.length - 1] : 0, txNow = hist.tx.length ? hist.tx[hist.tx.length - 1] : 0;
      content.replaceChildren(
        el('div', 'tmcards',
          card('CPU', p.cpu >= 0 ? p.cpu + '%' : '…', (p.cores || '?') + ' inti · load ' + (p.load >= 0 ? p.load : '?'), p.cpu),
          card('RAM', ramPct + '%', p.ramTotal ? Math.round((p.ramTotal - p.ramUsed) / 1048576) + ' MB kosong dari ' + Math.round(p.ramTotal / 1048576) + ' MB' : '?', ramPct),
          card('Penyimpanan', p.diskTotal ? Math.round((p.diskTotal - p.diskFree) / p.diskTotal * 100) + '%' : '…', p.diskTotal ? size(p.diskFree) + ' kosong dari ' + size(p.diskTotal) : '?', p.diskTotal ? (p.diskTotal - p.diskFree) / p.diskTotal * 100 : 0),
          card('Baterai', (p.batLevel ?? stat.battery ?? '?') + '%', (p.batTemp != null ? p.batTemp + '°C' : '?') + (p.batVolt ? ' · ' + (p.batVolt / 1000).toFixed(2) + ' V' : '') + (stat.charging ? ' · mengisi daya' : ''), p.batLevel),
          card('Jaringan', size((p.netRx || 0) + (p.netTx || 0)), 'terima ' + size(p.netRx || 0) + ' · kirim ' + size(p.netTx || 0), null),
          card('Proses launcher', p.pss ? size(p.pss) : '?', 'memori dipakai launcher ini', null)),
        el('div', 'tmgraphwrap', el('b', '', 'Riwayat kinerja'),
          el('span', '', 'CPU ' + (p.cpu >= 0 ? p.cpu + '%' : '…') + ' (aksen) · RAM ' + ramPct + '% (abu)'), cv),
        el('div', 'tmgraphwrap', el('b', '', 'Jaringan realtime'),
          el('span', '', 'terima ' + rate(rxNow) + ' (biru) · kirim ' + rate(txNow) + ' (kuning)'), nv));
      drawGraph(cv, [{arr: hist.cpu, color: accent, max: 100}, {arr: hist.ram, color: 'rgba(130,140,150,.6)', max: 100}]);
      drawGraph(nv, [{arr: hist.rx, color: '#3b82f6'}, {arr: hist.tx, color: '#e8b23a'}]);
      return;
    }
    const ws = wins.filter(w => w.space === space);
    content.replaceChildren(
      el('div', 'tmquick', el('span', 'grow', tf('{0} jendela di desktop ini', ws.length)),
        btn('', () => { for (const w of ws) w.min = true; layout(); paint(); }, 'Perkecil semua')),
      ...(ws.length ? ws.map(w => el('div', 'tmrow', svg(w.icon, 'pic sys'),
        el('div', 'tmtxt', el('b', '', raw(w.title))),
        el('div', 'tmacts', btn('', () => { focus(w); panels(); }, 'Fokus'), btn('danger', () => { closeWin(w); paint(); }, 'Tutup'))))
        : [el('div', 'empty', 'Belum ada jendela di desktop ini')]),
      el('div', 'tmdesks', ...Array.from({length: spaces}, (_, i) => btn('thumbwin' + (i === space ? ' on' : ''),
        () => { space = i; panels(); layout(); drawBar(); spaceAnim(); paint(); },
        el('b', '', tf('Desktop {0}', i + 1)), el('span', '', tf('{0} jendela', wins.filter(w => w.space === i).length))))));
  };

  const timer = setInterval(() => {
    if (!win.node.isConnected) return clearInterval(timer);
    paint();
  }, 1000);
  win.onClose = () => { clearInterval(timer); if (tmWin === win) tmWin = null; };
  refreshRecent();
  paint();
}

/* ---------- aturan otomatis ---------- */
let autos = store.get('autos', []);
const autoSave = () => store.set('autos', autos);
const AUTO_TRIG = [['time', 'Jam tertentu'], ['batt', 'Baterai di bawah'], ['charge', 'Charger dicolok'], ['unplug', 'Charger dicabut'],
  ['wifi', 'Wi-Fi tersambung'], ['nowifi', 'Wi-Fi terputus'], ['launch', 'Aplikasi dibuka']];
const AUTO_ACT = [['dark', 'Tema gelap'], ['light', 'Tema terang'], ['glass', 'Mode kaca'], ['real', 'Mode realistis'],
  ['hemat', 'Mode hemat'], ['game', 'Mode game'], ['silent', 'Senyapkan notifikasi'], ['loud', 'Nyalakan notifikasi'],
  ['vol', 'Atur volume'], ['bright', 'Atur kecerahan'], ['launch', 'Buka aplikasi'], ['msg', 'Tampilkan pesan']];
const autoTrigName = k => (AUTO_TRIG.find(x => x[0] === k) || [k, k])[1];
const autoActName = k => (AUTO_ACT.find(x => x[0] === k) || [k, k])[1];
const autoDesc = r => {
  const c = r.cfg || {};
  const tr = r.trig === 'time' ? 'jam ' + p2(c.h || 0) + ':' + p2(c.mi || 0)
    : r.trig === 'batt' ? 'baterai < ' + (c.pct || 20) + '%'
    : r.trig === 'launch' ? 'buka ' + (app(c.pkg) ? app(c.pkg).name : c.pkg || '?')
    : autoTrigName(r.trig);
  const acts = (r.acts || []).map(a => autoActName(a.k)
    + (a.k === 'vol' || a.k === 'bright' ? ' ' + (a.v ?? 50) + '%' : a.k === 'launch' ? ' ' + (app(a.pkg) ? app(a.pkg).name : a.pkg || '') : ''));
  return tr + ' → ' + (acts.join(', ') || 'belum ada aksi');
};
let autoLaunching = false;
function autoDo(a) {
  if (a.k === 'dark' || a.k === 'light' || a.k === 'glass') setThemeMode(a.k === 'glass' ? 'glass' : a.k === 'dark' ? 'dark' : 'light');
  else if (a.k === 'real' || a.k === 'hemat' || a.k === 'game') setSysMode(a.k);
  else if (a.k === 'silent') { if (!nSilent) nToggleSilent(); }
  else if (a.k === 'loud') { if (nSilent) nToggleSilent(); }
  else if (a.k === 'vol') native('volume', {v: +a.v || 0}).catch(() => {});
  else if (a.k === 'bright') native('brightness', {v: +a.v || 0}).catch(() => {});
  else if (a.k === 'msg') toast(a.s || 'Aturan otomatis dijalankan');
  else if (a.k === 'launch' && a.pkg) { autoLaunching = true; launch(a.pkg); setTimeout(() => autoLaunching = false, 1500); }
}
function autoRun(r) {
  if (!(r.acts || []).length) return;
  toast(tf('Aturan "{0}" dijalankan', r.name || autoTrigName(r.trig)));
  for (const a of r.acts) try { autoDo(a); } catch (e) {}
}
function autoLaunch(pkg) {
  if (autoLaunching) return;
  for (const r of autos) if (r.on && r.trig === 'launch' && r.cfg && r.cfg.pkg === pkg) autoRun(r);
}
let autoPrev = {};
function autoEval() {
  const now = new Date(), day = now.toDateString();
  let dirty = false;
  for (const r of autos) {
    if (!r.on) continue;
    let fire = false;
    if (r.trig === 'time') {
      const want = ((r.cfg || {}).h | 0) * 60 + ((r.cfg || {}).mi | 0), hm = now.getHours() * 60 + now.getMinutes(), mark = day + ' ' + want;
      if (hm >= want && hm <= want + 1 && r.last !== mark) { fire = true; r.last = mark; dirty = true; }
    } else if (r.trig === 'batt') {
      const low = stat.battery !== undefined && stat.battery <= ((r.cfg || {}).pct || 20);
      if (low && !r.latch) fire = true;
      if (low !== !!r.latch) { r.latch = low; dirty = true; }
    } else if (r.trig === 'charge' || r.trig === 'unplug') {
      const c = !!stat.charging;
      if (autoPrev.charge !== undefined && autoPrev.charge !== c && (r.trig === 'charge') === c) fire = true;
    } else if (r.trig === 'wifi' || r.trig === 'nowifi') {
      const w = !!stat.wifi;
      if (autoPrev.wifi !== undefined && autoPrev.wifi !== w && (r.trig === 'wifi') === w) fire = true;
    }
    if (fire) autoRun(r);
  }
  autoPrev = {charge: !!stat.charging, wifi: !!stat.wifi};
  if (dirty) autoSave();
}
setInterval(autoEval, 5000);
function autoEdit(after, rule) {
  const r = rule ? JSON.parse(JSON.stringify(rule)) : {id: 'a' + Date.now().toString(36), name: '', on: true, trig: 'time', cfg: {h: 22, mi: 0}, acts: [{k: 'dark'}]};
  if (!Array.isArray(r.acts)) r.acts = [];
  const win = openWin(rule ? 'Ubah aturan' : 'Aturan baru', 'mode', 560, 470);
  const name = el('input'); name.placeholder = 'Nama aturan'; name.value = r.name || '';
  const trig = el('select');
  for (const [k, n] of AUTO_TRIG) { const o = el('option', '', t(n)); o.value = k; trig.append(o); }
  trig.value = r.trig;
  const cfgBox = el('div', 'autocfg');
  const drawCfg = () => {
    r.cfg = r.cfg || {};
    if (r.trig === 'time') {
      const hm = el('input'); hm.type = 'time'; hm.value = p2(r.cfg.h || 0) + ':' + p2(r.cfg.mi || 0);
      hm.onchange = () => { const [h, mi] = hm.value.split(':').map(Number); r.cfg.h = h || 0; r.cfg.mi = mi || 0; };
      cfgBox.replaceChildren(el('label', '', 'Jam'), hm);
    } else if (r.trig === 'batt') {
      const n = el('input'); n.type = 'number'; n.min = 1; n.max = 100; n.value = r.cfg.pct || 20;
      n.oninput = () => r.cfg.pct = Math.max(1, Math.min(100, +n.value || 20));
      cfgBox.replaceChildren(el('label', '', 'Baterai di bawah (%)'), n);
    } else if (r.trig === 'launch') {
      const sl = el('select');
      for (const a of apps) { const o = el('option', '', raw(a.name)); o.value = a.pkg; sl.append(o); }
      sl.value = r.cfg.pkg || (apps[0] && apps[0].pkg) || '';
      sl.onchange = () => r.cfg.pkg = sl.value;
      cfgBox.replaceChildren(el('label', '', 'Aplikasi'), sl);
    } else cfgBox.replaceChildren();
  };
  trig.onchange = () => { r.trig = trig.value; r.cfg = {}; drawCfg(); };
  const actBox = el('div', 'autoacts');
  const drawActs = () => {
    actBox.replaceChildren(...r.acts.map((a, i) => {
      const sl = el('select');
      for (const [k, n] of AUTO_ACT) { const o = el('option', '', t(n)); o.value = k; sl.append(o); }
      sl.value = a.k;
      const val = el('span', 'autoval');
      const drawVal = () => {
        val.replaceChildren();
        if (a.k === 'vol' || a.k === 'bright') {
          const rg = el('input'); rg.type = 'range'; rg.min = 0; rg.max = 100; rg.value = a.v ?? 50;
          const b = el('b', '', rg.value + '%');
          rg.oninput = () => { a.v = +rg.value; b.textContent = rg.value + '%'; };
          val.append(rg, b);
        } else if (a.k === 'launch') {
          const s2 = el('select');
          for (const x of apps) { const o = el('option', '', raw(x.name)); o.value = x.pkg; s2.append(o); }
          s2.value = a.pkg || (apps[0] && apps[0].pkg) || '';
          s2.onchange = () => a.pkg = s2.value;
          val.append(s2);
        } else if (a.k === 'msg') {
          const tx = el('input'); tx.placeholder = 'Pesan'; tx.value = a.s || '';
          tx.oninput = () => a.s = tx.value;
          val.append(tx);
        }
      };
      sl.onchange = () => { a.k = sl.value; delete a.v; delete a.pkg; delete a.s; drawVal(); };
      drawVal();
      return el('div', 'autoline', sl, val, btn('', () => { r.acts.splice(i, 1); drawActs(); }, svg('x')));
    }), btn('', () => { r.acts.push({k: 'dark'}); drawActs(); }, '+ Tambah aksi'));
  };
  drawCfg(); drawActs();
  win.body.append(el('div', 'autoform',
    el('label', '', 'Nama'), name,
    el('label', '', 'Saat'), trig, cfgBox,
    el('label', '', 'Lakukan'), actBox,
    el('div', 'acts', btn('primary', () => {
      r.name = name.value.trim() || autoTrigName(r.trig);
      if (!r.acts.length) return toast('Tambahkan minimal satu aksi');
      const i = autos.findIndex(x => x.id === r.id);
      if (i >= 0) autos[i] = r; else autos.push(r);
      autoSave(); closeWin(win); after();
    }, 'Simpan'), btn('', () => closeWin(win), 'Batal'))));
}
function autoOpen() {
  const win = openWin('Aturan otomatis', 'mode', 620, 430);
  const box = el('div', 'autopage');
  win.body.append(box);
  const paint = () => box.replaceChildren(
    el('div', 'autotop', el('div', 'note', 'Dicek tiap 5 detik selama launcher berjalan.'), btn('primary', () => autoEdit(paint), 'Aturan baru')),
    ...(autos.length ? autos.map(r => el('div', 'autocard',
      btn('autosw', () => { r.on = !r.on; autoSave(); paint(); }, el('span', 'switch' + (r.on ? ' on' : ''), el('i'))),
      el('div', 'autotxt', el('b', '', raw(r.name || autoTrigName(r.trig))), el('span', '', raw(autoDesc(r)))),
      btn('', () => autoRun(r), 'Uji'),
      btn('', () => autoEdit(paint, r), 'Ubah'),
      btn('', () => { autos = autos.filter(x => x !== r); autoSave(); paint(); }, svg('x'))))
      : [el('div', 'empty', 'Belum ada aturan. Ketuk "Aturan baru".')]));
  paint();
}

/* ---------- pemakaian HP (baterai, waktu layar, data) ---------- */
const dur = ms => { const s = Math.round(ms / 1000); return s < 60 ? s + ' dtk' : s < 3600 ? Math.floor(s / 60) + ' mnt' + (s % 60 ? ' ' + s % 60 + ' dtk' : '') : Math.floor(s / 3600) + ' jam ' + Math.floor(s % 3600 / 60) + ' mnt'; };
const rate = v => size(Math.round(v)) + '/s';
function usageOpen() {
  const win = openWin('Pemakaian HP', 'battery', 620, 430);
  const box = el('div', 'usepage'); win.body.append(box);
  let mode = 'time';
  const paint = async () => {
    box.replaceChildren(el('div', 'empty', 'Memuat…'));
    let r;
    try { r = await native('usageApps'); } catch (e) { box.replaceChildren(el('div', 'empty', 'Gagal: ' + e.message)); return; }
    const list = (Array.isArray(r && r.apps) ? r.apps : []).slice();
    const val = a => mode === 'data' ? (a.rx + a.tx) : a.ms;
    list.sort((a, b) => val(b) - val(a));
    const max = Math.max(1, ...list.map(val)), b = (r && r.battery) || {};
    const health = {1: 'Baik', 2: 'Perlu diganti', 3: 'Terlalu panas', 4: 'Rusak', 5: 'Tidak diketahui', 7: 'Dingin'}[b.health] || 'Tidak diketahui';
    const tab = (k, n) => btn(mode === k ? 'on' : '', () => { mode = k; paint(); }, t(n));
    box.replaceChildren(
      el('div', 'usecards',
        el('div', 'card usebat', el('b', 'big', (b.level ?? stat.battery ?? '?') + '%'),
          el('span', '', (stat.charging ? 'Mengisi daya' : 'Baterai') + ' · ' + (b.temp != null ? b.temp + '°C' : '?') + ' · ' + health),
          el('span', '', b.volt ? (b.volt / 1000).toFixed(2) + ' V' : '')),
        el('div', 'card', el('b', 'big', String(list.length)), el('span', '', 'aplikasi punya jejak'))),
      el('div', 'usetabs', tab('time', 'Waktu layar'), tab('data', 'Data'), btn('', paint, 'Segarkan')),
      el('div', 'uselist', ...(list.length ? list.slice(0, 40).map(a => el('div', 'userow',
        appIcon(app(a.pkg) || {pkg: a.pkg, name: a.name}),
        el('div', 'usetxt', el('b', '', raw(a.name)),
          el('div', 'meter', (() => { const i = el('i'); i.style.width = Math.round(val(a) / max * 100) + '%'; return i; })()),
          el('span', '', mode === 'data' ? size(a.rx + a.tx) + ' · terima ' + size(a.rx) + ' · kirim ' + size(a.tx) : dur(a.ms)))))
        : [el('div', 'empty', 'Tidak ada data. Beri izin "Akses penggunaan" untuk launcher.')])));
  };
  paint();
}

/* ---------- pesan (SMS) ---------- */
let smsWin = null;
window.onSmsPerm = ok => { toast(ok ? 'Izin SMS diberikan' : 'Izin SMS ditolak'); if (smsWin && smsWin.refresh) smsWin.refresh(); };
function smsOpen() {
  if (smsWin && smsWin.node.isConnected) return focus(smsWin);
  const win = smsWin = openWin('Pesan', 'chat', 620, 420);
  const box = el('div', 'smspage'); win.body.append(box);
  let addr = null, picking = false;
  const chosen = new Set();
  const perm = () => el('div', 'empty', 'Butuh izin SMS untuk membaca dan mengirim pesan. ',
    btn('primary', () => native('smsAsk').catch(() => {}), 'Izinkan SMS'));
  const paintList = async () => {
    addr = null;
    box.replaceChildren(el('div', 'empty', 'Memuat…'));
    let list;
    try { list = await native('smsList'); } catch (e) { box.replaceChildren(perm()); return; }
    list = Array.isArray(list) ? list : [];
    const head = [el('b', '', picking ? tf('{0} dipilih', chosen.size) : 'Percakapan')];
    if (picking) {
      head.push(
        btn('', () => { for (const x of list) chosen.add(x.address); paintList(); }, 'Pilih semua'),
        btn('', () => { chosen.clear(); paintList(); }, 'Batal'),
        btn('danger', () => {
          if (!chosen.size) return toast('Belum ada yang dipilih');
          ask(tf('Hapus {0} percakapan SMS?', chosen.size), null, async () => {
            try {
              const n = await native('smsDelete', {addresses: [...chosen]});
              toast(tf('{0} pesan dihapus', n));
              picking = false; chosen.clear(); paintList();
            } catch (e) { toast('Gagal menghapus: ' + e.message); }
          });
        }, 'Hapus'));
    } else {
      head.push(btn('', () => { picking = true; chosen.clear(); paintList(); }, 'Bersihkan'),
        btn('', () => { ask('Nomor tujuan', '', num => { const q = String(num || '').replace(/[^0-9+]/g, ''); if (q) paintThread(q); }); }, '+ Baru'));
    }
    box.replaceChildren(
      el('div', 'smstop', ...head),
      el('div', 'smsconv', ...(list.length ? list.map(x => {
        const on = chosen.has(x.address);
        return btn('smsrow' + (picking && on ? ' sel' : ''), () => {
          if (picking) { on ? chosen.delete(x.address) : chosen.add(x.address); paintList(); }
          else paintThread(x.address);
        }, ...(picking ? [el('i', 'smsck', on ? '✓' : '')] : []),
          el('div', 'sys', String(x.address || '?').slice(-2)),
          el('div', 'smstxt', el('b', '', raw(x.address || '?')), el('span', '', raw(x.body || ''))),
          el('em', '', nAgo(x.date)));
      }) : [el('div', 'empty', 'Tidak ada pesan')])),
      ...(picking ? [el('div', 'note', 'Android hanya mengizinkan aplikasi Pesan bawaan menghapus SMS. Kalau ditolak, hapus dari aplikasi Pesan.')] : []));
  };
  const paintThread = async address => {
    addr = address;
    box.replaceChildren(el('div', 'empty', 'Memuat…'));
    let msgs;
    try { msgs = await native('smsThread', {address}); } catch (e) { box.replaceChildren(perm()); return; }
    msgs = Array.isArray(msgs) ? msgs : [];
    const list = el('div', 'smsmsgs', ...msgs.map(m => el('div', 'smsmsg' + (m.out ? ' me' : ''),
      el('span', '', raw(m.body || '')), el('em', '', fmtDate(new Date(m.date)) + ' ' + fmtTime(new Date(m.date))))));
    const input = el('input'); input.placeholder = 'Balas…';
    const send = async () => {
      const text = input.value.trim(); if (!text) return;
      input.value = '';
      try { await native('smsSend', {to: address, s: text}); paintThread(address); }
      catch (e) { toast('Gagal mengirim: ' + e.message); }
    };
    input.onkeydown = e => { if (e.key === 'Enter') send(); };
    box.replaceChildren(
      el('div', 'smstop', btn('', paintList, '‹'), el('b', '', raw(address))),
      list,
      el('div', 'smsinput', input, btn('primary', send, 'Kirim')));
    list.scrollTop = list.scrollHeight;
  };
  win.refresh = () => { if (addr) paintThread(addr); else paintList(); };
  paintList();
  win.onClose = () => { if (smsWin === win) smsWin = null; };
}

/* ---------- kartu panggilan masuk ---------- */
let callEl = null;
window.onCall = (state, num) => {
  if (state !== 1) { if (callEl) { callEl.remove(); callEl = null; } return; }
  const who = num || t('Nomor tersembunyi');
  if (callEl) { callEl.querySelector('.callwho span').textContent = who; return; }
  const card = el('div', 'callcard',
    el('div', 'sys', '📞'),
    el('div', 'callwho', el('b', '', 'Panggilan masuk'), el('span', '', who)),
    el('div', 'callacts',
      btn('decline', async () => { let r = 'gagal'; try { r = await native('callEnd'); } catch (e) {} if (r === 'izin') { toast('Izin telepon belum ada, membuka aplikasi telepon'); native('openDialer').catch(() => {}); } },
        'Tolak'),
      btn('accept', async () => { let r = 'gagal'; try { r = await native('callAnswer'); } catch (e) {} if (r === 'izin') { toast('Izin telepon belum ada, membuka aplikasi telepon'); native('openDialer').catch(() => {}); } },
        'Jawab')));
  document.body.append(card); callEl = card;
};
window.onPhonePerm = ok => { toast(ok ? 'Izin telepon & SMS diberikan' : 'Izin telepon & SMS ditolak'); };

/* ---------- mulai ---------- */
window.onHomeKey = () => { if (window.lockShown && lockShown()) return; if (updPending && $('#upd-block') && $('#upd-block').classList.contains('show')) return; $('#modal').style.display = 'none'; panels(); for (const w of wins) if (w.space === space) w.min = true; layout(); };
window.onBackKey = () => {
  if (screenIsOff || window.lockShown && lockShown()) return;
  if (updPending && $('#upd-block') && $('#upd-block').classList.contains('show')) return; // wajib update: jangan bisa keluar
  if ($('#modal').style.display === 'flex') $('#modal').style.display = 'none';
  else if ($('#menu').style.display === 'block') $('#menu').style.display = 'none';
  else if (document.querySelector('.panel.show')) panels();
  else if (topWin()) {
    const w = topWin(), ww = webWins.find(x => x.win === w && x.active !== false);
    if (ww) native('webWinBack', {id: ww.id}); else { w.min = true; layout(); }
  }
};
window.onResumeApp = () => { setTimeout(dwClamp, 400); setTimeout(dwClamp, 1200); native('updInfo', {}).then(u => { if (u && u.tag) onUpdate(u.tag, u.notes, u.apk); }, () => {}); window.lockBgRetry && lockBgRetry(); touchAct(); idleCheck(); idleApply(); refreshStatus().then(askA11y); wallpaper(); if (apps.length) refreshAll(); };
async function refreshAll() {
  apps = [...(await run('apps')), ...webEntries(), ].sort((a, b) => a.name.localeCompare(b.name));
  if (!pins || !pins.length && !store.get('pins', null)) pins = await run('defaults');
  await refreshStatus(); drawDesk(); drawBar(); refreshFiles();
}
(async () => {
  applyStatic(); theme(); nDraw(); drawDW(); setInterval(dwTick, 15000); tick(); setInterval(tick, 5000); setInterval(refreshStatus, 30000);
  roots = await run('roots');
  { const w = store.get('media', ''); if (w && !w.includes('/files/wall/')) native('saveWall', {path: w}).then(p => { if (store.get('media', '') === w) { store.set('media', p); wallpaper(true); } }).catch(() => {}); }  // pindahkan wallpaper lama ke dalam APK (di latar belakang: optimasi file besar bisa lama)
  seedWebApps();
  await refreshAll();
  idleApply(); cursorApply(false);
  wallpaper();
  if (!stat.access) ask('Izinkan akses semua file agar File Explorer berfungsi?', null, () => run('askStorage'));
  else askA11y();
  // Cek update saat halaman siap. Menutup kasus di mana hasil pengecekan native datang
  // lebih awal dari WebView sehingga panggilan window.onUpdate sebelumnya terlewat.
  native('updInfo', {}).then(u => { if (u && u.tag) onUpdate(u.tag, u.notes, u.apk); }, () => {});
})();
