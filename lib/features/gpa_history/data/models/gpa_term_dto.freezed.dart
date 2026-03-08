// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gpa_term_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GpaTermDto _$GpaTermDtoFromJson(Map<String, dynamic> json) {
  return _GpaTermDto.fromJson(json);
}

/// @nodoc
mixin _$GpaTermDto {
  @JsonKey(name: 'term_name')
  String get termName => throw _privateConstructorUsedError;
  @JsonKey(name: 'yano')
  double get yano => throw _privateConstructorUsedError;
  @JsonKey(name: 'agno')
  double get agno => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_credits')
  int get totalCredits => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_ects')
  int get totalEcts => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_courses')
  int get totalCourses => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GpaTermDtoCopyWith<GpaTermDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GpaTermDtoCopyWith<$Res> {
  factory $GpaTermDtoCopyWith(
          GpaTermDto value, $Res Function(GpaTermDto) then) =
      _$GpaTermDtoCopyWithImpl<$Res, GpaTermDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'term_name') String termName,
      @JsonKey(name: 'yano') double yano,
      @JsonKey(name: 'agno') double agno,
      @JsonKey(name: 'total_credits') int totalCredits,
      @JsonKey(name: 'total_ects') int totalEcts,
      @JsonKey(name: 'total_courses') int totalCourses});
}

/// @nodoc
class _$GpaTermDtoCopyWithImpl<$Res, $Val extends GpaTermDto>
    implements $GpaTermDtoCopyWith<$Res> {
  _$GpaTermDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? termName = null,
    Object? yano = null,
    Object? agno = null,
    Object? totalCredits = null,
    Object? totalEcts = null,
    Object? totalCourses = null,
  }) {
    return _then(_value.copyWith(
      termName: null == termName
          ? _value.termName
          : termName // ignore: cast_nullable_to_non_nullable
              as String,
      yano: null == yano
          ? _value.yano
          : yano // ignore: cast_nullable_to_non_nullable
              as double,
      agno: null == agno
          ? _value.agno
          : agno // ignore: cast_nullable_to_non_nullable
              as double,
      totalCredits: null == totalCredits
          ? _value.totalCredits
          : totalCredits // ignore: cast_nullable_to_non_nullable
              as int,
      totalEcts: null == totalEcts
          ? _value.totalEcts
          : totalEcts // ignore: cast_nullable_to_non_nullable
              as int,
      totalCourses: null == totalCourses
          ? _value.totalCourses
          : totalCourses // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GpaTermDtoImplCopyWith<$Res>
    implements $GpaTermDtoCopyWith<$Res> {
  factory _$$GpaTermDtoImplCopyWith(
          _$GpaTermDtoImpl value, $Res Function(_$GpaTermDtoImpl) then) =
      __$$GpaTermDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'term_name') String termName,
      @JsonKey(name: 'yano') double yano,
      @JsonKey(name: 'agno') double agno,
      @JsonKey(name: 'total_credits') int totalCredits,
      @JsonKey(name: 'total_ects') int totalEcts,
      @JsonKey(name: 'total_courses') int totalCourses});
}

