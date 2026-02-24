class UserEntity {
  final String username; // Student Number
  final String? name; // Student Name
  final String? profilePhoto; // Base64 encoded profile photo

  UserEntity({
    required this.username,
    this.name,
    this.profilePhoto,
  });
}
