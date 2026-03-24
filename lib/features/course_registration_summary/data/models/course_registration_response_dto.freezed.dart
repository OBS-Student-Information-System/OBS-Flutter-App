// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_registration_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CourseRegistrationCourseDto _$CourseRegistrationCourseDtoFromJson(
    Map<String, dynamic> json) {
  return _CourseRegistrationCourseDto.fromJson(json);
}

/// @nodoc
mixin _$CourseRegistrationCourseDto {
  @JsonKey(name: 'course_code')
  String get courseCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'course_name')
  String get courseName => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_mandatory')
  bool? get isMandatory => throw _privateConstructorUsedError;
  @JsonKey(name: 't_u')
  String get tU => throw _privateConstructorUsedError;
  num get credit => throw _privateConstructorUsedError;
  num get ects => throw _privateConstructorUsedError;
  @JsonKey(name: 'class_year')
  String get classYear => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseRegistrationCourseDtoCopyWith<CourseRegistrationCourseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseRegistrationCourseDtoCopyWith<$Res> {
  factory $CourseRegistrationCourseDtoCopyWith(
          CourseRegistrationCourseDto value,
          $Res Function(CourseRegistrationCourseDto) then) =
      _$CourseRegistrationCourseDtoCopyWithImpl<$Res,
          CourseRegistrationCourseDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      @JsonKey(name: 'is_mandatory') bool? isMandatory,
      @JsonKey(name: 't_u') String tU,
      num credit,
      num ects,
      @JsonKey(name: 'class_year') String classYear});
}

/// @nodoc
class _$CourseRegistrationCourseDtoCopyWithImpl<$Res,
        $Val extends CourseRegistrationCourseDto>
    implements $CourseRegistrationCourseDtoCopyWith<$Res> {
  _$CourseRegistrationCourseDtoCopyWithImpl(this._value, this._then);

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
    Object? tU = null,
    Object? credit = null,
    Object? ects = null,
    Object? classYear = null,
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
      tU: null == tU
          ? _value.tU
          : tU // ignore: cast_nullable_to_non_nullable
              as String,
      credit: null == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as num,
      ects: null == ects
          ? _value.ects
          : ects // ignore: cast_nullable_to_non_nullable
              as num,
      classYear: null == classYear
          ? _value.classYear
          : classYear // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseRegistrationCourseDtoImplCopyWith<$Res>
    implements $CourseRegistrationCourseDtoCopyWith<$Res> {
  factory _$$CourseRegistrationCourseDtoImplCopyWith(
          _$CourseRegistrationCourseDtoImpl value,
          $Res Function(_$CourseRegistrationCourseDtoImpl) then) =
      __$$CourseRegistrationCourseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      @JsonKey(name: 'is_mandatory') bool? isMandatory,
      @JsonKey(name: 't_u') String tU,
      num credit,
      num ects,
      @JsonKey(name: 'class_year') String classYear});
}

