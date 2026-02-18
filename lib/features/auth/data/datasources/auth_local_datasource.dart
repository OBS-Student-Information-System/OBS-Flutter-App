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
    } catch (e) {
      throw const CacheFailure('Kullanıcı kaydedilemedi');
    }
  }

  /// Get User Entity
  UserEntity? getUser() {
    try {
      if (!_authBox.isOpen) return null;
      final username = _authBox.get(StorageConstants.keyUsername) as String?;
      if (username == null) return null;

      final name = _authBox.get(StorageConstants.keyStudentName) as String?;
      return UserEntity(username: username, name: name);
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

  /// Delete Token & User (Logout)
  Future<void> deleteToken() async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.delete(StorageConstants.keyAuthCookies);
      await _authBox.delete(StorageConstants.keyUsername);
      await _authBox.delete(StorageConstants.keyStudentName);
    } catch (e) {
      throw const CacheFailure('Çıkış yapılamadı');
    }
  }
}
