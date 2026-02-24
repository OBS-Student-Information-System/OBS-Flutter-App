abstract interface class IGpaService {
  /// Retrieve the student's cumulative GPA
  String? getGpa();

  /// Save the student's cumulative GPA
  Future<void> saveGpa(String gpa);
}
