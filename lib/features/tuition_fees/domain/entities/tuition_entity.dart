class TuitionSummaryEntity {
  final String previousBalance;
  final String termFee;
  final String totalPayable;
  final String totalPaid;
  final String generalBalance;

  const TuitionSummaryEntity({
    required this.previousBalance,
    required this.termFee,
    required this.totalPayable,
    required this.totalPaid,
    required this.generalBalance,
  });
}

class TuitionTransactionEntity {
  final String term;
  final String type;
  final String category;
  final String amount;
  final String refund;
  final String accrualDate;
  final String paymentDate;

  const TuitionTransactionEntity({
    required this.term,
    required this.type,
    required this.category,
    required this.amount,
    required this.refund,
    required this.accrualDate,
    required this.paymentDate,
  });
}

class TuitionEntity {
  final TuitionSummaryEntity summary;
  final List<TuitionTransactionEntity> transactions;

  const TuitionEntity({
    required this.summary,
    required this.transactions,
  });
}
