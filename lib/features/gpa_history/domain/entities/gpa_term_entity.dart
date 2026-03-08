/// Single term record from GPA history (Dönem Ortalamaları).
class GpaTermEntity {
  final String termName;
  final double yano;
  final double agno;
  final int totalCredits;
  final int totalEcts;
  final int totalCourses;

  const GpaTermEntity({
    required this.termName,
    required this.yano,
    required this.agno,
    required this.totalCredits,
    required this.totalEcts,
    required this.totalCourses,
  });
}
