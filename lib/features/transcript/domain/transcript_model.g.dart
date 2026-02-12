// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcript_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TranscriptAdapter extends TypeAdapter<Transcript> {
  @override
  final int typeId = 5;

  @override
  Transcript read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Transcript(
      pdfBase64: fields[0] as String,
      fetchedAt: fields[1] as DateTime,
      sizeBytes: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Transcript obj) {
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
      other is TranscriptAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
