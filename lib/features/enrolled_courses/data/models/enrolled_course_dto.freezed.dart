// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrolled_course_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EnrolledCourseDto _$EnrolledCourseDtoFromJson(Map<String, dynamic> json) {
  return _EnrolledCourseDto.fromJson(json);
}

/// @nodoc
mixin _$EnrolledCourseDto {
  @JsonKey(name: 'course_code')
  String get courseCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'course_name')
  String get courseName => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_mandatory')
  bool? get isMandatory => throw _privateConstructorUsedError;
  @JsonKey(name: 'credit')
  num? get credit => throw _privateConstructorUsedError;
  @JsonKey(name: 'ects')
  num? get ects => throw _privateConstructorUsedError;
  @JsonKey(name: 't_u')
  String get tU => throw _privateConstructorUsedError;
  @JsonKey(name: 'class_year')
  String get classYear => throw _privateConstructorUsedError;
  @JsonKey(name: 'instructor')
  String get instructor => throw _privateConstructorUsedError;
  @JsonKey(name: 'status_text')
  String get statusText => throw _privateConstructorUsedError;
  @JsonKey(name: 'grade')
  String get grade => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EnrolledCourseDtoCopyWith<EnrolledCourseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnrolledCourseDtoCopyWith<$Res> {
  factory $EnrolledCourseDtoCopyWith(
          EnrolledCourseDto value, $Res Function(EnrolledCourseDto) then) =
      _$EnrolledCourseDtoCopyWithImpl<$Res, EnrolledCourseDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      @JsonKey(name: 'is_mandatory') bool? isMandatory,
      @JsonKey(name: 'credit') num? credit,
      @JsonKey(name: 'ects') num? ects,
      @JsonKey(name: 't_u') String tU,
      @JsonKey(name: 'class_year') String classYear,
      @JsonKey(name: 'instructor') String instructor,
      @JsonKey(name: 'status_text') String statusText,
      @JsonKey(name: 'grade') String grade});
}

