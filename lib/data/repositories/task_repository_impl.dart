import 'package:task_flow_mvvm_architecture/data/models/task.dart';
import 'package:task_flow_mvvm_architecture/data/repositories/task_repository.dart';

class TaskRepositoryImpl extends TaskRepository {
  final List<Task> _tasks = [];
  @override
  Future<void> addTask(Task task) async {
    _tasks.add(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((t) => t.id == id);
  }

  @override
  Future<List<Task>> fetchTasks() async {
    return _tasks;
  }

  @override
  Future<void> updateTask(Task task) async {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) _tasks[index] = task;
  }
}
