// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tuition_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TuitionSummaryDto _$TuitionSummaryDtoFromJson(Map<String, dynamic> json) {
  return _TuitionSummaryDto.fromJson(json);
}

/// @nodoc
mixin _$TuitionSummaryDto {
  @JsonKey(name: 'previous_balance')
  String get previousBalance => throw _privateConstructorUsedError;
  @JsonKey(name: 'term_fee')
  String get termFee => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_payable')
  String get totalPayable => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_paid')
  String get totalPaid => throw _privateConstructorUsedError;
  @JsonKey(name: 'general_balance')
  String get generalBalance => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TuitionSummaryDtoCopyWith<TuitionSummaryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TuitionSummaryDtoCopyWith<$Res> {
  factory $TuitionSummaryDtoCopyWith(
          TuitionSummaryDto value, $Res Function(TuitionSummaryDto) then) =
      _$TuitionSummaryDtoCopyWithImpl<$Res, TuitionSummaryDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'previous_balance') String previousBalance,
      @JsonKey(name: 'term_fee') String termFee,
      @JsonKey(name: 'total_payable') String totalPayable,
      @JsonKey(name: 'total_paid') String totalPaid,
      @JsonKey(name: 'general_balance') String generalBalance});
}

/// @nodoc
class _$TuitionSummaryDtoCopyWithImpl<$Res, $Val extends TuitionSummaryDto>
    implements $TuitionSummaryDtoCopyWith<$Res> {
  _$TuitionSummaryDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousBalance = null,
    Object? termFee = null,
    Object? totalPayable = null,
    Object? totalPaid = null,
    Object? generalBalance = null,
  }) {
    return _then(_value.copyWith(
      previousBalance: null == previousBalance
          ? _value.previousBalance
          : previousBalance // ignore: cast_nullable_to_non_nullable
              as String,
      termFee: null == termFee
          ? _value.termFee
          : termFee // ignore: cast_nullable_to_non_nullable
              as String,
      totalPayable: null == totalPayable
          ? _value.totalPayable
          : totalPayable // ignore: cast_nullable_to_non_nullable
              as String,
      totalPaid: null == totalPaid
          ? _value.totalPaid
          : totalPaid // ignore: cast_nullable_to_non_nullable
              as String,
      generalBalance: null == generalBalance
          ? _value.generalBalance
          : generalBalance // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TuitionSummaryDtoImplCopyWith<$Res>
    implements $TuitionSummaryDtoCopyWith<$Res> {
  factory _$$TuitionSummaryDtoImplCopyWith(_$TuitionSummaryDtoImpl value,
          $Res Function(_$TuitionSummaryDtoImpl) then) =
      __$$TuitionSummaryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'previous_balance') String previousBalance,
      @JsonKey(name: 'term_fee') String termFee,
      @JsonKey(name: 'total_payable') String totalPayable,
      @JsonKey(name: 'total_paid') String totalPaid,
      @JsonKey(name: 'general_balance') String generalBalance});
}

