// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CalendarDtoImpl _$$CalendarDtoImplFromJson(Map<String, dynamic> json) =>
    _$CalendarDtoImpl(
      name: json['name'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
    );

Map<String, dynamic> _$$CalendarDtoImplToJson(_$CalendarDtoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
    };
