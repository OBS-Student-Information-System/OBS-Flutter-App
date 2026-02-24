// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_manual_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserManual _$UserManualFromJson(Map<String, dynamic> json) {
  return _UserManual.fromJson(json);
}

/// @nodoc
mixin _$UserManual {
  @JsonKey(name: 'pdf_base64')
  String get pdfBase64 => throw _privateConstructorUsedError;
  @JsonKey(name: 'size_bytes')
  int get sizeBytes => throw _privateConstructorUsedError;
  @JsonKey(name: 'fetched_at')
  String get fetchedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserManualCopyWith<UserManual> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserManualCopyWith<$Res> {
  factory $UserManualCopyWith(
          UserManual value, $Res Function(UserManual) then) =
      _$UserManualCopyWithImpl<$Res, UserManual>;
  @useResult
  $Res call(
      {@JsonKey(name: 'pdf_base64') String pdfBase64,
      @JsonKey(name: 'size_bytes') int sizeBytes,
      @JsonKey(name: 'fetched_at') String fetchedAt});
}

/// @nodoc
class _$UserManualCopyWithImpl<$Res, $Val extends UserManual>
    implements $UserManualCopyWith<$Res> {
  _$UserManualCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pdfBase64 = null,
    Object? sizeBytes = null,
    Object? fetchedAt = null,
  }) {
    return _then(_value.copyWith(
      pdfBase64: null == pdfBase64
          ? _value.pdfBase64
          : pdfBase64 // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: null == sizeBytes
          ? _value.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
      fetchedAt: null == fetchedAt
          ? _value.fetchedAt
          : fetchedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserManualImplCopyWith<$Res>
    implements $UserManualCopyWith<$Res> {
  factory _$$UserManualImplCopyWith(
          _$UserManualImpl value, $Res Function(_$UserManualImpl) then) =
      __$$UserManualImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pdf_base64') String pdfBase64,
      @JsonKey(name: 'size_bytes') int sizeBytes,
      @JsonKey(name: 'fetched_at') String fetchedAt});
}

/// @nodoc
class __$$UserManualImplCopyWithImpl<$Res>
    extends _$UserManualCopyWithImpl<$Res, _$UserManualImpl>
    implements _$$UserManualImplCopyWith<$Res> {
  __$$UserManualImplCopyWithImpl(
      _$UserManualImpl _value, $Res Function(_$UserManualImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pdfBase64 = null,
    Object? sizeBytes = null,
    Object? fetchedAt = null,
  }) {
    return _then(_$UserManualImpl(
      pdfBase64: null == pdfBase64
          ? _value.pdfBase64
          : pdfBase64 // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: null == sizeBytes
          ? _value.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
      fetchedAt: null == fetchedAt
          ? _value.fetchedAt
          : fetchedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserManualImpl implements _UserManual {
  const _$UserManualImpl(
      {@JsonKey(name: 'pdf_base64') required this.pdfBase64,
      @JsonKey(name: 'size_bytes') required this.sizeBytes,
      @JsonKey(name: 'fetched_at') required this.fetchedAt});

  factory _$UserManualImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserManualImplFromJson(json);

  @override
  @JsonKey(name: 'pdf_base64')
  final String pdfBase64;
  @override
  @JsonKey(name: 'size_bytes')
  final int sizeBytes;
  @override
  @JsonKey(name: 'fetched_at')
  final String fetchedAt;

  @override
  String toString() {
    return 'UserManual(pdfBase64: $pdfBase64, sizeBytes: $sizeBytes, fetchedAt: $fetchedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserManualImpl &&
            (identical(other.pdfBase64, pdfBase64) ||
                other.pdfBase64 == pdfBase64) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes) &&
            (identical(other.fetchedAt, fetchedAt) ||
                other.fetchedAt == fetchedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, pdfBase64, sizeBytes, fetchedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserManualImplCopyWith<_$UserManualImpl> get copyWith =>
      __$$UserManualImplCopyWithImpl<_$UserManualImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserManualImplToJson(
      this,
    );
  }
}

abstract class _UserManual implements UserManual {
  const factory _UserManual(
          {@JsonKey(name: 'pdf_base64') required final String pdfBase64,
          @JsonKey(name: 'size_bytes') required final int sizeBytes,
          @JsonKey(name: 'fetched_at') required final String fetchedAt}) =
      _$UserManualImpl;

  factory _UserManual.fromJson(Map<String, dynamic> json) =
      _$UserManualImpl.fromJson;

  @override
  @JsonKey(name: 'pdf_base64')
  String get pdfBase64;
  @override
  @JsonKey(name: 'size_bytes')
  int get sizeBytes;
  @override
  @JsonKey(name: 'fetched_at')
  String get fetchedAt;
  @override
  @JsonKey(ignore: true)
  _$$UserManualImplCopyWith<_$UserManualImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
