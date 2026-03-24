// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offered_course_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OfferedCourseDtoImpl _$$OfferedCourseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OfferedCourseDtoImpl(
      branch: json['branch'] as String? ?? '',
      courseCode: json['course_code'] as String? ?? '',
      courseName: json['course_name'] as String? ?? '',
      classYear: json['class_year'] as String? ?? '',
      uHours: json['u_hours'] as num?,
      lHours: json['l_hours'] as num?,
      tHours: json['t_hours'] as num?,
      isMandatory: json['is_mandatory'] as bool?,
      credit: json['credit'] as num?,
      ects: json['ects'] as num?,
    );

Map<String, dynamic> _$$OfferedCourseDtoImplToJson(
        _$OfferedCourseDtoImpl instance) =>
    <String, dynamic>{
      'branch': instance.branch,
      'course_code': instance.courseCode,
      'course_name': instance.courseName,
      'class_year': instance.classYear,
      'u_hours': instance.uHours,
      'l_hours': instance.lHours,
      't_hours': instance.tHours,
      'is_mandatory': instance.isMandatory,
      'credit': instance.credit,
      'ects': instance.ects,
    };
