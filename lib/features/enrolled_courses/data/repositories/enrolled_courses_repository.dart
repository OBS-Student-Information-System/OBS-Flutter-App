import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/enrolled_course_entity.dart';
import '../../domain/repositories/i_enrolled_courses_repository.dart';
import '../datasources/enrolled_courses_local_datasource.dart';
import '../models/enrolled_course_dto.dart';

part 'enrolled_courses_repository.g.dart';

@Riverpod(keepAlive: true)
IEnrolledCoursesRepository enrolledCoursesRepository(
    EnrolledCoursesRepositoryRef ref) {
  final dio = ref.watch(networkServiceProvider).requireValue.client;
  final box = Hive.box(StorageConstants.boxEnrolledCourses);
  final local = EnrolledCoursesLocalDataSource(box);
  return EnrolledCoursesRepository(
    dio,
    local,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

class EnrolledCoursesRepository implements IEnrolledCoursesRepository {
  EnrolledCoursesRepository(
    this._dio,
    this._local, {
    required Future<Map<String, dynamic>?> Function() getSessionCookies,
  }) : _getSessionCookies = getSessionCookies;

  final Dio _dio;
  final EnrolledCoursesLocalDataSource _local;
  final Future<Map<String, dynamic>?> Function() _getSessionCookies;

  @override
  Stream<List<EnrolledCourseEntity>> getEnrolledCoursesStream({
    String? termId,
  }) async* {
    final cached = _local.getEnrolledCourses(termId: termId);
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
          ApiConstants.action: ApiConstants.actionGetEnrolledCourses,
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
            data[ApiConstants.message] as String? ?? 'Alınan dersler alınamadı',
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
              return EnrolledCourseDto.fromJson(e).toEntity();
            } catch (_) {
              return null;
            }
          })
          .whereType<EnrolledCourseEntity>()
          .toList();

      await _local.saveEnrolledCourses(rawList: rawList, termId: termId);
      yield entities;
    } catch (e, st) {
      if (cached.isEmpty) {
        AppLogger.e(
          LogTag.enrolledCourses,
          'Enrolled courses fetch failed',
          error: e,
          stackTrace: st,
        );
        throw _mapToFailure(e);
      }
      AppLogger.w(
        LogTag.enrolledCourses,
        'Enrolled courses background fetch failed',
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

/// SWR stream provider: cache first, then network.
@Riverpod()
Stream<List<EnrolledCourseEntity>> enrolledCoursesStream(
    EnrolledCoursesStreamRef ref,
    {String? termId}) {
  final repo = ref.watch(enrolledCoursesRepositoryProvider);
  return repo.getEnrolledCoursesStream(termId: termId);
}
