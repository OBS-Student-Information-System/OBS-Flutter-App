import '../../domain/entities/curriculum_status_entity.dart';

class CurriculumStatusResponseDto {
  CurriculumStatusResponseDto({
    required this.studentName,
    required this.curriculumName,
    required this.overall,
    required this.terms,
    required this.legend,
  });

  final String studentName;
  final String curriculumName;
  final CurriculumOverallDto overall;
  final List<CurriculumTermDto> terms;
  final CurriculumLegendDto legend;

  factory CurriculumStatusResponseDto.fromJson(Map<String, dynamic> json) {
    final overallJson = json['overall'];
    final termsJson = json['terms'];
    final legendJson = json['legend'];

    return CurriculumStatusResponseDto(
      studentName: (json['student_name'] as String?) ?? '',
      curriculumName: (json['curriculum_name'] as String?) ?? '',
      overall: overallJson is Map<String, dynamic>
          ? CurriculumOverallDto.fromJson(overallJson)
          : const CurriculumOverallDto.empty(),
      terms: termsJson is List
          ? termsJson
              .whereType<Map<String, dynamic>>()
              .map(CurriculumTermDto.fromJson)
              .toList()
          : const <CurriculumTermDto>[],
      legend: legendJson is Map<String, dynamic>
          ? CurriculumLegendDto.fromJson(legendJson)
          : const CurriculumLegendDto.empty(),
    );
  }

  CurriculumStatusEntity toEntity() {
    return CurriculumStatusEntity(
      studentName: studentName,
      curriculumName: curriculumName,
      overall: overall.toEntity(),
      terms: terms.map((term) => term.toEntity()).toList(),
      legend: legend.toEntity(),
    );
  }
}

class CurriculumOverallDto {
  const CurriculumOverallDto({
    required this.generalCredit,
    required this.generalEcts,
    required this.gpa,
    required this.passedCredit,
    required this.passedEcts,
    required this.excludedCredit,
    required this.excludedEcts,
  });

  const CurriculumOverallDto.empty()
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

  factory CurriculumOverallDto.fromJson(Map<String, dynamic> json) {
    return CurriculumOverallDto(
      generalCredit: (json['general_credit'] as String?) ?? '',
      generalEcts: (json['general_ects'] as String?) ?? '',
      gpa: (json['gpa'] as String?) ?? '',
      passedCredit: (json['passed_credit'] as String?) ?? '',
      passedEcts: (json['passed_ects'] as String?) ?? '',
      excludedCredit: (json['excluded_credit'] as String?) ?? '',
      excludedEcts: (json['excluded_ects'] as String?) ?? '',
    );
  }

  CurriculumOverallEntity toEntity() {
    return CurriculumOverallEntity(
      generalCredit: generalCredit,
      generalEcts: generalEcts,
      gpa: gpa,
      passedCredit: passedCredit,
      passedEcts: passedEcts,
      excludedCredit: excludedCredit,
      excludedEcts: excludedEcts,
    );
  }
}

class CurriculumTermDto {
  const CurriculumTermDto({
    required this.termName,
    required this.summary,
    required this.courses,
  });

  final String termName;
  final CurriculumTermSummaryDto summary;
  final List<CurriculumCourseDto> courses;

  factory CurriculumTermDto.fromJson(Map<String, dynamic> json) {
    final summaryJson = json['summary'];
    final coursesJson = json['courses'];
    return CurriculumTermDto(
      termName: (json['term_name'] as String?) ?? '',
      summary: summaryJson is Map<String, dynamic>
          ? CurriculumTermSummaryDto.fromJson(summaryJson)
          : const CurriculumTermSummaryDto.empty(),
      courses: coursesJson is List
          ? coursesJson
              .whereType<Map<String, dynamic>>()
              .map(CurriculumCourseDto.fromJson)
              .toList()
          : const <CurriculumCourseDto>[],
    );
  }

