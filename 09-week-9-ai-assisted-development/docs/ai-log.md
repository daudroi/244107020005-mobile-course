# AI Log: Prompt, Verifikasi, Debug & Refactor (Minggu 9)

## 1. Prompt (Formula 5 Slot)

```text
Peran: Senior Flutter dev
Konteks: feature-first Clean Architecture (presentation -> domain <- data), Riverpod, SQLite + Dio
Tugas: tambah search judul notes + empty state
Batas: jangan ubah arsitektur, maks 80 baris, domain steril dari Flutter/SQLite
Output: kode + 3 test case + cara uji
```

---

## 2. Konteks yang Ditempel & Output Awal AI

Konteks yang disertakan: struktur `lib/domain/` dan `lib/presentation/` tanpa kredensial atau token.

Output awal AI (sebelum verifikasi & refactor):

```dart
// Usulan awal AI menaruh filter langsung di Widget dan case-sensitive:
final filtered = notes.where((n) => n.title.contains(query)).toList();
```

---

## 3. Verifikasi 6 Langkah & Bug/Halusinasi yang Ditemukan

1. **Baca tiap baris**: Kode awal AI menaruh logika `.where((n) => n.title.contains(query))` langsung di dalam `NotesPage` (Presentation) dan bersifat **case-sensitive**.
2. **Cek import (grep)**: `domain/` tetap steril (0 import `flutter`, `dio`, `sqflite`).
   ```bash
   grep -RIn "package:flutter\|dio\|sqflite" lib/domain/
   # Output: (kosong / 0 temuan)
   ```
3. **Cek API**: `String.trim()`, `String.toLowerCase()`, `String.contains()` valid di Dart 3.13.5.
4. **Bug/Halusinasi yang Ditemukan**: Filter awal AI bersifat case-sensitive sehingga query `'belanja'` gagal mencocokkan `'Belanja Bulanan'`. Selain itu, AI sempat menyarankan method fiktif `controller.searchFuzzy()` saat review lanjutan — ditolak setelah verifikasi IDE/grep. Dibuktikan dengan unit test merah sebelum diperbaiki.
5. **Refactor**: Logika filter dipindahkan ke UseCase murni `SearchNotes` di `lib/domain/usecases/search_notes.dart` dengan `.toLowerCase()`.
6. **Hasil Uji**: `flutter analyze` (0 issues), `dart format --set-exit-if-changed .` (0 changed), `flutter test` (5/5 passed).

---

## 4. Tabel Usulan AI vs Keputusan Final

| No | File / Bagian | Usulan AI | Keputusan | Alasan Teknis & Bukti |
|---|---|---|---|---|
| 1 | `NotesPage` | Filter list langsung di `build()` widget | **Tolak + Refactor** | Melanggar Clean Architecture; dipindah ke `SearchNotes` UseCase. |
| 2 | `SearchNotes` | Pencarian `.contains(query)` (case-sensitive) | **Terima + Perbaiki** | Diubah ke `.toLowerCase()` dan dibuktikan lewat `test/search_notes_test.dart`. |
| 3 | `NotesSearchPage` | Pemanggilan `controller.searchFuzzy()` | **Tolak** | Halusinasi API fiktif; tidak ada di codebase (`grep` 0 hasil). |
| 4 | `search_notes_test.dart` | 3+ test case (kosong, cocok, tak cocok, empty state) | **Terima** | Menguji edge case dan membuktikan perbaikan bug case-sensitive. |
