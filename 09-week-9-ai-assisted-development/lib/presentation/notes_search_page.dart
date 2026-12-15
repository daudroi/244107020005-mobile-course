import 'package:flutter/material.dart';
import '../domain/usecases/search_notes.dart';

class NotesSearchPage extends StatefulWidget {
  const NotesSearchPage({super.key, required this.notes});

  final List<NoteItem> notes;

  @override
  State<NotesSearchPage> createState() => _NotesSearchPageState();
}

class _NotesSearchPageState extends State<NotesSearchPage> {
  final _searchNotes = const SearchNotes();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _searchNotes(widget.notes, _query);

    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              key: const Key('search_field'),
              decoration: const InputDecoration(
                hintText: 'Cari judul catatan...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('Tidak ada catatan yang cocok'))
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final note = filtered[index];
                      return ListTile(
                        title: Text(note.title),
                        subtitle: Text(note.body),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
