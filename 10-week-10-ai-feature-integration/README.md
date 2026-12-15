# Praktikum 10 - AI Feature Integration

Folder ini berisi implementasi integrasi **LLM API** (Gemini) pada Flutter dengan penyimpanan API key yang aman (`ApiKeyStorage` / `flutter_secure_storage` pattern), validasi input, dan error handling / fallback.

---

## Identitas Mahasiswa

| Data | Keterangan |
|---|---|
| **Nama** | Achmad Daud Roichan |
| **NIM** | 244107020005 |
| **Kelas** | TI 3F |
| **Mata Kuliah** | Pemrograman Mobile (Mobile Programming) |
| **Praktikum** | Praktikum 10 - AI Feature Integration |

---

## Ringkasan Implementasi

- `lib/ai/ai_service.dart`: Layanan komunikasi ke Gemini API dengan injeksi `ApiKeyStorage` dan `http.Client` agar mudah diuji (testable).
- `lib/features/chat_screen.dart`: Antarmuka chat asisten kampus dengan `LinearProgressIndicator` saat loading dan fallback pesan error.
- `test/ai_service_test.dart`: 3 unit test menggunakan `MockClient` & `FakeKeyStorage` (API key kosong, respons HTTP 200 valid, dan HTTP error 429).
- `docs/ai-log.md`: Dokumentasi system prompt, user prompt, output awal AI, dan verifikasi.

---

## Tabel Risiko & Mitigasi (Privasi & Biaya)

| Risiko | Dampak | Mitigasi yang Diterapkan |
|---|---|---|
| **Bocor data pengguna** | Data pribadi (NIK, no. HP, token) terkirim ke pihak ketiga | Hanya mengirim teks pertanyaan ter-trim; melarang pengiriman PII di system prompt & validasi input |
| **Kebocoran API key** | Penyalahgunaan kuota & tagihan membengkak | API key tidak di-hardcode; disimpan melalui abstraksi `ApiKeyStorage` (`flutter_secure_storage`) |
| **Biaya / rate limit (HTTP 429)** | Layanan gagal merespons dan kuota cepat habis | Validasi pertanyaan kosong sebelum request; tangani status non-200 dengan pesan fallback |
| **API error / jaringan offline** | Aplikasi crash atau freeze saat menunggu respons | `try/catch` di `ChatScreen._send()`, indikator loading `LinearProgressIndicator`, dan fallback pesan ramah |

---

## Cara Menjalankan & Bukti Mesin Hijau

```bash
cd 10-week-10-ai-feature-integration
flutter pub get
flutter analyze --no-pub
# -> No issues found!
flutter test --no-pub
# -> 00:03 +4: All tests passed!
flutter run
```

---

## Refleksi

1. **Fitur AI yang diintegrasikan**: Chat asisten kampus (`ChatScreen` + `AiService`) karena paling relevan untuk membantu tanya-jawab cepat mahasiswa terkait catatan dan jadwal.
2. **Perlindungan privasi pengguna**: API key dipisahkan dari kode lewat `ApiKeyStorage`, dan payload request hanya memuat pertanyaan pengguna tanpa menyertakan NIK, email, atau data sensitif.
3. **Fallback saat AI error**: Menampilkan pesan error ramah di UI tanpa crash dan menjaga input tetap responsif setelah status loading selesai.
4. **Pembelajaran UX fitur AI di mobile**: Indikator loading (`LinearProgressIndicator`) dan validasi input kosong sangat penting agar pengguna tidak mengirim request berulang saat jaringan lambat.

---

## Dokumentasi Screenshot

### 1. Tampilan ChatScreen (Asisten AI Kampus)
<p align="center">
  <img src="screenshots/ai_chat_screen.png" alt="AI Chat Screen" width="320">
</p>

### 2. Bukti Pemeriksaan Mesin (`flutter test`)
<p align="center">
  <img src="screenshots/ai_service_test.png" alt="Week 10 AI Service Test" width="520">
</p>
