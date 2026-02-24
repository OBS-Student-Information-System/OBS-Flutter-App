import 'package:hive/hive.dart';
import '../../domain/entities/grade_entity.dart';

part 'grade_hive_model.g.dart';

@HiveType(typeId: 2)
class GradeHiveModel extends HiveObject {
  @HiveField(0)
  final String courseCode;

  @HiveField(1)
  final String courseName;

  @HiveField(2)
  final String? midterm; // "60" or null

  @HiveField(3)
  final String? finalExam; // "80" or null

  @HiveField(4)
  final String? makeup; // Bütünleme - null if not taken

  @HiveField(5)
  final String? letterGrade; // "AA", "CB", "FF", etc.

  @HiveField(6)
  final String termId; // "20241", "20251"

  @HiveField(7)
  final bool isNew; // Local flag for "new grade" indicator

  @HiveField(8)
  final DateTime? fetchedAt; // When this grade was last fetched

  GradeHiveModel({
    required this.courseCode,
    required this.courseName,
    required this.termId,
    this.midterm,
    this.finalExam,
    this.makeup,
    this.letterGrade,
    this.isNew = false,
    this.fetchedAt,
  });

  factory GradeHiveModel.fromEntity(GradeEntity entity) {
    return GradeHiveModel(
      courseCode: entity.courseCode,
      courseName: entity.courseName,
      termId: entity.termId,
      midterm: entity.midterm,
      finalExam: entity.finalExam,
      makeup: entity.makeup,
      letterGrade: entity.letterGrade,
      isNew: entity.isNew,
      fetchedAt: entity.fetchedAt,
    );
  }

  GradeEntity toEntity() {
    return GradeEntity(
      courseCode: courseCode,
      courseName: courseName,
      termId: termId,
      midterm: midterm,
      finalExam: finalExam,
      makeup: makeup,
      letterGrade: letterGrade,
      isNew: isNew,
      fetchedAt: fetchedAt,
    );
  }
}
