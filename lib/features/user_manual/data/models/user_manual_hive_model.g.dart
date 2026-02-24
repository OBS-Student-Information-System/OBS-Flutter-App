// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_manual_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserManualHiveModelAdapter extends TypeAdapter<UserManualHiveModel> {
  @override
  final int typeId = 8;

  @override
  UserManualHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserManualHiveModel(
      pdfBase64: fields[0] as String,
      sizeBytes: fields[1] as int,
      fetchedAt: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserManualHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.pdfBase64)
      ..writeByte(1)
      ..write(obj.sizeBytes)
      ..writeByte(2)
      ..write(obj.fetchedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserManualHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
