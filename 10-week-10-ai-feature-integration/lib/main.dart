import 'package:flutter/material.dart';
import 'ai/ai_service.dart';
import 'features/chat_screen.dart';

class InMemoryKeyStorage implements ApiKeyStorage {
  String? _key;
  @override
  Future<String?> readKey() async => _key;
  @override
  Future<void> writeKey(String key) async => _key = key;
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 10 - AI Feature Integration',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: ChatScreen(
        aiService: AiService(storage: InMemoryKeyStorage()),
        initialMessages: const [
          ChatMessage(text: 'Jadwal kuliah hari Senin?', isUser: true),
          ChatMessage(
            text: 'Kuliah Pemrograman Mobile dimulai pukul 07.30 WIB di Ruang LPR-2.',
            isUser: false,
          ),
        ],
      ),
    );
  }
}
