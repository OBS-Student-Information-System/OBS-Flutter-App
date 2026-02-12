class ScheduleLesson {
  final String time;
  final String code;
  final String name;
  final String location;
  final String lecturer;
  final bool isPractice;

  ScheduleLesson({
    required this.time,
    required this.code,
    required this.name,
    required this.location,
    required this.lecturer,
    required this.isPractice,
  });

  factory ScheduleLesson.fromJson(Map<String, dynamic> json) {
    return ScheduleLesson(
      time: json['time'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      lecturer: json['lecturer'] as String,
      isPractice: json['is_practice'] as bool? ?? false,
    );
  }

  /// Checks if this lesson is currently happening (for today only).
  bool get isCurrent {
    final now = DateTime.now();
    final times = _parseTimeRange();
    if (times == null) return false;

    final start = times.$1;
    final end = times.$2;

    return now.isAfter(start) && now.isBefore(end);
  }

  /// Checks if this lesson has already passed (for today only).
  bool get isPast {
    final now = DateTime.now();
    final times = _parseTimeRange();
    if (times == null) return false;

    return now.isAfter(times.$2); // After end time
  }

  /// Parses time string like "13:00-13:45" into DateTime objects for today.
  (DateTime, DateTime)? _parseTimeRange() {
    try {
      final parts = time.split('-');
      if (parts.length != 2) return null;

      final now = DateTime.now();
      final startParts = parts[0].trim().split(':');
      final endParts = parts[1].trim().split(':');

      final start = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(startParts[0]),
        int.parse(startParts[1]),
      );

      final end = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(endParts[0]),
        int.parse(endParts[1]),
      );

      return (start, end);
    } catch (e) {
      return null;
    }
  }
}

// Map of Day Number (String "1"-"7") to List of Lessons
typedef WeeklySchedule = Map<String, List<ScheduleLesson>>;

WeeklySchedule parseSchedule(Map<String, dynamic> json) {
  final WeeklySchedule schedule = {};
  json.forEach((key, value) {
    if (value is List) {
      schedule[key] = value.map((e) => ScheduleLesson.fromJson(e)).toList();
    }
  });
  return schedule;
}
