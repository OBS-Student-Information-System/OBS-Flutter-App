import 'package:hive/hive.dart';
import '../../domain/entities/user_entity.dart';

part 'user_hive_model.g.dart';

@HiveType(typeId: 3)
class UserHiveModel extends HiveObject {
  @HiveField(0)
  final String username; // Student Number

  @HiveField(1)
  final String? name; // Student Name

  @HiveField(2)
  final String? profilePhoto; // Base64 encoded profile photo

  UserHiveModel({
    required this.username,
    this.name,
    this.profilePhoto,
  });

  factory UserHiveModel.fromEntity(UserEntity entity) {
    return UserHiveModel(
      username: entity.username,
      name: entity.name,
      profilePhoto: entity.profilePhoto,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      username: username,
      name: name,
      profilePhoto: profilePhoto,
    );
  }
}
