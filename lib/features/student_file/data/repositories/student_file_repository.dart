import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../../domain/models/student_file_model.dart';
import '../../domain/repositories/student_file_repository.dart';

part 'student_file_repository.g.dart';

class StudentFileRepositoryImpl implements IStudentFileRepository {
  final NetworkService _networkService;
  final Box _studentFileBox;
  final Box _authBox;

  StudentFileRepositoryImpl(
      this._networkService, this._studentFileBox, this._authBox);

  @override
  Future<StudentFileResponse> getStudentFile(
      {bool forceRefresh = false}) async {
    try {
      // 1. Return cached data if available and not forcing refresh
      final cachedData = _studentFileBox.get(StorageConstants.keyStudentFile);
      if (cachedData != null && !forceRefresh) {
        AppLogger.i(LogTag.network, 'Returning cached Student File data');
        return StudentFileResponse.fromJson(jsonDecode(cachedData as String));
      }

      // 2. Prepare API Request
      final Object? cookiesRaw = _authBox.get(StorageConstants.keyAuthCookies);
      Map<String, dynamic>? cookies;

      if (cookiesRaw is Map) {
        cookies = Map<String, dynamic>.from(cookiesRaw);
      } else if (cookiesRaw is String) {
        try {
          cookies = jsonDecode(cookiesRaw) as Map<String, dynamic>;
        } catch (e) {
          AppLogger.w(LogTag.auth, 'Failed to decode auth cookies string: $e');
        }
      }

      if (cookies == null || cookies.isEmpty) {
        AppLogger.w(
            LogTag.auth, 'No auth cookies found for Student File request');
        throw const AuthFailure(
            'Oturum bulunamadı. Lütfen tekrar giriş yapın.');
      }

      AppLogger.i(LogTag.network, 'Fetching fresh Student File data from API');
      final response = await _networkService.client.post(
        '', // baseUrl is already set in networkService
        data: {
          ApiConstants.action: ApiConstants.actionGetStudentFile,
          ApiConstants.cookies: cookies,
        },
      );

      // 3. Process Response
      final responseData = response.data is String
          ? jsonDecode(response.data) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      if (responseData[ApiConstants.status] == ApiConstants.statusSuccess) {
        final data = responseData[ApiConstants.data] as Map<String, dynamic>;

        // Cache the raw JSON string
        await _studentFileBox.put(
            StorageConstants.keyStudentFile, jsonEncode(data));

        return StudentFileResponse.fromJson(data);
      } else {
        final message =
            responseData[ApiConstants.message] ?? 'Öğrenci dosyası alınamadı';
        final errorCode = responseData[ApiConstants.errorCode];

        if (errorCode == 'SESSION_EXPIRED' || errorCode == 'NO_SESSION') {
          throw AuthFailure(message);
        }
        throw ServerFailure(message);
      }
    } on DioException catch (e) {
      AppLogger.e(LogTag.network, 'DioException in getStudentFile', error: e);
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.receiveTimeout) {
        // If network fails, try to return cache as fallback
        final cachedData = _studentFileBox.get(StorageConstants.keyStudentFile);
        if (cachedData != null) {
          AppLogger.i(
              LogTag.network, 'Fell back to cache due to network error');
          return StudentFileResponse.fromJson(jsonDecode(cachedData as String));
        }
        throw const NetworkFailure('İnternet bağlantınızı kontrol edin.');
      }
      throw const ServerFailure('Sunucuya ulaşılamıyor.');
    } catch (e, stack) {
      AppLogger.e(LogTag.network, 'Unexpected error in getStudentFile',
          error: e, stackTrace: stack);
      throw UnknownFailure('Beklenmeyen bir hata oluştu: $e');
    }
  }
}

@riverpod
Future<IStudentFileRepository> studentFileRepository(
    StudentFileRepositoryRef ref) async {
  final networkService = await ref.watch(networkServiceProvider.future);
  final studentFileBox = Hive.box(StorageConstants.boxStudentFile);
  final authBox = Hive.box(StorageConstants.boxAuth);

  return StudentFileRepositoryImpl(networkService, studentFileBox, authBox);
}
