import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_generator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../data/repositories/course_registration_repository.dart';
import '../domain/entities/course_registration_entity.dart';

class CourseRegistrationSummaryScreen extends ConsumerWidget {
  const CourseRegistrationSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final summaryAsync = ref.watch(courseRegistrationSummaryStreamProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: Text(l10n.courseRegistrationTitle),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(courseRegistrationSummaryStreamProvider);
          await ref.read(courseRegistrationSummaryStreamProvider.future);
        },
        child: summaryAsync.when(
          loading: () => const _SkeletonView(),
          error: (err, _) => _ErrorView(
            message: err.toString(),
            onRetry: () =>
                ref.invalidate(courseRegistrationSummaryStreamProvider),
          ),
          data: (entity) => _ContentView(entity: entity),
        ),
      ),
    );
  }
}

class _ContentView extends StatelessWidget {
  const _ContentView({required this.entity});

  final CourseRegistrationEntity entity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final totalCourses = entity.courses.length;
    final totalCredits =
        entity.courses.fold<double>(0, (sum, c) => sum + c.credit);
    final totalEcts = entity.courses.fold<double>(0, (sum, c) => sum + c.ects);

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (entity.warningMessage.trim().isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: _WarningBanner(message: entity.warningMessage),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _ApprovalCard(entity: entity),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _InfoAccordion(infoSummary: entity.infoSummary),
          ),
        ),
        SliverPersistentHeader(
          pinned: true,
          delegate: _TotalsHeaderDelegate(
            child: _TotalsHeader(
              totalCourses: totalCourses,
              totalCredits: totalCredits,
              totalEcts: totalEcts,
            ),
            backgroundColor: theme.colorScheme.surfaceContainerLowest,
          ),
        ),
        if (entity.courses.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.courseRegistrationNoCourses,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.appColors.textSecondary,
                  ),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverList.builder(
              itemCount: entity.courses.length,
              itemBuilder: (context, index) {
                final course = entity.courses[index];
                return _CourseTile(course: course);
              },
            ),
          ),
      ],
    );
  }
}

class _WarningBanner extends StatelessWidget {
  const _WarningBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final warningColor = theme.appColors.warning;

    return Container(
      decoration: BoxDecoration(
        color: warningColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: warningColor, width: 4),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Text(
        message,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ApprovalCard extends StatelessWidget {
  const _ApprovalCard({required this.entity});

  final CourseRegistrationEntity entity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ApprovalBlock(
              title: AppLocalizations.of(context)!
                  .courseRegistrationStudentApproval,
              value: entity.studentApproval,
            ),
          ),
          Container(
            width: 1,
            height: 68,
            color: theme.colorScheme.outlineVariant,
          ),
          Expanded(
            child: _ApprovalBlock(
              title: AppLocalizations.of(context)!
                  .courseRegistrationAdvisorApproval,
              value: entity.advisorApproval,
            ),
          ),
        ],
      ),
    );
  }
}

class _ApprovalBlock extends StatelessWidget {
  const _ApprovalBlock({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final normalized = _normalizeTr(value);
    final isApproved = normalized.contains('kesinlestirildi') ||
        normalized.contains('onaylandi');
    final color =
        isApproved ? theme.appColors.success : theme.appColors.warning;
    final icon =
        isApproved ? Icons.check_circle_rounded : Icons.hourglass_top_rounded;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.appColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _normalizeTr(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll('ı', 'i')
        .replaceAll('ğ', 'g')
        .replaceAll('ş', 's')
        .replaceAll('ö', 'o')
        .replaceAll('ü', 'u')
        .replaceAll('ç', 'c');
  }
}

class _InfoAccordion extends StatelessWidget {
  const _InfoAccordion({required this.infoSummary});

  final Map<String, String> infoSummary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          title: Text(
            l10n.courseRegistrationInfoTitle,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: infoSummary.entries.map((entry) {
                final label = _labelForInfoKey(context, entry.key);
                final value = entry.value.trim().isEmpty ? '-' : entry.value;
                return _InfoChip(label: label, value: value);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  String _labelForInfoKey(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'gpa':
        return l10n.courseRegistrationInfoGpa;
      case 'general_balance':
        return l10n.courseRegistrationInfoGeneralBalance;
      case 'previous_balance':
        return l10n.courseRegistrationInfoPreviousBalance;
      case 'term_fee':
        return l10n.courseRegistrationInfoTermFee;
      case 'total_payable':
        return l10n.courseRegistrationInfoTotalPayable;
      case 'total_paid':
        return l10n.courseRegistrationInfoTotalPaid;
      default:
        return _humanizeKey(key);
    }
  }

  String _humanizeKey(String key) {
    final cleaned = key.replaceAll('_', ' ').trim();
    if (cleaned.isEmpty) return key;
    return cleaned[0].toUpperCase() + cleaned.substring(1);
  }
}

class _TotalsHeaderDelegate extends SliverPersistentHeaderDelegate {
  _TotalsHeaderDelegate({
    required this.child,
    required this.backgroundColor,
  });

  final Widget child;
  final Color backgroundColor;

  @override
  double get minExtent => 84;

  @override
  double get maxExtent => 84;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: child,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _TotalsHeaderDelegate oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.child != child;
  }
}

class _TotalsHeader extends StatelessWidget {
  const _TotalsHeader({
    required this.totalCourses,
    required this.totalCredits,
    required this.totalEcts,
  });

  final int totalCourses;
  final double totalCredits;
  final double totalEcts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color:
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TotalCell(
              label: l10n.courseRegistrationTotalCourses,
              value: '$totalCourses',
            ),
          ),
          Expanded(
            child: _TotalCell(
              label: l10n.courseRegistrationTotalCredits,
              value: _formatNumber(totalCredits),
            ),
          ),
          Expanded(
            child: _TotalCell(
              label: l10n.courseRegistrationTotalEcts,
              value: _formatNumber(totalEcts),
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(double value) {
    if (value % 1 == 0) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }
}

class _TotalCell extends StatelessWidget {
  const _TotalCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.appColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _CourseTile extends StatelessWidget {
  const _CourseTile({required this.course});

  final CourseRegistrationCourseEntity course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isMandatory = course.isMandatory == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: theme.colorScheme.primary, width: 4),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                course.courseName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      course.courseCode,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.appColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _BadgeChip(
                    label: isMandatory
                        ? l10n.courseRegistrationMandatory
                        : l10n.courseRegistrationElective,
                    backgroundColor: isMandatory
                        ? theme.colorScheme.primary.withValues(alpha: 0.1)
                        : theme.colorScheme.surfaceContainerHighest,
                    textColor: isMandatory
                        ? theme.colorScheme.primary
                        : theme.appColors.textSecondary,
                  ),
                ],
              ),
            ],
          ),
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _InfoChip(
                  label: l10n.courseRegistrationClassYear,
                  value: course.classYear.isEmpty ? '-' : course.classYear,
                ),
                _InfoChip(
                  label: l10n.courseRegistrationTu,
                  value: course.tU.isEmpty ? '-' : course.tU,
                ),
                _InfoChip(
                  label: l10n.courseRegistrationCredit,
                  value: _format(course.credit),
                ),
                _InfoChip(
                  label: l10n.courseRegistrationEcts,
                  value: _format(course.ects),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _format(double value) {
    if (value % 1 == 0) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.appColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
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
          height: 52,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 86,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 62,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 58,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < 4; i++) ...[
          Container(
            height: 76,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ],
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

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
        const SizedBox(height: 60),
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
