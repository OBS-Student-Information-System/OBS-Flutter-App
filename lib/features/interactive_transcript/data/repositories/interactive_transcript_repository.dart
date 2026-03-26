import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/interactive_transcript_entity.dart';
import '../../domain/repositories/i_interactive_transcript_repository.dart';
import '../datasources/interactive_transcript_local_datasource.dart';
import '../models/interactive_transcript_response_dto.dart';

part 'interactive_transcript_repository.g.dart';

@Riverpod(keepAlive: true)
IInteractiveTranscriptRepository interactiveTranscriptRepository(
    InteractiveTranscriptRepositoryRef ref) {
  final dio = ref.watch(networkServiceProvider).requireValue.client;
  final box = Hive.box(StorageConstants.boxInteractiveTranscript);
  final local = InteractiveTranscriptLocalDataSource(box);

  return InteractiveTranscriptRepository(
    dio,
    local,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

class InteractiveTranscriptRepository implements IInteractiveTranscriptRepository {
  InteractiveTranscriptRepository(
    this._dio,
    this._local, {
    required Future<Map<String, dynamic>?> Function() getSessionCookies,
  }) : _getSessionCookies = getSessionCookies;

  final Dio _dio;
  final InteractiveTranscriptLocalDataSource _local;
  final Future<Map<String, dynamic>?> Function() _getSessionCookies;

  bool _hasMeaningfulCache(InteractiveTranscriptEntity entity) {
    return entity.department.trim().isNotEmpty ||
        entity.cgpa.trim().isNotEmpty ||
        entity.totalEcts.trim().isNotEmpty ||
        entity.terms.isNotEmpty;
  }

  @override
  Stream<InteractiveTranscriptEntity> getInteractiveTranscriptStream() async* {
    final cached = _local.getInteractiveTranscript();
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
          ApiConstants.action: ApiConstants.actionGetInteractiveTranscript,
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
            data[ApiConstants.message] as String? ?? 'Transkript alınamadı',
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

      final dto = InteractiveTranscriptResponseDto.fromJson(payload);
      await _local.saveInteractiveTranscript(payload);
      yield dto.toEntity();
    } catch (e, st) {
      if (!_hasMeaningfulCache(cached)) {
        AppLogger.e(
          LogTag.transcript,
          'Interactive transcript fetch failed',
          error: e,
          stackTrace: st,
        );
        throw _mapToFailure(e);
      }
      AppLogger.w(
        LogTag.transcript,
        'Interactive transcript background fetch failed',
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

@riverpod
Stream<InteractiveTranscriptEntity> interactiveTranscriptStream(
    InteractiveTranscriptStreamRef ref) {
  final repo = ref.watch(interactiveTranscriptRepositoryProvider);
  return repo.getInteractiveTranscriptStream();
}

