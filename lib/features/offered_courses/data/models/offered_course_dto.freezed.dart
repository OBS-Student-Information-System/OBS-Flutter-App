// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offered_course_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OfferedCourseDto _$OfferedCourseDtoFromJson(Map<String, dynamic> json) {
  return _OfferedCourseDto.fromJson(json);
}

/// @nodoc
mixin _$OfferedCourseDto {
  @JsonKey(name: 'branch')
  String get branch => throw _privateConstructorUsedError;
  @JsonKey(name: 'course_code')
  String get courseCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'course_name')
  String get courseName => throw _privateConstructorUsedError;
  @JsonKey(name: 'class_year')
  String get classYear => throw _privateConstructorUsedError;
  @JsonKey(name: 'u_hours')
  num? get uHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'l_hours')
  num? get lHours => throw _privateConstructorUsedError;
  @JsonKey(name: 't_hours')
  num? get tHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_mandatory')
  bool? get isMandatory => throw _privateConstructorUsedError;
  @JsonKey(name: 'credit')
  num? get credit => throw _privateConstructorUsedError;
  @JsonKey(name: 'ects')
  num? get ects => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OfferedCourseDtoCopyWith<OfferedCourseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfferedCourseDtoCopyWith<$Res> {
  factory $OfferedCourseDtoCopyWith(
          OfferedCourseDto value, $Res Function(OfferedCourseDto) then) =
      _$OfferedCourseDtoCopyWithImpl<$Res, OfferedCourseDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'branch') String branch,
      @JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      @JsonKey(name: 'class_year') String classYear,
      @JsonKey(name: 'u_hours') num? uHours,
      @JsonKey(name: 'l_hours') num? lHours,
      @JsonKey(name: 't_hours') num? tHours,
      @JsonKey(name: 'is_mandatory') bool? isMandatory,
      @JsonKey(name: 'credit') num? credit,
      @JsonKey(name: 'ects') num? ects});
}

/// @nodoc
class _$OfferedCourseDtoCopyWithImpl<$Res, $Val extends OfferedCourseDto>
    implements $OfferedCourseDtoCopyWith<$Res> {
  _$OfferedCourseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? branch = null,
    Object? courseCode = null,
    Object? courseName = null,
    Object? classYear = null,
    Object? uHours = freezed,
    Object? lHours = freezed,
    Object? tHours = freezed,
    Object? isMandatory = freezed,
    Object? credit = freezed,
    Object? ects = freezed,
  }) {
    return _then(_value.copyWith(
      branch: null == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as String,
      courseCode: null == courseCode
          ? _value.courseCode
          : courseCode // ignore: cast_nullable_to_non_nullable
              as String,
      courseName: null == courseName
          ? _value.courseName
          : courseName // ignore: cast_nullable_to_non_nullable
              as String,
      classYear: null == classYear
          ? _value.classYear
          : classYear // ignore: cast_nullable_to_non_nullable
              as String,
      uHours: freezed == uHours
          ? _value.uHours
          : uHours // ignore: cast_nullable_to_non_nullable
              as num?,
      lHours: freezed == lHours
          ? _value.lHours
          : lHours // ignore: cast_nullable_to_non_nullable
              as num?,
      tHours: freezed == tHours
          ? _value.tHours
          : tHours // ignore: cast_nullable_to_non_nullable
              as num?,
      isMandatory: freezed == isMandatory
          ? _value.isMandatory
          : isMandatory // ignore: cast_nullable_to_non_nullable
              as bool?,
      credit: freezed == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as num?,
      ects: freezed == ects
          ? _value.ects
          : ects // ignore: cast_nullable_to_non_nullable
              as num?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfferedCourseDtoImplCopyWith<$Res>
    implements $OfferedCourseDtoCopyWith<$Res> {
  factory _$$OfferedCourseDtoImplCopyWith(_$OfferedCourseDtoImpl value,
          $Res Function(_$OfferedCourseDtoImpl) then) =
      __$$OfferedCourseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'branch') String branch,
      @JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      @JsonKey(name: 'class_year') String classYear,
      @JsonKey(name: 'u_hours') num? uHours,
      @JsonKey(name: 'l_hours') num? lHours,
      @JsonKey(name: 't_hours') num? tHours,
      @JsonKey(name: 'is_mandatory') bool? isMandatory,
      @JsonKey(name: 'credit') num? credit,
      @JsonKey(name: 'ects') num? ects});
}

