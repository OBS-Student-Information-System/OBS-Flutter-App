import 'package:hive/hive.dart';
import '../../../../core/utils/app_logger.dart';

part 'calendar_entity.g.dart';

@HiveType(typeId: 4)
class CalendarEntity extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String startDate;

  @HiveField(2)
  final String endDate;

  CalendarEntity({
    required this.name,
    required this.startDate,
    required this.endDate,
  });

  // Business Logic Methods
  DateTime? get startDateTime => _parseDate(startDate);
  DateTime? get endDateTime => _parseDate(endDate);

  EventStatus get status {
    final now = DateTime.now();
    final start = startDateTime;
    final end = endDateTime;

    if (start == null || end == null) return EventStatus.future;

    if (now.isAfter(end)) return EventStatus.past;
    if (now.isBefore(start)) return EventStatus.future;
    return EventStatus.active;
  }

  DateTime? _parseDate(String dateStr) {
    try {
      // Format: 02.02.2026 09:00
      final parts = dateStr.trim().split(' ');
      if (parts.length < 2) return null;

      final dateParts = parts[0].split('.');
      final timeParts = parts[1].split(':');

      if (dateParts.length < 3 || timeParts.length < 2) return null;

      final day = int.parse(dateParts[0]);
      final month = int.parse(dateParts[1]);
      final year = int.parse(dateParts[2]);

      final hour = int.parse(timeParts[0]);
      final minute = int.parse(timeParts[1]);

      return DateTime(year, month, day, hour, minute);
    } catch (e) {
      AppLogger.w(LogTag.calendar, 'Date parse failed: $dateStr', error: e);
      return null;
    }
  }
}

enum EventStatus {
  past,
  active,
  future,
}
