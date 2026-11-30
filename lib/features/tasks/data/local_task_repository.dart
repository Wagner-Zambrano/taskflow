import '../domain/task.dart';
import 'task_repository.dart';

class LocalTaskRepository implements TaskRepository {
  final List<Task> _tasks = [
    const Task(
      id: 1,
      title: 'Diseñar la pantalla principal',
      description: 'Crear el panel de bienvenida de TaskFlow con el nombre del estudiante y un mensaje motivacional.',
      priority: 'Alta',
      isCompleted: true,
      userId: 1,
    ),
    const Task(
      id: 2,
      title: 'Crear el modelo Task',
      description: 'Definir los atributos de cada tarea: identificador, título, descripción, prioridad, estado y usuario.',
      priority: 'Alta',
      isCompleted: false,
      userId: 1,
    ),
    const Task(
      id: 3,
      title: 'Implementar el listado',
      description:
          'Mostrar las tareas registradas utilizando ListView.builder.',
      priority: 'Alta',
      isCompleted: false,
      userId: 1,
    ),
    const Task(
      id: 4,
      title: 'Crear TaskCard',
      description: 'Diseñar una tarjeta reutilizable para mostrar la información de cada tarea.',
      priority: 'Media',
      isCompleted: false,
      userId: 1,
    ),
    const Task(
      id: 5,
      title: 'Implementar la navegación',
      description: 'Permitir navegar desde el listado hasta la pantalla de detalle de cada tarea.',
      priority: 'Media',
      isCompleted: false,
      userId: 1,
    ),
  ];

  // Obtener todas las tareas locales.
  @override
  Future<List<Task>> getTasks() async {
    return List.unmodifiable(_tasks);
  }

  // Guardar los cambios de una tarea.
  @override
  void save(Task task) {
    final index = _tasks.indexWhere((item) => item.id == task.id);

    if (index == -1) return;

    _tasks[index] = task;
  }

  // Crear una tarea local.
  @override
  Future<Task> createTask(
    String title,
    String description,
    String priority,
  ) async {
    final nextId = _tasks.isEmpty
        ? 1
        : _tasks.map((task) => task.id).reduce((a, b) => a > b ? a : b) + 1;

    final task = Task(
      id: nextId,
      title: title,
      description: description,
      priority: priority,
      isCompleted: false,
      userId: 1,
    );

    _tasks.add(task);

    return task;
  }

  // Actualizar una tarea local.
  @override
  Future<void> updateTask(Task task) async {
    save(task);
  }

  // Eliminar una tarea local.
  @override
  Future<void> deleteTask(int id) async {
    _tasks.removeWhere((task) => task.id == id);
  }
}
