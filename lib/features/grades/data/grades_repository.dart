import 'dart:async';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/utils/app_logger.dart';
import '../domain/entities/grade_entity.dart';
import '../domain/repositories/i_grades_repository.dart';
import '../data/models/grade_dto.dart';
import '../data/datasources/grades_local_datasource.dart';
import '../data/models/grade_hive_model.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/constants/storage_constants.dart';
import '../../../../core/providers/session_provider.dart';
import '../domain/services/i_gpa_service.dart';
import '../application/gpa_service.dart';

part 'grades_repository.g.dart';

@Riverpod(keepAlive: true)
IGradesRepository gradesRepository(GradesRepositoryRef ref) {
  // Use requireValue to eliminate silent Dio fallback (P1-5 part 1)
  final networkService = ref.watch(networkServiceProvider).requireValue;
  final gradesBox = Hive.box<GradeHiveModel>(StorageConstants.boxGrade);
  final localDataSource = GradesLocalDataSource(gradesBox);
  final gpaSvc = ref.watch(gpaServiceProvider);

  return GradesRepository(
    networkService.client,
    localDataSource,
    getSessionCookies: () async {
      return await ref.read(sessionProvider.future);
    },
    gpaService: gpaSvc,
  );
}

class GradesRepository implements IGradesRepository {
  final Dio _dio;
  final GradesLocalDataSource _localDataSource;
  final Future<Map<String, dynamic>?> Function() getSessionCookies;
  final IGpaService gpaService;

  GradesRepository(
    this._dio,
    this._localDataSource, {
    required this.getSessionCookies,
    required this.gpaService,
  });

  @override
  Stream<List<GradeEntity>> getGradesStream({String? termId}) async* {
    // 1. Yield Cached Data Immediately
    final cachedGrades = _localDataSource.getGrades(termId: termId);
    if (cachedGrades.isNotEmpty) {
      yield cachedGrades;
    }

    try {
      // 2. Fetch Fresh Data via abstracted session provider
      final cookies = await getSessionCookies();

      if (cookies == null) {
        if (cachedGrades.isEmpty) throw Exception("Oturum bulunamadı");
        return;
      }

      final response = await _dio.post(
        '', // Vercel function endpoint
        data: {
          ApiConstants.action: ApiConstants.actionGetGrades,
          ApiConstants.cookies: cookies,
          if (termId != null) ApiConstants.termId: termId,
        },
      );

      if (response.statusCode != 200) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
      }

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        final errorCode = data[ApiConstants.errorCode] as String?;
        if (errorCode == ApiConstants.errorCodeSessionExpired ||
            errorCode == ApiConstants.errorCodeNoSession) {
          throw const AuthFailure('Oturum süresi doldu');
        }

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final gradesData = data[ApiConstants.data] as List;

          // Parse using DTO -> Entity
          final newGrades = gradesData
              .map((json) =>
                  GradeDto.fromJson(json as Map<String, dynamic>).toEntity())
              .toList();

          if (data.containsKey('gpa') &&
              data['gpa'] != null &&
              data['gpa'] != '0.00') {
            await gpaService.saveGpa(data['gpa'].toString());
          }

          // Mark new grades logic
          final gradesWithNewFlag = _markNewGrades(cachedGrades, newGrades);

          // 3. Save to Cache
          await _localDataSource.saveGrades(gradesWithNewFlag, termId: termId);

          // 4. Yield New Data
          yield gradesWithNewFlag;
        } else {
          throw Exception(data['message'] ?? 'Bilinmeyen hata');
        }
      }
    } catch (e) {
      // If no cache and API fails, rethrow to show error in UI
      if (cachedGrades.isEmpty) {
        throw _mapToFailure(e);
      }
      // If we have cache, just log the error and keep showing cache
      AppLogger.w(LogTag.grades, 'Background fetch failed (cache served)',
          error: e);
    }
  }

  Failure _mapToFailure(Object e) {
    if (e is Failure) return e;
    if (e is DioException) {
      if (e.response?.statusCode == 401) {
        return const AuthFailure('Oturum süresi doldu');
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.connectionError:
          return const NetworkFailure();
        case DioExceptionType.badResponse:
          return ServerFailure('Sunucu Hatası', e.response?.statusCode);
        default:
          return const NetworkFailure('Bağlantı hatası');
      }
    }
    if (e is HiveError) return const CacheFailure();
    return UnknownFailure(e);
  }

  @override
  Future<List<Map<String, String>>> fetchAvailableTerms() async {
    try {
      final cookies = await getSessionCookies();

      if (cookies == null) {
        return [];
      }

      final response = await _dio.post(
        '',
        data: {
          ApiConstants.action: ApiConstants.actionGetTerms,
          ApiConstants.cookies: cookies,
        },
      );

      if (response.data is Map<String, dynamic>) {
        final data = response.data as Map<String, dynamic>;

        if (data[ApiConstants.status] == ApiConstants.statusSuccess) {
          final termsData = data[ApiConstants.data] as List;
          return termsData.map((term) {
            return {
              'term_id': term['term_id'] as String,
              'term_name': term['term_name'] as String,
            };
          }).toList();
        }
      }

      return [];
    } catch (e, st) {
      AppLogger.w(LogTag.grades, 'fetchAvailableTerms failed',
          error: e, stackTrace: st);
      return [];
    }
  }

  @override
  List<String> getAvailableTerms() {
    return _localDataSource.getAvailableTerms();
  }

  @override
  Future<void> markGradeAsSeen(String courseCode, String termId) async {
    await _localDataSource.markGradeAsSeen(courseCode, termId);
  }

  @override
  List<GradeEntity> getCachedGrades({String? termId}) {
    return _localDataSource.getGrades(termId: termId);
  }

  // --- Private Helpers ---

  /// Mark new grades by comparing with cached versions.
  /// Uses HashMap lookup for O(N) instead of O(N²) firstWhere.
  List<GradeEntity> _markNewGrades(
      List<GradeEntity> oldGrades, List<GradeEntity> newGrades) {
    // Build O(1) lookup map from old grades
    final oldMap = <String, GradeEntity>{
      for (final g in oldGrades) '${g.termId}_${g.courseCode}': g,
    };

    return newGrades.map((newGrade) {
      final key = '${newGrade.termId}_${newGrade.courseCode}';
      final oldGrade = oldMap[key];

      // If not found in old grades → new course, mark as new
      // If found but values differ → grade updated, mark as new
      final hasChanged = oldGrade == null ||
          oldGrade.midterm != newGrade.midterm ||
          oldGrade.finalExam != newGrade.finalExam ||
          oldGrade.makeup != newGrade.makeup ||
          oldGrade.letterGrade != newGrade.letterGrade;

      return newGrade.copyWith(isNew: hasChanged);
    }).toList();
  }
}
