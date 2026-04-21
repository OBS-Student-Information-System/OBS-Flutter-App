import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_hive_model.dart';

class AuthLocalDataSource {
  final Box _authBox;

  AuthLocalDataSource(this._authBox);

  /// Save User Entity
  Future<void> saveUser(UserEntity user) async {
    try {
      if (!_authBox.isOpen) return;

      final hiveModel = UserHiveModel.fromEntity(user);

      await _authBox.put(StorageConstants.keyUsername, hiveModel.username);
      if (hiveModel.name != null) {
        await _authBox.put(StorageConstants.keyStudentName, hiveModel.name);
      }
      if (hiveModel.profilePhoto != null) {
        await _authBox.put(
            StorageConstants.keyProfilePhoto, hiveModel.profilePhoto);
      }
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Failed to save user',
          error: e, stackTrace: st);
      throw const CacheFailure('Failed to save user');
    }
  }

  /// Save GPA
  Future<void> saveGpa(String gpa) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put(StorageConstants.keyStudentGpa, gpa);
    } catch (e, st) {
      AppLogger.w(LogTag.cache, 'GPA cache write failed (non-critical)',
          error: e, stackTrace: st);
    }
  }

  /// Get GPA
  String? getGpa() {
    try {
      if (!_authBox.isOpen) return null;
      return _authBox.get(StorageConstants.keyStudentGpa) as String?;
    } catch (e, st) {
      AppLogger.w(LogTag.cache, 'Failed to read GPA (non-critical)',
          error: e, stackTrace: st);
      return null;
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

      final hiveModel = UserHiveModel(
          username: username, name: name, profilePhoto: profilePhoto);

      debugPrint(
        '[SCOUT][AUTH_INIT][USER] '
        'usernamePresent=${username.isNotEmpty} '
        'usernameLength=${username.length} '
        'namePresent=${name != null && name.isNotEmpty} '
        'photoPresent=${profilePhoto != null && profilePhoto.isNotEmpty}',
      );

      return hiveModel.toEntity();
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Failed to read user',
          error: e, stackTrace: st);
      throw const CacheFailure('Failed to read user');
    }
  }

  /// Save Session Token (Cookies)
  Future<void> saveToken(Map<String, dynamic> cookies) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put(StorageConstants.keyAuthCookies, cookies);
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Failed to save session token',
          error: e, stackTrace: st);
      throw const CacheFailure('Failed to save session');
    }
  }

  /// Get Session Token (Cookies)
  Map<String, dynamic>? getToken() {
    try {
      if (!_authBox.isOpen) return null;
      final cookies = _authBox.get(StorageConstants.keyAuthCookies);
      debugPrint(
        '[SCOUT][AUTH_INIT][TOKEN_READ_RAW] '
        'type=${cookies.runtimeType} '
        'raw=$cookies',
      );
      if (cookies is Map) {
        final mapCookies = Map<String, dynamic>.from(cookies);
        debugPrint(
          '[SCOUT][AUTH_INIT][TOKEN] '
          'present=${mapCookies.isNotEmpty} '
          'entryCount=${mapCookies.length} '
          'keys=${mapCookies.keys.toList()}',
        );
        return mapCookies;
      }
      return null;
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Failed to read session token',
          error: e, stackTrace: st);
      throw const CacheFailure('Failed to read session');
    }
  }

  /// Save Credentials for Quick Login (Use SecureStorage in prod, Hive here for consistency with existing codebase)
  Future<void> saveCredentials(String studentNo, String password) async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.put(StorageConstants.keySavedStudentNo, studentNo);
      await _authBox.put(StorageConstants.keySavedPassword, password);
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Failed to save credentials',
          error: e, stackTrace: st);
      throw const CacheFailure('Failed to save credentials');
    }
  }

  /// Get Saved Credentials
  Map<String, String>? getCredentials() {
    try {
      if (!_authBox.isOpen) return null;
      final studentNo =
          _authBox.get(StorageConstants.keySavedStudentNo) as String?;
      final password =
          _authBox.get(StorageConstants.keySavedPassword) as String?;

      if (studentNo != null && password != null) {
        return {'studentNo': studentNo, 'password': password};
      }
      return null;
    } catch (e, st) {
      AppLogger.w(LogTag.cache, 'Failed to read credentials (non-critical)',
          error: e, stackTrace: st);
      return null;
    }
  }

  /// Delete Credentials
  Future<void> deleteCredentials() async {
    try {
      if (!_authBox.isOpen) return;
      await _authBox.delete(StorageConstants.keySavedStudentNo);
      await _authBox.delete(StorageConstants.keySavedPassword);
    } catch (e, st) {
      AppLogger.w(LogTag.cache, 'Failed to delete credentials (non-critical)',
          error: e, stackTrace: st);
    }
  }

  /// Delete Token & User (Logout)
  Future<void> deleteToken() async {
    try {
      if (!_authBox.isOpen) return;
      const keysToDelete = <String>[
        StorageConstants.keyAuthCookies,
        StorageConstants.keyUsername,
        StorageConstants.keyStudentName,
      ];
      for (final key in keysToDelete) {
        debugPrint(
          '[SCOUT][LOGOUT][STORAGE_DELETE] key=$key exists=${_authBox.containsKey(key)}',
        );
      }
      await _authBox.delete(StorageConstants.keyAuthCookies);
      await _authBox.delete(StorageConstants.keyUsername);
      await _authBox.delete(StorageConstants.keyStudentName);
      // Don't delete saved credentials here unless explicitly requested
    } catch (e, st) {
      AppLogger.e(LogTag.cache, 'Logout cache cleanup failed',
          error: e, stackTrace: st);
      throw const CacheFailure('Failed to logout');
    }
  }
}
