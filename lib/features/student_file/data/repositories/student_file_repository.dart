import 'dart:async';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/student_file_entity.dart';
import '../../domain/models/student_file_model.dart';
import '../../domain/repositories/student_file_repository.dart';
import '../datasources/student_file_local_datasource.dart';

part 'student_file_repository.g.dart';

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

@Riverpod(keepAlive: true)
IStudentFileRepository studentFileRepository(StudentFileRepositoryRef ref) {
  // Prefer synchronous requireValue like grades – eliminates async provider
  // chaining and makes the controller simpler.
  final networkService = ref.watch(networkServiceProvider).requireValue;
  final box = Hive.box(StorageConstants.boxStudentFile);
  final localDataSource = StudentFileLocalDataSource(box);

  return StudentFileRepositoryImpl(
    networkService.client,
    localDataSource,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

// ---------------------------------------------------------------------------
// Repository Implementation
// ---------------------------------------------------------------------------

class StudentFileRepositoryImpl implements IStudentFileRepository {
  final Dio _dio;
  final StudentFileLocalDataSource _localDataSource;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;

  StudentFileRepositoryImpl(
    this._dio,
    this._localDataSource, {
    required this.getSessionCookies,
  });

  // -------------------------------------------------------------------------
  // Stream<StudentFileEntity> – Stale-While-Revalidate
  // -------------------------------------------------------------------------

  @override
  Stream<StudentFileEntity> getStudentFileStream() async* {
    // 1. Yield cached data immediately (Stale)
    final cached = _localDataSource.getStudentFile();
    if (cached != null) {
      yield cached;
    }

    try {
      // 2. Fetch fresh data via the abstracted session provider (no Hive read
      //    inside the Repository – SRP adhered).
      final cookies = await getSessionCookies();
      if (cookies == null) {
        if (cached == null) throw Exception('Oturum bulunamadı');
        return; // Already served cache above
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetStudentFile,
          ApiConstants.cookies: cookies,
        },
      );

      if (response.data is! Map<String, dynamic>) {
        throw const ServerFailure('Sunucu beklenmeyen formatda yanıt döndü.');
      }

      final data = response.data as Map<String, dynamic>;

      if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
        final rawPayload = data[ApiConstants.data] as Map<String, dynamic>;
        final dto = StudentFileResponse.fromJson(rawPayload);

        // 3. Persist to local cache
        await _localDataSource.saveStudentFile(rawPayload);

        // 4. Yield fresh entity (Revalidate)
        yield dto.toEntity();
      } else {
        final message =
            data[ApiConstants.message] ?? 'Öğrenci dosyası alınamadı';
        final errorCode = data[ApiConstants.errorCode];

        if (errorCode == 'SESSION_EXPIRED' || errorCode == 'NO_SESSION') {
          throw AuthFailure(message);
        }
        throw ServerFailure(message);
      }
    } catch (e) {
      if (cached == null) {
        // No fallback – surface the error to the UI
        throw _mapToFailure(e);
      }
      // Cache available → silent fail, keep showing stale data
      AppLogger.w(
        LogTag.network,
        'Background Student File refresh failed – serving cache.',
        error: e,
      );
    }
  }

  // -------------------------------------------------------------------------
  // Synchronous cache access
  // -------------------------------------------------------------------------

  @override
  StudentFileEntity? getCachedStudentFile() {
    return _localDataSource.getStudentFile();
  }

  @override
  Future<void> clearCache() async {
    await _localDataSource.clearStudentFile();
  }
  // -------------------------------------------------------------------------
  // Error mapping
  // -------------------------------------------------------------------------

  Failure _mapToFailure(Object e) {
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.connectionError:
          return const NetworkFailure();
        case DioExceptionType.badResponse:
          return ServerFailure('Sunucu Hatası', e.response?.statusCode);
        default:
          return const NetworkFailure('Bağlantı hatası');
      }
    }
    if (e is HiveError) return const CacheFailure();
    if (e is Failure) return e;
    return UnknownFailure(e);
  }
}
