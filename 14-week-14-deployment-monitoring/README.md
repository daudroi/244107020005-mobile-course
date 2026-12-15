# Praktikum 14 - Deployment & Monitoring

Folder ini berisi dokumentasi persiapan rilis produksi (**App Signing, Versioning, Build AAB/APK, Obfuscation**) serta strategi **Monitoring & Crash Reporting** pada aplikasi Flutter.

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 14 - Deployment & Monitoring |

---

## Ringkasan Materi & Implementasi

- **Release Checklist**: [docs/release-checklist.md](docs/release-checklist.md)
- **Release Report**: [docs/release-report.md](docs/release-report.md)
- **Telemetry & Error Reporting**: `lib/error_reporter.dart` (`ErrorReporter` & `AnalyticsTracker` dengan redaksi PII otomatis).
- **Versioning**: `MAJOR.MINOR.PATCH+BUILD_NUMBER`
- **Security**: `key.properties` dan `*.jks` dikecualikan dari Git melalui `.gitignore`.

---

## Cara Menjalankan & Bukti Mesin Hijau

```bash
cd 14-week-14-deployment-monitoring
flutter pub get
flutter analyze --no-pub
# -> No issues found!
flutter test --no-pub
# -> All tests passed!
flutter run
```

---

## Refleksi

1. **Bukti yang diperlukan sebelum memperluas distribusi beta**: Persentase *crash-free sessions* tinggi, tidak ada crash fatal pada alur utama, hasil `flutter analyze` & `flutter test` hijau, serta laporan tester internal terverifikasi.
2. **Keputusan menahan atau melanjutkan rilis**: Rilis ditahan jika ditemukan bug kritis pada alur inti, kebocoran data sensitif di log, atau regresi performa; dilanjutkan bertahap jika hanya ada temuan minor non-blokir.
3. **Data yang tidak perlu dikirim ke layanan monitoring**: Token autentikasi, password, NIK, nomor telepon, alamat, email pribadi, dan isi payload formulir sensitif.

---

## Dokumentasi Screenshot

### 1. Tampilan Aplikasi Release & Crash Monitoring
<p align="center">
  <img src="screenshots/monitoring_app_ui.png" alt="Monitoring App UI" width="320">
</p>

### 2. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/release_monitoring.png" alt="Release & Monitoring" width="520">
</p>
