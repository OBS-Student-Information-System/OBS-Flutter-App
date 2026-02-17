import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/network_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/constants/storage_constants.dart';

part 'auth_repository.g.dart';

/// Provider for AuthRepository with async initialization
@Riverpod(keepAlive: true)
Future<AuthRepository> authRepository(AuthRepositoryRef ref) async {
  final networkService = await ref.watch(networkServiceProvider.future);
  return AuthRepository(networkService.client);
}

class AuthRepository {
  final Dio _dio;
  final Box _authBox = Hive.box(StorageConstants.boxAuth);

  AuthRepository(this._dio);

  // --- 1. SESSION RECOVERY (App Start) ---
  Future<Map<String, dynamic>?> restoreSession() async {
    final cookies = _authBox.get(StorageConstants.keyAuthCookies);
    final username = _authBox.get(StorageConstants.keyUsername);

    if (cookies != null && username != null) {
      final studentName = _authBox.get(StorageConstants.keyStudentName);
      return {
        ApiConstants.username: username,
        ApiConstants.cookies: Map<String, dynamic>.from(cookies),
        'student_name': studentName,
      };
    }
    return null;
  }

  // --- 2. INIT LOGIN (Captcha) ---
  Future<String?> initLogin() async {
    try {
      final response = await _dio.post(
        '', // Base URL handled by Dio interceptor
        data: {ApiConstants.action: ApiConstants.actionInitLogin},
      );

      if (response.statusCode == 200 && response.data is Map) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final responseData = data[ApiConstants.data] as Map<String, dynamic>;

          await _authBox.put(StorageConstants.keyViewState,
              responseData[ApiConstants.viewStateData]);
          await _authBox.put(StorageConstants.keyInitCookies,
              responseData[ApiConstants.cookies]);

          return responseData['captcha_image'] as String?;
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  // --- 3. LOGIN ---
  Future<Map<String, dynamic>> login(
      String username, String pass, String captchaCode) async {
    try {
      final viewStateData = _authBox.get(StorageConstants.keyViewState);
      final initCookies = _authBox.get(StorageConstants.keyInitCookies);

      if (viewStateData == null || initCookies == null) {
        return {
          ApiConstants.statusSuccess: false, // Internal flag used by UI
          ApiConstants.message: 'Session expired. Please refresh.',
        };
      }

      print("### AUTH_REPO: Sending Login Request...");
      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionLogin,
          ApiConstants.username: username,
          ApiConstants.password: pass,
          ApiConstants.captcha: captchaCode,
          ApiConstants.viewStateData: viewStateData,
          ApiConstants.cookies: initCookies,
        },
      );
      print("### AUTH_REPO: Response Received: ${response.statusCode}");

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final resultData = data[ApiConstants.data] as Map<String, dynamic>;

          // Save authenticated session
          await _authBox.put(StorageConstants.keyAuthCookies,
              resultData[ApiConstants.cookies]);
          await _authBox.put(StorageConstants.keyUsername, username);
          if (resultData.containsKey('student_name')) {
            await _authBox.put(
                StorageConstants.keyStudentName, resultData['student_name']);
          }

          return {
            'success': true,
            ApiConstants.message: resultData[ApiConstants.message],
            ApiConstants.data: resultData,
          };
        } else {
          return {
            'success': false,
            ApiConstants.message: data[ApiConstants.message],
            ApiConstants.errorCode: data[ApiConstants.errorCode],
          };
        }
      }
      return {'success': false, ApiConstants.message: 'Invalid response'};
    } catch (e) {
      if (e is DioException && e.response?.data is Map) {
        final data = e.response!.data as Map;
        return {
          'success': false,
          ApiConstants.message: data[ApiConstants.message] ?? e.message
        };
      }
      return {'success': false, ApiConstants.message: 'Connection error: $e'};
    }
  }

  // --- CREDENTIAL STORAGE (Quick Login) ---
  // Using Hive due to Windows build issues with flutter_secure_storage

  Future<void> saveCredentials(String studentNo, String password) async {
    await _authBox.put(StorageConstants.keySavedStudentNo, studentNo);
    await _authBox.put(StorageConstants.keySavedPassword, password);
  }

  Future<Map<String, String>?> getSavedCredentials() async {
    final studentNo =
        _authBox.get(StorageConstants.keySavedStudentNo) as String?;
    final password = _authBox.get(StorageConstants.keySavedPassword) as String?;

    if (studentNo != null && password != null) {
      return {'studentNo': studentNo, 'password': password};
    }
    return null;
  }

  Future<void> clearSavedCredentials() async {
    await _authBox.delete(StorageConstants.keySavedStudentNo);
    await _authBox.delete(StorageConstants.keySavedPassword);
  }
}
