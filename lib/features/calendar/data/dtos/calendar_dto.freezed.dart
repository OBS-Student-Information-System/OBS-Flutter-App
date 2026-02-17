// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CalendarDto _$CalendarDtoFromJson(Map<String, dynamic> json) {
  return _CalendarDto.fromJson(json);
}

/// @nodoc
mixin _$CalendarDto {
  @JsonKey(name: 'name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String get endDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CalendarDtoCopyWith<CalendarDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CalendarDtoCopyWith<$Res> {
  factory $CalendarDtoCopyWith(
          CalendarDto value, $Res Function(CalendarDto) then) =
      _$CalendarDtoCopyWithImpl<$Res, CalendarDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'name') String name,
      @JsonKey(name: 'start_date') String startDate,
      @JsonKey(name: 'end_date') String endDate});
}

/// @nodoc
class _$CalendarDtoCopyWithImpl<$Res, $Val extends CalendarDto>
    implements $CalendarDtoCopyWith<$Res> {
  _$CalendarDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? startDate = null,
    Object? endDate = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CalendarDtoImplCopyWith<$Res>
    implements $CalendarDtoCopyWith<$Res> {
  factory _$$CalendarDtoImplCopyWith(
          _$CalendarDtoImpl value, $Res Function(_$CalendarDtoImpl) then) =
      __$$CalendarDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'name') String name,
      @JsonKey(name: 'start_date') String startDate,
      @JsonKey(name: 'end_date') String endDate});
}

/// @nodoc
class __$$CalendarDtoImplCopyWithImpl<$Res>
    extends _$CalendarDtoCopyWithImpl<$Res, _$CalendarDtoImpl>
    implements _$$CalendarDtoImplCopyWith<$Res> {
  __$$CalendarDtoImplCopyWithImpl(
      _$CalendarDtoImpl _value, $Res Function(_$CalendarDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? startDate = null,
    Object? endDate = null,
  }) {
    return _then(_$CalendarDtoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CalendarDtoImpl implements _CalendarDto {
  const _$CalendarDtoImpl(
      {@JsonKey(name: 'name') required this.name,
      @JsonKey(name: 'start_date') required this.startDate,
      @JsonKey(name: 'end_date') required this.endDate});

  factory _$CalendarDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CalendarDtoImplFromJson(json);

  @override
  @JsonKey(name: 'name')
  final String name;
  @override
  @JsonKey(name: 'start_date')
  final String startDate;
  @override
  @JsonKey(name: 'end_date')
  final String endDate;

  @override
  String toString() {
    return 'CalendarDto(name: $name, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CalendarDtoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, startDate, endDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CalendarDtoImplCopyWith<_$CalendarDtoImpl> get copyWith =>
      __$$CalendarDtoImplCopyWithImpl<_$CalendarDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CalendarDtoImplToJson(
      this,
    );
  }
}

abstract class _CalendarDto implements CalendarDto {
  const factory _CalendarDto(
          {@JsonKey(name: 'name') required final String name,
          @JsonKey(name: 'start_date') required final String startDate,
          @JsonKey(name: 'end_date') required final String endDate}) =
      _$CalendarDtoImpl;

  factory _CalendarDto.fromJson(Map<String, dynamic> json) =
      _$CalendarDtoImpl.fromJson;

  @override
  @JsonKey(name: 'name')
  String get name;
  @override
  @JsonKey(name: 'start_date')
  String get startDate;
  @override
  @JsonKey(name: 'end_date')
  String get endDate;
  @override
  @JsonKey(ignore: true)
  _$$CalendarDtoImplCopyWith<_$CalendarDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
