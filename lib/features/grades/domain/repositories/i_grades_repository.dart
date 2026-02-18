import '../../domain/entities/grade_entity.dart';

abstract interface class IGradesRepository {
  /// Stream that emits cached data first, then updates with fresh data
  Stream<List<GradeEntity>> getGradesStream({String? termId});

  /// Fetch available terms
  Future<List<Map<String, String>>> fetchAvailableTerms();

  /// Retrieve available terms from cache synchronously
  List<String> getAvailableTerms();

  /// Mark a grade as viewed
  Future<void> markGradeAsSeen(String courseCode, String termId);

  /// Get stored Cumulative GPA
  String? getCumulativeGpa();

  /// Get cached grades synchronously
  List<GradeEntity> getCachedGrades({String? termId});
}
