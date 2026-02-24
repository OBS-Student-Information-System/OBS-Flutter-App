import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/utils/app_logger.dart';
import '../../schedule/data/schedule_repository.dart';
import '../../schedule/domain/repositories/i_schedule_repository.dart';
import '../../schedule/domain/schedule_model.dart';
import '../../grades/data/grades_repository.dart';
import '../../grades/domain/repositories/i_grades_repository.dart';
import '../../grades/domain/entities/grade_entity.dart';
import '../../food/data/food_repository.dart';
import '../../food/domain/repositories/i_food_repository.dart';
import '../../food/domain/food_menu.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../../grades/application/gpa_service.dart';
import '../../grades/domain/services/i_gpa_service.dart';

part 'dashboard_provider.g.dart';

enum DashboardContext { lesson, food, free }

/// Greeting type for l10n-safe greeting in UI.
enum GreetingType { morning, afternoon, evening, night }

class DashboardMetrics {
  final DashboardContext context;
  final ScheduleLesson? nextLesson;
  final FoodMenu? dailyMenu;
  final GradeEntity? latestGrade;
  final GreetingType greeting;
  final String? studentName;
  final String? gpa;
  final bool
      isFresh; // To indicate if data is from network (true) or cache (false)

  DashboardMetrics({
    required this.context,
    this.nextLesson,
    this.dailyMenu,
    this.latestGrade,
    required this.greeting,
    this.studentName,
    this.gpa,
    this.isFresh = false,
  });

  DashboardMetrics copyWith({
    DashboardContext? context,
    ScheduleLesson? nextLesson,
    FoodMenu? dailyMenu,
    GradeEntity? latestGrade,
    GreetingType? greeting,
    String? studentName,
    String? gpa,
    bool? isFresh,
  }) {
    return DashboardMetrics(
      context: context ?? this.context,
      nextLesson: nextLesson ?? this.nextLesson,
      dailyMenu: dailyMenu ?? this.dailyMenu,
      latestGrade: latestGrade ?? this.latestGrade,
      greeting: greeting ?? this.greeting,
      studentName: studentName ?? this.studentName,
      gpa: gpa ?? this.gpa,
      isFresh: isFresh ?? this.isFresh,
    );
  }
}

@riverpod
class DashboardMetricsNotifier extends _$DashboardMetricsNotifier {
  @override
  Future<DashboardMetrics> build() async {
    final scheduleRepo = ref.watch(scheduleRepositoryProvider);
    final gradesRepo = ref.watch(gradesRepositoryProvider);
    final foodRepo = await ref.watch(foodRepositoryProvider.future);
    final authState = ref.watch(authControllerProvider);
    final gpaSvc = ref.watch(gpaServiceProvider);

    final cachedSchedule = scheduleRepo.getCachedScheduleOnly();
    final cachedGrades = gradesRepo.getCachedGrades();
    final cachedMenu = foodRepo.getCachedMenuOnly();
    final cachedGpa = gpaSvc.getGpa();

    // Construct Cache-based Metrics
    final initialMetrics = _calculateMetrics(
      cachedSchedule,
      cachedGrades,
      cachedMenu,
      cachedGpa,
      authState.valueOrNull?.name,
      isFresh: false,
    );

    // 2. Trigger Network Refresh in Background (Fire-and-forget)
    // Capture refs BEFORE async gap to avoid ref.read after dispose
    final scheduleRepoRef = scheduleRepo;
    final gradesRepoRef = gradesRepo;
    final foodRepoRef = foodRepo;
    final gpaSvcRef = gpaSvc;
    final userName = authState.valueOrNull?.name;

    Future.delayed(const Duration(milliseconds: 500), () {
      _refreshData(
          scheduleRepoRef, gradesRepoRef, foodRepoRef, gpaSvcRef, userName);
    });

    return initialMetrics;
  }

  Future<void> _refreshData(
    IScheduleRepository scheduleRepo,
    IGradesRepository gradesRepo,
    IFoodRepository foodRepo,
    IGpaService gpaSvc,
    String? userName,
  ) async {
    try {
      // Fetch Data in Parallel
      final results = await Future.wait([
        _safeFetchSchedule(scheduleRepo),
        _safeFetchGrades(gradesRepo),
        _safeFetchFood(foodRepo),
      ]);

      final weeklySchedule = results[0] as Map<String, List<ScheduleLesson>>;
      final grades = results[1] as List<GradeEntity>;
      final dailyMenu = results[2] as FoodMenu?;
      final gpa = gpaSvc.getGpa();

      final freshMetrics = _calculateMetrics(
        weeklySchedule,
        grades,
        dailyMenu,
        gpa,
        userName,
        isFresh: true,
      );

      // Only update if provider is still alive
      if (state is! AsyncLoading) {
        state = AsyncData(freshMetrics);
      }
    } catch (e, st) {
      AppLogger.w(LogTag.ui, 'Dashboard refresh failed',
          error: e, stackTrace: st);
    }
  }

