import '../entities/curriculum_status_entity.dart';

abstract class ICurriculumStatusRepository {
  Stream<CurriculumStatusEntity> getCurriculumStatusStream();
}
