import 'package:flutter/material.dart';
import 'domain/usecases/search_notes.dart';
import 'presentation/notes_search_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const sampleNotes = [
      NoteItem(id: 1, title: 'Belanja Bulanan', body: 'Beras, minyak, gula'),
      NoteItem(id: 2, title: 'Tugas Mobile', body: 'Clean Architecture'),
      NoteItem(id: 3, title: 'Daftar Belanja', body: 'Sayur dan buah'),
    ];

    return MaterialApp(
      title: 'Week 9 - Search Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const NotesSearchPage(notes: sampleNotes),
    );
  }
}
