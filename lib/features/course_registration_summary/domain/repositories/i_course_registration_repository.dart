import '../entities/course_registration_entity.dart';

abstract class ICourseRegistrationRepository {
  Stream<CourseRegistrationEntity> getCourseRegistrationSummaryStream();
}
