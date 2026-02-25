import '../models/student_file_model.dart';

abstract class IStudentFileRepository {
  /// Fetches the entire 16-category struct asynchronously parsing the "Genel Bilgiler" subsystem
  Future<StudentFileResponse> getStudentFile({bool forceRefresh = false});
}
