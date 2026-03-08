// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department_schedule_lesson_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DepartmentScheduleLessonDtoImpl _$$DepartmentScheduleLessonDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DepartmentScheduleLessonDtoImpl(
      time: json['time'] as String? ?? '',
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      location: json['location'] as String? ?? '',
      lecturer: json['lecturer'] as String? ?? '',
      isPractice: json['is_practice'] as bool? ?? false,
    );

Map<String, dynamic> _$$DepartmentScheduleLessonDtoImplToJson(
        _$DepartmentScheduleLessonDtoImpl instance) =>
    <String, dynamic>{
      'time': instance.time,
      'code': instance.code,
      'name': instance.name,
      'location': instance.location,
      'lecturer': instance.lecturer,
      'is_practice': instance.isPractice,
    };
