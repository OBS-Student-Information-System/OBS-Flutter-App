import 'package:hive/hive.dart';

part 'grade.g.dart';

@HiveType(typeId: 2)
class Grade {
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

  const Grade({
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

  /// Factory from backend JSON
  factory Grade.fromJson(Map<String, dynamic> json) {
    return Grade(
      courseCode: json['course_code'] ?? '',
      courseName: json['course_name'] ?? '',
      termId: json['term_id'] ?? '',
      midterm: json['midterm'],
      finalExam: json['final'],
      makeup: json['makeup'],
      letterGrade: json['letter_grade'],
      isNew: false, // Will be set by repository
      fetchedAt: DateTime.now(),
    );
  }

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'course_code': courseCode,
      'course_name': courseName,
      'term_id': termId,
      'midterm': midterm,
      'final': finalExam,
      'makeup': makeup,
      'letter_grade': letterGrade,
      'is_new': isNew,
      'fetched_at': fetchedAt?.toIso8601String(),
    };
  }

  /// Copy with fields
  Grade copyWith({
    String? courseCode,
    String? courseName,
    String? termId,
    String? midterm,
    String? finalExam,
    String? makeup,
    String? letterGrade,
    bool? isNew,
    DateTime? fetchedAt,
  }) {
    return Grade(
      courseCode: courseCode ?? this.courseCode,
      courseName: courseName ?? this.courseName,
      termId: termId ?? this.termId,
      midterm: midterm ?? this.midterm,
      finalExam: finalExam ?? this.finalExam,
      makeup: makeup ?? this.makeup,
      letterGrade: letterGrade ?? this.letterGrade,
      isNew: isNew ?? this.isNew,
      fetchedAt: fetchedAt ?? this.fetchedAt,
    );
  }

  /// Check if this grade has passed
  bool get hasPassed {
    if (letterGrade == null) return false;
    return !['FF', 'FZ', 'DZ'].contains(letterGrade);
  }

  /// Check if grade is finalized
  bool get isFinalized {
    return letterGrade != null && letterGrade != '--';
  }

  /// Get display status for color coding
  GradeStatus get status {
    if (!isFinalized) return GradeStatus.pending;
    return hasPassed ? GradeStatus.passed : GradeStatus.failed;
  }
}

enum GradeStatus {
  passed, // Green
  failed, // Red
  pending, // Blue/Gray
}
