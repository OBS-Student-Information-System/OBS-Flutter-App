// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_info_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PersonalInfoHiveModelAdapter extends TypeAdapter<PersonalInfoHiveModel> {
  @override
  final int typeId = 6;

  @override
  PersonalInfoHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PersonalInfoHiveModel(
      jsonData: fields[0] as String,
      cachedAt: fields[1] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, PersonalInfoHiveModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.jsonData)
      ..writeByte(1)
      ..write(obj.cachedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonalInfoHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
