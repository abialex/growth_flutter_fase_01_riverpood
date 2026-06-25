import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../data/abstractions/task_repository.dart';
import '../di.dart';
import '../domain/enums/priority.dart';
import '../domain/models/task.dart';

class TaskNotifier extends AsyncNotifier<List<Task>> {
  TaskRepository get _repository => ref.read(taskRepositoryProvider);

  @override
  Future<List<Task>> build() async => _repository.getAll();

  Future<void> create({
    required String title,
    String description = '',
    required Priority priority,
    DateTime? dueDate,
  }) async {
    final task = Task(
      id: const Uuid().v4(),
      title: title,
      description: description,
      priority: priority,
      dueDate: dueDate,
      createdAt: DateTime.now(),
    );
    await _repository.create(task);
    state = AsyncData([...state.value ?? [], task]);
  }

  Future<void> editTask({
    required String id,
    required String title,
    String description = '',
    required Priority priority,
    DateTime? dueDate,
  }) async {
    final tasks = [...(state.value ?? <Task>[])];
    final index = tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    tasks[index].title = title;
    tasks[index].description = description;
    tasks[index].priority = priority;
    tasks[index].dueDate = dueDate;
    await _repository.update(tasks[index]);
    state = AsyncData(tasks);
  }

  Future<void> delete(String id) async {
    await _repository.delete(id);
    state = AsyncData((state.value ?? []).where((task) => task.id != id).toList());
  }

  Future<void> toggleComplete(String id) async {
    final tasks = [...(state.value ?? <Task>[])];
    final index = tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;
    tasks[index].isCompleted = !tasks[index].isCompleted;
    await _repository.update(tasks[index]);
    state = AsyncData(tasks);
  }

  Future<void> clearAll() async {
    await _repository.clearAll();
    state = const AsyncData([]);
  }
}

final taskProvider = AsyncNotifierProvider<TaskNotifier, List<Task>>(
  TaskNotifier.new,
);
