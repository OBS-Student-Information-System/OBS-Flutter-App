import 'package:hive/hive.dart';
import '../../domain/user_manual_model.dart';

part 'user_manual_hive_model.g.dart';

@HiveType(typeId: 8) // Ensure this ID is unique in Hive registrations
class UserManualHiveModel extends HiveObject {
  @HiveField(0)
  final String pdfBase64;

  @HiveField(1)
  final int sizeBytes;

  @HiveField(2)
  final String fetchedAt;

  UserManualHiveModel({
    required this.pdfBase64,
    required this.sizeBytes,
    required this.fetchedAt,
  });

  factory UserManualHiveModel.fromEntity(UserManual entity) {
    return UserManualHiveModel(
      pdfBase64: entity.pdfBase64,
      sizeBytes: entity.sizeBytes,
      fetchedAt: entity.fetchedAt,
    );
  }

  UserManual toEntity() {
    return UserManual(
      pdfBase64: pdfBase64,
      sizeBytes: sizeBytes,
      fetchedAt: fetchedAt,
    );
  }
}
