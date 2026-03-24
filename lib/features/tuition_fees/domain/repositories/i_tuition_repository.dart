import '../entities/tuition_entity.dart';

abstract class ITuitionRepository {
  Stream<TuitionEntity> getTuitionStream();
}
