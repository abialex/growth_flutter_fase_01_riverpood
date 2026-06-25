import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/task_provider.dart';
import '../widgets/empty_task_list.dart';
import '../widgets/task_form_dialog.dart';
import '../widgets/task_list_item.dart';
import 'task_detail_screen.dart';
import 'task_form_screen.dart';

class TaskListScreen extends ConsumerWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(taskProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tareas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Eliminar todo',
            onPressed: () => _onClearAll(context, ref),
          ),
        ],
      ),
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (tasks) {
          if (tasks.isEmpty) {
            return EmptyTaskList(
              onCreateTap: () => _onCreateTask(context, ref),
            );
          }
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskListItem(
                title: task.title,
                priorityLabel: task.priority.label,
                isCompleted: task.isCompleted,
                onToggleComplete: () =>
                    ref.read(taskProvider.notifier).toggleComplete(task.id),
                onEdit: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TaskFormScreen(
                      initialTitle: task.title,
                      initialDescription: task.description,
                      initialPriority: task.priority,
                      onSave: ({required title, required description, required priority}) =>
                          ref.read(taskProvider.notifier).editTask(
                                id: task.id,
                                title: title,
                                description: description,
                                priority: priority,
                              ),
                    ),
                  ),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TaskDetailScreen(taskId: task.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onCreateTask(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _onCreateTask(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => TaskFormDialog(
        title: 'Nueva tarea',
        onSave: ({required title, required description, required priority}) =>
            ref.read(taskProvider.notifier).create(
                  title: title,
                  description: description,
                  priority: priority,
                ),
      ),
    );
  }

  Future<void> _onClearAll(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar todo'),
        content: const Text('¿Estás seguro? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(taskProvider.notifier).clearAll();
    }
  }
}
