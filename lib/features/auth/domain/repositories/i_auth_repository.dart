import 'dart:async';
import '../entities/user_entity.dart';

abstract interface class IAuthRepository {
  /// Stream of user authentication state changes
  Stream<UserEntity?> get authStateChanges;

  /// Get current authenticated user
  UserEntity? get currentUser;

  /// Login with username and password
  Future<void> login(String username, String password, String captchaCode,
      Map<String, dynamic> viewState, Map<String, dynamic> initCookies);

  /// Initialize Login (Get Captcha)
  Future<Map<String, dynamic>> initLogin();

  /// Logout
  Future<void> logout();

  /// Save Credentials for Quick Login
  Future<void> saveCredentials(String studentNo, String password);

  /// Get Saved Credentials
  Future<Map<String, String>?> getSavedCredentials();

  /// Get current session cookies for network requests
  Future<Map<String, dynamic>?> getSessionCookies();

  /// Retrieve the student's cumulative GPA
  String? getGpa();

  /// Save the student's cumulative GPA
  Future<void> saveGpa(String gpa);

  /// Clear Saved Credentials
  Future<void> clearSavedCredentials();
}
