import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/enums/priority.dart';
import '../../domain/models/task.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PriorityAdapter());
    Hive.registerAdapter(TaskAdapter());
    await Hive.openBox<Task>('tasks');
  }
}
