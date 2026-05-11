# QuranKu

QuranKu adalah aplikasi Flutter untuk membantu aktivitas ibadah harian. Aplikasi ini menyediakan bacaan Al-Qur'an, jadwal shalat berbasis lokasi, arah qiblat, tasbih digital, doa harian, Asmaul Husna, kalkulator zakat, target khatam, kalender Hijriah, Hadits Arbain, dan tuntunan shalat.

## Fitur

- Dashboard ibadah harian dengan salam, jam berjalan, lokasi, countdown menuju waktu shalat berikutnya, dan akses cepat ke fitur utama.
- Bacaan Al-Qur'an dari API eQuran.id, lengkap dengan daftar 114 surah, detail ayat, terjemahan, transliterasi, dan informasi surah.
- Pencarian surah serta navigasi berdasarkan Surah, Juz, dan Halaman mushaf.
- Audio murottal dengan pilihan qari dari data eQuran.id.
- Bookmark ayat dan lanjut baca terakhir, disimpan secara lokal di perangkat.
- Jadwal shalat bulanan berdasarkan provinsi dan kabupaten/kota.
- Deteksi lokasi menggunakan GPS, reverse geocoding Nominatim, lalu pencocokan ke data wilayah eQuran.id.
- Checklist shalat harian dan target ibadah harian yang reset berdasarkan tanggal.
- Arah qiblat menggunakan sensor kompas perangkat.
- Tasbih digital dengan penghitung dan reset.
- Doa sehari-hari, Asmaul Husna, Hadits Arbain, dan tuntunan shalat.
- Kalkulator zakat maal dan zakat fitrah.
- Khatam tracker untuk membuat target hari, menghitung progres halaman, dan update progres bacaan.
- Kalender Hijriah dengan informasi hari penting dan puasa sunnah.
- Notifikasi adzan terjadwal menggunakan `flutter_local_notifications`.

## Teknologi

- Flutter dan Dart
- Riverpod / Flutter Riverpod untuk state management
- Dio dan HTTP untuk komunikasi API
- Shared Preferences untuk penyimpanan lokal
- just_audio untuk pemutaran audio
- geolocator dan flutter_qiblah untuk lokasi dan arah qiblat
- flutter_local_notifications dan timezone untuk pengingat waktu shalat
- google_fonts, shimmer, cached_network_image, intl, dan percent_indicator untuk UI pendukung

## Sumber Data

- Data Al-Qur'an dan jadwal shalat: `https://equran.id/api/v2`
- Reverse geocoding lokasi: Nominatim OpenStreetMap

## Prasyarat

Pastikan perangkat pengembangan sudah memiliki:

- Flutter SDK yang kompatibel dengan Dart SDK `^3.11.5`
- Android Studio atau Android SDK untuk menjalankan aplikasi Android
- Xcode untuk menjalankan aplikasi iOS di macOS
- Git
- Emulator Android, simulator iOS, atau perangkat fisik

Periksa instalasi Flutter:

```bash
flutter doctor
```

## Instalasi

1. Clone repository.

```bash
git clone <url-repository>
cd quranku
```

Jika project sudah ada di mesin lokal, masuk ke folder project:

```bash
cd /Users/fahrin/project/apps/quranku
```

2. Ambil dependency Flutter.

```bash
flutter pub get
```

3. Jalankan aplikasi.

```bash
flutter run
```

Untuk memilih target device tertentu:

```bash
flutter devices
flutter run -d <device-id>
```

## Build

Build APK debug:

```bash
flutter build apk --debug
```

Build APK release:

```bash
flutter build apk --release
```

Build iOS release:

```bash
flutter build ios --release
```

Untuk distribusi Android release, pastikan konfigurasi signing sudah ditambahkan sesuai kebutuhan project.

## Konfigurasi Izin Native

Aplikasi membutuhkan internet, lokasi, sensor kompas, dan notifikasi. Untuk build release, pastikan izin native sudah sesuai.

Android:

- `android.permission.INTERNET`
- `android.permission.ACCESS_FINE_LOCATION` atau `android.permission.ACCESS_COARSE_LOCATION`
- `android.permission.POST_NOTIFICATIONS` untuk Android 13+
- izin alarm/notifikasi yang dibutuhkan oleh `flutter_local_notifications` jika memakai exact alarm

iOS:

- `NSLocationWhenInUseUsageDescription`
- izin notifikasi melalui konfigurasi `flutter_local_notifications`

Jika memakai suara adzan kustom, siapkan file berikut:

- Android: `android/app/src/main/res/raw/adzan.mp3`
- iOS: `adzan.caf` di project Runner

## Struktur Project

```text
lib/
  core/
    constants/        Konstanta API
    theme/            Tema dan warna aplikasi
  data/
    models/           Model data
    services/         Service API, lokasi, audio, notifikasi, dan storage
    sources/mock/     Data lokal/mock
  presentation/
    screens/          Halaman aplikasi
    widgets/          Komponen UI reusable
  providers/          Riverpod providers dan state notifier
```

## Testing

Jalankan test Flutter:

```bash
flutter test
```

Jalankan analisis statis:

```bash
flutter analyze
```

## Troubleshooting

- Jika jadwal shalat gagal dimuat, pastikan perangkat terhubung internet dan API eQuran.id bisa diakses.
- Jika lokasi tidak terdeteksi, pastikan GPS aktif dan izin lokasi diberikan.
- Jika arah qiblat tidak bergerak, pastikan perangkat memiliki sensor kompas dan lakukan kalibrasi kompas.
- Jika audio tidak berjalan, periksa koneksi internet karena sumber audio berasal dari API.
- Jika notifikasi adzan tidak muncul, periksa izin notifikasi perangkat dan konfigurasi native untuk Android/iOS.
