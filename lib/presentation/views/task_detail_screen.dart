import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../data/models/task.dart';
import '../viewmodels/task_list_viewmodel.dart';
import '../../navigation/app_state.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final vm = GetIt.I<TaskListViewModel>();
    final appState = GetIt.I<AppState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Görev Detayı"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => appState.goHome(),
        ),
      ),
      body: ValueListenableBuilder<List<Task>>(
        valueListenable: vm.tasks,
        builder: (_, tasks, _) {
          final index = tasks.indexWhere((t) => t.id == taskId);

          if (index == -1) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Görev bulunamadı',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => appState.goHome(),
                      child: const Text('Geri Dön'),
                    ),
                  ],
                ),
              ),
            );
          }

          final task = tasks[index];

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                Text(
                  task.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Text(
                      "Durum:",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      task.isDone ? Icons.check_circle : Icons.circle_outlined,
                      color: task.isDone ? Colors.green : Colors.grey,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: .spaceAround,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        vm.toggleTask(task.id);
                      },
                      child: Text(
                        task.isDone
                            ? "Tamamlanmadı Olarak İşaretle"
                            : "Tamamlandı Olarak İşaretle",
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        vm.deleteTask(task.id);
                        appState.goHome();
                      },
                      child: Text('Sil'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
