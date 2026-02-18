import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'login_response_dto.freezed.dart';
part 'login_response_dto.g.dart';

@freezed
class LoginResponseDto with _$LoginResponseDto {
  const factory LoginResponseDto({
    required Map<String, dynamic> cookies,
    @JsonKey(name: 'student_name') String? studentName,
    @JsonKey(name: 'profile_photo') String? profilePhoto,
    String? message,
  }) = _LoginResponseDto;

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDtoFromJson(json);
}

extension LoginResponseDtoMapper on LoginResponseDto {
  UserEntity toEntity(String username) {
    return UserEntity(
      username: username,
      name: studentName,
      profilePhoto: profilePhoto,
    );
  }
}
