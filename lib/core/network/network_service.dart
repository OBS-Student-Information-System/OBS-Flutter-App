import 'package:dio/dio.dart';
import '../config/university_config.dart';
import 'package:flutter/foundation.dart';

class NetworkService {
  final Dio _dio;

  NetworkService(UniversityConfig config) 
      : _dio = Dio(BaseOptions(baseUrl: config.apiBaseUrl)) {
    
    // Interceptor: Her isteğe otomatik müdahale et
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // İleride buraya "Eğer token varsa header'a ekle" kodu gelecek.
        // options.headers['Cookie'] = ...
        debugPrint("İstek atılıyor: ${options.path}"); // Debug için (Production'da log servisi olacak)
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        // Global hata yönetimi (Örn: İnternet yoksa uyarı ver)
        debugPrint("Hata oluştu: ${e.message}");
        return handler.next(e);
      },
    ));
  }

  Dio get client => _dio;
}