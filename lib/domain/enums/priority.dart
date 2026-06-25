import 'package:hive/hive.dart';

part 'priority.g.dart';

@HiveType(typeId: 0)
enum Priority {
  @HiveField(0)
  high,

  @HiveField(1)
  medium,

  @HiveField(2)
  low;

  String get label => switch (this) {
        Priority.high => 'Alta',
        Priority.medium => 'Media',
        Priority.low => 'Baja',
      };
}
