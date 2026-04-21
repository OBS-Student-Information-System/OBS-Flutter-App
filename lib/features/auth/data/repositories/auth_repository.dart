import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/repositories/i_auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/login_response_dto.dart';
import 'package:hive/hive.dart';
import '../../../../core/constants/storage_constants.dart';

part 'auth_repository.g.dart';

@Riverpod(keepAlive: true)
Future<IAuthRepository> authRepository(AuthRepositoryRef ref) async {
  final networkService = await ref.watch(networkServiceProvider.future);
  final authBox = Hive.box(StorageConstants.boxAuth);
  final localDataSource = AuthLocalDataSource(authBox);
  final repo = AuthRepository(networkService.client, localDataSource);
  ref.onDispose(() => repo.dispose());
  return repo;
}

class AuthRepository implements IAuthRepository {
  final Dio _dio;
  final AuthLocalDataSource _localDataSource;
  final _authStateController = StreamController<UserEntity?>.broadcast();

  AuthRepository(this._dio, this._localDataSource) {
    // Check initial session
    final user = _localDataSource.getUser();
    debugPrint(
      '[SCOUT][AUTH_INIT][REPOSITORY_BOOT] '
      'userPresent=${user != null} '
      'username=${user?.username} '
      'name=${user?.name}',
    );
    _authStateController.add(user);
  }

  @override
  Stream<UserEntity?> get authStateChanges => _authStateController.stream;

  @override
  UserEntity? get currentUser => _localDataSource.getUser();

  @override
  Future<Map<String, dynamic>> initLogin() async {
    try {
      final response = await _dio.post(
        '', // Base URL handled by interceptor
        data: {ApiConstants.action: ApiConstants.actionInitLogin},
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Sunucu Hatası', response.statusCode);
      }

      Map<String, dynamic> responseDataRaw;
      try {
        responseDataRaw = response.data is String
            ? jsonDecode(response.data) as Map<String, dynamic>
            : response.data as Map<String, dynamic>;
      } catch (e) {
        AppLogger.e(LogTag.network,
            'Failed to parse JSON. Raw response: ${response.data}');
        throw ServerFailure('Geçersiz Sunucu Yanıtı (Beklenmeyen Format)',
            response.statusCode ?? 502);
      }

      if (responseDataRaw[ApiConstants.status] == ApiConstants.statusSuccess) {
        final responseData =
            responseDataRaw[ApiConstants.data] as Map<String, dynamic>;
        return {
          'captcha_image': responseData['captcha_image'],
          'view_state': responseData[ApiConstants.viewStateData],
          'cookies': responseData[ApiConstants.cookies],
        };
      } else {
        throw ServerFailure(
            responseDataRaw[ApiConstants.message] ?? 'Captcha alınamadı');
      }
    } catch (e, st) {
      if (e is Failure) rethrow;
      AppLogger.e(LogTag.auth, 'initLogin failed', error: e, stackTrace: st);
      throw _mapToFailure(e);
    }
  }

  @override
  Future<void> login(String username, String password, String captchaCode,
      Map<String, dynamic> viewState, Map<String, dynamic> initCookies) async {
    try {
      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionLogin,
          ApiConstants.username: username,
          ApiConstants.password: password,
          ApiConstants.captcha: captchaCode,
          ApiConstants.viewStateData: viewState,
          ApiConstants.cookies: initCookies,
        },
      );

      if (response.statusCode != 200) {
        throw ServerFailure('Giriş başarısız', response.statusCode);
      }

      Map<String, dynamic> responseDataRaw;
      try {
        responseDataRaw = response.data is String
            ? jsonDecode(response.data) as Map<String, dynamic>
            : response.data as Map<String, dynamic>;
      } catch (e) {
        throw ServerFailure('Geçersiz Sunucu Yanıtı (Beklenmeyen Format)',
            response.statusCode ?? 502);
      }

      if (responseDataRaw[ApiConstants.status] == ApiConstants.statusSuccess) {
        final resultData =
            responseDataRaw[ApiConstants.data] as Map<String, dynamic>;

        // Map DTO
        final dto = LoginResponseDto.fromJson({
          'cookies': resultData[ApiConstants.cookies],
          'student_name': resultData['student_name'],
          'profile_photo': resultData['profile_photo'],
          'message': resultData[ApiConstants.message],
        });

        final user = dto.toEntity(username);

        // Save Local
        await _localDataSource.saveUser(user);
        await _localDataSource.saveToken(dto.cookies);

        // Save GPA if available
        if (resultData['gpa'] != null) {
          await _localDataSource.saveGpa(resultData['gpa'].toString());
        }

        // Notify App
        _authStateController.add(user);
      } else {
        throw AuthFailure(
            responseDataRaw[ApiConstants.message] ?? 'Giriş yapılamadı');
      }
    } catch (e, st) {
      if (e is Failure) rethrow;
      AppLogger.e(LogTag.auth, 'Login failed', error: e, stackTrace: st);
      throw _mapToFailure(e);
    }
  }

  @override
  Future<void> logout() async {
    await _localDataSource.deleteToken();
    _authStateController.add(null);
  }

  @override
  Future<void> saveCredentials(String studentNo, String password) async {
    await _localDataSource.saveCredentials(studentNo, password);
  }

  @override
  Future<Map<String, String>?> getSavedCredentials() async {
    return _localDataSource.getCredentials();
  }

  @override
  Future<Map<String, dynamic>?> getSessionCookies() async {
    final token = _localDataSource.getToken();
    debugPrint(
      '[SCOUT][AUTH_INIT][SESSION_PROVIDER_READ] '
      'tokenPresent=${token != null && token.isNotEmpty} '
      'tokenLength=${token?.length ?? 0} '
      'tokenKeys=${token?.keys.toList() ?? const []}',
    );
    return token;
  }

  @override
  String? getGpa() {
    return _localDataSource.getGpa();
  }

  @override
  Future<void> saveGpa(String gpa) async {
    await _localDataSource.saveGpa(gpa);
  }

  @override
  Future<void> clearSavedCredentials() async {
    await _localDataSource.deleteCredentials();
  }

  Failure _mapToFailure(Object e) {
    if (e is DioException) {
      return const NetworkFailure();
    }
    return UnknownFailure(e);
  }

  void dispose() {
    _authStateController.close();
  }
}
