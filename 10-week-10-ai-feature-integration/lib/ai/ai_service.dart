import 'dart:convert';
import 'package:http/http.dart' as http;

/// Abstraksi penyimpanan API key agar mudah diuji tanpa platform channel.
abstract class ApiKeyStorage {
  Future<String?> readKey();
  Future<void> writeKey(String key);
}

class AiService {
  AiService({
    required ApiKeyStorage storage,
    http.Client? client,
    String? apiUrl,
  })  : _storage = storage,
        _client = client ?? http.Client(),
        _apiUrl = apiUrl ??
            'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  final ApiKeyStorage _storage;
  final http.Client _client;
  final String _apiUrl;

  Future<String> ask(String question) async {
    final trimmed = question.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Pertanyaan tidak boleh kosong.');
    }

    final apiKey = await _storage.readKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw StateError('API key tidak tersedia. Silakan atur di pengaturan.');
    }

    final response = await _client.post(
      Uri.parse('$_apiUrl?key=$apiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': trimmed},
            ],
          },
        ],
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = data['candidates'] as List<dynamic>;
      final content = candidates.first['content'] as Map<String, dynamic>;
      final parts = content['parts'] as List<dynamic>;
      return parts.first['text'] as String;
    }

    throw Exception('Gagal memanggil AI API: ${response.statusCode}');
  }

  Future<void> saveApiKey(String key) => _storage.writeKey(key);
}
