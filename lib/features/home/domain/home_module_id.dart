enum HomeModuleId {
  schedule,
  transcript,
  interactiveTranscript,
  curriculumStatus,
  examCalendar,
  tuition,
  courseRegistration,
  offeredCourses,
  enrolledCourses,
  departmentSchedule,
  termAverage,
  userManual,
  advisor,
  personalInfo,
  studentFile,
}

extension HomeModuleIdX on HomeModuleId {
  String get value => name;
}

HomeModuleId? parseHomeModuleId(String raw) {
  for (final id in HomeModuleId.values) {
    if (id.name == raw) return id;
  }
  return null;
}
