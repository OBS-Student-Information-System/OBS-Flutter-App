import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/data/repositories/auth_repository.dart';

part 'session_provider.g.dart';

/// Unifies session access for all feature modules without them needing to know
/// about Hive or the internal workings of the Auth layer.
@Riverpod(keepAlive: true)
class Session extends _$Session {
  @override
  FutureOr<Map<String, dynamic>?> build() async {
    final authRepo = await ref.watch(authRepositoryProvider.future);
    return authRepo.getSessionCookies();
  }

  /// Forces a refresh of the session state. Used during login/logout.
  void refresh() {
    ref.invalidateSelf();
  }
}
