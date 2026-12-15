import 'package:flutter_test/flutter_test.dart';
import 'package:week7_clean_architecture/features/notes/domain/entities/note.dart';
import 'package:week7_clean_architecture/features/notes/domain/usecases/search_notes.dart';

void main() {
  const searchNotes = SearchNotes();
  final sampleNotes = [
    Note(
      id: 1,
      title: 'Belanja Bulanan',
      body: 'Beras, minyak, gula',
      updatedAt: DateTime(2026, 1, 1),
    ),
    Note(
      id: 2,
      title: 'Tugas Kuliah Mobile',
      body: 'Clean Architecture',
      updatedAt: DateTime(2026, 1, 2),
    ),
    Note(
      id: 3,
      title: 'Daftar Belanja Minggu Ini',
      body: 'Sayur dan buah',
      updatedAt: DateTime(2026, 1, 3),
    ),
  ];

  group('SearchNotes UseCase Test', () {
    test('query kosong mengembalikan seluruh catatan', () {
      expect(searchNotes(sampleNotes, '   '), hasLength(3));
    });

    test('filter abaikan huruf besar/kecil (case-insensitive)', () {
      expect(searchNotes(sampleNotes, 'belanja'), hasLength(2));
    });

    test('query tak cocok mengembalikan list kosong', () {
      expect(searchNotes(sampleNotes, 'zzz-tak-ada'), isEmpty);
    });
  });
}
