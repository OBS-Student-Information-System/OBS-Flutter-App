import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/curriculum_status_entity.dart';
import '../models/curriculum_status_response_dto.dart';

class CurriculumStatusLocalDataSource {
  CurriculumStatusLocalDataSource(this._box);

  final Box _box;

  CurriculumStatusEntity getCurriculumStatus() {
    try {
      final raw = _box.get(StorageConstants.keyCurriculumStatus);
      if (raw == null) return const CurriculumStatusEntity.empty();
      final decoded = jsonDecode(raw as String);
      if (decoded is! Map<String, dynamic>) {
        return const CurriculumStatusEntity.empty();
      }
      return CurriculumStatusResponseDto.fromJson(decoded).toEntity();
    } catch (e, st) {
      AppLogger.w(
        LogTag.transcript,
        'Curriculum status cache read failed',
        error: e,
        stackTrace: st,
      );
      return const CurriculumStatusEntity.empty();
    }
  }

  Future<void> saveCurriculumStatus(Map<String, dynamic> rawData) async {
    try {
      await _box.put(StorageConstants.keyCurriculumStatus, jsonEncode(rawData));
    } catch (e, st) {
      AppLogger.e(
        LogTag.transcript,
        'Curriculum status cache write failed',
        error: e,
        stackTrace: st,
      );
      throw const CacheFailure('Cache write failed');
    }
  }
}
