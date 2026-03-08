import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/department_schedule_lesson_entity.dart';

part 'department_schedule_lesson_dto.freezed.dart';
part 'department_schedule_lesson_dto.g.dart';

@freezed
class DepartmentScheduleLessonDto with _$DepartmentScheduleLessonDto {
  const factory DepartmentScheduleLessonDto({
    @Default('') String time,
    @Default('') String code,
    @Default('') String name,
    @Default('') String location,
    @Default('') String lecturer,
    @JsonKey(name: 'is_practice') @Default(false) bool isPractice,
  }) = _DepartmentScheduleLessonDto;

  factory DepartmentScheduleLessonDto.fromJson(Map<String, dynamic> json) =>
      _$DepartmentScheduleLessonDtoFromJson(json);
}

extension DepartmentScheduleLessonDtoMapper on DepartmentScheduleLessonDto {
  DepartmentScheduleLessonEntity toEntity() => DepartmentScheduleLessonEntity(
        time: time,
        code: code,
        name: name,
        location: location,
        lecturer: lecturer,
        isPractice: isPractice,
      );
}
