import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/gpa_term_entity.dart';

part 'gpa_term_dto.freezed.dart';
part 'gpa_term_dto.g.dart';

@freezed
class GpaTermDto with _$GpaTermDto {
  const factory GpaTermDto({
    @JsonKey(name: 'term_name') required String termName,
    @JsonKey(name: 'yano') required double yano,
    @JsonKey(name: 'agno') required double agno,
    @JsonKey(name: 'total_credits') required int totalCredits,
    @JsonKey(name: 'total_ects') required int totalEcts,
    @JsonKey(name: 'total_courses') required int totalCourses,
  }) = _GpaTermDto;

  factory GpaTermDto.fromJson(Map<String, dynamic> json) =>
      _$GpaTermDtoFromJson(json);
}

extension GpaTermDtoMapper on GpaTermDto {
  GpaTermEntity toEntity() => GpaTermEntity(
        termName: termName,
        yano: yano,
        agno: agno,
        totalCredits: totalCredits,
        totalEcts: totalEcts,
        totalCourses: totalCourses,
      );
}
