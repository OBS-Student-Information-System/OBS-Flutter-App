import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/tuition_entity.dart';
import '../models/tuition_response_dto.dart';

class TuitionLocalDataSource {
  TuitionLocalDataSource(this._box);

  final Box _box;

  TuitionEntity? getTuition() {
    try {
      final raw = _box.get(StorageConstants.keyTuition);
      if (raw == null) return null;

      final decoded = jsonDecode(raw as String);
      if (decoded is! Map<String, dynamic>) return null;

      final dto = TuitionResponseDto.fromJson(decoded);
      return dto.toEntity();
    } catch (e, st) {
      AppLogger.w(
        LogTag.tuition,
        'Tuition cache read failed',
        error: e,
        stackTrace: st,
      );
      return null;
    }
  }

  Future<void> saveTuition(Map<String, dynamic> rawData) async {
    try {
      await _box.put(StorageConstants.keyTuition, jsonEncode(rawData));
    } catch (e, st) {
      AppLogger.e(
        LogTag.tuition,
        'Tuition cache write failed',
        error: e,
        stackTrace: st,
      );
      rethrow;
    }
  }
}
