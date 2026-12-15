import 'package:flutter/material.dart';
import 'is_valid_task_title.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 12 - Testing & QA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const TaskFormPage(),
    );
  }
}

class TaskFormPage extends StatefulWidget {
  const TaskFormPage({super.key});

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final _controller = TextEditingController();
  final List<String> _tasks = ['Belajar Unit Testing', 'Buat Widget Test'];
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTask() {
    final text = _controller.text;
    if (!isValidTaskTitle(text)) {
      setState(() => _error = 'Judul tugas tidak boleh kosong');
      return;
    }
    setState(() {
      _error = null;
      _tasks.add(text.trim());
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas (QA Validated)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('task_input'),
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: 'Judul Tugas',
                      errorText: _error,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  key: const Key('add_task_button'),
                  onPressed: _addTask,
                  child: const Text('Tambah'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _tasks.length,
                itemBuilder: (context, i) => ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(_tasks[i]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
