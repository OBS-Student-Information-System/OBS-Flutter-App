import 'package:dio/dio.dart';
import '../../../../core/error/failure.dart';
import '../../domain/food_menu.dart';

class FoodRemoteDataSource {
  final Dio _dio;

  FoodRemoteDataSource(this._dio);

  Future<FoodMenu?> fetchDailyMenu(String menuUrl) async {
    try {
      final response = await _dio.post(
        '', // Empty path, baseUrl is already set by NetworkService
        data: {
          'action': 'food_menu',
          'menu_url': menuUrl,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'success' && data['data'] != null) {
          return FoodMenu.fromJson(data['data']);
        }
      }
      return null;
    } catch (e) {
      throw ServerFailure('Yemek listesi alınamadı: $e');
    }
  }
}
