// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResponseDtoImpl _$$LoginResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$LoginResponseDtoImpl(
      cookies: json['cookies'] as Map<String, dynamic>,
      studentName: json['student_name'] as String?,
      profilePhoto: json['profile_photo'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$LoginResponseDtoImplToJson(
        _$LoginResponseDtoImpl instance) =>
    <String, dynamic>{
      'cookies': instance.cookies,
      'student_name': instance.studentName,
      'profile_photo': instance.profilePhoto,
      'message': instance.message,
    };
