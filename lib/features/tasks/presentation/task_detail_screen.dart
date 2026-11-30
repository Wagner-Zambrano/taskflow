import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'tasks_view_model.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final int? taskId;

  // PUNTO 8: EDITAR EL TÍTULO
  Future<void> _editTask(
    BuildContext context,
    dynamic task,
  ) async {
    final controller = TextEditingController(
      text: task.title,
    );

    final newTitle = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Editar título'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Título',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(
                dialogContext,
                controller.text.trim(),
              );
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    controller.dispose();

    if (!context.mounted ||
        newTitle == null ||
        newTitle.length < 3) {
      return;
    }

    try {
      await context.read<TasksViewModel>().updateTask(
            task.copyWith(title: newTitle),
          );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tarea actualizada correctamente'),
          ),
        );
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo actualizar la tarea'),
          ),
        );
      }
    }
  }

  // PUNTO 9: ELIMINAR LA TAREA
  Future<void> _deleteTask(
    BuildContext context,
    dynamic task,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: Text(
          '¿Estás seguro de eliminar "${task.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    try {
      await context.read<TasksViewModel>().deleteTask(task.id);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tarea eliminada correctamente'),
          ),
        );

        context.pop();
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo eliminar la tarea'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final task = context.watch<TasksViewModel>().findTask(taskId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de tarea'),
      ),
      body: task == null
          ? const Center(
              child: Text('No se encontró esta tarea.'),
            )
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  task.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: 16),

                Text(task.description),

                const SizedBox(height: 16),

                Text('Identificador: ${task.id}'),
                Text('Prioridad: ${task.priority}'),
                Text('Usuario: ${task.userId}'),

                Text(
                  task.isCompleted
                      ? 'Estado: completada'
                      : 'Estado: pendiente',
                ),

                const SizedBox(height: 24),

                // MARCAR COMO COMPLETADA O PENDIENTE
                ElevatedButton.icon(
                  onPressed: () {
                    context
                        .read<TasksViewModel>()
                        .toggleCompleted(task.id);
                  },
                  icon: const Icon(Icons.check),
                  label: Text(
                    task.isCompleted
                        ? 'Marcar como pendiente'
                        : 'Marcar como completada',
                  ),
                ),

                const SizedBox(height: 12),

                // PUNTO 8: BOTÓN EDITAR
                ElevatedButton.icon(
                  onPressed: () => _editTask(context, task),
                  icon: const Icon(Icons.edit),
                  label: const Text('Editar título'),
                ),

                const SizedBox(height: 12),

                // PUNTO 9: BOTÓN ELIMINAR
               SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () => _deleteTask(context, task),
    icon: const Icon(Icons.delete),
    label: const Text('Eliminar tarea'),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.all(16),
    ),
  ),
),
              ],
            ),
    );
  }
}
