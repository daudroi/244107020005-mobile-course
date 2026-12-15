# Laporan Kandidat Rilis & Monitoring Beta (Minggu 14)

## 1. Identitas Kandidat Rilis

- **Versi / Build Number**: `1.0.0+1` (kandidat berikutnya: `1.1.0+2`)
- **Target Artefak**: Android App Bundle (`app-release.aab`) & APK (`app-release.apk`) via pipeline CI `.github/workflows/ci.yml`
- **Pemeriksaan Lokal**:
  - `flutter analyze --no-pub`: **No issues found!**
  - `flutter test --no-pub`: **All tests passed!** (`ErrorReporter` + `AnalyticsTracker` + UI `MonitoringPage`)

---

## 2. Distribusi & Keterbatasan Akses Layanan

- **Track Target**: Google Play Internal Testing / Firebase App Distribution.
- **Demonstrasi Alternatif & Keterbatasan**: Karena akun Google Play Console berbayar dan project Firebase produksi tidak tersedia pada environment lokal ini, proses distribusi dan telemetri didemonstrasikan melalui:
  1. Build artefak otomatis (`.aab` & `.apk`) pada workflow CI GitHub Actions.
  2. Abstraksi `ErrorReporter` (pola `FirebaseCrashlytics.recordError`) dan `AnalyticsTracker` (event non-sensitif `beta_feedback_sent` dengan redaksi otomatis field `email`, `token`, `password`, `nik`, `phone`).
  3. Verifikasi unit & widget test tanpa mengarang bukti tangkapan layar dashboard eksternal.

---

## 3. Temuan, Dampak, Keputusan & Langkah Berikutnya

| Aspek | Ringkasan |
|---|---|
| **Temuan** | Potensi kebocoran PII jika parameter event Analytics dikirim mentah tanpa filter. |
| **Dampak** | Risiko pelanggaran privasi pengguna pada log/telemetry beta. |
| **Keputusan** | **Lanjutkan persiapan rilis internal** dengan `AnalyticsTracker` yang menyamarkan field sensitif secara default. |
| **Langkah Berikutnya** | Menghubungkan `flutterfire configure` pada akun Firebase resmi tim saat rilis beta diaktifkan dan memverifikasi crash non-fatal di perangkat uji. |

---

## 4. Penggunaan AI & Konteks Log yang Disamarkan

- **Konteks Log yang Disamarkan**: Sebelum menganalisis stack trace atau log dengan AI, field `email`, `token`, `password`, `nik`, dan `phone` diganti menjadi `[REDACTED]`.
- **Verifikasi Saran AI**: Setiap saran perbaikan dari AI diverifikasi dengan unit test (`test/error_reporter_test.dart`) dan `flutter analyze`.
