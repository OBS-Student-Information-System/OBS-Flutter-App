import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/grades_repository.dart';
import '../../domain/entities/grade_entity.dart';

part 'grades_controller.g.dart';

@riverpod
class SelectedTerm extends _$SelectedTerm {
  @override
  String? build() => null;

  void setTerm(String? termId) => state = termId;
}

@riverpod
Future<List<Map<String, String>>> availableTerms(AvailableTermsRef ref) {
  return ref.watch(gradesRepositoryProvider).fetchAvailableTerms();
}

@riverpod
class GradesController extends _$GradesController {
  @override
  FutureOr<List<GradeEntity>> build() async {
    // 1. Get repository
    final repository = ref.watch(gradesRepositoryProvider);
    // 2. Watch selected term
    final termId = ref.watch(selectedTermProvider);

    // 3. Try to get cached data first (Synchronous)
    final cached = repository.getCachedGrades(termId: termId);

    // If we have cached data, return it immediately and fetch fresh in background
    if (cached.isNotEmpty) {
      // Fire and forget - background refresh
      // We use Future.microtask to avoid state update during build
      Future.microtask(() => _fetchAndRefresh(termId));
      return cached;
    }

    // 4. If no cache, we must wait for network
    return repository.fetchGrades(termId: termId);
  }

  /// Background fetch that updates state without resetting to loading
  Future<void> _fetchAndRefresh(String? termId) async {
    try {
      final repository = ref.read(gradesRepositoryProvider);
      final freshGrades = await repository.fetchGrades(termId: termId);

      // Only update state if we are still mounted and data is fresh
      // We wrap in AsyncData to keep the UI showing content
      state = AsyncValue.data(freshGrades);
    } catch (e, st) {
      // If background fetch fails, we just keep showing cached data
      // Optionally we could show a snackbar via a side-effect provider
      // but for now we swallow the error to preserve UX
      print('Background fetch failed: $e');
    }
  }

  /// Refresh grades (Pull to refresh) - Explicit User Action
  Future<void> refreshGrades() async {
    // For explicit refresh, we MIGHT want to show loading,
    // but usually keeping old data + loading indicator is better.
    // However, Standard RefreshIndicator expects the Future to complete when done.

    // We do NOT set state = loading here, because RefreshIndicator manages its own spinner.
    // If we set state = loading, the whole list disappears.

    state = await AsyncValue.guard(() async {
      final repository = ref.read(gradesRepositoryProvider);
      final termId = ref.read(selectedTermProvider);
      return repository.fetchGrades(termId: termId);
    });
  }

  /// Mark grade as seen
  Future<void> markGradeAsSeen(String courseCode, String termId) async {
    final repository = ref.read(gradesRepositoryProvider);
    await repository.markGradeAsSeen(courseCode, termId);

    // Update local state without re-fetching
    final currentList = state.valueOrNull;
    if (currentList != null) {
      final updatedList = currentList.map((g) {
        if (g.courseCode == courseCode && g.termId == termId) {
          return g.copyWith(isNew: false);
        }
        return g;
      }).toList();
      state = AsyncValue.data(updatedList);
    }
  }
}
