import 'department_schedule_lesson_entity.dart';

/// Department schedule (Bölüm Programı): by class label, then by day "1".."5".
typedef DepartmentScheduleEntity = Map<String, Map<String, List<DepartmentScheduleLessonEntity>>>;
