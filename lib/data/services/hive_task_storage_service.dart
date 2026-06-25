import 'package:hive/hive.dart';
import '../../domain/models/task.dart';
import '../abstractions/task_storage_service.dart';

class HiveTaskStorageService implements TaskStorageService {
  Box<Task> get _box => Hive.box<Task>('tasks');

  @override
  List<Task> getAll() => _box.values.toList();

  @override
  Future<void> save(Task task) => _box.put(task.id, task);

  @override
  Future<void> delete(String id) => _box.delete(id);

  @override
  Future<void> clearAll() => _box.clear();
}
