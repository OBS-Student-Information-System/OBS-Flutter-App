import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/providers/session_provider.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../schedule/domain/schedule_model.dart';
import '../../domain/entities/advisor_info_entity.dart';
import '../../domain/models/advisor_info_model.dart';

part 'advisor_info_repository.g.dart';

class AdvisorInfoRepository {
  final Dio _dio;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;

  AdvisorInfoRepository(
    this._dio, {
    required this.getSessionCookies,
  });

  Future<AdvisorInfoEntity> getAdvisorInfo() async {
    try {
      final cookies = await getSessionCookies();
      if (cookies == null) {
        throw const AuthFailure('Oturum bulunamadı');
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetAdvisorInfo,
          ApiConstants.cookies: cookies,
        },
      );

      final data = response.data as Map<String, dynamic>;
      if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
        final payload = data[ApiConstants.data] as Map<String, dynamic>;
        final dto = AdvisorInfoDto.fromJson(payload);
        return dto.toEntity();
      }

      final errorCode = data[ApiConstants.errorCode] as String?;
      final message = data[ApiConstants.message] as String? ??
          'Danışman bilgileri alınamadı';

      if (errorCode == ApiConstants.errorCodeSessionExpired ||
          errorCode == ApiConstants.errorCodeNoSession) {
        throw AuthFailure(message);
      }

      throw ServerFailure(message);
    } catch (e) {
      AppLogger.e(LogTag.network, 'Error fetching Advisor Info: $e');
      if (e is Failure) rethrow;
      throw ServerFailure(e.toString());
    }
  }

  Future<WeeklySchedule> getAdvisorSchedule() async {
    try {
      final cookies = await getSessionCookies();
      if (cookies == null) {
        throw const AuthFailure('Oturum bulunamadı');
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetAdvisorSchedule,
          ApiConstants.cookies: cookies,
        },
      );

      final data = response.data as Map<String, dynamic>;
      if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
        final payload = data[ApiConstants.data] as Map<String, dynamic>;
        return parseSchedule(payload);
      }

      final errorCode = data[ApiConstants.errorCode] as String?;
      final message = data[ApiConstants.message] as String? ??
          'Danışman ders programı alınamadı';

      if (errorCode == ApiConstants.errorCodeSessionExpired ||
          errorCode == ApiConstants.errorCodeNoSession) {
        throw AuthFailure(message);
      }

      throw ServerFailure(message);
    } catch (e) {
      AppLogger.e(LogTag.network, 'Error fetching Advisor Schedule: $e');
      if (e is Failure) rethrow;
      throw ServerFailure(e.toString());
    }
  }
}

@Riverpod(keepAlive: true)
AdvisorInfoRepository advisorInfoRepository(AdvisorInfoRepositoryRef ref) {
  final networkService = ref.watch(networkServiceProvider).requireValue;
  return AdvisorInfoRepository(
    networkService.client,
    getSessionCookies: () async => ref.read(sessionProvider.future),
  );
}

@riverpod
Future<WeeklySchedule> advisorSchedule(AdvisorScheduleRef ref) async {
  final repo = ref.watch(advisorInfoRepositoryProvider);
  return repo.getAdvisorSchedule();
}
