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
            onPressed: viewModel.isLoading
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
      floatingActionButton: FloatingActionButton.extended(
        tooltip: 'Crear una nueva tarea',
        onPressed: () async {
          final draft = await context.push<TaskDraft>('/new');
          if (!context.mounted || draft == null) return;

          try {
            await context.read<TasksViewModel>().createTask(
              draft.title,
              draft.description,
              draft.priority,
            );

            if (context.mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Tarea creada')));
            }
          } catch (_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No se pudo crear la tarea')),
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
    if (viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(semanticsLabel: 'Cargando tareas'),
      );
    }

    if (viewModel.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(viewModel.errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.read<TasksViewModel>().loadTasks(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    // Sesión 14: obtener las tareas filtradas.
    final visibleTasks = viewModel.visibleTasks;

    return RefreshIndicator(
      onRefresh: () => context.read<TasksViewModel>().loadTasks(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          // Sesión 14: controles de búsqueda y filtros.
          const TaskSearchControls(),

          const SizedBox(height: 12),

          // Mostrar mensaje si no existen tareas.
          if (viewModel.isEmpty)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Todavía no hay tareas para mostrar.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<TasksViewModel>().loadTasks(),
                    child: const Text('Actualizar'),
                  ),
                ],
              ),
            )
          // Mostrar mensaje si la búsqueda no tiene resultados.
          else if (visibleTasks.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 48),
                    SizedBox(height: 12),
                    Text(
                      'No hay tareas que coincidan con los filtros.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          // Mostrar únicamente las tareas filtradas.
          else
            for (final task in visibleTasks)
              Card(
                child: ListTile(
                  leading: Icon(
                    task.isCompleted
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    semanticLabel: task.isCompleted
                        ? 'Tarea completada'
                        : 'Tarea pendiente',
                  ),
                  title: Text(task.title),
                  subtitle: Text('Prioridad: ${task.priority}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/task/${task.id}'),
                ),
              ),
        ],
      ),
    );
  }
}
