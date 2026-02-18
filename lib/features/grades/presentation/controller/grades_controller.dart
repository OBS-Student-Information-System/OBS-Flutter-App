import 'dart:async';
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
  StreamSubscription<List<GradeEntity>>? _subscription;

  @override
  FutureOr<List<GradeEntity>> build() async {
    final repository = ref.watch(gradesRepositoryProvider);
    final termId = ref.watch(selectedTermProvider);

    // Cancel previous subscription if any
    _subscription?.cancel();

    // Listen to the stream
    final stream = repository.getGradesStream(termId: termId);

    // We use a Completer to await the first value for the build() method
    final completer = Completer<List<GradeEntity>>();

    _subscription = stream.listen(
      (data) {
        state = AsyncValue.data(data);
        if (!completer.isCompleted) completer.complete(data);
      },
      onError: (error, stack) {
        if (!completer.isCompleted) completer.completeError(error, stack);
        // Only set error state if we don't have data
        if (!state.hasValue) {
          state = AsyncValue.error(error, stack);
        }
      },
    );

    // Dispose subscription when provider is destroyed
    ref.onDispose(() => _subscription?.cancel());

    return completer.future;
  }

  /// Explicit user refresh (Pull-to-Refresh)
  Future<void> refreshGrades() async {
    // In Stream/SWR pattern, re-subscribing or forcing an update might be needed.
    // Our getGradesStream implementation fetches fresh data every time it's called.
    // So we can just rebuild the provider or call a refresh method on repository if it existed.
    // Since getGradesStream is a generator, calling it again creates a new execution.
    // However, we are listening to a single stream execution in build().

    // Simplest way: Invalidate self to restart the build process (and thus the stream)
    ref.invalidateSelf();
    await future;
  }

  /// Mark grade as seen
  Future<void> markGradeAsSeen(String courseCode, String termId) async {
    final repository = ref.read(gradesRepositoryProvider);
    await repository.markGradeAsSeen(courseCode, termId);
    // The repository updates Hive, which is our source of truth.
    // If our stream listened to Hive changes (watchBox), UI would update automatically.
    // Currently, our stream yields once or twice (Cache -> API).
    // It does NOT listen to Hive box changes continuously.
    // So we need to manually update state or refresh.

    // Optimistic update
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
