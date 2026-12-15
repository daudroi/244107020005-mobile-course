# Mid-Project Review Checklist & Commit Hygiene (Minggu 8)

## 1. Perbaikan Pesan Commit (Simulasi Sebelum / Sesudah)

| No | Commit Lama (Buruk) | Commit Baru (Conventional Commits) | Alasan Perubahan |
|---|---|---|---|
| 1 | `fix bug` | `fix(notes): cegah simpan judul kosong + test` | Menjelaskan scope (`notes`), apa yang diperbaiki, dan menyertakan bukti unit test. |
| 2 | `update` | `feat(clean-arch): pisahkan entity Note dan NoteModel` | Menjelaskan jenis perubahan (`feat`), scope, dan detail arsitektur yang diubah. |
| 3 | `final fix beneran` | `refactor(di): suntikkan NoteRepository via Riverpod provider` | Menghilangkan kata ambigu, menjelaskan refactor DI yang dilakukan. |

---

## 2. Verifikasi Sterilitas Domain Layer (3 Grep Sterilitas Minggu 7)

Pemeriksaan dilakukan pada `07-week-7-clean-architecture/lib/features/*/domain/`:
1. **Import `flutter/`**: 0 hasil (Domain steril dari framework UI).
2. **Import `dio` / `http`**: 0 hasil (Domain steril dari library networking).
3. **Import `sqflite` / `firebase`**: 0 hasil (Domain steril dari library database/push).

---

## 3. Checklist Kesiapan Tengah Semester

- [x] Struktur **Feature-First Clean Architecture** terbukti (`presentation -> domain <- data`).
- [x] `flutter analyze` bersih (0 issues).
- [x] `dart format --set-exit-if-changed .` rapi (0 perubahan).
- [x] `flutter test` hijau (6/6 tests passed).
- [x] Workflow CI `.github/workflows/ci.yml` aktif untuk `pull_request`.
- [x] Dokumentasi `README.md`, `docs/`, dan `screenshots/` lengkap.