/// @nodoc
class __$$CourseRegistrationCourseDtoImplCopyWithImpl<$Res>
    extends _$CourseRegistrationCourseDtoCopyWithImpl<$Res,
        _$CourseRegistrationCourseDtoImpl>
    implements _$$CourseRegistrationCourseDtoImplCopyWith<$Res> {
  __$$CourseRegistrationCourseDtoImplCopyWithImpl(
      _$CourseRegistrationCourseDtoImpl _value,
      $Res Function(_$CourseRegistrationCourseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseCode = null,
    Object? courseName = null,
    Object? isMandatory = freezed,
    Object? tU = null,
    Object? credit = null,
    Object? ects = null,
    Object? classYear = null,
  }) {
    return _then(_$CourseRegistrationCourseDtoImpl(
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
      tU: null == tU
          ? _value.tU
          : tU // ignore: cast_nullable_to_non_nullable
              as String,
      credit: null == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as num,
      ects: null == ects
          ? _value.ects
          : ects // ignore: cast_nullable_to_non_nullable
              as num,
      classYear: null == classYear
          ? _value.classYear
          : classYear // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseRegistrationCourseDtoImpl
    implements _CourseRegistrationCourseDto {
  const _$CourseRegistrationCourseDtoImpl(
      {@JsonKey(name: 'course_code') this.courseCode = '',
      @JsonKey(name: 'course_name') this.courseName = '',
      @JsonKey(name: 'is_mandatory') this.isMandatory,
      @JsonKey(name: 't_u') this.tU = '',
      this.credit = 0,
      this.ects = 0,
      @JsonKey(name: 'class_year') this.classYear = ''});

  factory _$CourseRegistrationCourseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CourseRegistrationCourseDtoImplFromJson(json);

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
  @JsonKey(name: 't_u')
  final String tU;
  @override
  @JsonKey()
  final num credit;
  @override
  @JsonKey()
  final num ects;
  @override
  @JsonKey(name: 'class_year')
  final String classYear;

  @override
  String toString() {
    return 'CourseRegistrationCourseDto(courseCode: $courseCode, courseName: $courseName, isMandatory: $isMandatory, tU: $tU, credit: $credit, ects: $ects, classYear: $classYear)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseRegistrationCourseDtoImpl &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.isMandatory, isMandatory) ||
                other.isMandatory == isMandatory) &&
            (identical(other.tU, tU) || other.tU == tU) &&
            (identical(other.credit, credit) || other.credit == credit) &&
            (identical(other.ects, ects) || other.ects == ects) &&
            (identical(other.classYear, classYear) ||
                other.classYear == classYear));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, courseCode, courseName,
      isMandatory, tU, credit, ects, classYear);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseRegistrationCourseDtoImplCopyWith<_$CourseRegistrationCourseDtoImpl>
      get copyWith => __$$CourseRegistrationCourseDtoImplCopyWithImpl<
          _$CourseRegistrationCourseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseRegistrationCourseDtoImplToJson(
      this,
    );
  }
}

abstract class _CourseRegistrationCourseDto
    implements CourseRegistrationCourseDto {
  const factory _CourseRegistrationCourseDto(
          {@JsonKey(name: 'course_code') final String courseCode,
          @JsonKey(name: 'course_name') final String courseName,
          @JsonKey(name: 'is_mandatory') final bool? isMandatory,
          @JsonKey(name: 't_u') final String tU,
          final num credit,
          final num ects,
          @JsonKey(name: 'class_year') final String classYear}) =
      _$CourseRegistrationCourseDtoImpl;

  factory _CourseRegistrationCourseDto.fromJson(Map<String, dynamic> json) =
      _$CourseRegistrationCourseDtoImpl.fromJson;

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
  @JsonKey(name: 't_u')
  String get tU;
  @override
  num get credit;
  @override
  num get ects;
  @override
  @JsonKey(name: 'class_year')
  String get classYear;
  @override
  @JsonKey(ignore: true)
  _$$CourseRegistrationCourseDtoImplCopyWith<_$CourseRegistrationCourseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CourseRegistrationResponseDto _$CourseRegistrationResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _CourseRegistrationResponseDto.fromJson(json);
}

/// @nodoc
mixin _$CourseRegistrationResponseDto {
  @JsonKey(name: 'warning_message')
  String get warningMessage => throw _privateConstructorUsedError;
  @JsonKey(name: 'student_approval')
  String get studentApproval => throw _privateConstructorUsedError;
  @JsonKey(name: 'advisor_approval')
  String get advisorApproval => throw _privateConstructorUsedError;
  @JsonKey(name: 'info_summary')
  Map<String, String> get infoSummary => throw _privateConstructorUsedError;
  List<CourseRegistrationCourseDto> get courses =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseRegistrationResponseDtoCopyWith<CourseRegistrationResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseRegistrationResponseDtoCopyWith<$Res> {
  factory $CourseRegistrationResponseDtoCopyWith(
          CourseRegistrationResponseDto value,
          $Res Function(CourseRegistrationResponseDto) then) =
      _$CourseRegistrationResponseDtoCopyWithImpl<$Res,
          CourseRegistrationResponseDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'warning_message') String warningMessage,
      @JsonKey(name: 'student_approval') String studentApproval,
      @JsonKey(name: 'advisor_approval') String advisorApproval,
      @JsonKey(name: 'info_summary') Map<String, String> infoSummary,
      List<CourseRegistrationCourseDto> courses});
}

/// @nodoc
class _$CourseRegistrationResponseDtoCopyWithImpl<$Res,
        $Val extends CourseRegistrationResponseDto>
    implements $CourseRegistrationResponseDtoCopyWith<$Res> {
  _$CourseRegistrationResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? warningMessage = null,
    Object? studentApproval = null,
    Object? advisorApproval = null,
    Object? infoSummary = null,
    Object? courses = null,
  }) {
    return _then(_value.copyWith(
      warningMessage: null == warningMessage
          ? _value.warningMessage
          : warningMessage // ignore: cast_nullable_to_non_nullable
              as String,
      studentApproval: null == studentApproval
          ? _value.studentApproval
          : studentApproval // ignore: cast_nullable_to_non_nullable
              as String,
      advisorApproval: null == advisorApproval
          ? _value.advisorApproval
          : advisorApproval // ignore: cast_nullable_to_non_nullable
              as String,
      infoSummary: null == infoSummary
          ? _value.infoSummary
          : infoSummary // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      courses: null == courses
          ? _value.courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<CourseRegistrationCourseDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseRegistrationResponseDtoImplCopyWith<$Res>
    implements $CourseRegistrationResponseDtoCopyWith<$Res> {
  factory _$$CourseRegistrationResponseDtoImplCopyWith(
          _$CourseRegistrationResponseDtoImpl value,
          $Res Function(_$CourseRegistrationResponseDtoImpl) then) =
      __$$CourseRegistrationResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'warning_message') String warningMessage,
      @JsonKey(name: 'student_approval') String studentApproval,
      @JsonKey(name: 'advisor_approval') String advisorApproval,
      @JsonKey(name: 'info_summary') Map<String, String> infoSummary,
      List<CourseRegistrationCourseDto> courses});
}

