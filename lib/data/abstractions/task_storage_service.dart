import '../../domain/models/task.dart';

abstract class TaskStorageService {
  List<Task> getAll();
  Future<void> save(Task task);
  Future<void> delete(String id);
  Future<void> clearAll();
}
