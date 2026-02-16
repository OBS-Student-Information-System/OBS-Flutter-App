import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/constants/storage_constants.dart';
import '../domain/schedule_model.dart';
import 'dart:convert';

final scheduleProvider = FutureProvider<WeeklySchedule>((ref) async {
  final repository = ref.watch(scheduleRepositoryProvider);
  return repository.getSchedule();
});

final scheduleRepositoryProvider = Provider((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return ScheduleRepository(networkService.valueOrNull?.client ?? Dio());
});

/// Repository for class schedule with stale-while-revalidate caching strategy.
class ScheduleRepository {
  final Dio _dio;
  final String _boxName = 'schedule_cache';

  ScheduleRepository(this._dio);

  Future<WeeklySchedule> getSchedule() async {
    // 1. Try Cache
    try {
      final box = await Hive.openBox(_boxName);
      if (box.isNotEmpty) {
        final cachedData = box.get('weekly_schedule');
        if (cachedData != null) {
          final jsonMap =
              Map<String, dynamic>.from(jsonDecode(jsonEncode(cachedData)));
          // Background fetch to update cache (Stale-while-revalidate pattern could be implemented here)
          _fetchAndCache();
          return parseSchedule(jsonMap);
        }
      }
    } catch (e) {
      // Ignore cache errors, fallback to network
    }

    return _fetchAndCache();
  }

  Future<WeeklySchedule> _fetchAndCache() async {
    final authBox = await Hive.openBox(StorageConstants.boxAuth);
    final cookies = authBox.get(StorageConstants.keyAuthCookies);

    if (cookies == null) {
      throw Exception('Oturum bulunamadı. Lütfen tekrar giriş yapın.');
    }

    final response = await _dio.post('/', data: {
      'action': 'get_schedule',
      'cookies': cookies,
    });

    if (response.data['status'] == 'success') {
      final rawData = response.data['data'];
      final data =
          (rawData is Map<String, dynamic>) ? rawData : <String, dynamic>{};

      // Save to Cache
      final box = await Hive.openBox(_boxName);
      await box.put('weekly_schedule', data);

      return parseSchedule(data);
    } else {
      throw Exception(response.data['message'] ?? 'Failed to load schedule');
    }
  }
}
