// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GradeEntityAdapter extends TypeAdapter<GradeEntity> {
  @override
  final int typeId = 2;

  @override
  GradeEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GradeEntity(
      courseCode: fields[0] as String,
      courseName: fields[1] as String,
      termId: fields[6] as String,
      midterm: fields[2] as String?,
      finalExam: fields[3] as String?,
      makeup: fields[4] as String?,
      letterGrade: fields[5] as String?,
      isNew: fields[7] as bool,
      fetchedAt: fields[8] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, GradeEntity obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.courseCode)
      ..writeByte(1)
      ..write(obj.courseName)
      ..writeByte(2)
      ..write(obj.midterm)
      ..writeByte(3)
      ..write(obj.finalExam)
      ..writeByte(4)
      ..write(obj.makeup)
      ..writeByte(5)
      ..write(obj.letterGrade)
      ..writeByte(6)
      ..write(obj.termId)
      ..writeByte(7)
      ..write(obj.isNew)
      ..writeByte(8)
      ..write(obj.fetchedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GradeEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
