import 'dart:convert';
import 'package:hive/hive.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/student_file_entity.dart';
import '../../domain/models/student_file_model.dart';

/// Isolates all Hive read/write operations for the Student File feature.
/// The Repository must not open boxes or call Hive directly.
class StudentFileLocalDataSource {
  final Box _box;

  StudentFileLocalDataSource(this._box);

  /// Returns cached [StudentFileEntity] or null if nothing is stored yet.
  StudentFileEntity? getStudentFile() {
    try {
      final raw = _box.get(StorageConstants.keyStudentFile);
      if (raw == null) return null;

      final json = jsonDecode(raw as String) as Map<String, dynamic>;
      return StudentFileResponse.fromJson(json).toEntity();
    } catch (e) {
      AppLogger.w(
        LogTag.network,
        'Failed to decode cached student file – cache will be ignored.',
        error: e,
      );
      return null;
    }
  }

  /// Persists a [StudentFileEntity] to Hive by re-encoding it via the DTO.
  /// We store the raw network JSON string (not the entity) to avoid Hive
  /// adapter complexity for deeply nested types.
  Future<void> saveStudentFile(Map<String, dynamic> rawJson) async {
    await _box.put(StorageConstants.keyStudentFile, jsonEncode(rawJson));
  }

  /// Clears the cached student file completely.
  Future<void> clearStudentFile() async {
    await _box.delete(StorageConstants.keyStudentFile);
  }
}
