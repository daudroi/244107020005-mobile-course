# Threat Model Aplikasi Kampus (Minggu 15)

## 1. Empat Pertanyaan Threat Modeling
- **Apa yang dilindungi?**: Access/refresh token, API key layanan AI, catatan akademik mahasiswa, sesi autentikasi, dan konfigurasi rilis.
- **Siapa yang berpotensi menyalahgunakan?**: Penyerang dengan akses fisik perangkat (rooted/jailbroken), penyerang jaringan publik (MITM), dan pihak ketiga melalui rantai pasok dependensi.
- **Bagaimana jalur serangannya?**: Penyimpanan lokal (`SharedPreferences`), jaringan HTTP cleartext, log debug, backup Android, dan binary APK tanpa obfuscation.
- **Kontrol yang tersedia**: `TokenStore` / `flutter_secure_storage`, HTTPS-only validation (`SecurityValidator.isHttpsUrl`), redaksi log, `--dart-define` non-secret, dan `--obfuscate`.

---

## 2. Tabel Aset, Ancaman, Kontrol & Risiko Awal

| No | Aset | Ancaman (OWASP Mobile Top 10) | Kontrol yang Ada | Tingkat Risiko Awal |
|---|---|---|---|---|
| 1 | **Access & Refresh Token** | M9: Insecure Data Storage (`SharedPreferences` terbaca di perangkat root) | Abstraksi `TokenStore` + `flutter_secure_storage` (Keystore/Keychain) | **Tinggi** |
| 2 | **AI API Key** | M1: Improper Credential Usage (key tertanam di kode/Git) | `ApiKeyStorage` terpisah dari source code + `.gitignore` | **Tinggi** |
| 3 | **Komunikasi API Kampus** | M5: Insecure Communication (MITM / cleartext HTTP) | Validasi `SecurityValidator.isHttpsUrl()` & `usesCleartextTraffic="false"` | **Sedang** |
| 4 | **Log Diagnostik & Telemetry** | M6: Inadequate Privacy Controls (token/PII tercetak di log) | `redactSensitiveLog()` & `AnalyticsTracker` redaction | **Sedang** |
| 5 | **Binary APK/AAB Rilis** | M7: Insufficient Binary Protections (reverse engineering simbol Dart) | Build dengan `--obfuscate --split-debug-info` | **Sedang** |
