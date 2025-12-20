import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../features/academic/OLD/grades/models/course_model.dart'; // Modelin yerini ayarla

class ApiService {
  // Senin Vercel Linkin
  final String _baseUrl = "https://mtu-obs-backend.vercel.app/api";

  // --- SESSION STATE (Hafıza) ---
  // Backend serverless (unutkan) olduğu için, 
  // anahtarları (Cookie, ViewState) biz tutuyoruz.
  Map<String, dynamic>? _cookies;
  Map<String, dynamic>? _viewStateData;

  // 1. ADIM: Login Sayfasını Hazırla (Captcha Getir)
  // Dönüş Tipi: Base64 Resim String'i (Ekranda göstermek için)
  Future<String?> initLogin() async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        body: json.encode({'action': 'init_login'}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body)['data'];
        
        // Gelen emanetleri kasaya kilitle (State'e kaydet)
        _cookies = data['cookies']; 
        _viewStateData = data['view_state_data'];
        
        // Captcha resmini (Base64 string) UI'a fırlat
        return data['captcha_image'];
      }
    } catch (e) {
      print("Init Error: $e");
    }
    return null;
  }

  // 2. ADIM: Giriş Yap
  Future<bool> login(String username, String password, String captchaCode) async {
    if (_cookies == null || _viewStateData == null) {
      throw Exception("Önce initLogin() çalışmalı!");
    }

    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        body: json.encode({
          'action': 'login',
          'username': username,
          'password': password,
          'captcha_code': captchaCode,
          'cookies': _cookies,          // Emaneti geri veriyoruz
          'view_state_data': _viewStateData // Emaneti geri veriyoruz
        }),
      );

      final body = json.decode(response.body);

      if (response.statusCode == 200 && body['status'] == 'success') {
        // BAŞARILI!
        // Backend bize "Login Olunmuş" yeni cookie'leri verdi.
        // Eskilerini çöpe at, yenilerini sakla.
        _cookies = body['cookies']; 
        return true;
      } else {
        print("Login Failed: ${body['message']}");
        return false;
      }
    } catch (e) {
      print("Login Error: $e");
      return false;
    }
  }

  // 3. ADIM: Notları Getir
  Future<List<Course>> fetchGrades() async {
    if (_cookies == null) {
       throw Exception("Oturum yok! Önce login ol.");
    }

    final response = await http.post(
      Uri.parse(_baseUrl),
      body: json.encode({
        'action': 'get_grades',
        'cookies': _cookies // Kimlik kartımızı (Cookie) gösteriyoruz
      }),
    );

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      
      if (body['status'] == 'success') {
        final List<dynamic> coursesJson = body['data']['courses'];
        return coursesJson.map((json) => Course.fromJson(json)).toList();
      }
    }
    throw Exception("Notlar alınamadı");
  }
}