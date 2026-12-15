import 'package:flutter_test/flutter_test.dart';
import 'package:week12_testing_qa/task_repository.dart';

class FakeTaskRepository implements TaskRepository {
  FakeTaskRepository({this.tasks = const [], this.error});

  final List<String> tasks;
  final Exception? error;

  @override
  Future<List<String>> getTasks() async {
    if (error != null) throw error!;
    return tasks;
  }
}

void main() {
  group('TaskService dengan FakeTaskRepository', () {
    test('meneruskan data tugas saat repository sukses', () async {
      final service = TaskService(
        FakeTaskRepository(tasks: ['Baca materi', 'Tulis unit test']),
      );

      final result = await service.loadTasks();

      expect(result, ['Baca materi', 'Tulis unit test']);
    });

    test('meneruskan error saat repository gagal (tidak menelan error)', () async {
      final service = TaskService(
        FakeTaskRepository(error: Exception('Koneksi gagal')),
      );

      expect(service.loadTasks(), throwsException);
    });
  });
}
