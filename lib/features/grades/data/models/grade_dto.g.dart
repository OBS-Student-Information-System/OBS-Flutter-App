// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GradeDtoImpl _$$GradeDtoImplFromJson(Map<String, dynamic> json) =>
    _$GradeDtoImpl(
      courseCode: json['course_code'] as String?,
      courseName: json['course_name'] as String?,
      termId: json['term_id'] as String?,
      midterm: json['midterm'] as String?,
      finalExam: json['final'] as String?,
      makeup: json['makeup'] as String?,
      letterGrade: json['letter_grade'] as String?,
    );

Map<String, dynamic> _$$GradeDtoImplToJson(_$GradeDtoImpl instance) =>
    <String, dynamic>{
      'course_code': instance.courseCode,
      'course_name': instance.courseName,
      'term_id': instance.termId,
      'midterm': instance.midterm,
      'final': instance.finalExam,
      'makeup': instance.makeup,
      'letter_grade': instance.letterGrade,
    };
