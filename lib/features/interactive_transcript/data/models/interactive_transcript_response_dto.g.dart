// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interactive_transcript_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InteractiveTranscriptResponseDtoImpl
    _$$InteractiveTranscriptResponseDtoImplFromJson(
            Map<String, dynamic> json) =>
        _$InteractiveTranscriptResponseDtoImpl(
          department: json['department'] as String? ?? '',
          cgpa: json['cgpa'] as String? ?? '',
          totalEcts: json['total_ects'] as String? ?? '',
          terms: (json['terms'] as List<dynamic>?)
                  ?.map((e) => InteractiveTranscriptTermDto.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              const <InteractiveTranscriptTermDto>[],
        );

Map<String, dynamic> _$$InteractiveTranscriptResponseDtoImplToJson(
        _$InteractiveTranscriptResponseDtoImpl instance) =>
    <String, dynamic>{
      'department': instance.department,
      'cgpa': instance.cgpa,
      'total_ects': instance.totalEcts,
      'terms': instance.terms,
    };

_$InteractiveTranscriptTermDtoImpl _$$InteractiveTranscriptTermDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$InteractiveTranscriptTermDtoImpl(
      termName: json['term_name'] as String? ?? '',
      termGpa: json['term_gpa'] as String? ?? '',
      termEcts: json['term_ects'] as String? ?? '',
      courses: (json['courses'] as List<dynamic>?)
              ?.map((e) => InteractiveTranscriptCourseDto.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const <InteractiveTranscriptCourseDto>[],
    );

Map<String, dynamic> _$$InteractiveTranscriptTermDtoImplToJson(
        _$InteractiveTranscriptTermDtoImpl instance) =>
    <String, dynamic>{
      'term_name': instance.termName,
      'term_gpa': instance.termGpa,
      'term_ects': instance.termEcts,
      'courses': instance.courses,
    };

_$InteractiveTranscriptCourseDtoImpl
    _$$InteractiveTranscriptCourseDtoImplFromJson(Map<String, dynamic> json) =>
        _$InteractiveTranscriptCourseDtoImpl(
          courseCode: json['course_code'] as String? ?? '',
          courseName: json['course_name'] as String? ?? '',
          credit: json['credit'] as String? ?? '',
          ects: json['ects'] as String? ?? '',
          score: json['score'] as String? ?? '',
          letterGrade: json['letter_grade'] as String? ?? '',
          status: json['status'] as String? ?? 'normal',
        );

Map<String, dynamic> _$$InteractiveTranscriptCourseDtoImplToJson(
        _$InteractiveTranscriptCourseDtoImpl instance) =>
    <String, dynamic>{
      'course_code': instance.courseCode,
      'course_name': instance.courseName,
      'credit': instance.credit,
      'ects': instance.ects,
      'score': instance.score,
      'letter_grade': instance.letterGrade,
      'status': instance.status,
    };
