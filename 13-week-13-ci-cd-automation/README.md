# Praktikum 13 - CI/CD Automation

Folder ini berisi dokumentasi otomasi **Continuous Integration & Continuous Deployment (CI/CD)** menggunakan **GitHub Actions** untuk memastikan setiap perubahan kode teruji, terformat, dan dapat di-build menjadi artefak APK secara otomatis.

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 13 - CI/CD Automation |

---

## Pipeline CI/CD (`.github/workflows/ci.yml`)

1. **Trigger, Permission & Concurrency**:
   - Trigger: `push` dan `pull_request` ke `main` / `develop`, serta `workflow_dispatch`.
   - `permissions: contents: read` (prinsip least privilege) dan `concurrency` dengan `cancel-in-progress: true`.
2. **Job `verify`**:
   - Langkah: `flutter pub get` -> `dart format --output=none --set-exit-if-changed .` -> `flutter analyze --fatal-infos` -> `flutter test --coverage`.
   - Menggunakan `cache: true` pada `subosito/flutter-action@v2` untuk mempercepat build.
3. **Job `build-android`** (`needs: verify`):
   - Menjalankan `flutter build apk --release` dan `flutter build appbundle --release` hanya jika `verify` hijau.
   - Mengunggah artefak `app-release.apk` dan `app-release.aab` via `actions/upload-artifact@v4` (`retention-days: 7`).

---

## Versioning, Pemeriksaan & Risiko Keamanan

- **Versi Saat Ini & Berikutnya**: `1.0.0+1` -> kandidat rilis berikutnya `1.1.0+2` (tag `v1.1.0`, menaikkan build number untuk setiap unggahan baru).
- **Bukti Pemeriksaan Lokal**:
  ```bash
  cd 13-week-13-ci-cd-automation
  flutter analyze --no-pub   # No issues found!
  flutter test --no-pub      # 00:03 +2: All tests passed!
  ```
- **Risiko Keamanan yang Masih Perlu Ditangani**:
  - Signing keystore produksi belum disuntikkan ke pipeline; harus disimpan di GitHub Actions Secrets dan hanya dipakai pada workflow rilis yang dibatasi (bukan `pull_request` dari fork).
  - Nilai `--dart-define` ikut terkompilasi ke binary klien sehingga tidak boleh digunakan untuk menyimpan secret sensitif.

---

## Refleksi

1. **Masalah yang ditemukan otomatis sebelum merge**: Ketidaksesuaian format Dart (`dart format`), warning/info statis (`flutter analyze --fatal-infos`), dan regresi unit/widget test.
2. **Informasi yang dibutuhkan untuk menyelidiki build gagal**: Log step yang gagal di tab GitHub Actions, hash commit, versi Flutter/Dart runner, dan output stack trace test/analyzer.
3. **Bagian yang masih perlu pemeriksaan manual sebelum rilis**: Verifikasi signing keystore produksi, izin aplikasi di `AndroidManifest.xml`, serta uji perangkat/emulator nyata pada kandidat build.

---

## Dokumentasi Screenshot

### 1. Tampilan Aplikasi CI/CD Pipeline Status
<p align="center">
  <img src="screenshots/ci_cd_app_ui.png" alt="CI/CD App UI" width="320">
</p>

### 2. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/ci_cd_pipeline.png" alt="CI/CD Pipeline" width="520">
</p>
