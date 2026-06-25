import '../../domain/models/task.dart';
import '../abstractions/task_repository.dart';
import '../abstractions/task_storage_service.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskStorageService _storage;

  TaskRepositoryImpl(this._storage);

  @override
  List<Task> getAll() => _storage.getAll();

  @override
  Future<void> create(Task task) => _storage.save(task);

  @override
  Future<void> update(Task task) => _storage.save(task);

  @override
  Future<void> delete(String id) => _storage.delete(id);

  @override
  Future<void> clearAll() => _storage.clearAll();
}
