import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/gpa_term_entity.dart';
import '../models/gpa_term_dto.dart';

/// Local cache for GPA history. Stores list as JSON string; no Hive adapter required.
class GpaHistoryLocalDataSource {
  GpaHistoryLocalDataSource(this._box);

  final Box _box;

  List<GpaTermEntity> getGpaHistory() {
    try {
      final raw = _box.get(StorageConstants.keyGpaHistory);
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
              return GpaTermDto.fromJson(e).toEntity();
            } catch (_) {
              return null;
            }
          })
          .whereType<GpaTermEntity>()
          .toList();
    } catch (e, st) {
      AppLogger.w(LogTag.gpaHistory, 'GPA history cache read failed',
          error: e, stackTrace: st);
      return [];
    }
  }

  Future<void> saveGpaHistory(List<Map<String, dynamic>> rawList) async {
    try {
      await _box.put(
          StorageConstants.keyGpaHistory, jsonEncode(rawList));
    } catch (e, st) {
      AppLogger.e(LogTag.gpaHistory, 'GPA history cache write failed',
          error: e, stackTrace: st);
      rethrow;
    }
  }
}
