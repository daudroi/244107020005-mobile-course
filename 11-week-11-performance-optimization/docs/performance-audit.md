# Audit & Optimasi Performa Flutter (Minggu 11)

## Checklist Optimasi

| Kategori | Masalah Sebelumnya | Solusi yang Diterapkan | Dampak |
|---|---|---|---|
| **Widget Rebuild** | Widget statis dibangun ulang saat state berubah | Menggunakan `const` constructor pada widget statis dan `Consumer` terlokalisasi | Mengurangi alokasi objek & waktu `build()` di UI Thread |
| **List Rendering** | Merender semua item sekaligus | Menggunakan `ListView.builder` (lazy rendering) dengan `itemExtent` / `Key` | Memori konstan untuk daftar panjang (O(viewport)) |
| **State Granularity** | Rebuild seluruh halaman saat satu field berubah | Menggunakan `ref.watch(provider.select(...))` | Hanya widget terkait yang rebuild |
| **Network & Cache** | Request berulang ke API | Caching lokal SQLite + offline-first fallback | Mengurangi latensi & penggunaan kuota jaringan |
