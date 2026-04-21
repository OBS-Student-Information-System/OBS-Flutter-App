import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/app_logger.dart';
import '../../data/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  Stream<UserEntity?> build() {
    // Simply proxy the repository stream
    // Using watch on provider.future to get repository instance
    // Note: authRepository is a FutureProvider because it needs networkService which is async
    // But repository instance itself is synchronous after init.
    // So we need to handle the Future.

    // Better pattern: chain the future.
    // But `build` expects `Stream<UserEntity?>`.
    // We can yield* from stream.

    return _streamUser();
  }

  Stream<UserEntity?> _streamUser() async* {
    // Wait for repository initialization
    final repository = await ref.watch(authRepositoryProvider.future);

    // Explicitly yield the current user to ensure we have an initial state
    // This fixes the race condition where the repository might have already emitted
    // the initial state before we started listening to the broadcast stream.
    yield repository.currentUser;

    yield* repository.authStateChanges;
  }

  Future<void> login(String username, String password, String captcha,
      Map<String, dynamic> viewState, Map<String, dynamic> cookies) async {
    try {
      final repository = await ref.read(authRepositoryProvider.future);
      await repository.login(username, password, captcha, viewState, cookies);

      // Save credentials for Remember Me / Quick Login
      await repository.saveCredentials(username, password);

      // Stream will update the state automatically via build()
    } catch (e, st) {
      AppLogger.e(LogTag.auth, 'Login action failed', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      debugPrint('[SCOUT][LOGOUT][TRIGGER] AuthController.logout invoked');
      final repository = await ref.read(authRepositoryProvider.future);
      await repository.logout();
    } catch (e, st) {
      AppLogger.e(LogTag.auth, 'Logout action failed',
          error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> initLogin() async {
    final repository = await ref.read(authRepositoryProvider.future);
    return repository.initLogin();
  }

  Future<Map<String, String>?> getSavedCredentials() async {
    final repository = await ref.read(authRepositoryProvider.future);
    return repository.getSavedCredentials();
  }
}
