// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PersonalInfoModelImpl _$$PersonalInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalInfoModelImpl(
      contact: ContactInfo.fromJson(json['contact'] as Map<String, dynamic>),
      address: AddressData.fromJson(json['address'] as Map<String, dynamic>),
      financial:
          FinancialInfo.fromJson(json['financial'] as Map<String, dynamic>),
      fetchedAt: json['fetched_at'] as String,
    );

Map<String, dynamic> _$$PersonalInfoModelImplToJson(
        _$PersonalInfoModelImpl instance) =>
    <String, dynamic>{
      'contact': instance.contact,
      'address': instance.address,
      'financial': instance.financial,
      'fetched_at': instance.fetchedAt,
    };

_$ContactInfoImpl _$$ContactInfoImplFromJson(Map<String, dynamic> json) =>
    _$ContactInfoImpl(
      phone1: json['phone1'] as String? ?? '',
      phone2: json['phone2'] as String? ?? '',
      phone3: json['phone3'] as String? ?? '',
      email1: json['email1'] as String? ?? '',
      email2: json['email2'] as String? ?? '',
      web: json['web'] as String? ?? '',
      socialMedia: json['social_media'] as String? ?? '',
      orcid: json['orcid'] as String? ?? '',
    );

Map<String, dynamic> _$$ContactInfoImplToJson(_$ContactInfoImpl instance) =>
    <String, dynamic>{
      'phone1': instance.phone1,
      'phone2': instance.phone2,
      'phone3': instance.phone3,
      'email1': instance.email1,
      'email2': instance.email2,
      'web': instance.web,
      'social_media': instance.socialMedia,
      'orcid': instance.orcid,
    };

_$AddressDataImpl _$$AddressDataImplFromJson(Map<String, dynamic> json) =>
    _$AddressDataImpl(
      family: AddressDetail.fromJson(json['family'] as Map<String, dynamic>),
      residential:
          AddressDetail.fromJson(json['residential'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AddressDataImplToJson(_$AddressDataImpl instance) =>
    <String, dynamic>{
      'family': instance.family,
      'residential': instance.residential,
    };

_$AddressDetailImpl _$$AddressDetailImplFromJson(Map<String, dynamic> json) =>
    _$AddressDetailImpl(
      address: json['address'] as String? ?? '',
      city: json['city'] as String? ?? '',
      district: json['district'] as String? ?? '',
      postalCode: json['postal_code'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
    );

Map<String, dynamic> _$$AddressDetailImplToJson(_$AddressDetailImpl instance) =>
    <String, dynamic>{
      'address': instance.address,
      'city': instance.city,
      'district': instance.district,
      'postal_code': instance.postalCode,
      'phone': instance.phone,
    };

_$FinancialInfoImpl _$$FinancialInfoImplFromJson(Map<String, dynamic> json) =>
    _$FinancialInfoImpl(
      bankName: json['bank_name'] as String? ?? '',
      branchName: json['branch_name'] as String? ?? '',
      branchCode: json['branch_code'] as String? ?? '',
      accountNumber: json['account_number'] as String? ?? '',
      iban: json['iban'] as String? ?? '',
      accountHolder: json['account_holder'] as String? ?? '',
    );

Map<String, dynamic> _$$FinancialInfoImplToJson(_$FinancialInfoImpl instance) =>
    <String, dynamic>{
      'bank_name': instance.bankName,
      'branch_name': instance.branchName,
      'branch_code': instance.branchCode,
      'account_number': instance.accountNumber,
      'iban': instance.iban,
      'account_holder': instance.accountHolder,
    };
