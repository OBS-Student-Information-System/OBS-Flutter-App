import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/network_service.dart';
import '../domain/calendar_entry.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';

part 'calendar_repository.g.dart';

@Riverpod(keepAlive: true)
Future<List<CalendarEntry>> academicCalendar(AcademicCalendarRef ref) async {
  final repository = ref.watch(calendarRepositoryProvider);
  return repository.getCalendar();
}

@Riverpod(keepAlive: true)
CalendarRepository calendarRepository(CalendarRepositoryRef ref) {
  final networkService = ref.watch(networkServiceProvider);
  return CalendarRepository(networkService.valueOrNull?.client ?? Dio());
}

/// Repository for academic calendar data with offline caching support.
class CalendarRepository {
  final Dio _dio;
  final Box<CalendarEntry> _box;

  CalendarRepository(this._dio) : _box = Hive.box<CalendarEntry>('calendarBox');

  /// Fetches academic calendar from backend with offline fallback.
  /// Implements stale-while-revalidate: returns cache immediately, updates in background.
  Future<List<CalendarEntry>> getCalendar() async {
    // 1. Return cached data immediately if available
    if (_box.isNotEmpty) {
      // Trigger background refresh (fire and forget)
      _fetchAndCache();
      return _box.values.toList();
    }

    // 2. No cache available, fetch from network (with loading state)
    return _fetchAndCache();
  }

  /// Internal method to fetch and update cache
  Future<List<CalendarEntry>> _fetchAndCache() async {
    try {
      final authBox = await Hive.openBox(StorageConstants.boxAuth);
      final cookies = authBox.get(StorageConstants.keyAuthCookies);

      if (cookies == null) {
        // If no session, try to return cache or rethrow
        if (_box.isNotEmpty) return _box.values.toList();
        throw Exception("Oturum bulunamadı");
      }

      final response = await _dio.post('/', data: {
        ApiConstants.action: 'get_academic_calendar',
        ApiConstants.cookies: cookies,
      });

      if (response.data['status'] == 'success') {
        final List<dynamic> data = response.data['data'];
        final entries = data.map((e) => CalendarEntry.fromJson(e)).toList();

        await _box.clear();
        await _box.addAll(entries);

        return entries;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      if (_box.isNotEmpty) {
        return _box.values.toList();
      }
      rethrow;
    }
  }
}
