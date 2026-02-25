import '../entities/student_file_entity.dart';

/// Repository contract for the Student File feature.
/// Consumers (Controller) only know about [StudentFileEntity] – no DTO leakage.
abstract interface class IStudentFileRepository {
  /// Stale-While-Revalidate stream.
  ///
  /// Yields at most twice per call:
  ///   1. Cached data (if present), immediately.
  ///   2. Fresh data from the network, after background fetch completes.
  Stream<StudentFileEntity> getStudentFileStream();

  /// Synchronous cache read – returns null if nothing is cached yet.
  StudentFileEntity? getCachedStudentFile();

  /// Clears the cached student file.
  Future<void> clearCache();
}
