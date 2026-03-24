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
import '../../domain/entities/course_registration_entity.dart';
import '../../domain/repositories/i_course_registration_repository.dart';
import '../datasources/course_registration_local_datasource.dart';
import '../models/course_registration_response_dto.dart';

part 'course_registration_repository.g.dart';

class CourseRegistrationRepository implements ICourseRegistrationRepository {
  CourseRegistrationRepository({
    required NetworkService networkService,
    required Future<Map<String, dynamic>?> Function() getSession,
    required CourseRegistrationLocalDataSource localDataSource,
  })  : _networkService = networkService,
        _getSession = getSession,
        _localDataSource = localDataSource;

  final NetworkService _networkService;
  final Future<Map<String, dynamic>?> Function() _getSession;
  final CourseRegistrationLocalDataSource _localDataSource;

  @override
  Stream<CourseRegistrationEntity> getCourseRegistrationSummaryStream() async* {
    final cached = _localDataSource.getSummary();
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
          ApiConstants.action: ApiConstants.actionGetCourseRegistrationSummary,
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
        throw const ServerFailure(
            'Ders kayıt özeti verisi beklenen formatta değil');
      }

      final dto = CourseRegistrationResponseDto.fromJson(rawData);
      final entity = dto.toEntity();

      await _localDataSource.saveSummary(rawData);
      yield entity;
    } on Failure {
      rethrow;
    } catch (e, st) {
      AppLogger.e(
        LogTag.courseRegistration,
        'Course registration stream failed',
        error: e,
        stackTrace: st,
      );
      throw const ServerFailure('Ders kayıt özeti alınamadı');
    }
  }
}

@riverpod
Future<CourseRegistrationLocalDataSource> courseRegistrationLocalDataSource(
  Ref ref,
) async {
  final box = await Hive.openBox(StorageConstants.boxCourseRegistration);
  return CourseRegistrationLocalDataSource(box);
}

@riverpod
Future<ICourseRegistrationRepository> courseRegistrationRepository(
    Ref ref) async {
  final network = await ref.watch(networkServiceProvider.future);
  final local =
      await ref.watch(courseRegistrationLocalDataSourceProvider.future);

  Future<Map<String, dynamic>?> sessionAccessor() async {
    return ref.read(sessionProvider.future);
  }

  return CourseRegistrationRepository(
    networkService: network,
    getSession: sessionAccessor,
    localDataSource: local,
  );
}

@riverpod
Stream<CourseRegistrationEntity> courseRegistrationSummaryStream(
    Ref ref) async* {
  final repository =
      await ref.watch(courseRegistrationRepositoryProvider.future);
  yield* repository.getCourseRegistrationSummaryStream();
}
