import 'package:flutter/material.dart';
import '../../domain/enums/priority.dart';

class TaskFormDialog extends StatefulWidget {
  final String title;
  final String? initialTitle;
  final String? initialDescription;
  final Priority? initialPriority;
  final Future<void> Function({
    required String title,
    required String description,
    required Priority priority,
  }) onSave;

  const TaskFormDialog({
    super.key,
    required this.title,
    required this.onSave,
    this.initialTitle,
    this.initialDescription,
    this.initialPriority,
  });

  @override
  State<TaskFormDialog> createState() => _TaskFormDialogState();
}

class _TaskFormDialogState extends State<TaskFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late Priority _selectedPriority;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle ?? '');
    _descriptionController = TextEditingController(text: widget.initialDescription ?? '');
    _selectedPriority = widget.initialPriority ?? Priority.medium;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) return;
    await widget.onSave(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      priority: _selectedPriority,
    );
    if (mounted) Navigator.of(context).pop();
  }

  void _onCancel() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Título'),
              textCapitalization: TextCapitalization.sentences,
              maxLength: 100,
              validator: (value) {
                if (value == null || value.trim().isEmpty) return 'El título es requerido';
                if (value.trim().length < 3) return 'Mínimo 3 caracteres';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Descripción'),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
              maxLength: 300,
              validator: (value) {
                if (value != null && value.trim().length > 300) {
                  return 'Máximo 300 caracteres';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Priority>(
              initialValue: _selectedPriority,
              decoration: const InputDecoration(labelText: 'Prioridad'),
              items: Priority.values
                  .map((priority) => DropdownMenuItem(
                        value: priority,
                        child: Text(priority.label),
                      ))
                  .toList(),
              onChanged: (priority) {
                if (priority != null) setState(() => _selectedPriority = priority);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _onCancel,
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _onSave,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
