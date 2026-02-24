// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_manual_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserManualImpl _$$UserManualImplFromJson(Map<String, dynamic> json) =>
    _$UserManualImpl(
      pdfBase64: json['pdf_base64'] as String,
      sizeBytes: (json['size_bytes'] as num).toInt(),
      fetchedAt: json['fetched_at'] as String,
    );

Map<String, dynamic> _$$UserManualImplToJson(_$UserManualImpl instance) =>
    <String, dynamic>{
      'pdf_base64': instance.pdfBase64,
      'size_bytes': instance.sizeBytes,
      'fetched_at': instance.fetchedAt,
    };
