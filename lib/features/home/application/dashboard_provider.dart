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
    Grade? latestGrade,
    String? greeting,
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
    print("### DASHBOARD: Initializing (Loading Cache)...");

    print("### DASHBOARD: Watching Schedule Repo...");
    final scheduleRepo = ref.watch(scheduleRepositoryProvider);

    print("### DASHBOARD: Watching Grades Repo (Sync)...");
    final gradesRepo = ref.watch(gradesRepositoryProvider);
    print("### DASHBOARD: Grades Repo Ready.");

    final foodRepo = ref.watch(foodRepositoryProvider);
    final authState = ref.watch(authControllerProvider);

    // Fetch cached data without network
    print("### DASHBOARD: Fetching Cache...");

    print("### DASHBOARD: Call cachedSchedule (SYNC)...");
    final cachedSchedule = scheduleRepo.getCachedScheduleOnly();
    print("### DASHBOARD: cachedSchedule Done.");

    print("### DASHBOARD: Call cachedGrades...");
    final cachedGrades = gradesRepo.getCachedGrades();
    print("### DASHBOARD: cachedGrades Done.");

    print("### DASHBOARD: Call cachedMenu (SYNC)...");
    final cachedMenu = foodRepo.getCachedMenuOnly();
    print("### DASHBOARD: cachedMenu Done.");

    final cachedGpa = gradesRepo.getCumulativeGpa();
    print("### DASHBOARD: Cache Fetched. Building Initial Metrics.");

    // Construct Cache-based Metrics
    final initialMetrics = _calculateMetrics(
      cachedSchedule,
      cachedGrades,
      cachedMenu,
      cachedGpa,
      authState.studentName,
      isFresh: false,
    );
    print("### DASHBOARD: Initial Metrics Built. Returning.");

    // 2. Trigger Network Refresh in Background (Fire-and-forget)
    Future.delayed(const Duration(seconds: 1), () {
      print("### DASHBOARD: Delayed Trigger for Background Refresh");
      _refreshData();
    });

    return initialMetrics;
  }

  Future<void> _refreshData() async {
    print("### DASHBOARD: Background Refresh Started");
    try {
      final scheduleRepo = ref.read(scheduleRepositoryProvider);
      final gradesRepo = ref.read(gradesRepositoryProvider);
      final foodRepo = ref.read(foodRepositoryProvider);
      final authState = ref.read(authControllerProvider);

      // Fetch Data in Parallel
      print("### DASHBOARD: Calling Future.wait for Network Requests...");
      final results = await Future.wait([
        _safeFetchSchedule(scheduleRepo),
        _safeFetchGrades(gradesRepo),
        _safeFetchFood(foodRepo),
      ]);
      print("### DASHBOARD: Future.wait Completed (All Requests Done)");

      final weeklySchedule = results[0] as Map<String, List<ScheduleLesson>>;
      final grades = results[1] as List<Grade>;
      final dailyMenu = results[2] as FoodMenu?;
      final gpa = gradesRepo.getCumulativeGpa();

      print("### DASHBOARD: Calculating Fresh Metrics...");
      final freshMetrics = _calculateMetrics(
        weeklySchedule,
        grades,
        dailyMenu,
        gpa,
        authState.studentName,
        isFresh: true,
      );

      // Update State
      print("### DASHBOARD: Updating State with Fresh Data");
      state = AsyncData(freshMetrics);
      print("### DASHBOARD: State Updated Successfully");
    } catch (e) {
      print("### DASHBOARD_ERROR: Background Refresh Failed: $e");
      // Optionally set error state or keep showing cached data
    }
  }

  Future<Map<String, List<ScheduleLesson>>> _safeFetchSchedule(
      dynamic repo) async {
    print("### DASHBOARD: Fetching Schedule (Network)...");
    try {
      final res = await repo.getSchedule();
      print("### DASHBOARD: Schedule Fetched SUCCESS");
      return res;
    } catch (e) {
      print("### DASHBOARD_ERROR: Schedule Fetch Failed: $e");
      return {};
    }
  }

  Future<List<Grade>> _safeFetchGrades(dynamic repo) async {
    print("### DASHBOARD: Fetching Grades (Network)...");
    try {
      final res = await repo.fetchGrades();
      print("### DASHBOARD: Grades Fetched SUCCESS (Count: ${res.length})");
      return res;
    } catch (e) {
      print("### DASHBOARD_ERROR: Grades Fetch Failed: $e");
      return [];
    }
  }

  Future<FoodMenu?> _safeFetchFood(dynamic repo) async {
    print("### DASHBOARD: Fetching Food (Network)...");
    try {
      final res = await repo.getDailyMenu();
      print("### DASHBOARD: Food Fetched SUCCESS");
      return res;
    } catch (e) {
      print("### DASHBOARD_ERROR: Food Fetch Failed: $e");
      return null;
    }
  }

  DashboardMetrics _calculateMetrics(
    Map<String, List<ScheduleLesson>> weeklySchedule,
    List<Grade> grades,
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

    // Greeting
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

    // Latest Grade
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
      studentName: studentName,
      gpa: gpa,
      isFresh: isFresh,
    );
  }
}

// Alias for backward compatibility with existing code
// ignore: invalid_use_of_internal_member
final dashboardMetricsProvider = dashboardMetricsNotifierProvider;
