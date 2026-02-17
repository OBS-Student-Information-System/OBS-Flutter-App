import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/constants/storage_constants.dart';
import '../domain/schedule_model.dart';
import 'dart:convert';

part 'schedule_repository.g.dart';

// Provider is now Sync because Repository creation is Sync
@Riverpod(keepAlive: true)
ScheduleRepository scheduleRepository(ScheduleRepositoryRef ref) {
  // Network Service might be loading, but we expect it ready.
  // Using read/watch with requireValue might throw if not ready.
  // But since we are in a Provider based on another provider...
  // Actually, let's use valueOrNull just to be safe during hot reload,
  // but for production flow, Auth has ensured Network is ready.
  final asyncNetwork = ref.watch(networkServiceProvider);
  final dio = asyncNetwork.valueOrNull?.client ?? Dio();

  // Get Box Synchronously (Opened in main.dart)
  // Hardcoded box name used in main.dart was 'schedule_cache'
  final box = Hive.box('schedule_cache');

  return ScheduleRepository(dio, box);
}

final scheduleProvider = FutureProvider<WeeklySchedule>((ref) async {
  final repository = ref.watch(scheduleRepositoryProvider);
  return repository.getSchedule();
});

/// Repository for class schedule with stale-while-revalidate caching strategy.
class ScheduleRepository {
  final Dio _dio;
  final Box _box;

  ScheduleRepository(this._dio, this._box);

  Future<WeeklySchedule> getSchedule() async {
    // 1. Try Cache
    try {
      if (_box.isNotEmpty) {
        final cachedData = _box.get('weekly_schedule');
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
      print("Schedule Cache Error: $e");
    }

    return _fetchAndCache();
  }

  /// Returns cached schedule if available, otherwise empty map.
  /// Does NOT trigger network call.
  // Changed to SYNC to avoid Future deadlock
  WeeklySchedule getCachedScheduleOnly() {
    print("### SCHED_REPO: getCachedScheduleOnly called (SYNC)");
    try {
      if (_box.isNotEmpty) {
        print("### SCHED_REPO: Box not empty. Getting data...");
        final cachedData = _box.get('weekly_schedule');
        print(
            "### SCHED_REPO: Data retrieved. Type: ${cachedData.runtimeType}");

        if (cachedData != null) {
          print("### SCHED_REPO: Converting JSON...");
          final jsonMap =
              Map<String, dynamic>.from(jsonDecode(jsonEncode(cachedData)));
          print("### SCHED_REPO: Parsing Schedule...");

          // Re-enabling logic since we know parse is fine
          final result = parseSchedule(jsonMap);
          print("### SCHED_REPO: Parsed. Returning.");
          return result;
        }
      } else {
        print("### SCHED_REPO: Box empty.");
      }
    } catch (e) {
      print("### SCHED_REPO: Error: $e");
    }
    return {};
  }

  Future<WeeklySchedule> _fetchAndCache() async {
    // Auth Box is also opened in main, use sync access
    final authBox = Hive.box(StorageConstants.boxAuth);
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
      await _box.put('weekly_schedule', data);

      return parseSchedule(data);
    } else {
      throw Exception(response.data['message'] ?? 'Failed to load schedule');
    }
  }
}
