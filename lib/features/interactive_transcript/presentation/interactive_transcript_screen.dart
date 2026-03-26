import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_generator.dart';
import '../../../core/widgets/module_guard.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../data/repositories/interactive_transcript_repository.dart';
import '../domain/entities/interactive_transcript_entity.dart';

class InteractiveTranscriptScreen extends ConsumerWidget {
  const InteractiveTranscriptScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final summaryAsync = ref.watch(interactiveTranscriptStreamProvider);
    final isSyncing = summaryAsync.isLoading;

    final authState = ref.watch(authControllerProvider);
    final studentName = authState.valueOrNull?.name ?? '';

    return ModuleGuard(
      moduleKey: 'transcript',
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        appBar: AppBar(
          title: Text(l10n.transcriptTitle),
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.onSurface,
          elevation: 0,
          actions: [
            if (isSyncing)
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
            IconButton(
              icon:
                  Icon(Icons.info_outline, color: theme.colorScheme.onSurface),
              tooltip: l10n.interactiveTranscriptDisclaimerTitle,
              onPressed: () => _showDisclaimerBottomSheet(
                context,
                l10n: l10n,
              ),
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(interactiveTranscriptStreamProvider);
            await ref.read(interactiveTranscriptStreamProvider.future);
          },
          child: summaryAsync.when(
            loading: () => const _SkeletonView(),
            error: (err, _) => _ErrorView(
              message: l10n.interactiveTranscriptLoadFailed,
              onRetry: () =>
                  ref.invalidate(interactiveTranscriptStreamProvider),
            ),
            data: (entity) => _ContentView(
              entity: entity,
              studentName: studentName,
            ),
          ),
        ),
      ),
    );
  }
}

class _ContentView extends StatelessWidget {
  const _ContentView({
    required this.entity,
    required this.studentName,
  });

  final InteractiveTranscriptEntity entity;
  final String studentName;

  double _tryParseNumber(String raw) {
    final cleaned = raw.replaceAll(',', '.').trim();
    if (cleaned.isEmpty) return 0;
    return double.tryParse(cleaned) ?? 0;
  }

  int _termStartYear(String termName) {
    final match = RegExp(r'(\\d{4})').firstMatch(termName);
    if (match == null) return 0;
    return int.tryParse(match.group(1) ?? '') ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (entity.terms.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(24),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 64),
          Icon(Icons.description_outlined,
              size: 52, color: theme.colorScheme.outline),
          const SizedBox(height: 12),
          Text(
            l10n.interactiveTranscriptEmptyTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.interactiveTranscriptEmptySubtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.appColors.textSecondary,
            ),
          ),
        ],
      );
    }

    final cgpaValue = _tryParseNumber(entity.cgpa);
    final cgpaIsGood = cgpaValue >= 3.00;
    final cgpaColor =
        cgpaIsGood ? theme.appColors.success : theme.colorScheme.onSurface;

    // Ensure reverse-chronological ordering and latest-first expansion.
    final sortedTerms = entity.terms.toList()
      ..sort(
        (a, b) =>
            _termStartYear(b.termName).compareTo(_termStartYear(a.termName)),
      );

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: _HeroCard(
              studentName: studentName,
              department: entity.department,
              cgpa: entity.cgpa,
              totalEcts: entity.totalEcts,
              cgpaColor: cgpaColor,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          sliver: SliverList.builder(
            itemCount: sortedTerms.length,
            itemBuilder: (context, index) {
              final term = sortedTerms[index];
              return _TermExpansionTile(
                term: term,
                initiallyExpanded: index == 0,
              );
            },
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.studentName,
    required this.department,
    required this.cgpa,
    required this.totalEcts,
    required this.cgpaColor,
  });

  final String studentName;
  final String department;
  final String cgpa;
  final String totalEcts;
  final Color? cgpaColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.9),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            studentName,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            department,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.appColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _StatColumn(
                  label: l10n.interactiveTranscriptCgpaLabel,
                  value: cgpa,
                  valueColor: cgpaColor ?? theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatColumn(
                  label: l10n.interactiveTranscriptTotalEctsLabel,
                  value: totalEcts,
                  valueColor: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.appColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: valueColor,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _TermExpansionTile extends StatelessWidget {
  const _TermExpansionTile({
    required this.term,
    required this.initiallyExpanded,
  });

  final InteractiveTranscriptTermEntity term;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.8),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      color: theme.colorScheme.surface,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          title: Text(
            term.termName,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          trailing: Text(
            term.termGpa,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          children: [
            ...term.courses.map(
              (c) => Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 10,
                ),
                child: _CourseItem(course: c),
              ),
            ),
            if (term.courses.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                child: Text(
                  l10n.interactiveTranscriptEmptySubtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.appColors.textSecondary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CourseItem extends StatelessWidget {
  const _CourseItem({required this.course});

  final InteractiveTranscriptCourseEntity course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    Color borderColor;
    switch (course.status) {
      case 'failed':
        borderColor = theme.colorScheme.error;
        break;
      case 'exempt':
        borderColor = theme.colorScheme.secondary;
        break;
      case 'replaced':
        borderColor = theme.appColors.warning;
        break;
      default:
        borderColor = theme.colorScheme.surfaceContainerLowest;
    }

    final passedColor = course.status == 'failed'
        ? theme.colorScheme.error
        : course.status == 'exempt'
            ? theme.colorScheme.secondary
            : course.status == 'replaced'
                ? theme.appColors.warning
                : theme.appColors.success;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 92,
            decoration: BoxDecoration(
              color: borderColor,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.courseCode,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.appColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  course.courseName,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    Chip(
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                      label: Text(
                        '${l10n.interactiveTranscriptChipCreditLabel} ${course.credit}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Chip(
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                      label: Text(
                        '${l10n.interactiveTranscriptChipEctsLabel} ${course.ects}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Chip(
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                      label: Text(
                        '${l10n.interactiveTranscriptChipScoreLabel} ${course.score}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              course.letterGrade,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: passedColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonView extends StatelessWidget {
  const _SkeletonView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.outline.withValues(alpha: 0.15);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          height: 140,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < 4; i++) ...[
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 12),
          ),
        ],
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.all(24),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 64),
        Icon(Icons.error_outline, size: 52, color: theme.colorScheme.error),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.error,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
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

void _showDisclaimerBottomSheet(
  BuildContext context, {
  required AppLocalizations l10n,
}) {
  final theme = Theme.of(context);

  Color failedColor = theme.colorScheme.error;
  Color exemptColor = theme.colorScheme.secondary;
  Color replacedColor = theme.appColors.warning;

  const double dotSize = 10;

  Widget legendItem({
    required Color color,
    required String label,
  }) {
    return Row(
      children: [
        Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  showModalBottomSheet(
    context: context,
    isScrollControlled: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.interactiveTranscriptDisclaimerTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.interactiveTranscriptDisclaimerBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.appColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              Divider(color: theme.colorScheme.outline.withValues(alpha: 0.6)),
              const SizedBox(height: 8),
              Text(
                l10n.interactiveTranscriptLegendTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Column(
                children: [
                  legendItem(
                    color: failedColor,
                    label: l10n.interactiveTranscriptLegendFailed,
                  ),
                  const SizedBox(height: 10),
                  legendItem(
                    color: exemptColor,
                    label: l10n.interactiveTranscriptLegendExempt,
                  ),
                  const SizedBox(height: 10),
                  legendItem(
                    color: replacedColor,
                    label: l10n.interactiveTranscriptLegendReplaced,
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}
