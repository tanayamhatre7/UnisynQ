import 'package:hive/hive.dart';

part 'assignment_model.g.dart';

@HiveType(typeId: 0)
class AssignmentModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String subject;

  @HiveField(2)
  DateTime dueDate;

  @HiveField(3)
  bool isCompleted;

  AssignmentModel({
    required this.title,
    required this.subject,
    required this.dueDate,
    this.isCompleted = false,
  });
}