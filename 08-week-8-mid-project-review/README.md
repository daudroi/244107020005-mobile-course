# Praktikum 8 - Mid-Project Review & Code Review

Folder ini berisi dokumentasi **Mid-Project Review & Code Review** untuk mengevaluasi kesiapan paruh pertama project Flutter (Minggu 5–7: Clean Architecture, Riverpod, GoRouter, SQLite + Dio) sebelum memasuki paruh kedua semester.

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 8 - Mid-Project Review & Code Review |

---

## Status Paruh Semester

- **Arsitektur**: Feature-First Clean Architecture (`presentation -> domain <- data`) pada `07-week-7-clean-architecture/` telah terverifikasi steril dari import framework di layer `domain`.
- **Static Analysis & Formatter**: `flutter analyze` (0 issues) dan `dart format --set-exit-if-changed .` (0 changed) bersih.
- **Automated Testing**: `flutter test` hijau (6/6 tests passed).
- **CI Workflow**: `.github/workflows/ci.yml` aktif untuk menolak PR yang gagal `flutter analyze`, `dart format`, atau `flutter test`.

---

## Peta Issue & Pull Request (Simulasi Kolaborasi)

| Item | Judul / Deskripsi | Branch | Status |
|---|---|---|---|
| **Issue #12** | Pengguna dapat menyimpan catatan tanpa judul | `feat/notes-validation` -> `develop` | Closed via PR |
| **PR #13** | `feat(notes): validasi judul kosong + test` | `feat/notes-validation` | Merged (Squash) |

---

## Fitur Utama & Stack Teknologi

- **Fitur Utama**: Manajemen catatan offline-first (CRUD) dan pengumuman kampus dengan arsitektur bersih.
- **Stack Teknologi**: Flutter 3.47.7, Dart 3.13.5, Riverpod (DI & State Management), GoRouter (Navigation), SQLite (`sqflite`), Dio, GitHub Actions CI.

---

## Cara Menjalankan

```bash
cd 07-week-7-clean-architecture
flutter pub get
flutter analyze
dart format --set-exit-if-changed .
flutter test
```

---

## Bukti Pemeriksaan Mesin & Dokumentasi

- Checklist Review & Hygiene Commit: [docs/review-checklist.md](docs/review-checklist.md)
- AI Review vs Keputusan Final: [docs/ai-review-vs-keputusan.md](docs/ai-review-vs-keputusan.md)
- Screenshot Hasil Pemeriksaan:
  ![CI Checks Green](screenshots/ci_checks_green.png)

---

## Refleksi

1. **Beda LGTM buta dengan approve yang bertanggung jawab**: LGTM buta menyetujui kode tanpa memeriksa kebenaran, arsitektur, atau menjalankan test, sehingga berisiko meloloskan bug ke `develop`/`main`. Approve yang bertanggung jawab memastikan kode sudah di-checkout, diuji, dan memenuhi standar arsitektur.
2. **Kapan `request changes` vs saran**: `request changes` wajib diberikan jika ada bug kebenaran, pelanggaran Dependency Rule/arsitektur, atau test yang gagal. Saran diberikan untuk peningkatan keterbacaan atau optimasi minor yang tidak memblokir rilis.
3. **Bagian review AI yang ditolak**: Usulan AI untuk memindahkan `fromMap()` ke entity `Note` di `domain/` ditolak karena melanggar Dependency Rule Clean Architecture.
4. **Dampak perbaikan setelah review**: Penambahan validasi judul kosong di `AddNote` usecase beserta unit test-nya mencegah data tidak valid masuk ke SQLite.
