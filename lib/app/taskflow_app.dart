import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_theme.dart';
import '../core/settings_screen.dart';
import '../core/user_preferences.dart';
import '../features/tasks/presentation/task_detail_screen.dart';
import '../features/tasks/presentation/task_list_screen.dart';
import '../features/tasks/presentation/task_form_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    // Pantalla principal: lista de tareas.
    GoRoute(path: '/', builder: (context, state) => const TaskListScreen()),

    // Pantalla de detalle de una tarea.
    GoRoute(
      path: '/task/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');

        return TaskDetailScreen(taskId: id);
      },
    ),

    // Pantalla para crear una nueva tarea.
    GoRoute(path: '/new', builder: (context, state) => const TaskFormScreen()),

    // Pantalla de configuración para guardar el nombre.
    GoRoute(
      path: '/settings',
      builder: (context, state) {
        return SettingsScreen(
          preferences: UserPreferences(SharedPreferencesAsync()),
        );
      },
    ),
  ],
);

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'TaskFlow',
      theme: appTheme,
      routerConfig: appRouter,
    );
  }
}
