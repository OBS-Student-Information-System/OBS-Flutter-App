import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/constants/storage_constants.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/network_service.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/providers/session_provider.dart';
import '../domain/user_manual_model.dart';
import 'models/user_manual_hive_model.dart';
import '../domain/repositories/i_user_manual_repository.dart';

part 'user_manual_repository.g.dart';

@Riverpod(keepAlive: true)
Future<IUserManualRepository> userManualRepository(
    UserManualRepositoryRef ref) async {
  final networkService = await ref.watch(networkServiceProvider.future);
  return UserManualRepository(networkService.client,
      getSessionCookies: () async {
    return await ref.read(sessionProvider.future);
  });
}

@Riverpod(keepAlive: true)
Future<UserManual?> userManual(UserManualRef ref) async {
  final repo = await ref.watch(userManualRepositoryProvider.future);
  return repo.getUserManual();
}

class UserManualRepository implements IUserManualRepository {
  final Dio _dio;
  final Box _userManualBox;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;

  UserManualRepository(this._dio, {required this.getSessionCookies})
      : _userManualBox =
            Hive.box<UserManualHiveModel>(StorageConstants.boxUserManual);

  @override
  UserManual? getCachedUserManual() {
    final cached = _userManualBox.get(StorageConstants.keyUserManual);
    if (cached != null) {
      return cached.toEntity();
    }
    return null;
  }

  @override
  Future<UserManual?> getUserManual() async {
    final cached = getCachedUserManual();
    if (cached != null) {
      _fetchAndCache();
      return cached;
    }

    return _fetchAndCache();
  }

  @override
  Future<UserManual?> refreshUserManual() async {
    return _fetchAndCache();
  }

  Future<UserManual?> _fetchAndCache() async {
    try {
      final cookies = await getSessionCookies();

      if (cookies == null) {
        return getCachedUserManual();
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetUserManual,
          ApiConstants.cookies: cookies,
        },
      );

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final manualData = data[ApiConstants.data] as Map<String, dynamic>;
          final manual = UserManual.fromJson(manualData);

          await _userManualBox.put(StorageConstants.keyUserManual,
              UserManualHiveModel.fromEntity(manual));

          return manual;
        }
      }

      return getCachedUserManual();
    } catch (e, st) {
      AppLogger.w(LogTag.network, 'User Manual fetch failed, serving cache',
          error: e, stackTrace: st);
      return getCachedUserManual();
    }
  }
}
