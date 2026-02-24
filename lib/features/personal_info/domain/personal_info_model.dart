import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_info_model.freezed.dart';
part 'personal_info_model.g.dart';

@freezed
class PersonalInfoModel with _$PersonalInfoModel {
  const factory PersonalInfoModel({
    @JsonKey(name: 'contact') required ContactInfo contact,
    @JsonKey(name: 'address') required AddressData address,
    @JsonKey(name: 'financial') required FinancialInfo financial,
    @JsonKey(name: 'fetched_at') required String fetchedAt,
  }) = _PersonalInfoModel;

  factory PersonalInfoModel.fromJson(Map<String, dynamic> json) =>
      _$PersonalInfoModelFromJson(json);
}

@freezed
class ContactInfo with _$ContactInfo {
  const factory ContactInfo({
    @JsonKey(name: 'phone1') @Default('') String phone1,
    @JsonKey(name: 'phone2') @Default('') String phone2,
    @JsonKey(name: 'phone3') @Default('') String phone3,
    @JsonKey(name: 'email1') @Default('') String email1,
    @JsonKey(name: 'email2') @Default('') String email2,
    @JsonKey(name: 'web') @Default('') String web,
    @JsonKey(name: 'social_media') @Default('') String socialMedia,
    @JsonKey(name: 'orcid') @Default('') String orcid,
  }) = _ContactInfo;

  factory ContactInfo.fromJson(Map<String, dynamic> json) =>
      _$ContactInfoFromJson(json);
}

@freezed
class AddressData with _$AddressData {
  const factory AddressData({
    @JsonKey(name: 'family') required AddressDetail family,
    @JsonKey(name: 'residential') required AddressDetail residential,
  }) = _AddressData;

  factory AddressData.fromJson(Map<String, dynamic> json) =>
      _$AddressDataFromJson(json);
}

@freezed
class AddressDetail with _$AddressDetail {
  const factory AddressDetail({
    @JsonKey(name: 'address') @Default('') String address,
    @JsonKey(name: 'city') @Default('') String city,
    @JsonKey(name: 'district') @Default('') String district,
    @JsonKey(name: 'postal_code') @Default('') String postalCode,
    @JsonKey(name: 'phone') @Default('') String phone,
  }) = _AddressDetail;

  factory AddressDetail.fromJson(Map<String, dynamic> json) =>
      _$AddressDetailFromJson(json);
}

@freezed
class FinancialInfo with _$FinancialInfo {
  const factory FinancialInfo({
    @JsonKey(name: 'bank_name') @Default('') String bankName,
    @JsonKey(name: 'branch_name') @Default('') String branchName,
    @JsonKey(name: 'branch_code') @Default('') String branchCode,
    @JsonKey(name: 'account_number') @Default('') String accountNumber,
    @JsonKey(name: 'iban') @Default('') String iban,
    @JsonKey(name: 'account_holder') @Default('') String accountHolder,
  }) = _FinancialInfo;

  factory FinancialInfo.fromJson(Map<String, dynamic> json) =>
      _$FinancialInfoFromJson(json);
}
