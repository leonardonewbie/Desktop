# Catatan Riwayat — Desktop Launcher (id.desk.launcher)

## ⚠️ Aturan wajib untuk AI / siapa pun yang mengubah kode
1. Baca file ini dulu sebelum menyentuh kode.
2. Semua yang tercatat di sini **sudah ada dan sudah diterapkan**. Jangan diubah, dihapus, atau ditulis ulang diam-diam.
3. Kalau permintaan menyentuh fitur yang tercatat, **berhenti dan tanya dulu**:
   > "Fitur **<nama>** sudah ada dan sudah diterapkan (versi <x>). Mau direvisi? (ya / tidak)"
   Sebutkan apa yang akan berubah dan risikonya, lalu **tunggu jawaban**. Tanpa "ya", jangan diubah.
4. Perbaikan bug juga mengikuti aturan 3. Jangan ikut merapikan hal yang tidak diminta.
5. Setiap perubahan: naikkan `versionCode` & `versionName` di `apktool.yml` dan tambah catatan di bawah.
6. Jangan menulis "sudah dites" kalau belum dicoba di HP.

## ⚠️ Jebakan yang pernah terjadi (baca sebelum mengubah wallpaper / kunci layar)
- **Video wallpaper diputar native** (`WallPlayer`), bukan oleh halaman. Perintahnya `wallVideo` membawa nomor `seq`; `MainActivity$3` **diam-diam mengabaikan** nomor yang lebih kecil dari yang terakhir, tapi tetap membalas "ok".
- `web.reload()` (Restart launcher, `bootReplay`) mengulang JavaScript **tanpa** mengulang Activity. Variabel JS yang harus selaras dengan Java tidak boleh mulai dari nol (lihat `wallSeq`).
- Video native ada **di belakang** WebView. Selama `html.nwall`, `html` dan `body` harus transparan. `theme()` memasang gambar bawaan sebagai style inline, jadi aturan CSS-nya wajib `!important`.
- Kunci layar memakai `lockMedia`; kalau kosong, memang ikut `media` (wallpaper desktop). Itu disengaja.
- Video kunci layar tidak bisa dites di browser desktop (tidak ada pemutar native); harus dicoba di HP.

## Riwayat

### 1.247
- **Akar masalah** video wallpaper tidak tampil (desktop & kunci layar): kalau pernah memilih gambar bawaan, lalu memilih video, `theme()` tetap menempel gambar itu di `body` dan menutupi video. Kunci layar jadi terlihat ikut gambar desktop. `assets/style.css`. 1.246 saja **tidak** memperbaikinya (dilaporkan pemilik). Dicek di browser, **belum dites di HP.**

### 1.246
- Perbaikan (diminta pemilik): setelah launcher di-Restart, video wallpaper kunci layar tidak tampil dan malah ikut video desktop. Sebab: `wallSeq` kembali ke 0 sehingga semua perintah ganti video ditolak Android. Sekarang disimpan di `sessionStorage`. Hanya `assets/app.js`. Disimulasikan dengan jembatan tiruan, **belum dites di HP.**

### 1.244
- **Pengirim OTP dihapus total** (atas permintaan): `assets/otp.js`, `assets/otp.sh` dihapus; baris 6 Data Tambahan, ikon desktop, entri menu, dan kunci render di `data.js`/`app.js` dibuang. `otp.sh` dikeluarkan dari `ENCRYPTED` (`build.gradle`) dan `ENCRYPTED_CORE`; pengecekan `otp.js`/`otp.sh` di `serve()` (`Bridge.smali`) juga dibuang. **Belum dites di HP.**

### 1.236
- Browser: tombol ✕ di kolom alamat; tab baru saat ketuk tautan ke situs lain (bisa dimatikan di Pengaturan browser; redirect otomatis tetap di tab yang sama); Mode desktop juga menyamakan platform/sentuh/userAgentData. `app.js`, `style.css`, `MainActivity$21$3.smali`. **Belum dites di HP.**

### 1.235
- Rekam **Vertikal**: kembali ke cara 1.225 (kanvas landscape + rotasi 90°): video tegak, layar penuh tampil miring, launcher tidak berputar. Ini bentuk yang DIMAKSUD pemilik (contoh REC_20261227_184714.mp4). Jangan diganti ke bar hitam/crop/putar layar. `ScreenRec.smali`. **Belum dites di HP.**
- Pemilik mengonfirmasi perbaikan lain (termasuk pemutar 1.234) sudah normal.

### 1.234
- Pemutar video/audio: perbaikan 0:00 / tidak mau putar (rekaman layar & video yang indeksnya di akhir berkas). Sebab: berkas digeser dua kali saat permintaan Range. `Bridge.smali` (raw). **Belum dites di HP.**
- Rekam Vertikal: putar-layar dari 1.233 **dibatalkan** atas permintaan pemilik; layar tetap landscape.

