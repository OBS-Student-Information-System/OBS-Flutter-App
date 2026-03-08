// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'department_schedule_lesson_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DepartmentScheduleLessonDto _$DepartmentScheduleLessonDtoFromJson(
    Map<String, dynamic> json) {
  return _DepartmentScheduleLessonDto.fromJson(json);
}

/// @nodoc
mixin _$DepartmentScheduleLessonDto {
  String get time => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get lecturer => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_practice')
  bool get isPractice => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DepartmentScheduleLessonDtoCopyWith<DepartmentScheduleLessonDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DepartmentScheduleLessonDtoCopyWith<$Res> {
  factory $DepartmentScheduleLessonDtoCopyWith(
          DepartmentScheduleLessonDto value,
          $Res Function(DepartmentScheduleLessonDto) then) =
      _$DepartmentScheduleLessonDtoCopyWithImpl<$Res,
          DepartmentScheduleLessonDto>;
  @useResult
  $Res call(
      {String time,
      String code,
      String name,
      String location,
      String lecturer,
      @JsonKey(name: 'is_practice') bool isPractice});
}

/// @nodoc
class _$DepartmentScheduleLessonDtoCopyWithImpl<$Res,
        $Val extends DepartmentScheduleLessonDto>
    implements $DepartmentScheduleLessonDtoCopyWith<$Res> {
  _$DepartmentScheduleLessonDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? code = null,
    Object? name = null,
    Object? location = null,
    Object? lecturer = null,
    Object? isPractice = null,
  }) {
    return _then(_value.copyWith(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      lecturer: null == lecturer
          ? _value.lecturer
          : lecturer // ignore: cast_nullable_to_non_nullable
              as String,
      isPractice: null == isPractice
          ? _value.isPractice
          : isPractice // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DepartmentScheduleLessonDtoImplCopyWith<$Res>
    implements $DepartmentScheduleLessonDtoCopyWith<$Res> {
  factory _$$DepartmentScheduleLessonDtoImplCopyWith(
          _$DepartmentScheduleLessonDtoImpl value,
          $Res Function(_$DepartmentScheduleLessonDtoImpl) then) =
      __$$DepartmentScheduleLessonDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String time,
      String code,
      String name,
      String location,
      String lecturer,
      @JsonKey(name: 'is_practice') bool isPractice});
}

/// @nodoc
class __$$DepartmentScheduleLessonDtoImplCopyWithImpl<$Res>
    extends _$DepartmentScheduleLessonDtoCopyWithImpl<$Res,
        _$DepartmentScheduleLessonDtoImpl>
    implements _$$DepartmentScheduleLessonDtoImplCopyWith<$Res> {
  __$$DepartmentScheduleLessonDtoImplCopyWithImpl(
      _$DepartmentScheduleLessonDtoImpl _value,
      $Res Function(_$DepartmentScheduleLessonDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? code = null,
    Object? name = null,
    Object? location = null,
    Object? lecturer = null,
    Object? isPractice = null,
  }) {
    return _then(_$DepartmentScheduleLessonDtoImpl(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      lecturer: null == lecturer
          ? _value.lecturer
          : lecturer // ignore: cast_nullable_to_non_nullable
              as String,
      isPractice: null == isPractice
          ? _value.isPractice
          : isPractice // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DepartmentScheduleLessonDtoImpl
    implements _DepartmentScheduleLessonDto {
  const _$DepartmentScheduleLessonDtoImpl(
      {this.time = '',
      this.code = '',
      this.name = '',
      this.location = '',
      this.lecturer = '',
      @JsonKey(name: 'is_practice') this.isPractice = false});

  factory _$DepartmentScheduleLessonDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DepartmentScheduleLessonDtoImplFromJson(json);

  @override
  @JsonKey()
  final String time;
  @override
  @JsonKey()
  final String code;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String location;
  @override
  @JsonKey()
  final String lecturer;
  @override
  @JsonKey(name: 'is_practice')
  final bool isPractice;

  @override
  String toString() {
    return 'DepartmentScheduleLessonDto(time: $time, code: $code, name: $name, location: $location, lecturer: $lecturer, isPractice: $isPractice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DepartmentScheduleLessonDtoImpl &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.lecturer, lecturer) ||
                other.lecturer == lecturer) &&
            (identical(other.isPractice, isPractice) ||
                other.isPractice == isPractice));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, time, code, name, location, lecturer, isPractice);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DepartmentScheduleLessonDtoImplCopyWith<_$DepartmentScheduleLessonDtoImpl>
      get copyWith => __$$DepartmentScheduleLessonDtoImplCopyWithImpl<
          _$DepartmentScheduleLessonDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DepartmentScheduleLessonDtoImplToJson(
      this,
    );
  }
}

abstract class _DepartmentScheduleLessonDto
    implements DepartmentScheduleLessonDto {
  const factory _DepartmentScheduleLessonDto(
          {final String time,
          final String code,
          final String name,
          final String location,
          final String lecturer,
          @JsonKey(name: 'is_practice') final bool isPractice}) =
      _$DepartmentScheduleLessonDtoImpl;

  factory _DepartmentScheduleLessonDto.fromJson(Map<String, dynamic> json) =
      _$DepartmentScheduleLessonDtoImpl.fromJson;

  @override
  String get time;
  @override
  String get code;
  @override
  String get name;
  @override
  String get location;
  @override
  String get lecturer;
  @override
  @JsonKey(name: 'is_practice')
  bool get isPractice;
  @override
  @JsonKey(ignore: true)
  _$$DepartmentScheduleLessonDtoImplCopyWith<_$DepartmentScheduleLessonDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
