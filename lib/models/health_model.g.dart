// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HealthLogAdapter extends TypeAdapter<HealthLog> {
  @override
  final int typeId = 1;

  @override
  HealthLog read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HealthLog(
      waterIntake: fields[0] as double,
      sleepHours: fields[1] as double,
      weight: fields[2] as double,
      date: fields[3] as DateTime,
      note: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, HealthLog obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.waterIntake)
      ..writeByte(1)
      ..write(obj.sleepHours)
      ..writeByte(2)
      ..write(obj.weight)
      ..writeByte(3)
      ..write(obj.date)
      ..writeByte(4)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthLogAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
