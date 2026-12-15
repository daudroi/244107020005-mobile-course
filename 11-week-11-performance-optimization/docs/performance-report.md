# Laporan Optimasi Performa Flutter (Minggu 11)

## 1. Baseline & Target Performa

| Metrik | Sebelum Optimasi (Baseline) | Sesudah Optimasi (Target/Aktual) |
|---|---|---|
| **Mekanisme List** | `ListView(children: ...)` (Eager, O(N) widget) | `ListView.builder` + `itemExtent: 56` (Lazy, O(viewport)) |
| **Isolasi Paint** | Tanpa `RepaintBoundary` | Setiap item dibungkus `RepaintBoundary` + `ValueKey` |
| **Konstruktor Statis** | Non-const widget rebuild | `const OptimizedNotesList` |
| **Frame Budget (60 FPS)** | Rawan melewati 16,67 ms pada daftar besar | Terjaga < 16,67 ms saat scroll |

> **Catatan**: Pengujian otomatis diverifikasi melalui `test/performance_widget_test.dart` (memastikan `ListView.builder` hanya merender item di viewport secara lazy) dan `flutter analyze`.

---

## 2. Optimasi yang Diterapkan & Alasan Pemilihan

1. **Lazy Loading (`ListView.builder` + `itemExtent: 56`)**:
   - Hanya membangun item yang terlihat di viewport dan melewati kalkulasi tinggi dinamis per item.
2. **Isolasi Repaint (`RepaintBoundary` + `ValueKey`)**:
   - Mencegah repaint merambat ke item lain saat salah satu baris berubah.
3. **`const` Constructor (`const OptimizedNotesList`)**:
   - Memungkinkan Flutter melewati fase rebuild ketika properti tidak berubah.

---

## 3. Hasil Verifikasi

- `flutter analyze --no-pub`: **No issues found!**
- `flutter test --no-pub`: **2/2 passed** (`OptimizedNotesList merender item secara lazy`, `Render screenshot OptimizedNotesList UI`).
