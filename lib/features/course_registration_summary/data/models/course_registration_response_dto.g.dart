// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_registration_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseRegistrationCourseDtoImpl _$$CourseRegistrationCourseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CourseRegistrationCourseDtoImpl(
      courseCode: json['course_code'] as String? ?? '',
      courseName: json['course_name'] as String? ?? '',
      isMandatory: json['is_mandatory'] as bool?,
      tU: json['t_u'] as String? ?? '',
      credit: json['credit'] as num? ?? 0,
      ects: json['ects'] as num? ?? 0,
      classYear: json['class_year'] as String? ?? '',
    );

Map<String, dynamic> _$$CourseRegistrationCourseDtoImplToJson(
        _$CourseRegistrationCourseDtoImpl instance) =>
    <String, dynamic>{
      'course_code': instance.courseCode,
      'course_name': instance.courseName,
      'is_mandatory': instance.isMandatory,
      't_u': instance.tU,
      'credit': instance.credit,
      'ects': instance.ects,
      'class_year': instance.classYear,
    };

_$CourseRegistrationResponseDtoImpl
    _$$CourseRegistrationResponseDtoImplFromJson(Map<String, dynamic> json) =>
        _$CourseRegistrationResponseDtoImpl(
          warningMessage: json['warning_message'] as String? ?? '',
          studentApproval: json['student_approval'] as String? ?? '',
          advisorApproval: json['advisor_approval'] as String? ?? '',
          infoSummary: (json['info_summary'] as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as String),
              ) ??
              const <String, String>{},
          courses: (json['courses'] as List<dynamic>?)
                  ?.map((e) => CourseRegistrationCourseDto.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              const <CourseRegistrationCourseDto>[],
        );

Map<String, dynamic> _$$CourseRegistrationResponseDtoImplToJson(
        _$CourseRegistrationResponseDtoImpl instance) =>
    <String, dynamic>{
      'warning_message': instance.warningMessage,
      'student_approval': instance.studentApproval,
      'advisor_approval': instance.advisorApproval,
      'info_summary': instance.infoSummary,
      'courses': instance.courses,
    };
