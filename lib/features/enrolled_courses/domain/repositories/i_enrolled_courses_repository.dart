import '../entities/enrolled_course_entity.dart';

/// Repository for enrolled courses (Alınan Dersler) with SWR semantics.
abstract class IEnrolledCoursesRepository {
  /// Stream of enrolled courses.
  ///
  /// - Emits cached list first (if any),
  /// - Then fetches fresh data from backend and emits again.
  Stream<List<EnrolledCourseEntity>> getEnrolledCoursesStream({
    String? termId,
  });
}