/// @nodoc
class __$$TuitionSummaryDtoImplCopyWithImpl<$Res>
    extends _$TuitionSummaryDtoCopyWithImpl<$Res, _$TuitionSummaryDtoImpl>
    implements _$$TuitionSummaryDtoImplCopyWith<$Res> {
  __$$TuitionSummaryDtoImplCopyWithImpl(_$TuitionSummaryDtoImpl _value,
      $Res Function(_$TuitionSummaryDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousBalance = null,
    Object? termFee = null,
    Object? totalPayable = null,
    Object? totalPaid = null,
    Object? generalBalance = null,
  }) {
    return _then(_$TuitionSummaryDtoImpl(
      previousBalance: null == previousBalance
          ? _value.previousBalance
          : previousBalance // ignore: cast_nullable_to_non_nullable
              as String,
      termFee: null == termFee
          ? _value.termFee
          : termFee // ignore: cast_nullable_to_non_nullable
              as String,
      totalPayable: null == totalPayable
          ? _value.totalPayable
          : totalPayable // ignore: cast_nullable_to_non_nullable
              as String,
      totalPaid: null == totalPaid
          ? _value.totalPaid
          : totalPaid // ignore: cast_nullable_to_non_nullable
              as String,
      generalBalance: null == generalBalance
          ? _value.generalBalance
          : generalBalance // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TuitionSummaryDtoImpl implements _TuitionSummaryDto {
  const _$TuitionSummaryDtoImpl(
      {@JsonKey(name: 'previous_balance') this.previousBalance = '',
      @JsonKey(name: 'term_fee') this.termFee = '',
      @JsonKey(name: 'total_payable') this.totalPayable = '',
      @JsonKey(name: 'total_paid') this.totalPaid = '',
      @JsonKey(name: 'general_balance') this.generalBalance = ''});

  factory _$TuitionSummaryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TuitionSummaryDtoImplFromJson(json);

  @override
  @JsonKey(name: 'previous_balance')
  final String previousBalance;
  @override
  @JsonKey(name: 'term_fee')
  final String termFee;
  @override
  @JsonKey(name: 'total_payable')
  final String totalPayable;
  @override
  @JsonKey(name: 'total_paid')
  final String totalPaid;
  @override
  @JsonKey(name: 'general_balance')
  final String generalBalance;

  @override
  String toString() {
    return 'TuitionSummaryDto(previousBalance: $previousBalance, termFee: $termFee, totalPayable: $totalPayable, totalPaid: $totalPaid, generalBalance: $generalBalance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TuitionSummaryDtoImpl &&
            (identical(other.previousBalance, previousBalance) ||
                other.previousBalance == previousBalance) &&
            (identical(other.termFee, termFee) || other.termFee == termFee) &&
            (identical(other.totalPayable, totalPayable) ||
                other.totalPayable == totalPayable) &&
            (identical(other.totalPaid, totalPaid) ||
                other.totalPaid == totalPaid) &&
            (identical(other.generalBalance, generalBalance) ||
                other.generalBalance == generalBalance));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, previousBalance, termFee,
      totalPayable, totalPaid, generalBalance);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TuitionSummaryDtoImplCopyWith<_$TuitionSummaryDtoImpl> get copyWith =>
      __$$TuitionSummaryDtoImplCopyWithImpl<_$TuitionSummaryDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TuitionSummaryDtoImplToJson(
      this,
    );
  }
}

abstract class _TuitionSummaryDto implements TuitionSummaryDto {
  const factory _TuitionSummaryDto(
          {@JsonKey(name: 'previous_balance') final String previousBalance,
          @JsonKey(name: 'term_fee') final String termFee,
          @JsonKey(name: 'total_payable') final String totalPayable,
          @JsonKey(name: 'total_paid') final String totalPaid,
          @JsonKey(name: 'general_balance') final String generalBalance}) =
      _$TuitionSummaryDtoImpl;

  factory _TuitionSummaryDto.fromJson(Map<String, dynamic> json) =
      _$TuitionSummaryDtoImpl.fromJson;

  @override
  @JsonKey(name: 'previous_balance')
  String get previousBalance;
  @override
  @JsonKey(name: 'term_fee')
  String get termFee;
  @override
  @JsonKey(name: 'total_payable')
  String get totalPayable;
  @override
  @JsonKey(name: 'total_paid')
  String get totalPaid;
  @override
  @JsonKey(name: 'general_balance')
  String get generalBalance;
  @override
  @JsonKey(ignore: true)
  _$$TuitionSummaryDtoImplCopyWith<_$TuitionSummaryDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TuitionTransactionDto _$TuitionTransactionDtoFromJson(
    Map<String, dynamic> json) {
  return _TuitionTransactionDto.fromJson(json);
}

/// @nodoc
mixin _$TuitionTransactionDto {
  @JsonKey(name: 'term')
  String get term => throw _privateConstructorUsedError;
  @JsonKey(name: 'type')
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'category')
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount')
  String get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'refund')
  String get refund => throw _privateConstructorUsedError;
  @JsonKey(name: 'accrual_date')
  String get accrualDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_date')
  String get paymentDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TuitionTransactionDtoCopyWith<TuitionTransactionDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TuitionTransactionDtoCopyWith<$Res> {
  factory $TuitionTransactionDtoCopyWith(TuitionTransactionDto value,
          $Res Function(TuitionTransactionDto) then) =
      _$TuitionTransactionDtoCopyWithImpl<$Res, TuitionTransactionDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'term') String term,
      @JsonKey(name: 'type') String type,
      @JsonKey(name: 'category') String category,
      @JsonKey(name: 'amount') String amount,
      @JsonKey(name: 'refund') String refund,
      @JsonKey(name: 'accrual_date') String accrualDate,
      @JsonKey(name: 'payment_date') String paymentDate});
}

