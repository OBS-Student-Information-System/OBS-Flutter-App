class CourseRegistrationCourseEntity {
  final String courseCode;
  final String courseName;
  final bool? isMandatory;
  final String tU;
  final double credit;
  final double ects;
  final String classYear;

  const CourseRegistrationCourseEntity({
    required this.courseCode,
    required this.courseName,
    required this.isMandatory,
    required this.tU,
    required this.credit,
    required this.ects,
    required this.classYear,
  });
}

class CourseRegistrationEntity {
  final String warningMessage;
  final String studentApproval;
  final String advisorApproval;
  final Map<String, String> infoSummary;
  final List<CourseRegistrationCourseEntity> courses;

  const CourseRegistrationEntity({
    required this.warningMessage,
    required this.studentApproval,
    required this.advisorApproval,
    required this.infoSummary,
    required this.courses,
  });
}
