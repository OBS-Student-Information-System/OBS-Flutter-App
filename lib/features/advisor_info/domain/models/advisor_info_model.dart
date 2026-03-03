import 'package:freezed_annotation/freezed_annotation.dart';

import '../entities/advisor_info_entity.dart';

part 'advisor_info_model.freezed.dart';
part 'advisor_info_model.g.dart';

@freezed
class AdvisorInfoDto with _$AdvisorInfoDto {
  const factory AdvisorInfoDto({
    @JsonKey(name: 'adi_soyadi') @Default('') String adiSoyadi,
    @JsonKey(name: 'fakulte') @Default('') String fakulte,
    @JsonKey(name: 'bolum') @Default('') String bolum,
    @JsonKey(name: 'program') @Default('') String program,
    @JsonKey(name: 'telefon') @Default('') String telefon,
    @JsonKey(name: 'eposta') @Default('') String eposta,
    @JsonKey(name: 'foto_url') @Default('') String fotoUrl,
  }) = _AdvisorInfoDto;

  factory AdvisorInfoDto.fromJson(Map<String, dynamic> json) =>
      _$AdvisorInfoDtoFromJson(json);
}

extension AdvisorInfoDtoMapper on AdvisorInfoDto {
  AdvisorInfoEntity toEntity() => AdvisorInfoEntity(
        adiSoyadi: adiSoyadi,
        fakulte: fakulte,
        bolum: bolum,
        program: program,
        telefon: telefon,
        eposta: eposta,
        fotoUrl: fotoUrl,
      );
}
