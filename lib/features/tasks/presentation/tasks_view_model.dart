import 'package:flutter/foundation.dart';

import '../../../core/task_failure.dart';
import '../data/task_repository.dart';
import '../domain/task.dart';

class TasksViewModel extends ChangeNotifier {
  TasksViewModel(this._repository);

  final TaskRepository _repository;

  List<Task> _tasks = [];

  bool isLoading = false;
  bool isSaving = false;
  String? errorMessage;

  // Estado de búsqueda y filtros.
  String query = '';
  bool onlyPending = false;

  // Lista de tareas disponibles.
  List<Task> get tasks => List.unmodifiable(_tasks);

  // Lista derivada para búsqueda y filtros.
  List<Task> get visibleTasks {
    return _tasks.where((task) {
      final matchesText = task.title.toLowerCase().contains(
        query.trim().toLowerCase(),
      );

      final matchesState = !onlyPending || !task.isCompleted;

      return matchesText && matchesState;
    }).toList();
  }

  // Comprueba si la lista está vacía.
  bool get isEmpty => !isLoading && errorMessage == null && _tasks.isEmpty;

  // Actualizar texto de búsqueda.
  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  // Activar o desactivar el filtro de pendientes.
  void setOnlyPending(bool value) {
    onlyPending = value;
    notifyListeners();
  }

  // Limpiar todos los filtros.
  void clearFilters() {
    query = '';
    onlyPending = false;
    notifyListeners();
  }

  // Cargar tareas.
  Future<void> loadTasks() async {
    if (isLoading) return;

    isLoading = true;
    errorMessage = null;

    notifyListeners();

    try {
      _tasks = await _repository.getTasks();
    } on TaskFailure catch (failure) {
      _tasks = [];
      errorMessage = failure.message;
    } catch (error) {
      _tasks = [];
      errorMessage = 'Ocurrió un problema inesperado.';
      debugPrint('Error inesperado: $error');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Crear una tarea.
  Future<void> createTask(
    String title,
    String description,
    String priority,
  ) async {
    if (isSaving) return;

    isSaving = true;
    notifyListeners();

    try {
      final created = await _repository.createTask(
        title,
        description,
        priority,
      );

      _tasks = [..._tasks, created];
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  // Actualizar una tarea.
  Future<void> updateTask(Task task) async {
    if (isSaving) return;

    isSaving = true;
    notifyListeners();

    try {
      await _repository.updateTask(task);

      _tasks = [
        for (final item in _tasks)
          if (item.id == task.id) task else item,
      ];
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  // Eliminar una tarea.
  Future<void> deleteTask(int id) async {
    if (isSaving) return;

    isSaving = true;
    notifyListeners();

    try {
      await _repository.deleteTask(id);

      _tasks = _tasks.where((task) => task.id != id).toList();
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  // Buscar una tarea por identificador.
  Task? findTask(int? id) {
    if (id == null) return null;

    for (final task in _tasks) {
      if (task.id == id) {
        return task;
      }
    }

    return null;
  }

  // Cambiar el estado de una tarea.
  void toggleCompleted(int id) {
    final current = findTask(id);

    if (current == null || isSaving) return;

    final updated = current.copyWith(isCompleted: !current.isCompleted);

    _repository.save(updated);

    _tasks = [
      for (final task in _tasks)
        if (task.id == id) updated else task,
    ];

    notifyListeners();
  }
}
