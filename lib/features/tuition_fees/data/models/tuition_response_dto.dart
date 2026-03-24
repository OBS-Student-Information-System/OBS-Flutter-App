import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tuition_entity.dart';

part 'tuition_response_dto.freezed.dart';
part 'tuition_response_dto.g.dart';

@freezed
class TuitionSummaryDto with _$TuitionSummaryDto {
  const factory TuitionSummaryDto({
    @JsonKey(name: 'previous_balance') @Default('') String previousBalance,
    @JsonKey(name: 'term_fee') @Default('') String termFee,
    @JsonKey(name: 'total_payable') @Default('') String totalPayable,
    @JsonKey(name: 'total_paid') @Default('') String totalPaid,
    @JsonKey(name: 'general_balance') @Default('') String generalBalance,
  }) = _TuitionSummaryDto;

  factory TuitionSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$TuitionSummaryDtoFromJson(json);
}

@freezed
class TuitionTransactionDto with _$TuitionTransactionDto {
  const factory TuitionTransactionDto({
    @JsonKey(name: 'term') @Default('') String term,
    @JsonKey(name: 'type') @Default('') String type,
    @JsonKey(name: 'category') @Default('') String category,
    @JsonKey(name: 'amount') @Default('') String amount,
    @JsonKey(name: 'refund') @Default('') String refund,
    @JsonKey(name: 'accrual_date') @Default('') String accrualDate,
    @JsonKey(name: 'payment_date') @Default('') String paymentDate,
  }) = _TuitionTransactionDto;

  factory TuitionTransactionDto.fromJson(Map<String, dynamic> json) =>
      _$TuitionTransactionDtoFromJson(json);
}

@freezed
class TuitionResponseDto with _$TuitionResponseDto {
  const factory TuitionResponseDto({
    required TuitionSummaryDto summary,
    @Default(<TuitionTransactionDto>[])
    List<TuitionTransactionDto> transactions,
  }) = _TuitionResponseDto;

  factory TuitionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TuitionResponseDtoFromJson(json);
}

extension TuitionDtoMapper on TuitionResponseDto {
  TuitionEntity toEntity() => TuitionEntity(
        summary: TuitionSummaryEntity(
          previousBalance: summary.previousBalance,
          termFee: summary.termFee,
          totalPayable: summary.totalPayable,
          totalPaid: summary.totalPaid,
          generalBalance: summary.generalBalance,
        ),
        transactions: transactions
            .map(
              (t) => TuitionTransactionEntity(
                term: t.term,
                type: t.type,
                category: t.category,
                amount: t.amount,
                refund: t.refund,
                accrualDate: t.accrualDate,
                paymentDate: t.paymentDate,
              ),
            )
            .toList(),
      );
}
