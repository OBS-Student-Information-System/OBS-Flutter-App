import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/enrolled_course_entity.dart';
import '../models/enrolled_course_dto.dart';

/// Local cache for enrolled courses. Stores per-term JSON; no Hive adapter required.
class EnrolledCoursesLocalDataSource {
  EnrolledCoursesLocalDataSource(this._box);

  final Box _box;

  String _key(String? termId) =>
      '${StorageConstants.keyEnrolledCoursesPrefix}${termId ?? "default"}';

  List<EnrolledCourseEntity> getEnrolledCourses({String? termId}) {
    try {
      final raw = _box.get(_key(termId));
      if (raw == null) return [];

      final decoded = jsonDecode(raw as String);
      if (decoded is! List) return [];

      final list = decoded
          .map((e) => e is Map ? Map<String, dynamic>.from(e) : null)
          .whereType<Map<String, dynamic>>()
          .toList();

      return list
          .map((e) {
            try {
              return EnrolledCourseDto.fromJson(e).toEntity();
            } catch (_) {
              return null;
            }
          })
          .whereType<EnrolledCourseEntity>()
          .toList();
    } catch (e, st) {
      AppLogger.w(LogTag.enrolledCourses, 'Enrolled courses cache read failed',
          error: e, stackTrace: st);
      return [];
    }
  }

  Future<void> saveEnrolledCourses({
    required List<Map<String, dynamic>> rawList,
    String? termId,
  }) async {
    try {
      await _box.put(_key(termId), jsonEncode(rawList));
    } catch (e, st) {
      AppLogger.e(
        LogTag.enrolledCourses,
        'Enrolled courses cache write failed',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }
}
