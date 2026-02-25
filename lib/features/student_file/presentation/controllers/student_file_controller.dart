import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/models/student_file_model.dart';
import '../../data/repositories/student_file_repository.dart';

part 'student_file_controller.g.dart';

@riverpod
class StudentFileController extends _$StudentFileController {
  @override
  FutureOr<StudentFileResponse?> build() async {
    return _fetchStudentFile(forceRefresh: false);
  }

  Future<StudentFileResponse?> _fetchStudentFile(
      {required bool forceRefresh}) async {
    try {
      final repository = await ref.read(studentFileRepositoryProvider.future);
      return await repository.getStudentFile(forceRefresh: forceRefresh);
    } on Failure catch (f, stack) {
      AppLogger.e(LogTag.ui, 'Failed to fetch Student File: ${f.message}',
          error: f, stackTrace: stack);
      // Let the UI handle the AsyncError
      rethrow;
    } catch (e, stack) {
      AppLogger.e(LogTag.ui, 'Unexpected error in StudentFileController',
          error: e, stackTrace: stack);
      throw UnknownFailure('Beklenmeyen bir hata: $e');
    }
  }

  /// Manually pull to refresh
  Future<void> refreshStudentFile() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchStudentFile(forceRefresh: true));
  }
}
