import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:uuid/uuid.dart';

import '../viewmodels/task_list_viewmodel.dart';
import '../../data/models/task.dart';
import '../../navigation/app_state.dart';

class TaskCreateScreen extends StatefulWidget {
  const TaskCreateScreen({super.key});

  @override
  State<TaskCreateScreen> createState() => _TaskCreateScreenState();
}

class _TaskCreateScreenState extends State<TaskCreateScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = GetIt.I<TaskListViewModel>();
    final appState = GetIt.I<AppState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Yeni Görev oluştur"),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => appState.goHome(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(label: Text("Başlık")),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _descController,
              decoration: const InputDecoration(label: Text("Açıklama")),
              maxLines: 3,
            ),

            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: () async {
                final task = Task(
                  id: const Uuid().v4(),
                  title: _titleController.text.trim(),
                  description: _descController.text.trim(),
                );

                await vm.addTask(task);
                appState.goHome();
              },
              child: const Text("Kaydet"),
            ),
          ],
        ),
      ),
    );
  }
}
