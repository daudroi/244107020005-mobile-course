import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week9_ai_assisted_development/domain/usecases/search_notes.dart';
import 'package:week9_ai_assisted_development/presentation/notes_search_page.dart';

void main() {
  const searchNotes = SearchNotes();
  const sampleNotes = [
    NoteItem(id: 1, title: 'Belanja Bulanan', body: 'Beras, minyak'),
    NoteItem(id: 2, title: 'Tugas Mobile', body: 'Clean Architecture'),
    NoteItem(id: 3, title: 'Daftar Belanja', body: 'Sayur dan buah'),
  ];

  group('SearchNotes UseCase', () {
    test('query kosong mengembalikan semua catatan', () {
      expect(searchNotes(sampleNotes, ' '), hasLength(3));
    });

    test('filter abaikan huruf besar/kecil', () {
      expect(searchNotes(sampleNotes, 'belanja'), hasLength(2));
    });

    test('query tak cocok kembalikan kosong', () {
      expect(searchNotes(sampleNotes, 'zzz-tak-ada'), isEmpty);
    });
  });

  testWidgets('NotesSearchPage menampilkan empty state saat tidak cocok', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: NotesSearchPage(notes: sampleNotes)),
    );

    await tester.enterText(find.byKey(const Key('search_field')), 'zzz');
    await tester.pump();

    expect(find.text('Tidak ada catatan yang cocok'), findsOneWidget);
  });
}
