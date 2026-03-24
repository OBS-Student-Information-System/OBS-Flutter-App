import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/course_registration_entity.dart';
import '../models/course_registration_response_dto.dart';

class CourseRegistrationLocalDataSource {
  CourseRegistrationLocalDataSource(this._box);

  final Box _box;

  CourseRegistrationEntity? getSummary() {
    try {
      final raw = _box.get(StorageConstants.keyCourseRegistration);
      if (raw == null) return null;

      final decoded = jsonDecode(raw as String);
      if (decoded is! Map<String, dynamic>) return null;

      final dto = CourseRegistrationResponseDto.fromJson(decoded);
      return dto.toEntity();
    } catch (e, st) {
      AppLogger.w(
        LogTag.courseRegistration,
        'Course registration cache read failed',
        error: e,
        stackTrace: st,
      );
      return null;
    }
  }

  Future<void> saveSummary(Map<String, dynamic> rawData) async {
    try {
      await _box.put(
        StorageConstants.keyCourseRegistration,
        jsonEncode(rawData),
      );
    } catch (e, st) {
      AppLogger.e(
        LogTag.courseRegistration,
        'Course registration cache write failed',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }
}
