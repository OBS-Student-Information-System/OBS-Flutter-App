/// Domain entity for an offered department course.
class OfferedCourseEntity {
  final String branch;
  final String courseCode;
  final String courseName;
  final String classYear;
  final int? uHours;
  final int? lHours;
  final int? tHours;
  final bool? isMandatory;
  final double? credit;
  final double? ects;

  const OfferedCourseEntity({
    required this.branch,
    required this.courseCode,
    required this.courseName,
    required this.classYear,
    required this.uHours,
    required this.lHours,
    required this.tHours,
    required this.isMandatory,
    required this.credit,
    required this.ects,
  });
}