/// @nodoc
class _$TuitionTransactionDtoCopyWithImpl<$Res,
        $Val extends TuitionTransactionDto>
    implements $TuitionTransactionDtoCopyWith<$Res> {
  _$TuitionTransactionDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? term = null,
    Object? type = null,
    Object? category = null,
    Object? amount = null,
    Object? refund = null,
    Object? accrualDate = null,
    Object? paymentDate = null,
  }) {
    return _then(_value.copyWith(
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      refund: null == refund
          ? _value.refund
          : refund // ignore: cast_nullable_to_non_nullable
              as String,
      accrualDate: null == accrualDate
          ? _value.accrualDate
          : accrualDate // ignore: cast_nullable_to_non_nullable
              as String,
      paymentDate: null == paymentDate
          ? _value.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TuitionTransactionDtoImplCopyWith<$Res>
    implements $TuitionTransactionDtoCopyWith<$Res> {
  factory _$$TuitionTransactionDtoImplCopyWith(
          _$TuitionTransactionDtoImpl value,
          $Res Function(_$TuitionTransactionDtoImpl) then) =
      __$$TuitionTransactionDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'term') String term,
      @JsonKey(name: 'type') String type,
      @JsonKey(name: 'category') String category,
      @JsonKey(name: 'amount') String amount,
      @JsonKey(name: 'refund') String refund,
      @JsonKey(name: 'accrual_date') String accrualDate,
      @JsonKey(name: 'payment_date') String paymentDate});
}

