import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/foundation.dart';
import '../config/tenant_config_provider.dart';

part 'network_service.g.dart';

@Riverpod(keepAlive: true)
Future<NetworkService> networkService(NetworkServiceRef ref) async {
  // Get tenant config to determine Base URL
  final config = await ref.watch(tenantConfigProvider.future);
  return NetworkService(config.institution.obsBaseUrl);
}

class NetworkService {
  final Dio _dio;

  NetworkService(String baseUrl)
      : _dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          validateStatus: (status) =>
              true, // Accept all status codes (including 401, 500)
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
        )) {
    // Interceptor: Add logging
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        debugPrint('[DIO] Request: ${options.method} ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint(
            '[DIO] Response: ${response.statusCode} from ${response.requestOptions.path}');
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        debugPrint('[DIO] Error: ${e.message}');
        return handler.next(e);
      },
    ));
  }

  Dio get client => _dio;
}
