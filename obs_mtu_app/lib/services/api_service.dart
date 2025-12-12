import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/course_model.dart';

class ApiService {
  // Senin Vercel linkin (Sonuna /api eklenmiş hali)
  // Burayı kendi linkinle değiştirmeyi unutma!
  final String _baseUrl = "https://mtu-obs-backend.vercel.app/api";

  Future<List<Course>> fetchCourses() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        // 1. JSON string'i Map'e çevir
        final Map<String, dynamic> data = json.decode(response.body);
        
        // 2. "courses" listesini al
        final List<dynamic> coursesJson = data['courses'];

        // 3. Her bir JSON parçasını "Course" objesine dönüştür ve listele
        return coursesJson.map((json) => Course.fromJson(json)).toList();
      } else {
        throw Exception('Sunucu hatası: ${response.statusCode}');
      }
    } catch (e) {
      // Hata yönetimi mimarinin kalbidir. Şimdilik konsola basalım.
      print("Hata çıktı: $e");
      rethrow; // Hatayı UI yakalasın diye yukarı fırlat
    }
  }
}