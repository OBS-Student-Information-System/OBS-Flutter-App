// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gpa_term_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GpaTermDtoImpl _$$GpaTermDtoImplFromJson(Map<String, dynamic> json) =>
    _$GpaTermDtoImpl(
      termName: json['term_name'] as String,
      yano: (json['yano'] as num).toDouble(),
      agno: (json['agno'] as num).toDouble(),
      totalCredits: (json['total_credits'] as num).toInt(),
      totalEcts: (json['total_ects'] as num).toInt(),
      totalCourses: (json['total_courses'] as num).toInt(),
    );

Map<String, dynamic> _$$GpaTermDtoImplToJson(_$GpaTermDtoImpl instance) =>
    <String, dynamic>{
      'term_name': instance.termName,
      'yano': instance.yano,
      'agno': instance.agno,
      'total_credits': instance.totalCredits,
      'total_ects': instance.totalEcts,
      'total_courses': instance.totalCourses,
    };