/// @nodoc
class __$$GpaTermDtoImplCopyWithImpl<$Res>
    extends _$GpaTermDtoCopyWithImpl<$Res, _$GpaTermDtoImpl>
    implements _$$GpaTermDtoImplCopyWith<$Res> {
  __$$GpaTermDtoImplCopyWithImpl(
      _$GpaTermDtoImpl _value, $Res Function(_$GpaTermDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? termName = null,
    Object? yano = null,
    Object? agno = null,
    Object? totalCredits = null,
    Object? totalEcts = null,
    Object? totalCourses = null,
  }) {
    return _then(_$GpaTermDtoImpl(
      termName: null == termName
          ? _value.termName
          : termName // ignore: cast_nullable_to_non_nullable
              as String,
      yano: null == yano
          ? _value.yano
          : yano // ignore: cast_nullable_to_non_nullable
              as double,
      agno: null == agno
          ? _value.agno
          : agno // ignore: cast_nullable_to_non_nullable
              as double,
      totalCredits: null == totalCredits
          ? _value.totalCredits
          : totalCredits // ignore: cast_nullable_to_non_nullable
              as int,
      totalEcts: null == totalEcts
          ? _value.totalEcts
          : totalEcts // ignore: cast_nullable_to_non_nullable
              as int,
      totalCourses: null == totalCourses
          ? _value.totalCourses
          : totalCourses // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GpaTermDtoImpl implements _GpaTermDto {
  const _$GpaTermDtoImpl(
      {@JsonKey(name: 'term_name') required this.termName,
      @JsonKey(name: 'yano') required this.yano,
      @JsonKey(name: 'agno') required this.agno,
      @JsonKey(name: 'total_credits') required this.totalCredits,
      @JsonKey(name: 'total_ects') required this.totalEcts,
      @JsonKey(name: 'total_courses') required this.totalCourses});

  factory _$GpaTermDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$GpaTermDtoImplFromJson(json);

  @override
  @JsonKey(name: 'term_name')
  final String termName;
  @override
  @JsonKey(name: 'yano')
  final double yano;
  @override
  @JsonKey(name: 'agno')
  final double agno;
  @override
  @JsonKey(name: 'total_credits')
  final int totalCredits;
  @override
  @JsonKey(name: 'total_ects')
  final int totalEcts;
  @override
  @JsonKey(name: 'total_courses')
  final int totalCourses;

  @override
  String toString() {
    return 'GpaTermDto(termName: $termName, yano: $yano, agno: $agno, totalCredits: $totalCredits, totalEcts: $totalEcts, totalCourses: $totalCourses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GpaTermDtoImpl &&
            (identical(other.termName, termName) ||
                other.termName == termName) &&
            (identical(other.yano, yano) || other.yano == yano) &&
            (identical(other.agno, agno) || other.agno == agno) &&
            (identical(other.totalCredits, totalCredits) ||
                other.totalCredits == totalCredits) &&
            (identical(other.totalEcts, totalEcts) ||
                other.totalEcts == totalEcts) &&
            (identical(other.totalCourses, totalCourses) ||
                other.totalCourses == totalCourses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, termName, yano, agno, totalCredits, totalEcts, totalCourses);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GpaTermDtoImplCopyWith<_$GpaTermDtoImpl> get copyWith =>
      __$$GpaTermDtoImplCopyWithImpl<_$GpaTermDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GpaTermDtoImplToJson(
      this,
    );
  }
}

abstract class _GpaTermDto implements GpaTermDto {
  const factory _GpaTermDto(
          {@JsonKey(name: 'term_name') required final String termName,
          @JsonKey(name: 'yano') required final double yano,
          @JsonKey(name: 'agno') required final double agno,
          @JsonKey(name: 'total_credits') required final int totalCredits,
          @JsonKey(name: 'total_ects') required final int totalEcts,
          @JsonKey(name: 'total_courses') required final int totalCourses}) =
      _$GpaTermDtoImpl;

  factory _GpaTermDto.fromJson(Map<String, dynamic> json) =
      _$GpaTermDtoImpl.fromJson;

  @override
  @JsonKey(name: 'term_name')
  String get termName;
  @override
  @JsonKey(name: 'yano')
  double get yano;
  @override
  @JsonKey(name: 'agno')
  double get agno;
  @override
  @JsonKey(name: 'total_credits')
  int get totalCredits;
  @override
  @JsonKey(name: 'total_ects')
  int get totalEcts;
  @override
  @JsonKey(name: 'total_courses')
  int get totalCourses;
  @override
  @JsonKey(ignore: true)
  _$$GpaTermDtoImplCopyWith<_$GpaTermDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
