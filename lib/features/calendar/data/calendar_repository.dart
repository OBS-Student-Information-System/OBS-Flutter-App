import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/network_service.dart';
import '../domain/calendar_entry.dart';

part 'calendar_repository.g.dart';

@Riverpod(keepAlive: true)
Future<List<CalendarEntry>> academicCalendar(AcademicCalendarRef ref) async {
  final repository = ref.watch(calendarRepositoryProvider);
  return repository.getCalendar();
}

@Riverpod(keepAlive: true)
CalendarRepository calendarRepository(CalendarRepositoryRef ref) {
  final networkService = ref.watch(networkServiceProvider);
  // Ensure network service is ready
  return CalendarRepository(networkService.valueOrNull?.client ?? Dio());
}

class CalendarRepository {
  final Dio _dio;
  final Box<CalendarEntry> _box;

  CalendarRepository(this._dio)
      : _box = Hive.box<CalendarEntry>(
            'calendarBox'); // Ensure opened in main.dart

  Future<List<CalendarEntry>> getCalendar() async {
    try {
      // 1. Return cached data first (Stale-while-revalidate)
      if (_box.isNotEmpty) {
        // Return cache but trigger update in background?
        // Riverpod's future provider will handle the "loading" state,
        // but if we want SWR, we might need a StateNotifier.
        // For simple FutureProvider, we fetch fresh.
        // But if offline, return cache.
      }

      // 2. Fetch from API
      final response = await _dio.post('/', data: {
        'action': 'get_academic_calendar',
      });

      if (response.data['status'] == 'success') {
        final List<dynamic> data = response.data['data'];
        final entries = data.map((e) => CalendarEntry.fromJson(e)).toList();

        // 3. Update Cache
        await _box.clear();
        await _box.addAll(entries);

        return entries;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      debugPrint('Error fetching calendar: $e');
      // 4. Fallback to cache on error
      if (_box.isNotEmpty) {
        return _box.values.toList();
      }
      rethrow;
    }
  }
}
