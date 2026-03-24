import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/offered_course_entity.dart';
import '../../domain/repositories/i_offered_courses_repository.dart';
import '../datasources/offered_courses_local_datasource.dart';
import '../models/offered_course_dto.dart';

part 'offered_courses_repository.g.dart';

@Riverpod(keepAlive: true)
IOfferedCoursesRepository offeredCoursesRepository(OfferedCoursesRepositoryRef ref) {
  final dio = ref.watch(networkServiceProvider).requireValue.client;
  final box = Hive.box(StorageConstants.boxOfferedCourses);
  final local = OfferedCoursesLocalDataSource(box);
  return OfferedCoursesRepository(
    dio,
    local,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

class OfferedCoursesRepository implements IOfferedCoursesRepository {
  OfferedCoursesRepository(
    this._dio,
    this._local, {
    required Future<Map<String, dynamic>?> Function() getSessionCookies,
  }) : _getSessionCookies = getSessionCookies;

  final Dio _dio;
  final OfferedCoursesLocalDataSource _local;
  final Future<Map<String, dynamic>?> Function() _getSessionCookies;

  @override
  Stream<List<OfferedCourseEntity>> getOfferedCoursesStream() async* {
    final cached = _local.getOfferedCourses();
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
          ApiConstants.action: ApiConstants.actionGetOfferedCourses,
          ApiConstants.cookies: cookies,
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
          data[ApiConstants.message] as String? ?? 'Oturum süresi doldu',
        );
      }

      if (data[ApiConstants.status] != ApiConstants.statusSuccess) {
        if (cached.isEmpty) {
          throw ServerFailure(
            data[ApiConstants.message] as String? ?? 'Açılan dersler alınamadı',
            response.statusCode,
          );
        }
        return;
      }

      final list = data[ApiConstants.data];
      if (list is! List) {
        if (cached.isEmpty) throw const ServerFailure('Geçersiz veri');
        return;
      }

      final rawList = list
          .map((e) => e is Map ? Map<String, dynamic>.from(e) : null)
          .whereType<Map<String, dynamic>>()
          .toList();

      final entities = rawList
          .map((e) {
            try {
              final dto = OfferedCourseDto.fromJson(e);
              if (dto.courseCode.isEmpty && dto.courseName.isEmpty) return null;
              return dto.toEntity();
            } catch (_) {
              return null;
            }
          })
          .whereType<OfferedCourseEntity>()
          .toList();

      await _local.saveOfferedCourses(rawList: rawList);
      yield entities;
    } catch (e, st) {
      if (cached.isEmpty) {
        AppLogger.e(
          LogTag.offeredCourses,
          'Offered courses fetch failed',
          error: e,
          stackTrace: st,
        );
        throw _mapToFailure(e);
      }
      AppLogger.w(
        LogTag.offeredCourses,
        'Offered courses background fetch failed',
        error: e,
        stackTrace: st,
      );
    }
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
          return ServerFailure('Sunucu hatası', e.response?.statusCode);
        default:
          return const NetworkFailure('Bağlantı hatası');
      }
    }
    if (e is HiveError) return const CacheFailure();
    return UnknownFailure(e);
  }
}

@riverpod
Stream<List<OfferedCourseEntity>> offeredCoursesStream(OfferedCoursesStreamRef ref) {
  final repo = ref.watch(offeredCoursesRepositoryProvider);
  return repo.getOfferedCoursesStream();
}
