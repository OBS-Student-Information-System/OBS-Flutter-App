import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/department_schedule_entity.dart';
import '../../domain/entities/department_schedule_lesson_entity.dart';
import '../models/department_schedule_lesson_dto.dart';

/// Local cache for department schedule. Stores per-term JSON; no Hive adapter.
class DepartmentScheduleLocalDataSource {
  DepartmentScheduleLocalDataSource(this._box);

  final Box _box;

  String _key(String? termId) =>
      '${StorageConstants.keyDepartmentSchedulePrefix}${termId ?? "default"}';

  DepartmentScheduleEntity getDepartmentSchedule({String? termId}) {
    try {
      final raw = _box.get(_key(termId));
      if (raw == null) return {};

      final decoded = jsonDecode(raw as String);
      if (decoded is! Map<String, dynamic>) return {};

      final data = decoded;
      final result =
          <String, Map<String, List<DepartmentScheduleLessonEntity>>>{};

      for (final entry in data.entries) {
        final classLabel = entry.key;
        final dayMap = entry.value;
        if (dayMap is! Map<String, dynamic>) continue;

        result[classLabel] = {};
        for (final dayEntry in dayMap.entries) {
          final dayKey = dayEntry.key;
          final list = dayEntry.value;
          if (list is! List) continue;

          result[classLabel]![dayKey] = list
              .map((e) {
                if (e is! Map<String, dynamic>) return null;
                try {
                  return DepartmentScheduleLessonDto.fromJson(e).toEntity();
                } catch (_) {
                  return null;
                }
              })
              .whereType<DepartmentScheduleLessonEntity>()
              .toList();
        }
      }

      return result;
    } catch (e, st) {
      AppLogger.w(
          LogTag.departmentSchedule, 'Department schedule cache read failed',
          error: e, stackTrace: st);
      return {};
    }
  }

  Future<void> saveDepartmentSchedule({
    required Map<String, dynamic> rawData,
    String? termId,
  }) async {
    try {
      await _box.put(_key(termId), jsonEncode(rawData));
    } catch (e, st) {
      AppLogger.e(
          LogTag.departmentSchedule, 'Department schedule cache write failed',
          error: e, stackTrace: st);
      rethrow;
    }
  }
}
