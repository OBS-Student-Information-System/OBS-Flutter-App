import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/department_schedule_entity.dart';
import '../../domain/entities/department_schedule_lesson_entity.dart';
import '../../domain/repositories/i_department_schedule_repository.dart';
import '../datasources/department_schedule_local_datasource.dart';
import '../models/department_schedule_lesson_dto.dart';

part 'department_schedule_repository.g.dart';

@Riverpod(keepAlive: true)
IDepartmentScheduleRepository departmentScheduleRepository(
    DepartmentScheduleRepositoryRef ref) {
  final dio = ref.watch(networkServiceProvider).requireValue.client;
  final box = Hive.box(StorageConstants.boxDepartmentSchedule);
  final local = DepartmentScheduleLocalDataSource(box);
  return DepartmentScheduleRepository(
    dio,
    local,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

class DepartmentScheduleRepository implements IDepartmentScheduleRepository {
  DepartmentScheduleRepository(
    this._dio,
    this._local, {
    required Future<Map<String, dynamic>?> Function() getSessionCookies,
  }) : _getSessionCookies = getSessionCookies;

  final Dio _dio;
  final DepartmentScheduleLocalDataSource _local;
  final Future<Map<String, dynamic>?> Function() _getSessionCookies;

  @override
  Stream<DepartmentScheduleEntity> getDepartmentScheduleStream({
    String? termId,
  }) async* {
    final cached = _local.getDepartmentSchedule(termId: termId);
    if (cached.isNotEmpty) {
      yield cached;
    }

    try {
      final cookies = await _getSessionCookies();
      if (cookies == null) {
        if (cached.isEmpty) throw const AuthFailure('Oturum bulunamadı');
        return;
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetDepartmentSchedule,
          ApiConstants.cookies: cookies,
          if (termId != null) ApiConstants.termId: termId,
        },
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        if (cached.isEmpty) throw const ServerFailure('Geçersiz yanıt');
        return;
      }

      final errorCode = data[ApiConstants.errorCode] as String?;
      if (errorCode == ApiConstants.errorCodeSessionExpired ||
          errorCode == ApiConstants.errorCodeNoSession) {
        throw AuthFailure(
            data[ApiConstants.message] as String? ?? 'Oturum süresi doldu');
      }

      if (data[ApiConstants.status] != ApiConstants.statusSuccess) {
        if (cached.isEmpty) {
          throw ServerFailure(
            data[ApiConstants.message] as String? ?? 'Bölüm programı alınamadı',
            response.statusCode,
          );
        }
        return;
      }

      final rawData = data[ApiConstants.data];
      if (rawData is! Map<String, dynamic>) {
        if (cached.isEmpty) throw const ServerFailure('Geçersiz veri');
        return;
      }

      final entity = _parseData(rawData);
      await _local.saveDepartmentSchedule(rawData: rawData, termId: termId);
      yield entity;
    } catch (e, st) {
      if (cached.isEmpty) {
        AppLogger.e(
            LogTag.departmentSchedule, 'Department schedule fetch failed',
            error: e, stackTrace: st);
        throw _mapToFailure(e);
      }
      AppLogger.w(LogTag.departmentSchedule,
          'Department schedule background fetch failed',
          error: e, stackTrace: st);
    }
  }

  DepartmentScheduleEntity _parseData(Map<String, dynamic> data) {
    final result =
        <String, Map<String, List<DepartmentScheduleLessonEntity>>>{};

    for (final entry in data.entries) {
      final classLabel = entry.key;
      final dayMap = entry.value;
      if (dayMap is! Map<String, dynamic>) continue;

      result[classLabel] = {};
      for (final dayEntry in dayMap.entries) {
        final dayKey = dayEntry.key;
        final list = dayEntry.value;
        if (list is! List) continue;

        result[classLabel]![dayKey] = list
            .map((e) {
              if (e is! Map<String, dynamic>) return null;
              try {
                return DepartmentScheduleLessonDto.fromJson(e).toEntity();
              } catch (_) {
                return null;
              }
            })
            .whereType<DepartmentScheduleLessonEntity>()
            .toList();
      }
    }

    return result;
  }

  Failure _mapToFailure(Object e) {
    if (e is Failure) return e;
    if (e is DioException) {
      if (e.response?.statusCode == 401) {
        return const AuthFailure('Oturum süresi doldu');
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.connectionError:
          return const NetworkFailure();
        case DioExceptionType.badResponse:
          return ServerFailure(
            'Sunucu hatası',
            e.response?.statusCode,
          );
        default:
          return const NetworkFailure('Bağlantı hatası');
      }
    }
    if (e is HiveError) return const CacheFailure();
    return UnknownFailure(e);
  }
}

/// Stream provider: optional termId (e.g. from dropdown).
final departmentScheduleStreamProvider = StreamProvider.autoDispose
    .family<DepartmentScheduleEntity, String?>((ref, termId) {
  final repo = ref.watch(departmentScheduleRepositoryProvider);
  return repo.getDepartmentScheduleStream(termId: termId);
});
