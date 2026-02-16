import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../schedule/data/schedule_repository.dart';
import '../../schedule/domain/schedule_model.dart';
import '../../grades/data/grades_repository.dart';
import '../../grades/domain/grade.dart';
import '../../food/data/food_repository.dart';
import '../../food/domain/food_menu.dart';
import '../../auth/presentation/auth_controller.dart';

part 'dashboard_provider.g.dart';

enum DashboardContext { lesson, food, free }

class DashboardMetrics {
  final DashboardContext context;
  final ScheduleLesson? nextLesson;
  final FoodMenu? dailyMenu;
  final Grade? latestGrade;
  final String greeting;
  final String? studentName;
  final String? gpa;

  DashboardMetrics({
    required this.context,
    this.nextLesson,
    this.dailyMenu,
    this.latestGrade,
    required this.greeting,
    this.studentName,
    this.gpa,
  });
}

@riverpod
Future<DashboardMetrics> dashboardMetrics(DashboardMetricsRef ref) async {
  final scheduleRepo = ref.watch(scheduleRepositoryProvider);
  final gradesRepo = await ref.watch(gradesRepositoryProvider.future);
  final foodRepo = ref.watch(foodRepositoryProvider);
  final authState = ref.watch(authControllerProvider);

  // 1. Fetch Data
  final weeklySchedule = await scheduleRepo.getSchedule();
  final grades = await gradesRepo.fetchGrades();
  final dailyMenu = await foodRepo.getDailyMenu();
  final gpa = gradesRepo.getCumulativeGpa();

  // 2. Find Next Lesson
  final now = DateTime.now();
  ScheduleLesson? nextLesson;

  // Check today first
  final todayKey = now.weekday.toString();
  final todayLessons = weeklySchedule[todayKey] ?? [];

  // Sort lessons by time just in case
  todayLessons.sort((a, b) => a.time.compareTo(b.time));

  for (final lesson in todayLessons) {
    // Parse time manually since we need to compare with 'now'
    // Format: "HH:MM-HH:MM"
    final parts = lesson.time.split('-');
    if (parts.length == 2) {
      final endParts = parts[1].trim().split(':');
      final end = DateTime(now.year, now.month, now.day, int.parse(endParts[0]),
          int.parse(endParts[1]));

      if (end.isAfter(now)) {
        nextLesson = lesson;
        break; // Found the first upcoming/current lesson of today
      }
    }
  }

  // If no lesson today, check tomorrow (simple logic: first lesson of next day)
  if (nextLesson == null) {
    int nextDayIndex = now.weekday + 1;
    if (nextDayIndex > 7) nextDayIndex = 1; // Wrap to Monday

    final nextDayKey = nextDayIndex.toString();
    final nextDayLessons = weeklySchedule[nextDayKey] ?? [];
    if (nextDayLessons.isNotEmpty) {
      // Sort and take first
      nextDayLessons.sort((a, b) => a.time.compareTo(b.time));
      nextLesson = nextDayLessons.first;
    }
  }

  // 3. Determine Context
  final hour = now.hour;
  DashboardContext context = DashboardContext.free;

  // Lesson Context Priority: 08:00 - 17:00 AND there is a lesson today/soon
  // If nextLesson is today and close?
  if (hour >= 8 && hour < 17) {
    if (nextLesson != null) {
      // Only show lesson context if the lesson is actually today
      // (Re-verifying if nextLesson is today)
      final isToday = todayLessons.contains(nextLesson);
      if (isToday) {
        context = DashboardContext.lesson;
      }
    }
  }

  // Food Context Priority: 11:30 - 13:30 (Overrides lesson if lunch break?)
  if (hour >= 11 && hour <= 13) {
    if (dailyMenu != null) {
      context = DashboardContext.food;
    }
  }

  // 4. Greeting
  String greeting = "İyi Günler";
  if (hour < 6) {
    greeting = "İyi Geceler";
  } else if (hour > 12 && hour < 17) {
    greeting = "İyi Günler";
  } else if (hour < 12) {
    greeting = "Günaydın";
  } else if (hour > 17) {
    greeting = "İyi Akşamlar";
  }

  // 5. Latest Grade
  Grade? latestGrade;
  if (grades.isNotEmpty) {
    latestGrade = grades.first;
  }

  return DashboardMetrics(
    context: context,
    nextLesson: nextLesson,
    dailyMenu: dailyMenu,
    latestGrade: latestGrade,
    greeting: greeting,
    studentName: authState.studentName,
    gpa: gpa,
  );
}
