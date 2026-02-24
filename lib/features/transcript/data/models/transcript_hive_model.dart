import 'package:hive/hive.dart';
import '../../domain/transcript_model.dart';

part 'transcript_hive_model.g.dart';

@HiveType(typeId: 5)
class TranscriptHiveModel extends HiveObject {
  @HiveField(0)
  final String pdfBase64;

  @HiveField(1)
  final DateTime fetchedAt;

  @HiveField(2)
  final int sizeBytes;

  TranscriptHiveModel({
    required this.pdfBase64,
    required this.fetchedAt,
    required this.sizeBytes,
  });

  factory TranscriptHiveModel.fromEntity(Transcript entity) {
    return TranscriptHiveModel(
      pdfBase64: entity.pdfBase64,
      fetchedAt: entity.fetchedAt,
      sizeBytes: entity.sizeBytes,
    );
  }

  Transcript toEntity() {
    return Transcript(
      pdfBase64: pdfBase64,
      fetchedAt: fetchedAt,
      sizeBytes: sizeBytes,
    );
  }
}
