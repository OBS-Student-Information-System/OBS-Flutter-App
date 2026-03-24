import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/tuition_entity.dart';
import '../../domain/repositories/i_tuition_repository.dart';
import '../datasources/tuition_local_datasource.dart';
import '../models/tuition_response_dto.dart';

part 'tuition_repository.g.dart';

class TuitionRepository implements ITuitionRepository {
  TuitionRepository({
    required NetworkService networkService,
    required Future<Map<String, dynamic>?> Function() getSession,
    required TuitionLocalDataSource localDataSource,
  })  : _networkService = networkService,
        _getSession = getSession,
        _localDataSource = localDataSource;

  final NetworkService _networkService;
  final Future<Map<String, dynamic>?> Function() _getSession;
  final TuitionLocalDataSource _localDataSource;

  @override
  Stream<TuitionEntity> getTuitionStream() async* {
    final cached = _localDataSource.getTuition();
    if (cached != null) {
      yield cached;
    }

    try {
      final session = await _getSession();
      if (session == null || session.isEmpty) {
        throw const AuthFailure('Oturum bulunamadı');
      }

      final response = await _networkService.client.post<Map<String, dynamic>>(
        '/',
        data: {
          ApiConstants.action: ApiConstants.actionGetTuitionFees,
          ApiConstants.cookies: session,
        },
      );

      final payload = response.data;
      if (payload == null) {
        throw const ServerFailure('Sunucu yanıtı alınamadı');
      }

      final status = payload[ApiConstants.status] as String?;
      if (status != ApiConstants.statusSuccess) {
        final code = payload[ApiConstants.errorCode] as String?;
        final message =
            payload[ApiConstants.message] as String? ?? 'Bilinmeyen hata';

        if (code == ApiConstants.errorCodeSessionExpired ||
            code == ApiConstants.errorCodeNoSession) {
          throw AuthFailure(message);
        }
        throw ServerFailure(message);
      }

      final rawData = payload[ApiConstants.data];
      if (rawData is! Map<String, dynamic>) {
        throw const ServerFailure('Harç verisi beklenen formatta değil');
      }

      final dto = TuitionResponseDto.fromJson(rawData);
      final entity = dto.toEntity();
      await _localDataSource.saveTuition(rawData);
      yield entity;
    } on Failure {
      rethrow;
    } catch (e, st) {
      AppLogger.e(
        LogTag.tuition,
        'Tuition stream failed',
        error: e,
        stackTrace: st,
      );
      throw const ServerFailure('Harç bilgileri alınamadı');
    }
  }
}

@riverpod
Future<TuitionLocalDataSource> tuitionLocalDataSource(Ref ref) async {
  final box = await Hive.openBox(StorageConstants.boxTuition);
  return TuitionLocalDataSource(box);
}

@riverpod
Future<ITuitionRepository> tuitionRepository(Ref ref) async {
  final network = await ref.watch(networkServiceProvider.future);
  final local = await ref.watch(tuitionLocalDataSourceProvider.future);

  Future<Map<String, dynamic>?> sessionAccessor() async {
    return ref.read(sessionProvider.future);
  }

  return TuitionRepository(
    networkService: network,
    getSession: sessionAccessor,
    localDataSource: local,
  );
}

@riverpod
Stream<TuitionEntity> tuitionStream(Ref ref) async* {
  final repository = await ref.watch(tuitionRepositoryProvider.future);
  yield* repository.getTuitionStream();
}
