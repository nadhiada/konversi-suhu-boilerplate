# Konversi Suhu Boilerplate

Project Flutter ini adalah hasil penggabungan fitur "Konversi Suhu" ke dalam kerangka boilerplate Flutter yang sudah ada.

## Ringkasan

Aplikasi ini menyediakan:
- Login email/password menggunakan Firebase Authentication
- Layar konversi suhu dengan input nilai dan satuan
- Hasil konversi otomatis ke Celsius, Fahrenheit, Kelvin, dan Reamur
- Struktur aplikasi yang mengikuti boilerplate dengan pemisahan `data`, `presentation`, `domain`, dan `utils`

## Fitur Utama

- Login user dengan Firebase
- Konversi suhu antar satuan
- Provider untuk state management
- Route navigasi dengan `Routes.routes`
- Firebase terkonfigurasi melalui `lib/firebase_options.dart`

## Struktur Project

```
lib/
+- main.dart
+- firebase_options.dart
+- constants/
+- core/
+- data/
¦  +- repository/
¦  +- services/
¦  +- sharedpref/
+- di/
+- domain/
+- presentation/
¦  +- home/
¦  ¦  +- home.dart
¦  ¦  +- temperature_provider.dart
¦  +- login/
¦  ¦  +- login.dart
¦  +- my_app.dart
+- utils/
   +- routes/routes.dart
```

## Cara Menjalankan

1. Pastikan Flutter sudah terinstal dan dapat dijalankan.
2. Jalankan dependencies:

```bash
flutter pub get
```

3. Jalankan aplikasi:

```bash
flutter run
```

Untuk menargetkan web, gunakan:

```bash
flutter run -d chrome
```

## Firebase

Aplikasi ini menggunakan Firebase untuk autentikasi. Pastikan file konfigurasinya sudah tepat:

- `lib/firebase_options.dart`
- `android/app/google-services.json`

Konfigurasi default saat ini menunjuk ke project Firebase `konversi-suhu-290df`.

## Login dan Navigasi

- Login langsung menuju `Routes.home` setelah berhasil autentikasi.
- `HomeScreen` berisi UI konversi suhu.

## Notes

- Jangan commit kredensial Firebase sensitif ke repositori publik.
- Untuk web, lengkapi `web` config di `lib/firebase_options.dart` jika belum terpasang.

## Kontak

Jika ada pertanyaan atau butuh bantuan integrasi, bisa update README atau komentar di repo.
