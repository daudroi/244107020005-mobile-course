import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'dart:convert';
import 'package:week10_ai_feature_integration/ai/ai_service.dart';

class FakeKeyStorage implements ApiKeyStorage {
  String? _key;
  FakeKeyStorage([this._key]);

  @override
  Future<String?> readKey() async => _key;

  @override
  Future<void> writeKey(String key) async => _key = key;
}

void main() {
  group('AiService Test', () {
    test('melempar StateError jika API key kosong', () async {
      final service = AiService(storage: FakeKeyStorage(null));
      expect(() => service.ask('Halo'), throwsStateError);
    });

    test('mengembalikan teks respons jika HTTP 200 valid', () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          jsonEncode({
            'candidates': [
              {
                'content': {
                  'parts': [
                    {'text': 'Jadwal kuliah dimulai pukul 07.30 WIB.'}
                  ]
                }
              }
            ]
          }),
          200,
        );
      });

      final service = AiService(
        storage: FakeKeyStorage('DUMMY_KEY'),
        client: mockClient,
      );
      final answer = await service.ask('Jadwal hari Senin?');
      expect(answer, 'Jadwal kuliah dimulai pukul 07.30 WIB.');
    });

    test('melempar Exception jika HTTP status != 200', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Rate limit exceeded', 429);
      });

      final service = AiService(
        storage: FakeKeyStorage('DUMMY_KEY'),
        client: mockClient,
      );
      expect(() => service.ask('Halo'), throwsException);
    });
  });
}
