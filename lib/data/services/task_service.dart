import 'package:task_flow_mvvm_architecture/data/models/task.dart';
import 'package:task_flow_mvvm_architecture/data/repositories/task_repository.dart';

class TaskService {
  final TaskRepository repository;

  TaskService(this.repository);

  Future<void> createTask(Task task) async {
    repository.addTask(task);
  }

  Future<List<Task>> getAllTasks() async {
    return repository.fetchTasks();
  }

  Future<void> editTask(Task task) async {
    repository.updateTask(task);
  }

  Future<void> removeTask(String id) async {
    repository.deleteTask(id);
  }

  Future<void> toggleTask(String id) async {
    final tasks = await repository.fetchTasks();
    final task = tasks.firstWhere((t) => t.id == id);
    final updated = task.copyWith(isDone: !task.isDone);
    return repository.updateTask(updated);
  }
}
