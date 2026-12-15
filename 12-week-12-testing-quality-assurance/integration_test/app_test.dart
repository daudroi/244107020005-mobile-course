import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:week12_testing_qa/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('pengguna dapat menambahkan tugas pada alur utama', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('task_input')), 'Uji Integrasi');
    await tester.tap(find.byKey(const Key('add_task_button')));
    await tester.pumpAndSettle();

    expect(find.text('Uji Integrasi'), findsOneWidget);
  });
}
