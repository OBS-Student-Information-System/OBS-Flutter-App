import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_generator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../data/repositories/tuition_repository.dart';
import '../domain/entities/tuition_entity.dart';

class TuitionScreen extends ConsumerWidget {
  const TuitionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final streamAsync = ref.watch(tuitionStreamProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: Text(l10n.tuitionTitle),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
        actions: [
          if (streamAsync.isLoading && streamAsync.hasValue)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(tuitionStreamProvider);
          await ref.read(tuitionStreamProvider.future);
        },
        child: streamAsync.when(
          loading: () => const _SkeletonLoading(),
          error: (err, _) => _ErrorState(
            message: err.toString(),
            onRetry: () => ref.invalidate(tuitionStreamProvider),
          ),
          data: (entity) => _Content(entity: entity),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.entity});

  final TuitionEntity entity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        _HeroCard(summary: entity.summary),
        const SizedBox(height: 16),
        Text(
          l10n.tuitionTransactionsTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        if (entity.transactions.isEmpty)
          const _EmptyState()
        else
          ...entity.transactions.map((t) => _TransactionTile(transaction: t)),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.summary});

  final TuitionSummaryEntity summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final hasDebt = _parseAmount(summary.generalBalance) > 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            hasDebt ? Icons.warning_amber_rounded : Icons.check_circle_rounded,
            color: hasDebt ? theme.colorScheme.error : theme.appColors.success,
            size: 26,
          ),
          const SizedBox(height: 10),
          Text(
            summary.generalBalance.isEmpty ? '-' : summary.generalBalance,
            style: theme.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color:
                  hasDebt ? theme.colorScheme.error : theme.appColors.success,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasDebt ? l10n.tuitionDebtSubtitle : l10n.tuitionNoDebtSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.appColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.1,
            children: [
              _SummaryMetric(
                label: l10n.tuitionSummaryPreviousBalance,
                value: summary.previousBalance,
              ),
              _SummaryMetric(
                label: l10n.tuitionSummaryTermFee,
                value: summary.termFee,
              ),
              _SummaryMetric(
                label: l10n.tuitionSummaryTotalPayable,
                value: summary.totalPayable,
              ),
              _SummaryMetric(
                label: l10n.tuitionSummaryTotalPaid,
                value: summary.totalPaid,
              ),
            ],
          ),
        ],
      ),
    );
  }

  double _parseAmount(String input) {
    if (input.trim().isEmpty) return 0;
    var normalized = input.toLowerCase();
    normalized = normalized.replaceAll('tl', '');
    normalized = normalized.replaceAll('.', '');
    normalized = normalized.replaceAll(',', '.');
    normalized = normalized.replaceAll(RegExp(r'[^0-9\.\-]'), '');
    return double.tryParse(normalized) ?? 0;
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color:
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.appColors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Text(
            value.isEmpty ? '-' : value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final TuitionTransactionEntity transaction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isPaid = transaction.paymentDate.trim().isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
        leading: Icon(
          isPaid
              ? Icons.account_balance_wallet_outlined
              : Icons.description_outlined,
          color: isPaid ? theme.appColors.success : theme.colorScheme.primary,
        ),
        title: Text(
          transaction.term,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        subtitle: Text(
          '${transaction.type} • ${transaction.category}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.appColors.textSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              transaction.amount,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            _StatusBadge(
              text: isPaid ? l10n.tuitionPaidBadge : l10n.tuitionPendingBadge,
              isPaid: isPaid,
            ),
          ],
        ),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _DetailPill(
                label: l10n.tuitionAccrualDateLabel,
                value: transaction.accrualDate,
              ),
              _DetailPill(
                label: l10n.tuitionPaymentDateLabel,
                value: isPaid ? transaction.paymentDate : l10n.tuitionNoPayment,
              ),
              _DetailPill(
                label: l10n.tuitionRefundLabel,
                value: transaction.refund,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.text, required this.isPaid});

  final String text;
  final bool isPaid;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = isPaid
        ? theme.appColors.success.withValues(alpha: 0.14)
        : theme.appColors.warning.withValues(alpha: 0.18);
    final fg = isPaid ? theme.appColors.success : theme.appColors.warning;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}

class _DetailPill extends StatelessWidget {
  const _DetailPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color:
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(10),
      ),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.appColors.textSecondary,
          ),
          children: [
            TextSpan(text: '$label: '),
            TextSpan(
              text: value.isEmpty ? '-' : value,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 48,
            color: theme.appColors.textSecondary.withValues(alpha: 0.7),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.tuitionEmptyTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            l10n.tuitionEmptySubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.appColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 40),
        Icon(Icons.error_outline, size: 52, color: theme.colorScheme.error),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: FilledButton(
            onPressed: onRetry,
            child: Text(l10n.retryLabel),
          ),
        ),
      ],
    );
  }
}

class _SkeletonLoading extends StatefulWidget {
  const _SkeletonLoading();

  @override
  State<_SkeletonLoading> createState() => _SkeletonLoadingState();
}

class _SkeletonLoadingState extends State<_SkeletonLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final alpha = 0.10 + (_controller.value * 0.14);
        final color = theme.colorScheme.outline.withValues(alpha: alpha);
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            _SkeletonBlock(height: 210, color: color),
            const SizedBox(height: 16),
            _SkeletonBlock(height: 22, width: 170, color: color),
            const SizedBox(height: 10),
            for (int i = 0; i < 5; i++) ...[
              _SkeletonBlock(height: 72, color: color),
              const SizedBox(height: 10),
            ],
          ],
        );
      },
    );
  }
}

class _SkeletonBlock extends StatelessWidget {
  const _SkeletonBlock({
    required this.height,
    required this.color,
    this.width,
  });

  final double height;
  final double? width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
