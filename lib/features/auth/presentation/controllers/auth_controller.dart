import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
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
    yield* repository.authStateChanges;
  }

  Future<void> login(String username, String password, String captcha,
      String viewState, Map<String, dynamic> cookies) async {
    state = const AsyncValue.loading();
    try {
      final repository = await ref.read(authRepositoryProvider.future);
      await repository.login(username, password, captcha, viewState, cookies);
      // Stream will update the state automatically via build()
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    try {
      final repository = await ref.read(authRepositoryProvider.future);
      await repository.logout();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
