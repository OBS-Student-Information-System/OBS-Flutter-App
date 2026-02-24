// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PersonalInfoModel _$PersonalInfoModelFromJson(Map<String, dynamic> json) {
  return _PersonalInfoModel.fromJson(json);
}

/// @nodoc
mixin _$PersonalInfoModel {
  @JsonKey(name: 'contact')
  ContactInfo get contact => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  AddressData get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'financial')
  FinancialInfo get financial => throw _privateConstructorUsedError;
  @JsonKey(name: 'fetched_at')
  String get fetchedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInfoModelCopyWith<PersonalInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInfoModelCopyWith<$Res> {
  factory $PersonalInfoModelCopyWith(
          PersonalInfoModel value, $Res Function(PersonalInfoModel) then) =
      _$PersonalInfoModelCopyWithImpl<$Res, PersonalInfoModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'contact') ContactInfo contact,
      @JsonKey(name: 'address') AddressData address,
      @JsonKey(name: 'financial') FinancialInfo financial,
      @JsonKey(name: 'fetched_at') String fetchedAt});

  $ContactInfoCopyWith<$Res> get contact;
  $AddressDataCopyWith<$Res> get address;
  $FinancialInfoCopyWith<$Res> get financial;
}

/// @nodoc
class _$PersonalInfoModelCopyWithImpl<$Res, $Val extends PersonalInfoModel>
    implements $PersonalInfoModelCopyWith<$Res> {
  _$PersonalInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contact = null,
    Object? address = null,
    Object? financial = null,
    Object? fetchedAt = null,
  }) {
    return _then(_value.copyWith(
      contact: null == contact
          ? _value.contact
          : contact // ignore: cast_nullable_to_non_nullable
              as ContactInfo,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as AddressData,
      financial: null == financial
          ? _value.financial
          : financial // ignore: cast_nullable_to_non_nullable
              as FinancialInfo,
      fetchedAt: null == fetchedAt
          ? _value.fetchedAt
          : fetchedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ContactInfoCopyWith<$Res> get contact {
    return $ContactInfoCopyWith<$Res>(_value.contact, (value) {
      return _then(_value.copyWith(contact: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AddressDataCopyWith<$Res> get address {
    return $AddressDataCopyWith<$Res>(_value.address, (value) {
      return _then(_value.copyWith(address: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $FinancialInfoCopyWith<$Res> get financial {
    return $FinancialInfoCopyWith<$Res>(_value.financial, (value) {
      return _then(_value.copyWith(financial: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PersonalInfoModelImplCopyWith<$Res>
    implements $PersonalInfoModelCopyWith<$Res> {
  factory _$$PersonalInfoModelImplCopyWith(_$PersonalInfoModelImpl value,
          $Res Function(_$PersonalInfoModelImpl) then) =
      __$$PersonalInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'contact') ContactInfo contact,
      @JsonKey(name: 'address') AddressData address,
      @JsonKey(name: 'financial') FinancialInfo financial,
      @JsonKey(name: 'fetched_at') String fetchedAt});

  @override
  $ContactInfoCopyWith<$Res> get contact;
  @override
  $AddressDataCopyWith<$Res> get address;
  @override
  $FinancialInfoCopyWith<$Res> get financial;
}

/// @nodoc
class __$$PersonalInfoModelImplCopyWithImpl<$Res>
    extends _$PersonalInfoModelCopyWithImpl<$Res, _$PersonalInfoModelImpl>
    implements _$$PersonalInfoModelImplCopyWith<$Res> {
  __$$PersonalInfoModelImplCopyWithImpl(_$PersonalInfoModelImpl _value,
      $Res Function(_$PersonalInfoModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contact = null,
    Object? address = null,
    Object? financial = null,
    Object? fetchedAt = null,
  }) {
    return _then(_$PersonalInfoModelImpl(
      contact: null == contact
          ? _value.contact
          : contact // ignore: cast_nullable_to_non_nullable
              as ContactInfo,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as AddressData,
      financial: null == financial
          ? _value.financial
          : financial // ignore: cast_nullable_to_non_nullable
              as FinancialInfo,
      fetchedAt: null == fetchedAt
          ? _value.fetchedAt
          : fetchedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInfoModelImpl implements _PersonalInfoModel {
  const _$PersonalInfoModelImpl(
      {@JsonKey(name: 'contact') required this.contact,
      @JsonKey(name: 'address') required this.address,
      @JsonKey(name: 'financial') required this.financial,
      @JsonKey(name: 'fetched_at') required this.fetchedAt});

  factory _$PersonalInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PersonalInfoModelImplFromJson(json);

  @override
  @JsonKey(name: 'contact')
  final ContactInfo contact;
  @override
  @JsonKey(name: 'address')
  final AddressData address;
  @override
  @JsonKey(name: 'financial')
  final FinancialInfo financial;
  @override
  @JsonKey(name: 'fetched_at')
  final String fetchedAt;

  @override
  String toString() {
    return 'PersonalInfoModel(contact: $contact, address: $address, financial: $financial, fetchedAt: $fetchedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInfoModelImpl &&
            (identical(other.contact, contact) || other.contact == contact) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.financial, financial) ||
                other.financial == financial) &&
            (identical(other.fetchedAt, fetchedAt) ||
                other.fetchedAt == fetchedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, contact, address, financial, fetchedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInfoModelImplCopyWith<_$PersonalInfoModelImpl> get copyWith =>
      __$$PersonalInfoModelImplCopyWithImpl<_$PersonalInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInfoModelImplToJson(
      this,
    );
  }
}

abstract class _PersonalInfoModel implements PersonalInfoModel {
  const factory _PersonalInfoModel(
          {@JsonKey(name: 'contact') required final ContactInfo contact,
          @JsonKey(name: 'address') required final AddressData address,
          @JsonKey(name: 'financial') required final FinancialInfo financial,
          @JsonKey(name: 'fetched_at') required final String fetchedAt}) =
      _$PersonalInfoModelImpl;

  factory _PersonalInfoModel.fromJson(Map<String, dynamic> json) =
      _$PersonalInfoModelImpl.fromJson;

  @override
  @JsonKey(name: 'contact')
  ContactInfo get contact;
  @override
  @JsonKey(name: 'address')
  AddressData get address;
  @override
  @JsonKey(name: 'financial')
  FinancialInfo get financial;
  @override
  @JsonKey(name: 'fetched_at')
  String get fetchedAt;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInfoModelImplCopyWith<_$PersonalInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContactInfo _$ContactInfoFromJson(Map<String, dynamic> json) {
  return _ContactInfo.fromJson(json);
}

/// @nodoc
mixin _$ContactInfo {
  @JsonKey(name: 'phone1')
  String get phone1 => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone2')
  String get phone2 => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone3')
  String get phone3 => throw _privateConstructorUsedError;
  @JsonKey(name: 'email1')
  String get email1 => throw _privateConstructorUsedError;
  @JsonKey(name: 'email2')
  String get email2 => throw _privateConstructorUsedError;
  @JsonKey(name: 'web')
  String get web => throw _privateConstructorUsedError;
  @JsonKey(name: 'social_media')
  String get socialMedia => throw _privateConstructorUsedError;
  @JsonKey(name: 'orcid')
  String get orcid => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ContactInfoCopyWith<ContactInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContactInfoCopyWith<$Res> {
  factory $ContactInfoCopyWith(
          ContactInfo value, $Res Function(ContactInfo) then) =
      _$ContactInfoCopyWithImpl<$Res, ContactInfo>;
  @useResult
  $Res call(
      {@JsonKey(name: 'phone1') String phone1,
      @JsonKey(name: 'phone2') String phone2,
      @JsonKey(name: 'phone3') String phone3,
      @JsonKey(name: 'email1') String email1,
      @JsonKey(name: 'email2') String email2,
      @JsonKey(name: 'web') String web,
      @JsonKey(name: 'social_media') String socialMedia,
      @JsonKey(name: 'orcid') String orcid});
}

/// @nodoc
class _$ContactInfoCopyWithImpl<$Res, $Val extends ContactInfo>
    implements $ContactInfoCopyWith<$Res> {
  _$ContactInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone1 = null,
    Object? phone2 = null,
    Object? phone3 = null,
    Object? email1 = null,
    Object? email2 = null,
    Object? web = null,
    Object? socialMedia = null,
    Object? orcid = null,
  }) {
    return _then(_value.copyWith(
      phone1: null == phone1
          ? _value.phone1
          : phone1 // ignore: cast_nullable_to_non_nullable
              as String,
      phone2: null == phone2
          ? _value.phone2
          : phone2 // ignore: cast_nullable_to_non_nullable
              as String,
      phone3: null == phone3
          ? _value.phone3
          : phone3 // ignore: cast_nullable_to_non_nullable
              as String,
      email1: null == email1
          ? _value.email1
          : email1 // ignore: cast_nullable_to_non_nullable
              as String,
      email2: null == email2
          ? _value.email2
          : email2 // ignore: cast_nullable_to_non_nullable
              as String,
      web: null == web
          ? _value.web
          : web // ignore: cast_nullable_to_non_nullable
              as String,
      socialMedia: null == socialMedia
          ? _value.socialMedia
          : socialMedia // ignore: cast_nullable_to_non_nullable
              as String,
      orcid: null == orcid
          ? _value.orcid
          : orcid // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ContactInfoImplCopyWith<$Res>
    implements $ContactInfoCopyWith<$Res> {
  factory _$$ContactInfoImplCopyWith(
          _$ContactInfoImpl value, $Res Function(_$ContactInfoImpl) then) =
      __$$ContactInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'phone1') String phone1,
      @JsonKey(name: 'phone2') String phone2,
      @JsonKey(name: 'phone3') String phone3,
      @JsonKey(name: 'email1') String email1,
      @JsonKey(name: 'email2') String email2,
      @JsonKey(name: 'web') String web,
      @JsonKey(name: 'social_media') String socialMedia,
      @JsonKey(name: 'orcid') String orcid});
}

/// @nodoc
class __$$ContactInfoImplCopyWithImpl<$Res>
    extends _$ContactInfoCopyWithImpl<$Res, _$ContactInfoImpl>
    implements _$$ContactInfoImplCopyWith<$Res> {
  __$$ContactInfoImplCopyWithImpl(
      _$ContactInfoImpl _value, $Res Function(_$ContactInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone1 = null,
    Object? phone2 = null,
    Object? phone3 = null,
    Object? email1 = null,
    Object? email2 = null,
    Object? web = null,
    Object? socialMedia = null,
    Object? orcid = null,
  }) {
    return _then(_$ContactInfoImpl(
      phone1: null == phone1
          ? _value.phone1
          : phone1 // ignore: cast_nullable_to_non_nullable
              as String,
      phone2: null == phone2
          ? _value.phone2
          : phone2 // ignore: cast_nullable_to_non_nullable
              as String,
      phone3: null == phone3
          ? _value.phone3
          : phone3 // ignore: cast_nullable_to_non_nullable
              as String,
      email1: null == email1
          ? _value.email1
          : email1 // ignore: cast_nullable_to_non_nullable
              as String,
      email2: null == email2
          ? _value.email2
          : email2 // ignore: cast_nullable_to_non_nullable
              as String,
      web: null == web
          ? _value.web
          : web // ignore: cast_nullable_to_non_nullable
              as String,
      socialMedia: null == socialMedia
          ? _value.socialMedia
          : socialMedia // ignore: cast_nullable_to_non_nullable
              as String,
      orcid: null == orcid
          ? _value.orcid
          : orcid // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContactInfoImpl implements _ContactInfo {
  const _$ContactInfoImpl(
      {@JsonKey(name: 'phone1') this.phone1 = '',
      @JsonKey(name: 'phone2') this.phone2 = '',
      @JsonKey(name: 'phone3') this.phone3 = '',
      @JsonKey(name: 'email1') this.email1 = '',
      @JsonKey(name: 'email2') this.email2 = '',
      @JsonKey(name: 'web') this.web = '',
      @JsonKey(name: 'social_media') this.socialMedia = '',
      @JsonKey(name: 'orcid') this.orcid = ''});

  factory _$ContactInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContactInfoImplFromJson(json);

  @override
  @JsonKey(name: 'phone1')
  final String phone1;
  @override
  @JsonKey(name: 'phone2')
  final String phone2;
  @override
  @JsonKey(name: 'phone3')
  final String phone3;
  @override
  @JsonKey(name: 'email1')
  final String email1;
  @override
  @JsonKey(name: 'email2')
  final String email2;
  @override
  @JsonKey(name: 'web')
  final String web;
  @override
  @JsonKey(name: 'social_media')
  final String socialMedia;
  @override
  @JsonKey(name: 'orcid')
  final String orcid;

  @override
  String toString() {
    return 'ContactInfo(phone1: $phone1, phone2: $phone2, phone3: $phone3, email1: $email1, email2: $email2, web: $web, socialMedia: $socialMedia, orcid: $orcid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContactInfoImpl &&
            (identical(other.phone1, phone1) || other.phone1 == phone1) &&
            (identical(other.phone2, phone2) || other.phone2 == phone2) &&
            (identical(other.phone3, phone3) || other.phone3 == phone3) &&
            (identical(other.email1, email1) || other.email1 == email1) &&
            (identical(other.email2, email2) || other.email2 == email2) &&
            (identical(other.web, web) || other.web == web) &&
            (identical(other.socialMedia, socialMedia) ||
                other.socialMedia == socialMedia) &&
            (identical(other.orcid, orcid) || other.orcid == orcid));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone1, phone2, phone3, email1,
      email2, web, socialMedia, orcid);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContactInfoImplCopyWith<_$ContactInfoImpl> get copyWith =>
      __$$ContactInfoImplCopyWithImpl<_$ContactInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContactInfoImplToJson(
      this,
    );
  }
}

abstract class _ContactInfo implements ContactInfo {
  const factory _ContactInfo(
      {@JsonKey(name: 'phone1') final String phone1,
      @JsonKey(name: 'phone2') final String phone2,
      @JsonKey(name: 'phone3') final String phone3,
      @JsonKey(name: 'email1') final String email1,
      @JsonKey(name: 'email2') final String email2,
      @JsonKey(name: 'web') final String web,
      @JsonKey(name: 'social_media') final String socialMedia,
      @JsonKey(name: 'orcid') final String orcid}) = _$ContactInfoImpl;

  factory _ContactInfo.fromJson(Map<String, dynamic> json) =
      _$ContactInfoImpl.fromJson;

  @override
  @JsonKey(name: 'phone1')
  String get phone1;
  @override
  @JsonKey(name: 'phone2')
  String get phone2;
  @override
  @JsonKey(name: 'phone3')
  String get phone3;
  @override
  @JsonKey(name: 'email1')
  String get email1;
  @override
  @JsonKey(name: 'email2')
  String get email2;
  @override
  @JsonKey(name: 'web')
  String get web;
  @override
  @JsonKey(name: 'social_media')
  String get socialMedia;
  @override
  @JsonKey(name: 'orcid')
  String get orcid;
  @override
  @JsonKey(ignore: true)
  _$$ContactInfoImplCopyWith<_$ContactInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AddressData _$AddressDataFromJson(Map<String, dynamic> json) {
  return _AddressData.fromJson(json);
}

/// @nodoc
mixin _$AddressData {
  @JsonKey(name: 'family')
  AddressDetail get family => throw _privateConstructorUsedError;
  @JsonKey(name: 'residential')
  AddressDetail get residential => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddressDataCopyWith<AddressData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddressDataCopyWith<$Res> {
  factory $AddressDataCopyWith(
          AddressData value, $Res Function(AddressData) then) =
      _$AddressDataCopyWithImpl<$Res, AddressData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'family') AddressDetail family,
      @JsonKey(name: 'residential') AddressDetail residential});

  $AddressDetailCopyWith<$Res> get family;
  $AddressDetailCopyWith<$Res> get residential;
}

/// @nodoc
class _$AddressDataCopyWithImpl<$Res, $Val extends AddressData>
    implements $AddressDataCopyWith<$Res> {
  _$AddressDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? family = null,
    Object? residential = null,
  }) {
    return _then(_value.copyWith(
      family: null == family
          ? _value.family
          : family // ignore: cast_nullable_to_non_nullable
              as AddressDetail,
      residential: null == residential
          ? _value.residential
          : residential // ignore: cast_nullable_to_non_nullable
              as AddressDetail,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AddressDetailCopyWith<$Res> get family {
    return $AddressDetailCopyWith<$Res>(_value.family, (value) {
      return _then(_value.copyWith(family: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AddressDetailCopyWith<$Res> get residential {
    return $AddressDetailCopyWith<$Res>(_value.residential, (value) {
      return _then(_value.copyWith(residential: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AddressDataImplCopyWith<$Res>
    implements $AddressDataCopyWith<$Res> {
  factory _$$AddressDataImplCopyWith(
          _$AddressDataImpl value, $Res Function(_$AddressDataImpl) then) =
      __$$AddressDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'family') AddressDetail family,
      @JsonKey(name: 'residential') AddressDetail residential});

  @override
  $AddressDetailCopyWith<$Res> get family;
  @override
  $AddressDetailCopyWith<$Res> get residential;
}

/// @nodoc
class __$$AddressDataImplCopyWithImpl<$Res>
    extends _$AddressDataCopyWithImpl<$Res, _$AddressDataImpl>
    implements _$$AddressDataImplCopyWith<$Res> {
  __$$AddressDataImplCopyWithImpl(
      _$AddressDataImpl _value, $Res Function(_$AddressDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? family = null,
    Object? residential = null,
  }) {
    return _then(_$AddressDataImpl(
      family: null == family
          ? _value.family
          : family // ignore: cast_nullable_to_non_nullable
              as AddressDetail,
      residential: null == residential
          ? _value.residential
          : residential // ignore: cast_nullable_to_non_nullable
              as AddressDetail,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddressDataImpl implements _AddressData {
  const _$AddressDataImpl(
      {@JsonKey(name: 'family') required this.family,
      @JsonKey(name: 'residential') required this.residential});

  factory _$AddressDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddressDataImplFromJson(json);

  @override
  @JsonKey(name: 'family')
  final AddressDetail family;
  @override
  @JsonKey(name: 'residential')
  final AddressDetail residential;

  @override
  String toString() {
    return 'AddressData(family: $family, residential: $residential)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddressDataImpl &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.residential, residential) ||
                other.residential == residential));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, family, residential);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddressDataImplCopyWith<_$AddressDataImpl> get copyWith =>
      __$$AddressDataImplCopyWithImpl<_$AddressDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddressDataImplToJson(
      this,
    );
  }
}

abstract class _AddressData implements AddressData {
  const factory _AddressData(
      {@JsonKey(name: 'family') required final AddressDetail family,
      @JsonKey(name: 'residential')
      required final AddressDetail residential}) = _$AddressDataImpl;

  factory _AddressData.fromJson(Map<String, dynamic> json) =
      _$AddressDataImpl.fromJson;

  @override
  @JsonKey(name: 'family')
  AddressDetail get family;
  @override
  @JsonKey(name: 'residential')
  AddressDetail get residential;
  @override
  @JsonKey(ignore: true)
  _$$AddressDataImplCopyWith<_$AddressDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AddressDetail _$AddressDetailFromJson(Map<String, dynamic> json) {
  return _AddressDetail.fromJson(json);
}

/// @nodoc
mixin _$AddressDetail {
  @JsonKey(name: 'address')
  String get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'city')
  String get city => throw _privateConstructorUsedError;
  @JsonKey(name: 'district')
  String get district => throw _privateConstructorUsedError;
  @JsonKey(name: 'postal_code')
  String get postalCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone')
  String get phone => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddressDetailCopyWith<AddressDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddressDetailCopyWith<$Res> {
  factory $AddressDetailCopyWith(
          AddressDetail value, $Res Function(AddressDetail) then) =
      _$AddressDetailCopyWithImpl<$Res, AddressDetail>;
  @useResult
  $Res call(
      {@JsonKey(name: 'address') String address,
      @JsonKey(name: 'city') String city,
      @JsonKey(name: 'district') String district,
      @JsonKey(name: 'postal_code') String postalCode,
      @JsonKey(name: 'phone') String phone});
}

/// @nodoc
class _$AddressDetailCopyWithImpl<$Res, $Val extends AddressDetail>
    implements $AddressDetailCopyWith<$Res> {
  _$AddressDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? address = null,
    Object? city = null,
    Object? district = null,
    Object? postalCode = null,
    Object? phone = null,
  }) {
    return _then(_value.copyWith(
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      district: null == district
          ? _value.district
          : district // ignore: cast_nullable_to_non_nullable
              as String,
      postalCode: null == postalCode
          ? _value.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddressDetailImplCopyWith<$Res>
    implements $AddressDetailCopyWith<$Res> {
  factory _$$AddressDetailImplCopyWith(
          _$AddressDetailImpl value, $Res Function(_$AddressDetailImpl) then) =
      __$$AddressDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'address') String address,
      @JsonKey(name: 'city') String city,
      @JsonKey(name: 'district') String district,
      @JsonKey(name: 'postal_code') String postalCode,
      @JsonKey(name: 'phone') String phone});
}

/// @nodoc
class __$$AddressDetailImplCopyWithImpl<$Res>
    extends _$AddressDetailCopyWithImpl<$Res, _$AddressDetailImpl>
    implements _$$AddressDetailImplCopyWith<$Res> {
  __$$AddressDetailImplCopyWithImpl(
      _$AddressDetailImpl _value, $Res Function(_$AddressDetailImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? address = null,
    Object? city = null,
    Object? district = null,
    Object? postalCode = null,
    Object? phone = null,
  }) {
    return _then(_$AddressDetailImpl(
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      district: null == district
          ? _value.district
          : district // ignore: cast_nullable_to_non_nullable
              as String,
      postalCode: null == postalCode
          ? _value.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddressDetailImpl implements _AddressDetail {
  const _$AddressDetailImpl(
      {@JsonKey(name: 'address') this.address = '',
      @JsonKey(name: 'city') this.city = '',
      @JsonKey(name: 'district') this.district = '',
      @JsonKey(name: 'postal_code') this.postalCode = '',
      @JsonKey(name: 'phone') this.phone = ''});

  factory _$AddressDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddressDetailImplFromJson(json);

  @override
  @JsonKey(name: 'address')
  final String address;
  @override
  @JsonKey(name: 'city')
  final String city;
  @override
  @JsonKey(name: 'district')
  final String district;
  @override
  @JsonKey(name: 'postal_code')
  final String postalCode;
  @override
  @JsonKey(name: 'phone')
  final String phone;

  @override
  String toString() {
    return 'AddressDetail(address: $address, city: $city, district: $district, postalCode: $postalCode, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddressDetailImpl &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.district, district) ||
                other.district == district) &&
            (identical(other.postalCode, postalCode) ||
                other.postalCode == postalCode) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, address, city, district, postalCode, phone);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddressDetailImplCopyWith<_$AddressDetailImpl> get copyWith =>
      __$$AddressDetailImplCopyWithImpl<_$AddressDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddressDetailImplToJson(
      this,
    );
  }
}

abstract class _AddressDetail implements AddressDetail {
  const factory _AddressDetail(
      {@JsonKey(name: 'address') final String address,
      @JsonKey(name: 'city') final String city,
      @JsonKey(name: 'district') final String district,
      @JsonKey(name: 'postal_code') final String postalCode,
      @JsonKey(name: 'phone') final String phone}) = _$AddressDetailImpl;

  factory _AddressDetail.fromJson(Map<String, dynamic> json) =
      _$AddressDetailImpl.fromJson;

  @override
  @JsonKey(name: 'address')
  String get address;
  @override
  @JsonKey(name: 'city')
  String get city;
  @override
  @JsonKey(name: 'district')
  String get district;
  @override
  @JsonKey(name: 'postal_code')
  String get postalCode;
  @override
  @JsonKey(name: 'phone')
  String get phone;
  @override
  @JsonKey(ignore: true)
  _$$AddressDetailImplCopyWith<_$AddressDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinancialInfo _$FinancialInfoFromJson(Map<String, dynamic> json) {
  return _FinancialInfo.fromJson(json);
}

/// @nodoc
mixin _$FinancialInfo {
  @JsonKey(name: 'bank_name')
  String get bankName => throw _privateConstructorUsedError;
  @JsonKey(name: 'branch_name')
  String get branchName => throw _privateConstructorUsedError;
  @JsonKey(name: 'branch_code')
  String get branchCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_number')
  String get accountNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'iban')
  String get iban => throw _privateConstructorUsedError;
  @JsonKey(name: 'account_holder')
  String get accountHolder => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FinancialInfoCopyWith<FinancialInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialInfoCopyWith<$Res> {
  factory $FinancialInfoCopyWith(
          FinancialInfo value, $Res Function(FinancialInfo) then) =
      _$FinancialInfoCopyWithImpl<$Res, FinancialInfo>;
  @useResult
  $Res call(
      {@JsonKey(name: 'bank_name') String bankName,
      @JsonKey(name: 'branch_name') String branchName,
      @JsonKey(name: 'branch_code') String branchCode,
      @JsonKey(name: 'account_number') String accountNumber,
      @JsonKey(name: 'iban') String iban,
      @JsonKey(name: 'account_holder') String accountHolder});
}

/// @nodoc
class _$FinancialInfoCopyWithImpl<$Res, $Val extends FinancialInfo>
    implements $FinancialInfoCopyWith<$Res> {
  _$FinancialInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bankName = null,
    Object? branchName = null,
    Object? branchCode = null,
    Object? accountNumber = null,
    Object? iban = null,
    Object? accountHolder = null,
  }) {
    return _then(_value.copyWith(
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      branchName: null == branchName
          ? _value.branchName
          : branchName // ignore: cast_nullable_to_non_nullable
              as String,
      branchCode: null == branchCode
          ? _value.branchCode
          : branchCode // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      iban: null == iban
          ? _value.iban
          : iban // ignore: cast_nullable_to_non_nullable
              as String,
      accountHolder: null == accountHolder
          ? _value.accountHolder
          : accountHolder // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FinancialInfoImplCopyWith<$Res>
    implements $FinancialInfoCopyWith<$Res> {
  factory _$$FinancialInfoImplCopyWith(
          _$FinancialInfoImpl value, $Res Function(_$FinancialInfoImpl) then) =
      __$$FinancialInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'bank_name') String bankName,
      @JsonKey(name: 'branch_name') String branchName,
      @JsonKey(name: 'branch_code') String branchCode,
      @JsonKey(name: 'account_number') String accountNumber,
      @JsonKey(name: 'iban') String iban,
      @JsonKey(name: 'account_holder') String accountHolder});
}

/// @nodoc
class __$$FinancialInfoImplCopyWithImpl<$Res>
    extends _$FinancialInfoCopyWithImpl<$Res, _$FinancialInfoImpl>
    implements _$$FinancialInfoImplCopyWith<$Res> {
  __$$FinancialInfoImplCopyWithImpl(
      _$FinancialInfoImpl _value, $Res Function(_$FinancialInfoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bankName = null,
    Object? branchName = null,
    Object? branchCode = null,
    Object? accountNumber = null,
    Object? iban = null,
    Object? accountHolder = null,
  }) {
    return _then(_$FinancialInfoImpl(
      bankName: null == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String,
      branchName: null == branchName
          ? _value.branchName
          : branchName // ignore: cast_nullable_to_non_nullable
              as String,
      branchCode: null == branchCode
          ? _value.branchCode
          : branchCode // ignore: cast_nullable_to_non_nullable
              as String,
      accountNumber: null == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String,
      iban: null == iban
          ? _value.iban
          : iban // ignore: cast_nullable_to_non_nullable
              as String,
      accountHolder: null == accountHolder
          ? _value.accountHolder
          : accountHolder // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialInfoImpl implements _FinancialInfo {
  const _$FinancialInfoImpl(
      {@JsonKey(name: 'bank_name') this.bankName = '',
      @JsonKey(name: 'branch_name') this.branchName = '',
      @JsonKey(name: 'branch_code') this.branchCode = '',
      @JsonKey(name: 'account_number') this.accountNumber = '',
      @JsonKey(name: 'iban') this.iban = '',
      @JsonKey(name: 'account_holder') this.accountHolder = ''});

  factory _$FinancialInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialInfoImplFromJson(json);

  @override
  @JsonKey(name: 'bank_name')
  final String bankName;
  @override
  @JsonKey(name: 'branch_name')
  final String branchName;
  @override
  @JsonKey(name: 'branch_code')
  final String branchCode;
  @override
  @JsonKey(name: 'account_number')
  final String accountNumber;
  @override
  @JsonKey(name: 'iban')
  final String iban;
  @override
  @JsonKey(name: 'account_holder')
  final String accountHolder;

  @override
  String toString() {
    return 'FinancialInfo(bankName: $bankName, branchName: $branchName, branchCode: $branchCode, accountNumber: $accountNumber, iban: $iban, accountHolder: $accountHolder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialInfoImpl &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.branchName, branchName) ||
                other.branchName == branchName) &&
            (identical(other.branchCode, branchCode) ||
                other.branchCode == branchCode) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber) &&
            (identical(other.iban, iban) || other.iban == iban) &&
            (identical(other.accountHolder, accountHolder) ||
                other.accountHolder == accountHolder));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, bankName, branchName, branchCode,
      accountNumber, iban, accountHolder);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialInfoImplCopyWith<_$FinancialInfoImpl> get copyWith =>
      __$$FinancialInfoImplCopyWithImpl<_$FinancialInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialInfoImplToJson(
      this,
    );
  }
}

abstract class _FinancialInfo implements FinancialInfo {
  const factory _FinancialInfo(
          {@JsonKey(name: 'bank_name') final String bankName,
          @JsonKey(name: 'branch_name') final String branchName,
          @JsonKey(name: 'branch_code') final String branchCode,
          @JsonKey(name: 'account_number') final String accountNumber,
          @JsonKey(name: 'iban') final String iban,
          @JsonKey(name: 'account_holder') final String accountHolder}) =
      _$FinancialInfoImpl;

  factory _FinancialInfo.fromJson(Map<String, dynamic> json) =
      _$FinancialInfoImpl.fromJson;

  @override
  @JsonKey(name: 'bank_name')
  String get bankName;
  @override
  @JsonKey(name: 'branch_name')
  String get branchName;
  @override
  @JsonKey(name: 'branch_code')
  String get branchCode;
  @override
  @JsonKey(name: 'account_number')
  String get accountNumber;
  @override
  @JsonKey(name: 'iban')
  String get iban;
  @override
  @JsonKey(name: 'account_holder')
  String get accountHolder;
  @override
  @JsonKey(ignore: true)
  _$$FinancialInfoImplCopyWith<_$FinancialInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
