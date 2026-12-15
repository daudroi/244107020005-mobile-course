import 'package:flutter/material.dart';
import 'error_reporter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 14 - Deployment & Monitoring',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.orange),
      home: const MonitoringPage(),
    );
  }
}

class MonitoringPage extends StatefulWidget {
  const MonitoringPage({super.key});

  @override
  State<MonitoringPage> createState() => _MonitoringPageState();
}

class _MonitoringPageState extends State<MonitoringPage> {
  final _reporter = ErrorReporter()
    ..recordError(StateError('Sample crash log: Network timeout'));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Release & Crash Monitoring')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Card(
              child: ListTile(
                leading: Icon(Icons.rocket_launch, color: Colors.orange),
                title: Text('Production Build: v1.0.0+1 (AAB)'),
                subtitle: Text('Obfuscated + Crashlytics Active'),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _reporter.recordError(Exception('Simulasi error pengguna'));
                });
              },
              icon: const Icon(Icons.bug_report),
              label: const Text('Simulasikan Crash Log'),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _reporter.logs.length,
                itemBuilder: (context, i) => ListTile(
                  leading: const Icon(Icons.warning_amber, color: Colors.red),
                  title: Text(_reporter.logs[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
