/// Kontrak sumber data tugas agar mudah diganti dengan fake pada pengujian.
abstract interface class TaskRepository {
  Future<List<String>> getTasks();
}

/// Layanan bisnis untuk memuat daftar tugas dari [TaskRepository].
class TaskService {
  TaskService(this._repository);

  final TaskRepository _repository;

  Future<List<String>> loadTasks() {
    return _repository.getTasks();
  }
}
