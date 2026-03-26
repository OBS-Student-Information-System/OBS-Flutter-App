// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interactive_transcript_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InteractiveTranscriptResponseDto _$InteractiveTranscriptResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _InteractiveTranscriptResponseDto.fromJson(json);
}

/// @nodoc
mixin _$InteractiveTranscriptResponseDto {
  String get department => throw _privateConstructorUsedError;
  String get cgpa => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_ects')
  String get totalEcts => throw _privateConstructorUsedError;
  List<InteractiveTranscriptTermDto> get terms =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InteractiveTranscriptResponseDtoCopyWith<InteractiveTranscriptResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InteractiveTranscriptResponseDtoCopyWith<$Res> {
  factory $InteractiveTranscriptResponseDtoCopyWith(
          InteractiveTranscriptResponseDto value,
          $Res Function(InteractiveTranscriptResponseDto) then) =
      _$InteractiveTranscriptResponseDtoCopyWithImpl<$Res,
          InteractiveTranscriptResponseDto>;
  @useResult
  $Res call(
      {String department,
      String cgpa,
      @JsonKey(name: 'total_ects') String totalEcts,
      List<InteractiveTranscriptTermDto> terms});
}

/// @nodoc
class _$InteractiveTranscriptResponseDtoCopyWithImpl<$Res,
        $Val extends InteractiveTranscriptResponseDto>
    implements $InteractiveTranscriptResponseDtoCopyWith<$Res> {
  _$InteractiveTranscriptResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? department = null,
    Object? cgpa = null,
    Object? totalEcts = null,
    Object? terms = null,
  }) {
    return _then(_value.copyWith(
      department: null == department
          ? _value.department
          : department // ignore: cast_nullable_to_non_nullable
              as String,
      cgpa: null == cgpa
          ? _value.cgpa
          : cgpa // ignore: cast_nullable_to_non_nullable
              as String,
      totalEcts: null == totalEcts
          ? _value.totalEcts
          : totalEcts // ignore: cast_nullable_to_non_nullable
              as String,
      terms: null == terms
          ? _value.terms
          : terms // ignore: cast_nullable_to_non_nullable
              as List<InteractiveTranscriptTermDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InteractiveTranscriptResponseDtoImplCopyWith<$Res>
    implements $InteractiveTranscriptResponseDtoCopyWith<$Res> {
  factory _$$InteractiveTranscriptResponseDtoImplCopyWith(
          _$InteractiveTranscriptResponseDtoImpl value,
          $Res Function(_$InteractiveTranscriptResponseDtoImpl) then) =
      __$$InteractiveTranscriptResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String department,
      String cgpa,
      @JsonKey(name: 'total_ects') String totalEcts,
      List<InteractiveTranscriptTermDto> terms});
}

/// @nodoc
class __$$InteractiveTranscriptResponseDtoImplCopyWithImpl<$Res>
    extends _$InteractiveTranscriptResponseDtoCopyWithImpl<$Res,
        _$InteractiveTranscriptResponseDtoImpl>
    implements _$$InteractiveTranscriptResponseDtoImplCopyWith<$Res> {
  __$$InteractiveTranscriptResponseDtoImplCopyWithImpl(
      _$InteractiveTranscriptResponseDtoImpl _value,
      $Res Function(_$InteractiveTranscriptResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? department = null,
    Object? cgpa = null,
    Object? totalEcts = null,
    Object? terms = null,
  }) {
    return _then(_$InteractiveTranscriptResponseDtoImpl(
      department: null == department
          ? _value.department
          : department // ignore: cast_nullable_to_non_nullable
              as String,
      cgpa: null == cgpa
          ? _value.cgpa
          : cgpa // ignore: cast_nullable_to_non_nullable
              as String,
      totalEcts: null == totalEcts
          ? _value.totalEcts
          : totalEcts // ignore: cast_nullable_to_non_nullable
              as String,
      terms: null == terms
          ? _value._terms
          : terms // ignore: cast_nullable_to_non_nullable
              as List<InteractiveTranscriptTermDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InteractiveTranscriptResponseDtoImpl
    implements _InteractiveTranscriptResponseDto {
  const _$InteractiveTranscriptResponseDtoImpl(
      {this.department = '',
      this.cgpa = '',
      @JsonKey(name: 'total_ects') this.totalEcts = '',
      final List<InteractiveTranscriptTermDto> terms =
          const <InteractiveTranscriptTermDto>[]})
      : _terms = terms;

  factory _$InteractiveTranscriptResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InteractiveTranscriptResponseDtoImplFromJson(json);

  @override
  @JsonKey()
  final String department;
  @override
  @JsonKey()
  final String cgpa;
  @override
  @JsonKey(name: 'total_ects')
  final String totalEcts;
  final List<InteractiveTranscriptTermDto> _terms;
  @override
  @JsonKey()
  List<InteractiveTranscriptTermDto> get terms {
    if (_terms is EqualUnmodifiableListView) return _terms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_terms);
  }

  @override
  String toString() {
    return 'InteractiveTranscriptResponseDto(department: $department, cgpa: $cgpa, totalEcts: $totalEcts, terms: $terms)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InteractiveTranscriptResponseDtoImpl &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.cgpa, cgpa) || other.cgpa == cgpa) &&
            (identical(other.totalEcts, totalEcts) ||
                other.totalEcts == totalEcts) &&
            const DeepCollectionEquality().equals(other._terms, _terms));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, department, cgpa, totalEcts,
      const DeepCollectionEquality().hash(_terms));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InteractiveTranscriptResponseDtoImplCopyWith<
          _$InteractiveTranscriptResponseDtoImpl>
      get copyWith => __$$InteractiveTranscriptResponseDtoImplCopyWithImpl<
          _$InteractiveTranscriptResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InteractiveTranscriptResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _InteractiveTranscriptResponseDto
    implements InteractiveTranscriptResponseDto {
  const factory _InteractiveTranscriptResponseDto(
          {final String department,
          final String cgpa,
          @JsonKey(name: 'total_ects') final String totalEcts,
          final List<InteractiveTranscriptTermDto> terms}) =
      _$InteractiveTranscriptResponseDtoImpl;

  factory _InteractiveTranscriptResponseDto.fromJson(
          Map<String, dynamic> json) =
      _$InteractiveTranscriptResponseDtoImpl.fromJson;

  @override
  String get department;
  @override
  String get cgpa;
  @override
  @JsonKey(name: 'total_ects')
  String get totalEcts;
  @override
  List<InteractiveTranscriptTermDto> get terms;
  @override
  @JsonKey(ignore: true)
  _$$InteractiveTranscriptResponseDtoImplCopyWith<
          _$InteractiveTranscriptResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InteractiveTranscriptTermDto _$InteractiveTranscriptTermDtoFromJson(
    Map<String, dynamic> json) {
  return _InteractiveTranscriptTermDto.fromJson(json);
}

/// @nodoc
mixin _$InteractiveTranscriptTermDto {
  @JsonKey(name: 'term_name')
  String get termName => throw _privateConstructorUsedError;
  @JsonKey(name: 'term_gpa')
  String get termGpa => throw _privateConstructorUsedError;
  @JsonKey(name: 'term_ects')
  String get termEcts => throw _privateConstructorUsedError;
  List<InteractiveTranscriptCourseDto> get courses =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InteractiveTranscriptTermDtoCopyWith<InteractiveTranscriptTermDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InteractiveTranscriptTermDtoCopyWith<$Res> {
  factory $InteractiveTranscriptTermDtoCopyWith(
          InteractiveTranscriptTermDto value,
          $Res Function(InteractiveTranscriptTermDto) then) =
      _$InteractiveTranscriptTermDtoCopyWithImpl<$Res,
          InteractiveTranscriptTermDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'term_name') String termName,
      @JsonKey(name: 'term_gpa') String termGpa,
      @JsonKey(name: 'term_ects') String termEcts,
      List<InteractiveTranscriptCourseDto> courses});
}

/// @nodoc
class _$InteractiveTranscriptTermDtoCopyWithImpl<$Res,
        $Val extends InteractiveTranscriptTermDto>
    implements $InteractiveTranscriptTermDtoCopyWith<$Res> {
  _$InteractiveTranscriptTermDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? termName = null,
    Object? termGpa = null,
    Object? termEcts = null,
    Object? courses = null,
  }) {
    return _then(_value.copyWith(
      termName: null == termName
          ? _value.termName
          : termName // ignore: cast_nullable_to_non_nullable
              as String,
      termGpa: null == termGpa
          ? _value.termGpa
          : termGpa // ignore: cast_nullable_to_non_nullable
              as String,
      termEcts: null == termEcts
          ? _value.termEcts
          : termEcts // ignore: cast_nullable_to_non_nullable
              as String,
      courses: null == courses
          ? _value.courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<InteractiveTranscriptCourseDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InteractiveTranscriptTermDtoImplCopyWith<$Res>
    implements $InteractiveTranscriptTermDtoCopyWith<$Res> {
  factory _$$InteractiveTranscriptTermDtoImplCopyWith(
          _$InteractiveTranscriptTermDtoImpl value,
          $Res Function(_$InteractiveTranscriptTermDtoImpl) then) =
      __$$InteractiveTranscriptTermDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'term_name') String termName,
      @JsonKey(name: 'term_gpa') String termGpa,
      @JsonKey(name: 'term_ects') String termEcts,
      List<InteractiveTranscriptCourseDto> courses});
}

/// @nodoc
class __$$InteractiveTranscriptTermDtoImplCopyWithImpl<$Res>
    extends _$InteractiveTranscriptTermDtoCopyWithImpl<$Res,
        _$InteractiveTranscriptTermDtoImpl>
    implements _$$InteractiveTranscriptTermDtoImplCopyWith<$Res> {
  __$$InteractiveTranscriptTermDtoImplCopyWithImpl(
      _$InteractiveTranscriptTermDtoImpl _value,
      $Res Function(_$InteractiveTranscriptTermDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? termName = null,
    Object? termGpa = null,
    Object? termEcts = null,
    Object? courses = null,
  }) {
    return _then(_$InteractiveTranscriptTermDtoImpl(
      termName: null == termName
          ? _value.termName
          : termName // ignore: cast_nullable_to_non_nullable
              as String,
      termGpa: null == termGpa
          ? _value.termGpa
          : termGpa // ignore: cast_nullable_to_non_nullable
              as String,
      termEcts: null == termEcts
          ? _value.termEcts
          : termEcts // ignore: cast_nullable_to_non_nullable
              as String,
      courses: null == courses
          ? _value._courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<InteractiveTranscriptCourseDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InteractiveTranscriptTermDtoImpl
    implements _InteractiveTranscriptTermDto {
  const _$InteractiveTranscriptTermDtoImpl(
      {@JsonKey(name: 'term_name') this.termName = '',
      @JsonKey(name: 'term_gpa') this.termGpa = '',
      @JsonKey(name: 'term_ects') this.termEcts = '',
      final List<InteractiveTranscriptCourseDto> courses =
          const <InteractiveTranscriptCourseDto>[]})
      : _courses = courses;

  factory _$InteractiveTranscriptTermDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InteractiveTranscriptTermDtoImplFromJson(json);

  @override
  @JsonKey(name: 'term_name')
  final String termName;
  @override
  @JsonKey(name: 'term_gpa')
  final String termGpa;
  @override
  @JsonKey(name: 'term_ects')
  final String termEcts;
  final List<InteractiveTranscriptCourseDto> _courses;
  @override
  @JsonKey()
  List<InteractiveTranscriptCourseDto> get courses {
    if (_courses is EqualUnmodifiableListView) return _courses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courses);
  }

  @override
  String toString() {
    return 'InteractiveTranscriptTermDto(termName: $termName, termGpa: $termGpa, termEcts: $termEcts, courses: $courses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InteractiveTranscriptTermDtoImpl &&
            (identical(other.termName, termName) ||
                other.termName == termName) &&
            (identical(other.termGpa, termGpa) || other.termGpa == termGpa) &&
            (identical(other.termEcts, termEcts) ||
                other.termEcts == termEcts) &&
            const DeepCollectionEquality().equals(other._courses, _courses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, termName, termGpa, termEcts,
      const DeepCollectionEquality().hash(_courses));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InteractiveTranscriptTermDtoImplCopyWith<
          _$InteractiveTranscriptTermDtoImpl>
      get copyWith => __$$InteractiveTranscriptTermDtoImplCopyWithImpl<
          _$InteractiveTranscriptTermDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InteractiveTranscriptTermDtoImplToJson(
      this,
    );
  }
}

abstract class _InteractiveTranscriptTermDto
    implements InteractiveTranscriptTermDto {
  const factory _InteractiveTranscriptTermDto(
          {@JsonKey(name: 'term_name') final String termName,
          @JsonKey(name: 'term_gpa') final String termGpa,
          @JsonKey(name: 'term_ects') final String termEcts,
          final List<InteractiveTranscriptCourseDto> courses}) =
      _$InteractiveTranscriptTermDtoImpl;

  factory _InteractiveTranscriptTermDto.fromJson(Map<String, dynamic> json) =
      _$InteractiveTranscriptTermDtoImpl.fromJson;

  @override
  @JsonKey(name: 'term_name')
  String get termName;
  @override
  @JsonKey(name: 'term_gpa')
  String get termGpa;
  @override
  @JsonKey(name: 'term_ects')
  String get termEcts;
  @override
  List<InteractiveTranscriptCourseDto> get courses;
  @override
  @JsonKey(ignore: true)
  _$$InteractiveTranscriptTermDtoImplCopyWith<
          _$InteractiveTranscriptTermDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

InteractiveTranscriptCourseDto _$InteractiveTranscriptCourseDtoFromJson(
    Map<String, dynamic> json) {
  return _InteractiveTranscriptCourseDto.fromJson(json);
}

/// @nodoc
mixin _$InteractiveTranscriptCourseDto {
  @JsonKey(name: 'course_code')
  String get courseCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'course_name')
  String get courseName => throw _privateConstructorUsedError;
  String get credit => throw _privateConstructorUsedError;
  String get ects => throw _privateConstructorUsedError;
  String get score => throw _privateConstructorUsedError;
  @JsonKey(name: 'letter_grade')
  String get letterGrade => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InteractiveTranscriptCourseDtoCopyWith<InteractiveTranscriptCourseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InteractiveTranscriptCourseDtoCopyWith<$Res> {
  factory $InteractiveTranscriptCourseDtoCopyWith(
          InteractiveTranscriptCourseDto value,
          $Res Function(InteractiveTranscriptCourseDto) then) =
      _$InteractiveTranscriptCourseDtoCopyWithImpl<$Res,
          InteractiveTranscriptCourseDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      String credit,
      String ects,
      String score,
      @JsonKey(name: 'letter_grade') String letterGrade,
      @JsonKey(name: 'status') String status});
}

/// @nodoc
class _$InteractiveTranscriptCourseDtoCopyWithImpl<$Res,
        $Val extends InteractiveTranscriptCourseDto>
    implements $InteractiveTranscriptCourseDtoCopyWith<$Res> {
  _$InteractiveTranscriptCourseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseCode = null,
    Object? courseName = null,
    Object? credit = null,
    Object? ects = null,
    Object? score = null,
    Object? letterGrade = null,
    Object? status = null,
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
      credit: null == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as String,
      ects: null == ects
          ? _value.ects
          : ects // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String,
      letterGrade: null == letterGrade
          ? _value.letterGrade
          : letterGrade // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InteractiveTranscriptCourseDtoImplCopyWith<$Res>
    implements $InteractiveTranscriptCourseDtoCopyWith<$Res> {
  factory _$$InteractiveTranscriptCourseDtoImplCopyWith(
          _$InteractiveTranscriptCourseDtoImpl value,
          $Res Function(_$InteractiveTranscriptCourseDtoImpl) then) =
      __$$InteractiveTranscriptCourseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'course_code') String courseCode,
      @JsonKey(name: 'course_name') String courseName,
      String credit,
      String ects,
      String score,
      @JsonKey(name: 'letter_grade') String letterGrade,
      @JsonKey(name: 'status') String status});
}

/// @nodoc
class __$$InteractiveTranscriptCourseDtoImplCopyWithImpl<$Res>
    extends _$InteractiveTranscriptCourseDtoCopyWithImpl<$Res,
        _$InteractiveTranscriptCourseDtoImpl>
    implements _$$InteractiveTranscriptCourseDtoImplCopyWith<$Res> {
  __$$InteractiveTranscriptCourseDtoImplCopyWithImpl(
      _$InteractiveTranscriptCourseDtoImpl _value,
      $Res Function(_$InteractiveTranscriptCourseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseCode = null,
    Object? courseName = null,
    Object? credit = null,
    Object? ects = null,
    Object? score = null,
    Object? letterGrade = null,
    Object? status = null,
  }) {
    return _then(_$InteractiveTranscriptCourseDtoImpl(
      courseCode: null == courseCode
          ? _value.courseCode
          : courseCode // ignore: cast_nullable_to_non_nullable
              as String,
      courseName: null == courseName
          ? _value.courseName
          : courseName // ignore: cast_nullable_to_non_nullable
              as String,
      credit: null == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as String,
      ects: null == ects
          ? _value.ects
          : ects // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as String,
      letterGrade: null == letterGrade
          ? _value.letterGrade
          : letterGrade // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InteractiveTranscriptCourseDtoImpl
    implements _InteractiveTranscriptCourseDto {
  const _$InteractiveTranscriptCourseDtoImpl(
      {@JsonKey(name: 'course_code') this.courseCode = '',
      @JsonKey(name: 'course_name') this.courseName = '',
      this.credit = '',
      this.ects = '',
      this.score = '',
      @JsonKey(name: 'letter_grade') this.letterGrade = '',
      @JsonKey(name: 'status') this.status = 'normal'});

  factory _$InteractiveTranscriptCourseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InteractiveTranscriptCourseDtoImplFromJson(json);

  @override
  @JsonKey(name: 'course_code')
  final String courseCode;
  @override
  @JsonKey(name: 'course_name')
  final String courseName;
  @override
  @JsonKey()
  final String credit;
  @override
  @JsonKey()
  final String ects;
  @override
  @JsonKey()
  final String score;
  @override
  @JsonKey(name: 'letter_grade')
  final String letterGrade;
  @override
  @JsonKey(name: 'status')
  final String status;

  @override
  String toString() {
    return 'InteractiveTranscriptCourseDto(courseCode: $courseCode, courseName: $courseName, credit: $credit, ects: $ects, score: $score, letterGrade: $letterGrade, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InteractiveTranscriptCourseDtoImpl &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.credit, credit) || other.credit == credit) &&
            (identical(other.ects, ects) || other.ects == ects) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.letterGrade, letterGrade) ||
                other.letterGrade == letterGrade) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, courseCode, courseName, credit,
      ects, score, letterGrade, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InteractiveTranscriptCourseDtoImplCopyWith<
          _$InteractiveTranscriptCourseDtoImpl>
      get copyWith => __$$InteractiveTranscriptCourseDtoImplCopyWithImpl<
          _$InteractiveTranscriptCourseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InteractiveTranscriptCourseDtoImplToJson(
      this,
    );
  }
}

abstract class _InteractiveTranscriptCourseDto
    implements InteractiveTranscriptCourseDto {
  const factory _InteractiveTranscriptCourseDto(
          {@JsonKey(name: 'course_code') final String courseCode,
          @JsonKey(name: 'course_name') final String courseName,
          final String credit,
          final String ects,
          final String score,
          @JsonKey(name: 'letter_grade') final String letterGrade,
          @JsonKey(name: 'status') final String status}) =
      _$InteractiveTranscriptCourseDtoImpl;

  factory _InteractiveTranscriptCourseDto.fromJson(Map<String, dynamic> json) =
      _$InteractiveTranscriptCourseDtoImpl.fromJson;

  @override
  @JsonKey(name: 'course_code')
  String get courseCode;
  @override
  @JsonKey(name: 'course_name')
  String get courseName;
  @override
  String get credit;
  @override
  String get ects;
  @override
  String get score;
  @override
  @JsonKey(name: 'letter_grade')
  String get letterGrade;
  @override
  @JsonKey(name: 'status')
  String get status;
  @override
  @JsonKey(ignore: true)
  _$$InteractiveTranscriptCourseDtoImplCopyWith<
          _$InteractiveTranscriptCourseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
