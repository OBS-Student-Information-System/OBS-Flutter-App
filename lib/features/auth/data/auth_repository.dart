import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/foundation.dart';
import '../../../core/network/network_service.dart';

part 'auth_repository.g.dart';

/// Provider for AuthRepository with async initialization
@Riverpod(keepAlive: true)
Future<AuthRepository> authRepository(AuthRepositoryRef ref) async {
  final networkService = await ref.watch(networkServiceProvider.future);
  return AuthRepository(networkService.client);
}

class AuthRepository {
  final Dio _dio;
  final Box _authBox = Hive.box('authBox');

  // Secure storage keys (using Hive for Windows compatibility)
  static const _keyStudentNo = 'saved_student_no';
  static const _keyPassword = 'saved_password';

  AuthRepository(this._dio);

  // --- 1. SESSION RECOVERY (App Start) ---
  Future<Map<String, dynamic>?> restoreSession() async {
    final cookies = _authBox.get('auth_cookies');
    final username = _authBox.get('username');

    if (cookies != null && username != null) {
      return {
        'username': username,
        'cookies': Map<String, dynamic>.from(cookies),
      };
    }
    return null;
  }

  // --- 2. INIT LOGIN (Captcha) ---
  Future<String?> initLogin() async {
    try {
      debugPrint("Init Login: Requesting captcha from backend...");
      final response = await _dio.post(
        '', // Base URL handled by Dio interceptor
        data: {'action': 'init_login'},
      );

      if (response.statusCode == 200 && response.data is Map) {
        final data = response.data as Map<String, dynamic>;

        if (data['status'] == 'success') {
          final responseData = data['data'] as Map<String, dynamic>;

          await _authBox.put('viewstate', responseData['view_state_data']);
          await _authBox.put('init_cookies', responseData['cookies']);

          return responseData['captcha_image'] as String?;
        }
      }
    } catch (e) {
      debugPrint("Init Error: $e");
    }
    return null;
  }

  // --- 3. LOGIN ---
  Future<Map<String, dynamic>> login(
      String username, String pass, String captchaCode) async {
    try {
      final viewStateData = _authBox.get('viewstate');
      final initCookies = _authBox.get('init_cookies');

      if (viewStateData == null || initCookies == null) {
        return {
          'success': false,
          'message': 'Session expired. Please refresh.',
        };
      }

      final response = await _dio.post(
        '',
        data: {
          'action': 'login',
          'username': username,
          'password': pass,
          'captcha': captchaCode,
          'view_state_data': viewStateData,
          'cookies': initCookies,
        },
      );

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data['status'] == 'success') {
          final resultData = data['data'] as Map<String, dynamic>;

          // Save authenticated session
          await _authBox.put('auth_cookies', resultData['cookies']);
          await _authBox.put('username', username);

          return {
            'success': true,
            'message': resultData['message'],
            'data': resultData,
          };
        } else {
          return {
            'success': false,
            'message': data['message'],
            'error_code': data['error_code'],
          };
        }
      }
      return {'success': false, 'message': 'Invalid response'};
    } catch (e) {
      debugPrint('Login Error: $e');
      if (e is DioException && e.response?.data is Map) {
        final data = e.response!.data as Map;
        return {'success': false, 'message': data['message'] ?? e.message};
      }
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  // --- CREDENTIAL STORAGE (Quick Login) ---
  // Using Hive due to Windows build issues with flutter_secure_storage

  Future<void> saveCredentials(String studentNo, String password) async {
    await _authBox.put(_keyStudentNo, studentNo);
    await _authBox.put(_keyPassword, password); // Note: Not encrypted in Hive
    debugPrint('[AUTH] Credentials saved (Hive)');
  }

  Future<Map<String, String>?> getSavedCredentials() async {
    final studentNo = _authBox.get(_keyStudentNo) as String?;
    final password = _authBox.get(_keyPassword) as String?;

    if (studentNo != null && password != null) {
      return {'studentNo': studentNo, 'password': password};
    }
    return null;
  }

  Future<void> clearSavedCredentials() async {
    await _authBox.delete(_keyStudentNo);
    await _authBox.delete(_keyPassword);
  }
}
