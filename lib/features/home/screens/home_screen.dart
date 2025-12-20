import 'package:flutter/material.dart';
import '../../academic/OLD/grades/models/course_model.dart';
import '../../../core/network/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Servisi başlat
  final ApiService _apiService = ApiService();
  late Future<List<Course>> _coursesFuture;

  @override
  void initState() {
    super.initState();
    // Ekran açılırken veriyi çekmeye başla
    _coursesFuture = _apiService.fetchGrades();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OBS Notlarım")),
      body: FutureBuilder<List<Course>>(
        future: _coursesFuture,
        builder: (context, snapshot) {
          // DURUM 1: Yükleniyor
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // DURUM 2: Hata
          else if (snapshot.hasError) {
            return Center(child: Text("Hata: ${snapshot.error}"));
          }
          // DURUM 3: Veri Yok
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Henüz ders notu yok."));
          }
          // DURUM 4: Başarılı
          else {
            final courses = snapshot.data!;
            return ListView.builder(
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(course.average.toStringAsFixed(0))),
                    title: Text(course.name),
                    subtitle: Text(course.id),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}