  Future<Map<String, List<ScheduleLesson>>> _safeFetchSchedule(
      IScheduleRepository repo) async {
    try {
      return await repo.getSchedule();
    } catch (e, st) {
      AppLogger.w(LogTag.schedule, 'Safe schedule fetch failed',
          error: e, stackTrace: st);
      return {};
    }
  }

  Future<List<GradeEntity>> _safeFetchGrades(IGradesRepository repo) async {
    try {
      // Use the stream to get the latest data.
      // We assume the stream yields [Cached] -> [Fresh].
      // We want the fresh data.
      // If we listen, we get multiple events.
      // We can take the last event? The stream is "infinite" or "finite"?
      // Our implementation yields cached, then fresh, then (maybe) nothing else.
      // It is async*. It will verify 1 or 2 items then finish?
      // GradesRepository.getGradesStream implementation:
      // yield cached -> fetch -> yield fresh -> finish (implicit).
      // So 'repo.getGradesStream().last' should give us the fresh data.
      // BUT if API fails, it logs and doesn't yield fresh.
      // So 'last' might be 'cached' if no fresh update.
      // This is acceptable for dashboard safe fetch.

      final stream = repo.getGradesStream();
      return await stream.last;
    } catch (e, st) {
      AppLogger.w(LogTag.grades, 'Safe grades fetch failed',
          error: e, stackTrace: st);
      return [];
    }
  }

  Future<FoodMenu?> _safeFetchFood(IFoodRepository repo) async {
    try {
      return await repo.getDailyMenu();
    } catch (e, st) {
      AppLogger.w(LogTag.food, 'Safe food fetch failed',
          error: e, stackTrace: st);
      return null;
    }
  }

  DashboardMetrics _calculateMetrics(
    Map<String, List<ScheduleLesson>> weeklySchedule,
    List<GradeEntity> grades,
    FoodMenu? dailyMenu,
    String? gpa,
    String? studentName, {
    required bool isFresh,
  }) {
    final now = DateTime.now();
    ScheduleLesson? nextLesson;

    // Check today first
    final todayKey = now.weekday.toString();
    final todayLessons = weeklySchedule[todayKey] ?? [];
    todayLessons.sort((a, b) => a.time.compareTo(b.time));

    for (final lesson in todayLessons) {
      final parts = lesson.time.split('-');
      if (parts.length == 2) {
        final endParts = parts[1].trim().split(':');
        final end = DateTime(now.year, now.month, now.day,
            int.parse(endParts[0]), int.parse(endParts[1]));

        if (end.isAfter(now)) {
          nextLesson = lesson;
          break;
        }
      }
    }

    if (nextLesson == null) {
      int nextDayIndex = now.weekday + 1;
      if (nextDayIndex > 7) nextDayIndex = 1;
      final nextDayKey = nextDayIndex.toString();
      final nextDayLessons = weeklySchedule[nextDayKey] ?? [];
      if (nextDayLessons.isNotEmpty) {
        nextDayLessons.sort((a, b) => a.time.compareTo(b.time));
        nextLesson = nextDayLessons.first;
      }
    }

    // Determine Context
    final hour = now.hour;
    DashboardContext context = DashboardContext.free;

    if (hour >= 8 && hour < 17) {
      if (nextLesson != null) {
        final isToday = todayLessons.contains(nextLesson);
        if (isToday) {
          context = DashboardContext.lesson;
        }
      }
    }

    if (hour >= 11 && hour <= 13) {
      if (dailyMenu != null) {
        context = DashboardContext.food;
      }
    }

    // Greeting (enum-based for l10n mapping in UI)
    GreetingType greeting = GreetingType.afternoon;
    if (hour < 6) {
      greeting = GreetingType.night;
    } else if (hour < 12) {
      greeting = GreetingType.morning;
    } else if (hour >= 12 && hour < 17) {
      greeting = GreetingType.afternoon;
    } else {
      greeting = GreetingType.evening;
    }

    // Latest Grade
    GradeEntity? latestGrade;
    if (grades.isNotEmpty) {
      latestGrade = grades.first;
    }

    return DashboardMetrics(
      context: context,
      nextLesson: nextLesson,
      dailyMenu: dailyMenu,
      latestGrade: latestGrade,
      greeting: greeting,
      studentName: studentName,
      gpa: gpa,
      isFresh: isFresh,
    );
  }
}

// Alias for backward compatibility with existing code
// ignore: invalid_use_of_internal_member
final dashboardMetricsProvider = dashboardMetricsNotifierProvider;
