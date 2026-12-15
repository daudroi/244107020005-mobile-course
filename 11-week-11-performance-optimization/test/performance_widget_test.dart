import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/optimized_notes_list.dart';

void main() {
  testWidgets('OptimizedNotesList merender item secara lazy', (tester) async {
    final items = List.generate(100, (i) => 'Catatan #$i');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OptimizedNotesList(titles: items),
        ),
      ),
    );

    expect(find.text('Catatan #0'), findsOneWidget);
    expect(find.text('Catatan #99'), findsNothing);
  });
}
