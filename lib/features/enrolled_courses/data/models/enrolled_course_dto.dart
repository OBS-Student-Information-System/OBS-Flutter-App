import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/enrolled_course_entity.dart';

part 'enrolled_course_dto.freezed.dart';
part 'enrolled_course_dto.g.dart';

@freezed
class EnrolledCourseDto with _$EnrolledCourseDto {
  const factory EnrolledCourseDto({
    @JsonKey(name: 'course_code') @Default('') String courseCode,
    @JsonKey(name: 'course_name') @Default('') String courseName,
    @JsonKey(name: 'is_mandatory') bool? isMandatory,
    @JsonKey(name: 'credit') num? credit,
    @JsonKey(name: 'ects') num? ects,
    @JsonKey(name: 't_u') @Default('') String tU,
    @JsonKey(name: 'class_year') @Default('') String classYear,
    @JsonKey(name: 'instructor') @Default('') String instructor,
    @JsonKey(name: 'status_text') @Default('') String statusText,
    @JsonKey(name: 'grade') @Default('-') String grade,
  }) = _EnrolledCourseDto;

  factory EnrolledCourseDto.fromJson(Map<String, dynamic> json) =>
      _$EnrolledCourseDtoFromJson(json);
}

extension EnrolledCourseDtoMapper on EnrolledCourseDto {
  EnrolledCourseEntity toEntity() => EnrolledCourseEntity(
        courseCode: courseCode,
        courseName: courseName,
        isMandatory: isMandatory,
        credit: credit?.toDouble(),
        ects: ects?.toDouble(),
        tU: tU,
        classYear: classYear,
        instructor: instructor,
        statusText: statusText,
        grade: (grade.isEmpty || grade == '--') ? '-' : grade,
      );
}
