import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/offered_course_entity.dart';
import '../models/offered_course_dto.dart';

class OfferedCoursesLocalDataSource {
  OfferedCoursesLocalDataSource(this._box);

  final Box _box;

  List<OfferedCourseEntity> getOfferedCourses() {
    try {
      final raw = _box.get(StorageConstants.keyOfferedCourses);
      if (raw == null) return [];

      final decoded = jsonDecode(raw as String);
      if (decoded is! List) return [];

      final rows = decoded
          .map((e) => e is Map ? Map<String, dynamic>.from(e) : null)
          .whereType<Map<String, dynamic>>()
          .toList();

      return rows
          .map((e) {
            try {
              return OfferedCourseDto.fromJson(e).toEntity();
            } catch (_) {
              return null;
            }
          })
          .whereType<OfferedCourseEntity>()
          .toList();
    } catch (e, st) {
      AppLogger.w(
        LogTag.offeredCourses,
        'Offered courses cache read failed',
        error: e,
        stackTrace: st,
      );
      return [];
    }
  }

  Future<void> saveOfferedCourses({
    required List<Map<String, dynamic>> rawList,
  }) async {
    try {
      await _box.put(StorageConstants.keyOfferedCourses, jsonEncode(rawList));
    } catch (e, st) {
      AppLogger.e(
        LogTag.offeredCourses,
        'Offered courses cache write failed',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }
}
