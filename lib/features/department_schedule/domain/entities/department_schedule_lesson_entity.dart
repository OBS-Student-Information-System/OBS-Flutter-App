/// Single lesson row in department schedule (Bölüm Programı).
class DepartmentScheduleLessonEntity {
  final String time;
  final String code;
  final String name;
  final String location;
  final String lecturer;
  final bool isPractice;

  const DepartmentScheduleLessonEntity({
    required this.time,
    required this.code,
    required this.name,
    required this.location,
    required this.lecturer,
    required this.isPractice,
  });
}
