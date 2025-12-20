import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/config/tenants/mtu_config.dart'; // Config'i buradan alacağız
import '../../../core/config/university_config.dart';
import 'package:flutter/foundation.dart';

// Code Generation için
part 'auth_repository.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) {
  // Dependency Injection: Repository oluşturulurken Config'i veriyoruz
  return AuthRepository(MtuConfig()); 
}

class AuthRepository {
  final UniversityConfig config;
  final Dio _dio = Dio();
  final Box _authBox = Hive.box('authBox'); // Kasa

  AuthRepository(this.config) {
    _dio.options.baseUrl = config.apiBaseUrl;
  }

  // --- 1. OTURUM KURTARMA (Uygulama Açılınca) ---
  Future<Map<String, dynamic>?> restoreSession() async {
    // Kasada kayıtlı cookie var mı?
    final cookies = _authBox.get('cookies');
    final username = _authBox.get('username');

    if (cookies != null && username != null) {
      // VAR! Hemen bunları dön, UI kullanıcıyı içeride sansın.
      // (Arkaplanda tazeleme işini Controller yapacak)
      return {
        'username': username,
        'cookies': Map<String, dynamic>.from(cookies),
      };
    }
    return null; // Kayıt yok, Login ekranına git.
  }

  // --- 2. LOGIN BAŞLATMA (Captcha İste) ---
  Future<String?> initLogin() async {
    try {
      final response = await _dio.post('', data: {'action': 'init_login'});
      if (response.statusCode == 200) {
        final data = response.data['data'];
        // ViewState verisini geçici olarak RAM'de veya Hive'da tutabilirsin
        // Şimdilik basit tutalım, dönen base64 resmi UI'a veriyoruz.
        return data['captcha_image'];
      }
    } catch (e) {
      debugPrint("Init Error: $e");
    }
    return null;
  }

  // --- 3. GİRİŞ YAP (Kullanıcı Elle) ---
  Future<bool> login(String username, String pass, String captchaCode) async {
    // Burada init_login'den gelen cookie ve viewstate'i de göndermemiz lazım.
    // (Kodun sadeliği için o detayı atlıyorum, önceki logic aynen geçerli)
    
    // ... API isteği ...
    // EĞER BAŞARILIYSA:
    // await _authBox.put('cookies', gelenCookies);
    // await _authBox.put('username', username);
    // await _authBox.put('password', pass); // DİKKAT: Prod'da şifrele!
    return true;
  }

  // --- 4. ARKAPLAN GİRİŞ (Background Re-Auth) ---
  // İşte senin istediğin "Captcha Solver" mantığı buraya entegre edilecek.
  Future<bool> backgroundRelogin() async {
    final username = _authBox.get('username');
    final password = _authBox.get('password');

    if (username == null || password == null) return false;

    try {
      // 1. Backend'e "Benim yerime Captcha çöz ve gir" isteği at
      // (Bunun için Backend tarafında Tesseract OCR olması lazım)
      final response = await _dio.post('', data: {
        'action': 'auto_login', // Backend'e yeni bir komut ekleyeceğiz
        'username': username,
        'password': password
      });

      if (response.data['status'] == 'success') {
        // Yeni cookie'leri kaydet
        await _authBox.put('cookies', response.data['cookies']);
        return true;
      }
    } catch (e) {
      // Arkaplan girişi başarısızsa kullanıcıyı rahatsız etme,
      // "Offline Mod / Veri Eski" uyarısı göster.
      debugPrint("Background login failed: $e");
    }
    return false;
  }
}