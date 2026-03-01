import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/network_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../domain/entities/calendar_entity.dart';
import 'dtos/calendar_dto.dart';
import '../domain/mappers/calendar_mapper.dart';
import 'models/calendar_hive_model.dart';
import '../domain/repositories/i_calendar_repository.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';

import '../../../../core/providers/session_provider.dart';

part 'calendar_repository.g.dart';

@Riverpod(keepAlive: true)
Future<List<CalendarEntity>> academicCalendar(AcademicCalendarRef ref) async {
  final repository = ref.watch(calendarRepositoryProvider);
  return repository.getCalendar();
}

@Riverpod(keepAlive: true)
ICalendarRepository calendarRepository(CalendarRepositoryRef ref) {
  // Use requireValue to establish a hard requirement and prevent silent Dio fallback (P1-5)
  final networkService = ref.watch(networkServiceProvider).requireValue;
  return CalendarRepository(networkService.client, getSessionCookies: () async {
    return await ref.read(sessionProvider.future);
  });
}

/// Repository for academic calendar data with offline caching support.
class CalendarRepository implements ICalendarRepository {
  final Dio _dio;
  final Box<CalendarHiveModel> _box;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;

  CalendarRepository(this._dio, {required this.getSessionCookies})
      : _box = Hive.box<CalendarHiveModel>(StorageConstants.boxCalendar);

  /// Fetches academic calendar from backend with offline fallback.
  /// Implements stale-while-revalidate: returns cache immediately, updates in background.
  @override
  Future<List<CalendarEntity>> getCalendar() async {
    // 1. Return cached data immediately if available
    if (_box.isNotEmpty) {
      // Trigger background refresh (fire and forget)
      _fetchAndCache();
      return _box.values.map((e) => e.toEntity()).toList();
    }

    // 2. No cache available, fetch from network (with loading state)
    return _fetchAndCache();
  }

  /// Internal method to fetch and update cache
  Future<List<CalendarEntity>> _fetchAndCache() async {
    try {
      final cookies = await getSessionCookies();

      if (cookies == null) {
        // If no session, try to return cache or rethrow
        if (_box.isNotEmpty)
          return _box.values.map((e) => e.toEntity()).toList();
        throw Exception("Oturum bulunamadı");
      }

      final response = await _dio.post('/', data: {
        ApiConstants.action: ApiConstants.actionGetCalendar,
        ApiConstants.cookies: cookies,
      });

      final errorCode = response.data[ApiConstants.errorCode] as String?;
      if (response.statusCode == 401 ||
          errorCode == ApiConstants.errorCodeSessionExpired ||
          errorCode == ApiConstants.errorCodeNoSession) {
        throw const AuthFailure('Oturum süresi doldu');
      }

      if (response.data[ApiConstants.status] == ApiConstants.statusSuccess) {
        final List<dynamic> data = response.data[ApiConstants.data];

        // Parse DTOs and map to Domain Entities
        final entries =
            data.map((e) => CalendarDto.fromJson(e).toDomain()).toList();

        final hiveModels =
            entries.map((e) => CalendarHiveModel.fromEntity(e)).toList();

        await _box.clear();
        await _box.addAll(hiveModels);

        return entries;
      } else {
        throw Exception(response.data[ApiConstants.message]);
      }
    } catch (e, st) {
      AppLogger.e(LogTag.calendar, 'Calendar fetch failed',
          error: e, stackTrace: st);
      if (_box.isNotEmpty) {
        return _box.values.map((e) => e.toEntity()).toList();
      }
      rethrow;
    }
  }
}
