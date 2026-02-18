import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/user_entity.dart';

class AuthLocalDataSource {
  final Box _authBox;

  AuthLocalDataSource(this._authBox);

  /// Save User Entity
  Future<void> saveUser(UserEntity user) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put(StorageConstants.keyUsername, user.username);
      if (user.name != null) {
        await _authBox.put(StorageConstants.keyStudentName, user.name);
      }
      if (user.profilePhoto != null) {
        await _authBox.put(StorageConstants.keyProfilePhoto, user.profilePhoto);
      }
    } catch (e) {
      throw const CacheFailure('Kullanıcı kaydedilemedi');
    }
  }

  /// Save GPA
  Future<void> saveGpa(String gpa) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put(StorageConstants.keyStudentGpa, gpa);
    } catch (e) {
      // Ignore cache failure for GPA
    }
  }

  /// Get User Entity
  UserEntity? getUser() {
    try {
      if (!_authBox.isOpen) return null;
      final username = _authBox.get(StorageConstants.keyUsername) as String?;
      if (username == null) return null;

      final name = _authBox.get(StorageConstants.keyStudentName) as String?;
      final profilePhoto =
          _authBox.get(StorageConstants.keyProfilePhoto) as String?;
      return UserEntity(
          username: username, name: name, profilePhoto: profilePhoto);
    } catch (e) {
      throw const CacheFailure('Kullanıcı okunamadı');
    }
  }

  /// Save Session Token (Cookies)
  Future<void> saveToken(Map<String, dynamic> cookies) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put(StorageConstants.keyAuthCookies, cookies);
    } catch (e) {
      throw const CacheFailure('Oturum kaydedilemedi');
    }
  }

  /// Get Session Token (Cookies)
  Map<String, dynamic>? getToken() {
    try {
      if (!_authBox.isOpen) return null;
      final cookies = _authBox.get(StorageConstants.keyAuthCookies);
      if (cookies is Map) {
        return Map<String, dynamic>.from(cookies);
      }
      return null;
    } catch (e) {
      throw const CacheFailure('Oturum okunamadı');
    }
  }

  /// Save Credentials for Quick Login (Use SecureStorage in prod, Hive here for consistency with existing codebase)
  Future<void> saveCredentials(String studentNo, String password) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put('studentNo', studentNo);
      await _authBox.put('password', password);
    } catch (e) {
      throw const CacheFailure('Kimlik bilgileri kaydedilemedi');
    }
  }

  /// Get Saved Credentials
  Map<String, String>? getCredentials() {
    try {
      if (!_authBox.isOpen) return null;
      final studentNo = _authBox.get('studentNo') as String?;
      final password = _authBox.get('password') as String?;

      if (studentNo != null && password != null) {
        return {'studentNo': studentNo, 'password': password};
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Delete Credentials
  Future<void> deleteCredentials() async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.delete('studentNo');
      await _authBox.delete('password');
    } catch (e) {
      // ignore
    }
  }

  /// Delete Token & User (Logout)
  Future<void> deleteToken() async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.delete(StorageConstants.keyAuthCookies);
      await _authBox.delete(StorageConstants.keyUsername);
      await _authBox.delete(StorageConstants.keyStudentName);
      // Don't delete saved credentials here unless explicitly requested
    } catch (e) {
      throw const CacheFailure('Çıkış yapılamadı');
    }
  }
}
