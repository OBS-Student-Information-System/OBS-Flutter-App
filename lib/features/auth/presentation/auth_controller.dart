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
    
    final repo = ref.read(authRepositoryProvider);
    final sessionData = await repo.restoreSession();

    if (sessionData != null) {
      // 1. KASADA VERİ VAR! Kullanıcıyı hemen içeri al.
      state = AuthState(
        status: AuthStatus.authenticated, 
        isOfflineMode: true // Henüz tazeleyemedik, eski veri olabilir.
      );

      // 2. ARKAPLANDA SESSİZCE GÜNCELLEMEYE ÇALIŞ
      // Kullanıcı fark etmez, uygulama açılmıştır bile.
      final success = await repo.backgroundRelogin();
      
      if (success) {
        // Harika! Yeni cookie'ler alındı.
        state = state.copyWith(isOfflineMode: false);
      } else {
        // Olsun, en azından eski veriyle gezebiliyor.
        // İstersen burada bir "Toast Message" attırabilirsin.
      }

    } else {
      // Kasada veri yok, Login ekranına gitmeli.
      state = AuthState(status: AuthStatus.unauthenticated);
    }
  }

  // UI'dan tetiklenen Login fonksiyonu
  Future<void> login(String user, String pass, String captcha) async {
    state = AuthState(status: AuthStatus.loading);
    try {
      final repo = ref.read(authRepositoryProvider);
      final success = await repo.login(user, pass, captcha);
      
      if (success) {
        state = AuthState(status: AuthStatus.authenticated, isOfflineMode: false);
      } else {
        state = AuthState(status: AuthStatus.unauthenticated, errorMessage: "Giriş Hatalı");
      }
    } catch (e) {
      state = AuthState(status: AuthStatus.unauthenticated, errorMessage: e.toString());
    }
  }
}