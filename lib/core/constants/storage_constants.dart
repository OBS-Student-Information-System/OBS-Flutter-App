class StorageConstants {
  // Hive Boxes
  static const String boxAuth = 'authBox';
  static const String boxGrade = 'gradeBox';
  static const String boxTranscript = 'transcriptBox';
  static const String boxInteractiveTranscript = 'interactiveTranscriptBox';
  static const String boxCurriculumStatus = 'curriculumStatusBox';
  static const String boxSchedule = 'schedule_cache';
  static const String boxSettings = 'settingsBox';
  static const String boxCalendar = 'calendarBox';
  static const String boxPersonalInfo = 'personalInfoBox';
  static const String boxUserManual = 'userManualBox';
  static const String boxStudentFile = 'studentFileBox';
  static const String boxGpaHistory = 'gpaHistoryBox';
  static const String boxDepartmentSchedule = 'departmentScheduleBox';
  static const String boxEnrolledCourses = 'enrolledCoursesBox';
  static const String boxOfferedCourses = 'offeredCoursesBox';
  static const String boxTuition = 'tuitionBox';
  static const String boxCourseRegistration = 'courseRegistrationBox';

  // Auth Box Keys
  static const String keyAuthCookies = 'auth_cookies';
  static const String keyUsername = 'username';
  static const String keyViewState = 'viewstate';
  static const String keyInitCookies = 'init_cookies';
  static const String keySavedStudentNo = 'studentNo';
  static const String keySavedPassword = 'password';
  static const String keyStudentName = 'student_name';
  static const String keyStudentGpa = 'student_gpa';
  static const String keyProfilePhoto = 'profile_photo';

  // Transcript Box Keys
  static const String keyTranscript = 'transcript';
  static const String keyInteractiveTranscript = 'interactive_transcript';
  static const String keyCurriculumStatus = 'curriculum_status';

  // User Manual Box Keys
  static const String keyUserManual = 'user_manual';

  // Personal Info Box Keys
  static const String keyPersonalInfo = 'personal_info';

  // Schedule Box Keys
  static const String keyWeeklySchedule = 'weekly_schedule';

  // Student File Box Keys
  static const String keyStudentFile = 'student_file';

  // GPA History Box Keys
  static const String keyGpaHistory = 'gpa_history';

  // Department Schedule Box Keys (key prefix + term_id for per-term cache)
  static const String keyDepartmentSchedulePrefix = 'department_schedule_';

  // Enrolled Courses Box Keys (key prefix + term_id for per-term cache)
  static const String keyEnrolledCoursesPrefix = 'enrolled_courses_';

  // Offered Courses Box Key
  static const String keyOfferedCourses = 'offered_courses';

  // Tuition Box Key
  static const String keyTuition = 'tuition_data';

  // Dashboard favorites key
  static const String keyFavoriteModules = 'favorite_modules';
  static const String keyThemeSettings = 'theme_settings';

  // Course Registration Summary Box Key
  static const String keyCourseRegistration = 'course_registration_summary';
}
