import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/course_registration_entity.dart';

part 'course_registration_response_dto.freezed.dart';
part 'course_registration_response_dto.g.dart';

@freezed
class CourseRegistrationCourseDto with _$CourseRegistrationCourseDto {
  const factory CourseRegistrationCourseDto({
    @JsonKey(name: 'course_code') @Default('') String courseCode,
    @JsonKey(name: 'course_name') @Default('') String courseName,
    @JsonKey(name: 'is_mandatory') bool? isMandatory,
    @JsonKey(name: 't_u') @Default('') String tU,
    @Default(0) num credit,
    @Default(0) num ects,
    @JsonKey(name: 'class_year') @Default('') String classYear,
  }) = _CourseRegistrationCourseDto;

  factory CourseRegistrationCourseDto.fromJson(Map<String, dynamic> json) =>
      _$CourseRegistrationCourseDtoFromJson(json);
}

@freezed
class CourseRegistrationResponseDto with _$CourseRegistrationResponseDto {
  const factory CourseRegistrationResponseDto({
    @JsonKey(name: 'warning_message') @Default('') String warningMessage,
    @JsonKey(name: 'student_approval') @Default('') String studentApproval,
    @JsonKey(name: 'advisor_approval') @Default('') String advisorApproval,
    @JsonKey(name: 'info_summary')
    @Default(<String, String>{})
    Map<String, String> infoSummary,
    @Default(<CourseRegistrationCourseDto>[])
    List<CourseRegistrationCourseDto> courses,
  }) = _CourseRegistrationResponseDto;

  factory CourseRegistrationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CourseRegistrationResponseDtoFromJson(json);
}

extension CourseRegistrationDtoMapper on CourseRegistrationResponseDto {
  CourseRegistrationEntity toEntity() {
    return CourseRegistrationEntity(
      warningMessage: warningMessage,
      studentApproval: studentApproval,
      advisorApproval: advisorApproval,
      infoSummary: infoSummary,
      courses: courses
          .map(
            (course) => CourseRegistrationCourseEntity(
              courseCode: course.courseCode,
              courseName: course.courseName,
              isMandatory: course.isMandatory,
              tU: course.tU,
              credit: course.credit.toDouble(),
              ects: course.ects.toDouble(),
              classYear: course.classYear,
            ),
          )
          .toList(),
    );
  }
}
