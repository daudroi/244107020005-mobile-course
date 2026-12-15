import 'package:flutter/material.dart';

/// Widget daftar catatan yang dioptimalkan dengan ListView.builder,
/// itemExtent tetap, const widget, dan RepaintBoundary.
class OptimizedNotesList extends StatelessWidget {
  const OptimizedNotesList({super.key, required this.titles});

  final List<String> titles;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: titles.length,
      itemExtent: 56,
      itemBuilder: (context, index) {
        return RepaintBoundary(
          child: ListTile(
            key: ValueKey('note_$index'),
            title: Text(titles[index]),
          ),
        );
      },
    );
  }
}
