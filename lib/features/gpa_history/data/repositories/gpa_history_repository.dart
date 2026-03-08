import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/gpa_term_entity.dart';
import '../../domain/repositories/i_gpa_history_repository.dart';
import '../datasources/gpa_history_local_datasource.dart';
import '../models/gpa_term_dto.dart';

part 'gpa_history_repository.g.dart';

@Riverpod(keepAlive: true)
IGpaHistoryRepository gpaHistoryRepository(GpaHistoryRepositoryRef ref) {
  final dio = ref.watch(networkServiceProvider).requireValue.client;
  final box = Hive.box(StorageConstants.boxGpaHistory);
  final local = GpaHistoryLocalDataSource(box);
  return GpaHistoryRepository(
    dio,
    local,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

class GpaHistoryRepository implements IGpaHistoryRepository {
  GpaHistoryRepository(
    this._dio,
    this._local, {
    required Future<Map<String, dynamic>?> Function() getSessionCookies,
  }) : _getSessionCookies = getSessionCookies;

  final Dio _dio;
  final GpaHistoryLocalDataSource _local;
  final Future<Map<String, dynamic>?> Function() _getSessionCookies;

  @override
  Stream<List<GpaTermEntity>> getGpaHistoryStream() async* {
    final cached = _local.getGpaHistory();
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
          ApiConstants.action: ApiConstants.actionGetGpaHistory,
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
        throw AuthFailure(data[ApiConstants.message] as String? ?? 'Oturum süresi doldu');
      }

      if (data[ApiConstants.status] != ApiConstants.statusSuccess) {
        if (cached.isEmpty) {
          throw ServerFailure(
            data[ApiConstants.message] as String? ?? 'Dönem ortalamaları alınamadı',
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
              return GpaTermDto.fromJson(e).toEntity();
            } catch (_) {
              return null;
            }
          })
          .whereType<GpaTermEntity>()
          .toList();

      await _local.saveGpaHistory(rawList);
      yield entities;
    } catch (e, st) {
      if (cached.isEmpty) {
        AppLogger.e(LogTag.gpaHistory, 'GPA history fetch failed',
            error: e, stackTrace: st);
        throw _mapToFailure(e);
      }
      AppLogger.w(LogTag.gpaHistory, 'GPA history background fetch failed',
          error: e, stackTrace: st);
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

/// SWR stream: yields cache first, then fresh data. Invalidate to refresh.
final gpaHistoryStreamProvider =
    StreamProvider.autoDispose<List<GpaTermEntity>>((ref) {
  final repo = ref.watch(gpaHistoryRepositoryProvider);
  return repo.getGpaHistoryStream();
});
