# Praktikum 12 - Testing & Quality Assurance

Folder ini berisi implementasi strategi pengujian Flutter (**Unit Test**, **Widget Test**, dan **Integration/Coverage**) dengan pola *Arrange-Act-Assert* serta pengujian kasus tepi (*edge cases*).

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 12 - Testing & Quality Assurance |

---

## Ringkasan Pengujian

- **Unit Test (Logika & Edge Case)**: `test/is_valid_task_title_test.dart` menguji validasi judul tugas (teks valid, string kosong, dan spasi saja).
- **Unit Test (Dependensi Asinkron & Fake)**: `test/task_service_test.dart` menguji `TaskService` dengan `FakeTaskRepository` (skenario sukses dan propagasi error).
- **Widget Test (UI & Interaksi)**: `test/task_form_widget_test.dart` menguji tampilan awal `TaskFormPage`, pesan error saat input spasi/kosong, dan penambahan tugas valid ke daftar.
- **Integration Test**: `integration_test/app_test.dart` menguji alur utama penambahan tugas end-to-end.
- **Clean Architecture Regression**: Seluruh test pada `07-week-7-clean-architecture` (Unit + Widget + FakeRepository) hijau.

---

## Skenario, Cara Menjalankan & Bukti Mesin Hijau

```bash
cd 12-week-12-testing-quality-assurance
flutter pub get
flutter analyze --no-pub
# -> No issues found!
flutter test --coverage
# -> 00:04 +8: All tests passed! (menghasilkan coverage/lcov.info)
```

Untuk menjalankan integration test pada perangkat/emulator aktif:
```bash
flutter test integration_test/app_test.dart -d <device_id>
```
> **Catatan Kendala Lokal**: Pengujian integrasi pada perangkat/emulator Android belum dijalankan langsung karena tidak ada emulator Android aktif pada environment CLI saat ini; alur UI end-to-end tetap diverifikasi melalui `test/task_form_widget_test.dart` dan `integration_test/app_test.dart` lolos `flutter analyze`.

---

## Refleksi

1. **Bug yang paling mungkin terlewat tanpa test**: Input berisi spasi saja (`'   '`) yang tampak tidak kosong jika hanya mengecek `isNotEmpty` tanpa `.trim()`, serta error repository yang tertelan menjadi list kosong.
2. **Bagian yang perlu fake**: `TaskRepository` diganti dengan `FakeTaskRepository` agar pengujian `TaskService` konsisten, cepat, dan deterministik tanpa bergantung pada jaringan atau server.
3. **Perbedaan nilai widget test vs integration test**: Widget test memverifikasi rendering dan interaksi UI secara cepat dan terisolasi, sedangkan integration test memverifikasi alur penuh dari `app.main()` hingga widget bekerja bersama di perangkat nyata.

---

## Dokumentasi Screenshot

### 1. Tampilan TaskFormPage (Validasi Input Kosong)
<p align="center">
  <img src="screenshots/task_form_validation.png" alt="Task Form Validation" width="320">
</p>

### 2. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/testing_qa_results.png" alt="Testing QA Results" width="520">
</p>
