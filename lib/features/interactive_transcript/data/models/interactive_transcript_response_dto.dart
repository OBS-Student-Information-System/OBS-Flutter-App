import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/interactive_transcript_entity.dart';

part 'interactive_transcript_response_dto.freezed.dart';
part 'interactive_transcript_response_dto.g.dart';

@freezed
class InteractiveTranscriptResponseDto
    with _$InteractiveTranscriptResponseDto {
  const factory InteractiveTranscriptResponseDto({
    @Default('') String department,
    @Default('') String cgpa,
    @JsonKey(name: 'total_ects') @Default('') String totalEcts,
    @Default(<InteractiveTranscriptTermDto>[]) List<InteractiveTranscriptTermDto> terms,
  }) = _InteractiveTranscriptResponseDto;

  factory InteractiveTranscriptResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InteractiveTranscriptResponseDtoFromJson(json);
}

@freezed
class InteractiveTranscriptTermDto with _$InteractiveTranscriptTermDto {
  const factory InteractiveTranscriptTermDto({
    @JsonKey(name: 'term_name') @Default('') String termName,
    @JsonKey(name: 'term_gpa') @Default('') String termGpa,
    @JsonKey(name: 'term_ects') @Default('') String termEcts,
    @Default(<InteractiveTranscriptCourseDto>[])
    List<InteractiveTranscriptCourseDto> courses,
  }) = _InteractiveTranscriptTermDto;

  factory InteractiveTranscriptTermDto.fromJson(Map<String, dynamic> json) =>
      _$InteractiveTranscriptTermDtoFromJson(json);
}

@freezed
class InteractiveTranscriptCourseDto with _$InteractiveTranscriptCourseDto {
  const factory InteractiveTranscriptCourseDto({
    @JsonKey(name: 'course_code') @Default('') String courseCode,
    @JsonKey(name: 'course_name') @Default('') String courseName,
    @Default('') String credit,
    @Default('') String ects,
    @Default('') String score,
    @JsonKey(name: 'letter_grade') @Default('') String letterGrade,
    @Default('normal') @JsonKey(name: 'status') String status,
  }) = _InteractiveTranscriptCourseDto;

  factory InteractiveTranscriptCourseDto.fromJson(Map<String, dynamic> json) =>
      _$InteractiveTranscriptCourseDtoFromJson(json);
}

extension InteractiveTranscriptDtoMapper on InteractiveTranscriptResponseDto {
  InteractiveTranscriptEntity toEntity() {
    return InteractiveTranscriptEntity(
      department: department,
      cgpa: cgpa,
      totalEcts: totalEcts,
      terms: terms.map((t) => t.toEntity()).toList(),
    );
  }
}

extension InteractiveTranscriptTermDtoMapper on InteractiveTranscriptTermDto {
  InteractiveTranscriptTermEntity toEntity() {
    return InteractiveTranscriptTermEntity(
      termName: termName,
      termGpa: termGpa,
      termEcts: termEcts,
      courses: courses.map((c) => c.toEntity()).toList(),
    );
  }
}

extension InteractiveTranscriptCourseDtoMapper
    on InteractiveTranscriptCourseDto {
  InteractiveTranscriptCourseEntity toEntity() {
    return InteractiveTranscriptCourseEntity(
      status: _normalizeStatus(status),
      courseCode: courseCode,
      courseName: courseName,
      credit: credit,
      ects: ects,
      score: score,
      letterGrade: letterGrade,
    );
  }

  String _normalizeStatus(String raw) {
    final n = raw.trim().toLowerCase();
    if (n == 'failed') return 'failed';
    if (n == 'exempt') return 'exempt';
    if (n == 'replaced') return 'replaced';
    if (n == 'normal') return 'normal';

    // Defensive mapping: if backend changes labels slightly.
    if (n.contains('fail')) return 'failed';
    if (n.contains('exempt') || n.contains('muaf')) return 'exempt';
    if (n.contains('replace') || n.contains('degis')) return 'replaced';
    return 'normal';
  }
}

