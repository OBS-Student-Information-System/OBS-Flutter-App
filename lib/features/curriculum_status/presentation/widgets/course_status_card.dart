import 'package:flutter/material.dart';

import '../../../../core/theme/theme_generator.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/entities/curriculum_status_entity.dart';

class CourseStatusCard extends StatelessWidget {
  const CourseStatusCard({
    super.key,
    required this.course,
  });

  final CurriculumCourseEntity course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final semantic = _semantic(course.status, theme);
    final isRequired = course.zsType.trim().toUpperCase() == 'Z';
    final hasTakenData = course.takenCourseText.trim().isNotEmpty;
    final statusLabel = _statusLabel(l10n, course.status);

    final semanticLabel =
        '${course.curriculumCourseName}. ${l10n.courseCodeLabel}: ${course.curriculumCourseCode}. '
        '${l10n.curriculumCourseCredit}: ${course.credit.isEmpty ? '--' : course.credit}. '
        '${l10n.curriculumCourseEcts}: ${course.ects.isEmpty ? '--' : course.ects}. '
        '${l10n.curriculumStatusTitle}: $statusLabel.';

    return MergeSemantics(
      child: Semantics(
        container: true,
        label: semanticLabel,
        child: ExcludeSemantics(
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border(
                left: BorderSide(
                  color: semantic.color,
                  width: 4,
                ),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      course.curriculumCourseCode,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.appColors.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    _TopBadge(
                      label: isRequired
                          ? l10n.curriculumCourseRequired
                          : l10n.curriculumCourseElective,
                    ),
                    if (!hasTakenData && isRequired)
                      _TopBadge(label: l10n.curriculumStatusNotTaken),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  course.curriculumCourseName,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _Chip(
                      label:
                          '${l10n.curriculumCourseCredit}: ${course.credit.isEmpty ? '--' : course.credit}',
                    ),
                    _Chip(
                      label:
                          '${l10n.curriculumCourseEcts}: ${course.ects.isEmpty ? '--' : course.ects}',
                    ),
                    if (course.takenTermCode.isNotEmpty)
                      _Chip(
                          label:
                              '${l10n.curriculumTakenTerm}: ${course.takenTermCode}'),
                  ],
                ),
                if (!hasTakenData) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.curriculumCourseNotTakenHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.appColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (course.letter.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: semantic.badgeBackground,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    course.letter,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: semantic.badgeForeground,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(semantic.icon, size: 16, color: semantic.color),
                  const SizedBox(width: 4),
                  Text(
                    statusLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: semantic.color,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _statusLabel(AppLocalizations l10n, String status) {
    switch (status) {
      case 'passed':
        return l10n.curriculumStatusPassed;
      case 'failed':
        return l10n.curriculumStatusFailed;
      case 'active_or_excluded':
        return l10n.curriculumStatusActive;
      case 'exempt':
        return l10n.curriculumStatusExempt;
      default:
        return l10n.curriculumStatusNotTaken;
    }
  }

  _Semantic _semantic(String status, ThemeData theme) {
    switch (status) {
      case 'passed':
        return _Semantic(
          color: theme.appColors.success,
          icon: Icons.check_circle,
          badgeBackground: theme.appColors.success.withValues(alpha: 0.16),
          badgeForeground: theme.appColors.success,
        );
      case 'failed':
        return _Semantic(
          color: theme.colorScheme.error,
          icon: Icons.cancel,
          badgeBackground: theme.colorScheme.error.withValues(alpha: 0.16),
          badgeForeground: theme.colorScheme.error,
        );
      case 'active_or_excluded':
        return _Semantic(
          color: theme.appColors.warning,
          icon: Icons.pending_actions,
          badgeBackground: theme.appColors.warning.withValues(alpha: 0.18),
          badgeForeground: theme.appColors.warning,
        );
      case 'exempt':
        return _Semantic(
          color: theme.colorScheme.primary,
          icon: Icons.verified_outlined,
          badgeBackground: theme.colorScheme.primary.withValues(alpha: 0.16),
          badgeForeground: theme.colorScheme.primary,
        );
      default:
        return _Semantic(
          color: theme.colorScheme.outline,
          icon: Icons.radio_button_unchecked,
          badgeBackground:
              theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.9),
          badgeForeground: theme.colorScheme.onSurfaceVariant,
        );
    }
  }
}

class _TopBadge extends StatelessWidget {
  const _TopBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _Semantic {
  const _Semantic({
    required this.color,
    required this.icon,
    required this.badgeBackground,
    required this.badgeForeground,
  });

  final Color color;
  final IconData icon;
  final Color badgeBackground;
  final Color badgeForeground;
}
