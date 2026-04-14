import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/curriculum_status_entity.dart';
import '../../domain/repositories/i_curriculum_status_repository.dart';
import '../datasources/curriculum_status_local_datasource.dart';
import '../models/curriculum_status_response_dto.dart';

final curriculumStatusRepositoryProvider =
    FutureProvider<ICurriculumStatusRepository>((ref) async {
  final dio = (await ref.watch(networkServiceProvider.future)).client;
  final box = Hive.box(StorageConstants.boxCurriculumStatus);
  final local = CurriculumStatusLocalDataSource(box);

  return CurriculumStatusRepository(
    dio,
    local,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
});

final curriculumStatusStreamProvider =
    StreamProvider<CurriculumStatusEntity>((ref) async* {
  final repo = await ref.watch(curriculumStatusRepositoryProvider.future);
  yield* repo.getCurriculumStatusStream();
});

class CurriculumStatusRepository implements ICurriculumStatusRepository {
  CurriculumStatusRepository(
    this._dio,
    this._local, {
    required Future<Map<String, dynamic>?> Function() getSessionCookies,
  }) : _getSessionCookies = getSessionCookies;

  final Dio _dio;
  final CurriculumStatusLocalDataSource _local;
  final Future<Map<String, dynamic>?> Function() _getSessionCookies;

  bool _hasMeaningfulCache(CurriculumStatusEntity entity) {
    return entity.studentName.trim().isNotEmpty ||
        entity.curriculumName.trim().isNotEmpty ||
        entity.terms.isNotEmpty;
  }

  @override
  Stream<CurriculumStatusEntity> getCurriculumStatusStream() async* {
    final cached = _local.getCurriculumStatus();
    if (_hasMeaningfulCache(cached)) {
      yield cached;
    }

    try {
      final cookies = await _getSessionCookies();
      if (cookies == null) {
        if (!_hasMeaningfulCache(cached)) {
          throw const AuthFailure('Oturum bulunamadı');
        }
        return;
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetCurriculumStatus,
          ApiConstants.cookies: cookies,
        },
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        if (!_hasMeaningfulCache(cached)) {
          throw const ServerFailure('Geçersiz yanıt');
        }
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
        if (!_hasMeaningfulCache(cached)) {
          throw ServerFailure(
            data[ApiConstants.message] as String? ??
                'Müfredat durumu alınamadı',
            response.statusCode,
          );
        }
        return;
      }

      final payload = data[ApiConstants.data];
      if (payload is! Map<String, dynamic>) {
        if (!_hasMeaningfulCache(cached)) {
          throw const ServerFailure('Geçersiz veri');
        }
        return;
      }

      final dto = CurriculumStatusResponseDto.fromJson(payload);
      await _local.saveCurriculumStatus(payload);
      yield dto.toEntity();
    } catch (e, st) {
      if (!_hasMeaningfulCache(cached)) {
        AppLogger.e(
          LogTag.transcript,
          'Curriculum status fetch failed',
          error: e,
          stackTrace: st,
        );
        throw _mapToFailure(e);
      }
      AppLogger.w(
        LogTag.transcript,
        'Curriculum status background fetch failed',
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
    return UnknownFailure(e);
  }
}
