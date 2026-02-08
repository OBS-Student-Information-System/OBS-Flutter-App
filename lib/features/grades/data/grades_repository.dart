import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/network_service.dart';
import '../domain/grade.dart';

part 'grades_repository.g.dart';

@Riverpod(keepAlive: true)
Future<GradesRepository> gradesRepository(GradesRepositoryRef ref) async {
  final networkService = await ref.watch(networkServiceProvider.future);
  final gradesBox = await Hive.openBox<Grade>('gradeBox');
  return GradesRepository(networkService.client, gradesBox);
}

class GradesRepository {
  final Dio _dio;
  final Box<Grade> _gradesBox;

  GradesRepository(this._dio, this._gradesBox);

  /// Fetch grades from backend with offline caching
  /// Implements stale-while-revalidate pattern
  Future<List<Grade>> fetchGrades({String? termId}) async {
    try {
      print('[REPO] fetchGrades started for term: $termId');
      // Get cached grades immediately (if exist)
      final List<Grade> cachedGrades = getCachedGrades(termId: termId);
      print('[REPO] Found ${cachedGrades.length} cached grades');

      // Get auth cookies from authBox
      final authBox = await Hive.openBox('authBox');
      final cookies = authBox.get('auth_cookies');

      if (cookies == null) {
        // Not authenticated, return cache or empty
        print(
            '[REPO] No cookies, returning ${cachedGrades.length} cached grades');
        return cachedGrades;
      }

      // Call backend
      print('[REPO] Calling backend for grades...');
      final response = await _dio.post(
        '', // Vercel function endpoint
        data: {
          'action': 'get_grades',
          'cookies': cookies,
          if (termId != null) 'term_id': termId, // Add term_id if provided
        },
      );

      print('[REPO] Grades response status: ${response.statusCode}');
      print('[REPO] Grades response data: ${response.data}');

      // Parse response
      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data['status'] == 'success') {
          final gradesData = data['data'] as List;
          print('[REPO] Got ${gradesData.length} grades from backend');
          final newGrades = gradesData
              .map((json) => Grade.fromJson(json as Map<String, dynamic>))
              .toList();

          // Detect new grades (compare with cache)
          final gradesWithNewFlag = _markNewGrades(cachedGrades, newGrades);

          // Save to cache
          await _saveGradesToCache(gradesWithNewFlag, termId: termId);
          print('[REPO] Saved ${gradesWithNewFlag.length} grades to cache');

          return gradesWithNewFlag;
        } else {
          print('[REPO] Backend error: ${data['message']}');
        }
      }

      // Fallback to cache if backend fails
      print('[REPO] Falling back to ${cachedGrades.length} cached grades');
      return cachedGrades;
    } catch (e, stackTrace) {
      print('[REPO ERROR] fetchGrades failed: $e');
      print('[REPO ERROR] Stack: $stackTrace');
      // Network error, return cached grades
      return getCachedGrades(termId: termId);
    }
  }

  /// Get cached grades from Hive
  List<Grade> getCachedGrades({String? termId}) {
    final allGrades = _gradesBox.values.toList();

    if (termId != null) {
      return allGrades.where((g) => g.termId == termId).toList();
    }

    return allGrades;
  }

  /// Mark new grades by comparing with cached versions
  List<Grade> _markNewGrades(List<Grade> oldGrades, List<Grade> newGrades) {
    final result = <Grade>[];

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
  Future<void> _saveGradesToCache(List<Grade> grades, {String? termId}) async {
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
      await _gradesBox.put(key, grade);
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

  /// Get available semesters from backend
  Future<List<Map<String, String>>> fetchAvailableTerms() async {
    try {
      print('[REPO] fetchAvailableTerms started');
      // Get auth cookies
      final authBox = await Hive.openBox('authBox');
      final cookies = authBox.get('auth_cookies');

      print('[REPO] Cookies: ${cookies != null ? "Found" : "NULL"}');

      if (cookies == null) {
        // Return empty if not authenticated
        print('[REPO] No cookies, returning empty');
        return [];
      }

      // Call backend
      print('[REPO] Calling backend for available terms...');
      final response = await _dio.post(
        '',
        data: {
          'action': 'get_available_terms',
          'cookies': cookies,
        },
      );

      print('[REPO] Response status: ${response.statusCode}');
      print('[REPO] Response data: ${response.data}');

      // Parse response
      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data['status'] == 'success') {
          final termsData = data['data'] as List;
          print('[REPO] Got ${termsData.length} terms');
          return termsData.map((term) {
            return {
              'term_id': term['term_id'] as String,
              'term_name': term['term_name'] as String,
            };
          }).toList();
        } else {
          print('[REPO] Backend returned error: ${data['message']}');
        }
      }

      return [];
    } catch (e, stackTrace) {
      print('[REPO ERROR] fetchAvailableTerms failed: $e');
      print('[REPO ERROR] Stack: $stackTrace');
      return [];
    }
  }

  /// Get available semesters (term IDs) from cache
  List<String> getAvailableTerms() {
    final terms = _gradesBox.values.map((g) => g.termId).toSet().toList();
    terms.sort((a, b) => b.compareTo(a)); // Latest first
    return terms;
  }
}
