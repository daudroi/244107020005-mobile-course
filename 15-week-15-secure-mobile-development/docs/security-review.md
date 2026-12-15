# Security Review & Hardening (Minggu 15)

## 1. Hasil Audit Statis & Secret Scan

```bash
flutter analyze --no-pub
# -> No issues found!
flutter test --no-pub
# -> All tests passed!
```

---

## 2. Daftar Temuan & Perbaikan Nyata

| ID | Temuan | Bukti (Disamarkan) | Dampak | Kemungkinan | Severity | Mitigasi | Status |
|---|---|---|---|---|---|---|---|
| **SEC-001** | Siklus hidup token belum memiliki abstraksi `TokenStore` yang diuji untuk skenario logout | Sebelumnya validasi hanya mengecek URL & input (`lib/security_validator.dart`) | Sesi tetap aktif setelah logout atau sulit diuji negatif | Sedang | **Tinggi** | Menambahkan `abstract interface class TokenStore`, `InMemoryTokenStore`, dan unit test `logout menghapus access dan refresh token` | **Diperbaiki** |
| **SEC-002** | Log diagnostik berisiko mencatat `Bearer` token atau parameter `token=`/`password=` | Pesan error/HTTP mentah dapat memuat header otorisasi | Kebocoran kredensial di logcrash/AI prompt | Sedang | **Tinggi** | Menambahkan `SecurityValidator.redactSensitiveLog()` dan mengujinya pada `test/security_validator_test.dart` | **Diperbaiki** |
| **SEC-003** | Konfigurasi URL environment berisiko tercampur dengan secret | URL API harus dipisahkan per environment tanpa dianggap secret | Kesalahan endpoint staging vs produksi | Rendah | **Sedang** | Menambahkan `String.fromEnvironment('API_BASE_URL')` eksplisit di `lib/security_validator.dart` | **Diperbaiki** |

---

## 3. Verifikasi Review AI

- **Prompt yang digunakan**: Review keamanan OWASP Mobile Top 10 (2024) pada potongan kode ter-redaksi.
- **Verifikasi Manual**: Seluruh temuan diverifikasi terhadap kode nyata di `lib/security_validator.dart` dan diuji otomatis di `test/security_validator_test.dart`. Saran AI yang tidak relevan dengan dependensi saat ini (mis. library certificate pinning eksternal yang tidak dipakai) ditolak dan didokumentasikan.
