# Praktikum 15 - Secure Mobile Development

Folder ini berisi dokumentasi penerapan prinsip **Secure Mobile Development** berdasarkan **OWASP Mobile Top 10** pada aplikasi Flutter (*Secure Storage, Secret Management, Input Validation, HTTPS/TLS, dan Binary Obfuscation*).

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 15 - Secure Mobile Development |

---

## Ringkasan Audit Keamanan

- **Audit OWASP Mobile Top 10**: [docs/security-audit.md](docs/security-audit.md)
- **Threat Model**: [docs/threat-model.md](docs/threat-model.md)
- **Security Review & Hardening**: [docs/security-review.md](docs/security-review.md)
- **Risk Register**: [docs/risk-register.md](docs/risk-register.md)
- **Hardening Kode**: `lib/security_validator.dart` (`TokenStore`, `InMemoryTokenStore`, `apiBaseUrl` via `String.fromEnvironment`, `isHttpsUrl`, `sanitizeInput`, `redactSensitiveLog`).
- **Secret Scan**: 0 hardcoded API key / token di seluruh repository.
- **Static Analysis & Tests**: `flutter analyze` bersih dan seluruh unit/widget test hijau (`test/security_validator_test.dart`).

---

## Mini Project: Security Review Aplikasi Kampus

- **3 Aset Paling Kritis**: (1) Access & Refresh Token pengguna, (2) AI API Key, (3) Data catatan akademik mahasiswa.
- **2 Kontrol Wajib**: Penyimpanan token melalui abstraksi `TokenStore` (`flutter_secure_storage`) dan validasi komunikasi HTTPS-only (`isHttpsUrl`) + redaksi log (`redactSensitiveLog`).
- **2 Risiko yang Diterima Secara Sadar**: Risiko perangkat rooted membaca memori aktif (mitigasi utama di otorisasi server) dan penundaan certificate pinning statis hingga prosedur rotasi sertifikat tersedia.
- **Rencana Verifikasi 1 Sprint**: Hari 1-2 static scan & `flutter analyze`; Hari 3-4 unit & negative test (`TokenStore.clear()`, HTTP reject, log redaction); Hari 5 review build `--obfuscate --split-debug-info`.
- **Trade-off**: Menjaga keamanan tinggi tanpa mengorbankan ketersediaan (menghindari pinning tanpa rotasi) dan kecepatan rilis sprint.

---

## Cara Menjalankan & Bukti Mesin Hijau

```bash
cd 15-week-15-secure-mobile-development
flutter pub get
flutter analyze --no-pub
# -> No issues found!
flutter test --no-pub
# -> All tests passed!
flutter run
```

---

## Refleksi

1. **Risiko keamanan paling berdampak**: Penyimpanan kredensial tidak aman (M1/M9) karena kebocoran token atau API key memungkinkan pengambilalihan akun dan penyalahgunaan kuota.
2. **Kontrol yang diperbaiki dan prioritasnya**: Menambahkan abstraksi `TokenStore` dengan uji logout serta `redactSensitiveLog()` untuk mencegah kebocoran token di log.
3. **Saran AI yang ditolak**: Penambahan library certificate pinning eksternal tanpa mekanisme rotasi pin karena berisiko menyebabkan *downtime* saat sertifikat server berganti.
4. **Risiko sisa yang diterima**: Ancaman memori pada perangkat rooted dan ekstraksi konfigurasi publik `--dart-define`, karena kontrol otorisasi utama tetap berada di server.

---

## Dokumentasi Screenshot

### 1. Tampilan Aplikasi OWASP Mobile Security Audit
<p align="center">
  <img src="screenshots/security_app_ui.png" alt="Security App UI" width="320">
</p>

### 2. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/security_audit.png" alt="Security Audit" width="520">
</p>
