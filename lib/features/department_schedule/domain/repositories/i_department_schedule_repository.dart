import '../entities/department_schedule_entity.dart';

/// Repository for department schedule (Bölüm Programı).
/// SWR: yield cache first, then fetch and yield fresh data.
abstract class IDepartmentScheduleRepository {
  /// Stream of schedule. Optional [termId] for term-specific fetch.
  Stream<DepartmentScheduleEntity> getDepartmentScheduleStream({String? termId});
}
