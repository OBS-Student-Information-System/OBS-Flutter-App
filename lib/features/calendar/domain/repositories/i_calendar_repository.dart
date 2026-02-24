import '../entities/calendar_entity.dart';

/// Abstract interface for the Academic Calendar Repository
abstract interface class ICalendarRepository {
  /// Fetches academic calendar from backend with offline fallback.
  Future<List<CalendarEntity>> getCalendar();
}