### 1.233
- File Explorer: di "Komputer Ini"/Sampah, menu Folder baru, Berkas teks baru, dan Tempel tidak ditawarkan lagi (tadinya gagal ENOENT). `app.js`.
- Rekam layar **Vertikal**: layar launcher diputar tegak selama merekam lalu dikembalikan; isi video jadi penuh, bukan strip landscape dengan bar hitam. Diminta pemilik. `app.js`. **Belum dites di HP.**

### 1.232
- Perbaikan: v1.231 rusak (desktop & taskbar kosong) karena sebagian `app.js` terhapus saat revisi menu Suara. Isinya dipulihkan. **Jangan pakai 1.231.** Dites di browser desktop, belum di HP.
- Catatan untuk AI: sebelum menyerahkan, bandingkan baris yang terhapus dan jalankan `assets/index.html` di browser, cek error console. `node --check` saja tidak cukup.

### 1.231
- Panel cepat > Suara: dua menu, **Nada dering** dan **Suara human**, masing-masing punya sakelar & volume per suara sendiri. Disetujui pemilik.
- Slider di menu Suara hanya berubah kalau digeser mendatar (tidak ikut berubah saat scroll). `app.js`, `style.css`.
- 13 suara orang kiriman pemilik dipasang di `assets/suara_orang/`. **Belum dites di HP.**

### 1.230
- `buat-suara.sh`: membuat 13 suara orang lewat TTS 9Router ke `assets/suara_orang/` (tidak menimpa `plug.wav` & `limit.wav`). Diminta pemilik. Suara baru otomatis dipakai setelah build. API key tidak disimpan di proyek.

### 1.229
- Suara saat charger dicolok: `suara_orang/plug.wav` (audio kiriman pemilik, "pas di cas"), lalu nada. Diminta pemilik.
- Suara batas baterai pindah nama ke `suara_orang/limit.wav` (isi & perilaku sama). `ChargeGuard.smali`, `app.js`. **Belum dites di HP.**

### 1.228
- Pengaman charger: saat baterai mencapai batas, suara orang (`plug.wav`) dulu, lalu nada alarm berulang. Saat charger baru dicolok hanya nada biasa (tanpa suara orang). Disetujui pemilik. `ChargeGuard.smali`, `app.js`. **Belum dites di HP.**

### 1.227
- Widget Pemutar media: listener notifikasi disambungkan ulang otomatis kalau putus (thumbnail/judul kosong). `MediaListener.smali`, `Bridge.smali`. **Belum dites di HP.**
- Tambah file `Catatan Riwayat.md`.

### 1.226
- Rekam layar **Vertikal** menghasilkan video berukuran tegak (layar landscape tampil dengan bar hitam atas-bawah). `ScreenRec.smali`. Dites: jalan.

### 1.225
- Rekam layar tidak lagi "Rekaman dibatalkan": coba resolusi penuh → 1920 → 1280, `start()` sebelum VirtualDisplay, error asli ditampilkan ("Rekam gagal: …"). `ScreenRec.smali`. Dites: jalan.

### 1.224
- Pengguna online: ikon 👨‍💻 + jumlah di taskbar; ❌ kalau server tidak bisa dihubungi; tahan ikon untuk mati/nyala; status anonim. `nr.js`, `index.html` (CSP), `style.css`. Dites: jalan.
- Server: `https://launcher-online.galirusdesktop.workers.dev` (Cloudflare Worker, proyek `launcher-online`).

### 1.223
- 9Router: Deteksi / Salin key membaca `~/.9router/db/data.sqlite` langsung; terminal hanya untuk menyalakan/mematikan server. `nr.js`, `NrKeys.smali`, `Bridge.smali`. **Belum dikonfirmasi di HP.**

### 1.222 dan sebelumnya
Sudah ada sebelum catatan ini dibuat, jadi tidak dirinci per versi. Semuanya juga kena aturan di atas, termasuk:
desktop & ikon, taskbar & menu Mulai, widget (termasuk Pemutar media: thumbnail/ikon, judul, artis, durasi, tombol kontrol),
Setelan & personalisasi, File Explorer, Terminal Kali, 9Router, ADB, Data Tambahan, Pembersih, rekam & tangkap layar,
kunci layar, cadangan & restore, pembaruan aplikasi.

## v1.237
- Admin Panel (ZIP -> npm install -> build -> jalan) dan Cloudflared Tunnel: assets/panel.js. Sesi shell Kali id >= 9000.

### 1.245
- **Seret & lepas dari File Explorer ke ikon aplikasi mana pun** (desktop, taskbar, menu Mulai/pencarian): melepas berkas di atas ikon aplikasi langsung membuka file itu di aplikasi tersebut lewat Intent SEND bertarget (`setPackage`), tanpa kotak dialog pemilih "Buka dengan". `assets/app.js` (deteksi target `[data-pkg]` di `startFileDrag`, `data-pkg` di ikon taskbar), `Bridge.smali` (`openWithPkg`: ACTION_SEND / SEND_MULTIPLE). **Belum dites di HP.**
