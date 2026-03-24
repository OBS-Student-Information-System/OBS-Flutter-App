import '../entities/offered_course_entity.dart';

abstract class IOfferedCoursesRepository {
  Stream<List<OfferedCourseEntity>> getOfferedCoursesStream();
}
