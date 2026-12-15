import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week12_testing_qa/main.dart';

void main() {
  group('TaskFormPage Widget Test', () {
    testWidgets('menampilkan daftar tugas awal', (tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('Daftar Tugas (QA Validated)'), findsOneWidget);
      expect(find.text('Belajar Unit Testing'), findsOneWidget);
      expect(find.text('Buat Widget Test'), findsOneWidget);
    });

    testWidgets('menampilkan pesan error saat input kosong atau spasi', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.byKey(const Key('task_input')), '   ');
      await tester.tap(find.byKey(const Key('add_task_button')));
      await tester.pumpAndSettle();

      expect(find.text('Judul tugas tidak boleh kosong'), findsOneWidget);
    });

    testWidgets('menambahkan tugas valid ke daftar dan membersihkan input', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.byKey(const Key('task_input')), 'Baca materi');
      await tester.tap(find.byKey(const Key('add_task_button')));
      await tester.pumpAndSettle();

      expect(find.text('Baca materi'), findsOneWidget);
      expect(find.text('Judul tugas tidak boleh kosong'), findsNothing);
    });
  });
}
