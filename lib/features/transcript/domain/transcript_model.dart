import 'package:hive/hive.dart';

part 'transcript_model.g.dart';

/// Model for storing cached transcript data.
@HiveType(typeId: 5)
class Transcript {
  @HiveField(0)
  final String pdfBase64;

  @HiveField(1)
  final DateTime fetchedAt;

  @HiveField(2)
  final int sizeBytes;

  Transcript({
    required this.pdfBase64,
    required this.fetchedAt,
    required this.sizeBytes,
  });

  factory Transcript.fromJson(Map<String, dynamic> json) {
    return Transcript(
      pdfBase64: json['pdf_base64'] as String,
      fetchedAt: DateTime.parse(json['fetched_at'] as String),
      sizeBytes: json['size_bytes'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pdf_base64': pdfBase64,
      'fetched_at': fetchedAt.toIso8601String(),
      'size_bytes': sizeBytes,
    };
  }
}
