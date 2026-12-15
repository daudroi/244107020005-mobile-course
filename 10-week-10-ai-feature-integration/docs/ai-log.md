# AI Log: Prompt Design, Implementasi & Verifikasi (Minggu 10)

## 1. System Prompt & User Prompt

### System Prompt (Persona & Batasan)
```text
Kamu adalah asisten kampus yang ramah dan ringkas.
Jawab dalam Bahasa Indonesia maksimal 2 kalimat.
Jangan meminta atau menampilkan data pribadi sensitif (NIK, nomor telepon, alamat, token).
```

### User Prompt (Contoh Uji)
```text
Apa saja fitur utama aplikasi catatan kampus ini?
```

### Konteks yang Dikirim ke Model
- Hanya teks pertanyaan yang sudah di-trim (`question.trim()`).
- Tidak ada kredensial, NIK, email, atau nomor telepon yang disertakan dalam payload.

---

## 2. Output Awal AI & Verifikasi

### Output Awal AI (Respons Simulasi & Kode)
```text
Aplikasi ini membantu mahasiswa mencatat jadwal kuliah, mencari judul catatan secara cepat, dan menerima pengingat tugas kampus secara offline-first.
```

### Verifikasi Kode `lib/ai/ai_service.dart` & `lib/features/chat_screen.dart`
1. **Penyimpanan API Key**: API key tidak di-hardcode di source code; diakses melalui abstraksi `ApiKeyStorage` (di produksi dibungkus dengan `flutter_secure_storage`).
2. **Validasi Input & State**: Input kosong ditolak dengan `ArgumentError`, API key kosong melempar `StateError`.
3. **Fallback & Error Handling**: Status HTTP non-200 melempar `Exception` yang ditangkap di `ChatScreen._send()` dan menampilkan pesan ramah tanpa crash.
4. **Pengujian Otomatis**: `test/ai_service_test.dart` menguji 3 skenario menggunakan `MockClient` & `FakeKeyStorage` (API key kosong, HTTP 200 valid, HTTP 429 rate limit).
