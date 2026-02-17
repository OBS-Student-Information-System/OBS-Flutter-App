// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CalendarEntityAdapter extends TypeAdapter<CalendarEntity> {
  @override
  final int typeId = 4;

  @override
  CalendarEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CalendarEntity(
      name: fields[0] as String,
      startDate: fields[1] as String,
      endDate: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CalendarEntity obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.startDate)
      ..writeByte(2)
      ..write(obj.endDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalendarEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
