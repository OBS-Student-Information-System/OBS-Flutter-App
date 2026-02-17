import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/network_service.dart';
import '../domain/grade.dart';
import '../domain/entities/grade_entity.dart';
import '../data/models/grade_dto.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/constants/storage_constants.dart';

part 'grades_repository.g.dart';

@Riverpod(keepAlive: true)
GradesRepository gradesRepository(GradesRepositoryRef ref) {
  // 1. Get Network Service (Expect it to be ready because Auth used it)
  // If not ready, this will throw, and Dashboard will handle it (loading/error)
  final networkService = ref.watch(networkServiceProvider).requireValue;

  // 2. Get Hive Box (Sync)
  final gradesBox = Hive.box<Grade>(StorageConstants.boxGrade);

  return GradesRepository(networkService.client, gradesBox);
}

/// Repository for student grades with offline caching and change detection.
///
/// Implements stale-while-revalidate pattern to provide instant cached data
/// while fetching fresh data in the background.
class GradesRepository {
  final Dio _dio;
  final Box<Grade> _gradesBox;

  GradesRepository(this._dio, this._gradesBox);

  /// Fetches grades from backend with offline caching.
  ///
  /// Returns cached grades immediately, then updates cache with fresh data.
  /// If backend fails, falls back to cached data.
  ///
  /// [termId] - Optional semester identifier. If null, fetches all terms.
  /// Fetches grades from backend with offline caching.
  ///
  /// Returns cached grades immediately, then updates cache with fresh data.
  /// If backend fails, falls back to cached data.
  ///
  /// [termId] - Optional semester identifier. If null, fetches all terms.
  Future<List<GradeEntity>> fetchGrades({String? termId}) async {
    try {
      final List<GradeEntity> cachedGrades = getCachedGrades(termId: termId);

      final authBox = await Hive.openBox(StorageConstants.boxAuth);
      final cookies = authBox.get(StorageConstants.keyAuthCookies);

      if (cookies == null) {
        return cachedGrades;
      }
      final response = await _dio.post(
        '', // Vercel function endpoint
        data: {
          ApiConstants.action: ApiConstants.actionGetGrades,
          ApiConstants.cookies: cookies,
          if (termId != null) ApiConstants.termId: termId,
        },
      );

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final gradesData = data[ApiConstants.data] as List;

          // Parse using DTO
          final newGrades = gradesData
              .map((json) =>
                  GradeDto.fromJson(json as Map<String, dynamic>).toEntity())
              .toList();

          if (data.containsKey('gpa')) {
            await authBox.put(StorageConstants.keyStudentGpa, data['gpa']);
          }

          final gradesWithNewFlag = _markNewGrades(cachedGrades, newGrades);
          await _saveGradesToCache(gradesWithNewFlag, termId: termId);
          return gradesWithNewFlag;
        }
      }

      return cachedGrades;
    } catch (e) {
      return getCachedGrades(termId: termId);
    }
  }

  /// Retrieves cached grades from local storage.
  ///
  /// [termId] - Optional semester filter. Returns all grades if null.
  List<GradeEntity> getCachedGrades({String? termId}) {
    final allGrades = _gradesBox.values.map(_mapToEntity).toList();

    if (termId != null) {
      return allGrades.where((g) => g.termId == termId).toList();
    }

    return allGrades;
  }

  /// Helper to map legacy Hive Grade to Domain Entity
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

  /// Helper to map Domain Entity back to legacy Hive Grade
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

  /// Mark new grades by comparing with cached versions
  List<GradeEntity> _markNewGrades(
      List<GradeEntity> oldGrades, List<GradeEntity> newGrades) {
    final result = <GradeEntity>[];

    for (final newGrade in newGrades) {
      // Find matching old grade
      final oldGrade = oldGrades.firstWhere(
        (g) =>
            g.courseCode == newGrade.courseCode && g.termId == newGrade.termId,
        orElse: () => newGrade, // If not found, it's a new course
      );

      // Check if any grade changed
      final hasChanged = oldGrade.midterm != newGrade.midterm ||
          oldGrade.finalExam != newGrade.finalExam ||
          oldGrade.makeup != newGrade.makeup ||
          oldGrade.letterGrade != newGrade.letterGrade;

      result.add(newGrade.copyWith(isNew: hasChanged));
    }

    return result;
  }

  /// Save grades to cache
  Future<void> _saveGradesToCache(List<GradeEntity> grades,
      {String? termId}) async {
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
  }

  /// Mark a grade as "seen" (remove new indicator)
  Future<void> markGradeAsSeen(String courseCode, String termId) async {
    final key = '${termId}_$courseCode';
    final grade = _gradesBox.get(key);

    if (grade != null) {
      await _gradesBox.put(key, grade.copyWith(isNew: false));
    }
  }

  /// Fetches available semesters from backend.
  ///
  /// Returns a list of maps containing term_id and term_name for each semester.
  Future<List<Map<String, String>>> fetchAvailableTerms() async {
    try {
      final authBox = await Hive.openBox(StorageConstants.boxAuth);
      final cookies = authBox.get(StorageConstants.keyAuthCookies);

      if (cookies == null) {
        return [];
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetTerms,
          ApiConstants.cookies: cookies,
        },
      );

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final termsData = data[ApiConstants.data] as List;
          return termsData.map((term) {
            return {
              'term_id': term['term_id'] as String,
              'term_name': term['term_name'] as String,
            };
          }).toList();
        }
      }

      return [];
    } catch (e) {
      return [];
    }
  }

  /// Get available semesters (term IDs) from cache
  List<String> getAvailableTerms() {
    final terms = _gradesBox.values.map((g) => g.termId).toSet().toList();
    terms.sort((a, b) => b.compareTo(a)); // Latest first
    return terms;
  }

  /// Get stored Cumulative GPA
  String? getCumulativeGpa() {
    // We access authBox synchronously because it's usually open
    if (Hive.isBoxOpen(StorageConstants.boxAuth)) {
      return Hive.box(StorageConstants.boxAuth)
          .get(StorageConstants.keyStudentGpa) as String?;
    }
    return null;
  }
}
