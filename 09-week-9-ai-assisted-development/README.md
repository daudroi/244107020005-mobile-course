# Praktikum 9 - AI-Assisted Development (Vibe Coding vs Engineering)

Folder ini berisi dokumentasi penerapan **AI-Assisted Development** secara bertanggung jawab pada project Clean Architecture (`07-week-7-clean-architecture/`), dengan menambahkan fitur **Search Judul Notes** melalui siklus *Prompt -> Generate -> Verify -> Test -> Refactor -> Explain*.

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 9 - AI-Assisted Development |

---

## Ringkasan Implementasi

- **Entry Point**: `lib/main.dart` (`flutter run`)
- **Domain UseCase**: `lib/domain/usecases/search_notes.dart` (`SearchNotes`) — pure Dart, case-insensitive, menangani query kosong.
- **Presentation UI**: `lib/presentation/notes_search_page.dart` (`NotesSearchPage`) — search bar + empty state (`Tidak ada catatan yang cocok`).
- **Unit & Widget Test**: `test/search_notes_test.dart` — 4 test case (query kosong, case-insensitive match, query tidak cocok, widget empty state).
- **Dokumentasi AI**: [docs/ai-log.md](docs/ai-log.md).

---

## Cara Menjalankan & Bukti Mesin Hijau

```bash
cd 09-week-9-ai-assisted-development
flutter pub get
flutter analyze --no-pub
# -> No issues found!
flutter test --no-pub
# -> 00:03 +5: All tests passed!
flutter run
```

---

## Refleksi

1. **Halusinasi AI yang ditemukan**: AI menghasilkan filter case-sensitive dan sempat menyarankan method fiktif `searchFuzzy()`. Dibuktikan dengan unit test merah pada query `'belanja'` terhadap `'Belanja Bulanan'` serta pengecekan grep/IDE.
2. **Prompt paling membantu**: Formula 5 slot (Peran, Konteks, Tugas, Batas, Output) dengan batasan eksplisit *"jangan panggil SQLite dari widget, domain steril"*.
3. **Refactor yang dilakukan**: Memindahkan logika filter dari widget `build()` ke pure Dart UseCase `SearchNotes`.
4. **Keputusan terima/tolak tersulit**: Menolak saran AI untuk menggabungkan state dan filtering di satu widget agar tetap sesuai aturan Clean Architecture Minggu 7.

---

## Dokumentasi Screenshot

### 1. Tampilan Daftar Catatan & Search Bar
<p align="center">
  <img src="screenshots/notes_search_list.png" alt="Notes Search List" width="320">
</p>

### 2. Tampilan Empty State (Query Tidak Cocok)
<p align="center">
  <img src="screenshots/notes_search_empty.png" alt="Notes Search Empty State" width="320">
</p>

### 3. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/search_notes_test.png" alt="Search Notes Test" width="520">
</p>
