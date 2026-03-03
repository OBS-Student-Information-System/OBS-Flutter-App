// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advisor_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdvisorInfoDtoImpl _$$AdvisorInfoDtoImplFromJson(Map<String, dynamic> json) =>
    _$AdvisorInfoDtoImpl(
      adiSoyadi: json['adi_soyadi'] as String? ?? '',
      fakulte: json['fakulte'] as String? ?? '',
      bolum: json['bolum'] as String? ?? '',
      program: json['program'] as String? ?? '',
      telefon: json['telefon'] as String? ?? '',
      eposta: json['eposta'] as String? ?? '',
      fotoUrl: json['foto_url'] as String? ?? '',
    );

Map<String, dynamic> _$$AdvisorInfoDtoImplToJson(
        _$AdvisorInfoDtoImpl instance) =>
    <String, dynamic>{
      'adi_soyadi': instance.adiSoyadi,
      'fakulte': instance.fakulte,
      'bolum': instance.bolum,
      'program': instance.program,
      'telefon': instance.telefon,
      'eposta': instance.eposta,
      'foto_url': instance.fotoUrl,
    };
