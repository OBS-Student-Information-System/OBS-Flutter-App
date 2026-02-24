import '../schedule_model.dart';

/// Abstract interface for the Schedule Repository
abstract interface class IScheduleRepository {
  /// Fetches weekly schedule from backend with offline fallback.
  Future<WeeklySchedule> getSchedule();

  /// Returns cached schedule if available, otherwise empty map.
  /// Does NOT trigger network call.
  WeeklySchedule getCachedScheduleOnly();
}
