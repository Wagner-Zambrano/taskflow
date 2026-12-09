import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'task_search_controls.dart';
import 'task_form_screen.dart';
import 'tasks_view_model.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TasksViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis tareas'),
        actions: [
          IconButton(
            tooltip: 'Actualizar tareas',
            onPressed: viewModel.isLoading || viewModel.isSaving
                ? null
                : () => context.read<TasksViewModel>().loadTasks(),
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: 'Configuración',
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),

      body: _buildBody(context, viewModel),

      // Botón para crear una nueva tarea.
      floatingActionButton: FloatingActionButton.extended(
        onPressed: viewModel.isSaving
            ? null
            : () async {
                final draft = await context.push<TaskDraft>('/new');

                if (!context.mounted || draft == null) return;

                try {
                  await context.read<TasksViewModel>().createTask(
                    draft.title,
                    draft.description,
                    draft.priority,
                  );

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tarea creada correctamente'),
                      ),
                    );
                  }
                } catch (error) {
                  debugPrint('ERROR AL CREAR TAREA: $error');

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error al crear: $error')),
                    );
                  }
                }
              },
        icon: const Icon(Icons.add),
        label: const Text('Nueva tarea'),
      ),
    );
  }

  Widget _buildBody(BuildContext context, TasksViewModel viewModel) {
    // ESTADO 1: CARGANDO.
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // ESTADO 2: ERROR.
    if (viewModel.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 50, color: Colors.red),
            const SizedBox(height: 12),
            Text(viewModel.errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: viewModel.isSaving || viewModel.isLoading
                  ? null
                  : () => context.read<TasksViewModel>().loadTasks(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    // ESTADO 3: LISTA ORIGINAL VACÍA.
    if (viewModel.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 50),
            const SizedBox(height: 12),
            const Text('Todavía no hay tareas para mostrar.'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: viewModel.isSaving || viewModel.isLoading
                  ? null
                  : () => context.read<TasksViewModel>().loadTasks(),
              child: const Text('Actualizar'),
            ),
          ],
        ),
      );
    }

    // ESTADO 4: BÚSQUEDA Y TAREAS DISPONIBLES.
    return Column(
      children: [
        const TaskSearchControls(),

        if (viewModel.visibleTasks.isEmpty)
          const Expanded(
            child: Center(child: Text('No hay resultados para estos filtros.')),
          )
        else
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => context.read<TasksViewModel>().loadTasks(),
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: viewModel.visibleTasks.length,
                itemBuilder: (context, index) {
                  final task = viewModel.visibleTasks[index];

                  return Card(
                    child: ListTile(
                      leading: Icon(
                        task.isCompleted
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                      ),
                      title: Text(task.title),
                      subtitle: Text('Prioridad: ${task.priority}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/task/${task.id}'),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
