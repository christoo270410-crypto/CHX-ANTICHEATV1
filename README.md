# CHX ANTICHEAT V1

Project Android native (Kotlin) untuk:
- Memeriksa indikator root umum dan jejak Magisk, KernelSU, serta APatch.
- Mendeteksi paket Free Fire (`com.dts.freefireth`) dan Free Fire MAX (`com.dts.freefiremax`).
- Membuat baseline SHA-256 sertifikat APK pada pemindaian pertama, lalu memberi peringatan jika sertifikat berubah.
- Menghitung estimasi durasi layar interaktif hari ini melalui Usage Access.

## Build APK (Windows)
Persyaratan: Android Studio dengan Android SDK Platform 35, JDK 17 atau lebih baru, dan koneksi internet untuk unduhan Gradle/dependensi.

1. Ekstrak ZIP project ini.
2. Buka folder `CHX_ANTICHEAT_V1` di Android Studio, atau buka Command Prompt di folder tersebut.
3. Jalankan `gradlew.bat assembleDebug`. Script akan mengunduh Gradle 8.9 resmi ke folder `.gradle` pengguna jika belum tersedia.
4. APK debug akan muncul di `app\build\outputs\apk\debug\app-debug.apk`.

Untuk Linux/macOS jalankan `./gradlew assembleDebug`.

Catatan wrapper: paket ini memakai script bootstrap `gradlew.bat`/`gradlew` yang mengambil distribusi Gradle 8.9 langsung dari server resmi. File `gradle-wrapper.properties` disertakan. Binary standar `gradle-wrapper.jar` tidak disertakan; script bootstrap tidak memerlukannya. Jika ingin memakai tombol Gradle Sync Android Studio tanpa bootstrap, buat wrapper standar dari instalasi Gradle dengan `gradle wrapper --gradle-version 8.9`.

## Batasan penting
- Project ini adalah checker heuristik, bukan anti-cheat tingkat kernel/server.
- Android membatasi akses aplikasi terhadap partisi dan aplikasi lain. Temporary root yang menyembunyikan jejak dapat lolos.
- Aplikasi tidak dapat mengetahui bahwa game pernah dimodifikasi sebelum CHX membuat baseline atau tanpa hash/sertifikat resmi pembanding yang tervalidasi.
- Baseline lokal hanya mendeteksi perubahan sertifikat sejak pemindaian pertama. Hapus data aplikasi akan menghapus baseline.
- Sumber pemasangan ditampilkan sebagai informasi, bukan bukti mutlak APK resmi.
- Waktu layar membutuhkan pengguna mengaktifkan Usage Access di Settings. Hasil dihitung dari event layar interaktif/non-interaktif sejak tengah malam.
- `QUERY_ALL_PACKAGES` dipakai agar pemeriksaan paket game dan root manager dapat dilakukan; distribusi Google Play mungkin memerlukan justifikasi kebijakan.
