# Temuan Profiling & Bottleneck Performa (Minggu 11)

## 3 Masalah Utama yang Diidentifikasi

1. **List Rendering Tidak Lazy (`ListView(children: [...])`)**:
   - **Gejala**: Semua item dibangun sekaligus saat halaman dibuka sehingga waktu layout awal melonjak untuk daftar panjang.
   - **Lokasi**: Daftar catatan sebelum optimasi.
2. **Widget Rebuild & Repaint Berlebih**:
   - **Gejala**: Item list tidak diisolasi dengan `RepaintBoundary` dan tidak memiliki `const` constructor atau `itemExtent` tetap, sehingga scroll cepat memicu kalkulasi ulang tinggi item.
3. **Request Berulang Tanpa Cache Lokal**:
   - **Gejala**: Data yang sama diminta ulang setiap navigasi kembali ke daftar, menambah latensi dan konsumsi baterai.
