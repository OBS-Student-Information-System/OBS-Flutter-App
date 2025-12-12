class Course {
  final String id;
  final String name;
  final double average;

  Course({required this.id, required this.name, required this.average});

  // Factory Constructor: JSON'u alıp Course objesine çeviren fabrika
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as String,
      name: json['name'] as String,
      // API'dan int gelirse double'a çevir, double gelirse öyle kalsın
      average: (json['average'] as num).toDouble(),
    );
  }
}