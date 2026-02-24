import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/grade_entity.dart';
import '../models/grade_hive_model.dart';
import '../../../../core/utils/app_logger.dart';

// Mappers moved here

class GradesLocalDataSource {
  final Box<GradeHiveModel> _gradesBox;

  GradesLocalDataSource(this._gradesBox);

  /// Get all cached grades, mapped to Domain Entities
  List<GradeEntity> getGrades({String? termId}) {
    try {
      if (!_gradesBox.isOpen) return [];

      final allGrades = _gradesBox.values.map((g) => g.toEntity()).toList();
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
        await _gradesBox.put(key, GradeHiveModel.fromEntity(grade));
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
        // Since GradeHiveModel is separated, we need to map to entity to update flags then map back
        // Or add a copyWith to GradeHiveModel. We can just mutate or replace it.
        final entity = grade.toEntity().copyWith(isNew: false);
        await _gradesBox.put(key, GradeHiveModel.fromEntity(entity));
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

  // --- Mappers ---
}
