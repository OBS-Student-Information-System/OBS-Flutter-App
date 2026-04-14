class ApiConstants {
  // Actions
  static const String actionInitLogin = 'init_login';
  static const String actionLogin = 'login';
  static const String actionGetGrades = 'get_grades';
  static const String actionGetTerms = 'get_available_terms';
  static const String actionGetSchedule = 'get_schedule';
  static const String actionGetCalendar = 'get_academic_calendar';
  static const String actionGetTranscript = 'get_transcript';
  static const String actionGetInteractiveTranscript =
      'get_interactive_transcript';
  static const String actionGetCurriculumStatus = 'get_curriculum_status';
  static const String actionGetUserManual = 'get_user_manual';
  static const String actionGetPersonalInfo = 'get_personal_info';
  static const String actionUpdatePersonalInfo = 'update_personal_info';
  static const String actionGetStudentFile = 'get_student_file';
  static const String actionGetAdvisorInfo = 'get_advisor_info';
  static const String actionGetAdvisorSchedule = 'get_advisor_schedule';
  static const String actionGetGpaHistory = 'get_gpa_history';
  static const String actionGetDepartmentSchedule = 'get_department_schedule';
  static const String actionGetEnrolledCourses = 'get_enrolled_courses';
  static const String actionGetOfferedCourses = 'get_offered_courses';
  static const String actionGetTuitionFees = 'get_tuition_fees';
  static const String actionGetCourseRegistrationSummary =
      'get_course_registration_summary';

  // Response Keys
  static const String status = 'status';
  static const String data = 'data';
  static const String message = 'message';
  static const String errorCode = 'error_code';

  // Status Values
  static const String statusSuccess = 'success';
  static const String statusError = 'error';

  // Error Codes
  static const String errorCodeSessionExpired = 'SESSION_EXPIRED';
  static const String errorCodeNoSession = 'NO_SESSION';

  // Request Keys
  static const String action = 'action';
  static const String username = 'username';
  static const String password = 'password';
  static const String captcha = 'captcha';
  static const String viewStateData = 'view_state_data';
  static const String cookies = 'cookies';
  static const String termId = 'term_id';
}