/// @nodoc
class __$$CourseRegistrationResponseDtoImplCopyWithImpl<$Res>
    extends _$CourseRegistrationResponseDtoCopyWithImpl<$Res,
        _$CourseRegistrationResponseDtoImpl>
    implements _$$CourseRegistrationResponseDtoImplCopyWith<$Res> {
  __$$CourseRegistrationResponseDtoImplCopyWithImpl(
      _$CourseRegistrationResponseDtoImpl _value,
      $Res Function(_$CourseRegistrationResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? warningMessage = null,
    Object? studentApproval = null,
    Object? advisorApproval = null,
    Object? infoSummary = null,
    Object? courses = null,
  }) {
    return _then(_$CourseRegistrationResponseDtoImpl(
      warningMessage: null == warningMessage
          ? _value.warningMessage
          : warningMessage // ignore: cast_nullable_to_non_nullable
              as String,
      studentApproval: null == studentApproval
          ? _value.studentApproval
          : studentApproval // ignore: cast_nullable_to_non_nullable
              as String,
      advisorApproval: null == advisorApproval
          ? _value.advisorApproval
          : advisorApproval // ignore: cast_nullable_to_non_nullable
              as String,
      infoSummary: null == infoSummary
          ? _value._infoSummary
          : infoSummary // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      courses: null == courses
          ? _value._courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<CourseRegistrationCourseDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseRegistrationResponseDtoImpl
    implements _CourseRegistrationResponseDto {
  const _$CourseRegistrationResponseDtoImpl(
      {@JsonKey(name: 'warning_message') this.warningMessage = '',
      @JsonKey(name: 'student_approval') this.studentApproval = '',
      @JsonKey(name: 'advisor_approval') this.advisorApproval = '',
      @JsonKey(name: 'info_summary')
      final Map<String, String> infoSummary = const <String, String>{},
      final List<CourseRegistrationCourseDto> courses =
          const <CourseRegistrationCourseDto>[]})
      : _infoSummary = infoSummary,
        _courses = courses;

  factory _$CourseRegistrationResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CourseRegistrationResponseDtoImplFromJson(json);

  @override
  @JsonKey(name: 'warning_message')
  final String warningMessage;
  @override
  @JsonKey(name: 'student_approval')
  final String studentApproval;
  @override
  @JsonKey(name: 'advisor_approval')
  final String advisorApproval;
  final Map<String, String> _infoSummary;
  @override
  @JsonKey(name: 'info_summary')
  Map<String, String> get infoSummary {
    if (_infoSummary is EqualUnmodifiableMapView) return _infoSummary;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_infoSummary);
  }

  final List<CourseRegistrationCourseDto> _courses;
  @override
  @JsonKey()
  List<CourseRegistrationCourseDto> get courses {
    if (_courses is EqualUnmodifiableListView) return _courses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courses);
  }

  @override
  String toString() {
    return 'CourseRegistrationResponseDto(warningMessage: $warningMessage, studentApproval: $studentApproval, advisorApproval: $advisorApproval, infoSummary: $infoSummary, courses: $courses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseRegistrationResponseDtoImpl &&
            (identical(other.warningMessage, warningMessage) ||
                other.warningMessage == warningMessage) &&
            (identical(other.studentApproval, studentApproval) ||
                other.studentApproval == studentApproval) &&
            (identical(other.advisorApproval, advisorApproval) ||
                other.advisorApproval == advisorApproval) &&
            const DeepCollectionEquality()
                .equals(other._infoSummary, _infoSummary) &&
            const DeepCollectionEquality().equals(other._courses, _courses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      warningMessage,
      studentApproval,
      advisorApproval,
      const DeepCollectionEquality().hash(_infoSummary),
      const DeepCollectionEquality().hash(_courses));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseRegistrationResponseDtoImplCopyWith<
          _$CourseRegistrationResponseDtoImpl>
      get copyWith => __$$CourseRegistrationResponseDtoImplCopyWithImpl<
          _$CourseRegistrationResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseRegistrationResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _CourseRegistrationResponseDto
    implements CourseRegistrationResponseDto {
  const factory _CourseRegistrationResponseDto(
          {@JsonKey(name: 'warning_message') final String warningMessage,
          @JsonKey(name: 'student_approval') final String studentApproval,
          @JsonKey(name: 'advisor_approval') final String advisorApproval,
          @JsonKey(name: 'info_summary') final Map<String, String> infoSummary,
          final List<CourseRegistrationCourseDto> courses}) =
      _$CourseRegistrationResponseDtoImpl;

  factory _CourseRegistrationResponseDto.fromJson(Map<String, dynamic> json) =
      _$CourseRegistrationResponseDtoImpl.fromJson;

  @override
  @JsonKey(name: 'warning_message')
  String get warningMessage;
  @override
  @JsonKey(name: 'student_approval')
  String get studentApproval;
  @override
  @JsonKey(name: 'advisor_approval')
  String get advisorApproval;
  @override
  @JsonKey(name: 'info_summary')
  Map<String, String> get infoSummary;
  @override
  List<CourseRegistrationCourseDto> get courses;
  @override
  @JsonKey(ignore: true)
  _$$CourseRegistrationResponseDtoImplCopyWith<
          _$CourseRegistrationResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
