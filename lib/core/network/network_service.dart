import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../config/tenant_config_provider.dart';
import '../utils/app_logger.dart';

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
          headers: {
            'User-Agent':
                'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36',
          },
        )) {
    // Interceptor: Structured logging via AppLogger
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final scoutHeaders = <String, dynamic>{
          'Authorization': options.headers['Authorization'],
          'Cookie': options.headers['Cookie'],
          'cookies': options.headers['cookies'],
          'session': options.headers['session'],
          'X-Session': options.headers['X-Session'],
        };
        debugPrint(
          '[SCOUT][DIO][REQUEST] ${options.method} ${options.uri} '
          'headers=${options.headers} '
          'sessionHeaders=$scoutHeaders',
        );
        AppLogger.d(
            LogTag.network, 'Request: ${options.method} ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        if ((response.statusCode ?? 0) >= 400) {
          debugPrint(
            '[SCOUT][DIO][HTTP_ERROR_RESPONSE] '
            'status=${response.statusCode} '
            'url=${response.requestOptions.uri} '
            'body=${response.data}',
          );
        }
        AppLogger.d(LogTag.network,
            'Response: ${response.statusCode} from ${response.requestOptions.path}');
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        debugPrint(
          '[SCOUT][DIO][ERROR] '
          'status=${e.response?.statusCode} '
          'url=${e.requestOptions.uri} '
          'body=${e.response?.data} '
          'message=${e.message}',
        );
        AppLogger.e(LogTag.network, 'DIO Error: ${e.message}',
            error: e, stackTrace: e.stackTrace);
        return handler.next(e);
      },
    ));
  }

  Dio get client => _dio;
}
