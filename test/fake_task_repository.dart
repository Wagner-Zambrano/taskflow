import 'package:flutter_application_1/features/tasks/data/task_repository.dart';
import 'package:flutter_application_1/features/tasks/domain/task.dart';

class FakeTaskRepository implements TaskRepository {
  FakeTaskRepository([List<Task>? initialItems])
      : items = List.of(initialItems ?? []);

  final List<Task> items;

  @override
  Future<List<Task>> getTasks() async {
    return List.of(items);
  }

  @override
  void save(Task task) {
    final index = items.indexWhere((item) => item.id == task.id);

    if (index >= 0) {
      items[index] = task;
    }
  }

  @override
  Future<Task> createTask(
    String title,
    String description,
    String priority,
  ) async {
    final task = Task(
      id: items.isEmpty
          ? 1
          : items.map((item) => item.id).reduce(
                (a, b) => a > b ? a : b,
              ) + 1,
      title: title,
      description: description,
      priority: priority,
      isCompleted: false,
      userId: 1,
    );

    items.add(task);
    return task;
  }

  @override
  Future<void> updateTask(Task task) async {
    save(task);
  }

  @override
  Future<void> deleteTask(int id) async {
    items.removeWhere((task) => task.id == id);
  }
}
