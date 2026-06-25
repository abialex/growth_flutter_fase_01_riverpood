import 'package:flutter/material.dart';

class TaskListItem extends StatelessWidget {
  final String title;
  final String priorityLabel;
  final bool isCompleted;
  final VoidCallback onToggleComplete;
  final VoidCallback onEdit;
  final VoidCallback onTap;

  const TaskListItem({
    super.key,
    required this.title,
    required this.priorityLabel,
    required this.isCompleted,
    required this.onToggleComplete,
    required this.onEdit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: isCompleted,
        onChanged: (_) => onToggleComplete(),
      ),
      title: Text(
        title,
        style: isCompleted
            ? const TextStyle(decoration: TextDecoration.lineThrough)
            : null,
      ),
      subtitle: Text(priorityLabel),
      trailing: IconButton(
        icon: const Icon(Icons.edit_outlined),
        onPressed: onEdit,
      ),
      onTap: onTap,
    );
  }
}
