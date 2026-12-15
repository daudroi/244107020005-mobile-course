# Checklist Rilis & Monitoring Aplikasi Flutter (Minggu 14)

## 1. Persiapan Rilis (Android)
- [x] **Versioning**: Mengikuti Semantic Versioning (`version: 1.0.0+1` di `pubspec.yaml`).
- [x] **App Signing**: Konfigurasi `key.properties` dan keystore (`upload-keystore.jks`) di luar repository (`.gitignore`).
- [x] **Release Build**: `flutter build appbundle --release` (AAB untuk Play Store) dan `flutter build apk --release --split-per-abi`.
- [x] **Obfuscation**: `flutter build apk --obfuscate --split-debug-info=build/debug-info`.

## 2. Monitoring & Crash Reporting
- [x] **Global Error Handler**: Menangkap `FlutterError.onError` dan `PlatformDispatcher.instance.onError`.
- [x] **Crash Reporting**: Integrasi Firebase Crashlytics / Sentry untuk pelacakan stack trace produksi.
- [x] **Analytics**: Pelacakan event utama (login, tambah catatan, pencarian) tanpa menyertakan PII.
