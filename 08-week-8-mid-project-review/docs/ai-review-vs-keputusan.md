# AI Review vs Keputusan Final (Minggu 8)

## Prompt AI yang Digunakan

```text
Review PR Flutter ini sebagai senior Flutter dev.
Konteks: feature-first Clean Architecture (presentation -> domain <- data),
Riverpod, GoRouter, SQLite + Dio.
Fokus: kebenaran, arsitektur, dan test. Abaikan style.
Berikan 5 temuan teratas + level (blocker/saran) + alasan + usulan potongan kode perbaikan.
```

---

## Tabel Usulan AI vs Keputusan Final

| No | Temuan AI | Level | Verifikasi (Bukti Grep/Test) | Keputusan Final | Alasan Teknis |
|---|---|---|---|---|---|
| 1 | `AddNote` usecase belum memvalidasi judul kosong sebelum memanggil repository. | Blocker | Terbukti di `add_note.dart` dan diuji di `test/get_notes_test.dart` (`AddNote menolak judul kosong dengan LocalFailure`). | **Diterima** | Validasi bisnis wajib berada di Domain UseCase agar konsisten di semua UI. |
| 2 | `NoteRepositoryImpl` masih mengembalikan exception mentah jika SQLite gagal. | Blocker | Terbukti pada `try-catch` yang membungkus error menjadi `LocalFailure`. | **Diterima** | Mencegah crash di UI dan menjaga kontrak `Either`/`Failure` di Domain. |
| 3 | AI menyarankan memindahkan `NoteModel.fromMap()` ke dalam `Note` entity di `domain/entities/note.dart`. | Saran | Grep menunjukkan `domain/` saat ini 100% bebas `sqflite`/`Map` serialisasi. | **Ditolak** | Melanggar **Dependency Rule** Clean Architecture (Domain tidak boleh tahu detail serialisasi Data layer). |
| 4 | AI menyarankan menambah `const` pada beberapa widget di `NotesPage`. | Saran | `flutter analyze` dan `dart format` sudah bersih. | **Diterima (via CI)** | Ditangani otomatis oleh `flutter analyze` + `dart format` di CI. |
| 5 | AI menyarankan mocking `NotesNotifier` penuh di widget test. | Saran | `test/widget_test.dart` sudah menggunakan `FakeNoteRepository` via Riverpod `ProviderScope` overrides. | **Ditolak** | Menggunakan `FakeNoteRepository` lebih realistis menguji alur UseCase hingga UI (Liskov Substitution Principle). |
