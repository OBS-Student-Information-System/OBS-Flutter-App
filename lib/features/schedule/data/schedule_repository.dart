import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../../core/providers/session_provider.dart';
import '../../auth/data/repositories/auth_repository.dart';
import '../domain/schedule_model.dart';
import '../domain/repositories/i_schedule_repository.dart';

part 'schedule_repository.g.dart';

// Provider is now Sync because Repository creation is Sync
@Riverpod(keepAlive: true)
IScheduleRepository scheduleRepository(ScheduleRepositoryRef ref) {
  // Use requireValue to establish a hard requirement and prevent silent Dio fallback (P1-5)
  final asyncNetwork = ref.watch(networkServiceProvider).requireValue;
  final dio = asyncNetwork.client;

  // Get Box Synchronously (Opened in main.dart)
  final box = Hive.box(StorageConstants.boxSchedule);

  // Inject callback for session expiry
  // This avoids direct dependency on AuthRepository and handles async provider issues
  return ScheduleRepository(dio, box, onSessionExpired: () async {
    try {
      final authRepo = await ref.read(authRepositoryProvider.future);
      await authRepo.logout();
    } catch (e, st) {
      AppLogger.e(LogTag.auth, 'Auto-logout failed', error: e, stackTrace: st);
    }
  }, getSessionCookies: () async {
    return await ref.read(sessionProvider.future);
  });
}

final scheduleProvider = FutureProvider<WeeklySchedule>((ref) async {
  final repository = ref.watch(scheduleRepositoryProvider);
  return repository.getSchedule();
});

/// Alias provider for advisor schedule (uses the same backend action and
/// SWR strategy as the main schedule provider).
final advisorScheduleProvider = scheduleProvider;

/// Repository for class schedule with stale-while-revalidate caching strategy.
class ScheduleRepository implements IScheduleRepository {
  final Dio _dio;
  final Box _box;
  final Future<void> Function() onSessionExpired;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;

  ScheduleRepository(
    this._dio,
    this._box, {
    required this.onSessionExpired,
    required this.getSessionCookies,
  });

  @override
  Future<WeeklySchedule> getSchedule() async {
    // 1. Try Cache
    try {
      if (_box.isNotEmpty) {
        final cachedData = _box.get(StorageConstants.keyWeeklySchedule);
        if (cachedData != null) {
          final jsonMap = _deepCastMap(cachedData);
          // Background fetch to update cache (Stale-while-revalidate pattern could be implemented here)
          _fetchAndCache();
          return parseSchedule(jsonMap);
        }
      }
    } catch (e, st) {
      // Ignore cache errors, fallback to network
      AppLogger.w(LogTag.cache, 'Schedule cache read failed',
          error: e, stackTrace: st);
    }

    return _fetchAndCache();
  }

  /// Returns cached schedule if available, otherwise empty map.
  /// Does NOT trigger network call.
  // Changed to SYNC to avoid Future deadlock
  @override
  WeeklySchedule getCachedScheduleOnly() {
    try {
      if (_box.isNotEmpty) {
        final cachedData = _box.get(StorageConstants.keyWeeklySchedule);

        if (cachedData != null) {
          final jsonMap = _deepCastMap(cachedData);
          return parseSchedule(jsonMap);
        }
      }
    } catch (e, st) {
      AppLogger.w(
          LogTag.cache, 'Schedule cache read failed (getCachedScheduleOnly)',
          error: e, stackTrace: st);
    }
    return {};
  }

  Future<WeeklySchedule> _fetchAndCache() async {
    // Auth logic abstracted away
    final cookies = await getSessionCookies();

    if (cookies == null) {
      // No session found — trigger logout and return empty
      await onSessionExpired();
      return {};
    }

    try {
      final response = await _dio.post('/', data: {
        ApiConstants.action: ApiConstants.actionGetSchedule,
        ApiConstants.cookies: cookies,
      });

      if (response.data[ApiConstants.status] == ApiConstants.statusSuccess) {
        final rawData = response.data[ApiConstants.data];
        final data =
            (rawData is Map<String, dynamic>) ? rawData : <String, dynamic>{};

        // Save to Cache
        await _box.put(StorageConstants.keyWeeklySchedule, data);

        return parseSchedule(data);
      } else {
        final message = response.data[ApiConstants.message] as String? ??
            'Failed to load schedule';

        // Check for session expiry keywords
        if (message.toLowerCase().contains('session expired') ||
            message.toLowerCase().contains('invalid session') ||
            message.toLowerCase().contains('oturum')) {
          // Trigger logout gracefully — _AuthWrapper will navigate to login
          await onSessionExpired();
          return {};
        }

        // Non-session related error — return cached or empty
        return getCachedScheduleOnly();
      }
    } catch (e, st) {
      // Network or parsing error — return cached data instead of crashing
      AppLogger.w(LogTag.schedule, 'Network fetch failed, serving cache',
          error: e, stackTrace: st);
      return getCachedScheduleOnly();
    }
  }

  /// Recursively cast Hive's internal map types to Map<String, dynamic>
  /// without the CPU cost of jsonEncode → jsonDecode round-trip.
  static Map<String, dynamic> _deepCastMap(dynamic data) {
    if (data is Map) {
      return data.map((k, v) => MapEntry(
            k.toString(),
            v is Map
                ? _deepCastMap(v)
                : v is List
                    ? v.map((e) => e is Map ? _deepCastMap(e) : e).toList()
                    : v,
          ));
    }
    return <String, dynamic>{};
  }
}
