import 'package:flutter/material.dart';
import 'package:task_flow_mvvm_architecture/data/models/task.dart';
import 'package:task_flow_mvvm_architecture/data/services/task_service.dart';

class TaskListViewModel {
  final TaskService service;

  TaskListViewModel(this.service);

  final tasks = ValueNotifier<List<Task>>([]);

  Future<void> loadTasks() async {
    tasks.value = await service.getAllTasks();
  }

  Future<void> addTask(Task task) async {
    await service.createTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await service.removeTask(id);
    await loadTasks();
  }

  Future<void> toggleTask(String id) async {
    final current = tasks.value;
    final idx = current.indexWhere((t) => t.id == id);
    if (idx == -1) return;

    final toggled = current[idx].copyWith(isDone: !current[idx].isDone);
    final updatedList = List<Task>.from(current);
    updatedList[idx] = toggled;

    tasks.value = updatedList;

    try {
      await service.toggleTask(id);
    } catch (e) {
      tasks.value = current;
      rethrow;
    }
  }
}
