/// Domain entity for a single enrolled course (Alınan Ders).
class EnrolledCourseEntity {
  final String courseCode;
  final String courseName;
  final bool? isMandatory; // Z = true, S = false, null = bilinmiyor
  final double? credit;
  final double? ects;
  final String tU; // "3+0" vb.
  final String classYear;
  final String instructor;
  final String statusText; // Örn: "Devam", "Geçti", "Kaldı"
  final String grade; // Örn: "AA", "BA", "-" veya "--"

  const EnrolledCourseEntity({
    required this.courseCode,
    required this.courseName,
    required this.isMandatory,
    required this.credit,
    required this.ects,
    required this.tU,
    required this.classYear,
    required this.instructor,
    required this.statusText,
    required this.grade,
  });
}