/// @nodoc
class _$EnrolledCourseDtoCopyWithImpl<$Res, $Val extends EnrolledCourseDto>
    implements $EnrolledCourseDtoCopyWith<$Res> {
  _$EnrolledCourseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseCode = null,
    Object? courseName = null,
    Object? isMandatory = freezed,
    Object? credit = freezed,
    Object? ects = freezed,
    Object? tU = null,
    Object? classYear = null,
    Object? instructor = null,
    Object? statusText = null,
    Object? grade = null,
  }) {
    return _then(_value.copyWith(
      courseCode: null == courseCode
          ? _value.courseCode
          : courseCode // ignore: cast_nullable_to_non_nullable
              as String,
      courseName: null == courseName
          ? _value.courseName
          : courseName // ignore: cast_nullable_to_non_nullable
              as String,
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
      tU: null == tU
          ? _value.tU
          : tU // ignore: cast_nullable_to_non_nullable
              as String,
      classYear: null == classYear
          ? _value.classYear
          : classYear // ignore: cast_nullable_to_non_nullable
              as String,
      instructor: null == instructor
          ? _value.instructor
          : instructor // ignore: cast_nullable_to_non_nullable
              as String,
      statusText: null == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String,
      grade: null == grade
          ? _value.grade
          : grade // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EnrolledCourseDtoImplCopyWith<$Res>
    implements $EnrolledCourseDtoCopyWith<$Res> {
  factory _$$EnrolledCourseDtoImplCopyWith(_$EnrolledCourseDtoImpl value,
          $Res Function(_$EnrolledCourseDtoImpl) then) =
      __$$EnrolledCourseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      @JsonKey(name: 'is_mandatory') bool? isMandatory,
      @JsonKey(name: 'credit') num? credit,
      @JsonKey(name: 'ects') num? ects,
      @JsonKey(name: 't_u') String tU,
      @JsonKey(name: 'class_year') String classYear,
      @JsonKey(name: 'instructor') String instructor,
      @JsonKey(name: 'status_text') String statusText,
      @JsonKey(name: 'grade') String grade});
}

/// @nodoc
class __$$EnrolledCourseDtoImplCopyWithImpl<$Res>
    extends _$EnrolledCourseDtoCopyWithImpl<$Res, _$EnrolledCourseDtoImpl>
    implements _$$EnrolledCourseDtoImplCopyWith<$Res> {
  __$$EnrolledCourseDtoImplCopyWithImpl(_$EnrolledCourseDtoImpl _value,
      $Res Function(_$EnrolledCourseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseCode = null,
    Object? courseName = null,
    Object? isMandatory = freezed,
    Object? credit = freezed,
    Object? ects = freezed,
    Object? tU = null,
    Object? classYear = null,
    Object? instructor = null,
    Object? statusText = null,
    Object? grade = null,
  }) {
    return _then(_$EnrolledCourseDtoImpl(
      courseCode: null == courseCode
          ? _value.courseCode
          : courseCode // ignore: cast_nullable_to_non_nullable
              as String,
      courseName: null == courseName
          ? _value.courseName
          : courseName // ignore: cast_nullable_to_non_nullable
              as String,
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
      tU: null == tU
          ? _value.tU
          : tU // ignore: cast_nullable_to_non_nullable
              as String,
      classYear: null == classYear
          ? _value.classYear
          : classYear // ignore: cast_nullable_to_non_nullable
              as String,
      instructor: null == instructor
          ? _value.instructor
          : instructor // ignore: cast_nullable_to_non_nullable
              as String,
      statusText: null == statusText
          ? _value.statusText
          : statusText // ignore: cast_nullable_to_non_nullable
              as String,
      grade: null == grade
          ? _value.grade
          : grade // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnrolledCourseDtoImpl implements _EnrolledCourseDto {
  const _$EnrolledCourseDtoImpl(
      {@JsonKey(name: 'course_code') this.courseCode = '',
      @JsonKey(name: 'course_name') this.courseName = '',
      @JsonKey(name: 'is_mandatory') this.isMandatory,
      @JsonKey(name: 'credit') this.credit,
      @JsonKey(name: 'ects') this.ects,
      @JsonKey(name: 't_u') this.tU = '',
      @JsonKey(name: 'class_year') this.classYear = '',
      @JsonKey(name: 'instructor') this.instructor = '',
      @JsonKey(name: 'status_text') this.statusText = '',
      @JsonKey(name: 'grade') this.grade = '-'});

  factory _$EnrolledCourseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnrolledCourseDtoImplFromJson(json);

  @override
  @JsonKey(name: 'course_code')
  final String courseCode;
  @override
  @JsonKey(name: 'course_name')
  final String courseName;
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
  @JsonKey(name: 't_u')
  final String tU;
  @override
  @JsonKey(name: 'class_year')
  final String classYear;
  @override
  @JsonKey(name: 'instructor')
  final String instructor;
  @override
  @JsonKey(name: 'status_text')
  final String statusText;
  @override
  @JsonKey(name: 'grade')
  final String grade;

  @override
  String toString() {
    return 'EnrolledCourseDto(courseCode: $courseCode, courseName: $courseName, isMandatory: $isMandatory, credit: $credit, ects: $ects, tU: $tU, classYear: $classYear, instructor: $instructor, statusText: $statusText, grade: $grade)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnrolledCourseDtoImpl &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.isMandatory, isMandatory) ||
                other.isMandatory == isMandatory) &&
            (identical(other.credit, credit) || other.credit == credit) &&
            (identical(other.ects, ects) || other.ects == ects) &&
            (identical(other.tU, tU) || other.tU == tU) &&
            (identical(other.classYear, classYear) ||
                other.classYear == classYear) &&
            (identical(other.instructor, instructor) ||
                other.instructor == instructor) &&
            (identical(other.statusText, statusText) ||
                other.statusText == statusText) &&
            (identical(other.grade, grade) || other.grade == grade));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, courseCode, courseName,
      isMandatory, credit, ects, tU, classYear, instructor, statusText, grade);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EnrolledCourseDtoImplCopyWith<_$EnrolledCourseDtoImpl> get copyWith =>
      __$$EnrolledCourseDtoImplCopyWithImpl<_$EnrolledCourseDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnrolledCourseDtoImplToJson(
      this,
    );
  }
}

abstract class _EnrolledCourseDto implements EnrolledCourseDto {
  const factory _EnrolledCourseDto(
      {@JsonKey(name: 'course_code') final String courseCode,
      @JsonKey(name: 'course_name') final String courseName,
      @JsonKey(name: 'is_mandatory') final bool? isMandatory,
      @JsonKey(name: 'credit') final num? credit,
      @JsonKey(name: 'ects') final num? ects,
      @JsonKey(name: 't_u') final String tU,
      @JsonKey(name: 'class_year') final String classYear,
      @JsonKey(name: 'instructor') final String instructor,
      @JsonKey(name: 'status_text') final String statusText,
      @JsonKey(name: 'grade') final String grade}) = _$EnrolledCourseDtoImpl;

  factory _EnrolledCourseDto.fromJson(Map<String, dynamic> json) =
      _$EnrolledCourseDtoImpl.fromJson;

  @override
  @JsonKey(name: 'course_code')
  String get courseCode;
  @override
  @JsonKey(name: 'course_name')
  String get courseName;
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
  @JsonKey(name: 't_u')
  String get tU;
  @override
  @JsonKey(name: 'class_year')
  String get classYear;
  @override
  @JsonKey(name: 'instructor')
  String get instructor;
  @override
  @JsonKey(name: 'status_text')
  String get statusText;
  @override
  @JsonKey(name: 'grade')
  String get grade;
  @override
  @JsonKey(ignore: true)
  _$$EnrolledCourseDtoImplCopyWith<_$EnrolledCourseDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
