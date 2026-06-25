import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/task_provider.dart';

class TaskDetailScreen extends ConsumerWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(taskProvider);

    return tasksAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(body: Center(child: Text('Error: $error'))),
      data: (tasks) {
        final task = tasks.where((task) => task.id == taskId).firstOrNull;

        if (task == null) {
          return const Scaffold(body: Center(child: Text('Tarea no encontrada')));
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Detalle de tarea'),
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Eliminar',
                onPressed: () => _onDelete(context, ref),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _DetailRow(label: 'Título', value: task.title),
              if (task.description.isNotEmpty)
                _DetailRow(label: 'Descripción', value: task.description),
              _DetailRow(label: 'Prioridad', value: task.priority.label),
              _DetailRow(
                label: 'Fecha límite',
                value: task.dueDate != null
                    ? '${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}'
                    : 'Sin fecha límite',
              ),
              _DetailRow(
                label: 'Creada el',
                value:
                    '${task.createdAt.day}/${task.createdAt.month}/${task.createdAt.year}',
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _onDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: const Text('¿Estás seguro de que deseas eliminar esta tarea?'),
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

    if (confirmed == true && context.mounted) {
      final navigator = Navigator.of(context);
      await ref.read(taskProvider.notifier).delete(taskId);
      navigator.pop();
    }
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: 2),
          Text(value, style: Theme.of(context).textTheme.bodyLarge),
          const Divider(),
        ],
      ),
    );
  }
}
