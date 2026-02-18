import 'package:hive/hive.dart';

part 'user_entity.g.dart';

@HiveType(typeId: 3)
class UserEntity extends HiveObject {
  @HiveField(0)
  final String username; // Student Number

  @HiveField(1)
  final String? name; // Student Name

  @HiveField(2)
  final String? profilePhoto; // Base64 encoded profile photo

  UserEntity({
    required this.username,
    this.name,
    this.profilePhoto,
  });
}
