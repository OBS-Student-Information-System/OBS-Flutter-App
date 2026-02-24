// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TranscriptHiveModelAdapter extends TypeAdapter<TranscriptHiveModel> {
  @override
  final int typeId = 5;

  @override
  TranscriptHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TranscriptHiveModel(
      pdfBase64: fields[0] as String,
      fetchedAt: fields[1] as DateTime,
      sizeBytes: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, TranscriptHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.pdfBase64)
      ..writeByte(1)
      ..write(obj.fetchedAt)
      ..writeByte(2)
      ..write(obj.sizeBytes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TranscriptHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
