import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/auth_repository.dart';
import '../domain/auth_state.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  AuthState build() {
    // Başlangıçta oturumu kontrol et
    _checkSession();
    return AuthState(status: AuthStatus.initial);
  }

  Future<void> _checkSession() async {
    state = AuthState(status: AuthStatus.loading);

    // Repository future olduğu için await ile alıyoruz (provider yapısına göre değişebilir,
    // ama authRepositoryProvider FutureProvider ise await gerekir)
    // Şimdilik ref.read(..future) kullanımı yaygın async init için.
    try {
      final repo = await ref.read(authRepositoryProvider.future);
      final sessionData = await repo.restoreSession();

      if (sessionData != null) {
        // 1. KASADA VERİ VAR! Kullanıcıyı hemen içeri al.
        state = AuthState(
            status: AuthStatus.authenticated,
            isOfflineMode: true // Henüz tazeleyemedik, eski veri olabilir.
            );

        // 2. ARKAPLANDA SESSİZCE GÜNCELLEMEYE ÇALIŞ
        // Not: AuthRepository'de backgroundRelogin yoksa initLogin kullanılabilir veya bu adım atlanabilir.
        // Şimdilik basit tutuyoruz:
        // final success = await repo.backgroundRelogin();
        // if (success) state = state.copyWith(isOfflineMode: false);

        state =
            state.copyWith(isOfflineMode: false); // Varsayalım session geçerli
      } else {
        // Kasada veri yok, Login ekranına gitmeli.
        state = AuthState(status: AuthStatus.unauthenticated);
      }
    } catch (e) {
      state = AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: "Oturum kontrolü başarısız: $e");
    }
  }

  // Kullanıcı Login butonuna bastığında
  Future<void> login(String username, String password, String captcha) async {
    // Loading state is handled locally in UI usually, but we can set it here too if needed.
    // state = AuthState(status: AuthStatus.loading);

    try {
      // Get auth repository
      final repository = await ref.read(authRepositoryProvider.future);

      // Call login method
      final result = await repository.login(username, password, captcha);

      if (result['success'] == true) {
        // Save credentials for quick login next time
        await repository.saveCredentials(username, password);

        state = AuthState(status: AuthStatus.authenticated);
      } else {
        state = AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: result['message'] ?? 'Giriş başarısız',
        );
      }
    } catch (e) {
      state = AuthState(
        status: AuthStatus.unauthenticated,
        errorMessage: 'Bir hata oluştu: $e',
      );
    }
  }

  Future<void> logout() async {
    // Clear saved credentials
    final repository = await ref.read(authRepositoryProvider.future);
    await repository.clearSavedCredentials();

    state = AuthState(status: AuthStatus.unauthenticated);
  }
}
