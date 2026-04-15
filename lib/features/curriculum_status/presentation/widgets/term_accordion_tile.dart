import 'package:flutter/material.dart';

import '../../../../core/theme/theme_generator.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/entities/curriculum_status_entity.dart';
import 'course_status_card.dart';

class TermAccordionTile extends StatelessWidget {
  const TermAccordionTile({
    super.key,
    required this.term,
    required this.initiallyExpanded,
  });

  final CurriculumTermEntity term;
  final bool initiallyExpanded;

  double _toNumber(String raw) {
    final normalized = raw.replaceAll(',', '.').trim();
    return double.tryParse(normalized) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final requiredCourses = term.courses
        .where((course) => course.zsType.trim().toUpperCase() == 'Z')
        .toList();
    final completedRequired = requiredCourses
        .where(
            (course) => course.status == 'passed' || course.status == 'exempt')
        .length;
    final missingRequiredEcts = requiredCourses
        .where((course) =>
            !(course.status == 'passed' || course.status == 'exempt'))
        .fold<double>(0, (sum, course) => sum + _toNumber(course.ects));
    final hasActive =
        term.courses.any((course) => course.status == 'active_or_excluded');
    final completed = requiredCourses.isNotEmpty &&
        completedRequired == requiredCourses.length;

    final statusColor = completed
        ? theme.appColors.success
        : hasActive
            ? theme.appColors.warning
            : theme.colorScheme.error;

    final statusText = completed
        ? l10n.curriculumTermCompleted
        : hasActive
            ? l10n.curriculumTermInProgress
            : l10n.curriculumTermMissingEcts(
                missingRequiredEcts.toStringAsFixed(0));

    return MergeSemantics(
      child: Semantics(
        container: true,
        button: true,
        label:
            '${term.termName}. $statusText. ${term.summary.courseCount} ${l10n.curriculumTermCourseCount}.',
        onTapHint: 'Dönem detaylarını açmak için çift dokunun',
        child: ExcludeSemantics(
          child: Card(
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
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                term.termName,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${term.summary.courseCount} ${l10n.curriculumTermCourseCount} • '
                '${term.summary.requiredCount} ${l10n.curriculumCourseRequired} • '
                '${term.summary.electiveCount} ${l10n.curriculumCourseElective}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.appColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
                trailing: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    statusText,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                children: [
                  for (final course in term.courses)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: CourseStatusCard(course: course),
                    ),
                  if (term.courses.isEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      child: Text(
                        l10n.curriculumEmptySubtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.appColors.textSecondary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
