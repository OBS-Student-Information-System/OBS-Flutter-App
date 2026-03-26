class InteractiveTranscriptEntity {
  final String department;
  final String cgpa;
  final String totalEcts;
  final List<InteractiveTranscriptTermEntity> terms;

  const InteractiveTranscriptEntity({
    required this.department,
    required this.cgpa,
    required this.totalEcts,
    required this.terms,
  });

  const InteractiveTranscriptEntity.empty()
      : department = '',
        cgpa = '',
        totalEcts = '',
        terms = const [];
}

class InteractiveTranscriptTermEntity {
  final String termName;
  final String termGpa;
  final String termEcts;
  final List<InteractiveTranscriptCourseEntity> courses;

  const InteractiveTranscriptTermEntity({
    required this.termName,
    required this.termGpa,
    required this.termEcts,
    required this.courses,
  });
}

class InteractiveTranscriptCourseEntity {
  /// normalized: `normal`, `failed`, `exempt`, `replaced`
  final String status;

  final String courseCode;
  final String courseName;
  final String credit;
  final String ects;
  final String score;
  final String letterGrade;

  const InteractiveTranscriptCourseEntity({
    required this.status,
    required this.courseCode,
    required this.courseName,
    required this.credit,
    required this.ects,
    required this.score,
    required this.letterGrade,
  });
}

