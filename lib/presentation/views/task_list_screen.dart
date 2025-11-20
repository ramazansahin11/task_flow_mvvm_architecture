import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../data/models/task.dart';
import '../viewmodels/task_list_viewmodel.dart';
import '../../navigation/app_state.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final vm = GetIt.I<TaskListViewModel>();
  @override
  void initState() {
    super.initState();
    vm.loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    final appState = GetIt.I<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text("Görev Listesi")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          appState.createTask();
        },
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder<List<Task>>(
        valueListenable: vm.tasks,
        builder: (_, tasks, __) {
          if (tasks.isEmpty) {
            return const Center(child: Text("Henüz görev oluşturulmadı."));
          }

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (_, index) {
              final task = tasks[index];

              return ListTile(
                title: Text(task.title),
                subtitle: Text(task.description),
                trailing: Icon(
                  task.isDone ? Icons.check_circle : Icons.circle_outlined,
                  color: task.isDone ? Colors.green : Colors.grey,
                ),
                onTap: () => appState.selectTask(task.id),
              );
            },
          );
        },
      ),
    );
  }
}
