import '../../data/dtos/calendar_dto.dart';
import '../entities/calendar_entity.dart';

extension CalendarDtoMapper on CalendarDto {
  CalendarEntity toDomain() {
    return CalendarEntity(
      name: name,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
