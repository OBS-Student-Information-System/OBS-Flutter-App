import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../domain/personal_info_model.dart';
import 'models/personal_info_hive_model.dart';

part 'personal_info_repository.g.dart';

class PersonalInfoRepository {
  final Dio _dio;
  final Box _authBox;
  final Box<PersonalInfoHiveModel> _personalInfoBox;

  PersonalInfoRepository({
    required Dio dio,
    required Box authBox,
    required Box<PersonalInfoHiveModel> personalInfoBox,
  })  : _dio = dio,
        _authBox = authBox,
        _personalInfoBox = personalInfoBox;

  /// Fetches Personal Information.
  /// First yields cached data if available (Offline-First / SWR).
  /// Then fetches from the remote API, updates cache, and yields new data.
  Stream<PersonalInfoModel> getPersonalInfo(
      {bool forceRefresh = false}) async* {
    final cached = _personalInfoBox.get(StorageConstants.keyPersonalInfo);

    // Yield cache first for instant UI response if not forcing refresh
    if (cached != null && !forceRefresh) {
      AppLogger.i(LogTag.cache, 'Yielding PersonalInfo from cache');
      yield cached.toDomain();
    }

    try {
      AppLogger.i(LogTag.network, 'Fetching PersonalInfo from API...');
      final authCookies = _authBox.get(StorageConstants.keyAuthCookies);

      if (authCookies == null) {
        throw Exception('auth_cookies_missing');
      }

      final requestData = {
        ApiConstants.action: ApiConstants.actionGetPersonalInfo,
        ApiConstants.cookies: authCookies,
      };

      final response = await _dio.post('', data: requestData);

      final responseDataRaw = response.data is String
          ? jsonDecode(response.data) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      if (response.statusCode == 200 &&
          responseDataRaw[ApiConstants.status] == ApiConstants.statusSuccess) {
        final personalInfoData = responseDataRaw[ApiConstants.data];

        // Parse into Freezed Model
        final personalInfoModel = PersonalInfoModel.fromJson(personalInfoData);

        // Save to Hive Cache
        final hiveModel = PersonalInfoHiveModel.fromDomain(personalInfoModel);
        await _personalInfoBox.put(StorageConstants.keyPersonalInfo, hiveModel);

        AppLogger.i(
            LogTag.network, 'Successfully fetched and cached Personal Info');
        yield personalInfoModel;
      } else {
        AppLogger.e(LogTag.network, 'API Error: ${response.data}');
        final errorCode = response.data[ApiConstants.errorCode];
        if (errorCode == 'NO_SESSION' || errorCode == 'SESSION_EXPIRED') {
          throw Exception('session_expired');
        }
        throw Exception(response.data[ApiConstants.message] ?? 'api_error');
      }
    } catch (e) {
      AppLogger.e(LogTag.network, 'Error fetching Personal Info: $e');
      if (cached == null || forceRefresh) {
        rethrow;
      }
    }
  }

  Future<void> updatePersonalInfo(Map<String, dynamic> data) async {
    try {
      final authCookies = _authBox.get(StorageConstants.keyAuthCookies);
      if (authCookies == null) {
        throw Exception('auth_cookies_missing');
      }

      final requestData = {
        ApiConstants.action: ApiConstants.actionUpdatePersonalInfo,
        ApiConstants.cookies: authCookies,
        ApiConstants.data: data,
      };

      final response = await _dio.post('', data: requestData);

      final responseDataRaw = response.data is String
          ? jsonDecode(response.data) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      if (responseDataRaw[ApiConstants.status] == ApiConstants.statusSuccess) {
        AppLogger.i(LogTag.network, 'Successfully updated Personal Info');
      } else {
        AppLogger.e(LogTag.network, 'API Error: $responseDataRaw');
        final errorCode = responseDataRaw[ApiConstants.errorCode];
        if (errorCode == 'NO_SESSION' || errorCode == 'SESSION_EXPIRED') {
          throw Exception('session_expired');
        }
        throw Exception(responseDataRaw[ApiConstants.message] ?? 'api_error');
      }
    } catch (e) {
      AppLogger.e(LogTag.network, 'Error updating Personal Info: $e');
      rethrow;
    }
  }
}

@Riverpod(keepAlive: true)
PersonalInfoRepository personalInfoRepository(PersonalInfoRepositoryRef ref) {
  return PersonalInfoRepository(
    dio: ref.watch(networkServiceProvider).requireValue.client,
    authBox: Hive.box(StorageConstants.boxAuth),
    personalInfoBox:
        Hive.box<PersonalInfoHiveModel>(StorageConstants.boxPersonalInfo),
  );
}

@riverpod
Stream<PersonalInfoModel> personalInfo(PersonalInfoRef ref) {
  final repository = ref.watch(personalInfoRepositoryProvider);
  return repository.getPersonalInfo(forceRefresh: false);
}
