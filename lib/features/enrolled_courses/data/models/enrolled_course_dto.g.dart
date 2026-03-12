// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrolled_course_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnrolledCourseDtoImpl _$$EnrolledCourseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$EnrolledCourseDtoImpl(
      courseCode: json['course_code'] as String? ?? '',
      courseName: json['course_name'] as String? ?? '',
      isMandatory: json['is_mandatory'] as bool?,
      credit: json['credit'] as num?,
      ects: json['ects'] as num?,
      tU: json['t_u'] as String? ?? '',
      classYear: json['class_year'] as String? ?? '',
      instructor: json['instructor'] as String? ?? '',
      statusText: json['status_text'] as String? ?? '',
      grade: json['grade'] as String? ?? '-',
    );

Map<String, dynamic> _$$EnrolledCourseDtoImplToJson(
        _$EnrolledCourseDtoImpl instance) =>
    <String, dynamic>{
      'course_code': instance.courseCode,
      'course_name': instance.courseName,
      'is_mandatory': instance.isMandatory,
      'credit': instance.credit,
      'ects': instance.ects,
      't_u': instance.tU,
      'class_year': instance.classYear,
      'instructor': instance.instructor,
      'status_text': instance.statusText,
      'grade': instance.grade,
    };
