# Audit Keamanan Aplikasi Mobile - OWASP Mobile Top 10 (Minggu 15)

| Kategori Risiko | Kontrol Keamanan yang Diterapkan | Status |
|---|---|---|
| **M1: Improper Credential Usage** | Tidak ada API key/secret hardcoded; menggunakan `flutter_secure_storage` / `ApiKeyStorage` | **Aman** |
| **M3: Insecure Authentication/Authorization** | Token disimpan di secure storage, bukan `SharedPreferences` | **Aman** |
| **M4: Insufficient Input/Output Validation** | Validasi input di Domain UseCase (`AddNote`, `SearchNotes`, `isValidTaskTitle`) | **Aman** |
| **M5: Insecure Communication** | Wajib HTTPS/TLS; tidak mengizinkan cleartext traffic di AndroidManifest | **Aman** |
| **M7: Insufficient Binary Protections** | Build rilis menggunakan `--obfuscate --split-debug-info` | **Aman** |
| **M9: Insecure Data Storage** | Data sensitif tidak dicetak ke `debugPrint` / log produksi | **Aman** |
