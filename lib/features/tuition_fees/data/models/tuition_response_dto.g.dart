// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tuition_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TuitionSummaryDtoImpl _$$TuitionSummaryDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$TuitionSummaryDtoImpl(
      previousBalance: json['previous_balance'] as String? ?? '',
      termFee: json['term_fee'] as String? ?? '',
      totalPayable: json['total_payable'] as String? ?? '',
      totalPaid: json['total_paid'] as String? ?? '',
      generalBalance: json['general_balance'] as String? ?? '',
    );

Map<String, dynamic> _$$TuitionSummaryDtoImplToJson(
        _$TuitionSummaryDtoImpl instance) =>
    <String, dynamic>{
      'previous_balance': instance.previousBalance,
      'term_fee': instance.termFee,
      'total_payable': instance.totalPayable,
      'total_paid': instance.totalPaid,
      'general_balance': instance.generalBalance,
    };

_$TuitionTransactionDtoImpl _$$TuitionTransactionDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$TuitionTransactionDtoImpl(
      term: json['term'] as String? ?? '',
      type: json['type'] as String? ?? '',
      category: json['category'] as String? ?? '',
      amount: json['amount'] as String? ?? '',
      refund: json['refund'] as String? ?? '',
      accrualDate: json['accrual_date'] as String? ?? '',
      paymentDate: json['payment_date'] as String? ?? '',
    );

Map<String, dynamic> _$$TuitionTransactionDtoImplToJson(
        _$TuitionTransactionDtoImpl instance) =>
    <String, dynamic>{
      'term': instance.term,
      'type': instance.type,
      'category': instance.category,
      'amount': instance.amount,
      'refund': instance.refund,
      'accrual_date': instance.accrualDate,
      'payment_date': instance.paymentDate,
    };

_$TuitionResponseDtoImpl _$$TuitionResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$TuitionResponseDtoImpl(
      summary:
          TuitionSummaryDto.fromJson(json['summary'] as Map<String, dynamic>),
      transactions: (json['transactions'] as List<dynamic>?)
              ?.map((e) =>
                  TuitionTransactionDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TuitionTransactionDto>[],
    );

Map<String, dynamic> _$$TuitionResponseDtoImplToJson(
        _$TuitionResponseDtoImpl instance) =>
    <String, dynamic>{
      'summary': instance.summary,
      'transactions': instance.transactions,
    };
