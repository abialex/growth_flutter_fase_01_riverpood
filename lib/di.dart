import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/abstractions/task_repository.dart';
import 'data/abstractions/task_storage_service.dart';
import 'data/repositories/hive_task_repository.dart';
import 'data/services/hive_task_storage_service.dart';

final taskStorageServiceProvider = Provider<TaskStorageService>(
  (_) => HiveTaskStorageService(),
);

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(ref.read(taskStorageServiceProvider));
});
