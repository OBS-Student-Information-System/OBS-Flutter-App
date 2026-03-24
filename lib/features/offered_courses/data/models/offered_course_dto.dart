import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/offered_course_entity.dart';

part 'offered_course_dto.freezed.dart';
part 'offered_course_dto.g.dart';

@freezed
class OfferedCourseDto with _$OfferedCourseDto {
  const factory OfferedCourseDto({
    @JsonKey(name: 'branch') @Default('') String branch,
    @JsonKey(name: 'course_code') @Default('') String courseCode,
    @JsonKey(name: 'course_name') @Default('') String courseName,
    @JsonKey(name: 'class_year') @Default('') String classYear,
    @JsonKey(name: 'u_hours') num? uHours,
    @JsonKey(name: 'l_hours') num? lHours,
    @JsonKey(name: 't_hours') num? tHours,
    @JsonKey(name: 'is_mandatory') bool? isMandatory,
    @JsonKey(name: 'credit') num? credit,
    @JsonKey(name: 'ects') num? ects,
  }) = _OfferedCourseDto;

  factory OfferedCourseDto.fromJson(Map<String, dynamic> json) =>
      _$OfferedCourseDtoFromJson(json);
}

extension OfferedCourseDtoMapper on OfferedCourseDto {
  OfferedCourseEntity toEntity() => OfferedCourseEntity(
        branch: branch,
        courseCode: courseCode,
        courseName: courseName,
        classYear: classYear,
        uHours: uHours?.toInt(),
        lHours: lHours?.toInt(),
        tHours: tHours?.toInt(),
        isMandatory: isMandatory,
        credit: credit?.toDouble(),
        ects: ects?.toDouble(),
      );
}
