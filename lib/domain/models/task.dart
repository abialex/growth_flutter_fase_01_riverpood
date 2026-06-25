import 'package:hive/hive.dart';
import '../enums/priority.dart';

part 'task.g.dart';

@HiveType(typeId: 1)
class Task extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  Priority priority;

  @HiveField(4)
  DateTime? dueDate;

  @HiveField(5)
  bool isCompleted;

  @HiveField(6)
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.priority,
    this.dueDate,
    this.isCompleted = false,
    required this.createdAt,
  });
}
