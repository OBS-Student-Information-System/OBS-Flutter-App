import 'package:hive/hive.dart';
import '../../domain/personal_info_model.dart';
import 'dart:convert';

part 'personal_info_hive_model.g.dart';

@HiveType(
    typeId: 6) // typeId must be unique across the app. Assume 6 is available.
class PersonalInfoHiveModel extends HiveObject {
  @HiveField(0)
  final String
      jsonData; // Storing as JSON string to easily reconstruct Freezed models

  @HiveField(1)
  final DateTime cachedAt;

  PersonalInfoHiveModel({
    required this.jsonData,
    required this.cachedAt,
  });

  // Helper method to convert to Domain Model
  PersonalInfoModel toDomain() {
    return PersonalInfoModel.fromJson(jsonDecode(jsonData));
  }

  // Factory to create from Domain Model
  factory PersonalInfoHiveModel.fromDomain(PersonalInfoModel model) {
    return PersonalInfoHiveModel(
      jsonData: jsonEncode(model.toJson()),
      cachedAt: DateTime.now(),
    );
  }
}
