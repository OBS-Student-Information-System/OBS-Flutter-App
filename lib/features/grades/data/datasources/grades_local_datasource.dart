import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/grade_entity.dart';
import '../../domain/grade.dart'; // Legacy model if needed
import '../../../../core/utils/app_logger.dart';

// Since Hive stores Grade objects (legacy), we need to handle mapping.
// However, refactoring to store GradeEntity directly would be cleaner if possible.
// Given strict instructions not to break existing data if possible, let's see.
// The user previously registered GradeAdapter alongside GradeEntityAdapter.
// Let's assume we want to migrate to storing GradeEntity or map to/from legacy Grade.
// The previous repository mapped between Grade and GradeEntity.
// Let's keep that logic here to encapsulate it.

// Mappers moved here

class GradesLocalDataSource {
  final Box<Grade> _gradesBox;

  GradesLocalDataSource(this._gradesBox);

  /// Get all cached grades, mapped to Domain Entities
  List<GradeEntity> getGrades({String? termId}) {
    try {
      if (!_gradesBox.isOpen) return [];

      final allGrades = _gradesBox.values.map(_mapToEntity).toList();
      if (termId != null) {
        return allGrades.where((g) => g.termId == termId).toList();
      }
      return allGrades;
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Hive read failed (getGrades)',
          error: e, stackTrace: st);
      return [];
    }
  }

  /// Save grades to cache
  Future<void> saveGrades(List<GradeEntity> grades, {String? termId}) async {
    try {
      if (!_gradesBox.isOpen) return;

      // Clear old grades for this term
      if (termId != null) {
        final keysToDelete = _gradesBox.keys.where((key) {
          final grade = _gradesBox.get(key);
          return grade?.termId == termId;
        }).toList();

        await _gradesBox.deleteAll(keysToDelete);
      }

      // Add new grades
      for (final grade in grades) {
        final key = '${grade.termId}_${grade.courseCode}';
        await _gradesBox.put(key, _mapFromEntity(grade));
      }
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Hive write failed (saveGrades)',
          error: e, stackTrace: st);
      // We don't rethrow here to allow the app to continue with network data
    }
  }

  /// Mark grade as seen
  Future<void> markGradeAsSeen(String courseCode, String termId) async {
    try {
      if (!_gradesBox.isOpen) return;

      final key = '${termId}_$courseCode';
      final grade = _gradesBox.get(key);

      if (grade != null) {
        await _gradesBox.put(key, grade.copyWith(isNew: false));
      }
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Hive write failed (markGradeAsSeen)',
          error: e, stackTrace: st);
    }
  }

  /// Get available terms from cache
  List<String> getAvailableTerms() {
    try {
      if (!_gradesBox.isOpen) return [];

      final terms = _gradesBox.values.map((g) => g.termId).toSet().toList();
      terms.sort((a, b) => b.compareTo(a)); // Latest first
      return terms;
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Hive read failed (getAvailableTerms)',
          error: e, stackTrace: st);
      return [];
    }
  }

  // --- Mappers (Moved from Repository) ---

  GradeEntity _mapToEntity(Grade g) {
    return GradeEntity(
      courseCode: g.courseCode,
      courseName: g.courseName,
      termId: g.termId,
      midterm: g.midterm,
      finalExam: g.finalExam,
      makeup: g.makeup,
      letterGrade: g.letterGrade,
      isNew: g.isNew,
      fetchedAt: g.fetchedAt,
    );
  }

  Grade _mapFromEntity(GradeEntity e) {
    return Grade(
      courseCode: e.courseCode,
      courseName: e.courseName,
      termId: e.termId,
      midterm: e.midterm,
      finalExam: e.finalExam,
      makeup: e.makeup,
      letterGrade: e.letterGrade,
      isNew: e.isNew,
      fetchedAt: e.fetchedAt,
    );
  }
}
