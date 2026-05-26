# Konversi Suhu Boilerplate

Project Flutter ini adalah hasil penggabungan fitur "Konversi Suhu" ke dalam kerangka boilerplate Flutter yang sudah ada.

## Tampilan
### Tampilan Login
<img width="196" height="393" alt="Screenshot 2026-05-22 215508" src="https://github.com/user-attachments/assets/4f89bd8c-6448-4401-93aa-753e42e689f1" />

### Tampilan Halaman Konversi Suhu
<img width="194" height="397" alt="Screenshot 2026-05-22 215833" src="https://github.com/user-attachments/assets/1c5d895d-a4ae-4247-ad2c-8ab8ef0fbc4d" />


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

## Kesimpulan

Project Konversi Suhu Boilerplate berhasil menggabungkan fitur konversi suhu dengan struktur boilerplate Flutter yang terorganisir dan modern, sehingga aplikasi menjadi lebih mudah dikembangkan dan dipelihara. Aplikasi ini mendukung autentikasi pengguna menggunakan Firebase Authentication, konversi suhu otomatis ke berbagai satuan, serta pengelolaan state menggunakan Provider. Dengan penerapan arsitektur yang terpisah antara data, domain, presentation, dan utils, project ini dapat menjadi dasar yang baik untuk pengembangan aplikasi Flutter yang lebih kompleks dan scalable di masa depan.

