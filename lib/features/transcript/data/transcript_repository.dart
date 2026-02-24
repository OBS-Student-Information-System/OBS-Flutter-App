import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/constants/storage_constants.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/network_service.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/providers/session_provider.dart';
import '../domain/transcript_model.dart';
import 'models/transcript_hive_model.dart';
import '../domain/repositories/i_transcript_repository.dart';

part 'transcript_repository.g.dart';

@Riverpod(keepAlive: true)
Future<ITranscriptRepository> transcriptRepository(
    TranscriptRepositoryRef ref) async {
  // Await network service initialization to prevent silent `Dio()` instantiation (P1-5)
  final networkService = await ref.watch(networkServiceProvider.future);
  return TranscriptRepository(networkService.client,
      getSessionCookies: () async {
    return await ref.read(sessionProvider.future);
  });
}

@Riverpod(keepAlive: true)
Future<Transcript?> transcript(TranscriptRef ref) async {
  final repo = await ref.watch(transcriptRepositoryProvider.future);
  return repo.getTranscript();
}

/// Repository for transcript data with offline caching.
/// Implements stale-while-revalidate pattern for optimal UX.
class TranscriptRepository implements ITranscriptRepository {
  final Dio _dio;
  final Box _transcriptBox;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;

  TranscriptRepository(this._dio, {required this.getSessionCookies})
      : _transcriptBox =
            Hive.box<TranscriptHiveModel>(StorageConstants.boxTranscript);

  /// Gets cached transcript from local storage.
  @override
  Transcript? getCachedTranscript() {
    final cached = _transcriptBox.get(StorageConstants.keyTranscript);
    if (cached != null) {
      return cached.toEntity();
    }
    return null;
  }

  /// Fetches transcript with stale-while-revalidate pattern.
  /// Returns cached data immediately if available, fetches fresh data in background.
  @override
  Future<Transcript?> getTranscript() async {
    // 1. Return cached data immediately if available
    final cached = getCachedTranscript();
    if (cached != null) {
      // Trigger background refresh (fire and forget)
      _fetchAndCache();
      return cached;
    }

    // 2. No cache available, fetch from network (with loading state)
    return _fetchAndCache();
  }

  /// Forces a fresh fetch from network (bypasses cache).
  @override
  Future<Transcript?> refreshTranscript() async {
    return _fetchAndCache();
  }

  /// Internal method to fetch from network and update cache.
  Future<Transcript?> _fetchAndCache() async {
    try {
      final cookies = await getSessionCookies();

      if (cookies == null) {
        // Return cached if available, null otherwise
        return getCachedTranscript();
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetTranscript,
          ApiConstants.cookies: cookies,
        },
      );

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final transcriptData =
              data[ApiConstants.data] as Map<String, dynamic>;
          final transcript = Transcript.fromJson(transcriptData);

          // Save to cache
          await _transcriptBox.put(StorageConstants.keyTranscript,
              TranscriptHiveModel.fromEntity(transcript));

          return transcript;
        }
      }

      // Fetch failed, return cached if available
      return getCachedTranscript();
    } catch (e, st) {
      AppLogger.w(LogTag.transcript, 'Transcript fetch failed, serving cache',
          error: e, stackTrace: st);
      return getCachedTranscript();
    }
  }
}
