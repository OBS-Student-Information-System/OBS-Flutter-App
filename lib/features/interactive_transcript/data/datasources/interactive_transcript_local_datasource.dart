import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/interactive_transcript_entity.dart';
import '../models/interactive_transcript_response_dto.dart';

class InteractiveTranscriptLocalDataSource {
  InteractiveTranscriptLocalDataSource(this._box);

  final Box _box;

  InteractiveTranscriptEntity getInteractiveTranscript() {
    try {
      final raw = _box.get(StorageConstants.keyInteractiveTranscript);
      if (raw == null) return const InteractiveTranscriptEntity.empty();

      final decoded = jsonDecode(raw as String);
      if (decoded is! Map<String, dynamic>) {
        return const InteractiveTranscriptEntity.empty();
      }

      return InteractiveTranscriptResponseDto.fromJson(decoded).toEntity();
    } catch (e, st) {
      AppLogger.w(
        LogTag.transcript,
        'Interactive transcript cache read failed',
        error: e,
        stackTrace: st,
      );
      return const InteractiveTranscriptEntity.empty();
    }
  }

  Future<void> saveInteractiveTranscript(Map<String, dynamic> rawData) async {
    try {
      await _box.put(
        StorageConstants.keyInteractiveTranscript,
        jsonEncode(rawData),
      );
    } catch (e, st) {
      AppLogger.e(
        LogTag.transcript,
        'Interactive transcript cache write failed',
        error: e,
        stackTrace: st,
      );
      throw CacheFailure('Cache write failed');
    }
  }
}

