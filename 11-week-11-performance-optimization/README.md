# Praktikum 11 - Performance Optimization

Folder ini berisi dokumentasi dan hasil audit optimasi performa aplikasi Flutter (*CPU/Build, Memory, Network, Image*) untuk menjaga frame budget tetap di bawah **16,67 ms (60 FPS)**.

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 11 - Performance Optimization |

---

## Ringkasan Optimasi

- **Rendering Pipeline**: Memastikan UI Thread (`build`, `layout`, `paint`) dan Raster Thread (`composite`, `rasterize`) tidak mengalami *jank* (> 16,67 ms).
- **Widget Rebuild & Lazy Loading**: Penggunaan `const`, `ListView.builder`, `itemExtent: 56`, `RepaintBoundary`, dan `ValueKey`.
- **Dokumentasi**: [docs/performance-audit.md](docs/performance-audit.md), [docs/performance-findings.md](docs/performance-findings.md), [docs/performance-report.md](docs/performance-report.md).

---

## Cara Menjalankan & Bukti Mesin Hijau

```bash
cd 11-week-11-performance-optimization
flutter pub get
flutter analyze --no-pub
# -> No issues found!
flutter test --no-pub
# -> 00:02 +2: All tests passed!
flutter run
```

---

## Refleksi

1. **Optimasi berdampak terbesar**: Mengganti eager list menjadi `ListView.builder` dengan `itemExtent` tetap karena langsung memangkas jumlah widget yang dibangun dari O(N) menjadi O(viewport).
2. **Verifikasi bukan placebo**: Mengukur langsung dengan widget test lazy rendering (`test/performance_widget_test.dart` memeriksa item di luar viewport tidak langsung di-mount) serta profiling mode `--profile`.
3. **Trade-off**: Menetapkan `itemExtent: 56` meningkatkan performa scroll secara drastis, tetapi membatasi item agar memiliki tinggi seragam.
4. **Menghindari premature optimization**: Optimasi mikro (seperti memecah widget kecil berlebihan) sebaiknya ditunda sampai profiling menunjukkan bottleneck nyata.

---

## Dokumentasi Screenshot

### 1. Tampilan OptimizedNotesList (60 FPS)
<p align="center">
  <img src="screenshots/optimized_notes_ui.png" alt="Optimized Notes UI" width="320">
</p>

### 2. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/performance_audit.png" alt="Performance Audit" width="520">
</p>
