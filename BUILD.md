> **Sebelum mengubah kode, baca `Catatan Riwayat.md`.**

# Build di proot Kali

    sh setup-kali.sh                      # sekali saja
    cp signing.properties.example signing.properties   # lalu isi
    gradle                                # hasil: build/outputs/DesktopLauncher.apk

- Edit `assets/app.js` / `assets/index.html`; file `.enc` dibuat otomatis saat build.
- Naikkan `versionCode` di apktool.yml sebelum rilis update.
- Jangan bagikan signing.properties dan keystore.
- Error "attribute android:... not found": framework apktool terlalu lama.
  Jalankan `apktool if /path/android-34/android.jar` lalu build ulang.
