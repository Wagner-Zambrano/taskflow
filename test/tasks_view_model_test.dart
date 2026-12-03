import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/task_failure.dart';
import 'package:flutter_application_1/features/tasks/domain/task.dart';
import 'package:flutter_application_1/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

class FailingTaskRepository extends FakeTaskRepository {
  @override
  Future<List<Task>> getTasks() async {
    throw const TaskFailure('Error de prueba.');
  }
}

void main() {
  test('lista vacía después de cargar cero tareas', () async {
    final model = TasksViewModel(FakeTaskRepository());

    await model.loadTasks();

    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('carga correctamente las tareas del repositorio', () async {
    final task = Task(
      id: 1,
      title: 'Estudiar Flutter',
      description: 'Preparar pruebas',
      priority: 'Alta',
      isCompleted: false,
      userId: 1,
    );

    final model = TasksViewModel(
      FakeTaskRepository([task]),
    );

    await model.loadTasks();

    expect(model.tasks.length, 1);
    expect(model.tasks.first.title, 'Estudiar Flutter');
    expect(model.errorMessage, isNull);
  });

  test('muestra el mensaje cuando falla la carga', () async {
    final model = TasksViewModel(FailingTaskRepository());

    await model.loadTasks();

    expect(model.errorMessage, 'Error de prueba.');
    expect(model.isLoading, isFalse);
  });
}