  CurriculumTermEntity toEntity() {
    return CurriculumTermEntity(
      termName: termName,
      summary: summary.toEntity(),
      courses: courses.map((c) => c.toEntity()).toList(),
    );
  }
}

class CurriculumTermSummaryDto {
  const CurriculumTermSummaryDto({
    required this.termRequiredCredit,
    required this.termRequiredEcts,
    required this.courseCount,
    required this.requiredCount,
    required this.electiveCount,
  });

  const CurriculumTermSummaryDto.empty()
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

  factory CurriculumTermSummaryDto.fromJson(Map<String, dynamic> json) {
    return CurriculumTermSummaryDto(
      termRequiredCredit: (json['term_required_credit'] as String?) ?? '',
      termRequiredEcts: (json['term_required_ects'] as String?) ?? '',
      courseCount: (json['course_count'] as String?) ?? '',
      requiredCount: (json['required_count'] as String?) ?? '',
      electiveCount: (json['elective_count'] as String?) ?? '',
    );
  }

  CurriculumTermSummaryEntity toEntity() {
    return CurriculumTermSummaryEntity(
      termRequiredCredit: termRequiredCredit,
      termRequiredEcts: termRequiredEcts,
      courseCount: courseCount,
      requiredCount: requiredCount,
      electiveCount: electiveCount,
    );
  }
}

class CurriculumCourseDto {
  const CurriculumCourseDto({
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

  factory CurriculumCourseDto.fromJson(Map<String, dynamic> json) {
    return CurriculumCourseDto(
      curriculumCourseCode: (json['curriculum_course_code'] as String?) ?? '',
      curriculumCourseName: (json['curriculum_course_name'] as String?) ?? '',
      zsType: (json['zs_type'] as String?) ?? '',
      credit: (json['credit'] as String?) ?? '',
      ects: (json['ects'] as String?) ?? '',
      takenCourseText: (json['taken_course_text'] as String?) ?? '',
      takenTermCode: (json['taken_term_code'] as String?) ?? '',
      letter: (json['letter'] as String?) ?? '',
      status: _normalizeStatus((json['status'] as String?) ?? ''),
      isGrouped: (json['is_grouped'] as bool?) ?? false,
    );
  }

  CurriculumCourseEntity toEntity() {
    return CurriculumCourseEntity(
      curriculumCourseCode: curriculumCourseCode,
      curriculumCourseName: curriculumCourseName,
      zsType: zsType,
      credit: credit,
      ects: ects,
      takenCourseText: takenCourseText,
      takenTermCode: takenTermCode,
      letter: letter,
      status: status,
      isGrouped: isGrouped,
    );
  }

  static String _normalizeStatus(String status) {
    final normalized = status.trim().toLowerCase();
    if (normalized == 'passed') return 'passed';
    if (normalized == 'failed') return 'failed';
    if (normalized == 'active_or_excluded') return 'active_or_excluded';
    if (normalized == 'exempt') return 'exempt';
    if (normalized == 'pending_or_not_taken') return 'pending_or_not_taken';
    return 'pending_or_not_taken';
  }
}

class CurriculumLegendDto {
  const CurriculumLegendDto({
    required this.failed,
    required this.exempt,
    required this.passed,
    required this.pending,
    required this.activeOrExcluded,
  });

  const CurriculumLegendDto.empty()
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

  factory CurriculumLegendDto.fromJson(Map<String, dynamic> json) {
    return CurriculumLegendDto(
      failed: (json['failed'] as String?) ?? '',
      exempt: (json['exempt'] as String?) ?? '',
      passed: (json['passed'] as String?) ?? '',
      pending: (json['pending'] as String?) ?? '',
      activeOrExcluded: (json['active_or_excluded'] as String?) ?? '',
    );
  }

  CurriculumLegendEntity toEntity() {
    return CurriculumLegendEntity(
      failed: failed,
      exempt: exempt,
      passed: passed,
      pending: pending,
      activeOrExcluded: activeOrExcluded,
    );
  }
}
