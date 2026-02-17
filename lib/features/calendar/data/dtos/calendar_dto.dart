import 'package:freezed_annotation/freezed_annotation.dart';

part 'calendar_dto.freezed.dart';
part 'calendar_dto.g.dart';

@freezed
class CalendarDto with _$CalendarDto {
  const factory CalendarDto({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'end_date') required String endDate,
  }) = _CalendarDto;

  factory CalendarDto.fromJson(Map<String, dynamic> json) =>
      _$CalendarDtoFromJson(json);
}
