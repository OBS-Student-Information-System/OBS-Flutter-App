import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/auth_repository.dart';
import '../domain/auth_state.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  AuthState build() {
    // START AS UNAUTHENTICATED DIRECTLY (Shows Login Screen)
    // We removed the auto-login logic to enforce Quick Login (Captcha) flow.
    return AuthState(status: AuthStatus.unauthenticated);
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

        state = AuthState(
          status: AuthStatus.authenticated,
          studentName: result['student_name'],
        );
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