/// @nodoc
class __$$OfferedCourseDtoImplCopyWithImpl<$Res>
    extends _$OfferedCourseDtoCopyWithImpl<$Res, _$OfferedCourseDtoImpl>
    implements _$$OfferedCourseDtoImplCopyWith<$Res> {
  __$$OfferedCourseDtoImplCopyWithImpl(_$OfferedCourseDtoImpl _value,
      $Res Function(_$OfferedCourseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? branch = null,
    Object? courseCode = null,
    Object? courseName = null,
    Object? classYear = null,
    Object? uHours = freezed,
    Object? lHours = freezed,
    Object? tHours = freezed,
    Object? isMandatory = freezed,
    Object? credit = freezed,
    Object? ects = freezed,
  }) {
    return _then(_$OfferedCourseDtoImpl(
      branch: null == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as String,
      courseCode: null == courseCode
          ? _value.courseCode
          : courseCode // ignore: cast_nullable_to_non_nullable
              as String,
      courseName: null == courseName
          ? _value.courseName
          : courseName // ignore: cast_nullable_to_non_nullable
              as String,
      classYear: null == classYear
          ? _value.classYear
          : classYear // ignore: cast_nullable_to_non_nullable
              as String,
      uHours: freezed == uHours
          ? _value.uHours
          : uHours // ignore: cast_nullable_to_non_nullable
              as num?,
      lHours: freezed == lHours
          ? _value.lHours
          : lHours // ignore: cast_nullable_to_non_nullable
              as num?,
      tHours: freezed == tHours
          ? _value.tHours
          : tHours // ignore: cast_nullable_to_non_nullable
              as num?,
      isMandatory: freezed == isMandatory
          ? _value.isMandatory
          : isMandatory // ignore: cast_nullable_to_non_nullable
              as bool?,
      credit: freezed == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as num?,
      ects: freezed == ects
          ? _value.ects
          : ects // ignore: cast_nullable_to_non_nullable
              as num?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfferedCourseDtoImpl implements _OfferedCourseDto {
  const _$OfferedCourseDtoImpl(
      {@JsonKey(name: 'branch') this.branch = '',
      @JsonKey(name: 'course_code') this.courseCode = '',
      @JsonKey(name: 'course_name') this.courseName = '',
      @JsonKey(name: 'class_year') this.classYear = '',
      @JsonKey(name: 'u_hours') this.uHours,
      @JsonKey(name: 'l_hours') this.lHours,
      @JsonKey(name: 't_hours') this.tHours,
      @JsonKey(name: 'is_mandatory') this.isMandatory,
      @JsonKey(name: 'credit') this.credit,
      @JsonKey(name: 'ects') this.ects});

  factory _$OfferedCourseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfferedCourseDtoImplFromJson(json);

  @override
  @JsonKey(name: 'branch')
  final String branch;
  @override
  @JsonKey(name: 'course_code')
  final String courseCode;
  @override
  @JsonKey(name: 'course_name')
  final String courseName;
  @override
  @JsonKey(name: 'class_year')
  final String classYear;
  @override
  @JsonKey(name: 'u_hours')
  final num? uHours;
  @override
  @JsonKey(name: 'l_hours')
  final num? lHours;
  @override
  @JsonKey(name: 't_hours')
  final num? tHours;
  @override
  @JsonKey(name: 'is_mandatory')
  final bool? isMandatory;
  @override
  @JsonKey(name: 'credit')
  final num? credit;
  @override
  @JsonKey(name: 'ects')
  final num? ects;

  @override
  String toString() {
    return 'OfferedCourseDto(branch: $branch, courseCode: $courseCode, courseName: $courseName, classYear: $classYear, uHours: $uHours, lHours: $lHours, tHours: $tHours, isMandatory: $isMandatory, credit: $credit, ects: $ects)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfferedCourseDtoImpl &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.classYear, classYear) ||
                other.classYear == classYear) &&
            (identical(other.uHours, uHours) || other.uHours == uHours) &&
            (identical(other.lHours, lHours) || other.lHours == lHours) &&
            (identical(other.tHours, tHours) || other.tHours == tHours) &&
            (identical(other.isMandatory, isMandatory) ||
                other.isMandatory == isMandatory) &&
            (identical(other.credit, credit) || other.credit == credit) &&
            (identical(other.ects, ects) || other.ects == ects));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, branch, courseCode, courseName,
      classYear, uHours, lHours, tHours, isMandatory, credit, ects);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OfferedCourseDtoImplCopyWith<_$OfferedCourseDtoImpl> get copyWith =>
      __$$OfferedCourseDtoImplCopyWithImpl<_$OfferedCourseDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfferedCourseDtoImplToJson(
      this,
    );
  }
}

abstract class _OfferedCourseDto implements OfferedCourseDto {
  const factory _OfferedCourseDto(
      {@JsonKey(name: 'branch') final String branch,
      @JsonKey(name: 'course_code') final String courseCode,
      @JsonKey(name: 'course_name') final String courseName,
      @JsonKey(name: 'class_year') final String classYear,
      @JsonKey(name: 'u_hours') final num? uHours,
      @JsonKey(name: 'l_hours') final num? lHours,
      @JsonKey(name: 't_hours') final num? tHours,
      @JsonKey(name: 'is_mandatory') final bool? isMandatory,
      @JsonKey(name: 'credit') final num? credit,
      @JsonKey(name: 'ects') final num? ects}) = _$OfferedCourseDtoImpl;

  factory _OfferedCourseDto.fromJson(Map<String, dynamic> json) =
      _$OfferedCourseDtoImpl.fromJson;

  @override
  @JsonKey(name: 'branch')
  String get branch;
  @override
  @JsonKey(name: 'course_code')
  String get courseCode;
  @override
  @JsonKey(name: 'course_name')
  String get courseName;
  @override
  @JsonKey(name: 'class_year')
  String get classYear;
  @override
  @JsonKey(name: 'u_hours')
  num? get uHours;
  @override
  @JsonKey(name: 'l_hours')
  num? get lHours;
  @override
  @JsonKey(name: 't_hours')
  num? get tHours;
  @override
  @JsonKey(name: 'is_mandatory')
  bool? get isMandatory;
  @override
  @JsonKey(name: 'credit')
  num? get credit;
  @override
  @JsonKey(name: 'ects')
  num? get ects;
  @override
  @JsonKey(ignore: true)
  _$$OfferedCourseDtoImplCopyWith<_$OfferedCourseDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
