import 'package:hive/hive.dart';

part 'health_model.g.dart';

@HiveType(typeId: 1)
class HealthLog extends HiveObject {
  @HiveField(0)
  double waterIntake; // in liters

  @HiveField(1)
  double sleepHours;

  @HiveField(2)
  double weight;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  String? note;

  HealthLog({
    required this.waterIntake,
    required this.sleepHours,
    required this.weight,
    required this.date,
    this.note,
  });
}
