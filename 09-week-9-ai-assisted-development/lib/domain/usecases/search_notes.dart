class NoteItem {
  const NoteItem({required this.id, required this.title, required this.body});

  final int id;
  final String title;
  final String body;
}

class SearchNotes {
  const SearchNotes();

  List<NoteItem> call(List<NoteItem> notes, String query) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) {
      return notes;
    }
    return notes
        .where((note) => note.title.toLowerCase().contains(trimmed))
        .toList();
  }
}