/// @nodoc
class __$$TuitionTransactionDtoImplCopyWithImpl<$Res>
    extends _$TuitionTransactionDtoCopyWithImpl<$Res,
        _$TuitionTransactionDtoImpl>
    implements _$$TuitionTransactionDtoImplCopyWith<$Res> {
  __$$TuitionTransactionDtoImplCopyWithImpl(_$TuitionTransactionDtoImpl _value,
      $Res Function(_$TuitionTransactionDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? term = null,
    Object? type = null,
    Object? category = null,
    Object? amount = null,
    Object? refund = null,
    Object? accrualDate = null,
    Object? paymentDate = null,
  }) {
    return _then(_$TuitionTransactionDtoImpl(
      term: null == term
          ? _value.term
          : term // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      refund: null == refund
          ? _value.refund
          : refund // ignore: cast_nullable_to_non_nullable
              as String,
      accrualDate: null == accrualDate
          ? _value.accrualDate
          : accrualDate // ignore: cast_nullable_to_non_nullable
              as String,
      paymentDate: null == paymentDate
          ? _value.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TuitionTransactionDtoImpl implements _TuitionTransactionDto {
  const _$TuitionTransactionDtoImpl(
      {@JsonKey(name: 'term') this.term = '',
      @JsonKey(name: 'type') this.type = '',
      @JsonKey(name: 'category') this.category = '',
      @JsonKey(name: 'amount') this.amount = '',
      @JsonKey(name: 'refund') this.refund = '',
      @JsonKey(name: 'accrual_date') this.accrualDate = '',
      @JsonKey(name: 'payment_date') this.paymentDate = ''});

  factory _$TuitionTransactionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TuitionTransactionDtoImplFromJson(json);

  @override
  @JsonKey(name: 'term')
  final String term;
  @override
  @JsonKey(name: 'type')
  final String type;
  @override
  @JsonKey(name: 'category')
  final String category;
  @override
  @JsonKey(name: 'amount')
  final String amount;
  @override
  @JsonKey(name: 'refund')
  final String refund;
  @override
  @JsonKey(name: 'accrual_date')
  final String accrualDate;
  @override
  @JsonKey(name: 'payment_date')
  final String paymentDate;

  @override
  String toString() {
    return 'TuitionTransactionDto(term: $term, type: $type, category: $category, amount: $amount, refund: $refund, accrualDate: $accrualDate, paymentDate: $paymentDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TuitionTransactionDtoImpl &&
            (identical(other.term, term) || other.term == term) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.refund, refund) || other.refund == refund) &&
            (identical(other.accrualDate, accrualDate) ||
                other.accrualDate == accrualDate) &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, term, type, category, amount,
      refund, accrualDate, paymentDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TuitionTransactionDtoImplCopyWith<_$TuitionTransactionDtoImpl>
      get copyWith => __$$TuitionTransactionDtoImplCopyWithImpl<
          _$TuitionTransactionDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TuitionTransactionDtoImplToJson(
      this,
    );
  }
}

abstract class _TuitionTransactionDto implements TuitionTransactionDto {
  const factory _TuitionTransactionDto(
          {@JsonKey(name: 'term') final String term,
          @JsonKey(name: 'type') final String type,
          @JsonKey(name: 'category') final String category,
          @JsonKey(name: 'amount') final String amount,
          @JsonKey(name: 'refund') final String refund,
          @JsonKey(name: 'accrual_date') final String accrualDate,
          @JsonKey(name: 'payment_date') final String paymentDate}) =
      _$TuitionTransactionDtoImpl;

  factory _TuitionTransactionDto.fromJson(Map<String, dynamic> json) =
      _$TuitionTransactionDtoImpl.fromJson;

  @override
  @JsonKey(name: 'term')
  String get term;
  @override
  @JsonKey(name: 'type')
  String get type;
  @override
  @JsonKey(name: 'category')
  String get category;
  @override
  @JsonKey(name: 'amount')
  String get amount;
  @override
  @JsonKey(name: 'refund')
  String get refund;
  @override
  @JsonKey(name: 'accrual_date')
  String get accrualDate;
  @override
  @JsonKey(name: 'payment_date')
  String get paymentDate;
  @override
  @JsonKey(ignore: true)
  _$$TuitionTransactionDtoImplCopyWith<_$TuitionTransactionDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TuitionResponseDto _$TuitionResponseDtoFromJson(Map<String, dynamic> json) {
  return _TuitionResponseDto.fromJson(json);
}

/// @nodoc
mixin _$TuitionResponseDto {
  TuitionSummaryDto get summary => throw _privateConstructorUsedError;
  List<TuitionTransactionDto> get transactions =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TuitionResponseDtoCopyWith<TuitionResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TuitionResponseDtoCopyWith<$Res> {
  factory $TuitionResponseDtoCopyWith(
          TuitionResponseDto value, $Res Function(TuitionResponseDto) then) =
      _$TuitionResponseDtoCopyWithImpl<$Res, TuitionResponseDto>;
  @useResult
  $Res call(
      {TuitionSummaryDto summary, List<TuitionTransactionDto> transactions});

  $TuitionSummaryDtoCopyWith<$Res> get summary;
}

/// @nodoc
class _$TuitionResponseDtoCopyWithImpl<$Res, $Val extends TuitionResponseDto>
    implements $TuitionResponseDtoCopyWith<$Res> {
  _$TuitionResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? summary = null,
    Object? transactions = null,
  }) {
    return _then(_value.copyWith(
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as TuitionSummaryDto,
      transactions: null == transactions
          ? _value.transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as List<TuitionTransactionDto>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TuitionSummaryDtoCopyWith<$Res> get summary {
    return $TuitionSummaryDtoCopyWith<$Res>(_value.summary, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TuitionResponseDtoImplCopyWith<$Res>
    implements $TuitionResponseDtoCopyWith<$Res> {
  factory _$$TuitionResponseDtoImplCopyWith(_$TuitionResponseDtoImpl value,
          $Res Function(_$TuitionResponseDtoImpl) then) =
      __$$TuitionResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TuitionSummaryDto summary, List<TuitionTransactionDto> transactions});

  @override
  $TuitionSummaryDtoCopyWith<$Res> get summary;
}

/// @nodoc
class __$$TuitionResponseDtoImplCopyWithImpl<$Res>
    extends _$TuitionResponseDtoCopyWithImpl<$Res, _$TuitionResponseDtoImpl>
    implements _$$TuitionResponseDtoImplCopyWith<$Res> {
  __$$TuitionResponseDtoImplCopyWithImpl(_$TuitionResponseDtoImpl _value,
      $Res Function(_$TuitionResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? summary = null,
    Object? transactions = null,
  }) {
    return _then(_$TuitionResponseDtoImpl(
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as TuitionSummaryDto,
      transactions: null == transactions
          ? _value._transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as List<TuitionTransactionDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TuitionResponseDtoImpl implements _TuitionResponseDto {
  const _$TuitionResponseDtoImpl(
      {required this.summary,
      final List<TuitionTransactionDto> transactions =
          const <TuitionTransactionDto>[]})
      : _transactions = transactions;

  factory _$TuitionResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TuitionResponseDtoImplFromJson(json);

  @override
  final TuitionSummaryDto summary;
  final List<TuitionTransactionDto> _transactions;
  @override
  @JsonKey()
  List<TuitionTransactionDto> get transactions {
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transactions);
  }

  @override
  String toString() {
    return 'TuitionResponseDto(summary: $summary, transactions: $transactions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TuitionResponseDtoImpl &&
            (identical(other.summary, summary) || other.summary == summary) &&
            const DeepCollectionEquality()
                .equals(other._transactions, _transactions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, summary, const DeepCollectionEquality().hash(_transactions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TuitionResponseDtoImplCopyWith<_$TuitionResponseDtoImpl> get copyWith =>
      __$$TuitionResponseDtoImplCopyWithImpl<_$TuitionResponseDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TuitionResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _TuitionResponseDto implements TuitionResponseDto {
  const factory _TuitionResponseDto(
          {required final TuitionSummaryDto summary,
          final List<TuitionTransactionDto> transactions}) =
      _$TuitionResponseDtoImpl;

  factory _TuitionResponseDto.fromJson(Map<String, dynamic> json) =
      _$TuitionResponseDtoImpl.fromJson;

  @override
  TuitionSummaryDto get summary;
  @override
  List<TuitionTransactionDto> get transactions;
  @override
  @JsonKey(ignore: true)
  _$$TuitionResponseDtoImplCopyWith<_$TuitionResponseDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
