# Risk Register & Keputusan Risiko Sisa (Minggu 15)

| ID Risiko | Deskripsi Risiko Sisa | Kontrol Saat Ini | Tingkat Risiko Sisa | Keputusan | Justifikasi |
|---|---|---|---|---|---|
| **RSK-001** | Perangkat yang di-root tetap dapat membaca data di memori saat aplikasi berjalan | `TokenStore` (`flutter_secure_storage`), `clear()` saat logout, redaksi log | **Rendah-Sedang** | **Diterima (Accepted)** | Perlindungan penuh terhadap perangkat rooted di sisi klien tidak mungkin 100%; otorisasi & rotasi token tetap ditegakkan di server. |
| **RSK-002** | Certificate pinning statis belum diaktifkan untuk domain API pihak ketiga | HTTPS/TLS standar OS + validasi `isHttpsUrl()` | **Sedang** | **Diterima Sementara** | Pinning tanpa infrastruktur rotasi sertifikat otomatis berisiko memutus akses seluruh pengguna saat sertifikat server diperbarui. |
| **RSK-003** | Nilai `--dart-define` (seperti `API_BASE_URL`) dapat diekstrak dari binary klien | Hanya menyimpan URL publik non-rahasia | **Rendah** | **Diterima (Accepted)** | `API_BASE_URL` merupakan konfigurasi publik, bukan credential atau API secret. |
