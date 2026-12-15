import 'package:flutter/material.dart';
import 'security_validator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 15 - Secure Mobile Development',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: const SecurityCheckPage(),
    );
  }
}

class SecurityCheckPage extends StatefulWidget {
  const SecurityCheckPage({super.key});

  @override
  State<SecurityCheckPage> createState() => _SecurityCheckPageState();
}

class _SecurityCheckPageState extends State<SecurityCheckPage> {
  final _validator = const SecurityValidator();
  final _urlController = TextEditingController(text: 'https://api.kampus.ac.id/v1');

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHttps = _validator.isHttpsUrl(_urlController.text);

    return Scaffold(
      appBar: AppBar(title: const Text('OWASP Mobile Security Audit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _urlController,
              decoration: InputDecoration(
                labelText: 'Endpoint API URL',
                suffixIcon: Icon(
                  isHttps ? Icons.lock : Icons.lock_open,
                  color: isHttps ? Colors.green : Colors.red,
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Icon(
                isHttps ? Icons.verified_user : Icons.gpp_bad,
                color: isHttps ? Colors.green : Colors.red,
              ),
              title: Text(isHttps ? 'HTTPS/TLS Valid (Aman)' : 'HTTP Tidak Aman (Ditolak)'),
            ),
            const ListTile(
              leading: Icon(Icons.key, color: Colors.green),
              title: Text('M1: Tidak ada hardcoded secret / API key'),
            ),
            const ListTile(
              leading: Icon(Icons.shield, color: Colors.green),
              title: Text('M4: Input sanitization & domain validation aktif'),
            ),
          ],
        ),
      ),
    );
  }
}
