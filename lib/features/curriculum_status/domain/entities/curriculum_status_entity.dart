class CurriculumStatusEntity {
  const CurriculumStatusEntity({
    required this.studentName,
    required this.curriculumName,
    required this.overall,
    required this.terms,
    required this.legend,
  });

  const CurriculumStatusEntity.empty()
      : studentName = '',
        curriculumName = '',
        overall = const CurriculumOverallEntity.empty(),
        terms = const <CurriculumTermEntity>[],
        legend = const CurriculumLegendEntity.empty();

  final String studentName;
  final String curriculumName;
  final CurriculumOverallEntity overall;
  final List<CurriculumTermEntity> terms;
  final CurriculumLegendEntity legend;
}

class CurriculumOverallEntity {
  const CurriculumOverallEntity({
    required this.generalCredit,
    required this.generalEcts,
    required this.gpa,
    required this.passedCredit,
    required this.passedEcts,
    required this.excludedCredit,
    required this.excludedEcts,
  });

  const CurriculumOverallEntity.empty()
      : generalCredit = '',
        generalEcts = '',
        gpa = '',
        passedCredit = '',
        passedEcts = '',
        excludedCredit = '',
        excludedEcts = '';

  final String generalCredit;
  final String generalEcts;
  final String gpa;
  final String passedCredit;
  final String passedEcts;
  final String excludedCredit;
  final String excludedEcts;
}

class CurriculumTermEntity {
  const CurriculumTermEntity({
    required this.termName,
    required this.summary,
    required this.courses,
  });

  final String termName;
  final CurriculumTermSummaryEntity summary;
  final List<CurriculumCourseEntity> courses;
}

class CurriculumTermSummaryEntity {
  const CurriculumTermSummaryEntity({
    required this.termRequiredCredit,
    required this.termRequiredEcts,
    required this.courseCount,
    required this.requiredCount,
    required this.electiveCount,
  });

  const CurriculumTermSummaryEntity.empty()
      : termRequiredCredit = '',
        termRequiredEcts = '',
        courseCount = '',
        requiredCount = '',
        electiveCount = '';

  final String termRequiredCredit;
  final String termRequiredEcts;
  final String courseCount;
  final String requiredCount;
  final String electiveCount;
}

class CurriculumCourseEntity {
  const CurriculumCourseEntity({
    required this.curriculumCourseCode,
    required this.curriculumCourseName,
    required this.zsType,
    required this.credit,
    required this.ects,
    required this.takenCourseText,
    required this.takenTermCode,
    required this.letter,
    required this.status,
    required this.isGrouped,
  });

  final String curriculumCourseCode;
  final String curriculumCourseName;
  final String zsType;
  final String credit;
  final String ects;
  final String takenCourseText;
  final String takenTermCode;
  final String letter;
  final String status;
  final bool isGrouped;
}

class CurriculumLegendEntity {
  const CurriculumLegendEntity({
    required this.failed,
    required this.exempt,
    required this.passed,
    required this.pending,
    required this.activeOrExcluded,
  });

  const CurriculumLegendEntity.empty()
      : failed = '',
        exempt = '',
        passed = '',
        pending = '',
        activeOrExcluded = '';

  final String failed;
  final String exempt;
  final String passed;
  final String pending;
  final String activeOrExcluded;
}
