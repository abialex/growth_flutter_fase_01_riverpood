import '../../domain/models/task.dart';

abstract class TaskRepository {
  List<Task> getAll();
  Future<void> create(Task task);
  Future<void> update(Task task);
  Future<void> delete(String id);
  Future<void> clearAll();
}
