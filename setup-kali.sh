#!/bin/sh
# Jalankan sekali di dalam proot Kali (sebagai root).
set -e
apt update
apt install -y default-jdk-headless apktool aapt apksigner zipalign unzip wget
# Gradle dari apt terlalu tua untuk JDK baru, jadi ambil rilis resmi
V=8.14.3
cd /tmp
wget -c https://services.gradle.org/distributions/gradle-$V-bin.zip
wget -O gradle.sha256 https://services.gradle.org/distributions/gradle-$V-bin.zip.sha256
echo "$(cat gradle.sha256)  gradle-$V-bin.zip" | sha256sum -c
unzip -qo gradle-$V-bin.zip -d /opt
ln -sf /opt/gradle-$V/bin/gradle /usr/local/bin/gradle
gradle --version
