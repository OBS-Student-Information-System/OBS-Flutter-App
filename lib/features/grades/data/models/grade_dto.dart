import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/grade_entity.dart';

part 'grade_dto.freezed.dart';
part 'grade_dto.g.dart';

@freezed
class GradeDto with _$GradeDto {
  const factory GradeDto({
    @JsonKey(name: 'course_code') required String? courseCode,
    @JsonKey(name: 'course_name') required String? courseName,
    @JsonKey(name: 'term_id') required String? termId,
    @JsonKey(name: 'midterm') String? midterm,
    @JsonKey(name: 'final') String? finalExam,
    @JsonKey(name: 'makeup') String? makeup,
    @JsonKey(name: 'letter_grade') String? letterGrade,
  }) = _GradeDto;

  factory GradeDto.fromJson(Map<String, dynamic> json) =>
      _$GradeDtoFromJson(json);
}

extension GradeDtoMapper on GradeDto {
  GradeEntity toEntity() {
    return GradeEntity(
      courseCode: courseCode ?? '',
      courseName: courseName ?? '',
      termId: termId ?? '',
      midterm: midterm,
      finalExam: finalExam,
      makeup: makeup,
      letterGrade: letterGrade,
      isNew: false, // Default value for local state
      fetchedAt: DateTime.now(), // Timestamp for cache invalidation
    );
  }
}
