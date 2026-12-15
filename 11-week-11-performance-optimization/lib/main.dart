import 'package:flutter/material.dart';
import 'optimized_notes_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = List.generate(50, (i) => 'Catatan Teroptimasi #${i + 1}');

    return MaterialApp(
      title: 'Week 11 - Performance Optimization',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(title: const Text('Performance Monitor (60 FPS)')),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.teal.shade50,
              padding: const EdgeInsets.all(12),
              child: const Text(
                'ListView.builder + itemExtent: 56 + RepaintBoundary + const',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(child: OptimizedNotesList(titles: notes)),
          ],
        ),
      ),
    );
  }
}
