import 'package:flutter/material.dart';
import 'app_info.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const info = AppInfo(version: '1.0.0', buildNumber: 1);
    const steps = [
      ('flutter pub get', 'PASSED'),
      ('flutter analyze', '0 issues'),
      ('dart format --set-exit-if-changed .', '0 changed'),
      ('flutter test --coverage', 'All tests passed'),
      ('flutter build apk --release', 'Artifact uploaded'),
    ];

    return MaterialApp(
      title: 'Week 13 - CI/CD Automation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: const Text('CI/CD Pipeline Status')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.verified, color: Colors.green),
                  title: Text('Release Version: ${info.fullVersion}'),
                  subtitle: const Text('GitHub Actions: .github/workflows/ci.yml'),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: steps.length,
                  itemBuilder: (context, i) => ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.green),
                    title: Text(steps[i].$1),
                    trailing: Text(steps[i].$2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
